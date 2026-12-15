function ic = kt_ic_sweep(Rk, WC, CP, wheel_travel_range)
%KT_IC_SWEEP IC-k, pillanatnyi tengely és VSA hosszak a teljes sweepre.
%   A kerékút szerinti szomszédos állapotokból számol (kt_instant_centers).
%   Rk : [nW nS nR 3 3] kerékagy-forgatások, WC/CP : [nW nS nR 3]

    [nW, nS, nR, ~] = size(WC);
    ic.front_ic  = zeros(nW, nS, nR, 3);
    ic.side_ic   = zeros(nW, nS, nR, 3);
    ic.ia_dir    = zeros(nW, nS, nR, 3);
    ic.ia_point  = zeros(nW, nS, nR, 3);
    ic.front_vsa = zeros(nW, nS, nR);
    ic.side_vsa  = zeros(nW, nS, nR);
    ic.w         = zeros(nW, nS, nR, 3);
    ic.v         = zeros(nW, nS, nR, 3);

    for ir = 1:nS
        for iroll = 1:nR
            for iz = 1:nW
                cp = reshape(CP(iz, ir, iroll, :), 1, 3);
                if nW > 1
                    [m, p] = kt_neighbor_steps(iz, nW);
                    R_m = reshape(Rk(m, ir, iroll, :, :), 3, 3);
                    R_p = reshape(Rk(p, ir, iroll, :, :), 3, 3);
                    wc_m = reshape(WC(m,  ir, iroll, :), 1, 3) + [0, 0, wheel_travel_range(m)];
                    wc_p = reshape(WC(p,  ir, iroll, :), 1, 3) + [0, 0, wheel_travel_range(p)];
                    wc_c = reshape(WC(iz, ir, iroll, :), 1, 3) + [0, 0, wheel_travel_range(iz)];
                    r = kt_instant_centers(R_m, R_p, wc_m, wc_p, wc_c, cp, wheel_travel_range(iz));
                else
                    r.front = [cp(1), 1e6, 1e6]; r.side = [1e6, cp(2), 1e6];
                    r.ia_dir = [0 0 0]; r.w = [0 0 0]; r.v = [0 0 0];
                end
                ic.front_ic(iz, ir, iroll, :) = r.front;
                ic.side_ic(iz, ir, iroll, :)  = r.side;
                ic.ia_dir(iz, ir, iroll, :)   = r.ia_dir;
                ic.ia_point(iz, ir, iroll, :) = r.front;
                ic.w(iz, ir, iroll, :)        = r.w;
                ic.v(iz, ir, iroll, :)        = r.v;
                ic.front_vsa(iz, ir, iroll) = hypot(r.front(2) - cp(2), r.front(3) - cp(3));
                ic.side_vsa(iz, ir, iroll)  = hypot(r.side(1)  - cp(1), r.side(3)  - cp(3));
            end
        end
    end
end
