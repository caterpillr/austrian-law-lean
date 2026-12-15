Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: BRPG § 8b, Allaussagen und zwei Lesarten (2026-12-15)

Geprüft: `AustrianLawLean/BRPG/AnerkennungAllaussagen.lean`, `AustrianLawLean/Fragen/BerufsreifepruefungAnerkennung.lean`
(Basis `AustrianLawLean/BRPG/Pruefung.lean`, unverändert). Nur gelesen; kein Build, kein RIS, kein Netz. Materialien aus den
gespeicherten HTML-Seiten (ErläutRV 368 BlgNR XXVIII. GP, 975 BlgNR XXII. GP) wörtlich nachgelesen. Ob die Beweise
kompilieren, wurde nicht geprüft (das ist Sache des Gates).

## Gesamteindruck

Die Sätze sind richtig gerichtet und tragen ihre Aussagen weitgehend. Ich habe jeden Satz von Hand gegen die Definitionen
`anerkennung`, `teilergebnis`, `vorKommission`, `gesamt` geprüft; die Richtung der Äquivalenzen stimmt. Beide Lesarten sind
im Code und in den Docstrings als Lesart gekennzeichnet. Die Zitate aus den Materialien stehen wörtlich in den Seiten
(368: Art. 5 „Zu Z 7 und 8“; 975: „Zu Artikel 12“). Keine Funde der Klasse 1 oder 2. Die Funde betreffen Prosa, die mehr
sagt als der Satz oder der Wortlaut der Materialien.

## Funde

### F1 (Klasse 3): „gehen genau … verschieden aus“ ist stärker als `lesarten_abstand`
Datei `BRPG/AnerkennungAllaussagen.lean`, Kopf (Befund „Abs 2a, die Reichweite von ‚sofern diese‘“) und Satz `lesarten_abstand`.
Der Befund sagt, die Lesarten gingen „genau bei einer Studienberechtigungsprüfung im richtigen Fach … verschieden aus“. Der
Satz beweist nur: Außerhalb dieses Falls sind sie gleich; im Fall ist A = `ja`, B = `niveauStud`. Er beweist nicht, dass sie
dort verschieden ausgehen. Gegenprobe: `niveauStud := .ja` gibt in beiden Lesarten `ja` (das beweist
`lesart_a_ist_niveau_ja` selbst). Richtig wäre: „unterscheiden sich nur dort, und dort genau dann, wenn das Niveau nicht
`ja` ist“. Vorschlag: den Befund so fassen oder einen Satz `anerkennung q t ≠ anerkennungNiveau q t n ↔ ∃ f, … ∧ n ≠ .ja`
ergänzen. Der Docstring von `lesarten_abstand` („dort ist Lesart A `ja`, Lesart B das Niveau“) ist dagegen richtig.

### F2 (Klasse 3): Materialien „sprechen für Lesart A“ bei Abs 4 trägt der Wortlaut nicht
Kopf (Befund „Abs 4, die Frage der entfallenen Teilprüfungen“) und Docstring von `frage_alles_anerkannt_oder_entfallen`
(„die Materialien sprechen dafür“).
* ErläutRV 368 sagt zu Abs 3 und 4 nur: „Hier erfolgt eine Anpassung der Verweise aufgrund des neuen Abs. 2a.“ Das ist
  neutral und kann Lesart A nicht stützen (es sagt nur, dass nichts geändert wurde).
* ErläutRV 975 (Art. 12, zum Entwurf des § 8b, Fassung 2005): „Wie bereits derzeit soll jedenfalls eine Teilprüfung vor der
  zuständigen Externistenprüfungskommission abzulegen sein, die dann jedenfalls das (Gesamt)Zeugnis über die Berufsreifeprüfung
  auszustellen hat (§ 9a).“ Das ist mit beiden Lesarten vereinbar; es nennt entfallene Teilprüfungen nicht. Es liefert
  allenfalls ein Zweckargument (die Kommission soll das Zeugnis ausstellen, also muss vor ihr etwas stattfinden). Es bezieht
  sich zudem auf den Entwurf 2005 und die damalige Kommissionsbezeichnung.
Vorschlag: „vereinbar mit beiden Lesarten; die ErläutRV 975 geben ein Zweckargument (Zeugnis durch die Kommission), das eher
für A spricht, ausdrücklich ist nichts“. Die Frage ist als Lesart ohnehin gekennzeichnet; es geht nur um das Gewicht der Belege.

### F3 (Klasse 3): Lesart A bei Abs 2a: Materialien lassen sich auch anders lesen
Kopf (Befund Abs 2a). Die ErläutRV 368 sagen, die bisherige Bestimmung „soll im neuen Abs. 2a bestehen bleiben und aufgrund der
Änderung der Rechtslage ergänzt werden“ (stützt A, wie der Kopf sagt), nennen aber auch ausdrücklich eine „terminologische
Klarstellung“ der Studienberechtigungsprüfung (frühere Niveaustufen 3 bzw. 2) und die Anrechnung der Pflichtfächer, „wenn diese
dem Anforderungsniveau … entsprechen“. Die Niveaustufen werden gerade als Begriffsproblem der Studienberechtigungsprüfung
genannt; ein Lesart-B-Anhänger kann das ebenfalls anführen. Der Kopf gibt das Zitat richtig wieder und räumt „keine
ausdrückliche Aussage über den Nachsatz“ ein; das trägt. Es fehlt nur der Hinweis, dass die Stelle für B nicht ganz stumm ist.
Vorschlag: einen halben Satz („mehrdeutig“) ergänzen.

### F4 (Klasse 3): Frage 1 gibt Lesart A als Antwort aus
`Fragen/BerufsreifepruefungAnerkennung.lean`, `frage_studienberechtigung_mathematik`. Die Antwort beginnt „Ja für Mathematik“
und nennt Lesart B erst danach als „nicht entschieden“. Das erste Ja gilt nur in Lesart A, und die Frage („Wird sie mir
anerkannt?“) stellt es als Rechtslage dar. Der Docstring sollte das Ja ausdrücklich als „im Modell (Lesart A)“ markieren und
den Zusammenhang „nach Lesart B offen, solange das Niveau offen ist“ gleichrangig stellen. Das Theorem selbst ist richtig und
nicht leer (alle drei Konjunkte sind erfüllbar und geprüft).

### F5 (Klasse 4): Frage 2 setzt Entfall von Fremdsprache und Fachbereich durch eine Meisterprüfung voraus
`frage_alles_anerkannt_oder_entfallen`. § 3 Abs 2 BRPG lässt Z 3 und Z 4 entfallen für eine „nach Inhalt, Prüfungsform,
Prüfungsdauer und Niveau gleichwertige Prüfung“ nach der Verordnung des Ministers. Dass eine Meisterprüfung beide Teile
ersetzt, steht nirgends im Modul; als Alltagsbeispiel ist das irreführend. Neutraler: „wegen gleichwertiger Prüfungen sind
Fremdsprache und Fachbereich entfallen“. Außerdem sagt der Docstring „Muss ich noch etwas ablegen? Ja“, das Modell sagt
`anerkennungUnzulaessig` (Anerkennung nur in dem Maß zulässig …); das stimmt sinngemäß, sollte aber so formuliert werden
(Folge: nicht alle vier Teile dürfen erledigt werden, ohne dass eine vor der Kommission abgelegt wird).

### F5a (Klasse 4): „Lesart B“ zu Abs 4 behandelt Entfall wie „abzulegen“
`vorKommissionB`, `gesamtEntfallZaehlt`. Die Umsetzung ist mechanisch korrekt (Abstand bewiesen: A und B unterscheiden sich
genau, wenn alle vier entfallen oder anerkannt sind und mindestens eine entfallen ist; ich habe beide Richtungen am
Konstruktorfall nachgerechnet). Sie ist aber wenig fair gegenüber dem Wortlaut „abzulegen ist“ und § 3 Abs 2 („entfällt“): Sie
lässt „Bestanden“ zu, auch wenn keine einzige Prüfung vor der Kommission stattfand. Der Docstring kennzeichnet sie als Lesart;
es sollte zusätzlich dastehen, dass sie das ermöglicht (und dass das Modell Entfall auch bei Deutsch und Mathematik zulässt, die
§ 3 Abs 2 gar nicht nennt; Stand ist unbeschränkt). Die Beschreibung im Kopf nennt „alle vier entfallen“ nicht; das gehört in
den Befund, weil es die Lesart B am schärfsten zeigt.

### F6 (Klasse 4): kleine Unschärfen in Befunden
* „gescheitert genau dann, wenn eine Teilprüfung keinen weiteren Antritt mehr hat“ (`gesamt_gescheitert_gdw`): Der Satz sagt
  `teilergebnis t = .gescheitert`, d. h. nicht erledigt und ohne weiteren Antritt. Eine positiv beurteilte Teilprüfung hat
  ebenfalls keinen weiteren Antritt und ist nicht gescheitert. Vorschlag: „… keinen weiteren Antritt mehr hat und nicht bestanden ist“.
* „Eine einzige … beurteilte Teilprüfung rettet die Anerkennung immer“ (`abgelegt_nie_unzulaessig`): Der Satz beweist nur
  „nie `anerkennungUnzulaessig`“; das Ergebnis kann `gescheitert` sein. „Rettet“ klingt nach „bestanden“. Vorschlag: „schließt
  `anerkennungUnzulaessig` immer aus“.
* Neues Modul mit Ausgang Offen (`anerkennung_mono_*`) verwendet `⊑` direkt, aber nicht die Schnittstelle `Monoton`/`Exakt` aus
  `Grundlagen.WertungSchnittstelle` (AGENTS.md 3, Offen-Ausgänge; für bestehende Module kein Zwang, für neue erwünscht).
  Die Kernaussage (offen genau dann, wenn eine Wertung offen ist, `offen_abschliessend`, `offen_pflichtfach`) liefert die Exaktheit
  faktisch, nur nicht in der vorgesehenen Form.
* Kopf, Rechtsprechung: „(ebenso keine Entscheidung zu § 8b Abs 2a oder Abs 4 nach Issue #1055)“ ist unklar formuliert; gemeint
  ist wohl „im Zusammenhang mit Issue #1055“. Die Abfrage (je 0 Treffer) konnte ich offline nicht nachprüfen.

## Zu den Prüfpunkten

1. Richtung und Quantoren: Alle `gdw`-Sätze stimmen mit den Definitionen überein (`studienberechtigung_ja_gdw`,
   `offen_abschliessend`, `offen_pflichtfach`, `gesamt_unzulaessig_gdw`, `gesamt_bestanden_gdw`, `gesamt_gescheitert_gdw`).
   `gesamt_unzulaessig_gdw` gilt tatsächlich für beliebige Fehlversuche (`teilergebnis` ignoriert sie bei `anerkannt`/`entfallen`).
   Übertreibungen siehe F1, F6.
2. Wortlaut Abs 1, 2, 2a, 4, § 9: Die Definitionen setzen den im Kopf von `Pruefung` zitierten Wortlaut um. Die Lesart B zu
   Abs 2a (`anerkennungNiveau`) ändert nur die Studienberechtigungsprüfung und ist mit `lesart_a_ist_niveau_ja` richtig als
   Verfeinerung gekennzeichnet; zu Lesart B bei Abs 4 siehe F5a.
3. Materialien: Wörtlich korrekt zitiert; die Gewichtung ist teils zu stark (F2, F3).
4. Leere Sätze, Beispiele: Keine Voraussetzung ist unerfüllbar. Beispiele decken jeden Ausgang (`ja`, `nein`, `offen`;
   `bestanden`, `laeuft`, `gescheitert`, `anerkennungUnzulaessig`) und beide Lesarten, auch Gleichstand und Abstand.
5. Verstöße gegen AGENTS.md 3: Keine Bool-Defaults, keine Projektion einer Wertung auf `Bool`, kein `sorry`/`axiom`. Die
   Lesarten sind im Text als Lesart gekennzeichnet. Keine Namen von Privatpersonen. Der Hinweis „Keine Rechtsauskunft“ steht
   in beiden Dateien.

## Einstufung

* Klasse 1 und 2: keine.
* Klasse 3 (Prosa stärker als Satz oder Beleg): F1, F2, F3, F4.
* Klasse 4: F5, F5a, F6.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Neuer Satz `lesarten_verschieden_gdw` (Lesarten verschieden genau dann, wenn Studienberechtigung im richtigen Fach und Niveau nicht `ja`); Befund im Kopf umformuliert. |
| F2 | Befund zu Abs 4: Materialien sagen nichts ausdrücklich zu entfallenen Teilprüfungen, ErläutRV 975 nur als Zweckargument und als Entwurf 2005 gekennzeichnet; Docstring der Frage angepasst. |
| F3 | Befund zu Abs 2a: Materialien als mehrdeutig ausgewiesen („terminologische Klarstellung“, „wenn diese dem Anforderungsniveau …“). |
| F4 | `frage_studienberechtigung_mathematik`: Ja nur im Modell (Lesart A), Lesart B gleichrangig daneben, Frage als nicht entschieden. |
| F5 | Zweite Frage neutral formuliert („nach § 3 Abs 2 entfallen“, „Ist das zulässig?“, Antwort „Nein im Modell“). |
| F5a | Befund: Lesart B ist nicht gleich stark (Bestanden ohne Prüfung vor der Kommission, auch bei entfallenem Deutsch/Mathematik, weil `Stand` das nicht ausschließt). |
| F6 | „gescheitert“ und „rettet“ präzisiert; Rechtsprechungsabschnitt klarer. `Monoton`/`Exakt` aus `WertungSchnittstelle` nicht übernommen: Die Sätze betreffen eine Funktion mit zwei einzelnen Wertungen, nicht den Offen-Ausgang eines Ergebnistyps; als Hinweis in PR.md. |
