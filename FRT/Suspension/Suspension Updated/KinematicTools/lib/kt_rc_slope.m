function m = kt_rc_slope(front_ic, cp, w_x, v)
%KT_RC_SLOPE A kontaktfolt -> elölnézeti IC egyenes meredeksége (dz/dy).
%   Ha az IC a végtelenben van (w_x ~ 0), a kerékközéppont sebességének
%   irányára merőleges egyenest használja.

    if abs(w_x) > 1e-10
        m = (front_ic(3) - cp(3)) / (front_ic(2) - cp(2));
    elseif abs(v(3)) > 1e-10
        m = -v(2) / v(3);
    else
        m = 0;
    end
end
