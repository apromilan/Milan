%% TEST_IC_CANDIDATES — Teszteljük a javított polártengelyt és a gumi-CP / kerék-sík jelölteket!
clear; clc;
addpath('C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools\lib');
kt_dir  = 'C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools';
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';

X0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X0, 2));
for c = 1:size(X0, 2), if ismissing(X0{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X0{8,c})); end, end

dh = 0.05;
baseF = struct('SuspensionType','DAA','AxlePosition','Front', ...
    'WheelTravel', sprintf('0 %.4f %.4f %.4f', 30-dh, 30, 30+dh), ...
    'Steering','-30 0 30','Roll','0', ...
    'WheelRadius',203.2,'RimDiameter',254,'TireWidth',190,'TireAlpha',0.35,'RimAlpha',0.85,'MotorAlpha',1.0, ...
    'Wheelbase',1540,'CGHeight',273,'StaticRideHeight',30, ...
    'AntiPitchMode','dive','AntiPitchPercent',50,'PushrodForce',1000,'ARBType','U','PushrodMount','upper');
fF = struct('points', fullfile(kt_dir,'Inputs','Points','DAA_Front_Points.xlsx'), ...
            'arb',    fullfile(kt_dir,'Inputs','ARB','DAA_Front_ARB.xlsx'), ...
            'rocker', fullfile(kt_dir,'Inputs','Rocker','DAA_Front_Rocker.xlsx'));
resF = kt_daa_axle(kt_load_split_config('DAA_Front','Axle','DAA','Front',fF,baseF));

st_idxs = [2, 3, 1]; % 0, +30 (Left), -30 (Right)
ok_rows = [20, 30, 10];
labels  = {'Steer=0', 'Steer=+30 (Left)', 'Steer=-30 (Right)'};

for k = 1:3
    ir = st_idxs(k); r = ok_rows(k);
    get3 = @(name) [X0{r, find(strcmp(hdrs, sprintf('%s X [Front Left]', name)),1)}, ...
                    X0{r, find(strcmp(hdrs, sprintf('%s Y [Front Left]', name)),1)}, ...
                    X0{r, find(strcmp(hdrs, sprintf('%s Z [Front Left]', name)),1)}];
    ok_fic = get3('Front View Instantaneous Center');
    ok_sic = get3('Side View Instantaneous Center');

    % Állapotok a VÁZ-rendszerben (az aktuális h=30 vázhoz képest eltolva [0 0 -dh] / [0 0 +dh])
    Pm = resF.L.positions(:,:,2,ir,1) + [0 0 -dh];
    Pc = resF.L.positions(:,:,3,ir,1);
    Pp = resF.L.positions(:,:,4,ir,1) + [0 0 +dh];

    cpm = reshape(resF.L.contact_patch(2,ir,1,:), 1, 3) + [0 0 -dh];
    cpc = reshape(resF.L.contact_patch(3,ir,1,:), 1, 3);
    cpp = reshape(resF.L.contact_patch(4,ir,1,:), 1, 3) + [0 0 +dh];

    [vm, wcm, ~] = wc_vel(Pm);
    [vc, wcc, wc_w] = wc_vel(Pc);
    [vp, wcp, ~] = wc_vel(Pp);

    % 1) JAVÍTOTT Polártengely: vm.(P - wcm) = 0 és vp.(P - wcp) = 0
    fic_pol = ([vm; vp; 1 0 0] \ [dot(vm, wcm); dot(vp, wcp); cpc(1)])';
    sic_pol = ([vm; vp; 0 1 0] \ [dot(vm, wcm); dot(vp, wcp); cpc(2)])';

    % 2) Gumi-CP valós sebességének normálsíkja: v_cp_tire = (cpp - cpm)/(2*dh)
    v_cp_tire = (cpp - cpm) / (2*dh); v_cp_tire = v_cp_tire / norm(v_cp_tire);
    fic_cpt = ([vc; v_cp_tire; 1 0 0] \ [dot(vc, wcc); dot(v_cp_tire, cpc); cpc(1)])';
    sic_cpt = ([vc; v_cp_tire; 0 1 0] \ [dot(vc, wcc); dot(v_cp_tire, cpc); cpc(2)])';

    % 3) Két gömbcsukló / kerék teteje (WC + R*u_up) valós gumi-síkbeli sebessége!
    %    A kerék teteje (top of tire) T = WC + (WC - CP) = 2*WC - CP
    tm = 2*wcm - cpm; tc = 2*wcc - cpc; tp = 2*wcp - cpp;
    v_top = (tp - tm) / (2*dh); v_top = v_top / norm(v_top);
    fic_top = ([vc; v_top; 1 0 0] \ [dot(vc, wcc); dot(v_top, tc); cpc(1)])';
    sic_top = ([vc; v_top; 0 1 0] \ [dot(vc, wcc); dot(v_top, tc); cpc(2)])';

    % 4) Keréknormál n_w (tengely) és v_wc!
    %    Kerék két pontja: WC és WC + 100*n_w (a valódi forgatott n_w-vel!)
    Rm = reshape(resF.L.R_hist(2,ir,1,:,:), 3, 3);
    Rc = reshape(resF.L.R_hist(3,ir,1,:,:), 3, 3);
    Rp = reshape(resF.L.R_hist(4,ir,1,:,:), 3, 3);
    nm = (Rm * [0;1;0])'; nc = (Rc * [0;1;0])'; np = (Rp * [0;1;0])';
    % Kerék külső peremén (spin nélküli pont: WC + 100*nc):
    v_ax = ((wcp + 100*np) - (wcm + 100*nm)) / (2*dh); v_ax = v_ax / norm(v_ax);
    fic_ax = ([vc; v_ax; 1 0 0] \ [dot(vc, wcc); dot(v_ax, wcc + 100*nc); cpc(1)])';
    sic_ax = ([vc; v_ax; 0 1 0] \ [dot(vc, wcc); dot(v_ax, wcc + 100*nc); cpc(2)])';

    % 5) Ellenőrizzük a dot-szorzatot OptKin FrontIC és SideIC pontokra!
    fprintf('\n=== %s ===\n', labels{k});
    fprintf('  OptKin   FIC=[%7.2f;%10.2f;%8.2f] | SIC=[%8.2f;%7.2f;%7.2f]\n', ok_fic, ok_sic);
    fprintf('  1)POLAR  FIC=[%7.2f;%10.2f;%8.2f] (d=%7.2f) | SIC=[%8.2f;%7.2f;%7.2f] (d=%6.2f)\n', fic_pol, norm(fic_pol-ok_fic), sic_pol, norm(sic_pol-ok_sic));
    fprintf('  2)CP_TIR FIC=[%7.2f;%10.2f;%8.2f] (d=%7.2f) | SIC=[%8.2f;%7.2f;%7.2f] (d=%6.2f)\n', fic_cpt, norm(fic_cpt-ok_fic), sic_cpt, norm(sic_cpt-ok_sic));
    fprintf('  3)TOP_T  FIC=[%7.2f;%10.2f;%8.2f] (d=%7.2f) | SIC=[%8.2f;%7.2f;%7.2f] (d=%6.2f)\n', fic_top, norm(fic_top-ok_fic), sic_top, norm(sic_top-ok_sic));
    fprintf('  4)SPINDL FIC=[%7.2f;%10.2f;%8.2f] (d=%7.2f) | SIC=[%8.2f;%7.2f;%7.2f] (d=%6.2f)\n', fic_ax,  norm(fic_ax-ok_fic),  sic_ax,  norm(sic_ax-ok_sic));
end

function [v_wc, wc, w] = wc_vel(P)
    C = P([1 2 4 5 7], :); K = P([3 3 6 6 8], :); wc = P(15, :);
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:); u = u / norm(u);
        J(i, 1:3) = cross(K(i,:) - wc, u); J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    w = xi(1:3)'; v_wc = xi(4:6)' / norm(xi(4:6));
end
