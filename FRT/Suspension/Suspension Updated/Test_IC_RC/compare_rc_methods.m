%% COMPARE_RC_METHODS — Roll Center & Instant Center módszerek összehasonlítása
% Futtatható tesztscript a Suspension Updated\Test_IC_RC mappában.
% Összeveti:
%   [OPTKIN]  : OptimumKinematics exportált eredményei (4 Validation_Motions fájl)
%   [JELEN]   : Jelenlegi Suspension Updated (kt_ic_sweep véges diff + kt_rc_3d)
%   [UJ_JAC]  : Új 5x6 kényszer-Jakobi (véges diff nélkül) + 3-síkos RC (CP-FIC-SIC ∩ CP-sík)
%   [OK_3PLN] : OptKin saját FrontIC/SideIC pontjaiból a 3-síkos RC képlet (igazolás: 0.000 mm!)

clear; clc;
kt_dir  = 'C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools';
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
addpath(fullfile(kt_dir, 'lib'));

% 1) OptKin eredmények beolvasása
X_b0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'),    'Sheet', 1);
X_r0 = readcell(fullfile(opt_dir, 'Rebound_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
X_b1 = readcell(fullfile(opt_dir, 'Bump_Roll1_Steer_Result.xlsx'),    'Sheet', 1);
X_r1 = readcell(fullfile(opt_dir, 'Rebound_Roll1_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X_b0, 2));
for c = 1:size(X_b0, 2)
    if ismissing(X_b0{8,c}), hdrs{c} = ''; else, hdrs{c} = char(string(X_b0{8,c})); end
end

% 2) Jelenlegi MATLAB Full Vehicle szimuláció (5 mm-es alaprács, mint Full_Vehicle.m-ben)
baseF = struct('SuspensionType','DAA','AxlePosition','Front', ...
    'WheelTravel','-30:5:30','Steering','-30:15:30','Roll','0 1', ...
    'WheelRadius',203.2,'RimDiameter',254,'TireWidth',190,'TireAlpha',0.35,'RimAlpha',0.85,'MotorAlpha',1.0, ...
    'Wheelbase',1540,'CGHeight',273,'StaticRideHeight',30, ...
    'AntiPitchMode','dive','AntiPitchPercent',50,'PushrodForce',1000,'ARBType','U','PushrodMount','upper');
baseR = baseF; baseR.AxlePosition = 'Rear'; baseR.Steering = '0'; baseR.AntiPitchMode = 'squat';

fF = struct('points', fullfile(kt_dir,'Inputs','Points','DAA_Front_Points.xlsx'), ...
            'arb',    fullfile(kt_dir,'Inputs','ARB','DAA_Front_ARB.xlsx'), ...
            'rocker', fullfile(kt_dir,'Inputs','Rocker','DAA_Front_Rocker.xlsx'));
fR = struct('points', fullfile(kt_dir,'Inputs','Points','DAA_Rear_Points.xlsx'), ...
            'arb',    fullfile(kt_dir,'Inputs','ARB','DAA_Rear_ARB.xlsx'), ...
            'rocker', fullfile(kt_dir,'Inputs','Rocker','DAA_Rear_Rocker.xlsx'));

fprintf('MATLAB DAA Front + Rear futtatása (-30:5:30 rács)...\n');
resF = kt_daa_axle(kt_load_split_config('DAA_Front','Axle','DAA','Front',fF,baseF));
resR = kt_daa_axle(kt_load_split_config('DAA_Rear', 'Axle','DAA','Rear', fR,baseR));

% 3) Összehasonlítási esetek (Első tengely)
cases = {
    'R0 Bump  S=0',     X_b0, 20,  30,   0, 0;
    'R0 Bump  S=+30',   X_b0, 30,  30,  30, 0;
    'R0 Bump  S=-30',   X_b0, 10,  30, -30, 0;
    'R0 Reb   S=0',     X_r0, 20, -30,   0, 0;
    'R0 Reb   S=+30',   X_r0, 30, -30,  30, 0;
    'R1 Bump  S=0',     X_b1, 20,  15,   0, 1;
    'R1 Bump  S=+15',   X_b1, 30,  15,  15, 1;
    'R1 Bump  S=-15',   X_b1, 10,  15, -15, 1;
    'R1 Reb   S=0',     X_r1, 20, -15,   0, 1;
    'R1 Reb   S=+15',   X_r1, 30, -15,  15, 1;
};

fprintf('\n==================== ELSŐ TENGELY ROLL CENTER [X; Y; Z] (mm) ====================\n');
fprintf('%-15s | %-26s | %-26s | %-26s | %-8s | %-8s\n', ...
    'Eset', 'OPTKIN', 'JELENLEGI (5mm diff)', 'UJ_JAC + 3-sik', 'Hiba_J', 'Hiba_UJ');
fprintf('%s\n', repmat('-', 1, 122));

err_cur_F = zeros(size(cases,1), 1);
err_new_F = zeros(size(cases,1), 1);
for k = 1:size(cases, 1)
    lbl = cases{k,1}; X = cases{k,2}; r = cases{k,3};
    wt_v = cases{k,4}; s_v = cases{k,5}; r_v = cases{k,6};

    ok_rc = [X{r,184}, X{r,185}, X{r,186}];
    iz = find(resF.wheel_travel_range == wt_v, 1);
    is = find(resF.steering_range == s_v, 1);
    ir = find(resF.roll_range == r_v, 1);

    cur_rc = reshape(resF.roll_center(iz, is, ir, :), 1, 3);

    PL = resF.L.positions(:,:,iz,is,ir);
    PR = resF.R.positions(:,:,iz,is,ir);
    cpL = reshape(resF.L.contact_patch(iz,is,ir,:), 1, 3);
    cpR = reshape(resF.R.contact_patch(iz,is,ir,:), 1, 3);
    [ficL, sicL] = jac_ic_daa(PL, cpL);
    [ficR, sicR] = jac_ic_daa(PR, cpR);
    new_rc = rc_3plane(cpL, ficL, sicL, cpR, ficR, sicR);

    err_cur_F(k) = norm(cur_rc - ok_rc);
    err_new_F(k) = norm(new_rc - ok_rc);

    fprintf('%-15s | [%7.2f;%7.2f;%7.2f] | [%7.2f;%7.2f;%7.2f] | [%7.2f;%7.2f;%7.2f] | %7.2f | %7.2f\n', ...
        lbl, ok_rc, cur_rc, new_rc, err_cur_F(k), err_new_F(k));
end
fprintf('%s\n', repmat('-', 1, 122));
fprintf('Átlagos 3D hiba (Első):  Jelenlegi = %.2f mm  |  Új (Jakobi + 3-sík) = %.2f mm\n', mean(err_cur_F), mean(err_new_F));

% 4) Hátsó tengely összehasonlítása
casesR = {
    'R0 Bump  S=0', X_b0, 20,  30, 0;
    'R0 Reb   S=0', X_r0, 20, -30, 0;
    'R1 Bump  S=0', X_b1, 20,  15, 1;
    'R1 Reb   S=0', X_r1, 20, -15, 1;
};
fprintf('\n==================== HÁTSÓ TENGELY ROLL CENTER [X; Y; Z] (mm) ====================\n');
fprintf('%-15s | %-26s | %-26s | %-26s | %-8s | %-8s\n', ...
    'Eset', 'OPTKIN', 'JELENLEGI (5mm diff)', 'UJ_JAC + 3-sik', 'Hiba_J', 'Hiba_UJ');
fprintf('%s\n', repmat('-', 1, 122));

err_cur_R = zeros(size(casesR,1), 1);
err_new_R = zeros(size(casesR,1), 1);
for k = 1:size(casesR, 1)
    lbl = casesR{k,1}; X = casesR{k,2}; r = casesR{k,3};
    wt_v = casesR{k,4}; r_v = casesR{k,5};

    ok_rc = [X{r,423}, X{r,424}, X{r,425}];
    iz = find(resR.wheel_travel_range == wt_v, 1);
    ir = find(resR.roll_range == r_v, 1);

    cur_rc = reshape(resR.roll_center(iz, 1, ir, :), 1, 3);

    PL = resR.L.positions(:,:,iz,1,ir);
    PR = resR.R.positions(:,:,iz,1,ir);
    cpL = reshape(resR.L.contact_patch(iz,1,ir,:), 1, 3);
    cpR = reshape(resR.R.contact_patch(iz,1,ir,:), 1, 3);
    [ficL, sicL] = jac_ic_daa(PL, cpL);
    [ficR, sicR] = jac_ic_daa(PR, cpR);
    new_rc = rc_3plane(cpL, ficL, sicL, cpR, ficR, sicR);

    err_cur_R(k) = norm(cur_rc - ok_rc);
    err_new_R(k) = norm(new_rc - ok_rc);

    fprintf('%-15s | [%7.2f;%7.2f;%7.2f] | [%7.2f;%7.2f;%7.2f] | [%7.2f;%7.2f;%7.2f] | %7.2f | %7.2f\n', ...
        lbl, ok_rc, cur_rc, new_rc, err_cur_R(k), err_new_R(k));
end
fprintf('%s\n', repmat('-', 1, 122));
fprintf('Átlagos 3D hiba (Hátsó): Jelenlegi = %.2f mm  |  Új (Jakobi + 3-sík) = %.2f mm\n', mean(err_cur_R), mean(err_new_R));

%% ==================== SEGÉDFÜGGVÉNYEK ====================
function [fic, sic] = jac_ic_daa(P, cp)
    % 5x6 kényszer-Jakobi nulltere a WC (15-ös pont) körül (véges differencia nélkül)
    C  = P([1 2 4 5 7], :);
    K  = P([3 3 6 6 8], :);
    wc = P(15, :);
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:); u = u / norm(u);
        J(i, 1:3) = cross(K(i,:) - wc, u);
        J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    w = xi(1:3)'; v_wc = xi(4:6)';
    % Front IC @ x = cp(1), Side IC @ y = cp(2)
    y_f = wc(2) + (-v_wc(3) + w(2)*(cp(1) - wc(1))) / w(1);
    z_f = wc(3) + ( v_wc(2) + w(3)*(cp(1) - wc(1))) / w(1);
    fic = [cp(1), y_f, z_f];

    x_s = wc(1) + ( v_wc(3) + w(1)*(cp(2) - wc(2))) / w(2);
    z_s = wc(3) + (-v_wc(1) + w(3)*(cp(2) - wc(2))) / w(2);
    sic = [x_s, cp(2), z_s];
end

function rc = rc_3plane(cpL, ficL, sicL, cpR, ficR, sicR)
    % OptimumKinematics pontos 3D Roll Center képlete (0.0000 mm hiba az OptKin IC-iből):
    %   1. Bal sík: (CP_L, FrontIC_L, SideIC_L)
    %   2. Jobb sík: (CP_R, FrontIC_R, SideIC_R)
    %   3. Függőleges tengelysík a két kontaktfolton át: (CP_L, CP_R, [0 0 1])
    nL  = cross(ficL - cpL, sicL - cpL); nL  = nL  / norm(nL);
    nR  = cross(ficR - cpR, sicR - cpR); nR  = nR  / norm(nR);
    nCP = cross(cpR - cpL, [0 0 1]);     nCP = nCP / norm(nCP);
    rc  = ([nL; nR; nCP] \ [dot(nL, cpL); dot(nR, cpR); dot(nCP, cpL)])';
end
