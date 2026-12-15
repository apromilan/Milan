function upd = kt_curve_tabs(tg, res, sides)
%KT_CURVE_TABS Gorbe-lapok letrehozasa egy uifigure uitabgroup-ban (uiaxes).
%   sides = {'L'} (negyedauto) vagy {'L', 'R'} (tengely: jobb oldal szaggatott).

    tabs = kt_curve_specs(res);
    wt = res.wheel_travel_range(:);
    styles = struct('ls', {'-', '--'}, 'mk', {'o', 's'}, 'prefix', {'', ''});
    if numel(sides) > 1
        styles(1).prefix = 'L: '; styles(2).prefix = 'R: ';
    end

    H = {};
    for t = 1:numel(tabs)
        tab = uitab(tg, 'Title', tabs(t).title);
        g = uigridlayout(tab, tabs(t).grid);
        g.Padding = [8 8 8 8]; g.RowSpacing = 8; g.ColumnSpacing = 8;

        for k = 1:numel(tabs(t).plots)
            pd = tabs(t).plots(k);
            nCols = tabs(t).grid(2);
            r_idx = ceil(pd.pos / nCols);
            c_idx = mod(pd.pos - 1, nCols) + 1;

            ax = uiaxes(g);
            ax.Layout.Row = r_idx; ax.Layout.Column = c_idx;
            hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');
            title(ax, pd.title); xlabel(ax, 'Wheel travel [mm]'); ylabel(ax, pd.ylabel);
            ax.FontSize = 11;

            h.ax = ax; h.pd = pd; h.curves = gobjects(0); h.points = gobjects(0);
            for sd = 1:numel(sides)
                for q = 1:numel(pd.series)
                    s = pd.series(q);
                    h.curves(end+1) = plot(ax, wt, zeros(size(wt)), styles(sd).ls, 'Color', pd.line_color, ...
                        'LineWidth', 2, 'HandleVisibility', 'off'); %#ok<AGROW>
                    h.points(end+1) = plot(ax, 0, 0, styles(sd).mk, 'Color', s.face, ...
                        'MarkerFaceColor', s.face, 'MarkerSize', 9); %#ok<AGROW>
                end
            end
            H{end+1} = h; %#ok<AGROW>
        end
    end

    % Ertek-felirat (a legend frissitese huzas kozben tul lassu, ezert egy
    % szinezett, tobbsoros szovegdobozt hasznalunk helyette)
    for n0 = 1:numel(H)
        H{n0}.txt = text(H{n0}.ax, 0.02, 0.97, '', 'Units', 'normalized', ...
            'VerticalAlignment', 'top', 'HorizontalAlignment', 'left', 'FontSize', 10, ...
            'Interpreter', 'tex', 'EdgeColor', [0.6 0.6 0.6], 'Margin', 3, ...
            'HandleVisibility', 'off', 'PickableParts', 'none');
        H{n0}.cols = cell(1, numel(H{n0}.points));
        for q0 = 1:numel(H{n0}.points)
            c = H{n0}.points(q0).MarkerFaceColor;
            H{n0}.cols{q0} = sprintf('\\color[rgb]{%.3f %.3f %.3f}\\bullet\\color[rgb]{%.3f %.3f %.3f} ', c, c);
        end
    end

    upd = @update;
    last_curve = [NaN NaN];
    Y = cell(1, numel(H));

    function update(iz, ir, iroll)
        new_curves = ~isequal(last_curve, [ir iroll]);
        last_curve = [ir iroll];
        for n = 1:numel(H)
            h = H{n}; pd = h.pd; k = 0;
            lim_data = []; labels = {};
            if new_curves, Y{n} = {}; end
            for sd = 1:numel(sides)
                S = res.(sides{sd});
                for q = 1:numel(pd.series)
                    k = k + 1;
                    s = pd.series(q);
                    if new_curves
                        y = s.curve(S, ir, iroll);
                        Y{n}{k} = y;
                        set(h.curves(k), 'YData', y);
                        if q == pd.ylim_series
                            lim_data = [lim_data; y(:)]; %#ok<AGROW>
                        end
                    else
                        y = Y{n}{k};
                    end
                    set(h.points(k), 'XData', wt(iz), 'YData', y(iz));
                    labels{k} = [h.cols{k} styles(sd).prefix sprintf(s.fmt, s.value(S, iz, ir, iroll))]; %#ok<AGROW>
                end
            end
            h.txt.String = labels;
            lim_data = lim_data(isfinite(lim_data));
            if new_curves && pd.ylim_series > 0 && ~isempty(lim_data)
                ylim(h.ax, [min(lim_data) - pd.pad, max(lim_data) + pd.pad]);
            end
        end
    end
end
