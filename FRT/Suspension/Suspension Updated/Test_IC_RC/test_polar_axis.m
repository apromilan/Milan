%% TEST_POLAR_AXIS — Teszt: OptKin FrontIC & SideIC = WC pálya két szomszédos normálsíkjának metszésvonala?!
% (Avagy a WC(h) térgörbe görbületi tengelye / polar axis!)
clear; clc;
addpath('C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools\lib');
kt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools';

% Megoldjuk a Front DAA-t h = 29.8, 29.9, 30.0, 30.1, 30.2 mm-re (Steer = -30, 0, +30; Roll = 0)
baseF = struct('SuspensionType','DAA','AxlePosition','Front', ...
    'WheelTravel','0 29.8 29.9 30.0 30.1 30.2','Steering','-30 0 30','Roll','0', ...
    'WheelRadius',203.2,'RimDiameter',254,'TireWidth',190,'TireAlpha',0.35,'RimAlpha',0.85,'MotorAlpha',1.0, ...
    'Wheelbase',1540,'CGHeight',273,'StaticRideHeight',30, ...
    'AntiPitchMode','dive','AntiPitchPercent',50,'PushrodForce',1000,'ARBType','U','PushrodMount','upper');
fF = struct('points', fullfile(kt_dir,'Inputs','Points','DAA_Front_Points.xlsx'), ...
            'arb',    fullfile(kt_dir,'Inputs','ARB','DAA_Front_ARB.xlsx'), ...
            'rocker', fullfile(kt_dir,'Inputs','Rocker','DAA_Front_Rocker.xlsx'));
cfgF = kt_load_split_config('DAA_Front','Axle','DAA','Front',fF,baseF);
resF = kt_daa_axle(cfgF);

% OptKin referencia értékek (Bump_Roll0_Steer_Result.xlsx)
ok_fics = {[-3.902, -2151.336, 154.243]; [-18.222, -2657.388, 185.990]; [18.953, -2154.364, 144.130]};
ok_sics = {[-521.474, 603.047, 131.015]; [-550.502, 589.383, 139.786]; [-496.056, 603.156, 123.447]};
st_idxs = [2, 3, 1]; % 0, +30 (Full Left), -30 (Full Right)
labels  = {'Steer=0', 'Steer=+30 (Left)', 'Steer=-30 (Right)'};

for k = 1:3
    ir = st_idxs(k);
    % Pontok h = 29.9 (iz=3), 30.0 (iz=4), 30.1 (iz=5)
    Pm = resF.L.positions(:,:,3,ir,1);
    Pc = resF.L.positions(:,:,4,ir,1);
    Pp = resF.L.positions(:,:,5,ir,1);
    cp = reshape(resF.L.contact_patch(4,ir,1,:), 1, 3);

    [vm, wcm] = wc_vel(Pm);
    [vc, wcc] = wc_vel(Pc);
    [vp, wcp] = wc_vel(Pp);

    % Két szomszédos normálsík metszése: vm.(P - wcm) = 0 és vp.(P - wcp) = 0
    % + x = cp(1) (FrontIC) ill. y = cp(2) (SideIC)
    fic_pol = ([vm; vp; 1 0 0] \ [dot(vm, wcm); dot(vp, wcp); cp(1)])';
    sic_pol = ([vm; vp; 0 1 0] \ [dot(vm, wcm); dot(vp, wcp); cp(2)])';

    fprintf('\n=== %s ===\n', labels{k});
    fprintf('  OptKin FrontIC : [%8.3f; %10.3f; %8.3f]\n', ok_fics{k});
    fprintf('  POLAR  FrontIC : [%8.3f; %10.3f; %8.3f]  diff=%.3f\n', fic_pol, norm(fic_pol - ok_fics{k}));
    fprintf('  OptKin SideIC  : [%8.3f; %10.3f; %8.3f]\n', ok_sics{k});
    fprintf('  POLAR  SideIC  : [%8.3f; %10.3f; %8.3f]  diff=%.3f\n', sic_pol, norm(sic_pol - ok_sics{k}));
end

function [v_wc, wc] = wc_vel(P)
    % DAA: C=[1,2,4,5,7], K=[3,3,6,6,8], WC=15
    C = P([1 2 4 5 7], :);
    K = P([3 3 6 6 8], :);
    wc = P(15, :);
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:); u = u / norm(u);
        J(i, 1:3) = cross(K(i,:) - wc, u);
        J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    v_wc = xi(4:6)';
    v_wc = v_wc / norm(v_wc);
end
