function pos = kt_opt_pt(T, names, default_pos)
%KT_OPT_PT Opcionális pont: ha nincs a táblában, default_pos-t adja vissza.

    if kt_has_pt(T, names)
        pos = kt_get_pt(T, names);
    else
        pos = default_pos;
    end
end
