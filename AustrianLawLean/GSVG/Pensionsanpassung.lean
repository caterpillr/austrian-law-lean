import AustrianLawLean.ASVG.Pensionsanpassung2023bis2026

/-!
# GSVG: Pensionsanpassungen 2023 bis 2027 (§§ 401, 409, 416, 421, 427)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. § 401 (`NOR40248163`),
§ 409 (`NOR40256481`), § 416 (`NOR40265304`), § 421 (`NOR40275048`), § 427 (`NOR40280104`). BGBl. I Nr. 147/2026 ändert keine
dieser Bestimmungen.

Die Werte und Regeln stimmen mit §§ 775, 790, 807, 814 und 823 ASVG überein; sie stehen in
`ASVG.Pensionsanpassung2023bis2026` und werden hier aufgerufen. Eigen ist nur: Die Halbierung der ersten Anpassung trifft auch den
Anteil der einzelnen Pension (§ 401 Abs 3 Satz 2 und die Schlussteile von § 421 Abs 1 und § 427 Abs 1), und die Vervielfachung
der Hinterbliebenenpensionen ohne Auszahlungsbetrag nennt 2027 eine feste Zahl (§ 427 Abs 4).

Personenkreis: Bezieher einer Pension aus der gesetzlichen Pensionsversicherung, angepasst zum 1. Jänner 2023 bis 2027. Frühere
Anpassungen sind erledigt, spätere nicht kundgemacht (`none` bzw. offen).

Zitate:
* **§ 427 Abs 1 GSVG:** „wenn es nicht mehr als 6 930 € monatlich beträgt, um 2,95%;“ „wenn es über 6 930 € monatlich beträgt, um 204,44 €.“
* **§ 421 Abs 1 GSVG:** „wenn es nicht mehr als 2 500 € monatlich beträgt, um 2,7 %;“ „Auf den so ermittelten Erhöhungsbetrag ist § 50 Abs. 1a erster Satz entsprechend anzuwenden.“
* **§ 401 Abs 3 GSVG:** „Auf den so ermittelten Anteil des Erhöhungsbetrages ist § 50 Abs. 1a erster Satz entsprechend anzuwenden.“
* **§ 427 Abs 4 GSVG:** „die mit dem Hundertsatz von 60 bemessene Pension mit dem Faktor 1,0295 zu vervielfachen.“
* **§ 427 Abs 2 Z 3 GSVG:** „eine Teilpension nach § 4a APG in der Höhe, die sich bei Teilung der Teilpension durch jenen Faktor ergibt“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Rechtssätze Justiz: `GSVG §427` 0 Treffer; die übrigen Paragraphen, VwGH und VfGH nicht
abgefragt. **Analogie:** OGH 10 ObS 21/26z (zu § 790 ASVG, gleicher Wortlaut ‚Materiengesetz‘): Eine nur vertraglich anzupassende
Betriebspension zählt nicht mit; so rechnet die importierte Funktion.

## Befunde

* Die Anpassung nach dem GSVG ist für jedes Jahr 2023 bis 2027 dieselbe wie nach dem ASVG (`gsvg_anpassung_je_jahr`).
* Bei Stichtag im Vorjahr ist auch der Anteil der einzelnen Pension 2026 und 2027 halbiert (`gsvg_anteil_erste_anpassung`).

## Annahmen und Lesarten

* Beträge in Cent, Rundung auf Cent kaufmännisch (der Wortlaut sagt dazu nichts).
* ‚Stichtag im Vorjahr‘ meint den für § 50 Abs 1a maßgeblichen Stichtag der jeweiligen Pension. § 401 Abs 6 und § 50 Abs 1a in der
  damaligen Fassung: wie im ASVG-Modul.
* GSVG hat keine eigene Deckelregel für Sonderpensionen (anders als § 815 ASVG); sie ist hier nicht nachgebaut.

## Mutationstest

`tools/mutiere.py`, 31. Dezember 2026. Gleichwertig und darum nicht tötbar: die um 1 erhöhte Rundungskonstante in `hinterbliebene`
2027 (kein Rest 4999, weil der Faktor durch 5 teilbar ist) und `≤ 2027` statt `≤ 2026` (2027 ist davor abgefangen).
Die übrigen Überlebenden des ersten Laufs tötet `gsvg_anteil_erste_anpassung` und `gsvg_hinterbliebene_427`.

## Nicht modelliert

@nicht-modelliert p401/abs5/satz1-2: Meldungen der auszahlenden Stellen an den Träger; die Frist 31. Dezember 2022 ist abgelaufen
@nicht-modelliert p409/abs5/satz1-2: Meldungen der auszahlenden Stellen; die Frist 31. Dezember 2023 ist abgelaufen
@nicht-modelliert p416/abs5/satz1-2: Meldungen der auszahlenden Stellen; die Frist 31. Dezember 2024 ist abgelaufen
@nicht-modelliert p421/abs5/satz1-2: Meldungen der auszahlenden Stellen; die Frist 31. Dezember 2025 ist abgelaufen
@nicht-modelliert p427/abs7/satz1-2: Meldungen der auszahlenden Stellen an den Träger bis 31. Dezember 2026; Behördenfrist ohne Folge für die Höhe der Pension
@nicht-modelliert p427/abs5: Richtsätze 2027 (Faktor 1,033); die kundgemachten Beträge stehen in `GSVG.PvAusgleichszulage.grundrichtsatz`
@nicht-modelliert p427/abs6: Faktor 1,0295 für die Bonusbeträge 2027; die kundgemachten Beträge stehen in `ASVG.Pensionsbonus299a.betraege`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 401, 409, 416, 421, 427 GSVG (Pensionsanpassungen 2023 bis 2027) | `gsvg_anpassung_je_jahr`, `gsvg_anteil_erste_anpassung`, `gsvg_hinterbliebene_427`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Pensionsanpassung

open AustrianLawLean.ASVG.Pensionsanpassung2023bis2026 (Ergebnis Posten)

/-- § 401 Abs 1, § 409 Abs 1, § 416 Abs 1, § 421 Abs 1, § 427 Abs 1: Erhöhung des Gesamtpensionseinkommens in Cent im Jahr
    `jahr` ohne die Regeln zur ersten Anpassung; `none` für andere Jahre.
    @key p401/abs1/satz1
    @key p401/abs1/z1
    @key p401/abs1/z2
    @key p409/abs1/satz1
    @key p409/abs1/z1
    @key p409/abs1/z2
    @key p416/abs1/satz1
    @key p416/abs1/z1
    @key p416/abs1/z2
    @key p421/abs1/satz1
    @key p421/abs1/z1
    @key p421/abs1/z2
    @key p427/abs1/satz1
    @key p427/abs1/z1
    @key p427/abs1/z2 -/
def erhoehung (jahr gesamt : Nat) : Option Nat := ASVG.Pensionsanpassung2023bis2026.erhoehung jahr gesamt

/-- § 401 Abs 1 Schlussteil und Abs 6, § 421 Abs 1 und § 427 Abs 1 Schlussteil: Erhöhung mit den Regeln zur ersten Anpassung
    (`stichtagImVorjahr`): 2023 mindestens 2,9 % (bis zur Grenze, darüber offen), 2024 und 2025 ungekürzt (§ 407 Abs 3), 2026 und
    2027 die Hälfte.
    @key p401/abs1/s1
    @key p401/abs6
    @key p407/abs3
    @key p421/abs1/s1
    @key p427/abs1/s1 -/
def erstmalig (jahr : Nat) (stichtagImVorjahr : Bool) (gesamt : Nat) : Ergebnis :=
  ASVG.Pensionsanpassung2023bis2026.erstmalig jahr stichtagImVorjahr gesamt

/-- § 401 Abs 3, § 409 Abs 3, § 416 Abs 3, § 421 Abs 3, § 427 Abs 3: Erhöhung einer einzelnen Pension, die Teil des
    Gesamtpensionseinkommens `gesamt` ist. Bei Stichtag dieser Pension im Vorjahr 2026 und 2027 die Hälfte; 2023 ist sie nicht
    gerechnet (§ 50 Abs 1a in der damaligen Fassung nicht gelesen), 2024 und 2025 gibt es keine Halbierung.
    @key p401/abs3/satz1
    @key p401/abs3/satz2
    @key p409/abs3
    @key p416/abs3
    @key p421/abs3
    @key p427/abs3 -/
def anteil (jahr : Nat) (stichtagImVorjahr : Bool) (gesamt pension : Nat) : Option Nat :=
  if jahr = 2023 ∧ stichtagImVorjahr then none
  else (ASVG.Pensionsanpassung2023bis2026.anteil jahr gesamt pension).map fun a =>
    if stichtagImVorjahr ∧ (jahr = 2026 ∨ jahr = 2027) then (a + 1) / 2 else a

/-- § 401 Abs 2, § 409 Abs 2, § 416 Abs 2, § 421 Abs 2, § 427 Abs 2: Zählt der Posten im Jahr `jahr` zum Gesamtpensionseinkommen?
    Maßgebend sind die am 31. Dezember des Vorjahres geltenden Vorschriften, vor Ruhens- und Wegfallsbestimmungen.
    @key p401/abs2/satz1
    @key p401/abs2/satz2
    @key p401/abs2/satz3
    @key p401/abs2/satz4
    @key p401/abs2/s1
    @key p409/abs2/satz1
    @key p409/abs2/satz2
    @key p409/abs2/satz3
    @key p409/abs2/satz4
    @key p409/abs2/s1
    @key p416/abs2/satz1
    @key p416/abs2/satz2
    @key p416/abs2/satz3
    @key p416/abs2/satz4
    @key p421/abs2/satz1
    @key p421/abs2/satz2
    @key p421/abs2/satz3
    @key p421/abs2/satz4
    @key p421/abs2/s1
    @key p427/abs2/satz1
    @key p427/abs2/satz2
    @key p427/abs2/satz3
    @key p427/abs2/satz4
    @key p427/abs2/s1 -/
def zaehlt (jahr : Nat) (p : Posten) : Option Bool := ASVG.Pensionsanpassung2023bis2026.zaehlt jahr p

/-- § 401 Abs 2 Z 1 und 2 und die gleichlautenden Ziffern: Höhe, mit der eine Hinterbliebenen- oder
    Erwerbsunfähigkeitspension mit Erhöhung oder Verminderung (Teilpension) im Dezember eingeht.
    @key p401/abs2/z1
    @key p401/abs2/z2
    @key p409/abs2/z1
    @key p409/abs2/z2
    @key p416/abs2/z1
    @key p416/abs2/z2
    @key p421/abs2/z1
    @key p421/abs2/z2
    @key p427/abs2/z1
    @key p427/abs2/z2 -/
def hoeheImDezember (bemessen erhoehung verminderung : Nat) : Option Nat :=
  ASVG.Pensionsanpassung2023bis2026.hoeheImDezember bemessen erhoehung verminderung

/-- § 427 Abs 2 Z 3 (Anpassung 2027): Höhe, mit der eine Teilpension nach § 4a APG eingeht; `reduktion` in Hundertsteln Prozent
    der Arbeitszeitreduktion, gerechnet nur bei genau 25, 50 und 75 %.
    @key p427/abs2/z3 -/
def teilpensionHeranzuziehen (teilpension reduktion : Nat) : Option Nat :=
  ASVG.Pensionsanpassung2023bis2026.teilpensionHeranzuziehen teilpension reduktion

/-- § 401 Abs 4, § 409 Abs 4, § 416 Abs 4, § 421 Abs 4, § 427 Abs 4: Hinterbliebenenpension ohne Auszahlungsbetrag: die mit 60
    vH bemessene Pension mal Faktor in Zehntausendsteln. 2027 ist er 1,0295; für 2023 bis 2026 ist es der Anpassungsfaktor des
    Jahres, der Eingabe ist. `none` für andere Jahre.
    @key p401/abs4
    @key p409/abs4
    @key p416/abs4
    @key p421/abs4
    @key p427/abs4 -/
def hinterbliebene (jahr pension60 anpassungsfaktorZehntausendstel : Nat) : Option Nat :=
  if jahr = 2027 then some ((pension60 * 10295 + 5000) / 10000)
  else if 2023 ≤ jahr ∧ jahr ≤ 2026 then some ((pension60 * anpassungsfaktorZehntausendstel + 5000) / 10000)
  else none

/-! ## Sätze -/

/-- Grenzen und Fixbeträge je Jahr: an der Grenze und darüber der Fixbetrag, knapp darunter der Prozentsatz. -/
theorem gsvg_anpassung_je_jahr :
    erhoehung 2023 567000 = some 32886 ∧ erhoehung 2023 567001 = some 32886 ∧ erhoehung 2024 585000 = some 56745 ∧
    erhoehung 2024 100000 = some 9700 ∧ erhoehung 2025 606000 = some 27876 ∧ erhoehung 2026 250000 = some 6750 ∧
    erhoehung 2026 100000 = some 2700 ∧ erhoehung 2027 693000 = some 20444 ∧ erhoehung 2027 693001 = some 20444 ∧
    erhoehung 2027 100000 = some 2950 ∧ erhoehung 2022 100000 = none ∧ erhoehung 2028 100000 = none ∧
    erstmalig 2027 true 100000 = .betrag 1475 ∧ erstmalig 2026 true 100000 = .betrag 1350 ∧
    erstmalig 2025 true 100000 = .betrag 4600 ∧ erstmalig 2023 true 100000 = .mindestens 2900 := by decide +kernel

/-- Zwei Pensionen, zusammen 8 000 €: Der Anteil am Fixbetrag; mit Stichtag im Vorjahr 2027 und 2026 die Hälfte. -/
theorem gsvg_anteil_erste_anpassung :
    anteil 2027 false 800000 400000 = some 10222 ∧ anteil 2027 true 800000 400000 = some 5111 ∧
    anteil 2026 true 100000 100000 = some 1350 ∧ anteil 2026 true 100000 100 = some 2 ∧ anteil 2025 true 100000 100000 = some 4600 ∧
    anteil 2023 true 100000 100000 = none ∧ anteil 2023 false 100000 100000 = some 5800 ∧
    anteil 2027 false 100000 200000 = none ∧ anteil 2028 false 100000 100000 = none := by decide +kernel

theorem gsvg_gesamtpension_posten :
    zaehlt 2027 (.sonderpension true false) = some true ∧ zaehlt 2026 (.sonderpension true false) = some false ∧
    zaehlt 2027 .ausgleichszulage = some false ∧ zaehlt 2022 .kinderzuschuss = none ∧
    hoeheImDezember 100000 5000 20000 = some 85000 ∧ teilpensionHeranzuziehen 100000 5000 = some 200000 ∧
    teilpensionHeranzuziehen 100000 4000 = none := by decide +kernel

theorem gsvg_hinterbliebene_427 :
    hinterbliebene 2027 100000 0 = some 102950 ∧ hinterbliebene 2026 100000 10270 = some 102700 ∧
    hinterbliebene 2023 100000 10580 = some 105800 ∧ hinterbliebene 2022 100000 10180 = none ∧
    hinterbliebene 2028 100000 10300 = none ∧ hinterbliebene 2027 1000 0 = some 1030 ∧
    hinterbliebene 2026 1 4999 = some 0 ∧ hinterbliebene 2026 1 5000 = some 1 := by decide

end AustrianLawLean.GSVG.Pensionsanpassung
