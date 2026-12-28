import AustrianLawLean.MTDG.Kompetenzen

/-!
# Anordnung, Eigenverantwortung, Weiterverordnung und Aufsicht (§§ 5, 8, 11, 14, 17, 20, 23 MTD-Gesetz 2024, mit §§ 6, 9, 12, 15, 18, 21, 24)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummern: § 5 (`NOR40264010`),
§ 8 (`NOR40264013`), § 11 (`NOR40264016`), § 14 (`NOR40264019`), § 17 (`NOR40264022`), § 20 (`NOR40264025`), § 23 (`NOR40264028`),
§ 6 (`NOR40264011`), § 9 (`NOR40264014`), § 12 (`NOR40264017`), § 15 (`NOR40264020`), § 18 (`NOR40264023`), § 21 (`NOR40264026`),
§ 24 (`NOR40264029`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 5 Abs 1 MTD-Gesetz 2024:** „werden vorbehaltlich § 6 nach ärztlicher oder zahnärztlicher Anordnung eigenverantwortlich tätig.“
* **§ 8 Abs 2 MTD-Gesetz 2024:** „Im Bereich der Gesundheitsförderung und der Primär- und Sekundärprävention in intra- und extramuralen Settings werden Diätologinnen / Diätologen ohne Anordnung im Rahmen ihres Berufsbilds und Kompetenzbereichs eigenverantwortlich tätig.“
* **§ 11 Abs 1 MTD-Gesetz 2024:** „werden vorbehaltlich Abs. 2 sowie § 12 nach ärztlicher Anordnung eigenverantwortlich tätig.“
* **§ 17 Abs 1 MTD-Gesetz 2024:** „werden vorbehaltlich Abs. 2 sowie § 18 nach ärztlicher Anordnung eigenverantwortlich tätig.“
* **§ 12 Z 1 MTD-Gesetz 2024:** „welche Arzneimittel (einschließlich Verabreichungsform) und Medizinprodukte nach ärztlicher oder zahnärztlicher Anordnung weiterverordnen dürfen“
* **§ 5 Abs 2 MTD-Gesetz 2024:** „Im Einzelfall kann die Biomedizinische Analytikerin / der Biomedizinische Analytiker die ihr / ihm angeordnete Tätigkeit an Angehörige der Laborassistenz weiterdelegieren und die Aufsicht über deren Durchführung wahrnehmen.“
* **§ 23 Abs 2 MTD-Gesetz 2024:** „Im Einzelfall kann die Radiologietechnologin / der Radiologietechnologe die ihr / ihm angeordnete Tätigkeit an Röntgenassisteninnen / Röntgenassistenten weiterdelegieren und die Aufsicht über deren Durchführung wahrnehmen.“
* **§ 20 Abs 3 MTD-Gesetz 2024:** „befugt, die Aufsicht über medizinische Masseurinnen / Masseure auszuüben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die §§ 5, 8, 11, 14, 17, 20 und 23 gelten seit 1. September 2024 (§ 60 Abs 1), die Verordnungsermächtigungen seit 1. September 2025
(§ 60 Abs 2). Funktionen mit einem Tag geben für frühere Tage `none`.

## Rechtsprechung

* RS0106558 (OGH 10Ob2348/96h, 3. 9. 1996, ECLI:AT:OGH0002:1996:RS0106558, zu § 2 Abs 1 MTD-Gesetz 1992; in 9ObA75/22b vom 31. 8. 2022 mit ‚Vgl‘ zum GuKG
  aufgegriffen): »Unter ärztlicher Anordnung ist keine generelle Überweisung oder Zuweisung durch den behandelnden Arzt zu verstehen«. Die
  Anordnung bestimmt das Ob und das Wie; die Anordnungsverantwortung bleibt beim Arzt, die Durchführungsverantwortung bei der oder dem
  Angehörigen des Berufs. Der Rechtssatz erging zum alten Gesetz, das dieselben Worte ‚ärztlicher Anordnung‘ verwendete.
* RW0000478 (OLG Wien 7Ra54/10b, 7. 6. 2010, ebenfalls zum alten Gesetz): ebenso, die Anordnung muss das Ob und das Wie umfassen.
* Von den Treffern der Suche ‚MTD-Gesetz Anordnung‘ sind nur diese Rechtssätze und 10ObS91/26v als Text gelesen.
* 10ObS91/26v (OGH, 15. 9. 2026, ECLI:AT:OGH0002:2026:010OBS00091.26V.0915.000) nennt die freiberufliche Ausübung nach § 28 Abs 2 MTD-Gesetz; zur Anordnung sagt er nichts Neues.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ergotherapie (§ 11 Abs 1) und Orthoptik (§ 17 Abs 1) verlangen eine „ärztliche“ Anordnung, die Verordnungsermächtigungen der §§ 12
  und 18 (Z 1) nennen für die Weiterverordnung die „ärztliche oder zahnärztliche“. § 11 Abs 1 und § 17 Abs 1 stehen unter dem
  Vorbehalt der §§ 12 und 18; das Modell lässt die zahnärztliche Anordnung dort nur für die Weiterverordnung zählen
  (`zahnarzt_nur_weiterverordnung`).

## Befunde

* **Wer ohne Anordnung arbeiten darf, hängt vom Beruf und vom Bereich ab (`ohne_anordnung_nur_praevention`):** Diätologie,
  Ergotherapie, Logopädie, Orthoptik und Physiotherapie brauchen in Gesundheitsförderung, Primär- und Sekundärprävention keine
  Anordnung. Für Biomedizinische Analytik und Radiologietechnologie nennt das Gesetz keine solche Ausnahme.

## Annahmen

* *Lesart:* ‚Ärztliche Anordnung‘ umfasst die zahnärztliche nicht, weil dasselbe Gesetz an anderen Stellen ‚ärztlicher oder zahnärztlicher‘
  sagt (§§ 5, 8, 14, 20, 23). Materialien nicht gelesen.
* Eine bloße generelle Überweisung ist nach dem Wortlaut nicht geregelt; der Rechtssatz zum alten Gesetz verneint sie. Das Modell gibt
  dafür `.offen`.
* ‚Gesundheitsförderung, Primär- und Sekundärprävention‘ ist eine Eingabe.
* Die Anordnungsregeln gelten den Tätigkeiten der Kompetenzbereiche (§§ 4 bis 24); die allgemeinen Kompetenzen (§ 25) und die
  Notfallkompetenz (§ 26) sind damit nicht beurteilt.
* Beim Weiterdelegieren ist nicht geprüft, ob die Tätigkeit zum Tätigkeitsbereich der Assistenz nach dem MABG gehört.

## Nicht modelliert

* Die Befugnisse nach § 5 MMHmG, § 6 und § 10 MABG (Voraussetzungen der Aufsicht dort); hier nur, wann das MTD-Gesetz sie nennt.
* Inhalt und Form der Anordnung außer dem Rechtssatz; Haftungsfolgen (RS0106557).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 8, 11, 14, 17, 20, 23 MTD-Gesetz 2024 mit den Weiterverordnungen der §§ 6, 9, 12, 15, 18, 21, 24 | `ohne_anordnung_nur_praevention`, `zahnarzt_nur_weiterverordnung`

namespace AustrianLawLean.MTDG.Anordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)
open AustrianLawLean.MTDG.Berechtigung (Beruf)
open AustrianLawLean.MTDG.Kompetenzen (inkrafttreten verordnungAb)

/-- Wer angeordnet hat. -/
inductive Anordner where
  | arzt
  | zahnarzt
  deriving DecidableEq, Repr

/-- Eine Anordnung: von wem, und ob sie nur eine generelle Überweisung oder Zuweisung ist. -/
structure Anordnung where
  von : Anordner
  nurGenerelleUeberweisung : Bool
  deriving DecidableEq, Repr

/-- Braucht die Tätigkeit dieses Berufs eine Anordnung? `praevention`: im Bereich der Gesundheitsförderung oder der Primär- oder
Sekundärprävention. Ohne Anordnung nur nach § 8 Abs 2, § 11 Abs 2, § 14 Abs 2, § 17 Abs 2 und § 20 Abs 2.
@key 20012653/p8/abs2
@key 20012653/p11/abs2
@key 20012653/p14/abs2
@key 20012653/p17/abs2
@key 20012653/p20/abs2 -/
def anordnungNoetig (b : Beruf) (praevention : Bool) : Bool :=
  match b with
  | .biomedizinischeAnalytik => true
  | .radiologietechnologie => true
  | _ => !praevention

/-- Nennt der Beruf die Anordnung dieser Person? Ergotherapie (§ 11) und Orthoptik (§ 17) nennen nur die ärztliche.
*Lesart:* Die zahnärztliche Anordnung ist dort keine ärztliche (`zahnarzt_lesarten`).
@key 20012653/p5/abs1
@key 20012653/p8/abs1
@key 20012653/p11/abs1
@key 20012653/p14/abs1
@key 20012653/p17/abs1
@key 20012653/p20/abs1
@key 20012653/p23/abs1 -/
def anordnerPasst (b : Beruf) : Anordner → Bool
  | .arzt => true
  | .zahnarzt => b != .ergotherapie && b != .orthoptik

/-- Darf die Tätigkeit nach den Regeln der Anordnung eigenverantwortlich ausgeübt werden? Braucht sie keine, `ja`; fehlt sie oder kommt
sie von der falschen Person, `nein`; eine bloße generelle Überweisung bleibt `offen` (RS0106558 verneint sie zum alten Gesetz). `none` vor
dem 1. September 2024. Ob die Person zur Berufsausübung berechtigt ist (§ 27) und ob die Tätigkeit zum Kompetenzbereich gehört, ist
davon unabhängig. Die Verordnung nach §§ 6 ff kann Verabreichungen ohne Anordnung erlauben: `verordnenOhneAnordnung`. Gemeint sind Tätigkeiten der §§ 4 bis 24; die §§ 25 und 26 beurteilt die Funktion nicht. -/
def anordnungGenuegt (stichtag : Datum) (b : Beruf) (praevention : Bool) (a : Option Anordnung) : Option Wertung :=
  abStichtag inkrafttreten stichtag
    (if anordnungNoetig b praevention then
      match a with
      | none => .nein
      | some x => if anordnerPasst b x.von then (if x.nurGenerelleUeberweisung then .offen else .ja) else .nein
    else .ja)

/-- Ohne Anordnung darf nur gearbeitet werden, wenn keine nötig ist: in Prävention und nur in den fünf Berufen, die das Gesetz dort
ausnimmt. -/
theorem ohne_anordnung_nur_praevention (b : Beruf) (p : Bool) :
    anordnungNoetig b p = false ↔
      p = true ∧ b ≠ .biomedizinischeAnalytik ∧ b ≠ .radiologietechnologie := by
  cases b <;> cases p <;> decide

/-- Ausgewiesen: Eine fehlende Anordnung ergibt ohne Präventionsbereich für jeden Beruf `nein`. -/
theorem ohne_anordnung_nein (b : Beruf) :
    anordnungGenuegt ⟨2026, 12, 28⟩ b false none = some .nein := by
  cases b <;> decide +kernel

/-- Ausgewiesen: Die zahnärztliche Anordnung genügt genau für die Berufe außer Ergotherapie und Orthoptik. -/
theorem zahnarzt_genuegt_gdw (b : Beruf) :
    anordnerPasst b .zahnarzt = true ↔ b ≠ .ergotherapie ∧ b ≠ .orthoptik := by
  cases b <;> decide

example : anordnungGenuegt ⟨2026, 12, 28⟩ .physiotherapie false (some ⟨.zahnarzt, false⟩) = some .ja ∧
    anordnungGenuegt ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.zahnarzt, false⟩) = some .nein ∧
    anordnungGenuegt ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.arzt, false⟩) = some .ja ∧
    anordnungGenuegt ⟨2026, 12, 28⟩ .physiotherapie false (some ⟨.arzt, true⟩) = some .offen ∧
    anordnungGenuegt ⟨2026, 12, 28⟩ .physiotherapie true none = some .ja ∧
    anordnungGenuegt ⟨2026, 12, 28⟩ .radiologietechnologie true none = some .nein ∧
    anordnungGenuegt ⟨2024, 8, 31⟩ .physiotherapie true none = none ∧
    anordnungGenuegt ⟨2024, 9, 1⟩ .physiotherapie true none = some .ja := by decide +kernel

/-! ## Weiterverordnen und Verordnen ohne Anordnung (§§ 6, 9, 12, 15, 18, 21, 24) -/

/-- **Weiterverordnen** nach ärztlicher oder zahnärztlicher Anordnung (Z 1 der Verordnungsermächtigungen), für alle sieben Berufe.
`anordnung`: die Anordnung; ärztlich und zahnärztlich zählen gleich (`weiterverordnen_zahnarzt_wie_arzt`), eine bloße generelle
Überweisung bleibt wie bei `anordnungGenuegt` offen.
`erfasst`: Die Verordnung erlaubt dieses Mittel in diesem Bereich. Ohne Anordnung `nein` (das ist dann die Z 2). `none` vor dem
1. September 2024, `nein` vor dem 1. September 2025.
@key 20012653/p6/z1
@key 20012653/p9/z1
@key 20012653/p12/z1
@key 20012653/p15/z1
@key 20012653/p18/z1
@key 20012653/p21/z1
@key 20012653/p24/z1 -/
def weiterverordnen (stichtag : Datum) (anordnung : Option Anordnung) (erfasst : Wertung := .offen) : Option Wertung :=
  abStichtag inkrafttreten stichtag
    (if Datum.lt stichtag verordnungAb then .nein else
      Wertung.und (match anordnung with
        | none => .nein
        | some x => if x.nurGenerelleUeberweisung then .offen else .ja) erfasst)

/-- **Verordnen und Verabreichen ohne Anordnung** (Z 2): allein nach der Verordnung.
@key 20012653/p6/z2
@key 20012653/p9/z2
@key 20012653/p12/z2
@key 20012653/p15/z2
@key 20012653/p18/z2
@key 20012653/p21/z2
@key 20012653/p24/z2 -/
def verordnenOhneAnordnung (stichtag : Datum) (erfasst : Wertung := .offen) : Option Wertung :=
  Kompetenzen.verordnenNachVerordnung stichtag erfasst

/-- Für die Weiterverordnung zählt die zahnärztliche Anordnung wie die ärztliche, auch für Ergotherapie und Orthoptik (§§ 12 und
18 Z 1). -/
theorem weiterverordnen_zahnarzt_wie_arzt (tag : Datum) (w : Wertung) (g : Bool) :
    weiterverordnen tag (some ⟨.zahnarzt, g⟩) w = weiterverordnen tag (some ⟨.arzt, g⟩) w := rfl

/-- Eine zahnärztliche Anordnung genügt in Ergotherapie und Orthoptik nicht zum Behandeln, für die Weiterverordnung nach einer
Verordnung aber schon. -/
theorem zahnarzt_nur_weiterverordnung :
    anordnungGenuegt ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.zahnarzt, false⟩) = some .nein ∧
    anordnungGenuegt ⟨2026, 12, 28⟩ .orthoptik false (some ⟨.zahnarzt, false⟩) = some .nein ∧
    weiterverordnen ⟨2026, 12, 28⟩ (some ⟨.zahnarzt, false⟩) .ja = some .ja := by decide +kernel

/-- Die Gegenlesart: ‚Ärztliche Anordnung‘ umfasst auch die zahnärztliche, die zahnärztliche wird also wie die ärztliche geprüft. -/
def anordnungGenuegtGegenlesart (stichtag : Datum) (b : Beruf) (praevention : Bool) (a : Option Anordnung) : Option Wertung :=
  anordnungGenuegt stichtag b praevention (a.map fun x => if x.von = .zahnarzt then { x with von := .arzt } else x)

/-- Die beiden Lesarten trennen sich bei der zahnärztlichen Anordnung in der Ergotherapie: Das Modell verneint, die Gegenlesart
bejaht. -/
theorem zahnarzt_lesarten :
    anordnungGenuegt ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.zahnarzt, false⟩) ≠
      anordnungGenuegtGegenlesart ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.zahnarzt, false⟩) ∧
    anordnungGenuegtGegenlesart ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.zahnarzt, false⟩) = some .ja ∧
    anordnungGenuegtGegenlesart ⟨2026, 12, 28⟩ .ergotherapie false none = some .nein := by decide +kernel

example : weiterverordnen ⟨2025, 8, 31⟩ (some ⟨.arzt, false⟩) .ja = some .nein ∧
    weiterverordnen ⟨2025, 9, 1⟩ (some ⟨.arzt, false⟩) .ja = some .ja ∧
    weiterverordnen ⟨2025, 9, 1⟩ (some ⟨.arzt, true⟩) .ja = some .offen ∧
    weiterverordnen ⟨2025, 9, 1⟩ none .ja = some .nein ∧ weiterverordnen ⟨2025, 9, 1⟩ (some ⟨.zahnarzt, false⟩) = some .offen ∧
    weiterverordnen ⟨2024, 8, 31⟩ (some ⟨.arzt, false⟩) .ja = none ∧ verordnenOhneAnordnung ⟨2025, 9, 1⟩ .nein = some .nein := by
  decide +kernel

/-! ## Aufsicht und Weiterdelegation (§ 5 Abs 2, § 20 Abs 3, § 23 Abs 2) -/

/-- Die Assistenzberufe, die die drei Absätze nennen. -/
inductive Assistenz where
  | laborassistenz
  | roentgenassistenz
  | medizinischeMasseure
  deriving DecidableEq, Repr

/-- Nennt das MTD-Gesetz für diesen Beruf die Befugnis zur Aufsicht über diese Assistenz? Die Voraussetzungen des jeweils verwiesenen
Gesetzes (§ 6 und § 10 MABG, § 5 MMHmG) sind damit nicht geprüft. `false` heißt ‚hier nicht genannt‘.
@key 20012653/p5/abs2/satz1
@key 20012653/p23/abs2/satz1
@key 20012653/p20/abs3 -/
def aufsichtGenannt : Beruf → Assistenz → Bool
  | .biomedizinischeAnalytik, .laborassistenz => true
  | .radiologietechnologie, .roentgenassistenz => true
  | .physiotherapie, .medizinischeMasseure => true
  | _, _ => false

/-- Darf eine **angeordnete** Tätigkeit **im Einzelfall** an die Assistenz weiterdelegiert werden? Nur Biomedizinische Analytik an die
Laborassistenz und Radiologietechnologie an die Röntgenassistenz sind genannt (`ja`); fehlt die Anordnung oder der Einzelfall, sagt
der Absatz dazu nichts, ebenso für jedes andere Paar (`offen`).
@key 20012653/p5/abs2/satz2
@key 20012653/p23/abs2/satz2 -/
def weiterdelegieren (b : Beruf) (an : Assistenz) (angeordnet einzelfall : Bool) : Wertung :=
  if ((b == .biomedizinischeAnalytik && an == .laborassistenz) || (b == .radiologietechnologie && an == .roentgenassistenz))
      && angeordnet && einzelfall then .ja else .offen

/-- `ja` gibt es nur in den zwei genannten Paaren, für eine angeordnete Tätigkeit und im Einzelfall. -/
theorem weiterdelegieren_ja_gdw (b : Beruf) (an : Assistenz) (ang e : Bool) :
    weiterdelegieren b an ang e = .ja ↔
      ((b = .biomedizinischeAnalytik ∧ an = .laborassistenz) ∨ (b = .radiologietechnologie ∧ an = .roentgenassistenz)) ∧
        ang = true ∧ e = true := by
  cases b <;> cases an <;> cases ang <;> cases e <;> decide

example : weiterdelegieren .biomedizinischeAnalytik .laborassistenz true true = .ja ∧
    weiterdelegieren .biomedizinischeAnalytik .laborassistenz true false = .offen ∧
    weiterdelegieren .radiologietechnologie .roentgenassistenz false true = .offen ∧
    weiterdelegieren .physiotherapie .medizinischeMasseure true true = .offen ∧
    aufsichtGenannt .physiotherapie .medizinischeMasseure = true ∧ aufsichtGenannt .logopaedie .laborassistenz = false := by decide

example : verordnenOhneAnordnung ⟨2026, 12, 28⟩ = some .offen := by decide +kernel
example : aufsichtGenannt .biomedizinischeAnalytik .laborassistenz = true ∧
    aufsichtGenannt .radiologietechnologie .roentgenassistenz = true := by decide

end AustrianLawLean.MTDG.Anordnung
