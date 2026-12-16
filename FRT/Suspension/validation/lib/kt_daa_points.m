function [points, has_arb, arb_warn] = kt_daa_points(cfg, with_arb)
%KT_DAA_POINTS Double A-arm pontlista (bal oldal) az Excelbol (csendes).

    T  = cfg.points;
    rk = kt_load_rocker(cfg.rocker);
    pre = cfg.prefix;
    if strcmpi(cfg.axle, 'Front')
        n7 = 'tie rod rack'; n8 = 'tie rod upright';
    else
        n7 = 'toe link chassis'; n8 = 'toe link upright';
    end

    defs = {
        'upper arm fore',     kt_get_pt(T, 'Upper Fore Chassis'),                     true;
        'upper arm aft',      kt_get_pt(T, 'Upper Aft Chassis'),                      true;
        'upper arm upright',  kt_get_pt(T, 'Upper Upright'),                          false;
        'lower arm fore',     kt_get_pt(T, 'Lower Fore Chassis'),                     true;
        'lower arm aft',      kt_get_pt(T, 'Lower Aft Chassis'),                      true;
        'lower arm upright',  kt_get_pt(T, 'Lower Upright'),                          false;
        n7,                   kt_get_pt(T, {'Tie Rod Rack', 'Toe Link Chassis'}),     false;
        n8,                   kt_get_pt(T, {'Tie Rod Upright', 'Toe Link Upright'}),  false;
        'pushrod rocker',     rk.push_rocker,                                         false;
        'pushrod upright',    rk.push_upright,                                        false;
        'rocker axis',        rk.axis,                                                true;
        'rocker center',      rk.center,                                              true;
        'damper rocker',      rk.damper_rocker,                                       false;
        'damper chassis',     rk.damper_chassis,                                      true;
        'wheel center',       kt_get_pt(T, 'Wheel Center'),                           false};

    has_arb = false;
    arb_warn = '';
    if with_arb
        arb_type = upper(strtrim(char(kt_setting(cfg, 'ARBType'))));
        At = cfg.arb_table;
        nmD = {'ARB Droplink Rocker', 'ARB Rocker'};
        nmB = {'ARB Droplink Blade', 'ARB Blade'};
        nmT = {'ARB Blade Torsion Bar', 'ARB Torsion Bar', 'Blade Torsion Bar'};
        if ~strcmp(arb_type, 'NONE') && ~isempty(At) && ...
                kt_has_pt(At, nmD) && kt_has_pt(At, nmB) && kt_has_pt(At, nmT)
            defs = [defs; {
                'ARB rocker',             kt_get_pt(At, nmD), false;
                'ARB blade',              kt_get_pt(At, nmB), false;
                'ARB blade torsion bar',  kt_get_pt(At, nmT), true}];
            has_arb = true;
        elseif ~strcmp(arb_type, 'NONE')
            arb_warn = 'ARB pontok hiányoznak az ARB tábláról – ARB nélkül számol.';
        end
    end

    points = struct('name', {}, 'pos', {}, 'fixed', {});
    for i = 1:size(defs, 1)
        points(i).name  = sprintf('%s %s', pre, defs{i, 1});
        points(i).pos   = defs{i, 2};
        points(i).fixed = defs{i, 3};
    end
end
