%% TEST_SPARSE_BETA — Megkeressük a legtisztább 1-3 tagú fizikai kifejezést beta-ra az 96 ponton!
clear; clc;
run('C:\Users\Milán\Desktop\FRT\GitHub\Milan\FRT\Suspension\Suspension Updated\Test_IC_RC\test_beta_formula.m');

N = numel(DATA);
y = [DATA.beta]';

% Építsünk fel fizikailag értelmes jelölteket (minden skalár [mm/mm] dimenziótlan, v(3)=1 skálázással):
names = {};
Phi = [];
add_col = @(nm, vec) deal([names, {nm}], [Phi, vec(:)]);

b4      = [DATA.beta4]';
wz      = arrayfun(@(d) d.w(3)*d.R, DATA)';
wx      = arrayfun(@(d) d.w(1)*d.R, DATA)';
wy      = arrayfun(@(d) d.w(2)*d.R, DATA)';
kp_fn   = @(d) (d.K(1,:) - d.K(3,:)) / norm(d.K(1,:) - d.K(3,:));
w_kp    = arrayfun(@(d) dot(d.w, kp_fn(d))*d.R, DATA)';
w_spin  = arrayfun(@(d) dot(d.w, d.nw)*d.R, DATA)';
ax_R    = arrayfun(@(d) d.alpha(1)*d.R^2, DATA)';
ay_R    = arrayfun(@(d) d.alpha(2)*d.R^2, DATA)';
az_R    = arrayfun(@(d) d.alpha(3)*d.R^2, DATA)';
a_fwd   = arrayfun(@(d) dot(d.alpha, cross(d.nw, -(d.cp-d.wc)/d.R))*d.R^2, DATA)';
ay_wc   = arrayfun(@(d) d.a_wc(2)*d.R, DATA)';
ax_wc   = arrayfun(@(d) d.a_wc(1)*d.R, DATA)';
vy      = arrayfun(@(d) d.v(2), DATA)';
vx      = arrayfun(@(d) d.v(1), DATA)';
v_nw    = arrayfun(@(d) dot(d.v, d.nw), DATA)';
vcp_nw  = arrayfun(@(d) dot(d.v_cp, d.nw), DATA)';

% TESZT A: Véletlenül nem VÉGES LÉPÉSKÖZ (másodrendű Taylor-tag: v_cp(h) = v_cp + 0.5*h*a_cp) a kerék-síkban?!
% Nézzük meg a_cp = a_wc + alpha x (cp-wc) + w x (w x (cp-wc)) komponensét nw irányban!
acp_nw  = arrayfun(@(d) dot(d.a_wc + cross(d.alpha, d.cp-d.wc) + cross(d.w, cross(d.w, d.cp-d.wc)), d.nw), DATA)';

% TESZT B: Tie-rod csukló és kingpin geometria tagok:
%   Mennyi lenne v_cp_nw, ha a tie-rod NEM a csonkállványt forgatná a kingpin körül?
%   J4 nullterében a kingpin-forgás módusa: w_steer = kp, v_steer = cross(kp, wc - K_lca)
%   DE nálunk v_wc FIX! Mi van, ha w_eff úgy van számolva, hogy a csonkállvány 3 pontjából
%   (UBJ, LBJ, WC) vagy (UBJ, LBJ, CP) CSAK a lengőkar-síkokat használja?!
%   Várjunk: UBJ sebessége v_ubj = v + cross(w, K1 - wc), LBJ sebessége v_lbj = v + cross(w, K3 - wc)!
%   Ha CSAK v_ubj és v_lbj adott, a kingpin tengelyre merőleges szögsebesség:
%     w_perp_kp = cross(K1 - K3, v_ubj - v_lbj) / norm(K1 - K3)^2  (ami = w - dot(w,kp)*kp!)
%   Mi ennek a (w_perp_kp x (cp - wc)) . nw értéke mínusz (w x (cp - wc)) . nw?!
%   Az pontosan: -dot(w, kp) * dot(cross(kp, cp - wc), nw) !!
b_nokp  = arrayfun(@(d) -dot(d.w, kp_fn(d)) * dot(cross(kp_fn(d), d.cp - d.wc), d.nw), DATA)';
b_nokp_lbj = arrayfun(@(d) dot((d.v + cross(d.w, d.K(3,:)-d.wc) + cross(d.w - dot(d.w,kp_fn(d))*kp_fn(d), d.cp - d.K(3,:))) - d.v_cp, d.nw), DATA)';
b_nowz_wc  = arrayfun(@(d) -d.w(3) * dot(cross([0 0 1], d.cp - d.wc), d.nw), DATA)';
b_kp_wz0   = arrayfun(@(d) -(d.w(3)/subsref(kp_fn(d),substruct('()',{3}))) * dot(cross(kp_fn(d), d.cp - d.wc), d.nw), DATA)';
b_kp_wz0_lbj = arrayfun(@(d) -(d.w(3)/subsref(kp_fn(d),substruct('()',{3}))) * dot(cross(kp_fn(d), d.cp - d.K(3,:)), d.nw), DATA)';

cands = {
    'b4 (UCA^LCA plane)', b4;
    'b_nokp (WC)',        b_nokp;
    'b_nokp_lbj',         b_nokp_lbj;
    'b_nowz_wc',          b_nowz_wc;
    'b_kp_wz0 (WC)',      b_kp_wz0;
    'b_kp_wz0_lbj',       b_kp_wz0_lbj;
    'acp_nw',             acp_nw;
    'wz*R',               wz;
    'w_kp*R',             w_kp;
    'w_spin*R',           w_spin;
    'v_nw',               v_nw;
    'vcp_nw',             vcp_nw;
    'ay_wc*R',            ay_wc;
    'a_fwd*R^2',          a_fwd
};

fprintf('\n=== Egytagú korrelációk (y = c * x) ===\n');
for i = 1:size(cands, 1)
    x = cands{i, 2}(:);
    c = x \ y;
    r2 = 1 - sum((y - c*x).^2) / sum((y - mean(y)).^2);
    max_err = max(abs(y - c*x));
    fprintf('  %-22s: c = %+10.5f | R2 = %+.6f | max_err = %.5f\n', cands{i,1}, c, r2, max_err);
end

% Kéttagú legjobb kombinációk:
fprintf('\n=== Legjobb 2-tagú kombinációk ===\n');
M_all = zeros(N, size(cands,1));
for i = 1:size(cands,1), M_all(:,i) = cands{i,2}(:); end
best = [];
for i = 1:size(cands,1)
    for j = i+1:size(cands,1)
        M2 = M_all(:,[i j]);
        c2 = M2 \ y;
        r2 = 1 - sum((y - M2*c2).^2) / sum((y - mean(y)).^2);
        best = [best; r2, i, j, c2(1), c2(2)]; %#ok<AGROW>
    end
end
best = sortrows(best, -1);
for k = 1:min(8, size(best,1))
    fprintf('  R2=%.6f | %s (%+.4f) + %s (%+.4f)\n', ...
        best(k,1), cands{best(k,2),1}, best(k,4), cands{best(k,3),1}, best(k,5));
end
