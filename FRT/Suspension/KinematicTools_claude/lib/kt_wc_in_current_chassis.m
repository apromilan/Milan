function wc = kt_wc_in_current_chassis(wc_k, dz_k, pivot_k, dz_c, pivot_c, Rr)
%KT_WC_IN_CURRENT_CHASSIS Egy szomszédos állapot kerékközéppontja áttéve oda,
%   ahol a vázhoz képest ugyanez a helyzet az aktuális vázhelyzetben lenne.
%
%   A szomszédos állapotban a váz dz_k-val süllyedt és a (0,0,pivot_k) körül
%   Rr-rel elfordult (kt_chassis_tf). A pillanatnyi tengelyhez a kerék vázhoz
%   képesti mozgása kell, ezért a pontot előbb a váz koordinátarendszerébe
%   visszük (a szomszéd transzformációjának inverze), majd az aktuális
%   állapot transzformációjával vissza a talajhoz kötött rendszerbe.
%   Roll nélkül ez pontosan wc_k + [0 0 dz_k - dz_c], ami a korábbi
%   "+ [0 0 dz]" eltolás. Rollnál a váz a saját (megdöntött) tengelye mentén
%   süllyed, és a szomszédos állapotok forgáspontja is eltérhet, ezeket a
%   puszta függőleges eltolás a kerék mozgásaként számolná el.

    p = Rr' * (wc_k(:) - [0; 0; pivot_k]) + [0; 0; pivot_k + dz_k];   % váz-koordináta
    p(3) = p(3) - dz_c;
    wc = (Rr * (p - [0; 0; pivot_c]) + [0; 0; pivot_c])';
end
