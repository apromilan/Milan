function [tf, idx] = kt_has_pt(T, names)
%KT_HAS_PT Megnézi, hogy a pont-táblában szerepel-e valamelyik név.
%   names lehet egy név vagy név-lista (alternatív nevek, az első találat számít).

    if ischar(names) || isstring(names), names = cellstr(names); end
    tn = lower(strtrim(string(T.Name)));
    tf = false; idx = [];
    for q = 1:numel(names)
        k = find(tn == lower(strtrim(string(names{q}))), 1);
        if ~isempty(k)
            tf = true; idx = k;
            return;
        end
    end
end
