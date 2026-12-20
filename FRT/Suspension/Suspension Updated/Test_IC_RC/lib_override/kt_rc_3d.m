function [RC, dg] = kt_rc_3d(cp_L, fic_L, sic_L, cp_R, fic_R, sic_R)
%KT_RC_3D Kinematikus Roll Center 3D-ben (OptimumKinematics 3-sikos modszer).
%   1. Bal sik : (CP_L, FrontIC_L, SideIC_L)
%   2. Jobb sik: (CP_R, FrontIC_R, SideIC_R)
%   3. Fuggoleges tengelysik a ket kontaktfolton at: (CP_L, CP_R, [0 0 1])
%   A harom sik metszespontja adja pontosan a 3D [X; Y; Z] Roll Centert.
%
%   Visszafele kompatibilis: ha a 3. ill. 6. argumentum egysegnyi iranyvektor
%   (regi hivas ia_dir-rel), a cross(fic - cp, dir) automatikusan mukodik vele is.

    CP_L = cp_L(:)'; CP_R = cp_R(:)';
    F_L  = fic_L(:)'; F_R = fic_R(:)';
    S_L  = sic_L(:)'; S_R = sic_R(:)';

    dg.N_L = [0 0 0]; dg.N_R = [0 0 0]; dg.d = [0 0 0]; dg.P0 = [0 0 0];
    dg.x_RC = 0.5 * (CP_L(1) + CP_R(1));

    if abs(norm(S_L) - 1) < 1e-4 && norm(S_L - CP_L) > 50
        v2L = S_L;
    else
        v2L = S_L - CP_L;
    end
    if abs(norm(S_R) - 1) < 1e-4 && norm(S_R - CP_R) > 50
        v2R = S_R;
    else
        v2R = S_R - CP_R;
    end

    N_L = cross(F_L - CP_L, v2L);
    N_R = cross(F_R - CP_R, v2R);
    N_CP = cross(CP_R - CP_L, [0 0 1]);

    if norm(N_L) < 1e-10 || norm(N_R) < 1e-10 || norm(N_CP) < 1e-10
        RC = [dg.x_RC, 0, 0.5 * (CP_L(3) + CP_R(3))];
        return;
    end
    N_L  = N_L  / norm(N_L);
    N_R  = N_R  / norm(N_R);
    N_CP = N_CP / norm(N_CP);

    A = [N_L; N_R; N_CP];
    b = [dot(N_L, CP_L); dot(N_R, CP_R); dot(N_CP, CP_L)];
    if abs(det(A)) > 1e-10
        RC = (A \ b)';
    else
        M = [N_L(2) N_L(3); N_R(2) N_R(3)];
        if abs(det(M)) > 1e-12
            yz = M \ [N_L(2)*CP_L(2) + N_L(3)*CP_L(3); N_R(2)*CP_R(2) + N_R(3)*CP_R(3)];
            RC = [dg.x_RC, yz(1), yz(2)];
        else
            RC = [dg.x_RC, 0, 0.5 * (CP_L(3) + CP_R(3))];
        end
    end

    d = cross(N_L, N_R);
    if norm(d) > 1e-10, d = d / norm(d); else, d = [1 0 0]; end
    P0 = (pinv([N_L; N_R]) * [dot(N_L, CP_L); dot(N_R, CP_R)])';
    dg.N_L = N_L; dg.N_R = N_R; dg.d = d; dg.P0 = P0;
end
