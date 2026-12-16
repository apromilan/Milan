function d = kt_segment_rim_distance(p0, p1, rim_center, rim_axis, r_inner, r_outer, width)
%KT_SEGMENT_RIM_DISTANCE Szakasz távolsága a felni gyűrűjétől (r_inner..r_outer,
%   a felni szélességén belül). 0 = a szakasz a felni anyagában van, inf = a
%   szakasz nem esik a felni szélességébe.

    p0 = p0(:); p1 = p1(:); rim_center = rim_center(:); rim_axis = rim_axis(:);
    half_w = width / 2;
    n = 24; d = inf;
    for k = 0:n
        pt = p0 + (k/n) * (p1 - p0);
        w = pt - rim_center;
        axial = dot(w, rim_axis);
        radial = norm(w - axial * rim_axis);
        if abs(axial) <= half_w
            if radial < r_inner
                dk = r_inner - radial;
            elseif radial > r_outer
                dk = radial - r_outer;
            else
                dk = 0;
            end
            d = min(d, dk);
        end
    end
end
