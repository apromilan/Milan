function ic = kt_instant_centers(R_m, R_p, wc_m, wc_p, wc_c, cp, dz_c)
%KT_INSTANT_CENTERS Elölnézeti és oldalnézeti pillanatnyi forgáspont (IC) és
%   pillanatnyi forgástengely két szomszédos kerékhelyzetből (véges differencia).
%
%   R_m, R_p   : a kerékagy forgatása a -/+ szomszédos helyzetben (statikushoz képest)
%   wc_m/p/c   : kerékközéppont a -/+ és az aktuális helyzetben, VÁZ-koordinátában
%                (azaz a kerékút már hozzáadva: WC + [0 0 dz])
%                vagy, dz_c = 0 mellett, a talajhoz kötött rendszerben úgy, hogy a
%                szomszédok a vázhoz képest az aktuális vázhelyzetbe vannak téve
%                (kt_wc_in_current_chassis, rollnál ez kell)
%   cp         : aktuális kontaktfolt (1x3)
%   dz_c       : aktuális kerékút [mm]
%
%   ic.front, ic.side : IC-k a talaj-koordinátarendszerben (1x3)
%   ic.ia_dir         : pillanatnyi forgástengely iránya (egységvektor)
%   ic.w, ic.v        : szögsebesség- és kerékközéppont-sebesség jellegű vektorok

    cp_x = cp(1); cp_y = cp(2); cp_z = cp(3);
    R_delta = R_p * R_m';
    w_x = (R_delta(3,2) - R_delta(2,3)) / 2;
    w_y = (R_delta(1,3) - R_delta(3,1)) / 2;
    w_z = (R_delta(2,1) - R_delta(1,2)) / 2;
    wc_c = wc_c(:)';
    v = wc_p(:)' - wc_m(:)';

    if abs(w_x) > 1e-10
        y_ic = wc_c(2) + (-v(3) + w_y * (cp_x - wc_c(1))) / w_x;
        z_ic = wc_c(3) + ( v(2) + w_z * (cp_x - wc_c(1))) / w_x;
        front_ch = [cp_x, y_ic, z_ic];
    else
        front_ch = [cp_x, cp_y + sign(v(2))*1e6, cp_z + 1e6];
    end
    if abs(w_y) > 1e-10
        x_ic = wc_c(1) + ( v(3) + w_x * (cp_y - wc_c(2))) / w_y;
        z_ic = wc_c(3) + (-v(1) + w_z * (cp_y - wc_c(2))) / w_y;
        side_ch = [x_ic, cp_y, z_ic];
    else
        side_ch = [cp_x + sign(v(1))*1e6, cp_y, cp_z + 1e6];
    end

    ic.front = front_ch - [0, 0, dz_c];
    ic.side  = side_ch  - [0, 0, dz_c];
    ia_dir = [w_x, w_y, w_z];
    if norm(ia_dir) > 1e-10
        ia_dir = ia_dir / norm(ia_dir);
    end
    ic.ia_dir = ia_dir;
    ic.w = [w_x, w_y, w_z];
    ic.v = v;
end
