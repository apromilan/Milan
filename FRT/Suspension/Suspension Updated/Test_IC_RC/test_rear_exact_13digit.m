%% TEST_REAR_EXACT_13DIGIT — A Rear Left 4 állapotában p1_fic = 1.39e-13 (zajmentes!). Mi adja ott beta-t 10 jegyre?!
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
files = {'Bump_Roll0_Steer_Result.xlsx', 'Rebound_Roll0_Steer_Result.xlsx', ...
         'Bump_Roll1_Steer_Result.xlsx', 'Rebound_Roll1_Steer_Result.xlsx'};

for fi = 1:4
    X = readcell(fullfile(opt_dir, files{fi}), 'Sheet', 1);
    hdrs = cell(1, size(X, 2));
    for c = 1:size(X, 2), if ismissing(X{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X{8,c})); end, end
    r = 20; side = 'Rear Left';
    get3 = @(nm) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', nm, side)),1)}, ...
                  X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', nm, side)),1)}, ...
                  X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', nm, side)),1)}];
    get1 = @(nm) X{r, find(strcmp(hdrs, sprintf('%s [%s]', nm, side)),1)};
    C = [get3('Upper A-Arm Chassis Fore'); get3('Upper A-Arm Chassis Aft'); ...
         get3('Lower A-Arm Chassis Fore'); get3('Lower A-Arm Chassis Aft'); get3('Tierod Chassis')];
    K = [get3('Upper A-Arm Upright'); get3('Upper A-Arm Upright'); ...
         get3('Lower A-Arm Upright'); get3('Lower A-Arm Upright'); get3('Tierod Upright')];
    cp = get3('Tire Contact Patch'); wc = get3('Wheel Center');
    fic = get3('Front View Instantaneous Center'); sic = get3('Side View Instantaneous Center');
    toe = deg2rad(get1('Toe Angle')); cam = deg2rad(get1('Camber Angle'));
    nw = [-sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];

    J = zeros(5,6);
    for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
    [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
    w = xi(1:3)' / xi(6); v = xi(4:6)' / xi(6);
    v_cp = v + cross(w, cp - wc);

    N_ok = cross(fic - cp, sic - cp); N_ok = N_ok / norm(N_ok);
    ab = [v_cp', nw'] \ N_ok';
    beta = ab(2) / ab(1);

    % Mennyi w_z, b_nokp, b4, és a másodrendű véges differencia h lépésközzel?!
    kp = (K(1,:)-K(3,:))/norm(K(1,:)-K(3,:));
    b_nokp = -dot(w, kp) * dot(cross(kp, cp - wc), nw);
    n_uca = cross(K(1,:)-C(1,:), C(2,:)-C(1,:)); n_uca = n_uca/norm(n_uca);
    n_lca = cross(K(3,:)-C(3,:), C(4,:)-C(3,:)); n_lca = n_lca/norm(n_lca);
    L4_dir = cross(n_uca, n_lca); L4_dir = L4_dir/norm(L4_dir);
    L4_pt = ([n_uca; n_lca; L4_dir] \ [dot(n_uca,K(1,:)); dot(n_lca,K(3,:)); 0])';
    N4 = cross(L4_pt - cp, L4_dir); ab4 = [v_cp', nw'] \ N4'; b4 = ab4(2)/ab4(1);

    fprintf('fi=%d | w=[%+.7e %+.7e %+.7e] | v=[%+.7e %+.7e 1] | beta=%+.9f | b_nokp=%+.9f | b4=%+.9f | ratio(beta/b_nokp)=%.5f | ratio(beta/b4)=%.5f\n', ...
        fi, w, v(1), v(2), beta, b_nokp, b4, beta/b_nokp, beta/b4);
end
