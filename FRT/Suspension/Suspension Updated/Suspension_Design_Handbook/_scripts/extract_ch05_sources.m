% EXTRACT_CH05_SOURCES  Inspect 2026 4D aero map + targeted literature extraction for Chapter 5

function extract_ch05_sources()
    % --- PART A: Inspect 4D_aero_values_2026.xlsx ---
    aero_xlsx = fullfile(pwd, 'Suspension_Design_Handbook', '_research', '4D_aero_values_2026.xlsx');
    aero_out  = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch04_aero_map_summary.txt');
    if isfile(aero_xlsx)
        fa = fopen(aero_out, 'w', 'n', 'UTF-8');
        try
            sheets = sheetnames(aero_xlsx);
            fprintf(fa, 'SHEETS (%d): %s\n\n', numel(sheets), strjoin(cellstr(sheets), ', '));
            for s = 1:numel(sheets)
                fprintf(fa, '=== SHEET %d: %s ===\n', s, sheets(s));
                T = readtable(aero_xlsx, 'Sheet', sheets(s), 'VariableNamingRule', 'preserve');
                fprintf(fa, 'Size: %d rows x %d cols\n', height(T), width(T));
                fprintf(fa, 'Columns: %s\n', strjoin(T.Properties.VariableNames, ' | '));
                for c = 1:width(T)
                    col = T{:, c};
                    if isnumeric(col)
                        u = unique(col(~isnan(col)));
                        if numel(u) <= 12
                            fprintf(fa, '  Col %d (%s): unique = [%s]\n', c, T.Properties.VariableNames{c}, num2str(u(:).', '%.4g '));
                        else
                            fprintf(fa, '  Col %d (%s): min=%.4g, median=%.4g, max=%.4g, mean=%.4g\n', ...
                                c, T.Properties.VariableNames{c}, min(col), median(col,'omitnan'), max(col), mean(col,'omitnan'));
                        end
                    end
                end
                fprintf(fa, '\nFirst 15 rows:\n');
                disp_n = min(15, height(T));
                for r = 1:disp_n
                    vals = strings(1, width(T));
                    for c = 1:width(T)
                        v = T{r, c};
                        if isnumeric(v), vals(c) = sprintf('%.4g', v);
                        elseif iscell(v), vals(c) = string(v{1});
                        else, vals(c) = string(v);
                        end
                    end
                    fprintf(fa, '  R%02d: %s\n', r, strjoin(vals, ' | '));
                end
                fprintf(fa, '\n');
            end
        catch ME
            fprintf(fa, 'ERROR reading Excel: %s\n', ME.message);
        end
        fclose(fa);
        fprintf('Saved aero map summary to: %s\n', aero_out);
    end

    % --- PART B: Extract Chapter 5 mapped literature ---
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch05_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Dixon (1996) - Ch. 4.8-4.10 (book pp. 204-212 -> PDF +15 = 219..227)
    extract_job(fid, allf, 'tires-suspension-and-handling', [218:228], 'Dixon_1996_Ch4_8_4_10_Springs_RollPitch');

    % 2. Thompson et al. (1998, SAE 983032) - Local Spring Perch Flexibility (book pp. 77-92 -> PDF +10 = 87..102)
    extract_job(fid, allf, 'racing-chassis', [87:102], 'Thompson_SAE983032_LocalSpringPerchFlexibility');

    % 3. Deakin et al. (1998, SAE 983020) - Design of a Single Seater Racing Car Suspension (book pp. 115-120 -> PDF 125..131)
    extract_job(fid, allf, 'racing-chassis', [125:131], 'Deakin_SAE983020_SingleSeaterSuspension');

    % 4. Adams (1993) - Ch. 4 Bushings & Deflections (book pp. 19-24 -> PDF ~25..31)
    extract_job(fid, allf, 'Chassis Engineering', [25:31], 'Adams_1993_Ch4_Bushings_Deflections');

    % 5. Kofalusi (2014) - Futomu rendszerek mechatronikaja 2.3 Elaszto-kinematika (book p. 23 -> PDF ~30..36)
    extract_job(fid, allf, 'futomu_rendszerek_mechatronikaja', [28:35], 'Kofalusi_2014_Ch2_3_Elasztokinematika');

    % 6. Kadar, Varga & Kofalusi (2014) - Kozuti jarmurendszerek szerkezettana 2.4.1 Rugozas dinamikai jellemzoi (book pp. 46-57 -> PDF ~55..67)
    extract_job(fid, allf, 'kozuti_jarmurendszerek_szerkezettana', [54:66], 'Kadar_Varga_Kofalusi_2014_Ch2_4_1_Rugozas');

    fclose(fid);
    fprintf('Saved Ch05 extraction to: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match)
        fprintf('NOT FOUND: %s\n', pat);
        return;
    end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Extracting [%s] pages %d..%d from %s\n', tag, pgs(1), pgs(end), allf(match).name);
    fprintf(fid, '\n=================================================================\n');
    fprintf(fid, 'SOURCE: %s | FILE: %s | PDF PAGES: %d..%d\n', tag, allf(match).name, pgs(1), pgs(end));
    fprintf(fid, '=================================================================\n');
    try
        txt = extractFileText(fpath, 'Pages', pgs);
        for p = 1:numel(txt)
            s = regexprep(char(txt(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
            fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', pgs(p), s);
        end
    catch ME
        fprintf(fid, 'ERROR: %s\n', ME.message);
    end
end
