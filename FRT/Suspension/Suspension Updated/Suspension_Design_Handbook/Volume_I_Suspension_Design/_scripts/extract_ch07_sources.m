% EXTRACT_CH07_SOURCES  Targeted literature extraction for Chapter 7 (ARB & Z-bar)

function extract_ch07_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch07_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Haubenreich & Law (2000, SAE 2000-01-3569) - Tuning on Cornering (book pp. 135-146 -> PDF ~148..158)
    extract_job(fid, allf, 'racing-chassis', [148:157], 'Haubenreich_Law_SAE2000_01_3569_Tuning');

    % 2. Kofalusi (2014) - 3.4 Stabilizator kialakitasa es feladata (book pp. 34-39 -> PDF +20 = 54..59)
    extract_job(fid, allf, 'futomu_rendszerek_mechatronikaja', [53:59], 'Kofalusi_2014_Ch3_4_Stabilizator');

    % 3. Adams (1993) - Ch. 5 Springs & Shocks / Stabilizer Bars (book pp. 31-36 -> PDF ~37..42)
    extract_job(fid, allf, 'Chassis Engineering', [37:42], 'Adams_1993_Ch5_StabilizerBars');

    % 4. FRT Technical Documentation - Ch. 7 (ANSYS ARB handover & validation, last ~6 pages)
    tech_pdf = fullfile(pwd, 'Suspension_Updated_Technical_Documentation.pdf');
    if isfile(tech_pdf)
        fprintf('Extracting FRT Technical Documentation Ch. 7 ANSYS ARB section...\n');
        fprintf(fid, '\n=================================================================\n');
        fprintf(fid, 'SOURCE: FRT_Technical_Documentation_Ch7_ANSYS | FILE: Suspension_Updated_Technical_Documentation.pdf\n');
        fprintf(fid, '=================================================================\n');
        try
            txt = extractFileText(tech_pdf, 'Pages', 24:30);
            for p = 1:numel(txt)
                s = regexprep(char(txt(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
                fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', 23 + p, s);
            end
        catch ME
            fprintf(fid, 'ERROR: %s\n', ME.message);
        end
    end

    fclose(fid);
    fprintf('Saved Ch07 extraction to: %s\n', out_txt);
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
