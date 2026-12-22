% VERIFY_V2_CH05_COMPLIANCE_BUDGET  Clean-room MATLAB verification for Volume II Chapter 5
% 1. Chassis torsional stiffness K_ch diminishing-returns knee on LLTD authority
% 2. Installation stiffness efficiency eta_stiff = K_eff / K_nominal
% 3. Lagrange-optimal mass allocation across a 4-element series structural compliance chain

function verify_v2_ch05_compliance_budget()
    % Representative FS roll stiffness (with tire in series):
    % Front axle Kphi_F = 380 Nm/deg, Rear axle Kphi_R = 260 Nm/deg (nominal LLTD_nom = 59.4% vs 50% mass distr)
    % Let's test a nominal front-stiff tuning shift: w_F = 0.48, Kphi_F = 400 Nm/deg, Kphi_R = 250 Nm/deg
    % Nominal rigid-chassis elastic LLTD = Kphi_F / (Kphi_F + Kphi_R) = 61.54%
    % Shift from mass distribution: dLLTD_rigid = 61.54% - 48.00% = +13.54%
    wF = 0.48;
    KF = 400; % Nm/deg
    KR = 250; % Nm/deg
    Ktot = KF + KR; % 650 Nm/deg
    LLTD_rigid = KF / Ktot;
    dLLTD_rigid = LLTD_rigid - wF;

    fprintf('=== 1. Chassis Torsional Stiffness K_ch Diminishing-Returns Knee (Kphi_tot = %.0f Nm/deg) ===\n', Ktot);
    fprintf('K_ch[Nm/deg]  Ratio(K_ch/K_tot)  LLTD_eff[%%]  Authority[%%]  Loss[%%]  MarginalGain[%%/1000Nm/deg]\n');
    Kch_list = [325, 650, 1300, 1950, 2600, 3250, 5000, 6500, 10000];
    prev_auth = NaN; prev_k = NaN;
    for Kch = Kch_list
        % Exact 2-node torsional equilibrium (Deakin et al. SAE 2000-01-3554 / Vol I Ch 3.2):
        % M_F = wF * M_tot, M_R = (1-wF) * M_tot
        % KF*phiF + Kch*(phiF - phiR) = M_F
        % KR*phiR + Kch*(phiR - phiF) = M_R
        A = [KF + Kch, -Kch; -Kch, KR + Kch];
        phi = A \ [wF; 1 - wF];
        LLTD_eff = KF * phi(1); % since M_tot = 1
        auth = 100 * (LLTD_eff - wF) / dLLTD_rigid;
        loss = 100 - auth;
        if isnan(prev_auth)
            mg = NaN;
        else
            mg = (auth - prev_auth) / ((Kch - prev_k) / 1000);
        end
        fprintf('%8.0f          %5.2fx           %5.2f%%       %6.2f%%     %5.2f%%        %6.2f\n', ...
            Kch, Kch/Ktot, 100*LLTD_eff, auth, loss, mg);
        prev_auth = auth; prev_k = Kch;
    end

    % 2. Lagrange-optimal series mass allocation across 4 structural elements per corner:
    % Model: k_i(m_i) = c_i * m_i (linear stiffness-to-mass scaling for thin-walled / truss elements)
    % Maximize K_eff = (sum 1/k_i)^(-1)  <=>  Minimize sum 1/(c_i * m_i)  s.t.  sum m_i = M_budget
    % Exact KKT solution: m_i* = M_budget * (1/sqrt(c_i)) / sum(1/sqrt(c_j))
    % Compare Equal Mass allocation vs Lagrange-Optimal allocation!
    % Elements (at wheel-referenced stiffness per kg):
    % 1. Wishbones & rod-ends: c1 = 1600 N/mm/kg
    % 2. Upright & hub bearing: c2 = 900 N/mm/kg
    % 3. Pushrod & rocker + pivot: c3 = 450 N/mm/kg  (typically softest per kg due to bending!)
    % 4. Chassis bulkhead/tabs: c4 = 600 N/mm/kg
    c = [1600, 900, 450, 600]; % N/mm per kg
    names = {'Lengőkarok', 'Kerékagy/Upright', 'Pushrod+Rocker', 'Váz-bekötés'};
    M_bud = 2.0; % kg structural stiffness budget per corner
    Kw_nom = 40; % N/mm nominal wheel rate

    % Equal mass: m_eq = 0.5 kg each
    m_eq = (M_bud / 4) * ones(1, 4);
    k_eq = c .* m_eq;
    K_inst_eq = 1 / sum(1 ./ k_eq);
    eta_eq = K_inst_eq / (K_inst_eq + Kw_nom);

    % Lagrange optimal:
    w_lag = 1 ./ sqrt(c);
    m_opt = M_bud * w_lag / sum(w_lag);
    k_opt = c .* m_opt;
    K_inst_opt = 1 / sum(1 ./ k_opt);
    eta_opt = K_inst_opt / (K_inst_opt + Kw_nom);

    fprintf('\n=== 2. Lagrange-Optimal Series Compliance Budget (M_budget = %.1f kg/corner, Kw_nom = %.0f N/mm) ===\n', M_bud, Kw_nom);
    fprintf('%-18s | c_i[N/mm/kg] | m_eq[kg] | k_eq[N/mm] | m_opt[kg] | k_opt[N/mm]\n', 'Elem');
    for i = 1:4
        fprintf('%-18s |    %6.0f    |   %4.2f   |   %6.1f   |   %5.3f   |   %6.1f\n', ...
            names{i}, c(i), m_eq(i), k_eq(i), m_opt(i), k_opt(i));
    end
    fprintf('Equal Mass:       K_install = %5.1f N/mm | eta_stiff = %.2f%%\n', K_inst_eq, 100*eta_eq);
    fprintf('Lagrange Optimal: K_install = %5.1f N/mm | eta_stiff = %.2f%% (+%.1f%% K_install at ZERO extra mass!)\n', ...
        K_inst_opt, 100*eta_opt, 100*(K_inst_opt/K_inst_eq - 1));
end
