# Semantisches Review vom 26. Dezember 2026: Bergwanderführer, Schluchtenführer und Bergschulen (Kärnten, Vorarlberg), vor dem PR

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Commit `6712ea8a9`.

## Gegenstand

`AustrianLawLean/KtnBSFG/{Wanderfuehrer,Schulen}.lean`, `AustrianLawLean/VbgBergfG/{Wanderfuehrer,Schulen}.lean`,
`AustrianLawLean/Fragen/BergwanderSchulen.lean`, die geänderten Listen „Nicht modelliert“ in den beiden `Befugnis.lean` und
`KtnBSFG/Bergfuehrer.lean`.

## Prüfumfang

* Zuerst Fragen, Signaturen, Normtext und Grenztage, dann Vergleich mit dem Modell.
* Alte Fassungen nachgelesen: K-BSFG § 27 (`LKT40016782`, 25 % bestätigt, sonst wortgleich), Vbg § 28 alt (`LVB40006146`, bestätigt);
  Fassungsliste des K-BSFG.
* Als „kein Einfluss“ bzw. „kein Rechenwert“ geführt und nachgelesen: K-BSFG § 2, § 38 und § 39, Vbg § 44 (siehe 3.5; sonst nichts).
* Rechtsprechungsabfragen wiederholt (siehe 2.1).
* `tools/zitate.py` für die vier Module: OK. Gegenbeispiele 1.1 bis 1.3, 2.2, 2.3, 2.4, 2.5, 2.8, 3.1 mit `#eval` bestätigt. Kein
  ganzes Gate.

## Gesamturteil

Noch nicht fertig. Drei Ergebnisse gehen am Gesetz vorbei (Sportkletterschule mit zwei Jahren Praxis, Lehrkräfte, Gletscher in Kärnten),
und die Angabe „kein Treffer“ zur Rechtsprechung ist falsch.

**Funde: Klasse 1: 3, Klasse 2: 8, Klasse 3: 6, Klasse 4: 6.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `VbgBergfG/Schulen.lean`, `bewilligungNichtAusgeschlossen` | § 48 Abs 4: Für eine Schule für Sportklettern genügen fünf Jahre lang (ab 1. 3. 2020) zwei Jahre Berufsausübung. `bewilligungNichtAusgeschlossen ⟨2023,6,1⟩ [⟨true,3⟩]` gibt `some false`; das Gesetz lässt die Bewilligung zu. Der Hinweis unter „Nicht modelliert“ heilt das sichere `false` nicht. | Art der Schule als Eingabe; für Sportklettern `Befugnis.erleichterungKletterschule` verwenden (mit dem offenen Tag). Satz für 2 und 1 Jahr innerhalb und 2 Jahre nach der Frist. |
| 1.2 | `KtnBSFG/Schulen.lean`, `lehrkraft`; `frage_ktn_lehrkraft`; Befund ‚Wortlautfrage‘ | § 20 Abs 1 und § 27 Abs 1 behalten auch die entgeltliche **Unterweisung** bei Schluchtentouren und Bergwanderungen den Schluchtenführern bzw. Bergwanderführern vor; § 37 Abs 1 nennt für die Fälle des § 34 Abs 1a und 1b nur diese. `lehrkraft … .schlucht .bergfuehrer` gibt `offen`: Wer nur Berg- und Schiführer ist, darf keinen Schluchtenkurs halten. Die Begründung „ob sie daneben bleiben, sagt er nicht“ übergeht den Vorbehalt. | `some .nein` (Person ohne die zweite Genehmigung), §§ 20 Abs 1 und 27 Abs 1 in Kopf und Frage zitieren. Wer die Lesart offen halten will, muss den Vorbehalt nennen und sagen, woraus die Ausnahme folgen soll. |
| 1.3 | `KtnBSFG/Wanderfuehrer.lean`, `abs3`; `frage_ktn_gletscher`; Befund zu „oder“ | § 1 Abs 3: Touren, die sich „zumindest teilweise auf den Gletscherbereich“ erstrecken, sind Bergtouren; § 1 Abs 1 behält deren Führung Berg- und Schiführern vor. Die Wanderung der Frage darf die Bergwanderführerin also nicht führen, gleich wie man das „oder“ in § 27 Abs 3 liest. Das Modell sagt `offen` und nennt nur den Zweck als Gegenargument. § 27 Abs 5 hilft nicht (Gletscher ist keine geringfügige Schneefeldquerung). | `gletscher = true` ergibt `.nein`, mit Zitat von § 1 Abs 1 und 3 (dasselbe Argument für Gelände, das Hände oder Sicherungen verlangt). Die Wortlautfrage nur für Schier und lit c stehen lassen. `abs3_gemischt_offen`, `abs3_beispiele`, Frage und Befund anpassen. |

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | Köpfe aller vier Module, `## Rechtsprechung`; Prüfblatt Abschnitt 3 | „kein Treffer“ ist falsch. Am 26. 12. 2026 wiederholt, Entscheidungstexte: LVwG ‚Bergführergesetz‘ 1 (LVwG Vorarlberg LVwG-1-1062/2024-R22, 27. 1. 2025, § 46 und § 3 Vbg), LVwG ‚Wanderführer‘ 4, ‚Bergsteigerschule‘ 5, ‚Schluchtenführer‘ 11; VwGH ‚Bergführergesetz‘ 3 (darunter Ra 2024/08/0138 zu §§ 13, 14 Vbg BergführerG). Viele Treffer betreffen Tirol, aber nicht alle. | Abfragen neu laufen lassen (Suchwort als `--suchworte`), Treffer lesen und je Modul mit Zahl und Ergebnis („nichts zu den modellierten Stellen“, soweit gelesen) angeben. |
| 2.2 | `VbgBergfG/Schulen.lean`, `fortfuehrung`; `frage_vbg_tod` | Der Stellvertreter muss „gemäß § 28“ bestellt sein, § 28 Abs 1 verlangt dafür die Voraussetzungen des § 27 Abs 2. Das ist weder Eingabe noch genannte Annahme: Ein Stellvertreter ohne jede Berechtigung ergibt `ja`. | Eingabe `stellvertreterErfuellt27 : Wertung` oder die Annahme in Docstring und Frage nennen. |
| 2.3 | `KtnBSFG/Wanderfuehrer.lean`, `mitgliedGeeignet`, `kommissionVollstaendig` | Abgesehen werden darf nur von „einzelnen“ Erfordernissen und nur für **das eine** Mitglied, das die Bergrettung vorschlägt. Fünf Mitglieder ohne Genehmigung, ohne Praxis, alle `vonBergrettung`, ergeben `offen`. | Mehr als ein nicht geeignetes Mitglied mit `vonBergrettung` ergibt `nein`; fehlt alles (Genehmigung und Praxis), ebenfalls `nein`. |
| 2.4 | `KtnBSFG/Schulen.lean`, `vertretung`, `vertretung_nur_wenn` | § 40 Abs 2: Bei verlorener körperlicher Eignung kann die Landesregierung von der Zurücknahme absehen, wenn ein geeigneter Vertreter bestellt wird; das ist eine dauernde Vertretung neben § 36 Abs 2. `vertretung … ⟨false,.nein,.ja⟩` gibt `nein` („unzulässig“). | Fall des § 40 Abs 2 als Eingabe oder im Docstring ausnehmen; `nein` dann nur „nach § 36 Abs 2“. |
| 2.5 | `VbgBergfG/Wanderfuehrer.lean`, `ausflugZulaessig` | „Darf er vorübergehend tätig sein?“ Ohne die Meldung im Vorhinein (§ 23 Abs 5 Satz 1, Ausnahme Abs 7) ergibt `⟨true,true,0,.ja⟩` `ja`. Die Meldung ist weder Eingabe noch Annahme. | Eingabe Meldung (bzw. Vorlage nach Abs 7) oder umbenennen („Voraussetzungen des Abs 4“) und unter „Nicht modelliert“ nennen. |
| 2.6 | `KtnBSFG/Wanderfuehrer.lean`, `gefaelle_neu_weiter_als_alt` | Name und Docstring behaupten „Alles, was die alte Fassung zuließ, lässt die neue auch zu“. Der Satz rechnet nur die neue Fassung an einem Tag, für `grad ≤ 14`; `p` wird nicht gelesen. 25 % sind 14,04°, „höchstens 14 Grad“ deckt das nicht ganz. | Satz mit der alten Funktion als Voraussetzung (`abweichenNichtAusgeschlossen altTag s g p = some true` und `g ≤ 30`) ⟹ neu `some true`; die Umrechnung als Annahme nennen. |
| 2.7 | `VbgBergfG/Schulen.lean`, `Inhaber.berechtigt`, `bewilligungNichtAusgeschlossen` | § 27 Abs 2: „abhängig vom Berechtigungsumfang“. Ein Wanderführer mit fünf Jahren, der eine Schule für Bergsteigen beantragt, ergibt mit `berechtigt := true` (Docstring: irgendeiner der vier Berufe) `some true`. | `berechtigt` als „Beruf passend zum beantragten Umfang“ beschreiben oder Art der Schule und Beruf als Eingaben (mit 1.1 zusammen). |
| 2.8 | `VbgBergfG/Schulen.lean`, Befund ‚Fristende beim Tod‘, `stellvertreterRechtzeitig` | Befund: „Ob ein Ende an einem freien Tag rückt, ist offen“. Die Funktion offen lässt nur, **welche** Verschiebungsregel gilt; am Sonntag 10. 5. 2026 verschiebt sie sicher (`11. 5.` ergibt `ja`). | `rechtzeitigMitOderOhneVerschiebung` verwenden, oder Befund und Docstring auf „§ 33 Abs 2 AVG oder Art 5 EuFrÜb“ einschränken und die Verschiebung als Lesart nennen. |

## Klasse 3: Fehlende Prüfung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `VbgBergfG/Schulen.lean`, `fortfuehrung` | § 28 Abs 1 verlangt, für die Verhinderung schon vorher einen Stellvertreter zu bestellen. Ist er vor dem Tod bestellt, ist das Ergebnis `none` (`fortfuehrung ⟨2026,3,10⟩ ⟨2025,1,10⟩ ⟨2026,6,1⟩`). Der häufigste Fall ist unbeantwortet und nicht erklärt. | `some .offen` (ob eine frühere Bestellung genügt) und im Docstring nennen. |
| 3.2 | `KtnBSFG/Wanderfuehrer.lean`, `Mitglied.praxisJahre` | § 23 Abs 1 verlangt die Praxis „dieser Tätigkeiten“, also beider; es gibt nur eine Zahl. | Zwei Felder (Bergführer, Schluchtenführer) oder „die kürzere der beiden“ im Feld nennen. |
| 3.3 | `## Nicht modelliert` in `KtnBSFG/Wanderfuehrer.lean` und `VbgBergfG/Wanderfuehrer.lean` | K-BSFG § 23 Abs 5 (Ausschluss von Dienstgebern, Angehörigen, Befangenen) fehlt im Modell und in der Liste; `frage_ktn_kommission` sagt ohne Einschränkung „Ja“. Vbg § 23 Abs 7 (Meldung in anderem Land; `meldungErneuernNoetig` gilt dann nicht) fehlt ebenfalls. | Beide in die Liste, bei der Frage „nach Abs 1“ ergänzen. |
| 3.4 | `VbgBergfG/Wanderfuehrer.lean`, `schneeZulaessig` | Die Lesart „§ 47 Abs 4 und § 22 Abs 3 zugleich“ ist fest verdrahtet; kein Satz zeigt den Unterschied (AGENTS.md, offene Lesarten). Beispiel: alte Berechtigung, Weg nicht verlassen, kein Winterwanderweg, Lage nicht geprüft: Modell `false`, nach § 28 Abs 3 alt allein kein Verbot. | Satz oder Beispiel dazu, die Gegenlesart im Docstring nennen. |
| 3.5 | Prüfblatt, K-BSFG § 38 | § 38 Abs 2 verweist auf die „Unterweisung gemäß § 20 Abs. 1a“. § 20 hat keinen Abs 1a; gemeint ist offenbar § 34 Abs 1a. Ein Verweis ins Leere im geltenden Text (AGENTS.md 4, Punkt 8a). | Fassungsgeschichte prüfen, dann `site/fehler/…` und Issue (Issue nur durch den Eigentümer). § 2 und § 39: kein Einfluss bestätigt; Vbg § 44 Abs 2 steht in `VbgBergfG.Befugnis`. |
| 3.6 | `KtnBSFG/Schulen.lean`, `errichtungNichtAusgeschlossen`; `KtnBSFG/Wanderfuehrer.lean`, `wasserfahrzeugBerechtigt` | Identität bzw. Konstante (AGENTS.md: kein Modell). | Im Docstring als ausgewiesen kennzeichnen oder streichen. |

## Klasse 4: Text

| Nr. | Stelle | Fund |
|---|---|---|
| 4.1 | Kopf `VbgBergfG/Wanderfuehrer.lean`, ‚Geltungsbeginn‘ | `meldungNoetig` und `beginnGemeldet` gibt es nicht. |
| 4.2 | Docstring `schlucht_praxis_grenzen` | ‚Sechs Monate vor‘ passt nicht: geprüft werden der 31. 12. 2001 und das Fünfjahresfenster. |
| 4.3 | Docstring `schluchtKraftPraxis` | ‚auch ein Fristende am Feiertag rückt nicht … war ein Montag‘: Am Montag stellt sich die Frage nicht; streichen. |
| 4.4 | `VbgBergfG/Befugnis.lean`, ‚Nicht modelliert‘ | ‚§ 48 Abs 2 und 3‘: Abs 3 steht jetzt in `VbgBergfG.Schulen.altbewilligungGilt`. |
| 4.5 | Docstring `wanderKraftPraxis` | ‚der Kundmachungstag ist hier Eingabe‘: Eingabe ist der Tag des Inkrafttretens. |
| 4.6 | Kopf `KtnBSFG/Wanderfuehrer.lean` | § 27 Abs 2, 3 und 5 sind in der Fassung ab 9. 8. 2022 wortgleich; `abs3`, `istBergwanderung`, `querungAusnahme` geben dafür trotzdem `none`. Kein Fehler, aber ein Satz dazu hilft. |

## Fragen ohne Fund

Schneeregel 2026 und 2025 (Grenzen 30/31 Grad, 25/26 %, 22./23. 12. 2025), Seil selbst anbringen, Kommission aus drei (bis auf 3.3),
‚Bergwanderschule‘ nur als Zusatz und ‚Schluchtentourenschule‘ allein, Vorarlberg § 22 Abs 3 und § 47 Abs 4, § 26 Abs 2, Ruhen der
Konzession, vier statt fünf Jahre für die Wanderschule. Grenztage § 30 Abs 2 (vier Wochen), § 33 Abs 3, § 29 Abs 4 und § 23 Abs 5
stimmen.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1.1 | `VbgBergfG.Schulen.bewilligungNichtAusgeschlossen` nimmt die Art der Schule und rechnet § 48 Abs 4 über `Befugnis.erleichterungKletterschule`; Beispiele vor und nach Ablauf. |
| 1.2 | `KtnBSFG.Schulen.lehrkraft` sagt für Berg- und Schiführer in Schlucht- und Wanderkursen `nein` (§§ 20 Abs 1, 27 Abs 1, § 37 Abs 1), mit genannter Annahme; Frage angepasst. |
| 1.3 | `KtnBSFG.Wanderfuehrer.abs3` sagt beim Gletscher `nein` (§ 1 Abs 1 und 3); Satz `gletscher_nein`; die offene Lesart betrifft nur noch die übrigen Merkmale; Frage geteilt. |
| 2.1 | Volltextsuche bei VwGH und LVwG nachgeholt; Abschnitte „Rechtsprechung“ aller vier Module und das Prüfblatt berichtigt. |
| 2.2, 3.1 | `fortfuehrung` hat die Eingabe zum Stellvertreter (§ 27 Abs 2); Bestellung vor dem Tod ergibt `offen`. |
| 2.3, 3.2 | `mitgliedGeeignet` sieht nur von einem Erfordernis ab, `kommissionVollstaendig` nur bei einem Mitglied; Praxisfeld erklärt. |
| 2.4 | `vertretung` hat die Eingabe `eignungVerloren` (§ 40 Abs 2), Ergebnis dann `offen` bei geeignetem Vertreter. |
| 2.5 | `ausflugZulaessig` verlangt die Meldung (§ 23 Abs 5, 7). |
| 2.6 | `gefaelle_neu_weiter_als_alt` geht von der alten Fassung aus; die Gradgrenze ist Voraussetzung des Satzes. |
| 2.7 | `umfasst`: die Art der Schule muss vom Beruf gedeckt sein (Lesart im Doc-Kommentar). |
| 2.8 | Befund zum Fristende als Annahme formuliert. |
| 3.3 | „Nicht modelliert“ um § 23 Abs 5 (Kärnten) ergänzt; § 23 Abs 7 Vorarlberg steckt im Feld `gemeldet`. |
| 3.4 | `lesartNurAlteRegel` und `lesarten_unterschied` zeigen die Gegenlesart. |
| 3.5 | Als Wortlautfrage im Kopf von `KtnBSFG.Schulen`; keine Fehlerseite (bräuchte ein Issue). |
| 3.6 | Identität und Konstante gestrichen. |
| 4 | Kopf- und Doc-Kommentare berichtigt; §§ 27 Abs 2, 3, 5 antworten ab 9. August 2022 (gleicher Wortlaut). |
