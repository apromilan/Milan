% EXTRACT_V3_BATCH1_SOURCES  Extracts deep-dive pages for Batch 1 (V3_Ch02)
% from Könyvek Decoupled/ using MATLAB R2026a extractFileText.

function extract_v3_batch1_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_batch1_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 1. Peixoto (2026) — 799361.pdf (PDF offset = +34)
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 3.7-3.8 (Bellcrank, Anti-Tension & 6-MR)', 86:92);

    % 2. Xu et al. (2025) — BPASTS_2025_73_3_4581.pdf (PDF offset = 0)
    dump_pdf_pages(fid, fullfile(src_dir, 'BPASTS_2025_73_3_4581.pdf'), 'Xu et al. (2025) Sec. 2.1-2.2 (Stepped-Shaft Decoupling Mechanism)', 2:5);

    fclose(fid);
    fprintf('DONE! Saved Batch 1 extract to %s\n', out_txt);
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
