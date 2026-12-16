function F = kt_ml_link_errors(q, C_curr, K_loc, WC_init, L0)
%KT_ML_LINK_ERRORS Multilink linkhossz-hibák. q = [WC_x WC_y rx ry rz],
%   a kerékközéppont z-je rögzített (WC_init(3)).

    WC = [q(1), q(2), WC_init(3)];
    R = kt_euler_to_rot(q(3), q(4), q(5));
    F = zeros(5, 1);
    for i = 1:5
        K_global = WC' + R * K_loc(i, :)';
        F(i) = norm(K_global' - C_curr(i, :)) - L0(i);
    end
end
