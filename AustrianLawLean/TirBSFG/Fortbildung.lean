import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Bergsportführergesetz: Fortbildungspflicht und Entzug wegen versäumter Fortbildung (§§ 9, 13, 17, 22, 25, 25c, 25j)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 30. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 13 (`LTI40046079`,
ab 3. Juli 2021), § 25 (`LTI40044667`, ab 30. Juli 2020), § 25j (`LTI40046100`, ab 3. Juli 2021), § 9 (`LTI40046077`),
§ 17 (`LTI40046081`), § 22 (`LTI40046082`), § 25c (`LTI40046086`).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 13 Abs 2**: „Jeder Berg- und Schiführer ist verpflichtet, alle vier Jahre an einer Fortbildungsveranstaltung teilzunehmen, soweit
  im Abs. 4 nichts anderes bestimmt ist. Ist ein Berg- und Schiführer aus gesundheitlichen, beruflichen oder sonstigen triftigen
  Gründen an der Teilnahme an der betreffenden Fortbildungsveranstaltung verhindert, so hat er an der nächsten
  Fortbildungsveranstaltung teilzunehmen.“
* **§ 13 Abs 4** (Anfang): „Berg- und Schiführer, die das 65. Lebensjahr vollendet haben, sind nicht mehr verpflichtet, an
  Fortbildungsveranstaltungen teilzunehmen.“
* **§ 13 Abs 5**: „Die Teilnahme an einer Fortbildungsveranstaltung für Schluchtenführer oder für Sportkletterlehrer ersetzt die
  Teilnahme an einer Fortbildungsveranstaltung nach Abs. 1.“
* **§ 25 Abs 2** (Anfang): „Jeder Schluchtenführer ist verpflichtet, alle vier Jahre an einer Fortbildungsveranstaltung teilzunehmen.“
* **§ 25j Abs 2** (Anfang): „Jeder Sportkletterlehrer und Sportkletterlehreranwärter ist verpflichtet, alle vier Jahre an einer
  Fortbildungsveranstaltung teilzunehmen.“
* **§ 25j Abs 4** (Anfang): „Sportkletterlehrer, die das 65. Lebensjahr vollendet haben, sind nicht mehr verpflichtet, an
  Fortbildungsveranstaltungen teilzunehmen.“
* **§ 9 Abs 2 lit b**: „ein Berg- und Schiführer der Verpflichtung zur Teilnahme an Fortbildungsveranstaltungen nach § 13 Abs. 2
  öfter als zweimal nicht nachgekommen ist“
* **§ 17**: „§ 9 mit Ausnahme des Abs. 2 lit. b sinngemäß“

## Annahmen und Lesarten

1. **Vier Jahre (§§ 13, 25, 25j)**: Der Text sagt nur ‚alle vier Jahre‘, nicht, wann die Reihe beginnt. Lesart: ab der letzten
   Teilnahme (Eingabe `letzte`); bis einschließlich zum Tag, an dem vier Jahre vollendet sind, ist die Pflicht erfüllt, danach nicht.
   Ohne eine frühere Teilnahme ist der Beginn unbekannt (`offen`). `letzte` ist die letzte zählende Teilnahme: an der eigenen oder
   an einer ersetzenden Veranstaltung (§§ 13 Abs 5, 25 Abs 4, 25j Abs 5). Gegenlesarten (Reihe ab Prüfung oder ab Verleihung, oder
   Teilnahme an jeder Veranstaltungsperiode) sind nicht ausgeschlossen. Ein Fristende an einem Samstag, Sonntag oder Feiertag wird
   nicht verschoben (Lesart: Zeitraum ohne Handlung an einem bestimmten Tag).
2. **Verhinderung (§§ 13, 25, 25j Abs 2)**: Ob ein triftiger Grund vorliegt, ist eine Wertung. Liegt er vor, ist an der nächsten
   Fortbildungsveranstaltung teilzunehmen; wann diese stattfindet, weiß das Modell nicht.
3. **Alter**: Das 65. Lebensjahr ist am 65. Geburtstag vollendet (Lebensalter nach `Grundlagen`). Die Befreiung nennt § 13 Abs 4 für
   Berg- und Schiführer und § 25j Abs 4 für Sportkletterlehrer. § 25 (Schluchtenführer) und § 25j Abs 4 für Anwärter nennen keine:
   Die Pflicht gilt dort nach dem Wortlaut auch ab 65.
4. **Bergwanderführer**: § 17 nennt für sie § 5, § 6 (teilweise), § 7, § 8 und § 9 (ohne Abs 2 lit b), aber nicht § 13. Eine
   Fortbildungspflicht steht in den gelesenen Bestimmungen nicht; das Modell sagt `keinePflichtGenannt`, nicht ‚frei‘.
   Wer Berg- und Schiführer ist, hat damit auch die Befugnis als Bergwanderführer (VwGH Ra 2016/10/0061, siehe
   `TirBSFG.Befugnisse`); dann gilt die Pflicht als Berg- und Schiführer.
5. **Entzug (§ 9 Abs 2 lit b)**: Für Schluchtenführer (§ 22) und Sportkletterlehrer (§ 25c) gilt § 9 sinngemäß, also mit lit b;
   gezählt werden die Versäumnisse der je eigenen Fortbildung (Analogie zu § 13 Abs 2: §§ 25, 25j Abs 2). Für Anwärter gibt es keine
   Befugnis, die entzogen werden könnte (`none`).

## Geltungsbeginn

§ 13 gilt im modellierten Wortlaut ab 3. Juli 2021, § 25 ab 30. Juli 2020, § 25j ab 3. Juli 2021; davor `offen`. Die
früheren Fassungen der §§ 13 (`LTI40044665`) und 25 (`LTI40039590`) ordnen dieselbe Vierjahrespflicht an, sind aber nicht modelliert.

## Rechtsprechung

Zu §§ 13 Abs 2, 25 Abs 2 und 25j Abs 2 nennt die Liste der Rechtssätze zum Bergsportführergesetz (Abfrage
`judikatur "BergsportführerG Tir 1998"`) keine Entscheidung. Zu § 13 Abs 4 siehe `Befugnisse`.

## Nicht modelliert

* **§ 13 Abs 1 und 3, § 25 Abs 1 und 3, § 25j Abs 1 und 3**: Durchführung der Veranstaltungen, Teilnahmeberechtigung,
  Anerkennung fremder Veranstaltungen (eine anerkannte Veranstaltung gilt als `letzte` Teilnahme).
* **§ 13 Abs 4 Satz 2 und § 25j Abs 4 Satz 2** (eingeschränkte Befugnis ab 65): siehe `Befugnisse`.
* **§ 38 Abs 3** (Winterfortbildung der alten Bergwanderführerprüfung): Übergang, nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p13@LTI40046079/abs1/satz1-2: Veranstaltungen des Verbands und Teilnahmeberechtigung
@nicht-modelliert 10000261/p13@LTI40046079/abs2/satz3: Bestätigung der Teilnahme
@nicht-modelliert 10000261/p13@LTI40046079/abs3: Anerkennung fremder Veranstaltungen
@nicht-modelliert 10000261/p25@LTI40044667/abs1/satz1-2: Veranstaltungen und Teilnahmeberechtigung
@nicht-modelliert 10000261/p25@LTI40044667/abs2/satz3: Bestätigung der Teilnahme
@nicht-modelliert 10000261/p25@LTI40044667/abs3: Anerkennung fremder Veranstaltungen
@nicht-modelliert 10000261/p25j@LTI40046100/abs1/satz1-2: Veranstaltungen und Teilnahmeberechtigung
@nicht-modelliert 10000261/p25j@LTI40046100/abs2/satz3: Bestätigung der Teilnahme
@nicht-modelliert 10000261/p25j@LTI40046100/abs3: Anerkennung fremder Veranstaltungen

-/

-- Modultabelle: §§ 9, 13, 17, 22, 25, 25c, 25j Tiroler Bergsportführergesetz | `entzug_ab_dem_dritten`, `ab65_je_beruf`

namespace AustrianLawLean.TirBSFG.Fortbildung

open AustrianLawLean.Grundlagen

/-- Die Berufsgruppen des Gesetzes, für die die Fortbildung unterschiedlich geregelt ist. -/
inductive Beruf where
  | bergUndSchifuehrer
  | bergwanderfuehrer
  | schluchtenfuehrer
  | sportkletterlehrer
  | sportkletteranwaerter
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Fortbildungspflicht an einem Stichtag. -/
inductive Pflicht where
  /-- Die gelesenen Bestimmungen nennen keine Fortbildungspflicht (Bergwanderführer). -/
  | keinePflichtGenannt
  /-- §§ 13 Abs 4, 25j Abs 4: ab dem vollendeten 65. Lebensjahr keine Pflicht mehr. -/
  | befreit
  /-- Die letzte zählende Teilnahme liegt nicht mehr als vier Jahre zurück. -/
  | erfuellt
  /-- Die vier Jahre sind abgelaufen und kein triftiger Grund hindert. -/
  | versaeumt
  /-- Die vier Jahre sind abgelaufen, ein triftiger Grund hindert: an der nächsten Veranstaltung teilnehmen. -/
  | naechsteVeranstaltung
  /-- Vor dem ersten Tag der modellierten Fassung (die frühere Fassung ist nicht modelliert), Beginn der Reihe unbekannt oder der
  triftige Grund offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Erster Tag der modellierten Fassung der Fortbildungsbestimmung des Berufs (§ 25: 30. Juli 2020, sonst 3. Juli 2021). -/
def fassungAb : Beruf → Datum
  | .schluchtenfuehrer => ⟨2020, 7, 30⟩
  | _ => ⟨2021, 7, 3⟩

/-- §§ 13 Abs 4, 25j Abs 4: Befreit ab dem 65. Geburtstag sind nur Berg- und Schiführer und Sportkletterlehrer.

@key 10000261/p13@LTI40046079/abs4/satz1
@key 10000261/p25j@LTI40046100/abs4/satz1 -/
def altersbefreit (b : Beruf) (geburtstag stichtag : Datum) : Bool :=
  (b == .bergUndSchifuehrer || b == .sportkletterlehrer) && decide (65 ≤ Datum.lebensalter geburtstag stichtag)

/-- §§ 13 Abs 2, 25 Abs 2, 25j Abs 2: Stand der Pflicht am `stichtag`. `letzte` ist der Tag der letzten zählenden
Teilnahme, `verhindert` die Wertung ‚an der betreffenden Veranstaltung aus triftigem Grund verhindert‘.

@key 10000261/p13@LTI40046079/abs2/satz1-2
@key 10000261/p25@LTI40044667/abs2/satz1-2
@key 10000261/p25j@LTI40046100/abs2/satz1-2 -/
def pflicht (b : Beruf) (geburtstag stichtag : Datum) (letzte : Option Datum) (verhindert : Wertung.Wertung) : Pflicht :=
  if stichtag.lt (fassungAb b) then .offen
  else if b == .bergwanderfuehrer then .keinePflichtGenannt
  else if altersbefreit b geburtstag stichtag then .befreit
  else match letzte with
    | none => .offen
    | some d =>
      if stichtag.lt d then .offen
      else if stichtag.le (d.plusJahre 4) then .erfuellt
      else match verhindert with
        | .ja => .naechsteVeranstaltung
        | .nein => .versaeumt
        | .offen => .offen

/-- § 9 Abs 2 lit b (für Schluchtenführer und Sportkletterlehrer sinngemäß): Ist der Entzug wegen versäumter Fortbildung
geboten? Für Bergwanderführer gilt lit b nicht (§ 17), für Anwärter gibt es keine Befugnis (`none`).

@key 10000261/p17@LTI40046081/t1
@key 10000261/p22@LTI40046082/t1
@key 10000261/p25c@LTI40046086/t1 -/
def entzugWegenFortbildung (b : Beruf) (versaeumt : Nat) : Option Bool :=
  match b with
  | .sportkletteranwaerter => none
  | .bergwanderfuehrer => some false
  | _ => some (decide (2 < versaeumt))

/-- §§ 13 Abs 5, 25 Abs 4, 25j Abs 5: Ersetzt die Teilnahme an einer Fortbildung für den Beruf `besucht` die Pflichtfortbildung des
Berufs `pflichtig`? Untereinander ersetzen einander Berg- und Schiführer, Schluchtenführer und Sportkletterlehrer; für Anwärter steht nur
in § 25j Abs 5, dass auch die Fortbildung der Berg- und Schiführer und der Schluchtenführer sie ersetzt. Die eigene Veranstaltung zählt
selbst.

@key 10000261/p13@LTI40046079/abs5
@key 10000261/p25@LTI40044667/abs4
@key 10000261/p25j@LTI40046100/abs5 -/
def ersetztFortbildung (besucht pflichtig : Beruf) : Bool :=
  besucht == pflichtig ||
  match pflichtig with
  | .bergUndSchifuehrer => besucht == .schluchtenfuehrer || besucht == .sportkletterlehrer
  | .schluchtenfuehrer => besucht == .bergUndSchifuehrer || besucht == .sportkletterlehrer
  | .sportkletterlehrer | .sportkletteranwaerter => besucht == .bergUndSchifuehrer || besucht == .schluchtenfuehrer
  | .bergwanderfuehrer => false

theorem tirbsfg_ersetzung :
    ersetztFortbildung .schluchtenfuehrer .bergUndSchifuehrer = true ∧
    ersetztFortbildung .sportkletterlehrer .schluchtenfuehrer = true ∧
    ersetztFortbildung .bergUndSchifuehrer .sportkletteranwaerter = true ∧
    ersetztFortbildung .sportkletterlehrer .sportkletteranwaerter = false ∧
    ersetztFortbildung .bergwanderfuehrer .bergUndSchifuehrer = false ∧
    ersetztFortbildung .bergUndSchifuehrer .schluchtenfuehrer = true ∧
    ersetztFortbildung .bergwanderfuehrer .schluchtenfuehrer = false ∧
    ersetztFortbildung .sportkletteranwaerter .schluchtenfuehrer = false ∧
    ersetztFortbildung .sportkletteranwaerter .bergUndSchifuehrer = false ∧
    ersetztFortbildung .bergUndSchifuehrer .bergwanderfuehrer = false := by
  decide

/-! ## Sätze -/

/-- Ein Bergwanderführer verliert die Befugnis nie wegen versäumter Fortbildung, gleich wie oft (§ 17). (Ausgewiesen: entfaltet nur die Definition.) -/
theorem entzug_bergwanderfuehrer_nie (n : Nat) : entzugWegenFortbildung .bergwanderfuehrer n = some false := rfl

example : entzugWegenFortbildung .bergwanderfuehrer 10 = some false := entzug_bergwanderfuehrer_nie 10

/-- Für die übrigen Befugten mit Fortbildungspflicht beginnt der Entzug beim dritten Versäumnis, nicht beim zweiten. -/
theorem entzug_ab_dem_dritten (b : Beruf) (h : b = .bergUndSchifuehrer ∨ b = .schluchtenfuehrer ∨ b = .sportkletterlehrer)
    (n : Nat) : entzugWegenFortbildung b n = some true ↔ 3 ≤ n := by
  rcases h with h | h | h <;> subst h <;> simp [entzugWegenFortbildung] <;> omega

example : entzugWegenFortbildung .schluchtenfuehrer 3 = some true :=
  (entzug_ab_dem_dritten .schluchtenfuehrer (Or.inr (Or.inl rfl)) 3).mpr (by omega)

/-- Ab 65 befreit sind nur Berg- und Schiführer und Sportkletterlehrer; Schluchtenführer und Sportkletterlehreranwärter
nicht. -/
theorem ab65_je_beruf :
    altersbefreit .bergUndSchifuehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = true
    ∧ altersbefreit .sportkletterlehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = true
    ∧ altersbefreit .schluchtenfuehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = false
    ∧ altersbefreit .sportkletteranwaerter ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = false
    ∧ altersbefreit .bergUndSchifuehrer ⟨1961, 3, 2⟩ ⟨2026, 3, 1⟩ = false := by
  decide

/-- Vier-Jahres-Grenze: am Jahrestag noch erfüllt, einen Tag später bei fehlendem Hinderungsgrund versäumt. -/
theorem tirbsfg_vier_jahre_grenze :
    pflicht .bergUndSchifuehrer ⟨1980, 1, 1⟩ ⟨2026, 6, 15⟩ (some ⟨2022, 6, 15⟩) .nein = .erfuellt
    ∧ pflicht .bergUndSchifuehrer ⟨1980, 1, 1⟩ ⟨2026, 6, 16⟩ (some ⟨2022, 6, 15⟩) .nein = .versaeumt
    ∧ pflicht .bergUndSchifuehrer ⟨1980, 1, 1⟩ ⟨2026, 6, 16⟩ (some ⟨2022, 6, 15⟩) .ja = .naechsteVeranstaltung
    ∧ pflicht .bergUndSchifuehrer ⟨1980, 1, 1⟩ ⟨2026, 6, 16⟩ (some ⟨2022, 6, 15⟩) .offen = .offen := by
  decide

/-- Fassungsgrenzen: Bergführer ab 3. Juli 2021, Schluchtenführer schon ab 30. Juli 2020. -/
theorem tirbsfg_fassung_grenze :
    pflicht .bergUndSchifuehrer ⟨1980, 1, 1⟩ ⟨2021, 7, 2⟩ (some ⟨2020, 1, 1⟩) .nein = .offen
    ∧ pflicht .bergUndSchifuehrer ⟨1980, 1, 1⟩ ⟨2021, 7, 3⟩ (some ⟨2020, 1, 1⟩) .nein = .erfuellt
    ∧ pflicht .schluchtenfuehrer ⟨1980, 1, 1⟩ ⟨2020, 7, 29⟩ (some ⟨2020, 1, 1⟩) .nein = .offen
    ∧ pflicht .schluchtenfuehrer ⟨1980, 1, 1⟩ ⟨2020, 7, 30⟩ (some ⟨2020, 1, 1⟩) .nein = .erfuellt := by
  decide

/-- Feststehende Befreiung schlägt jede Wertung: Wer als Berg- und Schiführer das 65. Lebensjahr vollendet hat, ist befreit, ob
verhindert oder nicht und wie lange die letzte Teilnahme her ist. -/
theorem befreit_schlaegt_alles (geb s : Datum) (l : Option Datum) (v : Wertung.Wertung)
    (hf : s.lt (fassungAb .bergUndSchifuehrer) = false) (ha : 65 ≤ Datum.lebensalter geb s) :
    pflicht .bergUndSchifuehrer geb s l v = .befreit := by
  simp [pflicht, hf, altersbefreit, ha]

example : pflicht .bergUndSchifuehrer ⟨1950, 1, 1⟩ ⟨2026, 1, 1⟩ none .offen = .befreit :=
  befreit_schlaegt_alles _ _ _ _ (by decide) (by decide)

/-- Ohne frühere Teilnahme bleibt es offen; Bergwanderführer haben keine genannte Pflicht. -/
theorem tirbsfg_ohne_teilnahme :
    pflicht .sportkletterlehrer ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ none .nein = .offen
    ∧ pflicht .bergwanderfuehrer ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2000, 1, 1⟩) .nein = .keinePflichtGenannt := by
  decide

end AustrianLawLean.TirBSFG.Fortbildung
