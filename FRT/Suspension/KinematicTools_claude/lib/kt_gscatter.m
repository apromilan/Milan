function h = kt_gscatter(tgt, x, y, z, sz, color)
%KT_GSCATTER Kitoltott pontfelho (scatter3 helyett vonal-markerekkel, gyorsan frissitheto).
    if ischar(color) || isstring(color)
        color = char(color);
    end
    ms = max(3, sqrt(sz));
    h = kt_gplot3(tgt, x(:), y(:), z(:), 'LineStyle', 'none', 'Marker', 'o', ...
        'MarkerSize', ms, 'MarkerFaceColor', color, 'MarkerEdgeColor', color, 'Color', color);
end
