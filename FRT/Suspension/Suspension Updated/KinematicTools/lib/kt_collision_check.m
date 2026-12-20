function out = kt_collision_check(P, unit_normal, spec, coll)
%KT_COLLISION_CHECK Összeérés-vizsgálat egy állapotban.
%   A fő rudak (spec.collision_C -> spec.collision_K) egymással, a motorral
%   (henger a kerék tengelyén) és a felnivel (gyűrű) való távolságát nézi,
%   a rúdátmérők (coll.rod_diameter) és a minimális hézag (coll.min_clearance)
%   figyelembevételével.
%   out(i): C, K, radius, d_motor, d_rim, collided, reasons

    if nargin < 4 || isempty(coll)
        coll = struct('rod_diameter', [20 20 20 20 12 16], 'min_clearance', 3, ...
            'motor_radius', 48, 'motor_length', 160.2, 'motor_y_offset', -63.4, ...
            'rim_inner_radius', 119, 'rim_outer_radius', 124.5, 'rim_width', 195, 'rim_y_offset', 0);
    end
    C_pts = P(spec.collision_C, :);
    K_pts = P(spec.collision_K, :);
    WC = P(spec.wc, :);
    radii = coll.rod_diameter(:)' / 2;
    n = size(C_pts, 1);
    if numel(radii) < n
        error('kt:rodDiameters', 'RodDiameters: %d rúdátmérő kell (most %d)!', n, numel(radii));
    end
    axis_u = unit_normal(:) / norm(unit_normal);
    motor_c = WC(:) + coll.motor_y_offset * axis_u;
    rim_c   = WC(:) + coll.rim_y_offset * axis_u;
    skip = spec.collision_skip;

    if isfield(spec, 'collision_names') && numel(spec.collision_names) >= n
        names = spec.collision_names;
    else
        names = arrayfun(@(k) sprintf('Rúd %d', k), 1:n, 'UniformOutput', false);
    end

    reasons_all = cell(1, n);
    pairs_all   = cell(1, n);
    for i = 1:n
        reasons_all{i} = {};
        pairs_all{i}   = {};
    end

    for i = 1:n
        for j = i+1:n
            if ~isempty(skip) && any(skip(:, 1) == i & skip(:, 2) == j)
                continue;
            end
            d = kt_segment_distance(C_pts(i,:), K_pts(i,:), C_pts(j,:), K_pts(j,:));
            if d < radii(i) + radii(j) + coll.min_clearance
                reasons_all{i}{end+1} = sprintf('%s (d=%.3f mm)', names{j}, d);
                reasons_all{j}{end+1} = sprintf('%s (d=%.3f mm)', names{i}, d);
                pairs_all{i}{end+1}   = sprintf('%s <-> %s (d=%.3f mm)', names{i}, names{j}, d);
            end
        end
    end

    out = struct('C', {}, 'K', {}, 'radius', {}, 'name', {}, 'd_motor', {}, 'd_rim', {}, 'collided', {}, 'reasons', {}, 'pairs', {});
    for i = 1:n
        d_motor = kt_segment_cylinder_distance(C_pts(i,:), K_pts(i,:), motor_c, axis_u, ...
            coll.motor_radius, coll.motor_length);
        if d_motor < radii(i) + coll.min_clearance
            reasons_all{i}{end+1} = sprintf('Motor (d=%.3f mm)', d_motor);
            pairs_all{i}{end+1}   = sprintf('%s <-> Motor (d=%.3f mm)', names{i}, d_motor);
        end
        d_rim = kt_segment_rim_distance(C_pts(i,:), K_pts(i,:), rim_c, axis_u, ...
            coll.rim_inner_radius, coll.rim_outer_radius, coll.rim_width);
        if d_rim < radii(i) + coll.min_clearance
            reasons_all{i}{end+1} = sprintf('Felni (d=%.3f mm)', d_rim);
            pairs_all{i}{end+1}   = sprintf('%s <-> Felni (d=%.3f mm)', names{i}, d_rim);
        end
        out(i).C = C_pts(i,:); out(i).K = K_pts(i,:); out(i).radius = radii(i);
        out(i).name = names{i};
        out(i).d_motor = d_motor; out(i).d_rim = d_rim;
        out(i).collided = ~isempty(reasons_all{i});
        out(i).reasons = reasons_all{i};
        out(i).pairs = pairs_all{i};
    end
end
