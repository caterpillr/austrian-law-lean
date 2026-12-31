# Review: Volksrechte in Burgenland, Steiermark, Vorarlberg (28. 12. 2026)

Geprüft gegen die lokalen RIS-Gesamtfassungen (in Kraft am 29. 12. 2026), ohne Netzabfragen und ohne Lean-Bau. Keine Rechtsauskunft.

**Kurzfassung:** Die nachgerechneten Kalenderangaben (Wochentage, 28, 112, 119 Tage, 42 Tage, Samstage im Jahr 2027) stimmen. Die Fehler liegen im Lesen des Wortlauts: Vorarlberg 10 % und Stimmkarte, Burgenland § 1 Abs 2, Steiermark § 20.
Befunde: Klasse 1: 9, Klasse 2: 11, Klasse 3: 6, Klasse 4: 6.
Klassen: 1 falsches Ergebnis oder falsche Lesart; 2 fehlende Bedingung oder Grenze; 3 Text sagt mehr als der Satz; 4 Prosa.
Pfade unter `AustrianLawLean/`, Zahlen nach dem Doppelpunkt sind Zeilen.

| Nr | Kl. | Stelle und Deklaration | Gesetzestext | Befund |
|---|---|---|---|---|
| 1 | 1 | VbgVolksabstG/Abstimmung.lean:124, 127; Fragen/Volksrechte.lean:78: volksbegehrenErreicht, halbeErreicht, frage_vbg_kaution | „Bei Volksbegehren in Angelegenheiten der Gesetzgebung ist in der Entscheidung auch festzustellen, ob das Volksbegehren von wenigstens 10 % der Stimmberechtigten gestellt wurde.“ | 10 % ist eine zusätzliche Feststellung, nicht die Zahl, ab der ein Volksbegehren vorliegt (diese steht in der Landesverfassung, § 15 Abs 1 erster Satz). „Hälfte der erforderlichen Eintragungen“ = 5 % und „kommt nicht zustande (10 %)“ sind falsch. Zahl als Eingabe führen oder aus der Landesverfassung belegen. |
| 2 | 1 | VbgVolksabstG/Abstimmung.lean:172, 296; Fragen/Volksrechte.lean:65: stimmkarteSchriftlich, stimmkarte_schriftlich_grenze, frage_vbg_stimmkarte | „Ebenfalls bis zum letztgenannten Zeitpunkt kann ein schriftlicher Antrag gestellt werden, wenn eine persönliche Übergabe der Stimmkarte an eine vom Antragsteller bevollmächtigte Person möglich ist.“ | Satz fehlt: Schriftlich geht unter dieser Bedingung bis Freitag 12.00 Uhr. `false` am Donnerstag und die Antwort „Nein“ (samt „endet nur die mündliche“) sind falsch. |
| 3 | 1 | BgldVolksabstG/Abstimmung.lean:107; Fragen/Volksrechte.lean:24: antragStattzugeben, frage_bgld_antrag | „Eine Volksabstimmung findet nicht statt, wenn der Gesetzesbeschluß 1. zur Abwehr von Schäden in Katastrophenfällen und bei Seuchen“ | § 1 Abs 2 (Notlagen, fristgebundene Ausführung, überwiegend Abgabenrecht) fehlt ganz, auch unter „Nicht modelliert“. Bei einem Abgabengesetz heißt es trotzdem `ja` und „muss anordnen“. |
| 4 | 1 | StmkVolksrechteG/Volksrechte.lean:126, 214: eintragungsbeginnZulaessig, eintragung_ende_grenze | „und muß spätestens vier Monate nach diesem Zeitpunkt enden“ | „diesem Zeitpunkt“ ist nach dem Satzbau am ehesten die Kundmachung (einzige genannte Bezugsgröße), nicht der früheste Beginn (K+28). Dann endet die Grenze am 4. Mai 2027 und der als `ja` bewiesene 22. Mai ist zu spät. Lesart nicht benannt; zumindest `offen`. |
| 5 | 1 | VbgVolksabstG/Abstimmung.lean:57 (Lesarten), 138, 150: entscheidungInnerhalb, antragsfristRechtzeitig | „Wenn andere als Rechtsmittelfristen an Sonntagen oder anderen bei der zuständigen Behörde dienstfreien Tagen ablaufen, sind auch an solchen Tagen Amtsstunden festzusetzen.“ | § 7 (mit § 6 Abs 2, nur Rechtsmittelfristen) spricht dafür, dass diese Fristen auch am freien Tag enden; § 6 Abs 1 verweist zudem auf das AVG samt Fristenregeln. Das Modell liest beide Stellen nicht und begründet `offen` damit, der Verweis nenne die Verschiebung nicht. Lesart mit §§ 6 und 7 neu fassen. |
| 6 | 1 | BgldVolksabstG/Abstimmung.lean:130: aufschubAngezeigtRechtzeitig | „innerhalb einer Woche nach Fassung des Gesetzesbeschlusses im Landtag der Landesregierung angezeigt“ | Hartes `nein` nach dem 7. Tag, auch wenn dieser ein Sonntag ist. Der Kopf sagt, Fristenden würden nur mit offener Verschiebung geprüft. Dazu § 24 (Verweis auf die Fristen der LTWO 1995, nicht gelesen). |
| 7 | 1 | BgldVolksabstG/Abstimmung.lean:158: mehrheitDerAbgegebenen | „wenn die Mehrheit der abgegebenen Stimmen ergeben hat“ | Modell vergleicht nur `ja`/`nein`; „abgegebene“ (nicht „gültige“) kann ungültige Stimmen mitzählen. Unbenannte Lesart; 100 Berechtigte, 4 ja, 3 nein, 2 ungültig hängt daran. |
| 8 | 1 | StmkVolksrechteG/Volksrechte.lean:137: antragNachJahresfristRechtzeitig | „innerhalb von drei Wochen nach Ablauf der Jahresfrist oder nach der Beschlußfassung verlangt“ | Docstring nimmt „den späteren Tag“; der Text nennt zwei Anlässe ohne Vorrang (ein abweichender Beschluss vor Jahresende kann die Frist früher auslösen). Als offene Lesart führen und im Kopf nennen. |
| 9 | 1 | StmkVolksrechteG/Volksrechte.lean:145; VbgVolksabstG/Abstimmung.lean:160: abstimmungstagStmk, abstimmungstagVbg | „innerhalb von drei Monaten nach Kundmachung der Verordnung“ | Keine Untergrenze: ein Sonntag vor der Kundmachung bzw. vor der Kenntnis (Kundmachung 4. 1. 2027, Tag 3. 1.) ergibt `ja`. |
| 10 | 2 | VbgVolksabstG/Abstimmung.lean:160: abstimmungstagVbg, frage_vbg_16_wochen | „den Abstimmungstag auf einen Sonntag innerhalb von zwölf Wochen nach Beendigung der außerordentlichen Verhältnisse festzusetzen“ | Ausnahme des § 39 Abs 4 weder Eingabe noch als nicht modelliert genannt; `nein` kann dann falsch sein. |
| 11 | 2 | VbgVolksabstG/Abstimmung.lean:155, 150: antragZulaessig, antragsfristRechtzeitig | „Wenn der Landtag einen Gesetzesbeschluss nicht dringlicher Natur fasst“ | „zulässig“ ohne Dringlichkeit, Frist und die Zulässigkeit nach der Landesverfassung (§ 37 Abs 1). Kein Satz zur Acht-Wochen-Grenze. |
| 12 | 2 | VbgVolksabstG/Abstimmung.lean:143, 326: eintragungsfristZulaessig | „spätestens vier Monate nach der Zustellung des Bescheides endet“ | Die obere Grenze hat keinen Satz (nur „zu früh“ ist geprüft); ebenso keiner zur Drei-Wochen-Frist des § 37. |
| 13 | 2 | VbgVolksabstG/Abstimmung.lean:183, 188: sechzehnJahreAm, ehemaligeStimmberechtigt | „Neben Landesbürgern sind auch jene Staatsbürger stimmberechtigt“ | Staatsbürgerschaft, Alter und fehlender Wahlausschluss fehlen; `ja` heißt trotzdem „Stimmberechtigt“. Teilbedingung benennen. |
| 14 | 2 | VbgVolksabstG/Abstimmung.lean:172, 177: stimmkarteSchriftlich, stimmkarteMuendlich | „ab dem Tag der Anordnung der Volksabstimmung“ | Untergrenze fehlt (auch „persönlich“, „unter Angabe des Grundes“, Anspruch nach Abs 1). |
| 15 | 2 | StmkVolksrechteG/Volksrechte.lean:109: volksbegehrenVorliegt | „Volksbegehren über konkrete Personalfragen, Wahlen und Entscheidungen, die bestimmte Personen betreffen, sind ausgeschlossen.“ | § 14 Abs 1 und 2 (Ausschlüsse, Gesetzesentwurf mit Begründung) fehlen und stehen nicht unter „Nicht modelliert“. |
| 16 | 2 | StmkVolksrechteG/Volksrechte.lean:84: (Nicht modelliert) | „Der Antrag muß von mindestens 1700 der für die Wahl zum Landtag Stimmberechtigten unterzeichnet sein.“ | Schwelle des Einleitungsantrags (§ 16 Abs 1) und Nachreichfrist von sechs Wochen (§ 18 Abs 3) fehlen; der Kopf führt § 16 nur als „Form“. |
| 17 | 2 | StmkVolksrechteG/Volksrechte.lean:120, 115, 151, 193: verlangenRechtzeitig, entscheidungRechtzeitig, auflageRechtzeitig, gemeindenAntragGenugAb | „binnen sechs Wochen nach Fassung des Gesetzesbeschlusses verlangt wird“ | Kein Grenzsatz für 42 Tage, 28 Tage, 21 Tage und 49/50 Gemeinden. |
| 18 | 2 | StmkVolksrechteG/Volksrechte.lean:112, 120: antragAufAbstimmungGenug, verlangenRechtzeitig | „ausgenommen solche gemäß Art. 72 Abs. 2 und 3 L-VG“ | Ausnahme des § 52 Abs 2 nicht als Eingabe oder Annahme genannt. |
| 19 | 2 | StmkVolksrechteG/Volksrechte.lean:165: gueltig | „Der Stimmzettel ist gültig, wenn ein amtlicher Stimmzettel verwendet wurde“ | Nichtamtlicher Zettel nicht darstellbar. Ebenso Burgenland `gueltig` (§ 16 Abs 1 Z 1: „ein anderer als der amtliche Stimmzettel“). |
| 20 | 2 | BgldVolksabstG/Abstimmung.lean:126, 134, 176: beharrungFristEingehalten, kundmachungFruehestens, anfechtungZulaessig | „sind eigenhändig unterzeichnete Unterstützungserklärungen anzuschließen“ | Anfechtung `ja` ohne Erklärungen und Bevollmächtigten; Quorum der halben Mitglieder (§ 8) und 1.500 bzw. ein Drittel (§ 9) fehlen; für §§ 8 und 9 gibt es keinen Grenzsatz. |
| 21 | 3 | BgldVolksabstG/Abstimmung.lean:78, 244: anfechtung_grenze_verschiebung | „Innerhalb einer Woche vom Tag der Kundmachung“ | Kopf sagt, der Satz zeige die offene Verschiebung; geprüft sind nur Montag 11. und Dienstag 12. Jänner 2027, kein freier Tag. |
| 22 | 3 | BgldVolksabstG/Abstimmung.lean:76, 224: gleichstand_nein | „Hat die Mehrheit der Stimmberechtigten“ | „Gleichstand verneint nach beiden Lesarten“ ist nur für 4:4 bei 100 bewiesen. |
| 23 | 3 | BgldVolksabstG/Abstimmung.lean:249: kundmachung_vierzehn_tage | „Am vierzehnten Tag vor dem Tag der Volksabstimmung“ | „erfordert“ 27. 12.: bewiesen ist nur, dass dieser Tag passt, kein Gegenbeispiel. |
| 24 | 3 | VbgVolksabstG/Abstimmung.lean:89, 286: abstimmungstag_16_wochen | „darf kein längerer Zeitraum als 16 Wochen liegen“ | Befund „der 113. nicht“; geprüft sind Tag 112 und 119. |
| 25 | 3 | StmkVolksrechteG/Volksrechte.lean:76: (Befunde) | „Von mindestens 50 Gemeinden des Landes“ | „Grenzen je Satz beidseitig gesichert“: für die 50 Gemeinden gibt es keinen Satz. |
| 26 | 3 | BgldVolksabstG/Abstimmung.lean:105; StmkVolksrechteG/Volksrechte.lean:57; VbgVolksabstG/Abstimmung.lean:160: formRichtig, ruhetagFeiertag, feiertag, wahltag | „Dem Antrag ist stattzugeben, wenn die nach §§ 4 und 5 geforderten Voraussetzungen erfüllt sind.“ | Docstrings und Kopf nennen „Voreinstellung offen“; keine Signatur hat eine Voreinstellung. |
| 27 | 4 | StmkVolksrechteG/Volksrechte.lean:50 ff.: (Lesarten § 20) | „eine Frist von acht Tagen festzusetzen, die mit einem Samstag beginnen muß“ | „7. Tag danach (Freitag)“: Samstag + 7 ist wieder Samstag (Code und Satz richtig). |
| 28 | 4 | StmkVolksrechteG/Volksrechte.lean:103, 134; StmkVolksrechteG/Volksrechte.lean:79 ff.: antragSchwelle, (Nicht modelliert) | „Ist ein Volksbegehren von mindestens 50.000“ | „§ 40 Abs 1“ gibt es nicht; 85.000 steht in § 15 Abs 3, nicht Abs 1; „§§ 40 bis 45“, § 61 f. und §§ 65 bis 77 als nicht modelliert, obwohl § 40 und § 67 Abs 2 (`auflageRechtzeitig`, ohne „zehn Tage“) umgesetzt sind. |
| 29 | 4 | StmkVolksrechteG/Volksrechte.lean:145; VbgVolksabstG/Abstimmung.lean:160: abstimmungstagStmk, abstimmungstagVbg | „oder die Wahl des Bundespräsidenten stattfindet“ | Docstrings sagen nur „Wahltag“: Bundespräsidentenwahl (Stmk) und Europawahl (Vbg § 39 Abs 5) gehören zur Eingabe. |
| 30 | 4 | VbgVolksabstG/Abstimmung.lean:100: (Kopf) | „Berechtigt zur Antragstellung auf Durchführung eines Volksbegehrens“ | „§ 1 bis § 8 nicht modelliert“, obwohl § 2 und § 6 verwendet sind; `kundmachung_eindeutig`: „60 von 100“ bei 60 ja, 10 nein; Befund „20 mal die Eintragungen … 19 nicht“ unverständlich. |
| 31 | 4 | BgldVolksabstG/Abstimmung.lean:43; VbgVolksabstG/Abstimmung.lean:49; StmkVolksrechteG/Volksrechte.lean:39: (Geltungsbeginn, Fassung) | „Dieses Gesetz tritt am 4. Oktober 1982 in Kraft.“ | „Vor diesen Daten sagen die Funktionen nichts“ stimmt nicht: Grundfunktionen und u. a. §§ 8, 12, 20, 63, 41, § 2 haben keine `…Ab`-Schranke. Die „seit“-Daten je § ließen sich aus den lokalen Texten nicht prüfen. |
| 32 | 4 | Fragen/Volksrechte.lean:1, 11; BgldVolksabstG/Abstimmung.lean:79: (Kopf) | „so darf dieser Gesetzesbeschluß frühestens acht Wochen“ | Titel nennt „Volksbefragung“ ohne Frage dazu; „in allen drei Ländern erst nach der Abstimmung kundgemacht“ gilt nur, wenn eine stattfindet; „Sonntag als Fristende ist offen, wenn die Verschiebung gilt“ widerspricht sich. |

## Erledigung

Vorarlberg ist aus diesem Paket herausgenommen (zu viele Befunde der Klassen 1 und 2 für einen Durchgang; Entwurf außerhalb des Repositorys). Die Befunde zu Vorarlberg (Nr. 1, 2, 5, 9 bis 14, 24, 30) bleiben für das spätere Paket offen.

| Nr | Erledigung |
|---|---|
| 1, 2, 5 | Vorarlberg aus dem Paket genommen (offen). |
| 3 | Burgenland: § 1 Abs 2 als Annahme und unter „Nicht modelliert“ genannt. |
| 4 | Steiermark: „diesem Zeitpunkt“ als Lesart; Kundmachung und frühester Beginn werden beide gerechnet, abweichend `offen`. Beispiele angepasst. |
| 6 | Burgenland: Aufschub-Anzeige mit `rechtzeitigMitOderOhneVerschiebung`, nicht mehr hart. |
| 7 | Burgenland: Lesart „abgegebene“ im Kopf genannt; die Frage ungültiger Stimmen bleibt offen. |
| 8 | Steiermark: Ereignis als Eingabe, Vorrang offen; Docstring korrigiert. |
| 9 | Steiermark: untere Grenze (Kundmachung) in `abstimmungstagStmk`. |
| 15, 16, 18, 19 | Steiermark: §§ 14, 15 Abs 3, 16 Abs 1, 18 Abs 3, Art 72 L-VG und nichtamtliche Zettel unter „Nicht modelliert“. |
| 17 | Steiermark: Grenzsätze für 42 Tage, 28 Tage und 50 Gemeinden (`verlangen_grenze`, `entscheidung_grenze`, `gemeinden_grenze`); 21 Tage (Auflage) offen. |
| 20 | Burgenland: Quoren §§ 5, 8, 9 unter „Nicht modelliert“; Grenzsätze offen. |
| 21, 22, 23 | Burgenland: Befunde und Docstrings auf das Geprüfte beschränkt. |
| 25 | Steiermark: Befund nennt nur, was beweisbar ist. |
| 26 | Voreinstellungen in Kommentaren gestrichen; die Parameter sind ohne Voreinstellung. |
| 27 | Steiermark: der achte Tag ist ein Samstag (Beginn + 7); Text korrigiert. |
| 28 | Steiermark: § 15 Abs 3, §§ 41, 43 bis 45; § 40 als modelliert; § 67 Abs 2 genannt. |
| 29 | Steiermark: Bundespräsidentenwahl als Eingabe genannt. |
| 31 | Steiermark: Geltungsbeginn präzisiert (nur `…Ab`-Funktionen geben `none`). Burgenland: der Satz „Vor diesen Daten sagen die Funktionen nichts“ steht noch; offen. |
| 10 bis 14, 24, 30 | Vorarlberg, siehe oben. |
| 32 | Burgenland: Vorarlberg-Satz entfernt; Titel der Fragen ohne Volksbefragung offen. |
