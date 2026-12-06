%% Az öt háló áramlási képének összevetése (össznyomás-tényező)
% 1. Össznyomás-tényező függőleges vonalak mentén az autó mögött mind az öt hálón.
%    Ha két háló görbéje fedi egymást, az áramlási képük gyakorlatilag azonos.
% 2. A CFD-Post össznyomás-képek kinagyítva, azonos kivágással: halo1, halo4, halo5.
% 3. A hátsó szárny lapjai mögötti veszteséges folt: halo3, halo4, halo5, a
%    visszaáramló (u < 0) terület nagyságával.
%
% Össznyomás-tényező: Cpt = (p + ½·ρ·v² − p∞) / q, ahol p∞ a bemenet tömegáram-
% átlagolt statikus nyomása és q = ½·ρ·U∞². A zavartalan áramlásban Cpt = 1.
%
% Kell hozzá: fluent_beolvas.m ugyanebben a mappában. MATLAB R2020a vagy újabb.

clc; clear; close all;

%% ===================== BEÁLLÍTÁSOK =====================
alap  = 'C:\Faszom CFD\twod_simulation';
esetek = {'hardest', 'hard', 'basic', 'soft', 'softest'};
cimkek = {'halo1 – legdurvább', 'halo2 – durva', 'halo3 – alap', 'halo4 – sűrű', 'halo5 – legsűrűbb'};
szinek = [0.58 0.40 0.74; 0.84 0.15 0.16; 1.00 0.50 0.05; 0.17 0.63 0.17; 0.12 0.12 0.12];
vonal  = {'-', '-', '-', '--', '-'};
vastag = [1.3 1.3 1.3 2.2 2.2];

rho = 1.1841; U_inf = 12.5; q = 0.5 * rho * U_inf^2;
x_allomas = [1.6 2.2 3.0];              % a függőleges vonalak helye [m]
y_vonal = linspace(0.002, 1.6, 1600).';
kep_mentese = true;

% kivágások a 6400 x 3600-as CFD-Post képekből: [x0 y0 szélesség magasság] pixelben
kivag_rw   = [3400 1500 1600  900];     % hátsó szárny
kivag_diff = [2920 2160 2300 1100];     % diffúzor kilépés és nyomdok
kivag_res  = [4200 1540  720  540];     % a hátsó szárny lapjai

%% ===================== 1. PROFILOK =====================
N = numel(esetek);
profil = cell(N, numel(x_allomas));
vissza_ter = zeros(N, 1);
for i = 1:N
    c = fluent_beolvas(fullfile(alap, 'Case_n_data'), esetek{i});
    cpt  = (c.p  + 0.5 * rho * (c.u.^2  + c.v.^2)  - c.p_vegtelen) / q;
    fcpt = (c.fp + 0.5 * rho * (c.fu.^2 + c.fv.^2) - c.p_vegtelen) / q;
    sel = c.cxy(:, 1) > 1.0 & c.cxy(:, 1) < 3.7 & c.cxy(:, 2) < 2.2;
    falak = [];
    for z = {'fw', 'sb-boi1', 'sb-boi2', 'sw', 'rw', 'ground-boi1', 'ground-boi2', 'ground-fs'}
        falak = [falak; c.lapok(z{1})]; %#ok<AGROW>
    end
    P = [c.cxy(sel, :); c.fmid(falak, :)];
    F = scatteredInterpolant(P(:, 1), P(:, 2), [cpt(sel); fcpt(falak)], 'linear', 'none');
    for j = 1:numel(x_allomas)
        xv = x_allomas(j) * ones(size(y_vonal));
        v = F(xv, y_vonal);
        for k = 1:numel(c.profil)          % a profilokon belül nincs érték
            v(inpolygon(xv, y_vonal, c.profil{k}(:, 1), c.profil{k}(:, 2))) = NaN;
        end
        profil{i, j} = v;
    end
    % visszaáramló terület a hátsó szárny lapjai mögött
    x = c.cxy(:, 1); y = c.cxy(:, 2);
    doboz = x > 1.70 & x < 2.40 & y > 0.85 & y < 1.30;
    vissza_ter(i) = sum(c.ter(doboz & c.u < 0)) * 1e4;   % [cm^2]
    fprintf('%-18s p∞ = %.2f Pa, visszaáramló terület a lapok mögött: %.1f cm²\n', ...
        cimkek{i}, c.p_vegtelen, vissza_ter(i));
end
for j = 1:numel(x_allomas)
    e = abs(profil{4, j} - profil{5, j});
    fprintf('x = %.1f m: |halo4 − halo5| átlag %.4f, max. %.3f\n', x_allomas(j), mean(e, 'omitnan'), max(e));
end

abra1 = figure('Color', 'w', 'Position', [80 80 1300 600]);
tl = tiledlayout(abra1, 1, numel(x_allomas), 'TileSpacing', 'compact', 'Padding', 'compact');
for j = 1:numel(x_allomas)
    ax = nexttile(tl); hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');
    for i = 1:N
        plot(ax, profil{i, j}, y_vonal, vonal{i}, 'Color', szinek(i, :), 'LineWidth', vastag(i), ...
            'DisplayName', cimkek{i});
    end
    xlim(ax, [-0.6 1.05]); ylim(ax, [0 1.65]);
    title(ax, sprintf('x = %s m', strrep(sprintf('%.1f', x_allomas(j)), '.', ',')));
    xlabel(ax, 'össznyomás-tényező [-]');
    if j == 1
        ylabel(ax, 'y [m]');
        legend(ax, 'Location', 'northwest', 'FontSize', 9);
    else
        yticklabels(ax, {});
    end
    set(ax, 'FontSize', 12);
end
title(tl, 'Össznyomás-tényező függőleges vonalak mentén az autó mögött', 'FontSize', 13);

%% ===================== 2. CFD-POST KÉPEK =====================
valaszt = [1 4 5];
abra2 = figure('Color', 'w', 'Position', [80 80 1400 560]);
tl2 = tiledlayout(abra2, 2, numel(valaszt), 'TileSpacing', 'compact', 'Padding', 'compact');
for k = 1:numel(valaszt)
    i = valaszt(k);
    kep = imread(fullfile(alap, 'Results', esetek{i}, 'Total_Pressure_coefficient.png'));
    ax = nexttile(tl2, k);
    kep_mutat(ax, kivag(kep, kivag_rw));
    title(ax, cimkek{i}, 'FontSize', 14);
    if k == 1, ylabel(ax, 'hátsó szárny', 'Visible', 'on', 'FontSize', 12); end
    ax = nexttile(tl2, k + numel(valaszt));
    kep_mutat(ax, kivag(kep, kivag_diff));
    if k == 1, ylabel(ax, 'diffúzor és nyomdok', 'Visible', 'on', 'FontSize', 12); end
end

%% ===================== 3. A HÁTSÓ SZÁRNY LAPJAI =====================
valaszt = [3 4 5];
abra3 = figure('Color', 'w', 'Position', [80 80 1400 420]);
tl3 = tiledlayout(abra3, 1, numel(valaszt), 'TileSpacing', 'compact', 'Padding', 'compact');
for k = 1:numel(valaszt)
    i = valaszt(k);
    kep = imread(fullfile(alap, 'Results', esetek{i}, 'Total_Pressure_coefficient.png'));
    ax = nexttile(tl3);
    kep_mutat(ax, kivag(kep, kivag_res));
    title(ax, sprintf('%s: visszaáramlás ≈ %s cm²', cimkek{i}, ...
        strrep(sprintf('%.1f', vissza_ter(i)), '.', ',')), 'FontSize', 13);
end

if kep_mentese
    exportgraphics(abra1, fullfile(alap, 'Results', 'halo_osszevetes_profilok.png'), 'Resolution', 200);
    exportgraphics(abra2, fullfile(alap, 'Results', 'halo_osszevetes_kepek.png'), 'Resolution', 200);
    exportgraphics(abra3, fullfile(alap, 'Results', 'halo_osszevetes_hatso_szarny.png'), 'Resolution', 200);
    fprintf('Ábrák mentve a %s mappába.\n', fullfile(alap, 'Results'));
end

%% =====================================================================
%  FÜGGVÉNYEK
%  =====================================================================
function k = kivag(kep, d)
k = kep(d(2) + 1:d(2) + d(4), d(1) + 1:d(1) + d(3), :);
end

function kep_mutat(ax, k)
image(ax, k);
axis(ax, 'image');
set(ax, 'XTick', [], 'YTick', [], 'Box', 'on');
end
