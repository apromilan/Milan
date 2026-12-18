function io = sd_params_io()
%SD_PARAMS_IO Alapertelmezett parameterek, metaadatok es verziozott Excel I/O
%   (Inputs/Vehicle/Vehicle_Params*.xlsx es Inputs/Dampers/Damper_Matrix*.xlsx).

    io.default_params      = @default_params;
    io.get_preset          = @get_preset;
    io.default_damper      = @default_damper_matrix;
    io.params_to_rows      = @params_to_rows;
    io.rows_to_params      = @rows_to_params;
    io.read_params_excel   = @read_params_excel;
    io.write_params_excel  = @write_params_excel;
    io.read_damper_excel   = @read_damper_excel;
    io.write_damper_excel  = @write_damper_excel;
    io.seed_defaults       = @seed_default_param_files;
    io.build_P_O           = @build_P_O;
end

function cfg = default_params()
    cfg = struct();

    % --- Kezi Setup (SpringDamper_Calc) ---
    cfg.K_spring_F    = 200;          % [lbs/in]
    cfg.K_spring_R    = 225;          % [lbs/in]
    cfg.STAB_SETUP    = 'roll-roll';  % 'roll-roll' | 'roll-heave' | 'heave-roll' | 'heave-heave' | 'none-none'
    cfg.K_ARB_F       = 130783.38;    % [N/m]
    cfg.K_ARB_R       = 107497.93;    % [N/m]
    cfg.K_HEAVE_F     = 0;            % [N/m]
    cfg.K_HEAVE_R     = 0;            % [N/m]
    cfg.h_RC_F        = 0.040;        % [m] (FS aero tipikus: 25..60 mm)
    cfg.h_RC_R        = 0.060;        % [m] (FS aero tipikus: 40..85 mm)
    cfg.CLICK_F       = '4 4 3 3';    % [LSR LSC HSR HSC] 1..6
    cfg.CLICK_R       = '4 4 3 3';    % [LSR LSC HSR HSC] 1..6

    % --- Jarmu, Geometria, Tomegek ---
    cfg.valtoszam     = 175.128;      % [N/m / lbs/in]
    cfg.g             = 9.81;         % [m/s^2]
    cfg.m_total       = 254.47;       % [kg] (= m_SM + 2*m_NSM_F + 2*m_NSM_R)
    cfg.distrF        = 0.50;         % [-]
    cfg.m_SM          = 212.67;       % [kg]
    cfg.m_NSM_F       = 10.45;        % [kg] (41.8/4)
    cfg.m_NSM_R       = 10.45;        % [kg]
    cfg.L             = 1.54;         % [m]
    cfg.T_F           = 1.20;         % [m]
    cfg.T_R           = 1.20;         % [m]
    cfg.h_CG_SM       = 0.290;        % [m]
    cfg.h_CG_total    = 0.274;        % [m] (tomegsulyozott atlag: (m_SM*h_SM + 4*m_NSM*h_NSM)/m_total)
    cfg.h_CG_NSM      = 0.193;        % [m] (16" FS gumi dinamikus sugar)
    cfg.theta_x_CG    = 25.5;         % [kg*m^2] (FS rugozott tomeg roll tehetetlensegi nyomatek)
    cfg.K_chassis_deg = 3500;         % [Nm/deg]
    cfg.K_Tire_lbs    = 588;          % [lbs/in]
    cfg.a_lat_g       = 2.0;          % [G]
    cfg.ARB_ROLL_T2_4 = 1;            % 1=true, 0=false

    % --- Aero & Dinamikus magassagok ---
    cfg.rho_air       = 1.2;          % [kg/m^3]
    cfg.CLA           = 5.0;          % [m^2]
    cfg.aero_distr_F  = 0.50;         % [-]
    cfg.v_max_kmh     = 120;          % [km/h]
    cfg.h_static_F_mm = 34;           % [mm]
    cfg.h_static_R_mm = 34;           % [mm]
    cfg.DYN_HEIGHT    = 1;            % 1=true, 0=false
    cfg.k_RC_F        = 1.05;         % [-]
    cfg.k_RC_R        = 1.05;         % [-]
    cfg.v_corner_kmh  = 45;           % [km/h]

    % --- Celok & Korlatok (FS Aero fizikai celok — gumi soros merevseggel!) ---
    cfg.PHI_RANGE_DEG     = '0.60 1.20';
    cfg.TLTD_RANGE        = '48 55';
    cfg.MN_RANGE          = '45 60';
    cfg.F_RIDE_RANGE_F    = '3.3 4.3';
    cfg.F_RIDE_RANGE_R    = '3.6 4.7';
    cfg.F_RIDE_TARGET     = '3.80 4.15';
    cfg.XI_TARGET_F       = '0.70 0.45 0.45 0.30';
    cfg.XI_TARGET_R       = '0.70 0.45 0.45 0.30';
    cfg.FLAT_RIDE_RANGE   = '1.05 1.18';
    cfg.OBJ_MODE          = 'Pro3Pillar'; % 'Pro3Pillar' | 'Legacy'
    cfg.W_AERO_PLAT       = 0.50;
    cfg.W_GRIP_ARMS       = 0.30;
    cfg.W_TRANS_RESP      = 0.20;
    cfg.AERO_DROP_REF_MM  = 15;
    cfg.RAKE_REF_MM       = 3.0;
    cfg.PHI_REF_DEG       = 0.90;
    cfg.ARMS_REF          = 115000;
    cfg.H_MIN_MM          = 10;
    cfg.AERO_WITHIN_TRAVEL = 1;
    cfg.TRAVEL_TOTAL_MM   = 52;
    cfg.TRAVEL_BUMP_MM    = 27;
    cfg.DAMPER_STROKE_MM  = 55;
    cfg.DAMPER_LMAX_MM    = 200;
    cfg.MR_MIN            = 0.80;
    cfg.MR_MAX            = 1.50;

    % --- Sulyok & Reaktivitas ---
    cfg.W_F               = 20;
    cfg.W_XI              = 10;
    cfg.W_ARMS            = 2;
    cfg.W_FROLL           = 10;
    cfg.F_ROLL_REF        = 12;
    cfg.W_JACK            = 0.5;
    cfg.JACK_REF_MM       = 3.0;
    cfg.JACK_MAX_MM       = 5.0;
    cfg.W_REACT           = 0.2;
    cfg.LAG_REF_DEG       = 8.0;
    cfg.W_GEO             = 1.0;
    cfg.GEO_TARGET        = 28;
    cfg.GEO_REF           = 10;
    cfg.W_TLTD            = 0.4;
    cfg.TLTD_TARGET       = 51.5;
    cfg.TLTD_REF          = 3.0;
    cfg.SLALOM_V_KMH      = 45;
    cfg.SLALOM_SPACING_M  = 8;
    cfg.LAG_MAX_DEG       = 15;
    cfg.GEO_SHARE_MIN     = 18;
    cfg.ROLL_GRAD_MAX_DEG_G = 0.65;

    % --- Optimalizalo beallitasok (SpringDamper_Optimalization) ---
    cfg.SPRING_LIST_F     = '150 175 200 225 250 300 350 400';
    cfg.SPRING_LIST_R     = '150 175 200 225 250 300 350 400';
    cfg.STAB_MODES_F      = '0 1 2';
    cfg.STAB_MODES_R      = '0 1 2';
    cfg.MR_ORDER_LIST     = '1';
    cfg.MR_M0_SPRING      = '0.90 1.35';
    cfg.MR_M0_ARB         = '1.00 2.50';
    cfg.MR_M1_RANGE       = '-0.015 0.015';
    cfg.MR_M2_RANGE       = '-5e-4 5e-4';
    cfg.K_ARB_MAX         = 200000;
    cfg.K_HEAVE_MAX       = 200000;
    cfg.OPT_RC            = 1;
    cfg.RC_RANGE_F        = '0.025 0.060';
    cfg.RC_RANGE_R        = '0.040 0.085';
    cfg.N_STARTS          = 2;
    cfg.N_KEEP            = 20;
    cfg.TAU_STEER         = 0.1;
    cfg.ZETA_ROLL_TRANSIENT = 0.7;
end

function cfg = get_preset(name, base_cfg)
%GET_PRESET Elore beallitott target presetek (megorzve a jarmu tomeg/geometria adatait).
%   name: 'Aero' | 'Reaktiv' | 'Tapadas'
    if nargin < 2 || isempty(base_cfg)
        cfg = default_params();
    else
        cfg = base_cfg;
    end

    switch lower(strtrim(name))
        case 'aero'
            cfg.h_RC_F            = 0.040;
            cfg.h_RC_R            = 0.060;
            cfg.OPT_RC            = 1;
            cfg.RC_RANGE_F        = '0.025 0.060';
            cfg.RC_RANGE_R        = '0.040 0.085';
            cfg.OBJ_MODE          = 'Pro3Pillar';
            cfg.W_AERO_PLAT       = 0.50;
            cfg.W_GRIP_ARMS       = 0.30;
            cfg.W_TRANS_RESP      = 0.20;
            cfg.PHI_RANGE_DEG     = '0.60 1.20';
            cfg.PHI_REF_DEG       = 0.90;
            cfg.ROLL_GRAD_MAX_DEG_G = 0.65;
            cfg.TLTD_RANGE        = '48 55';
            cfg.TLTD_TARGET       = 51.5;
            cfg.MN_RANGE          = '45 60';
            cfg.F_RIDE_RANGE_F    = '3.3 4.3';
            cfg.F_RIDE_RANGE_R    = '3.6 4.7';
            cfg.F_RIDE_TARGET     = '3.80 4.15';
            cfg.FLAT_RIDE_RANGE   = '1.05 1.18';
            cfg.XI_TARGET_F       = '0.70 0.45 0.45 0.30';
            cfg.XI_TARGET_R       = '0.70 0.45 0.45 0.30';
            cfg.AERO_DROP_REF_MM  = 15;
            cfg.RAKE_REF_MM       = 3.0;
            cfg.ARMS_REF          = 115000;
            cfg.H_MIN_MM          = 10;
            cfg.JACK_REF_MM       = 3.0;
            cfg.JACK_MAX_MM       = 5.0;
            cfg.GEO_TARGET        = 28;
            cfg.GEO_SHARE_MIN     = 18;
            cfg.LAG_REF_DEG       = 8.0;
            cfg.LAG_MAX_DEG       = 15;
            cfg.TRAVEL_TOTAL_MM   = 52;
            cfg.TRAVEL_BUMP_MM    = 27;
            cfg.DAMPER_STROKE_MM  = 55;

        case {'reaktiv', 'reactive'}
            % Szlalom & Reaktivitas preset — RC optimalizalas bekapcsolva (OPT_RC = 1)!
            % Cel: minimalis faziskeses, gyors roll valasz (zeta_roll ~ 0.7), kontrollalt jacking.
            cfg.h_RC_F            = 0.060;
            cfg.h_RC_R            = 0.085;
            cfg.OPT_RC            = 1;
            cfg.RC_RANGE_F        = '0.030 0.090';
            cfg.RC_RANGE_R        = '0.045 0.120';
            cfg.OBJ_MODE          = 'Pro3Pillar';
            cfg.W_AERO_PLAT       = 0.25;
            cfg.W_GRIP_ARMS       = 0.25;
            cfg.W_TRANS_RESP      = 0.50;
            cfg.PHI_RANGE_DEG     = '0.45 0.85';
            cfg.PHI_REF_DEG       = 0.65;
            cfg.ROLL_GRAD_MAX_DEG_G = 0.45;
            cfg.TLTD_RANGE        = '47 54';
            cfg.TLTD_TARGET       = 50.0;
            cfg.MN_RANGE          = '45 60';
            cfg.F_RIDE_RANGE_F    = '3.5 4.5';
            cfg.F_RIDE_RANGE_R    = '3.8 4.9';
            cfg.F_RIDE_TARGET     = '4.00 4.40';
            cfg.FLAT_RIDE_RANGE   = '1.05 1.18';
            cfg.XI_TARGET_F       = '0.72 0.52 0.45 0.32';
            cfg.XI_TARGET_R       = '0.72 0.52 0.45 0.32';
            cfg.AERO_DROP_REF_MM  = 15;
            cfg.RAKE_REF_MM       = 3.0;
            cfg.ARMS_REF          = 115000;
            cfg.H_MIN_MM          = 9;
            cfg.JACK_REF_MM       = 4.0;
            cfg.JACK_MAX_MM       = 6.5;
            cfg.GEO_TARGET        = 35;
            cfg.GEO_SHARE_MIN     = 22;
            cfg.LAG_REF_DEG       = 4.0;
            cfg.LAG_MAX_DEG       = 8.0;
            cfg.TRAVEL_TOTAL_MM   = 52;
            cfg.TRAVEL_BUMP_MM    = 27;
            cfg.DAMPER_STROKE_MM  = 55;

        case {'tapadas', 'grip'}
            cfg.h_RC_F            = 0.045;
            cfg.h_RC_R            = 0.065;
            cfg.OPT_RC            = 1;
            cfg.RC_RANGE_F        = '0.020 0.065';
            cfg.RC_RANGE_R        = '0.035 0.090';
            cfg.OBJ_MODE          = 'Pro3Pillar';
            cfg.W_AERO_PLAT       = 0.20;
            cfg.W_GRIP_ARMS       = 0.60;
            cfg.W_TRANS_RESP      = 0.20;
            cfg.PHI_RANGE_DEG     = '0.70 1.40';
            cfg.PHI_REF_DEG       = 1.05;
            cfg.ROLL_GRAD_MAX_DEG_G = 0.75;
            cfg.TLTD_RANGE        = '47 54';
            cfg.TLTD_TARGET       = 50.5;
            cfg.MN_RANGE          = '45 60';
            cfg.F_RIDE_RANGE_F    = '3.0 4.0';
            cfg.F_RIDE_RANGE_R    = '3.3 4.4';
            cfg.F_RIDE_TARGET     = '3.40 3.80';
            cfg.FLAT_RIDE_RANGE   = '1.05 1.20';
            cfg.XI_TARGET_F       = '0.65 0.40 0.40 0.25';
            cfg.XI_TARGET_R       = '0.65 0.40 0.40 0.25';
            cfg.AERO_DROP_REF_MM  = 18;
            cfg.RAKE_REF_MM       = 4.0;
            cfg.ARMS_REF          = 115000;
            cfg.H_MIN_MM          = 8;
            cfg.JACK_REF_MM       = 3.5;
            cfg.JACK_MAX_MM       = 5.5;
            cfg.GEO_TARGET        = 28;
            cfg.GEO_SHARE_MIN     = 18;
            cfg.LAG_REF_DEG       = 9.0;
            cfg.LAG_MAX_DEG       = 16;
            cfg.TRAVEL_TOTAL_MM   = 52;
            cfg.TRAVEL_BUMP_MM    = 27;
            cfg.DAMPER_STROKE_MM  = 55;
    end
end

function C = default_damper_matrix()
    C = [
        51081.6,  9940.1, 3916.0, 1962.9, 1129.1, 601.9;
        61889.8, 11165.6, 5319.1, 2375.7,  960.1, 944.1;
         2040.3,  1402.4, 1457.8, 1212.2,  569.6, 386.4;
         2253.6,  1929.4, 1659.3, 1029.9,  621.4, 445.1
    ];
end

function meta = param_metadata()
    meta = {
        % Nev, Csoport, Mertekegyseg, Leiras
        'K_spring_F',     'Setup',  'lbs/in', 'Első főrugó merevsége (kézi)';
        'K_spring_R',     'Setup',  'lbs/in', 'Hátsó főrugó merevsége (kézi)';
        'STAB_SETUP',     'Setup',  'text',   'Stabilizátor mód: roll-roll | roll-heave | heave-roll | heave-heave | none-none';
        'K_ARB_F',        'Setup',  'N/m',    'Első ARB össz tangenciális merevség (K_ARB = 2*K_droplink = 4*K_1fix; ld. ARB & ANSYS Súgó)';
        'K_ARB_R',        'Setup',  'N/m',    'Hátsó ARB össz tangenciális merevség (K_ARB = 2*K_droplink = 4*K_1fix; ld. ARB & ANSYS Súgó)';
        'K_HEAVE_F',      'Setup',  'N/m',    'Első heave (Z-bar) össz tangenciális merevség (K_HEAVE = 2*K_droplink = 4*K_1fix)';
        'K_HEAVE_R',      'Setup',  'N/m',    'Hátsó heave (Z-bar) össz tangenciális merevség (K_HEAVE = 2*K_droplink = 4*K_1fix)';
        'h_RC_F',         'Setup',  'm',      'Első statikus Roll Center magasság';
        'h_RC_R',         'Setup',  'm',      'Hátsó statikus Roll Center magasság';
        'CLICK_F',        'Setup',  '1..6',   'Első damper clickek [LSR LSC HSR HSC]';
        'CLICK_R',        'Setup',  '1..6',   'Hátsó damper clickek [LSR LSC HSR HSC]';

        'm_total',        'Jármű',  'kg',     'Teljes tömeg (autó + pilóta)';
        'distrF',         'Jármű',  '-',      'Első tengelyre eső tömegarány';
        'm_SM',           'Jármű',  'kg',     'Rugózott tömeg';
        'm_NSM_F',        'Jármű',  'kg',     'Első sarki rugózatlan tömeg';
        'm_NSM_R',        'Jármű',  'kg',     'Hátsó sarki rugózatlan tömeg';
        'L',              'Jármű',  'm',      'Tengelytáv';
        'T_F',            'Jármű',  'm',      'Első nyomtáv';
        'T_R',            'Jármű',  'm',      'Hátsó nyomtáv';
        'h_CG_SM',        'Jármű',  'm',      'Rugózott tömeg CoG magassága';
        'h_CG_total',     'Jármű',  'm',      'Teljes autó CoG magassága';
        'h_CG_NSM',       'Jármű',  'm',      'Rugózatlan tömeg CoG magassága';
        'theta_x_CG',     'Jármű',  'kg*m^2', 'Roll tehetetlenségi nyomaték';
        'K_chassis_deg',  'Jármű',  'Nm/deg', 'Váz torziós merevsége (Inf = merev)';
        'K_Tire_lbs',     'Jármű',  'lbs/in', 'Gumi függőleges merevsége';
        'a_lat_g',        'Jármű',  'G',      'Cél oldalgyorsulás';
        'ARB_ROLL_T2_4',  'Jármű',  '0/1',    'ARB roll-merevség T^2/4 szorzóval (1=igen)';
        'valtoszam',      'Jármű',  'N/m/lb', 'lbs/in -> N/m átváltószám';
        'g',              'Jármű',  'm/s^2',  'Gravitációs gyorsulás';

        'rho_air',        'Aero',   'kg/m^3', 'Levegő sűrűsége';
        'CLA',            'Aero',   'm^2',    'Leszorítóerő-tényező (CL*A)';
        'aero_distr_F',   'Aero',   '-',      'Első aero arány';
        'v_max_kmh',      'Aero',   'km/h',   'Hasmagasság-vizsgálat felső sebessége';
        'h_static_F_mm',  'Aero',   'mm',     'Első statikus hasmagasság';
        'h_static_R_mm',  'Aero',   'mm',     'Hátsó statikus hasmagasság';
        'DYN_HEIGHT',     'Aero',   '0/1',    'Dinamikus CoG + RC (aero + jacking)';
        'k_RC_F',         'Aero',   '-',      'Első RC követési tényező (dRC/dheave)';
        'k_RC_R',         'Aero',   '-',      'Hátsó RC követési tényező (dRC/dheave)';
        'v_corner_kmh',   'Aero',   'km/h',   'Kanyarsebesség (aero lesüllyedéshez)';

        'PHI_RANGE_DEG',  'Célok',  'deg',    'Egyensúlyi dőlésszög tartomány [min max]';
        'TLTD_RANGE',     'Célok',  '%',      'TLTD első arány tartomány [min max]';
        'MN_RANGE',       'Célok',  '%',      'Magic Number tartomány [min max]';
        'F_RIDE_RANGE_F', 'Célok',  'Hz',     'Első ride frekvencia korlát [min max]';
        'F_RIDE_RANGE_R', 'Célok',  'Hz',     'Hátsó ride frekvencia korlát [min max]';
        'F_RIDE_TARGET',  'Célok',  'Hz',     'Statikus ride frekvencia cél [F R]';
        'XI_TARGET_F',    'Célok',  '-',      'Első cél xi [LSR LSC HSR HSC] (aszimmetrikus: reb > comp)';
        'XI_TARGET_R',    'Célok',  '-',      'Hátsó cél xi [LSR LSC HSR HSC] (aszimmetrikus: reb > comp)';
        'FLAT_RIDE_RANGE','Célok',  '-',      'Flat-Ride arány korlát f_R / f_F [min max]';
        'OBJ_MODE',       'Súlyok', 'text',   'Célfüggvény mód: Pro3Pillar (3 pillér) | Legacy (régi)';
        'W_AERO_PLAT',    'Súlyok', '-',      'Pro3Pillar: Aero-platform súly (hasmagasság, rake, roll, jacking)';
        'W_GRIP_ARMS',    'Súlyok', '-',      'Pro3Pillar: Mechanikai tapadás súly (abszolút A_RMS + xi)';
        'W_TRANS_RESP',   'Súlyok', '-',      'Pro3Pillar: Tranziens reakció súly (fáziskésés + geo átadás)';
        'AERO_DROP_REF_MM','Súlyok','mm',     'Pro3Pillar: Aero lesüllyedés referencia [mm]';
        'RAKE_REF_MM',    'Súlyok', 'mm',     'Pro3Pillar: Aero rake-változás referencia [mm]';
        'PHI_REF_DEG',    'Súlyok', 'deg',    'Pro3Pillar: Dőlésszög referencia [deg]';
        'ARMS_REF',       'Súlyok', 'N/m',    'Pro3Pillar: Abszolút A_RMS referencia [N/m]';
        'H_MIN_MM',       'Célok',  'mm',     'Minimális hasmagasság';
        'AERO_WITHIN_TRAVEL','Célok','0/1',   'Aero berugózás a kerékúton belül';
        'TRAVEL_TOTAL_MM','Célok',  'mm',     'Teljes kerékút';
        'TRAVEL_BUMP_MM', 'Célok',  'mm',     'Berugózási út (bump)';
        'DAMPER_STROKE_MM','Célok', 'mm',     'Damper löket';
        'DAMPER_LMAX_MM', 'Célok',  'mm',     'Damper max hossz (kihúzva)';
        'MR_MIN',         'Célok',  '-',      'MR alsó határ';
        'MR_MAX',         'Célok',  '-',      'MR felső határ';

        'W_F',            'Súlyok', '-',      'Ride frekvencia súly';
        'W_XI',           'Súlyok', '-',      'Relatív csillapítás (xi) súly';
        'W_ARMS',         'Súlyok', '-',      'A_RMS többlet súly';
        'W_FROLL',        'Súlyok', '-',      'Roll frekvencia súly';
        'F_ROLL_REF',     'Súlyok', 'Hz',     'Roll frekvencia referencia';
        'W_JACK',         'Súlyok', '-',      'Jacking súly';
        'JACK_REF_MM',    'Súlyok', 'mm',     'Jacking referencia';
        'JACK_MAX_MM',    'Súlyok', 'mm',     'Max megengedett jacking';
        'W_REACT',        'Súlyok', '-',      'Szlalom fáziskésés súly';
        'LAG_REF_DEG',    'Súlyok', 'deg',    'Fáziskésés referencia';
        'W_GEO',          'Súlyok', '-',      'Geometriai átadás hiány súly';
        'GEO_TARGET',     'Súlyok', '%',      'Geometriai átadás cél';
        'GEO_REF',        'Súlyok', '%',      'Geometriai átadás referencia';
        'W_TLTD',         'Súlyok', '-',      'TLTD cél súly';
        'TLTD_TARGET',    'Súlyok', '%',      'TLTD cél érték';
        'TLTD_REF',       'Súlyok', '%',      'TLTD referencia';
        'SLALOM_V_KMH',   'Súlyok', 'km/h',   'Szlalom sebesség';
        'SLALOM_SPACING_M','Súlyok','m',      'Szlalom bójatávolság';
        'LAG_MAX_DEG',    'Súlyok', 'deg',    'Max fáziskésés korlát';
        'GEO_SHARE_MIN',  'Súlyok', '%',      'Min geometriai átadás korlát';
        'ROLL_GRAD_MAX_DEG_G','Súlyok','deg/g','Max dőlésgradiens korlát';

        'SPRING_LIST_F',  'Optim',  'lbs/in', 'Optimalizáló első rugólista';
        'SPRING_LIST_R',  'Optim',  'lbs/in', 'Optimalizáló hátsó rugólista';
        'STAB_MODES_F',   'Optim',  '0/1/2',  'Első stab módok (0=nincs, 1=roll, 2=heave)';
        'STAB_MODES_R',   'Optim',  '0/1/2',  'Hátsó stab módok (0=nincs, 1=roll, 2=heave)';
        'MR_ORDER_LIST',  'Optim',  '1/2',    'MR polinom fokok listája';
        'MR_M0_SPRING',   'Optim',  '-',      'Főrugó MR(0) határ [min max]';
        'MR_M0_ARB',      'Optim',  '-',      'ARB MR(0) referencia [min max] (az optimalizáló a középértéket rögzíti, redundancia ellen)';
        'MR_M1_RANGE',    'Optim',  '1/mm',   'MR lineáris tag határ [min max] (roll ARB-nél 0, heave Z-bar-nál szabad)';
        'MR_M2_RANGE',    'Optim',  '1/mm^2', 'MR négyzetes tag határ [min max]';
        'K_ARB_MAX',      'Optim',  'N/m',    'Max ARB össz tangenciális merevség (= 2*K_droplink = 4*K_1fix)';
        'K_HEAVE_MAX',    'Optim',  'N/m',    'Max Heave (Z-bar) össz tangenciális merevség (= 2*K_droplink = 4*K_1fix)';
        'OPT_RC',         'Optim',  '0/1',    'RC optimalizálás bekapcsolása';
        'RC_RANGE_F',     'Optim',  'm',      'Első RC tartomány [min max]';
        'RC_RANGE_R',     'Optim',  'm',      'Hátsó RC tartomány [min max]';
        'N_STARTS',       'Optim',  'db',     'Multistart kezdőpontok száma';
        'N_KEEP',         'Optim',  'db',     'Megtartott top megoldások száma';
        'TAU_STEER',      'Optim',  's',      'Tranziens kormánylépés időállandó';
        'ZETA_ROLL_TRANSIENT','Optim','-',    'Tranziens roll csillapítási tényező';
    };
end

function rows = params_to_rows(cfg, group_filter)
    meta = param_metadata();
    if nargin >= 2 && ~isempty(group_filter) && ~strcmpi(group_filter, 'Összes')
        mask = strcmpi(meta(:, 2), group_filter);
        meta = meta(mask, :);
    end
    n = size(meta, 1);
    rows = cell(n, 5);
    for k = 1:n
        nm = meta{k, 1};
        v  = cfg.(nm);
        if isnumeric(v)
            if isscalar(v)
                vstr = sd_fmt3(v);
            else
                vstr = strjoin(sd_fmt3(v(:)'), ' ');
            end
        else
            vstr = char(v);
        end
        rows(k, :) = {meta{k, 2}, nm, vstr, meta{k, 3}, meta{k, 4}};
    end
end

function cfg = rows_to_params(cfg, rows)
    def = default_params();
    for k = 1:size(rows, 1)
        nm = char(rows{k, 2});
        if ~isfield(def, nm), continue; end
        raw_v = rows{k, 3};
        if isnumeric(def.(nm))
            if isnumeric(raw_v)
                num = double(raw_v);
            else
                num = str2double(strrep(char(raw_v), ',', '.'));
            end
            if ~isnan(num)
                cfg.(nm) = num;
            end
        else
            cfg.(nm) = strtrim(char(string(raw_v)));
        end
    end
end

function cfg = read_params_excel(filepath)
    cfg = default_params();
    if isempty(filepath) || ~exist(filepath, 'file'), return; end
    try
        raw = readcell(filepath);
    catch
        return;
    end
    if size(raw, 1) < 2 || size(raw, 2) < 2, return; end
    def = default_params();
    for r = 2:size(raw, 1)
        nm = raw{r, 1};
        if ~(ischar(nm) || isstring(nm)), continue; end
        nm = strtrim(char(nm));
        if ~isfield(def, nm), continue; end
        val = raw{r, 2};
        if isnumeric(def.(nm))
            if isnumeric(val) && isscalar(val) && ~isnan(val)
                cfg.(nm) = double(val);
            elseif ischar(val) || isstring(val)
                num = str2double(strrep(char(val), ',', '.'));
                if ~isnan(num), cfg.(nm) = num; end
            end
        else
            if isnumeric(val)
                cfg.(nm) = num2str(val);
            elseif ischar(val) || isstring(val)
                cfg.(nm) = strtrim(char(val));
            end
        end
    end
end

function out_path = write_params_excel(folder, base_name, cfg, versioned)
    if nargin < 4, versioned = true; end
    if ~exist(folder, 'dir'), mkdir(folder); end
    meta = param_metadata();
    n = size(meta, 1);
    out = cell(n + 1, 5);
    out(1, :) = {'Parameter', 'Value', 'Unit', 'Group', 'Description'};
    for k = 1:n
        nm = meta{k, 1};
        out{k+1, 1} = nm;
        out{k+1, 2} = cfg.(nm);
        out{k+1, 3} = meta{k, 3};
        out{k+1, 4} = meta{k, 2};
        out{k+1, 5} = meta{k, 4};
    end
    io_mr = sd_mr_io();
    if versioned
        fname = io_mr.next_version_name(folder, base_name, '.xlsx');
    else
        fname = [base_name '.xlsx'];
    end
    out_path = fullfile(folder, fname);
    writecell(out, out_path);
end

function C = read_damper_excel(filepath)
    C = default_damper_matrix();
    if isempty(filepath) || ~exist(filepath, 'file'), return; end
    try
        raw = readcell(filepath);
    catch
        return;
    end
    if size(raw, 1) < 5 || size(raw, 2) < 7, return; end
    for r = 1:4
        for c = 1:6
            v = raw{r + 1, c + 1};
            if isnumeric(v) && isscalar(v) && isfinite(v)
                C(r, c) = double(v);
            elseif ischar(v) || isstring(v)
                num = str2double(strrep(char(v), ',', '.'));
                if isfinite(num), C(r, c) = num; end
            end
        end
    end
end

function out_path = write_damper_excel(folder, base_name, C, versioned)
    if nargin < 4, versioned = true; end
    if ~exist(folder, 'dir'), mkdir(folder); end
    out = cell(5, 7);
    out(1, :) = {'Regime', 'Click_1', 'Click_2', 'Click_3', 'Click_4', 'Click_5', 'Click_6'};
    names = {'Low Speed Rebound (LSR)', 'Low Speed Compression (LSC)', ...
             'High Speed Rebound (HSR)', 'High Speed Compression (HSC)'};
    for r = 1:4
        out{r+1, 1} = names{r};
        out(r+1, 2:7) = num2cell(C(r, :));
    end
    io_mr = sd_mr_io();
    if versioned
        fname = io_mr.next_version_name(folder, base_name, '.xlsx');
    else
        fname = [base_name '.xlsx'];
    end
    out_path = fullfile(folder, fname);
    writecell(out, out_path);
end

function seed_default_param_files()
    p = sd_paths();
    if isempty(dir(fullfile(p.veh_dir, '*.xlsx')))
        write_params_excel(p.veh_dir, 'Vehicle_Params', default_params(), false);
    end
    if isempty(dir(fullfile(p.damper_dir, '*.xlsx')))
        write_damper_excel(p.damper_dir, 'Damper_Matrix', default_damper_matrix(), false);
    end
end

function [P, O] = build_P_O(cfg, C_mat)
%BUILD_P_O Konfiguracio struct atalakitasa a fizikai motor P es O strukturaira.
    parse_vec = @(s, def) parse_num_vec(s, def);

    P = struct();
    P.valtoszam     = cfg.valtoszam;
    P.g             = cfg.g;
    P.m_total       = cfg.m_total;
    P.distrF        = cfg.distrF;
    P.m_SM          = cfg.m_SM;
    P.m_NSM_F       = cfg.m_NSM_F;
    P.m_NSM_R       = cfg.m_NSM_R;
    P.L             = cfg.L;
    P.T_F           = cfg.T_F;
    P.T_R           = cfg.T_R;
    P.h_CG_SM       = cfg.h_CG_SM;
    P.h_CG_total    = cfg.h_CG_total;
    P.h_CG_NSM      = cfg.h_CG_NSM;
    P.h_RC_F        = cfg.h_RC_F;
    P.h_RC_R        = cfg.h_RC_R;
    P.theta_x_CG    = cfg.theta_x_CG;
    P.K_chassis     = cfg.K_chassis_deg * 180/pi;
    P.rho_air       = cfg.rho_air;
    P.CLA           = cfg.CLA;
    P.aero_distr_F  = cfg.aero_distr_F;
    P.v_max_kmh     = cfg.v_max_kmh;
    P.h_static_F_mm = cfg.h_static_F_mm;
    P.h_static_R_mm = cfg.h_static_R_mm;
    P.DYN_HEIGHT    = logical(cfg.DYN_HEIGHT);
    P.k_RC_F        = cfg.k_RC_F;
    P.k_RC_R        = cfg.k_RC_R;
    P.v_corner_kmh  = cfg.v_corner_kmh;
    P.a_lat_g       = cfg.a_lat_g;
    P.K_Tire        = cfg.K_Tire_lbs * cfg.valtoszam;
    P.ARB_ROLL_T2_4 = logical(cfg.ARB_ROLL_T2_4);
    P.C             = C_mat;
    P.regime_short  = {'LSR', 'LSC', 'HSR', 'HSC'};
    P.regime_names  = {'Low Speed Rebound (LSR)', 'Low Speed Compression (LSC)', ...
                       'High Speed Rebound (HSR)', 'High Speed Compression (HSC)'};

    P.a_lat        = P.a_lat_g * P.g;
    P.a            = P.L * (1 - P.distrF);
    P.b            = P.L * P.distrF;
    P.m1_F         = P.m_SM * P.distrF / 2;
    P.m1_R         = P.m_SM * (1 - P.distrF) / 2;
    P.m2_F         = P.m_NSM_F;
    P.m2_R         = P.m_NSM_R;
    P.dFz_NSM_F    = (2 * P.m_NSM_F * P.a_lat * P.h_CG_NSM) / P.T_F;
    P.dFz_NSM_R    = (2 * P.m_NSM_R * P.a_lat * P.h_CG_NSM) / P.T_R;
    P.F_down_ax_F  = 0.5 * P.rho_air * P.CLA * (P.v_max_kmh / 3.6)^2 * P.aero_distr_F;
    P.F_down_ax_R  = 0.5 * P.rho_air * P.CLA * (P.v_max_kmh / 3.6)^2 * (1 - P.aero_distr_F);
    P.F_down_cor_F = 0.5 * P.rho_air * P.CLA * (P.v_corner_kmh / 3.6)^2 * P.aero_distr_F;
    P.F_down_cor_R = 0.5 * P.rho_air * P.CLA * (P.v_corner_kmh / 3.6)^2 * (1 - P.aero_distr_F);
    P.fzopt        = optimset('Display', 'off', 'TolX', 1e-12);

    O = struct();
    O.PHI_RANGE_DEG     = parse_vec(cfg.PHI_RANGE_DEG, [0.50 0.80]);
    O.TLTD_RANGE        = parse_vec(cfg.TLTD_RANGE, [40 50]);
    O.MN_RANGE          = parse_vec(cfg.MN_RANGE, [40 70]);
    O.F_RIDE_RANGE_F    = parse_vec(cfg.F_RIDE_RANGE_F, [3.4 4.6]);
    O.F_RIDE_RANGE_R    = parse_vec(cfg.F_RIDE_RANGE_R, [4.0 5.2]);
    O.F_RIDE_TARGET     = parse_vec(cfg.F_RIDE_TARGET, [3.8 4.5]);
    xiF                 = parse_vec(cfg.XI_TARGET_F, [0.70 0.45 0.45 0.30]);
    xiR                 = parse_vec(cfg.XI_TARGET_R, [0.70 0.45 0.45 0.30]);
    O.XI_TARGET         = [xiF(:), xiR(:)];
    O.FLAT_RIDE_RANGE   = parse_vec(cfg.FLAT_RIDE_RANGE, [1.05 1.25]);
    O.OBJ_MODE          = char(string(cfg.OBJ_MODE));
    O.W_AERO_PLAT       = cfg.W_AERO_PLAT;
    O.W_GRIP_ARMS       = cfg.W_GRIP_ARMS;
    O.W_TRANS_RESP      = cfg.W_TRANS_RESP;
    O.AERO_DROP_REF_MM  = cfg.AERO_DROP_REF_MM;
    O.RAKE_REF_MM       = cfg.RAKE_REF_MM;
    O.PHI_REF_DEG       = cfg.PHI_REF_DEG;
    O.ARMS_REF          = cfg.ARMS_REF;
    O.H_MIN_MM          = cfg.H_MIN_MM;
    O.AERO_WITHIN_TRAVEL = logical(cfg.AERO_WITHIN_TRAVEL);
    O.TRAVEL_TOTAL_MM   = cfg.TRAVEL_TOTAL_MM;
    O.TRAVEL_BUMP_MM    = cfg.TRAVEL_BUMP_MM;
    O.TRAVEL_REB_MM     = O.TRAVEL_TOTAL_MM - O.TRAVEL_BUMP_MM;
    O.DAMPER_STROKE_MM  = cfg.DAMPER_STROKE_MM;
    O.DAMPER_LMAX_MM    = cfg.DAMPER_LMAX_MM;
    O.MR_MIN            = cfg.MR_MIN;
    O.MR_MAX            = cfg.MR_MAX;

    O.W_F               = cfg.W_F;
    O.W_XI              = cfg.W_XI;
    O.W_ARMS            = cfg.W_ARMS;
    O.W_FROLL           = cfg.W_FROLL;
    O.F_ROLL_REF        = cfg.F_ROLL_REF;
    O.ARMS_POS_MM       = [-15 0 15];
    O.W_JACK            = cfg.W_JACK;
    O.JACK_REF_MM       = cfg.JACK_REF_MM;
    O.JACK_MAX_MM       = cfg.JACK_MAX_MM;
    O.W_REACT           = cfg.W_REACT;
    O.LAG_REF_DEG       = cfg.LAG_REF_DEG;
    O.W_GEO             = cfg.W_GEO;
    O.GEO_TARGET        = cfg.GEO_TARGET;
    O.GEO_REF           = cfg.GEO_REF;
    O.W_TLTD            = cfg.W_TLTD;
    O.TLTD_TARGET       = cfg.TLTD_TARGET;
    O.TLTD_REF          = cfg.TLTD_REF;
    O.SLALOM_V_KMH      = cfg.SLALOM_V_KMH;
    O.SLALOM_SPACING_M  = cfg.SLALOM_SPACING_M;
    O.F_SLALOM_HZ       = (O.SLALOM_V_KMH / 3.6) / (2 * O.SLALOM_SPACING_M);
    O.LAG_MAX_DEG       = cfg.LAG_MAX_DEG;
    O.GEO_SHARE_MIN     = cfg.GEO_SHARE_MIN;
    O.ROLL_GRAD_MAX_DEG_G = cfg.ROLL_GRAD_MAX_DEG_G;
    O.FEAS_TOL          = 1e-3;

    O.SPRING_LIST_F     = parse_vec(cfg.SPRING_LIST_F, [150 175 200 225 250 300 350 400]);
    O.SPRING_LIST_R     = parse_vec(cfg.SPRING_LIST_R, [150 175 200 225 250 300 350 400]);
    O.STAB_MODES_F      = parse_vec(cfg.STAB_MODES_F, [0 1 2]);
    O.STAB_MODES_R      = parse_vec(cfg.STAB_MODES_R, [0 1 2]);
    O.MR_ORDER_LIST     = parse_vec(cfg.MR_ORDER_LIST, 1);
    O.MR_M0_SPRING      = parse_vec(cfg.MR_M0_SPRING, [0.80 1.50]);
    O.MR_M0_ARB         = parse_vec(cfg.MR_M0_ARB, [1.00 3.00]);
    O.MR_M1_RANGE       = parse_vec(cfg.MR_M1_RANGE, [-0.112 0.112]);
    O.MR_M2_RANGE       = parse_vec(cfg.MR_M2_RANGE, [-0.04 0.04]);
    O.K_ARB_MAX         = cfg.K_ARB_MAX;
    O.K_HEAVE_MAX       = cfg.K_HEAVE_MAX;
    O.K_MIN_FRAC        = 0.005;
    O.OPT_RC            = logical(cfg.OPT_RC);
    O.RC_RANGE_F        = parse_vec(cfg.RC_RANGE_F, [0.010 0.100]);
    O.RC_RANGE_R        = parse_vec(cfg.RC_RANGE_R, [0.030 0.120]);
    O.N_STARTS          = max(1, round(cfg.N_STARTS));
    O.N_KEEP            = max(1, round(cfg.N_KEEP));
    O.F_VEC             = linspace(0, 50, 120);
    O.XI_GRID           = linspace(0.1, 1.5, 40);
    O.TAU_STEER         = cfg.TAU_STEER;
    O.ZETA_ROLL_TRANSIENT = cfg.ZETA_ROLL_TRANSIENT;
end

function v = parse_num_vec(val, def)
    if isnumeric(val)
        v = double(val(:)');
        return;
    end
    nums = str2num(char(string(val))); %#ok<ST2NM>
    if isempty(nums) || any(~isfinite(nums))
        v = def;
    else
        v = double(nums(:)');
    end
end
