import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Kärntner Vergaberechtsschutzgesetz 2018: Fristen der Nachprüfung, Vorverfahren-Hemmung, Entscheidungsfrist (§§ 15, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000328, Gesamtfassung vom 23. Dezember 2026 (LGBl. Nr. 84/2018, zuletzt
geändert durch LGBl. Nr. 47/2025). Dokumentnummern: § 15 `LKT40012397`, § 20 `LKT40012402`, § 3 `LKT40012385`, § 4 `LKT40012386`,
§ 33 `LKT40012415`. Die übrigen Zitate stehen im Modul `LandesVergabe.Nachpruefung` (Kopf).

**§ 15 Abs 1 K-VergRG 2018** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer
Übermittlung bzw. Bereitstellung der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen
zehn Tagen einzubringen, bei einer Übermittlung über den Postweg oder einen anderen geeigneten Weg binnen 15 Tagen.“

**§ 15 Abs 2 K-VergRG 2018** (Auszug): „Bei der Durchführung einer Direktvergabe beträgt die Frist zehn Tage ab dem Zeitpunkt,
in dem der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“

**§ 15 Abs 4 K-VergRG 2018** (Auszug): „Der Fortlauf der Fristen gemäß Abs. 1 bis 3 wird für die Dauer eines Vorverfahrens nach
§§ 3 und 4 gehemmt. Der Tag des Einlangens eines Antrages auf Durchführung eines Vorverfahrens … ist nicht in die Fristen … einzurechnen.“

**§ 20 K-VergRG 2018**: „Über Anträge auf Nichtigerklärung von Entscheidungen eines Auftraggebers ist spätestens zwei Monate nach
Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Gesetz gilt seit dem Tag nach seiner Kundmachung (§ 33 Abs 1; LGBl. Nr. 84/2018). Das Kundmachungsdatum steht im Wortlaut nicht und ist
deshalb die Eingabe `inkraft`. Verfahren, die bei Inkrafttreten bei der Ombudsstelle oder beim Landesverwaltungsgericht anhängig waren, laufen
nach dem bisherigen Recht weiter (§ 33 Abs 2). Der Wortlaut sagt nicht, wie die Übergangsregel auf eine Frist nach § 15 wirkt; das Modell
nimmt keine Lesart dazu vor.
Für einen Stichtag vor dem Inkrafttreten gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Hemmung (§ 15 Abs 4) als Fortlaufshemmung:** Der VwGH liest die Hemmung als Fortlaufshemmung: Die Frist ruht, und der
  Rest läuft nach dem Ende des Vorverfahrens weiter, so dass sich die Frist um die Zeit der Hemmung verlängert (VwGH Ra 2023/04/0014,
  ECLI:AT:VWGH:2025:RA2023040014.L01). Das Vorverfahren endet mit der Übermittlung der Empfehlung, spätestens mit Ablauf der
  Stellungnahmefrist von zwei Wochen (§ 4 Abs 2; L05). Der Einlangenstag zählt nicht mit (§ 15 Abs 4 Satz 2), er ruht also zusätzlich. Das Modell deckelt die gehemmten Tage deshalb bei 15 (`gehemmteTageMax`: der Einlangenstag und 14 Tage).
  Gehemmt wird nur durch das eigene Vorverfahren des Unternehmers (L06).
* **Entscheidungsfrist (§ 20) als Ordnungsfrist:** Das Gesetz knüpft an die Überschreitung keine Rechtsfolge. Das Modell
  stellt nur fest, ob die Entscheidung innerhalb der zwei Monate liegt (`innerhalbMonate`).

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (VwGH, Normtreffer „LVergRG Krnt 2018 §15“, dazu die Rechtssätze L01 bis L06):
* VwGH Ra 2023/04/0014, 26. November 2025, ECLI:AT:VWGH:2025:RA2023040014.L01: »der noch nicht abgelaufene Teil der Frist läuft bei
  Wegfall des Hemmungsgrundes weiter« (Fortlaufshemmung).
* ECLI:AT:VWGH:2025:RA2023040014.L03: Die Frist für den Antrag bei der Ombudsstelle richtet sich nach § 15 (dieselbe Frist, ob Vorverfahren
  oder nicht).
* ECLI:AT:VWGH:2025:RA2023040014.L05: »Die Fortlaufshemmung gemäß § 15 Abs. 4 K-VergRG 2018 endet mit dem Ende des Vorverfahrens«.
* ECLI:AT:VWGH:2025:RA2023040014.L06: Die Hemmung betrifft nur das Vorverfahren, das der Unternehmer selbst veranlasst; ein Vorverfahren
  eines anderen Unternehmers hemmt nicht.
Für § 20 gab es im Treffer keine Entscheidung. Die Suche nach Entscheidungen des Lvwg zu dieser Fassung ergab keinen Treffer zu § 15 oder § 20.

## Befunde

* **Gleiche Frist wie in Salzburg, Burgenland und der Steiermark (`kaernten_wie_gemeinsam`):** Die Nachprüfungsfrist des Abs 1 ist
  in den Gesetzen gleich; Unterschiede bei der Hemmung (nur Kärnten kennt das Vorverfahren vor der Ombudsstelle) und bei der
  Entscheidungsfrist (Burgenland: sechs Wochen) sind eigene Sätze.
* **Die Hemmung ist gedeckelt (`hemmung_gedeckelt`):** Die gehemmten Tage sind höchstens 15; ein längeres Vorverfahren gibt es nach
  § 4 Abs 2 nicht (die Stellungnahme ist binnen zwei Wochen abzugeben).

## Nicht modelliert

* Die Ombudsstelle selbst (§§ 2 bis 4: Bestellung, Zuständigkeit, Empfehlung), das Verbot des Zuschlags während des Vorverfahrens (§ 3 Abs 9).
* § 14 (Antragsrecht: Interesse und Schaden) und § 16 (Inhalt des Antrags) als Voraussetzung; das Fristmodell setzt sie voraus.
* Die einstweilige Verfügung (§§ 22 bis 24) und das Feststellungsverfahren (§§ 25 bis 29), mit deren Fristen.
* Gebühren (§ 11, Verordnung der Landesregierung) und Gebührenersatz (§ 12).
* Die Übergangsbestimmung (§ 33 Abs 2 und 3): Verfahren nach dem K-VergRG 2014 laufen nach dem alten Recht weiter.
-/

-- Modultabelle: § 15 Abs 1, 2 und 4, § 20 K-VergRG 2018: Nachprüfungsfristen, Hemmung im Vorverfahren, Entscheidungsfrist | `kaernten_wie_gemeinsam`, `hemmung_gedeckelt`

namespace AustrianLawLean.KtnVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Geltungsbeginn (§ 33 K-VergRG 2018): die Frist des § 15 Abs 1 gilt ab dem Inkrafttreten `inkraft` für den Stichtag `stichtag` (Einleitung
des Verfahrens); davor gibt das Modell kein Ergebnis. -/
def antragsfristFuer (inkraft stichtag : Datum) (w : Zustellweg) : Option Nat :=
  antragsfristAb inkraft stichtag w


/-- § 15 Abs 1 K-VergRG 2018: die Nachprüfungsfrist nach dem Zustellweg (zehn bzw. 15 Tage). -/
abbrev frist (w : Zustellweg) : Nat := antragsfristTage w

/-- § 15 Abs 4 K-VergRG 2018 (VwGH Ra 2023/04/0014, L01 und L05): höchstens so viele Tage ruht der Fristenlauf, wie das Vorverfahren
dauert; es endet spätestens mit der Stellungnahmefrist von zwei Wochen (§ 4 Abs 2). -/
def gehemmteTageMax : Nat := 15

/-- § 15 Abs 4 K-VergRG 2018 als Fortlaufshemmung: Das Fristende, wenn während des eigenen Vorverfahrens `hemmung` Tage ruhen; die
gehemmten Tage werden auf `gehemmteTageMax` begrenzt. -/
def fristendeMitHemmung (beginn : Datum) (w : Zustellweg) (hemmung : Nat) : Fristende.Ende :=
  fristende beginn (frist w + min hemmung gehemmteTageMax)

/-- Die Hemmung ist nach oben gedeckelt: Eine Hemmung von 100 Tagen wirkt wie eine von 15 Tagen (das Vorverfahren endet spätestens mit
der Stellungnahmefrist). -/
theorem hemmung_gedeckelt (beginn : Datum) (w : Zustellweg) :
    fristendeMitHemmung beginn w 100 = fristende beginn (frist w + 15) := by
  unfold fristendeMitHemmung gehemmteTageMax
  simp

/-- § 20 K-VergRG 2018: Die Entscheidung über den Antrag auf Nichtigerklärung soll innerhalb von zwei Monaten nach Einlangen
ergehen. -/
def entscheidungsfristMonate : Nat := 2

/-- Die Zahlen des Kärntner Gesetzes: zehn Tage elektronisch (§ 15 Abs 1), zehn Tage Direktvergabe (§ 15 Abs 2). -/
theorem kaernten_wie_gemeinsam :
    frist .elektronischOderBekanntmachung = 10 ∧ direktvergabeFristTage = 10 := by
  decide

/-- Beispiel: Zustellung elektronisch am Montag, 2. März 2026. Die Frist läuft zehn Tage; das Ende ist Donnerstag, 12. März 2026.
Mit einer Hemmung von 14 Tagen (Vorverfahren) endet sie am Donnerstag, 26. März 2026; mit dem Einlangenstag (15 Tage) am Freitag, 27. März 2026. -/
example : fristendeMitHemmung ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung 14 = .am (⟨2026, 3, 26⟩ : Datum).toTag ∧
    fristendeMitHemmung ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung 15 = .am (⟨2026, 3, 27⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist: Einlangen am 31. Jänner 2026, Entscheidung am 31. März 2026 ist innerhalb der zwei Monate. -/
example : innerhalbMonate ⟨2026, 1, 31⟩ ⟨2026, 3, 31⟩ entscheidungsfristMonate = true := by
  decide +kernel

end AustrianLawLean.KtnVergRSG.Nachpruefung
