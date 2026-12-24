import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Bienenzuchtgesetz (VbgBZG): Mindestabstände des Bienenstandes und Wanderbienenstände (§ 2, § 3)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 24. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`20000562`, LGBl.Nr. 20/1990, zuletzt geändert durch LGBl.Nr. 72/2022). Dokumentnummern der zitierten Bestimmungen:
§ 2 `LVB40042999`, § 3 `LVB40035283`, § 10 `LVB40043000` (Fassung vom 24. Dezember 2026).

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 2 Abs 1:** „Der Bienenstand muss zum Nachbargrundstück an jeder Stelle einen Mindestabstand von 2 m einhalten. Die Seite des Bienenstandes, auf der sich die Flugöffnung befindet, muss zum gegenüberliegenden Nachbargrundstück auf der gesamten Länge einen Mindestabstand von 7 m einhalten.“
* **§ 2 Abs 2:** „… so reduziert sich der Mindestabstand zu dem der Flugöffnung gegenüberliegenden Nachbargrundstück (Abs. 1 zweiter Satz) auf 5 m.“
* **§ 2 Abs 3:** „Gegenüber öffentlichen Verkehrsflächen und gegenüber Nachbargrundstücken, auf denen sich Schulen, Kinderbildungs- und -betreuungseinrichtungen, Krankenanstalten, Kuranstalten, Sport- und Spielflächen, Freibäder, Campingplätze und ähnlichen Zwecken dienende Einrichtungen befinden, muss der Bienenstand zum Nachbargrundstück an jeder Stelle einen Mindestabstand von 7 m einhalten.“
* **§ 2 Abs 4:** „Mit schriftlicher Zustimmung des Eigentümers und der sonst Nutzungsberechtigten … können die Bienenstände unter Einhaltung geringerer als der in Abs. 1 und 2 vorgesehenen Abstände zum Nachbargrundstück aufgestellt werden.“
* **§ 3 Abs 1:** „Wanderbienenstände sind in einem solchen Abstand von den Heimbienenständen aufzustellen, dass das Halten von Bienen in den Heimbienenständen nicht beeinträchtigt wird. Dieser Abstand hat mindestens 400 m zu betragen.“
* **§ 3 Abs 2:** „Der Abs. 1 gilt nicht, wenn der Wanderbienenstand innerhalb der letzten fünf Jahre vor der Errichtung des Heimbienenstandes benützt worden ist.“
* **§ 3 Abs 3:** „Der Abstand zwischen den einzelnen Wanderbienenständen muss mindestens 100 m betragen. Ist ein Wanderbienenstand mit mehr als 30 Bienenstöcken besetzt, so muss der Abstand zwischen den betroffenen Wanderbienenständen mindestens 200 m betragen.“
* **§ 10 Abs 2:** „Auf Heimbienenstände, die im Zeitpunkt des Inkrafttretens dieses Gesetzes bereits bestehen, findet § 2 keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS: ‚Bienenzuchtgesetz‘ und ‚Bienenstand‘ bei Vwgh, Lvwg und Justiz (Rechtssätze und Entscheidungstexte): keine Treffer. Vfgh nicht abgefragt. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Auf der Flugseite zählen 7 m, nicht 2 m (`vbg_flugseite_sieben`):** Ein Stand 6 m vor der Grenze mit der Flugöffnung zum Nachbarn ist zu nah, 7 m genügt. Auf den übrigen Seiten reichen 2 m.
* **Ein Flughindernis senkt nur die Flugseite auf 5 m (`vbg_hindernis_fuenf`):** Die Reduktion gilt nach dem Wortlaut nur für den gegenüberliegenden Nachbarn der Flugseite, nicht für die übrigen Seiten.
* **Sensible Nachbarn bleiben bei 7 m (`vbg_sensibel_sieben`):** Auf jeder Seite, auch mit Hindernis und mit Zustimmung nach Abs 4, weil Abs 4 nur die Abstände aus Abs 1 und 2 nennt.
* **Wanderbienenstände: 400 m zum Heimbienenstand, 100 m zum nächsten Wanderbienenstand (`vbg_wander_heim_400`, `vbg_wander_100_200`):** Hat der Wanderplatz schon vor dem Heimbienenstand gedient (Eingabe `altplatz`, § 3 Abs 2), gilt die 400-m-Regel nicht; das Modell sagt dafür `0` (`vbg_altplatz_ohne_regel`), was „keine Mindestentfernung“ heißt.
* **Mit mehr als 30 Bienenstöcken auf einem Wanderbienenstand gilt 200 m statt 100 m zu den betroffenen Wanderständen (`vbg_wander_100_200`).** Gemeint ist die Anzahl der Bienenstöcke des besetzten Standes.

**Annahmen (Lesarten):** (1) Die Abstände werden in ganzen Metern gerechnet; die Grenze gilt inklusive (‚mindestens‘). (2) ‚Zustimmung‘ nach Abs 4 setzt keine feste Zahl; das Modell gibt dann `none` aus (‚nicht festgelegt‘), nie 0. (3) Die Eingaben (Flugseite, Hindernis, sensibler Nachbar, Zustimmung, Altplatz, Stockzahl) werden vom Aufrufer festgestellt; das Modell prüft sie nicht. (4) Ob ein Nachbargrundstück ‚sensibel‘ im Sinn von Abs 3 ist, ist eine Tatsachenfrage des Aufrufers.

## Geltungsbeginn

Die Abstände gelten in der Fassung vom 24. Dezember 2026. Für Heimbienenstände, die bei Inkrafttreten des Gesetzes bereits bestanden, gilt § 2 nach § 10 Abs 2 nicht (Eingabe `bestandsschutz`); das Modell gibt dafür `none` aus, nicht ‚zulässig‘. Für ältere Fassungen wird nichts gerechnet.

## Nicht modelliert

§ 1 (Begriffe Heim- und Wanderbienenstand), § 4 (Beförderung), § 5 (Raubbienen), § 6 (Reinzuchtbelegstellen und Schutzgebiet von 4 km, Zustimmung der Landwirtschaftskammer), § 7 (Überwachung), § 8 (Strafen bis 2.000 Euro, nur als Hinweis), § 9 (Herstellung des rechtmäßigen Zustandes). Die Strafen und die Anordnungen sind nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VbgBZG.Bienenstand

/-! ## Mindestabstand des Heimbienenstandes zum Nachbargrundstück (§ 2 Abs 1 bis 4) -/

/-- § 2 Abs 1 bis 4: der Mindestabstand des Bienenstandes zur gegenüberliegenden Grenze des Nachbargrundstücks in Metern,
`none`, wo das Gesetz keine feste Zahl nennt.
`flugseite`: die Flugöffnung zeigt zum Nachbarn. `sensibel`: Schule, Krankenanstalt, Sportfläche, Campingplatz oder öffentliche
Verkehrsfläche (Abs 3); dann gilt 7 m an jeder Stelle, auch mit Hindernis und Zustimmung. `hindernis`: ein Flughindernis nach
Abs 2 (senkt die Flugseite auf 5 m). `zustimmung`: schriftliche Zustimmung nach Abs 4, dann keine feste Zahl (`none`).
`bestandsschutz`: Heimbienenstand, der vor Inkrafttreten bestand (§ 10 Abs 2); dann gilt § 2 nicht (`none`). -/
def heimMindestabstand (flugseite sensibel hindernis zustimmung bestandsschutz : Bool) : Option Nat :=
  if bestandsschutz then none
  else if sensibel then some 7
  else if zustimmung then none
  else if flugseite then (if hindernis then some 5 else some 7)
  else some 2

/-- § 2 Abs 1 bis 4: Ob ein Stand mit gemessenem `abstand` (Meter) passt. `none`, wo keine feste Zahl gilt (offen).
Die Grenze gilt inklusive: 7 m genügen auf der Flugseite, 6 m nicht. -/
def heimEingehalten (abstand : Nat) (flugseite sensibel hindernis zustimmung bestandsschutz : Bool) : Option Bool :=
  (heimMindestabstand flugseite sensibel hindernis zustimmung bestandsschutz).map (fun m => decide (m ≤ abstand))

/-- § 2 Abs 1 Satz 2: Auf der Flugseite sind 6 m zu wenig und 7 m genug. -/
theorem vbg_flugseite_sieben :
    heimEingehalten 6 true false false false false = some false ∧
    heimEingehalten 7 true false false false false = some true := by
  decide

/-- § 2 Abs 1 Satz 1: Auf den übrigen Seiten genügen 2 m; 1 m ist zu wenig. -/
theorem vbg_uebrige_seiten_zwei :
    heimEingehalten 1 false false false false false = some false ∧
    heimEingehalten 2 false false false false false = some true := by
  decide

/-- § 2 Abs 2: Ein Flughindernis senkt nur die Flugseite auf 5 m; die übrigen Seiten bleiben bei 2 m. -/
theorem vbg_hindernis_fuenf :
    heimMindestabstand true false true false false = some 5 ∧
    heimMindestabstand false false true false false = some 2 := by
  decide

/-- § 2 Abs 3: Sensibler Nachbar verlangt 7 m an jeder Seite, auch mit Hindernis (Abs 2) und Zustimmung (Abs 4). -/
theorem vbg_sensibel_sieben (flugseite hindernis zustimmung : Bool) :
    heimMindestabstand flugseite true hindernis zustimmung false = some 7 := by
  cases flugseite <;> cases hindernis <;> cases zustimmung <;> decide

/-- § 2 Abs 4: Mit Zustimmung gibt es keine feste Zahl; das Modell sagt `none` (offen), nicht 0 und nicht ‚zulässig‘. -/
theorem vbg_zustimmung_offen :
    heimEingehalten 0 true false false true false = none ∧
    heimEingehalten 0 false false false true false = none := by
  decide

/-- § 10 Abs 2: Heimbienenstände aus der Zeit vor Inkrafttreten: § 2 gilt nicht, das Modell sagt `none`. -/
theorem vbg_bestandsschutz_offen :
    heimEingehalten 0 true true true true true = none := by
  decide

/-- Nicht-Leerheit: je ein Beispiel für 7, 5, 2 und `none`. -/
example : heimMindestabstand true false false false false = some 7 ∧
    heimMindestabstand true false true false false = some 5 ∧
    heimMindestabstand false false false false false = some 2 ∧
    heimMindestabstand false false false true false = none := by
  decide

/-! ## Wanderbienenstände (§ 3) -/

/-- § 3 Abs 1 und 2: Mindestabstand des Wanderbienenstandes zum Heimbienenstand in Metern. Gilt er nicht, wenn der Wanderplatz in
den letzten fünf Jahren vor der Errichtung des Heimbienenstandes benützt worden ist (`altplatz`), gibt es nach Abs 1 keine
Mindestentfernung; das Modell sagt dafür `0` und nennt das im Namen des Satzes (`vbg_altplatz_ohne_regel`). -/
def wanderAbstandHeim (altplatz : Bool) : Nat :=
  if altplatz then 0 else 400

/-- § 3 Abs 3: Mindestabstand zwischen zwei Wanderbienenständen: 100 m, ist einer von beiden mit mehr als 30 Bienenstöcken
besetzt, 200 m. -/
def wanderAbstandWander (stoeckeEins stoeckeZwei : Nat) : Nat :=
  if 30 < stoeckeEins ∨ 30 < stoeckeZwei then 200 else 100

/-- § 3 Abs 1: 399 m zum Heimbienenstand sind zu wenig, 400 m genügen. -/
theorem vbg_wander_heim_400 :
    (decide (wanderAbstandHeim false ≤ 399)) = false ∧ (decide (wanderAbstandHeim false ≤ 400)) = true := by
  decide

/-- § 3 Abs 2: Hat der Wanderplatz in den letzten fünf Jahren bestanden, verlangt Abs 1 keine Mindestentfernung. -/
theorem vbg_altplatz_ohne_regel : wanderAbstandHeim true = 0 := by
  decide

/-- § 3 Abs 3: Ohne Stand über 30 Stöcke genügen 100 m; 30 Stöcke zählen noch nicht, 31 schon. -/
theorem vbg_wander_100_200 :
    wanderAbstandWander 30 30 = 100 ∧ wanderAbstandWander 31 30 = 200 ∧ wanderAbstandWander 30 31 = 200 := by
  decide

/-- Nicht-Leerheit: Ein Wanderstand mit 40 Stöcken neben einem mit 10 verlangt 200 m. -/
example : wanderAbstandWander 40 10 = 200 := by decide

/-! ## Stichtag: Fassung nach Datum (§ 2 seit 1. Jänner 2023, § 3 seit 15. Juni 2018) -/

/-- Beginn der Fassung von § 2 (`LVB40042999`, RIS: ab 2023-01-01). -/
def fassungSection2 : Grundlagen.Datum := ⟨2023, 1, 1⟩

/-- Beginn der Fassung von § 3 (`LVB40035283`, RIS: ab 2018-06-15). -/
def fassungSection3 : Grundlagen.Datum := ⟨2018, 6, 15⟩

/-- § 2 am Stichtag: Vor dem 1. Jänner 2023 gilt die jetzige Fassung nicht; das Modell sagt `none`. -/
def heimMindestabstandAm (stichtag : Grundlagen.Datum) (flugseite sensibel hindernis zustimmung bestandsschutz : Bool) :
    Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection2 then none
  else heimMindestabstand flugseite sensibel hindernis zustimmung bestandsschutz

/-- § 3 am Stichtag: Vor dem 15. Juni 2018 gilt die jetzige Fassung nicht; das Modell sagt `none`, nicht 400. -/
def wanderAbstandHeimAm (stichtag : Grundlagen.Datum) (altplatz : Bool) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then none
  else some (wanderAbstandHeim altplatz)

/-- Grenztage: Am 31. Dezember 2022 sagt das Modell `none`, am 1. Jänner 2023 gilt § 2 in der jetzigen Fassung (7 m). -/
theorem vbg_stichtag_section2 :
    heimMindestabstandAm ⟨2022, 12, 31⟩ true false false false false = none ∧
    heimMindestabstandAm ⟨2023, 1, 1⟩ true false false false false = some 7 := by
  decide

/-- Grenztage: Am 14. Juni 2018 gilt § 3 noch nicht in dieser Fassung, am 15. Juni 2018 schon. -/
theorem vbg_stichtag_section3 :
    wanderAbstandHeimAm ⟨2018, 6, 14⟩ false = none ∧
    wanderAbstandHeimAm ⟨2018, 6, 15⟩ false = some 400 := by
  decide

end AustrianLawLean.VbgBZG.Bienenstand
