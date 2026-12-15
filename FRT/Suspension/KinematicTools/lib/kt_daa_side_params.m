function S = kt_daa_side_params(positions, ref, is_left, quarter_arb)
%KT_DAA_SIDE_PARAMS Kerékállás-paraméterek egy double A-arm oldal teljes sweepjére.
%   positions  : [nPts 3 nW nS nR]
%   quarter_arb: true, ha a 16-18. pont az ARB (negyedautós kényszer-modell)
%
%   Előjel-konvenció (negyed és tengely egységesen): camber = bal oldalon
%   -camber_raw, jobb oldalon +camber_raw (tükrözött, így a két oldal azonos
%   értéket ad szimmetrikus állapotban).

    [~, ~, nW, nS, nR] = size(positions);
    z3 = zeros(nW, nS, nR); z4 = zeros(nW, nS, nR, 3);
    S.positions        = positions;
    S.camber           = z3; S.toe    = z3; S.kpi = z3; S.caster = z3;
    S.scrub_radius     = z3; S.mechanical_trail = z3;
    S.half_track       = z3; S.damper_length    = z3;
    S.arb_angle        = nan(nW, nS, nR);
    S.contact_patch    = z4; S.wheel_center     = z4;
    S.R_hist           = zeros(nW, nS, nR, 3, 3);
    if quarter_arb
        S.arb_blade = z4;
    else
        S.arb_blade = [];
    end

    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                P = positions(:, :, iz, ir, iroll);
                w = kt_daa_wheel_params(P, ref, is_left);
                if is_left
                    S.camber(iz, ir, iroll) = -w.camber_raw;
                else
                    S.camber(iz, ir, iroll) = w.camber_raw;
                end
                S.toe(iz, ir, iroll)              = w.toe;
                S.kpi(iz, ir, iroll)              = w.kpi;
                S.caster(iz, ir, iroll)           = w.caster;
                S.scrub_radius(iz, ir, iroll)     = w.scrub;
                S.mechanical_trail(iz, ir, iroll) = w.trail;
                S.half_track(iz, ir, iroll)       = w.half_track;
                S.contact_patch(iz, ir, iroll, :) = w.cp;
                S.wheel_center(iz, ir, iroll, :)  = P(15, :);
                S.R_hist(iz, ir, iroll, :, :)     = w.R;
                S.damper_length(iz, ir, iroll)    = norm(P(13, :) - P(14, :));
                if quarter_arb
                    blade = P(17, :) - P(18, :);
                    S.arb_blade(iz, ir, iroll, :) = blade;
                    S.arb_angle(iz, ir, iroll) = rad2deg(atan(blade(1) / blade(3)));
                end
            end
        end
    end
end
