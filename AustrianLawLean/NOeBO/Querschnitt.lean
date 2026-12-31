import AustrianLawLean.Grundlagen.Bauen

/-!
# NÖ Bauordnung 2014 (Querschnitt: Gartenhaus, Schwimmbecken, Photovoltaik, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 14: LNO40085452, § 15: LNO40085453,
§ 17: LNO40085455. (Querschnitt: die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

§ 14 NÖ BO: „Soweit diese nicht unter § 15 fallen, bedürfen nachstehende Vorhaben einer
Baubewilligung : 1. Neu- und Zubauten von Gebäuden; 2. die Errichtung von baulichen Anlagen; […]“

§ 15 NÖ BO: „Nachstehende Vorhaben bedürfen einer Baubewilligung im vereinfachten Verfahren : […]
8. die Aufstellung einer Photovoltaikanlage mit einer Engpassleistung von mehr als 100 kW
(ausgenommen auf Bauwerken) im Grünland im Hinblick auf die Übereinstimmung mit dem
Flächenwidmungsplan; 9. die Errichtung eines eigenständigen Bauwerks mit einer überbauten Fläche von
jeweils nicht mehr als 10 m² und einer Höhe von nicht mehr als 3 m; 10. die Errichtung einer
Einfriedung mit einer Höhe von nicht mehr als 3 m oder einer oberirdischen baulichen Anlage, deren
Verwendung der eines Gebäudes gleicht, mit einer überbauten Fläche von jeweils nicht mehr als 50 m²
und einer Höhe von nicht mehr als 3 m; […] 13. Vorhaben in Schutzzonen und erhaltungswürdigen
Altortgebieten sowie in Gebieten, in denen zu diesem Zweck eine Bausperre gilt (§ 30 Abs. 2 Z 1 und
2 sowie § 35 des NÖ Raumordnungsgesetzes 2014, LGBl. Nr. 3/2015 in der geltenden Fassung): […] b) an
von allgemein zugänglichen Bereichen einsehbaren Flächen und Gebäudeteilen jeweils im Hinblick auf
den Schutz des Ortsbildes (§ 56) aa) die Aufstellung und der Austausch von thermischen
Solaranlagen, Photovoltaikanlagen und Wärmepumpen oder deren Anbringung an Bauwerken;“

§ 17 NÖ BO: „Bewilligungs - und meldefreie Vorhaben sind jedenfalls: […] 2. die Herstellung von
Schwimmteichen, Naturpools und Gartenteichen mit natürlicher Randgestaltung ohne Veränderung des
umliegenden Geländes mit einer Wasserfläche von nicht mehr als 200 m², die Auf- oder Herstellung von
Schwimmbecken und sonstigen Wasserbecken und -behältern (Zisternen und dgl.) mit einem
Fassungsvermögen von nicht mehr als 50 m 3 inklusive der erforderlichen technischen Anlagen und
Schächte, […] 8. die Aufstellung jeweils einer Gartenhütte und eines Gewächshauses mit einer
überbauten Fläche von jeweils nicht mehr als 10 m² und einer Höhe von nicht mehr als 3 m außerhalb von
Schutzzonen und außerhalb des vorderen Bauwichs bei Wohngebäuden pro Wohnung mit zugeordneter
Gartenfläche, ausgenommen im Bauland-Sondergebiet; […] 14. die Aufstellung von Photovoltaikanlagen
oder deren Anbringung auf Bauwerken, soweit sie nicht § 15 Z 8 oder Z 13 lit. b sublit. aa
unterliegen, […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssatz Ra 2026/05/0083 (ECLI:AT:VWGH:2026:RA2026050083.L01, zu §§ 14 bis 17 BauO NÖ 2014): »Die Frage, ob ein Bauvorhaben bewilligungspflichtig, anzeigepflichtig oder auch bewilligungsfrei ist,
unterliegt grundsätzlich der einzelfallbezogenen Beurteilung des VwG; […]«. Das Modell liefert daher
für die Grenzwerte nur die Tatbestandsprüfung und lässt unbestimmte Begriffe (Schutzzone,
Einsehbarkeit) als Parameter offen. Weitere Treffer zu § 17 (etwa Ra 2024/05/0161 zu „Spiel- und
Sportgeräten“, Z 9) betreffen nicht die modellierten Vorhaben.

## Befunde

* **Gartenhütte (`gartenhaus_randfaelle`):** Frei sind in Niederösterreich genau 10 m² und genau 3 m
  („nicht mehr als“, also `≤`), jedoch nur außerhalb von Schutzzonen und des vorderen Bauwichs, nicht
  im Bauland-Sondergebiet und nur „jeweils eine“ je Wohnung. Wo die Freistellung fehlt, bleibt
  bis 10 m² und 3 m das vereinfachte Verfahren (§ 15 Z 9), darüber die Baubewilligung (`gartenhaus_nie_anzeige`).
* **Schwimmbecken (`pool_randfaelle`):** Bis einschließlich 50 m³ Fassungsvermögen frei, darüber
  Baubewilligung; die Schutzzone spielt bei Becken keine Rolle.
* **Photovoltaik (`pv_nie_bewilligung`):** Eine Photovoltaikanlage ist in Niederösterreich
  baurechtlich frei, außer in der Schutzzone und im Bausperregebiet, wenn sie einsehbar ist, und im Grünland als
  Freiflächenanlage über 100 kW: dann vereinfachtes Verfahren (`pv_schutzzone_einsehbar`). Die
  ordentliche Baubewilligung ist nie nötig.
* **Einfriedung (`einfriedung_nie_frei`, `einfriedung_randfaelle`):** Anders als in Wien ist eine
  Einfriedung hier nie frei,
  sondern bis 3 m im vereinfachten Verfahren bewilligungspflichtig.

## Nicht modelliert

* Carport und Stellplatz: § 15 Z 3 betrifft die Verwendung eines Grundstücks als Stellplatz, nicht die
  Errichtung eines Bauwerks; ob ein Carport ein Gebäude, eine gebäudegleiche Anlage oder ein
  eigenständiges Bauwerk ist, hängt von den Begriffsbestimmungen (§ 4) ab. Antwort `none`.
* Schwimmteiche und Naturpools (§ 17 Z 2 erster Halbsatz), Gewächshäuser, Batteriespeicher,
  Windkraft, Wärmepumpen und Meldepflichten nach § 16.
* Photovoltaik im Grünland: modelliert ist nur die Freiflächenanlage über 100 kW (§ 15 Z 8,
  `pvGruenlandGross`); auf Bauwerken ist sie davon ausgenommen und folgt § 17 Z 14. Die Höhe von
  Schwimmbeckenabdeckungen ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15, 17 NÖ BO 2014, VwGH Ra 2026/05/0083 | `gartenhaus_randfaelle`, `pv_nie_bewilligung`, `einfriedung_nie_frei`

namespace AustrianLawLean.NOeBO

open Grundlagen.Bauen

/-- § 17 Z 8: eine Gartenhütte bis 10 m² und 3 m Höhe, außerhalb von Schutzzonen und des vorderen
    Bauwichs, nicht im Bauland-Sondergebiet, „jeweils eine“ pro Wohnung. -/
def gartenhuetteFrei (grundflaeche hoehe : Nat) (l : Lage) : Bool :=
  grundflaeche ≤ qm 10 && hoehe ≤ meter 3 && !l.schutzzone && !l.vordererBauwich &&
    l.widmung != .baulandSondergebiet && !l.erleichterungSchonGenutzt

/-- § 15 Z 13 lit b sublit aa: Photovoltaik in Schutzzonen, erhaltungswürdigen Altortgebieten und
    Gebieten mit Bausperre zum Schutz des Ortsbildes auf einsehbaren Flächen. -/
def pvOrtsbild (l : Lage) : Bool := (l.schutzzone || l.bausperre) && l.einsehbar

/-- § 15 Z 8: Freiflächen-Photovoltaik mit mehr als 100 kW im Grünland, nicht auf Bauwerken. -/
def pvGruenlandGross (p : Photovoltaik) (l : Lage) : Bool :=
  l.widmung == .gruenland && !p.aufBauwerk && kilowatt 100 < p.leistung

/-- Was verlangt die NÖ Bauordnung 2014 für das Vorhaben? Gartenhaus: § 17 Z 8 (frei), § 15 Z 9
    (vereinfacht), sonst § 14 Z 1 und 2. Schwimmbecken: § 17 Z 2, sonst § 14 Z 2. Photovoltaik:
    § 15 Z 8 und Z 13, sonst § 17 Z 14. Einfriedung: § 15 Z 10, sonst § 14 Z 2. Carport: `none`. -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  match v with
  | .gartenhaus f h _ _ =>
      if gartenhuetteFrei f h l then some .frei
      else if f ≤ qm 10 && h ≤ meter 3 then some .bewilligungVereinfacht
      else some .bewilligung
  | .schwimmbecken vol _ _ _ => some (if vol ≤ kubikmeter 50 then .frei else .bewilligung)
  | .photovoltaik p =>
      if pvGruenlandGross p l || pvOrtsbild l then some .bewilligungVereinfacht else some .frei
  | .carport _ _ => none
  | .einfriedung h _ _ => some (if h ≤ meter 3 then .bewilligungVereinfacht else .bewilligung)

/-- Randfälle der Gartenhütte im Hausgarten: genau 10 m² und 3 m sind frei; darüber gibt es keine
    Freistellung (11 m² mit 2,5 m: Baubewilligung); in der Schutzzone, im vorderen Bauwich oder bei
    schon genutzter Erleichterung bleibt das vereinfachte Verfahren. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 10) 300 300 true) Lage.hausgarten = some .frei ∧
    verfahren (.gartenhaus (qm 10 + 1) 250 300 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 301 300 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 300 true) { Lage.hausgarten with schutzzone := true }
      = some .bewilligungVereinfacht ∧
    verfahren (.gartenhaus (qm 10) 250 300 true) { Lage.hausgarten with vordererBauwich := true }
      = some .bewilligungVereinfacht ∧
    verfahren (.gartenhaus (qm 10) 250 300 true)
      { Lage.hausgarten with widmung := .baulandSondergebiet } = some .bewilligungVereinfacht ∧
    verfahren (.gartenhaus (qm 10) 250 300 true)
      { Lage.hausgarten with erleichterungSchonGenutzt := true } = some .bewilligungVereinfacht := by
  decide

/-- Das Gartenhaus wird in Niederösterreich nie angezeigt oder mitgeteilt: frei, vereinfachtes
    Verfahren oder Baubewilligung. -/
theorem gartenhaus_nie_anzeige (f h a : Nat) (d : Bool) (l : Lage) :
    verfahren (.gartenhaus f h a d) l = some .frei ∨
    verfahren (.gartenhaus f h a d) l = some .bewilligungVereinfacht ∨
    verfahren (.gartenhaus f h a d) l = some .bewilligung := by
  simp only [verfahren]
  by_cases h1 : gartenhuetteFrei f h l = true
  · simp [h1]
  · by_cases h2 : (decide (f ≤ qm 10) && decide (h ≤ meter 3)) = true <;> simp_all

/-- Randfälle beim Schwimmbecken: genau 50 m³ frei, 1 Liter mehr Baubewilligung. -/
theorem pool_randfaelle :
    verfahren (.schwimmbecken (kubikmeter 50) (qm 20) 140 0) Lage.hausgarten = some .frei ∧
    verfahren (.schwimmbecken (kubikmeter 50 + 1) (qm 20) 140 0) Lage.hausgarten
      = some .bewilligung ∧
    verfahren (.schwimmbecken (kubikmeter 50) (qm 20) 140 0)
      { Lage.hausgarten with schutzzone := true } = some .frei := by
  decide

/-- Eine Photovoltaikanlage braucht in Niederösterreich nie die ordentliche Baubewilligung, wie groß
    sie auch ist: sie ist frei oder (im Grünland über 100 kW, in der einsehbaren Schutzzone)
    im vereinfachten Verfahren zu bewilligen. -/
theorem pv_nie_bewilligung (p : Photovoltaik) (l : Lage) :
    verfahren (.photovoltaik p) l ≠ some .bewilligung := by
  simp [verfahren]
  split <;> simp

/-- Photovoltaik in der Schutzzone: einsehbar ergibt das vereinfachte Verfahren, nicht einsehbar ist sie
    frei; im Grünland ist die Grenze genau 100 kW (nicht auf Bauwerken). -/
theorem pv_schutzzone_einsehbar :
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with schutzzone := true, einsehbar := true } = some .bewilligungVereinfacht ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with schutzzone := true, einsehbar := false } = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 100, false, 300, false⟩)
      { Lage.hausgarten with widmung := .gruenland } = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 100 + 1, false, 300, false⟩)
      { Lage.hausgarten with widmung := .gruenland } = some .bewilligungVereinfacht ∧
    verfahren (.photovoltaik ⟨kilowatt 15, true, 100, true⟩) Lage.hausgarten = some .frei := by
  decide

/-- Im Gebiet mit Bausperre (§ 15 Z 13) ist die einsehbare Photovoltaikanlage wie in der Schutzzone im
    vereinfachten Verfahren zu bewilligen, die nicht einsehbare frei. -/
theorem pv_bausperre :
    verfahren (.photovoltaik ⟨kilowatt 8, true, 100, true⟩)
      { Lage.hausgarten with bausperre := true, einsehbar := true } = some .bewilligungVereinfacht ∧
    verfahren (.photovoltaik ⟨kilowatt 8, true, 100, true⟩)
      { Lage.hausgarten with bausperre := true, einsehbar := false } = some .frei := by
  decide

/-- Eine Einfriedung ist in Niederösterreich nie frei, wie niedrig sie auch ist. -/
theorem einfriedung_nie_frei (h s : Nat) (m : Bool) (l : Lage) :
    verfahren (.einfriedung h s m) l ≠ some .frei := by
  simp only [verfahren]
  split <;> simp

/-- Randfälle der Einfriedung: genau 3 m vereinfachtes Verfahren, darüber Baubewilligung; niedrig ist
    sie nie frei. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 300 30 false) Lage.hausgarten = some .bewilligungVereinfacht ∧
    verfahren (.einfriedung 301 30 false) Lage.hausgarten = some .bewilligung ∧
    verfahren (.einfriedung 100 30 false) Lage.hausgarten = some .bewilligungVereinfacht := by
  decide

/-- Carport: nicht modelliert, also `none` und nicht „frei“. -/
theorem carport_nicht_modelliert (f h : Nat) (l : Lage) : verfahren (.carport f h) l = none := by
  rfl

end AustrianLawLean.NOeBO
