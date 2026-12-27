import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Welche Pflichtverletzung ist strafbar? (§§ 45 und 46 Abs 1 lit d bis h, k, l, n)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026), § 45 `LVB40011863` (ab 13. Mai 2016),
§ 46 `LVB40039738` (ab 1. März 2020).

## Geltungsbeginn

Die Funktionen antworten vor dem 1. März 2020 mit `none` (§ 45: vor dem 13. Mai 2016).

## Wortlaut

* **§ 46 Abs 1 lit d:** „als Bergführer einer Verpflichtung gemäß den §§ 12 Abs. 2, 13 Abs. 1 und 2, 14 Abs. 2 und 3, 15, 16 Abs. 1,
  18 Abs. 4 oder 19 nicht entspricht,“ (lit e und f ebenso für Canyoning-Führer und Sportkletterlehrer)
* **§ 46 Abs 1 lit g:** „als Bergführeranwärter, als Canyoning-Führeranwärter oder als Sportkletterlehreranwärter einer Verpflichtung
  gemäß § 20 Abs. 5 nicht entspricht,“
* **§ 46 Abs 1 lit h:** „als Wanderführer einer Verpflichtung gemäß § 25 in Verbindung mit den §§ 13 Abs. 1, 14 Abs. 2 und 3, 15 oder
  16 Abs. 1 oder gemäß § 26 Abs. 3 nicht entspricht,“
* **§ 46 Abs 1 lit k:** „als Bewilligungsinhaber einer Schule gemäß § 27 Abs. 1 einer Verpflichtung gemäß § 28 oder als
  Bewilligungsinhaber oder als Stellvertreter (§ 28 Abs. 1) einer Verpflichtung gemäß den §§ 29 oder 30 Abs. 3 oder 31 nicht
  entspricht,“
* **§ 46 Abs 1 lit l:** „als Bewilligungsinhaber, gemäß § 28 Abs. 1 bestellter Stellvertreter oder Lehrkraft einer Schule gemäß § 27
  Abs. 1 einer Verpflichtung gemäß § 30 Abs. 1 in Verbindung mit den §§ 13 Abs. 1 und 5, 14 oder 15 Abs. 2 bis 4 oder einer
  Verpflichtung gemäß § 30 Abs. 3 nicht entspricht,“
* **§ 46 Abs 1 lit n:** „als Bergführer, Canyoning-Führer, Sportkletterlehrer, Wanderführer oder Betreiber einer Schule für
  Bergsteigen, Canyoning, Sportklettern oder Wandern im Ausflugsverkehr einer Verpflichtung nach den §§ 21 Abs. 7, 23 Abs. 6 oder 34
  Abs. 3 nicht entspricht,“
* **§ 45:** „Die Bundespolizei hat bei der Vollziehung des § 46 Abs. 1 lit. a und i im Umfang der Bestimmungen des Gesetzes über die
  Mitwirkung der Bundespolizei bei der Vollziehung von Landesgesetzen mitzuwirken.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* Der Katalog des § 46 Abs 1 ist abschließend: Nennt er eine Pflicht für eine Rolle nicht, ist deren Verletzung nach § 46 nicht
  strafbar (`nein`); Übertretungen nach anderen Gesetzen und lit p (Verordnungen) bleiben unberührt.
* lit n: Sicher erfasst sind Führer mit § 21 Abs 7, Wanderführer mit § 23 Abs 6 und Betreiber mit § 34 Abs 3; andere Zuordnungen
  und die übrigen Pflichten im Ausflugsverkehr bleiben `offen`.
  Ebenso `offen` ist § 34 Abs 3 für Lehrkräfte: Er bindet auch sie, lit n nennt sie nur, soweit sie Führer oder Wanderführer sind.
* Ein Bewilligungsinhaber, der zugleich als Führer tätig ist, wird nur nach der angegebenen Rolle beurteilt.

## Befunde

* **§ 14 Abs 1 ist für Führer nicht unter Strafe:** lit d bis f nennen § 14 Abs 2 und 3, nicht Abs 1 (vor allem für die Sicherheit zu
  sorgen); für Lehrkräfte von Schulen nennt lit l beim Unterricht (§ 30 Abs 1) den ganzen § 14 (`sicherheitspflicht_abs1`).
* **Persönliche Führung ohne Strafe:** § 13 Abs 3 steht in keinem der Buchstaben (`persoenlich_ohne_strafe`).
* **Anwärter und Versicherung:** § 20 Abs 6 erstreckt die Versicherungspflicht des § 16 auf Anwärter, lit g nennt nur § 20 Abs 5
  (`anwaerter_versicherung_ohne_strafe`).
* **Unterbrechung des Schulbetriebs:** Die Anzeigepflicht des § 30 Abs 2 steht in keinem Buchstaben (`unterbrechung_ohne_strafe`).
* **Wortlautfrage ohne eigenen Rechtssatz (nicht als Spannung geführt):** lit l nennt § 13 Abs 5, der nur ein Dürfen enthält.

## Nicht modelliert

* lit a und c stehen in `VbgBergfG.Befugnis`, ebenso Abs 2 bis 4 (Strafrahmen, Versuch, Auslandstat).
* lit b, i, j, m und o knüpfen nur an den Verstoß selbst an (keine eigene Rechnung; lit i nur für § 45); lit p (Verstöße gegen
  Verordnungen): die Verordnungen sind nicht gelesen.
* Verfolgungsverjährung (§ 31 VStG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 45, 46 Vbg. Bergführergesetz | `sicherheitspflicht_abs1`, `persoenlich_ohne_strafe`

namespace AustrianLawLean.VbgBergfG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2016 geltungsbeginn2020)

/-- Die Rolle, in der jemand handelt. -/
inductive Rolle where
  /-- Bergführer, Canyoning-Führer oder Sportkletterlehrer (lit d bis f). -/
  | fuehrer
  /-- Anwärter (lit g). -/
  | anwaerter
  /-- Wanderführer (lit h). -/
  | wanderfuehrer
  /-- Bewilligungsinhaber einer Schule. -/
  | inhaber
  /-- Stellvertreter nach § 28 Abs 1. -/
  | stellvertreter
  /-- Lehrkraft einer Schule. -/
  | lehrkraft
  /-- Führer im Ausflugsverkehr. -/
  | ausflugFuehrer
  /-- Wanderführer im Ausflugsverkehr. -/
  | ausflugWanderfuehrer
  /-- Betreiber einer Schule im Ausflugsverkehr. -/
  | ausflugBetreiber
  deriving DecidableEq, Repr

/-- Die verletzte Pflicht, nach Paragraph und Absatz. -/
inductive Pflicht where
  | p12Abs2 | p13Abs1 | p13Abs2 | p13Abs3 | p13Abs5 | p14Abs1 | p14Abs2 | p14Abs3 | p15Abs1 | p15Abs2bis4 | p16Abs1
  | p18Abs4 | p19 | p20Abs5 | p21Abs7 | p23Abs6 | p26Abs3 | p28 | p29 | p30Abs2 | p30Abs3 | p31 | p34Abs3
  deriving DecidableEq, Repr

/-- Ob § 46 Abs 1 lit d bis h, k, l oder n die Verletzung dieser Pflicht in dieser Rolle nennt. Die Pflicht muss die Person in
    ihrer Rolle überhaupt treffen; das prüft die Funktion nicht. Im Ausflugsverkehr ordnet lit n die drei Absätze den Personen nicht
    ausdrücklich einzeln zu, und ob die Pflichten der §§ 12 bis 19 auswärtige Führer treffen, sagt § 21 nicht: dort `offen`. -/
def genannt : Rolle → Pflicht → Wertung
  | .fuehrer, p =>
    match p with
    | .p12Abs2 | .p13Abs1 | .p13Abs2 | .p14Abs2 | .p14Abs3 | .p15Abs1 | .p15Abs2bis4 | .p16Abs1 | .p18Abs4 | .p19 => .ja
    | _ => .nein
  | .anwaerter, p => Wertung.ofBool (decide (p = .p20Abs5))
  | .wanderfuehrer, p =>
    match p with
    | .p13Abs1 | .p14Abs2 | .p14Abs3 | .p15Abs1 | .p15Abs2bis4 | .p16Abs1 | .p26Abs3 => .ja
    | _ => .nein
  | .inhaber, p =>
    match p with
    | .p28 | .p29 | .p30Abs3 | .p31 | .p13Abs1 | .p13Abs5 | .p14Abs1 | .p14Abs2 | .p14Abs3 | .p15Abs2bis4 => .ja
    | _ => .nein
  | .stellvertreter, p =>
    match p with
    | .p29 | .p30Abs3 | .p31 | .p13Abs1 | .p13Abs5 | .p14Abs1 | .p14Abs2 | .p14Abs3 | .p15Abs2bis4 => .ja
    | _ => .nein
  | .lehrkraft, p =>
    match p with
    | .p30Abs3 | .p13Abs1 | .p13Abs5 | .p14Abs1 | .p14Abs2 | .p14Abs3 | .p15Abs2bis4 => .ja
    | .p34Abs3 => .offen
    | _ => .nein
  | .ausflugFuehrer, p =>
    match p with
    | .p21Abs7 => .ja
    | _ => .offen
  | .ausflugWanderfuehrer, p =>
    match p with
    | .p23Abs6 => .ja
    | _ => .offen
  | .ausflugBetreiber, p =>
    match p with
    | .p34Abs3 => .ja
    | _ => .offen

/-- § 46 Abs 1: Ist die Verletzung der Pflicht am Tattag strafbar? -/
def strafbar (tattag : Datum) (r : Rolle) (p : Pflicht) : Option Wertung :=
  ab geltungsbeginn2020 tattag (genannt r p)

/-- § 14 Abs 1: Führer nicht (lit d bis f), Lehrkräfte, Stellvertreter und Inhaber ja (lit l). -/
theorem sicherheitspflicht_abs1 :
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p14Abs1 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p14Abs2 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .lehrkraft .p14Abs1 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .stellvertreter .p14Abs1 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .inhaber .p14Abs1 = some .ja ∧
    strafbar ⟨2020, 2, 29⟩ .fuehrer .p14Abs2 = none := by decide

/-- § 13 Abs 3 (persönlich führen) nennt kein Buchstabe. -/
theorem persoenlich_ohne_strafe (r : Rolle) (h : r ≠ .ausflugFuehrer ∧ r ≠ .ausflugWanderfuehrer ∧ r ≠ .ausflugBetreiber) :
    genannt r .p13Abs3 = .nein := by
  cases r <;> first | rfl | simp at h

example : genannt .fuehrer .p13Abs3 = .nein := persoenlich_ohne_strafe _ (by decide)

example : strafbar ⟨2026, 7, 1⟩ .fuehrer .p13Abs3 = some .nein := by decide

/-- § 30 Abs 2 (Unterbrechung und Wiederaufnahme anzeigen) nennt kein Buchstabe. -/
theorem unterbrechung_ohne_strafe (r : Rolle) (h : r ≠ .ausflugFuehrer ∧ r ≠ .ausflugWanderfuehrer ∧ r ≠ .ausflugBetreiber) :
    genannt r .p30Abs2 = .nein := by
  cases r <;> first | rfl | simp at h

example : genannt .inhaber .p30Abs2 = .nein := unterbrechung_ohne_strafe _ (by decide)

example : strafbar ⟨2026, 7, 1⟩ .inhaber .p30Abs2 = some .nein := by decide

/-- § 20 Abs 6 mit § 16: Anwärter müssen versichert sein, lit g nennt das nicht. -/
theorem anwaerter_versicherung_ohne_strafe :
    strafbar ⟨2026, 7, 1⟩ .anwaerter .p16Abs1 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .anwaerter .p20Abs5 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p16Abs1 = some .ja := by decide

/-- lit d bis h: Stichproben je Buchstabe. -/
theorem fuehrer_und_wanderfuehrer :
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p12Abs2 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p13Abs2 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p18Abs4 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p19 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p13Abs5 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .fuehrer .p20Abs5 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .wanderfuehrer .p13Abs1 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .wanderfuehrer .p13Abs2 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .wanderfuehrer .p12Abs2 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .wanderfuehrer .p14Abs1 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .wanderfuehrer .p26Abs3 = some .ja := by decide

/-- lit k und l: § 28 trifft nur den Inhaber, §§ 29 und 31 auch den Stellvertreter, § 30 Abs 3 alle drei. -/
theorem schule_rollen :
    strafbar ⟨2026, 7, 1⟩ .inhaber .p28 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .stellvertreter .p28 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .stellvertreter .p29 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .stellvertreter .p31 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .lehrkraft .p29 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .lehrkraft .p30Abs3 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .lehrkraft .p15Abs1 = some .nein ∧
    strafbar ⟨2026, 7, 1⟩ .lehrkraft .p15Abs2bis4 = some .ja := by decide

/-- lit n: je Rolle im Ausflugsverkehr ihr Absatz. -/
theorem ausflug_ausweisen :
    strafbar ⟨2026, 7, 1⟩ .ausflugFuehrer .p21Abs7 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .ausflugWanderfuehrer .p23Abs6 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .ausflugBetreiber .p34Abs3 = some .ja ∧
    strafbar ⟨2026, 7, 1⟩ .ausflugFuehrer .p23Abs6 = some .offen ∧
    strafbar ⟨2026, 7, 1⟩ .ausflugBetreiber .p21Abs7 = some .offen ∧
    strafbar ⟨2026, 7, 1⟩ .lehrkraft .p34Abs3 = some .offen := by decide

/-- Der Buchstabe des § 46 Abs 1, soweit es für die Mitwirkung der Bundespolizei darauf ankommt. -/
inductive Delikt where
  /-- lit a: Führen oder Begleiten ohne Berechtigung. -/
  | litA
  /-- lit i: eine Schule ohne Berechtigung betreiben. -/
  | litI
  /-- Ein anderer Buchstabe. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 45: Wirkt die Bundespolizei mit? Nur bei lit a und lit i. -/
def polizeiMitwirkung (tag : Datum) (d : Delikt) : Option Bool :=
  ab geltungsbeginn2016 tag (decide (d = .litA) || decide (d = .litI))

/-- Die drei Fälle. -/
theorem polizei_faelle :
    polizeiMitwirkung ⟨2026, 7, 1⟩ .litA = some true ∧ polizeiMitwirkung ⟨2026, 7, 1⟩ .litI = some true ∧
    polizeiMitwirkung ⟨2026, 7, 1⟩ .anderer = some false ∧ polizeiMitwirkung ⟨2016, 5, 12⟩ .litA = none := by decide

end AustrianLawLean.VbgBergfG.Strafen
