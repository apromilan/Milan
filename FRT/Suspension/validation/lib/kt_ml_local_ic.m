function ic = kt_ml_local_ic(ml, s0, dz, dy, roll_deg, pivot_z, n0, opts)
%KT_ML_LOCAL_IC Multilink IC-k és CP -> IC meredekség egy állapotban, a
%   +-1 mm kerékúttal szomszédos állapotok megoldásából (véges differencia).
%   s0: az aktuális állapot megoldása (kt_ml_solve_side).

    sm = kt_ml_solve_side(kt_ml_chassis(ml.C, dz - 1, dy, roll_deg, pivot_z), ml, s0.q, n0, opts);
    sp = kt_ml_solve_side(kt_ml_chassis(ml.C, dz + 1, dy, roll_deg, pivot_z), ml, s0.q, n0, opts);
    R_m = kt_kabsch_rotation(ml.A0, sm.K);
    R_p = kt_kabsch_rotation(ml.A0, sp.K);
    Rr = kt_roll_matrix(roll_deg);
    wc_m = kt_wc_in_current_chassis(sm.WC, dz - 1, pivot_z, dz, pivot_z, Rr);
    wc_p = kt_wc_in_current_chassis(sp.WC, dz + 1, pivot_z, dz, pivot_z, Rr);
    ic = kt_instant_centers(R_m, R_p, wc_m, wc_p, s0.WC, s0.cp, 0);
    ic.m = kt_rc_slope(ic.front, s0.cp, ic.w(1), ic.v);
end
