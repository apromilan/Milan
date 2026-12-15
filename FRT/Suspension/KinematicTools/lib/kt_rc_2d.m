function RC = kt_rc_2d(m_L, cp_L, m_R, cp_R)
%KT_RC_2D Elölnézeti roll center: a két CP -> IC egyenes metszéspontja.
%   m_L, m_R: meredekségek (kt_rc_slope), cp_L, cp_R: kontaktfoltok.

    A = [m_L, -1; m_R, -1];
    B = [m_L * cp_L(2) - cp_L(3); m_R * cp_R(2) - cp_R(3)];
    if abs(det(A)) > 1e-6
        yz = A \ B; rc_y = yz(1); rc_z = yz(2);
    else
        rc_y = 0; rc_z = cp_L(3);
    end
    RC = [(cp_L(1) + cp_R(1)) / 2, rc_y, rc_z];
end
