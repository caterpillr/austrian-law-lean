# Review: Eltern-Kind-Pass, Laboruntersuchungen, Geltung, Sperre (26. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Grundlage: Diff `ekpg-labor-geltung.diff`, RIS-Zwischenspeicher (EKPUV §§ 3, 9, 16, Anlage A; EKPG §§ 9, 10; KBGG § 50 Abs 38). Nicht gebaut, nicht vom RIS geholt, Rechtsprechung nicht neu abgefragt.

## Aus dem Gesetz beantwortet, dann verglichen

* Späte Feststellung (24. Woche, § 9 Abs 2 erfüllt): erste und zweite Untersuchung entfallen, die in Anlage A genannten Laboruntersuchungen bleiben. Modell gleich; dass auch die erste gemeint ist, ist ausgewiesene Lesart.
* Geburt vor Woche 24: die zweite Laboruntersuchung gehört zur dritten Untersuchung und entfällt mit ihr (§ 3 Abs 4, § 9 Abs 3). Modell gleich; im Fenster offen.
* Bestätigung bis 30. 9. 2026, Geburt vor 1. 3. 2027: neuer § 7 Abs 1 KBGG nicht anzuwenden; § 16 Abs 1 Satz 2 EKPUV erfasst dennoch Personen aus der MuKiPassV. Modell: offen.
* Sperre: Verantwortung bei der sperrenden Person (§ 10 Abs 2 EKPG). Modell gleich; die Gleichsetzung mit „zu vertreten“ ist ausgewiesene Lesart.
* Geänderte Definition `kbgErfuellt`: Ein bisheriges „ja“ ändert sich nur, wenn eine Laboruntersuchung fehlt. Für Altfälle beantwortet `untersuchungenFuerKbg` offen. Kein falsches Ergebnis gefunden. Stichtage 30. 9./1. 10. 2026 und 28. 2./1. 3. 2027 stimmen beidseitig.

## Funde

### Klasse 1

1. `AustrianLawLean/EKPG/Untersuchungsprogramm.lean:228-229`: „Die labormedizinischen Untersuchungen der Anlage A (Abs 2 und Abs 4) sind nicht modelliert.“ Seit diesem Paket falsch (`laborErsteGenuegt`, `laborZweiteGenuegt`).
   Fix: „Die labormedizinischen Untersuchungen der Anlage A (Abs 2 und Abs 4) prüfen `laborErsteGenuegt` und `laborZweiteGenuegt`.“

### Klasse 3

2. `site/befunde.md:754`, Titel: „ohne Laboruntersuchung kein volles Kinderbetreuungsgeld“. Zu weit: ein nicht zu vertretender Grund schadet nicht (§ 9 Abs 1 EKPUV; `labor_entschuldigt`), die zweite entfällt bei früher Geburt (`labor_zweite_grenzen`).
   Fix: „Eltern-Kind-Pass: Auch die Laboruntersuchungen zählen für das volle Kinderbetreuungsgeld“, und im Text „… schon, außer sie kann nichts dafür“.
3. `site/befunde.md:754`, letzter Satz: „ist die neue Verordnung nicht der Maßstab (§ 50 Abs 38 KBGG)“. § 50 Abs 38 sagt nur, dass der neue § 7 Abs 1 nicht gilt; § 16 Abs 1 Satz 2 EKPUV wendet die Verordnung auch auf früher Erfasste an, und das Modell antwortet `offen`.
   Fix: „… lässt das Modell offen, ob die neue Verordnung der Maßstab ist (§ 50 Abs 38 KBGG, § 16 Abs 1 EKPUV).“
4. `AustrianLawLean/Fragen/ElternKindPass.lean:83`: „Nachbringen können Sie die Bestätigungen trotzdem (… bis zum 18. Lebensmonat des Kindes)“. Ohne Bedingung: nach OGH RS0134872 gilt das nur für rechtzeitig vorgenommene Untersuchungen (in `KBGG.ElternKindPass` als Spannung geführt).
   Fix: „… nachbringen können Sie die Bestätigungen bis zum 18. Lebensmonat; nach der Rechtsprechung nur für rechtzeitig vorgenommene Untersuchungen.“
5. `AustrianLawLean/Fragen/ElternKindPass.lean:62` und `:65`: „konnten Sie nichts dafür, schadet es nicht“ steht in der Antwort, `frage_labor_nachholen` beweist nur das „nein“.
   Fix: zweite Konjunktion ergänzen, für den Verlauf der Frage: `kbgErfuellt v { allesRechtzeitig with laborErsteRechtzeitig := false, laborErsteNichtZuVertreten := .ja } = .ja` (bei 40. Woche, `keinAnlassGlaubhaft := .ja`; per `decide`).

### Klasse 4

6. `AustrianLawLean/EKPG/Datenhaltung.lean:150`: „Nicht-Diskriminierung (§ 10) … nicht untersucht“ ist überholt. Fix: auf `EKPG/Geltung.lean` verweisen (§ 10 Abs 2).
7. `AustrianLawLean/EKPG/Geltung.lean:99`: `ekpuv_neue_geburt` entfaltet nur `ekpuvAnwendbar`. Fix: „*Ausgewiesen* (entfaltet die Definition)“ in den Docstring.

## Erledigung

Funde 1 bis 7 behoben (Docstring, Befundtitel und -text, beide Fragen, zweiter Teil des Satzes `frage_labor_nachholen`, Datenhaltung-Verweis, „Ausgewiesen“).
