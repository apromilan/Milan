%% RUN_VALIDATION_COMPARISON — Teszteli a Test_IC_RC\lib_override csomagot az OptKin ellen
% Futtatja a felülírt kt_daa_axle + kt_ic_jacobian + kt_rc_3d + javított Ackermann %
% kódot, és összeveti az OptimumKinematics eredményeivel (Front RC, Rear RC, Left PC, Ackermann %).

clear; clc;
here    = fileparts(mfilename('fullpath'));
kt_dir  = fullfile(fileparts(here), 'KinematicTools');
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';

addpath(fullfile(kt_dir, 'lib'));
addpath(fullfile(here, 'lib_override'), '-begin');

fprintf('Használt függvények:\n  %s\n  %s\n  %s\n\n', ...
    which('kt_ic_jacobian'), which('kt_rc_3d'), which('kt_daa_axle'));

% OptKin fájlok
X_b0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'),    'Sheet', 1);
X_r0 = readcell(fullfile(opt_dir, 'Rebound_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
X_b1 = readcell(fullfile(opt_dir, 'Bump_Roll1_Steer_Result.xlsx'),    'Sheet', 1);
X_r1 = readcell(fullfile(opt_dir, 'Rebound_Roll1_Steer_Result.xlsx'), 'Sheet', 1);

% Felülírt MATLAB futtatás (figyeld meg: 15 mm-es durva ráccsal is PONTOS, mert Jakobi!)
baseF = struct('SuspensionType','DAA','AxlePosition','Front', ...
    'WheelTravel','-30 -15 0 15 30','Steering','-30 -15 0 15 30','Roll','0 1', ...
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

resF = kt_daa_axle(kt_load_split_config('DAA_Front','Axle','DAA','Front',fF,baseF));
resR = kt_daa_axle(kt_load_split_config('DAA_Rear', 'Axle','DAA','Rear', fR,baseR));

iz0 = find(resF.wheel_travel_range == 0, 1);
is0 = find(resF.steering_range == 0, 1);
ir0 = find(resF.roll_range == 0, 1);
toeL0 = resF.L.toe(iz0, is0, ir0);
toeR0 = resF.R.toe(iz0, is0, ir0);

cases = {
    'R0 Bump  S=0',   X_b0, 20,  30,   0, 0;
    'R0 Bump  S=+30', X_b0, 30,  30,  30, 0;
    'R0 Bump  S=-30', X_b0, 10,  30, -30, 0;
    'R0 Reb   S=0',   X_r0, 20, -30,   0, 0;
    'R0 Reb   S=+30', X_r0, 30, -30,  30, 0;
    'R1 Bump  S=0',   X_b1, 20,  15,   0, 1;
    'R1 Bump  S=+15', X_b1, 30,  15,  15, 1;
    'R1 Bump  S=-15', X_b1, 10,  15, -15, 1;
    'R1 Reb   S=0',   X_r1, 20, -15,   0, 1;
    'R1 Reb   S=+15', X_r1, 30, -15,  15, 1;
};

fprintf('%-14s | %-25s | %-25s | %-25s | %-25s | Ack(OK/PR)\n', ...
    'Eset', 'Front RC (OptKin)', 'Front RC (Test_IC_RC)', 'Rear RC (OptKin)', 'Rear RC (Test_IC_RC)');
fprintf('%s\n', repmat('-', 1, 142));

for k = 1:size(cases, 1)
    lbl = cases{k,1}; X = cases{k,2}; r = cases{k,3};
    wt_v = cases{k,4}; s_v = cases{k,5}; r_v = cases{k,6};
    iz = find(resF.wheel_travel_range == wt_v, 1);
    is = find(resF.steering_range == s_v, 1);
    ir = find(resF.roll_range == r_v, 1);

    ok_rcF = [X{r,184}, X{r,185}, X{r,186}];
    ok_rcR = [X{r,423}, X{r,424}, X{r,425}];
    ok_ack = X{r,475};

    pr_rcF = reshape(resF.roll_center(iz, is, ir, :), 1, 3);
    pr_rcR = reshape(resR.roll_center(iz, 1,  ir, :), 1, 3);

    % Javított Ackermann %
    cpFL = reshape(resF.L.contact_patch(iz, is, ir, :), 1, 3);
    cpFR = reshape(resF.R.contact_patch(iz, is, ir, :), 1, 3);
    cpRL = reshape(resR.L.contact_patch(iz, 1,  ir, :), 1, 3);
    cpRR = reshape(resR.R.contact_patch(iz, 1,  ir, :), 1, 3);
    wb = 0.5 * (abs(cpFL(1)-cpRL(1)) + abs(cpFR(1)-cpRR(1)));
    tf = abs(cpFL(2) - cpFR(2));
    sL =  (resF.L.toe(iz, is, ir) - toeL0);
    sR = -(resF.R.toe(iz, is, ir) - toeR0);
    da = 0.5 * (sL + sR);
    pr_ack = NaN;
    if abs(sL) > 0.05 && abs(sR) > 0.05
        if da >= 0, d_in = abs(sR); d_out = abs(sL);
        else, d_in = abs(sL); d_out = abs(sR); end
        denom = wb / tand(d_out) - tf;
        if denom > 1e-3
            d_ack = atand(wb / denom);
            pr_ack = 100 * (d_in - d_out) / (d_ack - d_out);
        end
    end

    fprintf('%-14s | [%6.2f;%7.2f;%6.2f] | [%6.2f;%7.2f;%6.2f] | [%7.2f;%6.2f;%6.2f] | [%7.2f;%6.2f;%6.2f] | %6.2f / %6.2f\n', ...
        lbl, ok_rcF, pr_rcF, ok_rcR, pr_rcR, ok_ack, pr_ack);
end
