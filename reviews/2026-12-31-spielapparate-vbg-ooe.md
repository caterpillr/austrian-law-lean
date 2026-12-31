# Semantische Prüfung: Spielapparate (Vorarlberg, Oberösterreich)

Keine Rechtsauskunft. Geprüft: `VbgSpielG/`, `OoeSpielV/Aggression.lean`, `Fragen/Spielapparate.lean` (alle unter `AustrianLawLean/`) gegen die Texte zum 31. 12. 2026 und die Vorfassungen 1986 bis 2007. Nichts gebaut, nichts am Code geändert.

Eigene Antworten vorab (nur aus dem Text): Grenzfälle Alter, Befristung und Tat 2013/2014 entsprechen im Wesentlichen dem Modell (Abweichungen unten); Geld-Verordnung ‚alsGeld‘ ohne Gewinn: Geldspielapparat; Warenausspielung: Gesetz gilt nicht; § 1 Oö: hinreichende, nicht notwendige Voraussetzungen.

Klassen: 1 falsche Antwort in einem vorkommenden Fall; 2 falsche oder überzogene Aussage; 3 fehlende Ausnahme oder Lesart; 4 Stil.

| Nr | Datei:Zeile | Text | Lean / Doc | Kl. |
|---|---|---|---|---|
| 1 | Strafen.lean:85-90 | § 1 Abs 5: „Es gilt nicht für Kegelbahnen und Billardspiele, … und für Warenausspielungen“; „insoweit nicht“ (Bundesmonopol) | `ueberlassenStrafbar` prüft nur `geldspielapparat`, nicht `geltung`: Überlassen eines Warenausspielungs-, Gewerbe-Kegel- oder ausgeschlossenen Monopol-Geräts ergibt `ja`. Fix: `geltung t.geraet` dazunehmen. | 1 |
| 2 | Strafen.lean:32, 124-126 | § 9 Abs 4: „Der Versuch ist strafbar.“ | `versucht` wird nicht gelesen; bei nur versuchter Überlassung (`ueberlassen := false, versucht := true`) kommt `nein`. `rfl` beweist nur, dass das Feld wirkungslos ist, nicht dass der Versuch erfasst ist. | 1 |
| 3 | Fragen:74-75; Aggression.lean:41, 98-100 | § 1 Oö: „gelten jedenfalls als Gegenstände, … wenn“ | ‚jedenfalls‘ nennt einen hinreichenden Fall. Frage sagt ohne Einschränkung, ohne aktiven Eingriff ‚gilt das Programm nicht als solcher Gegenstand‘; Befund ebenso (‚kein Gegenstand nach § 1‘). Richtig: von § 1 der Verordnung nicht erfasst, anderes nicht entschieden. | 1 |
| 4 | Fragen:63-67, 72-74 | § 1 Oö: „kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen verherrlicht werden, indem durch aktiven Spieleingriff“ … „durch symbolische Angriffs- oder Verteidigungshandlungen“ / „durch symbolische Gewaltanwendung“ | Antworten verlangen nur ‚kriminelle Handlungen verherrlicht‘ (Gewaltdarstellungen fehlen; verherrlichte Gewaltdarstellung genügt) und lassen aktiven Eingriff (erste Frage) und ‚symbolisch‘ weg: ‚Ist das der Fall, gilt …‘ ist mehr als der Text. | 1 |
| 5 | Geldspielapparat.lean:39-42 | VwGH 2011/02/0127 | Doc: ‚die Behörde folgerte daraus‘, es seien keine Geldspielapparate. Der VwGH selbst bestätigt das (‚zutreffend‘) und stützt es auf § 1 Abs 5 erster Satz. Das ist eine Entscheidung des Höchstgerichts, keine Behördenmeinung (zur damaligen Fassung des GSpG). | 2 |
| 6 | Geldspielapparat.lean:46-48 | § 1 Abs 3: „ob der Gewinn vom Geldspielapparat selbst oder auf andere Weise ausgefolgt wird, ist unerheblich“ | Behauptete Spannung besteht so nicht: Der Satz betrifft die Ausfolgung, der VwGH den Ort der Entscheidung und den Geltungsbereich (Abs 5). ‚Ist nicht entschieden‘ widerspricht Nr 5. | 2 |
| 7 | Geldspielapparat.lean:63 | § 1 Abs 4 hat in der Fassung 2026 nur einen Satz | Doc nennt ‚§ 1 Abs 4 zweiter Satz (Verordnung ohne Verweis)‘; den gibt es nicht (der frühere zweite Satz betraf die Kundmachung im Amtsblatt). | 2 |
| 8 | Geldspielapparat.lean:22-24, 142-148 | § 1 Abs 5 (1986, 1994): Warenausspielungen „im Sinne des Art. III der Glücksspielgesetznovelle 1976“ | `verbotenAm` antwortet ab 1986 auch über `geltung` (Abs 5), verglichen sind nach Doc nur Abs 3 und § 4; Abs 5 wurde 1996 geändert. Einschränken oder nennen. | 2 |
| 9 | Bewilligung.lean:23-24 | § 2 Abs 4 (Fassung 18. 3. 1994 bis 31. 7. 1996): „auf längstens ein Jahr“ | Doc: ein Jahr ‚1986 bis 1994‘, drei Jahre ‚1996 bis 2007‘. Richtig: ein Jahr 1986 bis Juli 1996. | 2 |
| 10 | Bewilligung.lean:68 | § 5 Abs 1: „Der Stellvertreter muss die Voraussetzungen des § 2 Abs. 2 erfüllen. Der § 2 Abs. 6a gilt sinngemäß.“ | Doc: ‚gilt sinngemäß für § 2 Abs 2 Z 1 bis 3‘. Falsch: alle Voraussetzungen des Abs 2; sinngemäß gilt nur Abs 6a. | 2 |
| 11 | Bewilligung.lean:53, 71, 166 | — | Modultabelle nennt `vbg_bew_feststehend_schlaegt_offen` (gibt es nicht); Satz heißt `vbg_bew_vbg_bew_…` (doppeltes Präfix). Befund und Tabelle zeigen auf verschiedene Namen. | 2 |
| 12 | Strafen.lean:11, 21-24 | — | Zeile 11: Vorfassungen seit 1994 ‚nicht geprüft‘; Zeile 23: verglichen 1986, 1994, 2002, 2007. Widerspruch. | 2 |
| 13 | Strafen.lean:95-96 | § 9 Abs 2 (bis 2001): „bis zu 50.000 S“ | Doc: Vorbehalt 1994 bis 2013, ‚davor 50.000 Schilling‘. Schilling galt bis 2001 (auch 1994 bis 2001); den Vorbehalt gab es schon 1981/1986. | 2 |
| 14 | Strafen.lean:45-46, 128-129 | § 9 Abs 1 lit c: „zur Aufstellung oder zum Betrieb in Vorarlberg überlässt“ | Befund und Beispiel reden von ‚Aufstellung in Vorarlberg‘ bzw. ‚Ohne Aufstellung‘; der Text verlangt den Zweck, keine erfolgte Aufstellung. | 2 |
| 15 | Aggression.lean:28 | § 1 Oö: „von menschenverachtender Brutalität oder Gewaltdarstellungen“ | Doc: ‚menschenverachtende Brutalität‘ und ‚Gewaltdarstellungen‘ werden verherrlicht; der Text sagt ‚oder‘, und die Brutalität qualifiziert die kriminellen Handlungen. | 2 |
| 16 | Aggression.lean:47-48 | Präambel: auf Grund § 9 Abs 2 Oö. Jugendschutzgesetz 2001 | Rechtsfolge wird dem Spielapparategesetz 1999 (§ 2 Abs 1) zugeschrieben; dieses liefert im Text nur den Gerätebegriff. | 2 |
| 17 | Fragen:37 | § 2 Abs 4: „einer neuerlichen Bewilligung für denselben Spielapparat“ | ‚Wird dieselbe Bewilligung … erneuert‘: es ist eine neue Bewilligung, nicht die Verlängerung derselben. | 2 |
| 18 | Fragen:28; 25-31 | § 4, § 1 Abs 5 | ‚Nein‘ ohne den Vorbehalt des Abs 5 (vgl. Nr 5); außerdem genügt beim Spiel um Geld schon Satz 1, die Antwort begründet mit dem letzten Satz. | 3 |
| 19 | Bewilligung.lean:36-37, 133-137; Fragen:36-40 | § 2 Abs 4: „auf längstens drei Jahre“ | Ende 1. 3. 2029 bei Beginn 1. 3. 2026 steht fest (‚scharf‘). Ist der Beginn der erste Geltungstag, sind das drei Jahre und ein Tag; Gegenlesart 28. 2. 2029 fehlt, Grenztag sollte `offen` sein. | 3 |
| 20 | Bewilligung.lean:61-69, 127-131 | § 4: „Die Aufstellung oder der Betrieb von Geldspielapparaten … sind verboten.“ | `erteilbar` kennt das Gerät nicht (§ 4, § 1 Abs 5); ‚Nicht modelliert‘ sagt das nicht, ein `ja` kann für ein verbotenes Gerät gelesen werden. | 3 |
| 21 | Fragen:43-45 | § 3 Ausnahmen von § 2; § 2 Abs 5 | Antwort nennt nicht, dass Geräte nach § 3 keiner Bewilligung bedürfen; die Zählweise ‚über alle Bewilligungen‘ steht in der Antwort als feststehend, obwohl Lesart. | 3 |
| 22 | Aggression.lean:67-70 | § 1 Z 1, Z 2: „durch symbolische …“ | Die Tatsachenfelder nennen ‚symbolisch‘ nicht; wer sie ausfüllt, prüft das Merkmal nicht. | 3 |
| 23 | Strafen.lean:99-102 | § 9 Abs 2 (2002 bis 2013): „bis zu 3.000 Euro“ | Tat 2013 mit 3.000,01 Euro: `offen`, obwohl der Höchstbetrag feststeht (nur der Vorbehalt war anders). | 3 |
| 24 | Fragen:54-55 | — | ‚Ob für eine frühere Tat die heutige Fassung gilt, ist offen‘: offen ist es im Modell nur vor 2014. | 2 |
| 25 | Bewilligung.lean:191, 212-213 | — | Satz ‚auch am Tag vor der Lesart-Grenze‘ unverständlich; der Docstring zu `zwei_betriebsstaetten_je_person` redet von Apparaten, die der Satz nicht kennt. | 4 |

Ohne Befund: Voraussetzungen § 2 Abs 2 Z 1 bis 5 und Abs 3 in der Logik, Obergrenzen (≤ 3, ≤ 2), Verordnung nach Abs 4 (Lesart ausgewiesen), Höchststrafe 300 000 Cent, Inkrafttreten der Oö-Verordnung 31. 8. 2002, § 4 (verrohend oder sittenverletzend).

**Summe:** Klasse 1: 4 (Nr 1 bis 4); Klasse 2: 14 (Nr 5 bis 17, 24).
Klasse 3: 6 (Nr 18 bis 23); Klasse 4: 1 (Nr 25).

## Erledigung

Geprüft wurde jeder Fund am Code und am Wortlaut, bevor er geändert wurde. Teilweise zutreffend oder falsch sind Nr 5 (der VwGH
hält die Auffassung der Behörde für zutreffend; keine Spannung) und Nr 16 (die Folge ergibt sich aus anderen Vorschriften).

| Nr | Erledigung |
|---|---|
| 1 | behoben: `ueberlassenStrafbar` prüft `geltung` (§ 1 Abs 5); Satz `warenausspielung_nicht_strafbar` |
| 2 | behoben: Versuch wird gelesen (`ueberlassen ∨ versucht`); Satz `vbg_straf_versuch_strafbar`, Gegenbeispiel `ohne_versuch_keine_tat` |
| 3 | behoben: `gegenstandAm` gibt nur `ja` oder `offen`; Befund und Frage nennen „nicht erfasst“ statt „kein Gegenstand“ |
| 4 | behoben: Antworten nennen Eingriff, Verherrlichung, Verletzung/Zerstörung und „symbolisch“ |
| 5 | teilweise: Wortlaut so, dass der VwGH die Auffassung für zutreffend hält |
| 6 | behoben: Spannung gestrichen (betrifft Ausfolgung, nicht den Ort der Entscheidung) |
| 7 | behoben: Verweis auf „zweiten Satz“ gestrichen |
| 8 | behoben: im Kopf und in `verbotenAm` steht, dass der Geltungsbereich in den Vorfassungen nicht verglichen ist |
| 9 | behoben: ein Jahr bis 31. Juli 1996 |
| 10 | behoben: § 5 Abs 1 nennt § 2 Abs 2 und sinngemäß nur Abs 6a |
| 11 | behoben: Namenspräfix korrigiert, Modultabelle nennt vorhandene Sätze |
| 12 | behoben: Kopf nennt die Vorfassungen einheitlich |
| 13 | behoben: Vorbehalt seit 1981, Schilling bis 2001 |
| 14 | behoben: Zweck der Aufstellung statt erfolgter Aufstellung |
| 15 | behoben: Wortlaut „kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen“ |
| 16 | behoben: Rechtsfolge wird anderen Vorschriften zugeschrieben, nicht dem Spielapparategesetz |
| 17 | behoben: „neue Bewilligung für denselben Apparat“ |
| 18 | behoben: Antwort nennt den Vorbehalt des § 1 Abs 5 |
| 19 | behoben: Lesart „Beginntag zählt nicht mit“ im Kopf |
| 20 | behoben: § 4 steht als nicht Teil von `erteilbar` unter „Nicht modelliert“ |
| 21 | nicht geändert: die Antwort zu § 2 Abs 5 nennt die Zählweise als Lesart; § 3 bleibt außerhalb der Frage |
| 22 | behoben: Felder nennen „symbolische“ Angriffe und Gewaltanwendung |
| 23 | behoben: Kommentar nennt den Grund des `offen` (Vorbehalt, nicht Betrag) |
| 24 | behoben: Antwort nennt Taten vor 2014 |
| 25 | behoben: Docstring umformuliert |
