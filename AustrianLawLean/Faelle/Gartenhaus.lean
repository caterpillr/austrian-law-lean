import AustrianLawLean.Bauordnung

/-!
# Fall 3.4: Gartenhaus, Pool und PV-Anlage

## Sachverhalt

**Stichtag:** Der Fall rechnet die Rechtslage am 4. Dezember 2026. Für die Photovoltaik gilt ab 1. Jänner 2027 das
Erneuerbaren-Ausbau-Beschleunigungsgesetz: Die Dachanlage ist dann in beiden Ländern frei, auch in der Schutzzone
(§ 13 Abs 4 EABG; `EABG.Verfahren.verfahren`), außer bei den dort genannten Ausnahmen.

Eine Familie hat ein Grundstück im Bauland, eben, mit einem Einfamilienhaus; die Nachbargrenze ist am
nächsten Punkt 4 m entfernt. Sie plant im selben Sommer drei Vorhaben: ein Gartenhaus für Geräte und
Gartenmöbel (11 m² Grundfläche, 2,40 m hoch, freistehend und geschlossen, nicht zum Wohnen), ein Schwimmbecken
(45 m³, 22 m² Wasserfläche, 1,40 m tief, geländegleich) und eine Photovoltaikanlage mit 12 kW, die
parallel auf dem Dach angebracht wird (die Anlage unterliegt keiner elektrizitätsrechtlichen Anzeige-
oder Bewilligungspflicht). Das Grundstück ist von der Straße aus einsehbar.

Was verlangt das Baurecht, wenn das Grundstück in Wien liegt, und was, wenn es in Niederösterreich
liegt? Was ändert sich, wenn das Gartenhaus nur 10 m² hat? Und was, wenn das Grundstück in einer
Schutzzone liegt?

## Was der Fall zeigt

* **Wien: nichts (`wien_alles_frei`):** Gartenhaus (bis 12 m² und 2,50 m, § 62a Abs 1 Z 5), Pool (bis
  60 m³ mit 3 m Abstand, Z 22) und Photovoltaik (bis 15 kW, Z 24a) sind in Wien frei. Die Bauvorschriften
  gelten weiter (§ 62a Abs 3 BO für Wien).
* **Niederösterreich: das Gartenhaus braucht eine Baubewilligung (`noe_gartenhaus_bewilligung`):** Dort
  ist eine Gartenhütte nur bis 10 m² frei (§ 17 Z 8 NÖ BO); die 11 m² machen das Häuschen
  bewilligungspflichtig (§ 14). Pool (bis 50 m³, § 17 Z 2) und Photovoltaik (§ 17 Z 14) sind frei. Mit
  10 m² wäre auch das Gartenhaus frei (`noe_zehn_qm_alles_frei`): ein Quadratmeter Unterschied entscheidet
  über eine Baubewilligung.
* **Schutzzone (`schutzzone_wien`, `schutzzone_noe`):** In Wien bleiben Gartenhaus und Pool frei (Z 5 und
  Z 22 kennen keine Ausnahme für Schutzzonen), die Photovoltaikanlage wird bewilligungspflichtig, weil
  sie nicht ohnehin elektrizitätsrechtlich anzeige- oder bewilligungspflichtig ist (§ 60 Abs 1 lit j
  Z 2). In Niederösterreich bleibt der Pool frei, die einsehbare Photovoltaikanlage braucht das
  vereinfachte Verfahren (§ 15 Z 13 lit b), und das 11-m²-Gartenhaus bleibt bewilligungspflichtig; mit
  10 m² käme dort das vereinfachte Verfahren dazu (`schutzzone_noe_zehn_qm`), weil die Freistellung der
  Gartenhütte die Schutzzone ausnimmt.
* **Gegenläufig:** Wien ist beim Gartenhaus großzügiger, hat aber in der Schutzzone die strengere
  Regel für die Photovoltaik als Niederösterreich (Baubewilligung gegenüber vereinfachtem Verfahren).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
BO für Wien § 60 (`LWI40016441`), § 62a (`LWI40018196`); NÖ BO 2014 § 14 (`LNO40085452`), § 15
(`LNO40085453`), § 17 (`LNO40085455`).

## Nicht modelliert

* Die Rechtslage ab 2027 (EABG) im Einzelnen, siehe `EABG.Verfahren`.
* Die Bauvorschriften selbst (Bebauungsplan, Abstände, Höhen) und die Bauführerpflicht (§ 62a Abs 2
  BO für Wien), Nachbarrechte, Wasser- und Naturschutzrecht für den Pool, Elektrizitätsrecht
  (Anmeldung beim Netzbetreiber), Förderungen.
* Ob in einer Schutzzone zusätzliche Anforderungen des Bebauungsplans das Vorhaben ausschließen, und ob
  das Grundstück wirklich als „Schutzzone“ im Sinn der Bauordnungen gilt (Parameter `schutzzone`).
* Weitere Länder: der Vergleich aller neun Länder steht in `Bauordnung.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.4: Gartenhaus, Pool und PV-Anlage (Wien gegen Niederösterreich, Variante Schutzzone) | `wien_alles_frei`, `noe_gartenhaus_bewilligung`, `schutzzone_wien`, `schutzzone_noe`

namespace AustrianLawLean.Faelle.Gartenhaus

open Grundlagen.Bauen

/-- Das Grundstück: Bauland, eben, 4 m von der Nachbargrenze, einsehbar, keine Schutzzone. -/
def grundstueck : Lage := { Lage.hausgarten with nachbarabstand := meter 4 }

/-- Dasselbe Grundstück in einer Schutzzone. -/
def inSchutzzone : Lage := { grundstueck with schutzzone := true }

/-- Das Gartenhaus: 11 m², 2,40 m, 3 m längste Seite, freistehend im Garten (an allen Seiten von außen
    zugänglich, wie Tirol es verlangt; die Wand ist geschlossen). -/
def gartenhaus : Vorhaben := .gartenhaus (qm 11) 240 300 true

/-- Dasselbe Gartenhaus mit 10 m². -/
def gartenhaus10 : Vorhaben := .gartenhaus (qm 10) 240 300 true

/-- Das Schwimmbecken: 45 m³, 22 m² Wasserfläche, 1,40 m tief, geländegleich. -/
def pool : Vorhaben := .schwimmbecken (kubikmeter 45) (qm 22) 140 0

/-- Die Photovoltaikanlage: 12 kW, dachparallel auf dem Bauwerk, 1 m hoch. -/
def pv : Vorhaben := .photovoltaik ⟨kilowatt 12, true, 100, true⟩

/-- Teil 1: In Wien sind alle drei Vorhaben frei (§ 62a Abs 1 Z 5, 22 und 24a BO für Wien). -/
theorem wien_alles_frei :
    Bauordnung.verfahren .wien gartenhaus grundstueck = some .frei ∧
    Bauordnung.verfahren .wien pool grundstueck = some .frei ∧
    Bauordnung.verfahren .wien pv grundstueck = some .frei := by
  decide

/-- Teil 2: In Niederösterreich braucht das 11-m²-Gartenhaus eine Baubewilligung; Pool und
    Photovoltaikanlage sind frei. -/
theorem noe_gartenhaus_bewilligung :
    Bauordnung.verfahren .niederoesterreich gartenhaus grundstueck = some .bewilligung ∧
    Bauordnung.verfahren .niederoesterreich pool grundstueck = some .frei ∧
    Bauordnung.verfahren .niederoesterreich pv grundstueck = some .frei := by
  decide

/-- Variante: Mit 10 m² ist in Niederösterreich auch das Gartenhaus frei (und in Wien weiterhin). -/
theorem noe_zehn_qm_alles_frei :
    Bauordnung.verfahren .niederoesterreich gartenhaus10 grundstueck = some .frei ∧
    Bauordnung.verfahren .wien gartenhaus10 grundstueck = some .frei := by
  decide

/-- Teil 3 (Schutzzone, Wien): Gartenhaus und Pool bleiben frei, die Photovoltaikanlage braucht die
    Baubewilligung (sie unterliegt keiner elektrizitätsrechtlichen Pflicht); wäre sie ohnehin
    elektrizitätsrechtlich anzeige- oder bewilligungspflichtig, bliebe sie baurechtlich frei. -/
theorem schutzzone_wien :
    Bauordnung.verfahren .wien gartenhaus inSchutzzone = some .frei ∧
    Bauordnung.verfahren .wien pool inSchutzzone = some .frei ∧
    Bauordnung.verfahren .wien pv inSchutzzone = some .bewilligung ∧
    Bauordnung.verfahren .wien pv { inSchutzzone with elektrizitaetsrecht := true } = some .frei := by
  decide

/-- Teil 4 (Schutzzone, Niederösterreich): Der Pool bleibt frei, die einsehbare Photovoltaikanlage
    braucht das vereinfachte Verfahren, das 11-m²-Gartenhaus die Baubewilligung. -/
theorem schutzzone_noe :
    Bauordnung.verfahren .niederoesterreich gartenhaus inSchutzzone = some .bewilligung ∧
    Bauordnung.verfahren .niederoesterreich pool inSchutzzone = some .frei ∧
    Bauordnung.verfahren .niederoesterreich pv inSchutzzone = some .bewilligungVereinfacht := by
  decide

/-- Mit nur 10 m² ist das Gartenhaus in der Schutzzone in Niederösterreich nicht mehr frei, sondern im
    vereinfachten Verfahren zu bewilligen; in Wien bleibt es frei. Ist die Photovoltaikanlage von der
    Straße aus nicht einsehbar, ist sie in Niederösterreich auch in der Schutzzone frei. -/
theorem schutzzone_noe_zehn_qm :
    Bauordnung.verfahren .niederoesterreich gartenhaus10 inSchutzzone = some .bewilligungVereinfacht ∧
    Bauordnung.verfahren .wien gartenhaus10 inSchutzzone = some .frei ∧
    Bauordnung.verfahren .niederoesterreich pv { inSchutzzone with einsehbar := false } = some .frei := by
  decide

/-- Wien ist beim Gartenhaus großzügiger, in der Schutzzone aber bei der Photovoltaik strenger als
    Niederösterreich: In der Schutzzone ist die Anlage in Wien bewilligungspflichtig (ordentliches
    Verfahren), in Niederösterreich nur im vereinfachten Verfahren. Beide verlangen mehr als „frei“. -/
theorem wien_strenger_bei_pv_in_schutzzone :
    Bauordnung.verfahren .wien pv inSchutzzone = some .bewilligung ∧
    Bauordnung.verfahren .niederoesterreich pv inSchutzzone = some .bewilligungVereinfacht ∧
    Bauordnung.verfahren .wien pv inSchutzzone ≠ some .frei ∧
    Bauordnung.verfahren .niederoesterreich pv inSchutzzone ≠ some .frei := by
  decide

end AustrianLawLean.Faelle.Gartenhaus
