function [meta, tbl] = kt_settings_metadata(settings, model_type, mode)
%KT_SETTINGS_METADATA Beallitasok leirasa, mertekegysege es tablazatos konverzioja.

    defs = {
        'SuspensionType',   '-',     'Felfüggesztés típusa (DAA / MULTILINK)';
        'AxlePosition',     '-',     'Tengely pozíció (Front / Rear)';
        'WheelTravel',      'mm',    'Kerékút tartomány (pl. -30:2:30, tartalmazza a 0-t)';
        'Steering',         'mm',    'Kormányléc elmozdulás tartomány (pl. -20:2:20 vagy 0)';
        'Roll',             'deg',   'Karosszéria dőlés tartomány (Axle módban, pl. -3:1:3)';
        'WheelRadius',      'mm',    'Gumiabroncs külső sugara';
        'RimDiameter',      'mm',    'Felni névleges átmérője';
        'TireWidth',        'mm',    'Gumiabroncs szélessége';
        'TireAlpha',        '-',     'Gumiabroncs átlátszóság (0..1)';
        'RimAlpha',         '-',     'Felni átlátszóság (0..1)';
        'Wheelbase',        'mm',    'Tengelytáv';
        'CGHeight',         'mm',    'Súlypontmagasság (statikus)';
        'StaticRideHeight', 'mm',    'Statikus hasmagasság';
        'AntiPitchMode',    '-',     'Bólintásgátlás mód (dive = első, squat = hátsó)';
        'AntiPitchPercent', '%',     'Fékerő / hajtóerő megoszlás százalék';
        'PushrodForce',     'N',     'Referencia pushrod erő droplink erőszámításhoz';
        'ARBType',          '-',     'Stabilizátor típusa (none / U / Z)';
        'PushrodMount',     '-',     'Multilink pushrod bekötés (upright / link1..link5)';
        'RodDiameters',     'mm',    'Rudak átmérői ütközésvizsgálathoz (6 érték)';
        'MinClearance',     'mm',    'Minimális megengedett hézag ütközésvizsgálatnál';
        'MotorRadius',      'mm',    'Kerékagymotor sugara (ütközésvizsgálat)';
        'MotorLength',      'mm',    'Kerékagymotor hossza (ütközésvizsgálat)';
        'MotorOffset',      'mm',    'Kerékagymotor tengelyirányú eltolása';
        'RimInnerRadius',   'mm',    'Felni belső sugara (ütközésvizsgálat)';
        'RimOuterRadius',   'mm',    'Felni külső sugara (ütközésvizsgálat)';
        'RimWidth',         'mm',    'Felni szélessége (ütközésvizsgálat)';
        'RimOffset',        'mm',    'Felni tengelyirányú eltolása'};

    fn = fieldnames(settings);
    rows = cell(0, 4);
    for k = 1:numel(fn)
        key = fn{k};
        if nargin >= 2 && strcmpi(key, 'PushrodMount') && ~strcmpi(model_type, 'MULTILINK')
            continue;
        end
        if nargin >= 3 && strcmpi(mode, 'Axle') && any(strcmp(key, ...
                {'RodDiameters','MinClearance','MotorRadius','MotorLength','MotorOffset', ...
                 'RimInnerRadius','RimOuterRadius','RimWidth','RimOffset'}))
            continue;
        end
        idx = find(strcmp(defs(:, 1), key), 1);
        if ~isempty(idx)
            unit = defs{idx, 2};
            desc = defs{idx, 3};
        else
            unit = '-';
            desc = 'Egyedi paraméter';
        end
        val = settings.(key);
        if isnumeric(val)
            if isscalar(val)
                val_str = num2str(val, '%.6g');
            else
                val_str = strtrim(sprintf('%.6g ', val));
            end
        else
            val_str = char(string(val));
        end
        rows(end+1, :) = {key, val_str, unit, desc}; %#ok<AGROW>
    end
    meta = defs;
    tbl = rows;
end
