%% TEST_WHEEL_FRAME_IC — Teszteljük a kerék-koordinátarendszerbeli és csavartengely-vetítési IC definíciókat!
clear; clc;
addpath('C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools\lib');
kt_dir  = 'C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\KinematicTools';
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';

X0 = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X0, 2));
for c = 1:size(X0, 2), if ismissing(X0{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X0{8,c})); end, end

baseF = struct('SuspensionType','DAA','AxlePosition','Front', ...
    'WheelTravel','0 30','Steering','-30 0 30','Roll','0', ...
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

    P = resF.L.positions(:,:,2,ir,1);
    cp = reshape(resF.L.contact_patch(2,ir,1,:), 1, 3);
    Rm = reshape(resF.L.R_hist(2,ir,1,:,:), 3, 3);
    nw = (Rm * [0;1;0])'; nw = nw / norm(nw); % pontos keréknormál

    C = P([1 2 4 5 7], :); K = P([3 3 6 6 8], :); wc = P(15, :);
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:); u = u / norm(u);
        J(i, 1:3) = cross(K(i,:) - wc, u); J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    w = xi(1:3)'; v = xi(4:6)';

    % Melyik w_eff adja meg pontosan wx_ok = -v(3)/(ok_fic(2)-wc(2)) és wy_ok = v(3)/(ok_sic(1)-wc(1))?
    wx_ok = -v(3) / (ok_fic(2) - wc(2));
    wy_ok =  v(3) / (ok_sic(1) - wc(1));

    % Kerék-koordinátarendszer:
    %   e_y_w = nw (spindle)
    %   e_x_w = cross(nw, [0 0 1]) normalizálva (kerék hossztengely a vízszintes síkban!)
    %   e_z_w = cross(e_x_w, e_y_w)
    ex_w = cross(nw, [0 0 1]); ex_w = ex_w / norm(ex_w);
    ez_w = cross(ex_w, nw);    ez_w = ez_w / norm(ez_w);

    % (1) Kingpin axis kp = UBJ - LBJ
    kp = K(1,:) - K(3,:); kp = kp / norm(kp);
    % Mi van, ha a w-ből kivonjuk a kingpin menti komponenst? (kormányzás/bump-steer komponens!)
    w_nokp = w - dot(w, kp) * kp;
    % Mi van, ha a w-ből kivonjuk a függőleges (Z) komponenst? w_noz = [w(1), w(2), 0]
    % Mi van, ha a w-t a v_wc normálsíkba vetítjük? (már teszteltük)
    % Mi van, ha a w-ből kivonjuk a kingpin menti komponenst ÚGY, hogy a maradó vektor merőleges v_wc-re?
    %    w_sub = w - alpha * kp, ahol dot(w_sub, v) = 0  => alpha = dot(w, v) / dot(kp, v)
    w_kp_perp = w - (dot(w, v) / dot(kp, v)) * kp;

    % (2) Mi van, ha a 4 lengőkar-rúd (tie rod nélkül!) 2D nullteréből azt a kombinációt
    %     választjuk, amelynek v_wc-je azonos az 5-rudas v_wc-vel? (Nem: w_nokp ugyanez!)
    %     Pontosan: a 4 lengőkar-rúd (J4) 2D nulltere = span(xi_5link, xi_steer)!
    %     Ahol xi_steer = a tisztán kormányzási módus (v_wc_z = 0, forgás a kingpin körül)!
    J4 = J(1:4, :);
    [~, ~, V4] = svd(J4);
    N4 = V4(:, 5:6); % 6x2 nulltér (heave + steer!)
    % Keressük azt a tiszta heave-módust N4-ben, amelynek w_z = 0 (nincs bump steer)!
    c_noz = N4(3, :)'; % w_z komponensek
    xi_noz = N4 * [-c_noz(2); c_noz(1)];
    if xi_noz(6) < 0, xi_noz = -xi_noz; end
    % Skálázzuk úgy, hogy v_z megegyezzen v(3)-mal:
    xi_noz = xi_noz * (v(3) / xi_noz(6));

    % Keressük azt a módust N4-ben, amelynek v = v_wc? (Nem, mert az xi_5link!)
    % Keressük azt a módust N4-ben, amelynek dot(w, v_wc) = 0 (tiszta forgás, pitch=0 csavar!)
    %   (w1*a + w2*b) . (v1*a + v2*b) = 0 -> másodfokú!

    fprintf('\n=== %s ===\n', labels{k});
    fprintf('  wx_ok     = %+.7f | wy_ok     = %+.7f\n', wx_ok, wy_ok);
    fprintf('  w (5link) = %+.7f | %+.7f | %+.7f\n', w);
    fprintf('  w_nokp    = %+.7f | %+.7f | %+.7f\n', w_nokp);
    fprintf('  w_kp_perp = %+.7f | %+.7f | %+.7f\n', w_kp_perp);
    fprintf('  w_noz(J4) = %+.7f | %+.7f | %+.7f\n', xi_noz(1:3)');
    % Ellenőrizzük a FrontIC-t w_kp_perp-pel (v_wc síkjában!):
    y_kp = wc(2) - v(3) / w_kp_perp(1);
    z_kp = wc(3) - (v(1)*(cp(1)-wc(1)) + v(2)*(y_kp - wc(2))) / v(3);
    fprintf('  OK  FIC = [%7.2f;%10.2f;%7.2f]\n', ok_fic);
    fprintf('  KPP FIC = [%7.2f;%10.2f;%7.2f] diff=%.2f\n', cp(1), y_kp, z_kp, norm([cp(1),y_kp,z_kp]-ok_fic));
end
