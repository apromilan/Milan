% VERIFY_V2_CH01_SWEET_SPOT  First-principles quantitative verification for Volume II Ch. 1
% Computes:
%  1. ISO 8608 road PSD (Class A, B, C) & temporal PSD at v = 10, 20, 30 m/s
%  2. 2-DOF quarter-car sigma_Fz(Kw, zeta) & tire load-sensitivity average lateral grip loss
%  3. Aero-platform ride-height loss & roll/yaw phase lag
%  4. Track-weighted composite objective J(Kw, zeta) across Skidpad, Autocross, Endurance, High-Speed Aero

function verify_v2_ch01_sweet_spot()
    % Generic reference Formula Student vehicle (purely textbook/representative, clean-room!)
    m_tot = 260;          % kg (with driver)
    m_nsm = 11.0;         % kg per corner
    m1    = (m_tot - 4*m_nsm) / 4;  % 54.0 kg sprung mass per corner
    Kt    = 100e3;        % N/m (100 N/mm tire vertical stiffness)
    Fz0   = (m1 + m_nsm) * 9.81;    % 637.65 N static corner load
    rho   = 1.225;        % kg/m^3
    CLA0  = 2.80;         % m^2 nominal downforce area
    dCLA_dh = 0.015;      % m^2 per mm ride-height deviation (ground effect sensitivity)
    h_cg  = 0.27;         % m
    h_rc  = 0.04;         % m
    T     = 1.20;         % m track width
    Ixx_ra = 28.0;        % kg*m^2 roll inertia about roll axis

    % Tire load sensitivity: Fy_max(Fz) = mu0*Fz*(1 - k_ls*Fz)
    % => E[Fy_max] = Fy_max(Fz_bar) - mu0*k_ls*sigma_Fz^2
    % Typical FS tire: mu0 = 1.75, k_ls = 2.0e-4 1/N (at 1000 N -> mu drops 20%)
    mu0  = 1.75;
    k_ls = 2.0e-4;

    % ISO 8608 road roughness Gd(n0) at n0 = 0.1 cycles/m [m^3]
    % Class A (very smooth circuit): 16e-6; Class B (good asphalt): 64e-6; Class C (rough FS airfield): 256e-6
    Gd_A = 16e-6;
    Gd_B = 64e-6;
    Gd_C = 256e-6;
    n0   = 0.1;

    f = logspace(log10(0.3), log10(50), 1500);
    w = 2*pi*f;

    % Sweep Kw from 15 to 90 N/mm at zeta = 0.50 (baseline)
    Kw_list = [20, 30, 40, 50, 65, 80] * 1e3; % N/m
    fprintf('=== 1. Quarter-Car sigma_Fz & Load-Sensitivity Grip Loss (v=20 m/s, zeta=0.50) ===\n');
    fprintf('Kw[N/mm]  fr[Hz]   sigFz_A[N]  sigFz_B[N]  sigFz_C[N]  dFy_loss_B[%%]  dFy_loss_C[%%]  dh_aero25[mm]\n');
    for Kw = Kw_list
        Kr = (Kw * Kt) / (Kw + Kt);
        fr = (1/(2*pi)) * sqrt(Kr / m1);
        cw = 2 * 0.50 * sqrt(Kw * m1);

        [sigA, ~] = qcar_rms(m1, m_nsm, Kw, cw, Kt, f, Gd_A, n0, 20);
        [sigB, ~] = qcar_rms(m1, m_nsm, Kw, cw, Kt, f, Gd_B, n0, 20);
        [sigC, ~] = qcar_rms(m1, m_nsm, Kw, cw, Kt, f, Gd_C, n0, 20);

        % Average lateral grip loss at Fz_bar = 800 N (cornering + moderate aero)
        Fz_bar = 800;
        Fy_nom = mu0 * Fz_bar * (1 - k_ls * Fz_bar);
        lossB = 100 * (mu0 * k_ls * sigB^2) / Fy_nom;
        lossC = 100 * (mu0 * k_ls * sigC^2) / Fy_nom;

        % Aero squat at v = 25 m/s (per corner: 0.25 * 0.5 * rho * v^2 * CLA0)
        Fz_aero_c = 0.25 * 0.5 * rho * 25^2 * CLA0;
        dh_aero = (Fz_aero_c / Kw + Fz_aero_c / Kt) * 1e3; % mm

        fprintf('%6.0f    %5.2f     %7.1f     %7.1f     %7.1f       %6.2f%%       %6.2f%%       %6.2f\n', ...
            Kw/1e3, fr, sigA, sigB, sigC, lossB, lossC, dh_aero);
    end

    % 2. Sweet-spot optimization across 4 track/event profiles
    % Decision vars: Kw in [15, 90] N/mm, zeta in [0.20, 0.90]
    Kw_grid   = linspace(15e3, 90e3, 151);
    zeta_grid = linspace(0.20, 0.90, 71);

    % Event profiles: [name, v_ref, Gd, w_mech, w_aero, w_trans]
    events = {
        'Skidpad (ISO B, v=13 m/s)',           13, Gd_B, 0.65, 0.15, 0.20;
        'Autocross Smooth (ISO B, v=18 m/s)',  18, Gd_B, 0.35, 0.30, 0.35;
        'Autocross Rough (ISO C, v=18 m/s)',   18, Gd_C, 0.50, 0.20, 0.30;
        'High-Speed Aero (ISO A, v=28 m/s)',   28, Gd_A, 0.20, 0.60, 0.20;
        'Endurance Mixed (ISO C, v=20 m/s)',   20, Gd_C, 0.45, 0.30, 0.25
    };

    fprintf('\n=== 2. Track-Weighted Sweet-Spot Optima (Kw*, fr*, zeta*, phi_lag) ===\n');
    for e = 1:size(events, 1)
        ename  = events{e, 1};
        v_ref  = events{e, 2};
        Gd     = events{e, 3};
        w_m    = events{e, 4};
        w_a    = events{e, 5};
        w_t    = events{e, 6};

        bestJ = inf; bestKw = 0; bestZ = 0; bestSig = 0; bestDh = 0; bestLag = 0;
        for Kw = Kw_grid
            Kr = (Kw * Kt) / (Kw + Kt);
            Fz_aero_c = 0.25 * 0.5 * rho * v_ref^2 * CLA0;
            dh_aero_mm = (Fz_aero_c / Kw + Fz_aero_c / Kt) * 1e3;
            % Normalized aero platform penalty (relative to 15 mm budget)
            L_aero = (dh_aero_mm / 15.0)^2;

            % Roll stiffness (springs + 35% ARB contribution)
            Kphi_susp = 1.35 * 0.5 * Kw * T^2; % per axle, 2 axles -> *2
            Kphi_tire = 0.5 * Kt * T^2;
            Kphi_tot  = 2 * (Kphi_susp * Kphi_tire) / (Kphi_susp + Kphi_tire);
            w_roll    = sqrt(Kphi_tot / Ixx_ra);

            for zeta = zeta_grid
                cw = 2 * zeta * sqrt(Kw * m1);
                [sigFz, ~] = qcar_rms(m1, m_nsm, Kw, cw, Kt, f, Gd, n0, v_ref);
                % Mechanical grip loss normalized to Fz0
                L_mech = (sigFz / Fz0)^2 * 4.0;

                % Transient slalom roll phase lag at f_slalom = 1.2 Hz
                w_sl = 2*pi*1.2;
                z_roll = zeta * 0.85; % effective roll damping ratio
                r_w = w_sl / w_roll;
                phi_lag = atan2(2*z_roll*r_w, 1 - r_w^2) * 180/pi; % deg
                % Plus roll angle camber penalty (deg/g)
                roll_grad = (4*m1 * 9.81 * (h_cg - h_rc)) / Kphi_tot * 180/pi;
                L_trans = (phi_lag / 35.0)^2 + (roll_grad / 2.0)^2;

                J = w_m * L_mech + w_a * L_aero + w_t * L_trans;
                if J < bestJ
                    bestJ = J; bestKw = Kw; bestZ = zeta;
                    bestSig = sigFz; bestDh = dh_aero_mm; bestLag = phi_lag;
                end
            end
        end
        Kr_opt = (bestKw * Kt)/(bestKw + Kt);
        fr_opt = (1/(2*pi))*sqrt(Kr_opt / m1);
        fprintf('%-36s | Kw*=%4.1f N/mm (fr*=%4.2f Hz) | zeta*=%4.2f | sigFz=%5.1f N | dh_aero=%4.1f mm | lag=%4.1f deg\n', ...
            ename, bestKw/1e3, fr_opt, bestZ, bestSig, bestDh, bestLag);
    end
end

function [sigFz, sigZrel] = qcar_rms(m1, m2, Kw, cw, Kt, f, Gd_n0, n0, v)
    w = 2*pi*f;
    s = 1i*w;
    % Road temporal PSD: Sh(f) = (Gd_n0 * n0^2 * v) / f^2  [m^2/Hz] for w_iso = 2
    Sh = (Gd_n0 * n0^2 * v) ./ (f.^2);

    % 2-DOF transfer functions from road z_r to z1, z2
    % (m1 s^2 + cw s + Kw) Z1 - (cw s + Kw) Z2 = 0
    % -(cw s + Kw) Z1 + (m2 s^2 + cw s + Kw + Kt) Z2 = Kt Zr
    A11 = m1*s.^2 + cw*s + Kw;
    A12 = -(cw*s + Kw);
    A22 = m2*s.^2 + cw*s + Kw + Kt;
    detA = A11.*A22 - A12.^2;

    H_z2 = (A11 .* Kt) ./ detA;
    H_z1 = (-A12 .* Kt) ./ detA;

    H_Fz   = Kt .* (H_z2 - 1);   % Dynamic tire load N/m
    H_zrel = H_z1 - H_z2;        % Suspension travel m/m

    sigFz   = sqrt(trapz(f, (abs(H_Fz).^2) .* Sh));
    sigZrel = sqrt(trapz(f, (abs(H_zrel).^2) .* Sh));
end
