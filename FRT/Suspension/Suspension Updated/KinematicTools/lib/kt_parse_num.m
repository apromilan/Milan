function v = kt_parse_num(x)
%KT_PARSE_NUM Cellabol / szovegbol biztonsagos double konverzio (pont es vesszo tamogatassal).
    if isnumeric(x)
        v = double(x);
    else
        v = str2double(strrep(strtrim(char(string(x))), ',', '.'));
    end
end
