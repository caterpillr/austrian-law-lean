# Review: Landeskontrolle und Ombud (Stmk, Tirol, Burgenland), 2. Jänner 2027

Gegenstand: `AustrianLawLean/StmkKontrollG/Kontrollinitiative.lean`, `AustrianLawLean/TirLVAG/Landesvolksanwalt.lean`,
`AustrianLawLean/BgldLUAG/Umweltanwaltschaft.lean`, `AustrianLawLean/Fragen/LandeskontrolleOmbud.lean`.
Geprüft gegen die zwischengespeicherten RIS-Texte (Gesetzesnummern 20000516, 20000560, 20000163) und die dort vorhandenen Vorfassungen.
Keine Rechtsauskunft.

Die Antworten der Beispielfragen zu den geltenden Fassungen (Schwelle 2 v.H., vier Wochen, sechs Wochen, drei Monate, Monatsende, fünf
Jahre, Abberufung als Befugnis) stimmen mit dem Wortlaut überein. Es gibt folgende Funde.

## Befunde

| Nr. | Klasse | Datei und Deklaration | Fund | Quelle | Vorschlag |
|---|---|---|---|---|---|
| 1 | 2 | `BgldLUAG/Umweltanwaltschaft.lean`, `berichtFristEnde`, `berichtRechtzeitig`, dritter Punkt in `## Befunde` | Die Prosa sagt: Fällt der 31. Oktober auf einen Samstag, Sonntag oder freien Tag, ist das Ende `offen` zwischen zwei Tagen. Im Code rücken beide Regeln (AVG und EuFrÜb) an solchen Tagen gleich weit, und Karfreitag oder 24. Dezember ist der 31. Oktober nie. Das Ende ist also immer fest. Gegenbeispiel: `berichtRechtzeitig 2026 ⟨2027, 11, 2⟩ = .ja` (31. 10. 2027 ist ein Sonntag, 1. 11. ein Feiertag). Ob sich ein „bis spätestens“ an einem festen Kalendertag überhaupt verschiebt, sagt der Text nicht. | § 9 Abs 1 (`LBG40025310`): „bis spätestens 31. Oktober des Folgejahres“; AGENTS.md, Regel zu Höchstfristen | `berichtFristEnde` als offene Lesart rechnen: `Fristende.Ende.aus rechnerisch.toTag (Fristende.endeAvgOderArt5 rechnerisch).spaet`. Damit ist der 31. 10. 2027 `ja`, 1. und 2. 11. `offen`, 3. 11. `nein`. Beispiel dazu ergänzen. |
| 2 | 2 | `TirLVAG/Landesvolksanwalt.lean`, `empfehlungRechtzeitig`, Abschnitt `## Geltungsbeginn` | Der Kopf sagt, für die Zeit vom 24. Juni bis 21. November 2025 sei die Drei-Monats-Frist „offen“. Die Funktion liest diesen Zeitraum nicht: `empfehlungRechtzeitig ⟨2025, 7, 1⟩ ⟨2025, 8, 1⟩ = .ja`. | `LTI40052507` (24. 6. bis 21. 11. 2025) enthält nur Abs 1 und 2 | Bei `zugang` ab 24. 6. 2025 und vor 22. 11. 2025 `.offen` liefern, mit Beispielen an beiden Grenzen. |
| 3 | 2 | `TirLVAG/Landesvolksanwalt.lean`, `amtNachAltersgrenze` | `offen` auch dort, wo das Ergebnis unter alter und neuer Regel feststeht. Geboren am 10. 6. 1950, Stichtag 1. 1. 2026: Das Amt endete nach der Jahresregel am 31. 12. 2015, also klar `nein`; das Modell sagt `offen`. Geboren am 10. 5. 1957, Stichtag 1. 6. 2022: Nach der damals geltenden Regel klar im Amt; das Modell sagt `offen`. | § 10 Abs 1 lit c bis 24. 3. 2023 (`LTI40036250`): „mit dem Ablauf des 31. Dezember des Jahres, in dem er das 65. Lebensjahr vollendet“; AGENTS.md, „Feststehend schlägt offen“ | Vollendung in einem Jahr bis 2022: Jahresregel anwenden (`stichtag` bis 31. 12. dieses Jahres `ja`, danach `nein`). Vollendung vom 1. 1. bis 24. 3. 2023: vor dem 25. 3. 2023 `ja`, nach dem 31. 12. 2023 `nein`, dazwischen `offen`. Beispiel 1950 von `.offen` auf `.nein` ändern. |
| 4 | 3 | `TirLVAG/Landesvolksanwalt.lean`, `pruefungPflicht`, `empfehlungRechtzeitig` | Für Tage vor dem 1. Juli 2018 gibt es feste Ergebnisse, obwohl die Fassung 2014 bis 2018 (`LTI40036243`) nicht als gelesen ausgewiesen ist; auch für Tage vor Inkrafttreten (1. 7. 2014): `pruefungPflicht ⟨2010, 1, 1⟩ true false .nein = .ja`, `empfehlungRechtzeitig ⟨2010, 3, 1⟩ ⟨2010, 4, 1⟩ = .ja`. | Fassungsliste zu § 3; § 12 | Vor dem 1. 7. 2018 `.offen` (oder die Fassung 2014 lesen und ab 1. 7. 2014 rechnen). |
| 5 | 3 | `StmkKontrollG/Kontrollinitiative.lean`, `erreichtZweiProzent` (`@key …/p4/abs2`, `…/p3/abs1`); `Fragen/LandeskontrolleOmbud.lean`, `frage_lkom_stmk_doppelt` | Die Frage „Zählt das doppelt? Nein“ wird durch den Satz nicht belegt: Er zeigt nur, dass 19 nicht reichen und 20 reichen. Doppeleintragungen und Wahlberechtigung kommen in keiner Definition vor, sie sind eine Annahme über die Eingabe. | § 4 Abs 2: „Mehrfacheintragungen gelten als eine Eintragung.“ | Kleine Definition über die Liste der Eintragungen (Zahl der verschiedenen wahlberechtigten Personen, etwa mit `eraseDups`) samt Satz, dass eine zweite Eintragung die Zahl nicht ändert; die Tags und die Frage daran binden. |
| 6 | 4 | `TirLVAG/Landesvolksanwalt.lean`, Kopf | „die Abfrage war unvollständig“ trifft nicht zu: Das RIS-Dokument `LTI40052507` ist vollständig angezeigt und enthält nur Abs 1 und 2. | `LTI40052507` | Schreiben: „Die RIS-Fassung dieses Zeitraums enthält nur Abs 1 und 2; ob die Drei-Monats-Regel galt, ist offen.“ |
| 7 | 4 | `TirLVAG/Landesvolksanwalt.lean`, Docstring `pruefungPflicht` | „Fassung 2024, `LTI40040596`“ ist falsch: Diese Fassung gilt seit 1. Juli 2018 (LGBl. Nr. 17/2018). | `LTI40040596` | „Fassung 2018“. |
| 8 | 4 | Alle drei Module, Docstrings zu den `…Rechtzeitig`-Funktionen | „`Datum.toTag` zählt ab 2000“ trifft nicht zu; die Tageszählung beginnt 1600. | `Grundlagen/Datum.lean`, `toTag` | Nur schreiben, dass das Modell vor 2000 nicht rechnet. |
| 9 | 4 | `StmkKontrollG` und `TirLVAG`, `## Annahmen`, letzter Punkt zum freien Tag | „bleibt offen, solange nicht feststeht, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt“ gilt nur, wo die Regeln auseinandergehen (24. Dezember, Karfreitag). An Samstag, Sonntag und Feiertagen rückt das Ende fest. | `Grundlagen/Fristende.lean`, `endeAvgOderArt5` | Satz entsprechend einschränken. |
| 10 | 4 | `StmkKontrollG/Kontrollinitiative.lean`, `nachreichungRechtzeitig` | Die Voraussetzung „aus formalen Gründen nicht genügend Unterstützungserklärungen“ ist weder Eingabe noch unter `## Annahmen`; die Funktion hat keinen Docstring. | § 5 Abs 4 | Docstring ergänzen und die Voraussetzung unter `## Annahmen` nennen. |
| 11 | 4 | `StmkKontrollG/Kontrollinitiative.lean`, Kopf | Der Satz „Zu § 1 Abs 3 gilt die Fassung bis 8. Februar 2012 … fort“ ist unverständlich. | `LST40021584`, `LST40008226` | „§ 1 Abs 3 lautet in der Fassung bis 8. Februar 2012 (`LST40021584`) gleich.“ |

Nicht nachprüfbar: Die Aussagen „keine Rechtsprechung“ wurden nicht wiederholt (keine RIS-Abfrage in diesem Review). Zur Novelle
LGBl. Nr. 93/2026 wurde nur geprüft, dass die Fassungsliste § 2 und § 11 ab 17. November 2026 führt.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | `berichtFristEnde` rechnet die Verschiebung als offene Lesart; Beispiel für 2027 ergänzt. |
| 2 | Empfehlungen vom 24. Juni bis 21. November 2025 sind `offen`, Beispiele an beiden Rändern. |
| 3 | `amtNachAltersgrenze` wendet für die Vollendung bis 2022 die Jahresregel an und führt den Übergang 2023 eigens; vor 1. Juli 2014 `offen`. |
| 4 | Vor dem 1. Juli 2018 sind Prüfpflicht und Frist `offen`. |
| 5 | `unterstuetzerZahl` mit Satz `zweite_eintragung_zaehlt_nicht`; Tag und Frage binden daran. |
| 6 bis 11 | Texte und Docstrings berichtigt. |
