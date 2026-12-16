function res = kt_daa_residuals(x, P_base, cons, free_idx, tgt)
%KT_DAA_RESIDUALS Double A-arm kényszer-hibák (fsolve / lsqnonlin).
%   x        : a szabad pontok koordinátái egymás után [x1 y1 z1 x2 ...]
%   P_base   : [nPts 3] pontmátrix (a fix pontok aktuális helyzetével)
%   tgt      : [] (statikus) vagy struktúra a vezérelt értékekkel:
%              x7 (rack x), z7 (rack z), y7 (rack y = kormányzás), z15 (kerékközéppont z)

    P = P_base;
    P(free_idx, :) = reshape(x, 3, [])';
    pr = cons.pairs;
    res = vecnorm(P(pr(:, 2), :) - P(pr(:, 1), :), 2, 2) - pr(:, 3);
    if cons.blade_dot
        res(end+1) = P(17, 2) - P(18, 2);
    end
    if ~isempty(tgt)
        res = [res; P(7, 1) - tgt.x7; P(7, 3) - tgt.z7; P(15, 3) - tgt.z15; P(7, 2) - tgt.y7];
    end
end
