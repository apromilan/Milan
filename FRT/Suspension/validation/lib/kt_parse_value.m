function v = kt_parse_value(raw)
%KT_PARSE_VALUE Egy Excel cella értékét alakítja MATLAB értékké.
%   Szám          -> szám
%   'a:b:c'       -> a:b:c tartomány (pl. '-30:2:30')
%   'a:c'         -> a:c tartomány
%   '1 2 3'/'1,2' -> sorvektor
%   egyéb szöveg  -> char (pl. 'DAA', 'upright')
%   üres cella    -> []

    if isnumeric(raw) || islogical(raw)
        v = double(raw);
        return;
    end
    if isempty(raw) || (isscalar(raw) && ismissing(raw))
        v = [];
        return;
    end

    s = strtrim(char(string(raw)));
    if isempty(s)
        v = [];
        return;
    end

    if contains(s, ':')
        parts = str2double(strtrim(split(s, ':')));
        if all(isfinite(parts)) && any(numel(parts) == [2 3])
            if numel(parts) == 2
                v = parts(1):parts(2);
            else
                v = parts(1):parts(2):parts(3);
            end
            return;
        end
    end

    tokens = regexp(s, '[\s,;]+', 'split');
    tokens = tokens(~cellfun(@isempty, tokens));
    nums = str2double(tokens);
    if ~isempty(nums) && all(isfinite(nums))
        v = nums;
    else
        v = s;
    end
end
