% VERIFY_V2_CH02_PARADIGMS  Clean-room MATLAB verification for Volume II Chapter 2
% Computes Saltelli-Sobol first-order (S_i) and total-effect (S_Ti) sensitivity indices
% for a 4-parameter FS suspension model: x = [Kw, K_arb_frac, h_RC, zeta]
% Outputs: Y1 = J_track (composite loss), Y2 = sigma_Fz, Y3 = ay_eff (effective cornering g)

function verify_v2_ch02_paradigms()
    rng(42);
    N = 2048; % Base sample size for Saltelli estimator (total evals = N*(2+k) = 12288)
    % Parameter bounds:
    % x1: Kw [20, 75] N/mm
    % x2: ARB share of total roll stiffness [0.10, 0.65]
    % x3: h_RC [0.01, 0.08] m
    % x4: zeta [0.22, 0.75]
    lb = [20e3, 0.10, 0.01, 0.22];
    ub = [75e3, 0.65, 0.08, 0.75];
    names = {'Kw (Kerékmerevség)', 'ARB-arány (K_ARB/K_phi)', 'h_RC (Roll Center)', 'zeta (Csillapítás)'};
    k = numel(lb);

    % Generate independent uniform matrices A and B
    A = lb + rand(N, k) .* (ub - lb);
    B = lb + rand(N, k) .* (ub - lb);

    fA = eval_model(A);
    fB = eval_model(B);
    V  = var([fA; fB], 1);

    Si  = zeros(1, k);
    STi = zeros(1, k);
    for i = 1:k
        ABi = A;
        ABi(:, i) = B(:, i);
        fABi = eval_model(ABi);
        % Jansen estimator for S_i and S_Ti (numerically stable)
        Si(i)  = 1 - (1/(2*N)) * sum((fB - fABi).^2) / V;
        STi(i) = (1/(2*N)) * sum((fA - fABi).^2) / V;
    end

    fprintf('=== Sobol Global Sensitivity Indices (J_track: Autocross/Endurance ISO C) ===\n');
    fprintf('%-26s |   S_i (Main) |  S_Ti (Total) | Interaction (S_Ti - S_i)\n', 'Parameter');
    for i = 1:k
        fprintf('%-26s |     %6.3f   |     %6.3f    |       %6.3f\n', names{i}, Si(i), STi(i), max(0, STi(i)-Si(i)));
    end
    fprintf('Sum of S_i = %.3f (1 - sum(S_i) = %.3f total interaction fraction)\n', sum(Si), 1 - sum(Si));
end

function J = eval_model(X)
    % Vectorized evaluation of coupled FS suspension composite loss
    Kw     = X(:, 1);   % N/m
    f_arb  = X(:, 2);   % ARB fraction of suspension roll stiffness
    h_rc   = X(:, 3);   % m
    zeta   = X(:, 4);

    m1 = 54.0; m2 = 11.0; Kt = 100e3;
    T = 1.20; h_cg = 0.27; Ixx = 28.0;
    rho = 1.225; CLA0 = 2.80; v = 20.0;
    Fz0 = (m1 + m2) * 9.81;
    Gd = 256e-6; n0 = 0.1; % ISO C

    % 1. Effective 1-wheel vertical stiffness including ARB warp cross-talk:
    % Kphi_spring = 0.5*Kw*T^2; Kphi_arb = (f_arb/(1-f_arb))*Kphi_spring
    % Single-wheel bump stiffness K_1w = Kw + 2*Kphi_arb/T^2 = Kw / (1 - f_arb)
    K_1w = Kw ./ (1 - 0.6*f_arb); % Partial warp coupling on uneven road (60% uncorrelated L/R)

    % Fast closed-form-like 2-DOF spectral integration on coarse log grid (60 pts)
    f = logspace(log10(0.5), log10(40), 80);
    w = 2*pi*f; s = 1i*w;
    Sh = (Gd * n0^2 * v) ./ (f.^2);

    N = size(X, 1);
    sigFz = zeros(N, 1);
    for idx = 1:N
        kw_i = K_1w(idx);
        cw_i = 2 * zeta(idx) * sqrt(Kw(idx) * m1);
        A11 = m1*s.^2 + cw_i*s + kw_i;
        A12 = -(cw_i*s + kw_i);
        A22 = m2*s.^2 + cw_i*s + kw_i + Kt;
        H_z2 = (A11 .* Kt) ./ (A11.*A22 - A12.^2);
        H_Fz = Kt .* (H_z2 - 1);
        sigFz(idx) = sqrt(trapz(f, (abs(H_Fz).^2) .* Sh));
    end

    % 2. Aero squat + cornering jacking platform deviation
    Fz_aero_c = 0.25 * 0.5 * rho * v^2 * CLA0;
    dh_aero = (Fz_aero_c ./ Kw + Fz_aero_c / Kt) * 1e3; % mm
    % Cornering jacking at ay = 1.6g: F_jack ~ m_sm*ay * (h_rc / (T/2)) -> lifts body by F_jack/(2*Kw)
    dh_jack = (4*m1 * 1.6 * 9.81 * (h_rc / (T/2))) ./ (2 * Kw) * 1e3; % mm
    L_aero = ((dh_aero + 0.8*dh_jack) / 12.0).^2;

    % 3. Roll stiffness, roll gradient & slalom phase lag (coupled with h_rc!)
    Kphi_susp = (0.5 * Kw * T^2) ./ (1 - f_arb);
    Kphi_tire = 0.5 * Kt * T^2;
    Kphi_tot  = 2 * (Kphi_susp .* Kphi_tire) ./ (Kphi_susp + Kphi_tire);
    roll_arm  = h_cg - h_rc;
    roll_grad = (4*m1 * 9.81 * roll_arm) ./ Kphi_tot * 180/pi; % deg/g

    w_roll = sqrt(Kphi_tot / Ixx);
    w_sl   = 2*pi*1.2;
    r_w    = w_sl ./ w_roll;
    z_roll = zeta .* sqrt(1 - f_arb); % Roll damping ratio drops when ARB increases without roll damper!
    phi_lag = atan2(2*z_roll.*r_w, max(0.05, 1 - r_w.^2)) * 180/pi;

    L_mech  = (sigFz / Fz0).^2 * 3.5;
    L_trans = (phi_lag / 30.0).^2 + (roll_grad / 1.8).^2;

    J = 0.45 * L_mech + 0.30 * L_aero + 0.25 * L_trans;
end
