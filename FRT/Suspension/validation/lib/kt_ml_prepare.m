function ml = kt_ml_prepare(C, K, WC)
%KT_ML_PREPARE Multilink oldal statikus adatai: linkhosszak, lokális koordináták.

    ml.C = C; ml.K = K; ml.WC = WC;
    ml.L0 = zeros(5, 1);
    for i = 1:5
        ml.L0(i) = norm(K(i, :) - C(i, :));
    end
    ml.K_loc = K - WC;
    ml.A0 = K - mean(K, 1);
end
