function names = kt_list_input_files(folder)
%KT_LIST_INPUT_FILES Excel fajlok listazasa egy Inputs almappabol (Points / ARB / Rocker).
%   Automatikusan kiszuri az ideiglenes Excel (~$) lock fajlokat, tamogatja az
%   .xlsx / .xls / .xlsm kiterjeszteseket, es rendezett cellat ad vissza.

    if ~exist(folder, 'dir')
        mkdir(folder);
        names = {};
        return;
    end

    exts = {'*.xlsx', '*.xls', '*.xlsm'};
    names = {};
    for e = 1:numel(exts)
        d = dir(fullfile(folder, exts{e}));
        for k = 1:numel(d)
            nm = d(k).name;
            if ~d(k).isdir && ~startsWith(nm, '~$') && ~startsWith(nm, '.')
                names{end+1} = nm; %#ok<AGROW>
            end
        end
    end
    names = unique(names);
end
