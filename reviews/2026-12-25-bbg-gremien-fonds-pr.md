# Review vom 25. Dezember 2026: BBG, Gremien, Fonds, Rehabilitation, Assistenzhunde (§§ 4 bis 13l, 22 bis 33, 39a, 50)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Vorgehen

Die sieben Module unter `AustrianLawLean/BBG/` (ohne `Behindertenpass`) und `AustrianLawLean/Fragen/Behindertengremien.lean`.
Zuerst wurden Gesetzestext (samt §§ 54 und 55 und den früheren Fassungen), Fragen und Signaturen gelesen und eigene Antworten notiert,
dann mit dem Modell verglichen. Die beiden früheren Reviews (`reviews/2026-12-25-bbg-gremien-fonds.md`, `…-teil-2.md`) wurden erst
danach gelesen und ihre Erledigungen nachgeprüft. Die Funde sind am Code abgelesen; es wurde nicht gebaut und kein Gate gelaufen.
Die Rechtsprechung wurde nicht neu abgefragt.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 5.**

## Funde

| Nr | Klasse | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 2 | `BBG/Beirat.lean`, `periodeEnde` | Nach der alten Fassung des § 9 Abs 4 (`NOR40215256`) zählte die Weiterführung durch den alten Beirat auf die Periode des neuen. Eine vor dem 19. 7. 2024 begonnene Periode läuft also ab dem Ablauf der Vorperiode, nicht ab dem Zusammentritt. Beim Anwalt wurde genau das nachgezogen (Review 1, Fund 1.2), beim Beirat nicht: „am Tag `beginn` begann“ lädt zur Eingabe des Zusammentritts ein. Ablauf der Vorperiode 10. 1. 2022, Zusammentritt 1. 3. 2022: Die Funktion gibt mit `⟨2022,3,1⟩` den 1. 3. 2027, richtig ist Jänner 2027. | Docstring wie bei `Behindertenanwalt.periodeEnde` (Beginn = Ablauf der Vorperiode), alten Satz im Kopf zitieren, Beispiel. |
| 2 | 2 | `BBG/Beirat.lean`, `mitgliederzahl` | § 10 Abs 4 kürzt erst, wenn der Vorschlag nicht innerhalb von zwei Monaten nach Einladung erstattet wurde. Die Funktion liest weder Einladung noch Stichtag der Frist: Sie kürzt auch am Tag nach der Einladung. `vorschlagRechtzeitig` ist nicht verbunden. | Einladungstag und Betrachtungstag als Eingaben (vor Fristablauf keine Kürzung, am offenen Fristende `none`), oder die abgelaufene Frist als Pflichteingabe. |
| 3 | 3 | `BBG/Behindertenanwalt.lean`, `beendet` | Die Altersgrenze (§ 13d Abs 1 Z 5) gibt es erst seit 19. 7. 2024. Wer das 65. Lebensjahr schon vorher vollendet hatte und im Amt war, erhält ein festes `ja`: Der maßgebliche „Ablauf des Monats“ lag vor der Norm, und § 55 Abs 7 regelt nur Funktionsperioden. Dasselbe Schweigen ergibt bei einer alt abgelaufenen Periode `offen`. | Liegt `(altersende geburt).2` vor `reform`, `offen`; Beispiel (Geburt 1955). |
| 4 | 3 | `BBG/Assistenzhunde.lean`, `bezeichnungZulaessig`, `foerdervoraussetzung` | Review 2, Fund 5, ist nur durch eine Annahme erledigt. Für einen vor dem 19. 7. 2024 beurteilten Hund ohne nachgewiesene Ausbildung der Halterin bleibt es bei `nein`, obwohl das Gesetz keine Übergangsregel hat und die Folge nicht nennt. Eine offene Lesart ist so im Code entschieden. | Eingabe „vor dem 19. 7. 2024 beurteilt“; dann bei fehlender Halterausbildung `offen`, mit Satz, der den Unterschied zeigt. |
| 5 | 3 | `BBG/Rehabilitation.lean`, `kostentraeger` | Für Maßnahmen der beruflichen (und zusammenhängenden sozialen) Rehabilitation ordnet § 7 Abs 3 einvernehmliche Erbringung an, das Ausmaß der Kosten folgt aus Vereinbarungen. `kostentraeger` nennt auch dort einen vorrangigen Träger; Abs 3 steht nur unter „Nicht modelliert“. | Als Annahme im Kopf und Docstring: nicht für Maßnahmen nach Abs 3. |
| 6 | 4 | `BBG/Beirat.lean`, `BBG/Rehabilitation.lean`, `BBG/Assistenzhunde.lean`, `## Befunde` | `organisierte_so_viele_wie_staat` (`rfl`, nicht als entfaltend gekennzeichnet), `antrag_beim_falschen_traeger` und `therapiehund_kein_assistenzhund` (`rfl`) stehen als Befunde. Review 2, Fund 13, ist nur für die Modultabelle erledigt. Auch `zinssatz_ueber_basis` entfaltet nur die Definition und steht in Befund und Modultabelle. | Entfaltende Sätze kennzeichnen und aus Befunden und Modultabelle nehmen (Befundtext ohne Satznamen oder mit inhaltlichem Satz, etwa `mitglieder_formel`). |
| 7 | 4 | `Fragen/Behindertengremien.lean`, `frage_ermessen` | „Der Pensionsversicherungsträger … Kann sie …“: Rest der früheren Fassung mit der Krankenkasse. | „Muss er die Kosten trotzdem vor den übrigen Trägern tragen?“ |
| 8 | 4 | `Fragen/Behindertengremien.lean`, `frage_falscher_traeger` | § 4 Abs 2 Satz 3 erfasst nur den bei einem unzuständigen **Rehabilitationsträger** eingebrachten Antrag; „an den falschen Träger“ und das feste „Nein“ sagen das nicht. | „an den falschen Rehabilitationsträger“. |
| 9 | 4 | `BBG/Beirat.lean`, `vorschlagRechtzeitig`; `BBG/Behindertenanwalt.lean`, `gutachtenRechtzeitig` | Beide antworten ohne Stichtag auch für die Zeit vor der gelesenen Fassung; „Geltungsbeginn“ sagt das nicht. Beim Beirat fehlt außerdem die Annahme zur Zählweise der Periode (Ende am Jahrestag), die beim Anwalt steht. | Je ein Satz im Kopf. |
| 10 | 4 | `BBG/Monitoring.lean`, `vergueteung_gedeckelt`, `vergueteung_monoton`; `BBG/Unterstuetzungsfonds.lean`, „Annahmen“ | Tippfehler „vergueteung“ (auch im Befund); „die Umstände der soziale Notlage“. | `verguetung_…`; „der sozialen Notlage“. |

## Erledigungen der früheren Reviews

* Review 1: 1.1, 1.3, 1.4, 2.1, 2.2, 3.1 bis 3.6, 3.8 und 4.1 bis 4.3 sind im Code bzw. Prüfblatt nachvollzogen. 1.2 gilt nur für den
  Anwalt (Fund 1 oben). 3.3 ist erledigt, die Fristbedingung fehlt unabhängig davon (Fund 2). 3.7 wurde bewusst nicht geändert.
* Review 2: 1 bis 4, 6 bis 12 und 14 sind nachvollzogen; 3 mit Rest im Wortlaut (Fund 7), 5 nur als Annahme (Fund 4), 13 nur teilweise
  (Fund 6).

## Geprüft ohne Fund

Zahl der Beiratssitze (P + 2 M + 18) und Größe der Kommission, § 11 Abs 1, Drittelantrag, Beschlussfähigkeit und Stichentscheid,
Weiterführung bei Beirat, Ausschuss und Stellvertretung und ihr Fehlen beim Anwalt, Stellvertretung auf unbestimmte Zeit (18. 7. 2029),
Abwahl mit offener Bezugsgröße, Deckel der Vergütung, Beträge nach §§ 13l und 50, Anhörungsgrenze 1 817 Euro, Empfängerkreis,
Rückzahlungsgründe und Terminsverlust, Mittel und Projekte nach §§ 28 und 33, Frist 30. Juni.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Docstring von `Beirat.periodeEnde` wie beim Anwalt, Beispiel ergänzt. |
| 2 | `mitgliederzahl` mit Eingabe `fristAbgelaufen`. |
| 3 | `beendet` gibt `offen`, wenn die Altersgrenze vor der Novelle erreicht war; Beispiel. |
| 4 | `Nachweis.vorNovelleBeurteilt`: dann `offen`; Satz `altbeurteilung_offen`. |
| 5 | Docstring von `kostentraeger` schließt § 7 Abs 3 aus. |
| 6 | Sätze als ausgewiesen gekennzeichnet und aus Befunden und Modultabelle genommen. |
| 7 bis 10 | Fragen, Docstrings, Satznamen und Tippfehler berichtigt. |
