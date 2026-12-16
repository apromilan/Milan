function C_curr = kt_ml_chassis(C_base, dz, dy, roll_deg, pivot_z)
%KT_ML_CHASSIS Multilink vázpontok aktuális helyzete: süllyesztés dz-vel,
%   kormányzás (Link 5 vázpont Y + dy), majd roll a (0,0,pivot_z) ponton átmenő
%   X tengely körül.

    C_b = C_base;
    C_b(:, 3) = C_b(:, 3) - dz;
    C_b(5, 2) = C_b(5, 2) + dy;
    Rr = kt_roll_matrix(roll_deg);
    C_curr = zeros(5, 3);
    for i = 1:5
        C_curr(i, :) = (Rr * (C_b(i, :)' - [0; 0; pivot_z]) + [0; 0; pivot_z])';
    end
end
