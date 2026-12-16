function ang = kt_rocker_angle_deg(RK, P9_static, dz, Rroll, pivot_z)
%KT_ROCKER_ANGLE_DEG Rocker elfordulása a statikushoz képest [deg].
%   RK sorai: [tengely; középpont; pushrod rocker pont; ...]

    C  = RK(2, :);
    a  = RK(2, :) - RK(1, :);
    v0 = kt_chassis_tf(P9_static, dz, Rroll, pivot_z) - C;
    v1 = RK(3, :) - C;
    ang = kt_signed_angle_deg(v0, v1, a);
end
