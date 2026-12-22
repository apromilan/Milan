% EXTRACT_V3_CH05_SOURCES  Extracts exact pages for Volume III Chapter 5
% from Könyvek Decoupled/ using MATLAB R2026a extractFileText.

function extract_v3_ch05_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_ch05_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 1. Ventura Lecha (2025) — main.pdf (PDF offset = +2)
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 8 (Transient Vehicle Dynamics & DSSV Valves)', 83:97);

    % 2. Carlomagno (2020) — tesi.pdf (PDF offset = 0)
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 3.3.2 & Ch. 4.3 (Roll Damper & ~10 Hz Sine Road Resonance)', [60:62, 95:104]);
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) App. A.3 (Interconnected Damping Matrix)', 131:136);

    fclose(fid);
    fprintf('DONE! Saved Ch5 extract to %s\n', out_txt);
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
