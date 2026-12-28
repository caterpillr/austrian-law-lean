import AustrianLawLean.StmkTanzG.Betrieb

/-!
# Steiermärkisches Tanzschulgesetz 2014: Fortbildung im Ausland, Anerkennung von Ausbildungen und Verband der Tanzlehrer

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001173, Fassung vom 28. Dezember 2026 (LGBl. Nr. 65/2014, zuletzt geändert durch
LGBl. Nr. 68/2025; § 12 Abs 2 und § 19 Abs 2 in der Fassung LGBl. Nr. 136/2016).

Zitate (Dokumentnummern `LST…`):
* **§ 12 Abs 2** (`LST40020514`, Auszug): „gelten als Fortbildungslehrgänge nach diesem Gesetz und sind dem Verband zu melden.“
* **§ 18** (`LST40016839`, Auszug): „die den Anforderungen gemäß § 11 entspricht, sind Prüfungen bzw. Ausbildungen nach diesem Gesetz
  gleichzuhalten.“
* **§ 19 Abs 4** (`LST40020515`, Auszug): „durch ein anderes Bundesland gilt auch für die Steiermark.“
* **§ 20 Abs 3** (`LST40016841`, Auszug): „Außerordentliche Mitglieder haben kein Stimmrecht.“
* **§ 20 Abs 3** (`LST40016841`, Auszug): „die nicht in einer Tanzschule tätig sind, an, wenn sie dies beantragen.“
* **§ 20 Abs 5** (`LST40016841`, Auszug): „Die ordentlichen und außerordentlichen Mitglieder haben einen jährlichen Pflichtbeitrag zu leisten.“
* **§ 22 Abs 3** (`LST40016843`, Auszug): „und mindestens vier weiteren Mitgliedern. Die Vollversammlung wählt alle drei Jahre“.
* **§ 22 Abs 3** (`LST40016843`, Auszug): „Bei der Wahl der übrigen Vorstandsmitglieder ist darauf zu achten, dass Tanzschulinhaberinnen/Tanzschulinhaber
  und Tanzlehrerinnen/Tanzlehrer im gleichen Verhältnis im Vorstand vertreten sind.“
* **§ 23 Abs 5** (`LST40016844`, Auszug): „Die Genehmigung darf nur versagt werden, wenn die Satzung gegen gesetzliche Bestimmungen verstoßen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit Stichtag antworten mit `none` vor dem 24. Juni 2014 (§ 27 Abs 1); für § 12 Abs 2 vor dem 26. November 2016 (§ 27a Abs 1). Auch § 19 Abs 4 antwortet erst ab diesem Tag: § 27a
nennt ihn nicht, seine frühere Fassung ist aber nicht geprüft.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `ris.py judikatur --suchworte Tanzschule` (Justiz: 5 Treffer; LVwG: 13 Treffer, die 10 gezeigten zu anderen
Gesetzen) und `--suchworte Tanzlehrer --gericht Vwgh` (1 Treffer: VwGH 2013/02/0175 zum NÖ Veranstaltungsgesetz 2007). Zu den modellierten Stellen wurde keine Entscheidung gefunden.

## Befunde

* **Tanzlehrer ohne Tanzschule ohne Antrag (`stmk_mitglied_ohne_antrag`):** § 20 Abs 2 Z 2 zählt alle Tanzlehrer zu den ordentlichen Mitgliedern,
  Abs 3 führt jene ohne Tanzschule erst auf Antrag als außerordentliche. Ohne Antrag lässt das Modell die Mitgliedsart, das Stimmrecht und die Beitragspflicht offen.
* **Stimmrecht und Beitrag laufen auseinander (`stmk_beitrag_ohne_stimme`):** Außerordentliche Mitglieder zahlen den Pflichtbeitrag, haben aber kein
  Stimmrecht.
* **Vorstand mindestens sechs (`stmk_vorstand_grenze`):** Obfrau, Stellvertretung und mindestens vier weitere Mitglieder.

**Annahmen und Lesarten:**
* *Lesart (§ 22 Abs 3):* „im gleichen Verhältnis“ kann gleiche Zahl oder Verhältnis nach den Mitgliedern heißen; bei gleicher Zahl ist die Pflicht
  jedenfalls erfüllt, sonst `offen`. Es ist eine Pflicht zum Bedachtnehmen, keine Wirksamkeitsvoraussetzung.
* *Lesart (§ 20 Abs 2, 3):* Wer in einer Tanzschule tätig ist, fällt nur unter Abs 2.
* *Lesart (§ 23 Abs 5):* „nur“ nennt die Versagungsgründe abschließend.
* *Lesart (§ 22 Abs 3):* „alle drei Jahre“ wird als dritter Jahrestag der letzten Wahl gerechnet; das Gesetz nennt keinen Tag.
* *Lesart (§ 22 Abs 3 Satz 3):* „einfache Stimmenmehrheit“: mehr Ja- als Nein-Stimmen.

## Nicht modelliert

§ 19 Abs 1 bis 3 (Verweis auf die Richtlinie und das Anerkennungsgesetz, Bescheid), § 20 Abs 1 (Rechtsnatur, Sitz), § 20 Abs 5 Satz 2 (Höhe des
Beitrags nach dem Bedarf), § 21 (Aufgabenkatalog), § 23 Abs 1 bis 4 (Satzungsinhalt und Organaufgaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 18, 19, 20, 22, 23 Steiermärkisches Tanzschulgesetz 2014 | `stmk_mitglied_ohne_antrag`, `stmk_beitrag_ohne_stimme`, `stmk_vorstand_grenze`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkTanzG.Betrieb

namespace AustrianLawLean.StmkTanzG.Anerkennung

/-! ## Fortbildung und Anerkennung (§§ 12 Abs 2, 18, 19) -/

/-- Fassung ab 26. November 2016 (§ 27a Abs 1; für § 19 Abs 4 vorsichtshalber, siehe Dateikopf). -/
def ab2016 {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le fortbildungAb stichtag then some x else none

/-- § 12 Abs 2: Ein Lehrgang in einem EU-Mitgliedstaat, EWR-Vertragsstaat oder der Schweiz gilt als Fortbildungslehrgang und ist dem Verband zu melden.
Für andere Staaten sagt der Text nichts (`offen`); inländische Lehrgänge führt der Verband durch (Abs 1). -/
def lehrgangZaehlt (stichtag : Datum) (euEwrOderSchweiz : Bool) : Option Wertung :=
  ab2016 stichtag (if euEwrOderSchweiz then .ja else .offen)

/-- § 18: Eine in einem anderen Bundesland absolvierte Ausbildung oder Prüfung ist gleichzuhalten, wenn sie den Anforderungen des § 11 entspricht
(Wertung) oder eine Verordnung sie nennt. -/
def anderesLandGleich (stichtag : Datum) (entsprichtPar11 : Wertung) (inVerordnung : Bool) : Option Wertung :=
  inFassung stichtag (Wertung.oder entsprichtPar11 (Wertung.ofBool inVerordnung))

/-- § 19 Abs 4: Die in einem anderen Bundesland ausgesprochene Anerkennung eines Nachweises eines Staatsangehörigen nach Abs 2 gilt auch in der
Steiermark. Für andere Fälle sagt Abs 4 nichts (`offen`). -/
def anerkennungGiltInStmk (stichtag : Datum) (angehoerigNachAbs2 anderesLandAnerkannt : Bool) : Option Wertung :=
  ab2016 stichtag (if angehoerigNachAbs2 && anderesLandAnerkannt then .ja else .offen)

/-- Ohne Anforderungen und ohne Verordnung nicht gleichgehalten. -/
theorem stmk_anerkennung_faelle :
    anderesLandGleich ⟨2027, 1, 1⟩ .ja false = some .ja ∧ anderesLandGleich ⟨2027, 1, 1⟩ .nein true = some .ja ∧
    anderesLandGleich ⟨2027, 1, 1⟩ .nein false = some .nein ∧ anderesLandGleich ⟨2027, 1, 1⟩ .offen false = some .offen ∧
    anerkennungGiltInStmk ⟨2027, 1, 1⟩ true true = some .ja ∧ anerkennungGiltInStmk ⟨2027, 1, 1⟩ false true = some .offen ∧
    anerkennungGiltInStmk ⟨2027, 1, 1⟩ true false = some .offen ∧ anerkennungGiltInStmk ⟨2016, 11, 25⟩ true true = none ∧
    lehrgangZaehlt ⟨2027, 1, 1⟩ true = some .ja ∧ lehrgangZaehlt ⟨2027, 1, 1⟩ false = some .offen ∧
    lehrgangZaehlt ⟨2016, 11, 25⟩ true = none := by decide +kernel

/-! ## Verband: Mitgliedschaft (§ 20) -/

/-- Wer dem Verband beitreten soll oder ihm angehört. -/
structure Person where
  /-- Tanzschulinhaberin oder -inhaber. -/
  inhaber : Bool
  /-- Geprüfte Tanzlehrerin oder -lehrer. -/
  tanzlehrer : Bool
  /-- Assistentin während der Ausbildung. -/
  assistent : Bool
  /-- In einer Tanzschule tätig. -/
  inTanzschuleTaetig : Bool
  /-- Antrag auf außerordentliche Mitgliedschaft. -/
  antrag : Bool
  /-- Als besondere Förderin erwiesen (Abs 4). -/
  foerderer : Bool
  deriving Repr, DecidableEq

/-- Art der Mitgliedschaft. -/
inductive Mitglied where
  | ordentlich | ausserordentlich | foerdernd | keines | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 2 bis 4. -/
def mitgliedsart (stichtag : Datum) (p : Person) : Option Mitglied :=
  inFassung stichtag <|
    if p.inhaber || (p.tanzlehrer && p.inTanzschuleTaetig) then .ordentlich
    else if p.tanzlehrer then (if p.antrag then .ausserordentlich else .offen)
    else if p.assistent && p.antrag then .ausserordentlich
    else if p.foerderer then .foerdernd
    else .keines

/-- § 20 Abs 3 und 4: Nur ordentliche Mitglieder stimmen ab. -/
def stimmrecht : Mitglied → Wertung
  | .ordentlich => .ja
  | .offen => .offen
  | _ => .nein

/-- § 20 Abs 5: Pflichtbeitrag der ordentlichen und außerordentlichen Mitglieder. Bei offener Mitgliedsart ist offen, ob überhaupt eine
Mitgliedschaft besteht (ohne Antrag keine außerordentliche), also auch der Beitrag. -/
def beitragspflichtig : Mitglied → Wertung
  | .ordentlich | .ausserordentlich => .ja
  | .offen => .offen
  | .foerdernd | .keines => .nein

/-- Muster: geprüfte Lehrperson ohne Tanzschule. -/
def lehrerOhneSchule : Person :=
  { inhaber := false, tanzlehrer := true, assistent := false, inTanzschuleTaetig := false, antrag := false, foerderer := false }

/-- Ohne Antrag bleibt die Art offen; mit Antrag außerordentlich; in der Tanzschule ordentlich. -/
theorem stmk_mitglied_ohne_antrag :
    mitgliedsart ⟨2027, 1, 1⟩ lehrerOhneSchule = some .offen ∧
    mitgliedsart ⟨2027, 1, 1⟩ { lehrerOhneSchule with antrag := true } = some .ausserordentlich ∧
    mitgliedsart ⟨2027, 1, 1⟩ { lehrerOhneSchule with inTanzschuleTaetig := true } = some .ordentlich ∧
    mitgliedsart ⟨2027, 1, 1⟩ { lehrerOhneSchule with tanzlehrer := false, inhaber := true } = some .ordentlich ∧
    mitgliedsart ⟨2027, 1, 1⟩ { lehrerOhneSchule with tanzlehrer := false, assistent := true, antrag := true } = some .ausserordentlich ∧
    mitgliedsart ⟨2027, 1, 1⟩ { lehrerOhneSchule with tanzlehrer := false, assistent := true } = some .keines ∧
    mitgliedsart ⟨2027, 1, 1⟩ { lehrerOhneSchule with tanzlehrer := false, foerderer := true } = some .foerdernd := by decide

/-- Wer zahlt, hat nicht notwendig Stimmrecht: außerordentliche Mitglieder zahlen und stimmen nicht; fördernde zahlen nicht. -/
theorem stmk_beitrag_ohne_stimme :
    beitragspflichtig .ausserordentlich = .ja ∧ stimmrecht .ausserordentlich = .nein ∧ beitragspflichtig .foerdernd = .nein ∧
    stimmrecht .foerdernd = .nein ∧ stimmrecht .ordentlich = .ja ∧ beitragspflichtig .ordentlich = .ja ∧ beitragspflichtig .offen = .offen := by decide

/-! ## Verband: Vorstand und Wahl (§ 22 Abs 3) -/

/-- Zusammensetzung des Vorstands. -/
structure Vorstand where
  /-- Obfrau und Stellvertretung stammen aus der Mitte der Tanzschulinhaber. -/
  spitzeAusInhabern : Bool
  /-- Weitere Mitglieder, die Tanzschulinhaber sind. -/
  weitereInhaber : Nat
  /-- Weitere Mitglieder, die Tanzlehrer sind. -/
  weitereLehrer : Nat
  deriving Repr, DecidableEq

/-- § 22 Abs 3: mindestens vier weitere Mitglieder neben Obfrau und Stellvertretung, Spitze aus den Inhabern. -/
def vorstandBesetzt (stichtag : Datum) (v : Vorstand) : Option Bool :=
  inFassung stichtag (v.spitzeAusInhabern && decide (4 ≤ v.weitereInhaber + v.weitereLehrer))

/-- § 22 Abs 3 letzter Satz: „im gleichen Verhältnis“: bei gleicher Zahl erfüllt, sonst offen. -/
def verhaeltnisBeachtet (stichtag : Datum) (v : Vorstand) : Option Wertung :=
  inFassung stichtag (if v.weitereInhaber == v.weitereLehrer then .ja else .offen)

/-- Größe des Vorstands samt Obfrau und Stellvertretung. -/
def vorstandGroesse (v : Vorstand) : Nat := 2 + v.weitereInhaber + v.weitereLehrer

/-- Ein ordnungsgemäß besetzter Vorstand hat mindestens sechs Mitglieder. -/
theorem stmk_vorstand_grenze (s : Datum) (v : Vorstand) (h : vorstandBesetzt s v = some true) : 6 ≤ vorstandGroesse v := by
  unfold vorstandBesetzt inFassung at h
  split at h
  · simp only [Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq] at h
    unfold vorstandGroesse
    omega
  · simp at h

/-- Anwendung: Ein Vorstand mit zwei Inhabern und zwei Lehrern als weitere Mitglieder hat sechs Personen. -/
example : 6 ≤ vorstandGroesse ⟨true, 2, 2⟩ := stmk_vorstand_grenze ⟨2027, 1, 1⟩ _ (by decide)

/-- Grenzen: vier weitere Mitglieder genügen, drei nicht; ohne Inhaber an der Spitze nicht; 2 zu 2 erfüllt das Verhältnis. -/
theorem stmk_vorstand_faelle :
    vorstandBesetzt ⟨2027, 1, 1⟩ ⟨true, 2, 2⟩ = some true ∧ vorstandBesetzt ⟨2027, 1, 1⟩ ⟨true, 1, 2⟩ = some false ∧
    vorstandBesetzt ⟨2027, 1, 1⟩ ⟨false, 3, 3⟩ = some false ∧ verhaeltnisBeachtet ⟨2027, 1, 1⟩ ⟨true, 2, 2⟩ = some .ja ∧
    verhaeltnisBeachtet ⟨2027, 1, 1⟩ ⟨true, 3, 1⟩ = some .offen ∧ vorstandGroesse ⟨true, 2, 2⟩ = 6 := by decide

/-- § 22 Abs 3 Satz 3: gewählt ist, wer mehr Ja- als Nein-Stimmen hat. -/
def gewaehlt (stichtag : Datum) (ja nein : Nat) : Option Bool :=
  inFassung stichtag (decide (nein < ja))

/-- § 22 Abs 3 Satz 2: Ist die nächste Wahl fällig („alle drei Jahre“)? Nach dem dritten Jahrestag ja, davor nein, am Jahrestag offen. -/
def neuwahlFaellig (stichtag letzteWahl : Datum) : Option Wertung :=
  inFassung stichtag <|
    let ende := Datum.plusJahre letzteWahl 3
    if Datum.lt stichtag ende then .nein else if Datum.lt ende stichtag then .ja else .offen

/-- Stimmengleichheit reicht nicht; Wahl am 15. 5. 2027: am 14. 5. 2030 nicht fällig, am Jahrestag offen, am 16. 5. fällig. -/
theorem stmk_wahl_faelle :
    gewaehlt ⟨2027, 1, 1⟩ 5 4 = some true ∧ gewaehlt ⟨2027, 1, 1⟩ 4 4 = some false ∧
    neuwahlFaellig ⟨2030, 5, 14⟩ ⟨2027, 5, 15⟩ = some .nein ∧ neuwahlFaellig ⟨2030, 5, 15⟩ ⟨2027, 5, 15⟩ = some .offen ∧
    neuwahlFaellig ⟨2030, 5, 16⟩ ⟨2027, 5, 15⟩ = some .ja := by decide +kernel

/-! ## Satzung (§ 23 Abs 5) -/

/-- § 23 Abs 5: Liegt ein Versagungsgrund vor? Versagt werden darf nur, wenn die Satzung gegen Gesetze verstößt oder die ordnungsgemäße
Besorgung der Geschäfte nicht gewährleistet (beides Wertungen). -/
def versagungsgrundVorliegt (stichtag : Datum) (gesetzwidrig ordnungNichtGewaehrleistet : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.oder gesetzwidrig ordnungNichtGewaehrleistet)

/-- Ohne die beiden Gründe darf nicht versagt werden. -/
theorem stmk_satzung_faelle :
    versagungsgrundVorliegt ⟨2027, 1, 1⟩ .nein .nein = some .nein ∧ versagungsgrundVorliegt ⟨2027, 1, 1⟩ .ja .nein = some .ja ∧
    versagungsgrundVorliegt ⟨2027, 1, 1⟩ .nein .ja = some .ja ∧ versagungsgrundVorliegt ⟨2027, 1, 1⟩ .offen .nein = some .offen := by decide

end AustrianLawLean.StmkTanzG.Anerkennung
