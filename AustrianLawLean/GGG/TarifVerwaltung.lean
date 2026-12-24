import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifposten 14 und 15: Justizverwaltung, Kopien und Auszüge (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`);
`NOR40280378`.

Zitate:
* **TP 14 Z 12 GGG:** „für gesellschafts- und firmenbuchrechtliche Veröffentlichungen, die ein Rechtsträger aufgrund gesetzlicher
  Ermächtigung in der Ediktsdatei selbst vornimmt 131 Euro … pro Kalenderjahr“.
* **TP 15 lit a und c GGG:** „für Abschriften oder Ausdrucke aus der Urkundensammlung des Grundbuchs (§ 5 Abs. 2 GUG) oder
  Firmenbuchs (§ 33 Abs. 2 FBG) für jede angefangene Seite 1,30 Euro“; „vom Gericht, der Staatsanwaltschaft oder der
  Justizverwaltungsbehörde hergestellt werden für jede Seite 70 Cent“.
* **TP 15 lit d GGG:** „bis 7 GB 15 Euro … über 7 GB bis 30 GB 25 Euro … über 30 GB bis 120 GB 45 Euro … über 120 GB für je
  weitere 500 GB 45 Euro“.

## Lesarten

* TP 14 Z 12: BGBl. II Nr. 227/2026 nennt 161 Euro ab 1. Jänner 2026 und 170 Euro ab 1. Jänner 2027; davor (seit dem
  Grundbetrag) 131 Euro.
* „Über 120 GB für je weitere 500 GB“: 45 Euro für bis zu 120 GB plus weitere 45 Euro je angefangene 500 GB darüber.

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP14` beim VwGH 0 Treffer, `GGG TP15` 3 Treffer (alle im Volltext).

* VwGH 20. April 1998, 97/17/0414, zu einer alten Fassung: Unbeglaubigte Aktenabschriften und Ablichtungen sind seit 1. Mai 1996
  gebührenpflichtig.

## Nicht modelliert

* TP 14 Anm 1 (Amtshandlung erst nach Zahlung), Anm 5 und 8, TP 15 Anm 2 bis 5 (Zuordnung zu anderen Posten, Ermessen der
  Einsicht gewährenden Stelle, Kostenersätze).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifposten 14 und 15 | `ggg32_tp15_erste_seite_kopie`

namespace AustrianLawLean.GGG.TarifVerwaltung

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- TP 14. -/
inductive Tp14 where
  /-- Z 1, 3 und 11: Zeugnis über österreichisches Recht, Sachverständigen- und Dolmetscherliste, Registerauskunft. -/
  | zeugnisListeRegister
  | zwischenbeglaubigung
  | feilbietungBekanntmachung
  /-- Z 7 lit a. -/
  | verwalterlisteErstesJahr
  /-- Z 7 lit b. -/
  | verwalterlisteVerlaengerung
  | mediatorenliste
  /-- Z 9 lit a und Z 10. -/
  | ausbildungseinrichtung
  /-- Z 9 lit b. -/
  | lehrgang
  | lobbyingA1
  | lobbyingB
  | lobbyingCD
  | exekutionsabfrage
  deriving DecidableEq, Repr

def betrag14 : Tp14 → Betrag
  | .zeugnisListeRegister => ⟨6300, 7800, 8200⟩
  | .zwischenbeglaubigung => ⟨1500, 1800, 1900⟩
  | .feilbietungBekanntmachung => ⟨13100, 16100, 17000⟩
  | .verwalterlisteErstesJahr => ⟨21500, 26500, 28000⟩
  | .verwalterlisteVerlaengerung => ⟨4400, 5400, 5700⟩
  | .mediatorenliste => ⟨34500, 42400, 44800⟩
  | .ausbildungseinrichtung => ⟨137900, 169700, 179400⟩
  | .lehrgang => ⟨69000, 84900, 89700⟩
  | .lobbyingA1 => ⟨70600, 86900, 91900⟩
  | .lobbyingB => ⟨23600, 29000, 30700⟩
  | .lobbyingCD => ⟨11700, 14400, 15200⟩
  | .exekutionsabfrage => ⟨1070, 1320, 1400⟩

/-- TP 14 Z 1 bis 17 (ohne Z 12) mit Anm 2 (Zwischenbeglaubigung nur einmal), 2a (Feilbietung je Feilbietung einmal) und 7
    (Abfragen des Schuldners durch den Vertreter frei); `anzahl`: Zahl der Amtshandlungen.
    @key 10002667/art1p32/z1/satz1, art1p32/z2, art1p32/z6/satz1, art1p32/lita/z1, art1p32/lita/z2 -/
def gebuehr14 (v : Tp14) (schuldnervertreter : Bool) (anzahl : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if v = .exekutionsabfrage ∧ schuldnervertreter then some 0
  else match v with
    | .zwischenbeglaubigung => ((betrag14 v).am tag).map (fun b => if anzahl = 0 then 0 else b)
    | _ => ((betrag14 v).am tag).map (· * anzahl)

/-- Anm 3 zur Registerauskunft: jede weitere Ausfertigung 2,47 Euro (3,04, 3,21). -/
def weitereAusfertigungen (anzahl : Nat) (tag : Datum) : Option Nat :=
  ((⟨247, 304, 321⟩ : Betrag).am tag).map (· * anzahl)

/-- TP 14 Z 12 mit Anm 6: je Rechtsträger und Kalenderjahr eine Gebühr für die erste Veröffentlichung.
    Beträge: 131 Euro, 161 ab 1. Jänner 2026, 170 ab 1. Jänner 2027. -/
def veroeffentlichung (ersteImKalenderjahr : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if !ersteImKalenderjahr then some 0
  else some (if Datum.lt tag ⟨2026, 1, 1⟩ then 13100 else if Datum.lt tag ⟨2027, 1, 1⟩ then 16100 else 17000)

/-- TP 15: die Posten nach lit a bis g. -/
inductive Tp15 where
  | urkundensammlungSeite
  | ediktsdateiAusdruck
  | kopieGerichtSeite
  | kopieSelbstSeite
  | amtsbestaetigungSeite
  | apostille
  | zustellungsantrag
  deriving DecidableEq, Repr

def betrag15 : Tp15 → Betrag
  | .urkundensammlungSeite => ⟨130, 160, 169⟩
  | .ediktsdateiAusdruck => ⟨1300, 1600, 1700⟩
  | .kopieGerichtSeite => ⟨70, 86, 91⟩
  | .kopieSelbstSeite => ⟨36, 44, 47⟩
  | .amtsbestaetigungSeite => ⟨400, 492, 520⟩
  | .apostille => ⟨1500, 1800, 1900⟩
  | .zustellungsantrag => ⟨5000, 6200, 6600⟩

/-- Gebührenfreie Fälle nach TP 15 Anm 1 (lit a bis g). -/
inductive Frei15 where
  | amtswegigeZustellung
  | amtshilfeOderUntersuchungsausschuss
  | juristischeProzessbegleitung
  | kinderbeistandErsteKopie
  | rechtspraktikant
  | insolvenzverwalterBestaetigung
  | pflegschaftOderVerlassenschaftOhneAbhandlung
  deriving DecidableEq, Repr

/-- TP 15 lit a bis c und e bis g mit Anm 1; `anzahl` Seiten, Ausdrucke oder Anträge.
    @key 10002667/art1p32/z10, art1p32/z11/satz1, art1p32/z12
    @key 10002667/art1p32/z1/lita, art1p32/z1/litb, art1p32/z1/litc, art1p32/z1/litd, art1p32/z1/lite, art1p32/z1/litf, art1p32/z1/litg -/
def gebuehr15 (p : Tp15) (frei : Option Frei15) (anzahl : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if frei.isSome then some 0
  else ((betrag15 p).am tag).map (· * anzahl)

/-- TP 15 lit d: elektronische Kopien nach Datenmenge in GB.
    @key 10002667/art1p32/litd -/
def datentraeger (gb : Nat) (tag : Datum) : Option Nat :=
  match (⟨1500, 1800, 1900⟩ : Betrag).am tag, (⟨2500, 3100, 3300⟩ : Betrag).am tag, (⟨4500, 5500, 5800⟩ : Betrag).am tag with
  | some a, some b, some c =>
    some (if gb ≤ 7 then a else if gb ≤ 30 then b else if gb ≤ 120 then c else c + (gb - 120 + 499) / 500 * c)
  | _, _, _ => none

theorem ggg32_tp15_erste_seite_kopie : gebuehr15 .kopieGerichtSeite none 1 ⟨2026, 12, 24⟩ = some 91 := by decide

example : (betrag14 .zeugnisListeRegister).am ⟨2023, 8, 1⟩ = some 6300 := by decide
example : (betrag14 .zeugnisListeRegister).am ⟨2025, 4, 1⟩ = some 7800 := by decide
example : (betrag14 .zeugnisListeRegister).am ⟨2026, 12, 24⟩ = some 8200 := by decide
example : (betrag14 .zwischenbeglaubigung).am ⟨2023, 8, 1⟩ = some 1500 := by decide
example : (betrag14 .zwischenbeglaubigung).am ⟨2025, 4, 1⟩ = some 1800 := by decide
example : (betrag14 .zwischenbeglaubigung).am ⟨2026, 12, 24⟩ = some 1900 := by decide
example : (betrag14 .feilbietungBekanntmachung).am ⟨2023, 8, 1⟩ = some 13100 := by decide
example : (betrag14 .feilbietungBekanntmachung).am ⟨2025, 4, 1⟩ = some 16100 := by decide
example : (betrag14 .feilbietungBekanntmachung).am ⟨2026, 12, 24⟩ = some 17000 := by decide
example : (betrag14 .verwalterlisteErstesJahr).am ⟨2023, 8, 1⟩ = some 21500 := by decide
example : (betrag14 .verwalterlisteErstesJahr).am ⟨2025, 4, 1⟩ = some 26500 := by decide
example : (betrag14 .verwalterlisteErstesJahr).am ⟨2026, 12, 24⟩ = some 28000 := by decide
example : (betrag14 .verwalterlisteVerlaengerung).am ⟨2023, 8, 1⟩ = some 4400 := by decide
example : (betrag14 .verwalterlisteVerlaengerung).am ⟨2025, 4, 1⟩ = some 5400 := by decide
example : (betrag14 .verwalterlisteVerlaengerung).am ⟨2026, 12, 24⟩ = some 5700 := by decide
example : (betrag14 .mediatorenliste).am ⟨2023, 8, 1⟩ = some 34500 := by decide
example : (betrag14 .mediatorenliste).am ⟨2025, 4, 1⟩ = some 42400 := by decide
example : (betrag14 .mediatorenliste).am ⟨2026, 12, 24⟩ = some 44800 := by decide
example : (betrag14 .ausbildungseinrichtung).am ⟨2023, 8, 1⟩ = some 137900 := by decide
example : (betrag14 .ausbildungseinrichtung).am ⟨2025, 4, 1⟩ = some 169700 := by decide
example : (betrag14 .ausbildungseinrichtung).am ⟨2026, 12, 24⟩ = some 179400 := by decide
example : (betrag14 .lehrgang).am ⟨2023, 8, 1⟩ = some 69000 := by decide
example : (betrag14 .lehrgang).am ⟨2025, 4, 1⟩ = some 84900 := by decide
example : (betrag14 .lehrgang).am ⟨2026, 12, 24⟩ = some 89700 := by decide
example : (betrag14 .lobbyingA1).am ⟨2023, 8, 1⟩ = some 70600 := by decide
example : (betrag14 .lobbyingA1).am ⟨2025, 4, 1⟩ = some 86900 := by decide
example : (betrag14 .lobbyingA1).am ⟨2026, 12, 24⟩ = some 91900 := by decide
example : (betrag14 .lobbyingB).am ⟨2023, 8, 1⟩ = some 23600 := by decide
example : (betrag14 .lobbyingB).am ⟨2025, 4, 1⟩ = some 29000 := by decide
example : (betrag14 .lobbyingB).am ⟨2026, 12, 24⟩ = some 30700 := by decide
example : (betrag14 .lobbyingCD).am ⟨2023, 8, 1⟩ = some 11700 := by decide
example : (betrag14 .lobbyingCD).am ⟨2025, 4, 1⟩ = some 14400 := by decide
example : (betrag14 .lobbyingCD).am ⟨2026, 12, 24⟩ = some 15200 := by decide
example : (betrag14 .exekutionsabfrage).am ⟨2023, 8, 1⟩ = some 1070 := by decide
example : (betrag14 .exekutionsabfrage).am ⟨2025, 4, 1⟩ = some 1320 := by decide
example : (betrag14 .exekutionsabfrage).am ⟨2026, 12, 24⟩ = some 1400 := by decide
example : (betrag15 .urkundensammlungSeite).am ⟨2023, 8, 1⟩ = some 130 := by decide
example : (betrag15 .urkundensammlungSeite).am ⟨2025, 4, 1⟩ = some 160 := by decide
example : (betrag15 .urkundensammlungSeite).am ⟨2026, 12, 24⟩ = some 169 := by decide
example : (betrag15 .ediktsdateiAusdruck).am ⟨2023, 8, 1⟩ = some 1300 := by decide
example : (betrag15 .ediktsdateiAusdruck).am ⟨2025, 4, 1⟩ = some 1600 := by decide
example : (betrag15 .ediktsdateiAusdruck).am ⟨2026, 12, 24⟩ = some 1700 := by decide
example : (betrag15 .kopieGerichtSeite).am ⟨2023, 8, 1⟩ = some 70 := by decide
example : (betrag15 .kopieGerichtSeite).am ⟨2025, 4, 1⟩ = some 86 := by decide
example : (betrag15 .kopieGerichtSeite).am ⟨2026, 12, 24⟩ = some 91 := by decide
example : (betrag15 .kopieSelbstSeite).am ⟨2023, 8, 1⟩ = some 36 := by decide
example : (betrag15 .kopieSelbstSeite).am ⟨2025, 4, 1⟩ = some 44 := by decide
example : (betrag15 .kopieSelbstSeite).am ⟨2026, 12, 24⟩ = some 47 := by decide
example : (betrag15 .amtsbestaetigungSeite).am ⟨2023, 8, 1⟩ = some 400 := by decide
example : (betrag15 .amtsbestaetigungSeite).am ⟨2025, 4, 1⟩ = some 492 := by decide
example : (betrag15 .amtsbestaetigungSeite).am ⟨2026, 12, 24⟩ = some 520 := by decide
example : (betrag15 .apostille).am ⟨2023, 8, 1⟩ = some 1500 := by decide
example : (betrag15 .apostille).am ⟨2025, 4, 1⟩ = some 1800 := by decide
example : (betrag15 .apostille).am ⟨2026, 12, 24⟩ = some 1900 := by decide
example : (betrag15 .zustellungsantrag).am ⟨2023, 8, 1⟩ = some 5000 := by decide
example : (betrag15 .zustellungsantrag).am ⟨2025, 4, 1⟩ = some 6200 := by decide
example : (betrag15 .zustellungsantrag).am ⟨2026, 12, 24⟩ = some 6600 := by decide
example : gebuehr14 .zwischenbeglaubigung false 3 ⟨2026, 12, 24⟩ = some 1900 := by decide
example : gebuehr14 .zwischenbeglaubigung false 0 ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr14 .zeugnisListeRegister false 2 ⟨2026, 12, 24⟩ = some 16400 := by decide
example : gebuehr14 .exekutionsabfrage true 5 ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr14 .exekutionsabfrage false 2 ⟨2026, 12, 24⟩ = some 2800 := by decide
example : gebuehr14 .lehrgang true 1 ⟨2026, 12, 24⟩ = some 89700 := by decide
example : gebuehr14 .lehrgang false 1 ⟨2023, 7, 31⟩ = none := by decide
example : weitereAusfertigungen 2 ⟨2023, 8, 1⟩ = some 494 := by decide
example : weitereAusfertigungen 2 ⟨2025, 4, 1⟩ = some 608 := by decide
example : weitereAusfertigungen 2 ⟨2026, 12, 24⟩ = some 642 := by decide
example : veroeffentlichung true ⟨2023, 8, 1⟩ = some 13100 := by decide
example : veroeffentlichung true ⟨2025, 12, 31⟩ = some 13100 := by decide
example : veroeffentlichung true ⟨2026, 1, 1⟩ = some 16100 := by decide
example : veroeffentlichung true ⟨2026, 12, 31⟩ = some 16100 := by decide
example : veroeffentlichung true ⟨2027, 1, 1⟩ = some 17000 := by decide
example : veroeffentlichung false ⟨2026, 12, 24⟩ = some 0 := by decide
example : veroeffentlichung true ⟨2023, 7, 31⟩ = none := by decide
example : gebuehr15 .urkundensammlungSeite none 4 ⟨2026, 12, 24⟩ = some 676 := by decide
example : gebuehr15 .apostille (some .rechtspraktikant) 4 ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr15 .kopieSelbstSeite none 1 ⟨2023, 7, 31⟩ = none := by decide
example : datentraeger 1 ⟨2026, 12, 24⟩ = some 1900 := by decide
example : datentraeger 7 ⟨2026, 12, 24⟩ = some 1900 := by decide
example : datentraeger 8 ⟨2026, 12, 24⟩ = some 3300 := by decide
example : datentraeger 30 ⟨2026, 12, 24⟩ = some 3300 := by decide
example : datentraeger 31 ⟨2026, 12, 24⟩ = some 5800 := by decide
example : datentraeger 120 ⟨2026, 12, 24⟩ = some 5800 := by decide
example : datentraeger 121 ⟨2026, 12, 24⟩ = some 11600 := by decide
example : datentraeger 620 ⟨2026, 12, 24⟩ = some 11600 := by decide
example : datentraeger 621 ⟨2026, 12, 24⟩ = some 17400 := by decide
example : datentraeger 8 ⟨2024, 1, 1⟩ = some 2500 := by decide
example : datentraeger 31 ⟨2025, 4, 1⟩ = some 5500 := by decide
example : datentraeger 1 ⟨2023, 7, 31⟩ = none := by decide

/-! ### Grenzfälle -/

example : datentraeger 1 ⟨2023, 8, 1⟩ = some 1500 := by decide
example : datentraeger 1 ⟨2025, 4, 1⟩ = some 1800 := by decide
example : datentraeger 1 ⟨2026, 8, 1⟩ = some 1900 := by decide
example : datentraeger 8 ⟨2023, 8, 1⟩ = some 2500 := by decide
example : datentraeger 8 ⟨2025, 4, 1⟩ = some 3100 := by decide
example : datentraeger 8 ⟨2026, 8, 1⟩ = some 3300 := by decide
example : datentraeger 31 ⟨2023, 8, 1⟩ = some 4500 := by decide
example : datentraeger 31 ⟨2025, 4, 1⟩ = some 5500 := by decide
example : datentraeger 31 ⟨2026, 8, 1⟩ = some 5800 := by decide
example : gebuehr14 .zwischenbeglaubigung false 0 ⟨2023, 8, 1⟩ = some 0 := by decide
example : gebuehr15 .kopieGerichtSeite none 0 ⟨2023, 8, 1⟩ = some 0 := by decide

end AustrianLawLean.GGG.TarifVerwaltung
