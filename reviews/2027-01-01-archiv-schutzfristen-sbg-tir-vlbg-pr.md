# Review: Archivgesetze Salzburg, Tirol, Vorarlberg (Schutz- und Angebotsfristen)

Blind aus dem Wortlaut beantwortet, dann mit dem Modell verglichen. Nur gelesen, kein Build. Keine Rechtsauskunft.

## Klasse 1 (Ungleichungen, Rundung)
Kein Fund. Jahrestag `offen`, 29. Februar wird geklemmt, die 100 Jahre rechnen richtig.

## Klasse 2 (Widerspruch Text, Prosa und Code)
- **2.1** `Fragen/ArchivSbgTirVlbg.lean`, `frage_archiv_sbg_akte`: Die Frage nennt nur die Übernahme am 1.1.2026, der Satz rechnet mit letzter Bearbeitung am 1.1.2026. § 4 Abs 2: "Der Lauf der Schutzfrist beginnt mit der letzten inhaltlichen Bearbeitung".
  Gegenbeispiel: letzte Bearbeitung 2000, übernommen 1.1.2026: abgelaufen, Antwort ja statt "offen". Abhilfe: das Datum der letzten Bearbeitung in die Frage.
- **2.2** ebd., `frage_archiv_sbg_person`: Die Frage nennt keine letzte Bearbeitung; "am 1. Januar 2026 ist sie nicht abgelaufen" folgt nur aus dem Beispielwert.
  Gegenbeispiel: letzte Bearbeitung 2005, Tod 2010: am 1.1.2026 abgelaufen (§ 4 Abs 3: "über 20 Jahre hinaus ... bis zum Tod").
- **2.3** `SbgArchivG/Schutzfrist.lean:33-35` (ebenso Tirol ab Z. 30) gegen `lage` (Z. 100, Tirol Z. 111) und `sperrfristFunktion`: Der Kopf sagt, bei vorher öffentlichem Archivgut entfalle auch die Verlängerung nach Abs 3. Der Code gibt `.offen`.
  Gegenbeispiel: `{beispielBesonders with vorUebergabeOeffentlich := true}` ergibt `offen`, laut Kopf `keineSchutzfrist`. Kein Beispiel deckt den Zweig.
- **2.4** `SbgArchivG` Z. 40 und `TirArchivG` Z. 35-36: Die Regel nach Abs 3 sei bei Funktionsunterlagen "nicht modelliert". `sperrfristFunktion` wendet sie an, der Docstring sagt "einschließlich der Regel nach dem Tod".
  Gegenbeispiel: `sperrfristFunktion {beispielBesonders with tod := .lebt} ...` ergibt `gesperrtBisTod`.
- **2.5** `SbgArchivG` Z. 57: § 3 Abs 2 und 3 "rechnen wie Abs 1". § 3 Abs 2: "spätestens nach zehn Jahren zu archivieren" (digital nach Abs 1 Satz 2), Abs 1 hat 30.
  Gegenbeispiel: analoge Unterlagen einer Körperschaft nach § 2 Z 2 lit a, nicht mehr benötigt am 1.1.2026: spätestens 2036, `angebotSpaetestens` gibt 2056.
- **2.6** `TirArchivG` Z. 11: "LGBl. Nr. 44/2025" ist die Vorarlberger Novelle. Die vier Tiroler Dokumente nennen "zuletzt geändert durch LGBl.Nr. 35/2025".

## Klasse 3 (überzogen, Fälle fehlen)
- **3.1** `VlbgArchivG`: § 6 Abs 2 Satz 1 ("müssen unverzüglich nach dem Ausscheiden ... angeboten werden") ist weder modelliert noch unter "Nicht modelliert" genannt. Die Modultabelle nennt "§ 6 Abs 1 und 2 ... (Angebot 20 Jahre)".
  Gegenbeispiel: Dokument eines Regierungsmitglieds, das nicht beim Nachfolger bleibt: sofort anzubieten, nicht in 20 Jahren (`anbietenSpaetestens`).
- **3.2** `angebotSpaetestens`, `bereitstellenSpaetestens`, `anbietenSpaetestens`, `aktTeilSpaetestens`, `nachfolgeSpaetestens`: Fristen mit Handlung ohne Wochenend- und Feiertagsregel als ein sicherer Tag, ohne Lesart im Kopf (AGENTS 3.2 verlangt `Fristende` oder `offen`).
  Gegenbeispiel: `aktTeilSpaetestens 2008 true` = 31.12.2028, ein Sonntag; `bereitstellenSpaetestens ⟨2026,1,1⟩` = Neujahr 2046.
- **3.3** Reichweite nicht abgefragt und nicht ausgewiesen: Tir § 1 Abs 2 lit d (Landtagsklubs, Gemeinderatsmitglieder ausgenommen), Sbg § 1 Abs 2 (Parteiarchive, Kirchen), "öffentliches Archivgut", Deposita mit abweichendem Vertrag (Sbg § 3 Abs 8, Tir § 1 Abs 1). `lage` und `sperrfristFunktion` antworten trotzdem sicher.
- **3.4** `frage_archiv_tir_person`: "nicht vor dem 1. Januar 2050" gilt nur ohne Einwilligung und nicht vorab öffentlich; die Frage sagt beides nicht. Mit Einwilligung zählen nur die 20 Jahre.

## Klasse 4 (kleinere Unschärfen)
- `stand/Tir-ArchivG-20000697.json`: Index "13/02 Vermögensrechtliche Kriegsfolgen" ist ein Bundesindex (andere Tiroler Dateien haben vierstellige). Vermutlich ohne Landesfilter geholt; prüfen.
- Sbg und Vlbg ohne `## Rechtsprechung`, keines der drei Module mit Rechtsprechungssatz (AGENTS, Mindestumfang). Die Spannungen-Notiz Vlbg nennt das Erkenntnis ohne ECLI.
- Vor `gilt_ab` uneinheitlich: Sbg verweigert nach dem Beginn (`nichtMehrBenoetigt < 1.9.2025`), Tirol und Vlbg nach dem Fristende.
- Sbg § 3 Abs 6: "bzw Auflösung des Klubs"; § 4 Abs 4 nennt nur das Ausscheiden. Die Klubauflösung als Beginn ist nicht als offen genannt.
- `aktTeilSpaetestens`: "soweit gesetzlich anderes festgelegt ist" (§ 6 Abs 1 Satz 3) fehlt.
- Vlbg Übergabefall: Das LVwG-383-1/2025-R12 gibt die alte Regel wieder (Schutzfrist ab 1. Jänner nach dem Ausscheiden, § 10 Abs 2 alt). "Nicht gelesen" ist ehrlich, ein Hinweis wäre möglich.

## Prüfblatt
- Sbg "§ 3 Abs 2-5, 7, 8: no effect, Frist nach Organisationsvorschrift" ist falsch: Abs 2 (10 Jahre) und Abs 3 (30 Jahre) sind Datumsrechnungen, Abs 8 berührt Deposita.
- Tir "§ 1: no effect" ist falsch: Abs 1 und Abs 2 lit d begrenzen die Anwendung (3.3).
- Vlbg "§ 15 Abs 1: no effect, Verfahren" trägt nicht: Am 5.9.2025 anhängige Ersuchen richten sich nach den alten §§ 10 und 11, ändern also das Ergebnis.
- Rechtsprechung wiederholt: "Salzburger Archivgesetz" und "ArchivG Slbg" (Lvwg) 0 Treffer, "ArchivG Vlbg" (Vfgh, nur Rechtssätze) 0 Treffer. Passt zum Prüfblatt. Die Aussage zu LVwG 6.3 ("gerechtfertigt") stimmt.
- Das Prüfblatt führt die Rechnung durch einen frischen Unteragenten noch als "ausstehend".

## Vergleich der Blindantworten
| Frage | blind | Modell | Urteil |
| --- | --- | --- | --- |
| Sbg Akte, 1.1.2046 | hängt an der letzten Bearbeitung; vor 2026: ja; am 1.1.2026: Jahrestag | offen | Fund 2.1 |
| Sbg Person, 1.1.2026 | hängt an der letzten Bearbeitung | nicht abgelaufen | Fund 2.2 |
| Tir Akte, 2.1.2046 | ja (vorbehaltlich § 10 Abs 3) | ja | gleich |
| Tir Todestag unbekannt | 100 Jahre nach Geburt (2050), 20 Jahre mindestens; Einwilligung, IFG, § 10 Abs 4 | 2050 | gleich bis auf 3.4 |
| Vlbg nach der Novelle | nur ohne Geheimhaltungsgründe bis 1.6.2030 | gleich | gleich |
| Vlbg vor der Novelle | alte Fassung (§ 15 Abs 2) | nichtGeregelt | gleich |

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1, 2.2, 3.4 | Fragen nennen jetzt letzte Bearbeitung, Übergabe/Zustimmung. |
| 2.3 | Kopf an den Code angeglichen: für besondere Kategorien ohne Einwilligung offen. |
| 2.4 | Kopf: Abs 3 wird auch bei Funktionsunterlagen angewandt (Lesart). |
| 2.5 | Kopf berichtigt: nur Abs 1 gerechnet. |
| 2.6 | LGBl. Nr. 35/2025. |
| 3.1, 3.3 | unter „Nicht modelliert“ ausgewiesen. |
| 3.2 | Kopf: rechnerischer Tag, Verschiebung offen. |
| 4 Index Tirol | Index neu aus dem RIS geholt. |
| übrige 4, Prüfblatt | nicht geändert (kein Fehler im Ergebnis); Prüfblatt-Nachtrag. |
