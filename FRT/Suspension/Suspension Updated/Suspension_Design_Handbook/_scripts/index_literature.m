% INDEX_LITERATURE  Phase 0 automated literature indexer for Könyvek/
% Reads exact file list & page counts (or discovers files recursively under Könyvek/),
% extracts Table of Contents / front-matter headings / abstracts for all 33 sources,
% and saves a clean summary to Suspension_Design_Handbook/_research/literature_index.md.

function index_literature(meta_csv)
    root_dir = pwd;
    out_md = fullfile(root_dir, 'Suspension_Design_Handbook', '_research', 'literature_index.md');

    if nargin >= 1 && isfile(meta_csv)
        T = readtable(meta_csv, 'TextType', 'string', 'Delimiter', ',');
        nF = height(T);
    else
        error('Provide konyvek_meta.csv path.');
    end

    fid = fopen(out_md, 'w', 'n', 'UTF-8');
    fprintf(fid, '# Irodalmi Index (`Könyvek/`)\n\n');
    fprintf(fid, '> Automatikusan generálva a Phase 0 indexelő szkripttel (`Suspension_Design_Handbook/_scripts/index_literature.m`).\n');
    fprintf(fid, '> Összesen **%d** forrásfájl.\n\n', nF);

    fprintf(fid, '## Gyors áttekintő táblázat\n\n');
    fprintf(fid, '| # | Fájlnév | Formátum | Méret [MB] | Oldalszám |\n');
    fprintf(fid, '|---|---|---|---:|---:|\n');

    tocs = cell(nF, 1);
    for k = 1:nF
        fname = char(T.FileName(k));
        fpath = char(T.FullPath(k));
        ext   = char(T.Ext(k));
        mb    = T.SizeMB(k);
        pages = T.Pages(k);
        if pages > 0, pg_str = sprintf('%d', pages); else, pg_str = '?'; end
        fprintf(fid, '| %d | `%s` | `%s` | %.2f | %s |\n', k, fname, ext, mb, pg_str);

        % Extract first min(20, pages) pages for Title + TOC + Abstract
        read_path = fpath;
        tmp_copy = '';
        if ~endsWith(lower(fname), '.pdf') && contains(lower(fname), '.pdf')
            tmp_copy = fullfile(tempdir, sprintf('tmp_book_%d.pdf', k));
            copyfile(fpath, tmp_copy);
            read_path = tmp_copy;
        end

        toc_txt = '';
        try
            max_p = 20;
            if pages > 0, max_p = min(20, pages); end
            pgs = extractFileText(read_path, 'Pages', 1:max_p);
            toc_txt = extract_toc_snippet(pgs);
        catch ME
            try
                pgs = extractFileText(read_path);
                toc_txt = extract_toc_snippet(pgs);
            catch ME2
                toc_txt = sprintf('_Nem olvasható szövegréteg: %s_', ME2.message);
            end
        end

        if ~isempty(tmp_copy) && isfile(tmp_copy)
            delete(tmp_copy);
        end

        tocs{k} = toc_txt;
        fprintf('[%2d/%2d] %s (%s pages)\n', k, nF, fname, pg_str);
    end

    fprintf(fid, '\n---\n\n## Részletes Tartalomjegyzékek és Kivonatok\n\n');
    for k = 1:nF
        fname = char(T.FileName(k));
        mb    = T.SizeMB(k);
        pages = T.Pages(k);
        if pages > 0, pg_str = sprintf('%d', pages); else, pg_str = '?'; end
        fprintf(fid, '### %d. `%s` (%s oldal, %.2f MB)\n\n', k, fname, pg_str, mb);
        fprintf(fid, '%s\n\n', tocs{k});
    end

    fclose(fid);
    fprintf('DONE! Saved to %s\n', out_md);
end

function out = extract_toc_snippet(txt)
    if isstring(txt)
        s = char(strjoin(txt, newline));
    else
        s = char(txt);
    end
    s = strrep(s, sprintf('\r\n'), newline);
    s = strrep(s, sprintf('\r'), newline);
    lines = splitlines(s);
    clean = {};
    for i = 1:numel(lines)
        ln = strtrim(lines{i});
        if ~isempty(ln)
            clean{end+1} = ln; %#ok<AGROW>
        end
    end
    if isempty(clean)
        out = '_Nincs kinyerhető szövegréteg (szkennelt PDF / OCR szükséges)._';
        return;
    end

    toc_idx = 0;
    for i = 1:numel(clean)
        low = lower(clean{i});
        if any(strcmp(low, {'contents', 'table of contents', 'brief contents', 'tartalom', 'tartalomjegyzék', 'tartalomjegyzek'})) || ...
           startsWith(low, 'table of contents') || startsWith(low, 'tartalomjegyz') || ...
           startsWith(low, 'abstract') || startsWith(low, 'összefoglaló')
            toc_idx = i;
            break;
        end
    end

    hdr_end = min(12, numel(clean));
    hdr_lines = clean(1:hdr_end);
    if toc_idx > hdr_end
        toc_end = min(numel(clean), toc_idx + 70);
        body_lines = clean(toc_idx:toc_end);
        sel = [hdr_lines, {'---'}, body_lines];
    else
        sel = clean(1:min(75, numel(clean)));
    end

    out = ['```text' newline strjoin(sel, newline) newline '```'];
end
