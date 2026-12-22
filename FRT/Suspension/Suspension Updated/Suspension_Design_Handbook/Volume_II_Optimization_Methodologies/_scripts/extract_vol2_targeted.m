% EXTRACT_VOL2_TARGETED  Targeted extraction of Guiggiani Ch.8 (Road Holding & Interconnected),
% Lamers Ch.5.10 & App.B (Optimization & DAA comparison), and Rensen Ch.5-6 (Compliance & DAA vs ML).

function extract_vol2_targeted()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    outDir = fullfile(pwd, 'Suspension_Design_Handbook', 'Volume_II_Optimization_Methodologies', '_research');
    out_txt = fullfile(outDir, 'vol2_lit_targeted.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Guiggiani (2014) - Ch. 8.3-8.8: Shock Absorber Tuning, Road Profiles, Stiffness Tuning, Interconnected (book pp. 247-269 -> PDF +14 = 261..283)
    extract_job(fid, allf, 'The_Science_of_Vehicle_Dynamics', [261:282], 'Guiggiani_2014_Ch8_ShockTuning_RoadHolding_Interconnected');

    % 2. Lamers (2008) - Ch. 5.10 Double Wishbone comparison (book p. 76-80 -> PDF ~84-88) & App. B Optimization Algorithm (book pp. 87-90 -> PDF ~95-98)
    extract_job(fid, allf, 'gecimeleg_v2.pdf', [84:88, 95:98], 'Lamers_2008_DAA_Comparison_And_OptAlgorithm');

    % 3. Rensen (2019) - Conclusions & Compliance/Free-play comparison (last 15 pages before references, PDF ~70-85)
    extract_job(fid, allf, 'gecimeleg.pdf', [68:82], 'Rensen_2019_Compliance_FreePlay_Comparison');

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
