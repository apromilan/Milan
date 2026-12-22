% EXTRACT_V2_CH08_SOURCES  Clean-room literature extraction for Volume II Chapter 8
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch08_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch08_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Guiggiani (2014) - Ch. 8.8 Interconnected Suspensions (PDF 275..282)
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', 275:282, 'Guiggiani_2014_Ch8_8_Interconnected');

    % 2. Deakin et al. (1998, SAE 983020) - Single Seater Racing Car Suspension (PDF 125..131)
    extract_job(fid, allf, 'racing-chassis', 125:131, 'Deakin_1998_SAE983020_SingleSeater');

    % 3. Haubenreich & Law (2000, SAE 2000-01-3569) - Suspension Tuning on Cornering (PDF 145..156)
    extract_job(fid, allf, 'racing-chassis', 145:156, 'Haubenreich_Law_2000_SAE2000_01_3569');

    % 4. Adams (1993) - Ch. 3 Roll Angle & Roll Force Distribution (PDF 19..24)
    extract_job(fid, allf, 'Chassis Engineering', 19:24, 'Adams_1993_Ch3_RollForceDist');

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
