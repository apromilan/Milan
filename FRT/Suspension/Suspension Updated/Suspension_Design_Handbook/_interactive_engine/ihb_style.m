function S = ihb_style()
%IHB_STYLE  Shared motorsport styling palette and axes helper for interactive handbook figures.
%   Matches the publication styling of Volumes I, II, and III (Segoe UI, crisp gridlines,
%   full Hungarian Unicode support: ő, ű, á, é, í, ó, ö, ú, ü).

    S.navy   = [0.106 0.212 0.365]; % #1B365D
    S.red    = [0.784 0.063 0.180]; % #C8102E
    S.green  = [0.000 0.478 0.325]; % #007A53
    S.amber  = [0.851 0.467 0.024]; % #D97706
    S.slate  = [0.200 0.255 0.333]; % #334155
    S.blue   = [0.145 0.388 0.922]; % #2563EB
    S.purple = [0.486 0.227 0.929]; % #7C3AED
    S.teal   = [0.051 0.580 0.533]; % #0D9488
    S.gray   = [0.450 0.500 0.560]; % #73808F
    S.lgray  = [0.945 0.961 0.976]; % #F1F5F9
    S.grid   = [0.820 0.855 0.890]; % #D1DAE3
    S.font   = 'Segoe UI';

    % Distinct high-contrast palette for pinned (+) overlay comparison traces
    S.overlayColors = { ...
        [0.486 0.227 0.929], ... % Purple
        [0.051 0.580 0.533], ... % Teal
        [0.851 0.467 0.024], ... % Amber
        [0.859 0.153 0.467], ... % Magenta
        [0.008 0.518 0.780], ... % Cyan-Blue
        [0.396 0.639 0.051], ... % Olive Green
        [0.647 0.165 0.165], ... % Brick Red
        [0.310 0.275 0.898]  ... % Indigo
    };
    S.overlayColorNames = { ...
        'Lila', 'Türkiz', 'Borostyán', 'Bíbor', 'Cián', 'Olíva', 'Téglavörös', 'Indigó' ...
    };
    S.overlayStyles = {'--', '-.', ':', '--', '-.', ':', '--', '-.'};

    S.style_ax      = @(ax) apply_ax_style(ax, S);
    S.overlay_spec  = @(idx) get_overlay_spec(idx, S);
    S.rgb_to_hex    = @rgb_to_hex;
end

function apply_ax_style(ax, S)
    set(ax, 'Color', 'w', 'Box', 'on', 'LineWidth', 0.95, ...
        'XColor', S.slate, 'YColor', S.slate, ...
        'GridColor', S.grid, 'GridAlpha', 0.80, ...
        'MinorGridColor', S.grid, 'MinorGridAlpha', 0.35, ...
        'FontName', S.font, 'FontSize', 10.5);
    grid(ax, 'on');
end

function ov = get_overlay_spec(idx, S)
    nC = numel(S.overlayColors);
    k  = mod(idx - 1, nC) + 1;
    ov.color     = S.overlayColors{k};
    ov.colorName = S.overlayColorNames{k};
    ov.colorHex  = rgb_to_hex(ov.color);
    ov.lineStyle = S.overlayStyles{k};
end

function hex = rgb_to_hex(rgb)
    c = round(max(0, min(1, rgb)) * 255);
    hex = sprintf('#%02X%02X%02X', c(1), c(2), c(3));
end
