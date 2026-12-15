function cp = kt_contact_patch(wheel_center, wheel_normal)
%KT_CONTACT_PATCH Kerék-talaj érintési pont (z = 0 sík).
%   A gravitáció irányát a kerék síkjába vetítjük, és a kerékközéppontból
%   ebben az irányban metsszük a talajt. cp: 1x3.

    n = wheel_normal(:) / norm(wheel_normal);
    g = [0; 0; -1];
    proj = g - dot(g, n) * n;
    if norm(proj) > 1e-6
        down_dir = proj / norm(proj);
    else
        down_dir = [0; 0; -1];
    end
    c = wheel_center(:);
    t_gnd = (0 - c(3)) / down_dir(3);
    cp = (c + t_gnd * down_dir)';
end
