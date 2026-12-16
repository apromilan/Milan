classdef kt_scene < handle
%KT_SCENE Ujrahasznosito grafikus objektum-gyorsitotar egy tengelyhez.
%   A rajzolo fuggvenyek minden frissitesnel ugyanabban a sorrendben hivjak a
%   surf / plot3 / text metodusokat. Elso alkalommal letrejonnek az objektumok,
%   kesobb csak az adataik frissulnek (nincs cla, nincs ujralétrehozas), igy a
%   csuszka huzasa kozben is folyamatos a mozgas.
%
%   sc = kt_scene(ax);
%   sc.begin();  ... sc.surf(X,Y,Z,'FaceColor',c) ... sc.finish();

    properties
        ax
        h = {}
        kind = {}
        n = 0
    end

    methods
        function obj = kt_scene(ax)
            obj.ax = ax;
        end

        function begin(obj)
            obj.n = 0;
        end

        function finish(obj)
            for k = obj.n + 1:numel(obj.h)
                if isgraphics(obj.h{k}), obj.h{k}.Visible = 'off'; end
            end
        end

        function reset(obj)
            for k = 1:numel(obj.h)
                if isgraphics(obj.h{k}), delete(obj.h{k}); end
            end
            obj.h = {}; obj.kind = {}; obj.n = 0;
        end

        function hh = surf(obj, X, Y, Z, varargin)
            hh = obj.slot('surface');
            if isempty(hh)
                hh = surf(obj.ax, X, Y, Z, varargin{:}, 'HandleVisibility', 'off', 'PickableParts', 'none');
                obj.store(hh, 'surface');
            else
                set(hh, 'XData', X, 'YData', Y, 'ZData', Z, varargin{:}, 'Visible', 'on');
            end
        end

        function hh = plot3(obj, x, y, z, varargin)
            hh = obj.slot('line');
            if isempty(hh)
                hh = plot3(obj.ax, x, y, z, varargin{:});
                if ~any(strcmpi(varargin(1:2:end), 'HandleVisibility'))
                    hh.HandleVisibility = 'off';
                end
                obj.store(hh, 'line');
            else
                set(hh, 'XData', x, 'YData', y, 'ZData', z, varargin{:}, 'Visible', 'on');
            end
        end

        function hh = text(obj, x, y, z, str, varargin)
            hh = obj.slot('text');
            if isempty(hh)
                hh = text(obj.ax, x, y, z, str, varargin{:}, 'HandleVisibility', 'off', 'PickableParts', 'none');
                obj.store(hh, 'text');
            else
                set(hh, 'Position', [x y z], 'String', str, varargin{:}, 'Visible', 'on');
            end
        end
    end

    methods (Access = private)
        function hh = slot(obj, kind)
            obj.n = obj.n + 1;
            hh = [];
            if obj.n <= numel(obj.h)
                if strcmp(obj.kind{obj.n}, kind) && isgraphics(obj.h{obj.n})
                    hh = obj.h{obj.n};
                else
                    % A sorrend megvaltozott: ettol a ponttol ujraepitjuk
                    for k = obj.n:numel(obj.h)
                        if isgraphics(obj.h{k}), delete(obj.h{k}); end
                    end
                    obj.h(obj.n:end) = []; obj.kind(obj.n:end) = [];
                end
            end
        end

        function store(obj, hh, kind)
            obj.h{obj.n} = hh;
            obj.kind{obj.n} = kind;
        end
    end
end
