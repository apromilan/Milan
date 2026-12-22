% EXTRACT_CH09_SOURCES  Targeted literature extraction for Chapter 9 (Suspension Kinematics & Linkage Design)

function extract_ch09_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch09_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Mitchell (2006, SAE 2006-01-3617) - Force-Based vs. Improved Kinematic RC
    extract_job(fid, allf, '2006-01-3617', 1:11, 'Mitchell_2006_SAE_FBRC_KRC');

    % 2. Mitchell (2007) - Roll Center Myths and Reality
    extract_job(fid, allf, 'Vehicle_Dynamics2007', 1:6, 'Mitchell_2007_RC_Myths_Reality');

    % 3. George & Ray (2018, Chalmers MSc) - Spatial Multi-link & Screw Axis Offset
    extract_job(fid, allf, 'Ezt_majd_a_programhoz', [1:3, 10:15, 25:48], 'George_Ray_2018_Chalmers_Spatial_RC');

    % 4. Rensen (2019, TU/e MSc) - 4WD FS Multilink vs DAA
    extract_job(fid, allf, 'gecimeleg.pdf', [10:25, 45:65, 78:90], 'Rensen_2019_TUE_Multilink_FS');

    % 5. Lamers (2008, TU/e MSc) - Multilink racing suspension
    extract_job(fid, allf, 'gecimeleg_v2.pdf', [5:8, 42:66], 'Lamers_2008_TUE_Multilink_FS');

    % 6. Veneri & Massaro (2020, VSD) - Effect of Ackermann steering on performance
    extract_job(fid, allf, 'Effect of ackermann', [1:18], 'Veneri_Massaro_2020_Ackermann');

    % 7. Simionescu & Beale (2002, MMT) - Five-link suspension synthesis & analysis
    extract_job(fid, allf, 'MMT-5link-2002', [1:8], 'Simionescu_Beale_2002_5Link');

    % 8. Lee & Ahn (1993, SAE) - Imaginary Kingpin Axis in Multi-link
    extract_job(fid, allf, 'multink_analyzer_method', [1:8], 'Lee_Ahn_1993_Imaginary_Kingpin');

    % 9. Heo, Lee & Lee (2009, IMechE) - Kingpin axis using screw axis theory
    extract_job(fid, allf, 'mutlilink_kingpin_params', [1:8], 'Heo_Lee_Lee_2009_Kingpin_Screw');

    % 10. Rouelle (2015, FS Symposium Gyor) - Kinematics Modeling Step by Step
    extract_job(fid, allf, 'ilide.info-claude-fss', [7:55], 'Rouelle_2015_FS_Kinematics_Methodology');

    % 11. Szucs (2015, BME Diplomaterv) - Ch. 7 Futomukinematika
    extract_job(fid, allf, 'Diplomaterv_Sz', [78:115], 'Szucs_2015_BME_Ch7_Kinematics');

    fclose(fid);
    fprintf('Saved Ch09 extraction to: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match)
        fprintf('NOT FOUND: %s\n', pat);
        return;
    end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Extracting [%s] %d pages from %s\n', tag, numel(pgs), allf(match).name);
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
