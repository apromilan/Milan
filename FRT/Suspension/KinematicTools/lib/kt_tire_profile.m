function [z, r, bw] = kt_tire_profile(R_outer, R_rim, hw, n_phi)
%KT_TIRE_PROFILE Formula Student slick gumi fel-keresztmetszete (forgatasi profil).
%   [z, r, bw] = kt_tire_profile(R_outer, R_rim, hw, n_phi)
%
%   R_outer : gumi kulso sugara (futofelulet)       [mm]
%   R_rim   : felni gyongy-sugara (rim_diameter/2)  [mm]
%   hw      : gumi legnagyobb fel-szelessege        [mm]
%   n_phi   : profilpontok szama (paratlan ajanlott, hogy a kozepso pont a koronara essen)
%
%   z, r    : oszlopvektorok, a -z oldali gyongytol a +z oldali gyongyig
%             (z a kerektengely menti, + = kulso oldal; r a sugar).
%   bw      : a gyongy fel-szelessege (a felni fel-szelessege), z(1) = -bw, z(end) = +bw.
%
%   Alak (Hoosier 18.0x6.0-10 FSAE adatai alapjan: futofelulet ~80% a szekciószelessegbol):
%     - lapos, szeles futofelulet, majdnem negyzetes valla (felso fel-szuperellipszis, p_up)
%     - a legnagyobb szelesseg az oldalfal magassaganak ~55%-an van (r_c)
%     - majdnem fuggoleges oldalfal, a gyongy a felni szelessegen (bw = 0.85*hw) ul
%   A ket felso/also fel-szuperellipszis a legszelesebb pontnal fuggoleges erintovel
%   csatlakozik, igy a profil mindenhol folytonos (nincs tores).

    frac_bead = 0.85;      % gyongy fel-szelessege / gumi fel-szelessege
    frac_c    = 0.55;      % a legszelesebb pont magassaga az oldalfal-magassag aranyaban
    p_up      = 3.4;       % felso (futofelulet + vall) kitevo: nagyobb = negyzetesebb
    p_lo      = 2.4;       % also (oldalfal -> gyongy) kitevo

    sec = R_outer - R_rim;                          % oldalfal-magassag
    bw  = frac_bead * hw;
    r_c = R_rim + frac_c * sec;                     % legszelesebb pont sugara
    b_up = R_outer - r_c;                           % felso felaxis (radialis)

    % Az also iv ott er veget (z = bw), ahol r = R_rim: ebbol az also felaxis.
    d_end = (1 - (bw / hw)^p_lo)^(1 / p_lo);        % normalt melyseg a gyongynel
    b_lo  = (r_c - R_rim) / d_end;                  % also felaxis (radialis)
    t_b   = acos((bw / hw)^(p_lo / 2));             % az also iv vege (szog)

    % t: pi + t_b (-z gyongy) -> pi/2 (korona) -> -t_b (+z gyongy)
    t  = linspace(pi + t_b, -t_b, n_phi)';
    ct = cos(t);
    st = sin(t);
    up = st >= 0;
    p  = p_lo + (p_up - p_lo) * up;                 % elemenkenti kitevo
    b  = b_lo + (b_up - b_lo) * up;                 % elemenkenti radialis felaxis

    z = hw  .* sign(ct) .* abs(ct) .^ (2 ./ p);
    r = r_c + b .* sign(st) .* abs(st) .^ (2 ./ p);

    % Pontos veg-ertekek (numerikus pontatlansag ellen)
    z(1) = -bw;  z(end) = bw;
    r(1) = R_rim; r(end) = R_rim;
end
