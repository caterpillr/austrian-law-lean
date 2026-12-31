# Review 2026-12-29 (zweites): Futtermittelgesetz 1999 und Tiermaterialiengesetz

Zuerst Gesetzestext, gespeicherte frühere Fassungen, VStG §§ 22 und 31 und die Signaturen, dann das Modell, zuletzt das erste Review.
Lean nicht gebaut. Materialien zu BGBl. I Nr. 92/2020 nicht gelesen.

## Klasse 1: falsches rechtliches Ergebnis

**1.1 `FMG1999.Strafen.strafeAm`, `gerichtlich_nur_bis_2020`, Modulkopf, Modultabelle.** Ab 25. 7. 2020 fehlt in § 21 Abs 1 die Gerichtsklausel.
Dann gilt § 22 Abs 1 VStG (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung
nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ § 21 bestimmt
nichts anderes; Schweigen ist keine andere Bestimmung. `strafeAm ⟨2021, 3, 1⟩ .ja .nein` liefert „Verwaltungsübertretung bis 7 270 €“, richtig ist
`vorrangig`. Der Befund 1-A des ersten Reviews war für 2014 bis 2020 richtig; die Folgerung für die Zeit danach ist falsch.
Ändern: `gerichtlich` an jedem Tag anwenden; Satz und Kopf auf § 22 Abs 1 VStG stützen.

**1.2 `Fragen.TiereFutter.frage_futtermittel_hoechstbetrag`.** Die Frage nennt nur die strengere Strafe als Ausnahme und antwortet „Ja“. Bei einer
gerichtlich strafbaren Tat ist die Antwort „Nein“ (1.1). Ändern: Frage, Antwort und Satz um die Gerichtsklausel ergänzen.

**1.3 `frage_verfolgung_offen`, `verfolgungsfrist`, Kopf „Beginn der Verfolgungsfrist“.** Die Antwort „Das ist offen“ ist falsch: Für eine Tat vom
1. 3. 2016 nennt § 21 Abs 2 ein Jahr, und der Satz beweist `.einJahr`. Auch der Beginn ist geregelt: § 31 Abs 1 VStG (`NOR40205633`) rechnet ab
Abschluss der strafbaren Tätigkeit bzw. Ende des Verhaltens (späterer Erfolg: ab dem Erfolg). Ab 25. 7. 2020 gilt ebenfalls ein Jahr (§ 31 Abs 1
VStG). Befund 2-C des ersten Reviews hat das nicht erkannt. Ändern: Antwort „Ja“, Frage umbenennen, Kopf und Docstrings mit § 31 Abs 1 VStG.

## Klasse 2: Prosa gegen Modell, fehlende Bedingung

**2.1 `frage_lieferschein_aufbewahrung`.** Die Frage ist allgemein („noch aufbewahren?“), die Antwort „Nein“. § 132 Abs 1 BAO (`NOR12057374`):
„Bücher und Aufzeichnungen sowie die zu den Büchern und Aufzeichnungen gehörigen Belege sind sieben Jahre aufzubewahren“. Ein Lieferschein ist
in der Regel ein solcher Beleg. Ändern: nach § 18 Abs 2 FMG fragen und in der Antwort die sieben Jahre der BAO nennen (nicht modelliert).

**2.2 Gelesene frühere Fassungen fehlen; Prosa veraltet.** Die Fassungen liegen vor:
`NOR40033589` (§ 21, 20. 7. 2002 bis 20. 6. 2013) und `NOR40152413` (21. 6. bis 31. 12. 2013): gleicher Rahmen, gleiche Gerichtsklausel, ein Jahr.
`NOR40048335` (§ 14 TMG, 1. 1. 2004 bis 11. 1. 2013): schon 15 000 Euro, gleicher Vorrang. `NOR12143661` (§ 18, 1999 bis 2002): drei Jahre.
Trotzdem steht „nicht gelesen“ und „Sie kann einen anderen Rahmen haben“, und `frage_tiermaterial_strafe` sagt für 2012 nichts. `RIS-WANT.md`
steht in zwei Modulköpfen. Ändern: `fassungBeginn` auf 20. 7. 2002 (FMG § 21), 1. 1. 2004 (TMG § 14), 24. 7. 1999 (§ 18); Grenzsätze, Frage,
`stand/`-Notizen und Prüfblatt nachziehen.

**2.3 `Aufbewahrung.lean`, Lesart zum Beginn.** AGENTS.md verlangt einen Satz, der den Unterschied zeigt; er fehlt, obwohl das erste Review ihn als
erledigt führt. Das Beispiel im Kopf wählt den 2. 2. 2027, an dem beide Lesarten dasselbe ergeben, und ist unverständlich. Ändern: Satz
`pflichtAm ⟨2024, 12, 1⟩ ⟨2027, 12, 15⟩ ≠ pflichtAm ⟨2024, 12, 31⟩ ⟨2027, 12, 15⟩`; Kopf entsprechend.

## Klasse 3

* Abschnitt „Nicht modelliert“ in `TMatG/Strafen.lean`: § 4 TMG enthält eine eigene Frist („mindestens zwei Jahre lang aufzubewahren“). Das
  Prüfblatt führt § 4 als „no effect“, ohne ihn gelesen zu haben.
* `FMG1999/Strafen.lean`: § 19 Abs 1 (Gebühren werden dem Beschuldigten neben der Strafe im Straferkenntnis vorgeschrieben) unter „Nicht
  modelliert“ nennen. § 22 (Verfall): „no effect“ für Rahmen und Frist bestätigt. § 20: nicht ohne Wirkung, Abs 2 erweitert § 18 (im Modul genannt).
* Kein nicht-trivialer Satz und kein Rechtsprechungssatz (Mindestumfang nach AGENTS.md).

## Klasse 4

* `tmatg_gerichtlich_nicht_vu`: Docstring „ob `ja` oder `nein`“, der Satz gilt für jede Wertung.
* `Aufbewahrung.lean`, „Nicht modelliert“: andere Aufbewahrungspflichten stehen zweimal.
* `Aufbewahrung.lean`: „nicht im Zwischenspeicher geprüft“ ist Arbeitsnotiz und gehört nicht in den Kopf.

## Geprüft ohne Befund

7 270 € und 15 000 Euro als Obergrenzen; Grenze 24./25. 7. 2020; Zitate aus `NOR40152546`, `NOR40224915`, § 18 Abs 2 und § 14 TMG; Ende der drei
Jahre mit Ablauf des Jahrestags; `offen` bleibt offen. Rechtsprechung: `judikatur "FMG 1999 §21" --gericht Lvwg` ergibt nur LVwG-S-604/001-2025
(Tatort); im Kopf richtig begrenzt. COVID-Hemmung nicht geprüft, so auch im Modul gesagt.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1.1 | behoben | `FMG1999.Strafen.strafeAm` wendet `gerichtlich` immer an; `fmg_gerichtlich_vorrangig`; Kopf mit § 22 Abs 1 VStG |
| 1.2 | behoben | `frage_futtermittel_hoechstbetrag` samt Gerichtsklausel |
| 1.3 | behoben | `frage_verfolgung_frist` („Ja“), Kopf mit § 31 Abs 1 VStG |
| 2.1 | behoben | `frage_lieferschein_aufbewahrung` fragt nach dem FMG und nennt sieben Jahre BAO |
| 2.2 | teilweise | `fassungBeginn`, Sätze, Köpfe und Frage nachgezogen; `notiz` in `stand/TMG-20003102.json` und `stand/FMG-1999-10011183.json` veraltet |
| 2.3 | behoben | `beginn_lesart`, Kopf |
| Kl. 3, § 4 TMG | behoben | in `TMatG/Strafen.lean` unter „Nicht modelliert“; Prüfblatt (außerhalb des Repos) unverändert |
| Kl. 3, § 19, § 20, § 22 | behoben | § 19 Abs 1 und § 20 Abs 2 in den Köpfen genannt |
| Kl. 3, Mindestumfang | offen | kein Rechtssatz-Satz; die Sätze werten im Kern nur die Definitionen aus |
| Kl. 4 | behoben | Docstring `tmatg_gerichtlich_nicht_vu`, `Aufbewahrung.lean` bereinigt |
