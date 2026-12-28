import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TKBG.Gruppen

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Öffnungszeiten (§ 11)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), CC BY 4.0.

**Fassung:** § 11 (`LTI40049361`, ab 1. September 2023; davor `LTI40047728`, 1. September 2022 bis 31. August 2023, mit Stufen in ganzen
Stunden ‚von 31 bis 35‘ und ‚von 36 bis 45‘, und `LTI40038798`, 2016 bis 2022, mit Randzeit je Tag). Die Funktionen mit
`stichtag` geben vor dem 1. September 2023 `none`. Die Fassungslisten des RIS
(gespeichert am 28. Dezember 2026) nennen zu § 11 keine spätere Fassung.

§ 11 Abs 2: „Die Wochenöffnungszeit hat, soweit kein höherer zeitlicher Betreuungsbedarf in der jeweiligen Gemeinde
besteht, in Kinderkrippen- und in Kindergartengruppen mindestens 20 Stunden, in Hortgruppen mindestens 15 Stunden zu
betragen. Bei einer Tagesöffnungszeit nach 13.00 Uhr ist ein Mittagessen anzubieten.“

§ 11 Abs 3: „Der Erhalter kann folgende Zeiträume innerhalb der Tagesöffnungszeit als Randzeit festlegen, wenn in diesen
Zeiträumen regelmäßig nicht mehr als sechs Kinder, in Kinderkrippengruppen jedoch nicht mehr als drei Kinder, anwesend
sind:“ „a) bei einer Wochenöffnungszeit bis einschließlich 30 Stunden fünf Stunden pro Woche,“ „b) bei einer
Wochenöffnungszeit von über 30 Stunden zehn Stunden pro Woche,“ „c) bei einer Wochenöffnungszeit von über 35 Stunden
15 Stunden pro Woche und“ „d) bei einer Wochenöffnungszeit von über 45 Stunden 20 Stunden pro Woche.“ „Die restliche
Tagesöffnungszeit gilt als Kernzeit. Die tägliche Randzeit darf vier Stunden nicht überschreiten.“

§ 11 Abs 4: „Der Erhalter hat die Kinderbetreuungseinrichtung an Sonntagen und gesetzlichen Feiertagen geschlossen zu
halten.“

Alle Zeiten stehen in Minuten.

## Geltungsbeginn

§ 11 wird in der Fassung ab 1. September 2023 gerechnet; für frühere Tage gibt `randzeitAm` `none`. Gelesen sind § 49 (Übergang) und § 51 (In- und Außerkrafttreten) des Gesetzes und die Inkrafttretensdaten der einzelnen
Fassungen im RIS; die Übergangs- und Inkrafttretensbestimmungen der Novellen selbst sind nicht gelesen.

## Rechtsprechung

Entscheidungen zu § 11 wurden nicht gefunden. Stand der Suche (28. Dezember 2026): LVwG mit ‚Kinderbildungs- und
Kinderbetreuungsgesetz‘ (20 Treffer, davon 16 aus Tirol, nach Titel und Stichwort gesichtet, sechs Volltexte gelesen) und mit
‚Stützstunden‘ (ein Treffer, zu einer Strafsache); VwGH mit dem Gesetzestitel (drei Treffer, keiner zum TKBG in diesen
Bestimmungen) und mit ‚Stützstunden‘ (keiner); VfGH mit dem Gesetzestitel (keiner). Nach der Norm wurde nur zu § 18 und nur mit dem
Langtitel und mit ‚TKBG‘ gefragt (keine Treffer), mit der Kurzbezeichnung der
Rechtsdatenbank (‚KinderbetreuungsG Tir‘, LVwG, 28. Dezember 2026) kamen 10 Treffer, nach den Normangaben keiner zu den hier behandelten
Paragraphen (Volltexte nicht gelesen).

## Befunde

* **Mehr Öffnung, weniger garantierte Kernzeit.** Bei genau 30 Wochenstunden bleiben nach höchstens zulässiger Randzeit
  25 Stunden Kernzeit, eine Minute darüber nur noch 20 Stunden und eine Minute. Die Stufen von Abs 3 machen die mindestens
  verbleibende Kernzeit nicht monoton (`kernzeit_stufe_30`, `kernzeit_stufe_35`, `kernzeit_stufe_45`).

## Nicht modelliert

* § 11 Abs 1: Die Bedachtnahme auf Kinder, Eltern und Dienstzeit; die Pflicht, die Tagesöffnungszeiten eines Kindergartens
  so festzulegen, dass die Besuchspflicht nach § 26 Abs 2 erfüllbar ist (Zeiten nicht bezogen).
* Ob eine „Tagesöffnungszeit nach 13.00 Uhr“ anders als über das Ende der täglichen Öffnung zu lesen ist.
* Welche Wochenöffnungszeit ein höherer Bedarf verlangt: Der Text nennt keine Zahl.
* Die Besetzung in den Randzeiten (§ 29 Abs 8): in `TKBG.Personal`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 TKBG (Tirol): Wochenöffnungszeit, Mittagessen, Randzeit, Sonn- und Feiertage | `wocheAusreichend`, `randzeitHoechstens`, `kernzeit_stufe_30`

namespace AustrianLawLean.TKBG.Oeffnungszeiten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 11 in der gelesenen Fassung gilt ab diesem Tag. -/
def beginn11 : Datum := ⟨2023, 9, 1⟩

/-- Die Gruppenarten, die § 11 nennt. -/
inductive Art where
  | krippe
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 1: die Mindest-Wochenöffnungszeit in Minuten. -/
def wochenMinimum : Art → Nat
  | .krippe => 20 * 60
  | .kindergarten => 20 * 60
  | .hort => 15 * 60

/-- § 11 Abs 2 Satz 1: Reicht die Wochenöffnungszeit? Unter dem Minimum nie. Besteht in der Gemeinde ein höherer Bedarf,
verlangt der Text mehr, ohne eine Zahl zu nennen; dann ist eine Zeit ab dem Minimum `offen`. -/
def wocheAusreichend (a : Art) (minuten : Nat) (hoehererBedarf : Bool) : Wertung :=
  if minuten < wochenMinimum a then .nein
  else if hoehererBedarf then .offen
  else .ja

/-- § 11 Abs 2 Satz 2: Mittagessen anzubieten, wenn die tägliche Öffnung nach 13.00 Uhr reicht. `endeMinute`: Ende der
Tagesöffnungszeit in Minuten seit Mitternacht. `false` heißt nur, dass aus diesem Satz keine Pflicht folgt. -/
def mittagessenPflicht (endeMinute : Nat) : Bool := decide (13 * 60 < endeMinute)

/-- § 11 Abs 3 lit a bis d: höchstens zulässige Randzeit je Woche in Minuten, nach der Wochenöffnungszeit `w`. Die höhere
Stufe geht vor. -/
def randzeitHoechstens (w : Nat) : Nat :=
  if 45 * 60 < w then 20 * 60
  else if 35 * 60 < w then 15 * 60
  else if 30 * 60 < w then 10 * 60
  else 5 * 60

/-- § 11 Abs 3 Einleitung: Wie viele Kinder dürfen in der Randzeit regelmäßig höchstens anwesend sein? -/
def randzeitKinderGrenze : Art → Nat
  | .krippe => 3
  | .kindergarten => 6
  | .hort => 6

/-- § 11 Abs 3 als Prüfung: Wochenöffnung `w`, Randzeit je Woche `rand`, längste tägliche Randzeit `taeglich` (alles in
Minuten), regelmäßig anwesende Kinder `kinder`. Die Randzeit liegt innerhalb der Öffnungszeit und ist höchstens vier
Stunden je Tag; ein Tag kann nicht mehr Randzeit haben als die ganze Woche. -/
def randzeitZulaessig (a : Art) (w rand taeglich kinder : Nat) : Bool :=
  decide (rand ≤ w ∧ rand ≤ randzeitHoechstens w ∧ taeglich ≤ 4 * 60 ∧ taeglich ≤ rand ∧ kinder ≤ randzeitKinderGrenze a)

/-- § 11 Abs 3: die Kernzeit ist die Öffnungszeit ohne die Randzeit. -/
def kernzeit (w rand : Nat) : Nat := w - rand

/-- § 11 Abs 4: Muss die Einrichtung am Tag `d` geschlossen sein? Die gesetzlichen Feiertage sind die des § 7 ARG. -/
def geschlossenZuHalten (d : Datum) : Bool := d.wochentag == 6 || ARG.Feiertage.istFeiertag d

/-- § 11 Abs 3 am Stichtag: die Randzeit-Prüfung. `none` vor `beginn11`. -/
def randzeitAm (stichtag : Datum) (a : Art) (w rand taeglich kinder : Nat) : Option Bool :=
  if Datum.lt stichtag beginn11 then none else some (randzeitZulaessig a w rand taeglich kinder)

/-! ## Sätze -/

/-- Vor dem 1. September 2023 sagt das Modell zur Randzeit nichts, ab diesem Tag gilt die Prüfung. -/
theorem randzeit_stichtag :
    randzeitAm ⟨2023, 8, 31⟩ .hort 1500 300 60 6 = none ∧ randzeitAm ⟨2023, 9, 1⟩ .hort 1500 300 60 6 = some true := by
  decide

/-- Grenzen der Mindestöffnung: 20 Stunden für Krippe und Kindergarten, 15 für den Hort. -/
theorem tkbg_wochen_grenzen :
    wocheAusreichend .kindergarten 1199 false = .nein ∧ wocheAusreichend .kindergarten 1200 false = .ja ∧
      wocheAusreichend .krippe 1200 false = .ja ∧ wocheAusreichend .hort 899 false = .nein ∧
      wocheAusreichend .hort 900 false = .ja ∧ wocheAusreichend .kindergarten 1200 true = .offen := by
  decide

/-- 13.00 Uhr selbst verlangt noch kein Mittagessen, eine Minute später schon. -/
theorem mittagessen_grenze : mittagessenPflicht 780 = false ∧ mittagessenPflicht 781 = true := by decide

/-- Die Stufen der Randzeit, jeweils auf beiden Seiten der Grenze. -/
theorem tkbg_randzeit_stufen :
    randzeitHoechstens (30 * 60) = 300 ∧ randzeitHoechstens (30 * 60 + 1) = 600 ∧
      randzeitHoechstens (35 * 60) = 600 ∧ randzeitHoechstens (35 * 60 + 1) = 900 ∧
      randzeitHoechstens (45 * 60) = 900 ∧ randzeitHoechstens (45 * 60 + 1) = 1200 := by
  decide

/-- Für jede Wochenöffnungszeit wächst die zulässige Randzeit nicht rückwärts. -/
theorem randzeit_monoton (a b : Nat) (h : a ≤ b) : randzeitHoechstens a ≤ randzeitHoechstens b := by
  unfold randzeitHoechstens
  repeat' split
  all_goals omega

example : randzeitHoechstens 1800 ≤ randzeitHoechstens 2400 := randzeit_monoton 1800 2400 (by omega)

/-- Jede Wochenöffnung ab dem Kindergartenminimum hat nach höchster Randzeit mindestens 15 Stunden Kernzeit. -/
theorem kernzeit_mindestens (w : Nat) (h : 20 * 60 ≤ w) : 15 * 60 ≤ kernzeit w (randzeitHoechstens w) := by
  unfold kernzeit randzeitHoechstens
  repeat' split
  all_goals omega

example : 15 * 60 ≤ kernzeit (30 * 60) (randzeitHoechstens (30 * 60)) := kernzeit_mindestens _ (by omega)

/-- Stufe bei 30 Stunden: eine Minute mehr Öffnung, knapp fünf Stunden weniger garantierte Kernzeit. -/
theorem kernzeit_stufe_30 :
    kernzeit (30 * 60) (randzeitHoechstens (30 * 60)) = 25 * 60 ∧
      kernzeit (30 * 60 + 1) (randzeitHoechstens (30 * 60 + 1)) = 20 * 60 + 1 := by
  decide

/-- Stufe bei 35 Stunden. -/
theorem kernzeit_stufe_35 :
    kernzeit (35 * 60) (randzeitHoechstens (35 * 60)) = 25 * 60 ∧
      kernzeit (35 * 60 + 1) (randzeitHoechstens (35 * 60 + 1)) = 20 * 60 + 1 := by
  decide

/-- Stufe bei 45 Stunden. -/
theorem kernzeit_stufe_45 :
    kernzeit (45 * 60) (randzeitHoechstens (45 * 60)) = 30 * 60 ∧
      kernzeit (45 * 60 + 1) (randzeitHoechstens (45 * 60 + 1)) = 25 * 60 + 1 := by
  decide

/-- Beispiel: 25 Stunden Öffnung, fünf Stunden Randzeit zu je einer Stunde, sechs Kinder im Kindergarten. -/
example : randzeitZulaessig .kindergarten 1500 300 60 6 = true := by decide

/-- Sieben Kinder, vier Kinder in der Krippe, mehr als vier Stunden an einem Tag, an einem Tag mehr als in der Woche oder mehr Randzeit als die Stufe
schließen die Randzeit aus. -/
theorem randzeit_verstoesse :
    randzeitZulaessig .kindergarten 1500 300 60 7 = false ∧ randzeitZulaessig .krippe 1500 300 60 4 = false ∧
      randzeitZulaessig .krippe 1500 300 60 3 = true ∧ randzeitZulaessig .hort 1500 300 241 6 = false ∧
      randzeitZulaessig .hort 1500 300 240 6 = true ∧ randzeitZulaessig .hort 1500 301 60 6 = false ∧
      randzeitZulaessig .hort 1500 60 61 6 = false ∧ randzeitZulaessig .hort 1500 60 60 6 = true := by
  decide

/-- Sonntag (27. Dezember 2026) und Feiertag (26. Dezember 2026, ein Samstag) schließen, ein Montag nicht. -/
theorem sonn_und_feiertage :
    geschlossenZuHalten ⟨2026, 12, 27⟩ = true ∧ geschlossenZuHalten ⟨2026, 12, 26⟩ = true ∧
      geschlossenZuHalten ⟨2026, 12, 28⟩ = false := by
  decide

end AustrianLawLean.TKBG.Oeffnungszeiten
