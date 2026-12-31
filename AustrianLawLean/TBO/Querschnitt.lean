import AustrianLawLean.Grundlagen.Bauen

/-!
# Tiroler Bauordnung 2022 (Querschnitt: Gartenhaus, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 28: LTI40055071. (Querschnitt: die übrigen
Bestimmungen sind in `stand.json` als `offen` vermerkt.)

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

§ 28 Abs 1 TBO 2022: „Einer Baubewilligung bedürfen, soweit sich aus den Abs. 2 und 3 nichts anderes
ergibt: a) der Neu-, Zu- und Umbau von Gebäuden; […]“

§ 28 Abs 2 TBO 2022: „[…] Jedenfalls sind der Behörde anzuzeigen: […] b) die Errichtung und Änderung
von Stützmauern und Einfriedungen bis zu einer Höhe von insgesamt 2 m, sofern diese nicht unter
Abs. 3 lit. c fallen; […] h) die Errichtung, Aufstellung und Änderung von Flugdächern und
Überdachungen für Terrassen bis 15 m² überdeckte Fläche, […]“

§ 28 Abs 3 TBO 2022: „Weder einer Baubewilligung noch einer Bauanzeige bedürfen: […] c) die Errichtung
und Änderung von Einfriedungen bis zu einer Höhe von insgesamt 1,50 m und von Stützmauern bis zu einer
Höhe von 1 m außer gegenüber Verkehrsflächen; […] f) die Errichtung und Änderung von Geräteschuppen,
Holzschuppen und dergleichen bis zu einer überdeckten Fläche von 15 m² und einer Höhe von 2,80 m,
sofern sie vom betreffenden Bauplatz oder einer Verkehrsfläche aus an zumindest drei Seiten von außen
zugänglich sind; […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssatz Ra 2023/06/0154 (ECLI:AT:VWGH:2023:RA2023060154.L01, zu § 28 Abs 1 und Abs 2 lit b BauO Tir 2022): »Die Aufgabe einer Einfriedung ist, eine Liegenschaft schützend zu umgeben. […] Bei
einer Einfriedung muss die grundsätzliche Eignung gegeben sein, die Liegenschaft nach außen
abzuschließen.« Das Modell setzt voraus, dass das Vorhaben eine Einfriedung in diesem Sinn ist.

## Befunde

* **Geräteschuppen oder Gebäude (`gartenhaus_randfaelle`):** Frei sind nur Schuppen bis 15 m² und 2,80 m,
  die an mindestens drei Seiten von außen zugänglich sind. „Zugänglich“ heißt hier erreichbar, nicht
  offen gebaut: Ein freistehendes, geschlossenes Gartenhaus ist an allen vier Seiten von außen
  zugänglich und bis 15 m² und 2,80 m frei (Anwendung). Ist es an zwei oder mehr Seiten angebaut oder
  zugestellt, ist es in dieser Lesart ein Gebäude und bewilligungspflichtig (Anwendung von Abs 1
  lit a).
* **Einfriedung (`einfriedung_randfaelle`):** Bis 1,50 m frei, aber nicht gegenüber Verkehrsflächen;
  dort und bis 2 m anzeigepflichtig; darüber `none`.
* **Carport (`carport_randfaelle`):** Bis einschließlich 15 m² überdeckter Fläche anzeigepflichtig als
  Flugdach (Abs 2 lit h); darüber `none`. Frei ist ein Carport in Tirol nie (`carport_nie_frei`).

## Nicht modelliert

* Schwimmbecken und Photovoltaik: Das Gesetz nennt nur „mobile offene Schwimmbecken“ (Abs 2 lit c, mit
  Verweis auf § 1 Abs 3 lit n) und regelt die Photovoltaik im Ausnahmenkatalog des § 1 Abs 3, der nicht
  abgefragt wurde. Antwort `none`.
* Schutzzonen und Ortsbild (`schutzzone = true` ergibt `none`), Flugdächer über 15 m² (Gebäude oder
  sonstige bauliche Anlage mit Ermessen nach Abs 1 lit f, `none`), Parkplätze bis 200 m².
* „Außer gegenüber Verkehrsflächen“ in Abs 3 lit c wird auf Einfriedungen bezogen (Anwendung; die
  Stelle ließe auch eine Lesart nur für Stützmauern zu).
* Der Begriff „Gebäude“ (§ 2) für das Gartenhaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 TBO 2022, VwGH Ra 2023/06/0154 | `gartenhaus_randfaelle`, `einfriedung_randfaelle`, `carport_nie_frei`

namespace AustrianLawLean.TBO

open Grundlagen.Bauen

/-- § 28 Abs 3 lit f: Geräteschuppen bis 15 m² überdeckter Fläche und 2,80 m Höhe, an mindestens drei
    Seiten von außen zugänglich (erreichbar; freistehend oder höchstens an einer Seite angebaut, nicht
    „offen“ ohne Wände). -/
def schuppenFrei (flaeche hoehe : Nat) (dreiSeiten : Bool) : Bool :=
  flaeche ≤ qm 15 && hoehe ≤ 280 && dreiSeiten

/-- Was verlangt die Tiroler Bauordnung 2022? `none`: nicht modelliert. -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if l.schutzzone then none else
  match v with
  | .gartenhaus f h _ d => some (if schuppenFrei f h d then .frei else .bewilligung)
  | .schwimmbecken .. => none
  | .photovoltaik _ => none
  | .carport f _ => if f ≤ qm 15 then some .anzeige else none
  | .einfriedung h _ _ =>
      if h ≤ 150 && !l.gegenOeffentlicheFlaeche then some .frei
      else if h ≤ 200 then some .anzeige
      else none

/-- Randfälle beim Gartenhaus im Hausgarten: 15 m² und 2,80 m, an drei Seiten von außen zugänglich, sind
    frei; 1 dm², 1 cm mehr oder ein an zwei Seiten angebautes Häuschen (auch 10 m²) sind
    bewilligungspflichtig. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 15) 280 400 true) Lage.hausgarten = some .frei ∧
    verfahren (.gartenhaus (qm 15 + 1) 280 400 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 15) 281 400 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 400 false) Lage.hausgarten = some .bewilligung := by
  decide

/-- Randfälle bei Einfriedungen: 1,50 m frei, 1,51 m und 2 m anzeigepflichtig, 2,01 m `none`; gegen
    Verkehrsflächen schon 1 m anzeigepflichtig. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 150 30 false) Lage.hausgarten = some .frei ∧
    verfahren (.einfriedung 151 30 false) Lage.hausgarten = some .anzeige ∧
    verfahren (.einfriedung 200 30 false) Lage.hausgarten = some .anzeige ∧
    verfahren (.einfriedung 201 30 false) Lage.hausgarten = none ∧
    verfahren (.einfriedung 100 30 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .anzeige := by
  decide

/-- Randfälle beim Carport: 15 m² anzeigepflichtig, 1 dm² mehr `none` (nicht modelliert). -/
theorem carport_randfaelle :
    verfahren (.carport (qm 15) 250) Lage.hausgarten = some .anzeige ∧
    verfahren (.carport (qm 15 + 1) 250) Lage.hausgarten = none := by
  decide

/-- Ein Carport ist in Tirol nie frei (Modell). -/
theorem carport_nie_frei (f h : Nat) (l : Lage) : verfahren (.carport f h) l ≠ some .frei := by
  simp only [verfahren]
  split <;> simp_all <;> split <;> simp_all

/-- Schwimmbecken und Photovoltaik sind nicht modelliert (`none`), nie „frei“. -/
theorem pool_pv_nicht_modelliert (a b c d : Nat) (p : Photovoltaik) (l : Lage) :
    verfahren (.schwimmbecken a b c d) l = none ∧ verfahren (.photovoltaik p) l = none := by
  simp only [verfahren]
  split <;> simp

end AustrianLawLean.TBO
