function kt_print_corner_tables(res)
%KT_PRINT_CORNER_TABLES A fő paraméterek a sweep sarkaiban (konzolra), bal kerék.

    S  = res.L;
    zr = res.zero_roll;
    nW = numel(res.wheel_travel_range); nS = numel(res.steering_range);
    zw = res.zero_wheel; zs = res.zero_steer;
    if strcmp(res.settings.anti_mode, 'squat'), anti = 'AntiSquat'; else, anti = 'AntiDive'; end
    list = {'KPI', S.kpi; 'Caster', S.caster; 'Camber', S.camber; 'Toe', S.toe; ...
            'Scrub', S.scrub_radius; 'Trail', S.mechanical_trail; anti, S.anti_pitch; 'PhiSide', S.phi_side};
    for k = 1:size(list, 1)
        M = list{k, 2}(:, :, zr);
        fprintf('\n=========================================================\n');
        fprintf(' %s ÉRTÉKEK\n', list{k, 1});
        fprintf('=========================================================\n');
        fprintf('              | Min Kormány |   0 Kormány  | Max Kormány |\n');
        fprintf('---------------------------------------------------------\n');
        fprintf('Max Berugózás | %11.3f | %12.3f | %11.3f |\n', M(nW, 1), M(nW, zs), M(nW, nS));
        fprintf('0 Rugózás     | %11.3f | %12.3f | %11.3f |\n', M(zw, 1), M(zw, zs), M(zw, nS));
        fprintf('Max Kirugózás | %11.3f | %12.3f | %11.3f |\n', M(1, 1),  M(1, zs),  M(1, nS));
    end
end
