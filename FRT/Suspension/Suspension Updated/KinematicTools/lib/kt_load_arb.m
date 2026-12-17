function arb = kt_load_arb(arb_type, T)
%KT_LOAD_ARB Stabilizator (U- vagy Z-bar) pontjai az ARB laprol (csendes).

    arb = struct('has', false, 'type', upper(strtrim(char(arb_type))), ...
        'status_msg', '', 'warnings', {{}});
    if isempty(arb.type) || strcmp(arb.type, 'NONE')
        arb.status_msg = 'ARB kikapcsolva (ARBType = none).';
        return;
    end
    if ~any(strcmp(arb.type, {'U', 'Z'}))
        error('kt:badARB', 'ARBType csak none, U vagy Z lehet (most: %s)!', arb_type);
    end
    if isempty(T)
        arb.status_msg = 'Nincs ARB tábla megadva – ARB nélkül számol.';
        arb.warnings{end+1} = arb.status_msg;
        return;
    end

    nmD = {'ARB Droplink Rocker', 'ARB Rocker'};
    nmB = {'ARB Droplink Blade', 'ARB Blade'};
    nmT = {'ARB Blade Torsion Bar', 'ARB Torsion Bar', 'Blade Torsion Bar'};
    if ~(kt_has_pt(T, nmD) && kt_has_pt(T, nmB) && kt_has_pt(T, nmT))
        arb.status_msg = 'ARB pontok hiányoznak – ARB nélkül számol.';
        arb.warnings{end+1} = arb.status_msg;
        return;
    end
    arb.D_L = kt_get_pt(T, nmD);
    arb.B_L = kt_get_pt(T, nmB);
    arb.T_L = kt_get_pt(T, nmT);

    nmBR = {'ARB Droplink Blade Right'};
    nmTR = {'ARB Blade Torsion Bar Right', 'ARB Torsion Bar Right'};
    if strcmp(arb.type, 'Z') && ~(kt_has_pt(T, nmBR) && kt_has_pt(T, nmTR))
        error('kt:badARB', ['Z-bar esetén meg kell adni a jobb oldali pontokat is: ' ...
               '''ARB Droplink Blade Right'' és ''ARB Blade Torsion Bar Right''!']);
    end
    arb.D_R = kt_opt_pt(T, {'ARB Droplink Rocker Right', 'ARB Rocker Right'}, kt_mirror_y(arb.D_L));
    arb.B_R = kt_opt_pt(T, nmBR, kt_mirror_y(arb.B_L));
    arb.T_R = kt_opt_pt(T, nmTR, kt_mirror_y(arb.T_L));

    if kt_has_pt(T, 'ARB Torsion Axis')
        ax = kt_get_pt(T, 'ARB Torsion Axis') - arb.T_L;
    else
        ax = arb.T_R - arb.T_L;
    end
    if norm(ax) < 1e-6
        error('kt:badARB', 'A torziós tengely nem definiált: a két blade-bekötés egybeesik – add meg az ''ARB Torsion Axis'' pontot!');
    end
    arb.axis_dir = ax / norm(ax);
    off = norm(cross(arb.T_R - arb.T_L, arb.axis_dir));
    if off > 0.5
        arb.warnings{end+1} = sprintf('Az ''ARB Blade Torsion Bar Right'' pont %.2f mm-re van a torziós tengelytől!', off);
    end
    arb.L_drop_L = norm(arb.D_L - arb.B_L);
    arb.L_drop_R = norm(arb.D_R - arb.B_R);
    arb.blade_r_L = norm(arb.B_L - arb.T_L);
    arb.blade_r_R = norm(arb.B_R - arb.T_R);
    arb.has = true;
    arb.status_msg = sprintf('ARB betöltve: %s-bar | torziós tengely = [%.3f %.3f %.3f] | droplink L/R = %.1f / %.1f mm', ...
        arb.type, arb.axis_dir, arb.L_drop_L, arb.L_drop_R);
end
