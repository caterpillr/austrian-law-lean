import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Hilfe zur Betreuung und Pflege (§§ 18, 19 Abs 1, 26, 27, 30)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `20000318`. Dokumentnummern:
§ 18 `LTI40047033`, § 19 `LTI40052219`, § 26 `LTI40051094`, § 27 `LTI40051095`, § 30 `LTI40051097`. Frühere Fassungen:
§ 26 `LTI40047041`, § 27 `LTI40047042`, § 30 `LTI40047045` (jeweils 1. 1. 2022 bis 31. 8. 2024).

Zitate (wörtlich nach dem RIS-Text):
* **§ 18 Abs 3 THPG:** „Betreuungsbedürftig ist, wer insbesondere infolge altersbedingter Beeinträchtigungen, die mit dem im Alter fortschreitenden Abbau der körperlichen Funktionen oder geistigen Fähigkeiten zusammenhängen, der Betreuung bedarf und Pflegegeld höchstens der Stufe 2 nach den bundesrechtlichen Vorschriften bezieht. Bei einem voraussichtlich weniger als sechs Monate andauernden Betreuungsbedarf entfällt die Voraussetzung des Pflegegeldbezuges.“
* **§ 18 Abs 4 THPG:** „Pflegebedürftig ist, wer infolge einer Krankheit oder eines Gebrechens der Pflege bedarf und Pflegegeld zumindest der Stufe 3 nach den bundesrechtlichen Vorschriften bezieht.“
* **§ 19 Abs 1 THPG:** „Hilfeleistungen können österreichischen Staatsbürgern gewährt werden, die in Tirol ihren Hauptwohnsitz oder, in Ermangelung eines solchen, ihren Aufenthalt haben.“
* **§ 26 Abs 1 Satz 2 THPG:** „Der Anspruch auf diese Leistungen gebührt bei Vorliegen der sonstigen Voraussetzungen ab dem Tag der Aufnahme in die Pflegeeinrichtung, sofern der Antrag auf Leistungsgewährung innerhalb von sechs Monaten“
* **§ 26 Abs 1 Satz 3 THPG:** „Ansonsten gebührt die Leistung ab dem Tag der Antragstellung.“
* **§ 27 Abs 2 lit a THPG:** „20 v. H. der Rente, der Pension, des Ruhe- oder Versorgungsgenusses zuzüglich allfälliger Sonderzahlungen, jeweils vermindert um die davon zu leistenden gesetzlichen Abgaben und sonstigen gesetzlichen Abzüge“
* **§ 27 Abs 2 lit b THPG:** „Pflegegeld nach bundesrechtlichen Vorschriften oder eine dem Pflegegeld gleichartige Leistung nach ausländischen Vorschriften, jeweils im Ausmaß von 10 v. H. des Pflegegeldes der Stufe 3, sowie die von den Pflegegeldträgern einbehaltenen Ruhensbeträge.“
* **§ 30 Abs 1 THPG:** „Die Hilfeleistung kann versagt werden, wenn der Hilfesuchende“
* **§ 30 Abs 2 THPG:** „Im Fall des Abs. 1 lit. b ist die Versagung der Hilfeleistung zur stationären Pflege zeitlich auf fünf Jahre, gerechnet ab dem Zeitpunkt des Verzichts, befristet und mit dem Wert der betreffenden Einkommensansprüche begrenzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Pflegegeldstufe ist `0`, wenn kein Pflegegeld bezogen wird. „Voraussichtlich weniger als sechs Monate“ ist eine Eingabe
    (`kurz`).
(2) Die „sechs Monate“ des § 26 Abs 1 enden rechnerisch am gleichen Kalendertag sechs Monate später (§ 902 Abs 2 ABGB als
    Lesart). Ob ein Ende an einem freien Tag rückt, ordnet das THPG nicht an: Zwischen dem rechnerischen und dem verschobenen
    Ende ist die Antwort offen. Bei mehreren Ansätzen (lit a und b) gilt die für den Hilfesuchenden günstigere (‚oder‘).
    Fristbeginn nach lit b setzt voraus, dass die Person bei der Aufnahme geschäftsfähigkeitsbeschränkt und nicht vertreten war
    (Eingabe `bestellung`: nur dann `some`).
(3) Die Freibeträge des § 27 Abs 2 werden in Zehntelcent gerechnet, damit nichts gerundet wird. Die Höhe des Pflegegeldes der
    Stufe 3 ist eine Eingabe. Vermögen und andere eigene Mittel prüft das Modell nicht (Abs 1 nennt sie nur, soweit das
    Einkommen gehört).
(4) § 30 Abs 1 lit b: ‚Versagung‘ ist eine Befugnis („kann“), keine Pflicht. `ja` heißt: versagen ist nach diesem Absatz erlaubt.
(5) Fünf Jahre ab dem Verzicht: Der fünfte Jahrestag ist der letzte Tag (Lesart, bloßer Zeitablauf, keine Verschiebung).

## Geltungsbeginn

Die Hilfeleistungen (2. Hauptstück) stehen seit dem 1. Jänner 2022 im Gesetz (die Fassung zum 31. Dezember 2021 kennt sie
nicht). § 26 in der heutigen Fassung (Anspruch ab Aufnahme bei Antrag binnen sechs Monaten) gilt seit 1. September 2024
(LGBl Nr 53/2024); für frühere Aufnahmen antwortet das Modell zu § 26 nicht. §§ 27 und 30 sind in den Zahlen seit 2022
gleich (frühere Fassungen nachgelesen).

## Rechtsprechung

Im RIS abgefragt (Lvwg und Vwgh, Rechtssätze und Entscheidungstexte: ‚THPG‘, ‚Tiroler Heim- und Pflegeleistungsgesetz‘,
Stand 25. Dezember 2026): keine Treffer zu den §§ 18, 19, 26, 27 und 30.

## Befunde

* **Zwischen Stufe 2 und Stufe 3 (`betreuung_oder_pflege`):** Bei längerem Bedarf schließen sich die beiden Begriffe nach der
  Pflegegeldstufe aus; bei kurzem Bedarf zählt die Stufe nicht.
* **Sechs Monate rückwirkend (`antrag_in_frist`):** Ein rechtzeitiger Antrag wirkt ab der Aufnahme, ein späterer erst ab dem
  Antragstag.
* **Der Verzicht sperrt stationäre Pflege höchstens fünf Jahre (`sperre_stationaer_endet`);** für andere Hilfeleistungen nennt
  Abs 2 keine Befristung.

## Nicht modelliert

§ 17 (Ziele), § 19 Abs 2 bis 4 (gleichgestellte Personen und Ausnahmen, Katalog von Aufenthaltstiteln), §§ 20 bis 25 (Träger und
Arten), § 29, das Pflegeregress-Verbot nach Bundesrecht (nicht geprüft) sowie das Verfahren. Rückerstattung und Kostenersatz stehen
in `TirHPG.Kostenersatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19 Abs 1, 26, 27, 30 THPG (Landesrecht Tirol) | `betreuung_oder_pflege`, `antrag_in_frist`, `pflegegeld_freibetrag`, `sperre_stationaer_endet`

namespace AustrianLawLean.TirHPG.Hilfeleistung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Geltungsbeginn -/

/-- Seit diesem Tag stehen die Hilfeleistungen im Gesetz. -/
def giltAb : Datum := ⟨2022, 1, 1⟩

/-! ## Bedürftigkeit (§ 18 Abs 3 und 4) -/

/-- § 18 Abs 3: Betreuungsbedürftig ist, wer altersbedingt der Betreuung bedarf (`bedarfBetreuung`, Wertung) und höchstens
    Pflegegeld der Stufe 2 bezieht; bei voraussichtlich weniger als sechs Monaten (`kurz`) entfällt das Pflegegelderfordernis. -/
def betreuungsBedarf (bedarfBetreuung : Wertung) (stufe : Nat) (kurz : Bool) : Wertung :=
  und bedarfBetreuung (ofBool (kurz || decide (stufe ≤ 2)))

/-- § 18 Abs 4: Pflegebedürftig ist, wer wegen Krankheit oder Gebrechen der Pflege bedarf (`bedarfPflege`, Wertung) und
    mindestens Pflegegeld der Stufe 3 bezieht; bei voraussichtlich kurzem Bedarf entfällt das Erfordernis. -/
def pflegeBedarf (bedarfPflege : Wertung) (stufe : Nat) (kurz : Bool) : Wertung :=
  und bedarfPflege (ofBool (kurz || decide (3 ≤ stufe)))

/-- **Stufe 2 und 3:** Bei längerem Bedarf ist niemand beides; unter Stufe 3 ist niemand pflegebedürftig, ab Stufe 3 niemand
    betreuungsbedürftig. -/
theorem betreuung_oder_pflege (b p : Wertung) (stufe : Nat) :
    betreuungsBedarf b stufe false = .nein ∨ pflegeBedarf p stufe false = .nein := by
  by_cases h : stufe ≤ 2
  · right
    have h3 : ¬ 3 ≤ stufe := by omega
    cases p <;> simp [pflegeBedarf, und, ofBool, h3]
  · left
    cases b <;> simp [betreuungsBedarf, und, ofBool, h]

/-- **Beidseitig an der Grenze:** Stufe 2 und 3, kurz und lang. -/
theorem betreuung_stufen :
    betreuungsBedarf .ja 2 false = .ja ∧ betreuungsBedarf .ja 3 false = .nein ∧ betreuungsBedarf .ja 3 true = .ja ∧
      pflegeBedarf .ja 2 false = .nein ∧ pflegeBedarf .ja 3 false = .ja ∧ pflegeBedarf .ja 0 true = .ja := by
  decide

/-- § 18 Abs 3 am `stichtag`: `none` vor 2022. -/
def betreuungsbeduerftig (stichtag : Datum) (bedarf : Wertung) (stufe : Nat) (kurz : Bool) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (betreuungsBedarf bedarf stufe kurz)

/-- § 18 Abs 4 am `stichtag`: `none` vor 2022. -/
def pflegebeduerftig (stichtag : Datum) (bedarf : Wertung) (stufe : Nat) (kurz : Bool) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (pflegeBedarf bedarf stufe kurz)

example : pflegebeduerftig ⟨2021, 12, 31⟩ .ja 3 false = none ∧ pflegebeduerftig ⟨2022, 1, 1⟩ .ja 3 false = some .ja ∧
    betreuungsbeduerftig ⟨2022, 1, 1⟩ .ja 2 false = some .ja := by decide +kernel

/-! ## Persönlicher Anwendungsbereich (§ 19 Abs 1) -/

/-- § 19 Abs 1: Österreichern mit Hauptwohnsitz in Tirol oder, ohne einen Hauptwohnsitz, mit Aufenthalt in Tirol. `hauptwohnsitz`:
    `none`, wenn die Person keinen Hauptwohnsitz hat; `some true`, wenn er in Tirol liegt. -/
def persoenlichKreis (oesterreich : Bool) (hauptwohnsitz : Option Bool) (aufenthaltTirol : Bool) : Bool :=
  oesterreich && (match hauptwohnsitz with | some inTirol => inTirol | none => aufenthaltTirol)

/-- **Aufenthalt nur ohne Hauptwohnsitz:** Wer den Hauptwohnsitz anderswo hat, ist trotz Aufenthalts in Tirol nicht erfasst. -/
theorem aufenthalt_nur_ohne_hauptwohnsitz :
    persoenlichKreis true (some false) true = false ∧ persoenlichKreis true none true = true ∧
      persoenlichKreis true (some true) false = true ∧ persoenlichKreis false (some true) true = false := by decide

/-- § 19 Abs 1 am `stichtag`: `none` vor 2022. -/
def persoenlichErfasst (stichtag : Datum) (oesterreich : Bool) (hauptwohnsitz : Option Bool) (aufenthaltTirol : Bool) :
    Option Bool :=
  if Datum.lt stichtag giltAb then none else some (persoenlichKreis oesterreich hauptwohnsitz aufenthaltTirol)

example : persoenlichErfasst ⟨2021, 12, 31⟩ true none true = none ∧ persoenlichErfasst ⟨2022, 1, 1⟩ true none true = some true := by
  decide +kernel

/-! ## Beginn des Anspruchs (§ 26 Abs 1) -/

/-- Die heutige Fassung des § 26 gilt ab diesem Tag (`LTI40051094`). -/
def rueckwirkungAb : Datum := ⟨2024, 9, 1⟩

/-- Die materielle Frist: `antrag` innerhalb von sechs Monaten ab `beginn` (Annahme 2). -/
def binnenSechsMonaten (beginn antrag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (beginn.plusMonate 6) antrag

/-- § 26 Abs 1: Ist der Antrag rechtzeitig, damit die Leistung ab der Aufnahme gebührt? `bestellung`: der Tag der Bestellung eines
    zur Antragstellung befugten Vertreters, wenn die Person bei der Aufnahme geschäftsfähigkeitsbeschränkt und nicht vertreten war,
    sonst `none`. -/
def antragRechtzeitig (aufnahme : Datum) (bestellung : Option Datum) (antrag : Datum) : Wertung :=
  match bestellung with
  | none => binnenSechsMonaten aufnahme antrag
  | some b => oder (binnenSechsMonaten aufnahme antrag) (binnenSechsMonaten b antrag)

/-- Ab wann die Leistung gebührt (§ 26 Abs 1; die sonstigen Voraussetzungen sind vorausgesetzt). -/
inductive Beginn where
  /-- § 26 Abs 1 Satz 2: ab dem Tag der Aufnahme. -/
  | abAufnahme
  /-- § 26 Abs 1 Satz 3: ab dem Tag der Antragstellung. -/
  | abAntrag
  /-- Die Rechtzeitigkeit ist offen. -/
  | offen
deriving DecidableEq

/-- § 26 Abs 1: Beginn des Anspruchs. `none` für Aufnahmen vor dem 1. September 2024 (frühere Fassung ohne diese Regel). -/
def anspruchsBeginn (aufnahme : Datum) (bestellung : Option Datum) (antrag : Datum) : Option Beginn :=
  if Datum.lt aufnahme rueckwirkungAb then none
  else some (match antragRechtzeitig aufnahme bestellung antrag with
    | .ja => .abAufnahme
    | .nein => .abAntrag
    | .offen => .offen)

/-- **Sechs Monate:** Aufnahme am 2. März 2026: Antrag bis 2. September 2026 (Mittwoch) wirkt ab der Aufnahme, am 3. September erst
    ab dem Antrag. -/
theorem antrag_in_frist :
    anspruchsBeginn ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ = some .abAufnahme ∧
      anspruchsBeginn ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ = some .abAntrag ∧
      anspruchsBeginn ⟨2024, 8, 31⟩ none ⟨2024, 9, 2⟩ = none := by
  decide +kernel

/-- **Wochenende am Ende:** Aufnahme am 5. März 2026, Ende rechnerisch Samstag, 5. September 2026: Ein Antrag am Montag,
    7. September, ist offen. -/
theorem antrag_wochenende_offen :
    anspruchsBeginn ⟨2026, 3, 5⟩ none ⟨2026, 9, 7⟩ = some .offen ∧
      anspruchsBeginn ⟨2026, 3, 5⟩ none ⟨2026, 9, 8⟩ = some .abAntrag := by
  decide +kernel

/-- **Später bestellter Vertreter:** Ohne Vertretung bei der Aufnahme am 2. März 2026 und Bestellung am 1. Juli 2026 wirkt ein Antrag
    bis 1. Jänner 2027 ab der Aufnahme. -/
theorem vertreter_verlaengert :
    anspruchsBeginn ⟨2026, 3, 2⟩ (some ⟨2026, 7, 1⟩) ⟨2026, 12, 1⟩ = some .abAufnahme ∧
      anspruchsBeginn ⟨2026, 3, 2⟩ none ⟨2026, 12, 1⟩ = some .abAntrag := by
  decide +kernel

/-! ## Eigene Mittel (§ 27) -/

/-- § 27 Abs 2 lit a: Von Rente oder Pension (nach Abgaben und gesetzlichen Abzügen, in Cent) bleiben 20 vH außer Ansatz;
    das Ergebnis ist der anzusetzende Teil in Zehntelcent. -/
def angesetztRenteZehntel (nettoRente : Nat) : Nat := 10 * nettoRente - 2 * nettoRente

/-- § 27 Abs 2 lit b: Vom ausgezahlten Pflegegeld (in Cent) bleiben 10 vH des Betrags der Stufe 3 (`stufe3`) außer Ansatz, dazu
    die einbehaltenen Ruhensbeträge (`ruhen`, soweit im Betrag `pflegegeld` enthalten); Ergebnis in Zehntelcent. -/
def angesetztPflegegeldZehntel (pflegegeld stufe3 ruhen : Nat) : Nat := 10 * pflegegeld - stufe3 - 10 * ruhen

/-- **Freibetrag Pflegegeld:** Er hängt am Betrag der Stufe 3, nicht an der eigenen Stufe: Von 70 000 Cent Pflegegeld bei einem
    Stufe-3-Betrag von 50 000 Cent bleiben 5 000 Cent frei, ebenso von 200 000 Cent. -/
theorem pflegegeld_freibetrag :
    angesetztPflegegeldZehntel 70000 50000 0 = 650000 ∧ angesetztPflegegeldZehntel 200000 50000 0 = 1950000 ∧
      angesetztPflegegeldZehntel 3000 50000 0 = 0 := by decide

/-- **Rente:** 80 vH werden angesetzt. -/
theorem rente_achtzig_prozent (r : Nat) : angesetztRenteZehntel r = 8 * r := by
  unfold angesetztRenteZehntel; omega

example : angesetztRenteZehntel 100000 = 800000 := by decide

/-! ## Versagung (§ 30) -/

/-- Die Hilfeleistung: die Grenzen des § 30 Abs 2 nennen nur die stationäre Pflege. -/
inductive Form where
  | stationaerePflege
  | sonstige
deriving DecidableEq

/-- § 30 Abs 2: Letzter Tag der befristeten Versagung (Annahme 5). -/
def sperreBis (verzicht : Datum) : Datum := verzicht.plusJahre 5

/-- § 30 Abs 1 und 2: Darf die Hilfeleistung am `tag` versagt werden? `mitwirkungVerletzt`: Verstoß gegen § 41 (lit a);
    `verzicht`: Tag eines Verzichts auf Einkommensansprüche, als die Person schon betreuungs- oder pflegebedürftig war (lit b),
    sonst `none`. Ab 2022; davor `none` (das Modell antwortet nicht). Lit a ist nicht befristet. -/
def versagungErlaubt (form : Form) (mitwirkungVerletzt : Bool) (verzicht : Option Datum) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb then none
  else some (mitwirkungVerletzt || (match verzicht with
    | none => false
    | some v => Datum.le v tag && (match form with
      | .stationaerePflege => Datum.le tag (sperreBis v)
      | .sonstige => true)))

/-- **Höchstens fünf Jahre bei stationärer Pflege:** Verzicht am 10. März 2025: am 10. März 2030 noch, am 11. März nicht mehr;
    für andere Hilfeleistungen nennt Abs 2 keine Befristung. -/
theorem sperre_stationaer_endet :
    versagungErlaubt .stationaerePflege false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 10⟩ = some true ∧
      versagungErlaubt .stationaerePflege false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some false ∧
      versagungErlaubt .sonstige false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some true ∧
      versagungErlaubt .stationaerePflege true none ⟨2030, 3, 11⟩ = some true ∧
      versagungErlaubt .stationaerePflege false none ⟨2030, 3, 11⟩ = some false ∧
      versagungErlaubt .sonstige true none ⟨2021, 12, 31⟩ = none := by decide +kernel

/-- § 30 Abs 2: Der versagte Betrag ist mit dem Wert der Einkommensansprüche begrenzt (lit b, stationäre Pflege). -/
def versagterBetrag (beantragt wert bisherVersagt : Nat) : Nat := min beantragt (wert - bisherVersagt)

/-- **Deckel:** Nie mehr als der restliche Wert des Verzichts. -/
theorem versagung_deckel (b w v : Nat) : versagterBetrag b w v ≤ w - v := Nat.min_le_right _ _

example : versagterBetrag 100000 300000 250000 = 50000 ∧ versagterBetrag 100000 300000 0 = 100000 ∧
    versagterBetrag 100000 300000 300000 = 0 := by decide

end AustrianLawLean.TirHPG.Hilfeleistung
