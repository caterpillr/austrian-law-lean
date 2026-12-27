/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.WeitereVertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | australien
  | belarus
  | belgien
  | brasilien
  | bulgarien
  | chile
  | costaRica
  | ddr
  | deutschland
  | frankreich
  | griechenland
  | heiligerStuhlVatikan
  | indien
  | iran
  | italien
  | jugoslawien
  | kanada
  | norwegen
  | pakistan
  | polen
  | rumaenien
  | russland
  | schweden
  | schweiz
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | suedafrika
  | thailand
  | tschechien
  | tuerkei
  | ukraine
  | ungarn
  | usa
  | vereinigtesKoenigreich
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Freundschaft, Kirche, Kriegsfolgen und anderes“. -/
inductive Art where
  | freundschaft
  | kirche
  | kriegsfolgen
  | weitergeltung
  | raumordnung
  | funkUndTechnik
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Zusatz, Protokoll, Notenwechsel zu einem Vertrag oder sonst ein Nachtrag. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  deriving DecidableEq, Repr

/-- Die 78 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.australien, .kriegsfolgen, 10005299, "BGBl. Nr. 309/1967", false⟩,
  ⟨.belarus, .kriegsfolgen, 20001208, "BGBl. III Nr. 44/2001", false⟩,
  ⟨.belgien, .kriegsfolgen, 10000143, "BGBl. Nr. 200/1930", false⟩,
  ⟨.belgien, .kriegsfolgen, 10003992, "BGBl. Nr. 172/1965", false⟩,
  ⟨.brasilien, .funkUndTechnik, 10011798, "BGBl. Nr. 440/1988", false⟩,
  ⟨.bulgarien, .kriegsfolgen, 20002347, "BGBl. Nr. 128/1964", false⟩,
  ⟨.chile, .funkUndTechnik, 10011625, "BGBl. Nr. 320/1986", false⟩,
  ⟨.costaRica, .funkUndTechnik, 10011405, "BGBl. Nr. 357/1969", false⟩,
  ⟨.ddr, .kriegsfolgen, 10004586, "BGBl. Nr. 188/1988", false⟩,
  ⟨.deutschland, .kriegsfolgen, 10003893, "BGBl. Nr. 119/1958", false⟩,
  ⟨.deutschland, .kriegsfolgen, 10003956, "BGBl. Nr. 283/1962", false⟩,
  ⟨.deutschland, .kriegsfolgen, 10004207, "BGBl. Nr. 222/1975", true⟩,
  ⟨.deutschland, .raumordnung, 10011467, "BGBl. Nr. 87/1974", false⟩,
  ⟨.frankreich, .funkUndTechnik, 10011423, "BGBl. Nr. 325/1971", false⟩,
  ⟨.frankreich, .kriegsfolgen, 10000053, "BGBl. Nr. 189/1921", false⟩,
  ⟨.griechenland, .freundschaft, 10000160, "BGBl. Nr. 20/1931", false⟩,
  ⟨.griechenland, .funkUndTechnik, 10011626, "BGBl. Nr. 585/1986", false⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10009196, "BGBl. II Nr. 2/1934", false⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10009252, "BGBl. Nr. 196/1960", false⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10009280, "BGBl. Nr. 227/1964", false⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10009298, "BGBl. Nr. 417/1968", false⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10009707, "BGBl. Nr. 86/1990", true⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10009998, "BGBl. Nr. 609/1996", true⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 10010025, "BGBl. Nr. 195/1960", false⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 20006521, "BGBl. III Nr. 120/2009", true⟩,
  ⟨.heiligerStuhlVatikan, .kirche, 20011488, "BGBl. III Nr. 36/2021", true⟩,
  ⟨.indien, .kriegsfolgen, 10005313, "BGBl. Nr. 326/1968", false⟩,
  ⟨.iran, .freundschaft, 10000481, "BGBl. Nr. 111/1970", true⟩,
  ⟨.italien, .freundschaft, 10000146, "BGBl. Nr. 201/1930", false⟩,
  ⟨.italien, .kriegsfolgen, 10000081, "BGBl. Nr. 189/1925", false⟩,
  ⟨.italien, .kriegsfolgen, 10000085, "BGBl. Nr. 176/1926", false⟩,
  ⟨.italien, .kriegsfolgen, 10000089, "BGBl. Nr. 177/1926", false⟩,
  ⟨.italien, .kriegsfolgen, 10000169, "BGBl. Nr. 148/1932", false⟩,
  ⟨.italien, .kriegsfolgen, 10003826, "BGBl. Nr. 220/1950", false⟩,
  ⟨.italien, .kriegsfolgen, 10004147, "BGBl. Nr. 635/1973", false⟩,
  ⟨.jugoslawien, .kriegsfolgen, 10004318, "BGBl. Nr. 499/1980", false⟩,
  ⟨.kanada, .kriegsfolgen, 10005312, "BGBl. Nr. 124/1968", false⟩,
  ⟨.norwegen, .freundschaft, 10000157, "BGBl. Nr. 201/1931", false⟩,
  ⟨.pakistan, .kriegsfolgen, 10005311, "BGBl. Nr. 65/1968", false⟩,
  ⟨.polen, .freundschaft, 10000097, "BGBl. Nr. 155/1927", false⟩,
  ⟨.polen, .kriegsfolgen, 10003774, "BGBl. Nr. 284/1932", false⟩,
  ⟨.polen, .kriegsfolgen, 10004177, "BGBl. Nr. 74/1974", false⟩,
  ⟨.polen, .kriegsfolgen, 20001145, "BGBl. III Nr. 20/2001", false⟩,
  ⟨.rumaenien, .kriegsfolgen, 10009183, "BGBl. Nr. 583/1922", false⟩,
  ⟨.russland, .kriegsfolgen, 20001135, "BGBl. III Nr. 17/2001", false⟩,
  ⟨.russland, .weitergeltung, 10001291, "BGBl. Nr. 257/1994", false⟩,
  ⟨.schweden, .freundschaft, 10000096, "BGBl. Nr. 132/1927", false⟩,
  ⟨.schweiz, .freundschaft, 10000082, "BGBl. Nr. 155/1925", false⟩,
  ⟨.slowakei, .kriegsfolgen, 10004211, "BGBl. Nr. 451/1975", false⟩,
  ⟨.slowakei, .raumordnung, 10012438, "BGBl. Nr. 807/1994", false⟩,
  ⟨.slowakei, .weitergeltung, 10004926, "BGBl. Nr. 1047/1994", false⟩,
  ⟨.slowenien, .raumordnung, 10012678, "BGBl. Nr. 686/1996", false⟩,
  ⟨.slowenien, .weitergeltung, 10001278, "BGBl. Nr. 714/1993", false⟩,
  ⟨.slowenien, .weitergeltung, 10005868, "BGBl. Nr. 715/1993", false⟩,
  ⟨.sowjetunionUdssr, .kriegsfolgen, 10000066, "BGBl. Nr. 148/1922", true⟩,
  ⟨.spanien, .freundschaft, 10000122, "BGBl. Nr. 142/1929", true⟩,
  ⟨.spanien, .freundschaft, 10000127, "BGBl. Nr. 141/1929", false⟩,
  ⟨.spanien, .funkUndTechnik, 10011600, "BGBl. Nr. 374/1985", false⟩,
  ⟨.suedafrika, .kriegsfolgen, 10005310, "BGBl. Nr. 32/1968", false⟩,
  ⟨.thailand, .funkUndTechnik, 20002248, "BGBl. III Nr. 219/2002", false⟩,
  ⟨.tschechien, .kriegsfolgen, 10004222, "BGBl. Nr. 451/1975", false⟩,
  ⟨.tschechien, .kriegsfolgen, 20001138, "BGBl. III Nr. 19/2001", false⟩,
  ⟨.tuerkei, .freundschaft, 10000076, "BGBl. Nr. 391/1924", false⟩,
  ⟨.ukraine, .kriegsfolgen, 20001136, "BGBl. III Nr. 18/2001", false⟩,
  ⟨.ungarn, .freundschaft, 10000158, "BGBl. Nr. 270/1931", false⟩,
  ⟨.ungarn, .kriegsfolgen, 10000090, "BGBl. Nr. 22/1926", false⟩,
  ⟨.ungarn, .kriegsfolgen, 20001146, "BGBl. III Nr. 21/2001", false⟩,
  ⟨.ungarn, .raumordnung, 10011601, "BGBl. Nr. 454/1985", false⟩,
  ⟨.usa, .freundschaft, 10000123, "BGBl. Nr. 119/1929", false⟩,
  ⟨.usa, .freundschaft, 10000124, "BGBl. Nr. 119/1929", false⟩,
  ⟨.usa, .funkUndTechnik, 10007897, "BGBl. III Nr. 126/1997", false⟩,
  ⟨.usa, .funkUndTechnik, 10011397, "BGBl. Nr. 26/1968", false⟩,
  ⟨.usa, .kriegsfolgen, 10000059, "BGBl. Nr. 643/1921", false⟩,
  ⟨.usa, .kriegsfolgen, 10000090, "BGBl. Nr. 22/1926", false⟩,
  ⟨.usa, .kriegsfolgen, 20001091, "BGBl. III Nr. 221/2000", false⟩,
  ⟨.usa, .kriegsfolgen, 20001396, "BGBl. III Nr. 121/2001", false⟩,
  ⟨.vereinigtesKoenigreich, .kriegsfolgen, 10005298, "BGBl. Nr. 192/1967", false⟩,
  ⟨.vereinigtesKoenigreich, .kriegsfolgen, 20002349, "BGBl. Nr. 193/1952", false⟩
]

end AustrianLawLean.Gruppen.WeitereVertraege
