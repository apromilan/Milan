function T = kt_read_points(file, preferred_sheet)
%KT_READ_POINTS Pont-tabla beolvasasa (Name | X | Y | Z) egy Excel fajlbol.
%   Eloszor a preferred_sheet munkalapot keresi; ha nincs olyan, az elso lapot olvassa.

    sheets = sheetnames(file);
    sheet_to_use = sheets{1};
    if nargin >= 2 && ~isempty(preferred_sheet)
        idx_s = find(strcmpi(sheets, preferred_sheet), 1);
        if ~isempty(idx_s)
            sheet_to_use = sheets{idx_s};
        end
    end

    Traw = readtable(file, 'Sheet', sheet_to_use, 'VariableNamingRule', 'preserve');
    vnames = Traw.Properties.VariableNames;
    find_col = @(target) find(strcmpi(strtrim(vnames), target), 1);

    cN = find_col('Name');
    cX = find_col('X');
    cY = find_col('Y');
    cZ = find_col('Z');
    if isempty(cN) || isempty(cX) || isempty(cY) || isempty(cZ)
        error('kt:badTable', 'A(z) %s [%s] lapon Name | X | Y | Z oszlopok kellenek!', file, sheet_to_use);
    end

    nm = strtrim(string(Traw.(vnames{cN})));
    x  = double(Traw.(vnames{cX}));
    y  = double(Traw.(vnames{cY}));
    z  = double(Traw.(vnames{cZ}));

    valid = (nm ~= "") & ~ismissing(nm) & isfinite(x) & isfinite(y) & isfinite(z);
    T = table(nm(valid), x(valid), y(valid), z(valid), 'VariableNames', {'Name', 'X', 'Y', 'Z'});
end
