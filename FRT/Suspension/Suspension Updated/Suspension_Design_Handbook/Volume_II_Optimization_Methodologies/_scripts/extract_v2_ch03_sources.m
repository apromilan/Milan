% EXTRACT_V2_CH03_SOURCES  Clean-room literature extraction for Volume II Chapter 3
% Strictly mines ONLY Könyvek/Könyvek/.

function extract_v2_ch03_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'v2_ch03_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Rensen (2019) - Packaging, DAA vs Multilink freedom & Compliance/Free-play model (PDF 20-32)
    extract_job(fid, allf, 'gecimeleg.pdf', [20:28, 42:46], 'Rensen_2019_Ch3_Ch4_Packaging_Compliance');

    % 2. Kadar, Varga & Kofalusi (2014) - 5.3.6 Multilink (duplacsuklos & tobblengorudas) (book pp. 154-162 -> PDF ~172-180)
    extract_job(fid, allf, 'kozuti_jarmurendszerek_szerkezettana', [172:180], 'Kadar_2014_Ch5_3_6_Multilink_Variants');

    % 3. Heo, Lee & Lee (2009) - Kingpin axis surface & screw axis in 4-link/5-link (PDF 4-9)
    extract_job(fid, allf, 'mutlilink_kingpin_params', [4:9], 'Heo_2009_Kingpin_ScrewAxis_Surface');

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
