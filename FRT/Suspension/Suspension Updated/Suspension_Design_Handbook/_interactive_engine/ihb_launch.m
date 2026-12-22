function app = ihb_launch(spec, varargin)
%IHB_LAUNCH  Reusable MATLAB R2026a uifigure GUI engine for interactive handbook figures.
%   app = ihb_launch(spec)
%   app = ihb_launch(spec, 'Visible', 'on', 'WindowState', 'maximized')
%
%   Required fields in spec:
%     spec.figId        - char/string, e.g. 'V1-Fig08.01'
%     spec.filePrefix   - char/string, e.g. 'V1_Fig08_01_QuarterCar_FRF_ARMS'
%     spec.title        - Hungarian figure title (for window & header)
%     spec.exportDir    - absolute path to volume's plots/plots/ directory
%     spec.layout       - [nRows, nCols] for tiledlayout (e.g. [1, 2] or [1, 1])
%     spec.allowOverlay - logical (true for 2D overlay plots, false for contours/3D/bars)
%     spec.overview     - (optional) Hungarian figure overview for Tab 2 ("Paraméterek magyarázata")
%     spec.chapterRef   - (optional) Hungarian volume/chapter reference badge for Tab 2
%     spec.params       - struct array of parameter definitions:
%                           .name        (struct field name in p)
%                           .label       (Hungarian label + symbol, e.g. 'Kerékmerevség, K_w')
%                           .unit        (unit string, e.g. 'N/mm')
%                           .shortTag    (compact tag for legend/filename, e.g. 'Kw')
%                           .min, .max   (default slider bounds)
%                           .default     (default value)
%                           .step        (optional rounding/increment hint)
%                           .hardMin, .hardMax (optional physical clamp bounds)
%                           .isKey       (logical: include in compact tag & filename)
%                           .description (optional Hungarian physical meaning for Tab 2)
%                           .effect_up   (optional Hungarian effect when increased)
%                           .effect_down (optional Hungarian effect when decreased)
%                           .fs_note     (optional Formula Student range / engineering note)
%     spec.drawFn       - @(axList, pLive, overlays, S) draws live & overlay curves

    % Parse optional overrides (useful for automated headless verification)
    pOpt = inputParser();
    addParameter(pOpt, 'Visible', 'on');
    addParameter(pOpt, 'WindowState', 'maximized');
    parse(pOpt, varargin{:});
    optVisible     = char(pOpt.Results.Visible);
    optWindowState = char(pOpt.Results.WindowState);

    S = ihb_style();
    paramDefs = normalize_param_defs(spec.params);
    nParams   = numel(paramDefs);

    % Internal mutable state
    state = struct();
    state.pLive    = build_default_params(paramDefs);
    state.overlays = struct('id', {}, 'params', {}, 'tag', {}, ...
                            'color', {}, 'colorName', {}, 'colorHex', {}, 'lineStyle', {});
    state.nextId   = 1;

    % --- Create Main uifigure ---
    figTitle = sprintf('%s — %s', spec.figId, spec.title);
    fig = uifigure('Name', figTitle, ...
        'Color', [0.945 0.961 0.976], ...
        'Position', [80 60 1440 840], ...
        'Visible', optVisible);
    if strcmpi(optVisible, 'on') && strcmpi(optWindowState, 'maximized')
        fig.WindowState = 'maximized';
    end

    % --- Full-Window 2-Tab Architecture (uitabgroup) ---
    rootGrid = uigridlayout(fig, [1, 1]);
    rootGrid.RowHeight       = {'1x'};
    rootGrid.ColumnWidth     = {'1x'};
    rootGrid.Padding         = [0 0 0 0];
    rootGrid.BackgroundColor = [0.945 0.961 0.976];

    tabGroup = uitabgroup(rootGrid);
    tabGroup.Layout.Row    = 1;
    tabGroup.Layout.Column = 1;

    % Tab 1: Diagram & Controls
    tabPlot = uitab(tabGroup, ...
        'Title', 'Diagram és vezérlés', ...
        'BackgroundColor', [0.945 0.961 0.976]);

    % --- 2-Panel Split Layout inside Tab 1: Left Plot Area ('2.3x'), Right Control Panel ('430px') ---
    mainGrid = uigridlayout(tabPlot, [1, 2]);
    mainGrid.ColumnWidth   = {'2.3x', 430};
    mainGrid.RowHeight     = {'1x'};
    mainGrid.Padding       = [10 10 10 10];
    mainGrid.ColumnSpacing = 10;
    mainGrid.BackgroundColor = [0.945 0.961 0.976];

    % --- LEFT PANEL: Clean White Plot Area ---
    plotPanel = uipanel(mainGrid, ...
        'BackgroundColor', 'w', ...
        'BorderType', 'line', ...
        'HighlightColor', [0.820 0.855 0.890]);
    plotPanel.Layout.Row    = 1;
    plotPanel.Layout.Column = 1;

    nRows = spec.layout(1);
    nCols = spec.layout(2);
    nAxes = nRows * nCols;
    if nAxes == 1
        tl = tiledlayout(plotPanel, 1, 1, 'Padding', 'compact', 'TileSpacing', 'compact');
    else
        tl = tiledlayout(plotPanel, nRows, nCols, 'Padding', 'compact', 'TileSpacing', 'compact');
    end
    axList = gobjects(1, nAxes);
    for kAx = 1:nAxes
        axList(kAx) = nexttile(tl);
        S.style_ax(axList(kAx));
    end

    % --- RIGHT PANEL: Controls & Actions ---
    ctrlPanel = uipanel(mainGrid, ...
        'BackgroundColor', [0.973 0.980 0.988], ...
        'BorderType', 'line', ...
        'HighlightColor', [0.820 0.855 0.890]);
    ctrlPanel.Layout.Row    = 1;
    ctrlPanel.Layout.Column = 2;

    allowOv = logical(spec.allowOverlay);
    if allowOv
        rowHeights = {48, 76, 36, 22, 118, 22, '1x'};
    else
        rowHeights = {48, 76, 36, 0, 0, 22, '1x'};
    end

    ctrlGrid = uigridlayout(ctrlPanel, [7, 1]);
    ctrlGrid.RowHeight       = rowHeights;
    ctrlGrid.ColumnWidth     = {'1x'};
    ctrlGrid.Padding         = [10 10 10 10];
    ctrlGrid.RowSpacing      = 6;
    ctrlGrid.BackgroundColor = [0.973 0.980 0.988];

    % Row 1: Header Banner
    hdrPanel = uipanel(ctrlGrid, 'BackgroundColor', S.navy, 'BorderType', 'none');
    hdrPanel.Layout.Row = 1;
    hdrGrid = uigridlayout(hdrPanel, [2, 1]);
    hdrGrid.RowHeight   = {18, 22};
    hdrGrid.Padding     = [10 4 10 4];
    hdrGrid.RowSpacing  = 0;
    hdrGrid.BackgroundColor = S.navy;
    uilabel(hdrGrid, 'Text', spec.figId, 'FontName', S.font, 'FontSize', 9, ...
        'FontWeight', 'bold', 'FontColor', [0.75 0.85 0.98]);
    uilabel(hdrGrid, 'Text', spec.title, 'FontName', S.font, 'FontSize', 11, ...
        'FontWeight', 'bold', 'FontColor', 'w', 'WordWrap', 'off');

    % Row 2: Top Action Bar (2 rows x 4 columns)
    actGrid = uigridlayout(ctrlGrid, [2, 4]);
    actGrid.Layout.Row      = 2;
    actGrid.ColumnWidth     = {'1x', '1x', '1x', '1x'};
    actGrid.RowHeight       = {34, 34};
    actGrid.Padding         = [0 0 0 0];
    actGrid.ColumnSpacing   = 5;
    actGrid.RowSpacing      = 6;
    actGrid.BackgroundColor = [0.973 0.980 0.988];

    btnAdd = uibutton(actGrid, 'push', 'Text', '+ Hozzáadás', ...
        'FontName', S.font, 'FontSize', 10, 'FontWeight', 'bold', ...
        'BackgroundColor', S.green, 'FontColor', 'w', ...
        'Tooltip', 'Aktuális görbe rögzítése összehasonlításhoz');
    btnAdd.Layout.Row = 1; btnAdd.Layout.Column = [1 2];

    btnRem = uibutton(actGrid, 'push', 'Text', '- Eltávolítás', ...
        'FontName', S.font, 'FontSize', 10, 'FontWeight', 'bold', ...
        'BackgroundColor', S.red, 'FontColor', 'w', ...
        'Tooltip', 'Kijelölt (vagy utolsó) rögzített görbe törlése');
    btnRem.Layout.Row = 1; btnRem.Layout.Column = [3 4];

    btnClear = uibutton(actGrid, 'push', 'Text', 'Összes törlése', ...
        'FontName', S.font, 'FontSize', 9.5, ...
        'BackgroundColor', [0.92 0.94 0.96], 'FontColor', S.slate, ...
        'Tooltip', 'Minden rögzített overlay törlése');
    btnClear.Layout.Row = 2; btnClear.Layout.Column = 1;

    btnReset = uibutton(actGrid, 'push', 'Text', 'Alaphelyzet', ...
        'FontName', S.font, 'FontSize', 9.5, ...
        'BackgroundColor', [0.92 0.94 0.96], 'FontColor', S.navy, 'FontWeight', 'bold', ...
        'Tooltip', 'Összes paraméter visszaállítása alapértelmezettre');
    btnReset.Layout.Row = 2; btnReset.Layout.Column = 2;

    ddFmt = uidropdown(actGrid, 'Items', {'PNG', 'JPG'}, 'Value', 'PNG', ...
        'FontName', S.font, 'FontSize', 9.5, ...
        'Tooltip', 'Exportált képformátum (300 DPI)');
    ddFmt.Layout.Row = 2; ddFmt.Layout.Column = 3;

    btnSave = uibutton(actGrid, 'push', 'Text', 'Mentés', ...
        'FontName', S.font, 'FontSize', 10, 'FontWeight', 'bold', ...
        'BackgroundColor', S.navy, 'FontColor', 'w', ...
        'Tooltip', 'Tiszta 300 DPI ábra + .txt paraméter-napló mentése');
    btnSave.Layout.Row = 2; btnSave.Layout.Column = 4;

    if ~allowOv
        btnAdd.Enable   = 'off';
        btnRem.Enable   = 'off';
        btnClear.Enable = 'off';
        btnAdd.Visible  = 'off';
        btnRem.Visible  = 'off';
        btnClear.Visible = 'off';
        btnReset.Layout.Row    = 1; btnReset.Layout.Column = [1 2];
        ddFmt.Layout.Row       = 1; ddFmt.Layout.Column    = 3;
        btnSave.Layout.Row     = 1; btnSave.Layout.Column  = 4;
        actGrid.RowHeight      = {34, 0};
        ctrlGrid.RowHeight{2}  = 38;
    end

    % Row 3: Non-blocking Status Bar
    lblStatus = uilabel(ctrlGrid, ...
        'Text', 'Kész. Mozgasd a csúszkákat vagy írj be egyedi értéket.', ...
        'FontName', S.font, 'FontSize', 9, 'FontColor', S.slate, ...
        'WordWrap', 'on', 'VerticalAlignment', 'center', ...
        'BackgroundColor', [0.925 0.945 0.968]);
    lblStatus.Layout.Row = 3;

    % Row 4 & 5: Overlay List Section
    lblOvHdr = uilabel(ctrlGrid, ...
        'Text', 'Rögzített összehasonlító görbék (0):', ...
        'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold', 'FontColor', S.navy);
    lblOvHdr.Layout.Row = 4;

    lbOverlays = uilistbox(ctrlGrid, ...
        'Items', {'(Nincs rögzített görbe — kattints a "+ Hozzáadás" gombra)'}, ...
        'ItemsData', {0}, 'Value', 0, ...
        'FontName', S.font, 'FontSize', 9);
    lbOverlays.Layout.Row = 5;

    if ~allowOv
        lblOvHdr.Visible   = 'off';
        lbOverlays.Visible = 'off';
    end

    % Row 6: Parameters Header
    lblParamHdr = uilabel(ctrlGrid, ...
        'Text', sprintf('Fizikai és tervezési paraméterek (%d):', nParams), ...
        'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold', 'FontColor', S.navy);
    lblParamHdr.Layout.Row = 6;

    % Row 7: Scrollable Parameter Panel
    paramPanel = uipanel(ctrlGrid, ...
        'BackgroundColor', 'w', ...
        'BorderType', 'line', ...
        'HighlightColor', [0.850 0.875 0.905], ...
        'Scrollable', 'on');
    paramPanel.Layout.Row = 7;

    pGrid = uigridlayout(paramPanel, [nParams, 1]);
    pGrid.RowHeight       = repmat({62}, 1, nParams);
    pGrid.ColumnWidth     = {'1x'};
    pGrid.Padding         = [8 8 8 8];
    pGrid.RowSpacing      = 6;
    pGrid.BackgroundColor = 'w';

    sliders = gobjects(1, nParams);
    edits   = gobjects(1, nParams);

    for i = 1:nParams
        d = paramDefs(i);
        rowGrid = uigridlayout(pGrid, [2, 2]);
        rowGrid.Layout.Row      = i;
        rowGrid.ColumnWidth     = {'1x', 84};
        rowGrid.RowHeight       = {20, 34};
        rowGrid.Padding         = [4 2 4 4];
        rowGrid.ColumnSpacing   = 8;
        rowGrid.RowSpacing      = 2;
        rowGrid.BackgroundColor = [0.985 0.990 0.996];

        lblTxt = d.label;
        if ~isempty(d.unit)
            lblTxt = sprintf('%s [%s]', d.label, d.unit);
        end
        lbl = uilabel(rowGrid, 'Text', lblTxt, ...
            'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold', 'FontColor', S.slate);
        lbl.Layout.Row = 1; lbl.Layout.Column = [1 2];

        sld = uislider(rowGrid, ...
            'Limits', [d.min, d.max], ...
            'Value', d.default, ...
            'FontName', S.font, 'FontSize', 8);
        sld.Layout.Row = 2; sld.Layout.Column = 1;
        sld.ValueChangingFcn = @(~, evt) on_slider_changing(i, evt.Value);
        sld.ValueChangedFcn  = @(~, evt) on_param_changed(i, evt.Value, 'slider');

        edt = uieditfield(rowGrid, 'numeric', ...
            'Value', d.default, ...
            'FontName', S.font, 'FontSize', 9.5, ...
            'ValueDisplayFormat', d.displayFmt, ...
            'HorizontalAlignment', 'right');
        edt.Layout.Row = 2; edt.Layout.Column = 2;
        edt.ValueChangedFcn = @(~, evt) on_param_changed(i, evt.Value, 'edit');

        sliders(i) = sld;
        edits(i)   = edt;
    end

    % Wire action button callbacks
    btnAdd.ButtonPushedFcn   = @(~, ~) do_add_overlay();
    btnRem.ButtonPushedFcn   = @(~, ~) do_remove_overlay();
    btnClear.ButtonPushedFcn = @(~, ~) do_clear_overlays();
    btnReset.ButtonPushedFcn = @(~, ~) do_reset_defaults();
    btnSave.ButtonPushedFcn  = @(~, ~) do_save_export();

    % --- Tab 2: Parameter Explanations (offline uihtml reference sheet) ---
    tabDocs = uitab(tabGroup, ...
        'Title', 'Paraméterek magyarázata', ...
        'BackgroundColor', [0.945 0.961 0.976]);
    docsGrid = uigridlayout(tabDocs, [1, 1]);
    docsGrid.RowHeight       = {'1x'};
    docsGrid.ColumnWidth     = {'1x'};
    docsGrid.Padding         = [0 0 0 0];
    docsGrid.BackgroundColor = [0.945 0.961 0.976];

    docsHtml = ihb_param_docs_html(spec, paramDefs);
    htmlDocs = uihtml(docsGrid, 'HTMLSource', docsHtml);
    htmlDocs.Layout.Row    = 1;
    htmlDocs.Layout.Column = 1;

    % Initial draw
    redraw_all();

    % Return programmatic handle struct only if requested (clean F5 run when nargout == 0)
    if nargout > 0
        app = struct();
        app.fig           = fig;
        app.tabGroup      = tabGroup;
        app.tabPlot       = tabPlot;
        app.tabDocs       = tabDocs;
        app.htmlDocs      = htmlDocs;
        app.docsHtml      = docsHtml;
        app.plotPanel     = plotPanel;
        app.axes          = axList;
        app.sliders       = sliders;
        app.edits         = edits;
        app.listbox       = lbOverlays;
        app.statusLabel   = lblStatus;
        app.setParam      = @api_set_param;
        app.addOverlay    = @do_add_overlay;
        app.removeOverlay = @do_remove_overlay;
        app.clearOverlays = @do_clear_overlays;
        app.resetDefaults = @do_reset_defaults;
        app.saveExport    = @api_save_export;
        app.getState      = @api_get_state;
    end

    % ================= NESTED CALLBACKS & HELPERS =================

    function on_slider_changing(idx, newVal)
        d = paramDefs(idx);
        val = clamp_val(newVal, d);
        state.pLive.(d.name) = val;
        edits(idx).Value = val;
        redraw_all();
    end

    function on_param_changed(idx, newVal, source)
        d = paramDefs(idx);
        val = clamp_val(newVal, d);
        state.pLive.(d.name) = val;
        if strcmp(source, 'edit')
            % Safely expand slider bounds if typed value is within hard limits
            curLim = sliders(idx).Limits;
            if val < curLim(1)
                sliders(idx).Limits = [val, curLim(2)];
            elseif val > curLim(2)
                sliders(idx).Limits = [curLim(1), val];
            end
            sliders(idx).Value = val;
            edits(idx).Value   = val;
        else
            edits(idx).Value = val;
        end
        redraw_all();
    end

    function do_add_overlay()
        if ~allowOv
            return;
        end
        id = state.nextId;
        state.nextId = state.nextId + 1;
        ovStyle = S.overlay_spec(id);

        ov = struct();
        ov.id        = id;
        ov.params    = state.pLive;
        ov.tag       = format_overlay_tag(id, state.pLive, paramDefs);
        ov.color     = ovStyle.color;
        ov.colorName = ovStyle.colorName;
        ov.colorHex  = ovStyle.colorHex;
        ov.lineStyle = ovStyle.lineStyle;

        state.overlays(end+1) = ov;
        refresh_overlay_listbox(id);
        redraw_all();
        set_status(sprintf('Rögzítve: %s (%s)', ov.tag, ov.colorName), S.green);
    end

    function do_remove_overlay(targetId)
        if ~allowOv || isempty(state.overlays)
            set_status('Nincs eltávolítható rögzített görbe.', S.amber);
            return;
        end
        if nargin < 1 || isempty(targetId)
            sel = lbOverlays.Value;
            if isnumeric(sel) && isscalar(sel) && sel > 0
                targetId = sel;
            else
                targetId = state.overlays(end).id;
            end
        end
        idx = find([state.overlays.id] == targetId, 1, 'first');
        if isempty(idx)
            idx = numel(state.overlays);
        end
        removedTag = state.overlays(idx).tag;
        state.overlays(idx) = [];
        refresh_overlay_listbox([]);
        redraw_all();
        set_status(sprintf('Eltávolítva: %s', removedTag), S.slate);
    end

    function do_clear_overlays()
        if ~allowOv
            return;
        end
        state.overlays = struct('id', {}, 'params', {}, 'tag', {}, ...
                                'color', {}, 'colorName', {}, 'colorHex', {}, 'lineStyle', {});
        state.nextId = 1;
        refresh_overlay_listbox([]);
        redraw_all();
        set_status('Minden rögzített összehasonlító görbe törölve.', S.slate);
    end

    function do_reset_defaults()
        for kRst = 1:nParams
            d = paramDefs(kRst);
            state.pLive.(d.name) = d.default;
            sliders(kRst).Limits = [d.min, d.max];
            sliders(kRst).Value  = d.default;
            edits(kRst).Value    = d.default;
        end
        redraw_all();
        set_status('Paraméterek visszaállítva az alapértelmezett értékekre.', S.navy);
    end

    function res = do_save_export(fmtOverride)
        if nargin >= 1 && ~isempty(fmtOverride)
            fmt = fmtOverride;
        else
            fmt = ddFmt.Value;
        end
        prevTab = tabGroup.SelectedTab;
        if prevTab ~= tabPlot
            tabGroup.SelectedTab = tabPlot;
            drawnow;
        end
        try
            res = ihb_export(plotPanel, spec, paramDefs, state.pLive, state.overlays, fmt);
            set_status(sprintf('Mentve (300 DPI): %s (+ .txt)', res.baseName), S.green);
        catch ME
            res = struct('error', ME.message);
            set_status(sprintf('Mentési hiba: %s', ME.message), S.red);
        end
        if prevTab ~= tabPlot
            tabGroup.SelectedTab = prevTab;
        end
    end

    function res = api_save_export(fmtOverride)
        if nargin < 1
            fmtOverride = ddFmt.Value;
        end
        res = do_save_export(fmtOverride);
    end

    function api_set_param(name, val)
        idx = find(strcmp({paramDefs.name}, char(name)), 1, 'first');
        if isempty(idx)
            error('ihb_launch:UnknownParam', 'Ismeretlen paraméter: %s', char(name));
        end
        on_param_changed(idx, val, 'edit');
    end

    function st = api_get_state()
        st = state;
    end

    function refresh_overlay_listbox(selectId)
        nOv = numel(state.overlays);
        lblOvHdr.Text = sprintf('Rögzített összehasonlító görbék (%d):', nOv);
        if nOv == 0
            lbOverlays.Items     = {'(Nincs rögzített görbe — kattints a "+ Hozzáadás" gombra)'};
            lbOverlays.ItemsData = {0};
            lbOverlays.Value     = 0;
            return;
        end
        items = cell(1, nOv);
        data  = cell(1, nOv);
        for kOv = 1:nOv
            ov = state.overlays(kOv);
            items{kOv} = sprintf('● [%s] %s', ov.colorName, ov.tag);
            data{kOv}  = ov.id;
        end
        lbOverlays.Items     = items;
        lbOverlays.ItemsData = data;
        if ~isempty(selectId) && any([state.overlays.id] == selectId)
            lbOverlays.Value = selectId;
        else
            lbOverlays.Value = state.overlays(end).id;
        end
    end

    function redraw_all()
        for kDrw = 1:numel(axList)
            cla(axList(kDrw), 'reset');
            S.style_ax(axList(kDrw));
        end
        spec.drawFn(axList, state.pLive, state.overlays, S);
        drawnow limitrate;
    end

    function set_status(msg, col)
        lblStatus.Text      = msg;
        lblStatus.FontColor = col;
    end
end

function paramDefs = normalize_param_defs(rawParams)
    n = numel(rawParams);
    paramDefs = repmat(struct( ...
        'name', '', 'label', '', 'unit', '', 'shortTag', '', ...
        'min', 0, 'max', 1, 'default', 0.5, ...
        'hardMin', -Inf, 'hardMax', Inf, ...
        'displayFmt', '%.2f', 'isKey', false, ...
        'description', '', 'effect_up', '', 'effect_down', '', 'fs_note', ''), 1, n);
    for i = 1:n
        r = rawParams(i);
        paramDefs(i).name    = char(r.name);
        paramDefs(i).label   = char(r.label);
        if isfield(r, 'unit'),       paramDefs(i).unit       = char(r.unit);       end
        if isfield(r, 'shortTag') && ~isempty(r.shortTag)
            paramDefs(i).shortTag = char(r.shortTag);
        else
            paramDefs(i).shortTag = char(r.name);
        end
        paramDefs(i).min     = double(r.min);
        paramDefs(i).max     = double(r.max);
        paramDefs(i).default = double(r.default);
        if isfield(r, 'hardMin') && ~isempty(r.hardMin)
            paramDefs(i).hardMin = double(r.hardMin);
        end
        if isfield(r, 'hardMax') && ~isempty(r.hardMax)
            paramDefs(i).hardMax = double(r.hardMax);
        end
        if isfield(r, 'displayFmt') && ~isempty(r.displayFmt)
            paramDefs(i).displayFmt = char(r.displayFmt);
        else
            span = abs(paramDefs(i).max - paramDefs(i).min);
            if span >= 100
                paramDefs(i).displayFmt = '%.1f';
            elseif span >= 5
                paramDefs(i).displayFmt = '%.2f';
            else
                paramDefs(i).displayFmt = '%.3f';
            end
        end
        if isfield(r, 'isKey') && ~isempty(r.isKey)
            paramDefs(i).isKey = logical(r.isKey);
        end
        if isfield(r, 'description') && ~isempty(r.description)
            paramDefs(i).description = char(r.description);
        end
        if isfield(r, 'effect_up') && ~isempty(r.effect_up)
            paramDefs(i).effect_up = char(r.effect_up);
        end
        if isfield(r, 'effect_down') && ~isempty(r.effect_down)
            paramDefs(i).effect_down = char(r.effect_down);
        end
        if isfield(r, 'fs_note') && ~isempty(r.fs_note)
            paramDefs(i).fs_note = char(r.fs_note);
        end
    end
end

function p = build_default_params(paramDefs)
    p = struct();
    for i = 1:numel(paramDefs)
        p.(paramDefs(i).name) = paramDefs(i).default;
    end
end

function val = clamp_val(val, d)
    if ~isfinite(val)
        val = d.default;
    end
    val = max(d.hardMin, min(d.hardMax, double(val)));
end

function tag = format_overlay_tag(id, p, paramDefs)
    keyIdx = find([paramDefs.isKey]);
    if isempty(keyIdx)
        keyIdx = 1:min(3, numel(paramDefs));
    else
        keyIdx = keyIdx(1:min(4, numel(keyIdx)));
    end
    parts = cell(1, numel(keyIdx));
    for k = 1:numel(keyIdx)
        d = paramDefs(keyIdx(k));
        v = p.(d.name);
        if abs(v) >= 100
            vs = sprintf('%.0f', v);
        elseif abs(v) >= 10
            vs = sprintf('%.1f', v);
        else
            vs = sprintf('%.2f', v);
        end
        parts{k} = sprintf('%s=%s', d.shortTag, vs);
    end
    tag = sprintf('#%d: %s', id, strjoin(parts, ', '));
end
