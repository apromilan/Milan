function varargout = V3_Fig04_01_Hydraulic_RIC_Impedance(varargin)
%V3_FIG04_01_HYDRAULIC_RIC_IMPEDANCE  Interaktív hidraulikus R-I-C impedancia-spektrum és fázis.
%   III. kötet, 4. fejezet (fig_v3_4_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 4.1. ábra';
    spec.filePrefix   = 'V3_Fig04_01_Hydraulic_RIC_Imped';
    spec.title        = 'Hidraulikus R–I–C impedancia-spektrum |Z_H(f)| és fázis';
    spec.chapterRef   = 'III. kötet, 4. fejezet — Hidraulikus csővezeték R–I–C impedancia-analógiája';
    spec.overview     = [ ...
        'Ez az ábra a hidraulikusan összekapcsolt futómű (HIS) csővezetékét és akkumulátor-kamráját soros ' ...
        'hidraulikus R–I–C impedancia-hálózatként (Z_H(j\omega) = R_H + j\omega I_H + 1/(j\omega C_H)) elemzi. ' ...
        'A bal oldali (a) log-log diagram az impedancia abszolút értékét és az I_H–C_H folyadékoszlop-rezonanciát ' ...
        '(f_{res}) mutatja; a jobb oldali (b) diagram pedig a nyomás–térfogatáram fázisszöget (\angle Z_H) ábrázolja ' ...
        'a kapacitív (-90°, alacsony frekvencia) és inertanciális (+90°, nagy frekvencia) tartomány között.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('R_H_G', 'Hidraulikus ellenállás, R_H',   'GPa·s/m³',  'RH', 0.3, 6.0, 1.6, 0.05, 25.0, '%.2f', true, ...
            'A csővezeték és fojtás lamináris/lokális áramlási ellenállása (Hagen–Poiseuille: R_H = 128\cdot\eta_{oil} L_{pipe}/(\pi d_{pipe}^4)), amely a rezonanciavölgy padlóját szabja meg.', ...
            'Megemelkedik az impedancia-padló (a) és kisimul a fázisátmenet (b): jobban csillapítja a folyadékoszlop-rezonanciát, viszont növeli a parazita csillapítást és olajmelegedést.', ...
            'Mélyebb, élesebb rezonanciavölgy és meredekebb (-90° \rightarrow +90°) fázisugrás jelenik meg f_{res}-nél (nagy minőségi tényezőjű, csillapítatlan nyomáslengés).', ...
            'Tipikus FS HIS csővezeték (d = 6–8 mm, L = 1.5–2.5 m): R_H = 0.8–3.0 GPa·s/m³; referencia: 1.60 GPa·s/m³.'); ...
        make_p('I_H_M', 'Hidraulikus inertancia, I_H',   '10^7 kg/m^4','IH', 1.0, 15.0, 5.4, 0.2, 60.0, '%.2f', true, ...
            'A csővezetékben mozgó olajoszlop tehetetlensége (I_H = \rho_{oil} L_{pipe}/A_{pipe}), amely nagy frekvencián lineárisan növeli az impedanciát (\omega I_H).', ...
            'Lefelé tolódik a piros f_{res} = 1/(2\pi\sqrt{I_H C_H}) rezonanciafrekvencia a kerék-hop sáv (12–20 Hz) felé, és nő a nagyfrekvenciás cső-ellenállás (a hosszú, vékony cső „elzár” nagy frekvencián).', ...
            'Felfelé, a hasznos futómű-sáv fölé tolódik f_{res} (rövid, vastagabb csővezeték előnye), megőrizve a tiszta hidraulikus csatolást.', ...
            'FS HIS csövezésnél cél, hogy f_{res} > 25–30 Hz maradjon (I_H = 2–8 × 10^7 kg/m^4); referencia: 5.40 × 10^7 kg/m^4.'); ...
        make_p('C_H_p', 'Hidraulikus kapacitás, C_H',    'p m³/Pa',   'CH', 2.0, 25.0, 8.0, 0.5, 100.0,'%.1f', true, ...
            'A rendszer hidraulikus rugalmassága (C_H = V/\beta_{eff} × 10^{-12} m³/Pa), amelyet az olaj kompresszibilitása, a tömlők tágulása és a bezárt levegő határoz meg.', ...
            'Lefelé tolódik az f_{res} rezonancia és a zöld kapacitív ág (1/(\omega C_H)): lágyabb, „szivacsosabb” lesz a hidraulikus összekötés (pl. gumitömlő vagy rossz légtelenítés hatása).', ...
            'Merevebb PTFE/acél csővezetékkel és vákuumos légtelenítéssel csökken C_H, ami felfelé tolja f_{res}-t és pontosabb, késésmentes nyomásátvitelt ad.', ...
            'Acélfonatos PTFE tömlőkkel FS HIS körben tipikusan 4–12 × 10^{-12} m³/Pa; referencia: 8.0 p m³/Pa.') ...
    ];

    spec.drawFn = @draw_figure;

    if nargout > 0
        varargout{1} = ihb_launch(spec, varargin{:});
    else
        ihb_launch(spec, varargin{:});
    end
end

function d = make_p(name, label, unit, shortTag, mn, mx, def, hMin, hMax, fmt, isKey, desc, effUp, effDn, fsNote)
    d = struct('name', name, 'label', label, 'unit', unit, 'shortTag', shortTag, ...
        'min', mn, 'max', mx, 'default', def, ...
        'hardMin', hMin, 'hardMax', hMax, 'displayFmt', fmt, 'isKey', isKey, ...
        'description', desc, 'effect_up', effUp, 'effect_down', effDn, 'fs_note', fsNote);
end

function r = eval_ric(p)
    r.f = logspace(-0.5, 2.2, 400);
    w   = 2 * pi * r.f;
    RH  = p.R_H_G * 1e9;
    IH  = p.I_H_M * 1e7;
    CH  = p.C_H_p * 1e-12;
    Z   = RH + 1j * w * IH + 1 ./ (1j * w * CH);
    r.Z_mag = abs(Z) / 1e9;
    r.Z_cap = abs(1 ./ (1j * w * CH)) / 1e9;
    r.Z_ind = abs(1j * w * IH) / 1e9;
    r.Z_ph  = rad2deg(angle(Z));
    r.f_res = 1 / (2 * pi * sqrt(IH * CH));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_ric(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_ric(ov.params);
        loglog(ax1, r.f, r.Z_mag, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        semilogx(ax2, r.f, r.Z_ph, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % (a) Magnitude |Z_H(f)|
    loglog(ax1, live.f, live.Z_mag, '-',  'Color', S.navy,  'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális |Z_H(f)| (f_{res}=%.1f Hz)', live.f_res));
    loglog(ax1, live.f, live.Z_cap, '--', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'Kapacitív ág 1/(\omega C_H)');
    loglog(ax1, live.f, live.Z_ind, ':',  'Color', S.red,   'LineWidth', 1.8, 'DisplayName', 'Inertancia ág (\omega I_H)');
    yline(ax1, p.R_H_G, '-.', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', sprintf('Ellenállás-padló R_H=%.2f', p.R_H_G));
    xline(ax1, live.f_res, ':', 'Color', S.red, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    set(ax1, 'XScale', 'log', 'YScale', 'log');
    xlabel(ax1, 'Gerjesztési frekvencia, f [Hz]', 'FontWeight', 'bold');
    ylabel(ax1, 'Hidraulikus impedancia, |Z_H(f)| [GPa·s/m³]', 'FontWeight', 'bold');
    title(ax1, 'a) R–I–C impedancia amplitúdó-spektrum', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0.3 150]); ylim(ax1, [0.2 150]);
    legend(ax1, 'Location', 'north', 'FontSize', 7.6);

    % (b) Phase angle(Z_H(f))
    semilogx(ax2, live.f, live.Z_ph, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Fázisszög (f_{res}=%.1f Hz)', live.f_res));
    yline(ax2, 0, '--', 'Color', S.slate, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    xline(ax2, live.f_res, ':', 'Color', S.red, 'LineWidth', 1.4, ...
        'DisplayName', sprintf('I_H–C_H rezonancia (%.1f Hz)', live.f_res));
    set(ax2, 'XScale', 'log');
    xlabel(ax2, 'Gerjesztési frekvencia, f [Hz]', 'FontWeight', 'bold');
    ylabel(ax2, 'Impedancia fázisszög, \angle Z_H(f) [°]', 'FontWeight', 'bold');
    title(ax2, 'b) R–I–C impedancia fázis-karakterisztika', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.3 150]); ylim(ax2, [-95 95]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
end
