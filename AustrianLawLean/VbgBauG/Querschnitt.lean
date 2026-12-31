import AustrianLawLean.Grundlagen.Bauen

/-!
# Vorarlberger Baugesetz (Querschnitt: Gartenhaus, Schwimmbecken, Photovoltaik, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 18: LVB40038701, § 19: LVB40009319,
§ 20: LVB40045020. (Querschnitt: die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

§ 18 Abs 1 Vbg. BauG: „Einer Baubewilligung bedürfen a) die Errichtung oder wesentliche Änderung von
Gebäuden; ausgenommen sind jene kleinen Gebäude, die nach § 19 lit. a bis c nur anzeigepflichtig sind,
[…] f) andere Bauvorhaben, wenn für sie eine Abstandsnachsicht erforderlich ist.“

§ 19 Vbg. BauG: „Wenn die Abstandsflächen und Mindestabstände eingehalten werden, sind folgende
Bauvorhaben anzeigepflichtig: a) die Errichtung oder wesentliche Änderung von Nebengebäuden zu
Wohngebäuden, wenn das Nebengebäude eine überbaute Fläche von höchstens 25 m² und eine Höhe von
höchstens 3,5 m über dem Gelände hat und in einer Baufläche liegt; […] e) die Errichtung oder
wesentliche Änderung von Bauwerken, die keine Gebäude sind, sofern sie nicht nach § 18 Abs. 1 lit. c
bewilligungspflichtig sind; f) die Errichtung oder wesentliche Änderung von Einfriedungen an
öffentlichen Verkehrsflächen, ausgenommen ortsübliche Einfriedungen für land- oder forstwirtschaftlich
genutzte Grundstücke, sowie von sonstigen Einfriedungen, wenn sie das Nachbargrundstück um mehr als
1,80 m überragen; […]“

§ 20 Abs 1 und 2 Vbg. BauG: „Bauvorhaben (§ 2 Abs. 1 lit. e), die weder einer Baubewilligung noch einer
Bauanzeige bedürfen, sind frei. […] (2) Die Anbringung von Solar- und Photovoltaikanlagen an
bestehenden Bauwerken ist frei, sofern die Abstandsflächen und Mindestabstände eingehalten werden und
a) die Anlage in die Dach- oder Wandfläche oder in das Geländer von Balkonen, Terrassen oder Brüstungen
u.dgl. eingefügt oder in einem maximalen Abstand von bis zu 0,30 m parallel dazu angebracht wird und
über diese nicht hinausragt; oder […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur "BauG Vlbg §19" --gericht Vwgh`): 9 Treffer, der erste (Ra 2025/06/0267,
ECLI:AT:VWGH:2026:RA2025060267.L01) betrifft § 19 lit c. Er wurde nicht ausgewertet, weil keine der
modellierten Schwellen betroffen ist. Es wird keine Rechtsprechung übernommen.

## Befunde

* **Gartenhaus (`gartenhaus_randfaelle`):** Ein Nebengebäude zu einem Wohngebäude ist bis einschließlich
  25 m² und 3,5 m in der Baufläche nur anzeigepflichtig, darüber baubewilligungspflichtig. Frei ist
  in Vorarlberg kein Gebäude.
* **Abstände (`ohne_abstaende_bewilligung`):** Jede Anzeige und jede Freistellung dieser fünf Vorhaben
  gilt nur, „wenn die Abstandsflächen und Mindestabstände eingehalten werden“; sonst ergibt das Modell
  die Baubewilligung (Anwendung von § 18 Abs 1 lit f).
* **Schwimmbecken (`pool_anzeige`):** Als Bauwerk, das kein Gebäude ist, anzeigepflichtig (Anwendung
  von § 19 lit e), gleich wie groß; vorausgesetzt, es fällt nicht unter § 18 Abs 1 lit c
  (Bauwerke, die Gefahren für eine große Anzahl von Menschen bergen können, etwa Tribünen): Das Modell
  nimmt ein privates Becken an und prüft das nicht.
* **Einfriedung (`einfriedung_randfaelle`):** Gegen öffentliche Verkehrsflächen immer anzeigepflichtig;
  gegen Nachbarn erst, wenn sie das Nachbargrundstück um mehr als 1,80 m überragt (genau 1,80 m ist frei).
* **Photovoltaik (`pv_randfaelle`):** Dachparallel angebracht frei; sonst `none`.

## Nicht modelliert

* Schutzzonen und Ortsbild (`schutzzone = true` ergibt `none`), Gartenhäuser, die kein Nebengebäude zu
  einem Wohngebäude sind, Gebäude außerhalb einer Baufläche (das Modell prüft nur `istBauland`;
  „Baufläche“ ist die Widmungsart der Vorarlberger Raumplanung).
* Carport (ob Gebäude oder Bauwerk, offen: `none`), Solar- und Photovoltaikanlagen auf Flachdächern
  (Abs 2 lit b) und freistehende Anlagen (Anwendung von § 19 lit e ohne Gewähr: das Modell gibt
  `none`), Verordnungen der Gemeindevertretung (§ 17 Abs 4), Gartenanlagen (Abs 4).
* Ortsübliche Einfriedungen für land- oder forstwirtschaftlich genutzte Grundstücke (§ 19 lit f
  Ausnahme für Einfriedungen an öffentlichen Verkehrsflächen): Das Modell nimmt eine
  nicht land- oder forstwirtschaftliche Einfriedung an; für eine solche wäre die Antwort „frei“.
* Die Höhe der Einfriedung wird als Überragen des Nachbargrundstücks gelesen (Annahme: ebenes Gelände).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 20 Vbg. BauG | `gartenhaus_randfaelle`, `ohne_abstaende_bewilligung`, `pool_anzeige`

namespace AustrianLawLean.VbgBauG

open Grundlagen.Bauen

/-- Was verlangt das Vorarlberger Baugesetz? `none`: nicht modelliert. -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if l.schutzzone then none else
  if !l.abstandsflaechenEingehalten then some .bewilligung else
  match v with
  | .gartenhaus f h _ _ =>
      some (if l.widmung.istBauland && f ≤ qm 25 && h ≤ 350 then .anzeige else .bewilligung)
  | .schwimmbecken .. => some .anzeige
  | .photovoltaik p => if p.aufBauwerk && p.dachparallel then some .frei else none
  | .carport .. => none
  | .einfriedung h _ _ =>
      some (if l.gegenOeffentlicheFlaeche || 180 < h then .anzeige else .frei)

/-- Randfälle beim Gartenhaus im Hausgarten: 25 m² und 3,5 m anzeigepflichtig, 1 dm² oder 1 cm mehr
    baubewilligungspflichtig. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 25) 350 500 true) Lage.hausgarten = some .anzeige ∧
    verfahren (.gartenhaus (qm 25 + 1) 350 500 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 25) 351 500 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with widmung := .gruenland }
      = some .bewilligung := by
  decide

/-- Werden die Abstandsflächen nicht eingehalten, ergibt das Modell für jedes der fünf Vorhaben die
    Baubewilligung (außer in der Schutzzone, dort `none`). -/
theorem ohne_abstaende_bewilligung (v : Vorhaben) (l : Lage) (hs : l.schutzzone = false)
    (ha : l.abstandsflaechenEingehalten = false) : verfahren v l = some .bewilligung := by
  simp [verfahren, hs, ha]

/-- Das Schwimmbecken ist anzeigepflichtig, gleich wie groß (Abstände eingehalten; Annahme: kein
    Bauwerk nach § 18 Abs 1 lit c, also ein privates Becken ohne Gefahr für eine große Anzahl von
    Menschen). -/
theorem pool_anzeige (vol w t h : Nat) :
    verfahren (.schwimmbecken vol w t h) Lage.hausgarten = some .anzeige := by
  simp [verfahren, Lage.hausgarten]

/-- Randfälle bei der Einfriedung (keine land- oder forstwirtschaftliche Einfriedung): 1,80 m gegen
    Nachbarn frei, 1,81 m anzeigepflichtig; gegen öffentliche Verkehrsflächen schon 0,5 m
    anzeigepflichtig. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 180 30 false) Lage.hausgarten = some .frei ∧
    verfahren (.einfriedung 181 30 false) Lage.hausgarten = some .anzeige ∧
    verfahren (.einfriedung 50 30 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .anzeige := by
  decide

/-- Photovoltaik: dachparallel auf einem Bauwerk frei; sonst weiß das Modell es nicht. -/
theorem pv_randfaelle :
    verfahren (.photovoltaik ⟨kilowatt 8, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 8, true, 100, false⟩) Lage.hausgarten = none ∧
    verfahren (.photovoltaik ⟨kilowatt 8, false, 200, false⟩) Lage.hausgarten = none := by
  decide

end AustrianLawLean.VbgBauG
