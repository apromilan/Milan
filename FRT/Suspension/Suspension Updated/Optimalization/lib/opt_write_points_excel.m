function out_path = opt_write_points_excel(folder, base_name, tbl, versioned)
%OPT_WRITE_POINTS_EXCEL Ponttabla mentese KinematicTools-kompatibilis Excelbe.
%   Formátum: Name, X, Y, Z, Note
%   versioned = true -> <base_name>_v001_YYYYMMDD_HHMMSS.xlsx (Output) vagy _v001.xlsx (Inputs)

    if nargin < 4, versioned = true; end
    if ~exist(folder, 'dir'), mkdir(folder); end

    if ~ismember('Note', tbl.Properties.VariableNames)
        tbl.Note = repmat({''}, height(tbl), 1);
    end
    tbl = tbl(:, {'Name', 'X', 'Y', 'Z', 'Note'});

    if versioned
        d = dir(fullfile(folder, [base_name '_v*.xlsx']));
        max_v = 0;
        for k = 1:numel(d)
            tok = regexp(d(k).name, '_v(\d+)', 'tokens', 'once');
            if ~isempty(tok)
                max_v = max(max_v, str2double(tok{1}));
            end
        end
        ts = datestr(now, 'yyyymmdd_HHMMSS'); %#ok<TNOW1,DATST>
        fname = sprintf('%s_v%03d_%s.xlsx', base_name, max_v + 1, ts);
    else
        fname = [base_name '.xlsx'];
    end

    out_path = fullfile(folder, fname);
    writetable(tbl, out_path);
end
