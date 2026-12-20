function s = opt_default_settings(model_type, axle_pos)
%OPT_DEFAULT_SETTINGS Alapertelmezett optimalizacios es jarmuparameterek.

    is_front = strcmpi(axle_pos, 'Front');

    s = struct();
    s.SuspensionType = model_type;
    s.AxlePosition   = axle_pos;

    % --- Jarmuparameterek ---
    s.Wheelbase      = 1540;
    s.Trackwidth     = 1200;
    s.CGHeight       = 273;
    if is_front
        s.AntiPitchMode    = 'dive';
        s.AntiPitchPercent = 64;
    else
        s.AntiPitchMode    = 'squat';
        s.AntiPitchPercent = 100;
    end
    s.WheelRadius    = 203.2;
    s.RimDiameter    = 254;
    s.TireWidth      = 190;
    s.TireAlpha      = 0.35;
    s.RimAlpha       = 0.85;
    s.MotorAlpha     = 1.0;
    s.SprungMass     = 208;
    s.SpringRate     = 225 * 175.127;
    s.TireRate       = 588 * 175.127;
    s.InertiaRC      = 14.9;
    s.ARBType        = 'U';
    if strcmpi(model_type, 'DAA')
        s.PushrodMount = 'upper';
    else
        s.PushrodMount = 'upright';
    end

    % --- Utkozes / Clearance ---
    s.RodDiamUpper   = 20;
    s.RodDiamLower   = 20;
    s.RodDiamTie     = 12;
    s.RodDiamPushrod = 16;
    s.MinClearance   = 3;
    s.MotorRadius    = 48;
    s.MotorLength    = 160.2;
    s.MotorOffset    = -63.4;
    s.RimInnerRadius = 119;
    s.RimOuterRadius = 124.5;
    s.RimWidth       = 195;
    s.RimOffset      = 0;
    s.CollisionPenalty = 1.0;

    % --- Celgorbe sulyok (0 = kikapcsolva) ---
    s.W_Camber       = 100;
    s.W_Toe          = 100;
    s.W_RC_Z         = 4;
    s.W_AntiPitch    = 0.25;
    s.W_Camber_Steer = 400;
    s.W_Toe_Steer    = 100;
    s.W_KPI          = 0;
    s.W_Caster       = 0;
    s.W_Trail        = 1;
    s.W_Scrub        = 1;
    s.W_Ackermann    = 0;
    s.W_Camber_Roll  = 400;
    s.W_Toe_Roll     = 100;

    % --- Solver es hatarok ---
    s.OptimizerStrategy     = 'hybrid';
    s.MultiStartCount       = 18;
    s.UseParallel           = true;
    s.ScaleProblem          = true;
    s.SolverAlgorithm       = 'auto';
    s.MaxFunEvals           = 3000;
    s.MaxIterations         = 500;
    s.StepTolerance         = 1e-10;
    s.OptimalityTolerance   = 1e-6;
    s.ConstraintTolerance   = 1e-6;
    s.FiniteDiffStepSize    = 1e-4;
    s.SolverDisplay         = 'iter';
    s.LinkageBoundChassisXY = 40;
    s.LinkageBoundChassisZ  = 40;
    s.LinkageBoundUpright   = 40;
    s.RockerBound        = 30;
    s.EnforceRockerPlane = false;
    s.RockerAxisDist     = 0;     % 0 = auto (szabad)
    s.RockerMaxArea      = 0;     % 0 = nincs korlat
    s.ARBMinDist            = 8;
    s.ARBMaxArea            = 6500;
    s.ARBPlaneDev           = 50;
    s.ARBOptimizeBladeAngle = true;
    s.ARBBladeAngleMin      = -180;
    s.ARBBladeAngleMax      = 180;
    s.ARBMinTransAngle      = 20;
    s.ARBMinDroplinkLen     = 30;
    s.ARBStiffness          = 0;

    % --- Pontonkenti egyedi boundary-k [dXmin dXmax dYmin dYmax dZmin dZmax] ---
    if strcmpi(model_type, 'DAA'), nU = 3; else, nU = 5; end
    lnk_b = zeros(5 + nU, 6);
    for i = 1:4
        lnk_b(i, :) = [-40 40 0 0 -40 40];
    end
    lnk_b(5, :) = [0 0 0 0 0 0];
    for i = 6:(5 + nU)
        lnk_b(i, :) = [-40 40 -40 40 -40 40];
    end
    s.PointBounds = struct( ...
        'custom',  false, ...
        'Linkage', lnk_b, ...
        'Rocker',  repmat([-30 30 -30 30 -30 30], 3, 1), ...
        'ARB',     [-50 50 -50 50]);
end
