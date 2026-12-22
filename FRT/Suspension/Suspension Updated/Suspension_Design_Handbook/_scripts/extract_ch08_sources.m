% EXTRACT_CH08_SOURCES  Targeted literature extraction for Chapter 8 (Damping & Vibration Engineering)

function extract_ch08_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch08_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Rajamani (2006) - Ch. 11 Quarter-Car Suspension Model (search/extract Ch 11 intro ~pp. 325-338)
    extract_job(fid, allf, 'Vehicle Dynamics and', [325:338], 'Rajamani_2006_Ch11_QuarterCar_Suspension');

    % 2. Dixon (1996) - Ch. 4.12 Damper Characteristics (book pp. 215-219 -> PDF 229..234)
    extract_job(fid, allf, 'tires-suspension-and-handling', [229:234], 'Dixon_1996_Ch4_12_DamperCharacteristics');

    % 3. Cambiaghi & Gadola (1998, SAE 983023) - Four-Post Rig (book pp. 185-196 -> PDF ~198..207)
    extract_job(fid, allf, 'racing-chassis', [197:207], 'Cambiaghi_Gadola_SAE983023_FourPostRig');

    % 4. Adams (1993) - Ch. 5 Shock Absorbers (book pp. 33-36 -> PDF ~40..44)
    extract_job(fid, allf, 'Chassis Engineering', [40:44], 'Adams_1993_Ch5_ShockAbsorbers');

    fclose(fid);
    fprintf('Saved Ch08 extraction to: %s\n', out_txt);
end

function extract_job(fid, allf, pat, pgs, tag)
    match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
    if isempty(match)
        fprintf('NOT FOUND: %s\n', pat);
        return;
    end
    fpath = fullfile(allf(match).folder, allf(match).name);
    fprintf('Extracting [%s] pages %d..%d from %s\n', tag, pgs(1), pgs(end), allf(match).name);
    fprintf(fid, '\n=================================================================\n');
    fprintf(fid, 'SOURCE: %s | FILE: %s | PDF PAGES: %d..%d\n', tag, allf(match).name, pgs(1), pgs(end));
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
