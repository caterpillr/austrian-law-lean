# Review: Höfe (THRG, KEHG 1990, AnerbG), 29. 12. 2026

Geprüft: `AustrianLawLean/Hoefe/Gemeinsam.lean`, `KEHG/Erbhof.lean`, `THRG/Hoefe.lean`, `AnerbG/Anerbenrecht.lean`, `Fragen/HoefeErbe.lean` (ohne Build) gegen die Gesetzestexte, `NOR12034986` (alte Fassung KEHG § 2) und die Rechtssatz-Dateien. K = Klasse; C = bestätigt, P = plausibel.

| Nr | K | Stelle | Gesetz / Quelle | Modell und Fehlerfall |
|---|---|---|---|---|
| 1 | 1 C | `mehrbetrag`, `AnerbG…nachtragPflicht`, Kopf `Gemeinsam` („Gleich ist der Wortlaut“) | AnerbG § 18 Abs 1 und 2 (`NOR40173136`): Überschuss über „den inneren Wert des seinerzeitigen Übernahmspreises“ | Rechnet mit dem Nennbetrag wie THRG/KEHG. Übernahmspreis 100 000, innerer Wert beim Verkauf 170 000, Erlös 150 000: Modell `.ja` (50 000), Gesetz: nichts. |
| 2 | 1 C | `istErbhofW (stichtag …)` | KEHG § 24 Abs 6 (`NOR40214152`): §§ 2, 3 … gelten, „wenn der Eigentümer des Erbhofs nach dem 31. Mai 2019 verstorben ist“ | Maßgeblich ist „Entscheidung oder Übertragung“ statt Tod. Tod 2018, reiner Forstbetrieb mit 10 ha, Entscheidung 2026: `.ja`; alte Fassung (`NOR12034986`): „Ausschließlich forstwirtschaftlich genutzte Güter zählen jedoch nicht dazu.“ |
| 3 | 1 C | `stundungZulaessigW`, `stundungW`, `frage_kaernten_stundung` | KEHG § 13 Abs 1 (`NOR12034997`), THRG § 22 Abs 1 (`NOR12035059`): Gericht nur, wenn sich die Miterben „nicht einigen“; verboten ist nur die längere Frist „Gegen den Willen der Abfindungsberechtigten“ | Keine Eingabe für die Einigung. Alle vereinbaren 5 Jahre: `.nein`; die Frage antwortet „Nein“. Auch `antrag = .nein` gibt `.nein`, obwohl das Gericht nach billigem Ermessen entscheidet. |
| 4 | 1 C | `sofortFaellig`, `sofortBegehrbarW` (`Datum.lt uebertragung frist`) | „vor Ablauf der Frist“ (§ 22 Abs 3 THRG, § 13 Abs 3 KEHG, § 12 Abs 1 AnerbG) | Am letzten Tag ist die Frist noch nicht abgelaufen. Frist bis 2. 3. 2029 (`stundungZulaessigW` zählt den Tag mit), Verkauf an Fremde am 2. 3. 2029: `.nein` statt `.ja`. Beispiele in `Gemeinsam` und `THRG` sichern den falschen Wert. |
| 5 | 1 C | `nachtragPflicht`, Parameter `anFamilie` (Docstring „Ehegatten, Elternteil oder Kind“) | RS0124372: der Erwerb durch Ehegatten „oder einen in gerader Linie Verwandten des Anerben führt nicht zu einer Nachtragserbteilung“ (für alle drei Gesetze) | Verkauf an ein Enkelkind: nach dem Docstring `false`, Ergebnis `.ja`; OGH: keine. Weder Eingabe noch Spannung. |
| 6 | 1 C | `ausschlussW` | AnerbG § 5 Abs 1 (`NOR40214091`): „Der nach § 3 berufene Anerbe“; RS0119113: der Ehegatte als Anerbe eines Ehegatten-Erbhofs kann nicht ausgeschlossen werden | Keine Eingabe: überlebender Ehegatte nach § 4 Abs 1, `z1 = .ja`, `anderer = true` gibt `.ja`. |
| 7 | 1 C | `versorgungW`, `versorgungAnerbeW`, `versorgungMinderjaehrigW`; Befund `THRG`; `frage_versorgung_tirol` | AnerbG § 13 Abs 2, THRG § 23 Abs 2: auch für volljährige beeinträchtigte Nachkommen, soweit der Hof es leisten kann | Ab 18 hart `.nein` (bei `versorgungAnerbeW` ohne Hinweis im Namen oder Docstring auf Abs 2). „Am 18. Geburtstag endet die Versorgung“ ist so falsch; mindestens den Vorbehalt nennen. |
| 8 | 1 P | `auszahlungsfristW`, Zweig `verlangen` | AnerbG § 12 Abs 1 (`NOR40173131`): Verlangen gibt „wenigstens drei Jahren“ ohne Rücksicht auf die Leistungsfähigkeit | Auch 5 Jahre ergeben mit Verlangen, `beeintraechtigt = .nein` ein `.ja`. Ob über 3 Jahre die Beeinträchtigung nötig bleibt, ist offen; dann `.offen`. |
| 9 | 2 C | Befund `AnerbG` „Ohne Verlangen … über drei Jahre hinaus nur … wenn“ | § 12 Abs 1 Satz 1: ohne Verlangen braucht **jeder** Aufschub Antrag und erhebliche Beeinträchtigung | Befund widerspricht Gesetz und Code (`Wertung.und` für jedes `ende`). |
| 10 | 2 C | `frage_nachtrag_kaernten` | KEHG § 22 Abs 1 Z 1 (`NOR40173220`): „gleichwertigen Grundstücken oder zur Erhaltung oder Steigerung der Leistungsfähigkeit“ | Antwort sagt „Grundstücke, die dem Hof dienen“ (Tiroler Wortlaut), Alternative fehlt. |
| 11 | 2 C | Spannung in `Gemeinsam`: „RS0124372 und RS0124373“ | RS0124373 handelt vom Tod des Anerben und der Übertragung durch dessen Anerben | Der zugeschriebene Inhalt steht nur in RS0124372. Zudem ist die Weiterübertragung Wortlaut (§ 18 Abs 5, § 21 Abs 3, § 25 Abs 3), keine Spannung; sie gehört unter „Nicht modelliert“. |
| 12 | 2 C | Spannung in `KEHG` zu RS0111735: „ob die Obergrenze der älteren Fassung gilt“; „betrifft die Untergrenze, nicht die Obergrenze“ | `NOR12034986` (1990 bis 2019) hat dieselbe Obergrenze (Sechsfaches) | Die Erklärung über die ältere Fassung ist falsch. Der Satz „ohne dass es noch auf einen erzielbaren Ertrag … ankäme“ erging zu derselben Grenze. |
| 13 | 2 C | Kopf `THRG`, Rechtsprechung: „keine Rechtssätze zu diesem Gesetz“ | Im RIS als „Tir HöfeG“: RS0128826, RS0128827 (§ 25), RS0124372, RS0050443 | Falsch; nur nach dem Titel gesucht. |
| 14 | 2 C | Kopf `AnerbG`, Rechtsprechung | — | „stehen in `Gemeinsam` (Spannungen)“ trifft für §§ 5, 12, 14 nicht zu; kein Befund zu § 12/§ 14 ist „offen genannt“. |
| 15 | 2 C | Kopf `KEHG`: „jede Funktion `offen`“ vor 1. 6. 2019 | — | `geltungsbereichW` (Tod 1995: `.ja`), `istErbhof` ohne Sperre. Kopf `Gemeinsam` ebenso; dort auch: §§ 21, 22 KEHG knüpfen nur an die Übertragung, nicht an den Erbfall (§ 24 Abs 2, 3). |
| 16 | 2 C | Kopf `THRG` „Modelliert“: § 25 Abs 5 „Antragsrecht als Eingabe“ | § 25 Abs 5 (`NOR40173256`) | `THRG` hat weder Eingabe noch `antragRechtzeitigW`; das Erlöschen ist für Tirol nicht aufrufbar. |
| 17 | 2 C | Docstring `fruchtgenussW`: „Er … ist Eigentümer“ | AnerbG § 14 Abs 2: Eigentümer bleiben muss der Anerbe | Liest sich als Eigentum des Ehegatten. |
| 18 | 2 C | `frage_versorgung_tirol`: „Ihr Sohn“ | § 23 Abs 1: Nachkommen **des Verstorbenen**, Miterben, ohne eigene Mittel oder Unterhalt von anderer Seite | Voraussetzungen fehlen; „von anderer Seite“ steht auch in keinem Docstring. |
| 19 | 3 C | `nachtragPflicht` | RS0122789, RS0124373; RS0132993 (höherer tatsächlicher Erlös zählt, Verkaufskosten abziehbar); RS0128827, RS0128826 (Schuldentilgung, Eigenleistungen) | Nicht genannt: Übertragung durch den Anerben unter Lebenden; Erlös- und Verwendungsregeln. |
| 20 | 3 C | `sofortBegehrbarW`, `sofortFaellig` | AnerbG § 12: „den Erbhof oder dessen wesentliche Teile“, Rechtsgeschäft unter Lebenden | Nebenteil verkauft: `.ja`; Bedingungen weder Eingabe noch Annahme. |
| 21 | 3 C | Köpfe `KEHG`, `AnerbG` „Nicht modelliert“ | KEHG § 1 Abs 2 (gewillkürte Nachfolge); AnerbG § 14 Abs 2 letzter Satz (neuer Ehegatte); RS0050291 (Weigerung aller) | Fehlen in den Listen. |
| 22 | 3 P | `fruchtgenussW`, `abkoemmling = false` | AnerbG § 14 Abs 2 „sofern er ein Abkömmling … ist“ | Recht ohne Altersgrenze ist eine nicht genannte Lesart (andere: kein Recht); offen ausweisen. |
| 23 | 4 C | `KEHG` „Nicht modelliert“ zu § 16 Abs 1 | „bis … Volljährigkeit, längstens aber bis … Selbsterhaltungsfähigkeit“ | Liest sich als die frühere der beiden Grenzen, wie THRG § 23; die „offene Lesart“ überzeugt nicht. |

Rechtsprechung sonst: RS0050443 und RS0124372 stehen sinngemäß in den Quellen, RS0111735 ebenso; ECLI stimmen.
Randtage ohne Befund: 5 ha (500 Ar), Sechsfaches, 1- bis 40-faches, 18. und 25. Geburtstag, 5 und 3 Jahre ab Tod, Samstags-Fristende (offen).

Ergebnis: 8 Befunde der Klasse 1, 10 der Klasse 2

## Erledigung

Das Anerbengesetz ist aus dem Paket genommen (Dateien `AnerbG/Anerbenrecht.lean` und die Fragen dazu entfernt; Entwurf im Verlauf des Zweigs und unter `work/hoefe-anerben-erbhof/abgelegt/`). Die Befunde 1, 6, 7, 8, 9, 14 und 17 betreffen nur dieses Modul und sind mit ihm zurückgestellt.

| Nr | Erledigung |
|---|---|
| 1 | Anerbengesetz nicht im Paket (Maßstab „innerer Wert“ offen; Befund im Entwurf). |
| 2 | `KEHG/Erbhof.lean`: `istErbhofW` nimmt jetzt den Todestag (`tod`) und gibt vor dem 31. 5. 2019 `offen` (§ 24 Abs 6). Beispiel 2018 `offen`. |
| 3 | `KEHG` und `THRG`: `stundungW` nimmt `mangelsEinigung`; ohne Einigungsmangel `none`. Frage `frage_kaernten_stundung` angepasst. |
| 4 | `Gemeinsam`, `sofortFaellig`: der letzte Tag der Frist gilt als „vor Ablauf“ (Lesart, im Kopf benannt); Beispiele `2029-03-02` ja, `2029-03-03` nein. |
| 5 | Enkel: Wortlaut und Rechtssatz RS0124372 gehen auseinander; das Modell gibt dafür jetzt `offen` (Eingabe `weitereGeradeLinie`), Spannung im Modul. |
| 6 | Anerbengesetz nicht im Paket. |
| 7 | `THRG` Befund: Abs 2 (volljährige beeinträchtigte Nachkommen) als nicht modelliert genannt; Versorgung nur nach Abs 1. |
| 8 | Anerbengesetz nicht im Paket. |
| 9 | Anerbengesetz nicht im Paket. |
| 10 | Frage „Nachtrag Kärnten“ nennt jetzt den Kärntner Wortlaut (gleichwertige Grundstücke oder Leistungsfähigkeit). |
| 11 | Spannung in `Gemeinsam`: RS0124373 entfernt; RS0124372 allein belegt die Familienausnahme. Weiterübertragung als Nicht modelliert. |
| 12 | KEHG-Spannung neu gefasst: die Fassung 1990 (`NOR12034986`) hat dieselbe Sechsfach-Obergrenze, die Spannung bleibt. |
| 13 | THRG-Kopf: Justiz-Rechtssätze „Tir HöfeG“ (RS0128826, RS0128827) genannt, nicht gelesen. |
| 14 | Anerbengesetz nicht im Paket. |
| 15 | KEHG-Kopf präzisiert: die Gates gelten für Fassungsregeln; die Geltung nach dem Todestag ist nicht gesperrt (§ 24 Abs 2, 3). |
| 16 | THRG-Kopf: § 25 Abs 5 (Antragsrecht) als nicht modelliert genannt, nicht als Eingabe. |
| 17 | Anerbengesetz nicht im Paket. |
| 18 | Frage „Sohn“ nennt jetzt die Voraussetzungen (Kind des Verstorbenen, Miterbe, auf dem Hof aufgewachsen, ohne eigene Mittel). |
| 19 | `Gemeinsam` Nicht modelliert: Erlös (RS0132993), Verwendung (RS0128826/7), Übertragung unter Lebenden (RS0122789) ergänzt. |
| 20 | `Gemeinsam` Nicht modelliert: Nebenteile und Nebenbedingungen nicht geprüft. |
| 21 | KEHG § 1 Abs 2 (gewillkürt) in Nicht modelliert. Anerbengesetz nicht im Paket. |
| 22 | Anerbengesetz nicht im Paket. |
| 23 | KEHG § 16 Abs 1: der Wortlaut ist nur paraphrasiert (kein Zitat; das Zitat war nicht im Zwischenspeicher). Die Lesart bleibt offen. |

Hinweis: Die Änderungen zu Nr. 10 und 18 standen hier, bevor sie in `Fragen/HoefeErbe.lean` umgesetzt waren; umgesetzt sind sie erst nach der zweiten Prüfung (`reviews/2026-12-29-hoefe-anerben-erbhof-pr.md`).
