function res = kt_result_header(cfg, st, points, has_arb)
%KT_RESULT_HEADER Az eredmény-struktúra közös fejléce (negyed és tengely).

    res.model    = cfg.type;            % 'DAA' / 'MULTILINK'
    res.mode     = cfg.mode;            % 'Quarter' / 'Axle'
    res.name     = cfg.name;
    res.axle     = cfg.axle;            % 'Front' / 'Rear'
    res.settings = st;
    res.point_names = {points.name};
    res.has_arb  = has_arb;
    res.wheel_travel_range = st.wheel_travel_range;
    res.steering_range     = st.steering_range;
    if strcmpi(cfg.mode, 'Quarter')
        res.roll_range = 0;
    else
        res.roll_range = st.roll_range;
    end
    res.wheel_radius = st.wheel_radius;
    pm = ''; if isfield(st, 'pushrod_mount'), pm = st.pushrod_mount; end
    res.draw = kt_draw_spec(cfg.type, numel(points), has_arb, pm);
end
