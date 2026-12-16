function [RC, dg] = kt_rc_3d(cp_L, ia_pt_L, ia_dir_L, cp_R, ia_pt_R, ia_dir_R)
%KT_RC_3D Kinematikus roll center 3D-ben.
%   Mindkét oldalon a kontaktfoltot és a pillanatnyi tengelyt tartalmazó sík.
%   Minden síkot a SAJÁT kontaktfoltja x-énél metszünk el egy függőleges
%   (x = áll.) síkkal: ez az elölnézeti vonal, amely merőleges a kontaktfolt
%   vázhoz képesti sebességére. A két vonal metszéspontja (y, z) a roll center,
%   x-e a két kontaktfolt x-ének átlaga.
%   Szimmetrikus (roll nélküli) helyzetben a két kontaktfolt x-e azonos, és ez
%   pontosan a két sík metszésvonalának döféspontja (OptimumKinematics módszer).
%   Rollnál a kontaktfoltok x-e eltér; az elöl erős bump steer miatt a síkok
%   közel merőlegesek az x tengelyre, ezért egy közös x-nél vett metszés
%   mm-enként több tíz mm-rel eltolná a roll centert. A dg.d / dg.P0 a két sík
%   metszésvonala marad (tájékoztató).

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
    % elölnézeti vonalak a saját kontaktfoltnál: N(2)*(y-cp_y) + N(3)*(z-cp_z) = 0
    M = [N_L(2) N_L(3); N_R(2) N_R(3)];
    if abs(det(M)) > 1e-12
        yz = M \ [N_L(2)*CP_L(2) + N_L(3)*CP_L(3); N_R(2)*CP_R(2) + N_R(3)*CP_R(3)];
        RC = [x_RC, yz(1), yz(2)];
    end
    dg.N_L = N_L; dg.N_R = N_R; dg.d = d; dg.P0 = P0;
end
