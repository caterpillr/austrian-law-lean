/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Grenzvertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | deutschland
  | italien
  | jugoslawien
  | liechtenstein
  | polen
  | schweiz
  | slowakei
  | slowenien
  | tschechien
  | ungarn
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Grenze, Flüsse und Umwelt“. -/
inductive Art where
  | verlauf
  | uebergang
  | gewaesser
  | umwelt
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Änderung, Ergänzung oder sonst ein Nachtrag; `eingeschraenkt`: laut RIS teilweise außer Kraft. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  eingeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Die 111 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.deutschland, .gewaesser, 10010292, "BGBl. Nr. 224/1959", false, false⟩,
  ⟨.deutschland, .sonstiges, 10000296, "BGBl. Nr. 245/1957", false, false⟩,
  ⟨.deutschland, .sonstiges, 10006242, "BGBl. Nr. 197/1958", false, false⟩,
  ⟨.deutschland, .sonstiges, 10010227, "BGBl. Nr. 109/1937", false, false⟩,
  ⟨.deutschland, .sonstiges, 10010310, "BGBl. Nr. 296/1963", false, false⟩,
  ⟨.deutschland, .uebergang, 10005363, "BGBl. Nr. 339/1970", false, false⟩,
  ⟨.deutschland, .uebergang, 10005365, "BGBl. Nr. 99/1971", false, false⟩,
  ⟨.deutschland, .uebergang, 10005366, "BGBl. Nr. 101/1971", false, false⟩,
  ⟨.deutschland, .uebergang, 10005378, "BGBl. Nr. 308/1972", false, false⟩,
  ⟨.deutschland, .uebergang, 10005379, "BGBl. Nr. 311/1972", false, false⟩,
  ⟨.deutschland, .uebergang, 10005396, "BGBl. Nr. 442/1974", false, false⟩,
  ⟨.deutschland, .uebergang, 10005397, "BGBl. Nr. 440/1974", false, false⟩,
  ⟨.deutschland, .uebergang, 10005398, "BGBl. Nr. 707/1974", false, false⟩,
  ⟨.deutschland, .uebergang, 10005407, "BGBl. Nr. 492/1975", false, false⟩,
  ⟨.deutschland, .uebergang, 10005408, "BGBl. Nr. 493/1975", false, false⟩,
  ⟨.deutschland, .uebergang, 10005419, "BGBl. Nr. 447/1976", false, false⟩,
  ⟨.deutschland, .uebergang, 10005436, "BGBl. Nr. 301/1977", false, false⟩,
  ⟨.deutschland, .uebergang, 10005456, "BGBl. Nr. 505/1978", false, false⟩,
  ⟨.deutschland, .uebergang, 10005478, "BGBl. Nr. 104/1980", false, false⟩,
  ⟨.deutschland, .uebergang, 10005479, "BGBl. Nr. 572/1980", false, false⟩,
  ⟨.deutschland, .uebergang, 10005492, "BGBl. Nr. 95/1981", false, false⟩,
  ⟨.deutschland, .uebergang, 10005494, "BGBl. Nr. 371/1981", false, false⟩,
  ⟨.deutschland, .uebergang, 10005514, "BGBl. Nr. 51/1982", false, false⟩,
  ⟨.deutschland, .uebergang, 10005541, "BGBl. Nr. 241/1983", false, false⟩,
  ⟨.deutschland, .uebergang, 10005542, "BGBl. Nr. 242/1983", false, false⟩,
  ⟨.deutschland, .uebergang, 10005562, "BGBl. Nr. 207/1984", false, false⟩,
  ⟨.deutschland, .uebergang, 10005576, "BGBl. Nr. 122/1985", false, false⟩,
  ⟨.deutschland, .uebergang, 10005609, "BGBl. Nr. 507/1986", false, false⟩,
  ⟨.deutschland, .uebergang, 10005623, "BGBl. Nr. 195/1987", false, false⟩,
  ⟨.deutschland, .uebergang, 10005624, "BGBl. Nr. 196/1987", false, false⟩,
  ⟨.deutschland, .uebergang, 10005684, "BGBl. Nr. 133/1989", false, false⟩,
  ⟨.deutschland, .uebergang, 10005712, "BGBl. Nr. 490/1990", false, false⟩,
  ⟨.deutschland, .uebergang, 10011301, "BGBl. Nr. 239/1957", false, false⟩,
  ⟨.deutschland, .uebergang, 20000482, "BGBl. Nr. 96/1985", true, false⟩,
  ⟨.deutschland, .uebergang, 20008616, "BGBl. III Nr. 277/2013", false, false⟩,
  ⟨.deutschland, .umwelt, 20006379, "BGBl. III Nr. 72/2009", false, false⟩,
  ⟨.deutschland, .verlauf, 10000568, "BGBl. Nr. 490/1975", false, false⟩,
  ⟨.deutschland, .verlauf, 10000649, "BGBl. Nr. 388/1979", false, false⟩,
  ⟨.deutschland, .verlauf, 10001275, "BGBl. Nr. 633/1993", false, false⟩,
  ⟨.deutschland, .verlauf, 20003697, "BGBl. III Nr. 126/2004", false, false⟩,
  ⟨.italien, .sonstiges, 10000086, "BGBl. Nr. 178/1926", false, false⟩,
  ⟨.italien, .sonstiges, 10000277, "BGBl. Nr. 42/1956", false, false⟩,
  ⟨.italien, .sonstiges, 10001392, "BGBl. Nr. 421/1995", false, false⟩,
  ⟨.italien, .uebergang, 10005424, "BGBl. Nr. 472/1976", false, false⟩,
  ⟨.italien, .uebergang, 10005584, "BGBl. Nr. 472/1985", false, false⟩,
  ⟨.italien, .uebergang, 10005586, "BGBl. Nr. 470/1985", false, false⟩,
  ⟨.italien, .uebergang, 10005627, "BGBl. Nr. 123/1987", false, false⟩,
  ⟨.italien, .verlauf, 20005012, "BGBl. III Nr. 150/2006", false, false⟩,
  ⟨.jugoslawien, .gewaesser, 10010276, "BGBl. Nr. 119/1956", false, false⟩,
  ⟨.jugoslawien, .verlauf, 10000591, "BGBl. Nr. 585/1976", true, false⟩,
  ⟨.jugoslawien, .verlauf, 10000712, "BGBl. Nr. 288/1981", false, false⟩,
  ⟨.liechtenstein, .gewaesser, 10010209, "BGBl. Nr. 333/1931", false, false⟩,
  ⟨.liechtenstein, .uebergang, 10005288, "BGBl. Nr. 11/1965", false, false⟩,
  ⟨.liechtenstein, .uebergang, 10005315, "BGBl. Nr. 21/1968", false, false⟩,
  ⟨.liechtenstein, .uebergang, 20005809, "BGBl. III Nr. 62/2008", false, false⟩,
  ⟨.liechtenstein, .verlauf, 10000346, "BGBl. Nr. 228/1960", false, false⟩,
  ⟨.polen, .umwelt, 10010604, "BGBl. Nr. 39/1990", false, false⟩,
  ⟨.schweiz, .gewaesser, 10010194, "BGBl. Nr. 436/1925", false, false⟩,
  ⟨.schweiz, .gewaesser, 10010273, "BGBl. Nr. 178/1955", false, false⟩,
  ⟨.schweiz, .gewaesser, 20005938, "BGBl. III Nr. 99/2008", false, false⟩,
  ⟨.schweiz, .gewaesser, 20012895, "BGBl. III Nr. 66/2025", false, false⟩,
  ⟨.schweiz, .uebergang, 10005287, "BGBl. Nr. 10/1965", false, false⟩,
  ⟨.schweiz, .uebergang, 10005288, "BGBl. Nr. 11/1965", false, false⟩,
  ⟨.schweiz, .uebergang, 10005315, "BGBl. Nr. 21/1968", false, false⟩,
  ⟨.schweiz, .uebergang, 10005367, "BGBl. Nr. 53/1971", false, false⟩,
  ⟨.schweiz, .uebergang, 10005425, "BGBl. Nr. 474/1976", false, false⟩,
  ⟨.schweiz, .uebergang, 20000849, "BGBl. III Nr. 133/2000", false, false⟩,
  ⟨.schweiz, .uebergang, 20000850, "BGBl. III Nr. 134/2000", false, false⟩,
  ⟨.schweiz, .uebergang, 20002976, "BGBl. III Nr. 102/2003", false, false⟩,
  ⟨.schweiz, .uebergang, 20005809, "BGBl. III Nr. 62/2008", false, false⟩,
  ⟨.schweiz, .verlauf, 10000507, "BGBl. Nr. 331/1972", false, false⟩,
  ⟨.schweiz, .verlauf, 10000508, "BGBl. Nr. 331/1972", false, false⟩,
  ⟨.slowakei, .gewaesser, 10010342, "BGBl. Nr. 106/1970", false, false⟩,
  ⟨.slowakei, .gewaesser, 10010405, "BGBl. Nr. 309/1978", false, false⟩,
  ⟨.slowakei, .sonstiges, 20003620, "BGBl. III Nr. 115/2004", false, false⟩,
  ⟨.slowakei, .uebergang, 20003369, "BGBl. III Nr. 36/2004", false, false⟩,
  ⟨.slowakei, .umwelt, 20003907, "BGBl. III Nr. 1/2005", false, false⟩,
  ⟨.slowakei, .verlauf, 10000064, "BGBl. Nr. 396/1922", false, false⟩,
  ⟨.slowakei, .verlauf, 10000144, "BGBl. Nr. 303/1930", false, true⟩,
  ⟨.slowakei, .verlauf, 10000572, "BGBl. Nr. 344/1975", false, false⟩,
  ⟨.slowakei, .verlauf, 20005059, "BGBl. III Nr. 134/2006", true, false⟩,
  ⟨.slowenien, .gewaesser, 10010277, "BGBl. Nr. 119/1956", false, false⟩,
  ⟨.slowenien, .sonstiges, 10005931, "BGBl. Nr. 312/1995", false, false⟩,
  ⟨.slowenien, .sonstiges, 10005932, "BGBl. Nr. 313/1995", false, false⟩,
  ⟨.slowenien, .sonstiges, 10005933, "BGBl. Nr. 314/1995", false, false⟩,
  ⟨.slowenien, .sonstiges, 10005988, "BGBl. Nr. 594/1996", false, false⟩,
  ⟨.slowenien, .uebergang, 20003371, "BGBl. III Nr. 39/2004", false, false⟩,
  ⟨.slowenien, .verlauf, 10000423, "BGBl. Nr. 229/1966", false, false⟩,
  ⟨.slowenien, .verlauf, 10000603, "BGBl. Nr. 585/1976", true, false⟩,
  ⟨.slowenien, .verlauf, 10000714, "BGBl. Nr. 288/1981", false, false⟩,
  ⟨.slowenien, .verlauf, 10001476, "BGBl. III Nr. 69/1997", false, false⟩,
  ⟨.slowenien, .verlauf, 20007563, "BGBl. III Nr. 176/2011", false, false⟩,
  ⟨.slowenien, .verlauf, 20009618, "BGBl. III Nr. 150/2016", false, false⟩,
  ⟨.slowenien, .verlauf, 20011275, "BGBl. III Nr. 138/2020", false, false⟩,
  ⟨.tschechien, .gewaesser, 10010343, "BGBl. Nr. 106/1970", false, false⟩,
  ⟨.tschechien, .umwelt, 10010587, "BGBl. Nr. 112/1989", false, false⟩,
  ⟨.tschechien, .umwelt, 20001721, "BGBl. III Nr. 266/2001", false, false⟩,
  ⟨.tschechien, .verlauf, 10000070, "BGBl. Nr. 396/1922", false, false⟩,
  ⟨.tschechien, .verlauf, 10000147, "BGBl. Nr. 303/1930", false, true⟩,
  ⟨.tschechien, .verlauf, 10000587, "BGBl. Nr. 344/1975", false, false⟩,
  ⟨.tschechien, .verlauf, 20003617, "BGBl. III Nr. 111/2004", true, false⟩,
  ⟨.tschechien, .verlauf, 20003632, "BGBl. III Nr. 112/2004", true, false⟩,
  ⟨.tschechien, .verlauf, 20004514, "BGBl. III Nr. 225/2005", false, false⟩,
  ⟨.tschechien, .verlauf, 20007989, "BGBl. III Nr. 136/2012", true, false⟩,
  ⟨.ungarn, .gewaesser, 10010293, "BGBl. Nr. 225/1959", false, false⟩,
  ⟨.ungarn, .uebergang, 10005368, "BGBl. Nr. 203/1971", false, false⟩,
  ⟨.ungarn, .umwelt, 10010476, "BGBl. Nr. 415/1985", false, false⟩,
  ⟨.ungarn, .verlauf, 10000104, "BGBl. Nr. 93/1928", false, false⟩,
  ⟨.ungarn, .verlauf, 10000405, "BGBl. Nr. 72/1965", false, false⟩,
  ⟨.ungarn, .verlauf, 10001040, "BGBl. Nr. 656/1990", true, false⟩,
  ⟨.ungarn, .verlauf, 20004784, "BGBl. III Nr. 63/2006", true, false⟩
]

end AustrianLawLean.Gruppen.Grenzvertraege
