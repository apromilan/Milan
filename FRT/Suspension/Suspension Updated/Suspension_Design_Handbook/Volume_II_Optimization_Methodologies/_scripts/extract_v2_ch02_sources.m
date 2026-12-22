% EXTRACT_V2_CH02_SOURCES  Clean-room literature extraction for Volume II Chapter 2
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch02_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch02_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Szucs (2015) - Ch. 3 Lap-Time Sensitivity (book pp. 21-26 -> PDF ~35-41) & Ch. 5 MMM (book pp. 57-60 -> PDF ~71-74)
    extract_job(fid, allf, 'Diplomaterv_Sz', [35:41, 71:74], 'Szucs_2015_Ch3_LTS_Sensitivity_Ch5_MMM');

    % 2. Guiggiani (2014) - Ch. 6.10 & Ch. 7.6 MAP (Map of Achievable Performance) (book pp. 159-162, 225-228 -> PDF +14 = 173-176, 239-242)
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', [173:176, 239:242], 'Guiggiani_2014_MAP_Envelope');

    % 3. Lamers (2008) - App. B Optimization Algorithm start (PDF 91-95)
    extract_job(fid, allf, 'gecimeleg_v2.pdf', [91:94], 'Lamers_2008_AppB_PatternSearch');

    % 4. Crahan (1994, SAE 942505) - Steady-state VD & Kinematics Modeling Methodology (PDF 181-185)
    extract_job(fid, allf, 'racing-chassis', [181:185], 'Crahan_1994_SAE942505_Methodology');

    fclose(fid);
    fprintf('DONE: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(strcmpi({allf.name}, pat), 1);
    if isempty(match)
        match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    end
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
