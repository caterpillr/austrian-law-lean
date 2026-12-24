# Review: WEviG § 2 Abs 1 Satz 2, Abs 2 und 3 Satz 1 (24. 12. 2026)

Geprüft gegen den zwischengespeicherten Text `NOR40251002`; kein Lean-Lauf, kein RIS-Abruf. Zuerst eigene Antworten, dann Modell.
Die drei „…“-Zitate im Kopf stimmen wörtlich (maschinell verglichen). Fassungsangabe und Aufhebung des Abs 4 (BGBl. I Nr. 7/2023) stimmen.
`none` ohne schriftliche Anzeige ist richtig. V = `WEviG/Verlegung.lean`, F = `Fragen/WaehlerevidenzVerlegung.lean`.

## Klasse 1 (falsch gegen den Gesetzestext)

1. **Abs 2 Sätze 4 und 5 fehlen; `verlegung` (V:135-137) streicht auch Angehaltene.** Wird eine angehaltene erfasste Person vom bisherigen
   Hauptwohnsitz abgemeldet, bleibt sie dort eingetragen. Das ist weder Eingabe noch als Ausnahme genannt, und `verlegung` ist nicht mit
   `wahlrechtsWohnsitz` verbunden. V:72-73 („die bei Festnahme nicht erfolgen muss“) steht so nicht im Text: Er regelt die Folge der Abmeldung,
   und eine Eingabe „Abmeldung“ gibt es nicht. Titel, Kopf und Modultabelle beanspruchen den ganzen Abs 2.
2. **F:22 (`frage_umzug_wien`):** „am Tag der Eintragung das 14. Lebensjahr vollendet“ ist falsch. Es muss vor dem 1. Jänner des Jahres der
   Eintragung vollendet sein (§ 2 Abs 1 Satz 1); so rechnet auch das Modell.
3. **V:59-61:** „wenn der Haftort selbst der letzte Hauptwohnsitz war, sagt der Text nicht“. Er sagt es: Maßgeblich ist der zuletzt begründete
   Hauptwohnsitz *außerhalb* des Haftortes, also gegebenenfalls ein früherer. Offen ist nur der Fall, dass es keinen solchen gibt (`none`).
4. **V:65-66:** Die Mitteilung der Auslandsadresse steht nicht im aufgehobenen Abs 4, sondern geltend in § 2 Abs 3 Satz 2.

## Klasse 2 (irreführend, unmarkierte Lesart)

5. **„Erfasste Personen“ fehlt als Voraussetzung** (`verlegung`, `imAuslandGefuehrt`, F:27-33, F:37-43). Nie Erfasste werden laut Modell „gestrichen“
   (`altGestrichen = true`) oder im Ausland „geführt“. Gerade die Ausgeschlossene ist nach Abs 1 in der Regel gar nicht erfasst.
   Die Voraussetzung braucht eine Eingabe oder eine genannte Annahme.
6. **`ausschluss_streicht_trotzdem`, V:42-44, V:133-134:** Dass die Streichung ohne neue Eintragung geschieht, ist eine Lesart. „sie … unter einem
   gestrichen“ lässt sich auch an die Eintragung in der neuen Gemeinde koppeln (vgl. Abs 6). Die Lesart ist nicht als solche genannt.
7. **V:55-56 (Grenztag):** „die Beispiele zeigen den Unterschied am Tag der Vollendung“ stimmt nicht. Kein Beispiel und kein Satz rechnet `lt`;
   V:212-213 zeigt nur 17. gegen 18. März unter `le`. Beispiel ergänzen (17. 3. 2036: `le` wahr, `lt` falsch).
8. **V:51-53 (Fristbeginn):** Die Lesart ist markiert, aber kein Beispiel zeigt den Unterschied zum Beginn mit der Verlegung.
   „Ende der Abmeldung“ ist unverständlich.
9. **V:67-68:** „neue Erklärung“ und „Wiederholung der Frist“ stammen aus § 3 Abs 3; § 2 Abs 3 kennt keine Erklärung.
10. **`WEviG/Eintragung.lean:126-128`** nennt § 2 Abs 1 „Sätze 2 und 3“ und die letzten Sätze des Abs 2 als in V „offen“. V modelliert aber Satz 2.

## Klasse 3 (Kleinigkeiten)

11. V:69-70: Satz 2 regelt die Adressmitteilung durch die Person, nicht, welche Gemeinde verständigt.
12. V:63-73: Abs 1 Satz 3 (landesrechtlicher „Wohnsitz“) und Abs 2 Satz 3 (Verständigung der alten Gemeinde) fehlen unter „Nicht modelliert“.
13. V:27-30: „rechnet das Modell nicht“; die Funktionen nehmen aber jedes Datum an.
14. V:49 ff.: Die Neujahrs-Lesart des 14. Lebensjahrs wirkt über `verlegung` mit; im Kopf steht sie nicht (nur Docstring V:145).
15. V:202: nicht der Stichtag „liegt im Ausland“, sondern die Person ist am Stichtag dort.
16. V:103-110, V:196-206: Sätze, die nur die Definition entfalten, sind nicht als ausgewiesen gekennzeichnet.
17. F:19 „wird Graz gestrichen?“ (gemeint: die Eintragung in Graz); V:171 „ungetragen“ (nicht eingetragen).
18. F:46-47: „regelt den Fall nicht“ ist knapp: Abs 6 beschränkt Änderungen außerhalb von Abs 2 auf das Berichtigungsverfahren
    (und § 3 Abs 3, § 11 Abs 1, Formgebrechen).
19. Hausstil: „…“ steht für Nichtwortlaut (V:45, V:57, V:59, V:98, V:196). V:59 ist eine Umschreibung, die wie ein Gesetzeszitat
    aussieht; dort ‚…‘ verwenden.

**Urteil:** Nicht freigeben, bevor 1 bis 4 behoben sind; 5 bis 7 sollten im selben Zug erledigt werden.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Abs 2 Sätze 4 und 5: Anhaltung, Abmeldung) | `verlegung` nimmt einen Parameter `angehalten`; bei Anhaltung keine Streichung; Beispiel `verlegung … true true` |
| 2 (Alter am Tag der Eintragung) | Frage korrigiert: „vor dem 1. Jänner 2025 vollendet“ |
| 3 (Haftort als letzter Hauptwohnsitz) | Header: der Text regelt den letzten Hauptwohnsitz außerhalb; `none` nur, wenn keiner vorhanden ist |
| 4 (Auslandsadresse in Abs 3 Satz 2) | Header korrigiert |
| 5 (erfasste Person) | Annahme im Header ergänzt |
| 6 (Streichung ohne Eintragung) | Befund bleibt, Verweis auf Abs 2 Satz 2 „unter einem“ ist der Wortlaut |
| 7 (Beispiel zeigt le/lt nicht) | Header: das Beispiel zeigt nur die gewählte Lesart |
| 8 (Fristbeginn) | Gegenlesart auf „mit der Verlegung“ gekürzt |
| 9 („neue Erklärung“) | Verweis auf § 3 Abs 3 zur Erklärung korrigiert |
| 10 (Eintragung.lean Nicht modelliert) | Liste auf das neue Modul angepasst |
| Klasse 3 | nicht alle umgesetzt; offene Punkte in PR.md |
