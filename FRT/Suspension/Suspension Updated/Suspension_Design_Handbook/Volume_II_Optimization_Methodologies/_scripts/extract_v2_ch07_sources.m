% EXTRACT_V2_CH07_SOURCES  Clean-room literature extraction for Volume II Chapter 7
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch07_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch07_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Mitchell (2006, SAE 2006-01-3617) - Force-Based vs Kinematic RC (all 11 pp)
    extract_job(fid, allf, '2006-01-3617', 1:11, 'Mitchell_2006_SAE2006_01_3617_FBRC');

    % 2. Mitchell (2007) - Roll Center Myths and Reality (all 6 pp)
    extract_job(fid, allf, 'Vehicle_Dynamics2007', 1:6, 'Mitchell_2007_RC_Myths_Reality');

    % 3. Guiggiani (2014) - Ch. 3.8.8-3.8.10 (No-roll centers & jacking, book pp. 75-79 -> PDF ~85-90)
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', 84:90, 'Guiggiani_2014_Ch3_8_NoRollCenters_Jacking');

    % 4. Lamers (2008) - Ch. 5.5 & 6.1 (Zero Jacking via IC Migration) -> search for 'jacking' or 'roll center'
    extract_search(fid, allf, 'gecimeleg_v2', {'jacking', '5.5', '6.1'}, 55:85, 'Lamers_2008_ZeroJacking_ICMigration');

    % 5. George & Ray (2018) - Spatial Multi-link Screw Axis Offset -> search for 'roll center' / 'screw axis offset'
    extract_search(fid, allf, 'Ezt_majd', {'screw axis offset', 'roll center'}, 25:65, 'George_Ray_2018_ScrewAxisOffset');

    % 6. Rouelle (2015) - Step 5 (Front view VSAL, IC height, roll center height -> around slides 25-38)
    extract_job(fid, allf, 'claude-fss-1-w', 24:36, 'Rouelle_2015_Step5_FVIC_RC');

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
            if matched && hits < 10
                hits = hits + 1;
                fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', pgs(p), s);
            end
        end
        fprintf('  -> %d pages matched\n', hits);
    catch ME
        fprintf(fid, 'ERROR: %s\n', ME.message);
    end
end
