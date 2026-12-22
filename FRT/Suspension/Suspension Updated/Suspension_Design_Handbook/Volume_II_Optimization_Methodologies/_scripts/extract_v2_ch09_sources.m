% EXTRACT_V2_CH09_SOURCES  Clean-room literature extraction for Volume II Chapter 9
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch09_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch09_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Dixon (1996) - Ch. 4.11-4.13 (Damper Types, Characteristics, Parasitic Friction, book pp. 211-221 -> PDF 226..236)
    extract_job(fid, allf, 'tires-suspension-and-handling', 226:236, 'Dixon_1996_Ch4_11_4_13_Dampers_Friction');

    % 2. Kofalusi (2014) - Ch. 3.4.4 Tenneco Kinetic (book pp. 38-39 -> PDF 43..48)
    extract_job(fid, allf, 'futomu_rendszerek_mechatronikaja', 43:48, 'Kofalusi_2014_Ch3_4_4_TennecoKinetic');

    % 3. Cambiaghi & Gadola (1998, SAE 983023) - Four-Post Rig Modal Damping (search in racing-chassis pp. 190..215)
    extract_search(fid, allf, 'racing-chassis', {'983023', 'four-post', 'cambiaghi', 'modal'}, 185:225, 'Cambiaghi_Gadola_1998_SAE983023_FourPost');

    % 4. Newey (2017) - Third spring / heave damper / kerb compliance
    extract_search(fid, allf, 'Adrian-Newey', {'third spring', 'heave damper', 'kerb', 'inerter', 'j-damper'}, 1:446, 'Newey_2017_ThirdSpring_Kerb');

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

function extract_search(fid, allf, pat, needles, pgs, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match), fprintf('NOT FOUND: %s\n', pat); return; end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Searching [%s] in pages %d..%d\n', tag, pgs(1), pgs(end));
    fprintf(fid, '\n=================================================================\n');
    fprintf(fid, 'SOURCE: %s (FILTERED)\n', tag);
    fprintf(fid, '=================================================================\n');
    try
        txt = extractFileText(fpath, 'Pages', pgs);
        hits = 0;
        for p = 1:numel(txt)
            s = regexprep(char(txt(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
            low = lower(s);
            matched = false;
            for k = 1:numel(needles)
                if contains(low, needles{k}), matched = true; break; end
            end
            if matched && hits < 8
                hits = hits + 1;
                fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', pgs(p), s);
            end
        end
        fprintf('  -> %d pages matched\n', hits);
    catch ME
        fprintf(fid, 'ERROR: %s\n', ME.message);
    end
end
