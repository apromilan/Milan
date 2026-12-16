function kt_draw_axle_state(ax, res, iz, ir, iroll, istate)
%KT_DRAW_AXLE_STATE Egy tengely (bal + jobb oldal) vonalas 3D rajza egy állapotban:
%   lengőkarok / linkek, rocker, damper, stabilizátor, kerekek, kontaktfoltok,
%   elölnézeti IC-k és a roll center. ax: tengely vagy kt_scene.
%
%   Két mód:
%   (a) egész racs-index: kt_draw_axle_state(ax, res, iz, ir, iroll)
%       -> a pontos racspont adatait indexeli ki (veglegesitett allapot).
%   (b) interpolalt allapot: kt_draw_axle_state(ax, res, iz, ir, iroll, istate)
%       -> az istate struktubol olvassa az elore interpolalt adatokat (huzas kozben,
%          sima mozgas). istate mezoi: P_L, P_R [nP 3]; n_L, n_R [3 1] egysegnormalok;
%          arb [6 3] vagy []; rc [1 3] roll center; D_L, D_R [1 3] droplink pontok vagy [].

    spec = res.draw; st = res.settings;
    has_istate = nargin >= 6 && ~isempty(istate);
    sides = {res.L, res.R};
    for k = 1:2
        S = sides{k};
        if has_istate
            if k == 1, P = istate.P_L; else, P = istate.P_R; end
        else
            P = S.positions(:, :, iz, ir, iroll);
        end
        for q = 1:numel(spec.axle_lines)
            L = spec.axle_lines(q);
            kt_gplot3(ax, P(L.idx, 1), P(L.idx, 2), P(L.idx, 3), '-', 'Color', L.color, 'LineWidth', L.width);
        end
        for q = 1:numel(spec.axle_scatter)
            sc = spec.axle_scatter(q);
            kt_gscatter(ax, P(sc.idx, 1), P(sc.idx, 2), P(sc.idx, 3), sc.size, sc.color);
        end
        D = [];
        if res.has_arb
            if has_istate
                if k == 1, D = istate.D_L; else, D = istate.D_R; end
            else
                Parb = reshape(res.arb_hist(iz, ir, iroll, :, :), 6, 3);
                D = Parb(1 + 3*(k - 1), :);
            end
        end
        kt_draw_rocker(ax, P(spec.rocker_rows, :), D);
        if has_istate
            if k == 1, n = istate.n_L; else, n = istate.n_R; end
        else
            Rm = reshape(S.R_hist(iz, ir, iroll, :, :), 3, 3);
            n = Rm * S.initial_normal; n = n / norm(n);
        end
        kt_draw_tire_simple(ax, P(spec.wc, :), n, st.wheel_radius, st.tire_width, st.tire_alpha, st.rim_diameter);
        if has_istate
            if k == 1, cp = istate.cp_L; else, cp = istate.cp_R; end
            if k == 1, fic = istate.fic_L; else, fic = istate.fic_R; end
        else
            cp = reshape(S.contact_patch(iz, ir, iroll, :), 1, 3);
            fic = reshape(S.front_ic(iz, ir, iroll, :), 1, 3);
        end
        kt_gplot3(ax, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'y', 'MarkerSize', 12);
        kt_draw_ic_line(ax, cp, fic, [1 0 0]);
    end
    if res.has_arb
        if has_istate
            Parb_all = istate.arb;
        else
            Parb_all = reshape(res.arb_hist(iz, ir, iroll, :, :), 6, 3);
        end
        if ~isempty(Parb_all)
            kt_draw_arb(ax, Parb_all);
        end
    end
    if has_istate
        rc = istate.rc;
    else
        rc = reshape(res.roll_center(iz, ir, iroll, :), 1, 3);
    end
    kt_gplot3(ax, rc(1), rc(2), rc(3), 'p', 'MarkerFaceColor', 'm', 'MarkerEdgeColor', 'k', 'MarkerSize', 16);
    kt_gplot3(ax, [rc(1) rc(1)], [rc(2) rc(2)], [0 rc(3)], 'm--', 'LineWidth', 1.5);
end
