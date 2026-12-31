import AustrianLawLean.Grundlagen.Bauen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Baugesetz 1997 (Querschnitt: Gartenhaus, Schwimmbecken, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 23. Dezember 2026. § 16: LBG40020734, § 17: LBG40029791. (Querschnitt:
die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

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

VwGH 27. 9. 2018, Ra 2016/06/0030, Rechtssätze (zu § 16 in der Fassung vor LGBl. Nr. 29/2019):
ECLI:AT:VWGH:2018:RA2016060030.L01: »Allein aus der Größe einer Baulichkeit von rund 8 m2 lässt sich nicht ableiten, dass das baupolizeiliche Interesse der mechanischen Festigkeit und Standsicherheit betroffen ist«.
ECLI:AT:VWGH:2018:RA2016060030.L02: »Die Ansicht, wonach bereits der Umstand der Errichtung eines Gebäudes das baupolizeiliche Interesse des Orts- und Landschaftsbildes berühre, würde jedenfalls der in den Materialien zum Bgld. BauG« zum Ausdruck gebrachten Absicht des
Landesgesetzgebers widersprechen, »welcher in der demonstrativen Aufzählung sonstiger Bauvorhaben, an denen keine baupolizeilichen Interessen bestehen, ausdrücklich etwa Gerätehütten und Gartenhäuschen genannt hat« (Materialien nicht gelesen).
VwGH 17. 12. 2020, Ra 2018/06/0108, ECLI:AT:VWGH:2020:RA2018060108.L02: Ob ein geringfügiges Bauvorhaben
vorliegt, »unterliegt grundsätzlich der einzelfallbezogenen Beurteilung des VwG«.

Abfrage beim VwGH zur Norm „Bgld BauG 1997 §16“ (RIS, 23. 12. 2026): acht Entscheidungen; die übrigen
betreffen das Verfahren oder andere Vorhaben.

## Befunde

* **Mitteilung bis zu den Schwellen (`gartenhaus_randfaelle`, `pool_randfaelle`):** Ein freistehendes
  Gebäude im Bauland oder in der Grünfläche-Hausgärten bis einschließlich 20 m² Brutto-Grundfläche, ein
  Schwimmbecken bis einschließlich 1,8 m durchschnittlicher Tiefe und 50 m² Wasserfläche und eine
  Einfriedung bis einschließlich 2 m sind geringfügig: kein Bauverfahren, aber Mitteilung mindestens
  14 Tage vor Baubeginn (`mitteilungsfrist_tage`). Frei im Sinn von „gar nichts“ ist keines davon.
* **Die Liste gilt nur „vorbehaltlich des Abs. 1“ (`verfahren_stimmt_mit_beurteilung_nein`,
  `verfahrenBeiBeurteilung`):** Aus dem Wortlaut „vorbehaltlich des Abs. 1“ folgt, dass die Mitteilung für die
  Vorhaben der Liste nur gilt, wenn keine baupolizeilichen Interessen wesentlich beeinträchtigt werden. Der Satz
  `verfahren_stimmt_mit_beurteilung_nein` ist ausgewiesen: Er vergleicht nur die beiden Definitionen (beide geben
  die Mitteilung) und beweist die Voraussetzung nicht. Mit dieser Beurteilung als Eingabe (`Wertung`) antwortet
  `verfahrenBeiBeurteilung`, das das Vorhaben nicht liest, auch für größere Bauten: nicht
  beeinträchtigt, Mitteilung; beeinträchtigt, Baubewilligung; offen, keine Antwort (§ 16 Abs 2:
  Feststellung der Behörde im Zweifelsfall).
* **Darüber ehrlich `none` (`ueber_schwelle_none`):** Die Liste des Abs 3 ist nicht abschließend
  („insbesondere“), und „geringfügig“ hängt nach Abs 1 an den baupolizeilichen Interessen. Ein größeres
  Vorhaben ist deshalb in der Regel, aber nicht notwendig, bewilligungspflichtig (§ 17 Abs 1); das
  Modell antwortet nicht „Baubewilligung“, sondern `none`.

## Nicht modelliert

* Das Feld `abstandsflaechenEingehalten` wird nicht ausgewertet. Die `hoehe` der Einfriedung zählt samt
  Sockel (Lesart).
* Photovoltaikanlagen (nicht in der Liste des § 16 Abs 3; `none`), Schutzzonen (`schutzzone = true`
  ergibt `none`).
* Ob ein Carport ein „Bau“ nach Abs 3 Z 3 ist, ist Anwendung dieser Ziffer (unbestimmter Begriff);
  er muss freistehend sein (`Lage.angebaut = false`), sonst und über der Schwelle `none`.
* Die Feststellung der Behörde im Zweifelsfall (§ 16 Abs 2), die „durchschnittliche“ Tiefe (das Modell
  nimmt die `tiefe` des Vorhabens), die Vorschriften der Bauverfahren (§§ 17 ff).
* Sockel bis 1 m (Z 4 erster Teil) als eigenes Vorhaben ohne Einfriedung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17 Bgld. BauG 1997 | `gartenhaus_randfaelle`, `ueber_schwelle_none`, `mitteilungsfrist_tage`

namespace AustrianLawLean.BgldBauG

open Grundlagen.Bauen Grundlagen.Wertung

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
  | .einfriedung h s _ => if h ≤ meter 2 && s ≤ meter 1 then some .mitteilung else none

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

/-- Randfälle beim Carport: 20 m² mitteilungspflichtig, 1 dm² mehr `none`. -/
theorem carport_flaeche_randfaelle :
    verfahren (.carport (qm 20) 250) Lage.hausgarten = some .mitteilung ∧
    verfahren (.carport (qm 20 + 1) 250) Lage.hausgarten = none := by
  decide

/-- Randfälle bei der Einfriedung: 2 m mitteilungspflichtig, 2,01 m `none`. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 200 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren (.einfriedung 201 30 false) Lage.hausgarten = none := by
  decide

/-- Randfälle beim gemauerten Sockel: 1 m mitteilungspflichtig, 1,01 m `none`. -/
theorem einfriedung_mauersockel_randfaelle :
    verfahren (.einfriedung 200 100 false) Lage.hausgarten = some .mitteilung ∧
    verfahren (.einfriedung 200 101 false) Lage.hausgarten = none := by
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

/-- § 16 Abs 1 und 3, § 17 Abs 1 mit ausdrücklicher Beurteilung: `interessen` sagt, ob baupolizeiliche
    Interessen (§ 3) wesentlich beeinträchtigt werden. `ja`: nicht geringfügig, Baubewilligung; `nein`:
    geringfügig, Mitteilung; `offen`: Das Modell antwortet nicht (im Zweifel stellt die Baubehörde fest,
    § 16 Abs 2). Die Beurteilung gilt auch für die Vorhaben der Liste des Abs 3, denn diese gelten nur
    „vorbehaltlich des Abs. 1“. Größe und Widmung sind hier Teil der Beurteilung und entscheiden nicht für
    sich; `none` auch in Schutzzonen (wie `verfahren`).
 -/
def verfahrenBeiBeurteilung (l : Lage) (interessen : Wertung) : Option Verfahren :=
  if l.schutzzone then none else
  match interessen with
  | .ja => some .bewilligung
  | .nein => some .mitteilung
  | .offen => none

/-- Wo `verfahren` eine Antwort hat, ist es die Antwort unter der Beurteilung `nein`. Ausgewiesen: vergleicht nur
    die beiden Definitionen; dass die Liste nur unter dieser Beurteilung gilt, folgt aus dem Wortlaut
    „vorbehaltlich des Abs. 1“, nicht aus diesem Satz. -/
theorem verfahren_stimmt_mit_beurteilung_nein (v : Vorhaben) (l : Lage) (r : Verfahren)
    (h : verfahren v l = some r) : verfahrenBeiBeurteilung l .nein = some r := by
  have hs : l.schutzzone = false := by
    cases hl : l.schutzzone
    · rfl
    · simp [verfahren, hl] at h
  rcases ueber_schwelle_none v l with hn | hm
  · simp [hn] at h
  · rw [hm] at h
    simp [verfahrenBeiBeurteilung, hs, ← h]

/-- Beispiele: Ein Gartenhaus mit 30 m² (über der Schwelle der Liste) ist in `verfahren` offen; unter der
    Beurteilung `nein` genügt die Mitteilung, unter `ja` braucht es die Bewilligung. Auch beim 15-m²-Haus,
    für das `verfahren` die Mitteilung nennt, führt `ja` zur Bewilligung. -/
example :
    verfahren (.gartenhaus (qm 30) 300 700 true) Lage.hausgarten = none ∧
    verfahrenBeiBeurteilung Lage.hausgarten .nein = some .mitteilung ∧
    verfahrenBeiBeurteilung Lage.hausgarten .ja = some .bewilligung ∧
    verfahrenBeiBeurteilung Lage.hausgarten .offen = none ∧
    verfahren (.gartenhaus (qm 15) 250 400 true) Lage.hausgarten = some .mitteilung := by
  decide

/-- Anwendung von `verfahren_stimmt_mit_beurteilung_nein` auf das 20-m²-Gartenhaus. -/
example : verfahrenBeiBeurteilung Lage.hausgarten .nein = some .mitteilung :=
  verfahren_stimmt_mit_beurteilung_nein (.gartenhaus (qm 20) 300 500 true) _ _ gartenhaus_randfaelle.1

end AustrianLawLean.BgldBauG
