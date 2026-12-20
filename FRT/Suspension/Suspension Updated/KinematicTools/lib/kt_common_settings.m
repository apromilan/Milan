function st = kt_common_settings(cfg)
%KT_COMMON_SETTINGS A Settings lap értékei egységes struktúrában.

    st.wheel_travel_range = row(kt_setting(cfg, 'WheelTravel'));
    st.steering_range     = row(kt_setting(cfg, 'Steering'));
    st.roll_range         = row(kt_setting(cfg, 'Roll'));
    check_zero(cfg, st.wheel_travel_range, 'WheelTravel');
    check_zero(cfg, st.steering_range,     'Steering');
    check_zero(cfg, st.roll_range,         'Roll');
    if numel(st.wheel_travel_range) < 2
        error('kt:badRange', '%s: a WheelTravel tartománynak legalább 2 eleme kell legyen!', cfg.name);
    end

    st.wheel_radius = kt_setting(cfg, 'WheelRadius');
    st.rim_diameter = kt_setting(cfg, 'RimDiameter');
    st.tire_width   = kt_setting(cfg, 'TireWidth');
    st.tire_alpha   = kt_setting(cfg, 'TireAlpha');
    st.rim_alpha    = kt_setting(cfg, 'RimAlpha');
    st.motor_alpha  = opt_set(cfg, 'MotorAlpha', 1.0);

    st.wheelbase          = kt_setting(cfg, 'Wheelbase');
    st.cg_height          = kt_setting(cfg, 'CGHeight');
    st.static_ride_height = kt_setting(cfg, 'StaticRideHeight');
    st.anti_mode          = lower(strtrim(char(kt_setting(cfg, 'AntiPitchMode'))));
    st.anti_percent       = kt_setting(cfg, 'AntiPitchPercent');
    st.pushrod_force      = kt_setting(cfg, 'PushrodForce');
    if ~any(strcmp(st.anti_mode, {'dive', 'squat'}))
        error('kt:badAntiMode', '%s: AntiPitchMode csak dive vagy squat lehet!', cfg.name);
    end

    st.arb_type = upper(strtrim(char(kt_setting(cfg, 'ARBType'))));
    if strcmp(cfg.type, 'MULTILINK')
        st.pushrod_mount = char(opt_set(cfg, 'PushrodMount', 'upright'));
        st.pushrod_mount = char(string(st.pushrod_mount));
    else
        st.pushrod_mount = char(string(opt_set(cfg, 'PushrodMount', 'upper')));
    end

    if strcmpi(cfg.mode, 'Quarter')
        c.rod_diameter     = row(kt_setting(cfg, 'RodDiameters'));
        c.min_clearance    = kt_setting(cfg, 'MinClearance');
        c.motor_radius     = kt_setting(cfg, 'MotorRadius');
        c.motor_length     = kt_setting(cfg, 'MotorLength');
        c.motor_y_offset   = kt_setting(cfg, 'MotorOffset');
        c.rim_inner_radius = kt_setting(cfg, 'RimInnerRadius');
        c.rim_outer_radius = kt_setting(cfg, 'RimOuterRadius');
        c.rim_width        = kt_setting(cfg, 'RimWidth');
        c.rim_y_offset     = kt_setting(cfg, 'RimOffset');
        st.collision = c;
    else
        c.rod_diameter     = opt_set(cfg, 'RodDiameters',   [20 20 20 20 12 16]);
        c.min_clearance    = opt_set(cfg, 'MinClearance',   3);
        c.motor_radius     = opt_set(cfg, 'MotorRadius',    48);
        c.motor_length     = opt_set(cfg, 'MotorLength',    160.2);
        c.motor_y_offset   = opt_set(cfg, 'MotorOffset',    -63.4);
        c.rim_inner_radius = opt_set(cfg, 'RimInnerRadius', 119);
        c.rim_outer_radius = opt_set(cfg, 'RimOuterRadius', 124.5);
        c.rim_width        = opt_set(cfg, 'RimWidth',       195);
        c.rim_y_offset     = opt_set(cfg, 'RimOffset',      0);
        st.collision = c;
    end
end

function v = opt_set(cfg, name, def)
    try
        v = kt_setting(cfg, name);
        if isnumeric(def) && numel(def) > 1, v = double(v(:)'); end
    catch
        v = def;
    end
end

function v = row(v)
    v = double(v(:)');
end

function check_zero(cfg, r, name)
    if ~any(r == 0)
        error('kt:noZero', '%s: a(z) %s tartománynak tartalmaznia kell a 0-t!', cfg.name, name);
    end
end
