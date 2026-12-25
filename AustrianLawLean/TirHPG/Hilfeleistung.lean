import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Hilfe zur Betreuung und Pflege (§§ 18, 19, 24 Abs 2, 26, 27, 30)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `20000318`. Dokumentnummern:
§ 18 `LTI40047033`, § 19 `LTI40052219`, § 24 `LTI40051093`, § 26 `LTI40051094`, § 27 `LTI40051095`, § 30 `LTI40051097`. Frühere Fassungen:
§ 19 `LTI40047034` (1. 1. 2022 bis 31. 8. 2024) und `LTI40051092` (ab 1. 9. 2024, vor `LTI40052219`), § 26 `LTI40047041`,
§ 27 `LTI40047042`, § 30 `LTI40047045` (jeweils 1. 1. 2022 bis 31. 8. 2024).

Zitate (wörtlich nach dem RIS-Text):
* **§ 18 Abs 3 THPG:** „Betreuungsbedürftig ist, wer insbesondere infolge altersbedingter Beeinträchtigungen, die mit dem im Alter fortschreitenden Abbau der körperlichen Funktionen oder geistigen Fähigkeiten zusammenhängen, der Betreuung bedarf und Pflegegeld höchstens der Stufe 2 nach den bundesrechtlichen Vorschriften bezieht. Bei einem voraussichtlich weniger als sechs Monate andauernden Betreuungsbedarf entfällt die Voraussetzung des Pflegegeldbezuges.“
* **§ 18 Abs 4 THPG:** „Pflegebedürftig ist, wer infolge einer Krankheit oder eines Gebrechens der Pflege bedarf und Pflegegeld zumindest der Stufe 3 nach den bundesrechtlichen Vorschriften bezieht.“
* **§ 19 Abs 1 THPG:** „Hilfeleistungen können österreichischen Staatsbürgern gewährt werden, die in Tirol ihren Hauptwohnsitz oder, in Ermangelung eines solchen, ihren Aufenthalt haben.“
* **§ 19 Abs 3 lit a THPG in der Fassung `LTI40047034`** (bis 31. 8. 2024, seither entfallen): „Personen, deren Einreise zum Zweck des Bezuges von Hilfeleistungen erfolgt ist,“
* **§ 26 Abs 2 THPG:** „Der Anspruch auf diese Leistungen gebührt ab dem Tag der Antragstellung.“
* **§ 26 Abs 1 Satz 2 THPG:** „Der Anspruch auf diese Leistungen gebührt bei Vorliegen der sonstigen Voraussetzungen ab dem Tag der Aufnahme in die Pflegeeinrichtung, sofern der Antrag auf Leistungsgewährung innerhalb von sechs Monaten“
* **§ 26 Abs 2 THPG:** „Hilfeleistungen nach den §§ 23, 24 und 25 werden Personen gewährt, die betreuungs- und pflegebedürftig sind.“
* **§ 26 Abs 2 THPG:** „Die §§ 27 bis 29, § 30 Abs. 1 lit. b und Abs. 2 und die §§ 33 bis 36 gelten nicht.“
* **§ 26 Abs 1 Satz 3 THPG:** „Ansonsten gebührt die Leistung ab dem Tag der Antragstellung.“
* **§ 27 Abs 2 lit a THPG:** „20 v. H. der Rente, der Pension, des Ruhe- oder Versorgungsgenusses zuzüglich allfälliger Sonderzahlungen, jeweils vermindert um die davon zu leistenden gesetzlichen Abgaben und sonstigen gesetzlichen Abzüge“
* **§ 27 Abs 2 lit b THPG:** „Pflegegeld nach bundesrechtlichen Vorschriften oder eine dem Pflegegeld gleichartige Leistung nach ausländischen Vorschriften, jeweils im Ausmaß von 10 v. H. des Pflegegeldes der Stufe 3, sowie die von den Pflegegeldträgern einbehaltenen Ruhensbeträge.“
* **§ 30 Abs 1 THPG:** „Die Hilfeleistung kann versagt werden, wenn der Hilfesuchende“
* **§ 30 Abs 2 THPG:** „Im Fall des Abs. 1 lit. b ist die Versagung der Hilfeleistung zur stationären Pflege zeitlich auf fünf Jahre, gerechnet ab dem Zeitpunkt des Verzichts, befristet und mit dem Wert der betreffenden Einkommensansprüche begrenzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Pflegegeldstufe ist `0`, wenn kein Pflegegeld bezogen wird; § 18 Abs 3 verlangt dann bei längerem Bedarf keine Betreuungsbedürftigkeit. „Voraussichtlich weniger als sechs Monate“ ist eine Eingabe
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

Übergang (§ 53 Abs 6 bis 8): Anträge und anhängige Verfahren auf Leistungen nach § 13 des Mindestsicherungsgesetzes werden nach dem 2. Hauptstück weitergeführt; damals zuerkannte Leistungen bleiben mit ihren Kostenbeiträgen für die bewilligte Dauer aufrecht, unbeschadet der §§ 30 und 31. Das Modell rechnet diese Altleistungen nicht.

## Rechtsprechung

Im RIS abgefragt (Lvwg und Vwgh, Rechtssätze und Entscheidungstexte: ‚THPG‘, ‚Tiroler Heim- und Pflegeleistungsgesetz‘,
Stand 25. Dezember 2026): keine Treffer zu den §§ 18, 19, 26, 27 und 30.
Nachgeholt am selben Tag: Justiz, Entscheidungstexte (‚THPG‘, ‚Heim- und Pflegeleistungsgesetz‘): je ein Treffer, OGH 1 Ob 60/23i
(zum Unterhalt und Pflegeregress, siehe `TirHPG.Kostenersatz`); LVwG (‚THPG‘, vier Treffer): keiner zu diesen Paragraphen;
VwGH (‚THPG‘, Entscheidungstexte): kein Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 26 Abs 2 verlangt seit dem 1. September 2024 ‚betreuungs- und pflegebedürftig‘ (davor ‚oder‘). Nach § 18 Abs 3 und 4 ist bei
  längerem Bedarf niemand beides: Betreuungsbedürftig höchstens mit Pflegegeld der Stufe 2, pflegebedürftig ab Stufe 3. Wörtlich
  gelesen gäbe es die Leistungen der §§ 23 bis 25 dann nur bei kurzem Bedarf (`ambulantBeduerftig` ist dort offen).

## Befunde

* **Zwischen Stufe 2 und Stufe 3 (`betreuung_oder_pflege`):** Bei längerem Bedarf schließen sich die beiden Begriffe nach der
  Pflegegeldstufe aus; bei kurzem Bedarf zählt die Stufe nicht.
* **Sechs Monate rückwirkend (`antrag_in_frist`):** Ein rechtzeitiger Antrag wirkt ab der Aufnahme, ein späterer erst ab dem
  Antragstag.
* **Mobile, Kurzzeit- und Tagespflege: kein Einsatz eigener Mittel nach §§ 27 bis 29, keine Verzichtssperre (`ambulant_versagung`)** (§ 26 Abs 2;
  Selbstbehalte nach § 44 Abs 5 bleiben).
* **‚Betreuungs- und pflegebedürftig‘ (`ambulant_und_oder`):** Seit 2024 sagt § 26 Abs 2 ‚und‘; nach § 18 schließen sich beide
  Begriffe bei längerem Bedarf aus.
* **Der Verzicht sperrt stationäre Pflege höchstens fünf Jahre (`sperre_stationaer_endet`);** für die stationäre Betreuung nennt
  Abs 2 keine Befristung.

## Nicht modelliert

§ 17 (Ziele), die ‚Notlage‘ des § 26 Abs 1 Satz 1 (vorausgesetzt), die Liste des § 19 Abs 2 (nur als Wertung), die Fallgruppen des § 19 Abs 3 (nur als Wertung), §§ 20 bis 23 und 25 (Träger und
Arten), § 29 sowie das Verfahren. Rückerstattung, Kostenersatz und das Verbot des Pflegeregresses nach Bundesrecht stehen
in `TirHPG.Kostenersatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 24 Abs 2, 26, 27, 30 THPG (Landesrecht Tirol) | `betreuung_oder_pflege`, `einreise_zum_bezug`, `antrag_in_frist`, `pflegegeld_freibetrag`, `sperre_stationaer_endet`

namespace AustrianLawLean.TirHPG.Hilfeleistung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Geltungsbeginn -/

/-- Seit diesem Tag stehen die Hilfeleistungen im Gesetz. -/
def giltAb : Datum := ⟨2022, 1, 1⟩

/-! ## Arten der Hilfeleistung (§ 26) -/

/-- Die Leistungsarten, die §§ 26 und 30 verschieden behandeln. -/
inductive Form where
  /-- § 22 Abs 2: stationäre Pflege. -/
  | stationaerePflege
  /-- § 22 Abs 1: stationäre Betreuung. -/
  | stationaereBetreuung
  /-- §§ 23 bis 25: mobile Pflege, Kurzzeitpflege und Tagespflege (§ 26 Abs 2). -/
  | ambulant
deriving DecidableEq

/-- Die heutige Fassung des § 26 gilt ab diesem Tag (`LTI40051094`). -/
def fassung2024 : Datum := ⟨2024, 9, 1⟩

/-! ## Bedürftigkeit (§ 18 Abs 3 und 4) -/

/-- Höchste Pflegegeldstufe nach dem Bundespflegegeldgesetz. -/
def hoechsteStufe : Nat := 7

/-- § 18 Abs 3: Betreuungsbedürftig ist, wer altersbedingt der Betreuung bedarf (`bedarfBetreuung`, Wertung) und höchstens
    Pflegegeld der Stufe 2 bezieht (er muss Pflegegeld beziehen, Stufe 1 oder 2); bei voraussichtlich weniger als sechs Monaten (`kurz`) entfällt das Pflegegelderfordernis.
    `none`: eine Stufe über 7 gibt es nicht. -/
def betreuungsBedarf (bedarfBetreuung : Wertung) (stufe : Nat) (kurz : Bool) : Option Wertung :=
  if hoechsteStufe < stufe then none else some (und bedarfBetreuung (ofBool (kurz || decide (1 ≤ stufe ∧ stufe ≤ 2))))

/-- § 18 Abs 4: Pflegebedürftig ist, wer wegen Krankheit oder Gebrechen der Pflege bedarf (`bedarfPflege`, Wertung) und
    mindestens Pflegegeld der Stufe 3 bezieht; bei voraussichtlich kurzem Bedarf entfällt das Erfordernis. `none` über Stufe 7. -/
def pflegeBedarf (bedarfPflege : Wertung) (stufe : Nat) (kurz : Bool) : Option Wertung :=
  if hoechsteStufe < stufe then none else some (und bedarfPflege (ofBool (kurz || decide (3 ≤ stufe))))

/-- **Stufe 2 und 3:** Bei längerem Bedarf ist niemand beides; unter Stufe 3 ist niemand pflegebedürftig, ab Stufe 3 niemand
    betreuungsbedürftig. -/
theorem betreuung_oder_pflege (b p : Wertung) (stufe : Nat) (hs : stufe ≤ hoechsteStufe) :
    betreuungsBedarf b stufe false = some .nein ∨ pflegeBedarf p stufe false = some .nein := by
  have hn : ¬ hoechsteStufe < stufe := by omega
  by_cases h : 1 ≤ stufe ∧ stufe ≤ 2
  · right
    have h3 : ¬ 3 ≤ stufe := by omega
    cases p <;> simp [pflegeBedarf, und, ofBool, h3, hn]
  · left
    cases b <;> simp [betreuungsBedarf, und, ofBool, h, hn]

/-- Beispiel: Anwendung bei Stufe 3. -/
example : betreuungsBedarf .ja 3 false = some .nein ∨ pflegeBedarf .ja 3 false = some .nein :=
  betreuung_oder_pflege .ja .ja 3 (by decide)

/-- **Beidseitig an der Grenze:** Stufe 2 und 3, kurz und lang; über Stufe 7 keine Antwort. -/
theorem betreuung_stufen :
    betreuungsBedarf .ja 2 false = some .ja ∧ betreuungsBedarf .ja 3 false = some .nein ∧
      betreuungsBedarf .ja 3 true = some .ja ∧ pflegeBedarf .ja 2 false = some .nein ∧ pflegeBedarf .ja 3 false = some .ja ∧
      pflegeBedarf .ja 0 true = some .ja ∧ betreuungsBedarf .ja 0 false = some .nein ∧
      betreuungsBedarf .ja 1 false = some .ja ∧ betreuungsBedarf .ja 0 true = some .ja ∧
      pflegeBedarf .ja 7 false = some .ja ∧ pflegeBedarf .ja 8 false = none ∧ betreuungsBedarf .ja 9 true = none := by
  decide

/-- § 18 Abs 3 am `stichtag`: `none` vor 2022 und über Stufe 7. -/
def betreuungsbeduerftig (stichtag : Datum) (bedarf : Wertung) (stufe : Nat) (kurz : Bool) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else betreuungsBedarf bedarf stufe kurz

/-- § 18 Abs 4 am `stichtag`: `none` vor 2022 und über Stufe 7. -/
def pflegebeduerftig (stichtag : Datum) (bedarf : Wertung) (stufe : Nat) (kurz : Bool) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else pflegeBedarf bedarf stufe kurz

example : pflegebeduerftig ⟨2021, 12, 31⟩ .ja 3 false = none ∧ pflegebeduerftig ⟨2022, 1, 1⟩ .ja 3 false = some .ja ∧
    betreuungsbeduerftig ⟨2022, 1, 1⟩ .ja 2 false = some .ja := by decide +kernel

/-! ## Persönlicher Anwendungsbereich (§ 19 Abs 1) -/

/-- § 19 Abs 1 und 2: Österreichern mit Hauptwohnsitz in Tirol oder, ohne einen Hauptwohnsitz, mit Aufenthalt in Tirol, und den
    ihnen Gleichgestellten (`gleichgestellt`, Wertung; die Liste des Abs 2 samt Aufenthaltsrecht prüft das Modell nicht). Abs 3 der heutigen Fassung schließt manche
    Personen aus, die nicht Österreicher sind (`ausgeschlossen`, Wertung: etwa in den ersten drei Monaten ohne Erwerbstätigkeit,
    Grundversorgung, Touristen). Den früheren Ausschluss für alle prüft `persoenlichErfasst`. Ob für
    Gleichgestellte dieselbe Wohnsitzregel gilt, ist die Lesart des Modells. `hauptwohnsitz`: `none`, wenn die Person keinen
    Hauptwohnsitz hat; `some true`, wenn er in Tirol liegt. -/
def persoenlichKreis (oesterreich : Bool) (gleichgestellt ausgeschlossen : Wertung) (hauptwohnsitz : Option Bool)
    (aufenthaltTirol : Bool) : Wertung :=
  und (oder (ofBool oesterreich) (und gleichgestellt (nicht ausgeschlossen)))
    (ofBool (match hauptwohnsitz with | some inTirol => inTirol | none => aufenthaltTirol))

/-- **Aufenthalt nur ohne Hauptwohnsitz,** und wer nicht Österreicher ist, hängt an der Gleichstellung. -/
theorem aufenthalt_nur_ohne_hauptwohnsitz :
    persoenlichKreis true .nein .nein (some false) true = .nein ∧ persoenlichKreis true .nein .nein none true = .ja ∧
      persoenlichKreis true .nein .ja (some true) false = .ja ∧ persoenlichKreis false .nein .nein (some true) true = .nein ∧
      persoenlichKreis false .offen .nein (some true) true = .offen ∧ persoenlichKreis false .ja .nein (some true) true = .ja ∧
      persoenlichKreis false .ja .ja (some true) true = .nein ∧ persoenlichKreis false .ja .offen (some true) true = .offen := by decide

/-- § 19 am `stichtag`: `none` vor 2022. Bis 31. August 2024 schloss Abs 3 lit a (`LTI40047034`) außerdem jede Person aus, deren
    Einreise zum Zweck des Bezuges von Hilfeleistungen erfolgt ist, auch Österreicher (`einreiseZumBezug`, Wertung; ab
    1. September 2024 ohne Wirkung). Die übrigen Fallgruppen (damals lit b bis f, heute lit a bis e) stecken in `ausgeschlossen`. -/
def persoenlichErfasst (stichtag : Datum) (oesterreich : Bool) (gleichgestellt ausgeschlossen einreiseZumBezug : Wertung)
    (hauptwohnsitz : Option Bool) (aufenthaltTirol : Bool) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else
    let kreis := persoenlichKreis oesterreich gleichgestellt ausgeschlossen hauptwohnsitz aufenthaltTirol
    some (if Datum.lt stichtag fassung2024 then und kreis (nicht einreiseZumBezug) else kreis)

/-- **Einreise zum Bezug, Grenztage:** Bis 31. August 2024 sind auch Österreicher und Gleichgestellte ausgeschlossen, ab 1. September
    2024 nicht mehr. -/
theorem einreise_zum_bezug :
    persoenlichErfasst ⟨2024, 8, 31⟩ true .nein .nein .ja none true = some .nein ∧
      persoenlichErfasst ⟨2024, 9, 1⟩ true .nein .nein .ja none true = some .ja ∧
      persoenlichErfasst ⟨2024, 8, 31⟩ false .ja .nein .ja none true = some .nein ∧
      persoenlichErfasst ⟨2024, 9, 1⟩ false .ja .nein .ja none true = some .ja ∧
      persoenlichErfasst ⟨2024, 8, 31⟩ true .nein .nein .nein none true = some .ja ∧
      persoenlichErfasst ⟨2024, 8, 31⟩ true .nein .nein .offen none true = some .offen ∧
      persoenlichErfasst ⟨2021, 12, 31⟩ true .nein .nein .nein none true = none ∧
      persoenlichErfasst ⟨2022, 1, 1⟩ true .nein .nein .nein none true = some .ja := by
  decide +kernel

/-! ## Beginn des Anspruchs (§ 26 Abs 1) -/

/-- Die materielle Frist: `antrag` innerhalb von sechs Monaten ab `beginn` (Annahme 2). -/
def binnenSechsMonaten (beginn antrag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (beginn.plusMonate 6) antrag

/-- § 26 Abs 1: Ist der Antrag rechtzeitig, damit die Leistung ab der Aufnahme gebührt? `bestellung`: der Tag der Bestellung eines
    zur Antragstellung befugten Vertreters, wenn die Person bei der Aufnahme geschäftsfähigkeitsbeschränkt und nicht vertreten war,
    sonst `none`. Lesart: Auch ein Antrag, der vor dieser Bestellung gestellt wird, gilt als rechtzeitig. -/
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

/-- § 26 Abs 1 und 2: Beginn des Anspruchs. Für stationäre Pflege und Betreuung gilt die Rückwirkung auf die Aufnahme bei Antrag
    binnen sechs Monaten (Abs 1); für mobile Pflege, Kurzzeit- und Tagespflege gebührt die Leistung ab dem Tag der Antragstellung
    (Abs 2 Satz 2), auch wenn sie in einer Einrichtung erbracht wird. `aufnahme` ist der Tag der Aufnahme, bei mobiler Pflege der
    Beginn der Leistung. `none` vor dem 1. September 2024 (die frühere Fassung enthielt beide Regeln nicht). -/
def anspruchsBeginn (form : Form) (aufnahme : Datum) (bestellung : Option Datum) (antrag : Datum) : Option Beginn :=
  if Datum.lt aufnahme fassung2024 then none
  else some (match form with
    | .ambulant => .abAntrag
    | _ => match antragRechtzeitig aufnahme bestellung antrag with
      | .ja => .abAufnahme
      | .nein => .abAntrag
      | .offen => .offen)

/-- **Sechs Monate:** Aufnahme am 2. März 2026: Antrag bis 2. September 2026 (Mittwoch) wirkt ab der Aufnahme, am 3. September erst
    ab dem Antrag. Bei Kurzzeit- und Tagespflege oder mobiler Pflege wirkt auch ein früher Antrag erst ab dem Antragstag. -/
theorem antrag_in_frist :
    anspruchsBeginn .stationaerePflege ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ = some .abAufnahme ∧
      anspruchsBeginn .stationaerePflege ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ = some .abAntrag ∧
      anspruchsBeginn .stationaereBetreuung ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ = some .abAufnahme ∧
      anspruchsBeginn .ambulant ⟨2026, 3, 2⟩ none ⟨2026, 3, 9⟩ = some .abAntrag ∧
      anspruchsBeginn .stationaerePflege ⟨2024, 8, 31⟩ none ⟨2024, 9, 2⟩ = none := by
  decide +kernel

/-- **Wochenende am Ende:** Aufnahme am 5. März 2026, Ende rechnerisch Samstag, 5. September 2026: Ein Antrag am Montag,
    7. September, ist offen. -/
theorem antrag_wochenende_offen :
    anspruchsBeginn .stationaerePflege ⟨2026, 3, 5⟩ none ⟨2026, 9, 7⟩ = some .offen ∧
      anspruchsBeginn .stationaerePflege ⟨2026, 3, 5⟩ none ⟨2026, 9, 8⟩ = some .abAntrag := by
  decide +kernel

/-- **Später bestellter Vertreter:** Ohne Vertretung bei der Aufnahme am 2. März 2026 und Bestellung am 1. Juli 2026 wirkt ein Antrag
    bis 1. Jänner 2027 ab der Aufnahme. -/
theorem vertreter_verlaengert :
    anspruchsBeginn .stationaerePflege ⟨2026, 3, 2⟩ (some ⟨2026, 7, 1⟩) ⟨2026, 12, 1⟩ = some .abAufnahme ∧
      anspruchsBeginn .stationaerePflege ⟨2026, 3, 2⟩ none ⟨2026, 12, 1⟩ = some .abAntrag := by
  decide +kernel

/-! ## Qualifizierte Kurzzeitpflege (§ 24 Abs 2) -/

/-- § 24 Abs 2: Wie viele Tage qualifizierte Kurzzeitpflege (Übergangspflege) im Kalenderjahr noch möglich sind („bis zu maximal
    90 Tagen pro Kalenderjahr“), nach `bereits` verbrauchten Tagen. -/
def uebergangspflegeRest (stichtag : Datum) (bereits : Nat) : Option Nat :=
  if Datum.lt stichtag giltAb then none else some (90 - bereits)

/-- **Höchstens 90 Tage:** Nach 89 Tagen bleibt einer, ab 90 keiner. -/
theorem uebergangspflege_hoechstens :
    uebergangspflegeRest ⟨2026, 1, 1⟩ 0 = some 90 ∧ uebergangspflegeRest ⟨2026, 1, 1⟩ 89 = some 1 ∧
      uebergangspflegeRest ⟨2026, 1, 1⟩ 90 = some 0 ∧ uebergangspflegeRest ⟨2021, 12, 31⟩ 0 = none := by decide +kernel

/-! ## Mobile Pflege, Kurzzeit- und Tagespflege (§ 26 Abs 2) -/

/-- § 26 Abs 2: Voraussetzung für die Leistungen der §§ 23 bis 25. Bis 31. August 2024 ‚betreuungs- oder pflegebedürftig‘, seit
    1. September 2024 nach dem Wortlaut ‚betreuungs- und pflegebedürftig‘. Weil § 18 Abs 3 und 4 bei längerem Bedarf nicht
    beides zugleich zulassen (`betreuung_oder_pflege`), ist offen, ob das ‚und‘ wörtlich gemeint ist: Die Antwort ist offen,
    wo die beiden Lesarten verschieden ausgehen. `none` vor 2022. -/
def ambulantBeduerftig (stichtag : Datum) (betreuung pflege : Wertung) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else if Datum.lt stichtag fassung2024 then some (oder betreuung pflege)
  else some (if und betreuung pflege = oder betreuung pflege then oder betreuung pflege else .offen)

/-- **Nach dem Wortlaut offen, früher klar:** Wer nur pflegebedürftig ist, bekam bis 31. August 2024 die mobile Pflege; seit
    1. September 2024 hängt das am Verständnis des ‚und‘. -/
theorem ambulant_und_oder :
    ambulantBeduerftig ⟨2024, 8, 31⟩ .nein .ja = some .ja ∧ ambulantBeduerftig ⟨2024, 9, 1⟩ .nein .ja = some .offen ∧
      ambulantBeduerftig ⟨2024, 9, 1⟩ .nein .nein = some .nein ∧ ambulantBeduerftig ⟨2024, 9, 1⟩ .ja .ja = some .ja := by
  decide +kernel

/-- § 26 Abs 2 letzter Satz: Sind die eigenen Mittel nach § 27 einzusetzen? Für die Leistungen der §§ 23 bis 25 nicht (§§ 27 bis 29 gelten
    nicht). Der Grundsatz des § 17 Abs 2 und vereinbarte Selbstbehalte (§ 44 Abs 5, mobile Pflege) bleiben davon unberührt. -/
def eigenmittelEinzusetzen (stichtag : Datum) (form : Form) : Option Bool :=
  if Datum.lt stichtag giltAb then none else some (decide (form ≠ .ambulant))

example : eigenmittelEinzusetzen ⟨2026, 1, 1⟩ .ambulant = some false ∧
    eigenmittelEinzusetzen ⟨2026, 1, 1⟩ .stationaerePflege = some true := by decide +kernel

/-! ## Eigene Mittel (§ 27) -/

/-- § 27 Abs 2 lit a: Von Rente oder Pension (nach Abgaben und gesetzlichen Abzügen, in Cent) bleiben 20 vH außer Ansatz;
    das Ergebnis ist der anzusetzende Teil in Zehntelcent. -/
def angesetztRenteZehntel (nettoRente : Nat) : Nat := 10 * nettoRente - 2 * nettoRente

/-- § 27 Abs 2 lit b: Vom gebührenden Pflegegeld (in Cent, einschließlich des vom Pflegegeldträger einbehaltenen Teils) bleiben
    10 vH des Betrags der Stufe 3 (`stufe3`) außer Ansatz, dazu die einbehaltenen Ruhensbeträge (`ruhen`); Ergebnis in
    Zehntelcent. Wer den bereits gekürzten Auszahlungsbetrag eingibt, setzt `ruhen` auf 0. -/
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

/-- § 30 Abs 2: Letzter Tag der befristeten Versagung (Annahme 5). -/
def sperreBis (verzicht : Datum) : Datum := verzicht.plusJahre 5

/-- § 30 Abs 1 lit b und Abs 2: Sperrt ein Verzicht die Leistung am `tag`? -/
def verzichtSperrt (form : Form) (verzicht : Option Datum) (tag : Datum) : Bool :=
  match verzicht with
  | none => false
  | some v => Datum.le v tag && (match form with
    | .stationaerePflege => Datum.le tag (sperreBis v)
    | .stationaereBetreuung => true
    | .ambulant => false)

/-- § 30 Abs 1 und 2 mit § 26 Abs 2: Darf die Hilfeleistung am `tag` versagt werden? `mitwirkungVerletzt`: Verstoß gegen § 41
    (lit a); `verzicht`: Tag eines Verzichts auf Einkommensansprüche, als die Person schon betreuungs- oder pflegebedürftig war
    (lit b), sonst `none`. Für die §§ 23 bis 25 galt § 30 bis 31. August 2024 gar nicht; seither gilt lit a, aber nicht lit b.
    Vor 2022 `none`. Lit a ist nicht befristet. -/
def versagungErlaubt (form : Form) (mitwirkungVerletzt : Bool) (verzicht : Option Datum) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb then none
  else if decide (form = .ambulant) && Datum.lt tag fassung2024 then some false
  else some (mitwirkungVerletzt || verzichtSperrt form verzicht tag)

/-- **Höchstens fünf Jahre bei stationärer Pflege:** Verzicht am 10. März 2025: am 10. März 2030 noch, am 11. März nicht mehr;
    für andere Hilfeleistungen nennt Abs 2 keine Befristung. -/
theorem sperre_stationaer_endet :
    versagungErlaubt .stationaerePflege false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 10⟩ = some true ∧
      versagungErlaubt .stationaerePflege false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some false ∧
      versagungErlaubt .stationaereBetreuung false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some true ∧
      versagungErlaubt .stationaerePflege true none ⟨2030, 3, 11⟩ = some true ∧
      versagungErlaubt .stationaerePflege false none ⟨2030, 3, 11⟩ = some false ∧
      versagungErlaubt .ambulant true none ⟨2021, 12, 31⟩ = none := by decide +kernel

/-- **Mobile Pflege:** Ein Verzicht sperrt sie nie; die fehlende Mitwirkung zählt erst seit 1. September 2024. -/
theorem ambulant_versagung :
    versagungErlaubt .ambulant false (some ⟨2025, 3, 10⟩) ⟨2026, 1, 1⟩ = some false ∧
      versagungErlaubt .ambulant true none ⟨2024, 8, 31⟩ = some false ∧
      versagungErlaubt .ambulant true none ⟨2024, 9, 1⟩ = some true := by decide +kernel

/-- § 30 Abs 2: Der versagte Betrag ist mit dem Wert der Einkommensansprüche begrenzt (lit b, stationäre Pflege). -/
def versagterBetrag (beantragt wert bisherVersagt : Nat) : Nat := min beantragt (wert - bisherVersagt)

/-- **Deckel:** Nie mehr als der restliche Wert des Verzichts. -/
theorem versagung_deckel (b w v : Nat) : versagterBetrag b w v ≤ w - v := Nat.min_le_right _ _

example : versagterBetrag 100000 300000 250000 = 50000 ∧ versagterBetrag 100000 300000 0 = 100000 ∧
    versagterBetrag 100000 300000 300000 = 0 := by decide

/-- Am 1. September 2024 rechnet der Anspruchsbeginn bereits. -/
example : anspruchsBeginn .stationaerePflege ⟨2024, 9, 1⟩ none ⟨2024, 9, 1⟩ = some .abAufnahme := by decide +kernel

end AustrianLawLean.TirHPG.Hilfeleistung
