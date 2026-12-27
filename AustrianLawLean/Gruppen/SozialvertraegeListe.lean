/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Sozialvertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | albanien
  | argentinien
  | australien
  | belgien
  | bosnienUndHerzegowina
  | brasilien
  | bulgarien
  | chile
  | daenemark
  | deutschland
  | finnland
  | frankreich
  | griechenland
  | indien
  | irland
  | island
  | israel
  | italien
  | japan
  | kanada
  | kosovo
  | kroatien
  | liechtenstein
  | luxemburg
  | moldau
  | mongolei
  | montenegro
  | niederlande
  | nordmazedonien
  | norwegen
  | philippinen
  | polen
  | portugal
  | rumaenien
  | schweden
  | schweiz
  | serbien
  | slowakei
  | slowenien
  | spanien
  | suedkorea
  | tschechien
  | tunesien
  | tuerkei
  | ungarn
  | uruguay
  | usa
  | vereinigtesKoenigreich
  | zypern
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Pension und Krankenversicherung mit anderen Ländern“. -/
inductive Art where
  | abkommen
  | durchfuehrung
  | arbeitslos
  | kosten
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Zusatzabkommen oder Änderung; `suspendiert`: das RIS führt Teile als suspendiert; `arbeitslosengeld`: Art. 2 nennt in Österreich das Arbeitslosengeld oder die Arbeitslosenversicherung für die Leistungen (nur bei Staaten außerhalb von EU, EWR und Schweiz geprüft). -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  suspendiert : Bool
  arbeitslosengeld : Bool
  deriving DecidableEq, Repr

/-- Die 113 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.albanien, .abkommen, 20010327, "BGBl. III Nr. 154/2018", false, false, false⟩,
  ⟨.albanien, .durchfuehrung, 20010328, "BGBl. III Nr. 155/2018", false, false, false⟩,
  ⟨.argentinien, .sonstiges, 10008094, "BGBl. I Nr. 33/1934", false, false, false⟩,
  ⟨.australien, .abkommen, 20009817, "BGBl. III Nr. 22/2017", false, false, false⟩,
  ⟨.australien, .durchfuehrung, 20009816, "BGBl. III Nr. 23/2017", false, false, false⟩,
  ⟨.belgien, .abkommen, 10008425, "BGBl. Nr. 612/1978", false, false, false⟩,
  ⟨.belgien, .durchfuehrung, 10008426, "BGBl. Nr. 613/1978", false, false, false⟩,
  ⟨.belgien, .kosten, 20002867, "BGBl. III Nr. 92/2003", false, false, false⟩,
  ⟨.bosnienUndHerzegowina, .abkommen, 20001627, "BGBl. III Nr. 229/2001", false, false, true⟩,
  ⟨.bosnienUndHerzegowina, .durchfuehrung, 20001628, "BGBl. III Nr. 230/2001", false, false, false⟩,
  ⟨.brasilien, .abkommen, 20013094, "BGBl. III Nr. 12/2026", false, false, false⟩,
  ⟨.brasilien, .durchfuehrung, 20013093, "BGBl. III Nr. 13/2026", false, false, false⟩,
  ⟨.bulgarien, .abkommen, 20004676, "BGBl. III Nr. 61/2006", false, false, false⟩,
  ⟨.bulgarien, .durchfuehrung, 20004677, "BGBl. III Nr. 62/2006", false, false, false⟩,
  ⟨.chile, .abkommen, 20000271, "BGBl. III Nr. 200/1999", false, false, false⟩,
  ⟨.chile, .durchfuehrung, 20000111, "BGBl. III Nr. 224/1999", false, false, false⟩,
  ⟨.daenemark, .abkommen, 10008662, "BGBl. Nr. 76/1988", false, false, false⟩,
  ⟨.daenemark, .durchfuehrung, 10008661, "BGBl. Nr. 77/1988", false, false, false⟩,
  ⟨.daenemark, .kosten, 10008956, "BGBl. Nr. 171/1995", false, false, false⟩,
  ⟨.deutschland, .abkommen, 10009130, "BGBl. III Nr. 138/1998", false, false, false⟩,
  ⟨.deutschland, .arbeitslos, 10008449, "BGBl. Nr. 392/1979", false, false, false⟩,
  ⟨.deutschland, .arbeitslos, 10008450, "BGBl. Nr. 393/1979", false, false, false⟩,
  ⟨.deutschland, .kosten, 20000571, "BGBl. III Nr. 58/2000", false, false, false⟩,
  ⟨.deutschland, .sonstiges, 10008233, "BGBl. Nr. 258/1969", false, false, false⟩,
  ⟨.deutschland, .sonstiges, 10008234, "BGBl. Nr. 259/1969", false, false, false⟩,
  ⟨.finnland, .abkommen, 10008625, "BGBl. Nr. 349/1987", false, false, false⟩,
  ⟨.finnland, .abkommen, 10008893, "BGBl. Nr. 15/1994", true, false, false⟩,
  ⟨.finnland, .durchfuehrung, 10008626, "BGBl. Nr. 350/1987", false, false, false⟩,
  ⟨.finnland, .kosten, 10008918, "BGBl. Nr. 898/1994", false, false, false⟩,
  ⟨.frankreich, .abkommen, 10008266, "BGBl. Nr. 383/1972", false, false, false⟩,
  ⟨.frankreich, .durchfuehrung, 10008267, "BGBl. Nr. 384/1972", false, false, false⟩,
  ⟨.griechenland, .abkommen, 10008496, "BGBl. Nr. 420/1981", false, false, false⟩,
  ⟨.griechenland, .durchfuehrung, 10008497, "BGBl. Nr. 421/1981", false, false, false⟩,
  ⟨.indien, .abkommen, 20009155, "BGBl. III Nr. 60/2015", false, false, false⟩,
  ⟨.indien, .durchfuehrung, 20009156, "BGBl. III Nr. 61/2015", false, false, false⟩,
  ⟨.irland, .abkommen, 10008686, "BGBl. Nr. 486/1989", false, false, false⟩,
  ⟨.irland, .durchfuehrung, 10008687, "BGBl. Nr. 487/1989", false, false, false⟩,
  ⟨.irland, .kosten, 20000730, "BGBl. III Nr. 99/2000", false, false, false⟩,
  ⟨.island, .abkommen, 10009003, "BGBl. Nr. 62/1996", false, false, false⟩,
  ⟨.island, .kosten, 10008968, "BGBl. Nr. 551/1995", false, false, false⟩,
  ⟨.israel, .abkommen, 10008339, "BGBl. Nr. 6/1975", true, false, true⟩,
  ⟨.israel, .durchfuehrung, 10008340, "BGBl. Nr. 7/1975", false, false, false⟩,
  ⟨.italien, .abkommen, 10008533, "BGBl. Nr. 307/1983", false, false, false⟩,
  ⟨.italien, .durchfuehrung, 10008534, "BGBl. Nr. 308/1983", false, false, false⟩,
  ⟨.japan, .abkommen, 20012964, "BGBl. III Nr. 134/2025", false, false, false⟩,
  ⟨.japan, .durchfuehrung, 20012997, "BGBl. III Nr. 166/2025", false, false, false⟩,
  ⟨.kanada, .abkommen, 20012208, "BGBl. III Nr. 47/2023", false, false, false⟩,
  ⟨.kanada, .abkommen, 20012504, "BGBl. III Nr. 199/2023", false, false, false⟩,
  ⟨.kanada, .durchfuehrung, 20012209, "BGBl. III Nr. 48/2023", false, false, false⟩,
  ⟨.kanada, .durchfuehrung, 20012430, "BGBl. III Nr. 198/2023", false, false, false⟩,
  ⟨.kosovo, .abkommen, 20007149, "BGBl. III Nr. 100/2002", false, true, false⟩,
  ⟨.kroatien, .abkommen, 10009133, "BGBl. III Nr. 162/1998", false, false, false⟩,
  ⟨.kroatien, .durchfuehrung, 10009134, "BGBl. III Nr. 163/1998", false, false, false⟩,
  ⟨.liechtenstein, .abkommen, 20008890, "BGBl. III Nr. 124/2014", false, false, false⟩,
  ⟨.liechtenstein, .kosten, 10009002, "BGBl. Nr. 61/1996", false, false, false⟩,
  ⟨.luxemburg, .abkommen, 20000053, "BGBl. III Nr. 156/1999", false, false, false⟩,
  ⟨.luxemburg, .kosten, 10008969, "BGBl. Nr. 552/1995", false, false, false⟩,
  ⟨.moldau, .abkommen, 20008174, "BGBl. III Nr. 174/2012", false, false, false⟩,
  ⟨.moldau, .durchfuehrung, 20008216, "BGBl. III Nr. 191/2012", false, false, false⟩,
  ⟨.mongolei, .abkommen, 20013185, "BGBl. III Nr. 66/2026", false, false, false⟩,
  ⟨.mongolei, .durchfuehrung, 20013184, "BGBl. III Nr. 67/2026", false, false, false⟩,
  ⟨.montenegro, .abkommen, 20007233, "BGBl. III Nr. 51/2011", false, false, true⟩,
  ⟨.montenegro, .durchfuehrung, 20007232, "BGBl. III Nr. 52/2011", false, false, false⟩,
  ⟨.niederlande, .abkommen, 20000509, "BGBl. III Nr. 47/2000", false, false, false⟩,
  ⟨.niederlande, .kosten, 10008916, "BGBl. Nr. 896/1994", false, false, false⟩,
  ⟨.nordmazedonien, .abkommen, 10009108, "BGBl. III Nr. 46/1998", true, false, true⟩,
  ⟨.nordmazedonien, .durchfuehrung, 10009131, "BGBl. III Nr. 142/1998", false, false, false⟩,
  ⟨.nordmazedonien, .kosten, 20006157, "BGBl. III Nr. 174/2008", false, false, false⟩,
  ⟨.norwegen, .abkommen, 10009113, "BGBl. III Nr. 202/1998", false, false, false⟩,
  ⟨.norwegen, .kosten, 10009062, "BGBl. III Nr. 10/1997", false, false, false⟩,
  ⟨.philippinen, .abkommen, 10008518, "BGBl. Nr. 116/1982", true, false, false⟩,
  ⟨.philippinen, .durchfuehrung, 10008519, "BGBl. Nr. 117/1982", false, false, false⟩,
  ⟨.polen, .abkommen, 20001082, "BGBl. III Nr. 212/2000", false, false, false⟩,
  ⟨.polen, .durchfuehrung, 20001083, "BGBl. III Nr. 213/2000", false, false, false⟩,
  ⟨.portugal, .abkommen, 20001015, "BGBl. III Nr. 205/2000", false, false, false⟩,
  ⟨.portugal, .kosten, 20000273, "BGBl. III Nr. 210/1999", false, false, false⟩,
  ⟨.rumaenien, .abkommen, 20005147, "BGBl. III Nr. 174/2006", false, false, false⟩,
  ⟨.rumaenien, .durchfuehrung, 20005148, "BGBl. III Nr. 175/2006", false, false, false⟩,
  ⟨.schweden, .abkommen, 10009069, "BGBl. III Nr. 72/1997", false, false, false⟩,
  ⟨.schweden, .kosten, 10008917, "BGBl. Nr. 897/1994", false, false, false⟩,
  ⟨.schweiz, .abkommen, 10008231, "BGBl. Nr. 4/1969", false, false, false⟩,
  ⟨.schweiz, .arbeitslos, 10008451, "BGBl. Nr. 515/1979", false, false, false⟩,
  ⟨.schweiz, .arbeitslos, 10008452, "BGBl. Nr. 516/1979", false, false, false⟩,
  ⟨.schweiz, .durchfuehrung, 10008232, "BGBl. Nr. 5/1969", false, false, false⟩,
  ⟨.serbien, .abkommen, 20008057, "BGBl. III Nr. 155/2012", false, false, true⟩,
  ⟨.serbien, .durchfuehrung, 20008055, "BGBl. III Nr. 156/2012", false, false, false⟩,
  ⟨.slowakei, .abkommen, 20002778, "BGBl. III Nr. 60/2003", false, false, false⟩,
  ⟨.slowakei, .durchfuehrung, 20002779, "BGBl. III Nr. 61/2003", false, false, false⟩,
  ⟨.slowenien, .abkommen, 10009085, "BGBl. III Nr. 103/1998", false, false, false⟩,
  ⟨.slowenien, .durchfuehrung, 10009086, "BGBl. III Nr. 104/1998", false, false, false⟩,
  ⟨.spanien, .abkommen, 10008531, "BGBl. Nr. 305/1983", false, false, false⟩,
  ⟨.spanien, .durchfuehrung, 10008532, "BGBl. Nr. 306/1983", false, false, false⟩,
  ⟨.suedkorea, .abkommen, 20006903, "BGBl. III Nr. 83/2010", false, false, false⟩,
  ⟨.suedkorea, .durchfuehrung, 20006924, "BGBl. III Nr. 96/2010", false, false, false⟩,
  ⟨.tschechien, .abkommen, 20001336, "BGBl. III Nr. 95/2001", false, false, false⟩,
  ⟨.tschechien, .durchfuehrung, 20001440, "BGBl. III Nr. 144/2001", false, false, false⟩,
  ⟨.tunesien, .abkommen, 20000999, "BGBl. III Nr. 197/2000", false, false, false⟩,
  ⟨.tunesien, .durchfuehrung, 20001001, "BGBl. III Nr. 198/2000", false, false, false⟩,
  ⟨.tuerkei, .abkommen, 20001089, "BGBl. III Nr. 219/2000", false, false, false⟩,
  ⟨.tuerkei, .durchfuehrung, 20001090, "BGBl. III Nr. 220/2000", false, false, false⟩,
  ⟨.ungarn, .abkommen, 20001009, "BGBl. III Nr. 199/2000", false, false, false⟩,
  ⟨.ungarn, .durchfuehrung, 20001012, "BGBl. III Nr. 200/2000", false, false, false⟩,
  ⟨.uruguay, .abkommen, 20007481, "BGBl. III Nr. 154/2011", false, false, false⟩,
  ⟨.uruguay, .durchfuehrung, 20007480, "BGBl. III Nr. 155/2011", false, false, false⟩,
  ⟨.usa, .abkommen, 10008772, "BGBl. Nr. 511/1991", false, false, false⟩,
  ⟨.usa, .abkommen, 10009000, "BGBl. Nr. 779/1996", true, false, false⟩,
  ⟨.usa, .durchfuehrung, 10008773, "BGBl. Nr. 512/1991", false, false, false⟩,
  ⟨.vereinigtesKoenigreich, .abkommen, 10008494, "BGBl. Nr. 117/1981", false, false, true⟩,
  ⟨.vereinigtesKoenigreich, .abkommen, 10008842, "BGBl. Nr. 50/1993", true, false, false⟩,
  ⟨.vereinigtesKoenigreich, .durchfuehrung, 10008495, "BGBl. Nr. 118/1981", false, false, false⟩,
  ⟨.vereinigtesKoenigreich, .kosten, 10008953, "BGBl. Nr. 67/1995", false, false, false⟩,
  ⟨.zypern, .abkommen, 10008823, "BGBl. Nr. 670/1992", false, false, false⟩,
  ⟨.zypern, .durchfuehrung, 10008824, "BGBl. Nr. 671/1992", false, false, false⟩
]

end AustrianLawLean.Gruppen.Sozialvertraege
