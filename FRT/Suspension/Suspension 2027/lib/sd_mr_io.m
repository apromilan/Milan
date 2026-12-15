function io = sd_mr_io()
%SD_MR_IO Motion Ratio Excel beolvaso, verziozott mento es migrator.
%   Az Optimalization/Inputs/Targets mappa pontos fajlneveit es formatumat hasznalja:
%     <Model>_Front_Rocker_Targets[_vNNN_YYYYMMDD_HHMMSS].xlsx  (Motion_Ratio_X / Motion_Ratio)
%     <Model>_Rear_Rocker_Targets[_vNNN_YYYYMMDD_HHMMSS].xlsx   (Motion_Ratio_X / Motion_Ratio)
%     <Model>_Front_ARB_Targets[_vNNN_YYYYMMDD_HHMMSS].xlsx     (ARB_Motion_Ratio_X / ARB_Motion_Ratio)
%     <Model>_Rear_ARB_Targets[_vNNN_YYYYMMDD_HHMMSS].xlsx      (ARB_Motion_Ratio_X / ARB_Motion_Ratio)

    io.read_curve        = @read_single_mr_curve;
    io.write_curve       = @write_single_mr_curve;
    io.write_all_four    = @write_all_four_mr;
    io.import_legacy_4in1 = @import_legacy_4in1;
    io.seed_defaults     = @seed_default_mr_files;
    io.base_name         = @get_mr_base_name;
    io.default_curves    = @default_mr_curves;
    io.next_version_name = @make_versioned_filename;
end

function bname = get_mr_base_name(model_type, axle_pos, kind)
% kind: 'Rocker' | 'ARB'
% model_type: 'DAA' | 'Multilink'
% axle_pos: 'Front' | 'Rear'
    if strcmpi(model_type, 'Multilink')
        mstr = 'Multilink';
    else
        mstr = 'DAA';
    end
    if strcmpi(axle_pos, 'Rear')
        astr = 'Rear';
    else
        astr = 'Front';
    end
    if strcmpi(kind, 'ARB')
        kstr = 'ARB_Targets';
    else
        kstr = 'Rocker_Targets';
    end
    bname = sprintf('%s_%s_%s', mstr, astr, kstr);
end

function mr = default_mr_curves()
    x = -30:3:30;
    mr.x = x;
    mr.Spring_F = 1.0 + 0.0 * x;
    mr.Spring_R = 1.0 + 0.0 * x;
    mr.ARB_F    = 2.0 + 0.0 * x;
    mr.ARB_R    = 1.5 + 0.0 * x;
end

function [x, y] = read_single_mr_curve(filepath, kind, fallback_val)
%READ_SINGLE_MR_CURVE Egyetlen Optimalization-formatumu MR Excel beolvasasa.
    if nargin < 3, fallback_val = 1.0; end
    x = -30:3:30;
    y = repmat(fallback_val, size(x));
    if isempty(filepath) || ~exist(filepath, 'file')
        return;
    end
    raw = readcell(filepath);
    if isempty(raw), return; end

    if strcmpi(kind, 'ARB')
        row_names = {'ARB_Motion_Ratio', 'MR_ARB_Front', 'MR_ARB_Rear', 'Motion_Ratio'};
    else
        row_names = {'Motion_Ratio', 'MR_Spring_Front', 'MR_Spring_Rear', 'ARB_Motion_Ratio'};
    end

    r_idx = [];
    for k = 1:numel(row_names)
        r_idx = find_row(raw, row_names{k});
        if ~isempty(r_idx), break; end
    end
    if isempty(r_idx), return; end

    x_row = find_x_row_above(raw, r_idx, numel(x));
    y_vals = parse_row_nums(raw, r_idx, 2, numel(x_row));
    valid = isfinite(x_row) & isfinite(y_vals);
    if sum(valid) >= 2
        [x_u, iu] = unique(x_row(valid));
        y_u = y_vals(valid);
        x = x_u(:)';
        y = y_u(iu);
        y = y(:)';
    end
end

function out_path = write_single_mr_curve(folder, base_name, x_mm, y_val, kind, versioned)
%WRITE_SINGLE_MR_CURVE Egy MR gorbe mentese Optimalization-kompatibilis Excelbe.
    if nargin < 6, versioned = true; end
    if ~exist(folder, 'dir'), mkdir(folder); end

    if strcmpi(kind, 'ARB')
        x_lbl = 'ARB_Motion_Ratio_X';
        y_lbl = 'ARB_Motion_Ratio';
    else
        x_lbl = 'Motion_Ratio_X';
        y_lbl = 'Motion_Ratio';
    end

    nx = numel(x_mm);
    out_cell = cell(2, nx + 1);
    out_cell{1, 1} = x_lbl;
    out_cell(1, 2:nx+1) = num2cell(x_mm(:)');
    out_cell{2, 1} = y_lbl;
    out_cell(2, 2:nx+1) = num2cell(y_val(:)');

    if versioned
        fname = make_versioned_filename(folder, base_name, '.xlsx');
    else
        fname = [base_name '.xlsx'];
    end
    out_path = fullfile(folder, fname);
    writecell(out_cell, out_path);
end

function files = write_all_four_mr(folder, model_type, x_mm, y_SF, y_SR, y_AF, y_AR, versioned)
%WRITE_ALL_FOUR_MR Mind a 4 MR gorbe mentese az Optimalization elnevezesevel.
    if nargin < 8, versioned = true; end
    files = struct();
    files.Front_Rocker = write_single_mr_curve(folder, get_mr_base_name(model_type, 'Front', 'Rocker'), x_mm, y_SF, 'Rocker', versioned);
    files.Rear_Rocker  = write_single_mr_curve(folder, get_mr_base_name(model_type, 'Rear',  'Rocker'), x_mm, y_SR, 'Rocker', versioned);
    files.Front_ARB    = write_single_mr_curve(folder, get_mr_base_name(model_type, 'Front', 'ARB'),    x_mm, y_AF, 'ARB',    versioned);
    files.Rear_ARB     = write_single_mr_curve(folder, get_mr_base_name(model_type, 'Rear',  'ARB'),    x_mm, y_AR, 'ARB',    versioned);
end

function mr = import_legacy_4in1(filepath)
%IMPORT_LEGACY_4IN1 Regi 4-in-1 Celgorbe_MotionRatios*.xlsx beolvasasa.
    mr = default_mr_curves();
    if isempty(filepath) || ~exist(filepath, 'file'), return; end
    raw = readcell(filepath);
    if isempty(raw) || size(raw, 1) < 5, return; end

    x_raw = parse_row_nums(raw, 1, 2, size(raw, 2) - 1);
    vx = isfinite(x_raw);
    if sum(vx) < 2, return; end
    x_valid = x_raw(vx);

    rows = [2 3 4 5];
    flds = {'Spring_F', 'Spring_R', 'ARB_F', 'ARB_R'};
    mr.x = x_valid(:)';
    for k = 1:4
        y_raw = parse_row_nums(raw, rows(k), 2, size(raw, 2) - 1);
        y_v = y_raw(vx);
        if all(isfinite(y_v))
            mr.(flds{k}) = y_v(:)';
        end
    end
end

function seed_default_mr_files()
%SEED_DEFAULT_MR_FILES Ha az Inputs/MotionRatios ures, letrehozza az alap DAA es Multilink MR fajlokat.
    p = sd_paths();
    d = dir(fullfile(p.mr_dir, '*.xlsx'));
    if ~isempty(d), return; end

    % 1. Probaljuk a regi Celgorbe_MotionRatios_LIN.xlsx-bol (vagy az Optimalization-bol)
    lin_file = fullfile(p.root, 'Célgörbe_MotionRatios_LIN.xlsx');
    if exist(lin_file, 'file')
        mr = import_legacy_4in1(lin_file);
        write_all_four_mr(p.mr_dir, 'DAA',       mr.x, mr.Spring_F, mr.Spring_R, mr.ARB_F, mr.ARB_R, false);
        write_all_four_mr(p.mr_dir, 'Multilink', mr.x, mr.Spring_F, mr.Spring_R, mr.ARB_F, mr.ARB_R, false);
    elseif exist(p.opt_targets_dir, 'dir')
        % Masoljuk at az Optimalization/Inputs/Targets Rocker & ARB fajljait
        models = {'DAA', 'Multilink'};
        axles  = {'Front', 'Rear'};
        kinds  = {'Rocker', 'ARB'};
        for im = 1:2
            for ia = 1:2
                for ik = 1:2
                    bn = [get_mr_base_name(models{im}, axles{ia}, kinds{ik}) '.xlsx'];
                    src = fullfile(p.opt_targets_dir, bn);
                    dst = fullfile(p.mr_dir, bn);
                    if exist(src, 'file') && ~exist(dst, 'file')
                        copyfile(src, dst);
                    end
                end
            end
        end
    else
        mr = default_mr_curves();
        write_all_four_mr(p.mr_dir, 'DAA',       mr.x, mr.Spring_F, mr.Spring_R, mr.ARB_F, mr.ARB_R, false);
        write_all_four_mr(p.mr_dir, 'Multilink', mr.x, mr.Spring_F, mr.Spring_R, mr.ARB_F, mr.ARB_R, false);
    end
end

function fname = make_versioned_filename(folder, base_name, ext)
    if nargin < 3, ext = '.xlsx'; end
    d = dir(fullfile(folder, [base_name '_v*' ext]));
    max_v = 0;
    for k = 1:numel(d)
        tok = regexp(d(k).name, '_v(\d+)', 'tokens', 'once');
        if ~isempty(tok)
            max_v = max(max_v, str2double(tok{1}));
        end
    end
    ts = datestr(now, 'yyyymmdd_HHMMSS'); %#ok<TNOW1,DATST>
    fname = sprintf('%s_v%03d_%s%s', base_name, max_v + 1, ts, ext);
end

function r_idx = find_row(raw, name)
    r_idx = [];
    for r = 1:size(raw, 1)
        v = raw{r, 1};
        if ischar(v) || isstring(v)
            if strcmpi(strtrim(char(v)), name)
                r_idx = r;
                return;
            end
        end
    end
end

function x_row = find_x_row_above(raw, r_idx, fallback_n)
    x_row = [];
    for r = r_idx-1:-1:1
        vals = parse_row_nums(raw, r, 2, size(raw, 2) - 1);
        valid = vals(isfinite(vals));
        if numel(valid) >= 3
            x_row = valid;
            return;
        end
    end
    if isempty(x_row)
        x_row = linspace(-30, 30, fallback_n);
    end
end

function vals = parse_row_nums(raw, r, c_start, max_count)
    c_end = min(size(raw, 2), c_start + max_count - 1);
    vals = nan(1, max(0, c_end - c_start + 1));
    for c = c_start:c_end
        v = raw{r, c};
        if isnumeric(v) && isscalar(v) && isfinite(v)
            vals(c - c_start + 1) = double(v);
        elseif ischar(v) || isstring(v)
            num = str2double(strrep(char(v), ',', '.'));
            if isfinite(num), vals(c - c_start + 1) = num; end
        end
    end
end
