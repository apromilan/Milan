%% TEST_EXACT_BETA — Megkeressük beta pontos algebrai képletét (1e-12 pontossággal)
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
files = {'Bump_Roll0_Steer_Result.xlsx', 'Rebound_Roll0_Steer_Result.xlsx', ...
         'Bump_Roll1_Steer_Result.xlsx', 'Rebound_Roll1_Steer_Result.xlsx'};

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

            nw = [-sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)];
            % Pontosítsuk nw-t a (cp-wc)-re merőlegesen? Nézzük meg mindkettőt:
            r_vec = cp - wc; R = norm(r_vec);
            u_up = -r_vec / R;
            efwd = cross(nw, u_up); efwd = efwd / norm(efwd);

            J = zeros(5,6);
            for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
            [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
            w = xi(1:3)' / xi(6); v = xi(4:6)' / xi(6); % v(3) = 1
            v_cp = v + cross(w, r_vec);

            % OptKin Plane 2 normal N_ok = cross(fic - cp, sic - cp)
            N_ok = cross(fic - cp, sic - cp);
            % Skálázzuk N_ok-t úgy, hogy efwd és u_up komponense egyezzen v_cp-vel:
            % N_ok_scaled = c * N_ok, ahol dot(c*N_ok - v_cp, u_up) = 0 -> c = dot(v_cp, u_up)/dot(N_ok, u_up)
            c_scale = dot(v_cp, u_up) / dot(N_ok, u_up);
            N_sc = c_scale * N_ok;
            diff_vec = N_sc - v_cp;
            beta = dot(diff_vec, nw);
            res_perp = norm(diff_vec - beta * nw);

            % Kingpin axis
            kp = K(1,:) - K(3,:); kp = kp / norm(kp);
            % UCA and LCA planes
            n_uca = cross(K(1,:)-C(1,:), C(2,:)-C(1,:)); n_uca = n_uca/norm(n_uca);
            n_lca = cross(K(3,:)-C(3,:), C(4,:)-C(3,:)); n_lca = n_lca/norm(n_lca);
            d_4link = cross(n_uca, n_lca); d_4link = d_4link/norm(d_4link);

            % Különböző jelöltek beta-ra (vagy omega_fwd_ok = dot(w, efwd) + beta/R):
            w_fwd = dot(w, efwd);
            w_spin = dot(w, nw);
            w_up = dot(w, u_up);

            s.fi = fi; s.side = s_i; s.r = r; s.toe = toe; s.cam = cam;
            s.w = w; s.v = v; s.v_cp = v_cp; s.nw = nw; s.u_up = u_up; s.efwd = efwd;
            s.R = R; s.beta = beta; s.res_perp = res_perp;
            s.w_fwd = w_fwd; s.w_spin = w_spin; s.w_up = w_up;
            s.kp = kp; s.K = K; s.C = C; s.wc = wc; s.cp = cp;
            s.fic = fic; s.sic = sic; s.d_4link = d_4link;
            DATA = [DATA; s]; %#ok<AGROW>
        end
    end
end

fprintf('N = %d eset | max(res_perp) Front = %.3e | Rear = %.3e\n', ...
    numel(DATA), max([DATA([DATA.side]==1).res_perp]), max([DATA([DATA.side]==2).res_perp]));

% Nézzük meg néhány kulcsállapotban a számértékeket:
for idx = [11, 21, 1, 23, 53, 63, 43] % Bump R0 S=0,+30,-30, Rear S=0, Bump R1 S=0,+15,-15
    d = DATA(idx);
    w_fwd_ok = d.w_fwd + d.beta / d.R;
    % Mi van, ha w_z (globális yaw sebesség) le van vonva valahogy?
    % 1) w_noz = [w(1), w(2), 0] -> dot(w_noz, efwd) = w_fwd - w(3)*efwd(3) (de efwd(3)=0, tehát ez 0!)
    % 2) Mi van, ha Euler-szög sebességek?!
    %    Kerék orientáció: nw = [-sin(toe)*cos(cam), cos(toe)*cos(cam), -sin(cam)]
    %    dnw/dh = cross(w, nw):
    dnw = cross(d.w, d.nw);
    %    cam = -asin(nw(3)) -> d(cam)/dh = -dnw(3) / cos(cam)
    dcam = -dnw(3) / cos(d.cam);
    %    toe = atan2(-nw(1), nw(2)) -> d(toe)/dh = (-dnw(1)*nw(2) + nw(1)*dnw(2)) / (nw(1)^2 + nw(2)^2)
    dtoe = (-dnw(1)*cos(d.toe) - dnw(2)*sin(d.toe)) / cos(d.cam);
    %    Ha a kerékcsonkállvány szögsebességéből KIVONJUK a d(toe)/dh * [0,0,1] (globális Z körüli toe-változást!)
    %    VÁRJUNK CSAK!! Ha w_notoe = w - dtoe * [0, 0, 1], akkor efwd(3)=0 miatt dot([0,0,1], efwd) = 0!
    %    DE mi van, ha a toe forgás a KINGPIN tengely körül van kivonva?!
    %    alpha_kp úgy, hogy (w - alpha_kp * kp) ne változtassa a toe-t (vagy w_z = 0 legyen):
    alpha_wz0 = d.w(3) / d.kp(3);
    w_kp_wz0 = dot(d.w - alpha_wz0 * d.kp, d.efwd);
    alpha_dtoe0 = dtoe / dot(d.kp, [0 0 1]); % ua. ha dtoe ~ w_z

    %    3) Mi van, ha dcam-et használja, DE előjellel? Nem, dcam = dot(w, efwd_horiz), ahol
    %       dnw(3) = w(1)*nw(2) - w(2)*nw(1) = cos(cam)*(w(1)*cos(toe) + w(2)*sin(toe))
    %       -> -dnw(3)/cos(cam) = -(w(1)*cos(toe) + w(2)*sin(toe))!
    %       ÉS MI efwd?!
    %       u_up = [ -sin(toe)*sin(cam), cos(toe)*sin(cam), cos(cam) ] (mivel u_up perp nw és felfelé mutat!)
    %       efwd = cross(nw, u_up) = [ cos(toe), sin(toe), 0 ] !!
    %       VÁRJUNK!! efwd = [cos(toe), sin(toe), 0] -> dot(w, efwd) = +(w(1)*cos(toe) + w(2)*sin(toe)) = -dcam !!
    %       TEHÁT w_fwd MÁR ELEVE PONTOSAN -d(camber)/dh !! (akkor korábban miért volt más DCAM_FIC?!)

    fprintf('fi=%d s=%d r=%2d | toe=%+6.2f cam=%+5.2f | w_fwd=%+.7f | w_fwd_ok=%+.7f | beta=%+.7f | w_kp_wz0=%+.7f\n', ...
        d.fi, d.side, d.r, rad2deg(d.toe), rad2deg(d.cam), d.w_fwd, w_fwd_ok, d.beta, w_kp_wz0);
end
