function [R, muB] = kt_kabsch_rotation(A0, B)
%KT_KABSCH_ROTATION Merev test forgatása (SVD / Kabsch).
%   A0 : a statikus ponthalmaz súlypontra centrált változata (n x 3)
%   B  : az aktuális ponthalmaz (n x 3)
%   R  : A0 -> B forgatás, muB: B súlypontja

    muB = mean(B, 1);
    H = A0' * (B - muB);
    [U, ~, V] = svd(H);
    R = V * U';
    if det(R) < 0
        V(:, 3) = -V(:, 3);
        R = V * U';
    end
end
