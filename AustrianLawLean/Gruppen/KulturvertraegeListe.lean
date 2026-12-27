/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Kulturvertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | aegypten
  | albanien
  | belgien
  | bosnienUndHerzegowina
  | brasilien
  | bulgarien
  | bundesrepublikJugoslawien
  | china
  | deutschland
  | finnland
  | frankreich
  | guatemala
  | heiligerStuhlVatikan
  | indien
  | indonesien
  | israel
  | italien
  | jugoslawien
  | kanada
  | kosovo
  | kroatien
  | liechtenstein
  | luxemburg
  | mexiko
  | mongolei
  | montenegro
  | niederlande
  | nordmazedonien
  | norwegen
  | polen
  | portugal
  | rumaenien
  | russland
  | schweiz
  | serbien
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | suedkorea
  | tschechien
  | tunesien
  | ukraine
  | ungarn
  | usa
  | vereinigtesKoenigreich
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Schule, Studium, Kultur und Wissenschaft“. -/
inductive Art where
  | zeugnisse
  | kultur
  | wissenschaft
  | film
  | schulen
  | kulturgut
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Änderung, Ergänzung, Zusatzprotokoll oder sonst ein Nachtrag; `eingeschraenkt`: das RIS führt Teile als suspendiert. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  eingeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Die 145 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.aegypten, .kultur, 10009354, "BGBl. Nr. 435/1973", false, false⟩,
  ⟨.aegypten, .kultur, 10009813, "BGBl. Nr. 198/1992", true, false⟩,
  ⟨.albanien, .kultur, 20005129, "BGBl. III Nr. 164/2006", false, false⟩,
  ⟨.albanien, .kulturgut, 20008196, "BGBl. III Nr. 180/2012", false, false⟩,
  ⟨.albanien, .wissenschaft, 20008252, "BGBl. III Nr. 16/2013", false, false⟩,
  ⟨.belgien, .kultur, 10009226, "BGBl. Nr. 35/1953", false, false⟩,
  ⟨.bosnienUndHerzegowina, .kultur, 20010573, "BGBl. III Nr. 1/2019", false, false⟩,
  ⟨.bosnienUndHerzegowina, .wissenschaft, 20009906, "BGBl. III Nr. 89/2017", false, false⟩,
  ⟨.bosnienUndHerzegowina, .zeugnisse, 20012199, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.brasilien, .kultur, 20009962, "BGBl. III Nr. 122/2017", false, false⟩,
  ⟨.brasilien, .wissenschaft, 20011986, "BGBl. III Nr. 100/2022", false, false⟩,
  ⟨.bulgarien, .kultur, 20009381, "BGBl. III Nr. 174/2015", false, false⟩,
  ⟨.bulgarien, .wissenschaft, 20006784, "BGBl. Nr. 86/1972", false, false⟩,
  ⟨.bulgarien, .zeugnisse, 10009426, "BGBl. Nr. 148/1976", false, false⟩,
  ⟨.bulgarien, .zeugnisse, 10009503, "BGBl. Nr. 379/1980", true, false⟩,
  ⟨.bulgarien, .zeugnisse, 10009505, "BGBl. Nr. 378/1980", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .kultur, 10009350, "BGBl. Nr. 436/1973", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .zeugnisse, 10009410, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.bundesrepublikJugoslawien, .zeugnisse, 10009494, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.china, .kultur, 20002344, "BGBl. III Nr. 241/2002", false, false⟩,
  ⟨.china, .wissenschaft, 10009574, "BGBl. Nr. 132/1985", false, false⟩,
  ⟨.china, .zeugnisse, 20004739, "BGBl. III Nr. 80/2006", false, false⟩,
  ⟨.deutschland, .schulen, 10009188, "BGBl. Nr. 349/1926", false, false⟩,
  ⟨.deutschland, .zeugnisse, 10009729, "BGBl. Nr. 308/1990", false, false⟩,
  ⟨.deutschland, .zeugnisse, 10009839, "BGBl. Nr. 547/1992", true, false⟩,
  ⟨.deutschland, .zeugnisse, 10009947, "BGBl. Nr. 465/1994", true, false⟩,
  ⟨.deutschland, .zeugnisse, 10009968, "BGBl. Nr. 534/1995", true, false⟩,
  ⟨.deutschland, .zeugnisse, 20003247, "BGBl. III Nr. 6/2004", false, false⟩,
  ⟨.deutschland, .zeugnisse, 20004780, "BGBl. III Nr. 18/1997", true, false⟩,
  ⟨.deutschland, .zeugnisse, 20004781, "BGBl. III Nr. 152/1999", true, false⟩,
  ⟨.deutschland, .zeugnisse, 20004861, "BGBl. III Nr. 125/2006", true, false⟩,
  ⟨.deutschland, .zeugnisse, 20005712, "BGBl. III Nr. 2/2008", true, false⟩,
  ⟨.finnland, .kultur, 10009481, "BGBl. Nr. 213/1979", false, false⟩,
  ⟨.finnland, .zeugnisse, 10009306, "BGBl. Nr. 3/1969", false, false⟩,
  ⟨.frankreich, .film, 10010055, "BGBl. III Nr. 163/1997", false, false⟩,
  ⟨.frankreich, .kultur, 10009202, "BGBl. Nr. 275/1936", false, false⟩,
  ⟨.frankreich, .kultur, 10009214, "BGBl. Nr. 220/1947", false, false⟩,
  ⟨.frankreich, .kultur, 10009495, "BGBl. Nr. 170/1980", false, false⟩,
  ⟨.frankreich, .schulen, 10009528, "BGBl. Nr. 44/1983", false, false⟩,
  ⟨.frankreich, .schulen, 10009943, "BGBl. Nr. 256/1994", true, false⟩,
  ⟨.frankreich, .zeugnisse, 10009536, "BGBl. Nr. 304/1983", false, false⟩,
  ⟨.guatemala, .kultur, 10009682, "BGBl. Nr. 524/1989", false, false⟩,
  ⟨.heiligerStuhlVatikan, .schulen, 10009263, "BGBl. Nr. 273/1962", false, false⟩,
  ⟨.indien, .wissenschaft, 20005943, "BGBl. III Nr. 106/2008", false, false⟩,
  ⟨.indonesien, .kultur, 10009412, "BGBl. Nr. 271/1976", false, false⟩,
  ⟨.israel, .film, 20009459, "BGBl. III Nr. 8/2016", false, false⟩,
  ⟨.israel, .kulturgut, 20011487, "BGBl. III Nr. 35/2021", false, false⟩,
  ⟨.israel, .wissenschaft, 10009987, "BGBl. Nr. 553/1995", false, false⟩,
  ⟨.italien, .film, 10009297, "BGBl. Nr. 197/1968", false, false⟩,
  ⟨.italien, .kultur, 10009228, "BGBl. Nr. 270/1954", false, false⟩,
  ⟨.italien, .kultur, 10009400, "BGBl. Nr. 612/1975", true, false⟩,
  ⟨.italien, .schulen, 10009539, "BGBl. Nr. 423/1983", false, false⟩,
  ⟨.italien, .schulen, 10009612, "BGBl. Nr. 3/1986", false, false⟩,
  ⟨.italien, .zeugnisse, 10009235, "BGBl. Nr. 87/1956", false, false⟩,
  ⟨.italien, .zeugnisse, 10009239, "BGBl. Nr. 22/1957", false, false⟩,
  ⟨.italien, .zeugnisse, 10009379, "BGBl. Nr. 491/1974", true, false⟩,
  ⟨.italien, .zeugnisse, 10009448, "BGBl. Nr. 360/1977", true, false⟩,
  ⟨.italien, .zeugnisse, 10009488, "BGBl. Nr. 306/1979", true, false⟩,
  ⟨.italien, .zeugnisse, 10009516, "BGBl. Nr. 448/1982", true, false⟩,
  ⟨.italien, .zeugnisse, 10009517, "BGBl. Nr. 449/1982", false, false⟩,
  ⟨.italien, .zeugnisse, 10009719, "BGBl. Nr. 304/1990", true, false⟩,
  ⟨.italien, .zeugnisse, 10010031, "BGBl. III Nr. 208/1997", false, false⟩,
  ⟨.italien, .zeugnisse, 20001209, "BGBl. III Nr. 45/2001", true, false⟩,
  ⟨.italien, .zeugnisse, 20002787, "BGBl. III Nr. 58/2003", true, false⟩,
  ⟨.italien, .zeugnisse, 20006165, "BGBl. III Nr. 177/2008", false, false⟩,
  ⟨.jugoslawien, .kultur, 10009262, "BGBl. Nr. 194/1962", false, false⟩,
  ⟨.jugoslawien, .kultur, 10009355, "BGBl. Nr. 436/1973", false, false⟩,
  ⟨.jugoslawien, .kultur, 10009395, "BGBl. Nr. 424/1975", false, false⟩,
  ⟨.jugoslawien, .zeugnisse, 10009427, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.jugoslawien, .zeugnisse, 10009506, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.kanada, .film, 20004168, "BGBl. III Nr. 85/2005", false, false⟩,
  ⟨.kosovo, .kultur, 20009814, "BGBl. III Nr. 24/2017", false, false⟩,
  ⟨.kosovo, .zeugnisse, 20007147, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.kosovo, .zeugnisse, 20007150, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.kroatien, .kultur, 10009267, "BGBl. Nr. 194/1962", false, false⟩,
  ⟨.kroatien, .kultur, 20004298, "BGBl. III Nr. 177/2005", false, false⟩,
  ⟨.kroatien, .wissenschaft, 20002877, "BGBl. III Nr. 93/2003", false, false⟩,
  ⟨.kroatien, .zeugnisse, 10009423, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.kroatien, .zeugnisse, 10009499, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.liechtenstein, .schulen, 10009507, "BGBl. Nr. 528/1980", false, false⟩,
  ⟨.liechtenstein, .zeugnisse, 20010060, "BGBl. III Nr. 207/2017", false, false⟩,
  ⟨.luxemburg, .film, 20005422, "BGBl. III Nr. 86/2007", false, false⟩,
  ⟨.luxemburg, .kultur, 10009342, "BGBl. Nr. 372/1972", false, false⟩,
  ⟨.luxemburg, .schulen, 10009449, "BGBl. Nr. 303/1977", false, false⟩,
  ⟨.mexiko, .kultur, 10009396, "BGBl. Nr. 611/1975", false, false⟩,
  ⟨.mongolei, .zeugnisse, 20005813, "BGBl. III Nr. 66/2008", false, false⟩,
  ⟨.montenegro, .kultur, 20005554, "BGBl. Nr. 436/1973", false, false⟩,
  ⟨.montenegro, .wissenschaft, 20006901, "BGBl. III Nr. 81/2010", false, false⟩,
  ⟨.montenegro, .zeugnisse, 20005560, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.montenegro, .zeugnisse, 20005562, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.niederlande, .zeugnisse, 10009613, "BGBl. Nr. 662/1986", false, false⟩,
  ⟨.nordmazedonien, .kultur, 20007362, "BGBl. III Nr. 111/2011", false, false⟩,
  ⟨.nordmazedonien, .wissenschaft, 20006029, "BGBl. III Nr. 139/2008", false, false⟩,
  ⟨.nordmazedonien, .zeugnisse, 10009442, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.nordmazedonien, .zeugnisse, 10009508, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.norwegen, .kultur, 10009351, "BGBl. Nr. 131/1973", false, false⟩,
  ⟨.norwegen, .kultur, 10009510, "BGBl. Nr. 147/1981", false, false⟩,
  ⟨.polen, .kultur, 10009353, "BGBl. Nr. 434/1973", false, false⟩,
  ⟨.polen, .kulturgut, 10009193, "BGBl. Nr. 165/1933", false, false⟩,
  ⟨.polen, .zeugnisse, 10009991, "BGBl. Nr. 759/1995", false, false⟩,
  ⟨.portugal, .kultur, 10009549, "BGBl. Nr. 230/1984", false, false⟩,
  ⟨.portugal, .zeugnisse, 10009585, "BGBl. Nr. 328/1985", false, false⟩,
  ⟨.rumaenien, .kultur, 10009352, "BGBl. Nr. 140/1973", false, false⟩,
  ⟨.rumaenien, .kultur, 10009394, "BGBl. Nr. 247/1975", true, false⟩,
  ⟨.rumaenien, .wissenschaft, 10009414, "BGBl. Nr. 622/1976", false, false⟩,
  ⟨.rumaenien, .zeugnisse, 10009504, "BGBl. Nr. 309/1980", false, false⟩,
  ⟨.russland, .kultur, 10009749, "BGBl. Nr. 544/1990", false, false⟩,
  ⟨.russland, .kultur, 20000092, "BGBl. III Nr. 179/1999", false, false⟩,
  ⟨.russland, .kulturgut, 20008494, "BGBl. III Nr. 166/2013", false, false⟩,
  ⟨.russland, .kulturgut, 20011800, "BGBl. III Nr. 194/2021", false, false⟩,
  ⟨.russland, .wissenschaft, 20007800, "BGBl. III Nr. 70/2012", false, false⟩,
  ⟨.schweiz, .zeugnisse, 10009926, "BGBl. Nr. 678/1994", false, false⟩,
  ⟨.serbien, .wissenschaft, 20007249, "BGBl. III Nr. 56/2011", false, false⟩,
  ⟨.slowakei, .kultur, 10009268, "BGBl. Nr. 192/1962", false, false⟩,
  ⟨.slowakei, .kultur, 20000946, "BGBl. III Nr. 170/2000", false, false⟩,
  ⟨.slowakei, .wissenschaft, 10009581, "BGBl. Nr. 52/1985", false, false⟩,
  ⟨.slowakei, .wissenschaft, 10009885, "BGBl. Nr. 123/1993", false, false⟩,
  ⟨.slowakei, .wissenschaft, 20003694, "BGBl. III Nr. 130/2004", false, false⟩,
  ⟨.slowenien, .kultur, 20001956, "BGBl. III Nr. 90/2002", false, false⟩,
  ⟨.slowenien, .wissenschaft, 10010156, "BGBl. III Nr. 118/1999", false, false⟩,
  ⟨.slowenien, .zeugnisse, 10009422, "BGBl. Nr. 479/1976", false, false⟩,
  ⟨.slowenien, .zeugnisse, 10009498, "BGBl. Nr. 428/1980", false, false⟩,
  ⟨.sowjetunionUdssr, .kultur, 10009302, "BGBl. Nr. 319/1969", false, false⟩,
  ⟨.sowjetunionUdssr, .wissenschaft, 10001019, "BGBl. Nr. 113/1989", false, false⟩,
  ⟨.spanien, .film, 20008520, "BGBl. III Nr. 188/2013", false, false⟩,
  ⟨.spanien, .kultur, 10009413, "BGBl. Nr. 480/1976", false, false⟩,
  ⟨.spanien, .wissenschaft, 10009550, "BGBl. Nr. 240/1984", false, false⟩,
  ⟨.spanien, .zeugnisse, 10009705, "BGBl. Nr. 17/1990", false, false⟩,
  ⟨.suedkorea, .kultur, 20012032, "BGBl. III Nr. 148/2022", false, false⟩,
  ⟨.tschechien, .kultur, 10009272, "BGBl. Nr. 192/1962", false, false⟩,
  ⟨.tschechien, .kultur, 20006333, "BGBl. III Nr. 38/2009", false, false⟩,
  ⟨.tschechien, .wissenschaft, 10009594, "BGBl. Nr. 52/1985", false, false⟩,
  ⟨.tunesien, .kultur, 10009653, "BGBl. Nr. 534/1988", false, false⟩,
  ⟨.ukraine, .kultur, 20010751, "BGBl. III Nr. 129/2019", false, false⟩,
  ⟨.ukraine, .wissenschaft, 20003786, "BGBl. III Nr. 135/2004", false, false⟩,
  ⟨.ungarn, .kultur, 10009200, "BGBl. Nr. 368/1935", false, false⟩,
  ⟨.ungarn, .kultur, 10009444, "BGBl. Nr. 519/1977", false, false⟩,
  ⟨.ungarn, .wissenschaft, 10009341, "BGBl. Nr. 111/1972", false, false⟩,
  ⟨.ungarn, .zeugnisse, 10009556, "BGBl. Nr. 318/1984", false, false⟩,
  ⟨.ungarn, .zeugnisse, 10009956, "BGBl. Nr. 849/1994", false, false⟩,
  ⟨.ungarn, .zeugnisse, 10010074, "BGBl. III Nr. 114/1998", false, false⟩,
  ⟨.ungarn, .zeugnisse, 10010150, "BGBl. III Nr. 91/1999", true, false⟩,
  ⟨.usa, .kultur, 10009274, "BGBl. Nr. 213/1963", false, false⟩,
  ⟨.usa, .schulen, 10009774, "BGBl. Nr. 665/1991", false, false⟩,
  ⟨.vereinigtesKoenigreich, .kultur, 10009227, "BGBl. Nr. 60/1953", false, false⟩
]

end AustrianLawLean.Gruppen.Kulturvertraege
