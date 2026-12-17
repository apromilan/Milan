function P = kt_daa_axle_solve_side(P0, cons, free_idx, fixed_idx, x7, dz, dy, roll_deg, pivot_z, opts)
%KT_DAA_AXLE_SOLVE_SIDE Egy double A-arm oldal megoldása heave + kormányzás + roll
%   állapotban. A váz (fix pontok és a kormánylécpont) dz-vel süllyed és a
%   (0,0,pivot_z) ponton átmenő X tengely körül roll_deg-gel elfordul;
%   a kezdeti becslés a statikus helyzet ugyanígy transzformálva.

    Rr = kt_roll_matrix(roll_deg);
    Pb = P0;
    for i = fixed_idx
        Pb(i, :) = kt_chassis_tf(P0(i, :), dz, Rr, pivot_z);
    end
    p7 = kt_chassis_tf(P0(7, :) + [0, dy, 0], dz, Rr, pivot_z);
    tgt.x7  = p7(1);
    tgt.z15 = P0(15, 3);
    tgt.y7  = p7(2);
    tgt.z7  = p7(3);
    X0 = zeros(numel(free_idx), 3);
    for k = 1:numel(free_idx)
        X0(k, :) = kt_chassis_tf(P0(free_idx(k), :), dz, Rr, pivot_z);
    end
    x = fsolve(@(x) kt_daa_residuals(x, Pb, cons, free_idx, tgt), reshape(X0', 1, []), opts);
    P = Pb;
    P(free_idx, :) = reshape(x, 3, [])';
end
