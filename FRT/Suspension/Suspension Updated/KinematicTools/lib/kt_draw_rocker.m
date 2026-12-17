function kt_draw_rocker(ax, RK, D)
%KT_DRAW_ROCKER Rocker, pushrod és damper vonalas rajza (ax: tengely vagy kt_scene).
%   RK = [tengely; középpont; pushrod rocker; damper rocker; damper váz; pushrod kerék]
%   D  = ARB droplink rocker oldali pontja (opcionális)

    kt_gplot3(ax, RK([1 2],1), RK([1 2],2), RK([1 2],3), 'k:', 'LineWidth', 1.5);
    kt_gplot3(ax, RK([2 3 4 2],1), RK([2 3 4 2],2), RK([2 3 4 2],3), '-', 'Color', [1 0.5 0], 'LineWidth', 2.5);
    if nargin < 3 || isempty(D)
        D = nan(1, 3);
    end
    kt_gplot3(ax, [RK(2,1) D(1)], [RK(2,2) D(2)], [RK(2,3) D(3)], '-', 'Color', [1 0.5 0], 'LineWidth', 2.5);
    kt_gplot3(ax, RK([3 6],1), RK([3 6],2), RK([3 6],3), 'g-', 'LineWidth', 2);
    kt_gplot3(ax, RK([4 5],1), RK([4 5],2), RK([4 5],3), 'm-', 'LineWidth', 2);
    kt_gscatter(ax, RK(:,1), RK(:,2), RK(:,3), 20, [1 0.5 0]);
end
