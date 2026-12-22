function S = fig_style_v3()
%FIG_STYLE_V3  Egységes, publikációs minőségű motorsport ábrastílus (III. kötet).
%   300 dpi PNG + SVG mentés a Volume_III_Decoupled_Hydraulic/figures/ mappába.

    S.navy   = [0.106 0.212 0.365]; % #1B365D
    S.red    = [0.784 0.063 0.180]; % #C8102E
    S.green  = [0.000 0.478 0.325]; % #007A53
    S.amber  = [0.851 0.467 0.024]; % #D97706
    S.slate  = [0.200 0.255 0.333]; % #334155
    S.blue   = [0.145 0.388 0.922]; % #2563EB
    S.purple = [0.486 0.227 0.929]; % #7C3AED
    S.teal   = [0.051 0.580 0.533]; % #0D9488
    S.gray   = [0.450 0.500 0.560];
    S.lgray  = [0.945 0.961 0.976]; % #F1F5F9
    S.grid   = [0.820 0.855 0.890];
    S.font   = 'Segoe UI';

    S.new_fig    = @(w, h) make_fig(w, h, S.font);
    S.style_ax   = @(ax) apply_ax_style(ax, S);
    S.save       = @(fig, name) save_fig(fig, name);
    S.draw_box   = @(ax, x, y, w, h, txt, fc, ec, tc, fs) draw_box_fn(ax, x, y, w, h, txt, fc, ec, tc, fs, S.font);
    S.draw_arrow = @(ax, x1, y1, x2, y2, col, lw) draw_arrow_fn(ax, x1, y1, x2, y2, col, lw);
end

function fig = make_fig(w_cm, h_cm, font_name)
    fig = figure('Visible', 'off', 'Color', 'w', 'Units', 'centimeters', ...
        'Position', [2 2 w_cm h_cm], 'PaperUnits', 'centimeters', ...
        'PaperSize', [w_cm h_cm], 'PaperPosition', [0 0 w_cm h_cm]);
    set(fig, 'DefaultAxesFontName', font_name, 'DefaultTextFontName', font_name, ...
        'DefaultAxesFontSize', 8.5, 'DefaultTextFontSize', 8.5, ...
        'DefaultLineLineWidth', 1.7);
end

function apply_ax_style(ax, S)
    set(ax, 'Color', 'w', 'Box', 'on', 'LineWidth', 0.9, ...
        'XColor', S.slate, 'YColor', S.slate, 'GridColor', S.grid, ...
        'GridAlpha', 0.75, 'MinorGridAlpha', 0.35, 'FontName', S.font, 'FontSize', 8.5);
    grid(ax, 'on');
end

function save_fig(fig, name)
    fig_dir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', 'figures');
    if ~isfolder(fig_dir), mkdir(fig_dir); end
    png_p = fullfile(fig_dir, [name '.png']);
    svg_p = fullfile(fig_dir, [name '.svg']);
    exportgraphics(fig, png_p, 'Resolution', 300, 'BackgroundColor', 'white');
    try
        print(fig, svg_p, '-dsvg', '-painters');
    catch
        print(fig, svg_p, '-dsvg');
    end
    close(fig);
    fprintf('  [OK] %s (.png + .svg)\n', name);
end

function draw_box_fn(ax, x, y, w, h, txt, fc, ec, tc, fs, fn)
    rectangle(ax, 'Position', [x y w h], 'Curvature', [0.10 0.10], ...
        'FaceColor', fc, 'EdgeColor', ec, 'LineWidth', 1.2);
    text(ax, x + w/2, y + h/2, txt, 'HorizontalAlignment', 'center', ...
        'VerticalAlignment', 'middle', 'Color', tc, 'FontSize', fs, ...
        'FontWeight', 'bold', 'FontName', fn);
end

function draw_arrow_fn(ax, x1, y1, x2, y2, col, lw)
    quiver(ax, x1, y1, x2 - x1, y2 - y1, 0, 'Color', col, 'LineWidth', lw, ...
        'MaxHeadSize', 0.35, 'AutoScale', 'off');
end
