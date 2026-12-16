function p = kt_mirror_y(p)
%KT_MIRROR_Y Y-tükrözés (bal oldali pontból jobb oldali). Mátrixra soronként.

    p(:, 2) = -p(:, 2);
end
