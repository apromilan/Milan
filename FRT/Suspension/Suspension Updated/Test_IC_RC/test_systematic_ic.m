%% TEST_SYSTEMATIC_IC — Összehasonlítjuk az OptKin IC egyenest (FrontIC -> SideIC)
% a 3D csavartengellyel és a 5-rudas Jakobi (w, v_wc) komponenseivel Bump + Rebound eseteken.
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
files = {'Bump_Roll0_Steer_Result.xlsx', 'Rebound_Roll0_Steer_Result.xlsx', ...
         'Bump_Roll1_Steer_Result.xlsx', 'Rebound_Roll1_Steer_Result.xlsx'};

for fi = 1:numel(files)
    X = readcell(fullfile(opt_dir, files{fi}), 'Sheet', 1);
    hdrs = cell(1, size(X, 2));
    for c = 1:size(X, 2), if ismissing(X{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X{8,c})); end, end
    fprintf('\n================ %s ================\n', files{fi});
    for r = [20 30 10]
        for s_i = 1:2
            if s_i == 1, side = 'Front Left'; else, side = 'Rear Left'; end
            if s_i == 2 && r ~= 20, continue; end
            get3 = @(name) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', name, side)),1)}, ...
                            X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', name, side)),1)}, ...
                            X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', name, side)),1)}];
            C = [get3('Upper A-Arm Chassis Fore'); get3('Upper A-Arm Chassis Aft'); ...
                 get3('Lower A-Arm Chassis Fore'); get3('Lower A-Arm Chassis Aft'); get3('Tierod Chassis')];
            K = [get3('Upper A-Arm Upright'); get3('Upper A-Arm Upright'); ...
                 get3('Lower A-Arm Upright'); get3('Lower A-Arm Upright'); get3('Tierod Upright')];
            cp = get3('Tire Contact Patch'); wc = get3('Wheel Center');
            fic = get3('Front View Instantaneous Center'); sic = get3('Side View Instantaneous Center');

            J = zeros(5,6);
            for i=1:5, u=K(i,:)-C(i,:); u=u/norm(u); J(i,1:3)=cross(K(i,:)-wc,u); J(i,4:6)=u; end
            [~,~,V] = svd(J); xi = V(:,6); if xi(6)<0, xi=-xi; end
            w = xi(1:3)'; v = xi(4:6)';

            % Skálázzuk xi-t úgy, hogy v(3) = 1 (unit vertical wheel center velocity)
            w = w / v(3); v = v / v(3);

            % OptKin effektív w_x és w_y a WC-ből (x=cp(1) ill. y=cp(2)):
            %   Ha fic a v.(P-wc)=0 síkban van, akkor:
            %   wx_ok = -1 / (fic(2) - wc(2))   [rad/mm]
            %   wy_ok = +1 / (sic(1) - wc(1))   [rad/mm]
            wx_ok = -1 / (fic(2) - wc(2));
            wy_ok = +1 / (sic(1) - wc(1));

            % Kérdezzük le a 3D csavartengely pontját: P_isa = wc + cross(w, v)/dot(w,w)
            % És ellenőrizzük: a 3D csavartengely metszi-e a fic-sic egyenest?!
            P_isa = wc + cross(w, v) / dot(w, w);
            d_ok = fic - sic; d_ok = d_ok / norm(d_ok);
            % Két kitérő egyenes távolsága: (P_isa, w/norm(w)) és (sic, d_ok)
            n_skew = cross(w/norm(w), d_ok);
            dist_isa_ok = abs(dot(P_isa - sic, n_skew)) / max(norm(n_skew), 1e-12);

            fprintf('%-10s R%2d | w=[%+.6f %+.6f %+.6f] | ok=[%+.6f %+.6f] | d_w=[%+.6f %+.6f] | dist(ISA,OKline)=%.3f\n', ...
                side, r, w(1), w(2), w(3), wx_ok, wy_ok, wx_ok-w(1), wy_ok-w(2), dist_isa_ok);
        end
    end
end
