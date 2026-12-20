function P10 = opt_pushrod_point(model_type, s0, st, P10_0, pushrod_mount)
%OPT_PUSHROD_POINT A pushrod/pullrod futomu-oldali (P10) pontjanak szamitasa
%   a valasztott bekotes (PushrodMount) alapjan:
%   - DAA       : 'upper' (felso lengokar), 'lower' (also lengokar), 'upright'
%   - MULTILINK : 'upright', 'link1'..'link4' (vagy 'link5')

    if nargin < 5 || isempty(pushrod_mount)
        if strcmpi(model_type, 'DAA'), pushrod_mount = 'upper'; else, pushrod_mount = 'upright'; end
    end
    pm = lower(strrep(strtrim(char(string(pushrod_mount))), ' ', ''));

    if strcmpi(model_type, 'DAA')
        if any(strcmp(pm, {'upper', 'upperarm', 'upper_arm', 'uca', 'felso', 'felső'}))
            A0 = [s0.C_cur(1,:); s0.C_cur(2,:); s0.K_cur(1,:)];
            B  = [st.C_cur(1,:); st.C_cur(2,:); st.K_cur(1,:)];
            P10 = rigid_map(A0, B, P10_0);
            return;
        elseif any(strcmp(pm, {'lower', 'lowerarm', 'lower_arm', 'lca', 'also', 'alsó'}))
            A0 = [s0.C_cur(3,:); s0.C_cur(4,:); s0.K_cur(2,:)];
            B  = [st.C_cur(3,:); st.C_cur(4,:); st.K_cur(2,:)];
            P10 = rigid_map(A0, B, P10_0);
            return;
        end
    else
        if ~strcmp(pm, 'upright')
            pl = sscanf(pm, 'link%d');
            if ~isempty(pl) && pl >= 1 && pl <= min(size(s0.C_cur, 1), size(s0.K_cur, 1))
                c0 = s0.C_cur(pl, :); k0 = s0.K_cur(pl, :);
                c1 = st.C_cur(pl, :); k1 = st.K_cur(pl, :);
                v0 = k0 - c0; v1 = k1 - c1;
                L0 = max(norm(v0), 1e-9);
                t = dot(P10_0 - c0, v0) / (L0^2);
                off0 = (P10_0 - (c0 + t * v0));
                P10 = c1 + t * v1 + (st.R * (s0.R' * off0'))';
                return;
            end
        end
    end

    % Default / 'upright': mereven az uprighthoz (kerékagyhoz) kötve
    push_loc = (s0.R' * (P10_0(:) - s0.WC(:)))';
    P10 = st.WC + (st.R * push_loc')';
end

function p_out = rigid_map(A0, B, p0)
    muA = mean(A0, 1);
    muB = mean(B, 1);
    H = (A0 - muA)' * (B - muB);
    [U, ~, V] = svd(H);
    R = V * U';
    if det(R) < 0
        V(:, 3) = -V(:, 3);
        R = V * U';
    end
    p_out = (R * (p0(:) - muA'))' + muB;
end
