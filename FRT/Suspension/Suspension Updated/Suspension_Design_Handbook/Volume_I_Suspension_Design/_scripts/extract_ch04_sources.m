% EXTRACT_CH04_SOURCES  Targeted literature extraction for Chapter 4 (Aerodynamics - Suspension Interaction)

function extract_ch04_sources()
    kdir = fullfile(pwd, 'Könyvek', 'Könyvek');
    if ~isfolder(kdir)
        d = dir(pwd);
        idx = find([d.isdir] & contains(lower({d.name}), 'nyvek'), 1);
        kdir = fullfile(pwd, d(idx).name, d(idx).name);
    end
    out_txt = fullfile(pwd, 'Suspension_Design_Handbook', '_research', 'ch04_extract.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    allf = dir(fullfile(kdir, '*'));
    allf = allf(~[allf.isdir]);

    % 1. Dixon (1996) - Ch. 3 Aerodynamics (book pp. 159-178 -> PDF offset ~+14)
    extract_job(fid, allf, 'tires-suspension-and-handling', [170:194], 'Dixon_1996_Ch3_Aerodynamics_Forces_CompVehicles');

    % 2. Adams (1993) - Ch. 14 Aerodynamic Downforce (book pp. 98-105 -> PDF offset ~+8)
    extract_job(fid, allf, 'Chassis Engineering', [104:114], 'Adams_1993_Ch14_Aerodynamic_Downforce');

    % 3. OptimumDynamics Documentation - Aero section (search within pp. 14-35)
    extract_job(fid, allf, 'OptimumDynamics', [22:32], 'OptimumDynamics_Aero_RideHeight');

    % 4. Suspension_Updated_Technical_Documentation.pdf (local root)
    tech_pdf = fullfile(pwd, 'Suspension_Updated_Technical_Documentation.pdf');
    if isfile(tech_pdf)
        fprintf('Extracting FRT Technical Documentation aero/heave pages...\n');
        fprintf(fid, '\n=================================================================\n');
        fprintf(fid, 'SOURCE: FRT_Technical_Documentation | FILE: Suspension_Updated_Technical_Documentation.pdf\n');
        fprintf(fid, '=================================================================\n');
        try
            txt = extractFileText(tech_pdf);
            for p = 1:numel(txt)
                s = regexprep(char(txt(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
                if contains(lower(s), 'aero') || contains(lower(s), 'squat') || contains(lower(s), 'heave') || contains(lower(s), '3.4') || contains(lower(s), '3.5')
                    fprintf(fid, '\n--- [PDF p.%d] ---\n%s\n', p, s);
                end
            end
        catch ME
            fprintf(fid, 'ERROR: %s\n', ME.message);
        end
    end

    % 5. Adrian Newey - How to Build a Car (search for pitch/rake/diffuser/ride height/ground effect insights)
    match_newey = find(contains({allf.name}, 'Adrian-Newey', 'IgnoreCase', true), 1);
    if ~isempty(match_newey)
        fpath = fullfile(allf(match_newey).folder, allf(match_newey).name);
        fprintf('Searching Adrian Newey for aero-suspension interaction passages...\n');
        fprintf(fid, '\n=================================================================\n');
        fprintf(fid, 'SOURCE: Newey_2017_How_to_Build_a_Car | KEYWORD MATCHES\n');
        fprintf(fid, '=================================================================\n');
        try
            txt = extractFileText(fpath);
            hits = 0;
            for p = 1:numel(txt)
                s = regexprep(char(txt(p)), '[\x00-\x08\x0B\x0C\x0E-\x1F]', '');
                low = lower(s);
                score = double(contains(low, 'pitch')) + double(contains(low, 'rake')) + ...
                        double(contains(low, 'ride height')) + double(contains(low, 'diffuser')) + ...
                        double(contains(low, 'porpois')) + double(contains(low, 'centre of pressure')) + ...
                        double(contains(low, 'center of pressure')) + double(contains(low, 'heave'));
                if score >= 2 && hits < 15
                    hits = hits + 1;
                    fprintf(fid, '\n--- [Newey PDF p.%d | score=%d] ---\n%s\n', p, score, s);
                end
            end
        catch ME
            fprintf(fid, 'ERROR: %s\n', ME.message);
        end
    end

    fclose(fid);
    fprintf('Saved extraction to: %s\n', out_txt);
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
