import AustrianLawLean.Grundlagen.Bauen

/-!
# Kärntner Bauordnung 1996 (Querschnitt: Gartenhaus, Schwimmbecken, Photovoltaik, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 6: LKT40015646, § 7: LKT40020954.
(Querschnitt: die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

§ 6 K-BO: „Sofern es sich nicht um ein mitteilungspflichtiges Vorhaben nach § 7 handelt, bedarf einer
Baubewilligung: a) die Errichtung von Gebäuden und sonstigen baulichen Anlagen;“

§ 7 Abs 1 lit a K-BO: „Mitteilungspflichtig sind: a) die Errichtung, die Änderung und der Abbruch von
1. Gebäuden bis zu 25 m 2 Grundfläche und 3,50 m Höhe; […] 3. Einfriedungen in Leichtbauweise bis zu
2 m Höhe, auch wenn diese gemeinsam mit einer Sockelmauer gemäß Z 4 ausgeführt werden; gemeinsam mit
einer Stützmauer im Sinne der Z 5 bis zu 2,50 m Gesamthöhe; […] 6. Wasserbecken bis zu 80 m 3
Rauminhalt, wenn sich diese nicht innerhalb von Gebäuden befinden, sowie dazugehörige Abdeckungen für
das Schwimmbecken bis zu einer Gesamthöhe von 2,5 m; […] 17. einem überdachten Stellplatz pro
Wohngebäude bis zu 40 m 2 Grundfläche und 3,50 m Höhe, auch wenn dieser als Zubau zu einem Gebäude
ausgeführt wird; […] 20. baulichen Anlagen, die erneuerbare Energie im Sinne von § 1a Z 5 K-ROG 2021
erzeugen oder elektrische Energie speichern.“

§ 7 Abs 4 K-BO: „Vorhaben nach Abs. 1 sind vor dem Beginn ihrer Ausführung der Behörde schriftlich
mitzuteilen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur` mit „K-BO 1996 §7“, „K-BO 1996 §6“, „BauO Ktn 1996 §7“): keine
Treffer unter diesen Kurzbezeichnungen. Es wird keine Rechtsprechung übernommen.

## Befunde

* **Mitteilung statt Bewilligung (`gartenhaus_randfaelle`, `pool_randfaelle`):** Gebäude bis
  einschließlich 25 m² Grundfläche und 3,50 m Höhe sowie Wasserbecken bis einschließlich 80 m³ sind in
  Kärnten nur mitteilungspflichtig; schon 1 dm² oder 1 cm mehr (1 Liter mehr) bedeutet die
  Baubewilligung. Frei ist in Kärnten keines der fünf Vorhaben (`nie_frei`).
* **Carport (`carport_randfaelle`):** Ein überdachter Stellplatz ist „pro Wohngebäude“ (einer) bis
  einschließlich 40 m² und 3,50 m mitteilungspflichtig; ein zweiter Stellplatz dieser Art ist
  baubewilligungspflichtig (`zweiter_carport_bewilligung`).
* **Photovoltaik (`pv_mitteilung`):** Jede Anlage, die erneuerbare Energie erzeugt, ist
  mitteilungspflichtig, unabhängig von der Größe (die Raumordnung kann daneben Grenzen setzen).
* **Einfriedung (`einfriedung_randfaelle`):** Nur Leichtbauweise bis 2 m mit einer Sockelmauer bis
  0,50 m (Z 3 mit Z 4) ist mitteilungspflichtig; höhere Leichtbau-Einfriedungen sind
  baubewilligungspflichtig, Mauern und Sockel über 0,50 m ergeben `none` (`einfriedung_sockel_ueber_50`).

## Nicht modelliert

* Schutzzonen und Ortsbild (§ 8 betrifft Auffassungsunterschiede im Verfahren; `schutzzone = true`
  ergibt `none`).
* Einfriedungen als Mauer und Leichtbau-Einfriedungen mit einer Sockelhöhe über 0,50 m (Sockelmauern
  bis 0,50 m und Stützmauern bis 1 m sind eigene Mitteilungsfälle, Z 4 und Z 5; Einfriedung samt
  Stützmauer bis 2,50 m Gesamthöhe, Z 3: `none`), Terrassenüberdachungen, Pergolen (Z 15, 16).
* Wasserbecken innerhalb von Gebäuden (das Modell nimmt ein Becken im Freien an), Abdeckungen.
* Die Anforderungen des Abs 3 (etwa § 26 und § 27) und das Mitteilungsverfahren im Einzelnen (Abs 4).
* Photovoltaik-Freiflächenanlagen nach dem Raumordnungsrecht (K-ROG 2021).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KBO

open Grundlagen.Bauen

/-- Was verlangt die Kärntner Bauordnung 1996? `none`: nicht modelliert. -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if l.schutzzone then none else
  match v with
  | .gartenhaus f h _ _ =>
      some (if f ≤ qm 25 && h ≤ 350 then .mitteilung else .bewilligung)
  | .schwimmbecken vol _ _ _ =>
      some (if vol ≤ kubikmeter 80 then .mitteilung else .bewilligung)
  | .photovoltaik _ => some .mitteilung
  | .carport f h =>
      some (if f ≤ qm 40 && h ≤ 350 && !l.erleichterungSchonGenutzt then .mitteilung
            else .bewilligung)
  | .einfriedung h s m =>
      if m || s > 50 then none else some (if h ≤ meter 2 then .mitteilung else .bewilligung)

/-- Randfälle beim Gartenhaus im Hausgarten: 25 m² und 3,50 m mitteilungspflichtig, 1 dm² oder 1 cm
    mehr baubewilligungspflichtig. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 25) 350 500 true) Lage.hausgarten = some .mitteilung ∧
    verfahren (.gartenhaus (qm 25 + 1) 350 500 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 25) 351 500 true) Lage.hausgarten = some .bewilligung := by
  decide

/-- Randfälle beim Schwimmbecken: 80 m³ mitteilungspflichtig, 1 Liter mehr baubewilligungspflichtig. -/
theorem pool_randfaelle :
    verfahren (.schwimmbecken (kubikmeter 80) (qm 40) 150 0) Lage.hausgarten = some .mitteilung ∧
    verfahren (.schwimmbecken (kubikmeter 80 + 1) (qm 40) 150 0) Lage.hausgarten
      = some .bewilligung ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 150 0) Lage.hausgarten = some .mitteilung := by
  decide

/-- Randfälle beim Carport: 40 m² und 3,50 m mitteilungspflichtig, 1 dm² oder 1 cm mehr
    baubewilligungspflichtig. -/
theorem carport_randfaelle :
    verfahren (.carport (qm 40) 350) Lage.hausgarten = some .mitteilung ∧
    verfahren (.carport (qm 40 + 1) 350) Lage.hausgarten = some .bewilligung ∧
    verfahren (.carport (qm 40) 351) Lage.hausgarten = some .bewilligung := by
  decide

/-- Ein zweiter überdachter Stellplatz je Wohngebäude ist nicht mehr mitteilungs-, sondern
    baubewilligungspflichtig, wie klein er auch ist. -/
theorem zweiter_carport_bewilligung (f h : Nat) (l : Lage) (hs : l.schutzzone = false)
    (hg : l.erleichterungSchonGenutzt = true) : verfahren (.carport f h) l = some .bewilligung := by
  simp [verfahren, hs, hg]

/-- Photovoltaik: mitteilungspflichtig, gleich wie groß (außerhalb der Schutzzone). -/
theorem pv_mitteilung (p : Photovoltaik) (l : Lage) (hs : l.schutzzone = false) :
    verfahren (.photovoltaik p) l = some .mitteilung := by
  simp [verfahren, hs]

/-- Randfälle bei Einfriedungen: Leichtbau bis 2 m mitteilungspflichtig, 2,01 m baubewilligungspflichtig;
    Mauern `none`. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 200 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren (.einfriedung 201 30 false) Lage.hausgarten = some .bewilligung ∧
    verfahren (.einfriedung 150 30 true) Lage.hausgarten = none := by
  decide

/-- Eine Leichtbau-Einfriedung mit einem Sockel über 0,50 m fällt nicht unter Z 3 mit Z 4: nicht
    modelliert (`none`), nicht mehr Mitteilung; mit Sockel genau 0,50 m bleibt es bei der Mitteilung. -/
theorem einfriedung_sockel_ueber_50 :
    verfahren (.einfriedung 180 80 false) Lage.hausgarten = none ∧
    verfahren (.einfriedung 180 51 false) Lage.hausgarten = none ∧
    verfahren (.einfriedung 180 50 false) Lage.hausgarten = some .mitteilung := by
  decide

/-- Kärnten kennt für diese Vorhaben nie ein „frei“ (Modell): jedes Ergebnis ist `none`, Mitteilung
    oder Baubewilligung. -/
theorem nie_frei (v : Vorhaben) (l : Lage) : verfahren v l ≠ some .frei := by
  simp only [verfahren]
  split <;> simp_all <;> split <;> simp_all <;> split <;> simp_all

end AustrianLawLean.KBO
