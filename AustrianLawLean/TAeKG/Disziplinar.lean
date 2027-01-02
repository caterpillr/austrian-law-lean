import AustrianLawLean.Kammern.Disziplinarfristen

/-!
# Verfolgungsverjährung und Tilgung der Disziplinarstrafen der Tierärztekammer (§§ 62, 65 TÄKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tierärztekammergesetz (TÄKG, Gesetzesnummer 20007942), geltende Fassung am 31. Dezember 2026. Dokumentnummern:
§ 62 (`NOR40141879`, 15. August 2012), § 65 (`NOR40141882`, 15. August 2012). Das RIS führt für beide keine frühere Fassung.
Gelesen: die Einzelbestimmungen im Zwischenspeicher und die Gesamtfassung; §§ 61 bis 87 im Wortlaut, §§ 1 bis 60 nur die Überschriften.

Zitate (wörtlich, Auszug):
* § 62 Abs 1 Z 1: „innerhalb eines Jahres ab Kenntnis des Disziplinaranwaltes von dem einem Disziplinarvergehen zugrundeliegenden Sachverhalt“
* § 62 Abs 1 Z 2: „innerhalb von fünf Jahren nach der Beendigung eines disziplinären Verhaltens“
* § 65 Abs 2 Z 1: „bei einem schriftlichen Verweis ein Jahr ab Rechtskraft des Disziplinarerkenntnisses“
* § 65 Abs 2 Z 2: „bei einer Geldstrafe fünf Jahre ab der vollständigen Zahlung oder der Feststellung der Uneinbringlichkeit“
* § 65 Abs 2 Z 3: „bei befristeter Untersagung der Berufsausübung zehn Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 65 Abs 2 Z 4: „bei Streichung aus der Tierärzteliste fünfzehn Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 65 Abs 5: „verlängert sich aber um so viele Jahre, als rechtskräftige und noch nicht getilgte Verurteilungen vorliegen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Bestimmungen gelten in der geltenden Fassung seit 15. August 2012. Die datierten Funktionen (`…Am`) geben für frühere
Tage `none`. Eine Verfolgung oder Tilgung nach einer älteren Fassung wurde nicht modelliert.

**Übergang (§ 84 Abs 3 TÄKG):** Für Disziplinarangelegenheiten, bei denen vor dem Inkrafttreten der Beschluss über die
Verweisung zur mündlichen Verhandlung gefasst wurde, gelten die Straf- und Verfahrensbestimmungen des Tierärztegesetzes
BGBl. Nr. 16/1975. Die Übergangsregel knüpft an diesen Verweisungsbeschluss, nicht an die Beendigung oder die Rechtskraft. Die
datierten Funktionen geben deshalb nur dann eine Antwort, wenn Kenntnis, Beendigung und Rechtskraft (bei Geldstrafe die Zahlung)
nach dem 15. August 2012 liegen. Das ist eine vorsichtige Eingrenzung; ein Verfahren mit Verweisung vor diesem Tag, dessen Tat
danach liegt, wird so nicht erfasst und bleibt ungeprüft.

**AVG (§ 72 Abs 1 Z 1 TÄKG):** Auf das Disziplinarverfahren ist das AVG anzuwenden, ausgenommen die dort genannten
Paragraphen; §§ 32 und 33 sind nicht ausgenommen. Ob das die Verfolgungsfristen des § 62 erfasst, ist Annahme 2 der
gemeinsamen Bausteine (`Kammern/Disziplinarfristen`).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: Justiz, VwGH, VfGH und LVwG zu „Tierärztekammergesetz“ (Rechtssätze und
Entscheidungstexte), zu „TÄKG“ und zu „Tierärztekammer“ mit „Disziplinar“ und „Verjährung“: je 0 Treffer. Keine Entscheidung
zu § 62 oder § 65 TÄKG gefunden. Die Modelle folgen dem Wortlaut.

## Befunde

* **Zwei Fristen für die Verfolgung, eine eigene Tilgung für die Strafe:** Die Verfolgung ist nach § 62 Abs 1 mit zwei getrennten
  Fristen begrenzt (ein Jahr ab Kenntnis, fünf Jahre ab Beendigung); ohne längere strafrechtliche Frist und ohne neues
  gleichartiges Vergehen ist verfolgbar nur, wer in beiden steht (`takg_verfolgbar_gdw`, `takg_nein_nur_wenn_ausgeschlossen`). Die Tilgung nach § 65 betrifft erst die verhängte Strafe (`getilgtAm`).
* **Hemmung je Frist:** Die Fristen beginnen an verschiedenen Tagen, ein Verfahren hemmt nur die Frist, in deren Lauf es fällt
  (`takg_hemmung_je_frist`).
* **Tilgungsende bei mehreren Strafen (`tilgungsEndeTAeKG`):** Mit zwei Verurteilungen verlängert sich die Frist um zwei Jahre
  über die späteste Einzelfrist hinaus (Beispiel: Verweis und Streichung, Tilgung 2036 statt 2034).
* **§ 62 nennt keinen Erfolg:** Die Frist der Z 2 läuft ab der Beendigung des Verhaltens; anders als § 40 ApoKG enthält § 62 keinen
  Schlussteil für einen späteren Erfolg.

## Annahmen (Lesarten)

(1) Die Fristen rechnen nach den gemeinsamen Bausteinen (`Kammern/Disziplinarfristen`, Annahme 1). (2) Ob die Verschiebung nach
§ 33 Abs 2 AVG die Verfolgungs- und Tilgungsfristen erfasst, ist eine Lesart: Das Modell gibt zwischen dem rechnerischen und
dem verschobenen Tag `offen`. (3) Die Hemmung nach § 62 Abs 2 ist je Frist eine Zahl von Tagen (`hemmung1` für Z 1, `hemmung2`
für Z 2), die der Aufrufer ermittelt: nur Tage im Lauf dieser Frist, Verfahren (Z 1 des Abs 2) und Erlöschen ohne
Doppelzählung. Die Zeit ab dem Erlöschen der Berufsberechtigung bis zur Wiedereintragung zählt nur, wenn die Berechtigung
„während des Laufes der Verjährungsfrist erlischt“ (Abs 2 Z 2). (4) Gezählt werden für den Zuschlag die Verurteilungen, nicht
die Strafen (§ 65 Abs 5); die Eingabe ist eine Liste der noch nicht getilgten Verurteilungen mit ihren Strafen. Nach § 64 Abs 3
ist bei mehreren Vergehen nur eine Disziplinarstrafe zu verhängen (außer im Fall des Abs 6); eine Verurteilung mit zwei Strafen weist das Modell dennoch
nicht ab. Ist eine Geldstrafe weder bezahlt noch uneinbringlich, ist nichts getilgt (`getilgtAm`: `nein`). (5) Der Einleitungsbeschluss und die Wiederaufnahme
sind zusammen das Ereignis der Z 2; der Aufrufer nimmt den früheren von beiden. (6) Die Verfolgungsfristen gelten für alle
Vergehen gleich. Abs 3 und Abs 4 sind Wertungen (Strafbarkeit, Dauer der strafrechtlichen Frist, gleichartiges neues
Vergehen mit laufender Frist); der Aufrufer beurteilt sie. (7) COVID-19 (22. März bis 30. April 2020): Ob
die COVID-19-Gesetze eine Frist dieses Moduls gehemmt haben, ist nicht geprüft und offen; die Funktionen rechnen ohne Hemmung
durch sie.

## Nicht modelliert

* § 62 Abs 3 und 4: Ob die strafrechtliche Frist länger ist (StGB) und ob ein neues Vergehen gleichartig ist, sind Eingaben
  (`strafrecht`, `neuesVergehen` in `verfolgbar`); gerechnet werden sie nicht.
* § 62 Abs 2 Z 2 (Erlöschen der Berufsberechtigung): als Teil der Hemmungstage je Frist (Annahme 3), nicht gesondert.
* § 63 einstweilige Maßnahmen; § 64 Strafarten, Höchstbeträge, bedingte Nachsicht und Dauer der befristeten Untersagung: nicht in
  diesem Modul, sondern in `AustrianLawLean.TAeKG.Strafen`.
* § 65 Abs 3 und 4: Eintragung ins Register und Verbot, getilgte Strafen zu berücksichtigen.
* Bedingt nachgesehene Strafen (§ 64 Abs 5) in der Tilgung: offen.

## Lean

Die Frist ist im Modul `AustrianLawLean.Kammern.Disziplinarfristen` gebaut; hier stehen nur die Fristen des TÄKG.
-/

-- Modultabelle: §§ 62 und 65 TÄKG (Verfolgungsverjährung, Tilgung der Disziplinarstrafen) | `takg_verfolgbar_gdw`, `takg_nein_nur_wenn_ausgeschlossen`, `takg_hemmung_je_frist`

namespace AustrianLawLean.TAeKG.Disziplinar

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Kammern.Disziplinarfristen

/-- Die §§ 62 und 65 TÄKG gelten seit dem 15. August 2012 (Geltungsbeginn der geltenden Fassung). -/
def fassungAb : Datum := ⟨2012, 8, 15⟩

/-- Die Verschiebungsregel: § 33 Abs 2 AVG über § 72 Abs 1 Z 1 TÄKG (Annahme 2). -/
def regel : Fristende.Regel := .avg33

/-! ## Verfolgungsverjährung (§ 62 Abs 1 und 2) -/

/-- § 62 Abs 1 Z 1: Frist ein Jahr ab Kenntnis des Disziplinaranwalts; `hemmung` sind die Tage der Hemmung nach Abs 2, die in
    den Lauf dieser Frist fallen. -/
def z1 (kenntnis : Datum) (hemmung : Nat) (verfolgung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde kenntnis 1 hemmung) verfolgung heute

/-- § 62 Abs 1 Z 2: Frist fünf Jahre ab der Beendigung des disziplinären Verhaltens; das Ereignis ist der
    Einleitungsbeschluss oder die Wiederaufnahme, je der frühere. `hemmung`: nur die Tage im Lauf dieser Frist. -/
def z2 (beendigung : Datum) (hemmung : Nat) (einleitung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde beendigung 5 hemmung) einleitung heute

/-- § 62 Abs 1 mit Abs 3 und 4: Die Verfolgung ist ausgeschlossen, wenn Z 1 oder Z 2 eintritt, außer Abs 3 oder Abs 4 halten sie
    offen. `strafrecht` (Abs 3) ist die Wertung, ob das Vergehen zugleich eine gerichtlich strafbare Handlung bildet, deren
    strafrechtliche Verjährungsfrist länger ist als die Frist der Z 2 und am maßgeblichen Tag noch läuft; sie ersetzt nur die
    Z 2, nicht die Z 1. `neuesVergehen` (Abs 4) ist die Wertung, ob innerhalb der Verjährungsfrist ein neues gleichartiges
    Disziplinarvergehen begangen wurde, dessen Verjährungsfrist noch nicht abgelaufen ist; sie hält auch die Z 1 offen.
    `hemmung1` und `hemmung2` sind die Hemmungstage im Lauf der Z 1 bzw. der Z 2 (Annahme 3).
@key 20007942/p62/abs1
@key 20007942/p62/abs3
@key 20007942/p62/abs2
@key 20007942/p62/abs4 -/
def verfolgbar (kenntnis beendigung : Datum) (hemmung1 hemmung2 : Nat) (verfolgung einleitung : Option Datum)
    (strafrecht neuesVergehen : Wertung) (heute : Datum) : Wertung :=
  Wertung.oder
    (Wertung.und (z1 kenntnis hemmung1 verfolgung heute) (Wertung.oder (z2 beendigung hemmung2 einleitung heute) strafrecht))
    neuesVergehen

/-- § 62 Abs 1: ohne die Umstände der Abs 3 und 4 verfolgbar genau dann, wenn Z 1 und Z 2 beide eingehalten sind. -/
theorem takg_verfolgbar_gdw (kenntnis beendigung : Datum) (hemmung1 hemmung2 : Nat) (verfolgung einleitung : Option Datum)
    (heute : Datum) :
    verfolgbar kenntnis beendigung hemmung1 hemmung2 verfolgung einleitung .nein .nein heute = .ja ↔
      z1 kenntnis hemmung1 verfolgung heute = .ja ∧ z2 beendigung hemmung2 einleitung heute = .ja := by
  unfold verfolgbar
  cases z1 kenntnis hemmung1 verfolgung heute <;> cases z2 beendigung hemmung2 einleitung heute <;>
    simp [Wertung.und, Wertung.oder]

/-- § 62 Abs 3 und 4: `nein` gibt es nur, wenn ein neues Vergehen ausgeschlossen ist (Abs 4) und entweder die Z 1 abgelaufen ist
    oder auch die längere strafrechtliche Frist (Abs 3) ausgeschlossen ist. -/
theorem takg_nein_nur_wenn_ausgeschlossen (kenntnis beendigung : Datum) (hemmung1 hemmung2 : Nat)
    (verfolgung einleitung : Option Datum) (strafrecht neuesVergehen : Wertung) (heute : Datum)
    (h : verfolgbar kenntnis beendigung hemmung1 hemmung2 verfolgung einleitung strafrecht neuesVergehen heute = .nein) :
    neuesVergehen = .nein ∧ (strafrecht = .nein ∨ z1 kenntnis hemmung1 verfolgung heute = .nein) := by
  unfold verfolgbar at h
  revert h
  cases z1 kenntnis hemmung1 verfolgung heute <;> cases z2 beendigung hemmung2 einleitung heute <;> cases strafrecht <;>
    cases neuesVergehen <;> simp [Wertung.und, Wertung.oder]

/-- § 62 Abs 3 und 4: Ein abgelaufener Fall (beide Fristen) ist mit offener strafrechtlicher Frist oder offenem neuen Vergehen `offen`,
    mit feststehendem neuen Vergehen `ja`; die strafrechtliche Frist allein hebt die abgelaufene Z 1 nicht auf. -/
theorem takg_abs3_abs4_halten_offen :
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) .offen .nein ⟨2026, 3, 4⟩ = .offen ∧
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) .ja .nein ⟨2026, 3, 4⟩ = .ja ∧
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) .nein .offen ⟨2026, 3, 4⟩ = .offen ∧
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) .nein .ja ⟨2026, 3, 4⟩ = .ja ∧
    verfolgbar ⟨2020, 1, 1⟩ ⟨2021, 3, 3⟩ 0 0 none (some ⟨2022, 1, 1⟩) .ja .nein ⟨2026, 3, 4⟩ = .nein := by
  decide +kernel

/-- Beispiel zum Satz: beide Fristen eingehalten. -/
example : z1 ⟨2026, 3, 3⟩ 0 (some ⟨2026, 3, 3⟩) ⟨2026, 3, 3⟩ = .ja ∧ z2 ⟨2021, 3, 3⟩ 0 (some ⟨2026, 3, 3⟩) ⟨2026, 3, 3⟩ = .ja ∧
    verfolgbar ⟨2026, 3, 3⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2026, 3, 3⟩) (some ⟨2026, 3, 3⟩) .nein .nein ⟨2026, 3, 3⟩ = .ja := by
  decide +kernel

/-- § 62 Abs 2: Beendigung 1. 1. 2021, Verfahren nach der StPO vom 1. 2. 2021 bis 1. 2. 2022 (365 Tage), Kenntnis erst am
    1. 1. 2023, erste Verfolgungshandlung am 3. 6. 2024. Das Verfahren liegt nicht im Lauf der Z 1: Sie ist abgelaufen, die
    Verfolgung ausgeschlossen. Mit denselben 365 Tagen auch bei der Z 1 wäre diese fälschlich eingehalten. -/
theorem takg_hemmung_je_frist :
    verfolgbar ⟨2023, 1, 1⟩ ⟨2021, 1, 1⟩ 0 365 (some ⟨2024, 6, 3⟩) (some ⟨2024, 6, 3⟩) .nein .nein ⟨2024, 6, 3⟩ = .nein ∧
    z2 ⟨2021, 1, 1⟩ 365 (some ⟨2024, 6, 3⟩) ⟨2024, 6, 3⟩ = .ja ∧
    z1 ⟨2023, 1, 1⟩ 365 (some ⟨2024, 6, 3⟩) ⟨2024, 6, 3⟩ = .ja := by decide +kernel

/-- Die Antwort zur Verfolgung für den Tag `stichtag`; `none`, wenn Kenntnis oder Beendigung vor dem Geltungsbeginn liegen
    (Übergang, siehe Kopf) oder der Stichtag davor liegt. -/
def verfolgbarAm (stichtag kenntnis beendigung : Datum) (hemmung1 hemmung2 : Nat) (verfolgung einleitung : Option Datum)
    (strafrecht neuesVergehen : Wertung) (heute : Datum) : Option Wertung :=
  if Datum.le fassungAb kenntnis && Datum.le fassungAb beendigung then
    inFassung fassungAb stichtag (verfolgbar kenntnis beendigung hemmung1 hemmung2 verfolgung einleitung strafrecht neuesVergehen heute)
  else none

/-- Beispiel (Grenzfall Z 1): Kenntnis am 3. März 2026, Verfolgungshandlung am 3. März 2027 ist noch rechtzeitig. -/
example : z1 ⟨2026, 3, 3⟩ 0 (some ⟨2027, 3, 3⟩) ⟨2027, 3, 3⟩ = .ja := by decide +kernel

/-- Beispiel: am 4. März 2027 ist es zu spät. -/
example : z1 ⟨2026, 3, 3⟩ 0 (some ⟨2027, 3, 4⟩) ⟨2027, 3, 4⟩ = .nein := by decide +kernel

/-- Beispiel (Hemmung): 30 Hemmungstage verschieben das Ende vom 3. März 2027 auf den 2. April 2027. -/
example : z1 ⟨2026, 3, 3⟩ 30 (some ⟨2027, 4, 2⟩) ⟨2027, 4, 2⟩ = .ja := by decide +kernel

/-- Beispiel (Wochenende): Das Ende fällt auf den Sonntag, 10. Januar 2027; für den Montag ist die Antwort `offen`. -/
example : z1 ⟨2026, 1, 10⟩ 0 (some ⟨2027, 1, 11⟩) ⟨2027, 1, 11⟩ = .offen := by decide +kernel

/-- Beispiel (Z 2): Beendigung am 3. März 2021, Einleitungsbeschluss am 3. März 2026 (Grenzfall) ist rechtzeitig. -/
example : verfolgbar ⟨2026, 3, 3⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2027, 3, 3⟩) (some ⟨2026, 3, 3⟩) .nein .nein ⟨2027, 3, 3⟩ = .ja := by
  decide +kernel

/-- Beispiel: Ohne Einleitungsbeschluss ist die Verfolgung nach fünf Jahren ausgeschlossen (am 4. März 2027 heute). -/
example : verfolgbar ⟨2026, 3, 3⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2027, 3, 3⟩) none .nein .nein ⟨2027, 3, 4⟩ = .nein := by decide +kernel

/-- Beispiel: Der erste Tag nach der Z 2 (Mittwoch, 4. März 2026) ist zu spät. -/
example : z2 ⟨2021, 3, 3⟩ 0 (some ⟨2026, 3, 4⟩) ⟨2026, 3, 4⟩ = .nein := by decide +kernel

/-- Beispiel: Vor dem Geltungsbeginn gibt es keine Antwort. -/
example : verfolgbarAm ⟨2012, 8, 14⟩ ⟨2011, 1, 1⟩ ⟨2011, 1, 1⟩ 0 0 none none .nein .nein ⟨2012, 8, 14⟩ = none := by decide +kernel

/-- Beispiel (am Geltungsbeginn): ab dem 15. August 2012 gibt es eine Antwort. -/
example : verfolgbarAm ⟨2012, 8, 15⟩ ⟨2012, 8, 15⟩ ⟨2012, 8, 15⟩ 0 0 (some ⟨2012, 8, 15⟩) (some ⟨2012, 8, 15⟩) .nein .nein
    ⟨2012, 8, 15⟩ = some .ja := by decide +kernel

/-! ## Tilgung der Disziplinarstrafen (§ 65) -/

/-- Die Disziplinarstrafen nach § 64 Abs 1 TÄKG, soweit § 65 Abs 2 sie als Tilgungsfrist nennt. -/
inductive Strafe where
  /-- Schriftlicher Verweis (§ 64 Abs 1 Z 1): Tilgung nach einem Jahr. -/
  | verweis
  /-- Geldstrafe (§ 64 Abs 1 Z 2): Tilgung nach fünf Jahren ab vollständiger Zahlung. -/
  | geldstrafe
  /-- Befristete Untersagung der Berufsausübung (§ 64 Abs 1 Z 3): Tilgung nach zehn Jahren. -/
  | untersagung
  /-- Streichung aus der Tierärzteliste (§ 64 Abs 1 Z 4): Tilgung nach fünfzehn Jahren. -/
  | streichung
  deriving DecidableEq, Repr

/-- Die Tilgungsfrist in Jahren nach § 65 Abs 2 Z 1 bis 4. -/
def Strafe.jahre : Strafe → Nat
  | .verweis => 1
  | .geldstrafe => 5
  | .untersagung => 10
  | .streichung => 15

/-- Rechnerisches Tilgungsende der noch nicht getilgten Verurteilungen (§ 65 Abs 2 und 5); der Beginn ist die Rechtskraft, bei
    einer Geldstrafe die vollständige Zahlung oder die Feststellung der Uneinbringlichkeit. `none`, wenn ein Beginn fehlt.
@key 20007942/p65/abs2
@key 20007942/p65/abs5
@nicht-modelliert 20007942/p65/abs1: Eintragung der Strafe in ein Register; keine Rechenregel. -/
def tilgungsEndeTAeKG (verurteilungen : List (Verurteilung Strafe)) : Option Datum :=
  tilgungsEnde Strafe.jahre verurteilungen

/-- Die Tilgung am Tag `tag` (`Kammern.Disziplinarfristen.tilgungsStand`): `nein`, solange eine Geldstrafe weder bezahlt noch
    uneinbringlich ist; `none` vor dem Geltungsbeginn (Übergang, siehe Kopf) oder bei unvollständiger Eingabe.
@key 20007942/p65/abs3
@nicht-modelliert 20007942/p65/abs4: Verbot, getilgte Strafen zu berücksichtigen; Verwertungsverbot ohne Rechenregel. -/
def getilgtAm (stichtag tag : Datum) (verurteilungen : List (Verurteilung Strafe)) : Option Wertung :=
  tilgungsStand Strafe.jahre (· == .geldstrafe) regel fassungAb stichtag tag verurteilungen

/-- Beispiel: Ein Verweis, rechtskräftig am 4. Mai 2020, ist am 5. Mai 2021 getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 5⟩ [[(.verweis, some ⟨2020, 5, 4⟩)]] = some .ja := by decide +kernel

/-- Beispiel: Am Tag des Fristendes selbst ist der Verweis noch nicht getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 4⟩ [[(.verweis, some ⟨2020, 5, 4⟩)]] = some .nein := by decide +kernel

/-- Beispiel: Fällt das Ende auf einen Samstag (1. Mai 2021), wird es nach § 33 AVG auf Montag, 3. Mai, verschoben. Am 3. Mai
    ist die Tilgung `offen`, am 4. Mai `ja`. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 3⟩ [[(.verweis, some ⟨2020, 5, 1⟩)]] = some .offen := by decide +kernel
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 4⟩ [[(.verweis, some ⟨2020, 5, 1⟩)]] = some .ja := by decide +kernel

/-- Beispiel (Abs 5): Ein Verweis und eine Streichung aus zwei Verurteilungen enden nicht vor 2036; die Streichung endet 2034,
    der Zuschlag für zwei Verurteilungen ergibt 2036. -/
example : tilgungsEndeTAeKG [[(.verweis, some ⟨2020, 5, 4⟩)], [(.streichung, some ⟨2019, 1, 1⟩)]] = some ⟨2036, 1, 1⟩ := by
  decide +kernel

/-- Beispiel: Fehlt der Zahlungstag einer Geldstrafe, gibt es kein Tilgungsende, und getilgt ist nichts. -/
example : tilgungsEndeTAeKG [[(.geldstrafe, none)], [(.verweis, some ⟨2020, 5, 4⟩)]] = none ∧
    getilgtAm ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ [[(.geldstrafe, none)], [(.verweis, some ⟨2020, 5, 4⟩)]] = some .nein := by
  decide +kernel

/-- Beispiel: Vor dem Geltungsbeginn der Fassung gibt es keine Antwort. -/
example : getilgtAm ⟨2012, 8, 14⟩ ⟨2021, 5, 5⟩ [[(.verweis, some ⟨2020, 5, 4⟩)]] = none := by decide +kernel

/-- Verweis und Untersagung haben verschiedene Tilgungsfristen (§ 65 Abs 2 Z 1 und Z 3). Konstantenvergleich, ausgewiesen. -/
theorem takg_tilgung_verweis_untersagung_verschieden :
    (Strafe.verweis).jahre ≠ (Strafe.untersagung).jahre := by decide +kernel

/-- Der Geltungsbeginn verlangt Kenntnis und Beendigung ab dem 15. August 2012; spätere Daten geben eine Antwort. -/
theorem takg_fassung_beide_daten :
    verfolgbarAm ⟨2026, 3, 3⟩ ⟨2026, 1, 5⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2026, 3, 3⟩) (some ⟨2026, 3, 3⟩) .nein .nein ⟨2026, 3, 3⟩ = some .ja ∧
    verfolgbarAm ⟨2026, 3, 3⟩ ⟨2011, 1, 5⟩ ⟨2021, 3, 3⟩ 0 0 none none .nein .nein ⟨2026, 3, 3⟩ = none ∧
    verfolgbarAm ⟨2026, 3, 3⟩ ⟨2026, 1, 5⟩ ⟨2011, 3, 3⟩ 0 0 none none .nein .nein ⟨2026, 3, 3⟩ = none := by decide +kernel

end AustrianLawLean.TAeKG.Disziplinar
