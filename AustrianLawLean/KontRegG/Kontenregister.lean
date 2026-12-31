import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kontenregister: Einsicht, Suchbegriffe, Aufbewahrung und Strafen (KontRegG §§ 4, 5, 7)

Gesetz: Kontenregister- und Konteneinschaugesetz – KontRegG, BGBl. I Nr. 116/2015, Gesetzesnummer 20009248.
Fassung: RIS, KontRegG (Gesetzesnummer `20009248`), geltende Fassung am 30. Dezember 2026. § 4 (`NOR40278471`), § 5 (`NOR40246334`), § 7 (`NOR40246335`).
Die Fassung von § 7 vom 2. 8. 2016 bis 19. 7. 2022 nannte nur die Pflicht ‚Übermittlungspflicht des § 3‘ (RIS-Text
`.ris-cache`); ältere Fassungen von § 4 und § 5 sind nicht verglichen.

Das Modul rechnet, **ob die Schranke der Einsicht im Veranlagungsverfahren greift** (§ 4 Abs 5), **welche Suchbegriffe
erlaubt sind** (§ 4 Abs 2), **bis wann Daten eines aufgelösten Kontos aufzubewahren sind** (§ 5 Abs 1) und **welche
Strafe § 7 für eine Verletzung der Meldepflichten nach welcher Fassung vorsieht**.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

* § 4 Abs 2 (`suchbegriffZulaessig`) und § 5 Abs 1 (`aufbewahrungNoetig`) haben keinen Stichtag: Sie gelten für die geltende Fassung.
* § 4 Abs 5 in der Fassung seit 23. 1. 2021 (BGBl. I Nr. 25/2021, § 15 Abs 6). Vor diesem Tag ist die Schranke `offen`.
* § 7: die Strafbarkeit „Pflichten des § 3“ gilt seit 20. 7. 2022 (`NOR40246335`); vom 2. 8. 2016 bis 19. 7. 2022 nennt § 7 nur die
  ‚Übermittlungspflicht des § 3‘ (RIS-Text der Fassung 2016 bis 2022). Vor dem 2. 8. 2016 ist nichts gelesen: `offen`.
* § 5 Abs 1 Satz 2 in der Fassung `NOR40246334` (seit 20. 7. 2022). Frühere Fassungen sind nicht verglichen; die Funktion gilt
  für die Fassung, die am Tag der Prüfung gilt.

## Sätze und Beispiele

* **Satz:** Im Veranlagungsverfahren steht die Schranke des § 4 Abs 5 nicht entgegen, wenn alle drei Angaben vorliegen (`abs5Schranke`);
  in einer Außenprüfung und in anderen Verfahren gilt sie nicht.
* **Satz:** Ein Suchbegriff ist nur zulässig, wenn er eine konkrete Person, ein konkretes Konto oder ein konkretes Schließfach
  nennt (`suchbegriffZulaessig`, § 4 Abs 2 Satz 1 „dürfen nur …“).
* **Satz:** Wer die Meldepflicht nach § 3 vorsätzlich verletzt, wird mit bis zu 200 000 Euro bestraft; vom Gericht wird es nicht geahndet (§ 7 Abs 3, ab der Fassung 2016)
  (`strafbarNach7`, § 7 Abs 1 und Abs 3). `hoechststrafe` nennt die Beträge ohne Stichtag (in beiden gelesenen Fassungen gleich).
* **Satz:** Die Daten eines Kontos im Jahr j der Auflösung sind bis zum Ende des Jahres j+10 aufzubewahren (`aufbewahrungNoetig`, § 5 Abs 1).
  Lesart: zehn Jahre ab dem 31. Dezember des Auflösungsjahres, also bis einschließlich 31. Dezember des zehnten Folgejahres.

## Befunde

* **Befund:** Die Einsicht im Veranlagungsverfahren (Einkommen-, Körperschaft- und Umsatzsteuer) braucht außerhalb einer Außenprüfung
  mehr als den Verdacht: Die Behörde muss Bedenken haben, Ermittlungen nach § 161 Abs 2 BAO einleiten und den Abgabepflichtigen vorher
  gehört haben (`abs5Schranke`, Abs 5 Satz 1 zweiter Halbsatz).
* **Befund:** Die Strafe nach § 7 trifft nur Vorsatz und grobe Fahrlässigkeit. Für leichte Fahrlässigkeit nennt § 7 nichts; ob ein anderes
  Gesetz greift, ist hier nicht geprüft und bleibt `offen` (`strafbarNach7`).
* **Befund:** Vor dem 20. 7. 2022 nennt § 7 nur die Übermittlungspflicht. Eine andere Pflicht des § 3 ist deshalb nicht „nein“, sondern
  `offen`: Ob eine andere Vorschrift greift, ist nicht geprüft (Schweigen des Textes ist kein Verbot).

## Rechtsprechung

Abfragen am 30. 12. 2026 nach Norm: § 4 (Vwgh 11 Treffer, Justiz 1), § 5 (Vwgh 0, Vfgh 0), § 7 (Justiz, Vwgh, Vfgh, Lvwg 0). Zu den modellierten
Absätzen 2 und 5 und zu § 5 Abs 1 und § 7 gibt es keinen Rechtssatz; die Treffer betreffen Absatz 1 und Absatz 4 (nicht modelliert):

* **OGH 2 Ob 205/25y** (RS0143722, 20. 1. 2026): »Mangels Nennung von Gerichtskommissären und Verlassenschaftsgerichten in § 4 Abs 1 KontReG kommt diesen kein Auskunftsrecht aus dem Kontenregister zu.«
* **VwGH RO 2024/13/0022** (ECLI:AT:VWGH:2025:RO2024130022.J02): »Nach § 4 Abs. 1 KontRegG wird das Auskunftsrecht nur konkret genannten Behörden und Gerichten zu konkret bezeichneten Zwecken eingeräumt.«
* **VwGH RO 2025/13/0001** (ECLI:AT:VWGH:2025:RO2025130001.J03): »„Betroffene“ iSd KontRegG sind nicht nur natürliche Personen, sondern auch „Unternehmer“« (Abs 4, nicht modelliert).

## Nicht modelliert

* § 4 Abs 1 (Auskunftsberechtigte und ihre Zwecke, u. a. „zweckmäßig und angemessen“ bei Abgabenbehörden): Wertungen je Behörde und Zweck;
  nicht modelliert.
* § 4 Abs 3 (Protokollierung, zehn Jahre aufbewahren, dann löschen) und § 4 Abs 4 und 6 (Auskunftsrecht und Information der
  Abgabepflichtigen): Ordnungs- und Auskunftspflichten ohne eigene Frist außer der genannten.
* § 4 Abs 1a (Europol und Geldwäschemeldestelle), § 4 Abs 3a (Auskunft „nur im Einzelfall“ und durch eigens ermächtigtes Personal: eine
  Voraussetzung, die hier nicht geprüft ist) und § 4 Abs 7 (Verfassungsmehrheit).
* §§ 1 bis 3 (Register, Daten, Meldepflichten) und § 6 (Verordnung); § 3 kommt nur als Art der Pflicht in § 7 vor.
* § 5 Abs 2 bis 5 (Verantwortlicher, Auftragsverarbeiterin, Auswertungen, Kennzeichnung erloschener Konten): eigene Regeln, nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 Abs 2 und 5, 5 Abs 1, 7 KontRegG (Kontenregister) | `abs5_drei_angaben_noetig`, `gericht_ahndet_nicht_ab_2016`, `strafbar_grenze_2022`

set_option autoImplicit false

namespace AustrianLawLean.KontRegG.Kontenregister

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung seit 23. 1. 2021 (BGBl. I Nr. 25/2021): § 4 Abs 5 und § 8 Abs 3 Satz 1. -/
def fassung2021 : Datum := ⟨2021, 1, 23⟩

/-- Fassung seit 2. 8. 2016 (BGBl. I Nr. 77/2016): § 7 mit „Übermittlungspflicht“. -/
def fassung2016 : Datum := ⟨2016, 8, 2⟩

/-- Fassung seit 20. 7. 2022 (BGBl. I Nr. 108/2022): § 7 mit „Pflichten des § 3“. -/
def fassung2022 : Datum := ⟨2022, 7, 20⟩

/-- Die Wertung gilt erst ab dem Stichtag der Fassung; davor wurde sie nicht gelesen (`offen`). -/
def abFassung (fassungVom tag : Datum) (w : Wertung) : Wertung :=
  if tag.lt fassungVom then .offen else w

/-- Verfahrensart der Abgabenbehörde (Tatsache aus den Akten). -/
inductive Verfahren where
  /-- Außenprüfung: die Schranke des § 4 Abs 5 gilt nicht. -/
  | aussenpruefung
  /-- Veranlagung der Einkommensteuer, Körperschaftsteuer oder Umsatzsteuer. -/
  | veranlagung
  /-- Jedes andere Verfahren (Lesart: die Schranke des Abs 5 erfasst es nicht). -/
  | anderes
  deriving DecidableEq, Repr

/-- Die drei Angaben der Ausnahme in § 4 Abs 5 Satz 1 zweiter Halbsatz. Alle sind Tatsachen aus den Akten. -/
structure Abs5Angaben where
  /-- Die Abgabenbehörde hat Bedenken gegen die Richtigkeit der Abgabenerklärung. -/
  bedenken : Bool
  /-- Ermittlungen gemäß § 161 Abs 2 BAO sind eingeleitet. -/
  ermittlung : Bool
  /-- Der Abgabepflichtige hatte vorher Gelegenheit zur Stellungnahme. -/
  stellungnahme : Bool

/-- § 4 Abs 5 Satz 1: steht die Schranke der Einsicht der Auskunft nicht entgegen?
Außerhalb einer Außenprüfung ist die Einsicht im Veranlagungsverfahren nur zulässig, wenn alle drei Angaben vorliegen.
Lesart: für Außenprüfungen und andere Verfahren steht die Schranke nicht entgegen. -/
def abs5SchrankeFrei (v : Verfahren) (a : Abs5Angaben) : Bool :=
  match v with
  | .veranlagung => a.bedenken && a.ermittlung && a.stellungnahme
  | _ => true

/-- § 4 Abs 5 als Wertung: `ja` = die Schranke steht nicht entgegen, `nein` = sie steht entgegen,
`offen` vor dem 23. 1. 2021. -/
def abs5Schranke (stichtag : Datum) (v : Verfahren) (a : Abs5Angaben) : Wertung :=
  abFassung fassung2021 stichtag (if abs5SchrankeFrei v a then .ja else .nein)

/-- § 4 Abs 2 Satz 1: Suchbegriffe „dürfen nur konkrete Personen, Konten oder Schließfächer sein“.
Die Aufzählung ist abschließend, eine Kategorie ist kein konkreter Suchbegriff. -/
inductive Suchbegriff where
  | konkretePerson
  | konkretesKonto
  | konkretesSchliessfach
  /-- Eine Gruppe, etwa alle Personen einer Region. -/
  | kategorie
  deriving DecidableEq, Repr

/-- Ist der Suchbegriff nach § 4 Abs 2 zulässig? -/
def suchbegriffZulaessig : Suchbegriff → Bool
  | .kategorie => false
  | _ => true

/-- § 5 Abs 1 (ohne Stichtag, geltende Fassung): die Daten sind „zehn Jahre ab Ablauf des Jahres der Auflösung“ aufzubewahren.
Lesart: das letzte Jahr ist das zehnte Jahr nach dem Auflösungsjahr (bis 31. 12.). -/
def letztesAufbewahrungsjahr (aufloesung : Datum) : Nat :=
  aufloesung.jahr + 10

/-- Sind die Daten am Tag `pruef` noch aufzubewahren? Nach dem letzten Jahr nicht mehr (§ 5 Abs 1). -/
def aufbewahrungNoetig (aufloesung pruef : Datum) : Bool :=
  decide (pruef.jahr ≤ letztesAufbewahrungsjahr aufloesung)

/-- Pflicht des § 3, auf die sich die Strafbestimmung bezieht (§ 7 Abs 1 bis 2). -/
inductive Pflicht where
  /-- Die Übermittlungspflicht des § 3 Abs 1 (in beiden Fassungen genannt). -/
  | uebermittlung
  /-- Andere Pflichten des § 3 (Registrierung, Kontrolle, Berichtigung). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Schuldform nach § 7 Abs 1 und 2. -/
inductive Schuld where
  | vorsatz
  | grobFahrlaessig
  | leichtFahrlaessig
  deriving DecidableEq, Repr

/-- Zuständigkeit für die Ahndung (§ 7 Abs 3: „hat das Gericht niemals zu ahnden“). -/
inductive Ahndung where
  | finanzstrafbehoerde
  | gericht
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro nach § 7 Abs 1 und 2 (ohne Stichtag; ob die Tat strafbar ist, sagt `strafbarNach7`).
Bei leichter Fahrlässigkeit nennt § 7 keinen Betrag. -/
def hoechststrafe : Schuld → Option Nat
  | .vorsatz => some 200000
  | .grobFahrlaessig => some 100000
  | .leichtFahrlaessig => none

/-- Ist die Verletzung nach § 7 strafbar? Die Fassung am Tag `stichtag` bestimmt, welche Pflichten genannt sind:
vom 2. 8. 2016 bis 19. 7. 2022 nur die Übermittlungspflicht, seit 20. 7. 2022 alle Pflichten des § 3.
Gericht: `nein` heißt nicht zuständig, nicht straflos (§ 7 Abs 3). Leichte Fahrlässigkeit ist in § 7 nicht genannt: `offen`. Vor dem 2. 8. 2016 `offen`.
Andere Pflichten vor dem 20. 7. 2022 sind `offen`, weil der Text sie nicht nennt und die Frage nach anderen Vorschriften offen bleibt. -/
def strafbarNach7 (stichtag : Datum) (p : Pflicht) (s : Schuld) (a : Ahndung) : Wertung :=
  if stichtag.lt fassung2016 then .offen
  else
    match a, s with
    | .gericht, _ => .nein
    | _, .leichtFahrlaessig => .offen
    | _, _ =>
      if stichtag.lt fassung2022 then
        (match p with
          | .uebermittlung => .ja
          | .sonstige => .offen)
      else .ja

/-! ## Sätze -/

/-- Ohne Veranlagung steht die Schranke nicht entgegen (Lesart für Außenprüfungen und anderes). -/
theorem abs5_nicht_veranlagung (a : Abs5Angaben) :
    abs5SchrankeFrei .aussenpruefung a = true ∧ abs5SchrankeFrei .anderes a = true := by
  constructor <;> rfl

/-- Die Ausnahme des § 4 Abs 5 braucht alle drei Angaben, eine genügt nicht. -/
theorem abs5_drei_angaben_noetig (a : Abs5Angaben) (h : abs5SchrankeFrei .veranlagung a = true) :
    a.bedenken = true ∧ a.ermittlung = true ∧ a.stellungnahme = true := by
  simp only [abs5SchrankeFrei, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- § 4 Abs 2: eine Kategorie ist kein zulässiger Suchbegriff (entfaltet die Definition). -/
theorem suchbegriff_kategorie_nein : suchbegriffZulaessig .kategorie = false := rfl

/-- § 7 Abs 3: ab 2. 8. 2016 ist für das Gericht unabhängig von Pflicht und Schuld `nein` (das Gericht ist nicht zuständig; strafbar
bleibt die Tat vor der Finanzstrafbehörde); vor dem 2. 8. 2016 ist die Fassung nicht gelesen (`offen`). -/
theorem gericht_ahndet_nicht_ab_2016 (stichtag : Datum) (p : Pflicht) (s : Schuld)
    (h : stichtag.lt fassung2016 = false) :
    strafbarNach7 stichtag p s .gericht = .nein := by
  unfold strafbarNach7
  simp [h]

/-- Vorsatz und grobe Fahrlässigkeit haben die Strafrahmen 200 000 und 100 000 Euro. -/
theorem strafrahmen_vorsatz_grob :
    hoechststrafe .vorsatz = some 200000 ∧ hoechststrafe .grobFahrlaessig = some 100000 :=
  ⟨rfl, rfl⟩

/-- Grenzfall § 7: eine andere Pflicht am letzten Tag der Fassung 2016 bis 2022 ist `offen`, am ersten Tag der
neuen Fassung `ja`. -/
theorem strafbar_grenze_2022 :
    strafbarNach7 ⟨2022, 7, 19⟩ .sonstige .vorsatz .finanzstrafbehoerde = .offen ∧
    strafbarNach7 ⟨2022, 7, 20⟩ .sonstige .vorsatz .finanzstrafbehoerde = .ja := by
  constructor <;> decide

/-- Übermittlungspflicht vor dem 20. 7. 2022: vorsätzlich `ja`. -/
theorem uebermittlung_2021 :
    strafbarNach7 ⟨2021, 3, 1⟩ .uebermittlung .vorsatz .finanzstrafbehoerde = .ja := by
  decide

/-- Beispiel: Aufbewahrung nach Auflösung 3. 5. 2020 bis 31. 12. 2030, dann nicht mehr. -/
example : aufbewahrungNoetig ⟨2020, 5, 3⟩ ⟨2030, 12, 31⟩ = true ∧
    aufbewahrungNoetig ⟨2020, 5, 3⟩ ⟨2031, 1, 1⟩ = false := by
  constructor <;> decide

/-- Beispiel: Vor dem 23. 1. 2021 ist die Schranke `offen`, danach gilt sie. -/
example :
    abs5Schranke ⟨2021, 1, 22⟩ .veranlagung ⟨false, false, false⟩ = .offen ∧
    abs5Schranke ⟨2026, 12, 30⟩ .veranlagung ⟨false, false, false⟩ = .nein ∧
    abs5Schranke ⟨2026, 12, 30⟩ .veranlagung ⟨true, true, true⟩ = .ja ∧
    abs5Schranke ⟨2026, 12, 30⟩ .aussenpruefung ⟨false, false, false⟩ = .ja := by
  decide

end AustrianLawLean.KontRegG.Kontenregister
