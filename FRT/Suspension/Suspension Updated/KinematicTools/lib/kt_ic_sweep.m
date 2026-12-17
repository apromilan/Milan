function ic = kt_ic_sweep(Rk, WC, CP, wheel_travel_range, roll_range, pivot)
%KT_IC_SWEEP IC-k, pillanatnyi tengely és VSA hosszak a teljes sweepre.
%   A kerékút szerinti szomszédos állapotokból számol (kt_instant_centers).
%   Rk : [nW nS nR 3 3] kerékagy-forgatások, WC/CP : [nW nS nR 3]
%   roll_range, pivot (opcionális, tengelyszámításhoz): roll szögek [deg] és
%   kerékutanként a roll forgáspont magassága. Ezekkel a szomszédos állapotok
%   kerékközéppontja az aktuális vázhelyzetbe kerül (kt_wc_in_current_chassis),
%   így rollnál is a kerék vázhoz képesti mozgásából számol.

    [nW, nS, nR, ~] = size(WC);
    if nargin < 5 || isempty(roll_range), roll_range = zeros(1, nR); end
    if nargin < 6 || isempty(pivot),      pivot      = zeros(nW, 1); end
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
            Rr = kt_roll_matrix(roll_range(iroll));
            for iz = 1:nW
                cp = reshape(CP(iz, ir, iroll, :), 1, 3);
                if nW > 1
                    [m, p] = kt_neighbor_steps(iz, nW);
                    R_m = reshape(Rk(m, ir, iroll, :, :), 3, 3);
                    R_p = reshape(Rk(p, ir, iroll, :, :), 3, 3);
                    wt = wheel_travel_range;
                    wc_m = kt_wc_in_current_chassis(reshape(WC(m, ir, iroll, :), 1, 3), wt(m), pivot(m), wt(iz), pivot(iz), Rr);
                    wc_p = kt_wc_in_current_chassis(reshape(WC(p, ir, iroll, :), 1, 3), wt(p), pivot(p), wt(iz), pivot(iz), Rr);
                    wc_c = reshape(WC(iz, ir, iroll, :), 1, 3);
                    r = kt_instant_centers(R_m, R_p, wc_m, wc_p, wc_c, cp, 0);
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
