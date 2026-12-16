function lbl = kt_steer_labels(res)
%KT_STEER_LABELS A kormányzási tartomány két végének neve a bal kerék toe
%   változásából: ha a min. rack állásnál a toe csökken (kerék jobbra fordul),
%   akkor az 'right steer'. Kormányzás nélkül: left / static / right.

    S = res.L; zw = res.zero_wheel; zs = res.zero_steer; zr = res.zero_roll;
    lbl = {'left steer', 'static', 'right steer'};
    if numel(res.steering_range) > 1 && S.toe(zw, 1, zr) < S.toe(zw, zs, zr)
        lbl = {'right steer', 'static', 'left steer'};
    end
end
