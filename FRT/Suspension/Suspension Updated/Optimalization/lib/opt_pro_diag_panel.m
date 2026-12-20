function opt_pro_diag_panel(parent_gl, diag_info)
%OPT_PRO_DIAG_PANEL Pro Diagnosztika panel (RMS bontas, Aktiv Boundary, Jacobian Sensitivity).

    delete(parent_gl.Children);
    parent_gl.RowHeight = {'1x', '1x'};
    parent_gl.ColumnWidth = {'1.15x', '1x'};
    parent_gl.Padding = [6 6 6 6];
    parent_gl.RowSpacing = 8; parent_gl.ColumnSpacing = 8;

    if isempty(diag_info)
        uilabel(parent_gl, 'Text', 'Futtass egy Rudazat (Linkage) optimalizálást a Pro Diagnosztika megjelenítéséhez.', ...
            'HorizontalAlignment', 'center', 'FontSize', 14);
        return;
    end

    % 1. Bal felso: Gorbenkenti fizikai RMS + Cost % bontas
    p1 = uipanel(parent_gl, 'Title', '1. Görbénkénti fizikai hibabontás (RMS / Max / Cost %)', ...
        'FontWeight', 'bold', 'FontSize', 12);
    p1.Layout.Row = 1; p1.Layout.Column = 1;
    g1 = uigridlayout(p1, [1, 1]); g1.Padding = [6 6 6 6];
    uitable(g1, 'Data', opt_fmt3(diag_info.rows_rms), ...
        'ColumnName', {'Görbe', 'Egység', 'RMSE (Teljes)', 'RMSE (Középső)', 'Max hiba', 'Cost [%]'}, ...
        'ColumnWidth', {135, 65, 95, 105, 85, 80}, 'RowName', {}, 'FontSize', 12);

    % 2. Jobb felso: Aktiv Boundary figyelmeztetes
    n_hit = size(diag_info.rows_bnd, 1);
    p2 = uipanel(parent_gl, 'Title', sprintf('2. Aktív Boundary figyelmeztetés (%d falon ülő koordináta)', n_hit), ...
        'FontWeight', 'bold', 'FontSize', 12);
    p2.Layout.Row = 1; p2.Layout.Column = 2;
    g2 = uigridlayout(p2, [1, 1]); g2.Padding = [6 6 6 6];
    if n_hit > 0
        uitable(g2, 'Data', opt_fmt3(diag_info.rows_bnd), ...
            'ColumnName', {'Pont + Irány', 'Érték [mm]', 'Határ [mm]', 'Aktív oldal'}, ...
            'ColumnWidth', {'1x', 90, 90, 125}, 'RowName', {}, 'FontSize', 12);
    else
        uilabel(g2, 'Text', 'Egyetlen szabad koordináta sem ütközött bele a megadott boundary falba.', ...
            'HorizontalAlignment', 'center', 'FontSize', 12, 'FontColor', [0.15 0.55 0.25]);
    end

    % 3. Bal also: Jacobian Sensitivity tablazat
    p3 = uipanel(parent_gl, 'Title', '3. Érzékenység-analízis (Top 10 legerősebb pont-irány)', ...
        'FontWeight', 'bold', 'FontSize', 12);
    p3.Layout.Row = 2; p3.Layout.Column = 1;
    g3 = uigridlayout(p3, [1, 1]); g3.Padding = [6 6 6 6];
    uitable(g3, 'Data', opt_fmt3(diag_info.rows_sens), ...
        'ColumnName', {'#', 'Pont + Irány', 'Érzékenység ||dR/dx|| [/mm]'}, ...
        'ColumnWidth', {40, '1x', 165}, 'RowName', {}, 'FontSize', 12);

    % 4. Jobb also: Sensitivity oszlopdiagram
    p4 = uipanel(parent_gl, 'Title', 'Érzékenységi rangsor (Jacobian norma)', ...
        'FontWeight', 'bold', 'FontSize', 12);
    p4.Layout.Row = 2; p4.Layout.Column = 2;
    g4 = uigridlayout(p4, [1, 1]); g4.Padding = [6 6 6 6];
    ax = uiaxes(g4);
    if ~isempty(diag_info.rows_sens)
        vals = cell2mat(diag_info.rows_sens(:, 3));
        nms  = diag_info.rows_sens(:, 2);
        barh(ax, flip(vals), 'FaceColor', [0.20 0.52 0.82]);
        yticks(ax, 1:numel(nms));
        yticklabels(ax, flip(nms));
        xlabel(ax, '||dR/dx|| [/mm]');
        grid(ax, 'on');
    end
end
