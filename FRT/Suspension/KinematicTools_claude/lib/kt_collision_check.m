function out = kt_collision_check(P, unit_normal, spec, coll)
%KT_COLLISION_CHECK Összeérés-vizsgálat egy állapotban.
%   A fő rudak (spec.collision_C -> spec.collision_K) egymással, a motorral
%   (henger a kerék tengelyén) és a felnivel (gyűrű) való távolságát nézi,
%   a rúdátmérők (coll.rod_diameter) és a minimális hézag (coll.min_clearance)
%   figyelembevételével.
%   out(i): C, K, radius, d_motor, d_rim, collided, reasons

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

    out = struct('C', {}, 'K', {}, 'radius', {}, 'd_motor', {}, 'd_rim', {}, 'collided', {}, 'reasons', {});
    for i = 1:n
        reasons = {};
        for j = i+1:n
            if ~isempty(skip) && any(skip(:, 1) == i & skip(:, 2) == j)
                continue;
            end
            d = kt_segment_distance(C_pts(i,:), K_pts(i,:), C_pts(j,:), K_pts(j,:));
            if d < radii(i) + radii(j) + coll.min_clearance
                reasons{end+1} = sprintf('Rúd-%d (d=%.1f)', j, d); %#ok<AGROW>
            end
        end
        d_motor = kt_segment_cylinder_distance(C_pts(i,:), K_pts(i,:), motor_c, axis_u, ...
            coll.motor_radius, coll.motor_length);
        if d_motor < radii(i) + coll.min_clearance
            reasons{end+1} = sprintf('Motor (d=%.1f)', d_motor); %#ok<AGROW>
        end
        d_rim = kt_segment_rim_distance(C_pts(i,:), K_pts(i,:), rim_c, axis_u, ...
            coll.rim_inner_radius, coll.rim_outer_radius, coll.rim_width);
        if d_rim < radii(i) + coll.min_clearance
            reasons{end+1} = sprintf('Felni (d=%.1f)', d_rim); %#ok<AGROW>
        end
        out(i).C = C_pts(i,:); out(i).K = K_pts(i,:); out(i).radius = radii(i);
        out(i).d_motor = d_motor; out(i).d_rim = d_rim;
        out(i).collided = ~isempty(reasons); out(i).reasons = reasons;
    end
end
