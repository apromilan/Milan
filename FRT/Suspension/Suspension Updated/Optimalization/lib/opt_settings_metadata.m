function [s, rows] = opt_settings_metadata(s, tbl_data, topic)
%OPT_SETTINGS_METADATA Settings struct <-> uitable sorok oda-vissza konverzioja temak szerint.
%   topic: 'all' (alap) | 'points' | 'rocker' | 'arb' | 'general'

    if nargin < 3 || isempty(topic), topic = 'all'; end

    % {kulcs, mertekegyseg, leiras, tema}
    meta = {
        % --- PONTOK (RUDAZAT): Sulyok, hatarok, utkozes ---
        'W_Camber',              '-',     'Súly: Camber (Heave), 0 = ki',                                    'points';
        'W_Toe',                 '-',     'Súly: Toe (Heave), 0 = ki',                                       'points';
        'W_RC_Z',                '-',     'Súly: Roll Center Z (Heave), 0 = ki',                             'points';
        'W_AntiPitch',           '-',     'Súly: Anti-Dive / Anti-Squat (Heave), 0 = ki',                    'points';
        'W_Camber_Steer',        '-',     'Súly: Camber (Steer), 0 = ki',                                    'points';
        'W_Toe_Steer',           '-',     'Súly: Toe (Steer), 0 = ki',                                       'points';
        'W_KPI',                 '-',     'Súly: KPI (Steer), 0 = ki',                                       'points';
        'W_Caster',              '-',     'Súly: Caster (Steer), 0 = ki',                                    'points';
        'W_Trail',               '-',     'Súly: Mechanical Trail (Steer), 0 = ki',                          'points';
        'W_Scrub',               '-',     'Súly: Scrub Radius (Steer), 0 = ki',                              'points';
        'W_Ackermann',           '-',     'Súly: Ackermann Milliken (Steer), 0 = ki',                        'points';
        'W_Camber_Roll',         '-',     'Súly: Camber (Roll), 0 = ki',                                     'points';
        'W_Toe_Roll',            '-',     'Súly: Toe (Roll), 0 = ki',                                        'points';
        'LinkageBoundChassisXY', 'mm',    'Rudazat vázpont +- határ X-ben [mm]',                             'points';
        'LinkageBoundChassisZ',  'mm',    'Rudazat vázpont +- határ Z-ben [mm]',                             'points';
        'LinkageBoundUpright',   'mm',    'Rudazat csonkállvány pont +- határ XYZ [mm]',                     'points';
        'PointBounds',           'mm',    'Pontonkénti egyedi határok (±X, ±Y, ±Z) — kattints ide!',         'points';
        'RodDiamUpper',          'mm',    'Felső lengőkar csőátmérő (ütközéshez)',                           'points';
        'RodDiamLower',          'mm',    'Alsó lengőkar csőátmérő (ütközéshez)',                            'points';
        'RodDiamTie',            'mm',    'Tie rod / toe link csőátmérő',                                    'points';
        'RodDiamPushrod',        'mm',    'Pushrod csőátmérő',                                               'points';
        'MinClearance',          'mm',    'Minimális távolság (rúd-rúd, rúd-motor, rúd-felni)',              'points';
        'MotorRadius',           'mm',    'Kerékagy motor sugara',                                           'points';
        'MotorLength',           'mm',    'Kerékagy motor hossza',                                           'points';
        'MotorOffset',           'mm',    'Motor Y eltolás a kerékközépponttól',                             'points';
        'RimInnerRadius',        'mm',    'Felni belső sugár (ütközéshez)',                                  'points';
        'RimOuterRadius',        'mm',    'Felni külső sugár (ütközéshez)',                                  'points';
        'RimWidth',              'mm',    'Felni szélesség (ütközéshez)',                                    'points';
        'RimOffset',             'mm',    'Felni Y eltolás',                                                 'points';
        'CollisionPenalty',      '-',     'Ütközési büntetés súly',                                          'points';

        % --- ROCKER ---
        'RockerBound',           'mm',    'Rocker pontok +- határ XYZ [mm]',                                 'rocker';
        'EnforceRockerPlane',    '0/1',   'Rocker eredeti síkjának tartása (1=igen, 0=szabad)',              'rocker';
        'RockerAxisDist',        'mm',    'Rocker Axis-Center fix távolság (0 = auto)',                      'rocker';
        'RockerMaxArea',         'mm2',   'Rocker max felület (0 = nincs korlát)',                           'rocker';
        'PushrodMount',          '-',     'Pushrod/pullrod bekötés (DAA: upper/lower/upright | ML: upright/link1..link4)', 'rocker';
        'SprungMass',            'kg',    'Rugózott tömeg (Rocker Ride Freq-hez)',                           'rocker';
        'SpringRate',            'N/m',   'Rugómerevség (Rocker Wheel Rate-hez)',                            'rocker';
        'TireRate',              'N/m',   'Gumiabroncs merevség (Rocker Ride Freq-hez)',                     'rocker';
        'PointBounds',           'mm',    'Pontonkénti egyedi határok (±X, ±Y, ±Z) — kattints ide!',         'rocker';

        % --- ARB ---
        'ARBType',               '-',     'Stabilizátor típusa: U vagy Z',                                   'arb';
        'ARBOptimizeBladeAngle', '0/1',   'Blade kezdeti szöge szabadon optimalizálható (1=igen, 0=fix)',    'arb';
        'ARBBladeAngleMin',      'deg',   'Blade elforgatás alsó határa a kezdeti helyzettől [deg]',         'arb';
        'ARBBladeAngleMax',      'deg',   'Blade elforgatás felső határa a kezdeti helyzettől [deg]',        'arb';
        'ARBMinTransAngle',      'deg',   'Min. 3D erőátadási szög droplink és blade között (befeszülés ellen)', 'arb';
        'ARBMinDroplinkLen',     'mm',    'Minimális droplink hossz [mm]',                                   'arb';
        'ARBPlaneDev',           'mm',    'ARB Droplink Rocker +- mozgástér a rocker síkban',                'arb';
        'ARBMinDist',            'mm',    'ARB pont min. távolság a rocker meglévő pontjaitól',              'arb';
        'ARBMaxArea',            'mm2',   'ARB + Rocker max. négyszög terület (0 = nincs korlát)',           'arb';
        'ARBStiffness',          'N/mm',  'Opcionális ARB rúd merevség (ha >0, valós ARB Wheel Rate [N/mm])','arb';
        'PointBounds',           'mm',    'Pontonkénti egyedi határok (±X, ±Y, ±Z) — kattints ide!',         'arb';

        % --- JARMU & SOLVER (kozos) ---
        'Wheelbase',             'mm',    'Tengelytáv',                                                      'general';
        'Trackwidth',            'mm',    'Nyomtáv',                                                         'general';
        'CGHeight',              'mm',    'Statikus rugózott tömeg CG magasság',                             'general';
        'AntiPitchMode',         '-',     'dive (első) vagy squat (hátsó)',                                  'general';
        'AntiPitchPercent',      '%',     'Fékerő elosztás (első %) vagy hajtás (hátsó %)',                  'general';
        'WheelRadius',           'mm',    'Keréksugár (alap: 203.2 mm)',                                     'general';
        'RimDiameter',           'mm',    'Felni átmérő (pl. 254 = 10")',                                    'general';
        'TireWidth',             'mm',    'Gumiabroncs szélesség',                                           'general';
        'TireAlpha',             '-',     'Gumi átlátszóság (0..1)',                                         'general';
        'RimAlpha',              '-',     'Felni átlátszóság (0..1)',                                        'general';
        'MotorAlpha',            '-',     'Motor átlátszóság (0..1)',                                        'general';
        'InertiaRC',             'kgm2',  'Roll tehetetlenségi nyomaték',                                    'general';
        'OptimizerStrategy',     '-',     'Optimalizáló mód: hybrid (többlépcsős QP+SQP racing) vagy fast',  'general';
        'MultiStartCount',       'db',    'Kezdeti keresési irányok száma hybrid módban (pl. 18)',           'general';
        'UseParallel',           '0/1',   'Többmagos párhuzamos futtatás (1=be, 0=ki)',                      'general';
        'ScaleProblem',          '0/1',   'Automatikus változó- és kényszerskálázás (1=be, 0=ki)',           'general';
        'SolverAlgorithm',       '-',     'fmincon algoritmus: auto (sqp), sqp, interior-point, active-set', 'general';
        'MaxFunEvals',           '-',     'fmincon MaxFunctionEvaluations (végső finomítás kerete)',         'general';
        'MaxIterations',         '-',     'fmincon MaxIterations (max. iterációszám)',                       'general';
        'StepTolerance',         '-',     'fmincon StepTolerance (lépés tolerancia)',                        'general';
        'OptimalityTolerance',   '-',     'fmincon OptimalityTolerance',                                     'general';
        'ConstraintTolerance',   '-',     'fmincon ConstraintTolerance (kényszer tolerancia)',               'general';
        'FiniteDiffStepSize',    '-',     'fmincon FiniteDifferenceStepSize',                                'general';
        'SolverDisplay',         '-',     'Command Window kimenet: iter, iter-detailed, final, off',         'general';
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

    if strcmpi(topic, 'all')
        % Ne duplikaljuk a PointBounds sort 'all' modban
        keep = true(size(meta, 1), 1);
        pb_seen = false;
        for k = 1:size(meta, 1)
            if strcmp(meta{k, 1}, 'PointBounds')
                if pb_seen, keep(k) = false; else, pb_seen = true; end
            end
        end
        sub = meta(keep, :);
    else
        sub = meta(strcmpi(meta(:, 4), topic), :);
    end

    n = size(sub, 1);
    rows = cell(n, 4);
    for k = 1:n
        key = sub{k, 1};
        if isfield(s, key)
            val = s.(key);
        else
            val = '';
        end
        if strcmp(key, 'PointBounds')
            if isstruct(val) && isfield(val, 'custom') && val.custom
                v_str = 'Egyedi (kattints a szerkesztéshez)';
            else
                v_str = 'Alapértelmezett (kattints a szerkesztéshez)';
            end
        elseif islogical(val)
            v_str = sprintf('%d', double(val));
        elseif isnumeric(val)
            v_str = opt_fmt3(val);
        else
            v_str = char(val);
        end
        rows{k, 1} = key;
        rows{k, 2} = v_str;
        rows{k, 3} = sub{k, 2};
        rows{k, 4} = sub{k, 3};
    end
end
