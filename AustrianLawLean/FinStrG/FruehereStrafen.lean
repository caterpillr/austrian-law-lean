import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Strafrahmen

/-!
# Frühere Strafdrohungen (§§ 33, 35, 37, 38, 39, 48b FinStrG vor der heutigen Fassung)

Fassungen: RIS, abgerufen am 23. Dezember 2026, CC BY 4.0. § 33 `NOR40205277`, § 35 `NOR40178604`, § 37 `NOR40123222`, § 38 `NOR40178605` (2016 bis 22. Juli 2019), `NOR40143681`, `NOR40123223`, § 39 `NOR40173952`, § 48b `NOR40051392`, `NOR40093324`, `NOR40143684`.

Welches Recht für eine Tat gilt, entscheidet `Geltung.anzuwendendesRecht` (§ 4 Abs 2). Dieses Modul liefert die Zahlen für den Vergleich.

* **§ 38 Abs 1** (bis 22. Juli 2019): „Mit Geldstrafe bis zum Dreifachen des Betrages, nach dem sich sonst die Strafdrohung richtet, ist zu bestrafen, wer, ohne den Tatbestand des § 38a oder des § 39 zu erfüllen, die Abgabenhinterziehung, den Schmuggel, die Hinterziehung von Eingangs- oder Ausgangsabgaben oder die Abgabenhehlerei nach § 37 Abs. 1 gewerbsmäßig begeht. Daneben ist nach Maßgabe des § 15 auf Freiheitsstrafe bis zu drei Jahren, bei einem strafbestimmenden Wertbetrag von mehr als 500 000 Euro auf Freiheitsstrafe bis zu fünf Jahren zu erkennen.“
* **§ 38 Abs 2** (seit 2016): Gewerbsmäßig handelt, wer die Tat „mit der Absicht ausführt, sich durch ihre wiederkehrende Begehung einen nicht bloß geringfügigen fortlaufenden abgabenrechtlichen Vorteil zu verschaffen, und 1. unter Einsatz besonderer Fähigkeiten oder Mittel handelt, die eine wiederkehrende Begehung nahelegen, oder 2. zwei weitere solche Taten schon im Einzelnen geplant hat oder 3. bereits zwei solche Taten begangen hat oder einmal wegen einer solchen Tat bestraft worden ist“; der Vorteil muss „monatlich den Betrag von 400 Euro“ übersteigen.
* **§ 39 Abs 3** (2011 bis 22. Juli 2019): bis zu drei Jahre und eine Million Euro; über 250 000 Euro „Freiheitsstrafe von sechs Monaten bis zu fünf Jahren“; über 500 000 Euro „Freiheitsstrafe von einem bis zu zehn Jahren“, für Verbände „bis zum Vierfachen des strafbestimmenden Wertbetrages“.

## Rechtsprechung

Abfragen wie in `Qualifikation` und `Hinterziehung`.

* **OGH RS0132910:** »Bei einem strafbestimmenden Wertbetrag von bis zu 500.000 Euro« ist § 38 Abs 1 alter Fassung günstiger als § 33 Abs 5 neuer Fassung. Die Geldstrafdrohungen sind dabei »bedeutungslos«, weil die Freiheitsstrafe das schwerere Übel ist.
* **OGH RS0131593:** Seit 2016 muss der Täter sich selbst einen abgabenrechtlichen Vorteil verschaffen wollen; der Vorteil für das Unternehmen, an dem er beteiligt ist, genügt nicht.

## Befunde

* **Bei der gewerbsmäßigen Hinterziehung (§ 33) half das Ende der Gewerbsmäßigkeit nur bei großen Beträgen** (`gewerbsmaessig_guenstiger`): Bis 500 000 Euro drohten früher drei, seit 2019 vier Jahre; darüber früher fünf.
* **Beim gewerbsmäßigen Schmuggel und bei der gewerbsmäßigen Abgabenhehlerei half es auch bei kleinen** (`gewerbsmaessiger_schmuggel_guenstiger`): Bis 100 000 Euro drohen statt drei nur mehr zwei Jahre. Zwischen 100 000 und 500 000 Euro ist es wie bei der Hinterziehung. Eine Entscheidung dazu ist nicht gefunden; der Vergleich folgt dem Maßstab von OGH RS0132910.
* **Beim Abgabenbetrug wurde 2019 der untere Bereich strenger und der mittlere verlor die Mindeststrafe** (`betrug_2019_gemischt`).

## Nicht modelliert

* Fassungen vor 2011 (außer § 48b); § 4 Abs 2 selbst (`Geltung`); § 38a, dessen Strafen seit 2011 gleich sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 35, 37, 38, 39, 48b FinStrG in früheren Fassungen (Freiheitsstrafen, Gewerbsmäßigkeit, Abgabenbetrug, Bargeld), OGH RS0132910, RS0131593 | `fruehere_strafen_grenztage`, `gewerbsmaessig_guenstiger`, `gewerbsmaessiger_schmuggel_guenstiger`, `betrugsrahmen_stufen`, `heute_wie_strafrahmen`

namespace AustrianLawLean.FinStrG.FruehereStrafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Freiheitsstrafe bei Hinterziehung, Schmuggel und Hehlerei (§§ 33, 35, 37) -/

/-- § 33 Abs 5: Höchste Freiheitsstrafe vor Gericht in Monaten. Bis 22. Juli 2019 zwei, seither vier Jahre. Vor 2011 nicht hinterlegt. -/
def hinterziehungMonate (recht : Datum) : Option Nat := if !seit .novelle2011 recht then none else some (if seit .umsatzsteuerbetrug2019 recht then 48 else 24)

/-- §§ 35 Abs 4, 37 Abs 2: ebenso für Schmuggel, Hinterziehung von Eingangsabgaben und Abgabenhehlerei; vier Jahre erst seit 23. Juli 2019 und nur über 100 000 Euro. -/
def schmuggelMonate (recht : Datum) (wertCent : Nat) : Option Nat :=
  if !seit .novelle2011 recht then none else some (if seit .umsatzsteuerbetrug2019 recht && decide (10000000 < wertCent) then 48 else 24)

/-! ## Gewerbsmäßigkeit (§ 38 alter Fassung) -/

/-- § 38 Abs 1, in Kraft bis 22. Juli 2019: Höchststrafen bei gewerbsmäßiger Begehung. -/
structure Gewerbsmaessig where
  geldstrafeCent : Nat
  freiheitsstrafeMonate : Nat
  deriving DecidableEq, Repr

/-- § 38 Abs 1: Dreifache Geldstrafe, bis drei Jahre, über 500 000 Euro bis fünf Jahre. `none`: aufgehoben, oder die Fassung vor 2011 (mit der weiteren Stufe über drei Millionen Euro) ist nicht hinterlegt. -/
def gewerbsmaessig (recht : Datum) (wertCent : Nat) : Option Gewerbsmaessig :=
  if !seit .novelle2011 recht || seit .umsatzsteuerbetrug2019 recht then none else some ⟨3 * wertCent, if 50000000 < wertCent then 60 else 36⟩

/-- § 38 Abs 2 in der Fassung vom 1. Jänner 2016 bis 22. Juli 2019: War die Tat gewerbsmäßig? `vorteilMonatCent`: angestrebter Vorteil im Monatsdurchschnitt eines Jahres. Dazu eine der drei Ziffern: besondere Fähigkeiten oder Mittel, zwei weitere Taten schon geplant,
    zwei begangen oder einmal bestraft. -/
def istGewerbsmaessig (absicht : Wertung) (vorteilMonatCent : Nat) (besondereMittel zweiGeplant zweiBegangenOderBestraft : Wertung) : Wertung :=
  Wertung.und (Wertung.und absicht (Wertung.ofBool (decide (40000 < vorteilMonatCent)))) (Wertung.oder besondereMittel (Wertung.oder zweiGeplant zweiBegangenOderBestraft))

/-- Grenze auf den Cent und jede Ziffer einmal. -/
theorem gewerbsmaessig_faelle :
    istGewerbsmaessig .ja 40001 .ja .nein .nein = .ja ∧ istGewerbsmaessig .ja 40001 .nein .ja .nein = .ja ∧ istGewerbsmaessig .ja 40001 .nein .nein .ja = .ja ∧ istGewerbsmaessig .ja 40001 .nein .nein .nein = .nein ∧
    istGewerbsmaessig .ja 40000 .ja .ja .ja = .nein ∧ istGewerbsmaessig .nein 40001 .ja .ja .ja = .nein ∧ istGewerbsmaessig .offen 40001 .ja .nein .nein = .offen := by
  decide

/-- Zahlen und Grenztage zu §§ 33, 35, 37 und 38. -/
theorem fruehere_strafen_grenztage :
    hinterziehungMonate ⟨2010, 12, 31⟩ = none ∧ hinterziehungMonate ⟨2011, 1, 1⟩ = some 24 ∧ hinterziehungMonate ⟨2019, 7, 22⟩ = some 24 ∧ hinterziehungMonate ⟨2019, 7, 23⟩ = some 48 ∧
    schmuggelMonate ⟨2010, 12, 31⟩ 1 = none ∧ schmuggelMonate ⟨2011, 1, 1⟩ 1 = some 24 ∧ schmuggelMonate ⟨2019, 7, 22⟩ 10000001 = some 24 ∧ schmuggelMonate ⟨2019, 7, 23⟩ 10000001 = some 48 ∧ schmuggelMonate ⟨2019, 7, 23⟩ 10000000 = some 24 ∧
    gewerbsmaessig ⟨2010, 12, 31⟩ 100 = none ∧ gewerbsmaessig ⟨2011, 1, 1⟩ 50000000 = some ⟨150000000, 36⟩ ∧ gewerbsmaessig ⟨2019, 7, 22⟩ 50000001 = some ⟨150000003, 60⟩ ∧ gewerbsmaessig ⟨2019, 7, 23⟩ 100 = none := by
  decide +kernel

/-- **Befund:** Beim Günstigkeitsvergleich gewerbsmäßiger Hinterziehung (§ 33) ist bis 500 000 Euro das alte Recht milder (drei statt vier Jahre); so OGH RS0132910. Darüber ist nach demselben Maßstab das neue milder (vier statt fünf); das ist eine eigene Folgerung, die der Rechtssatz nicht ausspricht. -/
theorem gewerbsmaessig_guenstiger :
    (gewerbsmaessig ⟨2019, 7, 22⟩ 50000000).map (·.freiheitsstrafeMonate) = some 36 ∧ (gewerbsmaessig ⟨2019, 7, 22⟩ 50000001).map (·.freiheitsstrafeMonate) = some 60 ∧ hinterziehungMonate ⟨2019, 7, 23⟩ = some 48 := by
  decide +kernel

/-- **Befund:** Bei gewerbsmäßigem Schmuggel und gewerbsmäßiger Abgabenhehlerei ist das neue Recht bis 100 000 Euro milder (zwei statt drei Jahre), von da bis 500 000 Euro das alte (drei statt vier), darüber wieder das neue (vier statt fünf). -/
theorem gewerbsmaessiger_schmuggel_guenstiger :
    let alt := fun w => (gewerbsmaessig ⟨2019, 7, 22⟩ w).map (·.freiheitsstrafeMonate)
    let neu := schmuggelMonate ⟨2019, 7, 23⟩
    (alt 10000000, neu 10000000) = (some 36, some 24) ∧ (alt 10000001, neu 10000001) = (some 36, some 48) ∧ (alt 50000000, neu 50000000) = (some 36, some 48) ∧ (alt 50000001, neu 50000001) = (some 60, some 48) := by
  decide +kernel

/-! ## Abgabenbetrug (§ 39 Abs 3) -/

/-- Ein Strafrahmen des § 39 Abs 3. -/
structure Betrugsrahmen where
  mindestMonate : Nat
  hoechstMonate : Nat
  geldstrafeCent : Nat
  /-- Die Geldstrafe steht nur neben einer Freiheitsstrafe bis zu so vielen Monaten; `none`: neben jeder. -/
  geldstrafeNebenMonate : Option Nat
  verbandCent : Nat
  deriving DecidableEq, Repr

/-- § 39 Abs 3: Von 2011 bis 22. Juli 2019 drei Stufen (bis 250 000, bis 500 000, darüber), seither zwei. Beim Verband war es in der höchsten Stufe das Vierfache des Wertbetrags, seither höchstens acht Millionen Euro. -/
def betrugsrahmen (recht : Datum) (wertCent : Nat) : Option Betrugsrahmen :=
  if !seit .novelle2011 recht then none
  else if seit .umsatzsteuerbetrug2019 recht then
    some (if 50000000 < wertCent then ⟨12, 120, 250000000, some 96, 800000000⟩ else ⟨0, 60, 150000000, some 48, 500000000⟩)
  else if 50000000 < wertCent then some ⟨12, 120, 250000000, some 96, 4 * wertCent⟩
  else if 25000000 < wertCent then some ⟨6, 60, 150000000, some 48, 500000000⟩
  else some ⟨0, 36, 100000000, none, 250000000⟩

/-- Die Stufen auf den Cent und die Grenztage. -/
theorem betrugsrahmen_stufen :
    betrugsrahmen ⟨2010, 12, 31⟩ 100 = none ∧ betrugsrahmen ⟨2011, 1, 1⟩ 25000000 = some ⟨0, 36, 100000000, none, 250000000⟩ ∧ betrugsrahmen ⟨2019, 7, 22⟩ 25000001 = some ⟨6, 60, 150000000, some 48, 500000000⟩ ∧
    betrugsrahmen ⟨2019, 7, 22⟩ 50000000 = some ⟨6, 60, 150000000, some 48, 500000000⟩ ∧ betrugsrahmen ⟨2019, 7, 22⟩ 50000001 = some ⟨12, 120, 250000000, some 96, 200000004⟩ ∧
    betrugsrahmen ⟨2019, 7, 23⟩ 50000000 = some ⟨0, 60, 150000000, some 48, 500000000⟩ ∧ betrugsrahmen ⟨2019, 7, 23⟩ 50000001 = some ⟨12, 120, 250000000, some 96, 800000000⟩ := by
  decide +kernel

/-- **Befund:** 2019 wurde der kleine Abgabenbetrug strenger (fünf statt drei Jahre), der mittlere verlor die Mindeststrafe von sechs Monaten. -/
theorem betrug_2019_gemischt :
    ((betrugsrahmen ⟨2019, 7, 22⟩ 20000000).map (·.hoechstMonate), (betrugsrahmen ⟨2019, 7, 23⟩ 20000000).map (·.hoechstMonate)) = (some 36, some 60) ∧
    ((betrugsrahmen ⟨2019, 7, 22⟩ 40000000).map (·.mindestMonate), (betrugsrahmen ⟨2019, 7, 23⟩ 40000000).map (·.mindestMonate)) = (some 6, some 0) := by
  decide +kernel

/-! ## Bargeld (§ 48b) -/

/-- § 48b Abs 2: Höchststrafe in Cent bei Vorsatz und bei Fahrlässigkeit. Vor dem 1. Mai 2004 gab es den Tatbestand nicht: `none`. -/
def bargeldCent (recht : Datum) (vorsatz : Bool) : Option Nat :=
  if Datum.lt recht ⟨2004, 5, 1⟩ then none
  else if !seit .mindestgeldstrafe2007 recht then some (if vorsatz then 1000000 else 500000)
  else if !seit .novelle2012 recht then some (if vorsatz then 5000000 else 500000)
  else some (if vorsatz then 10000000 else 1000000)

/-- Die drei Stufen auf den Tag: 10 000, 50 000 und 100 000 Euro bei Vorsatz, 5 000 und 10 000 Euro bei Fahrlässigkeit. -/
theorem bargeld_stufen :
    bargeldCent ⟨2004, 4, 30⟩ true = none ∧ bargeldCent ⟨2004, 5, 1⟩ true = some 1000000 ∧ bargeldCent ⟨2007, 12, 28⟩ true = some 1000000 ∧ bargeldCent ⟨2007, 12, 29⟩ true = some 5000000 ∧ bargeldCent ⟨2012, 12, 14⟩ true = some 5000000 ∧ bargeldCent ⟨2012, 12, 15⟩ true = some 10000000 ∧
    bargeldCent ⟨2007, 12, 28⟩ false = some 500000 ∧ bargeldCent ⟨2012, 12, 14⟩ false = some 500000 ∧ bargeldCent ⟨2012, 12, 15⟩ false = some 1000000 := by
  decide +kernel

/-! ## Übereinstimmung mit dem heutigen Strafrahmen -/

/-- Am 1. Juni 2026 liefern diese Funktionen dasselbe wie `Strafrahmen`. -/
theorem heute_wie_strafrahmen :
    let r : Datum := ⟨2026, 6, 1⟩
    hinterziehungMonate r = Strafrahmen.freiheitsstrafeHoechstMonate .hinterziehung .gericht ∧ schmuggelMonate r 10000000 = Strafrahmen.freiheitsstrafeHoechstMonate (.eingangsabgaben false) .gericht ∧ schmuggelMonate r 10000001 = Strafrahmen.freiheitsstrafeHoechstMonate (.abgabenhehlerei true) .gericht ∧
    (betrugsrahmen r 50000000).map (·.hoechstMonate) = Strafrahmen.freiheitsstrafeHoechstMonate (.abgabenbetrug false) .gericht ∧ (betrugsrahmen r 50000001).map (·.hoechstMonate) = Strafrahmen.freiheitsstrafeHoechstMonate (.abgabenbetrug true) .gericht ∧
    (betrugsrahmen r 50000000).map (·.geldstrafeCent) = some (Strafrahmen.geldstrafeHoechstCent (.abgabenbetrug false) 0) ∧ (betrugsrahmen r 50000001).map (·.geldstrafeCent) = some (Strafrahmen.geldstrafeHoechstCent (.abgabenbetrug true) 0) ∧
    (betrugsrahmen r 50000001).map (·.mindestMonate) = some (Strafrahmen.freiheitsstrafeMindestMonate (.abgabenbetrug true)) ∧ (betrugsrahmen r 50000001).map (·.geldstrafeNebenMonate) = some (Strafrahmen.geldstrafeNebenHoechstMonate (.abgabenbetrug true)) ∧
    bargeldCent r true = some (Strafrahmen.geldstrafeHoechstCent (.barmittel true) 0) ∧ bargeldCent r false = some (Strafrahmen.geldstrafeHoechstCent (.barmittel false) 0) := by
  decide +kernel

end AustrianLawLean.FinStrG.FruehereStrafen
