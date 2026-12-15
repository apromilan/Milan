function [RC, dg] = kt_rc_3d(cp_L, ia_pt_L, ia_dir_L, cp_R, ia_pt_R, ia_dir_R)
%KT_RC_3D Kinematikus roll center 3D-ben (OptimumKinematics módszer).
%   Mindkét oldalon a kontaktfoltot és a pillanatnyi tengelyt tartalmazó sík,
%   a két sík metszésvonala és a kontaktfoltok közötti függőleges (x = áll.)
%   sík döféspontja a roll center.

    CP_L = cp_L(:)'; CP_R = cp_R(:)';
    dg.N_L = [0 0 0]; dg.N_R = [0 0 0]; dg.d = [0 0 0]; dg.P0 = [0 0 0];
    dg.x_RC = (CP_L(1) + CP_R(1)) / 2;
    if norm(ia_dir_L) < 1e-10 || norm(ia_dir_R) < 1e-10
        RC = [(CP_L(1) + CP_R(1)) / 2, 0, (CP_L(3) + CP_R(3)) / 2];
        return;
    end
    N_L = cross(ia_dir_L(:)', ia_pt_L(:)' - CP_L); if norm(N_L) > 1e-10, N_L = N_L / norm(N_L); end
    N_R = cross(ia_dir_R(:)', ia_pt_R(:)' - CP_R); if norm(N_R) > 1e-10, N_R = N_R / norm(N_R); end
    d = cross(N_L, N_R);
    if norm(d) > 1e-10, d = d / norm(d); else, d = [1 0 0]; end
    P0 = (pinv([N_L; N_R]) * [dot(N_L, CP_L); dot(N_R, CP_R)])';
    x_RC = dg.x_RC;
    if abs(d(1)) > 1e-10
        t_RC = (x_RC - P0(1)) / d(1);
    else
        t_RC = 0;
    end
    RC = P0 + t_RC * d;
    dg.N_L = N_L; dg.N_R = N_R; dg.d = d; dg.P0 = P0;
end
