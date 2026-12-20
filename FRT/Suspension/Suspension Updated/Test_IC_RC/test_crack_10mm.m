%% TEST_CRACK_10MM — Mi az a [10.0098, 0.1833, 1.7193, 3.4970] mm a Rear Left-en (és Front Left-en)?!
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
files = {'Bump_Roll0_Steer_Result.xlsx', 'Rebound_Roll0_Steer_Result.xlsx', ...
         'Bump_Roll1_Steer_Result.xlsx', 'Rebound_Roll1_Steer_Result.xlsx'};

for s_i = [2 1]
    if s_i == 2, side = 'Rear Left'; rows = 20; else, side = 'Front Left'; rows = [10 20 30]; end
    fprintf('\n================ %s ================\n', side);
    for fi = 1:4
        X = readcell(fullfile(opt_dir, files{fi}), 'Sheet', 1);
        hdrs = cell(1, size(X, 2));
        for c = 1:size(X, 2), if ismissing(X{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X{8,c})); end, end
        for r = rows
            get3 = @(nm) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', nm, side)),1)}, ...
                          X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', nm, side)),1)}, ...
                          X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', nm, side)),1)}];
            get1 = @(nm) X{r, find(strcmp(hdrs, sprintf('%s [%s]', nm, side)),1)};
            C = [get3('Upper A-Arm Chassis Fore'); get3('Upper A-Arm Chassis Aft'); ...
                 get3('Lower A-Arm Chassis Fore'); get3('Lower A-Arm Chassis Aft'); get3('Tierod Chassis')];
            K = [get3('Upper A-Arm Upright'); get3('Upper A-Arm Upright'); ...
                 get3('Lower A-Arm Upright'); get3('Lower A-Arm Upright'); get3('Tierod Upright')];
            cp = get3('Tire Contact Patch'); wc = get3('Wheel Center');
            kp_gnd = get3('King Pin Axis on Ground');
            fic = get3('Front View Instantaneous Center'); sic = get3('Side View Instantaneous Center');
            toe = deg2rad(get1('Toe Angle')); cam = deg2rad(get1('Camber Angle'));
            scrub = get1('Scrub Radius'); mtrail = get1('Mechanical Trail');
            caster = get1('Caster Angle'); kpi = get1('King Pin Angle');
            nw = [-sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];

            J = zeros(5,6);
            for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
            [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
            w = xi(1:3)' / xi(6); v = xi(4:6)' / xi(6);
            v_cp = v + cross(w, cp - wc);

            N_ok = cross(fic - cp, sic - cp); N_ok = N_ok / norm(N_ok);
            ab = [v_cp', nw'] \ N_ok';
            beta = ab(2) / ab(1);
            L_eff = beta / w(3);

            fprintf('fi=%d r=%2d | beta=%+.8f | w3=%+.8f | beta/w3=%+9.4f | mtrail=%+8.4f | scrub=%+8.4f | cpX-wcX=%+8.4f | kpGndX-cpX=%+8.4f | wcX+1540=%+8.4f\n', ...
                fi, r, beta, w(3), L_eff, mtrail, scrub, cp(1)-wc(1), kp_gnd(1)-cp(1), wc(1)+1540*(s_i==2));
        end
    end
end
