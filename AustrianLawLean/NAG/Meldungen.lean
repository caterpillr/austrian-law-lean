import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Niederlassungs- und Aufenthaltsgesetz: Meldungen an die Behörde (§ 19 Abs 6 und 11 NAG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. NAG § 19 (`NOR40277976`). Gesetzesnummer `20004242`.

Zitate:
* **§ 19 Abs 6 Satz 1 NAG** (`NOR40277976`): „Der Fremde hat der Behörde eine Zustelladresse und im Fall ihrer Änderung
  während des Verfahrens die neue Zustelladresse unverzüglich bekannt zu geben.“
* **§ 19 Abs 11 Satz 1 NAG** (`NOR40277976`): „Den Verlust und die Unbrauchbarkeit eines Aufenthaltstitels oder einer
  Dokumentation des unionsrechtlichen Aufenthaltsrechts sowie Änderungen der dem Inhalt eines Aufenthaltstitels oder einer
  Dokumentation des unionsrechtlichen Aufenthaltsrechts zugrunde gelegten Identitätsdaten, hat der Fremde der Behörde
  unverzüglich zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "NAG §19" --gericht Vwgh` (133 Treffer). Keine Entscheidung wurde für diese
Meldepflichten ausgewertet.

## Befunde

* **Befund:** Eine neue Adresse ist nach Abs 6 nur während eines Verfahrens bekannt zu geben; die Identitätsdaten immer
  (`adresse_beispiele`).

## Nicht modelliert

* Weitere Anzeigen (§§ 27 Abs 4, 51 Abs 3, 54 Abs 6), etwa nach Tod, Wegzug oder Scheidung des Zusammenführenden.

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p19/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs6/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs6/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs8: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs9: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs10: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs11/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs12: keine Meldefrist dieses Moduls
@nicht-modelliert p19/abs13: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 Abs 6, 11 NAG | `adresse_beispiele`, `nag_verlust_frist`

namespace AustrianLawLean.NAG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 19 Abs 6: Frist für eine neue Zustelladresse; `none` außerhalb eines Verfahrens.
    @key p19/abs6/satz1 -/
def adressFrist (waehrendVerfahren : Bool) : Option Meldefrist :=
  if waehrendVerfahren then some .unverzueglich else none

/-- § 19 Abs 11: Frist der Meldung von Verlust, Unbrauchbarkeit oder geänderten Identitätsdaten.
    @key p19/abs11/satz1 -/
def verlustFrist : Meldefrist := .unverzueglich

theorem adresse_beispiele : adressFrist true = some .unverzueglich ∧ adressFrist false = none := by decide

theorem nag_verlust_frist : verlustFrist = .unverzueglich := by decide

end AustrianLawLean.NAG.Meldungen
