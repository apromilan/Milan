function kt_draw_tire(ax, center, normal, radius, rim_diameter, width, tire_alpha, rim_alpha, quality)
%KT_DRAW_TIRE Realisztikus Formula Student kerek (feat/realistic-fs-wheel gumi + OZ CL felni).
%   ax: tengely vagy kt_scene. quality: 'high' (negyedauto nezetek) vagy 'low' (teljes auto).
%
%   A modell:
%     1) Gumi: a kt_tire_profile adja (lapos, szeles futofelulet, lekerekitett/negyzetes
%        vall, domboru oldalfal a gyongyig; feat/realistic-fs-wheel branch profilja).
%     2) Felnidob: valos 10"/13" aranyu drop-center dob hengerelt peremekkel es
%        femesen csillogo kulso perem-elével (Matt Star Graphite / karbon hatas).
%     3) Kullok: 12 db karcsusitott, befele tanyerozo (concave) motorsport kullo
%        egyetlen NaN-szeparalt kt_gsurf hivasban.
%     4) Agytarcsa: sullyesztett kozponti agytarcsa 12 hajtocsap-furat jelzessel.
%     5) Kozponti anya: eloxalt piros hatszogletu centerlock anya.
%     6) Tengelycsonk / biztosito gyuru: femes kozponti furat es csonk.
%
%   FONTOS: a fuggveny MINDEN hivaskor PONTOSAN 6 kt_gsurf hivast ad ki,
%   fuggetlenul a `quality` es a `normal` ertekektol, igy a kt_scene
%   gyorsitotara nem romlik el csuszka huzasa kozben sem.

    if nargin < 9, quality = 'high'; end
    if strcmp(quality, 'high')
        n_theta = 144; n_phi = 61; n_rim_t = 96; n_hub = 64; n_spoke_r = 9;
    else
        n_theta = 72;  n_phi = 33; n_rim_t = 48; n_hub = 32; n_spoke_r = 5;
    end

    % --- Alapmeretek es degeneralt bemenetek vedelme ---
    R_outer = radius;
    hw = max(width, 0) / 2;
    if hw <= 0, hw = radius * 0.15; end
    R_rim = rim_diameter / 2;
    if ~(R_rim > 0) || R_rim >= R_outer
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

    % ================= 2) FELNI dob + hengerelt peremek (lip) =================
    hw_bead  = bw;
    R_lip    = min(R_rim + min(8.0, sec * 0.13), R_rim * 1.065);
    R_seat   = R_rim * 0.995;
    R_well   = R_rim * 0.905;
    R_in_lip = R_rim * 0.945;

    prof_rz = [
        R_in_lip,    hw_bead * 0.98;
        R_lip*0.99,  hw_bead * 1.04;
        R_lip,       hw_bead * 1.02;
        R_lip,       hw_bead * 0.96;
        R_seat,      hw_bead * 0.90;
        R_seat,      hw_bead * 0.72;
        R_well,      hw_bead * 0.45;
        R_well,     -hw_bead * 0.45;
        R_seat,     -hw_bead * 0.72;
        R_seat,     -hw_bead * 0.90;
        R_lip,      -hw_bead * 0.96;
        R_lip,      -hw_bead * 1.02;
        R_lip*0.99, -hw_bead * 1.04;
        R_in_lip,   -hw_bead * 0.98;
        R_well*0.97,-hw_bead * 0.72;
        R_well*0.97, hw_bead * 0.72;
        R_in_lip,    hw_bead * 0.98
    ];
    th_r = linspace(0, 2*pi, n_rim_t);
    rb = prof_rz(:, 1); zb = prof_rz(:, 2);
    Xb = rb .* cos(th_r);
    Yb = rb .* sin(th_r);
    Zb = repmat(zb, 1, n_rim_t);

    lip_mask = zeros(size(rb));
    lip_mask([2 3 4 11 12 13]) = 1.0;
    lip_mask([1 14]) = 0.45;
    Cb = cat(3, ...
        repmat(0.145 + 0.46 * lip_mask, 1, n_rim_t), ...
        repmat(0.155 + 0.47 * lip_mask, 1, n_rim_t), ...
        repmat(0.175 + 0.48 * lip_mask, 1, n_rim_t));

    % ================= 3) 12 db tanyerozott motorsport kullo =================
    n_spokes = 12;
    R_bore   = R_rim * 0.175;
    R_hub    = R_rim * 0.405;
    R_sp_out = R_in_lip * 1.01;
    z_hub    = hw_bead * 0.28;
    z_sp_out = hw_bead * 0.76;

    s_rad = linspace(0, 1, n_spoke_r)';
    r_sp = R_hub * 0.93 + (R_sp_out - R_hub * 0.93) * s_rad;
    z_sp_front = z_hub + (z_sp_out - z_hub) * (s_rad .^ 0.85);
    thick_sp   = hw_bead * (0.145 - 0.055 * s_rad);
    z_sp_back  = z_sp_front - thick_sp;
    z_sp_mid   = z_sp_front - 0.28 * thick_sp;
    flare = 1 + 0.16 * exp(-(s_rad / 0.18).^2) + 0.14 * exp(-((1 - s_rad) / 0.14).^2);
    w_sp  = (R_rim * 0.062) * (1 - 0.28 * s_rad) .* flare;

    n_cs = 7;
    Xs = nan(n_spoke_r, n_spokes * (n_cs + 1));
    Ys = nan(n_spoke_r, n_spokes * (n_cs + 1));
    Zs = nan(n_spoke_r, n_spokes * (n_cs + 1));
    for k = 1:n_spokes
        ang = (k - 1) * (2*pi / n_spokes);
        ca = cos(ang); sa = sin(ang);
        u_local = [zeros(size(w_sp)), +w_sp*0.85, +w_sp*0.75, -w_sp*0.75, -w_sp*0.85, zeros(size(w_sp)), zeros(size(w_sp))];
        z_local = [z_sp_front,        z_sp_mid,   z_sp_back,  z_sp_back,  z_sp_mid,   z_sp_front,      z_sp_front];
        r_mat = repmat(r_sp, 1, n_cs);
        col0 = (k - 1) * (n_cs + 1) + 1;
        cols = col0:(col0 + n_cs - 1);
        Xs(:, cols) = r_mat * ca - u_local * sa;
        Ys(:, cols) = r_mat * sa + u_local * ca;
        Zs(:, cols) = z_local;
    end
    spoke_col = [0.24 0.25 0.28];

    % ================= 4) Sullyesztett centerlock agytarcsa =================
    th_h = linspace(0, 2*pi, n_hub);
    prof_hub = [
        R_bore,       z_hub + hw_bead * 0.03;
        R_hub * 0.62, z_hub + hw_bead * 0.03;
        R_hub * 0.72, z_hub + hw_bead * 0.005;
        R_hub * 0.82, z_hub + hw_bead * 0.005;
        R_hub * 0.98, z_hub;
        R_hub * 0.98, z_hub - hw_bead * 0.14;
        R_bore,       z_hub - hw_bead * 0.14;
        R_bore,       z_hub + hw_bead * 0.03
    ];
    Xf = prof_hub(:, 1) .* cos(th_h);
    Yf = prof_hub(:, 1) .* sin(th_h);
    Zf = repmat(prof_hub(:, 2), 1, n_hub);
    Cf = repmat(reshape([0.21 0.22 0.25], 1, 1, 3), size(Xf, 1), size(Xf, 2));
    pin_sig = exp(-((cos(6 * th_h)).^2) * 18);
    for row_p = [3 4]
        Cf(row_p, :, 1) = 0.21 + 0.36 * pin_sig;
        Cf(row_p, :, 2) = 0.22 + 0.37 * pin_sig;
        Cf(row_p, :, 3) = 0.25 + 0.39 * pin_sig;
    end

    % ================= 5) Eloxalt piros hatszogletu centerlock anya ==========
    th_hex = linspace(0, 2*pi, 61);
    hex_mod = 1 ./ cos(mod(th_hex + pi/6, pi/3) - pi/6);
    R_nut_flange = R_bore * 1.30;
    R_nut_hex    = R_bore * 1.08 * hex_mod;
    R_nut_inner  = R_bore * 0.72;
    z0_n = z_hub + hw_bead * 0.03;
    Xn = [
        R_nut_flange * cos(th_hex);
        R_nut_flange * cos(th_hex);
        R_nut_hex   .* cos(th_hex);
        R_nut_hex   .* cos(th_hex);
        R_nut_inner  * cos(th_hex);
        R_nut_inner  * cos(th_hex)
    ];
    Yn = [
        R_nut_flange * sin(th_hex);
        R_nut_flange * sin(th_hex);
        R_nut_hex   .* sin(th_hex);
        R_nut_hex   .* sin(th_hex);
        R_nut_inner  * sin(th_hex);
        R_nut_inner  * sin(th_hex)
    ];
    Zn = repmat([
        z0_n;
        z0_n + hw_bead * 0.05;
        z0_n + hw_bead * 0.05;
        z0_n + hw_bead * 0.20;
        z0_n + hw_bead * 0.22;
        z0_n + hw_bead * 0.04
    ], 1, numel(th_hex));
    Cn = repmat(reshape([0.78 0.12 0.13], 1, 1, 3), size(Xn, 1), size(Xn, 2));
    Cn(1:2, :, 1) = 0.52; Cn(1:2, :, 2) = 0.08; Cn(1:2, :, 3) = 0.09;
    hex_edge = max(0, (hex_mod - 1.05) / 0.105);
    for rn = 3:5
        Cn(rn, :, 1) = 0.78 + 0.14 * hex_edge;
        Cn(rn, :, 2) = 0.12 + 0.08 * hex_edge;
        Cn(rn, :, 3) = 0.13 + 0.08 * hex_edge;
    end

    % ================= 6) Kozponti tengelycsonk / biztosito gyuru ===========
    R_spindle = R_bore * 0.70;
    z_spindle = [z_hub - hw_bead*0.24; z_hub - hw_bead*0.02; z0_n + hw_bead*0.14; ...
                 z0_n + hw_bead*0.16; z0_n + hw_bead*0.11; z0_n + hw_bead*0.11];
    r_spindle = [R_spindle; R_spindle; R_spindle; R_spindle*0.78; R_spindle*0.62; 0];
    Xh = r_spindle .* cos(th_h);
    Yh = r_spindle .* sin(th_h);
    Zh = repmat(z_spindle, 1, n_hub);
    Ch = repmat(reshape([0.58 0.60 0.64], 1, 1, 3), size(Xh, 1), size(Xh, 2));
    Ch(5:6, :, 1) = 0.16; Ch(5:6, :, 2) = 0.17; Ch(5:6, :, 3) = 0.19;

    R_align = kt_wheel_align(normal);
    if ~isa(ax, 'kt_scene'), hold(ax, 'on'); end

    % --- 6 rogzitett kt_gsurf hivas allando sorrendben ---
    kt_emit(ax, R_align, center, Xt, Yt, Zt, 'FaceColor', tire_col, 'EdgeColor', 'none', ...
        'FaceAlpha', tire_alpha, 'FaceLighting', 'gouraud', 'SpecularStrength', 0.12, 'AmbientStrength', 0.65);
    kt_emit(ax, R_align, center, Xb, Yb, Zb, 'CData', Cb, 'FaceColor', 'interp', 'EdgeColor', 'none', ...
        'FaceAlpha', rim_alpha, 'FaceLighting', 'phong', 'SpecularStrength', 0.68, 'AmbientStrength', 0.45);
    kt_emit(ax, R_align, center, Xs, Ys, Zs, 'FaceColor', spoke_col, 'EdgeColor', 'none', ...
        'FaceAlpha', rim_alpha, 'FaceLighting', 'phong', 'SpecularStrength', 0.75, 'AmbientStrength', 0.48);
    kt_emit(ax, R_align, center, Xf, Yf, Zf, 'CData', Cf, 'FaceColor', 'interp', 'EdgeColor', 'none', ...
        'FaceAlpha', rim_alpha, 'FaceLighting', 'phong', 'SpecularStrength', 0.65, 'AmbientStrength', 0.48);
    kt_emit(ax, R_align, center, Xn, Yn, Zn, 'CData', Cn, 'FaceColor', 'interp', 'EdgeColor', 'none', ...
        'FaceAlpha', rim_alpha, 'FaceLighting', 'phong', 'SpecularStrength', 0.85, 'AmbientStrength', 0.45);
    kt_emit(ax, R_align, center, Xh, Yh, Zh, 'CData', Ch, 'FaceColor', 'interp', 'EdgeColor', 'none', ...
        'FaceAlpha', rim_alpha, 'FaceLighting', 'phong', 'SpecularStrength', 0.78, 'AmbientStrength', 0.48);
end

function kt_emit(ax, R_align, center, X, Y, Z, varargin)
%KT_EMIT Helyi pontokat a normalhoz forgat, kozeppontba tol, majd kt_gsurf-el rajzol.
    sz = size(X);
    p = R_align * [X(:)'; Y(:)'; Z(:)'];
    Xg = reshape(p(1, :), sz) + center(1);
    Yg = reshape(p(2, :), sz) + center(2);
    Zg = reshape(p(3, :), sz) + center(3);
    kt_gsurf(ax, Xg, Yg, Zg, varargin{:});
end
