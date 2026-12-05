%% Hálófüggetlenségi (konvergencia) vizsgálat – Fluent 2D aero report fájlok
% Beolvas 1–5 darab Fluent report fájlt (.txt vagy .out), mindegyikből
% ugyanazt számolja, mint a Scripts/results.py:
%   - az utolsó iteráció sorát veszi (ez a végeredmény),
%   - a BOI-k szerint szétvágott zónákat összeadja (sb-boi1 + sb-boi2 = sb),
%   - alkatrészenként és összesen kiszámolja a drag, downforce, pitching
%     moment és L/D értékeket.
% A TOTAL sor értékeit 4 külön ábrára rajzolja a cellaszám függvényében,
% és ha elég pont van, mindegyikre  f(x) = a - b·e^(-c·x)  görbét illeszt.
% Az "a" a konvergenciahatár (végtelen finom hálón várható érték).
%
% Használat:
%   1. Töltsd ki a "fajlok" listát (vagy hagyd üresen -> fájlválasztó ablak).
%   2. Írd be a "cellaszam" vektorba a hálók cellaszámát, ugyanabban a sorrendben.
%   3. Ha egy hálót ki akarsz hagyni az illesztésből, írd a sorszámát a "kihagy"-ba.
%   4. Futtasd (F5).
%
% MATLAB R2020a vagy újabb kell. Ha van Optimization Toolbox, lsqcurvefit-tel
% illeszt (mint a JH4 script), ha nincs, az alap fminsearch-csel.

clc; clear; close all;

%% ===================== BEÁLLÍTÁSOK =====================
fajlok = {
     'C:\Faszom CFD\twod_simulation\Results\hardest.out'
     'C:\Faszom CFD\twod_simulation\Results\hard.out'
     'C:\Faszom CFD\twod_simulation\Results\basic.out'
     'C:\Faszom CFD\twod_simulation\Results\soft.out'
     'C:\Faszom CFD\twod_simulation\Results\softest.out'
};

% A hálók cellaszáma a fájlokkal azonos sorrendben. Ha üres, a háló sorszáma lesz az x.
cellaszam = [40636, 58232, 86935, 131574, 207684];

kihagy = [];             % kihagyott hálók sorszáma, pl. 2 vagy [1 2]; üres = mind
illesztes_min = 4;       % legalább ennyi (nem kihagyott) pont kell az illesztéshez
x_max = [];              % a görbe eddig fut; üres = 1,5 x a legnagyobb cellaszám
skala = 1e5;             % x normálása az illesztéshez (mint a JH4 scriptben)
kep_mentese = true;      % ábrák PNG-be mentése az első fájl mellé

%% ===================== FÁJLOK KIVÁLASZTÁSA =====================
if isempty(fajlok)
    [nev, mappa] = uigetfile({'*.txt;*.out', 'Fluent report (*.txt, *.out)'; '*.*', 'Minden fájl'}, ...
        'Válaszd ki a report fájlokat (durva -> finom)', 'MultiSelect', 'on');
    if isequal(nev, 0)
        error('Nem választottál ki fájlt.');
    end
    if ischar(nev), nev = {nev}; end
    % Név szerint rendezve: nevezd el őket halo1.txt ... halo5.txt néven.
    fajlok = sort(fullfile(mappa, nev));
end
fajlok = fajlok(:);
N = numel(fajlok);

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
    x_felirat = 'Háló sorszáma [-]';
    skala = 1;
else
    x = cellaszam(:);
    if numel(x) ~= N
        error('A cellaszam vektor hossza (%d) nem egyezik a fájlok számával (%d).', numel(x), N);
    end
    x_felirat = 'Elemszám [db]';
end
if isempty(x_max)
    x_max = 1.5 * max(x);
end
hasznalt = true(N, 1);
hasznalt(kihagy) = false;

%% ===================== ÁBRÁK ÉS ILLESZTÉS =====================
cimek    = {'Drag', 'Downforce', 'Pitching moment', 'L/D'};
y_feliratok = {'Drag [N/m]', 'Downforce [N/m]', 'Pitching moment [N·m/m]', 'L/D [-]'};
egysegek = {'N/m', 'N/m', 'N·m/m', ''};
fajlnevek = {'konv_drag', 'konv_downforce', 'konv_pitching_moment', 'konv_LD'};
exp_model = @(p, xx) p(1) - p(2) * exp(-p(3) * xx);

fprintf('\n================ KONVERGENCIA (TOTAL sor) ================\n');
for m = 1:4
    y = osszes(:, m);
    [xh, idx] = sort(x(hasznalt));
    yh = y(hasznalt);
    yh = yh(idx);

    fig = figure('Name', [cimek{m} ' konvergenciagörbéje'], 'Color', 'w', 'WindowState', 'maximized');
    hold on;
    plot(xh, yh, 'o', 'Color', 'r', 'MarkerSize', 10, 'LineWidth', 2, ...
        'DisplayName', 'Szimulációs eredmények');
    if any(~hasznalt)
        plot(x(~hasznalt), y(~hasznalt), 'x', 'Color', [0.5 0.5 0.5], 'MarkerSize', 12, ...
            'LineWidth', 2, 'DisplayName', 'Kihagyott háló');
    end

    fprintf('\n%s\n', cimek{m});
    for i = 1:N
        jel = '';
        if ~hasznalt(i), jel = '  (kihagyva)'; end
        fprintf('  háló %d: x = %-10g  érték = %.4f%s\n', i, x(i), y(i), jel);
    end

    if numel(xh) >= illesztes_min
        [p, r2] = exp_illeszt(exp_model, xh / skala, yh);
        x_fine = linspace(min(x), x_max, 600);
        plot(x_fine, exp_model(p, x_fine / skala), 'b-', 'LineWidth', 3.5, ...
            'DisplayName', 'f(x) = a-b·e^{-c·x}');

        hatar = p(1);
        % A felirat a görbétől távolabbi oldalra kerüljön
        if p(2) >= 0, fuggoleges = 'top'; else, fuggoleges = 'bottom'; end
        yline(hatar, 'r-', 'LineWidth', 2, ...
            'Label', strtrim(sprintf('%.3f %s', hatar, egysegek{m})), ...
            'LabelHorizontalAlignment', 'right', 'LabelVerticalAlignment', fuggoleges, ...
            'FontSize', 18, 'DisplayName', 'Konvergenciahatár');

        elteres = 100 * abs(yh(end) - hatar) / abs(hatar);
        fprintf('  Illesztés: a = %.4f, b = %.4f, c = %.4g (1/db), R^2 = %.3f\n', ...
            p(1), p(2), p(3) / skala, r2);
        fprintf('  Konvergenciahatár: %.4f %s | a legfinomabb háló eltérése: %.2f %%\n', ...
            hatar, egysegek{m}, elteres);
        cim = sprintf('%s konvergenciagörbéje (R^2 = %.3f)', cimek{m}, r2);
    else
        fprintf('  Illesztéshez legalább %d pont kell, most %d van.\n', illesztes_min, numel(xh));
        cim = sprintf('%s konvergenciagörbéje', cimek{m});
    end

    grid on; grid minor; box on;
    set(gca, 'FontSize', 14);
    xlabel(x_felirat, 'FontSize', 18);
    ylabel(y_feliratok{m}, 'FontSize', 18);
    title(cim, 'FontSize', 19);
    legend('Location', 'best', 'FontSize', 14);
    xlim([0 x_max]);
    tartomany = max(y) - min(y);
    if tartomany == 0, tartomany = abs(max(y)) * 0.01 + eps; end
    ylim([min(y) - 0.3 * tartomany, max(y) + 0.3 * tartomany]);

    if kep_mentese
        kep = fullfile(fileparts(fajlok{1}), [fajlnevek{m} '.png']);
        exportgraphics(fig, kep, 'Resolution', 200);
        fprintf('  Ábra mentve: %s\n', kep);
    end
end

%% =====================================================================
%  FÜGGVÉNYEK
%  =====================================================================

function [p, r2] = exp_illeszt(model, xn, y)
% f(x) = a - b·e^(-c·x) illesztése normált x-re.
%   a : konvergenciahatár
%   b : a durva és a végtelen finom háló közti különbség nagysága
%       (b > 0: alulról közelít, b < 0: felülről közelít)
%   c : milyen gyorsan áll be az érték (> 0)
    xn = xn(:); y = y(:);
    tart = max(max(y) - min(y), 1e-9 * max(abs(y)) + eps);

    % Korlátok, hogy zajos pontoknál se szaladjon el az illesztés:
    %  - c >= 3/x_max: a legfinomabb hálónál a görbe már közel vízszintes
    %    (e^-3 = 5 % maradék), különben egy majdnem egyenest illesztene,
    %    aminek a "határértéke" értelmetlen.
    %  - c <= 5/x_min: ne legyen függőleges ugrás az első pontnál.
    %  - a a mért értékek tartományán belül +/- egy tartománynyi.
    c_min = 3 / max(xn);
    c_max = max(5 / min(xn), 2 * c_min);
    c0 = min(max(1 / mean(xn), 1.5 * c_min), c_max);
    a0 = y(end);
    b0 = (a0 - y(1)) * exp(c0 * xn(1));
    p0 = [a0, b0, c0];
    lb = [min(y) - tart, -Inf, c_min];
    ub = [max(y) + tart,  Inf, c_max];

    van_toolbox = exist('lsqcurvefit', 'file') == 2;
    if van_toolbox
        try
            opts = optimoptions('lsqcurvefit', 'Display', 'off', ...
                'MaxFunctionEvaluations', 1e4, 'MaxIterations', 1e4);
            p = lsqcurvefit(model, p0, xn, y, lb, ub, opts);
        catch
            van_toolbox = false;   % pl. nincs licenc a toolboxhoz
        end
    end
    if ~van_toolbox
        % Toolbox nélkül: fminsearch, a korlátokat büntetőtaggal tartjuk be
        hiba = @(q) sum((model(q, xn) - y).^2) + ...
            1e6 * tart^2 * (sum(max(lb - q, 0)) + sum(max(q - ub, 0)));
        opts = optimset('MaxFunEvals', 2e4, 'MaxIter', 2e4, 'TolX', 1e-10, 'TolFun', 1e-12, 'Display', 'off');
        p = fminsearch(hiba, p0, opts);
        p = min(max(p, lb), ub);
    end

    ss_res = sum((model(p, xn) - y).^2);
    ss_tot = sum((y - mean(y)).^2);
    r2 = 1 - ss_res / max(ss_tot, eps);
end

function [komp, osszes, utolso_iter, sorok_szama] = report_beolvas(fajl)
% Fluent report fájl beolvasása, ugyanúgy, mint a results.py.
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
            continue
        end
        [ertek, ~, hiba] = sscanf(s, '%f');
        if ~isempty(hiba) || isempty(ertek)
            continue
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
        if isempty(t), continue; end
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
