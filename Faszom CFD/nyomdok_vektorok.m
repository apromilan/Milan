%% Nyomdok és visszaáramlási zóna sebességvektorokkal (halo5 – legsűrűbb)
% A Fluent case/data fájlból (Case_n_data/<eset>.cas.h5, .dat.h5) beolvassa a
% sebességmezőt, szabályos rácsra interpolálja, és két ábrát rajzol:
%   a) a teljes nyomdok x = -1,2…13 m között (a CFD-Post képek csak 3,2 m-ig tartanak),
%   b) kinagyítva a diffúzor kilépés és a hátsó szárny környéke.
% Színezés: u/U∞ (x irányú sebesség), kék = visszaáramlás. Fekete vonal: u = 0,
% vagyis a visszaáramlási zóna határa. A nyilak csak az irányt mutatják.
%
% Kell hozzá: fluent_beolvas.m ugyanebben a mappában. MATLAB R2020a vagy újabb.

clc; clear; close all;

%% ===================== BEÁLLÍTÁSOK =====================
alap  = 'C:\Faszom CFD\twod_simulation';
eset  = 'hardest';                 % hardest / hard / basic / soft / softest
U_inf = 12.5;                      % menetszél [m/s]
kep_mentese = true;

panelek = struct( ...
    'cim',   {'a) A teljes nyomdok', 'b) Diffúzor kilépés és hátsó szárny'}, ...
    'doboz', {[-1.2 13.0 0.0 2.4],   [0.6 5.0 0.0 1.5]}, ...   % [xmin xmax ymin ymax] [m]
    'lepes', {0.30,                  0.075});                   % nyilak távolsága [m]

%% ===================== BEOLVASÁS =====================
c = fluent_beolvas(fullfile(alap, 'Case_n_data'), eset);

% A visszaáramlási zóna adatai (u < 0 az autó mögött)
x = c.cxy(:, 1); y = c.cxy(:, 2);
vissza = c.u < 0 & x > 1.3 & y < 1.5;
x_eleje = min(x(vissza)); x_vege = max(x(vissza));
magassag = max(y(vissza & x > 2.5));       % a hátsó szárny melletti kis foltok nélkül
u_min = min(c.u(vissza & x > 2.5));
fprintf('Visszaáramlási zóna: x = %.2f … %.2f m (hossz %.1f m), max. magasság %.2f m\n', ...
    x_eleje, x_vege, x_vege - x_eleje, magassag);
fprintf('Legerősebb visszaáramlás: %.2f m/s (%.2f·U∞)\n', u_min, u_min / U_inf);

%% ===================== ÁBRA =====================
abra = figure('Color', 'w', 'Position', [80 80 1250 820]);
tl = tiledlayout(abra, 2, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
for k = 1:2
    ax = nexttile(tl, k);
    rajzol_panel(ax, c, panelek(k), U_inf);
end

% feliratok
ax1 = nexttile(tl, 1);
xline(ax1, 3.2, 'k:', 'LineWidth', 1.3);
text(ax1, 3.05, 2.05, 'eddig tartanak a CFD-Post képek \rightarrow', 'HorizontalAlignment', 'right', ...
    'FontSize', 10, 'BackgroundColor', 'w', 'Margin', 1);
text(ax1, 5.4, 1.55, {'visszaáramlási zóna', sprintf('x ≈ %.1f…%.1f m, max. kb. %.1f m magas', ...
    x_eleje, x_vege, magassag)}, 'FontSize', 11, 'BackgroundColor', 'w', 'EdgeColor', [0.4 0.4 0.4], ...
    'Margin', 3);
ax2 = nexttile(tl, 2);
text(ax2, 2.75, 0.30, {'a talaj melletti 1–2,5 cm-es réteg előre halad', '(a talaj 12,5 m/s-mal mozog)'}, ...
    'FontSize', 10.5, 'BackgroundColor', 'w', 'EdgeColor', [0.4 0.4 0.4], 'Margin', 3);

cb = colorbar(ax2);
cb.Layout.Tile = 'east';
cb.Ticks = [-0.5 -0.25 0 0.5 1 1.5];
cb.Label.String = 'u / U_\infty  (kék = visszaáramlás)';
cb.Label.FontSize = 12;

if kep_mentese
    kep = fullfile(alap, 'Results', ['nyomdok_vektorok_' eset '.png']);
    exportgraphics(abra, kep, 'Resolution', 200);
    fprintf('Ábra mentve: %s\n', kep);
end

%% =====================================================================
%  FÜGGVÉNYEK
%  =====================================================================
function rajzol_panel(ax, c, pn, U_inf)
d = pn.doboz;
hold(ax, 'on'); box(ax, 'on');

% interpoláció: cellaközéppontok + a falak (profilok és talaj) lapjai
sel = c.cxy(:, 1) > d(1) - 0.5 & c.cxy(:, 1) < d(2) + 0.5 & c.cxy(:, 2) < d(4) + 0.5;
falak = [];
for z = {'fw', 'sb-boi1', 'sb-boi2', 'sw', 'rw', 'ground-boi1', 'ground-boi2', 'ground-fs'}
    falak = [falak; c.lapok(z{1})]; %#ok<AGROW>
end
P = [c.cxy(sel, :); c.fmid(falak, :)];
Fu = scatteredInterpolant(P(:, 1), P(:, 2), [c.u(sel); c.fu(falak)], 'linear', 'none');
Fv = scatteredInterpolant(P(:, 1), P(:, 2), [c.v(sel); c.fv(falak)], 'linear', 'none');

% színezett háttér és u = 0 vonal
h = pn.lepes / 5;
[X, Y] = meshgrid(d(1):h:d(2), d(3):h:d(4));
U = Fu(X, Y) / U_inf;
contourf(ax, X, Y, U, linspace(-0.5, 1.5, 41), 'LineStyle', 'none');
contour(ax, X, Y, U, [0 0], 'k', 'LineWidth', 1.6);
colormap(ax, kek_feher_piros(256, -0.5, 1.5));
caxis(ax, [-0.5 1.5]);

% irányvektorok (egységnyi hosszúak), a profilokon belül nincs nyíl
[XA, YA] = meshgrid(d(1) + pn.lepes / 2:pn.lepes:d(2), d(3) + pn.lepes / 2:pn.lepes:d(4));
UA = Fu(XA, YA); VA = Fv(XA, YA);
bent = false(size(XA));
for k = 1:numel(c.profil)
    bent = bent | inpolygon(XA, YA, c.profil{k}(:, 1), c.profil{k}(:, 2));
end
ok = ~bent & isfinite(UA);
S = hypot(UA(ok), VA(ok));
L = 0.8 * pn.lepes;
quiver(ax, XA(ok), YA(ok), L * UA(ok) ./ S, L * VA(ok) ./ S, 0, 'k', 'LineWidth', 0.6, 'MaxHeadSize', 0.45);

% az autó elemei
for k = 1:numel(c.profil)
    patch(ax, c.profil{k}(:, 1), c.profil{k}(:, 2), [0.78 0.78 0.78], 'EdgeColor', 'k', 'LineWidth', 0.5);
end

axis(ax, 'equal');
xlim(ax, d(1:2)); ylim(ax, d(3:4));
xlabel(ax, 'x [m]'); ylabel(ax, 'y [m]');
title(ax, pn.cim, 'FontWeight', 'normal', 'HorizontalAlignment', 'left', 'Units', 'normalized', ...
    'Position', [0 1.01 0]);
set(ax, 'FontSize', 12, 'Layer', 'top');
end

function cm = kek_feher_piros(n, vmin, vmax)
% Kék-fehér-piros színskála, a fehér pontosan a 0 értéknél van.
pontok = [vmin; vmin / 2; 0; vmax * 0.33; vmax * 0.66; vmax];
szinek = [0.02 0.19 0.38; 0.26 0.58 0.76; 0.97 0.97 0.97; 0.96 0.65 0.51; 0.84 0.38 0.30; 0.40 0.00 0.05];
cm = interp1(pontok, szinek, linspace(vmin, vmax, n).');
end
