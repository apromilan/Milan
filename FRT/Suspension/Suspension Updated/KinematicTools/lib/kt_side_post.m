function S = kt_side_post(S, wheel_travel_range, st, zero_idx, idx)
%KT_SIDE_POST Közös utószámítás egy kerékoldalra (negyed és tengely, DAA és multilink).
%   Bemenet S mezői: contact_patch, side_ic, damper_length, positions, arb_angle,
%   és opcionálisan arb_blade [nW nS nR 3] (blade vektorok a droplink MR-hez).
%   idx.push_rocker / idx.push_upright: a pushrod végpontjainak indexe.
%
%   Kimenet (új mezők): damper_MR, arb_MR, arb_MR_droplink, pushrod_length,
%   pushrod_MR, rocker_to_droplink_MR, droplink_force, anti_pitch, phi_side,
%   ride_height.

    wt = wheel_travel_range(:);
    [nW, nS, nR] = size(S.damper_length);

    S.damper_MR = kt_motion_ratio(wt, S.damper_length, true);
    S.arb_MR    = kt_motion_ratio(wt, S.arb_angle, true);
    if isfield(S, 'arb_blade') && ~isempty(S.arb_blade)
        ax_arb = [0 1 0];
        if isfield(S, 'arb_axis') && ~isempty(S.arb_axis), ax_arb = S.arb_axis; end
        S.arb_MR_droplink = kt_droplink_mr(wt, S.arb_blade, zero_idx, ax_arb);
    else
        S.arb_MR_droplink = nan(nW, nS, nR);
    end

    S.pushrod_length = zeros(nW, nS, nR);
    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                S.pushrod_length(iz, ir, iroll) = norm( ...
                    S.positions(idx.push_upright, :, iz, ir, iroll) - S.positions(idx.push_rocker, :, iz, ir, iroll));
            end
        end
    end
    S.pushrod_MR = kt_motion_ratio(wt, S.pushrod_length, false);
    S.rocker_to_droplink_MR = S.arb_MR_droplink ./ S.pushrod_MR;
    S.rocker_to_droplink_MR(abs(S.pushrod_MR) <= 1e-9) = NaN;
    % Virtualis munka: F_droplink * d(s_droplink) = F_pushrod * d(L_pushrod)
    % => F_droplink = F_pushrod * (arb_MR_droplink / pushrod_MR) = F_pushrod * rocker_to_droplink_MR
    S.droplink_force = st.pushrod_force .* S.rocker_to_droplink_MR;

    S.anti_pitch  = zeros(nW, nS, nR);
    S.phi_side    = zeros(nW, nS, nR);
    S.ride_height = zeros(nW, nS, nR);
    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                sic = reshape(S.side_ic(iz, ir, iroll, :), 1, 3);
                cp  = reshape(S.contact_patch(iz, ir, iroll, :), 1, 3);
                [S.anti_pitch(iz, ir, iroll), S.phi_side(iz, ir, iroll)] = kt_anti_pitch(sic, cp, wt(iz), st);
                S.ride_height(iz, ir, iroll) = st.static_ride_height - wt(iz);
            end
        end
    end
end
