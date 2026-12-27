/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Reisevertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | aegypten
  | albanien
  | argentinien
  | armenien
  | aserbaidschan
  | australien
  | bahamas
  | barbados
  | belgien
  | belize
  | bolivien
  | bosnienUndHerzegowina
  | brasilien
  | bulgarien
  | chile
  | china
  | costaRica
  | daenemark
  | deutschland
  | ecuador
  | elSalvador
  | elfenbeinkueste
  | estland
  | finnland
  | frankreich
  | georgien
  | griechenland
  | guatemala
  | honduras
  | indien
  | indonesien
  | iran
  | israel
  | italien
  | jamaika
  | japan
  | jugoslawien
  | kanada
  | kasachstan
  | kolumbien
  | kosovo
  | kroatien
  | kuwait
  | lettland
  | liechtenstein
  | litauen
  | luxemburg
  | malaysia
  | malediven
  | mexiko
  | moldau
  | monaco
  | mongolei
  | montenegro
  | neuseeland
  | niederlande
  | nigeria
  | nordmazedonien
  | pakistan
  | panama
  | paraguay
  | peru
  | philippinen
  | polen
  | rumaenien
  | russland
  | sanMarino
  | schweiz
  | serbien
  | serbienUndMontenegro
  | seychellen
  | singapur
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | suedafrika
  | suedkorea
  | thailand
  | trinidadUndTobago
  | tschechien
  | tunesien
  | tuerkei
  | ukraine
  | ungarn
  | uruguay
  | usbekistan
  | venezuela
  | vereinigteArabischeEmirate
  | vereinigtesKoenigreich
  | zypern
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Reisen, Visum und Aufenthalt“. -/
inductive Art where
  | visumAllePaesse
  | visumDienstpaesse
  | rueckuebernahme
  | arbeit
  | grenzuebertritt
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Änderung, Protokoll, Durchführung, Teilkündigung oder sonst ein Nachtrag; `eingeschraenkt`: teilweise gekündigt, aufgehoben oder ausgesetzt; `ungleich`: gilt für die beiden Richtungen verschieden (Text oder Teilkündigung). -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  eingeschraenkt : Bool
  ungleich : Bool
  deriving DecidableEq, Repr

/-- Die 154 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.aegypten, .arbeit, 10000121, "BGBl. Nr. 362/1929", false, false, false⟩,
  ⟨.aegypten, .visumDienstpaesse, 20008770, "BGBl. III Nr. 19/2014", false, false, false⟩,
  ⟨.albanien, .visumDienstpaesse, 10005816, "BGBl. Nr. 434/1992", false, false, false⟩,
  ⟨.albanien, .visumDienstpaesse, 20005912, "BGBl. III Nr. 74/2008", true, false, false⟩,
  ⟨.argentinien, .visumAllePaesse, 10005265, "BGBl. Nr. 215/1960", false, false, false⟩,
  ⟨.armenien, .rueckuebernahme, 20012566, "BGBl. III Nr. 59/2024", true, false, false⟩,
  ⟨.aserbaidschan, .visumDienstpaesse, 20007111, "BGBl. III Nr. 145/2010", false, false, false⟩,
  ⟨.australien, .visumAllePaesse, 10005243, "BGBl. Nr. 146/1956", false, false, true⟩,
  ⟨.bahamas, .visumAllePaesse, 10005510, "BGBl. Nr. 23/1982", false, true, true⟩,
  ⟨.bahamas, .visumAllePaesse, 10006072, "BGBl. III Nr. 126/1998", true, true, true⟩,
  ⟨.barbados, .visumAllePaesse, 10005392, "BGBl. Nr. 248/1973", false, true, true⟩,
  ⟨.barbados, .visumAllePaesse, 10006015, "BGBl. III Nr. 215/1997", true, true, true⟩,
  ⟨.belgien, .arbeit, 10008159, "BGBl. Nr. 117/1956", false, false, false⟩,
  ⟨.belgien, .visumAllePaesse, 10005229, "BGBl. Nr. 27/1952", false, false, false⟩,
  ⟨.belize, .visumDienstpaesse, 20002214, "BGBl. III Nr. 205/2002", false, false, false⟩,
  ⟨.bolivien, .visumDienstpaesse, 10005266, "BGBl. Nr. 216/1960", true, false, false⟩,
  ⟨.bosnienUndHerzegowina, .rueckuebernahme, 20005457, "BGBl. III Nr. 100/2007", false, false, false⟩,
  ⟨.bosnienUndHerzegowina, .rueckuebernahme, 20007717, "BGBl. III Nr. 50/2012", true, false, false⟩,
  ⟨.bosnienUndHerzegowina, .visumDienstpaesse, 10005952, "BGBl. Nr. 687/1995", false, false, false⟩,
  ⟨.brasilien, .visumAllePaesse, 10005304, "BGBl. Nr. 332/1967", false, false, false⟩,
  ⟨.brasilien, .visumDienstpaesse, 10005263, "BGBl. Nr. 53/1960", false, false, false⟩,
  ⟨.bulgarien, .rueckuebernahme, 10006076, "BGBl. III Nr. 189/1998", false, false, false⟩,
  ⟨.chile, .visumAllePaesse, 10005237, "BGBl. Nr. 173/1955", false, false, false⟩,
  ⟨.china, .sonstiges, 20009024, "BGBl. III Nr. 217/2014", false, false, false⟩,
  ⟨.costaRica, .visumAllePaesse, 10005336, "BGBl. Nr. 344/1968", false, false, false⟩,
  ⟨.daenemark, .visumAllePaesse, 10005240, "BGBl. Nr. 192/1955", false, false, false⟩,
  ⟨.daenemark, .visumAllePaesse, 10005260, "BGBl. Nr. 29/1959", true, false, false⟩,
  ⟨.deutschland, .arbeit, 10008137, "BGBl. Nr. 10/1953", false, false, false⟩,
  ⟨.deutschland, .arbeit, 10008148, "BGBl. Nr. 74/1955", true, false, false⟩,
  ⟨.deutschland, .arbeit, 10008171, "BGBl. Nr. 122/1958", false, false, false⟩,
  ⟨.deutschland, .grenzuebertritt, 10005343, "BGBl. Nr. 329/1969", false, false, false⟩,
  ⟨.deutschland, .grenzuebertritt, 10005653, "BGBl. Nr. 167/1988", false, false, false⟩,
  ⟨.deutschland, .grenzuebertritt, 20003373, "BGBl. III Nr. 40/2004", false, false, false⟩,
  ⟨.deutschland, .rueckuebernahme, 10006066, "BGBl. III Nr. 19/1998", false, false, false⟩,
  ⟨.ecuador, .visumDienstpaesse, 20002798, "BGBl. III Nr. 79/2003", false, false, false⟩,
  ⟨.elSalvador, .visumAllePaesse, 10005264, "BGBl. Nr. 189/1960", false, false, false⟩,
  ⟨.elSalvador, .visumDienstpaesse, 10005276, "BGBl. Nr. 34/1964", false, false, false⟩,
  ⟨.elfenbeinkueste, .visumDienstpaesse, 10005574, "BGBl. Nr. 298/1985", false, false, false⟩,
  ⟨.estland, .rueckuebernahme, 20001586, "BGBl. III Nr. 202/2001", false, false, false⟩,
  ⟨.finnland, .visumAllePaesse, 10005241, "BGBl. Nr. 47/1956", false, false, false⟩,
  ⟨.finnland, .visumAllePaesse, 10005261, "BGBl. Nr. 31/1959", true, false, false⟩,
  ⟨.frankreich, .arbeit, 10008089, "BGBl. Nr. 259/1930", false, false, false⟩,
  ⟨.frankreich, .rueckuebernahme, 20005523, "BGBl. III Nr. 117/2007", false, false, false⟩,
  ⟨.georgien, .rueckuebernahme, 20008757, "BGBl. III Nr. 318/2013", true, false, false⟩,
  ⟨.griechenland, .grenzuebertritt, 10005453, "BGBl. Nr. 308/1978", false, false, false⟩,
  ⟨.guatemala, .visumAllePaesse, 10005441, "BGBl. Nr. 435/1977", false, false, false⟩,
  ⟨.honduras, .visumAllePaesse, 20001328, "BGBl. III Nr. 83/2001", false, false, false⟩,
  ⟨.indien, .arbeit, 20012341, "BGBl. III Nr. 127/2023", false, false, false⟩,
  ⟨.indien, .visumDienstpaesse, 20012344, "BGBl. III Nr. 126/2023", false, false, false⟩,
  ⟨.indonesien, .visumDienstpaesse, 20006041, "BGBl. III Nr. 146/2008", false, false, false⟩,
  ⟨.iran, .arbeit, 10000422, "BGBl. Nr. 45/1966", false, false, false⟩,
  ⟨.israel, .visumAllePaesse, 10005320, "BGBl. Nr. 438/1968", false, false, false⟩,
  ⟨.italien, .grenzuebertritt, 10003829, "BGBl. Nr. 253/1951", false, false, false⟩,
  ⟨.italien, .rueckuebernahme, 10006089, "BGBl. III Nr. 160/1998", false, false, false⟩,
  ⟨.jamaika, .visumAllePaesse, 10005357, "BGBl. Nr. 306/1970", false, false, true⟩,
  ⟨.japan, .visumAllePaesse, 10005255, "BGBl. Nr. 85/1958", false, false, false⟩,
  ⟨.jugoslawien, .grenzuebertritt, 10005600, "BGBl. Nr. 43/1985", false, false, false⟩,
  ⟨.kanada, .arbeit, 10009135, "BGBl. III Nr. 175/1998", false, false, false⟩,
  ⟨.kanada, .visumAllePaesse, 10005242, "BGBl. Nr. 124/1956", false, false, true⟩,
  ⟨.kasachstan, .rueckuebernahme, 20013165, "BGBl. III Nr. 47/2026", false, false, false⟩,
  ⟨.kasachstan, .visumDienstpaesse, 20013178, "BGBl. III Nr. 60/2026", false, false, false⟩,
  ⟨.kolumbien, .sonstiges, 10005415, "BGBl. Nr. 489/1975", false, false, false⟩,
  ⟨.kosovo, .rueckuebernahme, 20007175, "BGBl. III Nr. 21/2011", false, false, false⟩,
  ⟨.kroatien, .rueckuebernahme, 10006083, "BGBl. III Nr. 177/1998", false, false, false⟩,
  ⟨.kroatien, .visumAllePaesse, 10005914, "BGBl. Nr. 487/1995", false, false, false⟩,
  ⟨.kuwait, .visumDienstpaesse, 20012897, "BGBl. III Nr. 68/2025", false, false, false⟩,
  ⟨.lettland, .rueckuebernahme, 20000861, "BGBl. III Nr. 144/2000", false, false, false⟩,
  ⟨.liechtenstein, .rueckuebernahme, 20001126, "BGBl. III Nr. 1/2001", false, false, false⟩,
  ⟨.litauen, .rueckuebernahme, 20000330, "BGBl. III Nr. 12/2000", false, false, false⟩,
  ⟨.litauen, .visumAllePaesse, 10006100, "BGBl. III Nr. 36/1999", false, false, false⟩,
  ⟨.luxemburg, .grenzuebertritt, 10005410, "BGBl. Nr. 263/1975", false, false, false⟩,
  ⟨.malaysia, .visumAllePaesse, 10005536, "BGBl. Nr. 193/1983", false, false, false⟩,
  ⟨.malediven, .visumDienstpaesse, 10005757, "BGBl. Nr. 122/1991", false, false, false⟩,
  ⟨.mexiko, .visumAllePaesse, 10005259, "BGBl. Nr. 44/1959", false, false, false⟩,
  ⟨.mexiko, .visumDienstpaesse, 20000047, "BGBl. III Nr. 141/1999", false, false, false⟩,
  ⟨.moldau, .rueckuebernahme, 20006978, "BGBl. III Nr. 128/2010", true, false, false⟩,
  ⟨.monaco, .grenzuebertritt, 10005547, "BGBl. Nr. 404/1983", false, false, false⟩,
  ⟨.mongolei, .rueckuebernahme, 20013109, "BGBl. III Nr. 24/2026", false, false, false⟩,
  ⟨.mongolei, .visumDienstpaesse, 20013099, "BGBl. III Nr. 16/2026", false, false, false⟩,
  ⟨.montenegro, .rueckuebernahme, 20005571, "BGBl. III Nr. 66/2004", false, false, false⟩,
  ⟨.montenegro, .rueckuebernahme, 20007274, "BGBl. III Nr. 60/2011", true, false, false⟩,
  ⟨.montenegro, .visumDienstpaesse, 20005573, "BGBl. III Nr. 4/2006", false, false, false⟩,
  ⟨.neuseeland, .visumAllePaesse, 10005257, "BGBl. Nr. 230/1958", false, false, true⟩,
  ⟨.niederlande, .arbeit, 10008149, "BGBl. Nr. 176/1955", false, false, false⟩,
  ⟨.nigeria, .rueckuebernahme, 20007952, "BGBl. III Nr. 116/2012", false, false, false⟩,
  ⟨.nordmazedonien, .rueckuebernahme, 20005245, "BGBl. III Nr. 11/2007", false, false, false⟩,
  ⟨.nordmazedonien, .rueckuebernahme, 20007463, "BGBl. III Nr. 146/2011", true, false, false⟩,
  ⟨.nordmazedonien, .visumDienstpaesse, 20005256, "BGBl. III Nr. 20/2007", false, false, false⟩,
  ⟨.pakistan, .visumDienstpaesse, 10005697, "BGBl. Nr. 18/1990", false, false, false⟩,
  ⟨.panama, .visumAllePaesse, 10005488, "BGBl. Nr. 320/1981", false, false, false⟩,
  ⟨.paraguay, .visumAllePaesse, 10005342, "BGBl. Nr. 92/1969", false, false, false⟩,
  ⟨.peru, .visumDienstpaesse, 10005974, "BGBl. Nr. 2/1996", false, false, false⟩,
  ⟨.philippinen, .visumAllePaesse, 10005442, "BGBl. Nr. 573/1977", false, true, false⟩,
  ⟨.polen, .rueckuebernahme, 20004040, "BGBl. III Nr. 56/2005", false, false, false⟩,
  ⟨.polen, .rueckuebernahme, 20004623, "BGBl. III Nr. 39/2006", true, false, false⟩,
  ⟨.polen, .sonstiges, 10006111, "BGBl. III Nr. 122/1999", true, false, false⟩,
  ⟨.rumaenien, .arbeit, 20006476, "BGBl. III Nr. 107/2009", false, false, false⟩,
  ⟨.rumaenien, .rueckuebernahme, 20001837, "BGBl. III Nr. 27/2002", false, false, false⟩,
  ⟨.russland, .rueckuebernahme, 20007456, "BGBl. III Nr. 140/2011", true, false, false⟩,
  ⟨.russland, .sonstiges, 10005426, "BGBl. Nr. 178/1976", false, false, false⟩,
  ⟨.sanMarino, .visumAllePaesse, 10005387, "BGBl. Nr. 259/1972", false, false, false⟩,
  ⟨.schweiz, .arbeit, 10000008, "RGBl. Nr. 70/1876", false, false, false⟩,
  ⟨.schweiz, .arbeit, 10000091, "BGBl. Nr. 55/1926", false, false, false⟩,
  ⟨.schweiz, .arbeit, 10000241, "BGBl. Nr. 204/1951", false, false, false⟩,
  ⟨.schweiz, .arbeit, 10001489, "BGBl. III Nr. 180/1997", true, false, false⟩,
  ⟨.schweiz, .arbeit, 10008160, "BGBl. Nr. 141/1956", false, false, false⟩,
  ⟨.schweiz, .arbeit, 10008427, "BGBl. Nr. 620/1978", true, false, false⟩,
  ⟨.schweiz, .grenzuebertritt, 10003815, "BGBl. Nr. 116/1948", false, false, false⟩,
  ⟨.schweiz, .grenzuebertritt, 10005251, "BGBl. Nr. 159/1957", false, false, false⟩,
  ⟨.schweiz, .grenzuebertritt, 10005399, "BGBl. Nr. 164/1974", false, false, false⟩,
  ⟨.schweiz, .rueckuebernahme, 20001126, "BGBl. III Nr. 1/2001", false, false, false⟩,
  ⟨.serbien, .rueckuebernahme, 20007248, "BGBl. III Nr. 55/2011", true, false, false⟩,
  ⟨.serbienUndMontenegro, .rueckuebernahme, 20003438, "BGBl. III Nr. 66/2004", false, false, false⟩,
  ⟨.serbienUndMontenegro, .visumDienstpaesse, 20004539, "BGBl. III Nr. 4/2006", false, false, false⟩,
  ⟨.seychellen, .visumAllePaesse, 10005572, "BGBl. Nr. 355/1984", false, true, true⟩,
  ⟨.seychellen, .visumAllePaesse, 10006063, "BGBl. III Nr. 28/1998", true, true, true⟩,
  ⟨.singapur, .visumAllePaesse, 10005535, "BGBl. Nr. 155/1983", false, false, false⟩,
  ⟨.slowakei, .rueckuebernahme, 20002258, "BGBl. III Nr. 227/2002", false, false, false⟩,
  ⟨.slowakei, .visumAllePaesse, 10005750, "BGBl. Nr. 47/1990", false, false, false⟩,
  ⟨.slowenien, .grenzuebertritt, 10004046, "BGBl. Nr. 379/1968", false, false, false⟩,
  ⟨.slowenien, .grenzuebertritt, 10005596, "BGBl. Nr. 43/1985", false, false, false⟩,
  ⟨.slowenien, .grenzuebertritt, 20000923, "BGBl. III Nr. 160/2000", false, false, false⟩,
  ⟨.slowenien, .rueckuebernahme, 10005865, "BGBl. Nr. 623/1993", false, false, false⟩,
  ⟨.slowenien, .rueckuebernahme, 20008348, "BGBl. III Nr. 99/2013", true, false, false⟩,
  ⟨.sowjetunionUdssr, .sonstiges, 10005429, "BGBl. Nr. 178/1976", false, false, false⟩,
  ⟨.spanien, .grenzuebertritt, 10005451, "BGBl. Nr. 127/1978", false, false, false⟩,
  ⟨.spanien, .visumAllePaesse, 20001395, "BGBl. Nr. 223/1959", false, false, false⟩,
  ⟨.suedafrika, .visumDienstpaesse, 10006032, "BGBl. III Nr. 34/1997", false, false, false⟩,
  ⟨.suedkorea, .visumAllePaesse, 10005465, "BGBl. Nr. 212/1979", false, false, false⟩,
  ⟨.thailand, .visumDienstpaesse, 10005512, "BGBl. Nr. 246/1982", false, false, false⟩,
  ⟨.trinidadUndTobago, .visumAllePaesse, 10005430, "BGBl. Nr. 197/1976", false, true, true⟩,
  ⟨.tschechien, .arbeit, 20004103, "BGBl. III Nr. 71/2005", false, false, false⟩,
  ⟨.tschechien, .arbeit, 20004172, "BGBl. III Nr. 83/2005", false, false, false⟩,
  ⟨.tschechien, .grenzuebertritt, 20004745, "BGBl. III Nr. 85/2006", false, false, false⟩,
  ⟨.tschechien, .grenzuebertritt, 20004746, "BGBl. III Nr. 86/2006", false, false, false⟩,
  ⟨.tschechien, .rueckuebernahme, 20004384, "BGBl. III Nr. 187/2005", false, false, false⟩,
  ⟨.tunesien, .rueckuebernahme, 10005280, "BGBl. Nr. 255/1965", false, false, false⟩,
  ⟨.tunesien, .visumAllePaesse, 10005290, "BGBl. Nr. 254/1965", false, false, false⟩,
  ⟨.tuerkei, .arbeit, 10000075, "BGBl. Nr. 392/1924", false, false, false⟩,
  ⟨.tuerkei, .arbeit, 10008198, "BGBl. Nr. 164/1964", false, false, false⟩,
  ⟨.tuerkei, .visumAllePaesse, 10005234, "BGBl. Nr. 194/1955", false, false, false⟩,
  ⟨.ukraine, .rueckuebernahme, 20009075, "BGBl. III Nr. 9/2015", true, false, false⟩,
  ⟨.ukraine, .sonstiges, 10005427, "BGBl. Nr. 178/1976", false, false, false⟩,
  ⟨.ungarn, .arbeit, 10006064, "BGBl. III Nr. 27/1998", false, false, false⟩,
  ⟨.ungarn, .arbeit, 10006065, "BGBl. III Nr. 26/1998", false, false, false⟩,
  ⟨.ungarn, .grenzuebertritt, 20009405, "BGBl. III Nr. 184/2015", true, false, false⟩,
  ⟨.ungarn, .rueckuebernahme, 10005934, "BGBl. Nr. 315/1995", false, false, false⟩,
  ⟨.uruguay, .visumAllePaesse, 10005272, "BGBl. Nr. 223/1963", false, false, false⟩,
  ⟨.usbekistan, .arbeit, 20013332, "BGBl. III Nr. 152/2026", false, false, false⟩,
  ⟨.usbekistan, .visumDienstpaesse, 20013331, "BGBl. III Nr. 153/2026", false, false, false⟩,
  ⟨.venezuela, .visumDienstpaesse, 10005702, "BGBl. Nr. 110/1990", false, false, false⟩,
  ⟨.vereinigteArabischeEmirate, .visumDienstpaesse, 20006705, "BGBl. III Nr. 18/2010", false, false, false⟩,
  ⟨.vereinigtesKoenigreich, .visumAllePaesse, 10005319, "BGBl. Nr. 135/1968", false, false, false⟩,
  ⟨.zypern, .visumAllePaesse, 10005317, "BGBl. Nr. 64/1968", false, false, false⟩
]

end AustrianLawLean.Gruppen.Reisevertraege
