function [ml, points] = kt_ml_points(cfg)
%KT_ML_POINTS Multilink pontok az Excelből (bal oldal).
%   ml.C, ml.K : [5 3] link váz- és kerékoldali pontjai (Link 5 = tie rod / toe link)
%   ml.WC      : kerékközéppont, ml.rk: rocker pontok
%   points     : a 17 pontos egységes pontlista nevei (rajzhoz, kiíráshoz)
%     1..10 Link 1..5 Chassis/Upright felváltva, 11 wheel center,
%     12 pushrod rocker, 13 pushrod upright, 14 rocker axis, 15 rocker center,
%     16 damper rocker, 17 damper chassis

    T = cfg.points;
    ml.C = zeros(5, 3); ml.K = zeros(5, 3);
    for i = 1:5
        ml.C(i, :) = kt_get_pt(T, {sprintf('Link %d Chassis', i), sprintf('Link%d Chassis', i)});
        ml.K(i, :) = kt_get_pt(T, {sprintf('Link %d Upright', i), sprintf('Link%d Upright', i)});
    end
    ml.WC = kt_get_pt(T, {'Wheel Center', 'WheelCenter'});
    ml.rk = kt_load_rocker(cfg.rocker);

    pre = cfg.prefix;
    names = cell(1, 17);
    for i = 1:5
        names{2*i - 1} = sprintf('%s Link %d Chassis', pre, i);
        names{2*i}     = sprintf('%s Link %d Upright', pre, i);
    end
    names(11:17) = strcat({[pre ' ']}, {'wheel center', 'pushrod rocker', 'pushrod upright', ...
        'rocker axis', 'rocker center', 'damper rocker', 'damper chassis'});
    fixed = [true false true false true false true false false false false false false true true false true];
    points = struct('name', names, 'pos', [], 'fixed', num2cell(fixed));
end
