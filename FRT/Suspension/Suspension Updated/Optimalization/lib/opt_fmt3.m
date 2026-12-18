function out = opt_fmt3(x)
%OPT_FMT3 Szamok, numerikus tombok es cellak 3 tizedesjegyes szovegge formazasa (nincs e+03).
%   Nagyon kicsi nem-nulla szamoknal (0 < |x| < 1e-3, pl. solver toleranciak) megtartja a pontossagot.
    if isnumeric(x)
        if isscalar(x)
            out = fmt_one(x);
        else
            out = arrayfun(@fmt_one, x, 'UniformOutput', false);
        end
    elseif iscell(x)
        out = x;
        for k = 1:numel(x)
            if isnumeric(x{k}) && isscalar(x{k})
                out{k} = fmt_one(x{k});
            end
        end
    else
        out = x;
    end
end

function s = fmt_one(v)
    if ~isfinite(v)
        s = sprintf('%g', v);
    elseif v == 0 || abs(v) >= 1e-3
        s = sprintf('%.3f', v);
    else
        s = sprintf('%g', v);
    end
end
