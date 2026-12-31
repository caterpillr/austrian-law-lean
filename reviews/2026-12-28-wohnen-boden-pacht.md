# Review: Landpachtgesetz und Startwohnungsgesetz (28. 12. 2026)

Geprüft: `LPachtG/Kern.lean`, `StartWG/Kern.lean`, `Fragen/WohnenBoden.lean` gegen die RIS-Texte vom 28. 12. 2026. Klassen: 1 falsches Ergebnis, 2 falsche Aussage, 3 fehlende Voraussetzung, 4 Wortlaut.

| Nr | Kl | Datei, Stelle | Gesetz / Quelle | Modell |
|---|---|---|---|---|
| 1 | 1 | LPachtG `weitereVerlaengerung` | § 6 Abs 4 Z 1 und Z 2 sind je für sich Sperrgründe (Aufzählung wie § 7 Abs 2, § 10 Abs 1; § 17 Abs 1 schaltet Z 1 allein ab und wendet Z 2 eigens an). | Beide kumulativ. Befristet unter der Richtpachtzeit, einmal verlängert (`⟨.z3, some 48, false, true, 48⟩`), oder unbefristet mit erreichter Zeit (`⟨.z3, none, false, true, 60⟩`): `ja` statt `nein`. Auch Befund 1 („Für eine kürzere Befristung bleibt die Verlängerung offen“) gilt dann nur für die erste Verlängerung. |
| 2 | 1 | LPachtG `weitereVerlaengerung`, `weitere_und_zulaessig`, Lesart „Altverträge“ | § 17 Abs 1 Z 1 nimmt nur Abs 3 und Abs 4 Z 1 aus; Z 2 gilt (Z 2 des § 17 regelt gerade ihre Anwendung). | Altvertrag, einmal verlängert, Zeit erreicht: `offen` statt `nein`. Die Lesart „ganze Sperre“ hat keine Stütze. |
| 3 | 1 | LPachtG `verlaengerungZulaessig`, Lesart „insbesondere dann nicht“ | § 6 Abs 2: liegt Z 1, 2, 3, 4 oder 5 vor, überwiegen die Pächterinteressen nicht. „insbesondere“ heißt nur, dass die Liste nicht abschließend ist. § 8 Abs 1 nennt Z 4 und 5 Gründe, „die eine Verlängerung … ausschließen“. | Keine Eingabe für Z 1 bis 5; z. B. bei § 1118-Grund oder verweigerter Zinserhöhung `offen` statt `nein`. Die Fälle „entscheiden allein nichts“ ist falsch. |
| 4 | 1 | LPachtG `zweiMonateVor`, `antragZ1` | § 10 Abs 1 Z 1: „spätestens zwei Monate vor dem Ablauf“. Bei Ablauf 30. 9. 2027 bleiben nach dem 31. 7. noch volle zwei Monate (August, September). | Ende 30. 7.; Antrag am 31. 7. `nein`. Ebenso Ablauf 28. 2. (28. 12. statt 31. 12.). Zwei Lesarten, also `offen`, nicht `nein`. |
| 5 | 2 | LPachtG Befunde, „Die Antragsfrist ist die strengere“ | Der Antrag muss mindestens zwei Monate vor dem Ablauf gestellt sein. | „Ein Antrag innerhalb von zwei Monaten vor dem Vertragsende ist rechtzeitig“: das Gegenteil. |
| 6 | 2 | LPachtG Kopf, Lesart zu § 6 Abs 2 | — | Verweist auf `abwaegung`; diese Deklaration gibt es nicht. |
| 7 | 2 | LPachtG Docstring `antrag_zwei_monate` | — | Behauptet rechtzeitig/offen für 30. und 31. 1.; bewiesen sind nur drei Werte von `zweiMonateVor` (das Behauptete steht in `antrag_beispiele`). |
| 8 | 2 | LPachtG Kopf „Geltungsbeginn“ | § 17 Abs 2: uneingeschränkt für Verträge nach dem 1. 7. 1969; § 19 Abs 1 ist nur das Inkrafttreten. | „gelten für Verträge ab dem 1. Jänner 1970“. |
| 9 | 2 | LPachtG Kopf „Rechtsprechung“, 7 Ob 565/76 | Die Entscheidung sagt, das Gericht habe den Zins in absoluter Größe festzusetzen; sie gibt § 11 Abs 1 im heutigen Wortlaut wieder. | „Die Entscheidung setzt den Pachtzins … fest“ und „in einer früheren Fassung“ (unbelegt). |
| 10 | 3 | LPachtG `Vertrag.einmalVerlaengert`, „Nicht modelliert“ | § 17 Abs 1 Z 2: vor dem 1. 7. 1969 angeordnete Verlängerungen zählen nicht. | Weder Eingabe noch im Docstring genannt; die Begründung (Vormann, Existenzfrage) passt nur zu § 16. |
| 11 | 3 | LPachtG `Vertrag.altvertrag`, `verlaengerungZulaessig` | § 16 (am 1. 7. 1969 mindestens zehn Jahre): eigene Voraussetzungen, mehrmals; § 17 gilt nur für „alle übrigen“. | Kein Ausschluss dieser Verträge; das Modell kann für sie `nein` liefern. |
| 12 | 3 | LPachtG `Vertrag.tatsaechlichMonate`, „Nicht modelliert“ | § 5 Abs 2: Zeiten des Vormanns (§ 1116a ABGB) sind einzurechnen. | Nirgends für § 5 Abs 2 erwähnt (nur bei § 16). |
| 13 | 3 | StartWG `kuendigungsende` | § 5 Abs 4: unzumutbar aus wichtigen Gründen, schriftlich, vor Ablauf der bedungenen Zeit, Vertrag mit Befristung nach Abs 3 Z 1. | Nur das Zugangsdatum; auch mündlich, ohne Grund oder über das Vertragsende hinaus kommt ein Ende heraus. |
| 14 | 2 | StartWG Kopf („Lesarten“) und Befunde | — | „nimmt … den Grund selbst als Wertung“, „bleibt die vorzeitige Kündigung offen“: es gibt keine solche Eingabe und keinen Offen-Ausgang. |
| 15 | 2 | StartWG Kopf, „insbesondere“ | „Dies ist insbesondere der Fall, wenn …“: liegt ein Beispiel vor, ist die Voraussetzung erfüllt. | „Sie bestimmen den wichtigen Grund nicht.“ |
| 16 | 2 | StartWG Kopf, Landesgeltung | § 10 gilt nach Art VII Abs 2 Z 5 BGBl. 685/1988 als Landesgesetz, ebenso § 5 Abs 2, 5, 6 und §§ 15, 16. | § 10 wird Art II Abs 1 Z 6 BGBl. 640/1987 zugeschrieben; die übrigen fehlen. |
| 17 | 2 | StartWG Kopf „Rechtsprechung“ | RS0072992 ist ein Rechtssatz zu einer OGH-Entscheidung. | „(1. Instanz RS0072992, …)“ ist unverständlich und falsch. Der Wortlaut beider Rechtssätze liegt nicht in den Unterlagen; Zitat und Inhalt sind nicht geprüft. |
| 18 | 4 | beide Module | AGENTS.md: mindestens ein Rechtsprechungssatz mit ECLI. | Der Kopf nennt Aussagen „Rechtsprechungssatz“, es gibt aber kein Theorem dazu. |
| 19 | 4 | Fragen | — | „von zehn Jahre“; „nach Ablauf eine Verlängerung verlangen“ (Antrag vorher); Modulüberschrift nennt nur Landpacht; „Wann kann ich kündigen?“ wird mit „Ja“ beantwortet; „wichtig“ ohne Unzumutbarkeit. |
| 20 | 4 | LPachtG Kopf und `pachtzins_anpassung`; StartWG Lesart „Nutzfläche“ | — | § 1 steht unter den „modellierten Bestimmungen“, ist aber nicht modelliert; „Ohne Antrag immer `nein`“ ist nur an einem Beispiel gezeigt; der Satz zu § 3 Z 6 ist unklar und ohne Text nicht prüfbar. |

Geprüft ohne Befund:
- `richtpacht`, `Richtpacht.monate` (15/10/5 Jahre; Betrieb und Einzelgrundstück) gegen § 5 Abs 1.
- `Richtpacht.verlaengerungMonate` (4/3/2 Jahre) gegen § 7 Abs 1; § 7 Abs 2 steht als nicht modelliert da.
- `befristungSperrt`: Gleichheit sperrt, ein Monat weniger nicht (§ 6 Abs 3); Altvertrag außerhalb § 16 ausgenommen.
- `fristZ1` für Ablauf 31. 3. 2027: 30. 1. `ja`, 31. 1. `offen`, 1. 2. `nein`; Wochentage (Mi, Sa, So) stimmen.
- `fristZ2`: 10. 1. (So) plus 14 Tage = 24. 1. (So), 25. 1. (Mo); Verschiebung als Parameter.
- `anpassungVoraussetzung`: 1 Cent über Ertrag `ja`; genau die Hälfte darüber oder darunter `nein`; Antrag nötig.
- `kuendigungsende`: 31. 5. 2027 zu 31. 8.; 15. 3. zu 30. 6.; 30. 11. 2026 zu 28. 2. 2027; 1. 6. zu 30. 9.
- `befreitNachAbs2`: 90 m² befreit (bei Veranlassung), 90,01 m² nicht (§ 13 Abs 2).
- Zitate in „…“ zu §§ 1, 6, 7, 10, 17 LPachtG und §§ 5, 13 StartWG stimmen im Wortlaut.
- Build und volles Gate nicht ausgeführt.

Urteil: fix needed (Nr. 1 bis 3 liefern bei der Verlängerung falsche Ergebnisse, Nr. 5 kehrt die Frist um).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Teils übernommen. `LPachtG/Kern.lean` `weitereVerlaengerung`: Nummern 1 und 2 als zusammen gelesen (Lesart, im Kopf benannt); trifft nur eine zu, `offen` statt `ja` (die Gegenlesart sperrt dann). Befristet unter der Richtpachtzeit und einmal verlängert ergibt `offen`, ohne Befristung und mit erreichter Zeit `offen`. Theorem `weitere_und_zulaessig`. |
| 2 | Übernommen. Altvertrag: Nummer 1 von Abs 4 entfällt, Nummer 2 bleibt; einmal verlängert mit erreichter Zeit ergibt `nein`. |
| 3 | Nicht übernommen. Die Regelbeispiele des § 6 Abs 2 bleiben `offen`: „insbesondere“ kennzeichnet Beispiele (Hausregel AGENTS.md, Abschnitt 2), und § 8 Abs 1 zeigt, dass die Gründe Z 4 und 5 nur für Teile ausschließen. Die Gegenlesart (Regelfall des Gerichts) steht im Kopf als offen; PR.md nennt den Punkt. |
| 4 | Nicht übernommen, begründet. Die Kalenderrechnung (gleicher Tag zwei Monate früher, im Zielmonat der letzte Tag) ist als Annahme im Kopf genannt. Das Ergebnis für 31. Juli bei Ablauf 30. September ist nach ihr `nein` (Ende 30. Juli); die Gegenlesart verschiebt das Ende um einen Tag. Der Text legt die Zählung nicht fest; das ist ein offener Punkt, kein Fehler im Modell. Ein Antrag am 31. Juli wird nicht als rechtzeitig ausgewiesen. |
| 5 | Übernommen: Befund neu gefasst (spätestens zwei Monate vor dem Ablauf; Beispiel 30. Jänner und 31. Jänner). |
| 6 | Übernommen: Verweis auf `abwaegung` entfernt. |
| 7 | Übernommen: Docstring `antrag_zwei_monate` sagt nur, was die drei Werte zeigen; das Fristbeispiel steht in `antrag_beispiele`. |
| 8 | Übernommen: Kopf nennt § 17 Abs 2 und § 19 Abs 1 getrennt; Funktion `uneingeschraenkt` mit Grenzen 30. Juni, 1. Juli und 2. Juli 1969 (Theorem `uneingeschraenkt_grenze`). Die Lücke am 1. Juli 1969 steht als `offen`. |
| 9 | Übernommen: „in einer früheren Fassung“ entfernt; der Wortlaut des § 11 damals ist als nicht geprüft benannt. |
| 10 | Übernommen: Docstring `einmalVerlaengert` nennt § 17 Abs 1 Z 2; Kopf „Nicht modelliert“ ergänzt. |
| 11 | Übernommen: Kopf verlangt für Verträge nach § 16 eine Eingabe `altvertrag = false`; § 16 steht unter „Nicht modelliert“. |
| 12 | Übernommen: § 5 Abs 2 steht unter „Nicht modelliert“; Eingabe `tatsaechlichMonate` nennt die Zeiten des Vormanns. |
| 13 | Übernommen: `kuendigungsende` sagt nur, dass es das Datum des Monatsletzten ist; Schriftform, Grund, Befristung und Anwendungsbereich stehen unter „Nicht modelliert“. |
| 14 | Übernommen: „offen“-Aussage zur Kündigung entfernt; die Wertung des Grundes ist beim Rechtsanwender. |
| 15 | Übernommen: Beispiele nach dem Wortlaut („insbesondere der Fall, wenn“) gelten als Fälle des wichtigen Grundes; das Modell rechnet sie nicht. |
| 16 | Übernommen: Anmerkungen des RIS für Landesgeltung nach Art II Abs 1 Z 6 und Art VII Abs 2 Z 5 genannt. |
| 17 | Übernommen, mit Korrektur: RS0072992 ist ein Rechtssatz zu 2 Ob 524/91; sein Wortlaut lag im Abruf vor und steht jetzt in »…« hinter der Nummer. |
| 18 | Nicht übernommen. Die Entscheidung zu § 11 ist eine Entscheidung ohne Rechtssatz mit RS-Nummer, und die Zweckaussage zu § 5 ist im Modell nicht berechnet. Ein Theorem mit Rechtsprechungssatz fehlt darum; PR.md nennt den offenen Punkt. |
| 19 | Übernommen: Fragen mit „Ja“/„Nein“/„Offen“ am Anfang; „Antrag“ statt „Verlängerung verlangen“; wichtiger Grund statt „wichtig“; Modulüberschrift nennt beide Gesetze. |
| 20 | Übernommen: § 1 nur als Eingabe benannt; Theorem `ohne_antrag_nein` für jede Eingabe (statt eines Beispiels); der Satz zu § 3 Z 6 ist entfernt. |

Gate: `verify/check_sources.sh` meldet vor der Integration nur die Modulliste (`AustrianLawLean.lean`, `site/module.md`), die erst der Integrationsschritt erzeugt.
