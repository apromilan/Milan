function h = kt_draw_cylinder(ax, center, axis_vec, radius, len, color, alpha)
%KT_DRAW_CYLINDER Középpontjára igazított henger (motor, felni). ax: tengely vagy kt_scene.

    u = axis_vec(:)' / norm(axis_vec);
    if abs(u(3)) < 0.999
        v = cross([0 0 1], u);
    else
        v = cross([1 0 0], u);
    end
    v = v / norm(v);
    w = cross(u, v);
    [xc, yc, zc] = cylinder(radius * [1 1], 24);
    zc = (zc - 0.5) * len;
    X = center(1) + xc.*v(1) + yc.*w(1) + zc.*u(1);
    Y = center(2) + xc.*v(2) + yc.*w(2) + zc.*u(2);
    Z = center(3) + xc.*v(3) + yc.*w(3) + zc.*u(3);
    h = kt_gsurf(ax, X, Y, Z, 'FaceColor', color, 'EdgeColor', 'none', 'FaceAlpha', alpha, 'FaceLighting', 'gouraud');
end
