function api = sd_comparator_panel(parent_gl, get_context_cb)
%SD_COMPARATOR_PANEL Tobbszoros Setup Osszehasonlito (GUISetup.m modernizalt verzioja).
%   A valodi sd_run_calc fizikai motort hasznalja az aktualis verziozott MR gorbekkel!

    delete(parent_gl.Children);
    gl = uigridlayout(parent_gl, [1, 2]);
    gl.ColumnWidth = {295, '1x'}; gl.Padding = [6 6 6 6]; gl.ColumnSpacing = 8;

    % --- Bal panel: Setup parameterek + lista ---
    pnl_l = uipanel(gl, 'Title', 'Setup Összehasonlító (GUISetup)', 'FontWeight', 'bold', 'FontSize', 12);
    g_l = uigridlayout(pnl_l, [10, 2]);
    g_l.RowHeight = {28, 28, 28, 28, 28, 28, 34, 22, '1x', 32};
    g_l.ColumnWidth = {145, '1x'};
    g_l.Padding = [8 8 8 8]; g_l.RowSpacing = 5;

    init_ctx = get_context_cb();
    icfg = init_ctx.cfg;

    uilabel(g_l, 'Text', 'Első Főrugó [lbs/in]:', 'FontWeight', 'bold');
    ed_kF = uieditfield(g_l, 'numeric', 'Value', icfg.K_spring_F);

    uilabel(g_l, 'Text', 'Hátsó Főrugó [lbs/in]:', 'FontWeight', 'bold');
    ed_kR = uieditfield(g_l, 'numeric', 'Value', icfg.K_spring_R);

    uilabel(g_l, 'Text', 'Első ARB [N/m]:', 'FontWeight', 'bold');
    ed_aF = uieditfield(g_l, 'numeric', 'Value', icfg.K_ARB_F);

    uilabel(g_l, 'Text', 'Hátsó ARB [N/m]:', 'FontWeight', 'bold');
    ed_aR = uieditfield(g_l, 'numeric', 'Value', icfg.K_ARB_R);

    uilabel(g_l, 'Text', 'Első Click [1..6]:', 'FontWeight', 'bold');
    ed_cF = uieditfield(g_l, 'text', 'Value', char(string(icfg.CLICK_F)));

    uilabel(g_l, 'Text', 'Hátsó Click [1..6]:', 'FontWeight', 'bold');
    ed_cR = uieditfield(g_l, 'text', 'Value', char(string(icfg.CLICK_R)));

    btn_add = uibutton(g_l, 'push', 'Text', '+ Futtatás & Hozzáadás', ...
        'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w');
    btn_add.Layout.Column = [1 2];

    lbl_lst = uilabel(g_l, 'Text', 'Eltárolt setupok (több kijelölhető):', 'FontWeight', 'bold');
    lbl_lst.Layout.Column = [1 2];

    lb_setups = uilistbox(g_l, 'Items', {}, 'Multiselect', 'on');
    lb_setups.Layout.Column = [1 2];

    btn_del = uibutton(g_l, 'push', 'Text', 'Kijelöltek törlése', ...
        'BackgroundColor', [0.75 0.22 0.22], 'FontColor', 'w');
    btn_del.Layout.Column = [1 2];

    % --- Jobb panel: 4 testreszabhato plot ---
    g_r = uigridlayout(gl, [2, 2]); g_r.Padding = [0 0 0 0]; g_r.RowSpacing = 6; g_r.ColumnSpacing = 6;

    dom.Roll.X   = 'Dőlésszög [deg]';
    dom.Roll.Y   = {'Magic Number (%)', 'Vázmerevséges MN / MD (%)', 'TLTD (%)', 'Roll Frekvencia (Hz)', 'Roll Merevség F (Nm/deg)', 'Roll Merevség R (Nm/deg)'};
    dom.Travel.X = 'Kerékút [mm]';
    dom.Travel.Y = {'Motion Ratio F', 'Motion Ratio R', 'Ride Frekvencia F (Hz)', 'Ride Frekvencia R (Hz)', 'Optimum A_RMS F', 'Optimum A_RMS R'};
    dom.Aero.X   = 'Sebesség [km/h]';
    dom.Aero.Y   = {'Első Hasmagasság (mm)', 'Hátsó Hasmagasság (mm)', 'Leszorítóerő (N)'};
    xOpts = {dom.Roll.X, dom.Travel.X, dom.Aero.X};
    defX  = [1, 1, 2, 3];
    defY  = [1, 3, 3, 1];

    plots = struct('ddX', {}, 'ddY', {}, 'ax', {});
    for i = 1:4
        p = uipanel(g_r, 'Title', sprintf('Grafikon %d', i), 'FontWeight', 'bold');
        gp = uigridlayout(p, [2, 1]); gp.RowHeight = {28, '1x'}; gp.Padding = [4 4 4 4]; gp.RowSpacing = 4;
        gbar = uigridlayout(gp, [1, 4]); gbar.ColumnWidth = {22, '0.8x', 22, '1x'}; gbar.Padding = [0 0 0 0];
        uilabel(gbar, 'Text', 'X:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
        ddX = uidropdown(gbar, 'Items', xOpts, 'Value', xOpts{defX(i)}, 'FontSize', 10);
        uilabel(gbar, 'Text', 'Y:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
        if defX(i) == 1, yIt = dom.Roll.Y; elseif defX(i) == 2, yIt = dom.Travel.Y; else, yIt = dom.Aero.Y; end
        ddY = uidropdown(gbar, 'Items', yIt, 'Value', yIt{defY(i)}, 'FontSize', 10);
        ax  = uiaxes(gp);
        plots(i).ddX = ddX; plots(i).ddY = ddY; plots(i).ax = ax;
        ddX.ValueChangedFcn = @(~, ~) onXChanged(i);
        ddY.ValueChangedFcn = @(~, ~) updatePlots();
    end

    saved_res   = {};
    saved_names = {};

    btn_add.ButtonPushedFcn = @(~, ~) addSetup();
    btn_del.ButtonPushedFcn = @(~, ~) delSelected();
    lb_setups.ValueChangedFcn = @(~, ~) updatePlots();

    api.add_current = @addSetup;

    function onXChanged(idx)
        xv = plots(idx).ddX.Value;
        if strcmp(xv, dom.Roll.X), yIt = dom.Roll.Y;
        elseif strcmp(xv, dom.Travel.X), yIt = dom.Travel.Y;
        else, yIt = dom.Aero.Y; end
        plots(idx).ddY.Items = yIt;
        plots(idx).ddY.Value = yIt{1};
        updatePlots();
    end

    function addSetup()
        ctx = get_context_cb();
        cfg = ctx.cfg;
        cfg.K_spring_F = ed_kF.Value;
        cfg.K_spring_R = ed_kR.Value;
        cfg.K_ARB_F    = ed_aF.Value;
        cfg.K_ARB_R    = ed_aR.Value;
        cfg.CLICK_F    = ed_cF.Value;
        cfg.CLICK_R    = ed_cR.Value;

        r = sd_run_calc(cfg, ctx.C_mat, ctx.mr_curves, ctx.model_type, 'Comparator', false);
        nm = sprintf('#%d | F%g/R%g | ARB %gk/%gk', numel(saved_res)+1, ...
            cfg.K_spring_F, cfg.K_spring_R, round(cfg.K_ARB_F/1000), round(cfg.K_ARB_R/1000));
        saved_res{end+1}   = r;
        saved_names{end+1} = nm;
        lb_setups.Items = saved_names;
        lb_setups.Value = saved_names;
        updatePlots();
    end

    function delSelected()
        sel = lb_setups.Value;
        if isempty(sel), return; end
        keep = ~ismember(saved_names, sel);
        saved_res   = saved_res(keep);
        saved_names = saved_names(keep);
        lb_setups.Items = saved_names;
        if ~isempty(saved_names), lb_setups.Value = saved_names(end); end
        updatePlots();
    end

    function updatePlots()
        sel = lb_setups.Value;
        if ischar(sel), sel = {sel}; end
        sel_idx = find(ismember(saved_names, sel));
        for i = 1:4
            ax = plots(i).ax;
            xNm = plots(i).ddX.Value;
            yNm = plots(i).ddY.Value;
            cla(ax); hold(ax, 'on'); grid(ax, 'on');
            xlabel(ax, xNm); ylabel(ax, yNm); title(ax, yNm, 'FontWeight', 'bold');
            if isempty(sel_idx), legend(ax, 'off'); continue; end
            for k = 1:numel(sel_idx)
                r = saved_res{sel_idx(k)};
                [xd, yd] = extractXY(r, xNm, yNm);
                plot(ax, xd, yd, 'LineWidth', 1.8, 'DisplayName', saved_names{sel_idx(k)});
            end
            legend(ax, 'Location', 'best');
        end
    end
end

function [xd, yd] = extractXY(r, xNm, yNm)
    if contains(xNm, 'Dőlésszög'), xd = r.roll.phi_deg;
    elseif contains(xNm, 'Kerékút'), xd = r.travel.x_mm;
    else, xd = r.aero.v_kmh; end

    switch yNm
        case 'Magic Number (%)',            yd = r.roll.MN;
        case 'Vázmerevséges MN / MD (%)',   yd = r.roll.MD;
        case 'TLTD (%)',                    yd = r.roll.TLTD;
        case 'Roll Frekvencia (Hz)',        yd = r.roll.f_roll;
        case 'Roll Merevség F (Nm/deg)',    yd = r.roll.K_roll_F * pi/180;
        case 'Roll Merevség R (Nm/deg)',    yd = r.roll.K_roll_R * pi/180;
        case 'Motion Ratio F',              yd = r.travel.RF.MR;
        case 'Motion Ratio R',              yd = r.travel.RR.MR;
        case 'Ride Frekvencia F (Hz)',      yd = r.travel.RF.f_ride;
        case 'Ride Frekvencia R (Hz)',      yd = r.travel.RR.f_ride;
        case 'Optimum A_RMS F',             yd = r.travel.RF.ARMS_opt;
        case 'Optimum A_RMS R',             yd = r.travel.RR.ARMS_opt;
        case 'Első Hasmagasság (mm)',       yd = r.aero.h_F_mm;
        case 'Hátsó Hasmagasság (mm)',      yd = r.aero.h_R_mm;
        case 'Leszorítóerő (N)',            yd = r.aero.F_down_tot;
        otherwise, yd = zeros(size(xd));
    end
end
