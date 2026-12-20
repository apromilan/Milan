%% TEST_FRONT_VS_REAR_O2SUS — Miért 1.39e-13 a Rear p1_fic és 8.15e-4 a Front p1_fic?!
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
X = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X, 2));
for c = 1:size(X, 2), if ismissing(X{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X{8,c})); end, end

% 1) Listázzuk ki az összes [Front Left] csatornanevet!
fl_hdrs = hdrs(contains(hdrs, '[Front Left]'));
fprintf('Front Left csatornák (%d db):\n', numel(fl_hdrs));
for i = 1:numel(fl_hdrs)
    if contains(fl_hdrs{i}, ' X [') || ~contains(fl_hdrs{i}, {' Y [',' Z ['})
        fprintf('  %s\n', fl_hdrs{i});
    end
end

% 2) Ellenőrizzük a rúdhosszakat r=10..30 között Front Left vs Rear Left!
%    Állandó-e mind az 5 rúdhossz kormányzás közben, illetve Bump vs Rebound között?!
Xr = readcell(fullfile(opt_dir, 'Rebound_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
for s_i = 1:2
    if s_i==1, side='Front Left'; else, side='Rear Left'; end
    fprintf('\n=== Rúdhosszak ellenőrzése: %s ===\n', side);
    namesC = {'Upper A-Arm Chassis Fore','Upper A-Arm Chassis Aft','Lower A-Arm Chassis Fore','Lower A-Arm Chassis Aft','Tierod Chassis'};
    namesK = {'Upper A-Arm Upright','Upper A-Arm Upright','Lower A-Arm Upright','Lower A-Arm Upright','Tierod Upright'};
    for L = 1:5
        len_bump = zeros(21,1); len_reb = zeros(21,1);
        for k = 1:21
            r = 9 + k;
            getP = @(T, nm) [T{r, find(strcmp(hdrs, sprintf('%s X [%s]', nm, side)),1)}, ...
                             T{r, find(strcmp(hdrs, sprintf('%s Y [%s]', nm, side)),1)}, ...
                             T{r, find(strcmp(hdrs, sprintf('%s Z [%s]', nm, side)),1)}];
            len_bump(k) = norm(getP(X, namesK{L}) - getP(X, namesC{L}));
            len_reb(k)  = norm(getP(Xr, namesK{L}) - getP(Xr, namesC{L}));
        end
        fprintf('  Link %d (%s): Bump [min=%.6f, max=%.6f] | Reb [min=%.6f, max=%.6f] | diff=%.6e\n', ...
            L, namesC{L}, min(len_bump), max(len_bump), min(len_reb), max(len_reb), max(abs(len_bump - len_reb)));
    end
    % Upright merevtest távolságok: UBJ, LBJ, TierodUpright, WC!
    ptsU = {'Upper A-Arm Upright','Lower A-Arm Upright','Tierod Upright','Wheel Center'};
    for a = 1:4
        for b = a+1:4
            d_b = zeros(21,1); d_r = zeros(21,1);
            for k = 1:21
                r = 9 + k;
                getP = @(T, nm) [T{r, find(strcmp(hdrs, sprintf('%s X [%s]', nm, side)),1)}, ...
                                 T{r, find(strcmp(hdrs, sprintf('%s Y [%s]', nm, side)),1)}, ...
                                 T{r, find(strcmp(hdrs, sprintf('%s Z [%s]', nm, side)),1)}];
                d_b(k) = norm(getP(X, ptsU{a}) - getP(X, ptsU{b}));
                d_r(k) = norm(getP(Xr, ptsU{a}) - getP(Xr, ptsU{b}));
            end
            fprintf('  Upright %s <-> %s: Bump std=%.2e, Bump-Reb=%.2e\n', ...
                ptsU{a}, ptsU{b}, std(d_b), max(abs(d_b - d_r)));
        end
    end
end

% 3) Milyen v_wc_ok vektor merőleges (fic-wc)-re ÉS (sic-wc)-re, és teljesíti-e a 4 lengőkar-rúd kényszerét (J(1:4,:))?!
fprintf('\n=== Teljesíti-e az OptKin IC a 4 lengőkar (UCA+LCA) kényszerét, és CSAK a Tie-rod kényszert sérti?! ===\n');
for r = [10 20 30]
    side = 'Front Left';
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

    % J4 = első 4 sor (UCA + LCA, tie-rod nélkül!): 6x2 nulltér!
    [~,~,V4] = svd(J(1:4,:));
    N4 = V4(:, 5:6); % minden lehetséges merev csonkállvány-mozgás, ha a kormánymű/tie-rod mozoghat!
    % Keressük meg N4-ben azt a xi = N4 * c vektort, amelynek v_wc-je (xi(4:6)) merőleges (fic - wc)-re!
    % (fic - wc) * xi(4:6) = 0 -> 1 lineáris egyenlet a 2 változós c-re -> EGYÉRTELMŰ irány N4-ben!
    A_c = (fic - wc) * N4(4:6, :);
    c_vec = [A_c(2); -A_c(1)];
    xi_fit = N4 * c_vec;
    if xi_fit(6) < 0, xi_fit = -xi_fit; end
    xi_fit = xi_fit / xi_fit(6);
    w_fit = xi_fit(1:3)'; v_fit = xi_fit(4:6)';
    v_cp_fit = v_fit + cross(w_fit, cp - wc);

    % Most nézzük meg, hogy EZZEL a xi_fit-tel:
    %  a) merőleges-e v_fit a (sic - wc)-re?!
    %  b) merőleges-e v_cp_fit a (fic - cp)-re ÉS a (sic - cp)-re (BETA = 0-VAL!) ?!
    err_sic_wc = abs(dot(v_fit, sic - wc)) / norm(sic - wc);
    err_fic_cp = abs(dot(v_cp_fit, fic - cp)) / norm(fic - cp);
    err_sic_cp = abs(dot(v_cp_fit, sic - cp)) / norm(sic - cp);
    % És mennyi a tie-rod belső pontjának (vagy hosszának) sebessége v_tierod = J(5,:) * xi_fit?!
    v_tr_len = J(5,:) * xi_fit;
    % Ha a tie-rod rúd merev, és a fogasléc Y irányban csúszik (dy_rack/dh):
    u_tr = (K(5,:) - C(5,:)) / norm(K(5,:) - C(5,:));
    dy_rack = v_tr_len / u_tr(2);

    fprintf('r=%2d | err_sic_wc=%.3e | err_fic_cp=%.3e | err_sic_cp=%.3e | dy_rack/dh=%+.6f\n', ...
        r, err_sic_wc, err_fic_cp, err_sic_cp, dy_rack);
end
