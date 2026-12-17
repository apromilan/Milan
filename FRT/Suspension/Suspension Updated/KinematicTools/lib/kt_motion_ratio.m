function MR = kt_motion_ratio(wheel_travel_range, L, sign_flip)
%KT_MOTION_RATIO Áttétel: d(kerékút) / d(L) központi differenciával
%   (a tartomány szélein egyoldali differencia), minden steer/roll szeletre.
%   L         : [nW nS nR] (pl. damper hossz, pushrod hossz, ARB szög)
%   sign_flip : true -> -dWT/dL (damper: összenyomódás = pozitív MR)
%   Ha |dL| < 1e-9, az eredmény NaN.

    if nargin < 3, sign_flip = false; end
    wt = wheel_travel_range(:);
    [nW, nS, nR] = size(L);
    MR = nan(nW, nS, nR);
    if nW < 2, return; end
    for ir = 1:nS
        for iroll = 1:nR
            for iz = 1:nW
                [m, p] = kt_neighbor_steps(iz, nW);
                dL = L(p, ir, iroll) - L(m, ir, iroll);
                if abs(dL) > 1e-9
                    MR(iz, ir, iroll) = (wt(p) - wt(m)) / dL;
                end
            end
        end
    end
    if sign_flip
        MR = -MR;
    end
end
