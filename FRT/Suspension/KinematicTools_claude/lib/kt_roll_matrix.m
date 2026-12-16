function R = kt_roll_matrix(roll_deg)
%KT_ROLL_MATRIX Forgatási mátrix az X tengely körül (karosszéria roll) [deg].

    r = deg2rad(roll_deg);
    R = [1 0 0; 0 cos(r) -sin(r); 0 sin(r) cos(r)];
end
