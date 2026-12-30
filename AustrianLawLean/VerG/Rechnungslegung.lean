import AustrianLawLean.VerG.Aufbewahrung

/-!
# Verein: Einnahmen-Ausgaben-Rechnung oder Jahresabschluss (§§ 21, 22 VerG)

Fassung: RIS, abgerufen am 30. Dezember 2026, wortgleich in der Fassung zum 2. Jänner 2027, CC BY 4.0. Vereinsgesetz 2002, Gesetzesnummer `20001917`: § 21 (`NOR40029832`), § 22 (`NOR40167773`).

Zitate:
* **§ 21 Abs 1 Satz 3 VerG 2002:** „Zum Ende des Rechnungsjahrs hat das Leitungsorgan innerhalb von fünf Monaten eine Einnahmen- und Ausgabenrechnung samt Vermögensübersicht zu erstellen.“
* **§ 22 Abs 1 Satz 3 VerG 2002:** „Die Verpflichtung zur Aufstellung eines Jahresabschlusses entfällt, sobald der Schwellenwert in zwei aufeinander folgenden Rechnungsjahren nicht mehr überschritten wird.“
* **§ 22 Abs 2 Satz 1 VerG 2002:** „Das Leitungsorgan eines Vereins, dessen gewöhnliche Einnahmen oder gewöhnliche Ausgaben in zwei aufeinander folgenden Rechnungsjahren jeweils höher als 3 Millionen Euro waren oder dessen jährliches Aufkommen an im Publikum gesammelten Spenden in diesem Zeitraum jeweils den Betrag von einer Million Euro überstieg, hat einen erweiterten Jahresabschluss (Bilanz, Gewinn- und Verlustrechnung, Anhang) aufzustellen und überdies für die Abschlussprüfung durch einen Abschlussprüfer gemäß Abs. 4 zu sorgen.“

## Rechtsprechung

Nicht eigens abgefragt; `VerG.Aufbewahrung` hat am 25. Dezember 2026 zu § 22 keine Rechtssätze der Justiz gefunden.

## Befunde

* **Wegfall erst nach zwei Jahren:** Ein einzelnes Jahr unter der Grenze genügt nicht (`ein_jahr_darunter_bleibt`).

## Nicht modelliert

* @nicht-modelliert p21/abs1/satz1: Sorge für die Finanzlage; kein Schwellenwert.
* @nicht-modelliert p21/abs1/satz2: Einrichtung eines Rechnungswesens; Wertung.
* @nicht-modelliert p21/abs1/satz4: Dauer des Rechnungsjahrs.
* @nicht-modelliert p21/abs2: Prüfung durch die Rechnungsprüfer.
* @nicht-modelliert p21/abs3: Inhalt des Prüfungsberichts.
* @nicht-modelliert p21/abs4: Umgang mit dem Prüfungsbericht.
* @nicht-modelliert p21/abs5: Mitgliederversammlung bei schweren Verstößen.
* @nicht-modelliert p22/abs2/satz2: Anwendung der UGB-Vorschriften.
* @nicht-modelliert p22/abs2/satz3: Angaben im Anhang.
* @nicht-modelliert p22/abs2/satz4: Aufgaben des Abschlussprüfers.
* @nicht-modelliert p22/abs2/satz5: Wegfall der Prüfungspflicht.
* § 22 Abs 3: Rechnungskreise öffentlicher Förderungen mit gleichwertiger Prüfung bleiben bei den Schwellen außer Betracht.
* Die Prüfung durch Rechnungsprüfer (§ 21 Abs 2 bis 5) und die sinngemäß anzuwendenden Bestimmungen des UGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 22 VerG (Rechnungslegung des Vereins) | `erweitert_grenzen`, `ein_jahr_darunter_bleibt`

namespace AustrianLawLean.VerG.Rechnungslegung

open AustrianLawLean.Grundlagen.Wertung

/-- § 21 Abs 1 Satz 3: Monate für die Einnahmen- und Ausgabenrechnung samt Vermögensübersicht.
    @key 20001917/p21/abs1/satz3 -/
def erstellungsfristMonate : Nat := 5

/-- § 22 Abs 2 Satz 1: Grenze für Einnahmen oder Ausgaben, in Cent. -/
def erweitertGrenzeCent : Nat := 300000000

/-- § 22 Abs 2 Satz 1: Grenze für im Publikum gesammelte Spenden, in Cent. -/
def spendenGrenzeCent : Nat := 100000000

/-- § 22 Abs 2 Satz 1: erweiterter Jahresabschluss und Abschlussprüfer. `ja`: in beiden Jahren dieselbe Größe über ihrer Grenze (Einnahmen, Ausgaben oder Spenden);
    `offen`: in beiden Jahren eine, aber nicht dieselbe, weil der Wortlaut das offen lässt.
    @key 20001917/p22/abs2/satz1 -/
def erweitert (einnahmen1 ausgaben1 spenden1 einnahmen2 ausgaben2 spenden2 : Nat) : Wertung :=
  if (erweitertGrenzeCent < einnahmen1 ∧ erweitertGrenzeCent < einnahmen2) ∨ (erweitertGrenzeCent < ausgaben1 ∧ erweitertGrenzeCent < ausgaben2) ∨
      (spendenGrenzeCent < spenden1 ∧ spendenGrenzeCent < spenden2) then .ja
  else if (erweitertGrenzeCent < einnahmen1 ∨ erweitertGrenzeCent < ausgaben1 ∨ spendenGrenzeCent < spenden1) ∧
      (erweitertGrenzeCent < einnahmen2 ∨ erweitertGrenzeCent < ausgaben2 ∨ spendenGrenzeCent < spenden2) then .offen
  else .nein

/-- § 22 Abs 1 Satz 3: Die Pflicht zum Jahresabschluss bleibt, solange der Schwellenwert nicht in zwei Jahren hintereinander unterschritten wird.
    @key 20001917/p22/abs1/satz3 -/
def pflichtBleibt (ueberImVorjahr ueberImJahrDavor : Bool) : Bool := ueberImVorjahr || ueberImJahrDavor

theorem erweitert_grenzen :
    erweitert 300000000 0 0 300000000 0 0 = .nein ∧ erweitert 300000001 0 0 300000001 0 0 = .ja ∧ erweitert 0 300000001 0 0 300000001 0 = .ja ∧
    erweitert 0 0 100000001 0 0 100000001 = .ja ∧ erweitert 0 0 100000000 0 0 100000000 = .nein ∧ erweitert 300000001 0 0 0 0 100000001 = .offen ∧
    erweitert 300000001 0 0 300000000 0 0 = .nein ∧ erweitert 0 300000001 0 0 0 100000001 = .offen ∧ erweitert 0 0 100000001 0 300000001 0 = .offen ∧
    erweitert 0 0 100000001 300000000 300000000 100000000 = .nein := by
  decide

/-- **Satz:** Liegt in einem Jahr jede Größe höchstens an ihrer Grenze, gibt es keinen erweiterten Abschluss, wie hoch das andere Jahr auch ist. -/
theorem erweitert_ein_jahr_an_der_grenze :
    [erweitert 300000000 0 0 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 300000000 0 0,
    erweitert 0 300000000 0 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 0 300000000 0,
    erweitert 0 0 100000000 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 0 0 100000000,
    erweitert 200000000 0 0 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 200000000 0 0,
    erweitert 0 200000000 0 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 0 200000000 0,
    erweitert 0 0 1000 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 0 0 1000,
    erweitert 300000000 300000000 100000000 400000000 400000000 200000000,
    erweitert 400000000 400000000 200000000 300000000 300000000 100000000].all (· = .nein) = true := by
  decide

theorem ein_jahr_darunter_bleibt : pflichtBleibt true false = true ∧ pflichtBleibt false true = true ∧ pflichtBleibt false false = false ∧ erstellungsfristMonate = 5 := by decide

end AustrianLawLean.VerG.Rechnungslegung
