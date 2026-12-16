function [tbl, pts_struct] = opt_read_points(filepath, kind, model_type)
%OPT_READ_POINTS Pontok beolvasasa KinematicTools-kompatibilis Excelbol (Name, X, Y, Z, Note).
%   kind: 'Points' | 'Rocker' | 'ARB'
%   model_type: 'DAA' | 'Multilink'

    T = read_table_safe(filepath);
    if ~ismember('Name', T.Properties.VariableNames)
        error('opt:badExcel', 'Hiányzó "Name" oszlop: %s', filepath);
    end
    has_note = ismember('Note', T.Properties.VariableNames);

    names = expected_names(kind, model_type);
    n = numel(names);
    out_names = cell(n, 1);
    X = zeros(n, 1); Y = zeros(n, 1); Z = zeros(n, 1);
    notes = cell(n, 1);

    for k = 1:n
        idx = find(strcmpi(strtrim(string(T.Name)), names{k}), 1);
        if isempty(idx)
            % Alias tamogatas ARB / Rocker pontokra
            idx = find_alias(T.Name, names{k});
        end
        if isempty(idx)
            error('opt:missingPoint', 'Hiányzó pont (%s) a fájlban: %s', names{k}, filepath);
        end
        out_names{k} = char(string(T.Name{idx}));
        X(k) = double(T.X(idx));
        Y(k) = double(T.Y(idx));
        Z(k) = double(T.Z(idx));
        if has_note
            notes{k} = char(string(T.Note(idx)));
        else
            notes{k} = '';
        end
    end

    % Extra opcionalis pontok ARB Z-bar eseten
    if strcmpi(kind, 'ARB')
        extra = {'ARB Droplink Rocker Right', 'ARB Droplink Blade Right', ...
                 'ARB Blade Torsion Bar Right', 'ARB Torsion Axis'};
        for k = 1:numel(extra)
            idx = find(strcmpi(strtrim(string(T.Name)), extra{k}), 1);
            if ~isempty(idx)
                out_names{end+1, 1} = extra{k}; %#ok<AGROW>
                X(end+1, 1) = double(T.X(idx)); %#ok<AGROW>
                Y(end+1, 1) = double(T.Y(idx)); %#ok<AGROW>
                Z(end+1, 1) = double(T.Z(idx)); %#ok<AGROW>
                if has_note, notes{end+1, 1} = char(string(T.Note(idx))); else, notes{end+1, 1} = ''; end %#ok<AGROW>
            end
        end
    end

    tbl = table(out_names, X, Y, Z, notes, 'VariableNames', {'Name', 'X', 'Y', 'Z', 'Note'});
    pts_struct = struct();
    for k = 1:numel(out_names)
        fld = matlab.lang.makeValidName(out_names{k});
        pts_struct.(fld) = [X(k), Y(k), Z(k)];
    end
end

function T = read_table_safe(filepath)
    % Biztonsagos Excel olvasas akkor is, ha a fajl meg nyitva van Excelben (Ctrl+S utan)
    try
        T = readtable(filepath, 'UseExcel', false);
        return;
    catch
    end
    tmp_f = [tempname '.xlsx'];
    cleanup = onCleanup(@() delete_if_exists(tmp_f)); %#ok<NASGU>
    copyfile(filepath, tmp_f, 'f');
    T = readtable(tmp_f, 'UseExcel', false);
end

function delete_if_exists(fp)
    if exist(fp, 'file') == 2
        try, delete(fp); catch, end
    end
end

function names = expected_names(kind, model_type)
    switch lower(kind)
        case 'points'
            if strcmpi(model_type, 'DAA')
                names = {'Upper Fore Chassis', 'Upper Aft Chassis', ...
                         'Lower Fore Chassis', 'Lower Aft Chassis', ...
                         'Tie Rod Rack', 'Upper Upright', 'Lower Upright', ...
                         'Tie Rod Upright', 'Wheel Center'};
            else
                names = {'Link 1 Chassis', 'Link 1 Upright', ...
                         'Link 2 Chassis', 'Link 2 Upright', ...
                         'Link 3 Chassis', 'Link 3 Upright', ...
                         'Link 4 Chassis', 'Link 4 Upright', ...
                         'Link 5 Chassis', 'Link 5 Upright', ...
                         'Wheel Center'};
            end
        case 'rocker'
            names = {'Pushrod Rocker', 'Pushrod Upright', 'Rocker Axis', ...
                     'Rocker Center', 'Damper Rocker', 'Damper Chassis'};
        case 'arb'
            names = {'ARB Droplink Rocker', 'ARB Droplink Blade', 'ARB Blade Torsion Bar'};
        otherwise
            error('opt:badKind', 'Ismeretlen pont típus: %s', kind);
    end
end

function idx = find_alias(col, target)
    idx = [];
    aliases = containers.Map();
    aliases('ARB Droplink Rocker') = {'ARB Rocker'};
    aliases('ARB Droplink Blade')  = {'ARB Blade'};
    aliases('ARB Blade Torsion Bar') = {'ARB Torsion Bar', 'Blade Torsion Bar'};
    aliases('Rocker Axis') = {'Rocker Pivot Lower'};
    aliases('Rocker Center') = {'Rocker Pivot Center'};
    aliases('Tie Rod Rack') = {'Toe Link Chassis'};
    aliases('Tie Rod Upright') = {'Toe Link Upright'};
    if isKey(aliases, target)
        alts = aliases(target);
        for k = 1:numel(alts)
            idx = find(strcmpi(strtrim(string(col)), alts{k}), 1);
            if ~isempty(idx), return; end
        end
    end
end
