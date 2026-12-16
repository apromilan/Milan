function t = kt_solve_circle_angle(P0, c, a, target, L, t_guess)
%KT_SOLVE_CIRCLE_ANGLE Elforgatasi szog [rad], amelynel a c kozeppontu, a tengelyu
%   koron mozgo P0 pont pontosan L tavolsagra kerul a target ponttol (csendes).

    a = a(:)' / norm(a);
    v = P0(:)' - c(:)';
    f = @(tt) norm(c(:)' + kt_rodrigues(v, a, tt) - target(:)') - L;
    grid = t_guess + deg2rad(-90:2:90);
    fv = arrayfun(f, grid);
    t = NaN;
    for i = 1:numel(grid) - 1
        if fv(i) == 0
            r = grid(i);
        elseif sign(fv(i)) ~= sign(fv(i+1))
            r = fzero(f, [grid(i) grid(i+1)]);
        else
            continue;
        end
        if isnan(t) || abs(r - t_guess) < abs(t - t_guess), t = r; end
    end
    if isnan(t)
        [~, k] = min(abs(fv)); t = grid(k);
    end
end
