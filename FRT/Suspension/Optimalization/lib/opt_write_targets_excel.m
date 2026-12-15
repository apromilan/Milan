function out_path = opt_write_targets_excel(folder, base_name, tgt, versioned)
%OPT_WRITE_TARGETS_EXCEL Celgorbe tabla mentese Excelbe (verziozva).

    if nargin < 4, versioned = true; end
    if ~exist(folder, 'dir'), mkdir(folder); end

    names = tgt.curve_names;
    max_x = 0;
    for k = 1:numel(names)
        max_x = max(max_x, numel(tgt.curves.(names{k}).x));
    end

    % Kompakt, konnyen olvashato formatum:
    % Minden gorbehez: X tengely sor + gorbe nev sor
    n_rows = numel(names) * 3;
    out_cell = cell(n_rows, max_x + 1);
    out_cell(:) = {''};

    r = 1;
    for k = 1:numel(names)
        nm = names{k};
        c = tgt.curves.(nm);
        nx = numel(c.x);
        out_cell{r, 1} = [nm '_X'];
        out_cell(r, 2:nx+1) = num2cell(c.x(:)');
        out_cell{r+1, 1} = nm;
        out_cell(r+1, 2:nx+1) = num2cell(c.y(:)');
        r = r + 3;
    end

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
    writecell(out_cell, out_path);
end
