import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Führerscheingesetz: verlorener Führerschein (§ 14 Abs 3 FSG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. FSG § 13 (`NOR40277339`), § 14 (`NOR40277402`). Gesetzesnummer `10012723`.

Zitate:
* **§ 14 Abs 3 Satz 1 und 2 FSG** (`NOR40277402`): „Im Falle des Abhandenkommens der in Abs. 1 genannten Dokumente hat
  der Besitzer des abhandengekommenen Dokumentes bei der Behörde oder der nächsten Dienststelle des öffentlichen
  Sicherheitsdienstes unverzüglich Anzeige zu erstatten. Die Bestätigung über diese Anzeige berechtigt zum Lenken von
  Kraftfahrzeugen bis zur Ausstellung des neuen Dokumentes, jedoch nicht länger als acht Wochen, gerechnet vom Tage des
  Abhandenkommens.“
* **§ 13 Abs 5 letzter Satz FSG** (`NOR40277339`): „Für die Durchführung weiterer Ergänzungen, wie etwa Änderung des Namens
  oder des Wohnsitzes, ist von der Behörde auf Antrag unter Vorlage der erforderlichen Dokumente die Herstellung eines neuen
  Führerscheines zu veranlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FSG 1997 §14" --gericht Vwgh` (41 Treffer). Keine Entscheidung wurde für die
hier gerechnete Frist ausgewertet; das Modul setzt den Wortlaut um.

## Befunde

* **Befund:** Die Anzeigebestätigung ersetzt den Führerschein höchstens acht Wochen ab dem Abhandenkommen (`fsg_bestaetigung_grenzen`).
* Eine Änderung von Name oder Wohnsitz ist nur auf Antrag im Führerschein nachzutragen (§ 13 Abs 5); eine Meldepflicht
  dafür enthält die gelesene Stelle nicht.

## Nicht modelliert

* Der Weg zum neuen Führerschein (§ 15) und der Führerschein im Ausland.

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p13/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p13/abs8: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs3/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p14/abs8: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 Abs 3 FSG | `fsg_verlust_frist`, `fsg_bestaetigung_grenzen`

namespace AustrianLawLean.FSG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 14 Abs 3 Satz 1: Frist für die Anzeige des abhandengekommenen Führerscheins.
    @key p14/abs3/satz1 -/
def verlustFrist : Meldefrist := .unverzueglich

/-- § 14 Abs 3 Satz 2: Berechtigt die Anzeigebestätigung noch zum Lenken? `tage`: Tage seit dem Abhandenkommen; höchstens
    acht Wochen (56 Tage), und nur bis der neue Führerschein ausgestellt ist.
    @key p14/abs3/satz2 -/
def bestaetigungGilt (tage : Nat) (neuerAusgestellt : Bool) : Bool :=
  !neuerAusgestellt && decide (tage ≤ 56)

theorem fsg_verlust_frist : verlustFrist = .unverzueglich := by decide

theorem fsg_bestaetigung_grenzen :
    bestaetigungGilt 56 false = true ∧ bestaetigungGilt 57 false = false ∧ bestaetigungGilt 10 true = false := by
  decide

end AustrianLawLean.FSG.Meldungen
