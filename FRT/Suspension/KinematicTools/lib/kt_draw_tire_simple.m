function kt_draw_tire_simple(ax, center, normal, radius, width, alpha, rim_diameter)
%KT_DRAW_TIRE_SIMPLE Olcso Formula Student kerek (tengely nezet / pont-elonezet).
%   ax: tengely vagy kt_scene. Ugyanazt a gumiprofilt (kt_tire_profile) hasznalja,
%   mint a kt_draw_tire, a master sotet grafit + piros centerlock felnivel.
%   rim_diameter (opcionalis): felni gyongy-atmeroje (alapertelmezett: 0.625 * 2 * radius).
%
%   FONTOS: a fuggveny MINDEN NORMAL-iranyu hivaskor PONTOSAN 3 kt_gsurf
%   hivast ad ki, igy a kt_scene rajz-hivas-sorrend szerinti gyorsitotara nem
%   romlik el. A degeneralt normal eseten az eredeti korai `return` marad.

    nrm = norm(normal);
    if ~(nrm > 1e-12) || ~all(isfinite(normal)), return; end

    n_theta = 40;
    n_phi   = 21;
    n_rim_t = 32;

    hw = max(width, 0) / 2;
    if hw <= 0, hw = radius * 0.15; end
    R_outer = radius;
    if nargin >= 7 && rim_diameter > 0 && rim_diameter / 2 < radius
        R_rim = rim_diameter / 2;
    else
        R_rim = radius * 0.625;
    end
    sec = R_outer - R_rim;

    % ================= 1) GUMI (feat/realistic-fs-wheel: kt_tire_profile) =====
    theta = linspace(0, 2*pi, n_theta);
    [z_prof, r_prof, bw] = kt_tire_profile(R_outer, R_rim, hw, n_phi);
    Xt = r_prof * cos(theta);
    Yt = r_prof * sin(theta);
    Zt = repmat(z_prof, 1, n_theta);
    tire_col = [0.12 0.12 0.13];

    % ================= 2) FELNI dob + peremek ===============================
    hw_bead  = bw;
    R_lip    = min(R_rim + min(8.0, sec * 0.13), R_rim * 1.065);
    R_well   = R_rim * 0.905;
    R_in_lip = R_rim * 0.945;
    prof_rz = [
        R_in_lip,  hw_bead * 0.98;
        R_lip,     hw_bead * 1.02;
        R_rim,     hw_bead * 0.88;
        R_well,    hw_bead * 0.45;
        R_well,   -hw_bead * 0.45;
        R_rim,    -hw_bead * 0.88;
        R_lip,    -hw_bead * 1.02;
        R_in_lip, -hw_bead * 0.98
    ];
    th_r = linspace(0, 2*pi, n_rim_t);
    rb = prof_rz(:, 1); zb = prof_rz(:, 2);
    Xb = rb .* cos(th_r);
    Yb = rb .* sin(th_r);
    Zb = repmat(zb, 1, n_rim_t);
    lip_mask = zeros(size(rb));
    lip_mask([2 7]) = 1.0;
    Cb = cat(3, ...
        repmat(0.15 + 0.45 * lip_mask, 1, n_rim_t), ...
        repmat(0.16 + 0.46 * lip_mask, 1, n_rim_t), ...
        repmat(0.18 + 0.47 * lip_mask, 1, n_rim_t));

    % ================= 3) KULLOK + KOZPONTI AGY (egyetlen NaN-szeparalt surf) =
    n_spokes = 10;
    R_hub    = R_rim * 0.36;
    R_sp_out = R_in_lip * 1.01;
    z_hub    = hw_bead * 0.28;
    z_sp_out = hw_bead * 0.76;
    w_in     = R_rim * 0.068;
    w_out    = R_rim * 0.048;

    Xs = nan(2, n_spokes * 4 + 26);
    Ys = nan(2, n_spokes * 4 + 26);
    Zs = nan(2, n_spokes * 4 + 26);
    Cs = zeros(2, size(Xs, 2), 3);

    for k = 1:n_spokes
        ang = (k - 1) * (2*pi / n_spokes);
        ca = cos(ang); sa = sin(ang);
        col0 = (k - 1) * 4 + 1;
        cols = col0:(col0 + 2);
        r_m = [R_hub, R_hub, R_hub; R_sp_out, R_sp_out, R_sp_out];
        u_m = [-w_in, 0, w_in; -w_out, 0, w_out];
        Xs(:, cols) = r_m * ca - u_m * sa;
        Ys(:, cols) = r_m * sa + u_m * ca;
        Zs(:, cols) = [z_hub, z_hub, z_hub; z_sp_out, z_sp_out, z_sp_out];
        Cs(:, cols, 1) = 0.24; Cs(:, cols, 2) = 0.25; Cs(:, cols, 3) = 0.28;
    end

    th_c = linspace(0, 2*pi, 25);
    c0 = n_spokes * 4 + 2;
    cols_c = c0:(c0 + 24);
    R_nut = R_rim * 0.21;
    Xs(:, cols_c) = [R_nut * cos(th_c); R_hub * cos(th_c)];
    Ys(:, cols_c) = [R_nut * sin(th_c); R_hub * sin(th_c)];
    Zs(:, cols_c) = repmat([z_hub + hw_bead * 0.10; z_hub], 1, 25);
    Cs(1, cols_c, 1) = 0.76; Cs(1, cols_c, 2) = 0.13; Cs(1, cols_c, 3) = 0.14;
    Cs(2, cols_c, 1) = 0.22; Cs(2, cols_c, 2) = 0.23; Cs(2, cols_c, 3) = 0.26;

    R_align = kt_wheel_align(normal);

    % --- 3 rogzitett kt_gsurf hivas allando sorrendben ---
    kt_emit_simple(ax, R_align, center, Xt, Yt, Zt, 'FaceColor', tire_col, ...
        'EdgeColor', 'none', 'FaceAlpha', alpha, 'FaceLighting', 'gouraud');
    kt_emit_simple(ax, R_align, center, Xb, Yb, Zb, 'CData', Cb, 'FaceColor', 'interp', ...
        'EdgeColor', 'none', 'FaceLighting', 'gouraud');
    kt_emit_simple(ax, R_align, center, Xs, Ys, Zs, 'CData', Cs, 'FaceColor', 'interp', ...
        'EdgeColor', 'none', 'FaceLighting', 'gouraud');
end

function kt_emit_simple(ax, R_align, center, X, Y, Z, varargin)
    sz = size(X);
    p = R_align * [X(:)'; Y(:)'; Z(:)'];
    Xg = reshape(p(1, :), sz) + center(1);
    Yg = reshape(p(2, :), sz) + center(2);
    Zg = reshape(p(3, :), sz) + center(3);
    kt_gsurf(ax, Xg, Yg, Zg, varargin{:});
end
