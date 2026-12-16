function Rk = kt_upright_rotations(UP, A0)
%KT_UPRIGHT_ROTATIONS Kerékagy-forgatás minden állapotban (Kabsch).
%   UP : [nW nS nR m 3] a kerékagyhoz rögzített m pont minden állapotban
%   A0 : [m 3] ugyanezek statikus helyzete súlypontra centrálva
%   Rk : [nW nS nR 3 3]

    [nW, nS, nR, ~, ~] = size(UP);
    Rk = zeros(nW, nS, nR, 3, 3);
    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                B = reshape(UP(iz, ir, iroll, :, :), [], 3);
                Rk(iz, ir, iroll, :, :) = kt_kabsch_rotation(A0, B);
            end
        end
    end
end
