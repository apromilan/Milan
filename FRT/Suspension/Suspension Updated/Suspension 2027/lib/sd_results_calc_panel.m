function sd_results_calc_panel(parent_gl, res, get_ctx_cb)
%SD_RESULTS_CALC_PANEL Kompakt, duplikaciomentessitett Teljes Jarmu Analizis dashboard (6 logikai ful).
%   Minden eredeti SpringDamper_Calc.m diagramot tartalmaz, de a tervezesi lepesek szerint
%   csoportositva, duplikalt gorbek nelkul, a 5. fulon tengely- es nezetvalto gombokkal.

    delete(parent_gl.Children);
    if isempty(res)
        uilabel(parent_gl, 'Text', 'Kattints a "▶ Aktuális lépés futtatása" gombra a Teljes Jármű Analízishez!', ...
            'HorizontalAlignment', 'center', 'FontSize', 14);
        return;
    end
    if nargin < 3, get_ctx_cb = []; end

    tg = uitabgroup(parent_gl);
    M = res.M; E = res.E; X = res.X;
    R = res.roll; A = res.aero; Jk = res.jack; Tr = res.transient;
    xm = res.travel.x_mm; RF = res.travel.RF; RR = res.travel.RR;

    reg_names = {'Low Speed Rebound (LSR)', 'Low Speed Compression (LSC)', ...
                 'High Speed Rebound (HSR)', 'High Speed Compression (HSC)'};
    reg_short = {'LSR', 'LSC', 'HSR', 'HSC'};
    if isfield(res, 'regime_names'), reg_names = res.regime_names; end
    if isfield(res, 'regime_short'), reg_short = res.regime_short; end
    xi_tgt = [0.70 0.70; 0.70 0.70; 0.45 0.45; 0.45 0.45];
    if isfield(res, 'XI_TARGET'), xi_tgt = res.XI_TARGET; end

    col_reg = [0 0.45 0.74; 0.85 0.33 0.10; 0 0.45 0.74; 0.85 0.33 0.10];
    ls_reg  = {'-', '-', '--', '--'};
    pen_cap = 50;
    eqi = 1; if isfield(R, 'eq_idx'), eqi = R.eq_idx; end

    %% 3A. OSSZEFOGLALO, KORLATOK & ATADAS
    t1 = uitab(tg, 'Title', '3A. Összefoglaló & Átadás');
    g1 = uigridlayout(t1, [2, 2]);
    g1.RowHeight = {'1.1x', '1x'}; g1.ColumnWidth = {'1x', '1.15x'};
    g1.Padding = [6 6 6 6]; g1.RowSpacing = 6; g1.ColumnSpacing = 6;

    p_sum = uipanel(g1, 'Title', sprintf('Főbb eredmények (%s | %s)', res.model_type, res.timestamp), 'FontWeight', 'bold');
    p_sum.Layout.Row = 1; p_sum.Layout.Column = 1;
    gs = uigridlayout(p_sum, [1, 1]); gs.Padding = [4 4 4 4];
    feas_str = 'NEM'; if E.maxviol <= 1e-3, feas_str = 'IGEN ✓'; end
    sum_rows = {
        'Korlátok teljesülnek',        feas_str,                                       '-';
        'Célfüggvény J (aktuális)',    sprintf('%.4f (opt click: %.4f)', E.J, E.J_best_clicks), '-';
        'Max korlátsértés',            sprintf('%.4f', E.maxviol),                     '-';
        'Egyensúlyi dőlés (F / R)',    sprintf('%.3f / %.3f', M.phiF_deg, M.phiR_deg), 'deg';
        'Magic Number (MN / MD)',      sprintf('%.2f / %.2f', M.MN, M.MD),             '%';
        'TLTD (Első arány)',           sprintf('%.2f', M.TLTD),                        '%';
        'Ride frekvencia (F / R)',     sprintf('%.2f / %.2f', M.fF, M.fR),             'Hz';
        'Roll frekvencia / Dőlésgrad', sprintf('%.2f Hz | %.3f deg/g', M.f_roll, M.roll_grad), '-';
        'Jacking (a_lat mellett)',     sprintf('%.2f', 1000 * M.dh_jack),              'mm';
        'Geometriai terhelésátadás',   sprintf('%.1f', M.GEO_SHARE),                   '%';
        'Szlalom fáziskésés / zeta',   sprintf('%.2f deg | zeta=%.2f', E.Rd.lag_deg, E.Rd.zeta), '-';
        'Min hasmagasság (F / R)',     sprintf('%.1f / %.1f', X.h_min_F, X.h_min_R),   'mm';
        'Damper löket (F / R)',        sprintf('%.1f / %.1f', X.S_F, X.S_R),           'mm';
        'Stat. damper hossz (F / R)',  sprintf('%.1f / %.1f', X.L_stat_F, X.L_stat_R), 'mm';
        'Ajánlott click (F / R)',      sprintf('[%d %d %d %d] / [%d %d %d %d]', E.DF.click_best, E.DR.click_best), '1..6';
    };
    uitable(gs, 'Data', sum_rows, 'ColumnName', {'Mutató', 'Érték', 'Egység'}, ...
        'ColumnWidth', {190, '1x', 60}, 'RowName', {}, 'FontSize', 11);

    p_con = uipanel(g1, 'Title', 'Korlát-ellenőrzés (<= 0 megfelelő)', 'FontWeight', 'bold');
    p_con.Layout.Row = 1; p_con.Layout.Column = 2;
    gc = uigridlayout(p_con, [1, 1]); gc.Padding = [4 4 4 4];
    nc = numel(E.c);
    con_rows = cell(nc, 3);
    for k = 1:nc
        st_txt = 'OK'; if E.c(k) > 1e-3, st_txt = 'SÉRTÉS!'; end
        con_rows(k, :) = {E.cnames{k}, sprintf('%.4f', E.c(k)), st_txt};
    end
    uitable(gc, 'Data', con_rows, 'ColumnName', {'Korlát', 'Érték (c)', 'Állapot'}, ...
        'ColumnWidth', {'1x', 95, 80}, 'RowName', {}, 'FontSize', 11);

    p_ho = uipanel(g1, 'Title', 'Strukturális átadási adatlap (Stabilizátor / ARB / Z-bar)', 'FontWeight', 'bold');
    p_ho.Layout.Row = 2; p_ho.Layout.Column = [1 2];
    gho = uigridlayout(p_ho, [1, 1]); gho.Padding = [4 4 4 4];
    uitable(gho, 'Data', res.handover_rows, 'ColumnName', res.handover_hdr, 'RowName', {}, 'FontSize', 11);

    %% 3B. KANYARODAS, ROLL & JACKING (2x3)
    t2 = uitab(tg, 'Title', '3B. Kanyarodás, Roll & Jacking');
    g2 = uigridlayout(t2, [2, 3]); g2.Padding = [6 6 6 6];

    ax = uiaxes(g2); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, R.phi_deg, R.Kw_F / 1000, 'b-',  'LineWidth', 1.8, 'DisplayName', 'K_{wheel,F}');
    plot(ax, R.phi_deg, R.Kw_R / 1000, 'r--', 'LineWidth', 1.8, 'DisplayName', 'K_{wheel,R}');
    xline(ax, M.phiF_deg, 'k:', 'LineWidth', 1.4, 'DisplayName', sprintf('\\phi_{eq}=%.2f°', M.phiF_deg));
    xlabel(ax, '\phi_F [deg]'); ylabel(ax, 'K_{wheel} [kN/m]'); title(ax, 'Kerékmerevség Dőlésnél'); legend(ax, 'Location', 'best');

    ax = uiaxes(g2); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, R.phi_deg, R.MN, 'm-',  'LineWidth', 1.8, 'DisplayName', 'Magic Number');
    plot(ax, R.phi_deg, R.MD, 'k--', 'LineWidth', 1.5, 'DisplayName', 'Vázmerevséges MD');
    xline(ax, M.phiF_deg, 'k:', 'LineWidth', 1.4, 'HandleVisibility', 'off');
    yline(ax, R.MN(eqi),  'm:', 'LineWidth', 1.2, 'DisplayName', sprintf('MN=%.1f%%', R.MN(eqi)));
    xlabel(ax, '\phi_F [deg]'); ylabel(ax, '[%]'); title(ax, 'Magic Number & MD'); legend(ax, 'Location', 'best');

    ax = uiaxes(g2); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, R.phi_deg, R.TLTD, 'g-', 'LineWidth', 1.8, 'DisplayName', 'TLTD (Első %)');
    xline(ax, M.phiF_deg,  'k:', 'LineWidth', 1.4, 'HandleVisibility', 'off');
    yline(ax, R.TLTD(eqi), 'g:', 'LineWidth', 1.2, 'DisplayName', sprintf('TLTD=%.1f%%', R.TLTD(eqi)));
    xlabel(ax, '\phi_F [deg]'); ylabel(ax, 'TLTD [%]'); title(ax, 'Teljes Átterhelődés-eloszlás'); legend(ax, 'Location', 'best');

    ax = uiaxes(g2); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, R.phi_deg, R.f_roll, 'c-', 'LineWidth', 1.8, 'DisplayName', 'f_{roll}');
    if isfield(R, 'f_ride_F')
        plot(ax, R.phi_deg, R.f_ride_F, 'b--', 'LineWidth', 1.4, 'DisplayName', 'f_{ride,F}');
        plot(ax, R.phi_deg, R.f_ride_R, 'r--', 'LineWidth', 1.4, 'DisplayName', 'f_{ride,R}');
    end
    xline(ax, M.phiF_deg, 'k:', 'LineWidth', 1.4, 'HandleVisibility', 'off');
    xlabel(ax, '\phi_F [deg]'); ylabel(ax, 'Frekvencia [Hz]'); title(ax, 'Roll & Ride Frekvencia Dőlésnél'); legend(ax, 'Location', 'best');

    ax = uiaxes(g2); grid(ax, 'on');
    if isfield(Jk, 'h_CG_dyn_mm')
        plot(ax, Jk.alat_g, Jk.h_CG_dyn_mm, 'b-', 'LineWidth', 2);
        ylabel(ax, 'Dinamikus h_{CG} [mm]');
    else
        plot(ax, Jk.alat_g, Jk.dh_mm, 'b-', 'LineWidth', 2);
        ylabel(ax, '\Delta h_{jack} [mm]');
    end
    xlabel(ax, 'Oldalgyorsulás [G]'); title(ax, 'Jacking: Dinamikus Súlypontmagasság');

    ax = uiaxes(g2); grid(ax, 'on');
    plot(ax, Jk.alat_g, Jk.dh_mm, 'r-', 'LineWidth', 2);
    xlabel(ax, 'Oldalgyorsulás [G]'); ylabel(ax, '\Delta h_{jack} [mm]'); title(ax, 'Jacking Emelkedés vs Oldalgyorsulás');

    %% 3C. AERODINAMIKA & TRANZIENS (2x3)
    t3 = uitab(tg, 'Title', '3C. Aerodinamika & Tranziens');
    g3 = uigridlayout(t3, [2, 3]); g3.Padding = [6 6 6 6];

    ax = uiaxes(g3); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, A.v_kmh, A.h_F_mm, 'b-',  'LineWidth', 1.8, 'DisplayName', 'Első');
    plot(ax, A.v_kmh, A.h_R_mm, 'r--', 'LineWidth', 1.8, 'DisplayName', 'Hátsó');
    yline(ax, res.cfg.H_MIN_MM, 'k:', 'LineWidth', 1.2, 'DisplayName', sprintf('Min=%.0f mm', res.cfg.H_MIN_MM));
    xlabel(ax, 'v [km/h]'); ylabel(ax, 'Hasmagasság [mm]'); title(ax, 'Aero Hasmagasság'); legend(ax, 'Location', 'best');

    ax = uiaxes(g3); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, A.v_kmh, A.F_down_tot, 'k-',  'LineWidth', 1.8, 'DisplayName', 'Összes');
    plot(ax, A.v_kmh, A.F_down_F,   'b-',  'LineWidth', 1.4, 'DisplayName', 'Első');
    plot(ax, A.v_kmh, A.F_down_R,   'r--', 'LineWidth', 1.4, 'DisplayName', 'Hátsó');
    xlabel(ax, 'v [km/h]'); ylabel(ax, 'Leszorítóerő [N]'); title(ax, sprintf('Leszorítóerő (CLA=%.1f)', res.cfg.CLA)); legend(ax, 'Location', 'best');

    ax = uiaxes(g3); hold(ax, 'on'); grid(ax, 'on');
    if isfield(A, 'K_heave_F_v')
        plot(ax, A.v_kmh, A.K_heave_F_v/1000, 'b-',  'LineWidth', 1.8, 'DisplayName', 'Első');
        plot(ax, A.v_kmh, A.K_heave_R_v/1000, 'r--', 'LineWidth', 1.8, 'DisplayName', 'Hátsó');
    end
    xlabel(ax, 'v [km/h]'); ylabel(ax, 'K_{heave} [N/mm]'); title(ax, 'Heave Merevség Munkapontban'); legend(ax, 'Location', 'best');

    ax = uiaxes(g3); hold(ax, 'on'); grid(ax, 'on');
    if isfield(A, 'dh_F_mm')
        plot(ax, A.v_kmh, A.dh_F_mm, 'b-',  'LineWidth', 1.8, 'DisplayName', 'Első \Delta h');
        plot(ax, A.v_kmh, A.dh_R_mm, 'r--', 'LineWidth', 1.8, 'DisplayName', 'Hátsó \Delta h');
    end
    xlabel(ax, 'v [km/h]'); ylabel(ax, '\Delta h [mm]'); title(ax, 'Aero Süllyedés'); legend(ax, 'Location', 'best');

    ax = uiaxes(g3); hold(ax, 'on'); grid(ax, 'on');
    if isfield(Tr, 'dFz_geom_F')
        plot(ax, Tr.t, Tr.dFz_geom_F,  'b-',  'LineWidth', 1.8, 'DisplayName', 'F Geom \Delta F_z');
        plot(ax, Tr.t, Tr.dFz_geom_R,  'b--', 'LineWidth', 1.5, 'DisplayName', 'R Geom \Delta F_z');
        plot(ax, Tr.t, Tr.dFz_elast_F, 'r-',  'LineWidth', 1.8, 'DisplayName', 'F Elaszt \Delta F_z');
        plot(ax, Tr.t, Tr.dFz_elast_R, 'r--', 'LineWidth', 1.5, 'DisplayName', 'R Elaszt \Delta F_z');
    end
    xlabel(ax, 'Idő [s]'); ylabel(ax, '\Delta F_z [N]'); title(ax, 'Tranziens Geometriai vs Elasztikus'); legend(ax, 'Location', 'best', 'FontSize', 7);

    ax = uiaxes(g3); hold(ax, 'on'); grid(ax, 'on');
    if isfield(Tr, 'TLTD_t')
        plot(ax, Tr.t, Tr.TLTD_t, 'g-',  'LineWidth', 1.8, 'DisplayName', 'TLTD(t)');
        plot(ax, Tr.t, Tr.MN_t,   'm-.', 'LineWidth', 1.8, 'DisplayName', 'MN(t)');
        yline(ax, M.TLTD, 'g:', 'LineWidth', 1.3, 'HandleVisibility', 'off');
        yline(ax, M.MD,   'm:', 'LineWidth', 1.3, 'HandleVisibility', 'off');
    end
    xlabel(ax, 'Idő [s]'); ylabel(ax, 'Arány [%]'); title(ax, 'Tranziens TLTD(t) & MN(t)'); legend(ax, 'Location', 'best');

    %% 3D. KEREKUT & CSILLAPITAS DOLESNEL (2x4 — nulla duplikacio!)
    t4 = uitab(tg, 'Title', '3D. Kerékút & Roll Csillapítás');
    g4 = uigridlayout(t4, [2, 4]); g4.Padding = [6 6 6 6];

    % Felso sor: Kerekut alapok (MR, K_wheel, f_ride + Flat-Ride, xi_opt & c_opt)
    ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, xm, RF.MR, 'b-', 'LineWidth', 1.8, 'DisplayName', 'Első');
    plot(ax, xm, RR.MR, 'r--', 'LineWidth', 1.8, 'DisplayName', 'Hátsó');
    xlabel(ax, 'x [mm]'); ylabel(ax, 'MR [-]'); title(ax, 'Motion Ratio MR(x)'); legend(ax, 'Location', 'best');

    ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, xm, RF.K_wheel/1000, 'b-', 'LineWidth', 1.8, 'DisplayName', 'Első');
    plot(ax, xm, RR.K_wheel/1000, 'r--', 'LineWidth', 1.8, 'DisplayName', 'Hátsó');
    xlabel(ax, 'x [mm]'); ylabel(ax, 'K_{wheel} [N/mm]'); title(ax, 'Kerékmerevség K_{wheel}(x)'); legend(ax, 'Location', 'best');

    ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, xm, RF.f_ride, 'b-', 'LineWidth', 1.8, 'DisplayName', 'f_{ride,F}');
    plot(ax, xm, RR.f_ride, 'r--', 'LineWidth', 1.8, 'DisplayName', 'f_{ride,R}');
    yyaxis(ax, 'right');
    plot(ax, xm, RR.f_ride ./ RF.f_ride, 'k:', 'LineWidth', 1.6, 'DisplayName', 'Flat-Ride R/F');
    ylabel(ax, 'R/F arány [-]'); yyaxis(ax, 'left');
    xlabel(ax, 'x [mm]'); ylabel(ax, 'f_{ride} [Hz]'); title(ax, 'Ride Freq & Flat-Ride Arány'); legend(ax, 'Location', 'best', 'FontSize', 7);

    ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, xm, RF.xi_opt, 'b-', 'LineWidth', 1.8, 'DisplayName', '\xi_{opt} F');
    plot(ax, xm, RR.xi_opt, 'r--', 'LineWidth', 1.8, 'DisplayName', '\xi_{opt} R');
    if isfield(RF, 'c_opt')
        yyaxis(ax, 'right');
        plot(ax, xm, RF.c_opt, 'b:', 'LineWidth', 1.3, 'DisplayName', 'c_{opt} F');
        plot(ax, xm, RR.c_opt, 'r:', 'LineWidth', 1.3, 'DisplayName', 'c_{opt} R');
        ylabel(ax, 'c_{opt} [Ns/m]'); yyaxis(ax, 'left');
    end
    xlabel(ax, 'x [mm]'); ylabel(ax, '\xi_{opt} [-]'); title(ax, 'Optimális \xi_{opt} & c_{opt}(x)'); legend(ax, 'Location', 'best', 'FontSize', 7);

    % Also sor: Csillapitas dolesnel (Heave xi F/R, Heave C, Roll C, zeta_roll)
    if isfield(R, 'xi_F')
        ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
        for r = 1:4
            plot(ax, R.phi_deg, R.xi_F(r,:), ls_reg{r}, 'Color', col_reg(r,:), 'LineWidth', 1.6, 'DisplayName', ['F ' reg_short{r}]);
            plot(ax, R.phi_deg, R.xi_R(r,:), ':',       'Color', col_reg(r,:), 'LineWidth', 1.3, 'HandleVisibility', 'off');
        end
        xline(ax, M.phiF_deg, 'k:', 'HandleVisibility', 'off');
        xlabel(ax, '\phi_F [deg]'); ylabel(ax, '\xi [-]'); title(ax, 'Heave \xi Dőlésnél (F=teli, R=pont)'); legend(ax, 'Location', 'best', 'FontSize', 7);

        ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
        plot(ax, R.phi_deg, R.C_heave_LS_F, 'b-',  'LineWidth', 1.6, 'DisplayName', 'F LS');
        plot(ax, R.phi_deg, R.C_heave_HS_F, 'b--', 'LineWidth', 1.6, 'DisplayName', 'F HS');
        plot(ax, R.phi_deg, R.C_heave_LS_R, 'r-',  'LineWidth', 1.6, 'DisplayName', 'R LS');
        plot(ax, R.phi_deg, R.C_heave_HS_R, 'r--', 'LineWidth', 1.6, 'DisplayName', 'R HS');
        xlabel(ax, '\phi_F [deg]'); ylabel(ax, 'C_{heave} [Ns/m]'); title(ax, 'Heave Csillapítás (2 kerék)'); legend(ax, 'Location', 'best', 'FontSize', 7);

        ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
        plot(ax, R.phi_deg, R.C_roll_LS_F,   'b-',  'LineWidth', 1.4, 'DisplayName', 'F LS');
        plot(ax, R.phi_deg, R.C_roll_LS_R,   'r-',  'LineWidth', 1.4, 'DisplayName', 'R LS');
        plot(ax, R.phi_deg, R.C_roll_LS_tot, 'k-',  'LineWidth', 2.0, 'DisplayName', 'Össz LS');
        plot(ax, R.phi_deg, R.C_roll_HS_tot, 'k--', 'LineWidth', 1.8, 'DisplayName', 'Össz HS');
        xlabel(ax, '\phi_F [deg]'); ylabel(ax, 'C_{roll} [Nms/rad]'); title(ax, 'Roll Csillapítás'); legend(ax, 'Location', 'best', 'FontSize', 7);

        ax = uiaxes(g4); hold(ax, 'on'); grid(ax, 'on');
        plot(ax, R.phi_deg, R.zeta_roll_LS, 'm-',  'LineWidth', 1.8, 'DisplayName', 'Low speed');
        plot(ax, R.phi_deg, R.zeta_roll_HS, 'm--', 'LineWidth', 1.8, 'DisplayName', 'High speed');
        xline(ax, M.phiF_deg, 'k:', 'HandleVisibility', 'off');
        xlabel(ax, '\phi_F [deg]'); ylabel(ax, '\zeta_{roll} [-]'); title(ax, 'Roll Damping Ratio'); legend(ax, 'Location', 'best');
    end

    %% 3E. DAMPER CLICK & A_RMS MATRIX (1 kompakt ful gombos nezetvalasszal 8 kulon ful helyett!)
    t5 = uitab(tg, 'Title', '3E. Damper Click & A_RMS');
    g5 = uigridlayout(t5, [2, 1]); g5.RowHeight = {38, '1x'}; g5.Padding = [6 6 6 6]; g5.RowSpacing = 6;

    bar5 = uigridlayout(g5, [1, 7]);
    bar5.ColumnWidth = {65, 130, 65, 130, 130, 145, 175}; bar5.Padding = [0 2 0 2]; bar5.ColumnSpacing = 6;
    uilabel(bar5, 'Text', 'Tengely:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    sw_ax = uiswitch(bar5, 'Items', {'Első', 'Hátsó'}, 'Value', 'Első');
    uilabel(bar5, 'Text', 'Nézet:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    btn_v1 = uibutton(bar5, 'push', 'Text', 'Relatív Csill. (xi)', 'FontWeight', 'bold');
    btn_v2 = uibutton(bar5, 'push', 'Text', 'A_RMS Görbék');
    btn_v3 = uibutton(bar5, 'push', 'Text', 'A_RMS Hőtérkép');
    btn_v4 = uibutton(bar5, 'push', 'Text', 'Optimális Clickek & Tábla');

    g5_body = uigridlayout(g5, [1, 1]); g5_body.Padding = [0 0 0 0];
    cur_view = 1;

    sw_ax.ValueChangedFcn  = @(~, ~) draw_damper_view(cur_view);
    btn_v1.ButtonPushedFcn = @(~, ~) draw_damper_view(1);
    btn_v2.ButtonPushedFcn = @(~, ~) draw_damper_view(2);
    btn_v3.ButtonPushedFcn = @(~, ~) draw_damper_view(3);
    btn_v4.ButtonPushedFcn = @(~, ~) draw_damper_view(4);

    function draw_damper_view(vw)
        cur_view = vw;
        btns = {btn_v1, btn_v2, btn_v3, btn_v4};
        for bi = 1:4
            if bi == vw
                btns{bi}.FontWeight = 'bold';
                btns{bi}.BackgroundColor = [0.18 0.45 0.78]; btns{bi}.FontColor = 'w';
            else
                btns{bi}.FontWeight = 'normal';
                btns{bi}.BackgroundColor = [0.94 0.94 0.94]; btns{bi}.FontColor = 'k';
            end
        end

        delete(g5_body.Children);
        is_rear = strcmp(sw_ax.Value, 'Hátsó');
        if is_rear
            Rx = RR; cl_sel = res.S.clickR; xit = xi_tgt(:, 2); ax_nm = 'Hátsó';
        else
            Rx = RF; cl_sel = res.S.clickF; xit = xi_tgt(:, 1); ax_nm = 'Első';
        end

        if vw == 1
            gd = uigridlayout(g5_body, [2, 2]); gd.Padding = [2 2 2 2];
            for r = 1:4
                ax = uiaxes(gd); hold(ax, 'on'); grid(ax, 'on');
                for c = 1:6
                    lw = 1.0; clr = [0.65 0.65 0.65];
                    if c == cl_sel(r), lw = 2.4; clr = [0 0.45 0.74]; end
                    plot(ax, xm, squeeze(Rx.xi_actual(r, c, :)), 'LineWidth', lw, 'Color', clr, 'DisplayName', sprintf('Cl %d', c));
                end
                plot(ax, xm, Rx.xi_opt, 'k--', 'LineWidth', 1.8, 'DisplayName', '\xi_{opt}');
                yline(ax, xit(r), 'r:', 'LineWidth', 1.5, 'DisplayName', 'Cél \xi');
                xlabel(ax, 'x [mm]'); ylabel(ax, '\xi [-]');
                title(ax, sprintf('%s — %s (Click %d)', ax_nm, reg_names{r}, cl_sel(r)));
                legend(ax, 'Location', 'best', 'NumColumns', 2, 'FontSize', 7);
            end
        elseif vw == 2
            gd = uigridlayout(g5_body, [2, 2]); gd.Padding = [2 2 2 2];
            for r = 1:4
                ax = uiaxes(gd); hold(ax, 'on'); grid(ax, 'on');
                for c = 1:6
                    lw = 1.0; clr = [0.65 0.65 0.65];
                    if c == cl_sel(r), lw = 2.4; clr = [0.85 0.33 0.10]; end
                    plot(ax, xm, squeeze(Rx.ARMS(r, c, :)), 'LineWidth', lw, 'Color', clr, 'DisplayName', sprintf('Cl %d', c));
                end
                plot(ax, xm, Rx.ARMS_opt, 'k--', 'LineWidth', 1.8, 'DisplayName', 'Min A_{RMS}');
                xlabel(ax, 'x [mm]'); ylabel(ax, 'A_{RMS} [N]');
                title(ax, sprintf('%s — %s (Click %d)', ax_nm, reg_names{r}, cl_sel(r)));
                legend(ax, 'Location', 'best', 'NumColumns', 2, 'FontSize', 7);
            end
        elseif vw == 3
            gd = uigridlayout(g5_body, [2, 2]); gd.Padding = [2 2 2 2];
            for r = 1:4
                ax = uiaxes(gd); hold(ax, 'on');
                imagesc(ax, xm, 1:6, squeeze(Rx.ARMS_pen(r, :, :)));
                set(ax, 'YDir', 'normal'); colormap(ax, 'parula'); clim(ax, [0 pen_cap]);
                cb = colorbar(ax); cb.Label.String = 'A_{RMS} többlet [%]';
                plot(ax, xm, Rx.best_arms(r, :), 'w.', 'MarkerSize', 10, 'DisplayName', 'A_{RMS} opt');
                plot(ax, xm, Rx.best_tgt(r, :),  'ro', 'MarkerSize', 4, 'LineWidth', 1, 'DisplayName', 'Cél \xi opt');
                yline(ax, cl_sel(r), 'm--', 'LineWidth', 1.8, 'DisplayName', 'Beállított');
                xlim(ax, [min(xm) max(xm)]); ylim(ax, [0.5 6.5]); yticks(ax, 1:6);
                xlabel(ax, 'x [mm]'); ylabel(ax, 'Click'); title(ax, sprintf('%s — %s', ax_nm, reg_names{r}));
                if r == 1, legend(ax, 'Location', 'northoutside', 'Orientation', 'horizontal', 'FontSize', 7); end
            end
        else
            gd = uigridlayout(g5_body, [2, 1]); gd.RowHeight = {'1x', '1x'}; gd.Padding = [2 2 2 2];
            gt = uigridlayout(gd, [1, 4]); gt.Padding = [0 0 0 0];
            for r = 1:4
                ax = uiaxes(gt); hold(ax, 'on'); grid(ax, 'on');
                stairs(ax, xm, Rx.best_arms(r, :), 'b-',  'LineWidth', 1.8, 'DisplayName', 'A_{RMS}');
                stairs(ax, xm, Rx.best_tgt(r, :),  'r--', 'LineWidth', 1.8, 'DisplayName', 'Cél \xi');
                yline(ax, cl_sel(r), 'm:', 'LineWidth', 1.8, 'DisplayName', 'Beállított');
                ylim(ax, [0.5 6.5]); yticks(ax, 1:6); xlabel(ax, 'x [mm]'); ylabel(ax, 'Click');
                title(ax, sprintf('%s — %s', ax_nm, reg_short{r}));
                if r == 1, legend(ax, 'Location', 'best', 'FontSize', 7); end
            end
            cn = {'x [mm]', 'MR', 'f_ride [Hz]', 'xi_opt', 'LSR cél', 'LSR A_RMS', 'LSC cél', 'LSC A_RMS', ...
                  'HSR cél', 'HSR A_RMS', 'HSC cél', 'HSC A_RMS'};
            tbl_pos = -30:5:30;
            idx = arrayfun(@(p) find_nearest(xm, p), tbl_pos);
            data = [xm(idx).', round(Rx.MR(idx).', 3), round(Rx.f_ride(idx).', 2), round(Rx.xi_opt(idx).', 2)];
            for r = 1:4
                data = [data, Rx.best_tgt(r, idx).', Rx.best_arms(r, idx).']; %#ok<AGROW>
            end
            uitable(gd, 'Data', sd_fmt3(data), 'ColumnName', cn, 'RowName', {}, 'FontSize', 10);
        end
    end
    draw_damper_view(1);

    %% 3F. SETUP OSSZEHASONLITO (GUISetup)
    if ~isempty(get_ctx_cb)
        t6 = uitab(tg, 'Title', '3F. Setup Összehasonlító');
        g6 = uigridlayout(t6, [1, 1]); g6.Padding = [2 2 2 2];
        sd_comparator_panel(g6, get_ctx_cb);
    end
end

function ii = find_nearest(vec, val)
    [~, ii] = min(abs(vec - val));
end
