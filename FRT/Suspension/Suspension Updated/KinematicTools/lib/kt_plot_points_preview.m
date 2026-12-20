function kt_plot_points_preview(ax, T, ttl, opts)
%KT_PLOT_POINTS_PREVIEW Statikus pontok 3D elonezete a rudakkal osszekotve.
%   T: tabla (Forras, Name, X, Y, Z) - tobb tengely is lehet benne egymas alatt
%      (pl. Front + Rear); a rudakat a pontnevek alapjan, blokkonkent kotjuk ossze.
%   opts.labels (true) : pontnevek kiirasa
%   opts.wheel_radius / opts.tire_width : ha megadott, egyszeru kerek-korvonal

    if nargin < 3, ttl = ''; end
    if nargin < 4, opts = struct(); end
    if ~isfield(opts, 'labels'), opts.labels = true; end

    cla(ax);
    if isempty(T), return; end
    hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');

    names = lower(strtrim(string(T.Name)));
    P = [T.X, T.Y, T.Z];
    src = string(T.Forras);

    % Blokkok: egy tengely pontjai a "Points" forras ujrakezdodeseig tartanak
    blk = cumsum([1; src(2:end) == "Points" & src(1:end-1) ~= "Points"]);

    cols = struct('Points', [0.20 0.55 0.95], 'Rocker', [0.95 0.55 0.15], 'ARB', [0.20 0.75 0.35], 'Contact', [1.00 0.85 0.10]);
    upright_col = [0.55 0.55 0.60];

    light('Parent', ax, 'Position', [1 1 1], 'Style', 'infinite');
    lighting(ax, 'gouraud');

    for b = unique(blk)'
        m = (blk == b);
        nm = names(m); Pb = P(m, :);
        gp = @(al) lookup(nm, Pb, al);

        % --- Lengokarok / linkek (Points) ---
        rods = {
            {'upper fore chassis'}, {'upper upright'};
            {'upper aft chassis'},  {'upper upright'};
            {'lower fore chassis'}, {'lower upright'};
            {'lower aft chassis'},  {'lower upright'};
            {'tie rod rack', 'toe link chassis'}, {'tie rod upright', 'toe link upright'}};
        for i = 1:5
            rods(end+1, :) = {{sprintf('link %d chassis', i), sprintf('link%d chassis', i)}, ...
                              {sprintf('link %d upright', i), sprintf('link%d upright', i)}}; %#ok<AGROW>
        end
        for k = 1:size(rods, 1)
            draw(ax, gp(rods{k, 1}), gp(rods{k, 2}), 6, cols.Points);
        end

        % --- Kerektarto (upright) ---
        up = {{'upper upright'}, {'lower upright'};
              {'upper upright'}, {'tie rod upright', 'toe link upright'};
              {'lower upright'}, {'tie rod upright', 'toe link upright'};
              {'upper upright'}, {'wheel center', 'wheelcenter'};
              {'lower upright'}, {'wheel center', 'wheelcenter'}};
        for k = 1:size(up, 1)
            draw(ax, gp(up{k, 1}), gp(up{k, 2}), 4, upright_col);
        end
        U = [];
        for i = 1:5
            U = [U; gp({sprintf('link %d upright', i), sprintf('link%d upright', i)})]; %#ok<AGROW>
        end
        U = U(all(isfinite(U), 2), :);
        if size(U, 1) >= 3
            for i = 1:size(U, 1)
                draw(ax, U(i, :), U(mod(i, size(U, 1)) + 1, :), 3, upright_col);
            end
            wc = gp({'wheel center', 'wheelcenter'});
            for i = 1:size(U, 1)
                draw(ax, U(i, :), wc, 2, upright_col);
            end
        end

        % --- Rocker / pushrod / damper ---
        pr = gp({'pushrod rocker'}); pu = gp({'pushrod upright'});
        ra = gp({'rocker axis', 'rocker pivot lower'}); rc = gp({'rocker center', 'rocker pivot center'});
        dr = gp({'damper rocker'}); dc = gp({'damper chassis'});
        draw(ax, pr, pu, 5, [0.20 0.70 0.30]);
        draw(ax, ra, rc, 3, [0.45 0.45 0.45]);
        draw(ax, rc, pr, 5, cols.Rocker);
        draw(ax, rc, dr, 5, cols.Rocker);
        draw(ax, pr, dr, 5, cols.Rocker);
        draw(ax, dr, dc, 7, [0.75 0.25 0.75]);

        % --- Stabilizator (ARB) ---
        ad = gp({'arb droplink rocker', 'arb rocker'});
        ab = gp({'arb droplink blade', 'arb blade'});
        at = gp({'arb blade torsion bar', 'arb torsion bar', 'blade torsion bar'});
        draw(ax, rc, ad, 4, cols.Rocker);
        draw(ax, ad, ab, 4, cols.ARB);
        draw(ax, ab, at, 5, cols.ARB);
        atr = gp({'arb blade torsion bar right', 'arb torsion bar right'});
        if any(~isfinite(atr)) && all(isfinite(at))
            atr = [at(1), 0, at(3)];           % fel torziorud a kozepvonalig
        end
        draw(ax, at, atr, 6, cols.ARB * 0.7);

        % --- Contact patch jelzes (z = 0) ---
        wc = gp({'wheel center', 'wheelcenter'});
        cp = gp({'contact patch', 'contactpatch'});
        if any(~isfinite(cp)) && all(isfinite(wc))
            cp = kt_contact_patch(wc, [0; 1; 0]);
        end
        if all(isfinite(wc)) && all(isfinite(cp))
            plot3(ax, [wc(1) cp(1)], [wc(2) cp(2)], [wc(3) cp(3)], '--', ...
                'Color', [0.85 0.65 0.0], 'LineWidth', 1.2, 'HandleVisibility', 'off');
        end

        % --- Egyszeru kerek-korvonal ---
        if isfield(opts, 'wheel_radius') && ~isempty(opts.wheel_radius)
            if all(isfinite(wc))
                n = [0 sign(wc(2) + (wc(2) == 0)) 0];
                tw = 190; if isfield(opts, 'tire_width'), tw = opts.tire_width; end
                kt_draw_tire_simple(ax, wc, n, opts.wheel_radius, tw, 0.18);
            end
        end
    end

    % --- Pontok forras szerint ---
    srcs = {'Points', 'Rocker', 'ARB', 'Contact'};
    leg_h = gobjects(0); leg_l = {};
    for s = 1:numel(srcs)
        mask = (src == srcs{s});
        if any(mask)
            c = cols.(srcs{s});
            if strcmp(srcs{s}, 'Contact')
                h = scatter3(ax, T.X(mask), T.Y(mask), T.Z(mask), 95, c, 'p', 'filled', 'MarkerEdgeColor', 'k');
            else
                h = scatter3(ax, T.X(mask), T.Y(mask), T.Z(mask), 45, c, 'filled', 'MarkerEdgeColor', 'k');
            end
            leg_h(end+1) = h; %#ok<AGROW>
            leg_l{end+1} = srcs{s}; %#ok<AGROW>
        end
    end
    if opts.labels
        for k = 1:height(T)
            nm_k = char(T.Name(k));
            if src(k) == "Contact" || contains(lower(nm_k), 'contact')
                lbl_k = sprintf('%s (%.3f, %.3f, %.3f)', nm_k, T.X(k), T.Y(k), T.Z(k));
                text(ax, T.X(k) + 6, T.Y(k) + 6, T.Z(k) + 6, lbl_k, 'FontSize', 8, 'FontWeight', 'bold', 'Color', [0.45 0.30 0.0]);
            else
                text(ax, T.X(k) + 6, T.Y(k) + 6, T.Z(k) + 6, nm_k, 'FontSize', 8);
            end
        end
    end
    axis(ax, 'equal');
    xlabel(ax, 'X [mm]'); ylabel(ax, 'Y [mm]'); zlabel(ax, 'Z [mm]');
    title(ax, ttl);
    kt_setup_3d_view(ax, [120, 22]);
    if ~isempty(leg_h)
        legend(ax, leg_h, leg_l, 'Location', 'best');
    end
end

function p = lookup(names, P, aliases)
    p = nan(1, 3);
    for a = 1:numel(aliases)
        idx = find(names == lower(string(aliases{a})), 1);
        if ~isempty(idx)
            p = P(idx, :);
            return;
        end
    end
end

function draw(ax, p1, p2, r, col)
    if all(isfinite(p1)) && all(isfinite(p2)) && norm(p2 - p1) > 1e-6
        h = kt_draw_rod(ax, p1, p2, r, col, 0.95);
        if ~isempty(h), h.HandleVisibility = 'off'; end
    end
end
