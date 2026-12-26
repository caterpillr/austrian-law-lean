import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Flurverfassung: Belastungen der alten Grundstücke und Auszahlung der Geldabfindung (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesamtfassungen abgerufen am 26. Dezember 2026, CC BY 4.0. § 34 Abs 1 bis 2 und § 33 Abs 4 K-FLG (Gesetzesnummer 10000074,
`LKT12000583`, `LKT12000582`), § 24 Abs 1 bis 2 und § 23 Abs 4 Oö. FLG 1979 (10000163, `LOO12001992`, `LOO12001991`), § 28 Abs 1 bis 2 und
§ 27 Abs 4 Bgld. FLG (10000082, `LBG12001428`, `LBG12001426`). Die Sätze der drei Länder lauten im Kern gleich.

Wortlaut (§ 34 Abs 1 K-FLG): „Grunddienstbarkeiten und Reallasten, die sich auf einen der in § 480 des Allgemeinen bürgerlichen Gesetzbuches
(ABGB), JGS Nr 946/1811, genannten Titel gründen, erlöschen mit Ausnahme der Ausgedinge ohne Entschädigung.“ (§ 33 Abs 4 K-FLG):
„Geldabfindungen sind auf Anordnung der Agrarbehörde von der Zusammenlegungsgemeinschaft auszuzahlen, wenn die aus den öffentlichen Büchern
ersichtlichen Rechte dritter Personen unbestritten sind und die Buchberechtigten zustimmen.“

## Geltungsbeginn

Die Fassungsdaten (RIS „ab“) stehen in den Ländermodulen; die Funktionen hier haben keinen Stichtag. Die Ländermodule
(`KtnFLG.Wirkungen`, `OoeFLG.Wirkungen`, `BgldFLG.Wirkungen`) geben vor dem jeweiligen Fassungsdatum `none`.

## Lesarten

* **Titel des § 480 ABGB (Lesart):** Ob sich eine Dienstbarkeit auf Vertrag, letzte Willenserklärung, richterlichen Ausspruch bei der Teilung
  oder Verjährung gründet, ist eine Tatsache des Falls (`titel480`). Eine Last ohne einen solchen Titel fällt nicht unter den Satz über das
  Erlöschen und zählt zu den ‚anderen‘ Belastungen, die aufrecht bleiben.
* **Ausdrückliche Aufrechterhaltung:** `schicksal` sagt, was die Behörde zu tun hat. Ob die Dienstbarkeit nach dem Plan noch besteht, sagt
  `bestehtNachPlan`: Eine nicht ausdrücklich aufrechterhaltene erlischt, auch wenn sie notwendig gewesen wäre (VwGH 89/07/0072 zum
  oberösterreichischen Recht; für Kärnten und Burgenland *Analogie*).
* **Ausgedinge (Lesart):** „erlöschen mit Ausnahme der Ausgedinge“: ein Ausgedinge erlischt nach diesem Satz nicht. Es fällt damit unter
  die „anderen“ (sonstigen) Belastungen, die aufrecht bleiben.
* **Aufrechterhaltung aus öffentlichem Interesse oder wirtschaftlichen Gründen:** Die Agrarbehörde muss sie dann ausdrücklich aufrechterhalten
  oder neu begründen (Wertung `notwendig`). Ist offen, ob die Notwendigkeit besteht, ist auch das Schicksal offen.

## Befunde

* **Ausgedinge bleiben (ausgewiesen, `ausgedinge_bleibt`):** Ein Ausgedinge erlischt nie, gleich wie die Notwendigkeit beurteilt wird.
* **Geldabfindung nur mit unbestrittenen Rechten und Zustimmung (ausgewiesen, `auszahlung_direkt_gdw`):** Fehlt eines von beiden, ist beim Bezirksgericht zu erlegen.

## Nicht modelliert

* Die Neubegründung selbst (etwa nach dem Bringungsrechtegesetz in Oberösterreich) und die Entschädigung dafür.
* Baurechte und lagegebundene Belastungen, die auf die Abfindungsgrundstücke übergehen, sowie die Mitgliedschaft an Realgemeinschaften.
* Die Verteilung des erlegten Betrags durch das Gericht nach der Exekutionsordnung.
-/

namespace AustrianLawLean.Flurverfassung.Belastungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Gilt am `stichtag` die Fassung, die ab `ab` in Kraft ist (RIS „ab“)? Am Fassungsdatum selbst gilt sie. -/
def gilt (ab stichtag : AustrianLawLean.Grundlagen.Datum) : Bool := AustrianLawLean.Grundlagen.Datum.le ab stichtag

/-- Eine Last auf einem der Flurverfassung unterzogenen Grundstück. -/
inductive Lastart where
  /-- Grunddienstbarkeit oder Reallast. -/
  | dienstbarkeitOderReallast
  /-- Ausgedinge. -/
  | ausgedinge
  /-- Sonstige Belastung oder Eigentumsbeschränkung. -/
  | sonstige
  deriving Repr, DecidableEq

/-- Was aus der Last wird. -/
inductive Schicksal where
  /-- Sie erlischt ohne Entschädigung. -/
  | erlischt
  /-- Die Agrarbehörde hat sie ausdrücklich aufrechtzuerhalten oder neu zu begründen. -/
  | aufrechtZuhalten
  /-- Sie bleibt aufrecht. -/
  | bleibt
  /-- Ob sie erlischt oder aufrechtzuerhalten ist, hängt an der offenen Notwendigkeit. -/
  | offen
  deriving Repr, DecidableEq

/-- § 34 Abs 1 und 2 K-FLG, § 24 Abs 1 und 2 Oö. FLG, § 28 Abs 1 und 2 Bgld. FLG: Schicksal einer Last. `titel480`: die
Grunddienstbarkeit oder Reallast gründet sich auf einen Titel des § 480 ABGB. `notwendig`: sie ist im öffentlichen Interesse oder aus
wirtschaftlichen Gründen notwendig. -/
def schicksal (art : Lastart) (titel480 : Bool) (notwendig : Wertung) : Schicksal :=
  match art with
  | .ausgedinge => .bleibt
  | .sonstige => .bleibt
  | .dienstbarkeitOderReallast =>
    if titel480 then
      match notwendig with
      | .ja => .aufrechtZuhalten
      | .nein => .erlischt
      | .offen => .offen
    else .bleibt

/-- Ein Ausgedinge bleibt, gleich wie Titel und Notwendigkeit sind. Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem ausgedinge_bleibt (t : Bool) (w : Wertung) : schicksal .ausgedinge t w = .bleibt := rfl

/-- Ohne Pflicht zur Aufrechterhaltung erlischt eine Last genau dann, wenn sie eine Dienstbarkeit oder Reallast auf einem Titel des § 480 ABGB beruht und nicht notwendig ist. -/
theorem erlischt_gdw (a : Lastart) (t : Bool) (w : Wertung) :
    schicksal a t w = .erlischt ↔ a = .dienstbarkeitOderReallast ∧ t = true ∧ w = .nein := by
  cases a <;> cases t <;> cases w <;> decide

example : schicksal .dienstbarkeitOderReallast true .nein = .erlischt ∧
    schicksal .dienstbarkeitOderReallast true .ja = .aufrechtZuhalten ∧
    schicksal .dienstbarkeitOderReallast true .offen = .offen ∧
    schicksal .dienstbarkeitOderReallast false .nein = .bleibt ∧
    schicksal .sonstige false .nein = .bleibt ∧ schicksal .ausgedinge true .nein = .bleibt := by decide

/-- Besteht die Last nach Rechtskraft des Plans noch? `ausdruecklich`: Sie wurde im Plan ausdrücklich aufrechterhalten oder neu begründet. -/
def bestehtNachPlan (art : Lastart) (titel480 ausdruecklich : Bool) : Bool :=
  match art with
  | .ausgedinge => true
  | .sonstige => true
  | .dienstbarkeitOderReallast => !titel480 || ausdruecklich

/-- **Rechtsprechungssatz** (VwGH 89/07/0072, 5. 12. 1989): Eine ersessene, nicht ausdrücklich aufrechterhaltene Dienstbarkeit erlischt. Die
Notwendigkeit geht in das Ergebnis nicht ein. Die Entscheidung erging zum Oö. Recht; für Kärnten und Burgenland *Analogie*. -/
theorem ohne_ausdrueckliche_aufrechterhaltung_erloschen :
    bestehtNachPlan .dienstbarkeitOderReallast true false = false ∧ bestehtNachPlan .dienstbarkeitOderReallast true true = true ∧
    bestehtNachPlan .dienstbarkeitOderReallast false false = true ∧ bestehtNachPlan .ausgedinge true false = true := by decide

/-- Wohin die Geldabfindung geht. -/
inductive Auszahlung where
  /-- Die Zusammenlegungsgemeinschaft zahlt auf Anordnung der Agrarbehörde an die Partei aus. -/
  | direkt
  /-- Sie ist beim zuständigen Bezirksgericht zu erlegen. -/
  | gerichtserlag
  deriving Repr, DecidableEq

/-- § 33 Abs 4 K-FLG, § 23 Abs 4 Oö. FLG, § 27 Abs 4 Bgld. FLG: Geldabfindung. `unbestritten`: die aus den öffentlichen Büchern
ersichtlichen Rechte dritter Personen sind unbestritten. `zustimmung`: die Buchberechtigten stimmen zu. -/
def auszahlung (unbestritten zustimmung : Bool) : Auszahlung :=
  if unbestritten && zustimmung then .direkt else .gerichtserlag

/-- Direkt ausgezahlt wird genau bei unbestrittenen Rechten und Zustimmung. Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem auszahlung_direkt_gdw (u z : Bool) : auszahlung u z = .direkt ↔ u = true ∧ z = true := by
  cases u <;> cases z <;> decide

example : auszahlung true true = .direkt ∧ auszahlung true false = .gerichtserlag ∧
    auszahlung false true = .gerichtserlag := by decide

end AustrianLawLean.Flurverfassung.Belastungen
