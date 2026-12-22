% EXTRACT_V3_CH04_SOURCES  Extracts exact pages for Volume III Chapter 4
% from Könyvek Decoupled/tesi.pdf (Carlomagno 2020) using MATLAB R2026a.

function extract_v3_ch04_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_ch04_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % Carlomagno (2020) — tesi.pdf (PDF page = thesis page)
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 1.3.2 (Hydraulic System Modelling in Literature)', 28:34);
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 2 (Suspension Modelling & Simscape Circuit)', 39:50);
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 4.4 (Right Bump & Peak Pressures)', 105:113);

    fclose(fid);
    fprintf('DONE! Saved Ch4 extract to %s\n', out_txt);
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
