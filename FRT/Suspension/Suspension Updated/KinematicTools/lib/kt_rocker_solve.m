function [RK, rock_ang] = kt_rocker_solve(rk, L_push, P10_cur, dz, Rroll, pivot_z)
%KT_ROCKER_SOLVE Rocker helyzete: elforgatás a tengelye körül úgy, hogy a
%   pushrod hossza (L_push) állandó maradjon.
%   RK = [tengely; középpont; pushrod rocker; damper rocker; damper váz; pushrod kerék]

    A     = kt_chassis_tf(rk.axis,          dz, Rroll, pivot_z);
    C     = kt_chassis_tf(rk.center,        dz, Rroll, pivot_z);
    a     = C - A;
    P9_0  = kt_chassis_tf(rk.push_rocker,   dz, Rroll, pivot_z);
    P13_0 = kt_chassis_tf(rk.damper_rocker, dz, Rroll, pivot_z);
    th    = kt_solve_circle_angle(P9_0, C, a, P10_cur, L_push, 0);
    P9    = C + kt_rodrigues(P9_0  - C, a, th);
    P13   = C + kt_rodrigues(P13_0 - C, a, th);
    P14   = kt_chassis_tf(rk.damper_chassis, dz, Rroll, pivot_z);
    RK = [A; C; P9; P13; P14; P10_cur(:)'];
    rock_ang = rad2deg(th);
end
