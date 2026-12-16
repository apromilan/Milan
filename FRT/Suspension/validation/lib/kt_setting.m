function v = kt_setting(cfg, name)
%KT_SETTING Egy beállítás értéke a Settings lapról (hiba, ha hiányzik).

    if ~isfield(cfg.S, name) || isempty(cfg.S.(name))
        error('kt:missingSetting', 'Hiányzó beállítás a(z) %s Settings lapján (%s oszlop): %s', ...
            cfg.name, cfg.mode, name);
    end
    v = cfg.S.(name);
end
