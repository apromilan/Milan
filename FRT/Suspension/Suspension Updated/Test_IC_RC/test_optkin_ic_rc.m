%% TEST_OPTKIN_IC_RC — OptimumKinematics Front IC, Side IC és Roll Center visszafejtése
% Közvetlenül az OptKin által exportált gömbcsukló-koordinátákból számoljuk
% az 5 rúd 5x6 kényszer-Jakobi mátrixának nullterét (pillanatnyi csavartengely,
% véges differencia nélkül), és összevetjük az OptKin saját eredményeivel!

clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
files = {
    'Bump_Roll0_Steer_Result.xlsx',    [20, 30, 10];
    'Rebound_Roll0_Steer_Result.xlsx', [20, 30, 10];
    'Bump_Roll1_Steer_Result.xlsx',    [20, 30, 10];
    'Rebound_Roll1_Steer_Result.xlsx', [20, 30, 10];
};

% Ellenőrizzük a csatlakozási pont oszlopokat az első fájlban
X0 = readcell(fullfile(opt_dir, files{1,1}), 'Sheet', 1);
hdrs = cell(1, size(X0, 2));
for c = 1:size(X0, 2)
    if ismissing(X0{8,c}), hdrs{c} = ''; else, hdrs{c} = char(string(X0{8,c})); end
end

find_xyz = @(pat) [find(strcmp(hdrs, [pat ' X [Front Left]']),1), ...
                   find(strcmp(hdrs, [pat ' Y [Front Left]']),1), ...
                   find(strcmp(hdrs, [pat ' Z [Front Left]']),1)];
find_xyz_side = @(pat, side) [find(strcmp(hdrs, sprintf('%s X [%s]', pat, side)),1), ...
                              find(strcmp(hdrs, sprintf('%s Y [%s]', pat, side)),1), ...
                              find(strcmp(hdrs, sprintf('%s Z [%s]', pat, side)),1)];

% Listázunk minden Front Left pontot (X koordináta)
fprintf('--- Front Left pont csatornák ---\n');
for c = 2:60
    if endsWith(hdrs{c}, 'X [Front Left]')
        fprintf('  C%d: %s\n', c, hdrs{c});
    end
end

%% Teszt: 5x6 Jakobi nulltér a Bump_Roll0 Steer=0 (R20) és Steer=+30 (R30) állapotban
for fi = 1:size(files, 1)
    X = readcell(fullfile(opt_dir, files{fi,1}), 'Sheet', 1);
    rows = files{fi, 2};
    fprintf('\n================ %s ================\n', files{fi,1});
    for r = rows
        [C_L, K_L, cpL, wcL, ok_ficL, ok_sicL] = extract_side(X, hdrs, r, 'Front Left');
        [C_R, K_R, cpR, wcR, ok_ficR, ok_sicR] = extract_side(X, hdrs, r, 'Front Right');
        ok_rc = [X{r,184}, X{r,185}, X{r,186}];

        % 5x6 Jakobi nulltér -> pontos 3D pillanatnyi csavar (w, v_cp)
        [wL, vcpL, ficL_2d, sicL_2d, ficL_3d, sicL_3d, ia_ptL, ia_dirL] = screw_ic(C_L, K_L, cpL);
        [wR, vcpR, ficR_2d, sicR_2d, ficR_3d, sicR_3d, ia_ptR, ia_dirR] = screw_ic(C_R, K_R, cpR);

        % Roll Center jelöltek:
        % (A) 2D elölnézeti egyenesek (CP -> fic_2d, ahol v_cp_y/v_cp_z merőleges)
        rc_A = rc_from_2d_vel(cpL, vcpL, cpR, vcpR);
        % (B) 3D síkok (CP, ia_pt, ia_dir) metszésvonala x = mean(cpL(1), cpR(1))-nél
        rc_B = rc_from_3d_planes(cpL, ia_ptL, ia_dirL, cpR, ia_ptR, ia_dirR);
        % (C) 2D CP -> ficL_3d és CP -> ficR_3d metszéspontja (Y-Z síkban)
        rc_C = rc_from_2d_ics(cpL, ficL_3d, cpR, ficR_3d);
        % (D) 3D síkok (CP, w, v_cp) -> sík normálisa n = v_cp! Metszésvonal x = x_avg-nél!
        rc_D = rc_from_vel_planes(cpL, vcpL, cpR, vcpR);
        % (E) 3D síkok (CP, v_cp) -> legközelebbi pont a két CP-n átmenő egyeneshez / y-z metszés
        %     (megjegyzés: vcpL merőleges a mozgás síkjára -> vcpL . (P - cpL) = 0!)

        fprintf('Row %d (Steer=%.1f deg):\n', r, X{r,471});
        fprintf('  OptKin FrontIC_L : [%.3f; %.3f; %.3f]\n', ok_ficL);
        fprintf('  Jac-2D FrontIC_L : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', ficL_2d, norm(ficL_2d - ok_ficL));
        fprintf('  Jac-3D FrontIC_L : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', ficL_3d, norm(ficL_3d - ok_ficL));
        fprintf('  OptKin SideIC_L  : [%.3f; %.3f; %.3f]\n', ok_sicL);
        fprintf('  Jac-2D SideIC_L  : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', sicL_2d, norm(sicL_2d - ok_sicL));
        fprintf('  Jac-3D SideIC_L  : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', sicL_3d, norm(sicL_3d - ok_sicL));
        fprintf('  OptKin Front RC  : [%.3f; %.3f; %.3f]\n', ok_rc);
        fprintf('  RC(A) 2D v_cp    : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', rc_A, norm(rc_A - ok_rc));
        fprintf('  RC(B) 3D IA-pln  : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', rc_B, norm(rc_B - ok_rc));
        fprintf('  RC(C) 2D fic_3d  : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', rc_C, norm(rc_C - ok_rc));
        fprintf('  RC(D) 3D v_cp-pl : [%.3f; %.3f; %.3f]  (diff=%.3f)\n', rc_D, norm(rc_D - ok_rc));
    end
end

function [C, K, cp, wc, ok_fic, ok_sic] = extract_side(X, hdrs, r, side)
    get3 = @(name) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', name, side)),1)}, ...
                    X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', name, side)),1)}, ...
                    X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', name, side)),1)}];
    u_cf = get3('Upper A-Arm Chassis Fore');
    u_ca = get3('Upper A-Arm Chassis Aft');
    u_u  = get3('Upper A-Arm Upright');
    l_cf = get3('Lower A-Arm Chassis Fore');
    l_ca = get3('Lower A-Arm Chassis Aft');
    l_u  = get3('Lower A-Arm Upright');
    t_c  = get3('Tierod Chassis');
    t_u  = get3('Tierod Upright');

    C = [u_cf; u_ca; l_cf; l_ca; t_c];
    K = [u_u;  u_u;  l_u;  l_u;  t_u];
    cp = get3('Tire Contact Patch');
    wc = get3('Wheel Center');
    ok_fic = get3('Front View Instantaneous Center');
    ok_sic = get3('Side View Instantaneous Center');
end

function [w, vcp, fic_2d, sic_2d, fic_3d, sic_3d, ia_pt, ia_dir] = screw_ic(C, K, cp)
    % 5x6 kényszer-Jakobi a CP pontra redukálva:
    % u_i . (v_cp + w x (K_i - cp)) = 0  =>  ((K_i - cp) x u_i) . w + u_i . v_cp = 0
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:);
        u = u / norm(u);
        r = K(i,:) - cp;
        J(i, 1:3) = cross(r, u);
        J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6);
    if xi(6) < 0, xi = -xi; end  % pozitív felfelé (z) irányú sebesség
    w   = xi(1:3)';
    vcp = xi(4:6)';

    % 1) 2D vetített sebességből (v_cp_y, v_cp_z és w_x):
    %    v_y(y,z) = vcp(2) - w_x*(z - cp_z) = 0  => z_ic = cp_z + vcp(2)/w_x
    %    v_z(y,z) = vcp(3) + w_x*(y - cp_y) = 0  => y_ic = cp_y - vcp(3)/w_x
    fic_2d = [cp(1), cp(2) - vcp(3)/w(1), cp(3) + vcp(2)/w(1)];
    sic_2d = [cp(1) + vcp(3)/w(2), cp(2), cp(3) - vcp(1)/w(2)];

    % 2) 3D pillanatnyi csavartengely (Instantaneous Screw Axis):
    %    w x r + v_perp = 0  =>  r_0 = (w x vcp) / ||w||^2
    w2 = dot(w, w);
    ia_dir = w / sqrt(w2);
    ia_pt  = cp + cross(w, vcp) / w2;
    %    Metszéspont x = cp(1) síkkal (Front View) és y = cp(2) síkkal (Side View):
    t_f = (cp(1) - ia_pt(1)) / ia_dir(1);
    fic_3d = ia_pt + t_f * ia_dir;
    t_s = (cp(2) - ia_pt(2)) / ia_dir(2);
    sic_3d = ia_pt + t_s * ia_dir;
end

function rc = rc_from_2d_vel(cpL, vL, cpR, vR)
    % A 2D elölnézeti sebességre (v_y, v_z) merőleges egyenesek: v_y*(y-cp_y) + v_z*(z-cp_z) = 0
    M = [vL(2) vL(3); vR(2) vR(3)];
    yz = M \ [vL(2)*cpL(2) + vL(3)*cpL(3); vR(2)*cpR(2) + vR(3)*cpR(3)];
    rc = [0.5*(cpL(1)+cpR(1)), yz(1), yz(2)];
end

function rc = rc_from_2d_ics(cpL, icL, cpR, icR)
    mL = (icL(3) - cpL(3)) / (icL(2) - cpL(2));
    mR = (icR(3) - cpR(3)) / (icR(2) - cpR(2));
    yz = [mL -1; mR -1] \ [mL*cpL(2) - cpL(3); mR*cpR(2) - cpR(3)];
    rc = [0.5*(cpL(1)+cpR(1)), yz(1), yz(2)];
end

function rc = rc_from_3d_planes(cpL, ptL, dirL, cpR, ptR, dirR)
    NL = cross(dirL, ptL - cpL); NL = NL / norm(NL);
    NR = cross(dirR, ptR - cpR); NR = NR / norm(NR);
    d = cross(NL, NR); d = d / norm(d);
    P0 = (pinv([NL; NR]) * [dot(NL, cpL); dot(NR, cpR)])';
    x_rc = 0.5 * (cpL(1) + cpR(1));
    rc = P0 + ((x_rc - P0(1)) / d(1)) * d;
end

function rc = rc_from_vel_planes(cpL, vL, cpR, vR)
    % A v_cp-re merőleges 3D síkok: vL . (P - cpL) = 0 és vR . (P - cpR) = 0
    NL = vL / norm(vL);
    NR = vR / norm(vR);
    d = cross(NL, NR); d = d / norm(d);
    P0 = (pinv([NL; NR]) * [dot(NL, cpL); dot(NR, cpR)])';
    x_rc = 0.5 * (cpL(1) + cpR(1));
    rc = P0 + ((x_rc - P0(1)) / d(1)) * d;
end
