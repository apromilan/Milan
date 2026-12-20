function d = kt_draw_spec(type, n_pts, has_arb, pushrod_mount)
%KT_DRAW_SPEC Rajzolási topológia (melyik pontot mivel kötünk össze).
%   Ez csak a szerkezet leírása (pontindexek), geometriai érték nincs benne.
%   pushrod_mount (opcionalis): DAA ('upper'/'lower'/'upright'), MULTILINK ('upright'/'link1'..'link5')
%       -> a pushrod-hoz kenyszerezett lengokar/link parokat kiveszi az osszeeres-vizsgalatbol.

    if nargin < 4, pushrod_mount = ''; end
    pm = lower(strrep(strtrim(char(pushrod_mount)), ' ', ''));

    k = [0 0 0]; b = [0 0 1]; r = [1 0 0]; g = [0 0.8 0]; m = [1 0 1]; gr = [0.5 0.5 0.5];
    rod = [0.8 0.8 0.8];
    switch upper(type)
        case 'DAA'
            d.wc = 15;
            d.rocker_rows   = [11 12 9 13 14 10];   % tengely, középpont, pushrod, damper, damper váz, pushrod kerék
            d.rocker_center = 12;
            d.collision_C     = [1 2 4 5 7 9];      % UCA fore/aft, LCA fore/aft, tie rod, pushrod
            d.collision_K     = [3 3 6 6 8 10];
            d.collision_names = {'UCA első', 'UCA hátsó', 'LCA első', 'LCA hátsó', 'Tie rod', 'Pushrod'};
            d.collision_skip = [1 2; 3 4];          % közös gömbcsuklón lévő rudak
            if any(strcmp(pm, {'', 'upper', 'upperarm', 'upper_arm', 'uca', 'felso', 'felső'}))
                d.collision_skip = [d.collision_skip; 1 6; 2 6]; % pushrod a felső lengőkarhoz kötve
            elseif any(strcmp(pm, {'lower', 'lowerarm', 'lower_arm', 'lca', 'also', 'alsó'}))
                d.collision_skip = [d.collision_skip; 3 6; 4 6]; % pushrod az alsó lengőkarhoz kötve
            end
            extra = [3 6; 3 8; 6 8; 11 12; 13 14; 12 13; 12 9];
            if has_arb && n_pts >= 18
                extra = [extra; 9 16; 13 16; 16 17; 17 18];
            end
            d.extra_rods = rods(extra, 4, rod, 0.95);
            d.ia_lines = lines({[1 3 2], k, 2; [4 6 5], k, 2; [3 10 8 6 3], b, 2; [7 8], r, 2; [9 10], g, 2});
            d.axle_lines = lines({[1 3 2], k, 2.5; [4 6 5], k, 2.5; [3 10 8 6 3], b, 2; ...
                                  [7 8], r, 2.5; [9 10], g, 2; [13 14], m, 2});
            d.axle_scatter = struct('idx', 1:min(n_pts, 15), 'color', k, 'size', 25);
            vr = [1 3 10; 2 3 10; 4 6 10; 5 6 10; 7 8 6; 9 10 8; ...
                  3 6 4; 3 8 4; 6 8 4; 11 12 4; 13 14 5; 12 13 4; 12 9 4];
            d.vehicle_rods = vr;
        case 'MULTILINK'
            d.wc = 11;
            d.rocker_rows   = [14 15 12 16 17 13];
            d.rocker_center = 15;
            d.collision_C     = [1 3 5 7 9 12];     % Link 1..5, pushrod
            d.collision_K     = [2 4 6 8 10 13];
            d.collision_names = {'Link 1', 'Link 2', 'Link 3', 'Link 4', 'Tie rod', 'Pushrod'};
            d.collision_skip = zeros(0, 2);
            if ~isempty(pm) && ~strcmp(pm, 'upright')
                pl = sscanf(pm, 'link%d');
                if ~isempty(pl) && pl >= 1 && pl <= 5
                    d.collision_skip = [pl, 6];    % pushrod a pl-edik linkhez kötve
                end
            end
            d.extra_rods = [rods([14 15], 3, gr, 0.9), rods([16 17], 5, [0.3 0.7 0.3], 0.95), ...
                            rods([12 16], 3, [0.6 0.6 0.2], 0.9), rods([15 12], 3, [0.6 0.4 0.2], 0.9)];
            d.ia_lines = lines({[1 2], k, 2; [3 4], k, 2; [5 6], k, 2; [7 8], k, 2; [9 10], r, 2; ...
                                [2 4 6 8 10 2], b, 2; [12 13], g, 2.5; [16 17], m, 2; [14 15], gr, 2});
            d.axle_lines = lines({[1 2], k, 3; [3 4], k, 3; [5 6], k, 3; [7 8], k, 3; [9 10], r, 3; ...
                                  [2 4 6 8 10 2], b, 2});
            d.axle_scatter = [struct('idx', [1 3 5 7 9], 'color', k, 'size', 40), ...
                              struct('idx', [2 4 6 8 10], 'color', b, 'size', 40)];
            vr = [1 2 10; 3 4 10; 5 6 10; 7 8 10; 9 10 6; ...
                  2 4 4; 4 6 4; 6 8 4; 8 10 4; 10 2 4; ...
                  12 13 8; 16 17 5; 14 15 4; 15 12 4; 15 16 4; 12 16 4];
            d.vehicle_rods = vr;
        otherwise
            error('kt:badType', 'Ismeretlen felfüggesztés-típus: %s', type);
    end
end

function s = rods(pairs, radius, color, alpha)
    s = struct('i', num2cell(pairs(:, 1))', 'j', num2cell(pairs(:, 2))', ...
        'radius', radius, 'color', color, 'alpha', alpha);
end

function s = lines(c)
    s = struct('idx', c(:, 1)', 'color', c(:, 2)', 'width', c(:, 3)');
end
