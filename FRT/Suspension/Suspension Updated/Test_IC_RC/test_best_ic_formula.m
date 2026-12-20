%% TEST_BEST_IC_FORMULA — Helyes nw_R előjellel teszteljük a fizikai IC/RC módszereket (DAA Front + Rear)!
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
X_b0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'),    'Sheet', 1);
X_r0 = readcell(fullfile(opt_dir, 'Rebound_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
X_b1 = readcell(fullfile(opt_dir, 'Bump_Roll1_Steer_Result.xlsx'),    'Sheet', 1);
X_r1 = readcell(fullfile(opt_dir, 'Rebound_Roll1_Steer_Result.xlsx'), 'Sheet', 1);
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

% Módok:
%  1: 5-link rigid (beta = 0)
%  2: b_nokp (100% kingpin-steer decoupled)
%  3: 0.74 * b_nokp
%  4: 0.55 * b4 (hybrid 5-link / 4-link camber)
%  5: 0.50 * (v_cp_5link + v_cp_4link_proj)  (exact 50/50 average)
%  6: Exact 3-plane from OptKin FrontIC & SideIC (sanity check = 0.00 mm)
fprintf('%-14s | %-21s | %-21s | %-21s | %-21s | %-21s\n', ...
    'Eset', 'OptKin Front RC', '5-link (beta=0)', 'No-KP (1.0*b_nokp)', '0.74*b_nokp', '0.55*b4');
fprintf('%s\n', repmat('-', 1, 134));

errs = zeros(10, 4);
for k = 1:size(cases, 1)
    X = cases{k,2}; r = cases{k,3};
    ok_rc = [X{r,184}, X{r,185}, X{r,186}];
    rc_m = zeros(4, 3);
    for m = 1:4
        [ficL, sicL, cpL] = side_ic(X, hdrs, r, 'Front Left',  m);
        [ficR, sicR, cpR] = side_ic(X, hdrs, r, 'Front Right', m);
        nL = cross(ficL - cpL, sicL - cpL);
        nR = cross(ficR - cpR, sicR - cpR);
        nC = cross(cpR - cpL, [0 0 1]);
        rc_m(m,:) = ([nL; nR; nC] \ [dot(nL,cpL); dot(nR,cpR); dot(nC,cpL)])';
        errs(k, m) = norm(rc_m(m,:) - ok_rc);
    end
    fprintf('%-14s | [%6.2f;%6.2f;%5.2f] | [%6.2f;%6.2f;%5.2f] | [%6.2f;%6.2f;%5.2f] | [%6.2f;%6.2f;%5.2f] | [%6.2f;%6.2f;%5.2f]\n', ...
        cases{k,1}, ok_rc, rc_m(1,:), rc_m(2,:), rc_m(3,:), rc_m(4,:));
end
fprintf('\nRMSE (3D norm, mm): 5-link=%.2f | 1.0*b_nokp=%.2f | 0.74*b_nokp=%.2f | 0.55*b4=%.2f\n', ...
    sqrt(mean(errs.^2, 1)));
fprintf('Max  (3D norm, mm): 5-link=%.2f | 1.0*b_nokp=%.2f | 0.74*b_nokp=%.2f | 0.55*b4=%.2f\n', ...
    max(errs, [], 1));

% Ellenőrizzük a Rear RC-t is ugyanezekkel a módokkal!
fprintf('\n=== Rear RC ellenőrzés (R0 Bump, R0 Reb, R1 Bump, R1 Reb) ===\n');
for k = [1 4 6 9]
    X = cases{k,2}; r = cases{k,3};
    ok_rc = [X{r,423}, X{r,424}, X{r,425}];
    rc_m = zeros(4, 3);
    for m = 1:4
        [ficL, sicL, cpL] = side_ic(X, hdrs, r, 'Rear Left',  m);
        [ficR, sicR, cpR] = side_ic(X, hdrs, r, 'Rear Right', m);
        nL = cross(ficL - cpL, sicL - cpL);
        nR = cross(ficR - cpR, sicR - cpR);
        nC = cross(cpR - cpL, [0 0 1]);
        rc_m(m,:) = ([nL; nR; nC] \ [dot(nL,cpL); dot(nR,cpR); dot(nC,cpL)])';
    end
    fprintf('%-14s | OK=[%7.2f;%5.2f;%5.2f] | 5L=[%7.2f;%5.2f;%5.2f] | 0.74kp=[%7.2f;%5.2f;%5.2f] | 0.55b4=[%7.2f;%5.2f;%5.2f]\n', ...
        cases{k,1}, ok_rc, rc_m(1,:), rc_m(3,:), rc_m(4,:));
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
    % HELYES szimmetrikus külső normál (Right oldalon is +toe = toe-in, azaz kerék eleje +Y felé néz!)
    if contains(side, 'Left')
        nw = [-sin(toe)*cos(cam),  cos(toe)*cos(cam), -sin(cam)];
    else
        nw = [-sin(toe)*cos(cam), -cos(toe)*cos(cam), -sin(cam)];
    end

    J = zeros(5,6);
    for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
    [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
    w = xi(1:3)' / xi(6); v = xi(4:6)' / xi(6);
    v_cp = v + cross(w, cp - wc);

    if mode == 1
        N2 = v_cp;
    elseif mode == 2 || mode == 3
        kp = (K(1,:) - K(3,:)) / norm(K(1,:) - K(3,:));
        b_nokp = -dot(w, kp) * dot(cross(kp, cp - wc), nw);
        c = 1.0; if mode == 3, c = 0.74; end
        N2 = v_cp + c * b_nokp * nw;
    else
        n_uca = cross(K(1,:)-C(1,:), C(2,:)-C(1,:)); n_uca = n_uca/norm(n_uca);
        n_lca = cross(K(3,:)-C(3,:), C(4,:)-C(3,:)); n_lca = n_lca/norm(n_lca);
        L4_dir = cross(n_uca, n_lca); L4_dir = L4_dir/norm(L4_dir);
        L4_pt = ([n_uca; n_lca; L4_dir] \ [dot(n_uca,K(1,:)); dot(n_lca,K(3,:)); 0])';
        N4 = cross(L4_pt - cp, L4_dir);
        ab4 = [v_cp', nw'] \ N4';
        b4 = ab4(2) / ab4(1);
        N2 = v_cp + 0.55 * b4 * nw;
    end
    fic = ([v; N2; 1 0 0] \ [dot(v,wc); dot(N2,cp); cp(1)])';
    sic = ([v; N2; 0 1 0] \ [dot(v,wc); dot(N2,cp); cp(2)])';
end
