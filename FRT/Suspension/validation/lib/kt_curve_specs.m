function tabs = kt_curve_specs(res)
%KT_CURVE_SPECS A kerékút függvényében rajzolt görbék leírása (lapok, ábrák, sorozatok).
%   Negyed- és tengely-dashboard ugyanezt használja.
%   Sorozat: curve(S, ir, iroll) -> görbe, value(S, iz, ir, iroll) -> jelmagyarázat értéke.

    zw = res.zero_wheel; zs = res.zero_steer; zr = res.zero_roll;
    st = res.settings;

    abs1 = @(f) @(S, ir, iroll) S.(f)(:, ir, iroll);
    rel1 = @(f) @(S, ir, iroll) S.(f)(:, ir, iroll) - S.(f)(zw, zs, zr);
    abs3 = @(f, c) @(S, ir, iroll) S.(f)(:, ir, iroll, c);
    rel3 = @(f, c) @(S, ir, iroll) S.(f)(:, ir, iroll, c) - S.(f)(zw, zs, zr, c);
    vabs1 = @(f) @(S, iz, ir, iroll) S.(f)(iz, ir, iroll);
    vrel1 = @(f) @(S, iz, ir, iroll) S.(f)(iz, ir, iroll) - S.(f)(zw, zs, zr);
    vabs3 = @(f, c) @(S, iz, ir, iroll) S.(f)(iz, ir, iroll, c);

    ser = @(curve, value, fmt, mk, face) struct('curve', curve, 'value', value, 'fmt', fmt, 'marker', mk, 'face', face);
    plt = @(pos, ttl, yl, series, ylim_ser, pad, lc) struct('pos', pos, 'title', ttl, 'ylabel', yl, ...
        'series', series, 'ylim_series', ylim_ser, 'pad', pad, 'line_color', lc);
    gray = [0.6 0.6 0.6];

    tabs = struct('title', {}, 'grid', {}, 'plots', {});

    p = plt(1, 'Toe angle', 'Toe angle [°]', ser(rel1('toe'), vrel1('toe'), 'Toe = %.3f°', 'o', 'r'), 1, 1, gray);
    p(2) = plt(2, 'Camber angle', 'Camber angle [°]', ser(rel1('camber'), vrel1('camber'), 'Camber = %.3f°', 'o', 'r'), 1, 1, gray);
    p(3) = plt(3, 'Contact patch coordinates', 'Contact patch displacement [mm]', [ ...
        ser(rel3('contact_patch', 1), vabs3('contact_patch', 1), 'X  = %.3f mm', 'o', 'r'), ...
        ser(rel3('contact_patch', 2), vabs3('contact_patch', 2), 'Y  = %.3f mm', 'o', 'b'), ...
        ser(rel3('contact_patch', 3), vabs3('contact_patch', 3), 'Z  = %.3f mm', 'o', 'g')], 2, 1, gray);
    p(4) = plt(4, 'Virtual swing arm length', 'Virtual swing arm length [mm]', [ ...
        ser(abs1('front_vsa'), vabs1('front_vsa'), 'Front VSA = %.3f mm', 'o', 'r'), ...
        ser(abs1('side_vsa'),  vabs1('side_vsa'),  'Side VSA  = %.3f mm', 'o', 'g')], 0, 0, gray);
    tabs(end+1) = struct('title', 'Toe / Camber / CP / VSA', 'grid', [2 2], 'plots', p);

    p = plt(1, 'Mechanical Trail', 'Mechanical Trail [mm]', ser(abs1('mechanical_trail'), vabs1('mechanical_trail'), 'Mechanical Trail = %.3f mm', 'o', 'r'), 1, 5, gray);
    p(2) = plt(2, 'Caster Angle', 'Caster Angle [°]', ser(abs1('caster'), vabs1('caster'), 'Caster Angle = %.3f°', 'o', 'r'), 1, 1, gray);
    p(3) = plt(3, 'Scrub Radius', 'Scrub Radius [mm]', ser(abs1('scrub_radius'), vabs1('scrub_radius'), 'Scrub Radius = %.3f mm', 'o', 'r'), 1, 5, gray);
    p(4) = plt(4, 'Kingpin Inclination Angle', 'Kingpin Inclination Angle [°]', ser(abs1('kpi'), vabs1('kpi'), 'KPI = %.3f°', 'o', 'r'), 1, 1, gray);
    tabs(end+1) = struct('title', 'Trail / Caster / Scrub / KPI', 'grid', [2 2], 'plots', p);

    dl = ser(abs1('damper_length'), vabs1('damper_length'), 'Damper Length = %.3f mm', 'o', 'r');
    dm = ser(abs1('damper_MR'), vabs1('damper_MR'), 'Damper MR = %.3f -', 'o', 'r');
    if res.has_arb
        p = plt(1, 'Damper Length', 'Damper Length [mm]', dl, 1, 5, gray);
        p(2) = plt(2, 'Damper Motion Ratio', 'Damper Motion Ratio [-]', dm, 1, 1, gray);
        p(3) = plt(4, 'Anti Roll Bar Angle', 'Anti Roll Bar Angle [°]', ser(abs1('arb_angle'), vabs1('arb_angle'), 'ARB Angle = %.3f °', 'o', 'r'), 1, 5, gray);
        p(4) = plt(5, 'Anti Roll Bar Motion Ratio (blade angle)', 'Anti Roll Bar Motion Ratio [°/mm]', ser(abs1('arb_MR'), vabs1('arb_MR'), 'ARB MR = %.3f °/mm', 'o', 'r'), 1, 1, gray);
        p(5) = plt(6, 'Anti Roll Bar Motion Ratio (droplink)', 'ARB MR: wheel travel / droplink travel [-]', ser(abs1('arb_MR_droplink'), vabs1('arb_MR_droplink'), 'ARB MR (droplink) = %.3f -', 'o', 'r'), 1, 0.1, gray);
        tabs(end+1) = struct('title', 'Damper / ARB', 'grid', [2 3], 'plots', p);
    else
        p = plt(1, 'Damper Length', 'Damper Length [mm]', dl, 1, 5, gray);
        p(2) = plt(2, 'Damper Motion Ratio', 'Damper Motion Ratio [-]', dm, 1, 0.2, gray);
        tabs(end+1) = struct('title', 'Damper', 'grid', [1 2], 'plots', p);
    end

    p = plt(1, 'Front IC coordinates', 'Front IC coordinates [mm]', [ ...
        ser(rel3('front_ic', 1), vabs3('front_ic', 1), 'X  = %.3f mm', 'o', 'r'), ...
        ser(rel3('front_ic', 2), vabs3('front_ic', 2), 'Y  = %.3f mm', 'o', 'b'), ...
        ser(rel3('front_ic', 3), vabs3('front_ic', 3), 'Z  = %.3f mm', 'o', 'g')], 2, 1, gray);
    p(2) = plt(2, 'Side IC coordinates', 'Side IC coordinates [mm]', [ ...
        ser(rel3('side_ic', 1), vabs3('side_ic', 1), 'X  = %.3f mm', 'o', 'r'), ...
        ser(rel3('side_ic', 2), vabs3('side_ic', 2), 'Y  = %.3f mm', 'o', 'b'), ...
        ser(rel3('side_ic', 3), vabs3('side_ic', 3), 'Z  = %.3f mm', 'o', 'g')], 3, 1, gray);
    p(3) = plt(3, 'Half Track', 'Half Track [mm]', ser(abs1('half_track'), vabs1('half_track'), 'Half Track = %.3f mm', 'o', 'r'), 1, 1, gray);
    p(4) = plt(4, 'Ride Height', 'Ride Height [mm]', ser(abs1('ride_height'), vabs1('ride_height'), 'Ride Height = %.3f mm', 'o', 'r'), 1, 1, gray);
    tabs(end+1) = struct('title', 'IC / Half Track / Ride Height', 'grid', [2 2], 'plots', p);

    if strcmp(st.anti_mode, 'squat')
        a_name = 'Anti-Squat'; a_pct = '%%Rdrive'; phi = '\Phi_R';
    else
        a_name = 'Anti-Dive';  a_pct = '%%Fbrake'; phi = '\Phi_F';
    end
    a_ttl = sprintf(['%s (W=%.0f mm, ' a_pct '=%.0f, h_{CG,SM,stat}=%.0f mm)'], a_name, st.wheelbase, st.anti_percent, st.cg_height);
    p = plt(1, a_ttl, [a_name ' [%]'], ser(abs1('anti_pitch'), vabs1('anti_pitch'), [a_name ' = %.2f %%'], 'o', 'r'), 1, 5, [0.2 0.4 0.8]);
    p(2) = plt(2, ['Side-view swing-arm angle ' phi ' (CP \rightarrow Side IC)'], [phi ' [°]'], ...
        ser(abs1('phi_side'), vabs1('phi_side'), [strrep(phi, '\', '\\') ' = %.3f °'], 'o', 'r'), 1, 2, [0.8 0.3 0.1]);
    tabs(end+1) = struct('title', [a_name ' / ' phi(2:end)], 'grid', [1 2], 'plots', p);
end
