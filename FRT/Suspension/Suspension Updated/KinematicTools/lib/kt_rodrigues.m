function w = kt_rodrigues(v, a, t)
%KT_RODRIGUES v vektor elforgatása az a tengely körül t [rad] szöggel (1x3).

    v = v(:); a = a(:) / norm(a);
    w = (v * cos(t) + cross(a, v) * sin(t) + a * (a' * v) * (1 - cos(t)))';
end
