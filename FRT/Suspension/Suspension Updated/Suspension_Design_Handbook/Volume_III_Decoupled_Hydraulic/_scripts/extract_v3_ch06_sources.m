% EXTRACT_V3_CH06_SOURCES  Extracts exact pages for Volume III Chapter 6
% from Könyvek Decoupled/ (and targeted searches in Könyvek/) using MATLAB R2026a.

function extract_v3_ch06_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_ch06_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 1. Peixoto (2026) — 799361.pdf (PDF offset = +34)
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 4.1-4.5 (Aero Platform, Clearance Budget, Roll Aeromap)', 93:107);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 6.5 & 7.1 (Bellcrank Mfg, Packaging, Sightlines, Mass)', [166:176]);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 8.1-8.4 (Comparative Analysis, Mass & FS Realities)', 185:194);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) App. B (Aerodynamic Maps & Skidpad Roll Plateau)', 205:209);

    % 2. Ventura Lecha (2025) — main.pdf (PDF offset = +2)
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 2.3 (Cross Load Transfer - CLT & Aero Balance)', 23:30);
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 3.3 & 4.1 (Decoupled Drawbacks & CAT17x Packaging)', 40:47);
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 7.2 (Springs, Preload, Helper Springs, Bellcrank TopOpt)', 78:82);

    % 3. Carlomagno (2020) — tesi.pdf (PDF offset = 0)
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 1.1 & 1.2.3 (Warp Mode, AMZ FS, HIS Operational Realities)', [9:13, 19:22]);
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 4.4-4.5 & Ch. 5 (Right Bump/Kerb, Understeer Shift, Lap Time, Conclusions)', 104:123);

    fclose(fid);
    fprintf('DONE! Saved Ch6 extract to %s\n', out_txt);
end

function dump_pdf_pages(fid, fpath, label, pages)
    fprintf('Extracting: %s (PDF pages %s)...\n', label, mat2str(pages));
    fprintf(fid, '\n====================================================================\n');
    fprintf(fid, 'SOURCE: %s | PDF Pages: %s\n', label, mat2str(pages));
    fprintf(fid, '====================================================================\n');
    try
        txt = extractFileText(fpath, 'Pages', pages);
        for i = 1:numel(txt)
            s = regexprep(char(txt(i)), '[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]', '');
            fprintf(fid, '\n--- PDF p.%d ---\n%s\n', pages(i), strtrim(s));
        end
    catch ME
        fprintf(fid, 'ERROR: %s\n', ME.message);
    end
end
