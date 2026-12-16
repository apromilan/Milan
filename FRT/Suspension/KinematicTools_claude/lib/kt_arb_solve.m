function [Parb, phiL, phiR, twist] = kt_arb_solve(arb, D_L, D_R, dz, Rroll, pivot_z)
%KT_ARB_SOLVE Stabilizátor állapot: a két blade elfordulása a torziós tengely
%   körül úgy, hogy a droplinkek hossza állandó maradjon.
%   D_L, D_R : droplink rocker oldali vége (a rockerrel együtt mozog)
%   Parb     : [6 3] = droplink-rocker L, blade L, torziós rúd L, ugyanez jobbra
%   phiL/phiR: blade elfordulás [deg], twist = phiL - phiR

    a   = (Rroll * arb.axis_dir(:))';
    TL  = kt_chassis_tf(arb.T_L, dz, Rroll, pivot_z);
    TR  = kt_chassis_tf(arb.T_R, dz, Rroll, pivot_z);
    BL0 = kt_chassis_tf(arb.B_L, dz, Rroll, pivot_z);
    BR0 = kt_chassis_tf(arb.B_R, dz, Rroll, pivot_z);
    pL  = kt_solve_circle_angle(BL0, TL, a, D_L, arb.L_drop_L, 0);
    pR  = kt_solve_circle_angle(BR0, TR, a, D_R, arb.L_drop_R, 0);
    BL  = TL + kt_rodrigues(BL0 - TL, a, pL);
    BR  = TR + kt_rodrigues(BR0 - TR, a, pR);
    Parb  = [D_L(:)'; BL; TL; D_R(:)'; BR; TR];
    phiL  = rad2deg(pL);
    phiR  = rad2deg(pR);
    twist = phiL - phiR;
end
