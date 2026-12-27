/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Rechtshilfevertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | australien
  | bahamas
  | belgien
  | bosnienUndHerzegowina
  | brasilien
  | bulgarien
  | bundesrepublikJugoslawien
  | daenemark
  | deutschland
  | estland
  | finnland
  | frankreich
  | griechenland
  | israel
  | italien
  | jugoslawien
  | kanada
  | kosovo
  | kroatien
  | kuba
  | liechtenstein
  | luxemburg
  | montenegro
  | niederlande
  | nordmazedonien
  | norwegen
  | polen
  | rumaenien
  | russland
  | schweden
  | schweiz
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | tadschikistan
  | tansania
  | thailand
  | tschechien
  | tunesien
  | tuerkei
  | ukraine
  | ungarn
  | usa
  | vereinigtesKoenigreich
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Rechtshilfe und Auslieferung“. -/
inductive Art where
  | rechtshilfeStraf
  | auslieferung
  | ueberstellung
  | zivil
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `zusatz`: ergänzt ein Europäisches oder das Haager Übereinkommen. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  zusatz : Bool
  deriving DecidableEq, Repr

/-- Die 170 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.australien, .auslieferung, 10002312, "BGBl. Nr. 718/1974", false⟩,
  ⟨.australien, .auslieferung, 10002753, "BGBl. Nr. 661/1986", false⟩,
  ⟨.australien, .rechtshilfeStraf, 10002972, "BGBl. Nr. 659/1990", false⟩,
  ⟨.bahamas, .auslieferung, 10002535, "BGBl. Nr. 125/1981", false⟩,
  ⟨.belgien, .auslieferung, 10001993, "BGBl. Nr. 56/1960", false⟩,
  ⟨.belgien, .zivil, 10001996, "BGBl. Nr. 141/1960", false⟩,
  ⟨.belgien, .zivil, 10002014, "BGBl. Nr. 287/1961", false⟩,
  ⟨.belgien, .zivil, 10002348, "BGBl. Nr. 385/1975", false⟩,
  ⟨.belgien, .zivil, 10003578, "BGBl. III Nr. 115/1998", true⟩,
  ⟨.bosnienUndHerzegowina, .auslieferung, 20012200, "BGBl. Nr. 546/1983", false⟩,
  ⟨.bosnienUndHerzegowina, .rechtshilfeStraf, 20012198, "BGBl. Nr. 542/1983", false⟩,
  ⟨.bosnienUndHerzegowina, .ueberstellung, 20012202, "BGBl. Nr. 547/1983", false⟩,
  ⟨.bosnienUndHerzegowina, .zivil, 20012191, "BGBl. Nr. 224/1955", false⟩,
  ⟨.bosnienUndHerzegowina, .zivil, 20012194, "BGBl. Nr. 115/1961", false⟩,
  ⟨.bosnienUndHerzegowina, .zivil, 20012197, "BGBl. Nr. 310/1962", false⟩,
  ⟨.brasilien, .auslieferung, 20012575, "BGBl. III Nr. 60/2024", false⟩,
  ⟨.bulgarien, .zivil, 10002148, "BGBl. Nr. 268/1969", false⟩,
  ⟨.bundesrepublikJugoslawien, .auslieferung, 10002598, "BGBl. Nr. 546/1983", false⟩,
  ⟨.bundesrepublikJugoslawien, .rechtshilfeStraf, 10002599, "BGBl. Nr. 542/1983", false⟩,
  ⟨.bundesrepublikJugoslawien, .ueberstellung, 10002600, "BGBl. Nr. 547/1983", false⟩,
  ⟨.bundesrepublikJugoslawien, .zivil, 10001932, "BGBl. Nr. 224/1955", false⟩,
  ⟨.bundesrepublikJugoslawien, .zivil, 10002005, "BGBl. Nr. 115/1961", false⟩,
  ⟨.bundesrepublikJugoslawien, .zivil, 10002026, "BGBl. Nr. 310/1962", false⟩,
  ⟨.daenemark, .zivil, 10002525, "BGBl. Nr. 41/1981", true⟩,
  ⟨.daenemark, .zivil, 10005275, "BGBl. Nr. 241/1964", false⟩,
  ⟨.deutschland, .rechtshilfeStraf, 10002399, "BGBl. Nr. 36/1977", true⟩,
  ⟨.deutschland, .zivil, 10000645, "BGBl. Nr. 120/1979", false⟩,
  ⟨.deutschland, .zivil, 10001757, "BGBl. Nr. 139/1924", false⟩,
  ⟨.deutschland, .zivil, 10001991, "BGBl. Nr. 27/1960", true⟩,
  ⟨.deutschland, .zivil, 10001995, "BGBl. Nr. 105/1960", false⟩,
  ⟨.deutschland, .zivil, 10002694, "BGBl. Nr. 233/1985", false⟩,
  ⟨.deutschland, .zivil, 10005513, "BGBl. Nr. 127/1982", false⟩,
  ⟨.estland, .auslieferung, 10001772, "BGBl. Nr. 158/1928", false⟩,
  ⟨.estland, .rechtshilfeStraf, 10001772, "BGBl. Nr. 158/1928", false⟩,
  ⟨.finnland, .zivil, 10002850, "BGBl. Nr. 244/1988", true⟩,
  ⟨.finnland, .zivil, 10002861, "BGBl. Nr. 118/1988", false⟩,
  ⟨.frankreich, .rechtshilfeStraf, 10002697, "BGBl. Nr. 331/1985", true⟩,
  ⟨.frankreich, .zivil, 10002099, "BGBl. Nr. 288/1967", false⟩,
  ⟨.frankreich, .zivil, 10002495, "BGBl. Nr. 236/1980", true⟩,
  ⟨.frankreich, .zivil, 10002507, "BGBl. Nr. 237/1980", false⟩,
  ⟨.frankreich, .zivil, 10005179, "RGBl. Nr. 2/1893", false⟩,
  ⟨.griechenland, .zivil, 10002208, "BGBl. Nr. 2/1971", false⟩,
  ⟨.israel, .rechtshilfeStraf, 10002581, "BGBl. Nr. 226/1982", true⟩,
  ⟨.israel, .rechtshilfeStraf, 20002942, "BGBl. Nr. 348/1968", false⟩,
  ⟨.israel, .zivil, 10002121, "BGBl. Nr. 349/1968", false⟩,
  ⟨.israel, .zivil, 10002572, "BGBl. Nr. 225/1982", true⟩,
  ⟨.italien, .rechtshilfeStraf, 10002400, "BGBl. Nr. 558/1977", true⟩,
  ⟨.italien, .zivil, 10002313, "BGBl. Nr. 521/1974", false⟩,
  ⟨.italien, .zivil, 10002394, "BGBl. Nr. 433/1977", true⟩,
  ⟨.italien, .zivil, 10002883, "BGBl. Nr. 472/1989", false⟩,
  ⟨.italien, .zivil, 10002925, "BGBl. Nr. 44/1990", false⟩,
  ⟨.italien, .zivil, 10005802, "BGBl. Nr. 126/1992", false⟩,
  ⟨.jugoslawien, .auslieferung, 10002633, "BGBl. Nr. 546/1983", false⟩,
  ⟨.jugoslawien, .rechtshilfeStraf, 10002632, "BGBl. Nr. 542/1983", false⟩,
  ⟨.jugoslawien, .ueberstellung, 10002637, "BGBl. Nr. 547/1983", false⟩,
  ⟨.jugoslawien, .zivil, 10001938, "BGBl. Nr. 224/1955", false⟩,
  ⟨.jugoslawien, .zivil, 10002006, "BGBl. Nr. 115/1961", false⟩,
  ⟨.jugoslawien, .zivil, 10002038, "BGBl. Nr. 310/1962", false⟩,
  ⟨.kanada, .auslieferung, 20000925, "BGBl. III Nr. 159/2000", false⟩,
  ⟨.kanada, .rechtshilfeStraf, 10003492, "BGBl. III Nr. 185/1997", false⟩,
  ⟨.kosovo, .auslieferung, 20007151, "BGBl. Nr. 546/1983", false⟩,
  ⟨.kosovo, .rechtshilfeStraf, 20007157, "BGBl. Nr. 542/1983", false⟩,
  ⟨.kosovo, .ueberstellung, 20007139, "BGBl. Nr. 547/1983", false⟩,
  ⟨.kosovo, .zivil, 20007133, "BGBl. Nr. 310/1962", false⟩,
  ⟨.kosovo, .zivil, 20007146, "BGBl. Nr. 224/1955", false⟩,
  ⟨.kosovo, .zivil, 20007158, "BGBl. Nr. 115/1961", false⟩,
  ⟨.kroatien, .auslieferung, 10002625, "BGBl. Nr. 546/1983", false⟩,
  ⟨.kroatien, .rechtshilfeStraf, 10002623, "BGBl. Nr. 542/1983", false⟩,
  ⟨.kroatien, .rechtshilfeStraf, 20006374, "BGBl. III Nr. 67/2009", true⟩,
  ⟨.kroatien, .ueberstellung, 10002627, "BGBl. Nr. 547/1983", false⟩,
  ⟨.kroatien, .zivil, 10001937, "BGBl. Nr. 224/1955", false⟩,
  ⟨.kroatien, .zivil, 10002012, "BGBl. Nr. 115/1961", false⟩,
  ⟨.kroatien, .zivil, 10002035, "BGBl. Nr. 310/1962", false⟩,
  ⟨.kuba, .ueberstellung, 20001588, "BGBl. III Nr. 203/2001", false⟩,
  ⟨.liechtenstein, .auslieferung, 10002634, "BGBl. Nr. 353/1983", true⟩,
  ⟨.liechtenstein, .rechtshilfeStraf, 10002615, "BGBl. Nr. 352/1983", true⟩,
  ⟨.liechtenstein, .zivil, 10001951, "BGBl. Nr. 213/1956", false⟩,
  ⟨.liechtenstein, .zivil, 10001953, "BGBl. Nr. 99/1968", false⟩,
  ⟨.liechtenstein, .zivil, 10001954, "BGBl. Nr. 212/1956", false⟩,
  ⟨.liechtenstein, .zivil, 10002345, "BGBl. Nr. 114/1975", false⟩,
  ⟨.liechtenstein, .zivil, 10005186, "BGBl. Nr. 118/1922", false⟩,
  ⟨.luxemburg, .zivil, 10002341, "BGBl. Nr. 217/1975", true⟩,
  ⟨.luxemburg, .zivil, 10002346, "BGBl. Nr. 610/1975", false⟩,
  ⟨.luxemburg, .zivil, 10005490, "BGBl. Nr. 112/1981", false⟩,
  ⟨.montenegro, .auslieferung, 20005567, "BGBl. Nr. 546/1983", false⟩,
  ⟨.montenegro, .rechtshilfeStraf, 20005565, "BGBl. Nr. 542/1983", false⟩,
  ⟨.montenegro, .ueberstellung, 20005563, "BGBl. Nr. 547/1983", false⟩,
  ⟨.montenegro, .zivil, 20005547, "BGBl. Nr. 224/1955", false⟩,
  ⟨.montenegro, .zivil, 20005552, "BGBl. Nr. 115/1961", false⟩,
  ⟨.montenegro, .zivil, 20005553, "BGBl. Nr. 310/1962", false⟩,
  ⟨.niederlande, .auslieferung, 10003358, "BGBl. Nr. 847/1995", true⟩,
  ⟨.niederlande, .zivil, 10002072, "BGBl. Nr. 267/1965", true⟩,
  ⟨.niederlande, .zivil, 10002083, "BGBl. Nr. 37/1966", false⟩,
  ⟨.nordmazedonien, .auslieferung, 10002652, "BGBl. Nr. 546/1983", false⟩,
  ⟨.nordmazedonien, .rechtshilfeStraf, 10002651, "BGBl. Nr. 542/1983", false⟩,
  ⟨.nordmazedonien, .ueberstellung, 10002653, "BGBl. Nr. 547/1983", false⟩,
  ⟨.nordmazedonien, .zivil, 10001944, "BGBl. Nr. 224/1955", false⟩,
  ⟨.nordmazedonien, .zivil, 10002022, "BGBl. Nr. 115/1961", false⟩,
  ⟨.nordmazedonien, .zivil, 10002042, "BGBl. Nr. 310/1962", false⟩,
  ⟨.norwegen, .zivil, 10002712, "BGBl. Nr. 455/1985", true⟩,
  ⟨.norwegen, .zivil, 10002715, "BGBl. Nr. 406/1985", false⟩,
  ⟨.norwegen, .zivil, 10005188, "BGBl. Nr. 52/1925", false⟩,
  ⟨.polen, .auslieferung, 10002503, "BGBl. Nr. 146/1980", false⟩,
  ⟨.polen, .rechtshilfeStraf, 10002502, "BGBl. Nr. 145/1980", false⟩,
  ⟨.polen, .rechtshilfeStraf, 20003994, "BGBl. III Nr. 39/2005", true⟩,
  ⟨.polen, .ueberstellung, 10002999, "BGBl. Nr. 44/1991", false⟩,
  ⟨.polen, .zivil, 10002304, "BGBl. Nr. 79/1974", false⟩,
  ⟨.polen, .zivil, 10002311, "BGBl. Nr. 79/1974", false⟩,
  ⟨.polen, .zivil, 10002980, "BGBl. Nr. 189/1991", false⟩,
  ⟨.rumaenien, .zivil, 10002147, "BGBl. Nr. 112/1969", false⟩,
  ⟨.rumaenien, .zivil, 10002303, "BGBl. Nr. 123/1974", false⟩,
  ⟨.russland, .zivil, 10002235, "BGBl. Nr. 112/1972", false⟩,
  ⟨.schweden, .zivil, 10002635, "BGBl. Nr. 555/1983", true⟩,
  ⟨.schweden, .zivil, 10002638, "BGBl. Nr. 556/1983", false⟩,
  ⟨.schweiz, .auslieferung, 10002309, "BGBl. Nr. 717/1974", true⟩,
  ⟨.schweiz, .rechtshilfeStraf, 10002308, "BGBl. Nr. 716/1974", true⟩,
  ⟨.schweiz, .zivil, 10000721, "BGBl. Nr. 424/1981", false⟩,
  ⟨.schweiz, .zivil, 10001738, "RGBl. Nr. 340/1917", false⟩,
  ⟨.schweiz, .zivil, 10002036, "BGBl. Nr. 125/1962", false⟩,
  ⟨.schweiz, .zivil, 10002146, "BGBl. Nr. 354/1969", true⟩,
  ⟨.schweiz, .zivil, 10005269, "BGBl. Nr. 320/1962", false⟩,
  ⟨.slowakei, .auslieferung, 10003380, "BGBl. Nr. 27/1996", true⟩,
  ⟨.slowakei, .rechtshilfeStraf, 10003381, "BGBl. Nr. 28/1996", true⟩,
  ⟨.slowakei, .ueberstellung, 10003027, "BGBl. Nr. 54/1992", false⟩,
  ⟨.slowakei, .zivil, 10002027, "BGBl. Nr. 309/1962", false⟩,
  ⟨.slowenien, .auslieferung, 10002624, "BGBl. Nr. 546/1983", false⟩,
  ⟨.slowenien, .rechtshilfeStraf, 10002622, "BGBl. Nr. 542/1983", false⟩,
  ⟨.slowenien, .ueberstellung, 10002626, "BGBl. Nr. 547/1983", false⟩,
  ⟨.slowenien, .zivil, 10001936, "BGBl. Nr. 224/1955", false⟩,
  ⟨.slowenien, .zivil, 10002011, "BGBl. Nr. 115/1961", false⟩,
  ⟨.slowenien, .zivil, 10002034, "BGBl. Nr. 310/1962", false⟩,
  ⟨.sowjetunionUdssr, .zivil, 10002231, "BGBl. Nr. 112/1972", false⟩,
  ⟨.spanien, .zivil, 10002526, "BGBl. Nr. 280/1981", true⟩,
  ⟨.spanien, .zivil, 10002714, "BGBl. Nr. 373/1985", false⟩,
  ⟨.tadschikistan, .zivil, 10002221, "BGBl. Nr. 112/1972", false⟩,
  ⟨.tansania, .zivil, 10002496, "BGBl. Nr. 222/1980", false⟩,
  ⟨.thailand, .ueberstellung, 10003249, "BGBl. Nr. 443/1994", false⟩,
  ⟨.tschechien, .auslieferung, 10003349, "BGBl. Nr. 745/1995", true⟩,
  ⟨.tschechien, .rechtshilfeStraf, 10003348, "BGBl. Nr. 744/1995", true⟩,
  ⟨.tschechien, .rechtshilfeStraf, 20004858, "BGBl. III Nr. 121/2006", true⟩,
  ⟨.tschechien, .ueberstellung, 10003082, "BGBl. Nr. 54/1992", false⟩,
  ⟨.tschechien, .zivil, 10002043, "BGBl. Nr. 309/1962", false⟩,
  ⟨.tunesien, .zivil, 10002498, "BGBl. Nr. 304/1980", false⟩,
  ⟨.tunesien, .zivil, 10002499, "BGBl. Nr. 305/1980", false⟩,
  ⟨.tuerkei, .zivil, 10003064, "BGBl. Nr. 570/1992", true⟩,
  ⟨.tuerkei, .zivil, 10003065, "BGBl. Nr. 571/1992", false⟩,
  ⟨.tuerkei, .zivil, 10003279, "BGBl. Nr. 949/1994", false⟩,
  ⟨.tuerkei, .zivil, 10005199, "BGBl. Nr. 343/1932", false⟩,
  ⟨.ukraine, .zivil, 10002236, "BGBl. Nr. 112/1972", false⟩,
  ⟨.ungarn, .auslieferung, 10002370, "BGBl. Nr. 340/1976", false⟩,
  ⟨.ungarn, .auslieferung, 10003262, "BGBl. Nr. 802/1994", true⟩,
  ⟨.ungarn, .rechtshilfeStraf, 10002369, "BGBl. Nr. 339/1976", false⟩,
  ⟨.ungarn, .rechtshilfeStraf, 10003261, "BGBl. Nr. 801/1994", true⟩,
  ⟨.ungarn, .ueberstellung, 10002751, "BGBl. Nr. 535/1986", false⟩,
  ⟨.ungarn, .zivil, 10002095, "BGBl. Nr. 306/1967", false⟩,
  ⟨.ungarn, .zivil, 10002097, "BGBl. Nr. 305/1967", false⟩,
  ⟨.usa, .auslieferung, 20000118, "BGBl. III Nr. 216/1999", false⟩,
  ⟨.usa, .auslieferung, 20006722, "BGBl. III Nr. 5/2010", false⟩,
  ⟨.usa, .rechtshilfeStraf, 10003596, "BGBl. III Nr. 107/1998", false⟩,
  ⟨.usa, .rechtshilfeStraf, 10005117, "BGBl. III Nr. 50/1998", false⟩,
  ⟨.usa, .rechtshilfeStraf, 20006724, "BGBl. III Nr. 7/2010", false⟩,
  ⟨.vereinigtesKoenigreich, .auslieferung, 10002184, "BGBl. Nr. 168/1970", false⟩,
  ⟨.vereinigtesKoenigreich, .auslieferung, 10002187, "BGBl. Nr. 169/1970", false⟩,
  ⟨.vereinigtesKoenigreich, .auslieferung, 10002238, "BGBl. Nr. 354/1972", false⟩,
  ⟨.vereinigtesKoenigreich, .rechtshilfeStraf, 20001800, "BGBl. III Nr. 22/2002", true⟩,
  ⟨.vereinigtesKoenigreich, .rechtshilfeStraf, 20003616, "BGBl. III Nr. 107/2004", true⟩,
  ⟨.vereinigtesKoenigreich, .rechtshilfeStraf, 20011572, "BGBl. III Nr. 97/2021", true⟩,
  ⟨.vereinigtesKoenigreich, .zivil, 10001803, "BGBl. Nr. 45/1932", false⟩,
  ⟨.vereinigtesKoenigreich, .zivil, 10002037, "BGBl. Nr. 224/1962", false⟩,
  ⟨.vereinigtesKoenigreich, .zivil, 10002209, "BGBl. Nr. 453/1971", false⟩
]

end AustrianLawLean.Gruppen.Rechtshilfevertraege
