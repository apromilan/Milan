function v = kt_interp_state(A, D, wt_q, st_q, ro_q)
%KT_INTERP_STATE Trilineáris interpoláció a (kerékút, kormányzás, roll) rácson.
%   A : [nW nS nR ...] tömb (a további dimenziók – pl. pontok, koordináták – megmaradnak)
%   D : struktúra wt, steer, roll vektorokkal. A lekérdezést a tartományra vágja.
%   v : [...] az interpolált érték (az első három dimenzió nélkül)

    sz = size(A);
    sz(end+1:3) = 1;
    rest = sz(4:end); if isempty(rest), rest = 1; end
    A = reshape(A, sz(1), sz(2), sz(3), []);
    [iw, tw] = bracket(D.wt, wt_q);
    [is, ts] = bracket(D.steer, st_q);
    [ir, tr] = bracket(D.roll, ro_q);
    v = zeros(1, size(A, 4));
    for a = 1:2
        for b = 1:2
            for c = 1:2
                w = tw(a) * ts(b) * tr(c);
                if w ~= 0
                    v = v + w * reshape(A(iw(a), is(b), ir(c), :), 1, []);
                end
            end
        end
    end
    if numel(rest) > 1
        v = reshape(v, rest);
    end
end

function [idx, wts] = bracket(x, q)
    x = x(:);
    n = numel(x);
    if n == 1
        idx = [1 1]; wts = [1 0];
        return;
    end
    q = min(max(q, x(1)), x(end));
    k = find(x <= q, 1, 'last');
    if k >= n, k = n - 1; end
    t = (q - x(k)) / (x(k+1) - x(k));
    idx = [k, k + 1]; wts = [1 - t, t];
end
