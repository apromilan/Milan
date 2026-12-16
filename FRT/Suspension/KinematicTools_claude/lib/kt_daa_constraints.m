function cons = kt_daa_constraints(P, has_arb)
%KT_DAA_CONSTRAINTS Double A-arm távolságkényszerek a statikus pontokból.
%   P: [nPts 3] pontmátrix. cons.pairs = [i j hossz], cons.blade_dot: az ARB
%   blade a torziós rúdra merőleges síkban (Y = állandó) forog.

    pairs = [ 1  3;  2  3;  4  6;  5  6;  3  6;  8  6;  8  3;  7  8;
              9 10;  3 10;  1 10;  2 10;  9 11;  9 12;  3 15;  6 15;
              8 15;  9 13; 11 13; 12 13];
    if has_arb
        pairs = [pairs; 16 11; 16 12; 16 17; 16 9; 17 18];
    end
    L = vecnorm(P(pairs(:, 2), :) - P(pairs(:, 1), :), 2, 2);
    cons.pairs = [pairs, L];
    cons.blade_dot = has_arb;
end
