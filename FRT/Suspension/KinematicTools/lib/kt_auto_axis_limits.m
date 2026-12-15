function [xl, yl, zl] = kt_auto_axis_limits(P, WC, wheel_r, wheel_w)
%KT_AUTO_AXIS_LIMITS Tengelyhatárok az összes pontból és a kerék méretéből.

    P  = P(all(isfinite(P), 2), :);
    WC = WC(all(isfinite(WC), 2), :);
    ext = [WC + [wheel_r 0 0]; WC - [wheel_r 0 0]; WC + [0 0 wheel_r]; ...
           WC + [0 wheel_w/2 0]; WC - [0 wheel_w/2 0]];
    P  = [P; ext];
    mn = min(P, [], 1); mx = max(P, [], 1);
    mn(3) = min(mn(3), 0);
    m = 0.08 * max(mx - mn) + 20;
    xl = [mn(1) - m, mx(1) + m];
    yl = [mn(2) - m, mx(2) + m];
    zl = [mn(3) - m, mx(3) + m];
end
