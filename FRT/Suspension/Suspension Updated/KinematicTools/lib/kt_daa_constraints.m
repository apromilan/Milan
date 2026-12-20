function cons = kt_daa_constraints(P, has_arb, pushrod_mount)
%KT_DAA_CONSTRAINTS Double A-arm távolságkényszerek a statikus pontokból.
%   P: [nPts 3] pontmátrix.
%   pushrod_mount (opcionalis): 'upper' (alap), 'lower', vagy 'upright'
%       -> meghatarozza, melyik lengokarhoz vagy az uprighthoz kotodik a 10-es pushrod pont.
%   cons.pairs = [i j hossz], cons.blade_dot: az ARB blade a torziós rúdra merőleges síkban forog.

    if nargin < 3 || isempty(pushrod_mount), pushrod_mount = 'upper'; end
    pm = lower(strrep(strtrim(char(pushrod_mount)), ' ', ''));
    switch pm
        case {'', 'upper', 'upperarm', 'upper_arm', 'uca', 'felso', 'felső'}
            pr_tri = [3 10; 1 10; 2 10];
        case {'lower', 'lowerarm', 'lower_arm', 'lca', 'also', 'alsó'}
            pr_tri = [6 10; 4 10; 5 10];
        case {'upright', 'csonkallvany', 'csonkállvány'}
            pr_tri = [3 10; 6 10; 8 10];
        otherwise
            error('kt:badPushrod', 'DAA PushrodMount csak upper / lower / upright lehet (most: %s)!', pushrod_mount);
    end

    pairs = [ 1  3;  2  3;  4  6;  5  6;  3  6;  8  6;  8  3;  7  8;
              9 10;  pr_tri;  9 11;  9 12;  3 15;  6 15;
              8 15;  9 13; 11 13; 12 13];
    if has_arb
        pairs = [pairs; 16 11; 16 12; 16 17; 16 9; 17 18];
    end
    L = vecnorm(P(pairs(:, 2), :) - P(pairs(:, 1), :), 2, 2);
    cons.pairs = [pairs, L];
    cons.blade_dot = has_arb;
end
