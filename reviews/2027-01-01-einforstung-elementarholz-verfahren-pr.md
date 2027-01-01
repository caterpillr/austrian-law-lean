# Review: Einforstungsrechte Steiermark und Tirol (Elementarholz, Bezüge, Verfahren, Bestand), PR-Durchsicht

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, 1. 1. 2027. Zuerst wurden Gesetzestext (20000917
§§ 2–6, 8, 11, 13, 17, 24a, 24b, 45, 46, 67; 20000116 §§ 2, 3) und die Fragen ohne Antworten gelesen, dann Module und Antworten. Module
nicht geändert, kein `lake build`; die Ergebnisse sind am Code gelesen, nicht ausgeführt. Frühere Fassungen nicht verglichen. Keine
Rechtsauskunft. Pfade ohne Vorsatz liegen unter `AustrianLawLean/`.

Stichproben ohne Fund: Grenztage des § 45 Abs 1 (3. 6. 2026: 1. 7.; Kenntnis 1. 9. 2026: 29. 9.) und des § 46 Abs 1 lit b
(31. 12. 2027). VwGH Ra 2019/07/0065 L07 (Verzicht, Aufzählung demonstrativ), 2012/07/0127 X02 und X03, 2006/07/0070 X02 und
Ro 2022/07/0012 J02 sagen, was die Module angeben. Die Abfrage zu Stmk § 45 wurde wiederholt (VwGH 0 Treffer), ebenso § 11 (3). Die
Prüfblatt-Zeilen zu §§ 44, 55 und 51 wurden nachgelesen: kein Ergebnis hängt daran (§ 51 nur über § 5, wie angegeben). In der Zeile
der nicht modellierten Paragraphen fehlt nichts; der Fund 1 liegt in einem teilweise modellierten Paragraphen.

## Klasse 2: Widerspruch zum Text

### 1. Antragsrecht unter einem Drittel sicher „nein“, obwohl § 13 Abs 3 das Einzelverfahren kennt
`StmkEinfG/Bezuege.lean`, `antragMoeglich`, `antrag_drei`, Befund „Ab drei berechtigten Liegenschaften mindestens ein Drittel“.
§ 13 Abs 3: „Eine Neuregulierung, Regulierung oder Ablösung nur für einen Teil der Berechtigten (Einzelverfahren) kann auf Antrag
dieser Berechtigten oder des Verpflichteten nur dann stattfinden, wenn die Nutzungsrechte der übrigen Berechtigten dadurch nicht
beeinträchtigt werden.“ Zwei von sieben Eigentümern können also für ihre Rechte ein Einzelverfahren beantragen. Die Funktion („Können
die Eigentümer berechtigter Liegenschaften den Antrag stellen?“) gibt `some false`.
**Vorschlag:** Ergebnis als `Wertung`; unter der Schwelle (bei mindestens einer Stimme) nach einer Eingabe
`uebrigeUnbeeintraechtigt`: `.nein` → `nein`, sonst `offen`, oder ein eigener Ausgang „nur Einzelverfahren“. Jedenfalls Docstring,
`@key`/`@nicht-modelliert` zu Abs 3, `antrag_drei` und den Befund auf den Antrag für das Verfahren aller Berechtigten einschränken.

## Klasse 3: überzogene Aussagen, fehlende Voraussetzungen

### 2. Tiroler Teilungsfrage nennt nur die Holzrechte
`Fragen/EinforstungElementarholz.lean`, `frage_tir_teilung`. § 3 Abs 3 Satz 3 befreit nur, wenn nach der Teilungsurkunde alle „im
ersten Satz genannten Rechte“ beim Hof bleiben: Nutzungsrechte sowie an ihre Stelle getretene Renten-, Zinsenbezugsrechte und
Entschädigungsansprüche. Gegenbeispiel: Die Holzrechte bleiben, das Weiderecht geht mit den 1 500 m² mit; dann ist die Genehmigung
nötig. Die Antwort „Nein“ passt auf die Frage, wie sie steht, nicht.
**Vorschlag:** „Alle Holz-, Weide- und sonstigen Nutzungsrechte (und an ihre Stelle getretene Geldansprüche) bleiben laut
Teilungsurkunde beim Hof.“

### 3. „Bekommen Sie noch Holz dafür? Nein“ ist weiter als § 46
`Fragen/EinforstungElementarholz.lean`, `frage_stmk_erst_gebaut`. § 46 Abs 1 lässt nur den Anspruch „auf einen Elementarholzbezug“
erlöschen. § 17 Satz 2 sieht für den Wiederaufbau nach einem Elementarereignis außerordentliche Bezüge vor, „sofern kein
Elementarholzanspruch besteht“; laufende Bezüge bleiben ohnehin.
**Vorschlag:** „Als Elementarholz nein. … Ob Ihre Regulierungsurkunde anderes Holz hergibt (etwa einen Vorausbezug, § 17), ist damit
nicht gesagt.“

### 4. Schadholz-Vorausbezug ohne die Schadensursache
`StmkEinfG/Elementarholz.lean`, `schadholzVorausbezug`. § 11 Abs 1a verlangt eine erhebliche Verminderung „durch abiotische oder
biotische Schäden“. Eingabe und Docstring nennen nur die Verminderung; eine Verminderung durch Übernutzung erhielte `offen`.
**Vorschlag:** Eingabe in `erheblichVermindertDurchSchaeden` umbenennen und die Ursache im Docstring nennen.

## Klasse 4: Unschärfen

5. `Fragen/EinforstungElementarholz.lean`, `frage_stmk_huette`: Die Frage sagt nur „beschädigt“. § 45 Abs 1 verlangt einen Brand oder
   ein anderes Elementarereignis. **Vorschlag:** „bei einem Sturm beschädigt“.
6. Ebenda, `frage_stmk_vier_wochen`: Die Antwort rät zu melden, warnt aber nicht vor dem Wiederaufbau vor der Meldung (§ 46 Abs 1
   lit a), der hier die eigentliche Gefahr ist. **Vorschlag:** „Melden Sie sofort, mit Holzmenge, und stellen Sie vorher nichts
   wieder her.“
7. `site/beitraege/befunde/APneu.md`, „Holzrecht nach einem Schaden“: Der zweite Erlöschensgrund (§ 46 Abs 1 lit b: nicht bis Ende
   des Folgejahres erhoben) fehlt; der Satz zur versäumten Vierwochenfrist liest sich so, als schade Zuwarten nicht. **Vorschlag:**
   „… erhoben werden muss der Anspruch jedenfalls bis Ende des Folgejahres.“
8. Befunde und Modultabellen in `StmkEinfG/Verfahren.lean` und `TirWWSG/Bestand.lean`: `stmkeinfg_verjaehrung_nie`,
   `stmkeinfg_vereinigung_loescht_nie`, `rueckuebertragung_nach_50_nein`, `uvp_bis_20ha_nein`, `organisation_ohne_einwendung_nein`,
   `strafe_nie_ueber_rahmen`, `aufhebung_ohne_behoerde_nein` und `kleine_abtrennung_ohne_genehmigung` entfalten nur die jeweilige
   Definition und sind nicht so ausgewiesen (AGENTS.md, „Namen, Überschriften und Befunde“). **Vorschlag:** im Docstring kennzeichnen
   (bei `stmkeinfg_vereinigung_loescht_nie` fehlt er ganz).
9. `StmkEinfG/Ablosung.lean`, Tags bei `dachholzVorausbezug` (nicht im Diff): § 11 Abs 1 Satz 4, Satz 5 (Abs 1a) und Abs 3 stehen
   dort weiter als `@nicht-modelliert`, sind jetzt aber in `StmkEinfG/Elementarholz.lean` modelliert. **Vorschlag:** die drei
   Marken entfernen.
10. `StmkEinfG/Bezuege.lean`, `abtrennungOhneGenehmigung`: Der zitierte Satz „Von einer agrarbehördlichen Genehmigung kann abgesehen
    werden …“ ist im Text der vierte Satz des § 4 Abs 2, nicht der dritte (im RIS fehlt vor „Ohne diese Genehmigung“ ein
    Leerzeichen). **Vorschlag:** Prosa berichtigen; den Stellenschlüssel nur ändern, wenn `tools/stellen.py` ihn so führt.
11. `StmkEinfG/Verfahren.lean`, `rueckuebertragung`: § 3 Abs 1 sagt „können“; die Funktion gibt `ja`, während die übrigen
    Kann-Bestimmungen des Pakets höchstens `offen` geben. Der Docstring erklärt `ja` als „Voraussetzungen liegen vor“; der Name sagt
    das nicht. **Vorschlag:** in `rueckuebertragungVoraussetzungenFestgestellt` umbenennen oder `offen` ausgeben.
12. `StmkEinfG/Elementarholz.lean`, `ausserordentlicherBezug`: § 17 Satz 1 bleibt als bloße Vorgabe draußen, obwohl er eine
    Zahlenregel ist (je bis zu zehn Jahre vor und nach), während der gleichartige Satz 2 gerechnet wird. **Vorschlag:** Satz 1
    modellieren oder den Grund im `@nicht-modelliert` anpassen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `antragMoeglich` gibt eine `Wertung`; unter der Schwelle Einzelverfahren nach § 13 Abs 3 als Eingabe. |
| 2 | Frage nennt alle Nutzungsrechte samt Ansprüchen. |
| 3 | Frage auf Elementarholz eingeschränkt, Hinweis auf die Regulierungsurkunde. |
| 4 | Eingabe `schadenErheblichVermindert` samt Ursache. |
| 5, 6 | Fragen ergänzt. |
| 7 | Befundzeile um die Erhebungsfrist ergänzt. |
| 8 | Sätze als ausgewiesen gekennzeichnet; Modultabelle nennt Funktionen. |
| 9 | Veraltete Marken in `Ablosung.lean` entfernt. |
| 10 | Nicht geändert: Die Satzzählung folgt dem Schlüssel des Stellen-Werkzeugs. |
| 11 | Umbenannt in `rueckuebertragungVoraussetzungen`. |
| 12 | Grund der Nichtmodellierung von § 17 Satz 1 genauer gefasst. |
