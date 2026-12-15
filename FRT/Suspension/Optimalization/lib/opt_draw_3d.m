function opt_draw_3d(target, stL, stR, rkL, rkR, arb_state, rc_pt, model_type, settings, title_str)
%OPT_DRAW_3D Teljes tengely (Bal + Jobb oldal) 3D rajza a KinematicTools megjelenitesevel.
%   target: kt_scene (gyors, villogasmentes frissites) vagy uiaxes (egyszeri rajz).

    is_scene = isa(target, 'kt_scene');
    if is_scene
        sc = target;
        ax = sc.ax;
        sc.begin();
    else
        ax = target;
        sc = ax;
        had_children = ~isempty(ax.Children);
        if had_children
            [cur_az, cur_el] = view(ax);
        else
            cur_az = -35; cur_el = 20;
        end
        cla(ax);
        hold(ax, 'on');
        grid(ax, 'on');
        axis(ax, 'equal');
        xlabel(ax, 'X [mm]'); ylabel(ax, 'Y [mm]'); zlabel(ax, 'Z [mm]');
    end

    if isempty(stL) || ~stL.ok
        if is_scene, sc.finish(); end
        return;
    end

    use_kt = exist('kt_draw_tire_simple', 'file') == 2 && exist('kt_gplot3', 'file') == 2;

    if nargin < 3 || isempty(stR) || ~stR.ok
        stR = stL;
        stR.C_cur(:,2) = -stL.C_cur(:,2);
        stR.K_cur(:,2) = -stL.K_cur(:,2);
        stR.WC(2)      = -stL.WC(2);
        stR.CP(2)      = -stL.CP(2);
        stR.R          = diag([1 -1 1]) * stL.R * diag([1 -1 1]);
    end

    sides = {stL, stR};
    rks   = {rkL, rkR};
    for s_idx = 1:2
        st = sides{s_idx};
        rk = rks{s_idx};
        C  = st.C_cur;
        K  = st.K_cur;
        WC = st.WC;

        % --- Rudazat (kt_draw_spec szinek es vastagsagok) ---
        if strcmpi(model_type, 'DAA')
            draw_line(sc, use_kt, [C(1,1) K(1,1) C(2,1)], [C(1,2) K(1,2) C(2,2)], [C(1,3) K(1,3) C(2,3)], 'k-', 'LineWidth', 2.5);
            draw_line(sc, use_kt, [C(3,1) K(2,1) C(4,1)], [C(3,2) K(2,2) C(4,2)], [C(3,3) K(2,3) C(4,3)], 'k-', 'LineWidth', 2.5);
            up = [K(1,:); K(2,:); K(3,:); K(1,:)];
            draw_line(sc, use_kt, up(:,1), up(:,2), up(:,3), 'b-', 'LineWidth', 2);
            draw_line(sc, use_kt, [C(5,1) K(3,1)], [C(5,2) K(3,2)], [C(5,3) K(3,3)], 'r-', 'LineWidth', 2.5);
        else
            for k = 1:4
                draw_line(sc, use_kt, [C(k,1) K(k,1)], [C(k,2) K(k,2)], [C(k,3) K(k,3)], 'k-', 'LineWidth', 3);
            end
            draw_line(sc, use_kt, [C(5,1) K(5,1)], [C(5,2) K(5,2)], [C(5,3) K(5,3)], 'r-', 'LineWidth', 3);
            up = [K; K(1,:)];
            draw_line(sc, use_kt, up(:,1), up(:,2), up(:,3), 'b-', 'LineWidth', 2);
        end
        if use_kt
            kt_gscatter(sc, C(:,1), C(:,2), C(:,3), 25, [0 0 0]);
            kt_gscatter(sc, K(:,1), K(:,2), K(:,3), 25, [0 0 1]);
        end

        % --- Rocker + Pushrod + Damper ---
        if ~isempty(rk)
            RK = [rk.A; rk.C; rk.P9; rk.P13; rk.P14; rk.P10];
            D_pt = [];
            if ~isempty(arb_state)
                if s_idx == 1, D_pt = arb_state.DL; else, D_pt = arb_state.DR; end
            end
            if use_kt
                kt_draw_rocker(sc, RK, D_pt);
            end
        end

        % --- Kerek + gumi + felni (kt_draw_tire_simple) ---
        n_vec = (st.R * [0; 1; 0]);
        n_vec = n_vec / max(norm(n_vec), 1e-12);
        if use_kt
            kt_draw_tire_simple(sc, WC, n_vec, settings.WheelRadius, settings.TireWidth, settings.TireAlpha, settings.RimDiameter);
        end

        % --- Kontaktfolt ---
        cp = st.CP;
        draw_line(sc, use_kt, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'y', 'MarkerSize', 12);
    end

    % --- ARB ---
    if ~isempty(arb_state) && use_kt
        Parb = [arb_state.DL; arb_state.BL; arb_state.TL; arb_state.DR; arb_state.BR; arb_state.TR];
        kt_draw_arb(sc, Parb);
    end

    % --- Roll Center ---
    if nargin >= 7 && ~isempty(rc_pt) && all(isfinite(rc_pt))
        draw_line(sc, use_kt, rc_pt(1), rc_pt(2), rc_pt(3), 'p', 'MarkerFaceColor', 'm', 'MarkerEdgeColor', 'k', 'MarkerSize', 16);
        draw_line(sc, use_kt, [rc_pt(1) rc_pt(1)], [rc_pt(2) rc_pt(2)], [0 rc_pt(3)], 'm--', 'LineWidth', 1.5);
    end

    if is_scene
        sc.finish();
        if nargin >= 10 && ~isempty(title_str)
            ax.Title.String = title_str;
        end
    else
        x0 = stL.WC(1); y_lim = max(abs(stL.WC(2)), 650) + settings.TireWidth;
        [Xf, Yf] = meshgrid(linspace(x0 - 450, x0 + 450, 8), linspace(-y_lim, y_lim, 8));
        surf(ax, Xf, Yf, zeros(size(Xf)), 'FaceColor', [0.85 0.88 0.94], 'EdgeColor', 'none', 'FaceAlpha', 0.30, ...
            'HandleVisibility', 'off', 'PickableParts', 'none');
        if nargin >= 10 && ~isempty(title_str)
            title(ax, title_str, 'FontWeight', 'bold');
        end
        view(ax, [cur_az, cur_el]);
        try, rotate3d(ax, 'on'); catch, end
    end
end

function draw_line(sc, use_kt, x, y, z, varargin)
    if use_kt
        kt_gplot3(sc, x, y, z, varargin{:});
    else
        plot3(sc, x, y, z, varargin{:});
    end
end
