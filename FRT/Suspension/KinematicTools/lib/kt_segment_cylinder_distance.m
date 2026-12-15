function d = kt_segment_cylinder_distance(p0, p1, c_center, c_axis, radius, height)
%KT_SEGMENT_CYLINDER_DISTANCE Szakasz és véges (tömör) henger távolsága
%   (a szakasz 25 pontjában mintavételezve).

    p0 = p0(:); p1 = p1(:); c_center = c_center(:); c_axis = c_axis(:);
    c_axis = c_axis / (norm(c_axis) + 1e-15);
    n = 24; d = inf; half_h = height / 2;
    for k = 0:n
        p = p0 + (k/n) * (p1 - p0);
        w = p - c_center;
        axial = dot(w, c_axis);
        radial = norm(w - axial * c_axis);
        if abs(axial) <= half_h
            d = min(d, max(0, radial - radius));
        elseif radial <= radius
            d = min(d, abs(axial) - half_h);
        else
            d = min(d, norm([radial - radius; abs(axial) - half_h]));
        end
    end
end
