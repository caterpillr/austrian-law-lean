import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Zulassungsschein verloren, beschädigt, zweite Karte, Motortausch (§§ 41, 41a, 42 Abs 2 und 3 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 41 (`NOR40277024`), § 41a (`NOR40277025`), § 42 (`NOR40217682`).

* **Verloren oder unlesbar:** Der Zulassungsbesitzer muss unverzüglich einen neuen Zulassungsschein beantragen. Der alte gilt dann nicht mehr.
* **Scheckkarte:** Bis sie zugestellt ist, gilt eine Ausfertigung aus Papier, längstens acht Wochen. Kommt nach einem Ersatz oder durch eine doppelte Zustellung eine weitere Karte dazu, gilt nur die mit der höchsten Seriennummer. Eine beantragte zweite Ausfertigung bleibt daneben gültig.
* **Zwei Ausfertigungen** gibt es auf Antrag. Nimmt die Polizei den Zulassungsschein ab, darf man die zweite nicht verwenden.
* **Anderer Motor derselben Type:** anzeigen, wenn die Motornummer im Zulassungsschein steht.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `KFG 1967 §41` und `§42`, nur Rechtssätze): § 41 beim VwGH 16 Treffer, § 42 14; beim OGH keine. Die Rechtssätze sind gelesen. Tragend:

* **VwGH 97/02/0143, 27. 6. 1997** (`ECLI:AT:VWGH:1997:1997020143.X01`): Den Motortausch muss der jeweilige Zulassungsbesitzer anzeigen, auch wenn ihn der frühere vorgenommen hat.
* **VwGH 2006/02/0227, 25. 5. 2007** (`ECLI:AT:VWGH:2007:2006020227.X02`): Die Anzeige nach § 42 Abs 1 ist »"schriftlich" einzubringen«, weil sie an eine Frist gebunden ist. Die Zulassungsstelle steht dabei an der Stelle der Behörde (`X01`).

## Zweifel

* **Acht Wochen:** Ob der Tag, der acht Wochen nach der Ausstellung liegt, noch dazugehört, ist `offen`, ebenso der Tag der Zustellung selbst.
* **Frist beim Motortausch:** Abs 2 nennt keine. Ob die Woche des Abs 1 gilt, hat der VwGH in den gelesenen Rechtssätzen nicht entschieden.
* **Anderer Motor einer anderen Type:** Dafür gilt nicht § 42 Abs 2. Das Fahrzeug ist dann geändert (§ 33).

## Nicht modelliert

* @nicht-modelliert 10011384/p41/abs1/satz1: Wer den Zulassungsschein ausstellt.
* @nicht-modelliert 10011384/p41/abs1/satz2: Zweiter Zulassungsschein für Deckkennzeichen.
* @nicht-modelliert 10011384/p41/abs2: Inhalt des Zulassungsscheins.
* @nicht-modelliert 10011384/p41/abs3/satz1: Zwei Ausfertigungen auf Antrag.
* @nicht-modelliert 10011384/p41/abs3/satz2: Vermerk „Zweitkarte“.
* @nicht-modelliert 10011384/p41/abs3/satz4: Hinweis auf den aufgehobenen Abs 3a.
* @nicht-modelliert 10011384/p41/abs4/satz3: Die Behörde stellt den neuen Schein aus, wenn die Voraussetzungen der Zulassung noch bestehen.
* @nicht-modelliert 10011384/p41/abs5: Bestätigung im Genehmigungsdokument.
* @nicht-modelliert 10011384/p41/abs6: Heereszulassungsschein.
* @nicht-modelliert 10011384/p41/abs7: Bei Wechselkennzeichen gibt es einen Schein je Fahrzeug.
* @nicht-modelliert 10011384/p41a/abs1/satz1: Scheckkarte auf Antrag.
* @nicht-modelliert 10011384/p41a/abs1/satz2: Sie ersetzt den Schein aus Papier.
* @nicht-modelliert 10011384/p41a/abs1/satz4: Daten auf der Karte.
* @nicht-modelliert 10011384/p41a/abs1/satz5: Weitere Daten auf dem Chip.
* @nicht-modelliert 10011384/p41a/abs2/satz1: Datenübermittlung an den Hersteller.
* @nicht-modelliert 10011384/p41a/abs2/satz2: Versand der Karte.
* @nicht-modelliert 10011384/p41a/abs3/satz1: Hersteller der Karte.
* @nicht-modelliert 10011384/p41a/abs3/satz2: Vertrag über den Datenschutz.
* @nicht-modelliert 10011384/p41a/abs4/satz1: Kostenersatz.
* @nicht-modelliert 10011384/p41a/abs4/satz2: Seine Höhe steht in einer Verordnung.
* @nicht-modelliert 10011384/p41a/abs5/satz1: Mehrere Zulassungsbesitzer bekommen eine Karte.
* @nicht-modelliert 10011384/p41a/abs5/satz2: Die weiteren stehen im Chip.
* @nicht-modelliert 10011384/p41a/abs5/satz3: Vermerk „Besitzgemeinschaft“.
* @nicht-modelliert 10011384/p41a/abs6: Vermerk „Beiblatt“.
* @nicht-modelliert 10011384/p41a/abs7/satz1: Mehrere Teilgenehmigungen je Fahrgestell.
* @nicht-modelliert 10011384/p41a/abs7/satz2: Daten der Hauptgenehmigung.
* @nicht-modelliert 10011384/p41a/abs7/satz3: Beiblätter.
* @nicht-modelliert 10011384/p41a/abs7/satz4: Vermerk „Teilbescheid“.
* @nicht-modelliert 10011384/p41a/abs8: Verordnung über die Gestaltung.
* @nicht-modelliert 10011384/p41a/abs9: Verordnung über den Beginn.
* @nicht-modelliert 10011384/p42/abs2/satz3: Eintragung durch die Behörde.
* @nicht-modelliert 10011384/p42/abs2/satz4: Zollbestätigung beim Motoreinbau im Ausland.
* @nicht-modelliert 10011384/p42/abs3/satz2: Vermerk der Befreiung.
* Das Mitführen des Zulassungsscheins (§ 102 Abs 5) und die Anzeige von Änderungen (`KFG.Meldungen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 41 bis 42 KFG: Zulassungsschein verloren oder unlesbar, Papierausfertigung vor der Scheckkarte, zweite Ausfertigung, Motortausch | `papier_hoechstens_acht_wochen`, `schein_neu_beantragen`, `hoechste_seriennummer_gilt`, `motortausch_beispiele`

namespace AustrianLawLean.KFG.Zulassungsschein

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Zustand des Zulassungsscheins. -/
structure Zustand where
  verloren : Bool
  /-- Behördliche Eintragungen, Unterschriften oder Stempel sind nicht mehr erkennbar. -/
  eintragungUnkenntlich : Bool
  /-- Schäden oder Merkmale lassen zweifeln, ob er vollständig, einheitlich oder echt ist. -/
  zweifelAnEchtheit : Bool
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Satz 1: Ist der vorhandene Zulassungsschein ungültig?
    * @key 10011384/p41/abs4/satz1 -/
def ungueltig (z : Zustand) : Bool := z.eintragungUnkenntlich || z.zweifelAnEchtheit

/-- § 41 Abs 4 Satz 2: Muss der Zulassungsbesitzer unverzüglich eine Ergänzung oder einen neuen Zulassungsschein beantragen?
    * @key 10011384/p41/abs4/satz2 -/
def neuBeantragen (z : Zustand) : Bool := z.verloren || ungueltig z

/-- Was mit einem Zulassungsschein zu tun ist. -/
inductive Umgang where
  | behalten
  /-- Nicht mehr verwenden und unverzüglich abliefern. -/
  | abliefern
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Satz 4 und 5: Was gilt für den alten Schein, sobald der neue ausgestellt ist, etwa wenn er wieder auftaucht?
    * @key 10011384/p41/abs4/satz4
    * @key 10011384/p41/abs4/satz5 -/
def alterSchein (neuerAusgestellt : Bool) : Umgang := if neuerAusgestellt then .abliefern else .behalten

/-- § 41 Abs 3 Satz 3: Was gilt für die zweite Ausfertigung, wenn der Zulassungsschein wegen Mängeln abgenommen wurde (§ 57 Abs 8, § 58 Abs 1 oder 2)?
    * @key 10011384/p41/abs3/satz3 -/
def zweiteAusfertigung (ersteAbgenommen : Bool) : Umgang := if ersteAbgenommen then .abliefern else .behalten

/-- § 41 Abs 4 Satz 6: Welche Karte gilt nach einem Ersatz oder einer mehrfachen Zustellung? Die mit der höchsten Seriennummer; `none`, wenn es keine Karte gibt. Für die beantragte zweite Ausfertigung (Abs 3) gilt das nicht.
    * @key 10011384/p41/abs4/satz6 -/
def gueltigeKarte (seriennummern : List Nat) : Option Nat := seriennummern.max?

/-- § 41a Abs 1: Gilt die Papierausfertigung am Tag `heute`? `zugestellt`: Tag, an dem die Scheckkarte zugestellt wurde. Die acht Wochen begrenzen die Geltung eines Dokuments und verschieben sich an freien Tagen nicht.
    * @key 10011384/p41a/abs1/satz3 -/
def papierausfertigungGilt (ausgestellt : Datum) (zugestellt : Option Datum) (heute : Datum) : Wertung :=
  let ende := ausgestellt.plusTage 56
  let frist : Wertung := Fristenhemmung.mitHemmung ausgestellt ende heute (if Datum.lt heute ende then .ja else if heute = ende then .offen else .nein)
  if Datum.lt heute ausgestellt then .nein else match zugestellt with
    | none => frist
    | some z => if Datum.lt heute z then frist else if heute = z then frist.und .offen else .nein

/-! ### Motortausch (§ 42 Abs 2 und 3) -/

/-- Einbau eines anderen Motors. -/
structure Motortausch where
  /-- Derselben Type wie der bisherige. -/
  gleicheType : Bool
  /-- Die Nummer des alten Motors steht im Zulassungsschein, nicht nur die Motortype. -/
  nummerImSchein : Bool
  /-- Die Behörde hat den Zulassungsbesitzer befreit. -/
  befreit : Bool
  deriving DecidableEq, Repr

/-- Was der Zulassungsbesitzer zu tun hat. -/
inductive Motorfolge where
  /-- Die neue Motornummer anzeigen. -/
  | nummerAnzeigen
  | nichts
  /-- Änderung am Fahrzeug nach § 33, hier nicht geprüft. -/
  | aenderungPruefen
  deriving DecidableEq, Repr

/-- § 42 Abs 2: Was ist nach dem Motortausch zu tun?
    * @key 10011384/p42/abs2/satz1
    * @key 10011384/p42/abs2/satz2 -/
def nachMotortausch (m : Motortausch) : Motorfolge :=
  if !m.gleicheType then .aenderungPruefen else if m.nummerImSchein && !m.befreit then .nummerAnzeigen else .nichts

/-- § 42 Abs 3: Ist auf Antrag zu befreien? `motoren`: Zahl der Motoren derselben Type für das Fahrzeug; `regelmaessigerTausch`: Sie sind dazu bestimmt, bei der Wartung regelmäßig getauscht zu werden.
    * @key 10011384/p42/abs3/satz1 -/
def zuBefreien (motoren : Nat) (regelmaessigerTausch : Bool) : Bool := decide (2 ≤ motoren) && regelmaessigerTausch

/-! ### Sätze -/

/-- **Neuer Schein:** nötig bei Verlust, Unleserlichkeit oder Zweifeln an der Echtheit. -/
theorem schein_neu_beantragen :
    neuBeantragen ⟨true, false, false⟩ = true ∧ neuBeantragen ⟨false, true, false⟩ = true ∧ neuBeantragen ⟨false, false, true⟩ = true ∧ neuBeantragen ⟨false, false, false⟩ = false ∧
    ungueltig ⟨true, false, false⟩ = false := by decide

/-- **Alter Schein wieder da:** Er gilt nicht mehr und ist abzuliefern. Dasselbe gilt für die zweite Ausfertigung, wenn die erste abgenommen wurde. -/
theorem alter_schein_abliefern : alterSchein true = .abliefern ∧ alterSchein false = .behalten ∧ zweiteAusfertigung true = .abliefern ∧ zweiteAusfertigung false = .behalten := by decide

/-- **Ersatz oder doppelte Zustellung:** Nur die neueste Karte gilt. -/
theorem hoechste_seriennummer_gilt : gueltigeKarte [1204, 1318, 1277] = some 1318 ∧ gueltigeKarte [] = none := by decide

/-- **Papier statt Karte:** Ausgestellt am 1. März 2027. Es gilt bis 25. April sicher, am 26. April ist es offen, danach nicht mehr. -/
theorem papier_hoechstens_acht_wochen :
    papierausfertigungGilt ⟨2027, 3, 1⟩ none ⟨2027, 3, 1⟩ = .ja ∧ papierausfertigungGilt ⟨2027, 3, 1⟩ none ⟨2027, 4, 25⟩ = .ja ∧ papierausfertigungGilt ⟨2027, 3, 1⟩ none ⟨2027, 4, 26⟩ = .offen ∧
    papierausfertigungGilt ⟨2027, 3, 1⟩ none ⟨2027, 4, 27⟩ = .nein ∧ papierausfertigungGilt ⟨2027, 3, 1⟩ none ⟨2027, 2, 28⟩ = .nein := by decide +kernel

/-- **Frühjahr 2020:** Lief das Papier Ende März 2020 ab, ist offen, ob es länger galt. -/
theorem papier_2020_offen : papierausfertigungGilt ⟨2020, 2, 1⟩ none ⟨2020, 4, 15⟩ = .offen ∧ papierausfertigungGilt ⟨2020, 1, 1⟩ none ⟨2020, 4, 15⟩ = .nein := by decide +kernel

/-- **Karte zugestellt:** Ab dem nächsten Tag gilt das Papier nicht mehr. Eine späte Zustellung verlängert die acht Wochen nicht. -/
theorem papier_endet_mit_karte :
    papierausfertigungGilt ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = .ja ∧ papierausfertigungGilt ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 3, 10⟩ = .offen ∧ papierausfertigungGilt ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 3, 11⟩ = .nein ∧
    papierausfertigungGilt ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 4, 27⟩ = .nein ∧ papierausfertigungGilt ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 10⟩ = .nein := by decide +kernel

/-- **Motortausch:** Bei derselben Type ist die Nummer anzuzeigen, außer es steht nur die Motortype im Schein oder es gibt eine Befreiung. -/
theorem motortausch_beispiele :
    nachMotortausch ⟨true, true, false⟩ = .nummerAnzeigen ∧ nachMotortausch ⟨true, false, false⟩ = .nichts ∧ nachMotortausch ⟨true, true, true⟩ = .nichts ∧ nachMotortausch ⟨false, true, false⟩ = .aenderungPruefen := by decide

/-- **Befreiung:** ab zwei Motoren, die regelmäßig getauscht werden. -/
theorem motortausch_befreiung : zuBefreien 2 true = true ∧ zuBefreien 1 true = false ∧ zuBefreien 3 false = false := by decide

end AustrianLawLean.KFG.Zulassungsschein
