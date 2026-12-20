function GUISetup()
    % =====================================================================
    % SETUP ANALYZER - HAGYOMÁNYOS (CLASSIC) GUI
    % =====================================================================
    fig = figure('Name', 'Racecar Setup Analyzer', 'Position', [50, 50, 1300, 750], ...
                 'MenuBar', 'none', 'NumberTitle', 'off', 'Resize', 'on');
    
    % =====================================================================
    % 1. BAL PANEL: BEÁLLÍTÁSOK ÉS FUTÁSOK KEZELÉSE
    % =====================================================================
    leftPanel = uipanel('Parent', fig, 'Title', 'Setup Paraméterek', 'Position', [0.01, 0.01, 0.25, 0.98]);
    
    % --- UI Elemek elhelyezése (Relatív koordinátákkal) ---
    y_pos = 0.92; dy = 0.05;
    
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Első Főrugó (lbs/in):', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.5, 0.04], 'HorizontalAlignment', 'left');
    editSpringF = uicontrol('Parent', leftPanel, 'Style', 'edit', 'String', '275', 'Units', 'normalized', 'Position', [0.6, y_pos, 0.35, 0.04]);
    y_pos = y_pos - dy;
    
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Hátsó Főrugó (lbs/in):', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.5, 0.04], 'HorizontalAlignment', 'left');
    editSpringR = uicontrol('Parent', leftPanel, 'Style', 'edit', 'String', '300', 'Units', 'normalized', 'Position', [0.6, y_pos, 0.35, 0.04]);
    y_pos = y_pos - dy;
    
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Első ARB (N/m):', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.5, 0.04], 'HorizontalAlignment', 'left');
    editArbF = uicontrol('Parent', leftPanel, 'Style', 'edit', 'String', '45000', 'Units', 'normalized', 'Position', [0.6, y_pos, 0.35, 0.04]);
    y_pos = y_pos - dy;
    
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Hátsó ARB (N/m):', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.5, 0.04], 'HorizontalAlignment', 'left');
    editArbR = uicontrol('Parent', leftPanel, 'Style', 'edit', 'String', '25000', 'Units', 'normalized', 'Position', [0.6, y_pos, 0.35, 0.04]);
    y_pos = y_pos - dy;
    
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Első Damper (LSR LSC HSR HSC):', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.9, 0.04], 'HorizontalAlignment', 'left');
    y_pos = y_pos - dy*0.8;
    editDamperF = uicontrol('Parent', leftPanel, 'Style', 'edit', 'String', '3 3 3 3', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.9, 0.04]);
    y_pos = y_pos - dy;
    
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Hátsó Damper:', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.9, 0.04], 'HorizontalAlignment', 'left');
    y_pos = y_pos - dy*0.8;
    editDamperR = uicontrol('Parent', leftPanel, 'Style', 'edit', 'String', '3 3 3 3', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.9, 0.04]);
    y_pos = y_pos - dy*1.5;
    
    % Futtatás Gomb
    btnCalc = uicontrol('Parent', leftPanel, 'Style', 'pushbutton', 'String', 'Futtatás & Hozzáadás', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.9, 0.06], 'BackgroundColor', [0.2 0.8 0.2], 'FontWeight', 'bold');
    y_pos = y_pos - dy*1.2;
    
    % Listbox
    uicontrol('Parent', leftPanel, 'Style', 'text', 'String', 'Eltárolt futások (CTRL+Klikk):', 'Units', 'normalized', 'Position', [0.05, y_pos, 0.9, 0.04], 'HorizontalAlignment', 'left');
    y_pos = y_pos - dy*0.5;
    
    listHeight = y_pos - 0.1;
    listSetups = uicontrol('Parent', leftPanel, 'Style', 'listbox', 'Max', 2, 'Min', 0, 'String', {}, 'Units', 'normalized', 'Position', [0.05, 0.1, 0.9, listHeight]);
    
    % Törlés gomb
    btnClear = uicontrol('Parent', leftPanel, 'Style', 'pushbutton', 'String', 'Kijelöltek törlése', 'Units', 'normalized', 'Position', [0.05, 0.02, 0.9, 0.06]);
    
    % =====================================================================
    % 2. JOBB PANEL: 4 PLOT ÉS VEZÉRLŐIK
    % =====================================================================
    rightPanel = uipanel('Parent', fig, 'Position', [0.27, 0.01, 0.72, 0.98]);
    
    % Adatstruktúrák a legördülő menükhöz
    plotDomains.Roll.X = 'Dőlésszög [deg]';
    plotDomains.Roll.Y = {'Kerékmerevség Első (kN/m)', 'Kerékmerevség Hátsó (kN/m)', 'Magic Number (%)', 'TLTD (%)', 'Roll Frekvencia (Hz)', 'Első Heave Csillapítás (N s/m)'};
    
    plotDomains.Travel.X = 'Kerékút [mm]';
    plotDomains.Travel.Y = {'Motion Ratio F', 'Motion Ratio R', 'Ride Frekvencia F (Hz)', 'Ride Frekvencia R (Hz)', 'A_RMS F (N)'};
    
    plotDomains.Aero.X = 'Sebesség [km/h]';
    plotDomains.Aero.Y = {'Első Hasmagasság (mm)', 'Hátsó Hasmagasság (mm)', 'Leszorítóerő (N)'};
    
    xOptions = {plotDomains.Roll.X, plotDomains.Travel.X, plotDomains.Aero.X};
    
    % A 4 panel pozíciója [Bal, Alsó, Szélesség, Magasság]
    pnlPos = { [0.01, 0.51, 0.48, 0.48], [0.51, 0.51, 0.48, 0.48];
               [0.01, 0.01, 0.48, 0.48], [0.51, 0.01, 0.48, 0.48] };
    
    defaultX = [1, 1, 2, 3];
    defaultY = [3, 4, 3, 3];
    
    axesData = struct('XDrop', {}, 'YDrop', {}, 'Ax', {});
    
    for i = 1:4
        r = 2 - floor((i-1)/2); c = mod(i-1, 2) + 1;
        p = uipanel('Parent', rightPanel, 'Title', sprintf('Grafikon %d', i), 'Position', pnlPos{r,c});
        
        uicontrol('Parent', p, 'Style', 'text', 'String', 'X:', 'Units', 'normalized', 'Position', [0.02, 0.9, 0.08, 0.06], 'HorizontalAlignment', 'right');
        xDrop = uicontrol('Parent', p, 'Style', 'popupmenu', 'String', xOptions, 'Value', defaultX(i), 'Units', 'normalized', 'Position', [0.12, 0.9, 0.35, 0.06]);
        
        uicontrol('Parent', p, 'Style', 'text', 'String', 'Y:', 'Units', 'normalized', 'Position', [0.48, 0.9, 0.08, 0.06], 'HorizontalAlignment', 'right');
        
        % Y menü feltöltése az X alapján
        if defaultX(i) == 1, yItems = plotDomains.Roll.Y; 
        elseif defaultX(i) == 2, yItems = plotDomains.Travel.Y;
        else, yItems = plotDomains.Aero.Y; end
        
        yDrop = uicontrol('Parent', p, 'Style', 'popupmenu', 'String', yItems, 'Value', defaultY(i), 'Units', 'normalized', 'Position', [0.58, 0.9, 0.4, 0.06]);
        
        ax = axes('Parent', p, 'Position', [0.1, 0.12, 0.85, 0.73]);
        
        axesData(i).XDrop = xDrop;
        axesData(i).YDrop = yDrop;
        axesData(i).Ax = ax;
        
        % Event kötések (beágyazott function hívásokkal)
        set(xDrop, 'Callback', @(src, evt) xDropdownChanged(i));
        set(yDrop, 'Callback', @(src, evt) updatePlots());
    end
    
    savedResults = {}; % Adattár
    setupNames = {};   % Nevek listája
    
    % Gombok callback beállítása
    set(btnCalc, 'Callback', @(src, evt) calculateAndAddSetup());
    set(btnClear, 'Callback', @(src, evt) deleteSelectedSetups());
    set(listSetups, 'Callback', @(src, evt) updatePlots());

    % =====================================================================
    % CALLBACK LOGIKÁK
    % =====================================================================
    function xDropdownChanged(plotIdx)
        xDr = axesData(plotIdx).XDrop;
        yDr = axesData(plotIdx).YDrop;
        val = get(xDr, 'Value');
        
        if val == 1
            set(yDr, 'String', plotDomains.Roll.Y);
        elseif val == 2
            set(yDr, 'String', plotDomains.Travel.Y);
        elseif val == 3
            set(yDr, 'String', plotDomains.Aero.Y);
        end
        set(yDr, 'Value', 1);
        updatePlots();
    end

    function calculateAndAddSetup()
        % Beolvasás text formátumból
        params.K_spring_F = str2double(get(editSpringF, 'String'));
        params.K_spring_R = str2double(get(editSpringR, 'String'));
        params.K_ARB_F = str2double(get(editArbF, 'String'));
        params.K_ARB_R = str2double(get(editArbR, 'String'));
        
        cF = str2num(get(editDamperF, 'String')); %#ok<ST2NM>
        cR = str2num(get(editDamperR, 'String')); %#ok<ST2NM>
        if isempty(cF), cF = [3 3 3 3]; end
        if isempty(cR), cR = [3 3 3 3]; end
        params.CLICK_F = cF;
        params.CLICK_R = cR;
        
        % Számítás
        res = runVehicleModel(params);
        savedResults{end+1} = res;
        
        % Név generálás
        sName = sprintf('F%dlbs R%dlbs | ARB:%d/%d | ClickF:%d', ...
            params.K_spring_F, params.K_spring_R, round(params.K_ARB_F/1000), round(params.K_ARB_R/1000), params.CLICK_F(1));
        setupNames{end+1} = sName;
        
        % Lista frissítés
        set(listSetups, 'String', setupNames);
        set(listSetups, 'Value', length(setupNames)); % Kijelöljük a legújabbat
        
        updatePlots();
    end

    function deleteSelectedSetups()
        idx = get(listSetups, 'Value');
        if isempty(idx), return; end
        
        % Hátulról előre törlünk
        idx = sort(idx, 'descend');
        for k = 1:length(idx)
            savedResults(idx(k)) = [];
            setupNames(idx(k)) = [];
        end
        
        set(listSetups, 'String', setupNames);
        if isempty(setupNames)
            set(listSetups, 'Value', []);
        else
            set(listSetups, 'Value', length(setupNames));
        end
        updatePlots();
    end

    function updatePlots()
        selIdx = get(listSetups, 'Value');
        
        for k_ax = 1:4
            ax = axesData(k_ax).Ax;
            xDr = axesData(k_ax).XDrop;
            yDr = axesData(k_ax).YDrop;
            
            % X string lekérdezése
            xList = get(xDr, 'String');
            xName = xList{get(xDr, 'Value')};
            
            % Y string lekérdezése
            yList = get(yDr, 'String');
            yName = yList{get(yDr, 'Value')};
            
            cla(ax); hold(ax, 'on'); grid(ax, 'on');
            title(ax, yName); xlabel(ax, xName); ylabel(ax, yName);
            
            if isempty(selIdx)
                legend(ax, 'off');
                continue;
            end
            
            % Görbék kirajzolása
            lines = gobjects(0);
            names = {};
            for k_sel = 1:length(selIdx)
                res = savedResults{selIdx(k_sel)};
                sName = setupNames{selIdx(k_sel)};
                
                [xData, yData] = extractData(res, xName, yName);
                
                lines(end+1) = plot(ax, xData, yData, 'LineWidth', 2);
                names{end+1} = sName;
            end
            
            % Legend kompatibilis módon
            if ~isempty(lines)
                legend(ax, lines, names, 'Location', 'best');
            end
        end
    end

    function [xData, yData] = extractData(res, xName, yName)
        % --- X TENGELY KINYERÉSE ---
        if contains(xName, 'Dőlésszög')
            xData = res.Roll.phi_vec_deg;
        elseif contains(xName, 'Kerékút')
            xData = res.Travel.x_d_mm;
        elseif contains(xName, 'Sebesség')
            xData = res.Aero.v_aero_kmh;
        end
        
        % --- Y TENGELY KINYERÉSE ---
        switch yName
            case 'Kerékmerevség Első (kN/m)', yData = res.Roll.K_wheel_F_vec / 1000;
            case 'Kerékmerevség Hátsó (kN/m)', yData = res.Roll.K_wheel_R_vec / 1000;
            case 'Magic Number (%)',         yData = res.Roll.MN_vec;
            case 'TLTD (%)',                 yData = res.Roll.TLTD_vec;
            case 'Roll Frekvencia (Hz)',     yData = res.Roll.f_roll_vec;
            case 'Első Heave Csillapítás (N s/m)', yData = res.Roll.C_heave_F;
            
            case 'Motion Ratio F',           yData = res.Travel.MR_F;
            case 'Motion Ratio R',           yData = res.Travel.MR_R;
            case 'Ride Frekvencia F (Hz)',   yData = res.Travel.f_ride_F;
            case 'Ride Frekvencia R (Hz)',   yData = res.Travel.f_ride_R;
            case 'A_RMS F (N)',              yData = res.Travel.ARMS_F;
            
            case 'Első Hasmagasság (mm)',    yData = res.Aero.h_F_mm;
            case 'Hátsó Hasmagasság (mm)',   yData = res.Aero.h_R_mm;
            case 'Leszorítóerő (N)',         yData = res.Aero.F_down_tot;
            otherwise, yData = zeros(size(xData));
        end
    end
end

% =========================================================================
% FIZIKAI MOTOR (Számítások)
% =========================================================================
function results = runVehicleModel(params)
    m = 250; wd = 0.46; m_F = m * wd; m_R = m * (1 - wd);
    t_F = 1.200; t_R = 1.150; CG_h = 0.273;
    lb_in_to_Nm = 175.1268;
    
    K_spring_F_N = params.K_spring_F * lb_in_to_Nm;
    K_spring_R_N = params.K_spring_R * lb_in_to_Nm;
    
    % 1. TRAVEL
    results.Travel.x_d_mm = -30:1:30; 
    x_m = results.Travel.x_d_mm / 1000; 
    results.Travel.MR_F = 0.85 + 0.0005 * results.Travel.x_d_mm;
    results.Travel.MR_R = 0.82 + 0.0003 * results.Travel.x_d_mm; 
    K_wheel_F_travel = K_spring_F_N .* (results.Travel.MR_F.^2);
    K_wheel_R_travel = K_spring_R_N .* (results.Travel.MR_R.^2);
    results.Travel.f_ride_F = (1/(2*pi)) .* sqrt(K_wheel_F_travel / (m_F/2));
    results.Travel.f_ride_R = (1/(2*pi)) .* sqrt(K_wheel_R_travel / (m_R/2));
    c_F_base = 1500;
    results.Travel.ARMS_F = abs(x_m * 1000) * (c_F_base - params.CLICK_F(1) * 80); 
    
    % 2. ROLL
    results.Roll.phi_vec_deg = 0:0.1:3; 
    phi_rad = deg2rad(results.Roll.phi_vec_deg);
    MR_F_stat = 0.85; MR_R_stat = 0.82; 
    KW_F_stat = K_spring_F_N * MR_F_stat^2;
    KW_R_stat = K_spring_R_N * MR_R_stat^2;
    results.Roll.K_wheel_F_vec = ones(size(phi_rad)) * KW_F_stat;
    results.Roll.K_wheel_R_vec = ones(size(phi_rad)) * KW_R_stat;
    K_roll_F = 0.5 * results.Roll.K_wheel_F_vec * t_F^2 + params.K_ARB_F;
    K_roll_R = 0.5 * results.Roll.K_wheel_R_vec * t_R^2 + params.K_ARB_R;
    K_roll_tot = K_roll_F + K_roll_R;
    results.Roll.MN_vec = (K_roll_F ./ K_roll_tot) * 100;
    results.Roll.TLTD_vec = results.Roll.MN_vec * 0.92 + (wd*100) * 0.08; 
    results.Roll.f_roll_vec = (1/(2*pi)) .* sqrt(K_roll_tot / (m * CG_h^2));
    results.Roll.C_heave_F = ones(size(phi_rad)) * (c_F_base - params.CLICK_F(1)*50);
    
    % 3. AERO
    results.Aero.v_aero_kmh = 0:2:120;
    v_ms = results.Aero.v_aero_kmh / 3.6;
    results.Aero.F_down_tot = 0.5 * 1.225 * 3.1 * v_ms.^2;
    F_down_F = results.Aero.F_down_tot * 0.43;
    F_down_R = results.Aero.F_down_tot * (1 - 0.43);
    results.Aero.h_F_mm = 30 - (F_down_F ./ (2 * (KW_F_stat/1000))); 
    results.Aero.h_R_mm = 30 - (F_down_R ./ (2 * (KW_R_stat/1000)));
    
    results.Params = params;
end