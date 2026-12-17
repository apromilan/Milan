function tgt = opt_read_targets(filepath, stage, axle_pos)
%OPT_READ_TARGETS Celgorbek beolvasasa Excelbol (vagy alapertelmezett sablon letrehozasa).
%   stage: 'Linkage' | 'Rocker' | 'ARB'
%   axle_pos: 'Front' | 'Rear'

    if nargin < 3, axle_pos = 'Front'; end
    is_front = strcmpi(axle_pos, 'Front');

    tgt = default_targets(stage, is_front);
    if isempty(filepath) || ~exist(filepath, 'file')
        return;
    end

    raw = read_cell_safe(filepath);
    if isempty(raw), return; end

    % Keressuk meg a gorbe neveket az 1. oszlopban
    if strcmpi(stage, 'Linkage')
        names = tgt.curve_names;
        for c = 1:numel(names)
            nm = names{c};
            r_idx = find_row(raw, nm);
            if isempty(r_idx), continue; end
            % X tengelyt a felette levo szam-sorbol vagy az alap x_eval-bol vesszuk
            x_row = find_x_row_above(raw, r_idx, numel(tgt.curves.(nm).x));
            y_vals = parse_row_nums(raw, r_idx, 2, numel(x_row));
            if numel(x_row) == numel(y_vals) && all(isfinite(x_row)) && all(isfinite(y_vals))
                tgt.curves.(nm).x = x_row(:)';
                tgt.curves.(nm).y = y_vals(:)';
            end
        end
    elseif strcmpi(stage, 'Rocker')
        r_idx = find_row(raw, 'Motion_Ratio');
        if ~isempty(r_idx)
            x_row = find_x_row_above(raw, r_idx, numel(tgt.curves.Motion_Ratio.x));
            y_vals = parse_row_nums(raw, r_idx, 2, numel(x_row));
            if numel(x_row) == numel(y_vals) && all(isfinite(x_row)) && all(isfinite(y_vals))
                tgt.curves.Motion_Ratio.x = x_row(:)';
                tgt.curves.Motion_Ratio.y = y_vals(:)';
            end
        end
    elseif strcmpi(stage, 'ARB')
        r_idx = find_row(raw, 'ARB_Motion_Ratio');
        if ~isempty(r_idx)
            x_row = find_x_row_above(raw, r_idx, numel(tgt.curves.ARB_Motion_Ratio.x));
            y_vals = parse_row_nums(raw, r_idx, 2, numel(x_row));
            if numel(x_row) == numel(y_vals) && all(isfinite(x_row)) && all(isfinite(y_vals))
                tgt.curves.ARB_Motion_Ratio.x = x_row(:)';
                tgt.curves.ARB_Motion_Ratio.y = y_vals(:)';
            end
        end
    end
end

function tgt = default_targets(stage, is_front)
    tgt = struct('stage', stage, 'curves', struct(), 'curve_names', {{}}, 'labels', struct());
    dz_pts = -30:3:30;
    dy_pts = -30:3:30;
    dr_pts = linspace(-2, 2, 21);

    if strcmpi(stage, 'Linkage')
        if is_front
            anti_nm = 'AntiDive';
            anti_lbl = 'Anti-Dive [%]';
            anti_y = linspace(75, 95, numel(dz_pts));
        else
            anti_nm = 'AntiSquat';
            anti_lbl = 'Anti-Squat [%]';
            anti_y = linspace(40, 60, numel(dz_pts));
        end
        defs = {
            'Camber',       dz_pts, -0.02 * dz_pts - 1.0, 'Rugóút Z [mm]', 'Camber (Heave) [deg]';
            'Toe',          dz_pts,  0.0 * dz_pts,        'Rugóút Z [mm]', 'Toe (Heave) [deg]';
            'RC_Z',         dz_pts,  60 - 0.5 * dz_pts,   'Rugóút Z [mm]', 'Roll Center Z [mm]';
            anti_nm,        dz_pts,  anti_y,              'Rugóút Z [mm]', anti_lbl;
            'Camber_Steer', dy_pts,  0.03 * dy_pts,       'Kormánymű Y [mm]', 'Camber (Steer) [deg]';
            'Toe_Steer',    dy_pts,  0.75 * dy_pts,       'Kormánymű Y [mm]', 'Toe (Steer) [deg]';
            'KPI',          dy_pts,  10 + 0 * dy_pts,     'Kormánymű Y [mm]', 'KPI [deg]';
            'Caster',       dy_pts,  5 + 0 * dy_pts,      'Kormánymű Y [mm]', 'Caster [deg]';
            'MechTrail',    dy_pts,  8 + 0.1 * dy_pts,    'Kormánymű Y [mm]', 'Mechanical Trail [mm]';
            'Scrub',        dy_pts,  8 - 0.002 * dy_pts.^2, 'Kormánymű Y [mm]', 'Scrub Radius [mm]';
            'Ackermann',    dy_pts,  100 + 0 * dy_pts,    'Kormánymű Y [mm]', 'Ackermann (Milliken) [%]';
            'Camber_Roll',  dr_pts, -0.5 * dr_pts,        'Chassis Roll [deg]', 'Camber (Roll) [deg]';
            'Toe_Roll',     dr_pts,  0.0 * dr_pts,        'Chassis Roll [deg]', 'Toe (Roll) [deg]';
        };
        for k = 1:size(defs, 1)
            nm = defs{k, 1};
            tgt.curve_names{end+1} = nm;
            tgt.curves.(nm) = struct('x', defs{k, 2}, 'y', defs{k, 3}, ...
                'xlabel', defs{k, 4}, 'ylabel', defs{k, 5});
        end
    elseif strcmpi(stage, 'Rocker')
        dz_rk = -30:3:30;
        tgt.curve_names = {'Motion_Ratio'};
        tgt.curves.Motion_Ratio = struct('x', dz_rk, 'y', 1.2 + 0.004 * dz_rk, ...
            'xlabel', 'Rugóút Z [mm]', 'ylabel', 'Motion Ratio [-]');
    elseif strcmpi(stage, 'ARB')
        dz_arb = -30:3:30;
        tgt.curve_names = {'ARB_Motion_Ratio'};
        tgt.curves.ARB_Motion_Ratio = struct('x', dz_arb, 'y', 2.0 - 0.005 * dz_arb, ...
            'xlabel', 'Rugóút Z [mm]', 'ylabel', 'ARB Motion Ratio [mm/mm]');
    end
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
        if numel(valid) >= 5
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

function raw = read_cell_safe(filepath)
    % Biztonsagos Excel olvasas akkor is, ha a fajl meg nyitva van Excelben (Ctrl+S utan)
    try
        raw = readcell(filepath, 'UseExcel', false);
        return;
    catch
    end
    tmp_f = [tempname '.xlsx'];
    cleanup = onCleanup(@() delete_if_exists_t(tmp_f)); %#ok<NASGU>
    copyfile(filepath, tmp_f, 'f');
    raw = readcell(tmp_f, 'UseExcel', false);
end

function delete_if_exists_t(fp)
    if exist(fp, 'file') == 2
        try, delete(fp); catch, end
    end
end
