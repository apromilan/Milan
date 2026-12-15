function ctl = kt_dashboard_controls(parent, res, callback, init_idx)
%KT_DASHBOARD_CONTROLS uifigure-kompatibilis csuszkak (kerekut, kormanyzas, roll).
%   parent: uipanel vagy uigridlayout cella. callback(iz, ir, iroll, is_preview).
%   init_idx (opcionalis): [iz ir iroll] kezdo allapot (pl. ujraszamolas utan).
%   A csuszkak a valodi ertekeket mutatjak (mm / °), huzas kozben is frissitenek.
%   Huzas kozben (ValueChanging) a callback TORT (nem kerekitett) racs-indexeket kap
%   es is_preview=true, igy a dashboard interpolalt allapotot rajzolhat -> sima mozgas.
%   Elengedeskor (ValueChanged) a csuszka a legkozelebbi egesz racspontra all,
%   a callback egesz indexeket es is_preview=false kap -> pontos vegallapot.

    defs = {'Wheel Travel', res.wheel_travel_range, res.zero_wheel, 'mm';
            'Rack Travel',  res.steering_range,     res.zero_steer, 'mm';
            'Chassis Roll', res.roll_range,         res.zero_roll,  '°'};
    if strcmpi(res.mode, 'Quarter')
        defs = defs(1:2, :);
    end
    n = size(defs, 1);
    if nargin >= 4 && ~isempty(init_idx)
        for k = 1:n
            if k <= numel(init_idx)
                defs{k, 3} = max(1, min(numel(defs{k, 2}), round(init_idx(k))));
            end
        end
    end

    gl = uigridlayout(parent, [n, 4]);
    gl.ColumnWidth = {235, 30, '1x', 30};
    gl.RowHeight   = repmat({'1x'}, 1, n);
    gl.Padding     = [10 2 12 2];
    gl.RowSpacing  = 0; gl.ColumnSpacing = 6;

    sl = gobjects(n, 1);
    tx = gobjects(n, 1);
    last_idx = nan(1, 3);
    for k = 1:n
        vals = defs{k, 2}(:)';
        nv = numel(vals);
        tx(k) = uilabel(gl, 'Text', fmt_lbl(k, defs{k, 3}), 'FontSize', 13, 'FontWeight', 'bold');
        tx(k).Layout.Row = k; tx(k).Layout.Column = 1;

        if nv > 1
            [tk, tl] = nice_ticks(vals);
            b_prev = uibutton(gl, 'push', 'Text', '◀', 'FontSize', 11, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) step_slider(k, -1));
            b_prev.Layout.Row = k; b_prev.Layout.Column = 2;

            sl(k) = uislider(gl, 'Limits', [1, nv], 'Value', defs{k, 3}, ...
                'MajorTicks', tk, 'MajorTickLabels', tl, 'MinorTicks', 1:nv, ...
                'FontSize', 11, ...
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

    ctl.get     = @get_idx;
    ctl.refresh = @changed;

    function s = fmt_lbl(k, fi)
        % fi lehet tort racs-index is: a valodi erteket linearisan interpolaljuk
        % a szomszedos racspontok kozott, hogy a felirat huzas kozben is siman mozogjon.
        vals = defs{k, 2};
        nv = numel(vals);
        fi = max(1, min(nv, fi));
        i0 = floor(fi); i1 = min(nv, i0 + 1);
        t = fi - i0;
        real_val = (1 - t) * vals(i0) + t * vals(i1);
        s = sprintf('%s: %.1f %s', defs{k, 1}, real_val, defs{k, 4});
    end

    function idx = get_idx(override_k, override_v)
        % Egesz (kerekitett) racs-indexek -> veglegesitett/olvasasi allapot.
        idx = ones(1, 3);
        for kk = 1:n
            if numel(defs{kk, 2}) > 1
                if nargin == 2 && kk == override_k
                    v = round(override_v);
                else
                    v = round(sl(kk).Value);
                end
                v = max(1, min(numel(defs{kk, 2}), v));
                idx(kk) = v;
            end
        end
    end

    function fidx = get_fidx(override_k, override_v)
        % Tort (nem kerekitett) racs-indexek -> interpolalt elonezeti allapot.
        fidx = ones(1, 3);
        for kk = 1:n
            if numel(defs{kk, 2}) > 1
                if nargin == 2 && kk == override_k
                    v = override_v;
                else
                    v = sl(kk).Value;
                end
                v = max(1, min(numel(defs{kk, 2}), v));
                fidx(kk) = v;
            end
        end
    end

    function changing(k_active, val_active)
        % Huzas: tort indexek + is_preview=true, nincs korai visszateres, igy
        % minden kozbenső kepkocka interpolalt allapotot rajzol (sima mozgas).
        fidx = get_fidx(k_active, val_active);
        last_idx = round(fidx);
        for kk = 1:n
            tx(kk).Text = fmt_lbl(kk, fidx(kk));
        end
        callback(fidx(1), fidx(2), fidx(3), true);
        drawnow limitrate;
    end

    function changed()
        % Elengedes / veglegesites: a legkozelebbi egesz racspontra allunk.
        idx = get_idx();
        for kk = 1:n
            if numel(defs{kk, 2}) > 1
                sl(kk).Value = idx(kk);
            end
            tx(kk).Text = fmt_lbl(kk, idx(kk));
        end
        last_idx = idx;
        callback(idx(1), idx(2), idx(3), false);
    end
end

function [tk, tl] = nice_ticks(vals)
%NICE_TICKS Legfeljebb ~9 olvashato osztas a valodi ertekekkel.
    nv = numel(vals);
    span = max(vals) - min(vals);
    tk = [];
    if span > 0
        steps = [1 2 2.5 5] .* 10.^floor(log10(span / 20));
        steps = [steps, steps * 10, steps * 100];
        for s = steps
            idx = find(abs(vals / s - round(vals / s)) < 1e-6);
            if numel(idx) >= 2 && numel(idx) <= 9
                tk = idx;
                break;
            end
        end
    end
    if isempty(tk)
        tk = unique(round(linspace(1, nv, min(nv, 7))));
    end
    tk = unique([1, tk, nv]);
    % tul kozeli szelso osztasok elhagyasa (atfedo feliratok)
    if numel(tk) > 2
        minsep = (nv - 1) / 14;
        if tk(2) - tk(1) < minsep, tk(2) = []; end
        if numel(tk) > 2 && tk(end) - tk(end-1) < minsep, tk(end-1) = []; end
    end
    tl = arrayfun(@(i) sprintf('%g', vals(i)), tk, 'UniformOutput', false);
end
