%% TEST_OPTKIN_EXACT — Teszteljük, pontosan melyik képlet adja 0.000 mm-re
% az OptKin Front IC-t, Side IC-t és Kinematic Roll Centert!

clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
X0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
X1 = readcell(fullfile(opt_dir, 'Bump_Roll1_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X0, 2));
for c = 1:size(X0, 2)
    if ismissing(X0{8,c}), hdrs{c} = ''; else, hdrs{c} = char(string(X0{8,c})); end
end

%% 1. TESZT: Ha az OptKin saját FrontIC_L és FrontIC_R pontjait használjuk,
%  melyik RC képlet adja 0.000 mm-re az OptKin Front RC-t?!
fprintf('=== 1. TESZT: RC az OptKin saját FrontIC_L / FrontIC_R pontjaiból ===\n');
cases = {X0, 20, 'B0 S=0'; X0, 30, 'B0 S=+30'; X0, 10, 'B0 S=-30'; X1, 20, 'B1 S=0'; X1, 30, 'B1 S=+15'; X1, 10, 'B1 S=-15'};
for k = 1:size(cases, 1)
    X = cases{k,1}; r = cases{k,2}; lbl = cases{k,3};
    [C_L, K_L, cpL, wcL, ficL, sicL] = extract_side(X, hdrs, r, 'Front Left');
    [C_R, K_R, cpR, wcR, ficR, sicR] = extract_side(X, hdrs, r, 'Front Right');
    ok_rc = [X{r,184}, X{r,185}, X{r,186}];

    % (1a) 2D Y-Z metszés (CP_L -> ficL, CP_R -> ficR), X a CP_L-CP_R egyenesről!
    mL = (ficL(3) - cpL(3)) / (ficL(2) - cpL(2));
    mR = (ficR(3) - cpR(3)) / (ficR(2) - cpR(2));
    yz = [mL -1; mR -1] \ [mL*cpL(2) - cpL(3); mR*cpR(2) - cpR(3)];
    t_x = (yz(1) - cpL(2)) / (cpR(2) - cpL(2));
    rc_1a = [cpL(1) + t_x*(cpR(1) - cpL(1)), yz(1), yz(2)];

    % (1b) 3D síkok: bal sík = (CP_L, ficL, sicL), jobb sík = (CP_R, ficR, sicR)
    %      metszésvonaluk döféspontja a (CP_L, CP_R, [0 0 1]) függőleges síkkal!
    nL = cross(ficL - cpL, sicL - cpL); nL = nL / norm(nL);
    nR = cross(ficR - cpR, sicR - cpR); nR = nR / norm(nR);
    nCP = cross(cpR - cpL, [0 0 1]);    nCP = nCP / norm(nCP);
    rc_1b = ([nL; nR; nCP] \ [dot(nL, cpL); dot(nR, cpR); dot(nCP, cpL)])';

    % (1c) 3D síkok: (CP_L, ficL, sicL) ∩ (CP_R, ficR, sicR) ∩ (x = mean(cpL(1),cpR(1)))
    rc_1c = ([nL; nR; 1 0 0] \ [dot(nL, cpL); dot(nR, cpR); 0.5*(cpL(1)+cpR(1))])';

    fprintf('%-9s | OptKin=[%8.3f; %8.3f; %8.3f]\n', lbl, ok_rc);
    fprintf('          | 1a(2D+CPline)=[%8.3f; %8.3f; %8.3f] diff=%.4f\n', rc_1a, norm(rc_1a - ok_rc));
    fprintf('          | 1b(3D+CPpln) =[%8.3f; %8.3f; %8.3f] diff=%.4f\n', rc_1b, norm(rc_1b - ok_rc));
    fprintf('          | 1c(3D+x_avg) =[%8.3f; %8.3f; %8.3f] diff=%.4f\n', rc_1c, norm(rc_1c - ok_rc));
end

%% 2. TESZT: Miért adott a 5x6 Jakobi más FrontIC_L-t?
%  Nézzük meg a 5x6 Jakobi nullterét a WC-re, a CP-re, és ellenőrizzük
%  a valós UBJ/LBJ/TieRod sebességeket!
fprintf('\n=== 2. TESZT: FrontIC_L oknyomozás (B0 S=0, R20) ===\n');
[C_L, K_L, cpL, wcL, ficL, sicL] = extract_side(X0, hdrs, 20, 'Front Left');
% Jakobi a WC pontra:
J = zeros(5, 6);
for i = 1:5
    u = K_L(i,:) - C_L(i,:); u = u / norm(u);
    J(i, 1:3) = cross(K_L(i,:) - wcL, u);
    J(i, 4:6) = u;
end
[~, ~, V] = svd(J);
xi = V(:, 6); if xi(6) < 0, xi = -xi; end
w = xi(1:3)'; v_wc = xi(4:6)';
v_cp_rigid = v_wc + cross(w, cpL - wcL);

fprintf('w          = [%.6f, %.6f, %.6f]\n', w);
fprintf('v_wc       = [%.6f, %.6f, %.6f]\n', v_wc);
fprintf('v_cp_rigid = [%.6f, %.6f, %.6f]\n', v_cp_rigid);

% Hol metszi a WC-n és CP-n átmenő sebességre merőleges egyeneseket?
% OptKin FrontIC_L: [-3.902; -2151.336; 154.243]
% Ellenőrizzük a vektort (ficL - cpL) és (ficL - wcL) a sebességekkel!
d_cp = ficL - cpL; d_cp = d_cp / norm(d_cp);
d_wc = ficL - wcL; d_wc = d_wc / norm(d_wc);
fprintf('dot(v_cp_rigid, ficL-cpL) = %.6f (0 lenne ha merőleges!)\n', dot(v_cp_rigid/norm(v_cp_rigid), d_cp));
fprintf('dot(v_wc,       ficL-wcL) = %.6f (0 lenne ha merőleges!)\n', dot(v_wc/norm(v_wc), d_wc));

% Nézzük meg a 4 lengőkar-rúd (tie rod NÉLKÜL) 4x6 terét!
% És nézzük meg a valós d(CP)/dz vs d(WC)/dz irányát!
% Számoljuk ki a valós d(camber)/dz, d(wc)/dz, d(cp)/dz-t a 5-rúd Jakobi-ból:
% Ha a keréktengely n_wheel = [0 1 0] (statikusan), akkor d(n_wheel)/dt = w x n_wheel!
% A kerék alsó pontja (contact patch) a gumi sugara R mentén:
%   cp = wc - R * u_down, ahol u_down = [0 0 1] - (n_w(3))*n_w (normalizálva)
%   Ezért v_cp_tire != v_cp_rigid! Számoljuk ki v_cp_tire-t!
R_tire = norm(wcL - cpL);
n_w = [0 1 0]; % közelítés, pontosan az OptKin camber/toe-ból:
cam = deg2rad(X0{20, find(strcmp(hdrs,'Camber Angle [Front Left]'),1)});
toe = deg2rad(X0{20, find(strcmp(hdrs,'Toe Angle [Front Left]'),1)});
% Keréknormál közelítés
n_w = [sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];
n_w = n_w / norm(n_w);
dn_w = cross(w, n_w);
% u_down = e_z - (e_z.n_w)*n_w, |u_down| = sqrt(1 - n_w(3)^2)
ez = [0 0 1];
u_d = ez - n_w(3)*n_w; L_d = norm(u_d); u_dn = u_d / L_d;
du_d = -dn_w(3)*n_w - n_w(3)*dn_w;
du_dn = (du_d - dot(du_d, u_dn)*u_dn) / L_d;
v_cp_tire = v_wc - R_tire * du_dn;
fprintf('v_cp_tire  = [%.6f, %.6f, %.6f]\n', v_cp_tire);
fprintf('dot(v_cp_tire,  ficL-cpL) = %.6f\n', dot(v_cp_tire/norm(v_cp_tire), d_cp));

% És mi van, ha a felső és alsó gömbcsukló (UBJ, LBJ) 2D elölnézeti
% sebességéből (v_ubj, v_lbj merőlegeseinek metszése) számoljuk a Front IC-t?!
v_ubj = v_wc + cross(w, K_L(1,:) - wcL);
v_lbj = v_wc + cross(w, K_L(3,:) - wcL);
M_bj = [v_ubj(2) v_ubj(3); v_lbj(2) v_lbj(3)];
yz_bj = M_bj \ [v_ubj(2)*K_L(1,2) + v_ubj(3)*K_L(1,3); v_lbj(2)*K_L(3,2) + v_lbj(3)*K_L(3,3)];
fprintf('UBJ/LBJ 2D vel perp IC    = [%.3f; %.3f; %.3f]\n', cpL(1), yz_bj(1), yz_bj(2));

% És mi van, ha a 3D lengőkar-tengelyek (UCA pivot axis, LCA pivot axis) és UBJ/LBJ?
% A felső lengőkar síkja (C1,C2,K1) és alsó lengőkar síkja (C3,C4,K3) metszésvonala:
nU = cross(C_L(2,:)-C_L(1,:), K_L(1,:)-C_L(1,:)); nU = nU/norm(nU);
nL = cross(C_L(4,:)-C_L(3,:), K_L(3,:)-C_L(3,:)); nL = nL/norm(nL);
d_UL = cross(nU, nL); d_UL = d_UL / norm(d_UL);
P_UL = (pinv([nU; nL]) * [dot(nU, K_L(1,:)); dot(nL, K_L(3,:))])';
% Metszés x = cpL(1)-nél:
fic_UL = P_UL + ((cpL(1) - P_UL(1)) / d_UL(1)) * d_UL;
fprintf('UCA∩LCA plane line @x=cp  = [%.3f; %.3f; %.3f]\n', fic_UL);

% És mi van, ha a 2D elölnézeti (Y-Z) vetületét metsszük a felső és alsó
% lengőkar középvonalának (midpoint(C1,C2)->K1 és midpoint(C3,C4)->K3)?
mU = 0.5*(C_L(1,:) + C_L(2,:));
mL = 0.5*(C_L(3,:) + C_L(4,:));
du = K_L(1,:) - mU; dl = K_L(3,:) - mL;
t_2d = [du(2) -dl(2); du(3) -dl(3)] \ [mL(2)-mU(2); mL(3)-mU(3)];
fic_mid = [cpL(1), mU(2)+t_2d(1)*du(2), mU(3)+t_2d(1)*du(3)];
fprintf('2D mid-arm lines IC       = [%.3f; %.3f; %.3f]\n', fic_mid);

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
