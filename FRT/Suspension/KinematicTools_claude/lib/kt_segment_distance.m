function d = kt_segment_distance(p1, q1, p2, q2)
%KT_SEGMENT_DISTANCE Két szakasz (p1-q1, p2-q2) legkisebb távolsága.

    p1 = p1(:); q1 = q1(:); p2 = p2(:); q2 = q2(:);
    u = q1 - p1; v = q2 - p2; w0 = p1 - p2;
    a = dot(u,u); b = dot(u,v); c = dot(v,v);
    d_ = dot(u,w0); e = dot(v,w0);
    D = a*c - b*b;
    if D < 1e-12
        sc = 0;
        tc = 0; if c > 1e-12, tc = e/c; end
    else
        sc = (b*e - c*d_) / D;
        tc = (a*e - b*d_) / D;
    end
    sc = min(1, max(0, sc));
    tc = min(1, max(0, tc));
    d = norm(w0 + sc*u - tc*v);
end
