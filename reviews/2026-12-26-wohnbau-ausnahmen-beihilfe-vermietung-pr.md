# Review: Wohnbauförderung Tirol, Vorarlberg, Kärnten (Ausnahmen, Gleichstellung, Vermietung), 26. 12. 2026

Semantische Prüfung Gesetzestext gegen Modell, Fragen, Befunde. Nicht gebaut, keine RIS-Abfrage. Klasse 1: keine.

## Klasse 2: direkter Widerspruch

**F1. Aus „nur an begünstigte Personen“ wird „Ja, du darfst vermieten“.**
`AustrianLawLean/Fragen/WohnbauAusnahmen.lean:51-59`; ebenso `AustrianLawLean/TirWFG/Nutzung.lean:44` („Vermieten darf man auch an Nicht-Österreicher“).
§ 18 Abs 5 TWFG ist nur eine notwendige Bedingung für den Mieterkreis. § 23 Abs 2 lit a: Der Förderungskredit ist zu kündigen, wenn die zur Benützung durch den Eigentümer bestimmte Wohnung weder von ihm noch von nahestehenden Personen für das regelmäßige Wohnbedürfnis verwendet wird (Ausnahme: vorübergehende Abwesenheit aus wichtigem Grund). Gegenbeispiel: Eigentümer zieht aus und vermietet an eine fremde begünstigte Person; die Frage sagt „Ja“.
Fix: Antwort mit „Offen.“ beginnen: Der Mieter braucht keine Staatsbürgerschaft (§ 18 Abs 5); ob überhaupt vermietet werden darf, hängt an weiteren Regeln, vor allem § 23 Abs 2 lit a (Kündigung des Kredits) und der Zusicherung. Befund: „Beim Mieterkreis verlangt das Gesetz keine Staatsbürgerschaft“, § 23 unter „Nicht modelliert“ nennen.

## Klasse 3: überzogen oder unvollständig

**F2. Übertragungskreis verkürzt.** `Fragen/WohnbauAusnahmen.lean:52-53`: „Ins Eigentum übertragen dürfte man sie nach Abs 4 nur an begünstigte Personen mit österreichischer Staatsbürgerschaft (oder Gleichgestellte).“ Abs 4 nennt auch Gemeinden, Gemeindeunternehmen (über 50 %) und Personen mit Sitz in Österreich zur Weitergabe an Dienstnehmer; das Modul selbst gibt dort `ja`.
Fix: „An eine Privatperson zum Eigentum nur, wenn sie begünstigt und Österreicher oder gleichgestellt ist.“

**F3. Vorarlberg: „Nein“ aus dem Schweigen der Aufzählung.** `Fragen/WohnbauAusnahmen.lean:62-64`. § 3 Abs 2 sagt, wem die Förderung „zu gewähren“ ist, nicht „nur“; eine Rechtsfolge für nicht aufgezählte Fälle nennt er nicht (dazu § 18 Abs 4, Einzelfallausnahmen).
Fix: „Offen. Vorgesehen ist dieser Fall nicht: § 3 Abs 2 nennt ...“, Theorem (`inAbs2Genannt = some false`) kann bleiben.

**F4. `ablehnungWegenFalscherAngaben` ohne Stichtag und Übergangsrecht.** `AustrianLawLean/KtnWBFG/Nutzung.lean:263`. Alle anderen Funktionen des Moduls geben vor der Fassung `none`; diese antwortet für jeden Altfall mit dem heutigen § 42 Abs 10 `ja`. Der Abschnitt „Geltungsbeginn“ nennt sie nicht.
Fix: `stichtag` wie bei `antragEingebracht` (ab 1. 1. 2025 bzw. `none`).

## Klasse 4: kleinere Unschärfen

* `Fragen/WohnbauAusnahmen.lean:110`: § 14 Abs 2 K-WBFG gilt für die Förderung der Errichtung von Eigentum (§ 14 Abs 1); Frage und Antwort sagen allgemein „zweite geförderte Wohnung“. Fix: „bei der Errichtungsförderung“.
* `Fragen/WohnbauAusnahmen.lean:26`: Der Satz prüft nur `gleichgestellt = .ja`, nicht die fünf Jahre. Fix: `TirWFG.Beihilfe.persoenlich` mit mitprüfen.
* `TirWFG/Gleichstellung.lean:48` und `site/befunde.md:776`: Befund ohne „entscheidungsfähig“ (befunde) und ohne Hinweis auf die Lesart; `ewr_ohne_wartefrist` setzt `staatsbuerger = true` voraus und beweist die Lesart nicht.
* `TirWFG/Gleichstellung.lean:55-56`: „Keine Person ist ... sicher nicht gleichgestellt“ ist mit einem Beispiel (`drittstaat_nur_offen`) belegt. Fix: allgemeinen Satz für `sonstigeVerpflichtung = .offen` oder „zum Beispiel“.
* `TirWFG/Gleichstellung.lean:223`: § 2 Abs 12 spricht von einer „Familie“; eine Liste mit einem Mitglied ergibt `some true`. Fix: als Annahme nennen.
* `KtnWBFG/Nutzung.lean:256`: § 42 Abs 5 sagt nur, wann ein Antrag als nicht eingebracht gilt; `some true` heißt bloß „nicht nach Abs 5“. Fix: im Docstring so sagen.

## Ohne Fund geprüft

Grenztage (§ 18 Abs 3 TWFG: 1./2./3. 3. 2026; § 3 Abs 3 Vorarlberg: 4./5. 4. 2025, 1. bis 3. 5. 2025; 21. und 35. Geburtstag; Index genau und über 10 %; 36/37 Monate), § 50 Abs 6 K-WBFG, § 25 Abs 4 und 6 Vorarlberg, § 17 Abs 3, 5 bis 7 und § 17a Abs 1 TWFG, § 5 Z 14 und Z 21 lit d K-WBFG.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Frage beginnt mit „Offen“ und nennt § 23 Abs 2 lit a; Modulbefund auf den Mieterkreis beschränkt. |
| F2 | Satz auf Privatpersonen beschränkt. |
| F3 | Antwort „Offen“, § 18 Abs 4 genannt. |
| F4 | `ablehnungWegenFalscherAngaben` hat einen Stichtag (vor 2025 `none`). |
| Klasse 4 | K-WBFG-Frage auf die Errichtungsförderung beschränkt; Befunde, `jungfamilie` und `antragEingebracht` präzisiert. Die Frage zur Gleichstellung bleibt, ihr Text nennt Voraussetzung und Lesart. |

## Schlussdurchsicht

Alle Aussagen noch einmal gegen den Gesetzestext gelesen. Kein Fund der Klasse 1 oder 2. Ergänzt: Der Kopf von `KtnWBFG.Nutzung` nennt
§ 50 Abs 7 (im III. Abschnitt entscheidet das Wohnbauprogramm, nicht der Antragstag) als nicht geprüfte Voraussetzung.
