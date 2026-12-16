function tbls = kt_build_result_tables(res)
%KT_BUILD_RESULT_TABLES A korabban Excelbe es Command Window-ba irt tablazatok
%   (3x3 matrixok + sarokertek tablak) eloallitasa .mat tarolashoz es GUI-hoz.
    
    if isfield(res, 'mode') && strcmpi(res.mode, 'FullVehicle')
        tbls = struct();
        if isfield(res, 'resF') && isstruct(res.resF)
            tbls.Front = kt_build_result_tables(res.resF);
        end
        if isfield(res, 'resR') && isstruct(res.resR)
            tbls.Rear = kt_build_result_tables(res.resR);
        end
        return;
    end

    tbls = struct();
    if isfield(res, 'resF') || isfield(res, 'resR') || ~isfield(res, 'L') || ~isstruct(res.L)
        % Teljes jarmu (mode mezo nelkul) vagy hianyos eredmeny: nincs bal oldali adat
        if isfield(res, 'resF') && isstruct(res.resF), tbls.Front = kt_build_result_tables(res.resF); end
        if isfield(res, 'resR') && isstruct(res.resR), tbls.Rear  = kt_build_result_tables(res.resR); end
        return;
    end
    tbls.matrix_3x3_L = build_3x3_side(res, res.L, true);
    tbls.corner_L     = build_corners_side(res, res.L);
    if isfield(res, 'R') && ~isempty(res.R)
        tbls.matrix_3x3_R = build_3x3_side(res, res.R, false);
        tbls.corner_R     = build_corners_side(res, res.R);
    else
        tbls.matrix_3x3_R = {};
        tbls.corner_R     = [];
    end
end

function out = build_3x3_side(res, S, is_left)
    zw = res.zero_wheel; zs = res.zero_steer; zr = res.zero_roll;
    nW = numel(res.wheel_travel_range); nS = numel(res.steering_range);

    steer_idx  = [1, zs, nS];
    travel_idx = [nW, zw, 1];
    steer_lbl  = kt_steer_labels(res);
    if ~is_left && numel(res.steering_range) > 1
        steer_lbl = steer_lbl([3 2 1]);
    end
    col_lbl  = {'compression', 'static', 'rebound'};
    par_lbl  = {'toe', 'camber', 'kpi', 'caster', 'kpi trail', 'caster trail'};
    par_unit = {'°', '°', '°', '°', ' mm', ' mm'};

    sl = @(M) M(:, :, zr);
    par_data = {sl(S.toe) - S.toe(zw, zs, zr), sl(S.camber) - S.camber(zw, zs, zr), ...
                sl(S.kpi), sl(S.caster), sl(S.scrub_radius), sl(S.mechanical_trail)};

    out = repmat({''}, 21, 5);
    out(1, 3:5) = col_lbl;
    for b = 1:3
        r0 = 2 + (b - 1) * 7;
        out{r0, 1} = steer_lbl{b};
        for p = 1:6
            row = r0 + p - 1;
            out{row, 2} = par_lbl{p};
            for c = 1:3
                v = round(par_data{p}(travel_idx(c), steer_idx(b)) * 1000) / 1000;
                if v == 0
                    out{row, 2 + c} = ['0' par_unit{p}];
                else
                    out{row, 2 + c} = sprintf('%.3f%s', v, par_unit{p});
                end
            end
        end
    end
end

function corners = build_corners_side(res, S)
    zr = res.zero_roll;
    nW = numel(res.wheel_travel_range); nS = numel(res.steering_range);
    zw = res.zero_wheel; zs = res.zero_steer;
    if strcmp(res.settings.anti_mode, 'squat'), anti = 'AntiSquat [%]'; else, anti = 'AntiDive [%]'; end

    list = {'KPI [°]', S.kpi; 'Caster [°]', S.caster; 'Camber [°]', S.camber; 'Toe [°]', S.toe; ...
            'Scrub [mm]', S.scrub_radius; 'Trail [mm]', S.mechanical_trail; ...
            anti, S.anti_pitch; 'PhiSide [°]', S.phi_side};

    corners = struct('name', {}, 'rows', {}, 'cols', {}, 'values', {});
    for k = 1:size(list, 1)
        M = list{k, 2}(:, :, zr);
        corners(k).name   = list{k, 1};
        corners(k).rows   = {'Max Berugózás', '0 Rugózás', 'Max Kirugózás'};
        corners(k).cols   = {'Min Kormány', '0 Kormány', 'Max Kormány'};
        corners(k).values = [ ...
            M(nW, 1), M(nW, zs), M(nW, nS); ...
            M(zw, 1), M(zw, zs), M(zw, nS); ...
            M(1,  1), M(1,  zs), M(1,  nS)];
    end
end
