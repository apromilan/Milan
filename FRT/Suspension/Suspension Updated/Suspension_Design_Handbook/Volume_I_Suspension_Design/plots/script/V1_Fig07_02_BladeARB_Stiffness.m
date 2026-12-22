function varargout = V1_Fig07_02_BladeARB_Stiffness(varargin)
%V1_FIG07_02_BLADEARB_STIFFNESS  Interaktív forgatható pengés (blade-adjustable) ARB karakterisztika.
%   I. kötet, 7. fejezet (fig_7_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 7.2. ábra';
    spec.filePrefix   = 'V1_Fig07_02_BladeARB';
    spec.title        = 'Forgatható pengés (blade-adjustable) ARB karakterisztika';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('K_bar',    'Torziós rúd merevsége, K_{bar}',  'N/mm', 'Kbar', 60,   350,  180,   10,  1000,'%.0f', true); ...
        make_p('b_blade',  'Penge vastagsága, b',             'mm',   'b',    2.0,  8.0,  4.0,   1.0, 20.0,'%.1f', true); ...
        make_p('h_blade',  'Penge magassága, h',              'mm',   'h',    12.0, 35.0, 22.0,  5.0, 60.0,'%.1f', true); ...
        make_p('L_arm',    'Penge karhossza, L_{arm}',        'mm',   'Larm', 45.0, 120.0,75.0,  20,  250, '%.1f', true); ...
        make_p('E_GPa',    'Rugalmassági modulus, E',         'GPa',  'E',    70,   220,  210,   40,  400, '%.0f', false); ...
        make_p('K_target', 'Cél ARB merevség, K_{ARB,cél}',   'N/mm', 'Ktgt', 40,   250,  130.8, 10,  500, '%.1f', false) ...
    ];

    spec.drawFn = @draw_figure;

    if nargout > 0
        varargout{1} = ihb_launch(spec, varargin{:});
    else
        ihb_launch(spec, varargin{:});
    end
end

function d = make_p(name, label, unit, shortTag, mn, mx, def, hMin, hMax, fmt, isKey)
    d = struct('name', name, 'label', label, 'unit', unit, 'shortTag', shortTag, ...
        'min', mn, 'max', mx, 'default', def, ...
        'hardMin', hMin, 'hardMax', hMax, 'displayFmt', fmt, 'isKey', isKey);
end

function r = eval_blade(p)
    r.al = linspace(0, 90, 200);
    E_MPa = p.E_GPa * 1e3; % N/mm^2
    I_min = p.h_blade * (p.b_blade^3) / 12;
    I_max = p.b_blade * (p.h_blade^3) / 12;
    I_eff = I_min * cosd(r.al).^2 + I_max * sind(r.al).^2;
    r.K_arm = 3 * E_MPa * I_eff / (p.L_arm^3); % N/mm per blade
    r.K_tot = 1 ./ (1 / p.K_bar + 2 ./ r.K_arm); % N/mm total series
    % Equivalent axle roll stiffness contribution (T=1.20 m, T^2/4 convention)
    r.K_phi = 0.25 * (r.K_tot * 1000) * (1.20^2) * (pi / 180); % Nm/deg
    r.ratio_hi_lo = max(r.K_tot) / max(min(r.K_tot), 1e-6);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_blade(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_blade(ov.params);
        plot(ax1, r.al, r.K_tot, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.al, r.K_phi, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Series K_ARB(alpha)
    plot(ax1, live.al, live.K_tot, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális K_{ARB}(\\alpha) (tartomány: %.1f×)', live.ratio_hi_lo));
    yline(ax1, p.K_bar, '--', 'Color', S.red, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Torziós rúd K_{bar} = %.0f N/mm', p.K_bar));
    yline(ax1, p.K_target, ':', 'Color', S.green, 'LineWidth', 1.7, ...
        'DisplayName', sprintf('Célmerevség (%.1f N/mm)', p.K_target));
    xlabel(ax1, 'Penge elfordítási szög, \alpha [°] (0° = puha, 90° = kemény)', 'FontWeight', 'bold');
    ylabel(ax1, 'Eredő ARB merevség, K_{ARB} [N/mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Forgatható pengés ARB merevség-karakterisztika', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southeast', 'FontSize', 8.0);

    % Subplot (b): Roll stiffness contribution K_phi,ARB(alpha)
    plot(ax2, live.al, live.K_phi, '-', 'Color', S.blue, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális ARB roll-merevség K_{\phi,ARB}(\alpha)');
    xlabel(ax2, 'Penge elfordítási szög, \alpha [°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Tengely roll-merevség hozzájárulás, K_{\phi,ARB} [Nm/°]', 'FontWeight', 'bold');
    title(ax2, 'b) Penge-szög hatása a tengely roll-merevségére (T = 1.20 m)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southeast', 'FontSize', 8.2);
end
