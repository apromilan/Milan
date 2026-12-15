function items = sd_list_input_files(folder, prefix)
%SD_LIST_INPUT_FILES Excel fajlok listazasa egy mappabol (opcionalis prefix szuressel).

    if ~exist(folder, 'dir')
        items = {};
        return;
    end
    d = dir(fullfile(folder, '*.xlsx'));
    names = {};
    for k = 1:numel(d)
        nm = d(k).name;
        if startsWith(nm, '~$'), continue; end
        if nargin >= 2 && ~isempty(prefix)
            if ~startsWith(nm, prefix, 'IgnoreCase', true)
                continue;
            end
        end
        names{end+1} = nm; %#ok<AGROW>
    end
    if isempty(names) && nargin >= 2 && ~isempty(prefix)
        for k = 1:numel(d)
            nm = d(k).name;
            if ~startsWith(nm, '~$'), names{end+1} = nm; end %#ok<AGROW>
        end
    end
    items = sort(names);
end
