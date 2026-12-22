% EXTRACT_CH03_SOURCES  Targeted literature extraction for Chapter 3 (Coupled Vehicle Dynamics & Load Transfer)

function extract_ch03_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch03_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    jobs = {
        'The_Science_of',       [75:92],    'Guiggiani_2014_Ch3_7_3_8_LoadTransfer_NoRollCenter';
        'racing-chassis',       [117:127],  'Deakin_SAE2000_01_3554_ChassisStiffness_Handling';
        'Vehicle_Dynamics2007', [1:6],      'Mitchell_2007_RC_Myths_Reality';
        '393_012128',           [1:11],     'Szucs_2018_IOP_MMM_Diagram';
        'Vehicle Dynamics and', [48:62],    'Rajamani_Ch2_BicycleModel';
    };

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    for j = 1:size(jobs, 1)
        pat = jobs{j, 1};
        pgs = jobs{j, 2};
        tag = jobs{j, 3};
        match = find(contains({allf.name}, pat, 'IgnoreCase', true), 1);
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
