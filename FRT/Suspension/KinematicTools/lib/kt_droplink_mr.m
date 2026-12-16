function MR = kt_droplink_mr(wheel_travel_range, blade, zero_idx, axis_dir)
%KT_DROPLINK_MR ARB áttétel: kerékút / a blade végének ívmenti (tangenciális) elmozdulása.
%   blade    : [nW nS nR 3] blade vektor (blade vég - torziós rúd pont)
%   zero_idx : [iz ir iroll] statikus állapot – az előjelet úgy állítja, hogy
%              statikusan pozitív legyen.
%   axis_dir : opcionális 1x3 egységvektor a torziós tengely irányába (alap: [0 1 0]).
%   A merőleges erőkar: r_perp = norm(b - (b·a)*a), ívhossz: ds = r_perp * dphi.

    if nargin < 4 || isempty(axis_dir) || norm(axis_dir) < 1e-9
        ax = [0 1 0];
    else
        ax = axis_dir(:)' / norm(axis_dir);
    end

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
                bm_p = b_m - dot(b_m, ax) * ax;
                bp_p = b_p - dot(b_p, ax) * ax;
                rm = norm(bm_p);
                rp = norm(bp_p);
                if rm > 1e-9 && rp > 1e-9
                    dphi = atan2(dot(cross(bm_p, bp_p), ax), dot(bm_p, bp_p));
                    ds   = 0.5 * (rm + rp) * dphi;
                    if abs(ds) > 1e-9
                        MR(iz, ir, iroll) = (wt(p) - wt(m)) / ds;
                    end
                end
            end
        end
    end
    m0 = MR(zero_idx(1), zero_idx(2), zero_idx(3));
    if ~isnan(m0) && m0 ~= 0
        MR = MR * sign(m0);
    end
end
