import AustrianLawLean.Grundlagen.Bauen

/-!
# Oö. Bauordnung 1994 (Querschnitt: Gartenhaus, Schwimmbecken, Photovoltaik, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 24: LOO40027091, § 25: LOO40025038,
§ 26: LOO40025040. (Querschnitt: die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

§ 24 Abs 1 Oö. BauO: „Folgende Bauvorhaben bedürfen einer Bewilligung der Baubehörde
(Baubewilligung), soweit die §§ 24a, 25 und 26 nichts anderes bestimmen: 1. der Neu-, Zu- oder Umbau
von Gebäuden; […]“

§ 25 Abs 1 Oö. BauO: „Weiters sind folgende Bauvorhaben der Baubehörde vor Beginn der Bauausführung
anzuzeigen (Bauanzeige), soweit die §§ 24a und 26 nichts anderes bestimmen: […] 6. die Herstellung
von Schwimm- oder Löschteichen sowie Schwimm- und sonstigen Wasserbecken mit einer Tiefe von mehr als
1,50 Meter oder mit einer Wasserfläche von mehr als 50 m²; […] 9. die Errichtung oder wesentliche
(umbaugleiche) Änderung von nicht Wohnzwecken dienenden eingeschossigen Gebäuden mit einer bebauten
Fläche bis zu 35 m²; […] 9b. die Errichtung oder wesentliche (umbaugleiche) Änderung von freistehenden
oder angebauten Schutzdächern mit einer bebauten Fläche bis zu 50 m², auch wenn sie als Abstellplätze
für Kraftfahrzeuge verwendet werden; […] 14. Stützmauern und freistehende Mauern mit einer Höhe von
mehr als 1,50 Meter über dem jeweils tiefer gelegenen Gelände, sowie Stützmauern mit einer
aufgesetzten Einfriedung oder Absturzsicherung mit einer Gesamthöhe von mehr als 2,50 Meter über dem
jeweils tiefer gelegenen Gelände; […]“

§ 26 Oö. BauO: „Weder einer Baubewilligung noch einer Bauanzeige bedürfen die in den §§ 24 bis 25
nicht angeführten Bauvorhaben; dies gilt insbesondere für […] 4. Stützmauern und freistehende Mauern
bis zu einer Höhe von 1,50 Meter über dem jeweils tiefer gelegenen Gelände; Einfriedungen, soweit sie
nicht unter § 25 Abs. 1 Z 14 fallen; Wild- und Weidezäune; […] 7. Schwimm- oder Löschteiche sowie
Schwimm- und sonstige Wasserbecken mit einer Tiefe bis zu 1,50 Meter und mit einer Wasserfläche bis
zu 50 m²; […] 11. nicht Wohnzwecken dienende ebenerdige, eingeschossige und freistehende Gebäude bzw.
Schutzdächer, jeweils mit einer bebauten Fläche bis zu 15 m², soweit sie nach dem Flächenwidmungsplan
im Bauland liegen und entsprechend den für sie geltenden bau- bzw. raumordnungsrechtlichen
Bestimmungen, insbesondere jenen des Flächenwidmungs- bzw. Bebauungsplans, ausgeführt werden; […]
15. gemäß dem Oö. Elektrizitätswirtschafts- und -organisationsgesetz 2006 nicht bewilligungspflichtige
Photovoltaikanlagen sowie thermische Solaranlagen, a) soweit sie frei stehen und ihre Höhe mehr als
2 m über dem künftigen Gelände beträgt oder b) soweit sie an baulichen Anlagen angebracht werden und
die Oberfläche der baulichen Anlage um mehr als 1,5 m überragen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur "BauO OÖ 1994 §26" --gericht Vwgh`): 24 Treffer, die ersten
(etwa Ra 2023/05/0044, ECLI:AT:VWGH:2026:RA2023050044.L03, zu §§ 24 bis 26, und Ra 2019/05/0016 zu
§ 26 Z 3) betreffen Einzelfragen des Verfahrens und nicht die hier modellierten Schwellenwerte; sie wurden
nicht ausgewertet. Es wird keine Rechtsprechung übernommen.

## Befunde

* **Geschoße (`gartenhaus_geschoss_randfaelle`):** Mit Obergeschoß oder Keller ist auch ein kleines
  Häuschen bewilligungspflichtig; steht es nicht zu ebener Erde, ist es nicht frei.
* **Drei Stufen beim Gartenhaus (`gartenhaus_randfaelle`):** Ein nicht Wohnzwecken dienendes,
  ebenerdiges, eingeschossiges, freistehendes Gartenhaus im Bauland ist bis einschließlich 15 m² frei
  (§ 26 Z 11), bis einschließlich 35 m² anzeigepflichtig (§ 25 Z 9) und darüber bewilligungspflichtig
  (§ 24 Abs 1 Z 1). Auf die Höhe kommt es bei diesen Grenzen nicht an.
* **Pool (`pool_volumen_egal`, `pool_randfaelle`):** Maßgeblich sind Tiefe (höchstens 1,50 m) und
  Wasserfläche (höchstens 50 m²), nicht der Rauminhalt. Ein 40 m³ großes Becken kann daher frei sein
  (1,40 m tief, 28 m²) oder anzeigepflichtig (1,60 m tief). Frei ist die Anlage nur, wenn beide Grenzen
  eingehalten sind.
* **Carport (`carport_randfaelle`, `angebaut_nicht_frei`):** Zwei Stufen und dann offen: freistehend bis
  einschließlich 15 m² frei, bis 50 m² anzeigepflichtig (§ 25 Z 9b), darüber ist die Einordnung offen
  (`none`). Ein an das Haus angebauter Carport ist auch bei 15 m² nicht frei, sondern anzeigepflichtig.
* **Photovoltaik (`pv_ohne_elektrorecht_frei`):** Die Bauordnung verlangt bei Photovoltaik nichts, die
  Größe spielt keine Rolle; mit elektrizitätsrechtlicher Bewilligungspflicht antwortet das Modell
  `none`, weil dort das Elektrizitätsrecht entscheidet.
* **Einfriedung (`einfriedung_randfaelle`):** Zäune und Hecken sind immer frei; Mauern genau bis
  1,50 m, darüber anzeigepflichtig.

## Nicht modelliert

* Schutzzonen und Ortsbild: Die Bauordnung kennt kein Gegenstück zur Schutzzone in diesen
  Bestimmungen (§ 24 Abs 1 Z 2 stellt auf das Orts- und Landschaftsbild ab); bei `schutzzone = true`
  antwortet das Modell `none`.
* Schutzdächer über 50 m² (Gebäude nach § 24 Abs 1 Z 1 oder sonstiges Bauwerk nach Z 2: unbestimmter
  Begriff, `none`), Wohnzwecke, Verordnungen nach § 24 Abs 2, Nachbarzustimmung.
* Die Annahmen aus `Grundlagen.Bauen.Vorhaben` (Gartenhaus nicht Wohnzwecken dienend). Ein Keller zählt
  als weiteres Geschoß (Lesart). Der Einhaltung der bau- und raumordnungsrechtlichen Bestimmungen
  (§ 26 Z 11) entspricht das Feld `abstandsflaechenEingehalten`.
* Einfriedungen auf Stützmauern (§ 25 Abs 1 Z 14 zweiter Halbsatz), Stützmauern, Ladestationen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25, 26 Oö. BauO 1994 | `gartenhaus_randfaelle`, `pool_volumen_egal`, `carport_randfaelle`

namespace AustrianLawLean.OoeBauO

open Grundlagen.Bauen

/-- § 26 Z 11: nicht Wohnzwecken dienende ebenerdige, eingeschossige, freistehende Gebäude oder
    Schutzdächer bis 15 m² bebauter Fläche im Bauland, die den bau- und raumordnungsrechtlichen
    Bestimmungen entsprechen. „Freistehend“ ist `Lage.angebaut = false`; angebaute Bauten fallen
    nicht unter Z 11 (§ 25 Abs 1 Z 9 und Z 9b nennen dagegen auch angebaute Schutzdächer). -/
def kleinbauFrei (flaeche : Nat) (l : Lage) : Bool :=
  flaeche ≤ qm 15 && l.widmung.istBauland && l.abstandsflaechenEingehalten && !l.angebaut &&
    l.eingeschossig && l.ebenerdig

/-- § 26 Z 7 und § 25 Abs 1 Z 6: Wasserbecken mit Tiefe bis 1,50 m und Wasserfläche bis 50 m² sind
    frei, sonst anzeigepflichtig. -/
def beckenFrei (wasserflaeche tiefe : Nat) : Bool := tiefe ≤ 150 && wasserflaeche ≤ qm 50

/-- Was verlangt die Oö. Bauordnung 1994 für das Vorhaben? `none`: nicht modelliert (Schutzzone,
    Photovoltaik mit Elektrizitätsrecht, Schutzdach über 50 m²). -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if l.schutzzone then none else
  match v with
  | .gartenhaus f _ _ _ =>
      if kleinbauFrei f l then some .frei
      else if f ≤ qm 35 && l.eingeschossig then some .anzeige
      else some .bewilligung
  | .schwimmbecken _ w t _ => some (if beckenFrei w t then .frei else .anzeige)
  | .photovoltaik _ => if l.elektrizitaetsrecht then none else some .frei
  | .carport f _ =>
      if kleinbauFrei f l then some .frei
      else if f ≤ qm 50 then some .anzeige
      else none
  | .einfriedung h _ m => some (if m && meter 1 + 50 < h then .anzeige else .frei)

/-- Randfälle beim Gartenhaus im Hausgarten: 15 m² frei, 15 m² und 1 dm² sowie 35 m² anzeigepflichtig,
    35 m² und 1 dm² bewilligungspflichtig; im Grünland schon das 10-m²-Häuschen anzeigepflichtig. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 15) 250 400 true) Lage.hausgarten = some .frei ∧
    verfahren (.gartenhaus (qm 15 + 1) 250 400 true) Lage.hausgarten = some .anzeige ∧
    verfahren (.gartenhaus (qm 35) 250 400 true) Lage.hausgarten = some .anzeige ∧
    verfahren (.gartenhaus (qm 35 + 1) 250 400 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with widmung := .gruenland }
      = some .anzeige := by
  decide

/-- Beim Schwimmbecken spielt der Rauminhalt keine Rolle (nur Tiefe und Wasserfläche). -/
theorem pool_volumen_egal (vol vol' w t h : Nat) (l : Lage) :
    verfahren (.schwimmbecken vol w t h) l = verfahren (.schwimmbecken vol' w t h) l := by
  simp [verfahren]

/-- Randfälle beim Schwimmbecken: 1,50 m tief und 50 m² sind frei; 1,51 m Tiefe oder 1 dm² mehr
    Wasserfläche machen es anzeigepflichtig. Ein 40-m³-Becken ist 1,40 m tief frei, 1,60 m tief
    anzeigepflichtig. -/
theorem pool_randfaelle :
    verfahren (.schwimmbecken (kubikmeter 75) (qm 50) 150 0) Lage.hausgarten = some .frei ∧
    verfahren (.schwimmbecken (kubikmeter 75) (qm 50) 151 0) Lage.hausgarten = some .anzeige ∧
    verfahren (.schwimmbecken (kubikmeter 75) (qm 50 + 1) 150 0) Lage.hausgarten = some .anzeige ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 28) 140 0) Lage.hausgarten = some .frei ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 25) 160 0) Lage.hausgarten = some .anzeige := by
  decide

/-- Photovoltaik: ohne elektrizitätsrechtliche Pflicht frei, gleich welche Größe; mit dieser Pflicht
    weiß das Modell es nicht. -/
theorem pv_ohne_elektrorecht_frei (p : Photovoltaik) (l : Lage) (hs : l.schutzzone = false)
    (he : l.elektrizitaetsrecht = false) : verfahren (.photovoltaik p) l = some .frei := by
  simp [verfahren, hs, he]

/-- Mit elektrizitätsrechtlicher Pflicht und in der Schutzzone ehrlich `none`. -/
theorem pv_elektrorecht_none :
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with elektrizitaetsrecht := true } = none ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with schutzzone := true } = none := by
  decide

/-- Ein Häuschen mit Obergeschoß oder Keller ist auch bei 10 m² bewilligungspflichtig (§ 24 Abs 1 Z 1),
    ein angehobenes eingeschossiges ist anzeigepflichtig statt frei (§ 25 Abs 1 Z 9, § 26 Z 11). -/
theorem gartenhaus_geschoss_randfaelle :
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with eingeschossig := false }
      = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with ebenerdig := false }
      = some .anzeige := by
  decide

/-- Randfälle beim Carport (Schutzdach): 15 m² frei, 50 m² anzeigepflichtig, darüber `none`. -/
theorem carport_randfaelle :
    verfahren (.carport (qm 15) 250) Lage.hausgarten = some .frei ∧
    verfahren (.carport (qm 15 + 1) 250) Lage.hausgarten = some .anzeige ∧
    verfahren (.carport (qm 50) 250) Lage.hausgarten = some .anzeige ∧
    verfahren (.carport (qm 50 + 1) 250) Lage.hausgarten = none := by
  decide

/-- Angebaute Bauten sind nicht „freistehend“ im Sinn des § 26 Z 11: Ein angebauter Carport oder ein
    angebautes Gartenhaus mit 15 m² ist anzeigepflichtig statt frei (§ 25 Abs 1 Z 9b und Z 9). -/
theorem angebaut_nicht_frei :
    verfahren (.carport (qm 15) 250) { Lage.hausgarten with angebaut := true } = some .anzeige ∧
    verfahren (.gartenhaus (qm 15) 250 400 true) { Lage.hausgarten with angebaut := true }
      = some .anzeige := by
  decide

/-- Randfälle bei Einfriedungen: Mauern bis 1,50 m frei, 1,51 m anzeigepflichtig; ein 2-m-Zaun frei. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 150 30 true) Lage.hausgarten = some .frei ∧
    verfahren (.einfriedung 151 30 true) Lage.hausgarten = some .anzeige ∧
    verfahren (.einfriedung 200 30 false) Lage.hausgarten = some .frei := by
  decide

end AustrianLawLean.OoeBauO
