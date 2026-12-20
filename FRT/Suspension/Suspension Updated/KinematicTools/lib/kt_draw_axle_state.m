function cc_both = kt_draw_axle_state(ax, res, iz, ir, iroll, istate, vis)
%KT_DRAW_AXLE_STATE Egy tengely (bal + jobb oldal) vonalas 3D rajza egy állapotban:
%   lengőkarok / linkek, rocker, damper, stabilizátor, kerekek, kontaktfoltok,
%   elöl- és oldalnézeti IC-k és a roll center. ax: tengely vagy kt_scene.
%
%   Két mód:
%   (a) egész racs-index: kt_draw_axle_state(ax, res, iz, ir, iroll)
%       -> a pontos racspont adatait indexeli ki (veglegesitett allapot).
%   (b) interpolalt allapot: kt_draw_axle_state(ax, res, iz, ir, iroll, istate)
%       -> az istate struktubol olvassa az elore interpolalt adatokat (huzas kozben,
%          sima mozgas). istate mezoi: P_L, P_R [nP 3]; n_L, n_R [3 1] egysegnormalok;
%          arb [6 3] vagy []; rc [1 3] roll center; D_L, D_R [1 3] droplink pontok vagy [].
%   vis (opcionalis): show_front_ic (true), show_side_ic (false), show_coords (true).

    if nargin < 7 || isempty(vis), vis = struct(); end
    show_cp  = isfield(vis, 'show_cp')       && vis.show_cp;
    show_rc  = isfield(vis, 'show_rc')       && vis.show_rc;
    show_fic = isfield(vis, 'show_front_ic') && vis.show_front_ic;
    show_sic = isfield(vis, 'show_side_ic')  && vis.show_side_ic;
    show_crd = ~isfield(vis, 'show_coords')   || vis.show_coords;

    spec = res.draw; st = res.settings;
    rod_col = [0.2 0.6 1.0];
    has_istate = nargin >= 6 && ~isempty(istate);
    sides = {res.L, res.R};
    side_tag = {'L', 'R'};
    P_both = cell(1, 2);
    cc_both = cell(1, 2);
    for k = 1:2
        S = sides{k};
        if has_istate
            if k == 1, P = istate.P_L; else, P = istate.P_R; end
            if k == 1, n = istate.n_L; else, n = istate.n_R; end
        else
            P = S.positions(:, :, iz, ir, iroll);
            Rm = reshape(S.R_hist(iz, ir, iroll, :, :), 3, 3);
            n = Rm * S.initial_normal; n = n / norm(n);
        end
        P_both{k} = P;

        % Fő rudak ütközésvizsgálattal (kék, összeérésnél piros)
        coll = []; if isfield(st, 'collision'), coll = st.collision; end
        cc = kt_collision_check(P, n, spec, coll);
        cc_both{k} = cc;
        mot_r = 48; mot_l = 160.2; mot_off = -63.4;
        if ~isempty(coll)
            if isfield(coll, 'motor_radius'),   mot_r   = coll.motor_radius; end
            if isfield(coll, 'motor_length'),   mot_l   = coll.motor_length; end
            if isfield(coll, 'motor_y_offset'), mot_off = coll.motor_y_offset; end
        end
        mot_a = 1.0; if isfield(st, 'motor_alpha'), mot_a = st.motor_alpha; end
        nu = n(:) / max(norm(n), 1e-12);
        kt_draw_cylinder(ax, P(spec.wc, :)' + mot_off * nu, nu, mot_r, mot_l, [0.4 0.4 0.4], mot_a);
        for i = 1:numel(cc)
            col = rod_col;
            if cc(i).collided, col = [1 0 0]; end
            kt_draw_rod(ax, cc(i).C, cc(i).K, cc(i).radius, col, 0.95);
        end
        % További 3D rudak (upright, rocker, damper - Full Vehicle stílusban)
        n_coll = numel(spec.collision_C);
        for q = 1:size(spec.vehicle_rods, 1)
            i1 = spec.vehicle_rods(q, 1); i2 = spec.vehicle_rods(q, 2);
            is_main = false;
            for mc = 1:n_coll
                if (i1 == spec.collision_C(mc) && i2 == spec.collision_K(mc)) || ...
                   (i1 == spec.collision_K(mc) && i2 == spec.collision_C(mc))
                    is_main = true; break;
                end
            end
            if ~is_main && max(i1, i2) <= size(P, 1)
                kt_draw_rod(ax, P(i1, :), P(i2, :), spec.vehicle_rods(q, 3), rod_col, 0.95);
            end
        end
        kt_gplot3(ax, P(:, 1), P(:, 2), P(:, 3), 'o', 'MarkerSize', 5, ...
            'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineStyle', 'none');

        % Teljes 3D kerék (ugyanaz, mint a Full Vehicle nézetben)
        kt_draw_tire(ax, P(spec.wc, :), n, st.wheel_radius, st.rim_diameter, st.tire_width, st.tire_alpha, st.rim_alpha, 'low');

        if has_istate
            if k == 1, cp = istate.cp_L; else, cp = istate.cp_R; end
            if k == 1, fic = istate.fic_L; else, fic = istate.fic_R; end
            if isfield(istate, 'sic_L')
                if k == 1, sic = istate.sic_L; else, sic = istate.sic_R; end
            else
                sic = nan(1, 3);
            end
        else
            cp = reshape(S.contact_patch(iz, ir, iroll, :), 1, 3);
            fic = reshape(S.front_ic(iz, ir, iroll, :), 1, 3);
            if isfield(S, 'side_ic')
                sic = reshape(S.side_ic(iz, ir, iroll, :), 1, 3);
            else
                sic = nan(1, 3);
            end
        end
        if show_cp
            kt_gplot3(ax, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', [1 0.85 0.1], 'MarkerSize', 12, 'LineStyle', 'none');
            if show_crd && all(isfinite(cp))
                kt_gtext(ax, cp(1) + 12, cp(2) + 12, cp(3) + 12, ...
                    sprintf('%s CP (%.3f, %.3f, %.3f)', side_tag{k}, cp(1), cp(2), cp(3)), ...
                    'Color', [0.45 0.30 0.0], 'FontSize', 9, 'FontWeight', 'bold');
            end
        end
        if show_fic
            lbl = ''; if show_crd, lbl = [side_tag{k} ' Front IC']; end
            kt_draw_ic_line(ax, cp, fic, [0.85 0.1 0.1], lbl);
        end
        if show_sic
            lbl = ''; if show_crd, lbl = [side_tag{k} ' Side IC']; end
            kt_draw_ic_line(ax, cp, sic, [0.05 0.35 0.85], lbl);
        end
    end
    if res.has_arb
        if has_istate
            Parb_all = istate.arb;
        else
            Parb_all = reshape(res.arb_hist(iz, ir, iroll, :, :), 6, 3);
        end
        if ~isempty(Parb_all)
            rc_idx = spec.rocker_center;
            kt_draw_rod(ax, P_both{1}(rc_idx, :), Parb_all(1, :), 4, rod_col, 0.95);
            kt_draw_rod(ax, P_both{2}(rc_idx, :), Parb_all(4, :), 4, rod_col, 0.95);
            kt_draw_rod(ax, Parb_all(1, :), Parb_all(2, :), 3, rod_col, 0.95);
            kt_draw_rod(ax, Parb_all(4, :), Parb_all(5, :), 3, rod_col, 0.95);
            kt_draw_rod(ax, Parb_all(2, :), Parb_all(3, :), 4, rod_col, 0.95);
            kt_draw_rod(ax, Parb_all(5, :), Parb_all(6, :), 4, rod_col, 0.95);
            kt_draw_rod(ax, Parb_all(3, :), Parb_all(6, :), 5, rod_col, 0.95);
            kt_gplot3(ax, Parb_all(:,1), Parb_all(:,2), Parb_all(:,3), 'o', 'MarkerSize', 5, ...
                'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineStyle', 'none');
        end
    end
    if show_rc
        if has_istate
            rc = istate.rc;
        else
            rc = reshape(res.roll_center(iz, ir, iroll, :), 1, 3);
        end
        kt_gplot3(ax, rc(1), rc(2), rc(3), 'p', 'MarkerFaceColor', 'm', 'MarkerEdgeColor', 'k', 'MarkerSize', 16);
        kt_gplot3(ax, [rc(1) rc(1)], [rc(2) rc(2)], [0 rc(3)], 'm--', 'LineWidth', 1.5);
        if show_crd && all(isfinite(rc))
            kt_gtext(ax, rc(1) + 12, rc(2) + 12, rc(3) + 18, ...
                sprintf('RC (%.3f, %.3f, %.3f)', rc(1), rc(2), rc(3)), ...
                'Color', [0.65 0.0 0.65], 'FontSize', 10, 'FontWeight', 'bold');
        end
    end
end
