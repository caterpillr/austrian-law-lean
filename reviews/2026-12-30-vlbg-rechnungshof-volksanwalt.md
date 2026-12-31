# Review: Vorarlberg, Landes-Rechnungshof und Landesvolksanwalt

Verdikt: nicht abnehmbar, erst Klasse 1 beheben. LRH = `AustrianLawLean/VlbgLRH/Berichte.lean`, LVA = `AustrianLawLean/VlbgLVB/Empfehlungen.lean`, F = `AustrianLawLean/Fragen/VlbgKontrolle.lean`. Zitate in „…“ der Modulköpfe: wortgleich.

## Klasse 1
1. LRH:94 (Kopf 57, F:26-29). § 5 Abs 2: „Nach der Übermittlung an den Landtag hat der Landes-Rechnungshof den Bericht mindestens sechs Monate auf seiner Homepage im Internet zu veröffentlichen.“ Sechs Monate ist die Dauer der Veröffentlichung; dass sie mit der Übermittlung beginnt, steht nicht da. Wird erst später veröffentlicht, sagt das Modell `ja` zur Entfernung nach weniger als sechs Monaten online. Folge: Beginn der Veröffentlichung als Eingabe (für § 5a Abs 2 nennt LRH:67 den Beginn selbst uneindeutig); F-Antwort „Ja“ anpassen.
2. LRH:106. § 5 Abs 3 / § 5a Abs 4: „Enthält ein Bericht des Landes-Rechnungshofes Empfehlungen, wie …“. Die Bedingung fehlt ganz (kein Parameter, nicht im Docstring). Für einen Bericht ohne solche Empfehlungen meldet `rechtstraegerBericht` `nein` (Frist versäumt), obwohl keine Pflicht besteht.
3. LRH:120. `landtagNachBuergermeister` prüft `fassungStichtag` nicht: Übermittlungen 2010 ergeben `ja`/`nein`. Kopf LRH:46 sagt „Ein Ereignis davor … ist `offen`“.
4. LRH:76-77. „Eine Berichtspflicht aus einer Prüfung vor dem 17. Jänner 2024 wird … nicht gerechnet, sondern `offen`.“ Falsch: geprüft wird nur der Tag der Behandlung bzw. Übermittlung; Prüfung 2023 mit Behandlung im Februar 2024 ergibt `ja`/`nein`.
5. LRH:32-33. „außer der Pflicht, zu begründen, warum den Empfehlungen nicht entsprochen wurde“ als Folge der Fristen. § 5 Abs 3 Satz 2 „Gegebenenfalls hat er zu begründen, warum er den Empfehlungen nicht entsprochen hat.“ knüpft an das Nichtentsprechen, nicht an die Verspätung. Der Text nennt für die Frist gar keine Folge.
6. LVA:85 (80-83), F:44-49. § 3 Abs 2: „… zu entsprechen und dies dem Landesvolksanwalt mitzuteilen oder schriftlich zu begründen, warum ihnen nicht oder nicht fristgerecht entsprochen wird.“ Die Begründung betrifft das nicht (fristgerechte) Entsprechen, nicht die späte Antwort. Das Modell hat nur `mitteilung`: Wer fristgerecht entsprochen und erst am 5. Mai mitgeteilt hat, schuldet laut F „Ja, begründen, warum nicht fristgerecht entsprochen“. Umgekehrt entbindet eine Mitteilung in der Frist nicht von der Begründung bei Nichtentsprechen. Folge: Tag des Entsprechens und Mitteilung trennen oder die Aussage zur Begründungspflicht streichen. `frage_lvb_verspaetet` beweist nichts zur Begründung.
7. LVA:47-49. „Ein `nein` ist keine Verletzung im Rechtssinn, sondern verlangt eine schriftliche Begründung“ ist erfunden. „hat … längstens aber binnen zwei Monaten“ ist eine Pflicht; über die Rechtsnatur der Überschreitung sagt der Text nichts.
8. LVA:29-30 (56). „§ 3 Abs 2 Satz 3: nur Kenntnisnahme der Landesregierung“. Satz 3 („… sind der Landesregierung zur Kenntnis zu bringen.“) ist eine zusätzliche Information; dass für Organe der Gemeinden usw. die Frist des Satzes 2 nicht gilt, steht nirgends. Die weisungsfreien Einrichtungen aus Satz 3 fehlen.

## Klasse 2
9. LRH:30, LVA:23-24. „zwischen 24. Dezember und Karfreitag … `offen`“ liest sich als Zeitraum. Gemeint: am 24. Dezember und am Karfreitag.
10. LRH:29-30, LVA:23-24 und 50. „keine Verfahrensfristen nach § 33 AVG“ bzw. „nicht nach § 33 AVG“, gerechnet wird aber mit `rechtzeitigAvgOderArt5`, das § 33 AVG gerade als mögliche Regel führt (daher `offen`). Text oder Funktion angleichen.
11. LRH:106, 112, LVA:85. Die Verschiebung (4. Mai, 3. August `ja`) ist eine fest verdrahtete Lesart; die Gegenlesart (rechnerisches Ende, 2. Mai / 1. August) wird weder genannt noch an einem Beispiel gezeigt (AGENTS.md, offene Lesarten). Docstrings der Funktionen nennen die Verschiebung nicht.
12. LRH:120. § 5a Abs 2 Satz 2: „hat die Übermittlung … zugleich mit der Übermittlung nach Abs. 1 zu erfolgen.“ Die Regel ist klar, `antrag67a = .ja` liefert trotzdem `offen` statt Gleichzeitigkeit zu prüfen (ausgewiesen, aber unnötig offen; die Regel fehlt).
13. LRH:112. § 5a Abs 3 „ohne unnötigen Aufschub“ und „unter einem eigenen Tagesordnungspunkt“: `ja` prüft nur die Höchstfrist; das sagt weder Docstring noch Kopf.
14. LRH, „Nicht modelliert“. § 5a Abs 1 Satz 3 fehlt: „… den Bericht bis zur Veröffentlichung nach Abs. 2 vertraulich zu behandeln; bei Verstößen gilt § 99 Abs. 2 lit. b des Gemeindegesetzes sinngemäß.“ Eine befristete Pflicht mit Folge; der Kopf führt Abs 1 nur als „Tatsachen, keine Frist“.
15. LRH:57 (Befunde). „Die Zwölf- und Zwei-Monats-Fristen binden das Land an eine Berichtspflicht“. Falsch: zwölf Monate binden den Rechtsträger, zwei Monate den Bürgermeister (Behandlung, kein Bericht).
16. LVA:29-31. Die Wertung „möglichst rasch … zu entsprechen“ komme „als `mitteilung` von außen“: `mitteilung` ist ein Datum, eine solche Eingabe gibt es nicht.
17. F:18-20. Gefragt wird, ob „die geprüfte Stelle“ berichten muss; Antwort „Ja“ und zugleich „nicht die Stelle“.

## Klasse 4
18. LVA-Kopf „Der Wortlaut des Satzes ist unverändert gelesen“ und „§ 13 betrifft Novelle 2021 und wirkt nur auf die Fassung“: unverständlich.
19. LRH, „Nicht modelliert“: § 5a Abs 3 hat nur einen Satz und keine Begründungspflicht („§ 5a Abs 3 Satz 1 und § 5a Abs 4 Satz 2: nur die Frist“ ist verrutscht).

## Gegengeprüft (vor dem Lesen der Funktionsrümpfe gerechnet)
- 27./28. 2. 2027: 31. 8. 2026 + 6 Monate = So 28. 2.; 27. 12. 2026 + 2 Monate = Sa 27. 2., 31. 12. 2026 + 2 Monate = So 28. 2., mit Art 5 je Mo 1. 3. Modell stimmt (Veröffentlichung: 27. `nein`, 28. `offen`; Beginn siehe Fund 1).
- 2.-4. 5. 2026: Zugang 2. 3. → Sa 2. 5. → Mo 4. 5.; 5. 5. zu spät. Stimmt unter der Art-5-Lesart (Beginn „Zugang“ steht nicht im Text, ausgewiesen).
- 1.-4. 8. 2026: Übermittlung 1. 6. → Sa 1. 8. → Mo 3. 8.; 4. 8. zu spät. Stimmt unter derselben Lesart.
- 10./11. 3. 2027: Behandlung 10. 3. 2026 → Mi 10. 3. 2027; 11. 3. zu spät. Stimmt (nur bei Empfehlungen, Fund 2).
- Zwei Tage: Bürgermeister 4. 5. → frühestens 6. 5. Stimmt.
- Stichtage 17. 1. 2024 (§§ 5, 5a) und 1. 10. 2021 (§ 3) passen zur Fassungstabelle im INDEX.md.
- Verspätung: Das Gesetz nennt bei keiner Frist eine Sanktion. Keine erfundene Paragraphennummer gefunden.

# Erledigung der Review-Funde (Entwurf REVIEW-DRAFT.md)

| Fund | Erledigung |
|---|---|
| 1 Beginn der Veröffentlichung | Parameter heißt `beginn`; Kopf und Doku: Übermittlung an den Landtag als Lesart, nicht als Text |
| 2 Empfehlungs-Bedingung § 5 Abs 3 | Parameter `empfehlungen : Wertung`; ohne `.ja` antwortet die Funktion `offen`; Beispiel mit `.nein` |
| 3 Stichtag `landtagNachBuergermeister` | Prüfung auf `fassungStichtag` ergänzt, Bürgermeister-Tag maßgeblich |
| 4 Vorfall vor 2024 | Text korrigiert: maßgeblich ist der Tag des Ereignisses (Behandlung, Übermittlung, Entfernung), nicht der Prüfung |
| 5 Begründungspflicht | Text korrigiert: § 5 Abs 3 Satz 2 knüpft an das Nichtentsprechen, nicht an die Verspätung; nicht gerechnet |
| 6 Entsprechen und Mitteilung | Funktion rechnet nur noch das fristgerechte Entsprechen (`entsprechung`); Mitteilung ist ohne Frist und nicht gerechnet; Begründung bei nicht fristgerecht ist die einzige genannte Folge |
| 7 „keine Verletzung im Rechtssinn“ | Satz gestrichen |
| 8 § 3 Abs 2 Satz 3 | Text korrigiert: Satz 2 nennt nur das oberste Organ; Satz 3 nur Kenntnisnahme |
| 9 „zwischen 24. Dezember und Karfreitag“ | Formulierung korrigiert: am 24. Dezember und am Karfreitag |
| 10 § 33 AVG widersprüchlich | Text: § 33 AVG nicht unmittelbar; Rechnung über Art 5 EuFrÜb, die Helper-Funktion führt beide Regeln |
| 11 Gegenlesart nicht gezeigt | Gegenlesart (ohne Verschiebung) im Kopf genannt; die Beispiele zeigen den Montag |
| 12 Antrag Art 67a | `antrag67a = ja` prüft nun die Gleichzeitigkeit (gleicher Tag), Beispiel ergänzt |
| 13 § 5a Abs 3 „ohne unnötigen Aufschub“ | im Kopf und „Nicht modelliert“ als nicht gerechnet ausgewiesen |
| 14 § 5a Abs 1 Satz 3 | in „Nicht modelliert“ mit Grund eingetragen |
| 15 „binden das Land“ | Text korrigiert: Rechtsträger bzw. Bürgermeister |
| 16 „mitteilung von außen“ | Satz gestrichen |
| 17 Frage „die geprüfte Stelle“ | Frage und Antwort auf den Rechtsträger umgestellt; Frage nennt Vorarlberg |
| 18 Klasse 4 Kopf-Sätze | gekürzt / umformuliert |
| 19 § 5a Abs 3 in „Nicht modelliert“ | korrigiert |
| Vorprüfung „Österreich/Land“ | drei Fragen nennen jetzt Vorarlberg |
