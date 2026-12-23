import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Salzburger Vergabekontrollgesetz 2018: Fristen der Nachprüfung und Entscheidungsfrist (§§ 13, 18)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001173, Gesamtfassung vom 23. Dezember 2026 (LGBl. Nr. 63/2018, zuletzt
geändert durch LGBl. Nr. 16/2025). Dokumentnummern: § 13 `LSB40021353`, § 18 `LSB40021358`, § 12 `LSB40021352`,
§ 3 `LSB40021343` (Senate). Die übrigen Zitate stehen im Modul `LandesVergabe.Nachpruefung` (Kopf).

**§ 13 Abs 1 S.VKG 2018** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer Übermittlung
der Entscheidung bzw Bereitstellung der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen
zehn Tagen einzubringen, bei einer Übermittlung über den Postweg oder einem anderen geeigneten Weg binnen 15 Tagen.“

**§ 13 Abs 2 S.VKG 2018** (Auszug): „Bei der Durchführung einer Direktvergabe beträgt die Frist zehn Tage ab dem Zeitpunkt, in dem
der Antragsteller bzw die Antragstellerin von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“

**§ 18 S.VKG 2018**: „Über Anträge auf Nichtigerklärung von Entscheidungen eines Auftraggebers bzw einer Auftraggeberin ist
unverzüglich, spätestens sechs Wochen nach Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Gesetz tritt mit dem Tag nach seiner Kundmachung in Kraft und hebt das S.VKG 2007 auf (§ 30 Abs 1). Das Kundmachungsdatum steht im
Wortlaut nicht; es ist die Eingabe `inkraft`. Beim Landesverwaltungsgericht anhängige Verfahren sind nach der Rechtslage zu führen, die bei
der Einleitung des Vergabeverfahrens galt (§ 30 Abs 2). Vor dem Inkrafttreten gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Entscheidungsfrist als Ordnungsfrist:** § 18 nennt keine Rechtsfolge für eine spätere Entscheidung. Das Modell stellt nur fest,
  ob der Tag der Entscheidung innerhalb von sechs Wochen liegt (42 Tage, `innerhalbTage`).
* **Kein Vorverfahren:** Im Salzburger Gesetz gibt es, anders als in Kärnten, kein Vorverfahren vor einer Ombudsstelle, das die
  Frist des § 13 hemmt. Das Modell kennt deshalb keine Hemmung.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (VwGH, Normtreffer „LVergKG Slbg 2018 §13“, zwei Rechtssätze):
* VwGH Ro 2021/04/0035, 28. März 2023, ECLI:AT:VWGH:2023:RO2021040035.J06: Bei einem Verhandlungsverfahren mit vorheriger
  Bekanntmachung ist es zulässig, die Ausschreibungsunterlagen anzufechten »die verlängerte Frist des § 13 Abs. 3 Slbg LVergKG 2018«
  heranzuziehen. Das bestätigt die Verlängerung nach Abs 3 in einem Verfahrensfall.
* ECLI:AT:VWGH:2023:RO2021040035.J04: Für die Anfechtung von Ausschreibungsunterlagen sollte in der Regel ein längerer Zeitraum
  eingeräumt werden, weil Rechtswidrigkeiten erst bei der Angebotserstellung hervorkommen. Das ist eine Begründung, keine Frist; das Modell
  übernimmt sie nicht als Regel.
Für § 18 (sechs Wochen) gab es im Treffer keine Entscheidung. Die Lvwg-Treffer zu dieser Fassung betreffen andere Bestimmungen.

## Befunde

* **Salzburg entscheidet schneller als Kärnten (`salzburg_sechs_wochen_kaernten_zwei_monate`):** Für Nichtigerklärungen gilt in
  Salzburg eine Frist von sechs Wochen (§ 18), in Kärnten zwei Monate (§ 20 K-VergRG 2018). Die Nachprüfungsfrist des § 13 Abs 1 ist
  in beiden Ländern gleich. Die zwei Entscheidungsfristen sind verschiedene Sätze und werden nicht vermischt.
* **Die Antragsfrist ist im Land gleich wie in den übrigen Gesetzen (`salzburg_frist_wie_gemeinsam`):** zehn Tage elektronisch,
  15 Tage auf dem Postweg, zehn Tage bei der Direktvergabe.

## Nicht modelliert

* Antragsvoraussetzungen (§ 12 Abs 1: Interesse und Schaden) und der Inhalt des Antrags (§ 14); das Fristmodell setzt sie voraus.
* § 12 Abs 2 (Ausscheiden und Zuschlag zusammen), § 13 Abs 3 (Verlängerung der Ausschreibung) nur insoweit, wie es das gemeinsame
  Modell `ausschreibungsFristTage` abbildet (die Schwelle 17 Tage bzw. 22 Tage stimmt mit § 13 Abs 3 überein).
* Die Senate (§ 3), der Einzelrichter (§ 4), die Verfahrenshilfe (§ 9) und die Gebühren (§§ 10, 11).
* Das Feststellungsverfahren (§§ 23 ff) und die Fristen dafür.
-/

-- Modultabelle: § 13 Abs 1 bis 3 und § 18 S.VKG 2018: Nachprüfungsfristen, Direktvergabe, Entscheidungsfrist sechs Wochen | `salzburg_frist_wie_gemeinsam`, `salzburg_sechs_wochen_kaernten_zwei_monate`

namespace AustrianLawLean.SbgVergKG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Geltungsbeginn (§ 30 S.VKG 2018): die Frist des § 13 Abs 1 gilt für Vergabeverfahren, die ab `inkraft` eingeleitet wurden (`stichtag`);
davor gibt das Modell kein Ergebnis. -/
def antragsfristFuer (inkraft stichtag : Datum) (w : Zustellweg) : Option Nat :=
  antragsfristAb inkraft stichtag w


/-- § 18 S.VKG 2018: die Entscheidung über die Nichtigerklärung ist spätestens sechs Wochen (42 Tage) nach Einlangen zu treffen. -/
def entscheidungsfristTage : Nat := 42

/-- § 13 Abs 1 S.VKG 2018: Nachprüfungsfrist elektronisch zehn Tage, auf dem Postweg 15 Tage. -/
theorem salzburg_frist_wie_gemeinsam :
    antragsfristTage .elektronischOderBekanntmachung = 10 ∧ antragsfristTage .postOderAnders = 15 ∧
    direktvergabeFristTage = 10 := by
  decide

/-- Der Unterschied zu Kärnten: § 18 S.VKG 2018 nennt sechs Wochen, § 20 K-VergRG 2018 zwei Monate. Die Frist vom 2. März 2026
endet in Salzburg am 13. April 2026 (42 Tage); der 14. April 2026 ist schon außerhalb. -/
theorem salzburg_sechs_wochen_kaernten_zwei_monate :
    innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ entscheidungsfristTage = true ∧
    innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ entscheidungsfristTage = false ∧
    innerhalbMonate ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ 2 = true := by
  decide +kernel

/-- Beispiel für die Nachprüfung der Ausschreibung: Angebotsfrist 23 Tage, elektronische Unterlagen; die Frist des § 13 Abs 1 ist
verlängert bis zum 16. Tag (23 − 7). -/
example : ausschreibungsFristTage true .elektronischOderBekanntmachung 23 = 16 := by
  decide +kernel

end AustrianLawLean.SbgVergKG.Nachpruefung
