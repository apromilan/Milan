function ctl = opt_dashboard_controls(parent, dz_vec, dy_vec, droll_vec, callback)
%OPT_DASHBOARD_CONTROLS KinematicTools-stílusú csúszkák (Wheel Travel, Rack Travel, Chassis Roll).

    defs = {'Wheel Travel', dz_vec,    find(abs(dz_vec) == min(abs(dz_vec)), 1),       'mm';
            'Rack Travel',  dy_vec,    find(abs(dy_vec) == min(abs(dy_vec)), 1),       'mm';
            'Chassis Roll', droll_vec, find(abs(droll_vec) == min(abs(droll_vec)), 1), '°'};
    n = size(defs, 1);

    gl = uigridlayout(parent, [n, 4]);
    gl.ColumnWidth = {210, 28, '1x', 28};
    gl.RowHeight   = repmat({'1x'}, 1, n);
    gl.Padding     = [8 2 10 2];
    gl.RowSpacing  = 0; gl.ColumnSpacing = 6;

    sl = gobjects(n, 1);
    tx = gobjects(n, 1);
    for k = 1:n
        vals = defs{k, 2}(:)';
        nv = numel(vals);
        tx(k) = uilabel(gl, 'Text', fmt_lbl(k, defs{k, 3}), 'FontSize', 12, 'FontWeight', 'bold');
        tx(k).Layout.Row = k; tx(k).Layout.Column = 1;
        if nv > 1
            [tk, tl] = nice_ticks(vals);
            b_prev = uibutton(gl, 'push', 'Text', '◀', 'FontSize', 11, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) step_slider(k, -1));
            b_prev.Layout.Row = k; b_prev.Layout.Column = 2;

            sl(k) = uislider(gl, 'Limits', [1, nv], 'Value', defs{k, 3}, ...
                'MajorTicks', tk, 'MajorTickLabels', tl, 'MinorTicks', 1:nv, ...
                'FontSize', 10, ...
                'ValueChangedFcn', @(~, ~) changed(), ...
                'ValueChangingFcn', @(~, evt) changing(k, evt.Value));
            sl(k).BusyAction = 'cancel';
            sl(k).Interruptible = 'off';
            sl(k).Layout.Row = k; sl(k).Layout.Column = 3;

            b_next = uibutton(gl, 'push', 'Text', '▶', 'FontSize', 11, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) step_slider(k, +1));
            b_next.Layout.Row = k; b_next.Layout.Column = 4;
        else
            b_prev = uibutton(gl, 'push', 'Text', '◀', 'Enable', 'off');
            b_prev.Layout.Row = k; b_prev.Layout.Column = 2;
            sl(k) = uislider(gl, 'Limits', [0, 1], 'Value', 0, 'Enable', 'off', ...
                'MajorTicks', 0, 'MajorTickLabels', {sprintf('%g', vals)}, 'MinorTicks', []);
            sl(k).Layout.Row = k; sl(k).Layout.Column = 3;
            b_next = uibutton(gl, 'push', 'Text', '▶', 'Enable', 'off');
            b_next.Layout.Row = k; b_next.Layout.Column = 4;
        end
    end

    function step_slider(k_act, delta)
        nv = numel(defs{k_act, 2});
        if nv <= 1, return; end
        sl(k_act).Value = max(1, min(nv, round(sl(k_act).Value) + delta));
        changed();
    end

    ctl.get = @get_idx;

    function s = fmt_lbl(k, fi)
        vals = defs{k, 2}; nv = numel(vals);
        fi = max(1, min(nv, fi));
        i0 = floor(fi); i1 = min(nv, i0 + 1); t = fi - i0;
        real_val = (1 - t) * vals(i0) + t * vals(i1);
        s = sprintf('%s: %.3f %s', defs{k, 1}, real_val, defs{k, 4});
    end

    function idx = get_idx(ok, ov)
        idx = ones(1, 3);
        for kk = 1:n
            if numel(defs{kk, 2}) > 1
                if nargin == 2 && kk == ok, v = round(ov); else, v = round(sl(kk).Value); end
                idx(kk) = max(1, min(numel(defs{kk, 2}), v));
            end
        end
    end

    function fidx = get_fidx(ok, ov)
        fidx = ones(1, 3);
        for kk = 1:n
            if numel(defs{kk, 2}) > 1
                if nargin == 2 && kk == ok, v = ov; else, v = sl(kk).Value; end
                fidx(kk) = max(1, min(numel(defs{kk, 2}), v));
            end
        end
    end

    function changing(k_act, val_act)
        fidx = get_fidx(k_act, val_act);
        for kk = 1:n, tx(kk).Text = fmt_lbl(kk, fidx(kk)); end
        callback(fidx(1), fidx(2), fidx(3));
        drawnow limitrate;
    end

    function changed()
        idx = get_idx();
        for kk = 1:n
            if numel(defs{kk, 2}) > 1, sl(kk).Value = idx(kk); end
            tx(kk).Text = fmt_lbl(kk, idx(kk));
        end
        callback(idx(1), idx(2), idx(3));
    end
end

function [tk, tl] = nice_ticks(vals)
    nv = numel(vals);
    if nv <= 9
        tk = 1:nv;
    else
        tk = unique(round(linspace(1, nv, 7)));
    end
    tl = arrayfun(@(i) sprintf('%g', vals(i)), tk, 'UniformOutput', false);
end
