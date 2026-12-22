% EXTRACT_CH06_SOURCES  Targeted literature extraction for Chapter 6 (Springing Systems & Actuation)

function extract_ch06_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch06_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. OptimumKinematics Generic FSAE Case Study - Ch. 3 Actuation (pp. 21-36)
    extract_job(fid, allf, 'OptimumKinematics_Case_Study', [21:36], 'OptimumG_2015_Ch3_SuspensionLayout_Actuation');

    % 2. OptimumDynamics Documentation - Designing a Non-Linear Suspension (pp. 62-68)
    extract_job(fid, allf, 'OptimumDynamics', [62:68], 'OptimumG_2015_NonLinearSuspension_MR');

    % 3. Deakin et al. (1998, SAE 983020) - Design of a Single Seater Racing Car Suspension System (book pp. 115-120 -> PDF ~131-136)
    extract_job(fid, allf, 'racing-chassis', [130:137], 'Deakin_SAE983020_SingleSeaterSuspension');

    fclose(fid);
    fprintf('Saved Ch06 extraction to: %s\n', out_txt);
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
