%% TEST_RC_WITH_NOKP — Ellenőrizzük, mit ad a Front/Rear RC, ha a kingpin bump-steer csatolást leválasztjuk (+ WheelRadius=193)!
clear; clc;
here    = fileparts(mfilename('fullpath'));
kt_dir  = fullfile(fileparts(here), 'KinematicTools');
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
addpath(fullfile(kt_dir, 'lib'));
addpath(fullfile(here, 'lib_override'), '-begin');

X_b0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'),    'Sheet', 1);
X_r0 = readcell(fullfile(opt_dir, 'Rebound_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
X_b1 = readcell(fullfile(opt_dir, 'Bump_Roll1_Steer_Result.xlsx'),    'Sheet', 1);
X_r1 = readcell(fullfile(opt_dir, 'Rebound_Roll1_Steer_Result.xlsx'), 'Sheet', 1);

% 1) Közvetlenül az OptKin megoldott pontjain teszteljük a különböző beta képleteket, hogy lássuk a tiszta RC hatást!
hdrs = cell(1, size(X_b0, 2));
for c = 1:size(X_b0, 2), if ismissing(X_b0{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X_b0{8,c})); end, end

cases = {
    'R0 Bump  S=0',   X_b0, 20;
    'R0 Bump  S=+30', X_b0, 30;
    'R0 Bump  S=-30', X_b0, 10;
    'R0 Reb   S=0',   X_r0, 20;
    'R0 Reb   S=+30', X_r0, 30;
    'R1 Bump  S=0',   X_b1, 20;
    'R1 Bump  S=+15', X_b1, 30;
    'R1 Bump  S=-15', X_b1, 10;
    'R1 Reb   S=0',   X_r1, 20;
    'R1 Reb   S=+15', X_r1, 30;
};

fprintf('%-14s | %-22s | %-22s | %-22s | %-22s\n', ...
    'Eset', 'OptKin Front RC', '5-link Rigid (beta=0)', 'No-KP-Steer (b_nokp)', '4-Link Camber (b4)');
fprintf('%s\n', repmat('-', 1, 112));

for k = 1:size(cases, 1)
    X = cases{k,2}; r = cases{k,3};
    ok_rc = [X{r,184}, X{r,185}, X{r,186}];
    rc_m = zeros(3, 3);
    for m = 1:3
        [ficL, sicL, cpL] = side_ic(X, hdrs, r, 'Front Left',  m);
        [ficR, sicR, cpR] = side_ic(X, hdrs, r, 'Front Right', m);
        nL = cross(ficL - cpL, sicL - cpL);
        nR = cross(ficR - cpR, sicR - cpR);
        nC = cross(cpR - cpL, [0 0 1]);
        rc_m(m,:) = ([nL; nR; nC] \ [dot(nL,cpL); dot(nR,cpR); dot(nC,cpL)])';
    end
    fprintf('%-14s | [%6.2f;%7.2f;%5.2f] | [%6.2f;%7.2f;%5.2f] | [%6.2f;%7.2f;%5.2f] | [%6.2f;%7.2f;%5.2f]\n', ...
        cases{k,1}, ok_rc, rc_m(1,:), rc_m(2,:), rc_m(3,:));
end

function [fic, sic, cp] = side_ic(X, hdrs, r, side, mode)
    get3 = @(nm) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', nm, side)),1)}, ...
                  X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', nm, side)),1)}, ...
                  X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', nm, side)),1)}];
    get1 = @(nm) X{r, find(strcmp(hdrs, sprintf('%s [%s]', nm, side)),1)};
    C = [get3('Upper A-Arm Chassis Fore'); get3('Upper A-Arm Chassis Aft'); ...
         get3('Lower A-Arm Chassis Fore'); get3('Lower A-Arm Chassis Aft'); get3('Tierod Chassis')];
    K = [get3('Upper A-Arm Upright'); get3('Upper A-Arm Upright'); ...
         get3('Lower A-Arm Upright'); get3('Lower A-Arm Upright'); get3('Tierod Upright')];
    cp = get3('Tire Contact Patch'); wc = get3('Wheel Center');
    toe = deg2rad(get1('Toe Angle')); cam = deg2rad(get1('Camber Angle'));
    if contains(side, 'Left')
        nw = [-sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];
    else
        nw = [ sin(toe)*cos(cam),-cos(toe)*cos(cam), -sin(cam)];
    end

    J = zeros(5,6);
    for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
    [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
    w = xi(1:3)' / xi(6); v = xi(4:6)' / xi(6);
    v_cp = v + cross(w, cp - wc);

    if mode == 1
        N2 = v_cp;
    elseif mode == 2
        kp = (K(1,:) - K(3,:)) / norm(K(1,:) - K(3,:));
        b_nokp = -dot(w, kp) * dot(cross(kp, cp - wc), nw);
        N2 = v_cp + b_nokp * nw;
    else
        n_uca = cross(K(1,:)-C(1,:), C(2,:)-C(1,:)); n_uca = n_uca/norm(n_uca);
        n_lca = cross(K(3,:)-C(3,:), C(4,:)-C(3,:)); n_lca = n_lca/norm(n_lca);
        L4_dir = cross(n_uca, n_lca); L4_dir = L4_dir/norm(L4_dir);
        L4_pt = ([n_uca; n_lca; L4_dir] \ [dot(n_uca,K(1,:)); dot(n_lca,K(3,:)); 0])';
        N4 = cross(L4_pt - cp, L4_dir);
        ab4 = [v_cp', nw'] \ N4';
        b4 = ab4(2) / ab4(1);
        N2 = v_cp + b4 * nw;
    end
    fic = ([v; N2; 1 0 0] \ [dot(v,wc); dot(N2,cp); cp(1)])';
    sic = ([v; N2; 0 1 0] \ [dot(v,wc); dot(N2,cp); cp(2)])';
end
