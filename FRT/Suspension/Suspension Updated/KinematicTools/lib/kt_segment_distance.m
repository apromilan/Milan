function d = kt_segment_distance(p1, q1, p2, q2)
%KT_SEGMENT_DISTANCE Két szakasz (p1-q1, p2-q2) legkisebb távolsága.

    p1 = p1(:); q1 = q1(:); p2 = p2(:); q2 = q2(:);
    u = q1 - p1; v = q2 - p2; w0 = p1 - p2;
    a = dot(u,u); b = dot(u,v); c = dot(v,v);
    d_ = dot(u,w0); e = dot(v,w0);
    D = a*c - b*b;
    SMALL = 1e-12;
    if a <= SMALL && c <= SMALL
        d = norm(w0);
        return;
    end
    if a <= SMALL
        sc = 0;
        tc = min(1, max(0, e / c));
    elseif c <= SMALL
        tc = 0;
        sc = min(1, max(0, -d_ / a));
    else
        if D > SMALL
            sc = min(1, max(0, (b*e - c*d_) / D));
        else
            sc = 0;
        end
        tc = (b*sc + e) / c;
        if tc < 0
            tc = 0;
            sc = min(1, max(0, -d_ / a));
        elseif tc > 1
            tc = 1;
            sc = min(1, max(0, (b - d_) / a));
        end
    end
    d = norm(w0 + sc*u - tc*v);
end
