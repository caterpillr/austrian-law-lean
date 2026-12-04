import AustrianLawLean.Grundlagen.Bauen

/-!
# Burgenländisches Baugesetz 1997 (Querschnitt: Gartenhaus, Schwimmbecken, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 16: LBG40020734, § 17: LBG40029791. (Querschnitt:
die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

§ 16 Abs 1 Bgld. BauG: „Maßnahmen zur Erhaltung, Instandsetzung oder Verbesserung von Bauten und
Bauteilen sowie sonstige Bauvorhaben, bei welchen baupolizeiliche Interessen (§ 3) nicht wesentlich
beeinträchtigt werden, bedürfen keines Bauverfahrens, sind aber der Baubehörde vom Bauwerber spätestens
14 Tage vor Baubeginn gemeinsam mit den zur Beurteilung notwendigen Unterlagen schriftlich
mitzuteilen.“

§ 16 Abs 3 Bgld. BauG: „Als geringfügige Bauvorhaben gelten vorbehaltlich des Abs. 1 insbesondere […]
2. Schwimm- und Wasserbecken bis zu einer durchschnittlichen Tiefe von 1,8 m und einer Wasserfläche bis
50 m², 3. freistehende Bauten und Gebäude im Bauland sowie in der Widmungsart „Grünfläche-Hausgärten“
bis zu einer Brutto-Grundfläche bis 20 m², 4. Sockel bis 1 m sowie Einfriedungen bis 2 m Höhe, […]“

§ 17 Abs 1 Bgld. BauG: „Für Bauvorhaben sowie Verwendungszweckänderungen, sofern sie nicht geringfügig
sind (§ 16), ist vor Baubeginn bei der Baubehörde nach Maßgabe der folgenden Absätze um Baubewilligung
anzusuchen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur "Bgld BauG 1997 §16" --gericht Vwgh`): 12 Treffer, der erste
(Ra 2020/06/0253, ECLI:AT:VWGH:2023:RA2020060253.L01, zu §§ 16 und 17) betrifft Verfahrensfragen und
wurde nicht ausgewertet. Es wird keine Rechtsprechung übernommen.

## Befunde

* **Mitteilung bis zu den Schwellen (`gartenhaus_randfaelle`, `pool_randfaelle`):** Ein freistehendes
  Gebäude im Bauland oder in der Grünfläche-Hausgärten bis einschließlich 20 m² Brutto-Grundfläche, ein
  Schwimmbecken bis einschließlich 1,8 m durchschnittlicher Tiefe und 50 m² Wasserfläche und eine
  Einfriedung bis einschließlich 2 m sind geringfügig: kein Bauverfahren, aber Mitteilung mindestens
  14 Tage vor Baubeginn (`mitteilungsfrist_tage`). Frei im Sinn von „gar nichts“ ist keines davon.
* **Darüber ehrlich `none` (`ueber_schwelle_none`):** Die Liste des Abs 3 ist nicht abschließend
  („insbesondere“), und „geringfügig“ hängt nach Abs 1 an den baupolizeilichen Interessen. Ein größeres
  Vorhaben ist deshalb in der Regel, aber nicht notwendig, bewilligungspflichtig (§ 17 Abs 1); das
  Modell antwortet nicht „Baubewilligung“, sondern `none`.

## Nicht modelliert

* Das Feld `abstandsflaechenEingehalten` wird nicht ausgewertet; der Sockel (`sockelhoehe`, Z 4
  erster Teil: Sockel bis 1 m) wird nicht ausgewertet: Das Modell nimmt die Einfriedung samt Sockel
  als Einfriedung bis 2 m Höhe.
* Photovoltaikanlagen (nicht in der Liste des § 16 Abs 3; `none`), Schutzzonen (`schutzzone = true`
  ergibt `none`).
* Ob ein Carport ein „Bau“ nach Abs 3 Z 3 ist, ist Anwendung dieser Ziffer (unbestimmter Begriff);
  er muss freistehend sein (`Lage.angebaut = false`), sonst und über der Schwelle `none`.
* Die Feststellung der Behörde im Zweifelsfall (§ 16 Abs 2), die „durchschnittliche“ Tiefe (das Modell
  nimmt die `tiefe` des Vorhabens), die Vorschriften der Bauverfahren (§§ 17 ff).
* Sockel bis 1 m (Z 4 erster Teil) als eigenes Vorhaben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldBauG

open Grundlagen.Bauen

/-- § 16 Abs 1: Die Mitteilung ist spätestens 14 Tage vor Baubeginn zu erstatten. -/
def mitteilungsfristTage : Nat := 14

/-- Gebäude im Bauland oder in der Grünfläche-Hausgärten: gilt § 16 Abs 3 Z 3 für die Widmung? -/
def widmungOk (w : Widmung) : Bool := w.istBauland || w == .gruenflaecheHausgarten

/-- Was verlangt das Burgenländische Baugesetz 1997? `none`: nicht modelliert, auch alles über den
    Schwellen der Beispielliste des § 16 Abs 3. -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if l.schutzzone then none else
  match v with
  | .gartenhaus f _ _ _ =>
      if widmungOk l.widmung && f ≤ qm 20 && !l.angebaut then some .mitteilung else none
  | .schwimmbecken _ w t _ => if t ≤ 180 && w ≤ qm 50 then some .mitteilung else none
  | .photovoltaik _ => none
  | .carport f _ =>
      if widmungOk l.widmung && f ≤ qm 20 && !l.angebaut then some .mitteilung else none
  | .einfriedung h _ _ => if h ≤ meter 2 then some .mitteilung else none

/-- Randfälle beim Gartenhaus im Hausgarten: 20 m² mitteilungspflichtig, 1 dm² mehr `none`; in der
    Grünfläche-Hausgärten wie im Bauland, im Grünland `none`. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 20) 300 500 true) Lage.hausgarten = some .mitteilung ∧
    verfahren (.gartenhaus (qm 20 + 1) 300 500 true) Lage.hausgarten = none ∧
    verfahren (.gartenhaus (qm 10) 250 400 true)
      { Lage.hausgarten with widmung := .gruenflaecheHausgarten } = some .mitteilung ∧
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with widmung := .gruenland }
      = none := by
  decide

/-- Randfälle beim Schwimmbecken (die Tiefe ist die durchschnittliche): 1,8 m und 50 m²
    mitteilungspflichtig, 1,81 m oder 1 dm² mehr `none`. Der Rauminhalt allein entscheidet nichts. -/
theorem pool_randfaelle :
    verfahren (.schwimmbecken (kubikmeter 90) (qm 50) 180 0) Lage.hausgarten = some .mitteilung ∧
    verfahren (.schwimmbecken (kubikmeter 90) (qm 50) 181 0) Lage.hausgarten = none ∧
    verfahren (.schwimmbecken (kubikmeter 90) (qm 50 + 1) 180 0) Lage.hausgarten = none ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 150 0) Lage.hausgarten = some .mitteilung := by
  decide

/-- Z 3 nennt nur „freistehende“ Bauten: Ein an das Haus angebauter Carport oder ein angebautes
    Gartenhaus mit 15 m² ist nicht erfasst (`none`). -/
theorem angebaut_none :
    verfahren (.carport (qm 15) 250) Lage.hausgarten = some .mitteilung ∧
    verfahren (.carport (qm 15) 250) { Lage.hausgarten with angebaut := true } = none ∧
    verfahren (.gartenhaus (qm 15) 250 400 true) { Lage.hausgarten with angebaut := true } = none := by
  decide

/-- Randfälle bei der Einfriedung: 2 m mitteilungspflichtig, 2,01 m `none`. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 200 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren (.einfriedung 201 30 false) Lage.hausgarten = none := by
  decide

/-- Das Burgenland kennt für diese Vorhaben in diesem Querschnitt nie ein „frei“ und nie eine
    Baubewilligung: nur Mitteilung oder `none`. -/
theorem ueber_schwelle_none (v : Vorhaben) (l : Lage) :
    verfahren v l = none ∨ verfahren v l = some .mitteilung := by
  unfold verfahren
  split
  · simp
  · cases v <;> dsimp only <;> (try split) <;> simp

/-- Die Mitteilung ist 14 Tage vor Baubeginn zu erstatten (§ 16 Abs 1). -/
theorem mitteilungsfrist_tage : mitteilungsfristTage = 14 := rfl

end AustrianLawLean.BgldBauG
