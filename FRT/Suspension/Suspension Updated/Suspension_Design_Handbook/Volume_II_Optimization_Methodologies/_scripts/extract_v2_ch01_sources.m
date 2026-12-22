% EXTRACT_V2_CH01_SOURCES  Clean-room literature extraction for Volume II Chapter 1
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch01_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch01_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Guiggiani (2014) - Ch. 8.3 Shock Absorber Tuning: Comfort vs Road Holding Optimization (book pp. 247-251 -> PDF 256-260)
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', [255:260], 'Guiggiani_2014_Ch8_3_Comfort_vs_RoadHolding');

    % 2. Rajamani (2006) - Ch. 10.6-10.8 Passive Trade-offs & Ch. 11.2.3 Invariant Points (PDF 326-338, 356-361)
    extract_job(fid, allf, 'Vehicle Dynamics and Control', [328:338, 356:361], 'Rajamani_2006_Ch10_11_Tradeoffs_InvariantPoints');

    % 3. Cambiaghi & Gadola (1998, SAE 983023) - Four-Post Rig, CPLV, Road/Kerb Excitation (PDF 197-206)
    extract_job(fid, allf, 'racing-chassis', [197:206], 'Cambiaghi_Gadola_1998_SAE983023_CPLV_FourPost');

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
