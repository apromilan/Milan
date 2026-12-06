%% A felső perem (y = 6 m, szimmetria) vizsgálata mind az öt hálón
% Kirajzolja a sebességet (u/U∞) és a nyomástényezőt (Cp) a felső perem mentén.
% Szabad áramlásban itt u/U∞ ≈ 1 és Cp ≈ 0 lenne. Ha az autó felett és mögött
% ettől érdemben eltér, a perem túl közel van, és befolyásolja az erőket
% (a tartomány szélcsatornaként viselkedik). Ilyenkor magasabb tartomány vagy
% nyitott (pressure-outlet / opening) felső perem kell.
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
perem = 'symmetry';                % a felső perem zónaneve
kep_mentese = true;

%% ===================== ÁBRA =====================
abra = figure('Color', 'w', 'Position', [80 80 900 650]);
tl = tiledlayout(abra, 2, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
ax1 = nexttile(tl); hold(ax1, 'on'); grid(ax1, 'on'); box(ax1, 'on');
ax2 = nexttile(tl); hold(ax2, 'on'); grid(ax2, 'on'); box(ax2, 'on');

for i = 1:numel(esetek)
    c = fluent_beolvas(fullfile(alap, 'Case_n_data'), esetek{i});
    f = c.lapok(perem);
    [x, o] = sort(c.fmid(f, 1));
    f = f(o);
    u  = c.fu(f) / U_inf;
    cp = (c.fp(f) - c.p_vegtelen) / q;
    plot(ax1, x, u,  vonal{i}, 'Color', szinek(i, :), 'LineWidth', vastag(i), 'DisplayName', cimkek{i});
    plot(ax2, x, cp, vonal{i}, 'Color', szinek(i, :), 'LineWidth', vastag(i), 'HandleVisibility', 'off');
    [umax, k] = max(u);
    fprintf('%-18s felső perem: u/U∞ max. %.3f (x = %.1f m), Cp min. %.3f\n', cimkek{i}, umax, x(k), min(cp));
    if i == 1   % az autó hossza a profilokból
        xa = cellfun(@(p) [min(p(:, 1)) max(p(:, 1))], c.profil, 'UniformOutput', false);
        xa = vertcat(xa{:});
        auto = [min(xa(:, 1)) max(xa(:, 2))];
    end
end

for ax = [ax1 ax2]
    yl = ylim(ax);
    h = patch(ax, auto([1 2 2 1]), yl([1 1 2 2]), [0.6 0.6 0.6], 'FaceAlpha', 0.3, ...
        'EdgeColor', 'none', 'HandleVisibility', 'off');
    uistack(h, 'bottom');
    ylim(ax, yl);
    set(ax, 'FontSize', 12, 'Layer', 'top');
end
ylabel(ax1, 'u / U_\infty [-]');
ylabel(ax2, 'C_p [-]');
xlabel(ax2, 'x [m]   (szürke sáv: az autó)');
xticklabels(ax1, {});
legend(ax1, 'Location', 'southeast', 'NumColumns', 2, 'FontSize', 10);
title(tl, 'Sebesség és nyomás a felső szimmetriaperem (y = 6 m) mentén', 'FontSize', 13);

if kep_mentese
    kep = fullfile(alap, 'Results', 'felso_perem.png');
    exportgraphics(abra, kep, 'Resolution', 200);
    fprintf('Ábra mentve: %s\n', kep);
end
