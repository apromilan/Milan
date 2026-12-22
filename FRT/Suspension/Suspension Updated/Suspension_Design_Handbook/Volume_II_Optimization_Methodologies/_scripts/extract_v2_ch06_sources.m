% EXTRACT_V2_CH06_SOURCES  Clean-room literature extraction for Volume II Chapter 6
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch06_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch06_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Guiggiani (2014) - Ch. 8.5 & 8.6 (Free Vibrations, Modal Nodes & Stiffness Tuning)
    % Let's find exact pages by checking TOC / searching Ch 8.5-8.6 around PDF 320-345
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', [322:342], 'Guiggiani_2014_Ch8_5_8_6_ModalNodes');

    % 2. Dixon (1996) - Ch. 4.8-4.9 (Springs & Bump Stops, book pp. 204-210 -> PDF ~218-226)
    extract_job(fid, allf, 'tires-suspension-and-handling', [218:226], 'Dixon_1996_Ch4_8_4_9_Springs_BumpStops');

    % 3. OptimumG (2015a) - OptimumDynamics Documentation: Designing a Non-Linear Suspension (pp. 62-68)
    extract_job(fid, allf, 'OptimumDynamics_Documentation', [62:68], 'OptimumG_2015a_NonLinearSuspension');

    % 4. Rajamani (2006) - Vehicle Dynamics and Control, Ch. 10.9 (around PDF 300-335 -> let's find Ch 10 TOC first or scan)
    extract_job_search(fid, allf, 'Vehicle Dynamics and Control', '10.9', 'Rajamani_2006_Ch10_9');

    fclose(fid);
    fprintf('DONE: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match), fprintf('NOT FOUND: %s\n', pat); return; end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Extracting [%s] (%d pages)\n', tag, numel(pgs));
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

function extract_job_search(fid, allf, pat, needle, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match), fprintf('NOT FOUND: %s\n', pat); return; end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Searching [%s] for "%s"\n', tag, needle);
    try
        % Check TOC pages 10-20 first to find exact book page
        toc_txt = extractFileText(fpath, 'Pages', 10:22);
        fprintf(fid, '\n=================================================================\n');
        fprintf(fid, 'SOURCE: %s (TOC + TARGET)\n', tag);
        fprintf(fid, '=================================================================\n');
        for p = 1:numel(toc_txt)
            s = char(toc_txt(p));
            if contains(s, '10.9') || contains(s, '10.8') || contains(s, '10. ')
                fprintf(fid, '\n--- [TOC PDF p.%d] ---\n%s\n', 9+p, s);
            end
        end
        % Also scan PDF pages 315-340 for 10.9
        body = extractFileText(fpath, 'Pages', 310:345);
        hit = [];
        for p = 1:numel(body)
            if contains(char(body(p)), '10.9')
                hit(end+1) = 309 + p; %#ok<AGROW>
            end
        end
        if ~isempty(hit)
            pstart = hit(1);
            pend = min(pstart + 4, 345);
            fprintf('Found %s at PDF pp. %d..%d\n', needle, pstart, pend);
            for pp = pstart:pend
                s = regexprep(char(body(pp - 309)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
                fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', pp, s);
            end
        else
            fprintf('Not found in 310..345, checking 280..310\n');
            body2 = extractFileText(fpath, 'Pages', 280:310);
            for p = 1:numel(body2)
                if contains(char(body2(p)), '10.9')
                    s = regexprep(char(body2(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
                    fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', 279+p, s);
                end
            end
        end
    catch ME
        fprintf(fid, 'ERROR: %s\n', ME.message);
    end
end
