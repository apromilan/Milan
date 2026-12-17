function [s, rows] = opt_settings_metadata(s, tbl_data)
%OPT_SETTINGS_METADATA Settings struct <-> uitable sorok oda-vissza konverzioja.

    meta = {
        'Wheelbase',             'mm',    'Tengelytáv';
        'Trackwidth',            'mm',    'Nyomtáv';
        'CGHeight',              'mm',    'Statikus rugózott tömeg CG magasság';
        'AntiPitchMode',         '-',     'dive (első) vagy squat (hátsó)';
        'AntiPitchPercent',      '%',     'Fékerő elosztás (első %) vagy hajtás (hátsó %)';
        'WheelRadius',           'mm',    'Keréksugár (alap: 203.2 mm)';
        'RimDiameter',           'mm',    'Felni átmérő (pl. 254 = 10")';
        'TireWidth',             'mm',    'Gumiabroncs szélesség';
        'TireAlpha',             '-',     'Gumi átlátszóság (0..1)';
        'RimAlpha',              '-',     'Felni átlátszóság (0..1)';
        'SprungMass',            'kg',    'Rugózott tömeg (Rocker Ride Freq-hez)';
        'SpringRate',            'N/m',   'Rugómerevség (Rocker KWH-hoz)';
        'TireRate',              'N/m',   'Gumiabroncs merevség (Rocker KWH-hoz)';
        'InertiaRC',             'kgm2',  'Roll tehetetlenségi nyomaték';
        'ARBType',               '-',     'Stabilizátor típusa: U vagy Z';
        'PushrodMount',          '-',     'Multilink pushrod bekötés: Link1..Link5 vagy Upright';
        'RodDiamUpper',          'mm',    'Felső lengőkar csőátmérő (ütközéshez)';
        'RodDiamLower',          'mm',    'Alsó lengőkar csőátmérő (ütközéshez)';
        'RodDiamTie',            'mm',    'Tie rod / toe link csőátmérő';
        'RodDiamPushrod',        'mm',    'Pushrod csőátmérő';
        'MinClearance',          'mm',    'Minimális távolság (rúd-rúd, rúd-motor, rúd-felni)';
        'MotorRadius',           'mm',    'Kerékagy motor sugara';
        'MotorLength',           'mm',    'Kerékagy motor hossza';
        'MotorOffset',           'mm',    'Motor Y eltolás a kerékközépponttól';
        'RimInnerRadius',        'mm',    'Felni belső sugár (ütközéshez)';
        'RimOuterRadius',        'mm',    'Felni külső sugár (ütközéshez)';
        'RimWidth',              'mm',    'Felni szélesség (ütközéshez)';
        'RimOffset',             'mm',    'Felni Y eltolás';
        'CollisionPenalty',      '-',     'Ütközési büntetés súly';
        'W_Camber',              '-',     'Súly: Camber (Heave), 0 = ki';
        'W_Toe',                 '-',     'Súly: Toe (Heave), 0 = ki';
        'W_RC_Z',                '-',     'Súly: Roll Center Z (Heave), 0 = ki';
        'W_AntiPitch',           '-',     'Súly: Anti-Dive / Anti-Squat (Heave), 0 = ki';
        'W_Camber_Steer',        '-',     'Súly: Camber (Steer), 0 = ki';
        'W_Toe_Steer',           '-',     'Súly: Toe (Steer), 0 = ki';
        'W_KPI',                 '-',     'Súly: KPI (Steer), 0 = ki';
        'W_Caster',              '-',     'Súly: Caster (Steer), 0 = ki';
        'W_Trail',               '-',     'Súly: Mechanical Trail (Steer), 0 = ki';
        'W_Scrub',               '-',     'Súly: Scrub Radius (Steer), 0 = ki';
        'W_Ackermann',           '-',     'Súly: Ackermann Milliken (Steer), 0 = ki';
        'W_Camber_Roll',         '-',     'Súly: Camber (Roll), 0 = ki';
        'W_Toe_Roll',            '-',     'Súly: Toe (Roll), 0 = ki';
        'OptimizerStrategy',     '-',     'Optimalizáló mód: hybrid (többlépcsős QP+SQP racing) vagy fast (1-start SQP)';
        'MultiStartCount',       'db',    'Kezdeti keresési irányok száma hybrid módban (pl. 18)';
        'UseParallel',           '0/1',   'Többmagos párhuzamos futtatás (Parallel Computing Toolbox, 1=be, 0=ki)';
        'ScaleProblem',          '0/1',   'Automatikus változó- és kényszerskálázás (1=be, 0=ki)';
        'SolverAlgorithm',       '-',     'fmincon algoritmus: auto (sqp), sqp, interior-point, active-set';
        'MaxFunEvals',           '-',     'fmincon MaxFunctionEvaluations (végső finomítás kerete)';
        'MaxIterations',         '-',     'fmincon MaxIterations (max. iterációszám)';
        'StepTolerance',         '-',     'fmincon StepTolerance (lépés tolerancia)';
        'OptimalityTolerance',   '-',     'fmincon OptimalityTolerance';
        'ConstraintTolerance',   '-',     'fmincon ConstraintTolerance (kényszer tolerancia)';
        'FiniteDiffStepSize',    '-',     'fmincon FiniteDifferenceStepSize';
        'SolverDisplay',         '-',     'Command Window kimenet: iter, iter-detailed, final, off';
        'LinkageBoundChassisXY', 'mm',    'Rudazat vázpont +- határ X-ben [mm]';
        'LinkageBoundChassisZ',  'mm',    'Rudazat vázpont +- határ Z-ben [mm]';
        'LinkageBoundUpright',   'mm',    'Rudazat csonkállvány pont +- határ XYZ [mm]';
        'RockerBound',           'mm',    'Rocker pontok +- határ XYZ [mm]';
        'EnforceRockerPlane',    '0/1',   'Rocker eredeti síkjának tartása (1=igen, 0=szabad)';
        'RockerAxisDist',        'mm',    'Rocker Axis-Center fix távolság (0 = auto)';
        'RockerMaxArea',         'mm2',   'Rocker max felület (0 = nincs korlát)';
        'ARBMinDist',            'mm',    'ARB pont min. távolság a meglévőktől';
        'ARBMaxArea',            'mm2',   'ARB + Rocker max. négyszög terület';
        'ARBPlaneDev',           'mm',    'ARB pont +- mozgástér a rocker síkban';
        'PointBounds',           'mm',    'Pontonkénti egyedi határok (±X, ±Y, ±Z) — kattints ide!';
    };

    if nargin >= 2 && ~isempty(tbl_data)
        for k = 1:size(tbl_data, 1)
            key = strtrim(char(string(tbl_data{k, 1})));
            val = tbl_data{k, 2};
            if ~isfield(s, key) || strcmp(key, 'PointBounds'), continue; end
            cur = s.(key);
            if islogical(cur)
                if isnumeric(val)
                    s.(key) = logical(val ~= 0);
                else
                    sv = lower(strtrim(char(string(val))));
                    s.(key) = any(strcmp(sv, {'1', 'true', 'igen', 'yes', 'be'}));
                end
            elseif isnumeric(cur)
                if isnumeric(val)
                    if isfinite(val), s.(key) = double(val); end
                else
                    num = str2double(strrep(char(string(val)), ',', '.'));
                    if isfinite(num), s.(key) = num; end
                end
            else
                s.(key) = strtrim(char(string(val)));
            end
        end
    end

    n = size(meta, 1);
    rows = cell(n, 4);
    for k = 1:n
        key = meta{k, 1};
        val = s.(key);
        if strcmp(key, 'PointBounds')
            if isstruct(val) && isfield(val, 'custom') && val.custom
                v_str = 'Egyedi (kattints a szerkesztéshez)';
            else
                v_str = 'Alapértelmezett (kattints a szerkesztéshez)';
            end
        elseif islogical(val)
            v_str = sprintf('%d', double(val));
        elseif isnumeric(val)
            v_str = sprintf('%g', val);
        else
            v_str = char(val);
        end
        rows{k, 1} = key;
        rows{k, 2} = v_str;
        rows{k, 3} = meta{k, 2};
        rows{k, 4} = meta{k, 3};
    end
end
