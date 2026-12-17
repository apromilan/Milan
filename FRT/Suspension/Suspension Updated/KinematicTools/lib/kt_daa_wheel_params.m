function w = kt_daa_wheel_params(P, ref, is_left)
%KT_DAA_WHEEL_PARAMS Kerékállás-paraméterek egy double A-arm állapotra.
%   P   : [nPts 3] pontmátrix (3 = felső, 6 = alsó gömbcsukló, 8 = tie rod, 15 = WC)
%   ref : statikus referencia (kt_daa_reference): A0, muA, n0, top/bottom/front/rear
%   is_left : false -> jobb oldal (toe, KPI, scrub előjele tükrözve)
%
%   w.camber_raw : a kerék függőleges átmérőjének dőlése (bal oldalon a megjelenített
%                  camber ennek -1-szerese)
%   w.toe, w.kpi, w.caster [deg], w.scrub, w.trail [mm] (a kingpin tengely 3 -> 6
%   talajdöféspontjából), w.cp kontaktfolt, w.R kerékagy-forgatás

    B = [P(6, :); P(3, :); P(8, :)];
    [R, muB] = kt_kabsch_rotation(ref.A0, B);
    w.R = R;

    top_c    = (R * (ref.top'    - ref.muA'))' + muB;
    bottom_c = (R * (ref.bottom' - ref.muA'))' + muB;
    front_c  = (R * (ref.front'  - ref.muA'))' + muB;
    rear_c   = (R * (ref.rear'   - ref.muA'))' + muB;

    horiz = front_c - rear_c; horiz(3) = 0;
    if norm(horiz) < 1e-6, heading = [1 0 0]; else, heading = horiz / norm(horiz); end
    transverse = [-heading(2), heading(1), 0];
    vert = top_c - bottom_c;
    w.camber_raw = -rad2deg(atan2(dot(vert, transverse), dot(vert, [0 0 1])));

    n = R * ref.n0;
    n = n / norm(n);
    w.normal = n;
    if abs(n(2)) > 1e-6
        w.toe = -rad2deg(atan(n(1) / n(2)));
    else
        w.toe = 90 * sign(n(1));
    end

    center = P(15, :);
    w.cp = kt_contact_patch(center, n);

    upper = P(3, :); lower = P(6, :);
    kp = (upper - lower) / norm(upper - lower);
    if abs(kp(3)) > 1e-8
        kg = upper + (-upper(3) / kp(3)) * kp;
    else
        kg = center;
    end
    kpi_proj = [kp(2); kp(3)] / norm([kp(2); kp(3)]);
    w.kpi = -rad2deg(atan2(kpi_proj(1), abs(kpi_proj(2))));
    delta_cp = w.cp - kg;
    w.scrub = dot(delta_cp(1:2), transverse(1:2));
    w.trail = -dot(delta_cp(1:2), heading(1:2));
    cas_proj = [kp(1); kp(3)] / norm([kp(1); kp(3)]);
    w.caster = -rad2deg(atan2(cas_proj(1), cas_proj(2)));

    if ~is_left
        w.toe   = -w.toe;
        w.kpi   = -w.kpi;
        w.scrub = -w.scrub;
    end
    w.half_track = abs(w.cp(2));
end
