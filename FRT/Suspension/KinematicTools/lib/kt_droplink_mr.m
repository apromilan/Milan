function MR = kt_droplink_mr(wheel_travel_range, blade, zero_idx)
%KT_DROPLINK_MR ARB áttétel: kerékút / a blade végének ívmenti elmozdulása.
%   blade    : [nW nS nR 3] blade vektor (blade vég - torziós rúd pont)
%   zero_idx : [iz ir iroll] statikus állapot – az előjelet úgy állítja, hogy
%              statikusan pozitív legyen.
%   A blade szöge az X-Z síkban: phi = atan2(b_x, b_z), ívhossz = r * dphi.

    wt = wheel_travel_range(:);
    [nW, nS, nR, ~] = size(blade);
    MR = nan(nW, nS, nR);
    if nW < 2, return; end
    for ir = 1:nS
        for iroll = 1:nR
            for iz = 1:nW
                [m, p] = kt_neighbor_steps(iz, nW);
                b_m = reshape(blade(m, ir, iroll, :), 1, 3);
                b_p = reshape(blade(p, ir, iroll, :), 1, 3);
                phi_m = atan2(b_m(1), b_m(3));
                phi_p = atan2(b_p(1), b_p(3));
                dphi  = atan2(sin(phi_p - phi_m), cos(phi_p - phi_m));
                ds    = norm(b_m + b_p) / 2 * dphi;
                if abs(ds) > 1e-9
                    MR(iz, ir, iroll) = (wt(p) - wt(m)) / ds;
                end
            end
        end
    end
    m0 = MR(zero_idx(1), zero_idx(2), zero_idx(3));
    if ~isnan(m0) && m0 ~= 0
        MR = MR * sign(m0);
    end
end
