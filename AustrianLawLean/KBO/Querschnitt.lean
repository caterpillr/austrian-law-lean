import AustrianLawLean.Grundlagen.Bauen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EABG.Verfahren

/-!
# Kärntner Bauordnung 1996 (Querschnitt: Gartenhaus, Schwimmbecken, Photovoltaik, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 6: LKT40015646, § 7: LKT40020954.
(Querschnitt: die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.) § 7 in dieser Fassung gilt ab
21. Februar 2026.
Ab 1. Jänner 2027: Gesetz LGBl. Nr. 96/2026 (kundgemacht am 23. Dezember 2026, Art III und VIII Abs 1; im
Landesgesetzblatt gelesen am 31. Dezember 2026).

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

**Neu ab 1. Jänner 2027 (LGBl. Nr. 96/2026, Art III):** § 7 Abs 1 lit a Z 20 lautet nur noch ‚Luftwärmepumpen.‘
§ 2 wird ein Abs 4 angefügt: ‚Ob und inwieweit dieses Gesetz für bauliche Anlagen von Energieanlagen gemäß § 5 Z 8 EABG
anzuwenden ist, bestimmt das EABG. Die Ausnahmen der Abs. 1 bis 3 bleiben davon unberührt.‘ Außerdem entfallen § 2 Abs 2
lit u und § 7 Abs 3 zweiter Satz, und § 13 Abs 2 erhält einen Satz zu Anlagen für erneuerbare Energie (nicht modelliert).
`verfahren` rechnet die Rechtslage bis 31. Dezember 2026; `verfahrenAm` nimmt den Tag und sagt ab 2027 für Photovoltaik
`none`: Die Bauordnung gibt dann keine eigene Antwort, sondern verweist in § 2 Abs 4 auf das EABG, und das rechnet
`EABG.Verfahren.verfahren`. Eine Solaranlage auf dem Hausdach ist nach § 13 Abs 4 EABG frei (keine Genehmigung, Anzeige
oder Meldung, auch wenn das Landesrecht sie vorsieht), außer bei Denkmalschutz, bei mehr als 100 m² in einer
Flugplatz-Sicherheitszone, bei einem Gebäude vor allem zur Stromerzeugung, bei wesentlichen Auswirkungen oder ohne die
Vorgaben des § 14 Abs 1. Eine leise Luftwärmepumpe (40 dB am Tag, 33 dB in der Nacht) ist ebenso frei, obwohl Z 20 sie
weiter nennt. Ob die Mitteilung eine ‚Anzeigepflicht‘ im Sinn von § 13 Abs 6 und 7 EABG ist, ist offen; davon hängt das
Ergebnis für laute Wärmepumpen ab. Stromspeicher, die Z 20 ebenfalls nicht mehr nennt, sind bis 20 kWh im Gebäude frei
(Anhang 1 Z 16 lit c). Eine Übergangsbestimmung enthält LGBl. Nr. 96/2026 nicht; § 63 Abs 1 EABG: schon genehmigte,
angezeigte oder gemeldete Anlagen brauchen nichts Zusätzliches, früher eingeleitete Verfahren laufen nach altem Recht.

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
* **Photovoltaik (`pv_mitteilung`, bis 31. Dezember 2026):** Jede Anlage, die erneuerbare Energie erzeugt, ist
  mitteilungspflichtig, unabhängig von der Größe (die Raumordnung kann daneben Grenzen setzen).
* **Photovoltaik und Wärmepumpe ab 2027 (`energieanlagen_ab_2027`):** Die Dachanlage am Haus und die leise
  Luftwärmepumpe sind nach dem EABG frei; die Bauordnung gibt für die Dachanlage keine eigene Antwort mehr.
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
* Ab 2027: die materiellen Bauvorschriften für Energieanlagen (§ 13 Abs 2 K-BO) und § 7 Abs 1 lit a Z 20 für andere
  Anlagen als die vom Modell `EABG.Verfahren` erfassten.
* Photovoltaik-Freiflächenanlagen nach dem Raumordnungsrecht (K-ROG 2021).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6, 7 K-BO 1996 | `energieanlagen_ab_2027`, `gartenhaus_randfaelle`, `zweiter_carport_bewilligung`, `nie_frei`, `einfriedung_sockel_ueber_50`

namespace AustrianLawLean.KBO

open Grundlagen.Bauen
open Grundlagen (Datum)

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

/-- Beginn der gelesenen Fassung des § 7. -/
def fassung2026 : Datum := ⟨2026, 2, 21⟩

/-- Inkrafttreten von LGBl. Nr. 96/2026 (Art VIII Abs 1). -/
def fassung2027 : Datum := ⟨2027, 1, 1⟩

/-- Das Verfahren am Tag `d` (Mitteilung und Ausführung). `none` vor dem 21. Februar 2026; ab 1. Jänner 2027 auch für
    Photovoltaik (§ 7 Abs 1 lit a Z 20 nennt sie nicht mehr, § 2 Abs 4 verweist auf das EABG). Die anderen vier Vorhaben
    berührt LGBl. Nr. 96/2026 in den hier modellierten Ziffern nicht. -/
def verfahrenAm (d : Datum) (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if d.lt fassung2026 then none else
  match v with
  | .photovoltaik _ => if d.lt fassung2027 then verfahren v l else none
  | _ => verfahren v l

/-- Ab 2027 gibt das Modell für Photovoltaik keine Antwort mehr, gleich wo und wie groß. -/
theorem pv_ab_2027 (d : Datum) (h : d.lt fassung2027 = false) (p : Photovoltaik) (l : Lage) :
    verfahrenAm d (.photovoltaik p) l = none := by
  simp only [verfahrenAm, h]
  split <;> simp

/-- Am 31. Dezember 2026 noch Mitteilung, am 1. Jänner 2027 offen; das Gartenhaus bleibt. -/
theorem pv_jahreswechsel :
    verfahrenAm ⟨2026, 12, 31⟩ (.photovoltaik ⟨kilowatt 10, true, 0, true⟩) Lage.hausgarten = some .mitteilung ∧
    verfahrenAm ⟨2027, 1, 1⟩ (.photovoltaik ⟨kilowatt 10, true, 0, true⟩) Lage.hausgarten = none ∧
    verfahrenAm ⟨2027, 1, 1⟩ (.gartenhaus (qm 25) 350 500 true) Lage.hausgarten = some .mitteilung ∧
    verfahrenAm ⟨2026, 2, 20⟩ (.gartenhaus (qm 25) 350 500 true) Lage.hausgarten = none := by decide +kernel

/-- Ab 2027: Für die Dachanlage gibt die Bauordnung keine Antwort, das EABG sagt frei; auch die leise
    Luftwärmepumpe ist frei, gleich ob die Mitteilung als Anzeigepflicht zählt; die laute ist dann offen. -/
theorem energieanlagen_ab_2027 :
    verfahrenAm ⟨2027, 3, 1⟩ (.photovoltaik ⟨kilowatt 10, true, 0, true⟩) Lage.hausgarten = none ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with sonstiges := .ungeklaert } = .frei ∧
    EABG.Verfahren.verfahren
      { EABG.Verfahren.hausdach with art := .luftwaermepumpe, sonstiges := .ungeklaert } = .frei ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with art := .luftwaermepumpe, schallEingehalten := false, sonstiges := .ungeklaert } = .offen := by
  decide +kernel

example : verfahrenAm ⟨2028, 6, 1⟩ (.photovoltaik ⟨kilowatt 10, true, 0, true⟩) Lage.hausgarten = none :=
  pv_ab_2027 _ (by decide) _ _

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
