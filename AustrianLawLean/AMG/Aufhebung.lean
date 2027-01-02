import AustrianLawLean.AMG.Verwaltungsstraftaten

/-!
# Arzneimittel: Aufhebung nach wiederholten Strafen, Unterlassungsklage und Amtshilfe (§§ 85, 85a, 85b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 85 (`NOR40071288`), § 85a (`NOR40215330`), § 85b (`NOR40148032`).

Zitate:
* **§ 85 Abs 1:** Das Bundesamt kann die Zulassung aufheben, „wenn der Zulassungsinhaber mindestens dreimal wegen ein und derselben im § 83 Z 1 und 2 und § 84 Z 4, 12, 16, 19 und 21 genannten Übertretung
  bestraft wurde.“
* **§ 85a Abs 1:** „Wer Werbung betreibt, die nicht den §§ 50 bis 56 entspricht, kann auf Unterlassung geklagt werden.“ Die Gefahr besteht nicht, wenn nach Abmahnung durch eine klagsberechtigte Einrichtung
  „binnen angemessener Frist eine mit angemessener Konventionalstrafe (§ 1336 ABGB) besicherte Unterlassungserklärung“ abgegeben wird.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Für §§ 85 und 85b keine Treffer. Zu § 85a:

* RS0122177 (OGH, 4 Ob 81/07a und andere): Der Unterlassungsanspruch nach § 85a AMG erfordert anders als jener nach § 1 UWG kein subjektiv vorwerfbares Verhalten. Nur der Rechtssatz wurde gelesen. Deshalb verlangt `unterlassungsklage` kein Verschulden.

## Spannungen

### § 85a und § 84 Abs 1 Z 19 ziehen verschieden weit

**Art:** Wortlaut

**Wortlaut:** § 85a Abs 1 erfasst Werbung, die nicht den „§§ 50 bis 56“ entspricht, die Strafe des § 84 Abs 1 Z 19 die, die nicht den „§§ 50 bis 55b“ entspricht. **Rechtsprechung:** keine gelesen.
**Modell:** Die Klage reicht weiter (§§ 56, 56a eingeschlossen), der Strafrahmen nach Z 19 nicht.

### § 85b nennt § 47 Abs 6 und 7a

**Art:** Wortlaut

**Wortlaut:** Hilfe zur Ausübung der Befugnisse „gemäß §§ 47 Abs. 6 und 7a“; § 47 regelt heute Gebühren der klinischen Prüfung und hat diese Absätze nicht mehr. **Rechtsprechung:** keine gelesen.
**Modell:** `offen`, ob eine Befugnis gemeint ist, die heute an anderer Stelle steht.

## Annahmen

* **„Z 24 bis 28“ (§ 85 Abs 2):** einschließlich Z 25a.
* **§ 85 Abs 1:** gezählt wird je Ziffer; Strafen nach verschiedenen Ziffern werden nicht zusammengezählt.
* **Getilgte Strafen (§ 85 Abs 1 bis 3):** Einzugeben sind nur Strafen, die noch nicht getilgt sind (fünf Jahre, § 55 VStG, `VStG.TilgungAnsprueche55`); § 85 sagt dazu nichts.

## Nicht modelliert

* @nicht-modelliert p85a/abs5: sinngemäße Anwendung der §§ 24, 25 Abs 3 bis 7 und 26 UWG (einstweilige Verfügung, Urteilsveröffentlichung, Haftung).
* @nicht-modelliert p85a/abs6/satz1: Handelsgerichte; Zuständigkeit.
* @nicht-modelliert p85a/abs6/satz2: sinngemäße Anwendung der JN.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85–85b AMG: Aufhebung der Zulassung, Bewilligung oder Tätigkeit nach drei Strafen, Unterlassungsklage gegen Werbung, Amtshilfe | `amg_aufhebung_ab_drei_strafen`, `amg_unterlassungserklaerung`

namespace AustrianLawLean.AMG.Aufhebung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AMG.Verwaltungsstraftaten
open Grundlagen.Wertung.Wertung

/-- Zählt, wie oft der Tatbestand unter den Strafen vorkommt. -/
def anzahl (strafen : List Tat) (t : Tat) : Nat := (strafen.filter (· = t)).length

/-- Die Tatbestände, bei denen dreimalige Bestrafung die Zulassung gefährdet. -/
def zulassungsTatbestaende : List Tat :=
  [.p83 .unzulaessigeFachinformation, .p83 .gebrauchsinformation, .p84 .irrefuehrung, .p84 .nichtAkzeptierteAenderung, .p84 .charge, .p84 .werbung, .p84 .paragraph56abs1]

/-- § 85 Abs 1: Darf das Bundesamt die Zulassung aufheben? Ab drei Bestrafungen wegen ein und derselben genannten Übertretung.
    * @key p85/abs1 -/
def zulassungAufhebbar (strafen : List Tat) : Bool := zulassungsTatbestaende.any (fun t => 3 ≤ anzahl strafen t)

/-- Die Tatbestände des § 85 Abs 2: § 84 Z 24 bis 28 und 32. -/
def bewilligungsTatbestaende : List Tat :=
  [.p84 .betriebsordnung, .p84 .ohneBewilligung, .p84 .transport, .p84 .kontrolleVerwehrt, .p84 .verfuegung69, .p84 .unqualifiziertBetraut, .p84 .verfuegung77]

/-- § 85 Abs 2: Darf das Bundesamt eine Betriebsbewilligung nach § 63 Abs 1 aufheben?
    * @key p85/abs2 -/
def bewilligungAufhebbar (strafen : List Tat) : Bool := bewilligungsTatbestaende.any (fun t => 3 ≤ anzahl strafen t)

/-- § 85 Abs 3: Darf einer sachkundigen Person die Tätigkeit auf Zeit oder Dauer untersagt werden? Nach mindestens drei Bestrafungen wegen Verstößen gegen arzneimittelrechtliche Vorschriften, auch verschiedenen.
    * @key p85/abs3 -/
def taetigkeitUntersagbar (bestrafungenWegenArzneimittelrecht : Nat) : Bool := 3 ≤ bestrafungenWegenArzneimittelrecht

/-- Wer nach § 85a Abs 2 klagen darf. -/
inductive Klaeger where
  | wirtschaftskammer
  | bundesarbeitskammer
  | landarbeiterkammertag
  | landwirtschaftskammern
  | dachverband
  | gewerkschaftsbund
  | patientenanwaltschaft
  | vki
  | seniorenrat
  | pharmig
  | aerztekammer
  | apothekerkammer
  /-- Stelle eines anderen EU-Staates, die im Amtsblatt veröffentlicht ist (Abs 3). -/
  | euEinrichtung (veroeffentlichtUndNachgewiesen interessenBeeintraechtigt zweckRechtfertigt : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 85a Abs 2 bis 4: Darf diese Stelle den Anspruch nach § 85a geltend machen? Für nicht genannte (etwa Mitbewerber) bleibt `offen`, weil daneben eine Klage nach dem UWG möglich sein kann (§ 86 Abs 4 Z 11). Bei Stellen anderer EU-Staaten nur, wenn der Verstoß seinen Ursprung in Österreich hat, die Veröffentlichung nachgewiesen ist und die weiteren Bedingungen erfüllt sind.
    * @key p85a/abs2
    * @key p85a/abs3/satz1
    * @key p85a/abs3/z1
    * @key p85a/abs3/z2
    * @key p85a/abs4 -/
def klageberechtigt (k : Klaeger) (ursprungInOesterreich : Bool) : Wertung :=
  match k with
  | .andere => .offen
  | .euEinrichtung v i z => if ursprungInOesterreich && v && i && z then .ja else .nein
  | _ => .ja


/-- § 85a Abs 1 Satz 2: Fällt die Wiederholungsgefahr weg? Nach Abmahnung durch eine klagsberechtigte Einrichtung eine mit angemessener Konventionalstrafe besicherte Erklärung binnen angemessener Frist.
    * @key p85a/abs1/satz2 -/
def wiederholungsgefahrBeseitigt (abmahnungDurchKlagsberechtigte erklaerungMitStrafe : Bool) (fristAngemessen strafeAngemessen : Wertung) : Wertung :=
  if abmahnungDurchKlagsberechtigte && erklaerungMitStrafe then Wertung.und fristAngemessen strafeAngemessen else .offen

/-- § 85a Abs 1: Hat die Unterlassungsklage Grund? Wenn die Werbung nicht den §§ 50 bis 56 entspricht und die Gefahr weiterer Verstöße nicht durch eine Erklärung nach Satz 2 weggefallen ist. `gefahrBeseitigt`:
    `ja` bei ausreichender Erklärung (`wiederholungsgefahrBeseitigt`), `nein`, wenn es keine gibt. Ohne Verstoß gegen diese Bestimmungen sagt § 85a nichts.
    * @key p85a/abs1/satz1 -/
def unterlassungsklage (verstoss50bis56 : Bool) (gefahrBeseitigt : Wertung) : Wertung := if verstoss50bis56 then Wertung.nicht gefahrBeseitigt else .offen

/-- Befugnisse, bei deren Ausübung der Sicherheitsdienst hilft (§ 85b). -/
inductive Befugnis where
  /-- § 47 Abs 6 und 7a: im Text genannt, im heutigen § 47 nicht vorhanden. -/
  | p47
  | p56a
  | p67bis69
  | p75f
  | p76bis76b
  | p77bis78b
  | sonstige
  deriving DecidableEq, Repr

/-- § 85b: Müssen die Organe des öffentlichen Sicherheitsdienstes helfen? Auf Ersuchen, zur Sicherung der genannten Befugnisse, im Rahmen ihres Wirkungsbereichs.
    * @key p85b/t1 -/
def amtshilfePflicht (ersucht : Bool) (b : Befugnis) (imWirkungsbereich : Bool) : Wertung :=
  match b with
  | .sonstige | .p47 => .offen
  | .p56a | .p67bis69 | .p75f | .p76bis76b | .p77bis78b => if ersucht && imWirkungsbereich then .ja else .nein

/-- Drei Strafen wegen derselben Übertretung: Zulassung aufhebbar; zwei oder verschiedene genügen nicht. -/
theorem amg_aufhebung_ab_drei_strafen :
    zulassungAufhebbar [.p84 .werbung, .p84 .werbung, .p84 .werbung] = true ∧
    zulassungAufhebbar [.p84 .werbung, .p84 .werbung] = false ∧
    zulassungAufhebbar [.p84 .werbung, .p84 .werbung, .p84 .irrefuehrung] = false ∧
    zulassungAufhebbar [.p83 .abgabeEntgegen, .p83 .abgabeEntgegen, .p83 .abgabeEntgegen] = false ∧
    zulassungAufhebbar [.p84 .charge, .p84 .charge, .p84 .charge] = true ∧
    zulassungAufhebbar [.p83 .gebrauchsinformation, .p83 .gebrauchsinformation, .p83 .gebrauchsinformation] = true ∧
    bewilligungAufhebbar [.p84 .transport, .p84 .transport, .p84 .transport] = true ∧
    bewilligungAufhebbar [.p84 .werbung, .p84 .werbung, .p84 .werbung] = false ∧
    (zulassungsTatbestaende.all (fun x => zulassungAufhebbar [x, x, x])) = true ∧ zulassungsTatbestaende.length = 7 ∧
    (bewilligungsTatbestaende.all (fun x => bewilligungAufhebbar [x, x, x])) = true ∧ bewilligungsTatbestaende.length = 7 ∧
    bewilligungAufhebbar [.p84 .transport, .p84 .transport] = false ∧
    taetigkeitUntersagbar 3 = true ∧ taetigkeitUntersagbar 2 = false := by decide

/-- Unterlassungserklärung nach Abmahnung nimmt die Gefahr, ohne angemessene Strafe nicht. -/
theorem amg_unterlassungserklaerung :
    unterlassungsklage true .nein = .ja ∧ unterlassungsklage true .ja = .nein ∧ unterlassungsklage true .offen = .offen ∧ unterlassungsklage false .nein = .offen ∧
    wiederholungsgefahrBeseitigt true true .ja .ja = .ja ∧ wiederholungsgefahrBeseitigt true true .ja .nein = .nein ∧
    wiederholungsgefahrBeseitigt true true .offen .ja = .offen ∧ wiederholungsgefahrBeseitigt false true .ja .ja = .offen ∧
    wiederholungsgefahrBeseitigt true false .ja .ja = .offen ∧
    klageberechtigt .vki false = .ja ∧ klageberechtigt .pharmig true = .ja ∧ klageberechtigt .andere true = .offen ∧
    klageberechtigt (.euEinrichtung true true true) true = .ja ∧ klageberechtigt (.euEinrichtung true true true) false = .nein ∧
    klageberechtigt (.euEinrichtung false true true) true = .nein ∧ klageberechtigt (.euEinrichtung true false true) true = .nein ∧
    klageberechtigt (.euEinrichtung true true false) true = .nein ∧
    amtshilfePflicht true .p75f true = .ja ∧ amtshilfePflicht false .p75f true = .nein ∧ amtshilfePflicht true .p56a false = .nein ∧
    amtshilfePflicht true .sonstige true = .offen ∧ amtshilfePflicht true .p47 true = .offen := by decide

end AustrianLawLean.AMG.Aufhebung
