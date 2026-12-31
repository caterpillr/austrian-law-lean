import AustrianLawLean.Grundlagen.Datum

/-!
# Anlage 1 der NÖ Wohnbeihilfenverordnung 1990: Tabelle des zumutbaren Aufwands zum Wohnen (§ 3 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Wohnbeihilfenverordnung 1990 (Gesetzesnummer `20000784`), Anlage 1,
Dokument `LNO40007483`, Stand 31. Dezember 2026. Aus dem RIS-Text erzeugt (Erzeugerskript nicht eingecheckt); nicht von Hand ändern.

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 1990 (§ 6). Das RIS weist die Anlage 1 erst ab 1. Jänner 2015 in dieser Fassung aus (Beträge in Euro); für Stichtage davor gibt `tabelleAm` `none`. Die Funktionen in
`AustrianLawLean.NOeWBV1990.Wohnbeihilfe` geben für einen Stichtag vor diesem Tag `none`.

Jeder Block: Einkommensspannen in Cent (von, bis) und 11 Zeilen (1 bis 11 Personen). Die Zellen: ein Betrag in Cent,
„-“ (kein Aufwand zum Wohnen zumutbar) oder „*“ (gesamter Aufwand zum Wohnen zumutbar). Die Fußnote „o)“ (weitere Person)
ist nicht übernommen; für mehr als elf Personen gibt das Modell `none`.
-/

namespace AustrianLawLean.NOeWBV1990

open AustrianLawLean.Grundlagen (Datum)

/-- Ein Feld der Tabelle: ein Betrag in Cent, „-“ (kein Aufwand zum Wohnen zumutbar) oder „*“ (gesamter Aufwand zumutbar). -/
inductive Zelle where
  /-- Zumutbarer Aufwand in Cent (Tabellenwert vor der Minderung des § 3 Abs 2). -/
  | betrag (cents : Nat)
  /-- „-“: kein Aufwand zum Wohnen zumutbar. -/
  | keinAufwand
  /-- „*“: gesamter Aufwand zum Wohnen zumutbar. -/
  | gesamt
  deriving DecidableEq, Repr

/-- Ein Block der Tabelle: Einkommensspannen (von, bis) in Cent, je Zeile 1 bis 11 Personen. -/
structure Block where
  /-- Spannen des monatlichen Haushaltseinkommens in Cent, je Spalte. -/
  spalten : List (Nat × Nat)
  /-- Zeile `k` gilt für `k` Personen im Haushalt; die Werte stehen in der Reihenfolge der Spalten. -/
  zeilen : List (List Zelle)

/-- Die Tabelle der Anlage 1 in Blöcken (ein Block je Seite des Textes). -/
def tabelle : List Block := [
  { spalten := [(43974, 47970), (47971, 51967), (51968, 55964), (55965, 59961), (59962, 63958), (63959, 67955), (67956, 71952), (71953, 75949), (75950, 79946), (79947, 83943)],
    zeilen := [
      [.betrag 440, .betrag 959, .betrag 1559, .betrag 2239, .betrag 2998, .betrag 3838, .betrag 4757, .betrag 5756, .betrag 6836, .betrag 7995],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .betrag 760, .betrag 1599],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand]
    ] },
  { spalten := [(83944, 87940), (87941, 91937), (91938, 95934), (95935, 99931), (99932, 103928), (103929, 107925), (107926, 111922), (111923, 115919), (115920, 119916)],
    zeilen := [
      [.betrag 9234, .betrag 10553, .betrag 11952, .betrag 13431, .betrag 14990, .betrag 16629, .betrag 18347, .betrag 20146, .betrag 22025],
      [.betrag 2518, .betrag 3518, .betrag 4597, .betrag 5756, .betrag 6995, .betrag 8314, .betrag 9713, .betrag 11192, .betrag 12751],
      [.betrag 839, .betrag 1759, .betrag 2758, .betrag 3837, .betrag 4997, .betrag 6236, .betrag 7555, .betrag 8954, .betrag 10433],
      [.keinAufwand, .keinAufwand, .betrag 919, .betrag 1919, .betrag 2998, .betrag 4157, .betrag 5396, .betrag 6715, .betrag 8114],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .betrag 999, .betrag 2079, .betrag 3238, .betrag 4477, .betrag 5796],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .betrag 1079, .betrag 2238, .betrag 3478],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .betrag 1159],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand]
    ] },
  { spalten := [(119917, 123913), (123914, 127910), (127911, 131907), (131908, 135904), (135905, 139901), (139902, 143898), (143899, 147895), (147896, 151892), (151893, 155889)],
    zeilen := [
      [.betrag 23983, .betrag 26022, .betrag 28140, .betrag 30339, .betrag 32617, .betrag 34976, .betrag 37414, .betrag 39932, .betrag 42530],
      [.betrag 14390, .betrag 16109, .betrag 17908, .betrag 19786, .betrag 21745, .betrag 23783, .betrag 25902, .betrag 28100, .betrag 30379],
      [.betrag 11992, .betrag 13631, .betrag 15349, .betrag 17148, .betrag 19027, .betrag 20985, .betrag 23024, .betrag 25142, .betrag 27341],
      [.betrag 9593, .betrag 11152, .betrag 12791, .betrag 14510, .betrag 16309, .betrag 18187, .betrag 20146, .betrag 22184, .betrag 24303],
      [.betrag 7195, .betrag 8674, .betrag 10233, .betrag 11872, .betrag 13591, .betrag 15389, .betrag 17268, .betrag 19226, .betrag 21265],
      [.betrag 4797, .betrag 6196, .betrag 7675, .betrag 9234, .betrag 10872, .betrag 12591, .betrag 14390, .betrag 16269, .betrag 18227],
      [.betrag 2398, .betrag 3717, .betrag 5116, .betrag 6595, .betrag 8154, .betrag 9793, .betrag 11512, .betrag 13311, .betrag 15189],
      [.keinAufwand, .betrag 1239, .betrag 2558, .betrag 3957, .betrag 5436, .betrag 6995, .betrag 8634, .betrag 10353, .betrag 12151],
      [.keinAufwand, .keinAufwand, .keinAufwand, .betrag 1319, .betrag 2718, .betrag 4197, .betrag 5756, .betrag 7395, .betrag 9114],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .betrag 1399, .betrag 2878, .betrag 4437, .betrag 6076],
      [.keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .keinAufwand, .betrag 1479, .betrag 3038]
    ] },
  { spalten := [(155890, 159886), (159887, 163883), (163884, 167880), (167881, 171877), (171878, 175874), (175875, 179871), (179872, 183868), (183869, 187865), (187866, 191862)],
    zeilen := [
      [.betrag 45208, .betrag 47966, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 32737, .betrag 35175, .betrag 37693, .betrag 40291, .betrag 42970, .betrag 45728, .betrag 48565, .betrag 51483, .betrag 54481],
      [.betrag 29619, .betrag 31977, .betrag 34416, .betrag 36934, .betrag 39532, .betrag 42210, .betrag 44968, .betrag 47806, .betrag 50724],
      [.betrag 26501, .betrag 28780, .betrag 31138, .betrag 33576, .betrag 36094, .betrag 38693, .betrag 41371, .betrag 44129, .betrag 46967],
      [.betrag 23384, .betrag 25582, .betrag 27860, .betrag 30219, .betrag 32657, .betrag 35175, .betrag 37773, .betrag 40451, .betrag 43209],
      [.betrag 20266, .betrag 22384, .betrag 24583, .betrag 26861, .betrag 29219, .betrag 31658, .betrag 34176, .betrag 36774, .betrag 39452],
      [.betrag 17148, .betrag 19186, .betrag 21305, .betrag 23503, .betrag 25782, .betrag 28140, .betrag 30578, .betrag 33096, .betrag 35695],
      [.betrag 14030, .betrag 15989, .betrag 18027, .betrag 20146, .betrag 22344, .betrag 24623, .betrag 26981, .betrag 29419, .betrag 31937],
      [.betrag 10912, .betrag 12791, .betrag 14750, .betrag 16788, .betrag 18907, .betrag 21105, .betrag 23383, .betrag 25742, .betrag 28180],
      [.betrag 7795, .betrag 9593, .betrag 11472, .betrag 13430, .betrag 15469, .betrag 17588, .betrag 19786, .betrag 22064, .betrag 24423],
      [.betrag 4677, .betrag 6395, .betrag 8194, .betrag 10073, .betrag 12031, .betrag 14070, .betrag 16188, .betrag 18387, .betrag 20665]
    ] },
  { spalten := [(191863, 195859), (195860, 199856), (199857, 203853), (203854, 207850), (207851, 211847), (211848, 215844), (215845, 219841), (219842, 223838), (223839, 227835)],
    zeilen := [
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 57559, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 53722, .betrag 56799, .betrag 59957, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 49884, .betrag 52882, .betrag 55960, .betrag 59118, .betrag 62355, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 46047, .betrag 48965, .betrag 51963, .betrag 55041, .betrag 58198, .betrag 61436, .betrag 64754, .gesamt, .gesamt],
      [.betrag 42210, .betrag 45048, .betrag 47966, .betrag 50964, .betrag 54041, .betrag 57199, .betrag 60437, .betrag 63754, .betrag 67152],
      [.betrag 38373, .betrag 41131, .betrag 43969, .betrag 46886, .betrag 49884, .betrag 52962, .betrag 56120, .betrag 59357, .betrag 62675],
      [.betrag 34535, .betrag 37213, .betrag 39971, .betrag 42809, .betrag 45727, .betrag 48725, .betrag 51803, .betrag 54961, .betrag 58198],
      [.betrag 30698, .betrag 33296, .betrag 35974, .betrag 38732, .betrag 41570, .betrag 44488, .betrag 47486, .betrag 50564, .betrag 53721],
      [.betrag 26861, .betrag 29379, .betrag 31977, .betrag 34655, .betrag 37413, .betrag 40251, .betrag 43169, .betrag 46167, .betrag 49245],
      [.betrag 23024, .betrag 25462, .betrag 27980, .betrag 30578, .betrag 33256, .betrag 36014, .betrag 38852, .betrag 41770, .betrag 44768]
    ] },
  { spalten := [(227836, 231832), (231833, 235829), (235830, 239826), (239827, 243823), (243824, 247820), (247821, 251817), (251818, 255814), (255815, 259811), (259812, 263808), (263809, 267805)],
    zeilen := [
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 66072, .betrag 69550, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 61516, .betrag 64913, .betrag 68391, .betrag 71948, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 56959, .betrag 60277, .betrag 63674, .betrag 67152, .betrag 70709, .betrag 74346, .gesamt, .gesamt, .gesamt, .gesamt],
      [.betrag 52402, .betrag 55640, .betrag 58958, .betrag 62355, .betrag 65832, .betrag 69390, .betrag 73027, .betrag 76744, .gesamt, .gesamt],
      [.betrag 47846, .betrag 51003, .betrag 54241, .betrag 57558, .betrag 60956, .betrag 64433, .betrag 67991, .betrag 71628, .betrag 75345, .betrag 79143]
    ] }
]

/-- Die Tabelle für einen Stichtag: die Fassung mit Euro-Beträgen gilt im RIS seit 1. Jänner 2015; davor `none`. -/
def tabelleAm (stichtag : Datum) : Option (List Block) :=
  if Datum.le ⟨2015, 1, 1⟩ stichtag then some tabelle else none

end AustrianLawLean.NOeWBV1990
