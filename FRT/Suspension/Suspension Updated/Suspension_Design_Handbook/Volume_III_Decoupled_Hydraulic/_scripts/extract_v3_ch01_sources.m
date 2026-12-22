% EXTRACT_V3_CH01_SOURCES  Extracts exact pages for Volume III Chapter 1
% from Könyvek Decoupled/ using MATLAB R2026a extractFileText.

function extract_v3_ch01_sources()
    root_dir = pwd;
    src_dir  = fullfile(root_dir, 'Könyvek Decoupled');
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    out_txt  = fullfile(res_dir, 'v3_ch01_extract.txt');

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % 1. Peixoto (2026) — 799361.pdf
    % Front matter is ~22 pages (roman i..xxii), so check offset: Ch2.4 starts ~p.24+22=46
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 2.4-2.7 (Modes, Decoupled FS, Rules)', 45:60);
    dump_pdf_pages(fid, fullfile(src_dir, '799361.pdf'), 'Peixoto (2026) Ch. 4.10 (The Case for Decoupled Architecture)', 107:115);

    % 2. Ventura Lecha (2025) — main.pdf
    % Abstract=p.1, Ch3 starts on report p.31 -> PDF p.31+1=32
    dump_pdf_pages(fid, fullfile(src_dir, 'main.pdf'), 'Ventura Lecha (2025) Ch. 3 (Heave-Roll Decoupled Overview)', 31:43);

    % 3. Carlomagno (2020) — tesi.pdf
    % Ch1 starts on p.9 (PDF p.9), App A.2 starts on p.128
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 1.1-1.2 & 1.3.1 (Modes, Ortiz, Taxonomy, Ideal Matrix)', 9:28);
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) Ch. 3.2.1 (Reference Vehicle Data)', 53:56);
    dump_pdf_pages(fid, fullfile(src_dir, 'tesi.pdf'), 'Carlomagno (2020) App. A.2 (Stiffness Matrix)', 128:131);

    fclose(fid);
    fprintf('DONE! Saved Ch1 extract to %s\n', out_txt);
end

function dump_pdf_pages(fid, fpath, label, pages)
    fprintf('Extracting: %s (PDF pages %d..%d)...\n', label, pages(1), pages(end));
    fprintf(fid, '\n====================================================================\n');
    fprintf(fid, 'SOURCE: %s | PDF Pages: %d..%d\n', label, pages(1), pages(end));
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
