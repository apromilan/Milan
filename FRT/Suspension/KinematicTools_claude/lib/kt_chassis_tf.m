function p = kt_chassis_tf(p0, dz, Rroll, pivot_z)
%KT_CHASSIS_TF Vázpont mozgatása: süllyesztés dz-vel, majd roll a
%   (0, 0, pivot_z) ponton átmenő X tengely körül. p0: 1x3 vagy 3x1, p: 1x3.

    p = p0(:); p(3) = p(3) - dz;
    p = (Rroll * (p - [0; 0; pivot_z]) + [0; 0; pivot_z])';
end
