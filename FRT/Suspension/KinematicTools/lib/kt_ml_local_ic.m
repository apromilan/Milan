function ic = kt_ml_local_ic(ml, s0, dz, dy, roll_deg, pivot_z, n0, opts)
%KT_ML_LOCAL_IC Multilink IC-k és CP -> IC meredekség egy állapotban, a
%   +-1 mm kerékúttal szomszédos állapotok megoldásából (véges differencia).
%   s0: az aktuális állapot megoldása (kt_ml_solve_side).

    sm = kt_ml_solve_side(kt_ml_chassis(ml.C, dz - 1, dy, roll_deg, pivot_z), ml, s0.q, n0, opts);
    sp = kt_ml_solve_side(kt_ml_chassis(ml.C, dz + 1, dy, roll_deg, pivot_z), ml, s0.q, n0, opts);
    R_m = kt_kabsch_rotation(ml.A0, sm.K);
    R_p = kt_kabsch_rotation(ml.A0, sp.K);
    ic = kt_instant_centers(R_m, R_p, sm.WC + [0 0 dz - 1], sp.WC + [0 0 dz + 1], ...
        s0.WC + [0 0 dz], s0.cp, dz);
    ic.m = kt_rc_slope(ic.front, s0.cp, ic.w(1), ic.v);
end
