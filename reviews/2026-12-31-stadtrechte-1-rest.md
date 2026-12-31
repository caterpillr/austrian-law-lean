# Review: Innsbrucker Stadtrecht 1975 (§§ 10, 11, 20, 20a, 22) und Organisationsstatut Heilpädagogische Kindergärten und Horte (Steiermark)

Geprüft: `AustrianLawLean/InnsbruckStR/Gemeinderat.lean`, `AustrianLawLean/InnsbruckStR/Sitzung.lean`,
`AustrianLawLean/StmkHeilpaed/Organisation.lean`, `AustrianLawLean/Fragen/StadtrechteRest.lean`, Stand 31. Dezember 2026.
Zuerst wurden Text und Signaturen gelesen, danach die Rümpfe. Randfälle wurden mit `#eval` nachgerechnet. Das RIS wurde nicht abgefragt,
das Gate nicht ausgeführt. Keine Rechtsauskunft.

## Geprüfte Punkte

| Nr | Punkt | Ergebnis |
|----|-------|----------|
| P1 | § 22 Abs 2, „angenommen = mehr Ja als Nein“ | Fund 9 |
| P2 | Bürgermeister zählt zu den 40 (§ 10 Abs 1; vgl. § 16 Abs 3) | ok |
| P3a | § 10 Abs 2 lit a, 27 Anwesende (26 genügen nicht) | ok |
| P3b | § 10 Abs 2 lit a, „zwei Drittel der Stimmenden“ | Fund 1 |
| P4 | § 20 Abs 1, 14 Verlangende, 7 Tage, Sitzungstag innerhalb 14 Tagen | ok (Funde 8, 17) |
| P5 | § 20a Abs 1, „spätestens zwei Wochen vor“ als Rückwärtsfrist | ok |
| P6 | Begründung für das Weglassen von § 20 Abs 2 | Fund 11 |
| P7 | § 11, Anspruch als Eingabe; Grenzen 4 bis 6, 5 oder 6, 6 | ok (Funde 12, 22) |
| P8 | § 6, alle neun Stundenzahlen und Zeiträume; Monat gegen Woche offen | ok |
| P9 | § 6, Höchstmenge | Funde 6, 15 |
| P10 | § 8 Satz 2, zwei Stunden als Mindestmaß (als Lesart ausgewiesen) | ok (Funde 14, 20) |
| P11 | § 2 Abs 2, „ja“ heißt nur: kein Hindernis (§ 2 Abs 3) | ok (Fund 4) |
| P12 | § 4 Abs 2, die beiden Fälle und ihre Bedingungen | ok (Fund 5: Verbindung zu Abs 1) |
| P13 | `none` vor dem Geltungsbeginn | Fund 16; `beginn` 1. 8. 2002 ok; 4. 5. 2024 und 16. 5. 2012 aus den vorgelegten Texten nicht prüfbar |
| P14 | Listen „Nicht modelliert“ | Funde 10 bis 13 |
| P15 | Wiener Neustadt und Waidhofen | ok: Die vorgelegten §§ 1 bis 5 enthalten keine Frist und kein Anwesenheits- oder Mehrheitsquorum, nur Organgrößen und Mindestzahl des Kontrollausschusses |
| P16 | Fragen: Antwort und Nennung des Landes | Land jeweils genannt; Funde 6, 9, 18, 22 |
| P17 | Rechtssatz-Zitat zu § 4 (ECLI:AT:LVWGST:2025:LVwG.70.36.4802.2024) | ok, wörtlich |

## Funde

### Klasse 1: falsche Antwort in einem wirklichen Fall

**1. `InnsbruckStR/Gemeinderat.lean`, `selbstaufloesungW`.** § 10 Abs 2 lit a: „mit einer Mehrheit von zwei Dritteln der anwesenden
Mitglieder“. Das Modell rechnet `ja` gegen `ja + nein`. `selbstaufloesungW 40 1 0 = ja`: eine Ja-Stimme bei 40 Anwesenden löst den
Gemeinderat auf, obwohl niemand eine Enthaltung angezeigt haben muss. Die Funktion liest `anwesend` nur für das Quorum. Der Text stellt auf die
Anwesenden ab. Nur angezeigte Enthaltungen gelten nach § 22 Abs 2 bei der Abstimmung als nicht anwesend (und ob diese Regel auf § 10
durchschlägt, ist selbst eine Lesart). Abhilfe: die Zahl der angezeigten Enthaltungen als Eingabe, Nenner `anwesend - enthalten`.

**2. `InnsbruckStR/Sitzung.lean`, `zusatzZurAbstimmungW` (und `frage_innsbruck_aufloesung_tagesordnung`, zweiter Antwortsatz).**
§ 20a Abs 5 Satz 1 verlangt, dass „es der Gemeinderat“ mit zwei Dritteln „der anwesenden Mitglieder beschließt“; ein Beschluss setzt nach
§ 22 Abs 1 voraus, dass „mehr als die Hälfte seiner Mitglieder anwesend ist“. Die Funktion hat keine Eingabe für die Anwesenden:
`zusatzZurAbstimmungW false 5 0 = ja` (bei fünf Anwesenden nicht beschlussfähig), `… false 100 0 = ja` (unmöglich bei 40 Mitgliedern).
Auch hier ist der Nenner `ja + nein` statt der Anwesenden (wie Fund 1).

**3. `InnsbruckStR/Gemeinderat.lean`, `beschlussW`.** § 22 Abs 1 Satz 3: „Ist der Gemeinderat auch bei der neuerlichen Behandlung des
betreffenden Verhandlungsgegenstandes nicht beschlussfähig, so gilt der Verhandlungsgegenstand als erledigt.“ Das Modell gibt immer
`vertagt`, auch bei der zweiten Behandlung. „Nicht modelliert“ nennt das zwar, die Funktion antwortet aber bestimmt und falsch; der Befund
„wird der Punkt vertagt“ gilt nur beim ersten Mal. Abhilfe: Eingabe `neuerlicheBehandlung` und Ausgang `erledigt`.

**4. `StmkHeilpaed/Organisation.lean`, `keinAufnahmehindernisW`.** § 2 Abs 4: „Für die Aufnahme von Kindern ohne besondere
Erziehungsansprüche in Integrationsgruppen gelten weiterhin die Bestimmungen des Steiermärkischen Kinderbetreuungsgesetzes“. Die Funktion
kennt weder Gruppenart noch diesen Fall: `keinAufnahmehindernisW .ja true false false = ja`, mit `zumutbar = .nein` ergäbe sie `nein`.
Für diese Kinder müsste sie `offen` oder „nicht geregelt“ liefern. „Nicht modelliert“ (p2/abs4) führt Abs 4 als weggelassen, die Funktion
beantwortet ihn trotzdem.

**5. `StmkHeilpaed/Organisation.lean`, `besetztKooperativIntegrationW` und `besetztZusatzW`.** Sie verlangen `sonderVollzeit`. § 4 Abs 2
erlaubt aber mit Bewilligung die Verwendung anderer Pädagoginnen („kann der Erhalter … verwenden“), befristet oder unbefristet. Eine nach
Abs 2 rechtmäßig besetzte Gruppe ergibt `nein` (`⟨false, true, true, true⟩`). `befristetW` und `unbefristetW` sind nicht angeschlossen,
und kein Docstring weist darauf hin. Dies betrifft lit a und lit b.

**6. `Fragen/StadtrechteRest.lean`, `frage_stmk_aerztlich_monat`.** Die Frage lautet „Reichen … sieben Stunden …?“, die Antwort „Nein … sechs
reichen, sieben nicht“. § 6 Abs 1 lit a: „insgesamt 6 Stunden im Monat zur Verfügung“. Sieben Stunden sind mehr als sechs; nach keiner
Lesart „reichen“ sie nicht, wenn sechs reichen. Das Modell prüft, ob die Stunden das Kontingent überschreiten. Die Frage muss so lauten
(„Sind sieben Stunden vom Kontingent gedeckt?“), mit dem Zusatz der Lesart und dem Heilpädagogischen Kindergarten.

### Klasse 2: falsche oder fehlende Ausnahme oder Grenze

**7. `InnsbruckStR/Gemeinderat.lean`, `selbstaufloesungW`.** § 20a Abs 5 Satz 2: Die Abstimmung über die Auflösung ist „nur dann zulässig,
wenn er auf der in der Einladung bekannt gegebenen Tagesordnung steht“. `selbstaufloesungW 27 18 9 = ja` ohne diese Voraussetzung; weder
Parameter noch Hinweis auf `aufloesungZurAbstimmungW`.

**8. `InnsbruckStR/Sitzung.lean`, `verlangteEinberufung`.** (a) Der Sitzungstag wird nicht gegen die Einberufung geprüft: Einlangen 8. 1.,
Einberufung 15. 1., Sitzung 9. 1. ergibt `some ja`, eine unmögliche Eingabe. (b) § 20 Abs 2: Einladung „mindestens fünf Werktage vor dem
Sitzungstermin“ bleibt unberücksichtigt. (c) § 20 Abs 1 Satz 2: „In den Monaten August und September jedes Jahres findet keine
Gemeinderatssitzung statt, es sei denn, dass …“ – ein Sitzungstag am 11. 8. 2027 ergibt ohne Weiteres `ja`. Ob ein Verlangen die Sommerpause
durchbricht, lässt der Text offen; dann wäre `offen` oder eine Eingabe „wichtiger Grund“ (Wertung) richtig. „Nicht modelliert“ nennt Satz 1
und 2 „keine Frist eines Einzelfalls“; Satz 2 ändert aber die Antwort im Einzelfall.

**9. `InnsbruckStR/Gemeinderat.lean`, `abstimmungW` / `beschlussW`; Frage `frage_innsbruck_enthaltung_angenommen`.** § 22 Abs 2: Enthaltungswillige
„haben dies vor Beginn der Abstimmung dem Vorsitzenden anzuzeigen. Bei der Abstimmung zählen sie als nicht anwesend.“ Das Modell hat keine
Eingabe für die Anzeige und behandelt jedes anwesende Mitglied ohne Ja oder Nein als nicht anwesend. Bei 30 Anwesenden, 10 Ja, 9 Nein und
11 schweigend (nicht angezeigt) sagt das Modell `angenommen`; nach der Lesart „Mehrheit der Anwesenden“ wäre der Antrag abgelehnt (10 von 30).
Ob „Mehrheit der Stimmen“ nur abgegebene Stimmen meint, ist eine offene Lesart; die „Annahme“ im Kopf stützt sie mit dem Enthaltungssatz, der
nur angezeigte Enthaltungen betrifft. Die Frage sollte „angezeigt“ sagen. Ebenso still entschieden: Das Quorum zählt die Enthaltenden mit
(`beschlussW 30 …`); „Bei der Abstimmung zählen sie als nicht anwesend“ lässt auch die Gegenlesart zu (21 anwesend, 11 enthalten). Das ist
nicht als Lesart ausgewiesen.

**10. `InnsbruckStR/Gemeinderat.lean`, `beschlussW` und „Nicht modelliert“.** § 22 gilt, „soweit gesetzlich nichts anderes bestimmt ist“.
`beschlussW` kennt den Gegenstand nicht. Die Aussage, die anderen Zweidrittelfälle stünden in `Sitzung.lean`, trifft nicht zu: § 27 Abs 2
(Geschäftsordnung), § 35a Abs 4 (Widerruf ohne Antrag des Bürgermeisters), § 89 (Änderungsvorschlag, auch Anwesenheit zwei Drittel) und
§ 17 Abs 2 (Misstrauensvotum, Anwesenheit zwei Drittel) stehen nirgends und werden nicht genannt; dort sagt `beschlussW` bei einfacher
Mehrheit `angenommen`.

**11. `InnsbruckStR/Sitzung.lean`, „Nicht modelliert“ p20/abs2.** Der fehlende Begriff „Werktag“ trägt nur für die Zählung der fünf Tage
(und auch dort wären beide Lesarten rechenbar, sonst `offen`). Die Ausnahmen „kann die Frist auf 24 Stunden verkürzt werden; dies ist jedoch
für Sitzungen, in denen der Voranschlag oder der Rechnungsabschluss behandelt bzw. beschlossen oder Gemeindeorgane gewählt werden, nicht
zulässig“ hängen nicht an „Werktag“ und sind rechenbar.

**12. `InnsbruckStR/Gemeinderat.lean`, `Anspruch` / `weitereStadtraeteW`.** § 11 letzter Satz: „Die lit. a und b gelten sinngemäß, wenn die
Wählergruppe des in der engeren Wahl des Bürgermeisters unterlegenen Wahlwerbers erst Anspruch auf die Stelle des fünften oder des sechsten
weiteren Mitgliedes des Stadtsenates hat.“ Er fehlt in Zitaten, Docstrings und „Nicht modelliert“. Wer nur die Gruppe des Bürgermeisters
prüft, erhält mit `.keiner` vier als zulässig. Docstring des Typs und von `weitereStadtraeteW` sollten sagen, dass beide Gruppen zählen und
der höhere Anspruch gilt.

**13. `InnsbruckStR/Gemeinderat.lean`, `beschlussfaehigW`, `beschlussW`.** § 23 Abs 1 schließt befangene Mitglieder „von der Beratung und
Beschlussfassung“ aus. Ob sie bei `anwesend` zählen, sagt weder Docstring noch „Nicht modelliert“.

**14. `StmkHeilpaed/Organisation.lean`, `zusammenkunftW`.** § 8 Satz 2 verlangt, dass „das gesamte Betreuungspersonal je Gruppe“
zusammentrifft. Dafür gibt es keine Eingabe und keine ausgewiesene Annahme; zwei Stunden mit einem Teil des Personals ergeben `ja`.

**15. `StmkHeilpaed/Organisation.lean`, `innerhalbKontingentW`.** „stehen … zur Verfügung“ kann auch ein zuzusicherndes Ausmaß sein (dann
wären weniger Stunden der Mangel). Der Kopf nennt die Höchstmenge selbst eine Lesart, die Funktion entscheidet sie fest (0 Stunden: `ja`,
7: `nein`), ohne Gegenlesart oder Satz, der den Unterschied zeigt.

**16. Geltungsbeginn (alle drei Module).** „Für einen Stichtag davor antworten die Funktionen mit `none`“ stimmt nicht. Datiert sind nur
`beschlussfaehig`, `verlangteEinberufung`, `keinAufnahmehindernis`, `besetztKooperativIntegration`, `innerhalbKontingent`. Ohne Stichtag sind
`weitereStadtraeteW` (§ 11; `beginn2012` wird dort nie benutzt), `beschlussW`, `abstimmungW`, `selbstaufloesungW`, `tagesordnungAntragW`,
`zusatzZurAbstimmungW`, `aufloesungZurAbstimmungW`, `besetztZusatzW`, `befristetW`, `unbefristetW`, `zusammenkunftW`.

**17. `InnsbruckStR/Sitzung.lean`, `sitzungstagFristW`.** Fällt der 14. Tag auf ein Wochenende, ist auch der folgende Werktag `offen`
(Einlangen 9. 1. 2027, Sitzung 25. 1. 2027). Die „Annahmen“ nennen diese Verschiebung nur für die Einberufungsfrist. Der Text („auf einen Tag
innerhalb von zwei Wochen“) begrenzt die Wahl des Sitzungstages; die Anwendung einer Verschiebung darauf ist eine eigene Lesart und gehört
ausgewiesen.

### Klasse 3: Wortlaut und Prosa

**18. `Fragen/StadtrechteRest.lean`, `frage_innsbruck_verlangen_einberufung`.** „Muss … einberufen, wenn … die Einberufung am 15. Jänner
erfolgt?“ vermischt Pflicht und Rechtzeitigkeit; der Sitzungstag 22. 1. steht nur in der Antwort; „schriftlich“, „bestimmter Gegenstand“ und
Zuständigkeit sind Voraussetzungen (in „Annahmen“ ist nur die Zuständigkeit genannt). Ebenso liefert `verlangteEinberufung` bei 13
Verlangenden `nein`, was wie eine verletzte Pflicht wirkt, obwohl keine besteht.

**19. `InnsbruckStR/Sitzung.lean`, Zeile `-- Modultabelle`.** `verlangteEinberufung_ja` gibt es nicht (ebenso in `site/module.md`).

**20. `StmkHeilpaed/Organisation.lean`, `zusammenkunftW`.** § 8 Satz 5 bindet nur „für das pädagogische Fachpersonal“ an die
Vorbereitungszeit; der Parameter `inVorbereitungszeit` sollte das sagen.

**21. `StmkHeilpaed/Organisation.lean`, Befunde und Eingaben.** „braucht zusätzlich die Nichtverpflichtbarkeit“ liest sich, als käme sie zu
den Bedingungen von Satz 1 hinzu; `unbefristetW` verlangt keine Nichtverfügbarkeit. „Die Betreuungszeit … ist eine Obergrenze“ steht als
Befund ohne den Zusatz „Lesart“. Die Zumutbarkeit „sowohl für das Kind als auch für das Betreuungspersonal“ sind zwei Merkmale in einer
Wertung.

**22. `InnsbruckStR`, Prosa.** Frage `frage_innsbruck_stadtsenat_fuenfter` lässt „erst“ und „des Bürgermeisters“ weg; `Anspruch.keiner`
(„Kein Anspruch auf die fünfte oder sechste weitere Stelle“) sagt mehr als „nicht erst“. Docstring von `stadtsenat_bereich` ist unverständlich
(„nach dem Anspruch gleich ohne Anspruch“); die Zahlen 8, 9 für die anderen Ansprüche im Befund haben keinen Satz. Docstring von
`aufloesung_ohne_tagesordnung_trotz_einstimmig`: „die Zwei-Drittel-Mehrheit allein“ stimmt wegen Fund 2 nicht.

## Erledigung

Stand: nach den Korrekturen, Gate `gate.sh quick` grün. Die Nummern sind die der Befunde oben.

| Nr | Klasse | Erledigung |
| --- | --- | --- |
| 1 | 1 | Behoben: `InnsbruckStR/Gemeinderat.lean` `selbstaufloesungW` nimmt zwei Drittel aller Anwesenden als Nenner (Lesart, im Dateikopf genannt); 40 Anwesende mit einer Zustimmung ergeben `nein` (Beispiel im Modul). |
| 2 | 1 | Behoben: `InnsbruckStR/Sitzung.lean` `zusatzZurAbstimmungW` verlangt Beschlussfähigkeit; ohne Tagesordnungsstand kein `ja` mehr bei fünf Anwesenden. |
| 3 | 1 | Behoben: `beschlussW` bekommt den Parameter `zweite`; zweite Behandlung ohne Beschlussfähigkeit gibt `erledigt` (§ 22 Abs 1 Satz 3), mit Beispiel und Satz `erledigt_ohne_quorum_zweite`. |
| 4 | 1 | Behoben: `StmkHeilpaed/Organisation.lean` `keinAufnahmehindernisW` bekommt `integrationOhneAnspruch`; für Kinder ohne besonderen Anspruch in Integrationsgruppen `offen` (§ 2 Abs 4 verweist auf das Kinderbetreuungsgesetz). |
| 5 | 1 | Behoben: `besetztKooperativIntegrationW` und `besetztZusatzW` nehmen `ersatzZulaessig` auf (§ 4 Abs 2); die Ersatzverwendung genügt als Besetzung. |
| 6 | 1 | Behoben: Frage `frage_stmk_aerztlich_monat` nennt die Lesart Höchstmenge ausdrücklich; die Antwort beginnt mit „Nein, nach der hier gewählten Lesart“. |
| 7 | 2 | Behoben: `selbstaufloesungW` hat den Parameter `aufTagesordnung` (§ 20a Abs 5 Satz 2). |
| 8 | 2 | Behoben: `verlangteEinberufungW` gibt `offen` bei Sitzungstag im August oder September (§ 20 Abs 1 Satz 2) und bei Sitzungstag vor der Einberufung. Beispiel im Modul. |
| 9 | 2 | Als Lesart erfasst: Anwesende ohne Stimme gelten als Enthaltende (Dateikopf, Annahmen; Frage Enthaltung nennt es). Nicht geändert, weil der Wortlaut des § 22 Abs 2 dafür den Maßstab gibt. |
| 10 | 2 | Behoben: Nicht modelliert nennt §§ 17 Abs 2, 27 Abs 2, 35a Abs 4 und 89 ausdrücklich als nicht gelesen. |
| 11 | 2 | Behoben: Nicht modelliert nennt die Verkürzung auf 24 Stunden und ihr Verbot als nicht gerechnet (Eingaben fehlen). |
| 12 | 2 | Als Eingabe erfasst und benannt: der letzte Satz des § 11 (Unterlegener der engeren Wahl) gehört zur Eingabe `Anspruch`; Nicht modelliert nennt es. |
| 13 | 2 | Benannt: Befangenheit (§ 23) nicht gelesen und nicht gerechnet (Nicht modelliert). |
| 14 | 2 | Benannt: die Teilnehmerzahl bei § 8 ist nicht geprüft (Docstring `zusammenkunftW`). |
| 15 | 2 | Benannt: die Höchstmenge ist Lesart (Docstring `innerhalbKontingentW`, Frage). Die Null-Stunden-Antwort `ja` ist die Folge dieser Lesart und bleibt. |
| 16 | 2 | Behoben: Geltungsbeginn-Abschnitte nennen nur die Funktionen mit Stichtag (`beschlussfaehig`, `verlangteEinberufung`, `keinAufnahmehindernis`, `besetztKooperativIntegration`, `innerhalbKontingent`). |
| 17 | 2 | Benannt: Annahmen nennen das Wochenende am Ende der Zwei-Wochen-Frist für den Sitzungstag (`offen`). |
| 18 | 3 | Behoben: Frage `frage_innsbruck_verlangen_einberufung` fragt nach der Rechtzeitigkeit; die Fristen stehen in der Frage. |
| 19 | 3 | Behoben: Modultabelle nennt nur bestehende Sätze (`aufloesung_ohne_tagesordnung_trotz_einstimmig`). |
| 20 | 3 | Behoben: Docstring `zusammenkunftW` sagt, dass die Vorbereitungszeit nach dem Wortlaut nur das pädagogische Fachpersonal bindet. |
| 21 | 3 | Teilweise: die Zumutbarkeit im Docstring ist als zwei Kriterien benannt; das Wort „zusätzlich“ in der Befund-Prosa bleibt (meint die zusätzliche Ausbildung). |
| 22 | 3 | Teilweise: Docstring `stadtsenat_bereich` neu gefasst; die übrige Prosa („erst“, „des Bürgermeisters“) bleibt, sie ist nicht falsch. |

Weiter: Die Feststellung zu Wiener Neustadt und Waidhofen an der Ybbs (nur Organgrößen, keine Frist, kein Quorum) bleibt; die
Befunde-Zeile zu den Geltungsbeginn-Daten ist korrigiert (Punkt 16). Die Daten 4. Mai 2024 und 16. Mai 2012 wurden nicht aus dem Gesetzesblatt
geprüft, sondern aus der Fassungsangabe des RIS-Verzeichnisses (`INDEX.md`).
