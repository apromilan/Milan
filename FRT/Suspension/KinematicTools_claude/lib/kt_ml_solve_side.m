function s = kt_ml_solve_side(C_curr, ml, q0, n0, opts)
%KT_ML_SOLVE_SIDE Egy multilink oldal megoldása adott vázpontokkal (C_curr).
%   ml: K_loc, WC (statikus), L0. n0: a kerék kezdeti normálisa.
%   s.q, s.WC, s.R, s.K (kerékoldali pontok), s.cp (kontaktfolt), s.C (vázpontok)

    s.q  = lsqnonlin(@(q) kt_ml_link_errors(q, C_curr, ml.K_loc, ml.WC, ml.L0), q0, [], [], opts);
    s.WC = [s.q(1), s.q(2), ml.WC(3)];
    s.R  = kt_euler_to_rot(s.q(3), s.q(4), s.q(5));
    s.K  = zeros(5, 3);
    for i = 1:5
        s.K(i, :) = (s.WC' + s.R * ml.K_loc(i, :)')';
    end
    s.C  = C_curr;
    s.cp = kt_contact_patch(s.WC, s.R * n0(:));
end
