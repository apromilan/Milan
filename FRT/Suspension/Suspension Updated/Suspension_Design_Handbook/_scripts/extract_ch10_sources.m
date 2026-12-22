% EXTRACT_CH10_SOURCES  Targeted literature extraction for Chapter 10 (Closed-Loop Iteration & Validation)

function extract_ch10_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch10_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 0. Team Technical Documentation (Ch. 1, 6, 7)
    tech_doc = fullfile(pwd, 'Suspension_Updated_Technical_Documentation.pdf');
    if exist(tech_doc, 'file') == 2
        fprintf('Extracting [FRT_Tech_Doc] pages 1..6 and 25..42\n');
        fprintf(fid, '\n=================================================================\n');
        fprintf(fid, 'SOURCE: FRT_Tech_Doc | Suspension_Updated_Technical_Documentation.pdf\n');
        fprintf(fid, '=================================================================\n');
        try
            txt = extractFileText(tech_doc);
            nP = numel(txt);
            pgs = unique([1:min(6,nP), max(1,nP-14):nP]);
            for k = 1:numel(pgs)
                s = regexprep(char(txt(pgs(k))), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
                fprintf(fid, '\n--- [PDF p.%d / %d] ---\n%s\n', pgs(k), nP, s);
            end
        catch ME
            fprintf(fid, 'ERROR: %s\n', ME.message);
        end
    end

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Crahan (1994, SAE 942505) - Modeling Steady-State Suspension Kinematics & VD Part 1
    extract_job(fid, allf, 'racing-chassis', [181:192], 'Crahan_1994_SAE942505_Modeling_Methodology');

    % 2. Adams (1993) - Ch. 16 Vehicle Testing & Tuning (book pp. 110-125 -> PDF ~118-132)
    extract_job(fid, allf, 'Chassis Engineering', [118:132], 'Adams_1993_Ch16_Testing_Tuning');

    % 3. OptimumKinematics Case Study - Summary (pp. 238-255)
    extract_job(fid, allf, 'OptimumKinematics_Case_Study', [238:255], 'OptimumG_2015_CaseStudy_Summary');

    % 4. Szucs (2024) - Jarmudinamika FS setup & testing slides (last 30 slides)
    extract_job(fid, allf, 'Szücsi - Járműdinamika', [385:414], 'Szucs_2024_FS_Testing_Setup');

    fclose(fid);
    fprintf('Saved Ch10 extraction to: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match)
        fprintf('NOT FOUND: %s\n', pat);
        return;
    end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Extracting [%s] %d pages from %s\n', tag, numel(pgs), allf(match).name);
    fprintf(fid, '\n=================================================================\n');
    fprintf(fid, 'SOURCE: %s | PDF PAGES: %s\n', tag, mat2str(pgs));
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
