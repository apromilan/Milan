% EXTRACT_CH01_SOURCES  Targeted literature extraction for Chapter 1
% Extracts exact pages from mapped books in Könyvek/ into _research/ch01_extract.txt

function extract_ch01_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch01_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    jobs = {
        'Diplomaterv_Sz',        [34:61],   'Szucs_Diplomaterv_Ch3_Ch4_Wheelbase_Track_CG_Inertia';
        'claude-fss-1-w',        [1:10],    'Rouelle_2015_FS_Kinematics_Slides1_10';
        'tires-suspension',      [32:48],   'Dixon_1996_Ch1_6_1_7_Inertia_DynamicIndex';
        'Chassis Engineering',   [12:24],   'Adams_1993_Ch2_WeightDist';
        'Szücsi - Jármű',        [1:35],    'Szucs_2024_FS_VD_Intro_Sensitivity';
    };

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    for j = 1:size(jobs, 1)
        pat = jobs{j, 1};
        pgs = jobs{j, 2};
        tag = jobs{j, 3};
        match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
        if isempty(match)
            % Try ASCII fallback for Szücsi
            if contains(pat, 'Szücsi')
                match = find(contains(lower({allf.name}), 'formulastudent'), 1);
            elseif contains(pat, 'Diplomaterv')
                match = find(contains(lower({allf.name}), 'diplomaterv'), 1);
            end
        end
        if isempty(match)
            fprintf('NOT FOUND: %s\n', pat);
            continue;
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

    fclose(fid);
    fprintf('Saved extraction to: %s\n', out_txt);
end
