function [C, K, WC, rk_pts, arb_pts] = opt_points_table_to_CK(model_type, pts_tbl, rk_tbl, arb_tbl)
%OPT_POINTS_TABLE_TO_CK Ponttablakbol (C, K, WC, rk_pts, arb_pts) kinyerese.

    if strcmpi(model_type, 'DAA')
        c_names = {'Upper Fore Chassis','Upper Aft Chassis','Lower Fore Chassis','Lower Aft Chassis','Tie Rod Rack'};
        k_names = {'Upper Upright','Lower Upright','Tie Rod Upright'};
    else
        c_names = {'Link 1 Chassis','Link 2 Chassis','Link 3 Chassis','Link 4 Chassis','Link 5 Chassis'};
        k_names = {'Link 1 Upright','Link 2 Upright','Link 3 Upright','Link 4 Upright','Link 5 Upright'};
    end

    C = zeros(numel(c_names), 3);
    for i = 1:numel(c_names)
        C(i, :) = get_row_xyz(pts_tbl, c_names{i});
    end
    K = zeros(numel(k_names), 3);
    for i = 1:numel(k_names)
        K(i, :) = get_row_xyz(pts_tbl, k_names{i});
    end
    WC = get_row_xyz(pts_tbl, 'Wheel Center');

    rk_pts = [];
    if nargin >= 3 && ~isempty(rk_tbl)
        rk_pts = struct( ...
            'PushrodRocker',  get_row_xyz(rk_tbl, 'Pushrod Rocker'), ...
            'PushrodUpright', get_row_xyz(rk_tbl, 'Pushrod Upright'), ...
            'RockerAxis',     get_row_xyz(rk_tbl, 'Rocker Axis'), ...
            'RockerCenter',   get_row_xyz(rk_tbl, 'Rocker Center'), ...
            'DamperRocker',   get_row_xyz(rk_tbl, 'Damper Rocker'), ...
            'DamperChassis',  get_row_xyz(rk_tbl, 'Damper Chassis'));
    end

    arb_pts = [];
    if nargin >= 4 && ~isempty(arb_tbl)
        arb_pts = struct( ...
            'ARBDroplinkRocker',   get_row_xyz(arb_tbl, 'ARB Droplink Rocker'), ...
            'ARBDroplinkBlade',    get_row_xyz(arb_tbl, 'ARB Droplink Blade'), ...
            'ARBBladeTorsionBar',  get_row_xyz(arb_tbl, 'ARB Blade Torsion Bar'));
    end
end

function xyz = get_row_xyz(T, name)
    idx = find(strcmpi(strtrim(string(T.Name)), name), 1);
    if isempty(idx)
        if strcmpi(name, 'Tie Rod Rack')
            idx = find(strcmpi(strtrim(string(T.Name)), 'Toe Link Chassis'), 1);
        elseif strcmpi(name, 'Tie Rod Upright')
            idx = find(strcmpi(strtrim(string(T.Name)), 'Toe Link Upright'), 1);
        end
    end
    if isempty(idx)
        error('opt:missingPt', 'Hiányzó pont a táblázatból: %s', name);
    end
    xyz = [double(T.X(idx)), double(T.Y(idx)), double(T.Z(idx))];
end
