import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# EWR-Kreditinstitute in Österreich: Zweigstelle und Dienstleistung (§ 9 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 9 (`NOR40281346`).

Zitate:
* **§ 9 Abs 2:** „Die Errichtung einer Zweigstelle in Österreich ist zulässig, wenn die zuständige Behörde des
  Herkunftmitgliedstaates der FMA alle Angaben über das Kreditinstitut gemäß § 10 Abs. 2 Z 2 bis 4 und Abs. 4 übermittelt hat.“
* **§ 9 Abs 4:** „Nach der Mitteilung gemäß Abs. 3, spätestens aber nach Ablauf einer zweimonatigen Frist, darf das
  Kreditinstitut gemäß Abs. 1 die Zweigstelle errichten und den Geschäftsbetrieb aufnehmen.“
* **§ 9 Abs 6:** „Das erstmalige Tätigwerden in Österreich im Wege des freien Dienstleistungsverkehrs erfordert eine Mitteilung
  der zuständigen Behörde des Herkunftsmitgliedstaates an die FMA, welche der Tätigkeiten nach Anhang I der Richtlinie
  2013/36/EU ausgeübt werden sollen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 9 in dieser Fassung seit 30. Oktober 2026 (BGBl. I Nr. 93/2026: Abs 9). Nach dem Übergangsrecht zu § 9
(§ 103 Z 7) wird für die beim Inkrafttreten des Gesetzes berechtigten Zweigstellen vermutet, dass sie das Verfahren
durchlaufen haben.

## Rechtsprechung

Abgefragt: Justiz, VwGH und VfGH „BWG §9“, alle ohne Treffer.

**Annahmen:** Die zweimonatige Frist läuft ab der Übermittlung der Angaben an die FMA (das Gesetz nennt den Beginn in Abs 4 nicht
eigens). Sie ist eine Wartefrist und verlängert sich durch ein Wochenende nicht. „Berechtigt“ nach Abs 1 heißt nach der
Zulassung im Herkunftsstaat.

## Nicht modelliert

* @nicht-modelliert p9/abs3: Inhalt der Mitteilung der FMA (Meldungen nach §§ 74, 74a; einzuhaltende Vorschriften).
* @nicht-modelliert p9/abs5/satz2: Möglichkeit der FMA, sich zur Änderung zu äußern.
* @nicht-modelliert p9/abs7a: Berichtsverlangen der FMA zu statistischen und Aufsichtszwecken.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 BWG: wann ein EWR-Kreditinstitut in Österreich tätig sein darf und welche Vorschriften gelten | `bwg_zweigstelle_ab`, `bwg_dienstleistung`, `bwg_vorschriften_je_weg`

namespace AustrianLawLean.BWG.Niederlassung

open Grundlagen Grundlagen.Wertung

/-- Der Weg, auf dem das Institut tätig wird. -/
inductive Weg where
  /-- Über eine Zweigstelle. -/
  | zweigstelle
  /-- Im freien Dienstleistungsverkehr. -/
  | dienstleistung
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Wer darf diesen Weg nutzen? Ein in einem Mitgliedstaat zugelassenes CRR-Kreditinstitut mit Sitz dort, für
    Tätigkeiten nach Anhang I der Richtlinie 2013/36/EU, soweit seine Zulassung reicht. * @key p9/abs1 -/
def passberechtigt (crrKreditinstitutImEwrZugelassen sitzImZulassungsstaat taetigkeitInAnhangI zulassungDeckt : Bool) : Bool :=
  crrKreditinstitutImEwrZugelassen && sitzImZulassungsstaat && taetigkeitInAnhangI && zulassungDeckt

/-- § 9 Abs 2, 4: Darf die Zweigstelle am Tag `heute` eröffnet werden und den Betrieb aufnehmen? `uebermittelt`: Tag, an dem die
    FMA alle Angaben erhielt; `mitgeteilt`: Tag der Mitteilung nach Abs 3. Eine Mitteilung vor der Übermittlung ergibt `offen`.
    * @key p9/abs2/satz1
    * @key p9/abs4 -/
def zweigstelleAufnahmeZulaessig (uebermittelt mitgeteilt : Option Datum) (heute : Datum) : Wertung :=
  match uebermittelt with
  | none => .nein
  | some u =>
    if mitgeteilt.any (fun m => Datum.lt m u) then .offen
    else Wertung.ofBool (mitgeteilt.any (fun m => Datum.le m heute) || Datum.lt (u.plusMonate 2) heute)

/-- § 9 Abs 2 Satz 2: Mehrere Zweigstellen eines Instituts gelten als eine. * @key p9/abs2/satz2 -/
def zweigstellenAnzahlRechtlich (errichtete : Nat) : Nat := min errichtete 1

/-- § 9 Abs 5 Satz 1: Wurde eine Änderung rechtzeitig angezeigt? Mindestens einen Monat vor der Durchführung.
    * @key p9/abs5/satz1 -/
def aenderungRechtzeitigAngezeigt (angezeigt durchfuehrung : Datum) : Bool := Datum.le (angezeigt.plusMonate 1) durchfuehrung

/-- § 9 Abs 6: Darf das Institut erstmals im Dienstleistungsverkehr tätig werden? Es braucht den Pass nach Abs 1 und die
    Mitteilung der Heimataufsicht an die FMA. * @key p9/abs6 -/
def dienstleistungZulaessig (passberechtigt mitteilungDerHeimataufsichtBeiFma : Bool) : Bool :=
  passberechtigt && mitteilungDerHeimataufsichtBeiFma

/-- **Zweigstelle:** Nach Übermittlung darf sie mit der Mitteilung öffnen, sonst erst nach zwei Monaten (genau am Ende noch
    nicht). -/
theorem bwg_zweigstelle_ab :
    let u : Datum := ⟨2027, 1, 15⟩
    zweigstelleAufnahmeZulaessig (some u) none ⟨2027, 3, 15⟩ = .nein ∧
    zweigstelleAufnahmeZulaessig (some u) none ⟨2027, 3, 16⟩ = .ja ∧
    zweigstelleAufnahmeZulaessig (some u) (some ⟨2027, 2, 1⟩) ⟨2027, 2, 1⟩ = .ja ∧
    zweigstelleAufnahmeZulaessig (some u) (some ⟨2027, 2, 1⟩) ⟨2027, 1, 31⟩ = .nein ∧
    zweigstelleAufnahmeZulaessig (some u) (some ⟨2027, 1, 14⟩) ⟨2027, 6, 1⟩ = .offen ∧
    zweigstelleAufnahmeZulaessig (some u) (some u) u = .ja ∧
    zweigstelleAufnahmeZulaessig none (some ⟨2027, 2, 1⟩) ⟨2027, 6, 1⟩ = .nein ∧
    zweigstellenAnzahlRechtlich 4 = 1 ∧ zweigstellenAnzahlRechtlich 0 = 0 ∧
    aenderungRechtzeitigAngezeigt ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = true ∧
    aenderungRechtzeitigAngezeigt ⟨2027, 5, 2⟩ ⟨2027, 6, 1⟩ = false := by
  decide

/-- **Dienstleistung und Berechtigung:** Ohne Mitteilung kein erstes Tätigwerden; ohne Zulassung im Heimatstaat kein Pass. -/
theorem bwg_dienstleistung :
    dienstleistungZulaessig true true = true ∧ dienstleistungZulaessig true false = false ∧
    dienstleistungZulaessig false true = false ∧ passberechtigt true true true true = true ∧
    passberechtigt true true true false = false ∧ passberechtigt true false true true = false ∧
    passberechtigt false true true true = false := by
  decide

/-! ## Welche österreichischen Vorschriften gelten (Abs 7, 8) -/

/-- Die in Abs 7 und 8 genannten Vorschriftengruppen. -/
inductive Vorschriften where
  /-- § 23h. -/
  | paragraph23h
  /-- §§ 31 bis 39a (Sparverkehr, Verbraucherschutz, Sorgfaltspflichten). -/
  | paragraphen31bis39a
  /-- § 39e. -/
  | paragraph39e
  /-- § 41. -/
  | paragraph41
  /-- § 44 Abs 3 bis 6. -/
  | paragraph44
  /-- §§ 60 bis 63. -/
  | paragraphen60bis63
  /-- § 65 Abs 3a. -/
  | paragraph65
  /-- §§ 66 bis 68. -/
  | paragraphen66bis68
  /-- §§ 74 bis 75. -/
  | paragraphen74bis75
  /-- § 93 Abs 1. -/
  | paragraph93
  /-- § 94 (Bezeichnungsschutz). -/
  | paragraph94
  /-- § 95 Abs 3 und 4. -/
  | paragraph95
  /-- §§ 47 bis 67, 69, 70 WAG 2018 samt delegierter Verordnung (EU) 2017/565 und Art 14 bis 26 MiFIR, je nach
      Geschäftsgegenstand. -/
  | wagUndMifir
  /-- §§ 5, 6 sowie 3. und 4. Hauptstück ZaDiG 2018, je nach Geschäftsgegenstand. -/
  | zadig
  /-- Übrige in § 69 genannte Gesetze und EU-Verordnungen. -/
  | paragraph69Gesetze
  deriving DecidableEq, Repr

/-- § 9 Abs 7, 8: Gilt die Gruppe auf diesem Weg? * @key p9/abs7
    * @key p9/abs8 -/
def gilt : Weg → Vorschriften → Bool
  | .zweigstelle, _ => true
  | .dienstleistung, .paragraphen31bis39a => true
  | .dienstleistung, .paragraph39e => true
  | .dienstleistung, .paragraphen66bis68 => true
  | .dienstleistung, .paragraph93 => true
  | .dienstleistung, .paragraph94 => true
  | .dienstleistung, .paragraph95 => true
  | .dienstleistung, .zadig => true
  | .dienstleistung, .paragraph69Gesetze => true
  | .dienstleistung, .paragraph23h => false
  | .dienstleistung, .paragraph41 => false
  | .dienstleistung, .paragraph44 => false
  | .dienstleistung, .paragraphen60bis63 => false
  | .dienstleistung, .paragraph65 => false
  | .dienstleistung, .paragraphen74bis75 => false
  | .dienstleistung, .wagUndMifir => false

/-- § 9 Abs 9: Standesregeln der Versicherungsvermittlung für CRR-Kreditinstitute, die sie über eine Zweigstelle betreiben.
    * @key p9/abs9 -/
def standesregelnVersicherungsvermittlung (weg : Weg) (vermitteltVersicherungen : Bool) : Bool :=
  weg == .zweigstelle && vermitteltVersicherungen

/-- **Jede Gruppe:** Im Dienstleistungsverkehr gelten genau die in Abs 8 genannten Gruppen, in der Zweigstelle alle. -/
theorem bwg_vorschriften_liste :
    ([Vorschriften.paragraphen31bis39a, .paragraph39e, .paragraphen66bis68, .paragraph93, .paragraph94, .paragraph95, .zadig,
      .paragraph69Gesetze].all (gilt .dienstleistung)) = true ∧
    ([Vorschriften.paragraph23h, .paragraph41, .paragraph44, .paragraphen60bis63, .paragraph65, .paragraphen74bis75,
      .wagUndMifir].any (gilt .dienstleistung)) = false ∧
    ([Vorschriften.paragraph23h, .paragraphen31bis39a, .paragraph39e, .paragraph41, .paragraph44, .paragraphen60bis63,
      .paragraph65, .paragraphen66bis68, .paragraphen74bis75, .paragraph93, .paragraph94, .paragraph95, .wagUndMifir, .zadig,
      .paragraph69Gesetze].all (gilt .zweigstelle)) = true := by
  decide

/-- **Zweigstelle und Dienstleistung:** Für die Zweigstelle gelten alle Gruppen; ohne Zweigstelle weder Prüfungs- noch
    Meldevorschriften noch das WAG, wohl aber der Verbraucherschutz. -/
theorem bwg_vorschriften_je_weg :
    gilt .zweigstelle .wagUndMifir = true ∧ gilt .zweigstelle .paragraphen74bis75 = true ∧
    gilt .dienstleistung .wagUndMifir = false ∧ gilt .dienstleistung .paragraphen74bis75 = false ∧
    gilt .dienstleistung .paragraphen31bis39a = true ∧ gilt .dienstleistung .paragraph94 = true ∧
    gilt .dienstleistung .paragraph23h = false ∧ standesregelnVersicherungsvermittlung .zweigstelle true = true ∧
    standesregelnVersicherungsvermittlung .dienstleistung true = false := by
  decide

end AustrianLawLean.BWG.Niederlassung
