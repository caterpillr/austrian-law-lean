/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Steuervertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | aegypten
  | albanien
  | algerien
  | andorra
  | argentinien
  | armenien
  | aserbaidschan
  | australien
  | bahrain
  | barbados
  | belarus
  | belgien
  | belize
  | bosnienUndHerzegowina
  | brasilien
  | bulgarien
  | bundesrepublikJugoslawien
  | chile
  | china
  | daenemark
  | deutschland
  | estland
  | finnland
  | frankreich
  | georgien
  | griechenland
  | indien
  | indonesien
  | iran
  | irland
  | island
  | israel
  | italien
  | japan
  | jugoslawien
  | kanada
  | kasachstan
  | katar
  | kirgisistan
  | kosovo
  | kroatien
  | kuba
  | kuwait
  | lettland
  | liechtenstein
  | litauen
  | luxemburg
  | malaysia
  | malta
  | marokko
  | mauritius
  | mexiko
  | moldau
  | monaco
  | mongolei
  | montenegro
  | nepal
  | neuseeland
  | niederlande
  | nordmazedonien
  | norwegen
  | pakistan
  | philippinen
  | polen
  | portugal
  | rumaenien
  | russland
  | sanMarino
  | saudiArabien
  | schweden
  | schweiz
  | serbien
  | singapur
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | stVincentUndDieGrenadinen
  | suedafrika
  | suedkorea
  | tadschikistan
  | thailand
  | tschechien
  | tunesien
  | tuerkei
  | turkmenistan
  | ukraine
  | ungarn
  | usa
  | usbekistan
  | venezuela
  | vereinigteArabischeEmirate
  | vereinigtesKoenigreich
  | vietnam
  | zypern
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Steuern und Zoll mit anderen Ländern“. -/
inductive Art where
  | einkommen
  | erbschaft
  | auskunft
  | zoll
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Protokoll, Änderung oder Anwendung eines Vertrags; `gebiet`: gilt für ein anderes Gebiet, nicht für den Staat selbst; `nurFrueher`: nur noch für frühere Zeiträume oder Fälle; `suspendiert`: das RIS führt Teile als suspendiert. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  gebiet : Bool
  nurFrueher : Bool
  suspendiert : Bool
  deriving DecidableEq, Repr

/-- Die 165 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.aegypten, .einkommen, 10003963, "BGBl. Nr. 293/1963", false, false, false, false⟩,
  ⟨.albanien, .einkommen, 20005944, "BGBl. III Nr. 107/2008", false, false, false, false⟩,
  ⟨.albanien, .zoll, 20005489, "BGBl. III Nr. 111/2007", false, false, false, false⟩,
  ⟨.algerien, .einkommen, 20005149, "BGBl. III Nr. 176/2006", false, false, false, false⟩,
  ⟨.andorra, .auskunft, 20006979, "BGBl. III Nr. 129/2010", false, false, false, false⟩,
  ⟨.argentinien, .einkommen, 20013204, "BGBl. III Nr. 77/2026", false, false, false, false⟩,
  ⟨.armenien, .einkommen, 20003365, "BGBl. III Nr. 29/2004", false, false, false, false⟩,
  ⟨.armenien, .zoll, 20008589, "BGBl. III Nr. 257/2013", false, false, false, false⟩,
  ⟨.aserbaidschan, .einkommen, 20001545, "BGBl. III Nr. 176/2001", false, false, false, false⟩,
  ⟨.aserbaidschan, .zoll, 20005939, "BGBl. III Nr. 100/2008", false, false, false, false⟩,
  ⟨.australien, .einkommen, 10004578, "BGBl. Nr. 480/1988", false, false, false, false⟩,
  ⟨.bahrain, .einkommen, 20007164, "BGBl. III Nr. 14/2011", false, false, false, false⟩,
  ⟨.barbados, .einkommen, 20005296, "BGBl. III Nr. 40/2007", false, false, false, false⟩,
  ⟨.belarus, .einkommen, 20001984, "BGBl. III Nr. 69/2002", false, false, false, false⟩,
  ⟨.belarus, .zoll, 20009322, "BGBl. III Nr. 148/2015", false, false, false, false⟩,
  ⟨.belgien, .einkommen, 10004142, "BGBl. Nr. 415/1973", false, false, false, false⟩,
  ⟨.belize, .einkommen, 20003135, "BGBl. III Nr. 132/2003", false, false, false, false⟩,
  ⟨.bosnienUndHerzegowina, .einkommen, 20007535, "BGBl. III Nr. 168/2011", false, false, false, false⟩,
  ⟨.bosnienUndHerzegowina, .zoll, 20012201, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.brasilien, .einkommen, 10004235, "BGBl. Nr. 431/1976", false, false, false, false⟩,
  ⟨.bulgarien, .einkommen, 20007199, "BGBl. III Nr. 30/2011", false, false, false, false⟩,
  ⟨.bulgarien, .sonstiges, 10011394, "BGBl. Nr. 23/1968", false, false, false, false⟩,
  ⟨.bulgarien, .zoll, 10004433, "BGBl. Nr. 240/1985", false, false, false, false⟩,
  ⟨.bundesrepublikJugoslawien, .zoll, 10004283, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.chile, .einkommen, 20009311, "BGBl. III Nr. 140/2015", false, false, false, false⟩,
  ⟨.china, .einkommen, 10004755, "BGBl. Nr. 679/1992", false, false, false, false⟩,
  ⟨.china, .einkommen, 20007120, "BGBl. III Nr. 9/2011", false, true, false, false⟩,
  ⟨.daenemark, .einkommen, 20005786, "BGBl. III Nr. 41/2008", false, false, false, false⟩,
  ⟨.daenemark, .einkommen, 20006744, "BGBl. III Nr. 27/2010", true, false, false, false⟩,
  ⟨.deutschland, .auskunft, 10003747, "BGBl. Nr. 287/1923", false, false, false, false⟩,
  ⟨.deutschland, .auskunft, 10003857, "BGBl. Nr. 249/1955", false, false, false, false⟩,
  ⟨.deutschland, .einkommen, 20002157, "BGBl. III Nr. 182/2002", false, false, false, false⟩,
  ⟨.deutschland, .erbschaft, 20006495, "BGBl. III Nr. 115/2009", false, false, true, false⟩,
  ⟨.deutschland, .sonstiges, 10011358, "BGBl. Nr. 166/1962", false, false, false, false⟩,
  ⟨.deutschland, .sonstiges, 10011417, "BGBl. Nr. 128/1971", false, false, false, false⟩,
  ⟨.deutschland, .sonstiges, 20000551, "BGBl. Nr. 336/1969", true, false, false, false⟩,
  ⟨.deutschland, .zoll, 10003767, "BGBl. Nr. 32/1931", false, false, false, false⟩,
  ⟨.deutschland, .zoll, 10004093, "BGBl. Nr. 430/1971", false, false, false, false⟩,
  ⟨.deutschland, .zoll, 10004338, "BGBl. Nr. 126/1981", true, false, false, false⟩,
  ⟨.estland, .einkommen, 20002580, "BGBl. III Nr. 11/2003", false, false, false, false⟩,
  ⟨.finnland, .einkommen, 20001206, "BGBl. III Nr. 42/2001", false, false, false, false⟩,
  ⟨.frankreich, .einkommen, 10004906, "BGBl. Nr. 613/1994", false, false, false, false⟩,
  ⟨.frankreich, .erbschaft, 10004907, "BGBl. Nr. 614/1994", false, false, false, false⟩,
  ⟨.frankreich, .sonstiges, 10011581, "BGBl. Nr. 221/1984", false, false, false, false⟩,
  ⟨.frankreich, .zoll, 10004360, "BGBl. Nr. 376/1982", false, false, false, false⟩,
  ⟨.georgien, .einkommen, 20004675, "BGBl. III Nr. 60/2006", false, false, false, false⟩,
  ⟨.griechenland, .einkommen, 20006231, "BGBl. III Nr. 16/2009", false, false, false, false⟩,
  ⟨.griechenland, .sonstiges, 10011447, "BGBl. Nr. 479/1973", false, false, false, false⟩,
  ⟨.indien, .einkommen, 20001629, "BGBl. III Nr. 231/2001", false, false, false, false⟩,
  ⟨.indonesien, .einkommen, 10004579, "BGBl. Nr. 454/1988", false, false, false, false⟩,
  ⟨.iran, .einkommen, 20003486, "BGBl. III Nr. 81/2004", false, false, false, false⟩,
  ⟨.irland, .einkommen, 10004030, "BGBl. Nr. 66/1968", false, false, false, false⟩,
  ⟨.irland, .einkommen, 10004634, "BGBl. Nr. 12/1989", true, false, false, false⟩,
  ⟨.island, .einkommen, 20009815, "BGBl. III Nr. 25/2017", false, false, false, false⟩,
  ⟨.israel, .einkommen, 20010139, "BGBl. III Nr. 8/2018", false, false, false, false⟩,
  ⟨.israel, .zoll, 20006502, "BGBl. III Nr. 114/2009", false, false, false, false⟩,
  ⟨.italien, .einkommen, 10004430, "BGBl. Nr. 125/1985", false, false, false, false⟩,
  ⟨.italien, .zoll, 10004996, "BGBl. Nr. 708/1995", false, false, false, false⟩,
  ⟨.japan, .einkommen, 10003961, "BGBl. Nr. 127/1963", false, false, true, false⟩,
  ⟨.japan, .einkommen, 20010340, "BGBl. III Nr. 167/2018", false, false, false, false⟩,
  ⟨.jugoslawien, .zoll, 10004294, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.kanada, .einkommen, 10004336, "BGBl. Nr. 77/1981", false, false, false, false⟩,
  ⟨.kasachstan, .einkommen, 20004729, "BGBl. III Nr. 69/2006", false, false, false, false⟩,
  ⟨.katar, .einkommen, 20007728, "BGBl. III Nr. 52/2012", false, false, false, false⟩,
  ⟨.kirgisistan, .einkommen, 20002855, "BGBl. III Nr. 89/2003", false, false, false, false⟩,
  ⟨.kosovo, .einkommen, 20010574, "BGBl. III Nr. 2/2019", false, false, false, false⟩,
  ⟨.kosovo, .zoll, 20007148, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.kosovo, .zoll, 20008617, "BGBl. III Nr. 278/2013", false, false, false, false⟩,
  ⟨.kroatien, .einkommen, 20001397, "BGBl. III Nr. 119/2001", false, false, false, false⟩,
  ⟨.kroatien, .zoll, 10004298, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.kuba, .einkommen, 20005011, "BGBl. III Nr. 149/2006", false, false, false, false⟩,
  ⟨.kuwait, .einkommen, 20003366, "BGBl. III Nr. 30/2004", false, false, false, false⟩,
  ⟨.lettland, .einkommen, 20005383, "BGBl. III Nr. 76/2007", false, false, false, false⟩,
  ⟨.liechtenstein, .einkommen, 10004088, "BGBl. Nr. 24/1971", false, false, false, false⟩,
  ⟨.liechtenstein, .erbschaft, 10003866, "BGBl. Nr. 214/1956", false, false, false, false⟩,
  ⟨.liechtenstein, .sonstiges, 10003867, "BGBl. Nr. 215/1956", false, false, false, false⟩,
  ⟨.liechtenstein, .sonstiges, 10004089, "BGBl. Nr. 437/1971", false, false, false, false⟩,
  ⟨.liechtenstein, .sonstiges, 20008639, "BGBl. III Nr. 301/2013", false, false, false, false⟩,
  ⟨.litauen, .einkommen, 20004500, "BGBl. III Nr. 209/2005", false, false, false, false⟩,
  ⟨.luxemburg, .einkommen, 10003974, "BGBl. Nr. 54/1964", false, false, false, false⟩,
  ⟨.luxemburg, .sonstiges, 10003975, "BGBl. Nr. 143/1964", false, false, false, false⟩,
  ⟨.malaysia, .einkommen, 10004662, "BGBl. Nr. 664/1990", false, false, false, false⟩,
  ⟨.malta, .einkommen, 10004293, "BGBl. Nr. 294/1979", false, false, false, false⟩,
  ⟨.marokko, .einkommen, 20005133, "BGBl. III Nr. 168/2006", false, false, false, false⟩,
  ⟨.mauritius, .auskunft, 20009329, "BGBl. III Nr. 157/2015", false, false, false, false⟩,
  ⟨.mexiko, .einkommen, 20003869, "BGBl. III Nr. 142/2004", false, false, false, false⟩,
  ⟨.moldau, .einkommen, 20003882, "BGBl. III Nr. 160/2004", false, false, false, false⟩,
  ⟨.monaco, .auskunft, 20006817, "BGBl. III Nr. 54/2010", false, false, false, false⟩,
  ⟨.mongolei, .einkommen, 20003515, "BGBl. III Nr. 92/2004", false, false, false, false⟩,
  ⟨.montenegro, .einkommen, 20009148, "BGBl. III Nr. 51/2015", false, false, false, false⟩,
  ⟨.montenegro, .zoll, 20005561, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.nepal, .einkommen, 20001836, "BGBl. III Nr. 26/2002", false, false, false, false⟩,
  ⟨.neuseeland, .einkommen, 20005557, "BGBl. III Nr. 127/2007", false, false, false, false⟩,
  ⟨.niederlande, .einkommen, 10004091, "BGBl. Nr. 191/1971", false, false, false, false⟩,
  ⟨.niederlande, .erbschaft, 20002586, "BGBl. III Nr. 13/2003", false, false, false, false⟩,
  ⟨.nordmazedonien, .einkommen, 20005703, "BGBl. III Nr. 9/2008", false, false, false, false⟩,
  ⟨.nordmazedonien, .zoll, 10004308, "BGBl. Nr. 289/1979", false, false, false, false⟩,
  ⟨.norwegen, .einkommen, 10005080, "BGBl. III Nr. 1/1997", false, false, false, false⟩,
  ⟨.pakistan, .einkommen, 20005314, "BGBl. III Nr. 49/2007", false, false, false, false⟩,
  ⟨.philippinen, .einkommen, 10004358, "BGBl. Nr. 107/1982", false, false, false, false⟩,
  ⟨.polen, .einkommen, 20003964, "BGBl. III Nr. 12/2005", false, false, false, false⟩,
  ⟨.polen, .erbschaft, 10003761, "BGBl. Nr. 152/1928", false, false, false, false⟩,
  ⟨.polen, .zoll, 10004274, "BGBl. Nr. 588/1978", false, false, false, false⟩,
  ⟨.portugal, .einkommen, 10004117, "BGBl. Nr. 85/1972", false, false, false, false⟩,
  ⟨.rumaenien, .einkommen, 20004609, "BGBl. III Nr. 29/2006", false, false, false, false⟩,
  ⟨.rumaenien, .sonstiges, 10011444, "BGBl. Nr. 237/1973", false, false, false, false⟩,
  ⟨.russland, .einkommen, 20002582, "BGBl. III Nr. 10/2003", false, false, false, true⟩,
  ⟨.sanMarino, .einkommen, 20004498, "BGBl. III Nr. 208/2005", false, false, false, false⟩,
  ⟨.sanMarino, .einkommen, 20006774, "BGBl. III Nr. 38/2010", true, false, false, false⟩,
  ⟨.saudiArabien, .einkommen, 20005353, "BGBl. III Nr. 62/2007", false, false, false, false⟩,
  ⟨.schweden, .einkommen, 10003921, "BGBl. Nr. 39/1960", false, false, false, false⟩,
  ⟨.schweden, .erbschaft, 10003962, "BGBl. Nr. 212/1963", false, false, false, false⟩,
  ⟨.schweden, .sonstiges, 10003920, "BGBl. Nr. 143/1960", false, false, false, false⟩,
  ⟨.schweden, .sonstiges, 10004113, "BGBl. Nr. 298/1972", false, false, false, false⟩,
  ⟨.schweiz, .einkommen, 10004202, "BGBl. Nr. 64/1975", false, false, false, false⟩,
  ⟨.schweiz, .erbschaft, 10004201, "BGBl. Nr. 63/1975", false, false, false, false⟩,
  ⟨.schweiz, .sonstiges, 10004203, "BGBl. Nr. 65/1975", false, false, false, false⟩,
  ⟨.schweiz, .sonstiges, 20009801, "BGBl. III Nr. 6/2017", false, false, false, false⟩,
  ⟨.serbien, .einkommen, 20007116, "BGBl. III Nr. 8/2011", false, false, false, false⟩,
  ⟨.singapur, .einkommen, 20002345, "BGBl. III Nr. 248/2002", false, false, false, false⟩,
  ⟨.singapur, .einkommen, 20006776, "BGBl. III Nr. 39/2010", true, false, false, false⟩,
  ⟨.slowakei, .einkommen, 10004295, "BGBl. Nr. 34/1979", false, false, false, false⟩,
  ⟨.slowakei, .sonstiges, 10011390, "BGBl. Nr. 299/1967", false, false, false, false⟩,
  ⟨.slowakei, .zoll, 10004402, "BGBl. Nr. 410/1984", false, false, false, false⟩,
  ⟨.slowenien, .einkommen, 10005147, "BGBl. III Nr. 4/1999", false, false, false, false⟩,
  ⟨.sowjetunionUdssr, .einkommen, 10004359, "BGBl. Nr. 411/1982", false, false, false, false⟩,
  ⟨.spanien, .einkommen, 10004008, "BGBl. Nr. 395/1967", false, false, false, false⟩,
  ⟨.stVincentUndDieGrenadinen, .auskunft, 20007494, "BGBl. III Nr. 158/2011", false, false, false, false⟩,
  ⟨.suedafrika, .einkommen, 10005082, "BGBl. III Nr. 40/1997", false, false, false, false⟩,
  ⟨.suedkorea, .einkommen, 10004516, "BGBl. Nr. 486/1987", false, false, false, false⟩,
  ⟨.tadschikistan, .einkommen, 20007812, "BGBl. III Nr. 76/2012", false, false, false, false⟩,
  ⟨.thailand, .einkommen, 10004470, "BGBl. Nr. 263/1986", false, false, false, false⟩,
  ⟨.tschechien, .einkommen, 20005295, "BGBl. III Nr. 39/2007", false, false, false, false⟩,
  ⟨.tschechien, .erbschaft, 20000390, "BGBl. III Nr. 17/2000", false, false, false, false⟩,
  ⟨.tschechien, .sonstiges, 10011392, "BGBl. Nr. 299/1967", false, false, false, false⟩,
  ⟨.tunesien, .einkommen, 10004270, "BGBl. Nr. 516/1978", false, false, false, false⟩,
  ⟨.tuerkei, .einkommen, 20006481, "BGBl. III Nr. 96/2009", false, false, false, false⟩,
  ⟨.tuerkei, .sonstiges, 10011395, "BGBl. Nr. 280/1968", false, false, false, false⟩,
  ⟨.turkmenistan, .einkommen, 20009402, "BGBl. III Nr. 185/2015", false, false, false, false⟩,
  ⟨.ukraine, .einkommen, 10005170, "BGBl. III Nr. 113/1999", false, false, false, false⟩,
  ⟨.ukraine, .zoll, 20001584, "BGBl. III Nr. 194/2001", false, false, false, false⟩,
  ⟨.ungarn, .einkommen, 10004234, "BGBl. Nr. 52/1976", false, false, false, false⟩,
  ⟨.ungarn, .erbschaft, 10004233, "BGBl. Nr. 51/1976", false, false, false, false⟩,
  ⟨.ungarn, .sonstiges, 10011461, "BGBl. Nr. 58/1974", false, false, false, false⟩,
  ⟨.usa, .auskunft, 20009087, "BGBl. III Nr. 16/2015", false, false, false, false⟩,
  ⟨.usa, .einkommen, 10005110, "BGBl. III Nr. 6/1998", false, false, false, false⟩,
  ⟨.usa, .erbschaft, 10004390, "BGBl. Nr. 269/1983", false, false, false, false⟩,
  ⟨.usa, .zoll, 10004273, "BGBl. Nr. 278/1978", false, false, false, false⟩,
  ⟨.usa, .zoll, 10004521, "BGBl. Nr. 466/1987", true, false, false, false⟩,
  ⟨.usbekistan, .einkommen, 20001449, "BGBl. III Nr. 150/2001", false, false, false, false⟩,
  ⟨.venezuela, .einkommen, 20005285, "BGBl. III Nr. 33/2007", false, false, false, false⟩,
  ⟨.vereinigteArabischeEmirate, .einkommen, 20003488, "BGBl. III Nr. 88/2004", false, false, false, false⟩,
  ⟨.vereinigtesKoenigreich, .auskunft, 20006763, "BGBl. III Nr. 35/2010", false, true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .auskunft, 20008367, "BGBl. III Nr. 107/2013", false, true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .auskunft, 20009026, "BGBl. III Nr. 222/2014", false, true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .einkommen, 10004918, "BGBl. Nr. 835/1994", true, false, true, false⟩,
  ⟨.vereinigtesKoenigreich, .einkommen, 20007106, "BGBl. III Nr. 135/2010", true, false, true, false⟩,
  ⟨.vereinigtesKoenigreich, .einkommen, 20010606, "BGBl. III Nr. 32/2019", false, false, false, false⟩,
  ⟨.vereinigtesKoenigreich, .sonstiges, 20004245, "BGBl. III Nr. 134/2005", false, true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .sonstiges, 20004248, "BGBl. III Nr. 136/2005", false, true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .sonstiges, 20004251, "BGBl. III Nr. 139/2005", false, true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .sonstiges, 20004252, "BGBl. III Nr. 140/2005", false, true, false, false⟩,
  ⟨.vietnam, .einkommen, 20006631, "BGBl. III Nr. 135/2009", false, false, false, false⟩,
  ⟨.zypern, .einkommen, 10004638, "BGBl. Nr. 709/1990", false, false, false, false⟩,
  ⟨.zypern, .einkommen, 10004639, "BGBl. Nr. 709/1990", true, false, false, false⟩
]

end AustrianLawLean.Gruppen.Steuervertraege
