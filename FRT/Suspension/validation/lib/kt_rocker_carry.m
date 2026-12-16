function D = kt_rocker_carry(RK_static, RK_cur, D_static)
%KT_ROCKER_CARRY Egy rockerhez rögzített pont (pl. ARB droplink bekötés)
%   aktuális helyzete. RK sorai: [tengely; középpont; pushrod; damper; ...],
%   a forgatást az első 4 sorból számolja (Kabsch).

    A = RK_static(1:4, :); B = RK_cur(1:4, :);
    muA = mean(A, 1);
    [R, muB] = kt_kabsch_rotation(A - muA, B);
    D = (R * (D_static(:) - muA(:)))' + muB;
end
