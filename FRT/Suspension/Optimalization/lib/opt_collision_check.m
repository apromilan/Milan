function [c, ceq] = opt_collision_check(links, WC, settings, skip_mask)
%OPT_COLLISION_CHECK Rud-rud, rud-motor es rud-felni utkozesvizsgalat (fmincon nonlcon).
%   links: struct array (.A, .B, .diam)
%   skip_mask: opcionalis [n x n] logical matrix (allando meretu c vektorhoz)

    u = opt_math_utils();
    n = numel(links);
    c = [];
    ceq = [];
    mc = settings.MinClearance;

    % Rud-rud tavolsagok
    for i = 1:n
        for j = i+1:n
            if nargin >= 4 && ~isempty(skip_mask)
                if skip_mask(i, j), continue; end
            else
                if norm(links(i).A - links(j).A) < 1e-3 || norm(links(i).B - links(j).B) < 1e-3 || ...
                   norm(links(i).A - links(j).B) < 1e-3 || norm(links(i).B - links(j).A) < 1e-3
                    continue;
                end
            end
            d = u.seg_dist(links(i).A, links(i).B, links(j).A, links(j).B);
            req = 0.5 * (links(i).diam + links(j).diam) + mc;
            c(end+1, 1) = req - d; %#ok<AGROW>
        end
    end

    % Rud-motor es rud-felni
    motor_c = [WC(1), WC(2) + settings.MotorOffset, WC(3)];
    for i = 1:n
        r_rod = 0.5 * links(i).diam;
        d_m = u.seg_cyl_dist(links(i).A, links(i).B, motor_c, settings.MotorRadius, settings.MotorLength);
        c(end+1, 1) = (r_rod + mc) - d_m; %#ok<AGROW>

        d_r = u.seg_rim_dist(links(i).A, links(i).B, WC, ...
            settings.RimInnerRadius, settings.RimOuterRadius, settings.RimWidth, settings.RimOffset);
        c(end+1, 1) = (r_rod + mc) - d_r; %#ok<AGROW>
    end
end
