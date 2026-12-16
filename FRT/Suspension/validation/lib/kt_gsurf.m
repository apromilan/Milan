function h = kt_gsurf(tgt, X, Y, Z, varargin)
%KT_GSURF surf egy tengelyre vagy egy kt_scene gyorsitotarba.
    if isa(tgt, 'kt_scene')
        h = tgt.surf(X, Y, Z, varargin{:});
    else
        h = surf(tgt, X, Y, Z, varargin{:});
    end
end
