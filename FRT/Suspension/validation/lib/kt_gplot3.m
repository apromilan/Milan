function h = kt_gplot3(tgt, x, y, z, varargin)
%KT_GPLOT3 plot3 egy tengelyre vagy egy kt_scene gyorsitotarba.
%   Az elso opcionalis argumentum lehet vonalstilus (pl. 'k-', 'o'); ezt
%   nev-ertek parokra bontjuk, hogy a gyorsitotar set()-tel frissithesse.
    if ~isempty(varargin) && mod(numel(varargin), 2) == 1
        varargin = [linespec_to_props(varargin{1}), varargin(2:end)];
    end
    if isa(tgt, 'kt_scene')
        h = tgt.plot3(x, y, z, varargin{:});
    else
        h = plot3(tgt, x, y, z, varargin{:});
    end
end

function props = linespec_to_props(s)
    s = char(s);
    ls = ''; col = ''; mk = '';
    for t = {'--', '-.', ':', '-'}
        if contains(s, t{1})
            ls = t{1}; s = strrep(s, t{1}, '');
            break;
        end
    end
    for c = s
        if any(c == 'rgbcmykw')
            col = c;
        elseif any(c == 'o+*.xsdv^<>ph')
            mk = c;
        end
    end
    props = {};
    if isempty(ls)
        if isempty(mk), ls = '-'; else, ls = 'none'; end
    end
    props = [props, {'LineStyle', ls}];
    if ~isempty(col), props = [props, {'Color', col}]; end
    if isempty(mk), mk = 'none'; end
    props = [props, {'Marker', mk}];
end
