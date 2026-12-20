function kt_draw_ic_line(ax, cp, ic, color, label_prefix)
%KT_DRAW_IC_LINE Szaggatott vonal a kontaktfolttól az IC-ig (végtelen IC esetén
%   2500 mm-es irányvonal). Opcionális 5. argumentum: label_prefix -> 3D koordináta
%   felirat (X, Y, Z) kiírása az IC pontra. ax: tengely vagy kt_scene.

    cp = cp(:)'; ic = ic(:)';
    has_lbl = nargin >= 5 && ~isempty(label_prefix);
    if ~all(isfinite(cp)) || ~all(isfinite(ic))
        kt_gplot3(ax, [NaN NaN], [NaN NaN], [NaN NaN], '--', 'Color', color, 'LineWidth', 1.5);
        kt_gplot3(ax, NaN, NaN, NaN, 'o', 'MarkerFaceColor', color, 'MarkerEdgeColor', 'k', 'MarkerSize', 7, 'Color', color);
        if has_lbl
            kt_gtext(ax, NaN, NaN, NaN, '', 'Color', color, 'FontSize', 9, 'FontWeight', 'bold');
        end
        return;
    end

    d = norm(ic - cp);
    if d > 1e4
        dir = (ic - cp) / max(d, 1e-12);
        e = cp + dir * 2500;
        icm = nan(1, 3);
        txt_pos = e;
        txt_str = sprintf(' %s (\\infty)', label_prefix);
    else
        e = ic;
        icm = ic;
        txt_pos = ic;
        txt_str = sprintf(' %s\n (%.3f, %.3f, %.3f)', label_prefix, ic(1), ic(2), ic(3));
    end
    kt_gplot3(ax, [cp(1) e(1)], [cp(2) e(2)], [cp(3) e(3)], '--', 'Color', color, 'LineWidth', 1.5);
    kt_gplot3(ax, icm(1), icm(2), icm(3), 'o', 'MarkerFaceColor', color, 'MarkerEdgeColor', 'k', 'MarkerSize', 7, 'Color', color);
    if has_lbl
        kt_gtext(ax, txt_pos(1), txt_pos(2), txt_pos(3), txt_str, ...
            'Color', color, 'FontSize', 9, 'FontWeight', 'bold');
    end
end
