function fig = kt_results_viewer()
%KT_RESULTS_VIEWER Az Output mappaban levo verziozott .mat fajlok interaktiv
%   megjelenitoje (tobb oldalas uifigure legordulo menuvel, Excel nelkul).

    kt_migrate_legacy();
    p = kt_paths();

    fig = uifigure('Name', 'KinematicTools — Verziózott Eredménynézegető (Output/*.mat)', ...
        'WindowState', 'maximized', 'Color', [0.96 0.96 0.97]);

    gl = uigridlayout(fig, [2, 1]);
    gl.RowHeight = {50, '1x'};
    gl.Padding = [6 6 6 6]; gl.RowSpacing = 6;

    % --- FELSO VALASZTOSAV ---
    pnl_top = uipanel(gl, 'BackgroundColor', [0.92 0.94 0.98]);
    pnl_top.Layout.Row = 1; pnl_top.Layout.Column = 1;
    gt = uigridlayout(pnl_top, [1, 5]);
    gt.ColumnWidth = {195, 430, 95, 115, '1x'};
    gt.Padding = [8 6 8 6]; gt.ColumnSpacing = 8;

    uilabel(gt, 'Text', 'Mentett eredmény (.mat):', 'FontSize', 13, 'FontWeight', 'bold');
    dd_files = uidropdown(gt, 'Items', {'-'}, 'FontSize', 12);
    btn_ref  = uibutton(gt, 'push', 'Text', 'Frissítés', 'FontSize', 12);
    btn_del  = uibutton(gt, 'push', 'Text', 'Verzió törlése', 'FontSize', 12, ...
        'BackgroundColor', [0.85 0.25 0.25], 'FontColor', 'w');
    lbl_meta = uilabel(gt, 'Text', '', 'FontSize', 12, 'FontWeight', 'bold', 'FontColor', [0.15 0.25 0.45]);

    % --- MEGJELENITO TERULET ---
    pnl_body = uipanel(gl, 'BorderType', 'none');
    pnl_body.Layout.Row = 2; pnl_body.Layout.Column = 1;
    gb = uigridlayout(pnl_body, [1, 1]); gb.Padding = [0 0 0 0];

    file_map = containers.Map();

    dd_files.DropDownOpeningFcn = @(~, ~) refresh_dropdown_only();
    dd_files.ValueChangedFcn    = @(~, ~) load_selected();
    btn_ref.ButtonPushedFcn     = @(~, ~) scan_files(true);
    btn_del.ButtonPushedFcn     = @(~, ~) delete_selected();

    scan_files(false);

    function [labels, fmap] = build_file_entries()
        kt_migrate_legacy();
        files = dir(fullfile(p.output, '*.mat'));
        fmap = containers.Map();
        if isempty(files)
            labels = {};
            return;
        end
        [~, idx] = sort([files.datenum], 'descend');
        files = files(idx);
        labels = cell(numel(files), 1);
        for k = 1:numel(files)
            fn = files(k).name;
            fp = fullfile(p.output, fn);
            note_txt = '';
            try
                m = matfile(fp);
                if isprop(m, 'res')
                    r_hdr = m.res;
                    if isfield(r_hdr, 'meta') && isfield(r_hdr.meta, 'note') && ~isempty(r_hdr.meta.note)
                        note_txt = ['  |  ' r_hdr.meta.note];
                    end
                end
            catch
            end
            lbl = [fn note_txt];
            labels{k} = lbl;
            fmap(lbl) = fp;
        end
    end

    function refresh_dropdown_only()
        prev_val = dd_files.Value;
        [labels, fmap] = build_file_entries();
        if isempty(labels), return; end
        file_map = fmap;
        dd_files.Items = labels;
        if any(strcmp(labels, prev_val))
            dd_files.Value = prev_val;
        end
    end

    function scan_files(keep_current)
        prev_val = dd_files.Value;
        [labels, fmap] = build_file_entries();
        if isempty(labels)
            file_map = containers.Map();
            dd_files.Items = {'(Nincs .mat eredményfájl az Output mappában)'};
            dd_files.Enable = 'off';
            btn_del.Enable = 'off';
            delete(gb.Children);
            uilabel(gb, 'Text', 'Az Output mappa jelenleg üres. Futtass le egy szimulációt!', ...
                'HorizontalAlignment', 'center', 'FontSize', 14);
            lbl_meta.Text = '';
            return;
        end

        file_map = fmap;
        dd_files.Enable = 'on';
        btn_del.Enable = 'on';
        dd_files.Items = labels;
        if keep_current && any(strcmp(labels, prev_val))
            dd_files.Value = prev_val;
        else
            dd_files.Value = labels{1};
        end
        load_selected();
    end

    function load_selected()
        if ~isKey(file_map, dd_files.Value), return; end
        fp = file_map(dd_files.Value);
        delete(gb.Children);

        try
            D = load(fp);
            if ~isfield(D, 'res')
                uilabel(gb, 'Text', 'A kiválasztott .mat fájl nem tartalmaz res struktúrát.', 'HorizontalAlignment', 'center');
                return;
            end
            res = D.res;

            if isfield(res, 'meta')
                m = res.meta;
                meta_s = sprintf('Verzió: %s | Dátum: %s', m.version_str, m.timestamp);
                if isfield(m, 'note') && ~isempty(m.note)
                    meta_s = [meta_s ' | Megjegyzés: ' m.note];
                end
                lbl_meta.Text = meta_s;
            else
                lbl_meta.Text = 'Korábbi formátumú .mat fájl';
            end

            tg_outer = uitabgroup(gb);
            tab_dash = uitab(tg_outer, 'Title', 'Szimulációs eredmények (3D & Diagramok & Táblázatok)');
            gd = uigridlayout(tab_dash, [1, 1]); gd.Padding = [2 2 2 2];

            if isfield(res, 'resF') || (isfield(res, 'mode') && strcmpi(res.mode, 'FullVehicle'))
                kt_vehicle_dashboard(res.resF, res.resR, res.target_rolls, gd);
                add_vehicle_inputs_tab(tg_outer, res);
            elseif isfield(res, 'mode') && strcmpi(res.mode, 'Axle')
                kt_axle_dashboard(res, gd);
                add_single_inputs_tab(tg_outer, res);
            else
                kt_quarter_dashboard(res, gd);
                add_single_inputs_tab(tg_outer, res);
            end
        catch err
            uilabel(gb, 'Text', ['Hiba a fájl betöltésekor: ' err.message], 'HorizontalAlignment', 'center');
        end
    end

    function delete_selected()
        if ~isKey(file_map, dd_files.Value), return; end
        fp = file_map(dd_files.Value);
        [~, fn, ext] = fileparts(fp);
        ans_btn = uiconfirm(fig, sprintf('Biztosan törlöd ezt az eredményfájlt?\n%s%s', fn, ext), ...
            'Verzió törlése', 'Options', {'Törlés', 'Mégse'}, 'DefaultOption', 2, 'CancelOption', 2);
        if strcmp(ans_btn, 'Törlés')
            delete(fp);
            scan_files(false);
        end
    end
end

function add_single_inputs_tab(tg, res)
    tab = uitab(tg, 'Title', 'Használt input pontok & Settings');
    g = uigridlayout(tab, [1, 2]);
    g.ColumnWidth = {'1.2x', '1x'}; g.Padding = [8 8 8 8]; g.ColumnSpacing = 10;

    p1 = uipanel(g, 'Title', 'Bemeneti pontok koordinátái', 'FontWeight', 'bold');
    p1.Layout.Row = 1; p1.Layout.Column = 1;
    g1 = uigridlayout(p1, [1, 1]); g1.Padding = [6 6 6 6];
    if isfield(res, 'tables') && isfield(res.tables, 'input_points') && ~isempty(res.tables.input_points)
        T = res.tables.input_points;
        uitable(g1, 'Data', [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)], ...
            'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, 'RowName', {});
    elseif isfield(res, 'L') && isfield(res.L, 'positions')
        P0 = res.L.positions(:, :, res.zero_wheel, res.zero_steer, 1);
        uitable(g1, 'Data', [res.point_names(:), kt_fmt3(num2cell(P0))], ...
            'ColumnName', {'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, 'RowName', {});
    end

    p2 = uipanel(g, 'Title', 'Használt beállítások (Settings)', 'FontWeight', 'bold');
    p2.Layout.Row = 1; p2.Layout.Column = 2;
    g2 = uigridlayout(p2, [1, 1]); g2.Padding = [6 6 6 6];
    if isfield(res, 'tables') && isfield(res.tables, 'settings_table') && ~isempty(res.tables.settings_table)
        Ts = res.tables.settings_table;
        uitable(g2, 'Data', kt_fmt3(table2cell(Ts)), 'ColumnName', Ts.Properties.VariableNames, 'RowName', {});
    elseif isfield(res, 'settings')
        [~, srows] = kt_settings_metadata(res.settings, res.model, res.mode);
        uitable(g2, 'Data', srows, 'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, 'RowName', {});
    end
end

function add_vehicle_inputs_tab(tg, res)
    tab = uitab(tg, 'Title', 'Használt input pontok (Front & Rear)');
    g = uigridlayout(tab, [1, 2]);
    g.ColumnWidth = {'1x', '1x'}; g.Padding = [8 8 8 8]; g.ColumnSpacing = 10;

    for side_i = 1:2
        if side_i == 1
            r_sub = res.resF; ttl = 'Első tengely (Front) pontok';
        else
            r_sub = res.resR; ttl = 'Hátsó tengely (Rear) pontok';
        end
        pnl = uipanel(g, 'Title', ttl, 'FontWeight', 'bold');
        pnl.Layout.Row = 1; pnl.Layout.Column = side_i;
        gp = uigridlayout(pnl, [1, 1]); gp.Padding = [6 6 6 6];
        if isfield(r_sub, 'tables') && isfield(r_sub.tables, 'input_points')
            T = r_sub.tables.input_points;
            uitable(gp, 'Data', [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)], ...
                'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, 'RowName', {});
        end
    end
end
