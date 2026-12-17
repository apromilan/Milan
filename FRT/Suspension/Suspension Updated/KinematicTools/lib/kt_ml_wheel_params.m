function w = kt_ml_wheel_params(s, is_left)
%KT_ML_WHEEL_PARAMS Multilink kerékállás-paraméterek egy állapotra.
%   s: kt_ml_solve_side kimenete (K, C, WC, R, cp).
%   Camber / toe a kerék normálisából, KPI / caster / scrub / trail a
%   kormányzási csavartengelyből (a Link 5 = tie rod mozgatásából számolt
%   pillanatnyi mozgás, a kerékközéppont z-je rögzítve).

    if is_left
        n = s.R * [0; 1; 0];
        w.camber = -atand(n(3) / hypot(n(1), n(2)));
        w.toe    = -atand(n(1) / n(2));
    else
        n = s.R * [0; -1; 0];
        w.camber = -atand(n(3) / hypot(n(1), n(2)));
        w.toe    = atand(n(1) / n(2));
    end

    J = zeros(6, 6);
    for i = 1:5
        vec_link = s.K(i, :) - s.C(i, :);
        vec_r    = s.K(i, :) - s.WC;
        J(i, 1:3) = vec_link;
        J(i, 4:6) = cross(vec_r, vec_link);
    end
    J(6, :) = [0 0 1 0 0 0];
    V_input = zeros(6, 1);
    V_input(5) = (s.K(5, 2) - s.C(5, 2)) * 10;
    tw = J \ V_input;
    v_WC  = tw(1:3);
    omega = tw(4:6);
    omega_norm = norm(omega);
    U = omega / omega_norm;
    if U(3) < 0
        U = -U; omega = -omega; v_WC = -v_WC;
    end
    w.kpi    = atand(-U(2) / U(3));
    w.caster = atand(-U(1) / U(3));
    if ~is_left, w.kpi = -w.kpi; end

    P_isa = s.WC' + cross(omega, v_WC) / (omega_norm^2);
    v_cp  = cross(omega, s.cp(:) - P_isa);
    delta = deg2rad(w.toe);
    if ~is_left, delta = -delta; end
    od = omega(3);
    if abs(od) > 1e-8
        sc = (v_cp(1) * cos(delta) + v_cp(2) * sin(delta)) / od;
        if is_left, sc = -sc; end
        w.scrub = sc;
        w.trail = (v_cp(1) * sin(delta) - v_cp(2) * cos(delta)) / od;
    else
        w.scrub = NaN;
        w.trail = NaN;
    end
    w.half_track = abs(s.cp(2));
end
