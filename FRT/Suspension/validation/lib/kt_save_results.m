function [file, res] = kt_save_results(res, note)
%KT_SAVE_RESULTS Verziozott .mat eredmenyek mentese az Output mappaba (csendes).
%   Fajlnev: <nev>_<mod>_v<NNN>_<YYYYMMDD_HHMMSS>.mat
%   Minden tablazat (3x3, sarokertekek, input pontok, settings) bekerul a .mat-ba.

    if nargin < 2, note = ''; end
    p = kt_paths();

    if ~isfield(res, 'tables') || isempty(res.tables)
        res.tables = kt_build_result_tables(res);
    end

    prefix = sprintf('%s_%s', res.name, res.mode);
    existing = dir(fullfile(p.output, [prefix '_v*.mat']));
    max_v = 0;
    for k = 1:numel(existing)
        tok = regexp(existing(k).name, '_v(\d+)_', 'tokens', 'once');
        if ~isempty(tok)
            max_v = max(max_v, str2double(tok{1}));
        end
    end
    next_v = max_v + 1;
    stamp = char(datetime('now', 'Format', 'yyyyMMdd_HHmmss'));
    ts_hr = char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss'));
    fname = sprintf('%s_v%03d_%s.mat', prefix, next_v, stamp);
    file  = fullfile(p.output, fname);

    res.meta = struct( ...
        'version',     next_v, ...
        'version_str', sprintf('v%03d', next_v), ...
        'timestamp',   ts_hr, ...
        'file_name',   fname, ...
        'note',        strtrim(char(string(note))));

    if isfield(res, 'L') && isstruct(res.L)
        S = res.L; zr = res.zero_roll;
        front_ic_history           = squeeze(S.front_ic(:, :, zr, :));
        contact_patch_x_history    = S.contact_patch(:, :, zr, 1);
        contact_patch_y_history    = S.contact_patch(:, :, zr, 2);
        contact_patch_z_history    = S.contact_patch(:, :, zr, 3);
        instant_axis_dir_history   = squeeze(S.ia_dir(:, :, zr, :));
        instant_axis_point_history = squeeze(S.ia_point(:, :, zr, :));
        save(file, 'res', 'front_ic_history', 'contact_patch_x_history', 'contact_patch_y_history', ...
            'contact_patch_z_history', 'instant_axis_dir_history', 'instant_axis_point_history');
    else
        save(file, 'res');
    end
end
