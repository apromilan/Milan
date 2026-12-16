function h = kt_draw_rod(ax, p1, p2, radius, color, alpha)
%KT_DRAW_ROD Henger alakú rúd p1 és p2 között (ax: tengely vagy kt_scene).

    persistent xc0 yc0 zc0
    if isempty(xc0)
        [xc0, yc0, zc0] = cylinder([1 1], 24);
    end
    direction = p2 - p1;
    len = norm(direction);
    if len < 1e-6 || ~all(isfinite(direction))
        % Ures (lathatatlan) felulet, hogy a gyorsitotar sorrendje ne valtozzon
        h = kt_gsurf(ax, nan(2), nan(2), nan(2), 'FaceColor', color, 'EdgeColor', 'none', 'FaceAlpha', alpha);
        return;
    end
    u = direction / len;
    if abs(u(3)) < 0.999
        v = cross([0 0 1], u);
    else
        v = cross([1 0 0], u);
    end
    v = v / norm(v);
    w = cross(u, v);
    xc = radius * xc0; yc = radius * yc0; zc = zc0 * len;
    X = p1(1) + xc.*v(1) + yc.*w(1) + zc.*u(1);
    Y = p1(2) + xc.*v(2) + yc.*w(2) + zc.*u(2);
    Z = p1(3) + xc.*v(3) + yc.*w(3) + zc.*u(3);
    h = kt_gsurf(ax, X, Y, Z, 'FaceColor', color, 'EdgeColor', 'none', 'FaceAlpha', alpha, 'FaceLighting', 'gouraud');
end
