% EXTRACT_CH02_SOURCES  Targeted literature extraction for Chapter 2 (Tire Mechanics & Data Analysis)

function extract_ch02_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch02_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    jobs = {
        'Diplomaterv',           [23:33],     'Szucs_2015_Ch2_Tire_TTC';
        'gecimeleg_v2',          [16:30],     'Lamers_2008_Ch2_TTC_Fitting_Choice';
        'tires-suspension',      [121:142],   'Dixon_1996_Ch2_12_to_2_16_Camber_Stiffness_Pressure';
        'Tyre and Vehicle',      [112:125],   'Pacejka_2006_Ch3_2_BrushModel';
        'Tyre and Vehicle',      [195:205],   'Pacejka_2006_Ch4_3_MagicFormula';
        'The_Science_of',        [35:54],     'Guiggiani_2014_Ch2_Slips_MF';
        'racing-chassis',        [15:26],     'Hallum_SAE983028_Understanding_Race_Tires';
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
