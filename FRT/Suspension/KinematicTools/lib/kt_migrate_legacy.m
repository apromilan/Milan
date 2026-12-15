function kt_migrate_legacy()
%KT_MIGRATE_LEGACY Regi osszevont Excel inputok szetbontasa (Points, ARB, Rocker)
%   es regi verziozatlan Output .mat fajlok atalakitasa verziozott .mat formatumba.
%   Teljesen csendes (nem ir a Command Window-ba).

    warn_prev = warning('off', 'all');
    cleanup = onCleanup(@() warning(warn_prev));

    p = kt_paths();

    % 1) Regi Inputs/*.xlsx szetbontasa Points / ARB / Rocker almappakba
    old_xlsx = dir(fullfile(p.inputs, '*.xlsx'));
    if ~isempty(old_xlsx)
        backup_dir = fullfile(p.inputs, '_legacy_backup');
        if ~exist(backup_dir, 'dir'), mkdir(backup_dir); end

        for k = 1:numel(old_xlsx)
            fn = old_xlsx(k).name;
            src = fullfile(p.inputs, fn);
            [~, base] = fileparts(fn);
            try
                sheets = sheetnames(src);
                if any(strcmpi(sheets, 'Points'))
                    Tp = kt_read_points(src, 'Points');
                    dst_p = fullfile(p.points_dir, [base '_Points.xlsx']);
                    if ~exist(dst_p, 'file'), writetable(Tp, dst_p); end
                end
                if any(strcmpi(sheets, 'Rocker'))
                    Tr = kt_read_points(src, 'Rocker');
                    dst_r = fullfile(p.rocker_dir, [base '_Rocker.xlsx']);
                    if ~exist(dst_r, 'file'), writetable(Tr, dst_r); end
                end
                if any(strcmpi(sheets, 'ARB'))
                    Ta = kt_read_points(src, 'ARB');
                    if ~isempty(Ta)
                        dst_a = fullfile(p.arb_dir, [base '_ARB.xlsx']);
                        if ~exist(dst_a, 'file'), writetable(Ta, dst_a); end
                    end
                end
                movefile(src, fullfile(backup_dir, fn), 'f');
            catch
                % Ha egyedi fajl, hagyjuk erintetlenul
            end
        end
    end

    % 2) Regi Output/*_results.mat verziozasa + Excel 3x3 kivezetese
    old_mats = dir(fullfile(p.output, '*_results.mat'));
    for k = 1:numel(old_mats)
        fn = old_mats(k).name;
        src = fullfile(p.output, fn);
        base = regexprep(fn, '_results\.mat$', '');
        existing_v = dir(fullfile(p.output, [base '_v*.mat']));
        if isempty(existing_v)
            try
                D = load(src);
                if isfield(D, 'res')
                    res = D.res;
                    if ~isfield(res, 'tables') || isempty(res.tables)
                        res.tables = kt_build_result_tables(res);
                    end
                    stamp = char(datetime(old_mats(k).datenum, 'ConvertFrom', 'datenum', 'Format', 'yyyyMMdd_HHmmss'));
                    ts_hr = char(datetime(old_mats(k).datenum, 'ConvertFrom', 'datenum', 'Format', 'yyyy-MM-dd HH:mm:ss'));
                    new_name = sprintf('%s_v001_%s.mat', base, stamp);
                    res.meta = struct( ...
                        'version',     1, ...
                        'version_str', 'v001', ...
                        'timestamp',   ts_hr, ...
                        'file_name',   new_name, ...
                        'note',        'Migrált korábbi eredmény');
                    D.res = res;
                    save(fullfile(p.output, new_name), '-struct', 'D');
                end
                delete(src);
            catch
            end
        else
            try, delete(src); catch, end
        end
    end

    % Regi Output/*_3x3.xlsx torlese (minden adat a .mat-ban van)
    old_3x3 = dir(fullfile(p.output, '*_3x3.xlsx'));
    for k = 1:numel(old_3x3)
        try, delete(fullfile(p.output, old_3x3(k).name)); catch, end
    end
end
