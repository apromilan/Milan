% VERIFY_V2_CH03_TOPOLOGY  Clean-room MATLAB verification for Volume II Chapter 3
% 1. 10-inch in-wheel motor packaging KPI floor for DAA vs 5-Link Multilink
% 2. 6x6 Elastokinematic compliance tensor C = (J' * K_link * J)^(-1) under braking & cornering

function verify_v2_ch03_topology()
    % --- PART 1: 10" Rim + In-Wheel Motor Packaging KPI Floor ---
    Rw = 228;           % mm loaded wheel radius (18" OD FS tire on 10" rim)
    z_lbj = 140;        % mm lower ball joint height
    z_ubj = 315;        % mm upper ball joint height (inside 10" rim ID ~230mm -> +-95mm from WC)
    % In a 4WD in-wheel motor setup, motor + planetary gearbox occupy the hub center,
    % pushing physical DAA upper ball joint inboard by dy_ubj_min ~ 55-70 mm from wheel centerline,
    % while lower ball joint sits at dy_lbj ~ 25-35 mm inboard.
    fprintf('=== 1. Packaging KPI vs Scrub Radius (10" Rim, Rw=%.0f mm, z_LBJ=%.0f, z_UBJ=%.0f) ===\n', Rw, z_lbj, z_ubj);
    fprintf('Layout                 | dy_UBJ[mm] | dy_LBJ[mm] | KPI[deg] | Scrub r_s[mm] | Camber@20deg_steer(outer/inner)\n');
    cases = {
        'DAA (2WD, no motor)',    35, 18;
        'DAA (4WD, motor tight)', 68, 32;
        '4-Link (split lower)',   55, 22; % virtual lower pivot moves outboard
        '5-Link ML (virtual ISA)',40, 18  % virtual upper & lower pivots move outboard inside rim!
    };
    caster = 6.0; % deg
    for i = 1:size(cases, 1)
        name = cases{i, 1};
        dyU  = cases{i, 2};
        dyL  = cases{i, 3};
        kpi  = atand((dyU - dyL) / (z_ubj - z_lbj));
        % Scrub radius at z=0: dy_ground = dyL - z_lbj * tand(kpi)
        r_s  = dyL - z_lbj * tand(kpi);
        % Approx steering camber change at delta = 20 deg:
        % Outer wheel: -caster*sind(d) + kpi*(1 - cosd(d))
        % Inner wheel: +caster*sind(d) + kpi*(1 - cosd(d))
        d = 20;
        dc_out = -caster*sind(d) + kpi*(1 - cosd(d));
        dc_in  = +caster*sind(d) + kpi*(1 - cosd(d));
        fprintf('%-22s |    %5.1f   |    %5.1f   |  %5.2f   |    %6.2f     |  %+.2f deg / %+.2f deg\n', ...
            name, dyU, dyL, kpi, r_s, dc_out, dc_in);
    end

    % --- PART 2: Elastokinematic Compliance Matrix C = (J' K J)^(-1) ---
    % Representative front-left corner (WC at [0, 600, 228] mm, CP at [0, 600, 0] mm)
    % 5 links + 1 pushrod (6 constraints total for locked heave compliance analysis!)
    % Compare DAA (shared outboard BJ) vs 5-Link ML (separated outboard joints)
    % Axial link stiffness: k_link = (E*A/L) in series with 2 rod-ends (k_be = 40 kN/mm each)
    % Typical 4130/CFRP rod: k_rod ~ 45 kN/mm; series with 2 rod-ends -> k_eff ~ 14 kN/mm
    k_rod = 14000; % N/mm per link
    k_pr  = 25000; % N/mm effective locked pushrod/rocker axial stiffness (compliance test)

    % DAA hardpoints [Inboard; Outboard] in mm (WC = [0, 600, 228])
    % Upper A-arm: UF, UR meet at UBJ [ -10, 535, 315]
    % Lower A-arm: LF, LR meet at LBJ [  +8, 568, 140]
    % Tie-rod: TR_in [-55, 210, 175] -> TR_out [-68, 545, 175]
    % Pushrod: PR_in [  0, 290, 440] -> PR_out [  0, 540, 160]
    DAA_in  = [ 140, 240, 310;  -150, 240, 310;   160, 210, 145;  -150, 210, 145;  -55, 210, 175;    0, 290, 440];
    DAA_out = [ -10, 535, 315;   -10, 535, 315;     8, 568, 140;     8, 568, 140;  -68, 545, 175;    0, 540, 160];

    % 5-Link ML: separated outboard joints (wider fore-aft spread on upright -> higher toe-moment resistance!)
    ML_in   = [ 145, 240, 310;  -155, 240, 310;   165, 210, 145;  -155, 210, 145;  -55, 210, 175;    0, 290, 440];
    ML_out  = [  25, 538, 315;   -45, 538, 315;    45, 565, 140;   -35, 565, 140;  -72, 545, 175;    0, 540, 160];

    WC = [0, 600, 228];
    CP = [0, 600, 0];
    k_vec = [k_rod, k_rod, k_rod, k_rod, k_rod, k_pr];

    fprintf('\n=== 2. Elastokinematic Compliance under Braking (Fx=-2500 N) & Cornering (Fy=2500 N, tp=25mm) ===\n');
    eval_compliance('Double A-Arm (DAA)', DAA_in, DAA_out, WC, CP, k_vec);
    eval_compliance('5-Link Multilink (ML)', ML_in, ML_out, WC, CP, k_vec);
end

function eval_compliance(label, Pin, Pout, WC, CP, k_vec)
    % Build 6x6 Wrench-to-Link Jacobian J (each row i: [u_i', (r_i x u_i)']) about WC
    J = zeros(6, 6);
    for i = 1:6
        v = Pout(i,:) - Pin(i,:);
        u = v / norm(v);
        r = Pout(i,:) - WC; % mm
        J(i, 1:3) = u;
        J(i, 4:6) = cross(r, u);
    end
    K_susp = J' * diag(k_vec) * J; % 6x6 stiffness at WC [N/mm, N*mm/rad]
    C_susp = inv(K_susp);

    % Load Case 1: Braking Fx = -2500 N at CP (r_cp = CP - WC = [0, 0, -228])
    r_cp = CP - WC;
    F_brk = [-2500, 0, 0];
    W_brk = [F_brk, cross(r_cp, F_brk)]';
    q_brk = C_susp * W_brk; % [dx, dy, dz (mm); d_rx(camber), d_ry, d_rz(toe) (rad)]

    % Load Case 2: Cornering Fy = +2500 N at CP with pneumatic trail tp = 25 mm behind CP (-x)
    r_cor = (CP + [-25, 0, 0]) - WC;
    F_cor = [0, 2500, 0];
    W_cor = [F_cor, cross(r_cor, F_cor)]';
    q_cor = C_susp * W_cor;

    fprintf('%-22s | Braking: dToe=%+.3f deg, dCamber=%+.3f deg | Cornering: dToe=%+.3f deg, dCamber=%+.3f deg\n', ...
        label, rad2deg(q_brk(6)), rad2deg(q_brk(4)), rad2deg(q_cor(6)), rad2deg(q_cor(4)));
end
