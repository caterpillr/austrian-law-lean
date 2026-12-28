import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VStG.Strafverfahren

/-!
# Tiroler Jagdgesetz 2004: Strafbestimmungen (§ 70 TJG 2004)

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 10000088, § 70 (`LTI40053961`, seit 1. April 2026), Abruf 28. Dezember 2026.

Zitate (wörtlich):
* **§ 70 Abs 1 (Schluss):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu
  6.000,- Euro zu bestrafen.“
* **§ 70 Abs 2 (Schluss):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu
  2.000,- Euro zu bestrafen.“
* **§ 70 Abs 3 Satz 1:** „Bei Vorliegen erschwerender Umstände kann neben der Verhängung einer Geldstrafe der Verfall von
  Gegenständen, die mit der Übertretung im Zusammenhang stehen, ausgesprochen werden.“
* **§ 70 Abs 4:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die gelesene Fassung gilt seit 1. April 2026; frühere Fassungen sind nicht modelliert. `rahmenEuro` gibt für frühere Taten `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (VwGH): § 70 elf Rechtssätze (alle gelesen), zu den einzelnen Tatbeständen, zum Dauerdelikt
und zum Verfall. Zur Absatzgliederung früherer Fassungen:

* VwGH 4. April 2017, Fr 2016/03/0005, ECLI:AT:VWGH:2017:FR2016030005.F03: Der Verfall ist eine Nebenstrafe neben einer
  Geldstrafe und wird im Straferkenntnis oder in der Strafverfügung verhängt. Darum verlangt `verfallMoeglich` die Geldstrafe.
* VwGH 25. Februar 2009, 2007/03/0246, ECLI:AT:VWGH:2009:2007030246.X01: Erschwerende Umstände liegen erst vor, wenn der
  Unrechtsgehalt deutlich über dem typischen liegt (Gesamtabwägung); ein einzelner Erschwerungsgrund genügt nicht. Die
  Abwägung ist die Eingabe `erschwerendeUmstaende`.

## Lesarten

* **§ 17 Abs 1 VStG.** Verfallen dürfen Gegenstände nur, wenn sie dem Täter oder Mitschuldigen gehören oder ihnen trotz erkennbarer
  Verwendung überlassen wurden, sofern die Verwaltungsvorschrift nichts anderes bestimmt. **Lesart:** § 70 Abs 3 sagt zum Eigentum nichts;
  es gilt § 17 Abs 1 VStG (`VStG.Strafverfahren.verfallGegenstandZulaessig`). Pfand- und Zurückbehaltungsrechte (Abs 2) sind nicht geprüft.

## Befunde

* **Zwei Rahmen (`rahmen_grenze_tir_jagd`):** 6 000 Euro nach Abs 1, 2 000 Euro nach Abs 2; ein Mindestbetrag steht in keinem.

## Nicht modelliert

* Die Tatbestände der beiden Listen (30 Ziffern je Absatz): Welche Liste einschlägig ist, ist Eingabe.
* Verhältnis zum Gerichtsdelikt (§ 22 Abs 1 VStG): Soweit die Verwaltungsvorschriften nichts anderes bestimmen, ist eine Tat nur dann als
  Verwaltungsübertretung strafbar, wenn sie nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet (etwa Eingriff in fremdes
  Jagdrecht, § 137 StGB). Keine Funktion prüft das; ‚im Rahmen‘ heißt nur, dass der Höchstbetrag nicht überschritten ist.
* Verjährung (§ 31 VStG), Zusammentreffen mehrerer Taten (§ 22 Abs 2 VStG), Mindestbetrag (§ 13 VStG), Strafbemessung und Verschulden; Abs 6 (Übermittlung an den Jägerverband).
* § 70 Abs 5 (Ausspruch des Verlusts der Fähigkeit, eine Jagdkarte zu erlangen).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 10000088/p70/abs4: Versuch ist strafbar: Es gilt derselbe Rahmen, eine eigene Rechenregel nennt der Text nicht.
* @nicht-modelliert 10000088/p70/abs5: Verlust der Fähigkeit, eine Jagdkarte zu erlangen: Ermessen ohne genannte Voraussetzungen; nicht gerechnet.
* @nicht-modelliert 10000088/p70/abs6: Übermittlung der Entscheidungen an den Jägerverband: Verwaltungsvorgang.
-/

-- Modultabelle: § 70 TJG 2004 | `rahmen_grenze_tir_jagd`

namespace AustrianLawLean.TirJagdG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung. -/
def giltAb : Datum := ⟨2026, 4, 1⟩

/-- Die Liste, zu der die Übertretung gehört: Abs 1 (etwa Jagen ohne Jagdkarte, Schonzeit, Jagdschutzorgan) oder Abs 2 (etwa
    Gehege, Anzeige- und Meldepflichten). -/
inductive Liste where
  | abs1
  | abs2
  deriving DecidableEq, Repr

/-- § 70 Abs 1 und 2: Höchstbetrag der Geldstrafe in Euro; `none` für Taten vor dem 1. April 2026.
    @key 10000088/p70/abs1
    @key 10000088/p70/abs2 -/
def rahmenEuro (l : Liste) (tat : Datum) : Option Nat :=
  if Datum.lt tat giltAb then none else some (match l with | .abs1 => 6000 | .abs2 => 2000)

/-- § 70 Abs 1 und 2: Liegt der Betrag im Rahmen? -/
def imRahmen (l : Liste) (betrag : Nat) (tat : Datum) : Option Bool :=
  (rahmenEuro l tat).map fun h => decide (betrag ≤ h)

/-- § 70 Abs 3: Kann auf Verfall erkannt werden? Nur bei erschwerenden Umständen, neben der Verhängung einer Geldstrafe
    (Ermessen: „kann“). `gegenstandErfasst`: Gegenstände im Zusammenhang mit der Übertretung oder gesetzwidrig gefangenes oder
    erlegtes Wild samt Trophäen. **Lesart:** „Ebenso“ (Satz 2, Wild und Trophäen) verlangt dieselben Voraussetzungen wie Satz 1.
    @key 10000088/p70/abs3 -/
def verfallMoeglich (erschwerendeUmstaende geldstrafeVerhaengt gegenstandErfasst eigentumTaeterOderMitschuldiger : Bool)
    (ueberlassenTrotzErkennbarkeit : Wertung) : Wertung :=
  if erschwerendeUmstaende && geldstrafeVerhaengt && gegenstandErfasst then
    (VStG.Strafverfahren.verfallGegenstandZulaessig false eigentumTaeterOderMitschuldiger ueberlassenTrotzErkennbarkeit).getD .offen
  else .nein

/-! ## Sätze -/

/-- 6 000 und 2 000 Euro sind die Höchstbeträge, je ein Euro mehr liegt darüber; vor April 2026 sagt das Modell nichts. -/
theorem rahmen_grenze_tir_jagd :
    imRahmen .abs1 6000 ⟨2026, 4, 1⟩ = some true ∧ imRahmen .abs1 6001 ⟨2026, 4, 1⟩ = some false ∧
    imRahmen .abs2 2000 ⟨2026, 4, 1⟩ = some true ∧ imRahmen .abs2 2001 ⟨2026, 4, 1⟩ = some false ∧
    rahmenEuro .abs1 ⟨2026, 3, 31⟩ = none := by decide +kernel

/-- Ein Betrag im Rahmen des Abs 2 liegt immer auch im Rahmen des Abs 1. -/
theorem abs2_in_abs1_tir_jagd (b : Nat) (tat : Datum) (h : imRahmen .abs2 b tat = some true) : imRahmen .abs1 b tat = some true := by
  unfold imRahmen rahmenEuro at h ⊢
  split at h
  · simp at h
  · rename_i hn
    simp [hn] at h ⊢
    omega

example : verfallMoeglich true true true true .nein = .ja ∧ verfallMoeglich false true true true .nein = .nein ∧
    verfallMoeglich true false true true .nein = .nein ∧ verfallMoeglich true true false true .nein = .nein := by decide

/-- Eine fremde Waffe verfällt nur, wenn sie trotz erkennbarer Verwendung überlassen wurde. -/
example : verfallMoeglich true true true false .nein = .nein ∧ verfallMoeglich true true true false .ja = .ja ∧
    verfallMoeglich true true true false .offen = .offen := by decide

end AustrianLawLean.TirJagdG.Strafen
