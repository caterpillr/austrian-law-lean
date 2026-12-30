# Review: Diensthoheit über Landeslehrpersonen (OÖ, Stmk, Tirol)

Geprüft gegen die am 30. 12. 2026 abgerufenen Gesetzestexte (ohne RIS-Suche, ohne Build). Klasse 1: falsches Ergebnis oder fehlende bzw. erfundene Bedingung; 2: Grenze oder überzogene Aussage; 3: Wortlaut und Doku.

## Klasse 1
- **F1** `StmkLDHG/Kommissionen.lean`, `ohneVorschlagWertung`. § 12 Abs 9: „innerhalb von sechs Wochen nicht oder im Sinn des Abs. 3 nicht rechtmäßig erstattet“. `vorschlagRechtmaessig = true` gibt immer `.nein`, auch bei einem erst nach Fristablauf erstatteten Vorschlag. Dann ist ohne Vorschlag zu bestellen (`.ja`). Die Rechtzeitigkeit wird nicht gelesen.
- **F2** `TirLDHG/Kommissionen.lean`, `umlaufLfGiltAlsAblehnung`. § 17 Abs 3: „In dringenden Fällen können Beschlüsse … auch im Umlaufweg gefasst werden.“ Die Dringlichkeit fehlt als Eingabe: Auch ein nicht dringender Umlauf gibt `.ja`.
- **F3** ebenda. § 17 Abs 3: „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“ `abgegeben = true` gibt `.nein` (Regel greift nicht) auch bei verspäteter Stimme; der Docstring verlangt keine Rechtzeitigkeit.
- **F4** `LehrerDiensthoheit/Sperren.lean` (`strafSperreWertung`, Docstring) und `TirLDHG.strafSperreTir`. Tirol § 13 Abs 1: „darf innerhalb der letzten drei Jahre keine Disziplinarstrafe verhängt worden sein.“ Das Modell verlangt für Tirol die *rechtskräftige* Verhängung; das steht nur in der Steiermark (§ 15 Abs 2 lit c Tirol sagt „rechtskräftigen“ ausdrücklich, § 13 nicht). Eine noch nicht rechtskräftige Strafe sperrt so nicht, und der Fristbeginn kann sich verschieben.
- **F5** `OoeLDHG/Kommissionen.lean`, `beschlussGiltWertung`. § 7a Abs 1: „so ist die Schulkonferenz bei ihrer Entscheidung an die vorgeschlagenen Lehrpersonen gebunden.“ Ein Beschluss für eine nicht vorgeschlagene Person gibt `.offen` statt `.nein`. Die Bindung fehlt auch in „Nicht modelliert“.
- **F6** ebenda, Kopf „Lesart Zustimmung“: „Ohne schriftlich erklärte Zustimmung …“. § 7a Abs 2: „ist für einen gültigen Beschluss die Zustimmung der Lehrperson erforderlich“. Schriftlichkeit steht nicht im Gesetz; eine mündliche Zustimmung würde nach dem Kopf zu `.nein`.

## Klasse 2
- **F7** `OoeLDHG`, `abweichungZulaessigWertung`, `beschlussGiltWertung`. „für die Dauer von zwei Jahren“: Am Jahrestag (1. 9. 2027) bzw. Monatstag (1. 11. 2025) steht fest `.nein`, obwohl nach der üblichen Fristenregel dieser Tag noch in der Frist liegen kann (Beginn 1. 9. 2025). Die Sperren geben am Grenztag `.offen`. Mit Klemmung (Beginn 31. 12.) ist schon der 28. 2. `.nein`.
- **F8** `StmkLDHG`, `lfGleichstandVorsitz` und Befund. Behauptet „bei Gleichstand“, bewiesen nur 2 : 2. Zudem gibt `lfBeschluss 0 0 true = .ja` (unmögliche Eingabe: der Vorsitz zählt in `ja` mit).
- **F9** `StmkLDHG`, Kopf „Vor diesem Tag gibt jede Funktion dieser Paragraphen `offen` aus“: falsch für `ersterTagNachLf`, `ersterTagNachDk`, `ruhtFestgestellt` (keine Datumsregel).
- **F10** `TirLDHG`, `funktionsdauerEndeLesart`: keine Regel für Zeiten vor der Fassung 2019; der Kopf („die Funktionen geben für sie kein Ergebnis“) ist falsch (auch `ruhtFestgestellt`, `endetFestgestellt` rechnen ohne Datum).
- **F11** `Fragen/LehrerDiensthoheitRest.lean`, `frage_tir_beschlussfaehig_alle` und Beispiele zu `beschlussfaehigAlleTir`: „Ein Senat der Disziplinarkommission … hat fünf Mitglieder“. Nach § 10 Abs 6 hat er drei (Vorsitz und zwei weitere).
- **F12** `Sperren.strafSperreWertung`: Liegt `strafe` nach `am`, kommt `.nein`, obwohl „innerhalb der letzten drei Jahre“ bzw. „nach der … Verhängung“ eine vorherige Strafe verlangt.
- **F13** `TirLDHG.laienrichterWertung`: § 13 Abs 3 und 4 sperren nur den Laienrichter in einem Senat für dieselbe Verfahrensart. Ein `Bool` ohne Kommission und Senat; das Beispiel „Ein gleichzeitiges Laienrichteramt schließt die Bestellung aus“ ist zu weit.
- **F14** `TirLDHG.dienststandWertung`: § 13 Abs 2 „müssen Landeslehrer des Dienststandes sein“. Nur der Dienststand wird gelesen; eine aktive Landesvertragslehrperson (§ 1 Abs 2) erhält `.offen` statt `.nein`.
- **F15** `OoeLDHG`, Befund „Bestellung ohne Vorschlag: nach zwei Monaten nur bei beiden Gruppen gleichzeitig fehlend“: Das Modell gibt bei einer fehlenden Gruppe `.offen`, schließt also nichts aus.

## Klasse 3
- **F16** `StmkLDHG`, Kopf: Das als § 12 Abs 9 zitierte Stück („6 Wochen“, „der Lehrpersonen“) ist der Wortlaut von § 18 Abs 9; § 12 Abs 9 sagt „sechs Wochen“ und „der Landeslehrerinnen/Landeslehrer“.
- **F17** `StmkLDHG`, Kopf: § 12 Abs 3 Satz 2 und § 18 Abs 3 Satz 2 (ruhende oder endende Mitgliedschaft hindert die Bestellung) fehlen im Modell und in „Nicht modelliert“. „Ein Ende ist nur als Eingabe vorgesehen“: eine solche Eingabe gibt es nicht. „Art. 1 Abs 6“ ist § 27 Abs 6.
- **F18** `StmkLDHG.lfBeschlussfaehigWertung`: „nennt die Anwesenheit als Voraussetzung“ begründet `.ja`; das Modell liest sie als hinreichend (bei Tirol heißt „Voraussetzung“ das Gegenteil).
- **F19** `TirLDHG`: `Ruhefakten`-Docstring „drei Bedingungen“ bei vier Feldern. „§ 15 Abs 4 und 5“: Abs 5 gibt es nicht. „§ 1 bis § 12 … ohne Frist, Zahl oder Rechtsfolge“ ist falsch (§ 3 Abs 3, § 6 Abs 3, § 10 Abs 3: Fristen, Bestellung ohne Vorschlag). „§ 13 Abs 2 bis 4 … kein eigenes Ergebnis“, obwohl `dienststandWertung` und `laienrichterWertung` eines geben.
- **F20** `OoeLDHG`: Der Titel nennt „Beschluss der Kommissionen“, § 9 Abs 6 (Anwesenheit, Mehrheit, Stimme des Vorsitzes) ist aber nicht gerechnet; die Begründung in „Nicht modelliert“ deckt ihn nicht.

Ohne Fund: Fragen beginnen mit Ja/Nein und nennen die Bestimmung; Funktionsdauer Stmk (5 bzw. 4 Jahre), Sechswochengrenze (12./13. 4. 2025), § 10 Abs 7 OÖ (15./16. 5. 2025), Einstimmigkeit bei Entlassung.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| F1 | Eingabe `rechtzeitigRechtmaessig`; späte Vorschläge geben `ja` (Stmk) |
| F2 | Eingabe `dringend`; ohne Dringlichkeit `nein` (Tirol) |
| F3 | Eingabe `abgegeben` meint bis zum Fristende abgegeben (Tirol) |
| F4 | Lesart im Baustein `Sperren` benannt, Rechtskraft bei Tirol offen |
| F5 | Eingabe `nichtVorgeschlagen` (Oö) |
| F6 | „schriftlich“ aus dem Kopf gestrichen (Oö) |
| F7 | Grenztag einheitlich `offen`, danach `nein` (Oö) |
| F8 | Gleichstand nur für zwei zu zwei bewiesen; leere Stimmenzahl `offen` (Stmk) |
| F9 | Kopf korrigiert (Stmk) |
| F10 | Kopf korrigiert (Tirol) |
| F11 | Beispiel ohne Zahl der Senatsmitglieder (Fragen) |
| F12 | `strafSperreWertung` mit `strafe ≤ am` (Sperren) |
| F13 | Lesart Laienrichter präzisiert (Tirol) |
| F14 | Eingabe-Beschreibung präzisiert, Regel nicht erweitert (Tirol) |
| F15 | offen belassen: die Lesart verlangt beide Gruppen |
| F16 | Zitat § 12 Abs 9 korrigiert (Stmk: ‚sechs Wochen‘) |
| F17 | Nicht modelliert ergänzt (Stmk) |
| F18 | Lesart benannt (Stmk) |
| F19 | Ruhefakten, Nicht-modelliert-Angaben korrigiert (Tirol) |
| F20 | Titel des Oö-Moduls korrigiert |

## Zweite Durchsicht

Gegen die Gesetzestexte, ohne neue RIS-Suche. Kein neues falsches Rechenergebnis der Klasse 1; offen waren fehlende Bedingungen, eine nicht benannte
Fristenlesart und falsche Sätze in der Prosa.

| Befund | Erledigung |
| --- | --- |
| N1: Beschlussfähigkeit Tirol gilt nur für eine Sitzung | Frage eingeschränkt, Ersatzmitglied, Video und Umlauf genannt; Doc sagt, dass Zugeschaltete in `anwesend` zählen |
| N2: Fristende von Hand (Stmk § 12 Abs 9, Oö § 10 Abs 7) | Ende über `Grundlagen.Fristende.endeAvgOderArt5`, dazwischen `offen`; Lesart in den Köpfen; Beispiele mit Samstag; ebenso für die Umlauffrist Tirol |
| N3: Zuleitung an alle fehlt (§ 17 Abs 3) | Eingabe `allenZugeleitet`; ohne Zuleitung `offen` |
| N4: Anwendungsbereich und Schulcluster (§ 7a) | Eingaben `schulartErfasst` und `clusterErrichtet` (Lesart); Vorschlagsbindung als `nichtUnterVorschlag` |
| N5: Datum im Doc | berichtigt |
| N6: Übergang Tirol | § 35 Abs 2 und 5 getrennt; gesagt, dass die Funktionen ohne Datum den Bestellzeitpunkt nicht prüfen |
| N7: Dokumentnummer § 17 | berichtigt |
| N8, N9: Rechtsprechung | Abschnitte neu geschrieben, Suchen einzeln genannt, VfGH B144/69 aufgeführt, interner Pfad gestrichen |
| N10: Oö Art. 2 Abs 3 | berichtigt |
| N11: Gleichstand Stmk | für jeden Gleichstand mit Stimmen bewiesen |
| N12: Doc der Strafsperre | neutral gefasst |
| N13, N14, N15: Befunde, Anführungen, Sprache | berichtigt; Sätze aus Definitionen als ausgewiesen gekennzeichnet |
| N16: Grenztag uneinheitlich | belassen: in allen Fällen `offen`, die Köpfe nennen es |
| N17: unmögliche Eingaben, Quorum `offen` | belassen |
| N18: nicht modellierte Absätze Stmk | ergänzt |
| N19: Beispiele Tirol | Beispiele zu `endetFestgestellt`; zwei Doc-Kommentare berichtigt |
| N20: Modultabelle, nicht-trivialer Satz | Zeilen `-- Modultabelle` ergänzt; ein nicht-trivialer Satz fehlt weiterhin |
