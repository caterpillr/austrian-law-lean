# Zweites Review: K-SHG 2021, Verfahren, Sonderleistungen, Kosten, Ersatzwege

Gegenstand: Beitrag zum Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380) in `AustrianLawLean/KtnSHG/{Notlage,Antrag,Sonderleistungen,Kosten,Ersatz}.lean` und `AustrianLawLean/Fragen/KtnSHGVerfahren.lean`. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit den Änderungen, erst danach das erste Review gelesen. Kein Lake-Build; die Gegenbeispiele folgen unmittelbar aus den Definitionen.

Inoffiziell, keine Rechtsauskunft.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine Funde. Die Grenztage (1. 5. 2023, 1. 1. 2025, 1. 4. 2025, 30. Juni), die Monatsgrenze des Hilfeplans und die Gewichtung nach § 37 Abs 3 stimmen mit dem Text.

## Klasse 2 (direkter Widerspruch zum Text)

### 1. § 6 Abs 8 fehlt: Leistungen aus der Einzelfallausnahme laufen privatrechtlich

§ 6 Abs 8 (seit 1. 5. 2023, `LKT40018058`, `LKT40019895`): Leistungen an Personen nach Abs 7 sind „abweichend von § 21 Abs. 1“ im Wege der Privatwirtschaftsverwaltung zuzuerkennen, und „abweichend von § 25 Abs. 5“ sind Ersatzansprüche im Zivilrechtsweg geltend zu machen. Die neuen Funktionen haben dafür keine Eingabe und nennen keine Annahme:

* `KtnSHG/Ersatz.lean`, `weg`: `weg ⟨2026, 1, 1⟩ false false = some .verwaltungsweg`. Für Leistungen nach Abs 7 ist es der Zivilrechtsweg.
* `KtnSHG/Sonderleistungen.lean`, `rechtsanspruch`, `rechtsanspruch_nur_drei` und Befund: `.lebensunterhalt12`, `.kvBeitrag16`, `.krankheit16` ergeben immer `true`. Nach Abs 7 dürfen die Leistungen nur erbracht werden („dürfen“), abweichend von § 21 Abs 1.
* `KtnSHG/Antrag.lean`, `bescheidPflicht`, `soforthilfe`: verlangen Bescheid bzw. Mandatsbescheid auch dort, wo privatrechtlich zuerkannt wird.

`KtnSHG/Anspruch.lean` kennt Abs 8 schon (Docstring zu `anspruch`). Vorschlag: Eingabe `ausAbs7 : Bool` bei `weg` (neuer Konstruktor `.zivilrechtsweg`) und bei `rechtsanspruch` (dann `false`); bei `bescheidPflicht` und `soforthilfe` dann `none`. Mindestens in jedem der drei Module die Annahme „nicht nach § 6 Abs 7“ nennen.

### 2. Verjährung in der Stammfassung: sichergestellte Ansprüche

`KtnSHG/Ersatz.lean`, `rechtzeitig` (schon vorhanden, im Modul dieses Beitrags). § 25 Abs 1 Satz 3 in der bis 30. 4. 2023 geführten Fassung (`LKT40015164`): „Ersatzansprüche, die gemäß § 8 Abs. 7 sichergestellt sind, unterliegen nicht der Verjährung.“ Die Funktion hat dafür keine Eingabe: `rechtzeitig ⟨2022, 6, 1⟩ ⟨2026, 1, 2⟩ .dritte = some nein`, ebenso für die anderen Anspruchsarten, auch wenn der Anspruch sichergestellt ist. Auch § 25 Abs 3 alt (Verwertung sichergestellten Vermögens nur ohne soziale Härte) steht weder im Modell noch unter „Nicht modelliert“. Vorschlag: Eingabe `sichergestellt : Bool` (in der Stammfassung dann `some ja`) und § 25 Abs 3 alt unter „Nicht modelliert“ nennen.

### 3. § 28 Abs 3 ist im Text „Nicht modelliert“ falsch wiedergegeben

`KtnSHG/Verfahren.lean`, `## Nicht modelliert` (schon vorhandene Zeile): „wird nach dem festgestellten Sachverhalt entschieden“. § 28 Abs 3 sagt, die Behörde „darf“ das, nur wenn die Mitwirkung „ohne triftigen Grund“ unterbleibt und nach nachweislichem Hinweis auf die Folgen. KLVwG-1961/8/2022 (7. 3. 2023) prüft den Hinweis und gibt die Bestimmung ebenso wieder. Vorschlag: „darf … zu Grunde gelegt werden, wenn die Mitwirkung ohne triftigen Grund unterbleibt und auf die Folgen nachweislich hingewiesen wurde; Nachzahlungen finden nicht statt“.

## Klasse 3 (überzogen, Voraussetzung fehlt)

### 4. Maßnahmen nach § 10 Abs 4 bei Befreiten

`KtnSHG/Notlage.lean`, `massnahmeZulaessig`: Das Ergebnis hängt nur an der Vermittelbarkeit. § 10 Abs 5 verbietet, den Einsatz der Arbeitskraft von den dort genannten Personen zu verlangen, und nach Abs 1 schließt er die arbeitsmarktbezogenen Leistungen ein, die zur Vermittelbarkeit qualifizieren. Für eine Person im Regelpensionsalter gibt die Funktion bei `vermittelbarkeit = ja` ein sicheres `ja`. Vorschlag: Eingabe `befreit : Wertung`; bei `ja` Ergebnis `nein` oder, wenn die freiwillige Maßnahme offen bleiben soll, `offen` (Lesart nennen).

## Klasse 4 (kleinere Unschärfen)

5. `massnahmeZulaessig`, `soforthilfe`, `selbstversicherung`, `alterssicherung`, `vorsorge19oder20`, `schwangerschaftsLeistung`: reine Durchreichungen der Eingabe (nur um `fassung` ergänzt). `AGENTS.md`: Eine Identität ist kein Modell. Entweder die Voraussetzungen des Textes als Eingaben führen oder die Funktionen als ausgewiesen kennzeichnen.
6. `rechtsanspruch_nur_drei` entfaltet nur die Definition, steht aber ohne „Ausgewiesen“ als Schlüsselsatz in Modultabelle und Befund.
7. `Antrag.nicht_pfaendbar`: „seit 2021 nie pfändbar“, bewiesen sind zwei Stichtage. `Antrag.verschlechterung_bescheid`: „immer“, der Satz nimmt `.sonstiges` aus. Vorschlag: Allsatz über den Stichtag bzw. die Ausnahme im Docstring nennen.
8. `Fragen.frage_finanzkraft`: Gefragt ist, ob die Gemeinde mehr zahlt, bewiesen ist nur das höhere Gewicht (`gewicht_monoton`), nicht der höhere Anteil (`anteil`). Die Frage nennt auch kein Datum, obwohl der Kopf „zum genannten Datum“ sagt (ebenso `frage_falsche_gemeinde`). Vorschlag: Satz über `anteil` bei gleicher positiver Summe; Datum ergänzen.
9. `Antrag.hilfeplan`: Bei drei Monaten und einigen Tagen („mehr als drei Monate“) ergibt die Eingabe 3 `keinePflicht`. Die Annahme steht im Docstring; `AGENTS.md` verlangt die kleinste Einheit, die der Text unterscheidet (etwa ein `Bool` „mehr als drei Monate“).
10. § 36 (Vereinbarungen mit Trägern der freien Wohlfahrtspflege, Voraussetzungen Abs 1 Z 1 bis 4) steht in keinem „Nicht modelliert“.

## Weitere Stichproben

* § 21 Abs 7: Bis 31. 12. 2024 waren Leistungen nach § 12 vorrangig als Sachleistungen vorzusehen (Wohnbedarf: „sind … zu gewähren“), seither „können“ sie so gewährt werden. Das ist nicht modelliert und unter „Nicht modelliert“ ausgewiesen; keine neue Funktion behauptet etwas dazu.
* §§ 29, 30 und 36 erneut gelesen: §§ 29 und 30 ohne weiteren Fund, zu § 36 siehe Fund 10.
* Rechtsprechung (LVwG Kärnten) abgefragt: § 27 0 Treffer, § 28 1 Treffer (KLVwG-1961/8/2022), § 31 2 Treffer (KLVwG-118/2/2024, KLVwG-94/5/2022). KLVwG-118/2/2024 wendet § 35 Abs 4 an, KLVwG-94/5/2022 betrifft den Vorrang des K-ChG und § 10 Abs 4, wie angegeben.

## Vergleich mit dem ersten Review

Dessen Funde sind im geprüften Stand umgesetzt. Die Funde 1 bis 4 hier stehen dort nicht; Fund 8 schärft dessen Fund 5 nach.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 (§ 6 Abs 8) | `Ersatz.weg` (neuer Ausgang `zivilrechtsweg`), `Sonderleistungen.rechtsanspruch`, `Antrag.bescheidPflicht` und `Antrag.soforthilfe` haben die Eingabe `ausAbs7`; Wortlaut in den drei Köpfen. |
| 2 (§ 25 Abs 1 Satz 3 alt) | `Ersatz.rechtzeitig` hat die Eingabe `sichergestellt`, Satz `sichergestellt_nicht_verjaehrt`; § 25 Abs 3 alt unter „Nicht modelliert“. |
| 3 (§ 28 Abs 3) | Text in `Verfahren` auf „darf“ mit beiden Voraussetzungen geändert. |
| 4 (§ 10 Abs 5) | `Notlage.massnahmeZulaessig` hat die Eingabe `befreit`; bei Befreiung höchstens offen (Lesart). |
| 5, 6 | Durchreichende Funktionen und `rechtsanspruch_nur_drei` als ausgewiesen gekennzeichnet; Modultabelle nennt `haertefall_voraussetzungen`. |
| 7, 8 | Docstrings der Sätze eingeschränkt; Fragen mit Datum und „zählt stärker“ statt „zahlt mehr“. |
| 9 | `hilfeplan` hat die Eingabe `angebrochen`: Drei Monate und ein Tag sind mehr als drei Monate. |
| 10 | § 36 unter „Nicht modelliert“ in `Kosten`. |

Bei der Schlussprüfung zusätzlich geändert: `Ersatz.verzichtBindet` gibt bei gelungener Glaubhaftmachung `offen` statt `ja`, weil
„nur, wenn“ in § 24 Abs 3 eine notwendige Bedingung nennt; der Kopf von `Arbeitskraft` nennt die beiden Entscheidungen zu § 10.
