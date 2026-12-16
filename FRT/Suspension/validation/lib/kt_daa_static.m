function [P, res_norm, warn_msg] = kt_daa_static(P, cons, free_idx, tag)
%KT_DAA_STATIC Statikus kenyszer-illesztes (lsqnonlin) a beolvasott pontokra (csendes).

    opts = optimoptions('lsqnonlin', 'Display', 'off', 'Algorithm', 'levenberg-marquardt', ...
        'MaxIterations', 5000, 'StepTolerance', 1e-20, 'FunctionTolerance', 1e-20);
    x0 = reshape(P(free_idx, :)', 1, []);
    [x, res_norm] = lsqnonlin(@(x) kt_daa_residuals(x, P, cons, free_idx, []), x0, [], [], opts);
    P(free_idx, :) = reshape(x, 3, [])';
    warn_msg = '';
    if res_norm > 1e-6
        warn_msg = sprintf('[%s] Nem tökéletes a statikus illeszkedés (residual = %.3e) – ellenőrizd a pontokat!', tag, res_norm);
    end
end
