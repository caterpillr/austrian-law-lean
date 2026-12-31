import AustrianLawLean.WrSBBG.Berufsberechtigung

/-!
# Wiener Sozialbetreuungsberufegesetz (WSBBG): Ausbildungsumfang und Fortbildung (§§ 10 bis 13)

Keine Rechtsauskunft. Siehe README.

Fassung: WSBBG, Gesetzesnummer 20000248, am 1. Jänner 2027 geltend (RIS-Abruf 31. 12. 2026). Dokumentnummern:
§ 10 LWI40004614 (seit 1. 1. 2014), § 11 LWI40017812 (seit 19. 11. 2025), § 12 LWI40017813 (seit 19. 11. 2025),
§ 13 LWI40004617 (seit 1. 1. 2014). Die Zahlen in §§ 11 und 12 stehen in der Fassung seit 19. November 2025; die
frühere Fassung (5. April 2017 bis 18. November 2025) ist nicht gelesen, deshalb
gilt das Modell nur für Ausbildungen, die ab diesem Tag begonnen wurden.

§ 10 Abs 1 (Wortlaut): „Sie umfasst eine theoretische Ausbildung im Umfang von 200 Unterrichtseinheiten und ein Praktikum im Umfang von 200 Stunden.“
§ 11 Abs 1 (Wortlaut, Auszug): „… im Umfang von 1200 Unterrichtseinheiten (einschließlich der Heimhilfe-Ausbildung), die auf mindestens zwei Ausbildungsjahre aufzuteilen sind, und ein Praktikum von 1200 Stunden.“
§ 12 Abs 1 (Wortlaut, Auszug): „… im Umfang von 1800 Unterrichtseinheiten (einschließlich der Ausbildung zur Heimhelferin und zum Heimhelfer sowie zur Fach-Sozialbetreuerin und zum Fach-Sozialbetreuer), die auf mindestens drei Ausbildungsjahre aufzuteilen sind, und ein Praktikum im Umfang von 1800 Stunden.“

## Geltungsbeginn

Die Zahlen der §§ 11 und 12 gelten für Ausbildungen, die ab dem 19. November 2025 begonnen wurden (`geltungsbeginn` aus
`WrSBBG.Berufsberechtigung`). Früher begonnene Ausbildungen können nach § 18a nach dem alten Recht fortgeführt werden (siehe
`WrSBBG.Uebergang`); für sie steht `offen`, weil die Zahlen der früheren Fassung nicht gelesen sind. § 10 (Heimhilfe) steht
seit 1. Jänner 2014 unverändert (`beginnHeimhilfe`).

## Ausbildung und Zahlen

Die Module von § 11 Abs 4 und § 12 Abs 4 (Persönlichkeitsbildung, Sozialbetreuung, …) sind nur als Aufzählung im Gesetzestext;
sie stehen unter „Nicht modelliert“. Die Zahlen sind in `theorieUE`, `praktikumStunden`, `mindestJahre` und `fortbildungStunden`
festgelegt.

## Befunde

* **Die 1200 und 1800 Unterrichtseinheiten schließen die Vorstufen ein:** § 11 Abs 1 nennt die Heimhilfe-Ausbildung in
  der Zahl, § 12 Abs 1 die Heimhelferin und die Fach-Ausbildung.
* **Praktikum und Theorie sind getrennte Mindestwerte:** Eine Ausbildung mit 1 200 Unterrichtseinheiten Theorie und 1 199 Stunden
  Praktikum erfüllt § 11 nicht (`grenze_fach_praktikum`). Das Gesetz kennt keinen Ausgleich zwischen beiden. Lesart: „im Umfang
  von“ nennt hier die Mindestzahl, weil die Zahl sonst keinen Sinn hätte; der Text sagt das nicht ausdrücklich.
* **Ausbildungsjahre sind ein eigener Mindestwert:** § 11 und § 12 verlangen „mindestens zwei“ bzw. „mindestens drei“
  Ausbildungsjahre. Eine Fach-Ausbildung in einem einzigen Jahr erfüllt den Umfang nicht, auch wenn die Stunden reichen.
* **Praktikum der Heimhelferin:** 120 Stunden ambulant und 80 Stunden (teil-)stationär ergeben die 200 Stunden von § 10 Abs 3
  (`heimhelfer_praxis_aufteilt`). Die Aufteilung prüft `heimhelferUmfang`; `umfangErfuellt` allein prüft nur die Summe.
* **Fortbildung in zwei Jahren:** § 13 setzt einen Zeitraum von zwei Jahren; die Eingabe sind die darin besuchten Stunden.
  Das Modell bestimmt den Zeitraum nicht selbst.
* **Umfang ist keine Anrechnung:** Die Gesamtzahlen reichen; ob angerechnete Module (§ 14, Befreiung von Prüfungen und
  Unterricht) in den Zahlen stecken, muss die Schule prüfen. Die Eingabe `Umfang` soll deshalb die Summe nach Anrechnung
  enthalten (Lesart, siehe unten).

## Rechtsprechung

* Suche (Stand 31. 12. 2026) nach dem Titel des Gesetzes in VwGH, LVwG, VfGH: keine Rechtssätze im RIS. Keine Rechtssätze
  werden hier zitiert.

## Nicht modelliert

* § 10 Abs 2 (zwölf Module der Heimhelfer-Ausbildung), § 11 Abs 4 und § 12 Abs 4 (Module der Fach- und Diplom-Ausbildung),
  § 11 Abs 2 und 3, § 12 Abs 2 und 3 (Pflegeassistenz und Basisversorgung als integrative Bestandteile): im Modell nicht
  geprüft; die Zahlen bleiben Summen.
* § 10 Abs 4, § 11 Abs 5, § 12 Abs 6 (Ausbildung und Prüfung durch die Landesregierung per Verordnung): Die Verordnung
  dazu (WSBBG-VO, LGBl. für Wien Nr. 17/2008 idF Nr. 48/2025, Gesetzesnummer 20000249, gelesen am 31. 12. 2026) teilt die
  Stunden auf Module auf (§§ 2 bis 4); die Summen sind dieselben wie im Gesetz. Die Module prüft das Modell nicht. Nach
  § 5 Abs 2 der Verordnung können vor dem Inkrafttreten der Novelle 48/2025 begonnene Ausbildungen auch nach den früheren
  Bestimmungen abgeschlossen werden.
* § 12 Abs 5 (fünfstündige Klausurarbeit und mündliche Prüfung): Voraussetzung des Abschlusses, nicht im Modell;
  `umfangErfuellt` prüft nur Stunden, Einheiten und Mindestjahre, nicht das Bestehen.
* § 13 Abs 1 und 2: welcher Zeitraum von zwei Jahren zählt, ist nicht modelliert; die Eingabe sind die Stunden darin.
* § 14 (Anrechnung): Entscheidung der Schule; die Summen nach Anrechnung sind Eingabe in `Umfang`.
* § 17 (Geldstrafe bis 3 600 Euro): nicht modelliert.
-/

namespace AustrianLawLean.WrSBBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Theorie in Unterrichtseinheiten (UE), insgesamt je Stufe: § 10 Abs 1 (200), § 11 Abs 1 (1200, einschließlich der
    Heimhilfe-Ausbildung), § 12 Abs 1 (1800, einschließlich Heimhelferin und Fach-Sozialbetreuerin). -/
def theorieUE : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplom => 1800

/-- Praktikum in Stunden je Stufe: § 10 Abs 1 und 3 (200), § 11 Abs 1 (1200), § 12 Abs 1 (1800). -/
def praktikumStunden : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplom => 1800

/-- Mindestzahl der Ausbildungsjahre, auf die die Theorie aufzuteilen ist: § 11 Abs 1 (zwei), § 12 Abs 1 (drei). Für die
    Heimhelferin nennt das Gesetz keine Zahl; dort steht `0` (keine Vorgabe). -/
def mindestJahre : Stufe → Nat
  | .heimhelfer => 0
  | .fach => 2
  | .diplom => 3

/-- Praktikum der Heimhelferin im ambulanten Bereich (§ 10 Abs 3): 120 Stunden. -/
def heimhelferAmbulant : Nat := 120

/-- Praktikum der Heimhelferin im (teil-)stationären Bereich (§ 10 Abs 3): 80 Stunden. -/
def heimhelferStationaer : Nat := 80

/-- Ausbildungsumfang einer Person: Theorie (UE), Praktikum (Stunden), Ausbildungsjahre. Angaben nach einer Anrechnung
    (§ 14) enthalten die angerechneten Teile, soweit die Schule sie anerkannt hat. -/
structure Umfang where
  /-- Theorie in Unterrichtseinheiten. -/
  ue : Nat
  /-- Praktikum in Stunden. -/
  stunden : Nat
  /-- Anzahl der Ausbildungsjahre, auf die die Theorie verteilt wurde. -/
  jahre : Nat

/-- Beginn der Fassung von § 10 (RIS: seit 1. Jänner 2014). -/
def beginnHeimhilfe : Datum := { jahr := 2014, monat := 1, tag := 1 }

/-- Umfang nach §§ 10 bis 12: Theorie, Praktikum und die Mindestzahl der Ausbildungsjahre sind erreicht.
    `beginn` ist der Tag, an dem die Ausbildung begonnen wurde. Für Fach- und Diplom-Ausbildungen, die vor dem 19. November
    2025 begonnen wurden (§ 18a), und für Heimhilfe-Ausbildungen vor 2014 steht `offen`. Summen, keine Anrechnung. -/
def umfangErfuellt (s : Stufe) (beginn : Datum) (u : Umfang) : Wertung :=
  if Datum.lt beginn (if s = .heimhelfer then beginnHeimhilfe else geltungsbeginn) then offen
  else ofBool (decide (theorieUE s ≤ u.ue ∧ praktikumStunden s ≤ u.stunden ∧ mindestJahre s ≤ u.jahre))

/-- Heimhelferin: Umfang nach `umfangErfuellt` und die Aufteilung von § 10 Abs 3 (120 Stunden ambulant, 80 stationär).
    Nur `ja`, wenn beides `ja` ist; die Aufteilung ist eine eigene Eingabe. -/
def heimhelferUmfang (beginn : Datum) (u : Umfang) (ambulant stationaer : Nat) : Wertung :=
  und (umfangErfuellt .heimhelfer beginn u)
    (ofBool (decide (heimhelferAmbulant ≤ ambulant ∧ heimhelferStationaer ≤ stationaer)))

/-- Fortbildung in zwei Jahren nach § 13: Heimhelferin 16, Fach- und Diplom-Sozialbetreuerin 32 Stunden. -/
def fortbildungStunden : Stufe → Nat
  | .heimhelfer => 16
  | .fach => 32
  | .diplom => 32

/-- Fortbildungspflicht nach § 13 erfüllt, wenn die Stunden im Zwei-Jahres-Zeitraum mindestens erreicht sind. -/
def fortbildungErfuellt (s : Stufe) (stunden : Nat) : Wertung :=
  ofBool (decide (fortbildungStunden s ≤ stunden))

/-- Ausgewiesen (vergleicht nur Konstanten): Die Theorie steigt von der Heimhelferin über die Fach- zur Diplom-Ausbildung. -/
theorem theorie_steigt : theorieUE .heimhelfer < theorieUE .fach ∧ theorieUE .fach < theorieUE .diplom := by
  decide

/-- Ausgewiesen (vergleicht nur Konstanten), eine Rechenfolge aus dem Wortlaut („einschließlich der Heimhilfe-Ausbildung“): die eigenständige Fach-Theorie ohne
    Heimhilfe sind 1000 UE (Lesart). -/
theorem fach_ohne_heimhilfe : theorieUE .fach - theorieUE .heimhelfer = 1000 := by
  decide

/-- Ausgewiesen (vergleicht nur Konstanten). Konsistenz: 120 Stunden ambulant und 80 stationär ergeben die 200 Stunden des Praktikums von § 10 Abs 3. -/
theorem heimhelfer_praxis_aufteilt : heimhelferAmbulant + heimhelferStationaer = praktikumStunden .heimhelfer := by
  decide

/-- § 10 Abs 3: Ohne Stunden im stationären Bereich fehlt die Aufteilung (`nein`), mit 120 und 80 Stunden `ja`. -/
theorem beispiel_heimhelferin_aufteilung :
    heimhelferUmfang { jahr := 2027, monat := 1, tag := 1 } ⟨200, 200, 0⟩ 200 0 = nein ∧
    heimhelferUmfang { jahr := 2027, monat := 1, tag := 1 } ⟨200, 200, 0⟩ 120 80 = ja := by
  decide

/-- Nicht-Leerheit: 1 200 UE und 1 200 Stunden in zwei Jahren erfüllen die Fach-Ausbildung, begonnen am 1. Jänner 2027. -/
theorem beispiel_fach_erfuellt :
    umfangErfuellt .fach { jahr := 2027, monat := 1, tag := 1 } ⟨1200, 1200, 2⟩ = ja := by
  decide

/-- Grenze: dieselbe Fach-Ausbildung in einem einzigen Jahr erfüllt den Umfang nicht (`nein`), obwohl die Stunden reichen. -/
theorem grenze_fach_ein_jahr :
    umfangErfuellt .fach { jahr := 2027, monat := 1, tag := 1 } ⟨1200, 1200, 1⟩ = nein := by
  decide

/-- Grenze: 1 199 UE sind eine Unterschreitung, auch bei zwei Jahren (`nein`). -/
theorem grenze_fach_theorie :
    umfangErfuellt .fach { jahr := 2027, monat := 1, tag := 1 } ⟨1199, 1200, 2⟩ = nein := by
  decide

/-- Grenze: Theorie und Ausbildungsjahre reichen, das Praktikum fehlt um eine Stunde (`nein`); Theorie und Praktikum
    werden nicht gegeneinander verrechnet. -/
theorem grenze_fach_praktikum :
    umfangErfuellt .fach { jahr := 2027, monat := 1, tag := 1 } ⟨1200, 1199, 2⟩ = nein := by
  decide

/-- Diplom: 1 800 UE, 1 800 Stunden, drei Jahre erfüllen § 12 Abs 1 (`ja`). -/
theorem beispiel_diplom_erfuellt :
    umfangErfuellt .diplom { jahr := 2027, monat := 1, tag := 1 } ⟨1800, 1800, 3⟩ = ja := by
  decide

/-- Vor dem Beginn der Fassung ist die Fach-Ausbildung `offen`, auch bei ausreichendem Umfang. -/
theorem fach_vor_fassung_offen :
    umfangErfuellt .fach { jahr := 2025, monat := 6, tag := 1 } ⟨1200, 1200, 2⟩ = offen := by
  decide

/-- Ausgewiesen (vergleicht nur Konstanten). Fortbildung: die Fach-Sozialbetreuerin braucht das Doppelte der Heimhelferin (§ 13 Abs 1 und 2: 32 zu 16 Stunden), in zwei Jahren. -/
theorem fortbildung_fach_doppelt : fortbildungStunden .fach = 2 * fortbildungStunden .heimhelfer := by
  decide

/-- Nicht-Leerheit: 16 Stunden erfüllen die Pflicht der Heimhelferin (`ja`), 15 nicht (`nein`). -/
theorem beispiel_fortbildung_grenze :
    fortbildungErfuellt .heimhelfer 16 = ja ∧ fortbildungErfuellt .heimhelfer 15 = nein := by
  decide

-- Grenzen der Diplom-Ausbildung, der Heimhilfe-Theorie und der Diplom-Fortbildung.
example : umfangErfuellt .diplom ⟨2027, 1, 1⟩ ⟨1800, 1800, 2⟩ = nein ∧ umfangErfuellt .diplom ⟨2027, 1, 1⟩ ⟨1799, 1800, 3⟩ = nein ∧
    umfangErfuellt .diplom ⟨2027, 1, 1⟩ ⟨1800, 1799, 3⟩ = nein ∧ umfangErfuellt .heimhelfer ⟨2027, 1, 1⟩ ⟨199, 200, 0⟩ = nein := by decide
example : umfangErfuellt .heimhelfer ⟨2020, 1, 1⟩ ⟨200, 200, 0⟩ = ja ∧ umfangErfuellt .heimhelfer ⟨2013, 12, 31⟩ ⟨200, 200, 0⟩ = offen := by
  decide
example : fortbildungErfuellt .diplom 32 = ja ∧ fortbildungErfuellt .diplom 31 = nein := by decide

end AustrianLawLean.WrSBBG
