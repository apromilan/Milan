function [pb_out, accepted] = opt_edit_bounds_dialog(pb_in, model_type, is_dark)
%OPT_EDIT_BOUNDS_DIALOG Kis felugro ablak a felfuggesztespontok egyedi boundary-jainak szerkesztesehez.
%   Minden pont minden iranya (X min/max, Y min/max, Z min/max) egyesevel allithato.

    if nargin < 3, is_dark = false; end
    pb_out = pb_in;
    accepted = false;

    if strcmpi(model_type, 'DAA')
        lnk_names = {'Upper Fore Chassis', 'Upper Aft Chassis', 'Lower Fore Chassis', ...
                     'Lower Aft Chassis', 'Tie Rod Rack / Toe Link', ...
                     'Upper Upright', 'Lower Upright', 'Tie Rod / Toe Upright'};
    else
        lnk_names = {'Link 1 Chassis', 'Link 2 Chassis', 'Link 3 Chassis', ...
                     'Link 4 Chassis', 'Link 5 Chassis', ...
                     'Link 1 Upright', 'Link 2 Upright', 'Link 3 Upright', ...
                     'Link 4 Upright', 'Link 5 Upright'};
    end
    rk_names  = {'Pushrod Rocker', 'Rocker Center', 'Damper Rocker'};
    arb_names = {'ARB Droplink Rocker (Rocker sík U / V)'};

    fig = uifigure('Name', sprintf('Pont határok (Boundary) — %s', model_type), ...
        'Position', [220, 140, 820, 560], 'WindowStyle', 'modal');
    gl = uigridlayout(fig, [3, 1]);
    gl.RowHeight = {28, '1x', 42};
    gl.Padding = [10 10 10 10]; gl.RowSpacing = 8;

    uilabel(gl, 'Text', 'Add meg az egyes pontok relatív elmozdulási határait [mm] (min <= 0 <= max):', ...
        'FontSize', 12, 'FontWeight', 'bold');

    tg = uitabgroup(gl);
    tg.Layout.Row = 2;

    % 1. Rudazat tab
    t_lnk = uitab(tg, 'Title', 'Rudazat pontok');
    gl_l = uigridlayout(t_lnk, [1, 1]); gl_l.Padding = [6 6 6 6];
    d_lnk = [lnk_names(:), opt_fmt3(num2cell(pb_in.Linkage))];
    tbl_lnk = uitable(gl_l, 'Data', d_lnk, ...
        'ColumnName', {'Pont neve', 'dX min', 'dX max', 'dY min', 'dY max', 'dZ min', 'dZ max'}, ...
        'ColumnWidth', {190, 85, 85, 85, 85, 85, 85}, ...
        'ColumnEditable', [false true true true true true true], 'RowName', {}, 'FontSize', 12);

    % 2. Rocker tab
    t_rk = uitab(tg, 'Title', 'Rocker pontok');
    gl_r = uigridlayout(t_rk, [1, 1]); gl_r.Padding = [6 6 6 6];
    d_rk = [rk_names(:), opt_fmt3(num2cell(pb_in.Rocker))];
    tbl_rk = uitable(gl_r, 'Data', d_rk, ...
        'ColumnName', {'Pont neve', 'dX min', 'dX max', 'dY min', 'dY max', 'dZ min', 'dZ max'}, ...
        'ColumnWidth', {190, 85, 85, 85, 85, 85, 85}, ...
        'ColumnEditable', [false true true true true true true], 'RowName', {}, 'FontSize', 12);

    % 3. ARB tab
    t_arb = uitab(tg, 'Title', 'ARB pont (Rocker sík)');
    gl_a = uigridlayout(t_arb, [1, 1]); gl_a.Padding = [6 6 6 6];
    d_arb = [arb_names(:), opt_fmt3(num2cell(pb_in.ARB))];
    tbl_arb = uitable(gl_a, 'Data', d_arb, ...
        'ColumnName', {'Pont neve', 'dU min', 'dU max', 'dV min', 'dV max'}, ...
        'ColumnWidth', {260, 100, 100, 100, 100}, ...
        'ColumnEditable', [false true true true true], 'RowName', {}, 'FontSize', 12);

    % Alsó gombok
    bar = uigridlayout(gl, [1, 4]);
    bar.Layout.Row = 3;
    bar.ColumnWidth = {190, '1x', 120, 140}; bar.Padding = [0 0 0 0];
    uibutton(bar, 'push', 'Text', 'Alapértelmezett határok', 'FontSize', 11, ...
        'ButtonPushedFcn', @(~, ~) reset_defaults());
    uilabel(bar, 'Text', '');
    uibutton(bar, 'push', 'Text', 'Mégse', 'FontSize', 12, ...
        'ButtonPushedFcn', @(~, ~) close_cancel());
    uibutton(bar, 'push', 'Text', 'Alkalmaz és Ment', 'FontSize', 12, 'FontWeight', 'bold', ...
        'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', ...
        'ButtonPushedFcn', @(~, ~) save_and_close());

    if is_dark
        opt_apply_theme(fig, true);
    end

    uiwait(fig);

    function reset_defaults()
        def_s = opt_default_settings(model_type, 'Front');
        tbl_lnk.Data = [lnk_names(:), opt_fmt3(num2cell(def_s.PointBounds.Linkage))];
        tbl_rk.Data  = [rk_names(:),  opt_fmt3(num2cell(def_s.PointBounds.Rocker))];
        tbl_arb.Data = [arb_names(:), opt_fmt3(num2cell(def_s.PointBounds.ARB))];
    end

    function save_and_close()
        pb_out.Linkage = cellfun(@opt_parse_num, tbl_lnk.Data(:, 2:7));
        pb_out.Rocker  = cellfun(@opt_parse_num, tbl_rk.Data(:, 2:7));
        pb_out.ARB     = cellfun(@opt_parse_num, tbl_arb.Data(:, 2:5));
        pb_out.custom  = true;
        accepted = true;
        if isvalid(fig), uiresume(fig); delete(fig); end
    end

    function close_cancel()
        accepted = false;
        if isvalid(fig), uiresume(fig); delete(fig); end
    end
end
