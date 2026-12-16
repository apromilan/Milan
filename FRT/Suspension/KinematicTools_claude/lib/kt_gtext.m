function h = kt_gtext(tgt, x, y, z, str, varargin)
%KT_GTEXT text egy tengelyre vagy egy kt_scene gyorsitotarba.
    if isa(tgt, 'kt_scene')
        h = tgt.text(x, y, z, str, varargin{:});
    else
        h = text(tgt, x, y, z, str, varargin{:});
    end
end
