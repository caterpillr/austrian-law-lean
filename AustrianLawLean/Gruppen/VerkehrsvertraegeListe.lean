/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Verkehrsvertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | afghanistan
  | aegypten
  | albanien
  | algerien
  | argentinien
  | armenien
  | aserbaidschan
  | aethiopien
  | australien
  | bahamas
  | bahrain
  | belarus
  | belgien
  | belize
  | bosnienUndHerzegowina
  | brasilien
  | brunei
  | bulgarien
  | bundesrepublikJugoslawien
  | chile
  | china
  | daenemark
  | deutschland
  | dominikanischeRepublik
  | estland
  | finnland
  | gambia
  | georgien
  | griechenland
  | indien
  | indonesien
  | irak
  | iran
  | irland
  | israel
  | italien
  | japan
  | jordanien
  | jugoslawien
  | kanada
  | kasachstan
  | katar
  | kenia
  | kirgisistan
  | kosovo
  | kroatien
  | kuba
  | kuwait
  | laos
  | lettland
  | libanon
  | libyen
  | liechtenstein
  | litauen
  | luxemburg
  | macau
  | malaysia
  | malediven
  | malta
  | marokko
  | mauritius
  | mexiko
  | moldau
  | mongolei
  | montenegro
  | myanmar
  | nepal
  | neuseeland
  | niederlande
  | nordkorea
  | nordmazedonien
  | norwegen
  | oman
  | pakistan
  | panama
  | philippinen
  | polen
  | portugal
  | ruanda
  | rumaenien
  | russland
  | saudiArabien
  | schweden
  | schweiz
  | senegal
  | serbienUndMontenegro
  | seychellen
  | singapur
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | sriLanka
  | suedafrika
  | suedkorea
  | syrien
  | tadschikistan
  | tansania
  | thailand
  | togo
  | tschechien
  | tunesien
  | tuerkei
  | turkmenistan
  | uganda
  | ukraine
  | ungarn
  | usa
  | usbekistan
  | vereinigteArabischeEmirate
  | vereinigtesKoenigreich
  | vietnam
  | zypern
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Flug, Bahn, Straße und Schiff“. -/
inductive Art where
  | flug
  | gueterStrasse
  | bus
  | bahn
  | schiff
  | grenze
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Änderung, Ergänzung, Durchführung, Protokoll oder sonst ein Nachtrag; `eingeschraenkt`: das RIS führt Teile als suspendiert. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  eingeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Die 283 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.afghanistan, .flug, 10011337, "BGBl. Nr. 129/1960", false, false⟩,
  ⟨.aegypten, .flug, 10012059, "BGBl. Nr. 185/1991", false, false⟩,
  ⟨.albanien, .flug, 10012381, "BGBl. Nr. 305/1994", false, false⟩,
  ⟨.albanien, .gueterStrasse, 10011446, "BGBl. Nr. 463/1973", false, false⟩,
  ⟨.algerien, .flug, 10012092, "BGBl. Nr. 637/1991", false, false⟩,
  ⟨.argentinien, .flug, 20006842, "BGBl. III Nr. 66/2010", false, false⟩,
  ⟨.armenien, .flug, 20010078, "BGBl. III Nr. 220/2017", false, false⟩,
  ⟨.armenien, .gueterStrasse, 20006585, "BGBl. III Nr. 130/2009", false, false⟩,
  ⟨.aserbaidschan, .flug, 20001303, "BGBl. III Nr. 76/2001", false, false⟩,
  ⟨.aethiopien, .flug, 20012996, "BGBl. III Nr. 165/2025", false, false⟩,
  ⟨.australien, .flug, 10011386, "BGBl. Nr. 152/1967", false, false⟩,
  ⟨.bahamas, .flug, 20013179, "BGBl. III Nr. 63/2026", false, false⟩,
  ⟨.bahrain, .flug, 10012256, "BGBl. Nr. 328/1993", false, false⟩,
  ⟨.belarus, .bus, 20001335, "BGBl. III Nr. 88/2001", false, false⟩,
  ⟨.belarus, .bus, 20002247, "BGBl. III Nr. 218/2002", false, false⟩,
  ⟨.belarus, .flug, 10012408, "BGBl. Nr. 445/1994", false, false⟩,
  ⟨.belarus, .flug, 10012679, "BGBl. Nr. 687/1996", true, false⟩,
  ⟨.belarus, .gueterStrasse, 20001338, "BGBl. III Nr. 89/2001", false, false⟩,
  ⟨.belgien, .flug, 10011287, "BGBl. Nr. 41/1955", false, false⟩,
  ⟨.belgien, .flug, 20000490, "BGBl. Nr. 93/1956", true, false⟩,
  ⟨.belgien, .flug, 20000528, "BGBl. Nr. 56/1964", true, false⟩,
  ⟨.belgien, .flug, 20009777, "BGBl. III Nr. 5/2017", true, false⟩,
  ⟨.belgien, .gueterStrasse, 10011407, "BGBl. Nr. 70/1970", false, false⟩,
  ⟨.belize, .flug, 20001720, "BGBl. III Nr. 264/2001", false, false⟩,
  ⟨.bosnienUndHerzegowina, .bus, 20002705, "BGBl. III Nr. 52/2003", false, false⟩,
  ⟨.bosnienUndHerzegowina, .bus, 20002781, "BGBl. III Nr. 63/2003", false, false⟩,
  ⟨.bosnienUndHerzegowina, .flug, 20001544, "BGBl. III Nr. 170/2001", false, false⟩,
  ⟨.bosnienUndHerzegowina, .gueterStrasse, 20002780, "BGBl. III Nr. 62/2003", false, false⟩,
  ⟨.brasilien, .flug, 10012473, "BGBl. Nr. 630/1995", false, false⟩,
  ⟨.brunei, .flug, 10012790, "BGBl. III Nr. 11/1998", false, false⟩,
  ⟨.bulgarien, .bus, 10011410, "BGBl. Nr. 279/1970", false, false⟩,
  ⟨.bulgarien, .flug, 10012800, "BGBl. III Nr. 65/1998", false, false⟩,
  ⟨.bulgarien, .schiff, 10011296, "BGBl. Nr. 140/1956", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .flug, 10011281, "BGBl. Nr. 72/1954", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .flug, 10011909, "BGBl. Nr. 6/1990", true, false⟩,
  ⟨.bundesrepublikJugoslawien, .schiff, 10011292, "BGBl. Nr. 118/1956", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .schiff, 10011323, "BGBl. Nr. 163/1959", false, false⟩,
  ⟨.chile, .flug, 20012832, "BGBl. III Nr. 29/2025", false, false⟩,
  ⟨.china, .flug, 10011624, "BGBl. Nr. 40/1986", false, false⟩,
  ⟨.china, .flug, 10012624, "BGBl. Nr. 208/1996", true, false⟩,
  ⟨.china, .flug, 10012926, "BGBl. III Nr. 39/1999", true, false⟩,
  ⟨.china, .flug, 20009464, "BGBl. III Nr. 12/2016", false, false⟩,
  ⟨.daenemark, .flug, 10011265, "BGBl. Nr. 111/1950", false, false⟩,
  ⟨.daenemark, .flug, 20010238, "BGBl. III Nr. 107/2018", true, false⟩,
  ⟨.deutschland, .bahn, 10011466, "BGBl. Nr. 331/1974", false, false⟩,
  ⟨.deutschland, .flug, 10010366, "BGBl. Nr. 559/1974", false, false⟩,
  ⟨.deutschland, .flug, 10011380, "BGBl. Nr. 136/1966", false, false⟩,
  ⟨.deutschland, .flug, 10011381, "BGBl. Nr. 206/1966", true, false⟩,
  ⟨.deutschland, .flug, 10012041, "BGBl. Nr. 536/1991", true, false⟩,
  ⟨.deutschland, .flug, 20009599, "BGBl. III Nr. 129/2016", true, false⟩,
  ⟨.deutschland, .grenze, 10005245, "BGBl. Nr. 240/1957", false, false⟩,
  ⟨.deutschland, .schiff, 10011647, "BGBl. Nr. 219/1987", true, false⟩,
  ⟨.deutschland, .schiff, 10011660, "BGBl. Nr. 219/1987", false, false⟩,
  ⟨.dominikanischeRepublik, .flug, 20006363, "BGBl. III Nr. 52/2009", false, false⟩,
  ⟨.estland, .bus, 20002591, "BGBl. III Nr. 15/2003", false, false⟩,
  ⟨.estland, .gueterStrasse, 20001339, "BGBl. III Nr. 90/2001", false, false⟩,
  ⟨.finnland, .bus, 10011531, "BGBl. Nr. 451/1981", false, false⟩,
  ⟨.finnland, .flug, 10011404, "BGBl. Nr. 257/1969", false, false⟩,
  ⟨.finnland, .gueterStrasse, 10011531, "BGBl. Nr. 451/1981", false, false⟩,
  ⟨.gambia, .flug, 10011658, "BGBl. Nr. 179/1987", false, false⟩,
  ⟨.georgien, .flug, 20002268, "BGBl. III Nr. 239/2002", false, false⟩,
  ⟨.georgien, .flug, 20005128, "BGBl. III Nr. 163/2006", true, false⟩,
  ⟨.griechenland, .bus, 10011416, "BGBl. Nr. 83/1971", false, false⟩,
  ⟨.griechenland, .flug, 10011363, "BGBl. Nr. 224/1963", false, false⟩,
  ⟨.indien, .flug, 10011831, "BGBl. Nr. 554/1989", false, false⟩,
  ⟨.indien, .flug, 10012938, "BGBl. III Nr. 103/1999", true, false⟩,
  ⟨.indonesien, .flug, 10011659, "BGBl. Nr. 546/1987", false, false⟩,
  ⟨.irak, .flug, 10011420, "BGBl. Nr. 270/1971", false, false⟩,
  ⟨.iran, .bus, 10011865, "BGBl. Nr. 329/1989", false, false⟩,
  ⟨.iran, .flug, 10012045, "BGBl. Nr. 9/1991", false, false⟩,
  ⟨.iran, .gueterStrasse, 10011865, "BGBl. Nr. 329/1989", false, false⟩,
  ⟨.irland, .flug, 10012027, "BGBl. Nr. 378/1991", false, false⟩,
  ⟨.israel, .flug, 10011364, "BGBl. Nr. 260/1963", false, false⟩,
  ⟨.italien, .bahn, 10011258, "BGBl. Nr. 226/1949", false, false⟩,
  ⟨.italien, .bahn, 10011482, "BGBl. Nr. 473/1976", false, false⟩,
  ⟨.italien, .bahn, 10011968, "BGBl. Nr. 723/1990", false, false⟩,
  ⟨.italien, .bahn, 20005150, "BGBl. III Nr. 177/2006", false, false⟩,
  ⟨.italien, .flug, 10011373, "BGBl. Nr. 285/1965", false, false⟩,
  ⟨.italien, .flug, 10012070, "BGBl. Nr. 272/1991", false, false⟩,
  ⟨.italien, .grenze, 20005150, "BGBl. III Nr. 177/2006", false, false⟩,
  ⟨.italien, .schiff, 10011298, "BGBl. Nr. 19/1956", false, false⟩,
  ⟨.italien, .schiff, 10011661, "BGBl. Nr. 228/1987", false, false⟩,
  ⟨.italien, .sonstiges, 10005730, "BGBl. Nr. 406/1990", false, false⟩,
  ⟨.japan, .flug, 10011866, "BGBl. Nr. 350/1989", false, false⟩,
  ⟨.japan, .flug, 10012273, "BGBl. Nr. 452/1993", true, false⟩,
  ⟨.jordanien, .flug, 10011495, "BGBl. Nr. 375/1977", false, false⟩,
  ⟨.jordanien, .flug, 20000488, "BGBl. Nr. 568/1993", true, false⟩,
  ⟨.jugoslawien, .bus, 10011342, "BGBl. Nr. 223/1961", false, false⟩,
  ⟨.jugoslawien, .bus, 10011343, "BGBl. Nr. 257/1961", true, false⟩,
  ⟨.jugoslawien, .flug, 10011282, "BGBl. Nr. 72/1954", false, false⟩,
  ⟨.jugoslawien, .flug, 10011912, "BGBl. Nr. 6/1990", true, false⟩,
  ⟨.jugoslawien, .grenze, 10005338, "BGBl. Nr. 169/1968", false, false⟩,
  ⟨.jugoslawien, .grenze, 10005460, "BGBl. Nr. 441/1978", false, false⟩,
  ⟨.jugoslawien, .gueterStrasse, 10011342, "BGBl. Nr. 223/1961", false, false⟩,
  ⟨.jugoslawien, .gueterStrasse, 10011343, "BGBl. Nr. 257/1961", true, false⟩,
  ⟨.jugoslawien, .schiff, 10011294, "BGBl. Nr. 118/1956", false, false⟩,
  ⟨.jugoslawien, .schiff, 10011329, "BGBl. Nr. 163/1959", false, false⟩,
  ⟨.kanada, .flug, 10012279, "BGBl. Nr. 598/1993", false, false⟩,
  ⟨.kasachstan, .flug, 10012373, "BGBl. Nr. 259/1994", false, false⟩,
  ⟨.katar, .flug, 10012326, "BGBl. Nr. 710/1994", true, false⟩,
  ⟨.katar, .flug, 20007666, "BGBl. III Nr. 16/2012", false, false⟩,
  ⟨.kenia, .flug, 10011597, "BGBl. Nr. 527/1985", false, false⟩,
  ⟨.kirgisistan, .flug, 20001719, "BGBl. III Nr. 263/2001", false, false⟩,
  ⟨.kirgisistan, .gueterStrasse, 20006377, "BGBl. III Nr. 70/2009", false, false⟩,
  ⟨.kosovo, .bus, 20008921, "BGBl. III Nr. 161/2014", false, false⟩,
  ⟨.kosovo, .flug, 20007129, "BGBl. Nr. 72/1954", false, false⟩,
  ⟨.kosovo, .flug, 20007142, "BGBl. Nr. 6/1990", true, false⟩,
  ⟨.kosovo, .gueterStrasse, 20008925, "BGBl. III Nr. 160/2014", false, false⟩,
  ⟨.kroatien, .bus, 20001939, "BGBl. III Nr. 63/2002", false, false⟩,
  ⟨.kroatien, .bus, 20002139, "BGBl. III Nr. 172/2002", false, false⟩,
  ⟨.kroatien, .flug, 10012542, "BGBl. Nr. 677/1995", false, false⟩,
  ⟨.kroatien, .gueterStrasse, 20002542, "BGBl. III Nr. 1/2003", false, false⟩,
  ⟨.kroatien, .schiff, 10011291, "BGBl. Nr. 118/1956", false, false⟩,
  ⟨.kuba, .flug, 20009526, "BGBl. III Nr. 87/2016", false, false⟩,
  ⟨.kuwait, .flug, 10011524, "BGBl. Nr. 161/1980", false, false⟩,
  ⟨.laos, .flug, 20013180, "BGBl. III Nr. 62/2026", false, false⟩,
  ⟨.lettland, .bus, 20001802, "BGBl. III Nr. 9/2002", false, false⟩,
  ⟨.lettland, .bus, 20002257, "BGBl. III Nr. 226/2002", false, false⟩,
  ⟨.lettland, .flug, 10012163, "BGBl. Nr. 581/1992", false, false⟩,
  ⟨.lettland, .gueterStrasse, 20001340, "BGBl. III Nr. 91/2001", false, false⟩,
  ⟨.libanon, .flug, 10011436, "BGBl. Nr. 92/1972", false, false⟩,
  ⟨.libyen, .flug, 10011595, "BGBl. Nr. 425/1985", false, false⟩,
  ⟨.liechtenstein, .sonstiges, 10005538, "BGBl. Nr. 64/1983", false, false⟩,
  ⟨.litauen, .flug, 10012732, "BGBl. III Nr. 4/1997", false, false⟩,
  ⟨.litauen, .gueterStrasse, 20001341, "BGBl. III Nr. 92/2001", false, false⟩,
  ⟨.luxemburg, .bus, 10011418, "BGBl. Nr. 404/1971", false, false⟩,
  ⟨.luxemburg, .flug, 10011276, "BGBl. Nr. 154/1953", false, false⟩,
  ⟨.luxemburg, .flug, 20000489, "BGBl. Nr. 94/1956", true, false⟩,
  ⟨.luxemburg, .flug, 20000529, "BGBl. Nr. 23/1971", true, false⟩,
  ⟨.luxemburg, .gueterStrasse, 10011512, "BGBl. Nr. 215/1979", false, false⟩,
  ⟨.macau, .flug, 10012557, "BGBl. Nr. 741/1995", false, false⟩,
  ⟨.malaysia, .flug, 10011494, "BGBl. Nr. 224/1977", false, false⟩,
  ⟨.malaysia, .flug, 10012449, "BGBl. Nr. 833/1994", true, false⟩,
  ⟨.malediven, .flug, 10012696, "BGBl. III Nr. 115/1997", false, false⟩,
  ⟨.malta, .flug, 10011450, "BGBl. Nr. 388/1973", false, false⟩,
  ⟨.marokko, .bus, 20001994, "BGBl. III Nr. 98/2002", false, false⟩,
  ⟨.marokko, .flug, 20002853, "BGBl. III Nr. 86/2003", false, false⟩,
  ⟨.marokko, .gueterStrasse, 20001994, "BGBl. III Nr. 98/2002", false, false⟩,
  ⟨.mauritius, .flug, 20010610, "BGBl. III Nr. 33/2019", false, false⟩,
  ⟨.mexiko, .flug, 10012606, "BGBl. Nr. 90/1996", false, false⟩,
  ⟨.moldau, .bus, 20005974, "BGBl. III Nr. 117/2008", false, false⟩,
  ⟨.moldau, .flug, 10012188, "BGBl. Nr. 687/1993", false, false⟩,
  ⟨.moldau, .gueterStrasse, 20005975, "BGBl. III Nr. 118/2008", false, false⟩,
  ⟨.mongolei, .flug, 20007201, "BGBl. III Nr. 31/2011", false, false⟩,
  ⟨.montenegro, .flug, 20005545, "BGBl. Nr. 72/1954", false, false⟩,
  ⟨.montenegro, .flug, 20010902, "BGBl. Nr. 6/1990", true, false⟩,
  ⟨.montenegro, .schiff, 20005549, "BGBl. Nr. 163/1959", false, false⟩,
  ⟨.myanmar, .flug, 10011504, "BGBl. Nr. 330/1978", false, false⟩,
  ⟨.nepal, .flug, 20000039, "BGBl. III Nr. 125/1999", false, false⟩,
  ⟨.neuseeland, .flug, 20002409, "BGBl. III Nr. 272/2002", false, false⟩,
  ⟨.niederlande, .bus, 10011408, "BGBl. Nr. 86/1970", false, false⟩,
  ⟨.niederlande, .flug, 10011257, "BGBl. Nr. 228/1949", false, false⟩,
  ⟨.niederlande, .flug, 20009733, "BGBl. III Nr. 220/2016", false, false⟩,
  ⟨.niederlande, .gueterStrasse, 10011408, "BGBl. Nr. 86/1970", false, false⟩,
  ⟨.niederlande, .schiff, 10012172, "BGBl. Nr. 714/1992", false, false⟩,
  ⟨.nordkorea, .flug, 10011514, "BGBl. Nr. 248/1979", false, false⟩,
  ⟨.nordmazedonien, .flug, 10012716, "BGBl. III Nr. 136/1997", false, false⟩,
  ⟨.nordmazedonien, .gueterStrasse, 20001342, "BGBl. III Nr. 93/2001", false, false⟩,
  ⟨.norwegen, .flug, 10011266, "BGBl. Nr. 112/1950", false, false⟩,
  ⟨.oman, .flug, 10011589, "BGBl. Nr. 344/1984", false, false⟩,
  ⟨.pakistan, .flug, 10011421, "BGBl. Nr. 296/1971", false, false⟩,
  ⟨.panama, .flug, 20011812, "BGBl. III Nr. 9/2022", false, false⟩,
  ⟨.philippinen, .flug, 10011464, "BGBl. Nr. 537/1974", false, false⟩,
  ⟨.polen, .bus, 20001333, "BGBl. III Nr. 86/2001", false, false⟩,
  ⟨.polen, .flug, 10011310, "BGBl. Nr. 196/1958", false, false⟩,
  ⟨.polen, .gueterStrasse, 20001334, "BGBl. III Nr. 87/2001", false, false⟩,
  ⟨.portugal, .bus, 10011650, "BGBl. Nr. 115/1987", false, false⟩,
  ⟨.portugal, .flug, 10011535, "BGBl. Nr. 28/1981", false, false⟩,
  ⟨.portugal, .gueterStrasse, 10011650, "BGBl. Nr. 115/1987", false, false⟩,
  ⟨.ruanda, .flug, 20012598, "BGBl. III Nr. 87/2024", false, false⟩,
  ⟨.rumaenien, .bus, 10011583, "BGBl. Nr. 496/1984", false, false⟩,
  ⟨.rumaenien, .flug, 10011475, "BGBl. Nr. 660/1975", false, false⟩,
  ⟨.rumaenien, .flug, 20000555, "BGBl. Nr. 133/1986", true, false⟩,
  ⟨.rumaenien, .flug, 20000557, "BGBl. Nr. 77/1995", true, false⟩,
  ⟨.rumaenien, .gueterStrasse, 10011583, "BGBl. Nr. 496/1984", false, false⟩,
  ⟨.rumaenien, .schiff, 10011297, "BGBl. Nr. 186/1956", false, false⟩,
  ⟨.russland, .bus, 10011443, "BGBl. Nr. 453/1973", false, true⟩,
  ⟨.russland, .flug, 10005748, "BGBl. Nr. 307/1990", false, false⟩,
  ⟨.russland, .flug, 10011399, "BGBl. Nr. 295/1968", false, false⟩,
  ⟨.russland, .flug, 10012303, "BGBl. Nr. 935/1993", false, false⟩,
  ⟨.russland, .flug, 20008396, "BGBl. III Nr. 123/2013", false, false⟩,
  ⟨.russland, .gueterStrasse, 10011443, "BGBl. Nr. 453/1973", false, true⟩,
  ⟨.russland, .schiff, 10011314, "BGBl. Nr. 4/1958", false, false⟩,
  ⟨.saudiArabien, .flug, 10011959, "BGBl. Nr. 195/1990", false, false⟩,
  ⟨.schweden, .flug, 10011267, "BGBl. Nr. 113/1950", false, false⟩,
  ⟨.schweiz, .bahn, 10003878, "BGBl. Nr. 268/1957", false, false⟩,
  ⟨.schweiz, .bus, 10011229, "BGBl. Nr. 284/1937", false, false⟩,
  ⟨.schweiz, .bus, 10011230, "BGBl. Nr. 285/1937", true, false⟩,
  ⟨.schweiz, .bus, 10011326, "BGBl. Nr. 123/1959", false, false⟩,
  ⟨.schweiz, .flug, 10011264, "BGBl. Nr. 49/1950", false, false⟩,
  ⟨.schweiz, .flug, 10012102, "BGBl. Nr. 171/1992", false, false⟩,
  ⟨.schweiz, .flug, 10012103, "BGBl. Nr. 172/1992", true, false⟩,
  ⟨.schweiz, .flug, 10012853, "BGBl. III Nr. 121/1998", true, false⟩,
  ⟨.schweiz, .flug, 20009627, "BGBl. III Nr. 158/2016", true, false⟩,
  ⟨.schweiz, .flug, 20012155, "BGBl. III Nr. 1/2023", true, false⟩,
  ⟨.schweiz, .flug, 20013218, "BGBl. III Nr. 87/2026", true, false⟩,
  ⟨.schweiz, .gueterStrasse, 10011229, "BGBl. Nr. 284/1937", false, false⟩,
  ⟨.schweiz, .gueterStrasse, 10011326, "BGBl. Nr. 123/1959", false, false⟩,
  ⟨.schweiz, .schiff, 10011480, "BGBl. Nr. 633/1975", false, false⟩,
  ⟨.schweiz, .sonstiges, 10005475, "BGBl. Nr. 380/1980", false, false⟩,
  ⟨.schweiz, .sonstiges, 10011534, "BGBl. Nr. 186/1981", false, false⟩,
  ⟨.senegal, .flug, 10011800, "BGBl. Nr. 110/1988", false, false⟩,
  ⟨.serbienUndMontenegro, .sonstiges, 20004167, "BGBl. III Nr. 82/2005", false, false⟩,
  ⟨.seychellen, .flug, 10011596, "BGBl. Nr. 449/1985", false, false⟩,
  ⟨.singapur, .flug, 10011505, "BGBl. Nr. 504/1978", false, false⟩,
  ⟨.slowakei, .bahn, 10011371, "BGBl. Nr. 41/1964", false, false⟩,
  ⟨.slowakei, .bus, 20001799, "BGBl. III Nr. 8/2002", false, false⟩,
  ⟨.slowakei, .bus, 20001981, "BGBl. III Nr. 94/2002", false, false⟩,
  ⟨.slowakei, .flug, 10012923, "BGBl. III Nr. 59/1999", false, false⟩,
  ⟨.slowakei, .grenze, 10005796, "BGBl. Nr. 561/1992", false, false⟩,
  ⟨.slowakei, .gueterStrasse, 20001855, "BGBl. III Nr. 43/2002", false, false⟩,
  ⟨.slowakei, .schiff, 10011299, "BGBl. Nr. 74/1956", false, false⟩,
  ⟨.slowenien, .bahn, 10011376, "BGBl. Nr. 100/1965", false, false⟩,
  ⟨.slowenien, .bus, 20001801, "BGBl. III Nr. 25/2002", false, false⟩,
  ⟨.slowenien, .flug, 10012250, "BGBl. Nr. 273/1993", false, false⟩,
  ⟨.slowenien, .grenze, 10005464, "BGBl. Nr. 441/1978", false, false⟩,
  ⟨.slowenien, .grenze, 10005912, "BGBl. Nr. 990/1994", false, false⟩,
  ⟨.slowenien, .grenze, 20001343, "BGBl. III Nr. 94/2001", false, false⟩,
  ⟨.slowenien, .gueterStrasse, 20002734, "BGBl. III Nr. 59/2003", false, false⟩,
  ⟨.sowjetunionUdssr, .bus, 10011445, "BGBl. Nr. 453/1973", false, false⟩,
  ⟨.sowjetunionUdssr, .flug, 10005718, "BGBl. Nr. 307/1990", false, false⟩,
  ⟨.sowjetunionUdssr, .flug, 10011396, "BGBl. Nr. 295/1968", false, false⟩,
  ⟨.sowjetunionUdssr, .gueterStrasse, 10011445, "BGBl. Nr. 453/1973", false, false⟩,
  ⟨.sowjetunionUdssr, .schiff, 10011311, "BGBl. Nr. 4/1958", false, false⟩,
  ⟨.spanien, .bus, 10012058, "BGBl. Nr. 186/1991", false, false⟩,
  ⟨.spanien, .flug, 10011359, "BGBl. Nr. 155/1962", false, false⟩,
  ⟨.spanien, .flug, 20010105, "BGBl. III Nr. 235/2017", true, false⟩,
  ⟨.spanien, .gueterStrasse, 10012058, "BGBl. Nr. 186/1991", false, false⟩,
  ⟨.sriLanka, .flug, 20009629, "BGBl. III Nr. 157/2016", false, false⟩,
  ⟨.suedafrika, .flug, 10012471, "BGBl. Nr. 594/1995", false, false⟩,
  ⟨.suedkorea, .flug, 10011515, "BGBl. Nr. 249/1979", false, false⟩,
  ⟨.syrien, .flug, 10011506, "BGBl. Nr. 610/1978", false, false⟩,
  ⟨.tadschikistan, .flug, 20002527, "BGBl. Nr. 295/1968", false, false⟩,
  ⟨.tadschikistan, .flug, 20009159, "BGBl. III Nr. 65/2015", false, false⟩,
  ⟨.tansania, .flug, 10011463, "BGBl. Nr. 346/1974", false, false⟩,
  ⟨.thailand, .flug, 10011449, "BGBl. Nr. 265/1973", false, false⟩,
  ⟨.togo, .flug, 20012849, "BGBl. III Nr. 40/2025", false, false⟩,
  ⟨.tschechien, .bahn, 10011372, "BGBl. Nr. 41/1964", false, false⟩,
  ⟨.tschechien, .bus, 20001996, "BGBl. III Nr. 62/2002", false, false⟩,
  ⟨.tschechien, .bus, 20002614, "BGBl. III Nr. 27/2003", false, false⟩,
  ⟨.tschechien, .flug, 10011361, "BGBl. Nr. 319/1962", false, false⟩,
  ⟨.tschechien, .grenze, 10005832, "BGBl. Nr. 561/1992", false, false⟩,
  ⟨.tschechien, .grenze, 20005780, "BGBl. III Nr. 43/2008", false, false⟩,
  ⟨.tschechien, .grenze, 20006216, "BGBl. III Nr. 14/2009", false, false⟩,
  ⟨.tschechien, .grenze, 20009856, "BGBl. III Nr. 56/2017", false, false⟩,
  ⟨.tschechien, .gueterStrasse, 20001997, "BGBl. III Nr. 89/2002", false, false⟩,
  ⟨.tunesien, .bus, 10011580, "BGBl. Nr. 107/1984", false, false⟩,
  ⟨.tunesien, .flug, 10011387, "BGBl. Nr. 251/1967", false, false⟩,
  ⟨.tunesien, .gueterStrasse, 10011580, "BGBl. Nr. 107/1984", false, false⟩,
  ⟨.tuerkei, .bus, 10011409, "BGBl. Nr. 274/1970", false, false⟩,
  ⟨.tuerkei, .flug, 10011465, "BGBl. Nr. 756/1974", false, false⟩,
  ⟨.tuerkei, .gueterStrasse, 10011409, "BGBl. Nr. 274/1970", false, false⟩,
  ⟨.turkmenistan, .flug, 20008372, "BGBl. III Nr. 113/2013", false, false⟩,
  ⟨.uganda, .flug, 10011462, "BGBl. Nr. 344/1974", false, false⟩,
  ⟨.ukraine, .bus, 20002253, "BGBl. III Nr. 224/2002", false, false⟩,
  ⟨.ukraine, .bus, 20002408, "BGBl. III Nr. 271/2002", false, false⟩,
  ⟨.ukraine, .flug, 10005749, "BGBl. Nr. 307/1990", false, false⟩,
  ⟨.ukraine, .flug, 10012476, "BGBl. Nr. 2/1995", false, false⟩,
  ⟨.ukraine, .schiff, 10011315, "BGBl. Nr. 4/1958", false, false⟩,
  ⟨.ungarn, .bahn, 10011516, "BGBl. Nr. 307/1979", false, false⟩,
  ⟨.ungarn, .bahn, 10011547, "BGBl. Nr. 197/1982", false, false⟩,
  ⟨.ungarn, .bus, 20002120, "BGBl. III Nr. 150/2002", false, false⟩,
  ⟨.ungarn, .flug, 10011338, "BGBl. Nr. 76/1960", false, false⟩,
  ⟨.ungarn, .grenze, 10005803, "BGBl. Nr. 134/1992", false, false⟩,
  ⟨.ungarn, .grenze, 10005829, "BGBl. Nr. 794/1992", false, false⟩,
  ⟨.ungarn, .grenze, 10005841, "BGBl. Nr. 327/1993", false, false⟩,
  ⟨.ungarn, .grenze, 20012774, "BGBl. III Nr. 198/2024", false, false⟩,
  ⟨.ungarn, .gueterStrasse, 20001888, "BGBl. III Nr. 44/2002", false, false⟩,
  ⟨.ungarn, .schiff, 10011288, "BGBl. Nr. 195/1955", false, false⟩,
  ⟨.usa, .flug, 10011328, "BGBl. Nr. 164/1959", false, false⟩,
  ⟨.usa, .flug, 10011896, "BGBl. Nr. 213/1989", false, false⟩,
  ⟨.usa, .flug, 10012156, "BGBl. Nr. 488/1992", true, false⟩,
  ⟨.usa, .flug, 10012523, "BGBl. Nr. 497/1995", true, false⟩,
  ⟨.usbekistan, .flug, 20000957, "BGBl. III Nr. 181/2000", false, false⟩,
  ⟨.usbekistan, .gueterStrasse, 20001886, "BGBl. III Nr. 38/2002", false, false⟩,
  ⟨.vereinigteArabischeEmirate, .flug, 20012557, "BGBl. III Nr. 50/2024", false, false⟩,
  ⟨.vereinigtesKoenigreich, .flug, 10011502, "BGBl. Nr. 10/1978", false, false⟩,
  ⟨.vereinigtesKoenigreich, .gueterStrasse, 10011481, "BGBl. Nr. 43/1976", false, false⟩,
  ⟨.vietnam, .flug, 10012472, "BGBl. Nr. 621/1995", false, false⟩,
  ⟨.zypern, .bus, 10011582, "BGBl. Nr. 380/1984", false, false⟩,
  ⟨.zypern, .flug, 10011546, "BGBl. Nr. 442/1982", false, false⟩,
  ⟨.zypern, .flug, 20000558, "BGBl. Nr. 465/1987", true, false⟩,
  ⟨.zypern, .gueterStrasse, 10011582, "BGBl. Nr. 380/1984", false, false⟩
]

end AustrianLawLean.Gruppen.Verkehrsvertraege
