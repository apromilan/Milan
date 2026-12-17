function f = kt_resolve_input(file)
%KT_RESOLVE_INPUT Excel fájl elérési útja.
%   Ha a megadott út létezik, azt adja vissza, különben a KinematicTools\Inputs
%   mappában keresi.

    file = char(file);
    if exist(file, 'file') == 2 && ~isempty(fileparts(file))
        f = file;
        return;
    end
    p = kt_paths();
    cand = fullfile(p.inputs, file);
    if exist(cand, 'file') == 2
        f = cand;
    elseif exist(file, 'file') == 2
        f = which(file);
        if isempty(f), f = file; end
    else
        error('kt:fileNotFound', 'A fájl nem található: %s (Inputs mappa: %s)', file, p.inputs);
    end
end
