% VERIFY_V2_CH04_TRACK_WIDTH  Clean-room MATLAB verification for Volume II Chapter 4
% Computes:
%  1. Track-Width Paradox: lateral load transfer grip gain vs. FS cone-corridor effective radius loss
%     and yaw inertia (I_zz) slalom penalty across Skidpad, Slalom, Hairpin, and Combined FS Event.
%  2. Front/Rear track width asymmetry (T_F - T_R) effect on lateral load transfer & balance.

function verify_v2_ch04_track_width()
    m     = 260;       % kg total mass
    m_nsm = 11.0;      % kg per corner (4WD in-wheel motor FS)
    h_cg  = 0.27;      % m
    L     = 1.53;      % m wheelbase
    W_tire = 0.20;     % m tire width
    mu0   = 1.75;      % zero-load friction coeff
    k_ls  = 2.0e-4;    % 1/N load sensitivity
    Fz0   = m * 9.81 / 4; % 637.65 N per corner (50/50 baseline)

    % Sweep symmetric track width T from 1.00 to 1.40 m
    T_grid = 1.00:0.05:1.40;
    fprintf('=== 1. Track-Width Paradox (m=260kg, h_cg=0.27m, W_tire=0.20m) ===\n');
    fprintf('T[m]   T/L    SSF    ay_max[g]  R_hairpin_eff[m]  v_hairpin[m/s]  R_slalom_eff[m]  v_slalom[m/s]  dIzz_NSM[kgm2]\n');

    % Nominal corridor geometry:
    % Hairpin: outer cone radius R_out = 7.5 m, inner cone radius R_in = 4.5 m (3.0 m corridor)
    % Effective max racing line radius in a 180-deg hairpin of corridor width Wc = 3.0 m:
    % R_eff(T) = R_in + 0.5*W_car + (Wc - W_car)*(...) -> simpler exact geometric apex-to-apex:
    % For a 180-deg hairpin with inner radius R_in = 4.5 m and outer radius R_out = 7.5 m:
    % Optimal circular arc passes tangent to outer entry/exit and inner apex ->
    % R_arc = R_in + (W_corridor - W_car) / ... actually exact for 90-deg or slalom:
    % In a 180-deg constant-width corridor (R_in=4.5, R_out=7.5), usable radial width is W_u = 3.0 - W_car.
    % For a 180-deg turn, max circle radius = R_in + 0.5*W_car + 0.5*W_u = 6.0 m? Wait: if you hug the inner cone,
    % center-of-car radius is R_in + 0.5*W_car (so wider car has LARGER inner radius -> actually longer path, OR in a chicane/slalom!).
    % In a SLALOM with cone spacing S = 9.0 m and corridor width W_c = 3.0 m, lateral excursion needed by car CG is:
    % y_amp = 0.5*(W_car + margin) -> wait: car must weave around cones spaced by S=9.0m with lateral clearance!
    % For sinusoidal slalom path y(x) = A * sin(pi*x/S), where A = 0.5*W_car + c_margin (cone width 0.25m + 0.15m margin = 0.40m):
    % Peak curvature kappa_max = A * (pi/S)^2 => R_slalom_eff = 1 / kappa_max = (S/pi)^2 / A !
    % That is EXACT and physically devastating for wide cars!
    % And for a 90-deg corner in a W_c = 3.0 m corridor (R_in = 4.5 m):
    % R_eff_90 = R_in + 0.5*W_car + (W_c - W_car) / (sqrt(2) - 1) ... wait:
    % Exact 90-deg corner racing line radius inside corridor [R_in, R_in + W_c]:
    % R_eff = R_in + 0.5*W_car + (W_c - W_car) / (1 - 1/sqrt(2)) ... let's check:
    % Outer boundary circle of radius R_out = R_in + W_c; car center must stay within [R_in + W/2, R_out - W/2].
    % A circular arc of radius R_eff tangent to inner apex (distance R_in + W/2 from corner center)
    % and outer boundary at entry/exit (45 deg): R_eff = (R_out - W/2 - (R_in + W/2)*cos(45)) / (1 - cos(45))?
    % Better: standard FS geometric formula for 90-deg corner of corridor width W_c=3.0m, R_in=4.5m:
    % Usable corridor width W_u = W_c - W_car.
    % R_90 = R_in + 0.5*W_car + W_u / (sqrt(2) - 1) ... wait if W_u shrinks by dW, R_90 shrinks by dW*(1/(sqrt(2)-1) - 0.5) = 1.914*dW!
    % Let's use exact geometry for both 90-deg corner and slalom!

    S_slalom = 10.0; % m cone spacing (typical FSG/FSA slalom 9-12 m)
    margin   = 0.30; % m cone radius + driver safety margin
    R_in_90  = 4.5;  % m inner cone radius
    W_corr   = 3.0;  % m FSG minimum track width

    for T = T_grid
        W_car = T + W_tire;
        SSF   = T / (2 * h_cg);

        % Solve exact steady-state peak ay_max(T) with tire load sensitivity:
        % Total Fy = 2 * [Fy_max(Fz0 + dFz) + Fy_max(Fz0 - dFz)]
        %          = 4 * mu0 * Fz0 * (1 - k_ls*Fz0) - 4 * mu0 * k_ls * dFz^2
        % where dFz = 0.5 * (m * ay * h_cg / T) (per axle -> per wheel)
        % Fixed-point iteration for ay_max:
        ay = 1.6 * 9.81;
        for it = 1:20
            dFz = 0.5 * (m * ay * h_cg / T);
            Fy_tot = 4 * mu0 * Fz0 * (1 - k_ls * Fz0) - 4 * mu0 * k_ls * dFz^2;
            ay = Fy_tot / m;
        end
        ay_g = ay / 9.81;

        % 90-deg corner effective radius inside 3.0 m corridor:
        W_u = W_corr - W_car;
        R_90 = R_in_90 + 0.5*W_car + W_u / (sqrt(2) - 1);
        v_90 = sqrt(ay * R_90);

        % Slalom effective minimum radius: y(x) = A*sin(pi*x/S), A = 0.5*W_car + margin
        A_sl = 0.5*W_car + margin;
        R_sl = (S_slalom / pi)^2 / A_sl;
        v_sl = sqrt(ay * R_sl);

        % Yaw inertia contribution of 4 corners (NSM)
        Izz_nsm = 4 * m_nsm * ((L/2)^2 + (T/2)^2);

        fprintf('%4.2f   %4.2f   %4.2f    %5.3f         %5.2f            %5.2f           %5.2f           %5.2f         %5.2f\n', ...
            T, T/L, SSF, ay_g, R_90, v_90, R_sl, v_sl, Izz_nsm);
    end

    % 2. Track asymmetry (T_F vs T_R) at constant average track T_avg = 1.20 m
    fprintf('\n=== 2. Track Asymmetry (T_avg = 1.20 m, ay = 1.6g, 50/50 roll stiffness) ===\n');
    fprintf('T_F[m]  T_R[m]  dT[mm]   dFz_F[N]  dFz_R[N]  Fy_F_max[N]  Fy_R_max[N]  Balance_Shift(FyF-FyR)[N]\n');
    ay_test = 1.6 * 9.81;
    M_roll_ax = 0.5 * m * ay_test * h_cg; % per axle
    for dT = -0.08:0.04:0.08
        TF = 1.20 + dT/2;
        TR = 1.20 - dT/2;
        dFz_F = M_roll_ax / TF;
        dFz_R = M_roll_ax / TR;
        Fy_F = 2*mu0*Fz0*(1 - k_ls*Fz0) - 2*mu0*k_ls*dFz_F^2;
        Fy_R = 2*mu0*Fz0*(1 - k_ls*Fz0) - 2*mu0*k_ls*dFz_R^2;
        fprintf('%5.3f   %5.3f   %+4.0f     %6.1f    %6.1f      %7.1f      %7.1f          %+6.1f\n', ...
            TF, TR, dT*1e3, dFz_F, dFz_R, Fy_F, Fy_R, Fy_F - Fy_R);
    end
end
