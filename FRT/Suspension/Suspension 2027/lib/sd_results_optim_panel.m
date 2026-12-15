function sd_results_optim_panel(parent_gl, res, apply_cb, export_opt_cb)
%SD_RESULTS_OPTIM_PANEL Optimalizalo rangsorolt dashboard + 2D Pareto-front abra.
%   X = Aero Platform Index (J_aero), Y = Abszolut Mechanikai Tapadas (A_RMS [kN/m])

    delete(parent_gl.Children);
    if isempty(res) || ~isfield(res, 'ranked') || isempty(res.ranked)
        uilabel(parent_gl, 'Text', 'Nincs optimalizálási eredmény.', 'HorizontalAlignment', 'center', 'FontSize', 13);
        return;
    end
    if nargin < 3, apply_cb = []; end
    if nargin < 4, export_opt_cb = []; end

    gl = uigridlayout(parent_gl, [3, 1]);
    gl.RowHeight = {40, '0.95x', '1.2x'};
    gl.Padding = [6 6 6 6]; gl.RowSpacing = 6;

    % Felso akciok sav
    bar = uigridlayout(gl, [1, 4]);
    bar.ColumnWidth = {'1x', 210, 240, 120}; bar.Padding = [0 2 0 2];
    pr_txt = '';
    if isfield(res, 'n_pruned'), pr_txt = sprintf(' (előszűrt: %d)', res.n_pruned); end
    lbl_info = uilabel(bar, 'Text', sprintf('Kész (%.1f s) | Megfelelő: %d / %d eset%s | Kattints egy sorra!', ...
        res.elapsed, res.n_feasible, res.n_cases, pr_txt), 'FontWeight', 'bold', 'FontSize', 12);
    btn_apply = uibutton(bar, 'push', 'Text', '↙ Átvétel 1. Lépésbe', ...
        'FontWeight', 'bold', 'BackgroundColor', [0.18 0.45 0.78], 'FontColor', 'w');
    btn_exp_opt = uibutton(bar, 'push', 'Text', '↗ MR Export Optimalization-be', ...
        'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w');
    lbl_sel = uilabel(bar, 'Text', 'Kiválasztva: Rang 1', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');

    % Rangsor tabla
    tbl_rank = uitable(gl, 'Data', res.summary_rows, 'ColumnName', res.summary_hdr, ...
        'RowName', {}, 'FontSize', 10, 'SelectionType', 'row');

    % Also resz: 3 panel — 2D Pareto-front | MR gorbek | Strukturalis atadas
    gl_bot = uigridlayout(gl, [1, 3]);
    gl_bot.ColumnWidth = {'1x', '1x', '1.15x'}; gl_bot.Padding = [0 0 0 0]; gl_bot.ColumnSpacing = 6;

    pnl_par = uipanel(gl_bot, 'Title', '2D Pareto-front: Aero Platform vs Mechanikai Tapadás', 'FontWeight', 'bold');
    gpar = uigridlayout(pnl_par, [1, 1]); gpar.Padding = [4 4 4 4];
    ax_par = uiaxes(gpar);

    pnl_mr = uipanel(gl_bot, 'Title', 'Kiválasztott rang Motion Ratio görbéi', 'FontWeight', 'bold');
    gmr = uigridlayout(pnl_mr, [1, 1]); gmr.Padding = [4 4 4 4];
    ax_mr = uiaxes(gmr);

    pnl_ho = uipanel(gl_bot, 'Title', 'Strukturális átadási adatlap', 'FontWeight', 'bold');
    gho = uigridlayout(pnl_ho, [1, 1]); gho.Padding = [4 4 4 4];
    tbl_ho = uitable(gho, 'RowName', {}, 'FontSize', 10);

    % Pareto adatok kinyerese
    nR = numel(res.ranked);
    px = zeros(1, nR); py = zeros(1, nR); pc = zeros(1, nR); pfeas = false(1, nR);
    for k = 1:nR
        ek = res.ranked(k).E;
        if isfield(ek, 'J_aero'), px(k) = ek.J_aero; else, px(k) = ek.M.phiF_deg; end
        if isfield(ek, 'ARMS_abs_mean'), py(k) = ek.ARMS_abs_mean / 1000; else, py(k) = ek.J; end
        pc(k) = ek.Rd.lag_deg;
        pfeas(k) = res.ranked(k).feas;
    end
    % Pareto-optimalis pontok keresese (min px, min py) a megfelelo megoldasok kozott
    par_mask = false(1, nR);
    cand_i = find(pfeas); if isempty(cand_i), cand_i = 1:nR; end
    for ii = cand_i
        dom = false;
        for jj = cand_i
            if jj ~= ii && px(jj) <= px(ii) && py(jj) <= py(ii) && (px(jj) < px(ii) || py(jj) < py(ii))
                dom = true; break;
            end
        end
        if ~dom, par_mask(ii) = true; end
    end

    sel_idx = 1;

    function show_rank(idx)
        idx = max(1, min(nR, idx));
        sel_idx = idx;
        rk = res.ranked(idx);
        lbl_sel.Text = sprintf('Kiválasztva: Rang %d', idx);

        % 1. Pareto-front rajzolasa
        cla(ax_par); hold(ax_par, 'on'); grid(ax_par, 'on');
        scatter(ax_par, px, py, 48, pc, 'filled', 'DisplayName', 'Megoldások');
        if any(par_mask)
            pi_idx = find(par_mask);
            [~, so] = sort(px(pi_idx));
            pi_idx = pi_idx(so);
            plot(ax_par, px(pi_idx), py(pi_idx), 'k--', 'LineWidth', 1.6, 'DisplayName', 'Pareto-front');
        end
        plot(ax_par, px(1), py(1), 'gp', 'MarkerSize', 13, 'MarkerFaceColor', [0.15 0.75 0.25], 'DisplayName', 'Rang 1');
        plot(ax_par, px(idx), py(idx), 'ro', 'MarkerSize', 11, 'LineWidth', 2.2, 'DisplayName', sprintf('Rang %d', idx));
        cb = colorbar(ax_par); cb.Label.String = 'Szlalom késés [deg]';
        xlabel(ax_par, 'Aero Platform Index J_{aero} (kisebb = stabilabb)');
        ylabel(ax_par, 'Abszolút A_{RMS} [kN/m] (kisebb = jobb tapadás)');
        title(ax_par, 'Kompromisszum: Aero Platform vs Tapadás');
        legend(ax_par, 'Location', 'best', 'FontSize', 7);

        % 2. MR gorbek
        cla(ax_mr); hold(ax_mr, 'on'); grid(ax_mr, 'on');
        mr = rk.mr_curves;
        plot(ax_mr, mr.x, mr.Spring_F, 'b-',  'LineWidth', 2.0, 'DisplayName', 'Front Rocker');
        plot(ax_mr, mr.x, mr.Spring_R, 'r-',  'LineWidth', 2.0, 'DisplayName', 'Rear Rocker');
        plot(ax_mr, mr.x, mr.ARB_F,    'b--', 'LineWidth', 1.6, 'DisplayName', 'Front ARB');
        plot(ax_mr, mr.x, mr.ARB_R,    'r--', 'LineWidth', 1.6, 'DisplayName', 'Rear ARB');
        xlabel(ax_mr, 'Kerékút Z [mm]'); ylabel(ax_mr, 'MR [-]');
        title(ax_mr, sprintf('Rang %d (F:%g/R:%g lb, J=%.3f)', idx, rk.cs.kF, rk.cs.kR, rk.E.J));
        legend(ax_mr, 'Location', 'best', 'FontSize', 8);

        % 3. Handover tabla
        tbl_ho.ColumnName = rk.handover_hdr;
        tbl_ho.Data = rk.handover_rows;
    end

    tbl_rank.CellSelectionCallback = @(~, evt) on_row_sel(evt);
    function on_row_sel(evt)
        if ~isempty(evt.Indices), show_rank(evt.Indices(1)); end
    end

    btn_apply.ButtonPushedFcn = @(~, ~) do_apply();
    function do_apply()
        if ~isempty(apply_cb)
            apply_cb(res.ranked(sel_idx));
            lbl_info.Text = sprintf('Rang %d átvéve az 1. Lépésbe!', sel_idx);
        end
    end

    btn_exp_opt.ButtonPushedFcn = @(~, ~) do_export();
    function do_export()
        if ~isempty(export_opt_cb)
            export_opt_cb(res.ranked(sel_idx));
            lbl_info.Text = sprintf('Rang %d MR Exceljei exportálva -> Optimalization/Inputs/Targets!', sel_idx);
        end
    end

    show_rank(1);
end
