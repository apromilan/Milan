%% TEST_OPTKIN_IC_DISCOVERY — Pontosan milyen 2 egyenletet elégít ki az OptKin FrontIC és SideIC?
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
X0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
X1 = readcell(fullfile(opt_dir, 'Bump_Roll1_Steer_Result.xlsx'), 'Sheet', 1);
Xr0 = readcell(fullfile(opt_dir, 'Rebound_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X0, 2));
for c = 1:size(X0, 2)
    if ismissing(X0{8,c}), hdrs{c} = ''; else, hdrs{c} = char(string(X0{8,c})); end
end

cases = {X0, 20, 'B0 S=0'; X0, 30, 'B0 S=+30'; X0, 10, 'B0 S=-30'; Xr0, 20, 'R0 S=0'; X1, 20, 'B1 S=0'};
for k = 1:size(cases, 1)
    X = cases{k,1}; r = cases{k,2}; lbl = cases{k,3};
    [C, K, cp, wc, fic, sic, n_w] = extract_side(X, hdrs, r, 'Front Left');

    % 5x6 Jakobi a WC-re
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:); u = u / norm(u);
        J(i, 1:3) = cross(K(i,:) - wc, u);
        J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    w = xi(1:3)'; v_wc = xi(4:6)';

    % Ellenőrizzük, mely pontok sebessége merőleges a FrontIC-re és SideIC-re!
    v_ubj = v_wc + cross(w, K(1,:) - wc);
    v_lbj = v_wc + cross(w, K(3,:) - wc);
    v_cp  = v_wc + cross(w, cp - wc);

    % 1) v_wc merőlegessége:
    d_wc_f = dot(v_wc, fic - wc) / (norm(v_wc)*norm(fic - wc));
    d_wc_s = dot(v_wc, sic - wc) / (norm(v_wc)*norm(sic - wc));

    % 2) Mi van, ha a 3D sebesség-komponenseket vetítjük Y-Z-be / X-Z-be?
    %    Y-Z síkban: v_wc(2)*(fic(2)-wc(2)) + v_wc(3)*(fic(3)-wc(3))
    d2_wc_f = (v_wc(2)*(fic(2)-wc(2)) + v_wc(3)*(fic(3)-wc(3))) / (hypot(v_wc(2),v_wc(3))*hypot(fic(2)-wc(2),fic(3)-wc(3)));
    d2_wc_s = (v_wc(1)*(sic(1)-wc(1)) + v_wc(3)*(sic(3)-wc(3))) / (hypot(v_wc(1),v_wc(3))*hypot(sic(1)-wc(1),sic(3)-wc(3)));

    % 3) Szögsebesség a keréktengely (n_w) változásából!
    %    dn_w = w x n_w; a keréksík (n_w) effektív szögsebessége a kerék-forgás (spin) nélkül:
    %    w_wheel = cross(n_w, dn_w) = w - dot(w, n_w)*n_w  (MERT A KERÉK FOROGHAT A SAJÁT TENGELYE KÖRÜL!)
    dn_w = cross(w, n_w);
    w_eff = cross(n_w, dn_w);  % = w - (w . n_w) * n_w !!

    %    TESZT: FrontIC és SideIC a w_eff-fel (WC pontból, x=cp(1) illetve y=cp(2) síkban)!!
    %    v_eff(P) = v_wc + w_eff x (P - wc)
    %    Front view (v_y=0, v_z=0 @ x=cp(1)):
    y_f_eff = wc(2) + (-v_wc(3) + w_eff(2)*(cp(1) - wc(1))) / w_eff(1);
    z_f_eff = wc(3) + ( v_wc(2) + w_eff(3)*(cp(1) - wc(1))) / w_eff(1);
    fic_eff = [cp(1), y_f_eff, z_f_eff];

    %    Side view (v_x=0, v_z=0 @ y=cp(2)):
    x_s_eff = wc(1) + ( v_wc(3) + w_eff(1)*(cp(2) - wc(2))) / w_eff(2);
    z_s_eff = wc(3) + (-v_wc(1) + w_eff(3)*(cp(2) - wc(2))) / w_eff(2);
    sic_eff = [x_s_eff, cp(2), z_s_eff];

    %    És a valódi 2D camber-rate (d_camber = -dn_w(3) / cos(camber)):
    %    y_ic = wc(2) - v_wc(3) / w_eff(1); z_ic = wc(3) + v_wc(2) / w_eff(1)
    fic_eff2 = [cp(1), wc(2) - v_wc(3)/w_eff(1), wc(3) + v_wc(2)/w_eff(1)];
    sic_eff2 = [wc(1) + v_wc(3)/w(2), cp(2), wc(3) - v_wc(1)/w(2)];

    fprintf('\n=== %s ===\n', lbl);
    fprintf('  dot3(v_wc, fic-wc)=%.6f | dot2_YZ(v_wc, fic-wc)=%.6f\n', d_wc_f, d2_wc_f);
    fprintf('  dot3(v_wc, sic-wc)=%.6f | dot2_XZ(v_wc, sic-wc)=%.6f\n', d_wc_s, d2_wc_s);
    fprintf('  OptKin FrontIC : [%8.3f; %10.3f; %8.3f]\n', fic);
    fprintf('  w_eff  FrontIC : [%8.3f; %10.3f; %8.3f] diff=%.4f\n', fic_eff, norm(fic_eff - fic));
    fprintf('  w_eff2 FrontIC : [%8.3f; %10.3f; %8.3f] diff=%.4f\n', fic_eff2, norm(fic_eff2 - fic));
    fprintf('  OptKin SideIC  : [%8.3f; %10.3f; %8.3f]\n', sic);
    fprintf('  w_eff  SideIC  : [%8.3f; %10.3f; %8.3f] diff=%.4f\n', sic_eff, norm(sic_eff - sic));
    fprintf('  w_eff2 SideIC  : [%8.3f; %10.3f; %8.3f] diff=%.4f\n', sic_eff2, norm(sic_eff2 - sic));
end

function [C, K, cp, wc, ok_fic, ok_sic, n_w] = extract_side(X, hdrs, r, side)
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
    cam = deg2rad(X{r, find(strcmp(hdrs, sprintf('Camber Angle [%s]', side)),1)});
    toe = deg2rad(X{r, find(strcmp(hdrs, sprintf('Toe Angle [%s]', side)),1)});
    % Bal oldalon +toe = toe-in (kerék eleje jobbra/-Y felé), +camber = teteje kifelé (+Y)
    % Kerék külső normál (+Y):
    n_w = [sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];
    if contains(side, 'Right')
        n_w = [-sin(toe)*cos(cam), -cos(toe)*cos(cam), -sin(cam)];
    end
    n_w = n_w / norm(n_w);
end
