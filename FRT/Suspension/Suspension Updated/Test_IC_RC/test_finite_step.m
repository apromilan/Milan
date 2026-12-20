%% TEST_FINITE_STEP — Hipotézis: az OptKin az IC-t véges (nem infinitezimális) zavarással számolja.
% Saját MATLAB megoldóval (pozíciói 0.01 mm-re egyeznek az OptKin-nel) kiszámoljuk a
% Front IC-t véges lépésű kétállapotú csavarból (előre / hátra / centrális), különböző h-kkal,
% és megnézzük, melyik h adja vissza az OptKin Front IC Y-t minden esetben.
clear; clc;
here   = fileparts(mfilename('fullpath'));
kt_dir = fullfile(fileparts(here), 'KinematicTools');
addpath(fullfile(kt_dir, 'lib'));

wt_list = [-45 -40 -35 -32 -31 -30 -29 -28 -25 -20 -15 0 15 20 25 28 29 30 31 32 35 40 45];
baseF = struct('SuspensionType','DAA','AxlePosition','Front', ...
    'WheelTravel', strjoin(arrayfun(@num2str, wt_list, 'UniformOutput', false), ' '), ...
    'Steering','-30 0 30','Roll','0', ...
    'WheelRadius',193,'RimDiameter',254,'TireWidth',190,'TireAlpha',0.35,'RimAlpha',0.85,'MotorAlpha',1.0, ...
    'Wheelbase',1540,'CGHeight',273,'StaticRideHeight',30, ...
    'AntiPitchMode','dive','AntiPitchPercent',50,'PushrodForce',1000,'ARBType','U','PushrodMount','upper');
fF = struct('points', fullfile(kt_dir,'Inputs','Points','DAA_Front_Points.xlsx'), ...
            'arb',    fullfile(kt_dir,'Inputs','ARB','DAA_Front_ARB.xlsx'), ...
            'rocker', fullfile(kt_dir,'Inputs','Rocker','DAA_Front_Rocker.xlsx'));
res = kt_daa_axle(kt_load_split_config('DAA_Front','Axle','DAA','Front',fF,baseF));
wt = res.wheel_travel_range;

% OptKin Front-Left Front IC Y referencia (Steer: 0, +30, -30 -> res.steering index 2,3,1)
ok.bump = [-2151.336, -2657.388, -2154.364];   % Bump  (wt = +30)
ok.reb  = [-7993.614, -9590.135, -10529.505];  % Rebound (wt = -30)
st_idx = [2 3 1]; st_lbl = {'S=0', 'S=+30', 'S=-30'};

hs = [1 2 3 5 8 10 15];
for case_i = 1:2
    if case_i == 1, w0 = 30; okY = ok.bump; tag = 'BUMP (+30)';
    else,           w0 = -30; okY = ok.reb; tag = 'REBOUND (-30)'; end
    fprintf('\n================ %s ================\n', tag);
    for k = 1:3
        is = st_idx(k);
        i0 = find(abs(wt - w0) < 1e-9, 1);
        [P0, cp0] = chassis_state(res, i0, is, i0);
        fic_jac = jac_fic(P0, cp0);
        fprintf('%-6s | OptKin Y=%10.2f | Jakobi(h->0) Y=%10.2f\n', st_lbl{k}, okY(k), fic_jac(2));
        for h = hs
            out = '';
            for dir_s = [+1 -1 0]
                if dir_s == 0
                    ip = find(abs(wt - (w0 + h)) < 1e-9, 1); im = find(abs(wt - (w0 - h)) < 1e-9, 1);
                    lbl = 'kozep';
                else
                    ip = find(abs(wt - (w0 + dir_s*h)) < 1e-9, 1); im = i0;
                    if dir_s > 0, lbl = 'elore'; else, lbl = 'hatra'; end
                end
                if isempty(ip) || isempty(im), out = [out sprintf(' | %s: ---------', lbl)]; continue; end %#ok<AGROW>
                [Pp, ~] = chassis_state(res, ip, is, i0);
                [Pm, ~] = chassis_state(res, im, is, i0);
                fic = fd_fic(Pm, Pp, P0, cp0);
                out = [out sprintf(' | %s: %9.1f', lbl, fic(2))]; %#ok<AGROW>
            end
            fprintf('    h=%2d%s\n', h, out);
        end
    end
end

%% ---------- segédfüggvények ----------
function [P, cp] = chassis_state(res, iz, is, iz_ref)
    % Váz-koordinátarendszerbe tolja az állapotot (a vázpont (1) a referencia helyén marad)
    P  = res.L.positions(:, :, iz, is, 1);
    Pr = res.L.positions(:, :, iz_ref, is, 1);
    sh = Pr(1, :) - P(1, :);
    P  = P + sh;
    cp = reshape(res.L.contact_patch(iz, is, 1, :), 1, 3) + sh;
end

function fic = jac_fic(P, cp)
    C = P([1 2 4 5 7], :); K = P([3 3 6 6 8], :); wc = P(15, :);
    J = zeros(5, 6);
    for i = 1:5
        u = K(i,:) - C(i,:); u = u / norm(u);
        J(i, 1:3) = cross(K(i,:) - wc, u); J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J); xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    fic = planes_fic(xi(1:3)', xi(4:6)', wc, cp);
end

function fic = fd_fic(Pm, Pp, P0, cp)
    % Véges kétállapotú csavar: forgatás a kerékagy 3 pontjából (Kabsch), WC elmozdulás
    idx = [3 6 8 15];                    % UBJ, LBJ, tie rod upright, WC
    A = Pm(idx, :); B = Pp(idx, :);
    ca = mean(A, 1); cb = mean(B, 1);
    H = (A - ca)' * (B - cb);
    [U, ~, V] = svd(H);
    D = diag([1 1 sign(det(V*U'))]);
    R = V * D * U';
    th = acos(max(-1, min(1, (trace(R) - 1) / 2)));
    if th < 1e-12, ax = [0 0 0]; else
        ax = [R(3,2)-R(2,3), R(1,3)-R(3,1), R(2,1)-R(1,2)] / (2*sin(th));
    end
    w = ax * th;                         % véges forgásvektor
    v = Pp(15, :) - Pm(15, :);           % WC elmozdulás
    fic = planes_fic(w, v, P0(15, :), cp);
end

function fic = planes_fic(w, v_wc, wc, cp)
    v_cp = v_wc + cross(w, cp - wc);
    fic = ([v_wc; v_cp; 1 0 0] \ [dot(v_wc, wc); dot(v_cp, cp); cp(1)])';
end
