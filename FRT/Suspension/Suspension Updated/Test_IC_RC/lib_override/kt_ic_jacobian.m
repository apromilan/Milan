function ic = kt_ic_jacobian(positions, CP, susp_type, R_hist, n0)
%KT_IC_JACOBIAN 5-rudas kenyszer-Jakobi alapu IC es pillanatnyi tengely szamitas.
%   Lepeskoz (veges differencia) nelkul, kozvetlenul az 5 merev rud pillanatnyi
%   3D kenyszer-Jakobi matrixanak (5x6) nullterebol szamitja:
%     - 1. sik (WC): v_wc . (P - WC) = 0
%     - 2. sik (CP): (v_cp + b_nokp * n_w) . (P - CP) = 0,
%                    ahol b_nokp = -(w . kp) * ((kp x (CP - WC)) . n_w)
%                    levalasztja a nyomtavrud csapszeg koruli bump-steer
%                    forgasabol szarmazo hamis doles-csatolast (caster x bump-steer).
%     - front_ic   : 1. sik ∩ 2. sik ∩ (x = CP_x)
%     - side_ic    : 1. sik ∩ 2. sik ∩ (y = CP_y)
%
%   Bemenet:
%     positions : [nP 3 nW nS nR] pontkoordinatak
%     CP        : [nW nS nR 3]    kontaktfolt koordinatak
%     susp_type : 'DAA' vagy 'MULTILINK'
%     R_hist    : (opcionalis) [nW nS nR 3 3] kerek-forgatasmatrixok
%     n0        : (opcionalis) [3x1] kezdeti kerektengely-normal ([0;1;0] vagy [0;-1;0])

    [~, ~, nW, nS, nR] = size(positions);
    is_daa = strcmpi(susp_type, 'DAA');
    if is_daa
        c_idx = [1 2 4 5 7];
        k_idx = [3 3 6 6 8];
        wc_idx = 15;
    else
        c_idx = [1 3 5 7 9];
        k_idx = [2 4 6 8 10];
        wc_idx = 11;
    end

    has_R = nargin >= 4 && ~isempty(R_hist);
    if nargin < 5 || isempty(n0)
        if CP(1, 1, 1, 2) >= 0, n0 = [0; 1; 0]; else, n0 = [0; -1; 0]; end
    else
        n0 = n0(:);
    end

    ic.front_ic  = zeros(nW, nS, nR, 3);
    ic.side_ic   = zeros(nW, nS, nR, 3);
    ic.ia_dir    = zeros(nW, nS, nR, 3);
    ic.ia_point  = zeros(nW, nS, nR, 3);
    ic.front_vsa = zeros(nW, nS, nR);
    ic.side_vsa  = zeros(nW, nS, nR);
    ic.w         = zeros(nW, nS, nR, 3);
    ic.v         = zeros(nW, nS, nR, 3);

    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                P  = positions(:, :, iz, ir, iroll);
                cp = reshape(CP(iz, ir, iroll, :), 1, 3);
                wc = P(wc_idx, :);

                % 5x6 kenyszer-Jakobi a kerekkozeppontra (WC) redukalva
                J = zeros(5, 6);
                for i = 1:5
                    u = P(k_idx(i), :) - P(c_idx(i), :);
                    nu = norm(u);
                    if nu > 1e-12, u = u / nu; end
                    J(i, 1:3) = cross(P(k_idx(i), :) - wc, u);
                    J(i, 4:6) = u;
                end
                [~, ~, V] = svd(J);
                xi = V(:, 6);
                if xi(6) < 0, xi = -xi; end
                if abs(xi(6)) > 1e-12
                    w    = xi(1:3)' / xi(6);
                    v_wc = xi(4:6)' / xi(6);
                else
                    w    = xi(1:3)';
                    v_wc = xi(4:6)';
                end
                v_cp = v_wc + cross(w, cp - wc);

                % Kerektengely egysegnormal (n_w)
                if has_R
                    Rm = reshape(R_hist(iz, ir, iroll, :, :), 3, 3);
                    nw = (Rm * n0)';
                    nn = norm(nw);
                    if nn > 1e-12, nw = nw / nn; else, nw = n0'; end
                else
                    nw = n0';
                end

                % Csapszegtengely (kingpin axis) - DAA: UBJ-LBJ, Multilink: 4-rudas kormanyzasi modus
                if is_daa
                    kp = P(3, :) - P(6, :);
                else
                    [~, ~, V4] = svd(J(1:4, :));
                    N4 = V4(:, 5:6);
                    w_st = (N4(1:3, :) * [-N4(6, 2); N4(6, 1)])';
                    if w_st(3) < 0, w_st = -w_st; end
                    kp = w_st;
                end
                nkp = norm(kp);
                if nkp > 1e-12
                    kp = kp / nkp;
                    b_nokp = -dot(w, kp) * dot(cross(kp, cp - wc), nw);
                    N2 = v_cp + b_nokp * nw;
                else
                    N2 = v_cp;
                end

                % Front IC: v_wc.(P-wc)=0 ∩ N2.(P-cp)=0 ∩ x=cp(1)
                Af = [v_wc; N2; 1 0 0];
                if abs(det(Af)) > 1e-12
                    fic = (Af \ [dot(v_wc, wc); dot(N2, cp); cp(1)])';
                elseif abs(w(1)) > 1e-10
                    fic = [cp(1), wc(2) - v_wc(3)/w(1), wc(3) + v_wc(2)/w(1)];
                else
                    fic = [cp(1), cp(2) + sign(v_wc(2))*1e6, cp(3) + 1e6];
                end

                % Side IC: v_wc.(P-wc)=0 ∩ N2.(P-cp)=0 ∩ y=cp(2)
                As = [v_wc; N2; 0 1 0];
                if abs(det(As)) > 1e-12
                    sic = (As \ [dot(v_wc, wc); dot(N2, cp); cp(2)])';
                elseif abs(w(2)) > 1e-10
                    sic = [wc(1) + v_wc(3)/w(2), cp(2), wc(3) - v_wc(1)/w(2)];
                else
                    sic = [cp(1) + sign(v_wc(1))*1e6, cp(2), cp(3) + 1e6];
                end

                ia_d = fic - sic;
                if norm(ia_d) > 1e-10
                    ia_d = ia_d / norm(ia_d);
                elseif norm(w) > 1e-10
                    ia_d = w / norm(w);
                else
                    ia_d = [0 0 0];
                end

                ic.front_ic(iz, ir, iroll, :) = fic;
                ic.side_ic(iz, ir, iroll, :)  = sic;
                ic.ia_dir(iz, ir, iroll, :)   = ia_d;
                ic.ia_point(iz, ir, iroll, :) = fic;
                ic.w(iz, ir, iroll, :)        = w;
                ic.v(iz, ir, iroll, :)        = v_wc;
                ic.front_vsa(iz, ir, iroll)   = hypot(fic(2) - cp(2), fic(3) - cp(3));
                ic.side_vsa(iz, ir, iroll)    = hypot(sic(1) - cp(1), sic(3) - cp(3));
            end
        end
    end
end
