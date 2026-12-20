%% TEST_BETA_FORMULA — Megvizsgáljuk beta viselkedését Bump vs Rebound és megkeressük a pontos képletet!
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
files = {'Bump_Roll0_Steer_Result.xlsx', 'Rebound_Roll0_Steer_Result.xlsx', ...
         'Bump_Roll1_Steer_Result.xlsx', 'Rebound_Roll1_Steer_Result.xlsx'};

% 0) Ellenőrizzük a pontos det([N_ok; v_cp; nw]) értéket MIND a 4 fájlban!
DATA = [];
for fi = 1:numel(files)
    X = readcell(fullfile(opt_dir, files{fi}), 'Sheet', 1);
    hdrs = cell(1, size(X, 2));
    for c = 1:size(X, 2), if ismissing(X{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X{8,c})); end, end
    for s_i = 1:2
        if s_i == 1, side = 'Front Left'; rows = 10:30; else, side = 'Rear Left'; rows = [10 20 30]; end
        for r = rows
            get3 = @(name) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', name, side)),1)}, ...
                            X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', name, side)),1)}, ...
                            X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', name, side)),1)}];
            get1 = @(name) X{r, find(strcmp(hdrs, sprintf('%s [%s]', name, side)),1)};
            C = [get3('Upper A-Arm Chassis Fore'); get3('Upper A-Arm Chassis Aft'); ...
                 get3('Lower A-Arm Chassis Fore'); get3('Lower A-Arm Chassis Aft'); get3('Tierod Chassis')];
            K = [get3('Upper A-Arm Upright'); get3('Upper A-Arm Upright'); ...
                 get3('Lower A-Arm Upright'); get3('Lower A-Arm Upright'); get3('Tierod Upright')];
            cp = get3('Tire Contact Patch'); wc = get3('Wheel Center');
            fic = get3('Front View Instantaneous Center'); sic = get3('Side View Instantaneous Center');
            toe = deg2rad(get1('Toe Angle')); cam = deg2rad(get1('Camber Angle'));

            % Pontos nw: merőleges (cp-wc)-re ÉS a vízszintes keréktengelyre!
            nw = [-sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];
            r_vec = cp - wc; R = norm(r_vec);

            J = zeros(5,6);
            for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
            [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
            w = xi(1:3)' / xi(6); v = xi(4:6)' / xi(6);
            v_cp = v + cross(w, r_vec);

            N_ok = cross(fic - cp, sic - cp); N_ok = N_ok / norm(N_ok);
            % Legjobb illesztés N_ok ~ a * v_cp + b * nw:
            M = [v_cp', nw'];
            ab = M \ N_ok';
            res_fit = norm(M * ab - N_ok');
            beta = ab(2) / ab(1); % tehát N_ok arányos (v_cp + beta * nw)-vel!

            % Ellenőrizzük Plane 1-et is: dot(v, fic - wc) és dot(v, sic - wc)!
            p1_fic = dot(v, fic - wc) / norm(fic - wc);
            p1_sic = dot(v, sic - wc) / norm(sic - wc);

            % 4-arm síkmetszés egyenese (UCA sík ∩ LCA sík):
            n_uca = cross(K(1,:)-C(1,:), C(2,:)-C(1,:)); n_uca = n_uca/norm(n_uca);
            n_lca = cross(K(3,:)-C(3,:), C(4,:)-C(3,:)); n_lca = n_lca/norm(n_lca);
            L4_dir = cross(n_uca, n_lca); L4_dir = L4_dir / norm(L4_dir);
            A4 = [n_uca; n_lca; L4_dir];
            L4_pt = (A4 \ [dot(n_uca, K(1,:)); dot(n_lca, K(3,:)); 0])';
            % Sík CP-n és L4 egyenesen keresztül:
            N4 = cross(L4_pt - cp, L4_dir); N4 = N4 / norm(N4);
            ab4 = M \ N4';
            res_N4 = norm(M * ab4 - N4');
            beta4 = ab4(2) / ab4(1);

            % Másodrendű gyorsulás (görbület!) a_wc és dw/dh, ha h -> 0!
            % J * [dw; dv] = -rhs2 !! Számoljuk ki a pontos d(xi)/dh görbületet!
            % Minden rúdra (i=1..5): (K_i - C_i) . v_Ki = 0
            % Második derivált: |v_Ki|^2 + (K_i - C_i) . a_Ki = 0
            % Ahol v_Ki = v + w x r_i, és a_Ki = a_wc + alpha x r_i + w x (w x r_i)
            % Tehát: u_i . (a_wc + alpha x r_i) = - ( |v_Ki|^2 / L_i + u_i . (w x (w x r_i)) )
            rhs2 = zeros(5, 1);
            for i = 1:5
                ri = K(i,:) - wc;
                Li = norm(K(i,:) - C(i,:));
                ui = (K(i,:) - C(i,:)) / Li;
                vKi = v + cross(w, ri);
                % Mivel u_i . vKi = 0, |vKi|^2 a tangenciális sebesség négyzete:
                rhs2(i) = -( dot(vKi, vKi)/Li + dot(ui, cross(w, cross(w, ri))) );
            end
            % Megoldjuk J * [alpha; a_wc] = rhs2-t a_wc(3) = 0 kényszerrel (h = wc_z paraméterezés!):
            J_aug = [J; 0 0 0 0 0 1];
            sol2 = J_aug \ [rhs2; 0];
            alpha = sol2(1:3)'; a_wc = sol2(4:6)';

            s.fi = fi; s.side = s_i; s.r = r;
            s.toe = toe; s.cam = cam; s.w = w; s.v = v; s.v_cp = v_cp; s.nw = nw;
            s.beta = beta; s.res_fit = res_fit; s.p1_fic = p1_fic; s.p1_sic = p1_sic;
            s.beta4 = beta4; s.res_N4 = res_N4;
            s.alpha = alpha; s.a_wc = a_wc; s.R = R; s.wc = wc; s.cp = cp;
            s.fic = fic; s.sic = sic; s.K = K; s.C = C;
            DATA = [DATA; s]; %#ok<AGROW>
        end
    end
end

fprintf('Max res_fit (N_ok in span(v_cp,nw)): Front=%.3e, Rear=%.3e\n', ...
    max([DATA([DATA.side]==1).res_fit]), max([DATA([DATA.side]==2).res_fit]));
fprintf('Max |p1_fic| (fic in v_wc plane):    Front=%.3e, Rear=%.3e\n', ...
    max(abs([DATA([DATA.side]==1).p1_fic])), max(abs([DATA([DATA.side]==2).p1_fic])));

fprintf('\n--- Steer=0 (r=20) összehasonlítás mind a 4 fájlban ---\n');
for k = 1:numel(DATA)
    d = DATA(k);
    if d.r == 20
        fprintf('fi=%d side=%d | toe=%+6.2f cam=%+5.2f | beta=%+.7f | beta4=%+.7f (resN4=%.2e) | alpha_x=%+.2e\n', ...
            d.fi, d.side, rad2deg(d.toe), rad2deg(d.cam), d.beta, d.beta4, d.res_N4, d.alpha(1));
    end
end

fprintf('\n--- Bump R0 vs Rebound R0 (Front Left, r=10,15,20,25,30) ---\n');
for r = [10 15 20 25 30]
    d1 = DATA([DATA.fi]==1 & [DATA.side]==1 & [DATA.r]==r);
    d2 = DATA([DATA.fi]==2 & [DATA.side]==1 & [DATA.r]==r);
    fprintf('r=%2d | Bump: beta=%+.7f beta4=%+.7f | Reb: beta=%+.7f beta4=%+.7f\n', ...
        r, d1.beta, d1.beta4, d2.beta, d2.beta4);
end
