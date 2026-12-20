function api = sd_concept_panel(parent_gl, get_ctx_cb, status_cb)
%SD_CONCEPT_PANEL 2. LEPES: Koncepcio & Elomeretezes (RC, Rugo/MR Terkep, A_RMS).
%   Minden szamolas kozvetlenul az 1. lepes bemeneteibol indul ki, felesleges legordulok nelkul.

    delete(parent_gl.Children);
    tg = uitabgroup(parent_gl);

    %% ==================== 2A. ROLL CENTER & GLT TERVEZO ====================
    t_rc = uitab(tg, 'Title', '2A. Roll Center & GLT Tervező');
    g_rc = uigridlayout(t_rc, [2, 1]); g_rc.RowHeight = {42, '1x'}; g_rc.Padding = [6 6 6 6]; g_rc.RowSpacing = 6;

    b_rc = uigridlayout(g_rc, [1, 9]);
    b_rc.ColumnWidth = {85, 85, 85, 85, 75, 85, 85, 85, 130}; b_rc.Padding = [0 2 0 2]; b_rc.ColumnSpacing = 5;
    uilabel(b_rc, 'Text', 'Erőkar [m]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_dp = uieditfield(b_rc, 'text', 'Value', '0.05 0.25');
    uilabel(b_rc, 'Text', 'GLT [%]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_glt = uieditfield(b_rc, 'text', 'Value', '4 95');
    uilabel(b_rc, 'Text', 'RC F [m]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_rcf = uieditfield(b_rc, 'text', 'Value', '0.06 0.13');
    uilabel(b_rc, 'Text', 'RC R [m]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_rcr = uieditfield(b_rc, 'text', 'Value', '0.08 0.14');
    uibutton(b_rc, 'push', 'Text', '▶ RC Számítás', 'FontWeight', 'bold', ...
        'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) run_rc());

    g_rc_body = uigridlayout(g_rc, [1, 1]); g_rc_body.Padding = [0 0 0 0];
    uilabel(g_rc_body, 'Text', 'Kattints a "▶ RC Számítás" gombra (az 1. lépés járműadatait és aktuális RC-jét használja).', ...
        'HorizontalAlignment', 'center', 'FontSize', 13);

    %% ==================== 2B. RUGO, MR & HANGOLASI TERKEP ====================
    t_fs = uitab(tg, 'Title', '2B. Rugó, MR & Hangolási Térkép');
    g_fs = uigridlayout(t_fs, [2, 1]); g_fs.RowHeight = {42, '1x'}; g_fs.Padding = [6 6 6 6]; g_fs.RowSpacing = 6;

    b_fs = uigridlayout(g_fs, [1, 9]);
    b_fs.ColumnWidth = {65, 115, 75, 80, 95, 85, 85, 85, 145}; b_fs.Padding = [0 2 0 2]; b_fs.ColumnSpacing = 5;
    uilabel(b_fs, 'Text', 'Tengely:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    sw_fs = uiswitch(b_fs, 'Items', {'Front', 'Rear'}, 'Value', 'Front', 'ValueChangedFcn', @(~, ~) run_fs());
    uilabel(b_fs, 'Text', 'MR sáv:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_mr = uieditfield(b_fs, 'text', 'Value', '0.5 2.0');
    uilabel(b_fs, 'Text', 'Rugó sáv [lb]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_km = uieditfield(b_fs, 'text', 'Value', '100 600');
    uilabel(b_fs, 'Text', 'c sáv [Ns/m]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_cm = uieditfield(b_fs, 'text', 'Value', '1000 5000');
    uibutton(b_fs, 'push', 'Text', '▶ Térkép Frissítés', 'FontWeight', 'bold', ...
        'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) run_fs());

    g_fs_body = uigridlayout(g_fs, [1, 1]); g_fs_body.Padding = [0 0 0 0];
    uilabel(g_fs_body, 'Text', 'Kattints a "▶ Térkép Frissítés" gombra (az 1. lépés MR, rugó és damper adataiból).', ...
        'HorizontalAlignment', 'center', 'FontSize', 13);

    %% ==================== 2C. NEGYEDJARMU A_RMS & OPTIM ====================
    t_ar = uitab(tg, 'Title', '2C. Negyedjármű A_RMS & Optim');
    g_ar = uigridlayout(t_ar, [2, 1]); g_ar.RowHeight = {42, '1x'}; g_ar.Padding = [6 6 6 6]; g_ar.RowSpacing = 6;

    b_ar = uigridlayout(g_ar, [1, 7]);
    b_ar.ColumnWidth = {65, 115, 110, 125, 150, 185, '1x'}; b_ar.Padding = [0 2 0 2]; b_ar.ColumnSpacing = 6;
    uilabel(b_ar, 'Text', 'Tengely:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    sw_ar = uiswitch(b_ar, 'Items', {'Front', 'Rear'}, 'Value', 'Front');
    uilabel(b_ar, 'Text', 'c sweep [Ns/m]:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    ed_cv = uieditfield(b_ar, 'text', 'Value', '300:300:3900');
    uibutton(b_ar, 'push', 'Text', '▶ Átviteli fv & A_RMS', 'FontWeight', 'bold', ...
        'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) run_arms_freq());
    uibutton(b_ar, 'push', 'Text', '★ A_RMS fmincon Optimum', 'FontWeight', 'bold', ...
        'BackgroundColor', [0.18 0.45 0.78], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) run_arms_opt());
    uilabel(b_ar, 'Text', 'Minden adat (m1, m2, K, MR, click, xi_cél) az 1. lépésből!', 'FontSize', 10, 'FontColor', [0.4 0.45 0.5]);

    g_ar_body = uigridlayout(g_ar, [1, 1]); g_ar_body.Padding = [0 0 0 0];
    uilabel(g_ar_body, 'Text', 'Válaszd az Átviteli fv & A_RMS vagy az A_RMS fmincon Optimum gombot.', ...
        'HorizontalAlignment', 'center', 'FontSize', 13);

    api.run_active = @run_active_subtab;

    function run_active_subtab()
        sel = tg.SelectedTab;
        if sel == t_rc
            run_rc();
        elseif sel == t_fs
            run_fs();
        else
            run_arms_freq();
        end
    end

    function run_rc()
        ctx = get_ctx_cb();
        dp  = parse2(ed_dp.Value,  [0.05 0.25]);
        glt = parse2(ed_glt.Value, [4 95]);
        rcf = parse2(ed_rcf.Value, [0.06 0.13]);
        rcr = parse2(ed_rcr.Value, [0.08 0.14]);
        op = struct('RC_F_sweep', [-0.010 0.150], 'RC_R_sweep', [0.030 0.150], ...
            'd_perp_min', dp(1), 'd_perp_max', dp(2), ...
            'filt_GLT', glt, 'filt_dperp', dp, 'filt_RC_F', rcf, 'filt_RC_R', rcr);
        res = sd_run_quarter_tools().rc_sweep(ctx.cfg, op);
        sd_results_tools_panel(g_rc_body, res);
        status_cb(sprintf('RC & GLT kész (%d találat | Bemeneti RC: %.3f/%.3f mm -> GLT=%.3f%%)', ...
            size(res.matches, 1), res.cur_RC_F_mm, res.cur_RC_R_mm, res.cur_GLT), [0.15 0.55 0.25]);
    end

    function run_fs()
        ctx = get_ctx_cb();
        mr_r = parse2(ed_mr.Value, [0.5 2.0]);
        km   = parse2(ed_km.Value, [100 600]);
        cm   = parse2(ed_cm.Value, [1000 5000]);
        op = struct('axle', sw_fs.Value, 'MR_min', mr_r(1), 'MR_max', mr_r(2), ...
            'K_map_min', km(1), 'K_map_max', km(2), 'c_map_min', cm(1), 'c_map_max', cm(2));
        res = sd_run_quarter_tools().freq_sweep(ctx.cfg, ctx.C_mat, ctx.mr_curves, op);
        sd_results_tools_panel(g_fs_body, res);
        status_cb(sprintf('Hangolási térkép kész (%s | Bemenet: f_ride=%.3f Hz, xi=%.3f)', ...
            sw_fs.Value, res.test_f_ride, res.test_xi), [0.15 0.55 0.25]);
    end

    function run_arms_freq()
        ctx = get_ctx_cb();
        cv = str2num(ed_cv.Value); %#ok<ST2NM>
        if isempty(cv), cv = 300:300:3900; end
        op = struct('axle', sw_ar.Value, 'c_vec', cv);
        res = sd_run_quarter_tools().arms_freq(ctx.cfg, ctx.C_mat, ctx.mr_curves, op);
        sd_results_tools_panel(g_ar_body, res);
        status_cb(sprintf('A_RMS átviteli fv kész (%s | f_saját = %.3f / %.3f Hz)', ...
            sw_ar.Value, res.f_eig(1), res.f_eig(2)), [0.15 0.55 0.25]);
    end

    function run_arms_opt()
        ctx = get_ctx_cb();
        op = struct('axle', sw_ar.Value, 'MR_min', 0.5, 'MR_max', 1.5, ...
            'K_min', 100, 'K_max', 2000, 'c_min', 500, 'c_max', 10000);
        res = sd_run_quarter_tools().arms_optim(ctx.cfg, ctx.C_mat, ctx.mr_curves, op);
        sd_results_tools_panel(g_ar_body, res);
        status_cb(sprintf('A_RMS Optimum kész (%s | f_ride=%.3f Hz, MR=%.3f, K=%.3f lb/in)', ...
            sw_ar.Value, res.f_ride_opt, res.MR_opt, res.K_opt), [0.15 0.55 0.25]);
    end
end

function v = parse2(str, def)
    nums = str2num(char(string(str))); %#ok<ST2NM>
    if numel(nums) >= 2 && all(isfinite(nums(1:2))), v = nums(1:2); else, v = def; end
end
