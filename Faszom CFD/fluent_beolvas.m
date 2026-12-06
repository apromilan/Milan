%% 
function c = fluent_beolvas(mappa, eset)
%FLUENT_BEOLVAS  2D Fluent megoldás beolvasása a .cas.h5 és .dat.h5 fájlokból.
% c = fluent_beolvas('C:\Faszom CFD\twod_simulation\Case_n_data', 'softest');
%
%   A visszaadott struktúra mezői:
%     c.xy      - csomópontok koordinátái [m], a sor sorszáma = csomópont azonosító
%     c.fn      - lapok (2D-ben élek) két csomópontja, [nlap x 2]
%     c.c0/c1   - a lap két oldalán lévő cella (0 = nincs, azaz perem)
%     c.cxy     - cellák középpontja [m], c.ter - cellák területe [m^2]
%     c.fmid    - lapok felezőpontja [m]
%     c.u, c.v, c.p          - cellaértékek (sebesség [m/s], túlnyomás [Pa])
%     c.fu, c.fv, c.fp, c.fq - lapértékek (perem sebesség, nyomás, tömegáram)
%     c.lapok   - containers.Map: peremnév -> lapok sorszámai (pl. c.lapok('rw'))
%     c.profil  - az autó elemeinek zárt körvonalai (cell tömb, [n x 2])
%     c.p_vegtelen - a bemenet tömegáram-átlagolt statikus nyomása [Pa]
%                    (ugyanaz, mint a CFD-Postban a massFlowAve(Pressure)@inlet)
%
%   MATLAB R2020a vagy újabb kell hozzá, toolbox nem kell.

cas = fullfile(mappa, [eset '.cas.h5']);
dat = fullfile(mappa, [eset '.dat.h5']);
c.nev = eset;

%% csomópontok
info = h5info(cas, '/meshes/1/nodes/coords');
xy = h5read(cas, ['/meshes/1/nodes/coords/' info.Datasets(1).Name]);
if size(xy, 1) == 2, xy = xy.'; end
nmin = double(h5read(cas, '/meshes/1/nodes/zoneTopology/minId'));
nmax = double(h5read(cas, '/meshes/1/nodes/zoneTopology/maxId'));
c.xy = zeros(nmax(end), 2);
c.xy(nmin(1):nmax(end), :) = xy;

%% lapok és szomszédos cellák
fn = double(h5read(cas, '/meshes/1/faces/nodes/1/nodes'));
c.fn = reshape(fn, 2, []).';
nlap = size(c.fn, 1);
c.c0 = double(h5read(cas, '/meshes/1/faces/c0/1'));
c1 = double(h5read(cas, '/meshes/1/faces/c1/1'));
c.c1 = zeros(nlap, 1);
c.c1(1:numel(c1)) = c1;            % a peremlapoknak nincs második cellája

nevek = szoveg(h5read(cas, '/meshes/1/faces/zoneTopology/name'));
nevek = strsplit(nevek, ';');
zmin = double(h5read(cas, '/meshes/1/faces/zoneTopology/minId'));
zmax = double(h5read(cas, '/meshes/1/faces/zoneTopology/maxId'));
c.lapok = containers.Map();
for k = 1:numel(nevek)
    c.lapok(nevek{k}) = (zmin(k):zmax(k)).';
end

%% cellák területe és középpontja (Gauss-féle területképlet a lapokon)
ncella = max(double(h5read(cas, '/meshes/1/cells/zoneTopology/maxId')));
p0 = c.xy(c.fn(:, 1), :);
p1 = c.xy(c.fn(:, 2), :);
kereszt = p0(:, 1) .* p1(:, 2) - p1(:, 1) .* p0(:, 2);
A = zeros(ncella, 1); Sx = A; Sy = A;
oldalak = {c.c0, -1; c.c1, +1};
for k = 1:2
    cel = oldalak{k, 1}; s = oldalak{k, 2};
    ok = cel > 0;
    A  = A  + accumarray(cel(ok), s * kereszt(ok) / 2, [ncella 1]);
    Sx = Sx + accumarray(cel(ok), s * (p0(ok, 1) + p1(ok, 1)) .* kereszt(ok) / 6, [ncella 1]);
    Sy = Sy + accumarray(cel(ok), s * (p0(ok, 2) + p1(ok, 2)) .* kereszt(ok) / 6, [ncella 1]);
end
c.cxy = [Sx ./ A, Sy ./ A];
c.ter = abs(A);
c.fmid = (p0 + p1) / 2;

%% eredmények
cg = '/results/1/phase-1/cells/';
fg = '/results/1/phase-1/faces/';
c.u = mezo(dat, [cg 'SV_U'], ncella);
c.v = mezo(dat, [cg 'SV_V'], ncella);
c.p = mezo(dat, [cg 'SV_P'], ncella);
c.fu = mezo(dat, [fg 'SV_U'], nlap);
c.fv = mezo(dat, [fg 'SV_V'], nlap);
c.fp = mezo(dat, [fg 'SV_P'], nlap);
c.fq = mezo(dat, [fg 'SV_FLUX'], nlap);

be = c.lapok('inlet');
w = abs(c.fq(be));
c.p_vegtelen = sum(c.fp(be) .* w) / sum(w);

%% az autó elemeinek körvonala (minden elem egy zárt élsorozat)
c.profil = {};
for z = {'fw', 'sb-boi1', 'sb-boi2', 'sw', 'rw'}
    el = c.fn(c.lapok(z{1}), :);
    [csp, ~, ix] = unique(el(:));
    ix = reshape(ix, [], 2);
    G = graph(ix(:, 1), ix(:, 2));
    komp = conncomp(G);
    for k = 1:max(komp)
        tag = find(komp == k);
        sorrend = dfsearch(subgraph(G, tag), 1);   % körön haladva sorba rendezi
        c.profil{end + 1} = c.xy(csp(tag(sorrend)), :);
    end
end
end

function v = mezo(f, utvonal, n)
% Fluent mező beolvasása: a csoportban több szakasz lehet minId/maxId attribútummal.
v = nan(n, 1);
info = h5info(f, utvonal);
for k = 1:numel(info.Datasets)
    d = [utvonal '/' info.Datasets(k).Name];
    lo = double(h5readatt(f, d, 'minId'));
    hi = double(h5readatt(f, d, 'maxId'));
    v(lo(1):hi(1)) = double(h5read(f, d));
end
end

function s = szoveg(s)
if iscell(s), s = s{1}; end
s = char(s);
s = s(:).';
s(s == 0) = [];
s = strtrim(s);
end
