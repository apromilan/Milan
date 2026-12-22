% INDEX_DECOUPLED_LITERATURE  Phase 6A literature indexer for Könyvek Decoupled/
% Reads decoupled_meta.csv (generated via WinRT Windows.Data.Pdf), detects
% text-based vs. scanned PDFs, extracts front-matter, abstracts, and full
% Tables of Contents / section headings, and saves detailed output to
% Volume_III_Decoupled_Hydraulic/_research/decoupled_raw_extract.txt.

function index_decoupled_literature()
    root_dir = pwd;
    res_dir  = fullfile(root_dir, 'Suspension_Design_Handbook', 'Volume_III_Decoupled_Hydraulic', '_research');
    meta_csv = fullfile(res_dir, 'decoupled_meta.csv');
    out_txt  = fullfile(res_dir, 'decoupled_raw_extract.txt');

    if ~isfile(meta_csv)
        error('Metadata CSV not found: %s', meta_csv);
    end

    T = readtable(meta_csv, 'TextType', 'string', 'Delimiter', ',');
    nF = height(T);

    fid = fopen(out_txt, 'w', 'n', 'UTF-8');
    fprintf(fid, '=== KÖNYVEK DECOUPLED — RAW EXTRACTION (%d files) ===\n\n', nF);

    for k = 1:nF
        fname = char(T.FileName(k));
        fpath = char(T.FullPath(k));
        mb    = T.SizeMB(k);
        pages = T.Pages(k);

        fprintf('[%d/%d] Processing %s (%d pages, %.3f MB)...\n', k, nF, fname, pages, mb);
        fprintf(fid, '====================================================================\n');
        fprintf(fid, 'FILE #%d | %s | Pages: %d | Size: %.3f MB\n', k, fname, pages, mb);
        fprintf(fid, '====================================================================\n');

        % Test text extraction on first min(25, pages) pages + sample middle pages
        max_front = min(25, max(1, pages));
        is_text = false;
        total_chars = 0;
        front_pages = strings(0);

        try
            front_pages = extractFileText(fpath, 'Pages', 1:max_front);
            for p = 1:numel(front_pages)
                total_chars = total_chars + strlength(strtrim(front_pages(p)));
            end
            if total_chars > 200
                is_text = true;
            elseif pages > max_front
                mid_p = round(pages / 2);
                mid_txt = extractFileText(fpath, 'Pages', mid_p:min(pages, mid_p+2));
                if sum(strlength(strtrim(mid_txt))) > 200
                    is_text = true;
                end
            end
        catch ME
            fprintf(fid, 'ERROR extracting text: %s\n\n', ME.message);
            continue;
        end

        if is_text
            fprintf(fid, 'TYPE: TEXT-BASED PDF (front-matter chars: %d)\n\n', total_chars);
        else
            fprintf(fid, 'TYPE: SCANNED / IMAGE-ONLY PDF (chars: %d) -> OCR / WinRT render needed\n\n', total_chars);
            continue;
        end

        % Dump first 15 pages (cleaned) for title, authors, year, abstract, TOC
        dump_p = min(15, numel(front_pages));
        for p = 1:dump_p
            s = clean_page_text(front_pages(p));
            if strlength(s) > 0
                fprintf(fid, '--- Page %d ---\n%s\n\n', p, char(s));
            end
        end

        % Also scan for TOC or Contents in pages 16..max_front if not yet seen
        if numel(front_pages) > dump_p
            for p = (dump_p+1):numel(front_pages)
                s = clean_page_text(front_pages(p));
                low = lower(s);
                if contains(low, 'contents') || contains(low, 'chapter') || contains(low, 'indice') || contains(low, 'abstract') || contains(low, 'summary')
                    fprintf(fid, '--- Page %d (TOC/Heading match) ---\n%s\n\n', p, char(s));
                end
            end
        end

        % For shorter papers (<= 25 pages), we already have almost everything;
        % for longer theses/books (> 25 pages), scan section headings across all pages
        if pages > 25
            fprintf(fid, '--- FULL DOCUMENT CHAPTER/SECTION HEADING SCAN (Pages 1..%d) ---\n', pages);
            try
                all_pgs = extractFileText(fpath);
                for p = 1:numel(all_pgs)
                    lines = splitlines(all_pgs(p));
                    for li = 1:min(12, numel(lines))
                        ln = strtrim(lines(li));
                        if strlength(ln) >= 4 && strlength(ln) <= 110
                            if ~isempty(regexp(char(ln), '^(Chapter|CHAPTER|Capitolo|CAPITOLO|\d+\.\s+[A-Z]|\d+\.\d+\s+[A-Z]|Appendix|APPENDIX|Bibliography|References)', 'once'))
                                fprintf(fid, '  [p.%3d] %s\n', p, char(ln));
                            end
                        end
                    end
                end
            catch ME
                fprintf(fid, 'Heading scan error: %s\n', ME.message);
            end
            fprintf(fid, '\n');
        end
    end

    fclose(fid);
    fprintf('DONE! Raw extraction saved to %s\n', out_txt);
end

function out = clean_page_text(txt)
    s = replace(string(txt), sprintf('\r\n'), newline);
    s = replace(s, sprintf('\r'), newline);
    lines = splitlines(s);
    keep = strings(0);
    for i = 1:numel(lines)
        ln = strtrim(lines(i));
        if strlength(ln) > 0
            keep(end+1) = ln; %#ok<AGROW>
        end
    end
    out = strjoin(keep, newline);
end
