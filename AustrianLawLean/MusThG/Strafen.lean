import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Strafen und Entziehung nach dem Musiktherapiegesetz (§§ 17 und 35 Musiktherapiegesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Musiktherapiegesetz (MusThG), Gesetzesnummer `20005868`: § 17 (`NOR40261849`),
in Kraft seit 1. 1. 2025; § 35 (`NOR40261761`), in Kraft seit 1. 5. 2024 (die Strafrahmen gelten
inhaltlich seit 1. 7. 2009).

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 35 Abs 1:** „begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung
  bildet, eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 4 000 Euro zu bestrafen.“
* **§ 35 Abs 2:** „ist der Täter (die Täterin) mit einer Geldstrafe bis zu 25 000 Euro zu bestrafen.“
* **§ 35 Abs 3:** „mit einer Geldstrafe bis zu 2 500 Euro zu bestrafen.“
* **§ 35 Abs 4:** „Auch der Versuch ist strafbar.“
* **§ 35 Abs 5:** „Die Verjährungsfrist beträgt abweichend von § 31 Abs. 1 Verwaltungsstrafgesetz 1991 (VStG), BGBl. Nr. 52/1991,
  ein Jahr.“
* **§ 17 Abs 1:** „wenn eine Voraussetzung zur Berufsausübung gemäß §§ 12 oder 13 Abs. 2 weggefallen ist oder bereits ursprünglich
  nicht bestanden hat.“
* **§ 17 Abs 8 Z 1:** „binnen der seitens der Behörde gesetzten Frist nicht erfüllt hat“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 35: Die Strafrahmen (Abs 1 bis 3) und die Verjährungsfrist (Abs 5) lauten seit dem 1. 7. 2009 gleich. Seit dem 27. 2. 2016 nennt die
Liste des Abs 3 Z 1 auch § 14e. Die früheren Fassungen (1. 7. 2009 bis 26. 2. 2016 und 27. 2. 2016 bis 30. 4. 2024) sind am
30. Dezember 2026 gelesen. Für Taten vor dem 1. 7. 2009 geben die Funktionen offen.
§ 17: Die Entziehung nach Abs 1 bis 11 gilt seit dem 1. 1. 2025; davor erlosch die Berechtigung nach anderen Regeln, und
`AustrianLawLean.MusThG.Strafen.entziehungsschritt` gibt offen.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Titelsuche „Musiktherapiegesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz.

## Lesarten

* **Strafbare Handlungen vor Gericht:** Die Ausnahme in Abs 1 und Abs 3 ist eine Eingabe. Abs 2 baut auf der Tat des Abs 1 auf; ist
  sie gerichtlich strafbar, ist auch Abs 2 keine Verwaltungsübertretung.
* **„bereits zweimal“ bestraft (Abs 2 Z 2):** gezählt werden nur nicht getilgte Strafen (§ 55 VStG); die Zahl ist eine Eingabe.
* **Verjährung (Abs 5):** Die Frist läuft ab dem Abschluss der strafbaren Tätigkeit (§ 31 Abs 1 VStG). Seit 2013 beträgt auch die
  allgemeine Verfolgungsverjährung ein Jahr, sodass Abs 5 heute nichts Abweichendes ergibt. Ob ein Ende an einem freien Tag rückt, ist
  offen; berührt die Frist den Zeitraum vom 22. März bis 30. April 2020, ist ein späterer Tag nicht sicher verspätet.
* **§ 27a in der Liste des Abs 3 Z 1:** Die Liste nennt § 27, nicht § 27a. Ob „§ 27“ auch den 2025 eingefügten § 27a erfasst, lässt
  das Modell offen.
* **Entziehung (§ 17 Abs 4 bis 8):** Bei Beeinträchtigung der gesundheitlichen Eignung oder der Vertrauenswürdigkeit ist zuerst zu
  prüfen, ob Maßnahmen nach Abs 6 genügen. Fehlt eine andere Voraussetzung, ist zu entziehen (Abs 1).

## Befunde

* **Unbefugte Ausübung, die nicht gerichtlich strafbar ist, kostet seit dem 1. 7. 2009 bis 4 000 Euro, mit schwerer Gefahr oder nach
  zwei Vorstrafen bis 25 000 Euro (`hoechststrafe_qualifiziert_hoeher`).**
* **Ist die Vertrauenswürdigkeit beeinträchtigt und helfen Maßnahmen, wird nicht sofort entzogen (`massnahmen_vor_entziehung`).**

## Nicht modelliert

* § 37a (vor dem 1. 1. 2025 beim Bundesminister anhängige Verfahren nach §§ 16 und 17 werden dort beendet): Zuständigkeit, ohne
  Wirkung auf die Funktionen.
* @nicht-modelliert 20005868/p17/abs2: Maßstab für die gesundheitliche Eignung; Eingabe.
* @nicht-modelliert 20005868/p17/abs3: Maßstab für die Vertrauenswürdigkeit; Eingabe.
* @nicht-modelliert 20005868/p17/abs5: Anhörung einer Berufsvertretung und Schlichtungsstellen.
* @nicht-modelliert 20005868/p17/abs6: Aufzählung der Maßnahmen („insbesondere“).
* @nicht-modelliert 20005868/p17/abs7: Anordnung, Auswahl und Ausmaß der Maßnahmen (Ermessen).
* @nicht-modelliert 20005868/p17/abs9: Benachrichtigung der Bundesministerin; Vermerke in der Liste.
* @nicht-modelliert 20005868/p17/abs10: Unterrichtung der Mitgliedstaaten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 17 Abs 1, 4 und 8 und 35 Musiktherapiegesetz | `hoechststrafe_qualifiziert_hoeher`, `massnahmen_vor_entziehung`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MusThG.Strafen

/-- Inkrafttreten des Gesetzes und der Strafrahmen des § 35. -/
def inkraftStrafen : Datum := ⟨2009, 7, 1⟩

/-- Beginn der heutigen Fassung des § 17 und des § 27a. -/
def inkraftEntziehung : Datum := ⟨2025, 1, 1⟩

/-- Seit diesem Tag nennt § 35 Abs 3 Z 1 auch § 14e. -/
def inkraftP14e : Datum := ⟨2016, 2, 27⟩

/-- Die Taten des § 35. -/
inductive Tat where
  /-- Abs 1 Z 1: berufsmäßige Ausübung ohne Berechtigung. -/
  | unbefugteAusuebung
  /-- Abs 1 Z 2: Heranziehung einer nicht berechtigten Person. -/
  | unbefugteHeranziehung
  /-- Abs 3: Zuwiderhandeln gegen eine der in Z 1 genannten Anordnungen oder gegen eine Verordnung (Z 2). -/
  | pflichtverletzung
  deriving DecidableEq

/-- Die Stellen, die § 35 Abs 3 Z 1 nennt, und daneben § 27a. -/
inductive Stelle where
  | p14e | p15abs2 | p15abs3 | p20abs2 | p22abs4 | p24abs1 | p26abs1 | p26abs2 | p26abs4 | p27 | p27a | p28 | p29 | p30 | p31
  | p32abs1 | p33 | p34 | p36abs4 | p36abs5 | p37abs4 | p37abs5
  /-- Eine andere Bestimmung des Gesetzes. -/
  | andere
  deriving DecidableEq

/-- @key 20005868/p35/abs3/z1

§ 35 Abs 3 Z 1: ob die Stelle am `tag` in der Liste steht. § 14e erst seit dem 27. 2. 2016; § 27a (seit 1. 1. 2025) offen (siehe
Lesarten). Vor dem 1. 7. 2009 offen. -/
def genanntInAbs3W (stelle : Stelle) (tag : Datum) : Wertung :=
  if !Datum.le inkraftStrafen tag then offen
  else match stelle with
    | .p27a => if Datum.le inkraftEntziehung tag then offen else nein
    | .p14e => ofBool (Datum.le inkraftP14e tag)
    | .andere => nein
    | _ => ja

/-- Die Umstände einer Tat nach Abs 1. -/
structure Umstaende where
  /-- Die Tat ist in die Zuständigkeit der Gerichte fallend strafbar. -/
  gerichtlichStrafbar : Wertung
  /-- Abs 2 Z 1: eine schwerwiegende Gefahr für Leib, Leben oder Gesundheit ist aus der Tat entstanden. -/
  schwereGefahr : Wertung
  /-- Abs 2 Z 2: Zahl der früheren nicht getilgten Bestrafungen wegen unbefugter Ausübung oder Heranziehung. -/
  vorstrafen : Nat

/-- Das Ergebnis der Strafrahmenbestimmung. -/
inductive Rahmen where
  /-- Geldstrafe bis zu `cent`. -/
  | bis (cent : Nat)
  /-- Höchstens 25 000 Euro oder höchstens 4 000 Euro: die Gefahr ist offen. -/
  | bisOffen
  /-- Keine Verwaltungsübertretung nach § 35: gerichtlich strafbar. -/
  | keine
  /-- Offen: gerichtliche Strafbarkeit offen oder Tat vor dem 1. 7. 2009. -/
  | offen
  deriving DecidableEq

/-- @key 20005868/p35/abs1
@key 20005868/p35/abs2
@key 20005868/p35/abs3
@key 20005868/p35/abs4

§ 35: Strafrahmen der Tat am `tag`; der Versuch hat denselben Rahmen (Abs 4). Bei Abs 3 entscheidet vorher `genanntInAbs3W`, ob die
Anordnung dazugehört. -/
def strafrahmen (t : Tat) (u : Umstaende) (tag : Datum) : Rahmen :=
  if !Datum.le inkraftStrafen tag then .offen
  else match u.gerichtlichStrafbar with
    | .ja => .keine
    | .offen => .offen
    | .nein =>
      match t with
      | .pflichtverletzung => .bis 250000
      | .unbefugteAusuebung | .unbefugteHeranziehung =>
        if 2 ≤ u.vorstrafen then .bis 2500000
        else match u.schwereGefahr with
          | .ja => .bis 2500000
          | .nein => .bis 400000
          | .offen => .bisOffen

/-- Muster: unbefugt ausgeübt, nichts Weiteres. -/
def musterUmstaende : Umstaende := ⟨nein, nein, 0⟩

example : strafrahmen .unbefugteAusuebung musterUmstaende ⟨2026, 1, 1⟩ = .bis 400000 ∧
    strafrahmen .unbefugteHeranziehung musterUmstaende ⟨2026, 1, 1⟩ = .bis 400000 ∧
    strafrahmen .unbefugteAusuebung ⟨nein, nein, 1⟩ ⟨2026, 1, 1⟩ = .bis 400000 ∧
    strafrahmen .unbefugteAusuebung ⟨nein, nein, 2⟩ ⟨2026, 1, 1⟩ = .bis 2500000 ∧
    strafrahmen .unbefugteAusuebung ⟨nein, ja, 0⟩ ⟨2026, 1, 1⟩ = .bis 2500000 ∧
    strafrahmen .unbefugteAusuebung ⟨nein, .offen, 0⟩ ⟨2026, 1, 1⟩ = .bisOffen ∧
    strafrahmen .pflichtverletzung ⟨nein, ja, 5⟩ ⟨2026, 1, 1⟩ = .bis 250000 ∧
    strafrahmen .pflichtverletzung ⟨ja, nein, 0⟩ ⟨2026, 1, 1⟩ = .keine ∧
    strafrahmen .unbefugteAusuebung ⟨.offen, nein, 0⟩ ⟨2026, 1, 1⟩ = .offen ∧
    strafrahmen .unbefugteAusuebung musterUmstaende ⟨2009, 6, 30⟩ = .offen ∧
    strafrahmen .unbefugteAusuebung musterUmstaende ⟨2009, 7, 1⟩ = .bis 400000 := by decide

example : genanntInAbs3W .p28 ⟨2026, 1, 1⟩ = ja ∧ genanntInAbs3W .p34 ⟨2010, 1, 1⟩ = ja ∧
    genanntInAbs3W .p27a ⟨2026, 1, 1⟩ = .offen ∧ genanntInAbs3W .p27a ⟨2024, 12, 31⟩ = nein ∧
    genanntInAbs3W .p14e ⟨2016, 2, 26⟩ = nein ∧ genanntInAbs3W .p14e ⟨2016, 2, 27⟩ = ja ∧
    genanntInAbs3W .andere ⟨2026, 1, 1⟩ = nein ∧ genanntInAbs3W .p28 ⟨2009, 6, 30⟩ = .offen := by decide

/-- Ab zwei Vorstrafen oder bei schwerer Gefahr ist der Rahmen der unbefugten Ausübung höher als ohne beides, für jeden Tag seit dem
1. 7. 2009. -/
theorem hoechststrafe_qualifiziert_hoeher (u : Umstaende) (tag : Datum) (ht : Datum.le inkraftStrafen tag = true)
    (hg : u.gerichtlichStrafbar = nein) (hq : 2 ≤ u.vorstrafen ∨ u.schwereGefahr = ja) :
    strafrahmen .unbefugteAusuebung u tag = .bis 2500000 ∧
      strafrahmen .unbefugteAusuebung ⟨nein, nein, 0⟩ tag = .bis 400000 := by
  refine ⟨?_, by simp [strafrahmen, ht]⟩
  rcases hq with h | h
  · simp [strafrahmen, ht, hg, h]
  · by_cases h2 : 2 ≤ u.vorstrafen <;> simp [strafrahmen, ht, hg, h, h2]

example : strafrahmen .unbefugteAusuebung ⟨nein, ja, 0⟩ ⟨2026, 12, 29⟩ = .bis 2500000 ∧
    strafrahmen .unbefugteAusuebung ⟨nein, nein, 0⟩ ⟨2026, 12, 29⟩ = .bis 400000 :=
  hoechststrafe_qualifiziert_hoeher _ _ (by decide) rfl (.inr rfl)

/-! ## Verfolgungsverjährung (§ 35 Abs 5) -/

/-- @key 20005868/p35/abs5

§ 35 Abs 5 mit § 31 Abs 1 VStG: ob eine Verfolgungshandlung am `handlung` noch binnen der Jahresfrist ab Abschluss der Tat
(`abschluss`; tritt ein Erfolg erst später ein, ist es dessen Tag) gesetzt ist. Vor dem 1. 7. 2009 offen. -/
def verfolgungRechtzeitigW (abschluss handlung : Datum) : Wertung :=
  if Datum.le inkraftStrafen abschluss then GrundverkehrFrist.behoerdenfrist abschluss (abschluss.plusJahre 1) handlung
  else .offen

example : verfolgungRechtzeitigW ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = ja ∧ verfolgungRechtzeitigW ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = nein ∧
    verfolgungRechtzeitigW ⟨2025, 3, 14⟩ ⟨2026, 3, 16⟩ = .offen ∧ verfolgungRechtzeitigW ⟨2025, 3, 14⟩ ⟨2026, 3, 17⟩ = nein ∧
    verfolgungRechtzeitigW ⟨2009, 6, 30⟩ ⟨2009, 8, 1⟩ = .offen ∧
    verfolgungRechtzeitigW ⟨2019, 4, 1⟩ ⟨2020, 4, 15⟩ = .offen := by decide +kernel

/-! ## Entziehung der Berufsberechtigung (§ 17 Abs 1, 4 und 8) -/

/-- Welche Voraussetzung betroffen ist. -/
inductive Mangel where
  /-- Gesundheitliche Eignung oder Vertrauenswürdigkeit ist beeinträchtigt (Abs 4). -/
  | eignungOderVertrauen
  /-- Eine andere Voraussetzung der §§ 12 oder 13 Abs 2 fehlt. -/
  | andere

/-- Wie weit eine angeordnete oder geforderte Maßnahme gediehen ist. -/
inductive Massnahmenstand where
  /-- Noch keine Frist abgelaufen. -/
  | laufend
  /-- Binnen der gesetzten Frist nicht erfüllt (Abs 8 Z 1). -/
  | nichtErfuellt
  /-- Erfüllt, ohne die Eignung oder Vertrauenswürdigkeit wiederherzustellen (Abs 8 Z 2). -/
  | erfolglos
  /-- Eignung oder Vertrauenswürdigkeit nachweislich wiederhergestellt. -/
  | wiederhergestellt

/-- Was die Landeshauptfrau bzw. der Landeshauptmann zu tun hat. -/
inductive Schritt where
  /-- Berechtigung bescheidmäßig entziehen. -/
  | entziehen
  /-- Maßnahmen nach Abs 6 anordnen bzw. deren Erfüllung abwarten. -/
  | massnahmen
  /-- Verfahren einstellen. -/
  | einstellen
  /-- Offen. -/
  | offen
  deriving DecidableEq

/-- @key 20005868/p17/abs1
@key 20005868/p17/abs4
@key 20005868/p17/abs8

§ 17 Abs 1, 4 und 8: der Schritt am `tag`; `geeignet`: Maßnahmen nach Abs 6 sind geeignet, die Voraussetzung zu erhalten oder
wiederherzustellen. Vor dem 1. 1. 2025 offen. -/
def entziehungsschritt (m : Mangel) (geeignet : Wertung) (stand : Massnahmenstand) (tag : Datum) : Schritt :=
  if !Datum.le inkraftEntziehung tag then .offen
  else match m with
    | .andere => .entziehen
    | .eignungOderVertrauen =>
      match stand with
      | .nichtErfuellt | .erfolglos => .entziehen
      | .wiederhergestellt => .einstellen
      | .laufend =>
        match geeignet with
        | .ja => .massnahmen
        | .nein => .entziehen
        | .offen => .offen

example : entziehungsschritt .andere ja .laufend ⟨2026, 1, 1⟩ = .entziehen ∧
    entziehungsschritt .eignungOderVertrauen ja .laufend ⟨2026, 1, 1⟩ = .massnahmen ∧
    entziehungsschritt .eignungOderVertrauen nein .laufend ⟨2026, 1, 1⟩ = .entziehen ∧
    entziehungsschritt .eignungOderVertrauen .offen .laufend ⟨2026, 1, 1⟩ = .offen ∧
    entziehungsschritt .eignungOderVertrauen ja .nichtErfuellt ⟨2026, 1, 1⟩ = .entziehen ∧
    entziehungsschritt .eignungOderVertrauen ja .erfolglos ⟨2026, 1, 1⟩ = .entziehen ∧
    entziehungsschritt .eignungOderVertrauen ja .wiederhergestellt ⟨2026, 1, 1⟩ = .einstellen ∧
    entziehungsschritt .andere ja .laufend ⟨2024, 12, 31⟩ = .offen := by decide

/-- Ist nur Eignung oder Vertrauenswürdigkeit betroffen, helfen Maßnahmen und läuft ihre Frist noch, wird nicht entzogen
(§ 17 Abs 4). -/
theorem massnahmen_vor_entziehung (tag : Datum) :
    entziehungsschritt .eignungOderVertrauen ja .laufend tag ≠ .entziehen := by
  unfold entziehungsschritt
  cases Datum.le inkraftEntziehung tag <;> simp

example : entziehungsschritt .eignungOderVertrauen ja .laufend ⟨2026, 12, 29⟩ ≠ .entziehen := massnahmen_vor_entziehung _

end AustrianLawLean.MusThG.Strafen
