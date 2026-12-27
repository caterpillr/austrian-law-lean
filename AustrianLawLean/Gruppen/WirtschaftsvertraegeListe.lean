/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Wirtschaftsvertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | aegypten
  | albanien
  | algerien
  | argentinien
  | armenien
  | aserbaidschan
  | aethiopien
  | bangladesch
  | belarus
  | belize
  | bhutan
  | bolivien
  | bosnienUndHerzegowina
  | brasilien
  | bulgarien
  | bundesrepublikJugoslawien
  | burkinaFaso
  | burundi
  | chile
  | china
  | deutschland
  | finnland
  | frankreich
  | georgien
  | griechenland
  | guatemala
  | indien
  | indonesien
  | iran
  | island
  | italien
  | japan
  | jemen
  | jordanien
  | jugoslawien
  | kapVerde
  | kasachstan
  | kenia
  | kirgisistan
  | kongoFrueherZaire
  | kosovo
  | kroatien
  | kuba
  | kuwait
  | libanon
  | libyen
  | liechtenstein
  | litauen
  | macau
  | malaysia
  | marokko
  | mexiko
  | moldau
  | mongolei
  | montenegro
  | mosambik
  | namibia
  | nicaragua
  | niederlande
  | nigeria
  | nordmazedonien
  | norwegen
  | oman
  | pakistan
  | paraguay
  | philippinen
  | polen
  | portugal
  | ruanda
  | rumaenien
  | russland
  | sambia
  | saudiArabien
  | schweden
  | schweiz
  | senegal
  | serbien
  | singapur
  | slowakei
  | sowjetunionUdssr
  | spanien
  | suedkorea
  | syrien
  | tadschikistan
  | tansania
  | thailand
  | tschechien
  | tunesien
  | tuerkei
  | uganda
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

/-- Die Spalten der Seite „Investitionen, Handel und Wirtschaft“. -/
inductive Art where
  | investitionsschutz
  | handel
  | rechtsschutz
  | entwicklung
  | kredit
  | pruefung
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Zusatz, Änderung, Durchführung oder sonst ein Nachtrag; `eingeschraenkt`: gekündigt mit künftigem Ende. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  eingeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Die 270 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.aegypten, .handel, 10007001, "BGBl. Nr. 202/1989", false, false⟩,
  ⟨.aegypten, .handel, 20001207, "BGBl. III Nr. 43/2001", false, false⟩,
  ⟨.aegypten, .investitionsschutz, 20001941, "BGBl. III Nr. 73/2002", false, false⟩,
  ⟨.aegypten, .kredit, 20006767, "BGBl. III Nr. 36/2010", true, false⟩,
  ⟨.aegypten, .sonstiges, 10006791, "BGBl. Nr. 147/1985", false, false⟩,
  ⟨.albanien, .entwicklung, 20006257, "BGBl. III Nr. 26/2009", false, false⟩,
  ⟨.albanien, .handel, 10007800, "BGBl. Nr. 150/1996", false, false⟩,
  ⟨.albanien, .investitionsschutz, 10007632, "BGBl. Nr. 372/1995", false, false⟩,
  ⟨.algerien, .investitionsschutz, 20004540, "BGBl. III Nr. 5/2006", false, false⟩,
  ⟨.argentinien, .handel, 10006652, "BGBl. Nr. 131/1980", false, false⟩,
  ⟨.argentinien, .investitionsschutz, 10007576, "BGBl. Nr. 893/1994", false, false⟩,
  ⟨.armenien, .entwicklung, 20008347, "BGBl. III Nr. 98/2013", false, false⟩,
  ⟨.armenien, .handel, 10007856, "BGBl. Nr. 693/1996", false, false⟩,
  ⟨.armenien, .investitionsschutz, 20002579, "BGBl. III Nr. 12/2003", false, false⟩,
  ⟨.aserbaidschan, .investitionsschutz, 20001330, "BGBl. III Nr. 85/2001", false, false⟩,
  ⟨.aethiopien, .entwicklung, 10010024, "BGBl. Nr. 595/1996", false, false⟩,
  ⟨.aethiopien, .investitionsschutz, 20004403, "BGBl. III Nr. 206/2005", false, false⟩,
  ⟨.bangladesch, .handel, 20002402, "BGBl. III Nr. 253/2002", false, false⟩,
  ⟨.bangladesch, .investitionsschutz, 20001649, "BGBl. III Nr. 256/2001", false, false⟩,
  ⟨.belarus, .handel, 10007855, "BGBl. Nr. 692/1996", false, false⟩,
  ⟨.belarus, .investitionsschutz, 20001944, "BGBl. III Nr. 74/2002", false, false⟩,
  ⟨.belize, .investitionsschutz, 20001772, "BGBl. III Nr. 2/2002", false, false⟩,
  ⟨.bhutan, .entwicklung, 10009764, "BGBl. Nr. 121/1991", false, false⟩,
  ⟨.bolivien, .entwicklung, 10000596, "BGBl. Nr. 2/1976", false, false⟩,
  ⟨.bolivien, .entwicklung, 10000597, "BGBl. Nr. 2/1976", true, false⟩,
  ⟨.bosnienUndHerzegowina, .entwicklung, 20006919, "BGBl. III Nr. 95/2010", false, false⟩,
  ⟨.bosnienUndHerzegowina, .investitionsschutz, 20002260, "BGBl. III Nr. 229/2002", false, false⟩,
  ⟨.bosnienUndHerzegowina, .kredit, 20005266, "BGBl. III Nr. 27/2007", false, false⟩,
  ⟨.brasilien, .handel, 10006810, "BGBl. Nr. 474/1986", false, false⟩,
  ⟨.brasilien, .handel, 10006858, "BGBl. Nr. 561/1987", false, false⟩,
  ⟨.brasilien, .rechtsschutz, 10002081, "BGBl. Nr. 82/1966", false, false⟩,
  ⟨.bulgarien, .handel, 10006123, "BGBl. Nr. 227/1922", false, false⟩,
  ⟨.bulgarien, .handel, 10006313, "BGBl. Nr. 490/1974", false, false⟩,
  ⟨.bulgarien, .handel, 10006314, "BGBl. Nr. 523/1974", false, false⟩,
  ⟨.bulgarien, .kredit, 10004095, "BGBl. Nr. 442/1971", false, false⟩,
  ⟨.bulgarien, .pruefung, 10010319, "BGBl. Nr. 269/1965", false, false⟩,
  ⟨.bulgarien, .sonstiges, 10006294, "BGBl. Nr. 113/1972", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .handel, 20001980, "BGBl. III Nr. 93/2002", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .investitionsschutz, 20002121, "BGBl. III Nr. 151/2002", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .pruefung, 10010295, "BGBl. Nr. 265/1960", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .rechtsschutz, 10001945, "BGBl. Nr. 199/1955", false, false⟩,
  ⟨.burkinaFaso, .handel, 10009869, "BGBl. Nr. 182/1993", false, false⟩,
  ⟨.burundi, .entwicklung, 10000779, "BGBl. Nr. 325/1984", false, false⟩,
  ⟨.chile, .investitionsschutz, 20000924, "BGBl. III Nr. 161/2000", false, false⟩,
  ⟨.china, .handel, 10006139, "BGBl. Nr. 169/1926", false, false⟩,
  ⟨.china, .handel, 10006305, "BGBl. Nr. 232/1973", false, false⟩,
  ⟨.china, .handel, 10007223, "BGBl. Nr. 191/1992", false, false⟩,
  ⟨.china, .handel, 10007501, "BGBl. Nr. 38/1994", false, false⟩,
  ⟨.china, .handel, 20012397, "BGBl. III Nr. 179/2023", false, false⟩,
  ⟨.china, .investitionsschutz, 10006811, "BGBl. Nr. 537/1986", false, false⟩,
  ⟨.china, .investitionsschutz, 10007878, "BGBl. III Nr. 198/1997", false, false⟩,
  ⟨.china, .kredit, 20011258, "BGBl. III Nr. 123/2020", false, false⟩,
  ⟨.china, .pruefung, 20004624, "BGBl. III Nr. 40/2006", false, false⟩,
  ⟨.china, .rechtsschutz, 10002395, "BGBl. Nr. 342/1977", false, false⟩,
  ⟨.china, .sonstiges, 20001622, "BGBl. III Nr. 228/2001", false, false⟩,
  ⟨.deutschland, .handel, 10006121, "BGBl. Nr. 135/1921", false, false⟩,
  ⟨.deutschland, .handel, 10006132, "BGBl. Nr. 122/1925", true, false⟩,
  ⟨.deutschland, .handel, 10006137, "BGBl. Nr. 180/1926", true, false⟩,
  ⟨.deutschland, .handel, 10006176, "BGBl. Nr. 314/1937", false, false⟩,
  ⟨.deutschland, .pruefung, 10010341, "BGBl. Nr. 340/1970", false, false⟩,
  ⟨.deutschland, .pruefung, 10011389, "BGBl. Nr. 289/1967", false, false⟩,
  ⟨.deutschland, .rechtsschutz, 10001783, "BGBl. Nr. 291/1930", false, false⟩,
  ⟨.deutschland, .sonstiges, 20011801, "BGBl. III Nr. 198/2021", false, false⟩,
  ⟨.finnland, .handel, 10006144, "BGBl. Nr. 42/1928", false, false⟩,
  ⟨.frankreich, .handel, 10006167, "BGBl. I Nr. 168/1934", false, false⟩,
  ⟨.frankreich, .kredit, 10003779, "BGBl. Nr. 301/1933", false, false⟩,
  ⟨.frankreich, .rechtsschutz, 10002061, "BGBl. Nr. 285/1964", false, false⟩,
  ⟨.frankreich, .rechtsschutz, 10002367, "BGBl. Nr. 196/1976", false, false⟩,
  ⟨.frankreich, .rechtsschutz, 10002368, "BGBl. Nr. 240/1976", true, false⟩,
  ⟨.georgien, .entwicklung, 20008622, "BGBl. III Nr. 286/2013", false, false⟩,
  ⟨.georgien, .handel, 10007902, "BGBl. III Nr. 166/1997", false, false⟩,
  ⟨.georgien, .investitionsschutz, 20003375, "BGBl. III Nr. 45/2004", false, false⟩,
  ⟨.griechenland, .handel, 10006114, "RGBl. Nr. 169/1856", false, false⟩,
  ⟨.griechenland, .handel, 10006135, "BGBl. Nr. 376/1925", false, false⟩,
  ⟨.griechenland, .handel, 20004765, "BGBl. Nr. 334/1935", false, false⟩,
  ⟨.griechenland, .rechtsschutz, 10002233, "BGBl. Nr. 378/1972", false, false⟩,
  ⟨.griechenland, .rechtsschutz, 10002234, "BGBl. Nr. 379/1972", true, false⟩,
  ⟨.griechenland, .sonstiges, 10011218, "BGBl. II Nr. 58/1934", false, false⟩,
  ⟨.guatemala, .investitionsschutz, 20008083, "BGBl. III Nr. 168/2012", false, false⟩,
  ⟨.indien, .handel, 10007199, "BGBl. Nr. 553/1992", true, false⟩,
  ⟨.indien, .handel, 10007222, "BGBl. Nr. 190/1992", false, false⟩,
  ⟨.indien, .handel, 10007500, "BGBl. Nr. 37/1994", false, false⟩,
  ⟨.indien, .handel, 20000281, "BGBl. III Nr. 211/1999", false, false⟩,
  ⟨.indien, .kredit, 10004197, "BGBl. Nr. 457/1975", false, false⟩,
  ⟨.indonesien, .entwicklung, 10000723, "BGBl. Nr. 220/1981", false, false⟩,
  ⟨.indonesien, .kredit, 10004199, "BGBl. Nr. 609/1975", false, false⟩,
  ⟨.iran, .investitionsschutz, 20003519, "BGBl. III Nr. 96/2004", false, false⟩,
  ⟨.island, .handel, 10006149, "BGBl. Nr. 106/1929", false, false⟩,
  ⟨.italien, .handel, 10006235, "BGBl. Nr. 125/1957", false, false⟩,
  ⟨.italien, .handel, 20004702, "BGBl. Nr. 371/1923", false, false⟩,
  ⟨.italien, .kredit, 10003873, "BGBl. Nr. 129/1956", false, false⟩,
  ⟨.italien, .pruefung, 10010281, "BGBl. Nr. 43/1957", false, false⟩,
  ⟨.italien, .rechtsschutz, 10001927, "BGBl. Nr. 235/1954", false, false⟩,
  ⟨.italien, .rechtsschutz, 10002232, "BGBl. Nr. 348/1972", true, false⟩,
  ⟨.italien, .sonstiges, 10006628, "BGBl. Nr. 290/1979", false, false⟩,
  ⟨.italien, .sonstiges, 10011219, "BGBl. II Nr. 122/1934", false, false⟩,
  ⟨.japan, .handel, 10006158, "BGBl. Nr. 46/1932", false, false⟩,
  ⟨.jemen, .investitionsschutz, 20003376, "BGBl. III Nr. 44/2004", false, false⟩,
  ⟨.jordanien, .handel, 10006533, "BGBl. Nr. 125/1977", false, false⟩,
  ⟨.jordanien, .investitionsschutz, 20001713, "BGBl. III Nr. 261/2001", false, false⟩,
  ⟨.jugoslawien, .handel, 10006169, "BGBl. Nr. 42/1935", false, false⟩,
  ⟨.jugoslawien, .kredit, 10003773, "BGBl. Nr. 114/1932", false, false⟩,
  ⟨.jugoslawien, .pruefung, 10010299, "BGBl. Nr. 265/1960", false, false⟩,
  ⟨.jugoslawien, .rechtsschutz, 10001940, "BGBl. Nr. 199/1955", false, false⟩,
  ⟨.kapVerde, .entwicklung, 10000742, "BGBl. Nr. 602/1982", false, false⟩,
  ⟨.kapVerde, .entwicklung, 10000895, "BGBl. Nr. 131/1987", false, false⟩,
  ⟨.kasachstan, .handel, 20007173, "BGBl. III Nr. 17/2011", false, false⟩,
  ⟨.kasachstan, .investitionsschutz, 20008056, "BGBl. III Nr. 157/2012", false, false⟩,
  ⟨.kenia, .entwicklung, 10000630, "BGBl. Nr. 158/1978", false, false⟩,
  ⟨.kenia, .kredit, 20012365, "BGBl. III Nr. 149/2023", false, false⟩,
  ⟨.kirgisistan, .investitionsschutz, 20009952, "BGBl. III Nr. 120/2017", false, false⟩,
  ⟨.kongoFrueherZaire, .handel, 10006789, "BGBl. Nr. 143/1985", false, false⟩,
  ⟨.kosovo, .entwicklung, 20006594, "BGBl. III Nr. 123/2009", false, false⟩,
  ⟨.kosovo, .investitionsschutz, 20007667, "BGBl. III Nr. 17/2012", false, false⟩,
  ⟨.kosovo, .kredit, 20009864, "BGBl. III Nr. 67/2017", false, false⟩,
  ⟨.kosovo, .pruefung, 20007144, "BGBl. Nr. 265/1960", false, false⟩,
  ⟨.kosovo, .rechtsschutz, 20007130, "BGBl. Nr. 199/1955", false, false⟩,
  ⟨.kroatien, .handel, 10007304, "BGBl. Nr. 51/1993", false, false⟩,
  ⟨.kroatien, .pruefung, 10010297, "BGBl. Nr. 265/1960", false, false⟩,
  ⟨.kroatien, .sonstiges, 10006075, "BGBl. III Nr. 146/1998", false, false⟩,
  ⟨.kuba, .handel, 10006627, "BGBl. Nr. 154/1979", false, false⟩,
  ⟨.kuba, .investitionsschutz, 20001630, "BGBl. III Nr. 232/2001", false, false⟩,
  ⟨.kuwait, .investitionsschutz, 10008013, "BGBl. III Nr. 154/1998", false, false⟩,
  ⟨.libanon, .investitionsschutz, 20002218, "BGBl. III Nr. 201/2002", false, false⟩,
  ⟨.libyen, .handel, 10006469, "BGBl. Nr. 376/1976", false, false⟩,
  ⟨.libyen, .investitionsschutz, 20003041, "BGBl. III Nr. 127/2003", false, false⟩,
  ⟨.liechtenstein, .handel, 10006122, "BGBl. Nr. 136/1921", false, false⟩,
  ⟨.liechtenstein, .pruefung, 20006977, "BGBl. III Nr. 126/2010", false, false⟩,
  ⟨.litauen, .handel, 10007816, "BGBl. Nr. 342/1996", false, false⟩,
  ⟨.macau, .handel, 10007141, "BGBl. Nr. 16/1991", false, false⟩,
  ⟨.malaysia, .entwicklung, 10000598, "BGBl. Nr. 481/1976", false, false⟩,
  ⟨.malaysia, .investitionsschutz, 10006812, "BGBl. Nr. 601/1986", false, false⟩,
  ⟨.malaysia, .kredit, 10004232, "BGBl. Nr. 581/1976", false, false⟩,
  ⟨.marokko, .investitionsschutz, 10007725, "BGBl. Nr. 295/1995", false, false⟩,
  ⟨.mexiko, .investitionsschutz, 20001205, "BGBl. III Nr. 41/2001", false, false⟩,
  ⟨.moldau, .entwicklung, 20006287, "BGBl. III Nr. 29/2009", false, false⟩,
  ⟨.moldau, .handel, 10007751, "BGBl. Nr. 769/1995", false, false⟩,
  ⟨.moldau, .investitionsschutz, 20002052, "BGBl. III Nr. 142/2002", false, false⟩,
  ⟨.mongolei, .handel, 10007736, "BGBl. Nr. 566/1995", false, false⟩,
  ⟨.mongolei, .investitionsschutz, 20001940, "BGBl. III Nr. 66/2002", false, false⟩,
  ⟨.mongolei, .kredit, 20009758, "BGBl. III Nr. 226/2016", false, false⟩,
  ⟨.mongolei, .kredit, 20011099, "BGBl. III Nr. 33/2020", false, false⟩,
  ⟨.mongolei, .kredit, 20013289, "BGBl. III Nr. 102/2026", false, false⟩,
  ⟨.montenegro, .handel, 20005568, "BGBl. III Nr. 93/2002", false, false⟩,
  ⟨.montenegro, .investitionsschutz, 20005570, "BGBl. III Nr. 151/2002", false, false⟩,
  ⟨.montenegro, .pruefung, 20005551, "BGBl. Nr. 265/1960", false, false⟩,
  ⟨.montenegro, .rechtsschutz, 20005546, "BGBl. Nr. 199/1955", false, false⟩,
  ⟨.mosambik, .entwicklung, 10000864, "BGBl. Nr. 216/1986", false, false⟩,
  ⟨.namibia, .investitionsschutz, 20005945, "BGBl. III Nr. 108/2008", false, false⟩,
  ⟨.nicaragua, .entwicklung, 10000863, "BGBl. Nr. 127/1986", false, false⟩,
  ⟨.niederlande, .handel, 10006153, "BGBl. Nr. 299/1930", false, false⟩,
  ⟨.niederlande, .handel, 20004771, "BGBl. Nr. 299/1985", false, false⟩,
  ⟨.nigeria, .handel, 10006716, "BGBl. Nr. 171/1982", false, false⟩,
  ⟨.nordmazedonien, .entwicklung, 20006709, "BGBl. III Nr. 16/2010", false, false⟩,
  ⟨.nordmazedonien, .handel, 10010079, "BGBl. III Nr. 95/1998", false, false⟩,
  ⟨.nordmazedonien, .investitionsschutz, 20001983, "BGBl. III Nr. 65/2002", false, false⟩,
  ⟨.norwegen, .handel, 10006133, "BGBl. Nr. 51/1925", false, false⟩,
  ⟨.norwegen, .handel, 20004000, "BGBl. Nr. 293/1926", true, false⟩,
  ⟨.norwegen, .rechtsschutz, 10001960, "BGBl. Nr. 39/1957", false, false⟩,
  ⟨.oman, .investitionsschutz, 20001631, "BGBl. III Nr. 241/2001", false, true⟩,
  ⟨.pakistan, .handel, 10006589, "BGBl. Nr. 365/1978", false, false⟩,
  ⟨.pakistan, .kredit, 10004231, "BGBl. Nr. 445/1976", false, false⟩,
  ⟨.paraguay, .investitionsschutz, 20000115, "BGBl. III Nr. 227/1999", true, false⟩,
  ⟨.paraguay, .investitionsschutz, 20000138, "BGBl. III Nr. 226/1999", false, false⟩,
  ⟨.philippinen, .investitionsschutz, 20003042, "BGBl. III Nr. 128/2003", false, false⟩,
  ⟨.polen, .handel, 10006126, "BGBl. Nr. 32/1923", false, false⟩,
  ⟨.polen, .handel, 10006671, "BGBl. Nr. 204/1981", false, false⟩,
  ⟨.polen, .handel, 10010017, "BGBl. Nr. 475/1996", false, false⟩,
  ⟨.polen, .sonstiges, 10006471, "BGBl. Nr. 532/1976", false, false⟩,
  ⟨.portugal, .entwicklung, 10000811, "BGBl. Nr. 250/1985", false, false⟩,
  ⟨.ruanda, .entwicklung, 10000778, "BGBl. Nr. 420/1984", false, false⟩,
  ⟨.rumaenien, .handel, 10006128, "BGBl. Nr. 80/1924", false, false⟩,
  ⟨.rumaenien, .handel, 10007479, "BGBl. Nr. 618/1994", false, false⟩,
  ⟨.rumaenien, .pruefung, 10010318, "BGBl. Nr. 34/1965", false, false⟩,
  ⟨.rumaenien, .sonstiges, 10006403, "BGBl. Nr. 282/1975", false, false⟩,
  ⟨.russland, .handel, 10007738, "BGBl. Nr. 567/1995", false, false⟩,
  ⟨.russland, .investitionsschutz, 10007149, "BGBl. Nr. 387/1991", false, false⟩,
  ⟨.russland, .rechtsschutz, 10002628, "BGBl. Nr. 424/1983", false, false⟩,
  ⟨.russland, .sonstiges, 20002046, "BGBl. III Nr. 134/2002", false, false⟩,
  ⟨.russland, .sonstiges, 20007209, "BGBl. III Nr. 39/2011", false, false⟩,
  ⟨.russland, .sonstiges, 20007326, "BGBl. III Nr. 98/2011", false, false⟩,
  ⟨.sambia, .entwicklung, 10000515, "BGBl. Nr. 369/1972", false, false⟩,
  ⟨.sambia, .kredit, 10004198, "BGBl. Nr. 591/1975", false, false⟩,
  ⟨.sambia, .kredit, 10004335, "BGBl. Nr. 372/1981", false, false⟩,
  ⟨.saudiArabien, .handel, 20004378, "BGBl. III Nr. 182/2005", false, false⟩,
  ⟨.saudiArabien, .investitionsschutz, 20002840, "BGBl. III Nr. 85/2003", false, false⟩,
  ⟨.schweden, .handel, 10006130, "BGBl. Nr. 433/1924", true, false⟩,
  ⟨.schweiz, .entwicklung, 10000443, "BGBl. Nr. 333/1967", false, false⟩,
  ⟨.schweiz, .handel, 10007020, "BGBl. Nr. 649/1990", false, false⟩,
  ⟨.schweiz, .kredit, 10003858, "BGBl. Nr. 42/1955", false, false⟩,
  ⟨.schweiz, .kredit, 10003895, "BGBl. Nr. 110/1958", false, false⟩,
  ⟨.schweiz, .pruefung, 10004148, "BGBl. Nr. 180/1973", false, false⟩,
  ⟨.senegal, .entwicklung, 10009882, "BGBl. Nr. 861/1993", true, false⟩,
  ⟨.senegal, .entwicklung, 10009884, "BGBl. Nr. 122/1993", false, false⟩,
  ⟨.serbien, .entwicklung, 20006245, "BGBl. III Nr. 19/2009", false, false⟩,
  ⟨.singapur, .handel, 10006860, "BGBl. Nr. 56/1987", false, false⟩,
  ⟨.slowakei, .kredit, 10004100, "BGBl. Nr. 496/1971", false, false⟩,
  ⟨.slowakei, .pruefung, 10010423, "BGBl. Nr. 510/1981", false, false⟩,
  ⟨.slowakei, .sonstiges, 10006794, "BGBl. Nr. 53/1985", false, false⟩,
  ⟨.slowakei, .sonstiges, 10007575, "BGBl. Nr. 887/1994", false, false⟩,
  ⟨.sowjetunionUdssr, .handel, 10006231, "BGBl. Nr. 193/1956", false, false⟩,
  ⟨.sowjetunionUdssr, .handel, 10006856, "BGBl. Nr. 469/1987", false, false⟩,
  ⟨.sowjetunionUdssr, .investitionsschutz, 10007124, "BGBl. Nr. 387/1991", false, false⟩,
  ⟨.sowjetunionUdssr, .rechtsschutz, 10002580, "BGBl. Nr. 194/1982", false, false⟩,
  ⟨.sowjetunionUdssr, .rechtsschutz, 10002621, "BGBl. Nr. 424/1983", false, false⟩,
  ⟨.sowjetunionUdssr, .sonstiges, 10006861, "BGBl. Nr. 468/1987", false, false⟩,
  ⟨.spanien, .kredit, 10003872, "BGBl. Nr. 88/1956", false, false⟩,
  ⟨.spanien, .pruefung, 10004121, "BGBl. Nr. 249/1972", false, false⟩,
  ⟨.spanien, .rechtsschutz, 10002010, "BGBl. Nr. 256/1961", false, false⟩,
  ⟨.spanien, .rechtsschutz, 10002396, "BGBl. Nr. 593/1977", false, false⟩,
  ⟨.spanien, .rechtsschutz, 10002397, "BGBl. Nr. 594/1977", true, false⟩,
  ⟨.suedkorea, .handel, 10006287, "BGBl. Nr. 398/1971", false, false⟩,
  ⟨.suedkorea, .handel, 10007423, "BGBl. Nr. 439/1993", false, false⟩,
  ⟨.suedkorea, .investitionsschutz, 10007176, "BGBl. Nr. 523/1991", false, false⟩,
  ⟨.syrien, .handel, 10007879, "BGBl. III Nr. 147/1997", false, false⟩,
  ⟨.tadschikistan, .investitionsschutz, 10007134, "BGBl. Nr. 387/1991", false, false⟩,
  ⟨.tadschikistan, .investitionsschutz, 20007669, "BGBl. III Nr. 18/2012", false, false⟩,
  ⟨.tadschikistan, .rechtsschutz, 10002557, "BGBl. Nr. 194/1982", false, false⟩,
  ⟨.tansania, .entwicklung, 10007003, "BGBl. Nr. 298/1989", false, false⟩,
  ⟨.thailand, .entwicklung, 10000420, "BGBl. Nr. 135/1966", false, false⟩,
  ⟨.thailand, .entwicklung, 10000537, "BGBl. Nr. 112/1973", false, false⟩,
  ⟨.thailand, .handel, 10007286, "BGBl. Nr. 603/1993", false, false⟩,
  ⟨.tschechien, .kredit, 10004104, "BGBl. Nr. 496/1971", false, false⟩,
  ⟨.tschechien, .rechtsschutz, 10002549, "BGBl. Nr. 75/1981", false, false⟩,
  ⟨.tschechien, .rechtsschutz, 10002550, "BGBl. Nr. 76/1981", true, false⟩,
  ⟨.tschechien, .sonstiges, 10006803, "BGBl. Nr. 53/1985", false, false⟩,
  ⟨.tschechien, .sonstiges, 20003374, "BGBl. III Nr. 43/2004", false, false⟩,
  ⟨.tunesien, .entwicklung, 10000554, "BGBl. Nr. 638/1974", false, false⟩,
  ⟨.tunesien, .investitionsschutz, 10007857, "BGBl. Nr. 694/1996", false, false⟩,
  ⟨.tuerkei, .handel, 10006129, "BGBl. Nr. 393/1924", false, false⟩,
  ⟨.tuerkei, .handel, 10006162, "BGBl. Nr. 344/1933", false, false⟩,
  ⟨.tuerkei, .handel, 10006168, "BGBl. II Nr. 235/1934", false, false⟩,
  ⟨.tuerkei, .handel, 10006171, "BGBl. Nr. 305/1936", false, false⟩,
  ⟨.tuerkei, .handel, 10007026, "BGBl. Nr. 5/1990", false, false⟩,
  ⟨.tuerkei, .investitionsschutz, 10007184, "BGBl. Nr. 612/1991", false, false⟩,
  ⟨.tuerkei, .kredit, 10003791, "BGBl. Nr. 219/1936", false, false⟩,
  ⟨.tuerkei, .kredit, 10003792, "BGBl. Nr. 433/1936", true, false⟩,
  ⟨.tuerkei, .kredit, 10003926, "BGBl. Nr. 128/1960", false, false⟩,
  ⟨.tuerkei, .kredit, 10003973, "BGBl. Nr. 51/1964", false, false⟩,
  ⟨.tuerkei, .kredit, 20004888, "BGBl. Nr. 305/1936", false, false⟩,
  ⟨.uganda, .entwicklung, 10007549, "BGBl. Nr. 425/1994", false, false⟩,
  ⟨.ukraine, .investitionsschutz, 10007903, "BGBl. III Nr. 170/1997", false, false⟩,
  ⟨.ukraine, .rechtsschutz, 10002629, "BGBl. Nr. 424/1983", false, false⟩,
  ⟨.ungarn, .handel, 10006159, "BGBl. Nr. 355/1932", false, false⟩,
  ⟨.ungarn, .handel, 10007815, "BGBl. Nr. 312/1996", false, false⟩,
  ⟨.ungarn, .pruefung, 10010200, "BGBl. Nr. 240/1926", false, false⟩,
  ⟨.ungarn, .pruefung, 10010317, "BGBl. Nr. 17/1965", false, false⟩,
  ⟨.ungarn, .pruefung, 10010403, "BGBl. Nr. 41/1978", false, false⟩,
  ⟨.ungarn, .sonstiges, 10006672, "BGBl. Nr. 3/1981", false, false⟩,
  ⟨.usa, .handel, 10006647, "BGBl. Nr. 17/1980", false, false⟩,
  ⟨.usa, .handel, 10007078, "BGBl. Nr. 242/1990", false, false⟩,
  ⟨.usa, .handel, 10007079, "BGBl. Nr. 242/1990", false, false⟩,
  ⟨.usa, .handel, 10007206, "BGBl. Nr. 36/1992", false, false⟩,
  ⟨.usa, .kredit, 10003881, "BGBl. Nr. 215/1957", false, false⟩,
  ⟨.usa, .kredit, 10003948, "BGBl. Nr. 206/1962", false, false⟩,
  ⟨.usa, .kredit, 20003489, "BGBl. III Nr. 89/2004", true, false⟩,
  ⟨.usa, .rechtsschutz, 10001992, "BGBl. Nr. 188/1960", false, false⟩,
  ⟨.usbekistan, .handel, 20011649, "BGBl. III Nr. 122/2021", false, false⟩,
  ⟨.usbekistan, .investitionsschutz, 20001541, "BGBl. III Nr. 167/2001", false, false⟩,
  ⟨.venezuela, .handel, 20005313, "BGBl. III Nr. 48/2007", false, false⟩,
  ⟨.vereinigteArabischeEmirate, .investitionsschutz, 20003043, "BGBl. III Nr. 129/2003", false, false⟩,
  ⟨.vereinigtesKoenigreich, .handel, 10003746, "BGBl. Nr. 299/1923", false, false⟩,
  ⟨.vereinigtesKoenigreich, .handel, 10006134, "BGBl. Nr. 80/1925", false, false⟩,
  ⟨.vereinigtesKoenigreich, .handel, 10007413, "BGBl. Nr. 275/1993", false, false⟩,
  ⟨.vereinigtesKoenigreich, .kredit, 10003843, "BGBl. Nr. 259/1954", false, false⟩,
  ⟨.vietnam, .handel, 20010338, "BGBl. III Nr. 160/2018", false, false⟩,
  ⟨.vietnam, .investitionsschutz, 10007837, "BGBl. Nr. 571/1996", false, false⟩,
  ⟨.vietnam, .kredit, 20009277, "BGBl. III Nr. 128/2015", false, false⟩,
  ⟨.vietnam, .kredit, 20012948, "BGBl. III Nr. 114/2025", false, false⟩,
  ⟨.zypern, .handel, 10006809, "BGBl. Nr. 25/1986", false, false⟩
]

end AustrianLawLean.Gruppen.Wirtschaftsvertraege
