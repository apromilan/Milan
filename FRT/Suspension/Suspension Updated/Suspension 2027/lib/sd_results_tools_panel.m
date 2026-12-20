function sd_results_tools_panel(parent_gl, res)
%SD_RESULTS_TOOLS_PANEL Eredmeny dashboard a DamperSetups, ARMS_Freq, ARMS_Optim,
%   FreqSweep es RC_Sweep modulokhoz.

    delete(parent_gl.Children);
    if isempty(res)
        uilabel(parent_gl, 'Text', 'Futtasd az aktuális modult az eredmények megjelenítéséhez.', ...
            'HorizontalAlignment', 'center', 'FontSize', 13);
        return;
    end

    switch res.kind
        case 'DamperSetups'
            render_damper_setups(parent_gl, res);
        case 'ARMS_Freq'
            render_arms_freq(parent_gl, res);
        case 'ARMS_Optim'
            render_arms_optim(parent_gl, res);
        case 'FreqSweep'
            render_freq_sweep(parent_gl, res);
        case 'RCSweep'
            render_rc_sweep(parent_gl, res);
    end
end

function render_damper_setups(parent_gl, res)
    tg = uitabgroup(parent_gl);

    % Tab 1: Target MR + Optimum xi vs f_ride
    t1 = uitab(tg, 'Title', 'Target MR & Optimum xi');
    g1 = uigridlayout(t1, [1, 2]); g1.Padding = [6 6 6 6];
    ax1 = uiaxes(g1); hold(ax1, 'on'); grid(ax1, 'on');
    plot(ax1, res.x_wheel_mm, res.MR_in_F,     'b-',  'LineWidth', 2.0, 'DisplayName', sprintf('Front Bemeneti MR (0=%.3f)', res.MR_F_fix));
    plot(ax1, res.x_wheel_mm, res.MR_in_R,     'r-',  'LineWidth', 2.0, 'DisplayName', sprintf('Rear Bemeneti MR (0=%.3f)', res.MR_R_fix));
    plot(ax1, res.x_wheel_mm, res.MR_target_F, 'b--', 'LineWidth', 1.4, 'DisplayName', sprintf('Front Cél MR (0=%.3f)', res.MR_F_for_tgt));
    plot(ax1, res.x_wheel_mm, res.MR_target_R, 'r--', 'LineWidth', 1.4, 'DisplayName', sprintf('Rear Cél MR (0=%.3f)', res.MR_R_for_tgt));
    xlabel(ax1, 'Kerékút [mm]'); ylabel(ax1, 'Motion Ratio [-]'); title(ax1, 'Bemeneti vs Progresszív Cél MR Görbék'); legend(ax1, 'Location', 'best');

    ax2 = uiaxes(g1); hold(ax2, 'on'); grid(ax2, 'on');
    plot(ax2, res.F.f_ride, res.F.xi_opt, '-bo', 'LineWidth', 1.8, 'DisplayName', 'Front opt \xi (min A_{RMS})');
    plot(ax2, res.R.f_ride, res.R.xi_opt, '-rs', 'LineWidth', 1.8, 'DisplayName', 'Rear opt \xi (min A_{RMS})');
    xlabel(ax2, 'Ride Frequency [Hz]'); ylabel(ax2, 'Optimum \xi [-]'); title(ax2, 'Optimum \xi vs Ride Frequency'); legend(ax2, 'Location', 'best');

    % Tab 2: Front Damper Clicks
    t2 = uitab(tg, 'Title', 'Első Tengely Damper Mátrix');
    plot_4_regimes(t2, res.F, res.K_spring_vec, res.xi_target, res.regime_names, sprintf('Front (MR=%.3f)', res.MR_F_fix));

    % Tab 3: Rear Damper Clicks
    t3 = uitab(tg, 'Title', 'Hátsó Tengely Damper Mátrix');
    xi_r_t = res.xi_target;
    if isfield(res, 'xi_target_R'), xi_r_t = res.xi_target_R; end
    plot_4_regimes(t3, res.R, res.K_spring_vec, xi_r_t, res.regime_names, sprintf('Rear (MR=%.3f)', res.MR_R_fix));

    % Tab 4: Ajanlott kattintasok tablazat
    t4 = uitab(tg, 'Title', 'Ajánlott Kattintások Táblázat');
    g4 = uigridlayout(t4, [1, 1]); g4.Padding = [6 6 6 6];
    ns = numel(res.K_spring_vec);
    rows = cell(ns, 7);
    for k = 1:ns
        rows(k, :) = {res.K_spring_vec(k), ...
            sprintf('%.3f Hz', res.F.f_ride(k)), sprintf('[%d %d %d %d]', res.F.best_tgt(:, k)), sprintf('[%d %d %d %d]', res.F.best_arms(:, k)), ...
            sprintf('%.3f Hz', res.R.f_ride(k)), sprintf('[%d %d %d %d]', res.R.best_tgt(:, k)), sprintf('[%d %d %d %d]', res.R.best_arms(:, k))};
    end
    uitable(g4, 'Data', rows, 'ColumnName', {'Rugó [lbs/in]', 'F f_ride', 'F Click (Target)', 'F Click (A_RMS)', ...
        'R f_ride', 'R Click (Target)', 'R Click (A_RMS)'}, 'RowName', {}, 'FontSize', 11);
end

function plot_4_regimes(tab, ax_res, K_vec, xi_tgt, reg_names, pfx)
    g = uigridlayout(tab, [2, 2]); g.Padding = [6 6 6 6];
    cols = lines(numel(K_vec));
    for r = 1:4
        ax = uiaxes(g); hold(ax, 'on'); grid(ax, 'on');
        yline(ax, xi_tgt(r), 'k:', 'LineWidth', 2, 'DisplayName', sprintf('Target=%.3f', xi_tgt(r)));
        for k = 1:numel(K_vec)
            plot(ax, 1:6, squeeze(ax_res.xi_act(r, :, k)), '-o', 'Color', cols(k,:), 'LineWidth', 1.4, ...
                'DisplayName', sprintf('%g lb/in', K_vec(k)));
        end
        title(ax, [pfx ' — ' reg_names{r}]); xlabel(ax, 'Click (1..6)'); ylabel(ax, '\xi [-]');
        if r == 1, legend(ax, 'Location', 'northeast', 'FontSize', 8); end
    end
end

function render_arms_freq(parent_gl, res)
    g = uigridlayout(parent_gl, [2, 2]); g.Padding = [6 6 6 6];

    ax1 = uiaxes(g); ax1.Layout.Row = 1; ax1.Layout.Column = [1 2];
    hold(ax1, 'on'); grid(ax1, 'on');
    cols = lines(numel(res.c_vec));
    for i = 1:numel(res.c_vec)
        plot(ax1, res.f, res.A_f_mat(i, :), 'Color', cols(i,:), 'LineWidth', 1.4, ...
            'DisplayName', sprintf('\\xi=%.3f | c=%g', res.xi_vec(i), res.c_vec(i)));
    end
    xlim(ax1, [0 25]);
    xlabel(ax1, 'f [Hz]'); ylabel(ax1, 'A(f) [N/m]');
    title(ax1, sprintf('Normálerő Átviteli Függvény (f_{saját} = %.3f Hz, %.3f Hz)', res.f_eig(1), res.f_eig(2)));
    legend(ax1, 'Location', 'northeast');

    ax2 = uiaxes(g); ax2.Layout.Row = 2; ax2.Layout.Column = 1;
    plot(ax2, res.c_vec, res.A_RMS_vec, '-ko', 'LineWidth', 1.8); hold(ax2, 'on'); grid(ax2, 'on');
    if isfield(res, 'c_act'), xline(ax2, res.c_act, 'r--', 'LineWidth', 1.5, 'DisplayName', sprintf('Aktuális c=%.3f', res.c_act)); end
    xlabel(ax2, 'c_{damper} [Ns/m]'); ylabel(ax2, 'A_{RMS}'); title(ax2, 'A_{RMS} vs Csillapítás (c)');

    ax3 = uiaxes(g); ax3.Layout.Row = 2; ax3.Layout.Column = 2;
    plot(ax3, res.xi_vec, res.A_RMS_vec, '-bo', 'LineWidth', 1.8); hold(ax3, 'on'); grid(ax3, 'on');
    if isfield(res, 'xi_act'), xline(ax3, res.xi_act, 'r--', 'LineWidth', 1.5, 'DisplayName', sprintf('Aktuális \\xi=%.3f', res.xi_act)); end
    xlabel(ax3, '\xi [-]'); ylabel(ax3, 'A_{RMS}'); title(ax3, 'A_{RMS} vs Relatív Csillapítás (\xi)');
end

function render_arms_optim(parent_gl, res)
    g = uigridlayout(parent_gl, [1, 2]); g.ColumnWidth = {'0.85x', '1.35x'}; g.Padding = [6 6 6 6];
    rows = {
        'Maximális Ride Frequency',   sprintf('%.3f Hz', res.f_ride_opt);
        'Optimum Motion Ratio (MR)',  sprintf('%.3f', res.MR_opt);
        'Optimum Rugómerevség',       sprintf('%.3f lbs/in', res.K_opt);
        'Optimum Csillapítás (c)',    sprintf('%.3f Ns/m', res.c_opt);
        'Tényleges \xi',              sprintf('%.3f (cél: %.3f)', res.xi_actual, res.xi_target);
        'A_{RMS} minimum helye \xi',  sprintf('%.3f', res.xi_curve_min);
        'Solver exitflag',            sprintf('%d', res.exitflag);
    };
    uitable(g, 'Data', rows, 'ColumnName', {'Eredmény', 'Érték'}, 'ColumnWidth', {200, '1x'}, 'RowName', {}, 'FontSize', 12);

    ax = uiaxes(g); hold(ax, 'on'); grid(ax, 'on');
    plot(ax, res.xi_grid, res.A_RMS_vec, 'b-', 'LineWidth', 2, 'DisplayName', 'A_{RMS}(\xi)');
    xline(ax, res.xi_target, 'r--', 'LineWidth', 1.5, 'DisplayName', sprintf('Cél \\xi=%.3f', res.xi_target));
    plot(ax, res.xi_curve_min, min(res.A_RMS_vec), 'ro', 'MarkerSize', 9, 'MarkerFaceColor', 'r', 'DisplayName', 'Görbe minimuma');
    y_act = interp1(res.xi_grid, res.A_RMS_vec, res.xi_actual, 'pchip');
    plot(ax, res.xi_actual, y_act, 'g*', 'MarkerSize', 12, 'LineWidth', 2, 'DisplayName', 'Optimalizált pont');
    xlabel(ax, '\xi [-]'); ylabel(ax, 'A_{RMS}'); title(ax, sprintf('ARMS Optim (f_{ride} = %.3f Hz)', res.f_ride_opt));
    legend(ax, 'Location', 'best');
end

function render_freq_sweep(parent_gl, res)
    g = uigridlayout(parent_gl, [2, 2]); g.Padding = [6 6 6 6];

    % 1. Freq_plot: f_ride vs MR
    ax1 = uiaxes(g); hold(ax1, 'on'); grid(ax1, 'on');
    cols = lines(numel(res.Ks_vec));
    for j = 1:numel(res.Ks_vec)
        plot(ax1, res.MR_vec, res.f_ride_mr(j, :), 'Color', cols(j,:), 'LineWidth', 1.4, ...
            'DisplayName', sprintf('%g lb/in', res.Ks_vec(j)));
    end
    xlabel(ax1, 'Motion Ratio [-]'); ylabel(ax1, 'Ride Frequency [Hz]');
    title(ax1, 'Ride Frequency vs Motion Ratio (Freq\_plot)'); legend(ax1, 'Location', 'northeast', 'FontSize', 7);

    % 2. xi contour map
    ax2 = uiaxes(g); hold(ax2, 'on');
    contourf(ax2, res.Kg, res.cg, res.xi_g, 18, 'LineColor', 'none');
    colorbar(ax2);
    xi_c = 0.7; if isfield(res, 'xi_target'), xi_c = res.xi_target; end
    contour(ax2, res.Kg, res.cg, res.xi_g, [xi_c xi_c], 'r', 'LineWidth', 2.5);
    plot(ax2, res.test_K, res.test_c, 'w*', 'MarkerSize', 11, 'LineWidth', 2);
    xlabel(ax2, 'K_{spring} [lbs/in]'); ylabel(ax2, 'c_{damper} [Ns/m]');
    title(ax2, sprintf('\\xi Térkép (MR=%.3f | Bemenet: f=%.3f Hz, \\xi=%.3f)', res.MR_baseline, res.test_f_ride, res.test_xi));

    % 3. f_ride contour map
    ax3 = uiaxes(g);
    contourf(ax3, res.Kg, res.cg, res.f_ride_g, 18, 'LineColor', 'none');
    colorbar(ax3);
    xlabel(ax3, 'K_{spring} [lbs/in]'); ylabel(ax3, 'c_{damper} [Ns/m]');
    title(ax3, sprintf('Ride Frequency [Hz] Térkép (MR=%.3f)', res.MR_baseline));

    % 4. 3D surface
    ax4 = uiaxes(g);
    surf(ax4, res.Kg, res.cg, res.xi_g, 'EdgeColor', 'none', 'FaceAlpha', 0.85);
    colorbar(ax4); grid(ax4, 'on');
    xlabel(ax4, 'K_{spring} [lbs/in]'); ylabel(ax4, 'c_{damper} [Ns/m]'); zlabel(ax4, '\xi [-]');
    title(ax4, 'Relatív csillapítás 3D felülete');
end

function render_rc_sweep(parent_gl, res)
    g = uigridlayout(parent_gl, [1, 2]); g.ColumnWidth = {'1.25x', '0.95x'}; g.Padding = [6 6 6 6];

    ax = uiaxes(g);
    surf(ax, res.hFg_mm, res.hRg_mm, res.GLT_filt, 'FaceAlpha', 0.85, 'EdgeColor', 'interp');
    hold(ax, 'on');
    if isfield(res, 'cur_RC_F_mm')
        plot3(ax, res.cur_RC_F_mm, res.cur_RC_R_mm, res.cur_GLT, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
    end
    colormap(ax, 'jet'); cb = colorbar(ax); cb.Label.String = 'GLT Első [%]';
    grid(ax, 'on'); view(ax, 45, 30);
    xlabel(ax, 'Front RC h_{RC,F} [mm]'); ylabel(ax, 'Rear RC h_{RC,R} [mm]'); zlabel(ax, 'GLT [%]');
    title(ax, sprintf('Szűrt GLT (Bemeneti RC: %.3f/%.3f mm -> GLT=%.3f%%, d=%.3f mm)', ...
        res.cur_RC_F_mm, res.cur_RC_R_mm, res.cur_GLT, res.cur_dperp_mm));

    pnl = uipanel(g, 'Title', sprintf('Megfelelő RC párosok (%d találat)', size(res.matches, 1)), 'FontWeight', 'bold');
    gt = uigridlayout(pnl, [1, 1]); gt.Padding = [4 4 4 4];
    uitable(gt, 'Data', sd_fmt3(res.matches), 'ColumnName', {'Front RC [mm]', 'Rear RC [mm]', 'GLT [%]', 'Erőkar [mm]'}, ...
        'RowName', {}, 'FontSize', 11);
end
