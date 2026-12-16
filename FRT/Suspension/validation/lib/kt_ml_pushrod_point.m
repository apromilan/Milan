function P10 = kt_ml_pushrod_point(push_link, P10_s, ml, s)
%KT_ML_PUSHROD_POINT A pushrod kerékoldali végének aktuális helyzete.
%   push_link = 0: a csonkállvánnyal együtt mozog, 1..5: az adott linken ül.
%   ml: statikus multilink adatok, s: aktuális állapot (kt_ml_solve_side).

    if push_link == 0
        P10 = s.WC(:)' + (s.R * (P10_s(:) - ml.WC(:)))';
    else
        k  = push_link;
        Rl = kt_rot_between(ml.K(k, :) - ml.C(k, :), s.K(k, :) - s.C(k, :));
        P10 = s.C(k, :) + (Rl * (P10_s(:) - ml.C(k, :)'))';
    end
end
