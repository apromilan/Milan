function result = ihb_export(plotPanel, spec, paramDefs, pLive, overlays, fmt)
%IHB_EXPORT  Exports the clean left plot panel at 300 DPI + full UTF-8 .txt parameter sidecar.
%   result = ihb_export(plotPanel, spec, paramDefs, pLive, overlays, fmt)
%   fmt: 'PNG' or 'JPG' (case-insensitive).

    if nargin < 6 || isempty(fmt)
        fmt = 'PNG';
    end
    fmtUpper = upper(strtrim(char(fmt)));
    if strcmp(fmtUpper, 'JPG') || strcmp(fmtUpper, 'JPEG')
        ext = '.jpg';
    else
        fmtUpper = 'PNG';
        ext = '.png';
    end

    exportDir = spec.exportDir;
    if ~isfolder(exportDir)
        mkdir(exportDir);
    end

    % Build parameter-tracked Windows-safe base filename (<140 chars total with path-safe basename)
    baseName = build_base_filename(spec, paramDefs, pLive, numel(overlays));

    % Avoid overwriting existing files by appending _01, _02, ...
    finalBase = baseName;
    imgPath   = fullfile(exportDir, [finalBase ext]);
    txtPath   = fullfile(exportDir, [finalBase '.txt']);
    suffixIdx = 1;
    while isfile(imgPath) || isfile(txtPath)
        finalBase = sprintf('%s_%02d', baseName, suffixIdx);
        imgPath   = fullfile(exportDir, [finalBase ext]);
        txtPath   = fullfile(exportDir, [finalBase '.txt']);
        suffixIdx = suffixIdx + 1;
        if suffixIdx > 999
            break;
        end
    end

    % Export ONLY the left plot panel at 300 DPI
    drawnow;
    exportgraphics(plotPanel, imgPath, 'Resolution', 300, 'BackgroundColor', 'white');

    % Write matching UTF-8 sidecar parameter log (.txt)
    write_sidecar_log(txtPath, imgPath, spec, paramDefs, pLive, overlays, fmtUpper);

    result = struct();
    result.imgPath  = imgPath;
    result.txtPath  = txtPath;
    result.baseName = [finalBase ext];
    result.txtName  = [finalBase '.txt'];
    result.format   = fmtUpper;
end

function baseName = build_base_filename(spec, paramDefs, pLive, nOverlays)
    prefix = sanitize_token(spec.filePrefix);

    % Select primary parameters (marked isKey == true, up to 5; fallback first 4)
    keyIdx = find(arrayfun(@(d) isfield(d, 'isKey') && logical(d.isKey), paramDefs));
    if isempty(keyIdx)
        keyIdx = 1:min(4, numel(paramDefs));
    else
        keyIdx = keyIdx(1:min(5, numel(keyIdx)));
    end

    tokens = {prefix};
    for i = 1:numel(keyIdx)
        d = paramDefs(keyIdx(i));
        tagKey = d.name;
        if isfield(d, 'shortTag') && ~isempty(d.shortTag)
            tagKey = d.shortTag;
        end
        val = pLive.(d.name);
        valStr = format_compact_val(val);
        tokens{end+1} = sanitize_token([tagKey valStr]); %#ok<AGROW>
    end

    if nOverlays > 0
        tokens{end+1} = sprintf('%doverlay', nOverlays);
    end

    baseName = strjoin(tokens, '_');
    % Enforce < 130 char basename (leaves room for _01.png -> well below 140 chars)
    if strlength(string(baseName)) > 128
        baseName = baseName(1:128);
        baseName = regexprep(baseName, '_+$', '');
    end
end

function s = format_compact_val(val)
    if abs(val) >= 10000
        s = sprintf('%.0fk', val / 1000);
    elseif abs(val) >= 100
        s = sprintf('%.0f', val);
    elseif abs(val) >= 10
        if abs(val - round(val)) < 1e-6
            s = sprintf('%.0f', val);
        else
            s = sprintf('%.1f', val);
        end
    else
        if abs(val - round(val)) < 1e-6
            s = sprintf('%.0f', val);
        else
            s = sprintf('%.2f', val);
        end
    end
    s = strrep(s, '.', 'p');
    s = strrep(s, '-', 'm');
end

function tok = sanitize_token(raw)
    tok = char(raw);
    % Transliterate Hungarian accented characters to clean ASCII for Windows-safe filenames
    src = {'á','é','í','ó','ö','ő','ú','ü','ű','Á','É','Í','Ó','Ö','Ő','Ú','Ü','Ű'};
    dst = {'a','e','i','o','o','o','u','u','u','A','E','I','O','O','O','U','U','U'};
    for k = 1:numel(src)
        tok = strrep(tok, src{k}, dst{k});
    end
    tok = regexprep(tok, '[^A-Za-z0-9_\-]', '');
    tok = regexprep(tok, '_+', '_');
    tok = regexprep(tok, '^_+|_+$', '');
end

function write_sidecar_log(txtPath, imgPath, spec, paramDefs, pLive, overlays, fmtUpper)
    fid = fopen(txtPath, 'w', 'n', 'UTF-8');
    if fid < 0
        error('ihb_export:FileOpenFailed', 'Nem sikerült megnyitni a naplófájlt írásra: %s', txtPath);
    end
    cleanupObj = onCleanup(@() fclose(fid));

    ts = char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss'));
    [~, imgName, imgExt] = fileparts(imgPath);

    fprintf(fid, '========================================================================\n');
    fprintf(fid, 'INTERAKTÍV FUTÓMŰ KÉZIKÖNYV — ÁBRA EXPORT PARAMÉTER-NAPLÓ\n');
    fprintf(fid, '========================================================================\n');
    fprintf(fid, 'Időbélyeg       : %s\n', ts);
    fprintf(fid, 'Kötet / Ábra ID : %s\n', spec.figId);
    fprintf(fid, 'Ábra címe       : %s\n', spec.title);
    fprintf(fid, 'Képfájl         : %s%s (%s, 300 DPI)\n', imgName, imgExt, fmtUpper);
    fprintf(fid, 'Rögzített (+ )  : %d db overlay görbe\n', numel(overlays));
    fprintf(fid, '\n------------------------------------------------------------------------\n');
    fprintf(fid, '[AKTUÁLIS / LIVE GÖRBÉK PARAMÉTEREI]\n');
    fprintf(fid, '------------------------------------------------------------------------\n');
    write_param_block(fid, paramDefs, pLive);

    if ~isempty(overlays)
        for k = 1:numel(overlays)
            ov = overlays(k);
            fprintf(fid, '\n------------------------------------------------------------------------\n');
            fprintf(fid, '[OVERLAY #%d — %s | Szín: %s (%s) | Vonal: %s]\n', ...
                ov.id, ov.tag, ov.colorName, ov.colorHex, ov.lineStyle);
            fprintf(fid, '------------------------------------------------------------------------\n');
            write_param_block(fid, paramDefs, ov.params);
        end
    end
    fprintf(fid, '\n========================================================================\n');
end

function write_param_block(fid, paramDefs, pStruct)
    for i = 1:numel(paramDefs)
        d = paramDefs(i);
        val = pStruct.(d.name);
        unitStr = '';
        if isfield(d, 'unit') && ~isempty(d.unit)
            unitStr = [' [' d.unit ']'];
        end
        fprintf(fid, '  %-34s (%-12s) = %-12.6g%s\n', d.label, d.name, val, unitStr);
    end
end
