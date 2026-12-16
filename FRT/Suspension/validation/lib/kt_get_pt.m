function pos = kt_get_pt(T, names)
%KT_GET_PT Egy pont [X Y Z] koordinátája a pont-táblából (hiba, ha nincs meg).

    [tf, idx] = kt_has_pt(T, names);
    if ~tf
        if ischar(names) || isstring(names), names = cellstr(names); end
        error('kt:missingPoint', 'Hiányzó pont az Excelben: %s', strjoin(cellstr(names), ' / '));
    end
    pos = [T.X(idx), T.Y(idx), T.Z(idx)];
end
