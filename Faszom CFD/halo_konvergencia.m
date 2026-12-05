%% Hálófüggetlenségi (konvergencia) vizsgálat – Fluent 2D aero report fájlok
% Beolvas 1–5 darab Fluent report fájlt (.txt vagy .out), mindegyikből
% ugyanazt számolja, mint a Scripts/results.py:
%   - az utolsó iteráció sorát veszi (ez a végeredmény),
%   - a BOI-k szerint szétvágott zónákat összeadja (sb-boi1 + sb-boi2 = sb),
%   - alkatrészenként és összesen kiszámolja a drag, downforce, pitching
%     moment és L/D értékeket.
% A TOTAL sor értékeit 4 grafikonra rajzolja a háló függvényében.
% Ha mind az 5 fájl megvan, mind a 4 grafikonra görbét is illeszt.
%
% Használat:
%   1. Töltsd ki lent a "fajlok" listát DURVA -> FINOM háló sorrendben,
%      vagy hagyd üresen, és a futtatáskor felugró ablakban jelöld ki a
%      fájlokat (Ctrl+kattintással többet is).
%   2. Ha tudod, írd be a "cellaszam" vektorba a hálók cellaszámát.
%   3. Futtasd (F5).
%
% MATLAB R2020a vagy újabb kell hozzá (UTF-8 ékezetek, startsWith).
% Toolbox nem kell, az illesztés az alap fminsearch függvénnyel megy.

clear; clc; close all;

%% ===================== BEÁLLÍTÁSOK =====================
% Fájlok a durvától a finom háló felé. Ha üres: fájlválasztó ablak.
fajlok = {
     'C:\Faszom CFD\twod_simulation\Results\hardest.out'
     'C:\Faszom CFD\twod_simulation\Results\hard.out'
     'C:\Faszom CFD\twod_simulation\Results\basic.out'
     'C:\Faszom CFD\twod_simulation\Results\soft.out'
     'C:\Faszom CFD\twod_simulation\Results\softest.out'
};

% A hálók cellaszáma ugyanebben a sorrendben (Ansys Meshing -> Statistics,
% vagy a Fluent konzol a háló beolvasásakor). Ha üres, a vízszintes
% tengelyen a háló sorszáma lesz (1, 2, 3, ...).
cellaszam = [40636, 58232, 86935, 131574, 207684];   % pl. [20000 40000 87000 150000 300000]

illesztes_db = 5;     % ennyi fájl esetén illeszt görbét
kep_mentese  = true;  % a grafikont PNG-be menti az első fájl mellé

%% ===================== FÁJLOK KIVÁLASZTÁSA =====================
if isempty(fajlok)
    [nev, mappa] = uigetfile({'*.txt;*.out', 'Fluent report (*.txt, *.out)'; '*.*', 'Minden fájl'}, ...
        'Válaszd ki a report fájlokat (durva -> finom)', 'MultiSelect', 'on');
    if isequal(nev, 0)
        error('Nem választottál ki fájlt.');
    end
    if ischar(nev), nev = {nev}; end
    % A felugró ablak sorrendje nem megbízható, ezért név szerint rendezzük.
    % Nevezd el a fájlokat úgy, hogy ez a sorrend durva -> finom legyen
    % (pl. halo1.txt ... halo5.txt).
    fajlok = sort(fullfile(mappa, nev));
end
fajlok = fajlok(:);
N = numel(fajlok);
if N > 5
    warning('%d fájlt adtál meg, a vizsgálat 5-re készült. Mindet feldolgozom.', N);
end

%% ===================== FELDOLGOZÁS =====================
% osszes(i,:) = [Drag  Downforce  Pitching moment  L/D] az i. hálóra
osszes = nan(N, 4);
for i = 1:N
    [komp, tot, iter, sorok] = report_beolvas(fajlok{i});
    osszes(i, :) = [tot, ld_arany(tot(2), tot(1))];
    [~, rovid, kit] = fileparts(fajlok{i});
    tablazat_kiir([rovid kit], iter, sorok, komp, tot);
end

%% ===================== X TENGELY =====================
if isempty(cellaszam)
    x = (1:N)';
    x_felirat = 'Háló sorszáma (durva \rightarrow finom)';
else
    x = cellaszam(:);
    if numel(x) ~= N
        error('A cellaszam vektor hossza (%d) nem egyezik a fájlok számával (%d).', numel(x), N);
    end
    x_felirat = 'Cellaszám';
end

%% ===================== GRAFIKONOK =====================
cimek      = {'Drag', 'Downforce', 'Pitching moment', 'L/D'};
mertekegys = {'[N/m]', '[N/m]', '[N\cdotm/m]', '[-]'};

abra = figure('Name', 'Hálófüggetlenségi vizsgálat', 'Color', 'w', 'Position', [100 100 1100 750]);
fprintf('\n================ KONVERGENCIA (TOTAL sor) ================\n');
for m = 1:4
    subplot(2, 2, m); hold on; grid on; box on;
    y = osszes(:, m);
    plot(x, y, 'o', 'MarkerSize', 8, 'MarkerFaceColor', [0 0.45 0.74], ...
        'MarkerEdgeColor', 'k', 'DisplayName', 'Szimuláció');

    fprintf('\n%s %s\n', cimek{m}, mertekegys{m});
    fprintf('  %-6s %-12s %-14s %s\n', 'Háló', 'x', 'Érték', 'Változás az előzőhöz');
    for i = 1:N
        if i == 1
            valt = '-';
        else
            valt = sprintf('%+.2f %%', 100 * (y(i) - y(i-1)) / abs(y(i-1)));
        end
        fprintf('  %-6d %-12g %-14.4f %s\n', i, x(i), y(i), valt);
    end

    if N >= illesztes_db
        [xs, ys, f_vegtelen, modell] = gorbe_illeszt(x, y);
        plot(xs, ys, '-', 'LineWidth', 1.6, 'Color', [0.85 0.33 0.10], ...
            'DisplayName', ['Illesztés: ' modell]);
        if ~isnan(f_vegtelen)
            yline(f_vegtelen, '--', 'Color', [0.3 0.3 0.3], ...
                'DisplayName', sprintf('Becsült határérték: %.3f', f_vegtelen));
            fprintf('  Illesztés: %s, becsült hálófüggetlen érték: %.4f\n', modell, f_vegtelen);
            fprintf('  A legfinomabb háló eltérése ettől: %.2f %%\n', ...
                100 * abs(y(end) - f_vegtelen) / abs(f_vegtelen));
        else
            fprintf('  Illesztés: %s (nincs határérték)\n', modell);
        end
    else
        plot(x, y, ':', 'Color', [0 0.45 0.74], 'HandleVisibility', 'off');
    end

    title(cimek{m});
    xlabel(x_felirat);
    ylabel([cimek{m} ' ' mertekegys{m}]);
    if isempty(cellaszam), xticks(x); end
    legend('Location', 'best');
end
if N >= illesztes_db
    sgtitle('Hálófüggetlenségi vizsgálat – TOTAL értékek');
else
    sgtitle(sprintf('TOTAL értékek (%d/%d fájl, illesztés %d fájltól)', N, illesztes_db, illesztes_db));
end

if kep_mentese
    kep = fullfile(fileparts(fajlok{1}), 'halo_konvergencia.png');
    exportgraphics(abra, kep, 'Resolution', 200);
    fprintf('\nGrafikon mentve: %s\n', kep);
end

%% =====================================================================
%  FÜGGVÉNYEK
%  =====================================================================

function [komp, osszes, utolso_iter, sorok_szama] = report_beolvas(fajl)
% Fluent report fájl beolvasása, ugyanúgy, mint a results.py.
% komp.nevek   : alkatrésznevek (a -boiX végződés nélkül)
% komp.ertekek : [Drag Downforce My] alkatrészenként (utolsó iteráció)
% osszes       : [Drag Downforce My] összesen
    szoveg = fileread(fajl);
    sorok = regexp(szoveg, '\r?\n', 'split');

    fejlec = {};
    utolso = [];
    sorok_szama = 0;
    for k = 1:numel(sorok)
        s = strtrim(sorok{k});
        if isempty(s), continue; end
        if startsWith(s, '("Iteration"')
            t = regexp(s, '"([^"]*)"', 'tokens');
            fejlec = [t{:}];
            continue
        end
        if startsWith(s, '"') || startsWith(s, '(')
            continue    % "aero_variables", "Iteration" "drag etc.." sorok
        end
        [ertek, ~, hiba] = sscanf(s, '%f');
        if ~isempty(hiba) || isempty(ertek)
            continue    % nem szám sor
        end
        if isempty(fejlec)
            error('%s: számsor van a fejléc előtt.', fajl);
        end
        if numel(ertek) ~= numel(fejlec)
            error('%s: a %d. sorban %d szám van, a fejlécben %d oszlop.', ...
                fajl, k, numel(ertek), numel(fejlec));
        end
        utolso = ertek';
        sorok_szama = sorok_szama + 1;
    end
    if isempty(fejlec) || isempty(utolso)
        error('%s: nem találtam aero adatot.', fajl);
    end

    metrikak = {'drag', 'downforce', 'my'};
    nevek = {};
    M = zeros(0, 3);
    utolso_iter = utolso(1);
    for j = 1:numel(fejlec)
        t = regexp(fejlec{j}, '^(\w+)\((.*)\)$', 'tokens', 'once');
        if isempty(t), continue; end            % pl. "Iteration"
        mi = find(strcmp(metrikak, t{1}));
        if isempty(mi), continue; end
        alap = regexprep(t{2}, '-boi.*$', '');  % sb-boi1, sb-boi2 -> sb
        ni = find(strcmp(nevek, alap));
        if isempty(ni)
            nevek{end+1} = alap; %#ok<AGROW>
            M(end+1, :) = 0;     %#ok<AGROW>
            ni = numel(nevek);
        end
        M(ni, mi) = M(ni, mi) + utolso(j);
    end
    komp.nevek = nevek;
    komp.ertekek = M;
    osszes = sum(M, 1);
end

function r = ld_arany(downforce, drag)
    if abs(drag) < 1e-12
        r = NaN;
    else
        r = downforce / drag;
    end
end

function tablazat_kiir(nev, iter, sorok, komp, tot)
    fprintf('Fluent aero summary: %s\n', nev);
    fprintf('Last iteration: %d  |  Rows: %d\n\n', iter, sorok);
    fprintf('%-12s | %-16s %-16s %-16s %-10s\n', 'Component', 'Drag', 'Downforce', 'Pitching moment', 'L/D');
    vonal = repmat('-', 1, 76);
    fprintf('%s\n', vonal);
    for i = 1:numel(komp.nevek)
        v = komp.ertekek(i, :);
        fprintf('%-12s | %-16.4f %-16.4f %-16.4f %-10.3f\n', komp.nevek{i}, v, ld_arany(v(2), v(1)));
    end
    fprintf('%s\n', vonal);
    fprintf('%-12s | %-16.4f %-16.4f %-16.4f %-10.3f\n\n', 'TOTAL', tot, ld_arany(tot(2), tot(1)));
end

function [xs, ys, f_vegtelen, modell] = gorbe_illeszt(x, y)
% Görbeillesztés a konvergencia-pontokra.
% Elsődleges modell (aszimptotikus):  f(x) = a + b * (x/x1)^(-c),  c > 0
%   - x növelésével (finomabb háló) f -> a, ez a becsült hálófüggetlen érték.
% Ha ez nem illeszthető jól (pl. az értékek ide-oda ugrálnak), másodfokú
% polinomot illeszt log(x) szerint, aminek nincs határértéke.
    x = x(:); y = y(:);
    xn = x / x(1);                      % normálás a jobb numerika miatt
    xs = linspace(min(x), max(x), 200)';
    xsn = xs / x(1);

    modell_fv = @(p, xx) p(1) + p(2) * xx.^(-exp(p(3)));
    hiba_fv   = @(p) sum((modell_fv(p, xn) - y).^2);
    p0 = [y(end), y(1) - y(end), 0];    % kezdőérték: c = exp(0) = 1
    opciok = optimset('MaxFunEvals', 2e4, 'MaxIter', 2e4, 'TolX', 1e-10, 'TolFun', 1e-12, 'Display', 'off');
    p = fminsearch(hiba_fv, p0, opciok);

    ss_tot = sum((y - mean(y)).^2);
    if ss_tot < eps
        r2 = 1;
    else
        r2 = 1 - hiba_fv(p) / ss_tot;
    end
    c = exp(p(3));

    if all(isfinite(p)) && r2 > 0.9 && c < 20
        ys = modell_fv(p, xsn);
        f_vegtelen = p(1);
        modell = sprintf('a + b\\cdotx^{-%.2f} (R^2 = %.3f)', c, r2);
    else
        q = polyfit(log(xn), y, 2);
        ys = polyval(q, log(xsn));
        f_vegtelen = NaN;
        ss_res = sum((polyval(q, log(xn)) - y).^2);
        r2q = 1 - ss_res / max(ss_tot, eps);
        modell = sprintf('másodfokú log(x)-ben (R^2 = %.3f)', r2q);
    end
end
