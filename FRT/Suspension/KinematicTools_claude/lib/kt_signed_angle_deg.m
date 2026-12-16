function ang = kt_signed_angle_deg(v0, v1, a)
%KT_SIGNED_ANGLE_DEG Előjeles szög v0 -> v1 között az a tengely körül [deg].

    a  = a(:) / norm(a);
    v0 = v0(:) - a * (a' * v0(:));
    v1 = v1(:) - a * (a' * v1(:));
    ang = rad2deg(atan2(a' * cross(v0, v1), v0' * v1));
end
