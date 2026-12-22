function varargout = V1_Fig01_03_YawInertia_Breakdown(varargin)
%V1_FIG01_03_YAWINERTIA_BREAKDOWN  Interaktív legyezési tehetetlenségi nyomaték (I_zz) megoszlás.
%   I. kötet, 1. fejezet (fig_1_3) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 1.3. ábra';
    spec.filePrefix   = 'V1_Fig01_03_YawInertia';
    spec.title        = 'Legyezési tehetetlenségi nyomaték (I_{zz}) megoszlás';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('m_NSM',     'Sarok rugózatlan tömeg, m_{NSM}', 'kg',  'mNSM', 6.0,  15.0, 10.45, 2.0, 25.0, '%.2f', true); ...
        make_p('L',         'Tengelytáv, L',                   'm',   'L',    1.525,1.70, 1.54,  1.2, 2.2,  '%.3f', true); ...
        make_p('T',         'Nyomtáv, T',                      'm',   'T',    1.05, 1.35, 1.20,  0.8, 1.8,  '%.2f', true); ...
        make_p('I_chassis', 'Váz + Aero inercia, I_{ch}',      'kg·m²','Ich', 15.0, 45.0, 28.5,  5.0, 80.0, '%.1f', true); ...
        make_p('r_inboard', 'Inboard damper sugár, r_{in}',    'm',   'rIn',  0.40, 0.80, 0.65,  0.2, 1.0,  '%.2f', false); ...
        make_p('r_outboard','Outboard damper sugár, r_{out}',  'm',   'rOut', 0.65, 1.00, 0.81,  0.3, 1.2,  '%.2f', false) ...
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

function draw_figure(axList, p, ~, S)
    ax1 = axList(1);
    ax2 = axList(2);
    hold(ax1, 'on');
    hold(ax2, 'on');

    % Exact 4*m_NSM*((L/2)^2 + (T/2)^2)
    I_nsm = 4 * p.m_NSM * ((p.L/2)^2 + (p.T/2)^2);
    I_bat = 11.2;
    I_drv = 14.5;
    I_inv = 6.0;
    vals  = [I_nsm, p.I_chassis, I_bat, I_drv, I_inv];
    I_tot = sum(vals);

    cats = categorical({'4× Sarki NSM', 'Váz + Aero', 'Akkumulátor', 'Pilóta', 'Inverter/Hajtás'});
    cats = reordercats(cats, {'4× Sarki NSM', 'Váz + Aero', 'Akkumulátor', 'Pilóta', 'Inverter/Hajtás'});
    b = bar(ax1, cats, vals, 0.58, 'FaceColor', 'flat');
    b.CData = [S.red; S.navy; S.green; S.amber; S.slate];
    for k = 1:numel(vals)
        text(ax1, k, vals(k) + max(vals)*0.04, sprintf('%.1f kg·m²\n(%.0f%%)', vals(k), vals(k)/I_tot*100), ...
            'HorizontalAlignment', 'center', 'FontName', S.font, 'FontSize', 9.0, ...
            'FontWeight', 'bold', 'Color', S.slate);
    end
    ylabel(ax1, 'Legyezési inercia hozzájárulás, \DeltaI_{zz} [kg·m²]', 'FontWeight', 'bold');
    title(ax1, sprintf('a) Komponensek hozzájárulása (I_{zz,tot} = %.1f kg·m²)', I_tot), ...
        'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax1, [0, max(vals) * 1.24]);

    % Panel (b): Inboard vs Outboard damper I_zz (Rouelle 2015 scaling: I ~ m * r^2)
    I_in  = 20.3 * (p.r_inboard / 0.65)^2;
    I_out = 31.2 * (p.r_outboard / 0.81)^2;
    pct_diff = (I_out / max(I_in, 1e-6) - 1) * 100;

    c2 = categorical({sprintf('Inboard Pushrod (r=%.2f m)', p.r_inboard), ...
                      sprintf('Közvetlen / Outboard (r=%.2f m)', p.r_outboard)});
    c2 = reordercats(c2, {sprintf('Inboard Pushrod (r=%.2f m)', p.r_inboard), ...
                          sprintf('Közvetlen / Outboard (r=%.2f m)', p.r_outboard)});
    b2 = bar(ax2, c2, [I_in, I_out], 0.45, 'FaceColor', 'flat');
    b2.CData = [S.green; S.red];
    text(ax2, 1, I_in + max(I_in, I_out)*0.04, sprintf('%.1f kg·m² (alap)', I_in), ...
        'HorizontalAlignment', 'center', 'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold', 'Color', S.green);
    text(ax2, 2, I_out + max(I_in, I_out)*0.04, sprintf('%.1f kg·m² (%+.0f%%)', I_out, pct_diff), ...
        'HorizontalAlignment', 'center', 'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold', 'Color', S.red);
    ylabel(ax2, '4 lengéscsillapító I_{zz} hozzájárulása [kg·m²]', 'FontWeight', 'bold');
    title(ax2, 'b) Lengéscsillapító-elhelyezés hatása (Rouelle, 2015)', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [0, max(I_in, I_out) * 1.22]);
end
