function cfg = kt_load_split_config(case_name, mode, model_type, axle_pos, files_sel, settings, override_points_table)
%KT_LOAD_SPLIT_CONFIG Konfiguracio osszeallitasa a 3 kulon Excel fajlbol
%   (Points, ARB, Rocker) es a MATLAB scriptben/GUI-ban megadott Settings-bol.
%   Opcionálisan fogad egy in-memory override_points_table tablat is (GUI szerkeszteshez).

    if nargin < 7, override_points_table = []; end
    p = kt_paths();

    % Settings ertekek parsolasa
    S = struct();
    fn = fieldnames(settings);
    for k = 1:numel(fn)
        S.(fn{k}) = kt_parse_value(settings.(fn{k}));
    end
    S.SuspensionType = upper(strtrim(char(model_type)));
    S.AxlePosition   = [upper(axle_pos(1)) lower(axle_pos(2:end))];
    if strcmpi(mode, 'Quarter')
        S.Roll = 0;
    end

    cfg.name   = char(case_name);
    cfg.mode   = char(mode);
    cfg.type   = S.SuspensionType;
    cfg.axle   = S.AxlePosition;
    cfg.prefix = sprintf('%s left', cfg.axle);
    cfg.S      = S;

    if ~isempty(override_points_table) && istable(override_points_table) && height(override_points_table) > 0
        T_all = override_points_table;
        m_pts = (string(T_all.Forras) == "Points");
        m_rk  = (string(T_all.Forras) == "Rocker");
        m_arb = (string(T_all.Forras) == "ARB");

        cfg.points = table(string(T_all.Name(m_pts)), double(T_all.X(m_pts)), double(T_all.Y(m_pts)), double(T_all.Z(m_pts)), ...
            'VariableNames', {'Name', 'X', 'Y', 'Z'});
        cfg.rocker = table(string(T_all.Name(m_rk)), double(T_all.X(m_rk)), double(T_all.Y(m_rk)), double(T_all.Z(m_rk)), ...
            'VariableNames', {'Name', 'X', 'Y', 'Z'});
        if any(m_arb) && ~strcmpi(strtrim(char(S.ARBType)), 'none')
            cfg.arb_table = table(string(T_all.Name(m_arb)), double(T_all.X(m_arb)), double(T_all.Y(m_arb)), double(T_all.Z(m_arb)), ...
                'VariableNames', {'Name', 'X', 'Y', 'Z'});
        else
            cfg.arb_table = [];
            cfg.S.ARBType = 'none';
        end
        cfg.input_files = struct( ...
            'points', char(string(files_sel.points)), ...
            'arb',    char(string(files_sel.arb)), ...
            'rocker', char(string(files_sel.rocker)));
        cfg.all_points_table = build_all_points_table(cfg);
        return;
    end

    % 1) Rudpontok (Points)
    pts_path = resolve_subfile(p.points_dir, files_sel.points);
    cfg.points = kt_read_points(pts_path, 'Points');

    % 2) Rocker pontok (Rocker)
    rk_path = resolve_subfile(p.rocker_dir, files_sel.rocker);
    cfg.rocker = kt_read_points(rk_path, 'Rocker');

    % 3) ARB pontok (ARB - opcionalis)
    arb_choice = strtrim(char(string(files_sel.arb)));
    is_no_arb = isempty(arb_choice) || startsWith(lower(arb_choice), 'nincs') || strcmpi(arb_choice, 'none');
    if is_no_arb
        cfg.arb_table = [];
        cfg.S.ARBType = 'none';
        arb_used = 'Nincs (kikapcsolva)';
    else
        arb_path = resolve_subfile(p.arb_dir, arb_choice);
        cfg.arb_table = kt_read_points(arb_path, 'ARB');
        if ~isfield(cfg.S, 'ARBType') || strcmpi(strtrim(char(cfg.S.ARBType)), 'none')
            cfg.S.ARBType = 'U';
        end
        [~, a_n, a_e] = fileparts(arb_path);
        arb_used = [a_n a_e];
    end

    [~, p_n, p_e] = fileparts(pts_path);
    [~, r_n, r_e] = fileparts(rk_path);
    cfg.input_files = struct( ...
        'points', [p_n p_e], ...
        'arb',    arb_used, ...
        'rocker', [r_n r_e]);

    cfg.all_points_table = build_all_points_table(cfg);
end

function T_all = build_all_points_table(cfg)
%BUILD_ALL_POINTS_TABLE Osszes behivott pont + szamitott Contact Patch (z = 0).
    T_all = [ ...
        add_src(cfg.points, 'Points'); ...
        add_src(cfg.rocker, 'Rocker'); ...
        add_src(cfg.arb_table, 'ARB')];
    if ~isempty(cfg.points)
        nm = lower(strtrim(string(cfg.points.Name)));
        idx_wc = find(nm == "wheel center" | nm == "wheelcenter", 1);
        if ~isempty(idx_wc)
            wc = [cfg.points.X(idx_wc), cfg.points.Y(idx_wc), cfg.points.Z(idx_wc)];
            if all(isfinite(wc))
                cp = kt_contact_patch(wc, [0; 1; 0]);
                T_cp = table("Contact", "Contact Patch", cp(1), cp(2), cp(3), ...
                    'VariableNames', {'Forras', 'Name', 'X', 'Y', 'Z'});
                T_all = [T_all; T_cp];
            end
        end
    end
end

function full_p = resolve_subfile(folder, fname)
    fname = char(string(fname));
    if exist(fname, 'file') == 2 && ~isempty(fileparts(fname))
        full_p = fname;
        return;
    end
    full_p = fullfile(folder, fname);
    if exist(full_p, 'file') ~= 2
        error('kt:fileNotFound', 'A bemeneti fájl nem található: %s', full_p);
    end
end

function Tout = add_src(Tin, src_label)
    if isempty(Tin)
        Tout = table(strings(0,1), strings(0,1), zeros(0,1), zeros(0,1), zeros(0,1), ...
            'VariableNames', {'Forras', 'Name', 'X', 'Y', 'Z'});
        return;
    end
    n = height(Tin);
    Tout = table(repmat(string(src_label), n, 1), Tin.Name, Tin.X, Tin.Y, Tin.Z, ...
        'VariableNames', {'Forras', 'Name', 'X', 'Y', 'Z'});
end
