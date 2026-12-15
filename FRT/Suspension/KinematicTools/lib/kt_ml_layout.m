function P = kt_ml_layout(s, RK)
%KT_ML_LAYOUT Multilink állapot -> 17 pontos egységes pontmátrix (kt_ml_points).
%   s: kt_ml_solve_side kimenete, RK: kt_rocker_solve kimenete.

    P = zeros(17, 3);
    P(1:2:9, :)  = s.C;
    P(2:2:10, :) = s.K;
    P(11, :) = s.WC;
    P(12, :) = RK(3, :);   % pushrod rocker
    P(13, :) = RK(6, :);   % pushrod upright
    P(14, :) = RK(1, :);   % rocker axis
    P(15, :) = RK(2, :);   % rocker center
    P(16, :) = RK(4, :);   % damper rocker
    P(17, :) = RK(5, :);   % damper chassis
end
