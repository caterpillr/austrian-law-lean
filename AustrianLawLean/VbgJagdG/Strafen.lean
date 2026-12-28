import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VStG.Strafverfahren

/-!
# Vorarlberger Jagdgesetz: Strafbestimmungen (§ 68 Vlbg. JagdG)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000567, § 68 (`LVB40045704`, seit 22. April 2026), Abruf 28. Dezember
2026.

Zitate (wörtlich):
* **§ 68 Abs 1 (Einleitung):** „Mit einer Geldstrafe bis zu 7.000 Euro ist von der Behörde zu bestrafen, wer“
* **§ 68 Abs 2 (Einleitung):** „Mit einer Geldstrafe bis zu 700 Euro ist von der Behörde zu bestrafen, wer“
* **§ 68 Abs 4 (Einleitung):** „Die Behörde kann nach Maßgabe des § 19 des Verwaltungsstrafgesetzes erforderlichenfalls zusätzlich
  zu einer Geldstrafe“
* **§ 68 Abs 5:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die gelesene Fassung gilt seit 22. April 2026; frühere Fassungen sind nicht modelliert. `rahmenEuro` gibt für frühere Taten `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (VwGH): § 68 neun Rechtssätze (alle gelesen), zum Verschulden bei der Nichterfüllung des
Abschussplans (etwa VwGH 7. November 2022, Ra 2022/03/0160, ECLI:AT:VWGH:2022:RA2022030160.L01) und zur Beschlagnahme von
Trophäen vor dem Verfall (zu früheren Fassungen). Keiner ändert die Höchstbeträge; Verschulden ist nicht modelliert.

## Lesarten

* **§ 17 Abs 1 VStG.** Verfallen dürfen Gegenstände nur, wenn sie dem Täter oder Mitschuldigen gehören oder ihnen trotz erkennbarer
  Verwendung überlassen wurden, sofern die Verwaltungsvorschrift nichts anderes bestimmt. **Lesart:** § 68 Abs 4 sagt zum Eigentum nichts;
  es gilt § 17 Abs 1 VStG (`VStG.Strafverfahren.verfallGegenstandZulaessig`). Pfand- und Zurückbehaltungsrechte (Abs 2) sind nicht geprüft.

## Befunde

* **Zwei Rahmen (`rahmen_grenze_vbg_jagd`):** 7 000 Euro für Abs 1, 700 Euro für Abs 2; ein Mindestbetrag steht in keinem.

## Nicht modelliert

* Die einzelnen Tatbestände der Abs 1 (lit a bis n) und 2 (lit a bis r): Welcher Absatz einschlägig ist, ist Eingabe.
* Verhältnis zum Gerichtsdelikt (§ 22 Abs 1 VStG): Soweit die Verwaltungsvorschriften nichts anderes bestimmen, ist eine Tat nur dann als
  Verwaltungsübertretung strafbar, wenn sie nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet (etwa Eingriff in fremdes
  Jagdrecht, § 137 StGB). Keine Funktion prüft das; ‚im Rahmen‘ heißt nur, dass der Höchstbetrag nicht überschritten ist.
* Verjährung (§ 31 VStG), Zusammentreffen mehrerer Taten (§ 22 Abs 2 VStG), Mindestbetrag (§ 13 VStG), Strafbemessung und Verschulden; Abs 3 (aufgehoben), Abs 6 (Widmung).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000567/p68/abs3: Aufgehoben.
* @nicht-modelliert 20000567/p68/abs5: Versuch ist strafbar: Es gilt derselbe Rahmen, eine eigene Rechenregel nennt der Text nicht.
* @nicht-modelliert 20000567/p68/abs6: Widmung der Geldstrafen und Erlöse an die Gemeinde.
-/

-- Modultabelle: § 68 Vlbg. JagdG | `rahmen_grenze_vbg_jagd`

namespace AustrianLawLean.VbgJagdG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung. -/
def giltAb : Datum := ⟨2026, 4, 22⟩

/-- Der Absatz, unter den die Übertretung fällt. -/
inductive Absatz where
  | abs1
  | abs2
  deriving DecidableEq, Repr

/-- § 68 Abs 1 und 2: Höchstbetrag der Geldstrafe in Euro; `none` für Taten vor dem 22. April 2026.
    @key 20000567/p68/abs1
    @key 20000567/p68/abs2 -/
def rahmenEuro (a : Absatz) (tat : Datum) : Option Nat :=
  if Datum.lt tat giltAb then none else some (match a with | .abs1 => 7000 | .abs2 => 700)

/-- § 68 Abs 1 und 2: Liegt der Betrag im Rahmen? -/
def imRahmen (a : Absatz) (betrag : Nat) (tat : Datum) : Option Bool :=
  (rahmenEuro a tat).map fun h => decide (betrag ≤ h)

/-- § 68 Abs 4: Kann zusätzlich auf Verfall erkannt werden? Erforderlichenfalls, neben einer Geldstrafe (Ermessen: „kann“).
    `gegenstandErfasst`: Jagdbeute aus einer gesetzwidrigen Jagdausübung oder Jagdgeräte, die gesetzwidrig verwendet,
    mitgeführt oder zu einer gesetzwidrigen Ausübung verwendet wurden.
    @key 20000567/p68/abs4 -/
def verfallMoeglich (erforderlich geldstrafeVerhaengt gegenstandErfasst eigentumTaeterOderMitschuldiger : Bool)
    (ueberlassenTrotzErkennbarkeit : Wertung) : Wertung :=
  if erforderlich && geldstrafeVerhaengt && gegenstandErfasst then
    (VStG.Strafverfahren.verfallGegenstandZulaessig false eigentumTaeterOderMitschuldiger ueberlassenTrotzErkennbarkeit).getD .offen
  else .nein

/-! ## Sätze -/

/-- 7 000 und 700 Euro sind die Höchstbeträge. -/
theorem rahmen_grenze_vbg_jagd :
    imRahmen .abs1 7000 ⟨2026, 4, 22⟩ = some true ∧ imRahmen .abs1 7001 ⟨2026, 4, 22⟩ = some false ∧
    imRahmen .abs2 700 ⟨2026, 4, 22⟩ = some true ∧ imRahmen .abs2 701 ⟨2026, 4, 22⟩ = some false ∧
    rahmenEuro .abs1 ⟨2026, 4, 21⟩ = none := by decide +kernel

/-- Der Rahmen des Abs 2 ist ein Zehntel des Rahmens des Abs 1, für jeden Tag der gelesenen Fassung. -/
theorem zehntel (tat : Datum) (h : Datum.lt tat giltAb = false) :
    (rahmenEuro .abs2 tat).map (· * 10) = rahmenEuro .abs1 tat := by
  simp [rahmenEuro, h]

example : verfallMoeglich true true true true .nein = .ja ∧ verfallMoeglich false true true true .nein = .nein ∧
    verfallMoeglich true false true true .nein = .nein ∧ verfallMoeglich true true false true .nein = .nein := by decide

/-- Ein fremdes Jagdgerät verfällt nur, wenn es trotz erkennbarer Verwendung überlassen wurde. -/
example : verfallMoeglich true true true false .nein = .nein ∧ verfallMoeglich true true true false .ja = .ja ∧
    verfallMoeglich true true true false .offen = .offen := by decide

end AustrianLawLean.VbgJagdG.Strafen
