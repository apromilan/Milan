% EXTRACT_VOL2_BLUEPRINT_SOURCES  Clean-room literature mining for Volume II Blueprint
% Strictly mines ONLY Könyvek/Könyvek/ (zero user codebases touched).

function extract_vol2_blueprint_sources()
    baseDir = pwd;
    kdir = fullfile(baseDir, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(baseDir);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(baseDir, d(idx).name, d(idx).name);
    end

    outDir = fullfile(baseDir, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    if ~isfolder(outDir), mkdir(outDir); end
    out_txt = fullfile(outDir, 'vol2_lit_mining.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Dixon (1996) - Ch. 1.11 Roads (book pp. 46-51 -> PDF 60-65) & Ch. 4.10-4.13 (PDF 223-235)
    extract_job(fid, allf, 'tires-suspension-and-handling', [60:65], 'Dixon_1996_Ch1_11_Roads_PSD');
    extract_job(fid, allf, 'tires-suspension-and-handling', [223:235], 'Dixon_1996_Ch4_10_to_4_13_Springing_Dampers_Friction');

    % 2. Rajamani (2006) - Ch. 11 Suspension Trade-offs & Invariant Points (PDF 339-355)
    extract_job(fid, allf, 'Vehicle Dynamics and Control', [339:355], 'Rajamani_2006_Ch11_Suspension_Tradeoffs_PSD');

    % 3. Guiggiani (2014) - Full TOC (PDF 10-16) to locate Ride/Handling/Setup chapters
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', [10:16], 'Guiggiani_2014_TOC');

    % 4. Rensen (2019) - TOC (PDF 7-10) + Multilink vs DAA compliance/free-play comparison
    extract_job(fid, allf, 'gecimeleg.pdf', [7:10], 'Rensen_2019_TOC');
    keyword_extract(fid, allf, 'gecimeleg.pdf', {'compliance', 'free-play', 'optimiz', 'double wishbone'}, 12, 'Rensen_2019_Multilink_vs_DAA_KeyPages');

    % 5. Lamers (2008) - TOC (PDF 5-8) + Numerical optimization of suspension kinematics
    extract_job(fid, allf, 'gecimeleg_v2.pdf', [5:8], 'Lamers_2008_TOC');
    keyword_extract(fid, allf, 'gecimeleg_v2.pdf', {'objective function', 'optimization', 'pareto', 'constraint'}, 10, 'Lamers_2008_Optimization_KeyPages');

    % 6. Simionescu & Beale (2002) - 5-link synthesis optimization formulation (PDF 4-10)
    extract_job(fid, allf, 'MMT-5link-2002', [4:10], 'Simionescu_Beale_2002_5Link_Synthesis');

    % 7. Kofalusi (2014) - Elasztokinematika (PDF 42-44) & Tenneco Kinetic / Interconnected (PDF 57-61)
    extract_job(fid, allf, 'futomu_rendszerek_mechatronikaja', [42:44, 57:61], 'Kofalusi_2014_Elastokinematics_Interconnected');

    % 8. Newey (2017) - Keyword search for heave/third spring/damper/interconnected/kerb
    keyword_extract(fid, allf, 'Adrian-Newey', {'third spring', 'heave', 'interconnected', 'inert', 'kerb'}, 8, 'Newey_2017_Heave_Damper_Platform');

    % 9. Goodman (2009) - Keyword search for lap time / track width / damper / optimization
    keyword_extract(fid, allf, 'Goodman_2009', {'lap time', 'track width', 'optimis', 'damper'}, 8, 'Goodman_2009_FS_Optimization');

    fclose(fid);
    fprintf('DONE: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(strcmpi({allf.name}, pat), 1);
    if isempty(match)
        match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    end
    if isempty(match)
        fprintf('NOT FOUND: %s\n', pat);
        return;
    end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Extracting [%s] (%d pages) from %s\n', tag, numel(pgs), allf(match).name);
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

function keyword_extract(fid, allf, pat, keywords, maxPages, tag)
    match = find(strcmpi({allf.name}, pat), 1);
    if isempty(match)
        match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    end
    if isempty(match)
        fprintf('NOT FOUND: %s\n', pat);
        return;
    end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Keyword scanning [%s] in %s...\n', tag, allf(match).name);
    fprintf(fid, '\n=================================================================\n');
    fprintf(fid, 'KEYWORD SCAN: %s | KEYWORDS: %s\n', tag, strjoin(keywords, ', '));
    fprintf(fid, '=================================================================\n');
    try
        allTxt = extractFileText(fpath);
        nPages = numel(allTxt);
        scores = zeros(nPages, 1);
        for i = 1:nPages
            low = lower(char(allTxt(i)));
            for k = 1:numel(keywords)
                scores(i) = scores(i) + numel(strfind(low, lower(keywords{k})));
            end
        end
        [~, order] = sort(scores, 'descend');
        topPgs = sort(order(1:min(maxPages, sum(scores > 0))));
        fprintf(fid, 'Top matching pages (n=%d): %s\n', numel(topPgs), mat2str(topPgs'));
        for idx = 1:numel(topPgs)
            p = topPgs(idx);
            s = regexprep(char(allTxt(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
            if numel(s) > 2500
                s = [s(1:2500), ' ... [truncated]'];
            end
            fprintf(fid, '\n--- [PDF p.%d | hits=%d] ---\n%s\n', p, scores(p), s);
        end
    catch ME
        fprintf(fid, 'ERROR: %s\n', ME.message);
    end
end
