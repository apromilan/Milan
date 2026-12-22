% EXTRACT_V3_CH02_SOURCES  Extracts exact pages for Volume III Chapter 2
% from Könyvek Decoupled/ using MATLAB R2026a extractFileText.

function extract_v3_ch02_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_ch02_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 1. Peixoto (2026) — 799361.pdf (PDF offset = +34)
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 3.7-3.8 (Bellcrank & MR Framework)', 87:92);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 4.3 (Heave Path Kinematics & MR Bounds)', 96:99);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 4.5.4 & 4.9.1 (Roll MR & Combined Travel)', [103:105, 118:120]);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 5.3-5.5 (MR, Rate, Decoupling Efficiency, 1-Wheel)', 131:138);

    % 2. Ventura Lecha (2025) — main.pdf (PDF offset = +2)
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 5.1.3 & 5.2.4-5.2.5 (Travel & Clearance)', 51:54);
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 6.2 (Bellcrank Kinematics & 6-MR)', 64:72);

    fclose(fid);
    fprintf('DONE! Saved Ch2 extract to %s\n', out_txt);
end

function dump_pdf_pages(fid, fpath, label, pages)
    fprintf('Extracting: %s (PDF pages %d..%d)...\n', label, pages(1), pages(end));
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
