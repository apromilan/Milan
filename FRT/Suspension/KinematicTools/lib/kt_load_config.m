function cfg = kt_load_config(file, mode)
%KT_LOAD_CONFIG Felfüggesztés-konfiguráció beolvasása egy Excel fájlból.
%   cfg = kt_load_config('DAA_Front.xlsx', 'Quarter')
%   cfg = kt_load_config('DAA_Front.xlsx', 'Axle')
%
%   Az Excel lapjai:
%     Settings : Name | Quarter | Axle | Unit | Leírás   (beállítások)
%     Points   : Name | X | Y | Z                        (felfüggesztési pontok, bal oldal)
%     Rocker   : Name | X | Y | Z                        (pushrod / rocker / damper)
%     ARB      : Name | X | Y | Z                        (stabilizátor, opcionális)

    if nargin < 2 || isempty(mode), mode = 'Quarter'; end
    f = kt_resolve_input(file);
    [~, base] = fileparts(f);

    cfg.file = f;
    cfg.name = base;
    cfg.mode = mode;
    cfg.S    = read_settings(f, mode);

    cfg.type = upper(strtrim(char(kt_setting(cfg, 'SuspensionType'))));
    if ~any(strcmp(cfg.type, {'DAA', 'MULTILINK'}))
        error('kt:badType', 'SuspensionType csak DAA vagy Multilink lehet (%s: %s)!', base, cfg.type);
    end
    axle = lower(strtrim(char(kt_setting(cfg, 'AxlePosition'))));
    if ~any(strcmp(axle, {'front', 'rear'}))
        error('kt:badAxle', 'AxlePosition csak Front vagy Rear lehet (%s: %s)!', base, axle);
    end
    cfg.axle   = [upper(axle(1)) axle(2:end)];
    cfg.prefix = sprintf('%s left', cfg.axle);

    sheets = sheetnames(f);
    cfg.points = kt_read_points(f, 'Points');
    cfg.rocker = kt_read_points(f, 'Rocker');
    if any(strcmpi(sheets, 'ARB'))
        cfg.arb_table = kt_read_points(f, 'ARB');
    else
        cfg.arb_table = [];
    end
    fprintf('[%s] Konfiguráció betöltve: %s (%s, %s)\n', base, f, cfg.type, mode);
end

function S = read_settings(f, mode)
    C = readcell(f, 'Sheet', 'Settings');
    hdr = lower(strtrim(string(C(1, :))));
    hdr(ismissing(hdr)) = "";
    c_name = find(hdr == "name", 1);
    c_val  = find(hdr == lower(string(mode)), 1);
    if isempty(c_val), c_val = find(hdr == "value", 1); end
    if isempty(c_name) || isempty(c_val)
        error('kt:badSettings', 'A Settings lapon Name és %s (vagy Value) oszlop kell!', mode);
    end
    S = struct();
    for r = 2:size(C, 1)
        nm = C{r, c_name};
        if ~(ischar(nm) || isstring(nm)) || strlength(strtrim(string(nm))) == 0
            continue;
        end
        key = matlab.lang.makeValidName(strtrim(char(nm)));
        S.(key) = kt_parse_value(C{r, c_val});
    end
end
