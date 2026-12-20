function [res, level, changed] = kt_apply_live_settings(res, new_set, prev_set)
%KT_APPLY_LIVE_SETTINGS Modositott Settings alkalmazasa egy mar kiszamolt eredmenyre.
%   [res, level, changed] = kt_apply_live_settings(res, new_set, prev_set)
%     new_set / prev_set : a GUI Settings tablajabol kepzett nyers struct-ok
%     level:
%       'none'   - nincs valtozas
%       'visual' - csak megjelenites (atlatszosag, felni/gumi meret, utkozes-geometria):
%                  a res.settings frissul, ujraszamolas nem kell
%       'post'   - utoszamitas (anti-dive/squat, hasmagassag, pushrod ero):
%                  a res L/R oldalainak utoszamitasa es tablazatai frissulnek
%       'full'   - kinematikai valtozas (tartomanyok, kerekmeret, ARB, pushrod bekotes):
%                  teljes ujraszamolas szukseges (res valtozatlan)
%   changed: a modosult beallitasok nevei.

    visual_keys = {'TireAlpha', 'RimAlpha', 'MotorAlpha', 'RimDiameter', 'TireWidth', 'RodDiameters', 'MinClearance', ...
                   'MotorRadius', 'MotorLength', 'MotorOffset', 'RimInnerRadius', 'RimOuterRadius', ...
                   'RimWidth', 'RimOffset'};
    post_keys   = {'Wheelbase', 'CGHeight', 'StaticRideHeight', 'AntiPitchMode', 'AntiPitchPercent', 'PushrodForce'};

    keys = union(fieldnames(new_set), fieldnames(prev_set));
    changed = {};
    for k = 1:numel(keys)
        a = get_parsed(new_set, keys{k});
        b = get_parsed(prev_set, keys{k});
        if ~isequaln(a, b)
            changed{end+1} = keys{k}; %#ok<AGROW>
        end
    end

    if isempty(changed)
        level = 'none';
        return;
    end
    if ~all(ismember(changed, [visual_keys, post_keys]))
        level = 'full';
        return;
    end

    % Uj settings struktura (validalas is: hibas ertekre itt hibat dob)
    cfg.S = struct();
    fn = fieldnames(new_set);
    for k = 1:numel(fn)
        cfg.S.(fn{k}) = kt_parse_value(new_set.(fn{k}));
    end
    cfg.name = res.name;
    cfg.type = upper(res.model);
    cfg.mode = res.mode;
    if strcmpi(res.mode, 'Quarter'), cfg.S.Roll = 0; end
    st_new = kt_common_settings(cfg);

    % A kinematikai tartomanyok maradjanak a kiszamolt eredmenyeit
    st_new.wheel_travel_range = res.settings.wheel_travel_range;
    st_new.steering_range     = res.settings.steering_range;
    st_new.roll_range         = res.settings.roll_range;
    st_new.wheel_radius       = res.settings.wheel_radius;
    res.settings = st_new;

    if any(ismember(changed, post_keys))
        level = 'post';
        if strcmpi(res.model, 'DAA')
            pidx = struct('push_rocker', 9, 'push_upright', 10);
        else
            pidx = struct('push_rocker', 12, 'push_upright', 13);
        end
        z = [res.zero_wheel, res.zero_steer, res.zero_roll];
        wt = res.wheel_travel_range;
        res.L = kt_side_post(res.L, wt, st_new, z, pidx);
        if isfield(res, 'R') && isstruct(res.R) && ~isempty(res.R)
            res.R = kt_side_post(res.R, wt, st_new, z, pidx);
        end
        keep = struct();
        if isfield(res, 'tables') && isstruct(res.tables)
            keep = res.tables;
        end
        tb = kt_build_result_tables(res);
        f = fieldnames(tb);
        for k = 1:numel(f), keep.(f{k}) = tb.(f{k}); end
        res.tables = keep;
    else
        level = 'visual';
    end
end

function v = get_parsed(s, key)
    if isfield(s, key)
        v = kt_parse_value(s.(key));
        if ischar(v) || isstring(v), v = lower(strtrim(char(v))); end
    else
        v = [];
    end
end
