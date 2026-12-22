% EXTRACT_V3_CH08_SOURCES  Extracts exact pages for Volume III Chapter 8
% from Könyvek Decoupled/ using MATLAB R2026a extractFileText.

function extract_v3_ch08_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_ch08_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 1. Peixoto (2026) — 799361.pdf (PDF offset = +34)
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 4.9 (Combined Travel & Verification)', 117:120);

    % 2. Ventura Lecha (2025) — main.pdf (PDF offset = +2)
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 5.1-5.2 (Steady-State Heave/Pitch/Roll Sizing & Travel)', 48:54);

    % 3. Carlomagno (2020) — tesi.pdf (PDF offset = 0)
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 2.1-2.2 & Ch. 3.3.1 (HIS Layout, Cylinders, Accumulators, Roll Spring)', [39:50, 58:61]);

    fclose(fid);
    fprintf('DONE! Saved Ch8 extract to %s\n', out_txt);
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
