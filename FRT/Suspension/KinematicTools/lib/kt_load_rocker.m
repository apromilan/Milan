function rk = kt_load_rocker(T)
%KT_LOAD_ROCKER Rocker / pushrod / damper pontok a Rocker lapról (bal oldal).

    rk.push_rocker    = kt_get_pt(T, 'Pushrod Rocker');
    rk.push_upright   = kt_get_pt(T, 'Pushrod Upright');
    rk.axis           = kt_get_pt(T, {'Rocker Axis', 'Rocker Pivot Lower'});
    rk.center         = kt_get_pt(T, {'Rocker Center', 'Rocker Pivot Center'});
    rk.damper_rocker  = kt_get_pt(T, 'Damper Rocker');
    rk.damper_chassis = kt_get_pt(T, 'Damper Chassis');
end
