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

Das Gesetz tritt mit dem Tag nach seiner Kundmachung in Kraft und hebt das S.VKG 2007 auf (§ 30 Abs 1), laut RIS seit dem
28. August 2018 (`inkraft`). Die Novelle LGBl. Nr. 16/2025 betrifft die §§ 4 und 28 (§ 30 Abs 3), nicht die §§ 13 und 18. Beim Landesverwaltungsgericht anhängige Verfahren sind nach der Rechtslage zu führen, die bei
der Einleitung des Vergabeverfahrens galt (§ 30 Abs 2). Für ein früher eingeleitetes Vergabeverfahren gibt das Modell kein Ergebnis (`none`).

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

* **Sechs Wochen für die Nichtigerklärung (`sechs_wochen_grenze`):** § 18 setzt sechs Wochen ab dem Einlangen.

## Nicht modelliert

* § 12 Abs 2 (gemeinsame Anfechtung des Ausscheidens mit der Zuschlagsentscheidung).

* Antragsvoraussetzungen (§ 12 Abs 1: Interesse und Schaden) und der Inhalt des Antrags (§ 14); das Fristmodell setzt sie voraus.
* § 12 Abs 2 (Ausscheiden und Zuschlag zusammen), § 13 Abs 3 (Verlängerung der Ausschreibung) nur insoweit, wie es das gemeinsame
  Modell `ausschreibungsFristTage` abbildet (die Schwelle 17 Tage bzw. 22 Tage stimmt mit § 13 Abs 3 überein).
* Die Senate (§ 3), der Einzelrichter (§ 4), die Verfahrenshilfe (§ 9) und die Gebühren (§§ 10, 11).
* Das Feststellungsverfahren (§§ 23 ff) und die Fristen dafür.
-/

-- Modultabelle: § 13 Abs 1 bis 3 und § 18 S.VKG 2018: Nachprüfungsfristen, Direktvergabe, Entscheidungsfrist sechs Wochen | `sechs_wochen_grenze`

namespace AustrianLawLean.SbgVergKG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- § 30 Abs 1: in Kraft seit dem Tag nach der Kundmachung, laut RIS seit dem 28. August 2018. -/
def inkraft : Datum := ⟨2018, 8, 28⟩

/-- § 13 Abs 1 und 2 S.VKG 2018: die Nachprüfungsfrist in Tagen (zehn bzw. 15 Tage); bei einer Direktvergabe (`direktvergabe`) zehn
Tage ab Kenntnis. -/
def frist (eingeleitet : Datum) (direktvergabe : Bool) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (if direktvergabe then direktvergabeFristTage else antragsfristTage w)

/-- § 18 S.VKG 2018: Liegt die Entscheidung innerhalb von sechs Wochen (42 Tagen) nach Einlangen? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) : Option Wertung.Wertung :=
  abInkraft inkraft eingeleitet (innerhalbTage einlangen entscheidung 42)

/-- § 13 Abs 3 S.VKG 2018: Nachprüfung der Ausschreibung, als Zahl der Tage ab der Bekanntmachung (`ausschreibungsFristFuer`: Schwelle 17 bzw.
22 Tage, Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger Bekanntmachung). -/
def ausschreibungsTage (eingeleitet : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Option Nat :=
  abInkraft inkraft eingeleitet (ausschreibungsFristFuer direktMitBek elektronisch w angebotsfrist)

/-- § 13 Abs 3 S.VKG 2018: Bei 18 Tagen Angebotsfrist und elektronischen Unterlagen elf Tage, bei 17 Tagen zehn. -/
example : ausschreibungsTage ⟨2026, 1, 5⟩ false true .elektronischOderBekanntmachung 18 = some 11 ∧
    ausschreibungsTage ⟨2026, 1, 5⟩ false true .elektronischOderBekanntmachung 17 = some 10 := by
  decide +kernel

/-- Übergang: Am 28. August 2018 eingeleitet gilt das Gesetz, am Tag davor gibt das Modell kein Ergebnis. -/
theorem geltungsbeginn_grenze :
    frist ⟨2018, 8, 27⟩ false .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 8, 28⟩ false .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 18: Bei Einlangen am 2. März 2026 ist der 13. April 2026 noch innerhalb, der 14. April nicht mehr. -/
theorem sechs_wochen_grenze :
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by
  decide +kernel

/-- § 13 Abs 2: Bei der Direktvergabe gilt auch auf dem Postweg die Frist von zehn Tagen. -/
example : frist ⟨2026, 1, 5⟩ true .postOderAnders = some 10 ∧ frist ⟨2026, 1, 5⟩ false .postOderAnders = some 15 := by
  decide +kernel

end AustrianLawLean.SbgVergKG.Nachpruefung
