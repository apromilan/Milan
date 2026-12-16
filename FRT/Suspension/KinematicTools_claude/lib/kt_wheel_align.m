function R_align = kt_wheel_align(normal)
%KT_WHEEL_ALIGN Forgatasi matrix, amely [0;0;1]-et a wheel normal iranyaba viszi.
%   Kezeli a degeneralt (nulla/NaN) es az ellentetes [0;0;-1] iranyokat is.

    to = normal(:);
    nrm = norm(to);
    if nrm > 0 && all(isfinite(to))
        to = to / nrm;
    else
        to = [0; 0; 1];
    end
    from = [0; 0; 1];
    if norm(to - from) < 1e-6
        R_align = eye(3);
    else
        v = cross(from, to);
        s = norm(v);
        c = dot(from, to);
        if s < 1e-8
            R_align = (c > 0) * eye(3) + (c <= 0) * (-eye(3));
        else
            vx = [0 -v(3) v(2); v(3) 0 -v(1); -v(2) v(1) 0];
            R_align = eye(3) + vx + (vx * vx) * (1 - c) / s^2;
        end
    end
end
