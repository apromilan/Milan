function varargout = V2_Fig06_02_TravelBudget_NonlinearSpring(varargin)
%V2_FIG06_02_TRAVELBUDGET_NONLINEARSPRING  Interaktív Travel Budget és nemlineáris rugó + packer.
%   II. kötet, 6. fejezet (fig_v2_6_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 6.2. ábra';
    spec.filePrefix   = 'V2_Fig06_02_TravelBudget_Packer';
    spec.title        = 'Aero-platform Travel Budget és nemlineáris F_w(z_w), K_w(z_w)';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kw0',      'Alap kerékmerevség, K_{w,0}',     'N/mm', 'Kw0',  20,  75,  34.0, 8,  180, '%.1f', true); ...
        make_p('prog_pct', 'Progresszivitás, dK/dz',          '%/mm', 'prg',  0.0, 4.0, 1.5,  0,  10,  '%.2f', true); ...
        make_p('z_packer', 'Packer / Bump-stop küszöb, z_p',  'mm',   'zp',   8.0, 24.0,16.0, 2,  40,  '%.1f', true); ...
        make_p('K_packer', 'Packer végmerevség, K_{pack}',    'N/mm', 'Kpk',  40,  350, 180,  0,  800, '%.0f', true); ...
        make_p('h_budget', 'Stall rugóút-keret (h_0 - h_min)','mm',   'hBdg', 12,  30,  20.0, 5,  50,  '%.1f', false) ...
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

function r = eval_nl(p)
    r.zw = linspace(0, 28, 300);
    r.Kw_lin  = 46 * ones(size(r.zw));
    r.Fw_lin  = r.Kw_lin .* r.zw;
    r.Kw_prog = p.Kw0 * (1 + (p.prog_pct / 100) * r.zw) + ...
                p.K_packer * max(0, (r.zw - p.z_packer) / 12).^2;
    r.Fw_prog = cumtrapz(r.zw, r.Kw_prog);

    % Dynamic total travel vs speed (aero + braking + tire + bump margin)
    r.v_kmh = linspace(20, 120, 120);
    F_aero_w = 0.5 * 1.2 * 5.0 * (r.v_kmh/3.6).^2 * 0.25; % N per front corner
    F_brake  = 185; % N equivalent steady braking corner load
    F_bump   = 220; % N dynamic bump reserve
    F_tot    = F_aero_w + F_brake + F_bump;
    r.z_tot_prog = interp1(r.Fw_prog, r.zw, min(F_tot, max(r.Fw_prog)), 'linear', 'extrap') + F_aero_w / 103;
    r.z_tot_lin  = F_tot / 46 + F_aero_w / 103;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_nl(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_nl(ov.params);
        plot(ax1, r.v_kmh, r.z_tot_prog, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax2, 'left');
        plot(ax2, r.zw, r.Fw_prog/1000, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Travel budget vs speed
    plot(ax1, live.v_kmh, live.z_tot_lin, '--', 'Color', S.navy, 'LineWidth', 1.8, ...
        'DisplayName', 'Ref. lineáris (K_w = 46 N/mm)');
    plot(ax1, live.v_kmh, live.z_tot_prog, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális progresszív + packer');
    yline(ax1, p.h_budget, '--', 'Color', S.green, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Stall határ (\\Deltah = %.1f mm)', p.h_budget));
    xlabel(ax1, 'Sebesség, v [km/h]', 'FontWeight', 'bold');
    ylabel(ax1, 'Összesített berugózás (aero+fék+gumi+bukkanó) [mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Sebességfüggő aero-platform rugóút-büdzsé', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): Nonlinear F_w(z_w) & K_w(z_w)
    yyaxis(ax2, 'left');
    plot(ax2, live.zw, live.Fw_lin/1000,  '--', 'Color', S.navy, 'LineWidth', 1.7, 'DisplayName', 'F_w lineáris (46 N/mm)');
    plot(ax2, live.zw, live.Fw_prog/1000, '-',  'Color', S.red,  'LineWidth', 2.4, 'DisplayName', 'Aktuális F_w progresszív + packer');
    ylabel(ax2, 'Kerékerő, F_w [kN]', 'Color', S.navy, 'FontWeight', 'bold');
    ax2.YColor = S.navy;

    yyaxis(ax2, 'right');
    plot(ax2, live.zw, live.Kw_prog, ':', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'K_w(z_w) pillanatnyi merevség');
    ylabel(ax2, 'Kerékmerevség, K_w [N/mm]', 'Color', S.green, 'FontWeight', 'bold');
    ax2.YColor = S.green;

    xline(ax2, p.z_packer, '-.', 'Color', S.amber, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    xlabel(ax2, 'Kerék berugózás, z_w [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Nemlineáris F_w(z_w) és K_w(z_w) karakterisztika', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 28]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
end
