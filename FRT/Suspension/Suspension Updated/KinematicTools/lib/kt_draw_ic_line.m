function kt_draw_ic_line(ax, cp, ic, color)
%KT_DRAW_IC_LINE Szaggatott vonal a kontaktfolttól az IC-ig (végtelen IC esetén
%   2500 mm-es irányvonal). ax: tengely vagy kt_scene.

    cp = cp(:)'; ic = ic(:)';
    if norm(ic - cp) > 1e4
        dir = (ic - cp) / norm(ic - cp);
        e = cp + dir * 2500;
        icm = nan(1, 3);
    else
        e = ic;
        icm = ic;
    end
    kt_gplot3(ax, [cp(1) e(1)], [cp(2) e(2)], [cp(3) e(3)], '--', 'Color', color, 'LineWidth', 1.5);
    kt_gplot3(ax, icm(1), icm(2), icm(3), 'o', 'MarkerFaceColor', color, 'MarkerEdgeColor', 'k', 'MarkerSize', 7, 'Color', color);
end
