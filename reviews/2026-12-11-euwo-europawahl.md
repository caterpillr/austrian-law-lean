# Semantisches Review vom 11. Dezember 2026: Europawahlordnung (EuWO: Wahlrecht, Wahlvorschlag, Mandate, Vorzugsstimmen)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3 (besonders 3.2: ehrliche Ergebnistypen,
Kernlogik-Regeln, Wortlauttreue bei Rechtssätzen). Gegenstand: die neuen Dateien `AustrianLawLean/EuWO/Wahlrecht.lean` (262 Zeilen),
`EuWO/Wahlvorschlag.lean` (425), `EuWO/Mandatsverteilung.lean` (501), `Fragen/Europawahl.lean` (93), `Faelle/Europawahl.lean` (128),
die Änderung an `NRWO/Mandatsverteilung.lean` und die Integration in `stand.json`, `site/module.md`, `site/befunde.md`, `site/build.py`
und `AustrianLawLean.lean`. Gelesen wurde der Arbeitsbaum; dort ist in `EuWO/Wahlrecht.lean` die Struktur `Person` in
`Europawaehler` umbenannt (nur der Name, gleiche Zeilennummern). Keine Datei außer diesem Bericht wurde geändert.

## Gesamturteil: übernehmen, nach Korrektur der beiden Funde der Klasse 2

**Wortlaut, Dokumentnummern, Zahlen und Grenzen stimmen.** Alle Normzitate (Art 23a B-VG; §§ 2, 3, 10, 29, 30, 31, 34 bis 38, 63, 73,
77, 80, 84 EuWO; §§ 2, 4, 5 EuWEG) stehen so im RIS-Text, die Auslassungen `[…]` ändern den Sinn nicht; alle 21 Dokumentnummern in
Köpfen und `stand.json` gehören zu dem Paragraphen, dem sie zugeordnet sind. Die Zitate aus VfGH WI4/2024 und WI-8/04 sind wörtlich.
Keine Ungleichung ist verdreht, keine Rundung falsch (Klasse 1: nichts). Die Sätze sind ohne `sorry`, `axiom`, `native_decide`,
`set_option` bewiesen; keine `structure` hat eine Voreinstellung; das Paket verwendet keine `Wertung`.

Die Mängel liegen bei der Rechtsprechung und an zwei Stellen, an denen das Modell eine gesetzliche Sonderregel übergeht:

1. **Klasse 2 (2):** „Zum Kostenbeitrag … wurde keine Entscheidung gefunden“ ist falsch: VfGH WI-4/96 (VfSlg 14.678/1996) entscheidet
   genau § 31 Abs 5 EuWO und steht in der eigenen Trefferliste. Und `pruefen` weist einen Wahlvorschlag ohne Parteibezeichnung oder ohne
   zustellungsbevollmächtigten Vertreter zurück, obwohl §§ 32 Abs 2 und 33 Abs 1 EuWO für beide Fälle einen Ersatz vorsehen.
2. **Klasse 3 (5):** `anfechtungsberechtigt` gibt dem Vertreter eines zu Unrecht nicht veröffentlichten Vorschlags ein bloßes `true`,
   obwohl WI4/2024 die Legitimation auf die Nichtzulassung beschränkt; `verteilung` vergibt Mandate an Parteien unter der
   Sperrklausel, wenn keine Partei sie überwindet; die Überschrift auf der Startseite („Vier Prozent reichen nicht für ein Mandat“)
   ist allgemeiner als der Satz; § 2 Abs 3 EuWEG fehlt als Weg; die Frage nach dem Kandidieren einer Unionsbürgerin übergeht § 31 Abs 3.
3. **Klasse 4 (7):** Randzahlen, die es im RIS-Text nicht gibt, eine falsche Trefferzahl, ein Off-by-one im Docstring, eine im Befund
   fehlende Annahme, eine Zuschreibung zum Postlauf, ein fehlendes Nicht-Leerheits-Beispiel, eine ungenaue Beschreibung des § 2 Abs 2.

## Werkzeuge und Quellen

* **RIS, abgefragt 11. 12. 2026** (gespeicherte Seiten der RIS-Website): EuWO gesamt, geltende Fassung und Fassung vom 1. 5. 2029
  (Gesetzesnummer 10001436); Titelliste der EuWO (Dokumentnummern je Paragraph); Einzelseiten §§ 10 (`NOR40245521`), 29
  (`NOR40254293`), 30 (`NOR40250919`), 31 (`NOR40250920`), 63 (`NOR40190983`), 73 (`NOR12015727`), 77 (`NOR40161140`); Art 23a
  B-VG (`NOR40188239`); EuWEG gesamt und Titelliste (Gesetzesnummer 10001437); VfGH-Trefferliste zu den Suchworten
  „Europawahlordnung“ und zur Norm „EuWO“; Volltexte VfGH WI4/2024, WI-8/04, WI-4/96, dazu Leitsatz von WI2/2014 und Stichwortsuche
  (§ 77, Vorzugsstimme, Sperrklausel, Wahlzahl, Postlauf, Wählbarkeit) in allen gespeicherten Volltexten (auch WI1/2018, WI2/2015,
  WI5/2016, WI6/2016, WI10/2022).
* **Lean:** Testdateien im Scratch-Verzeichnis `paket/tmp-euwo/` (nach der Prüfung gelöscht), je mit `lean -M 2048`; alle unten
  genannten Gegenbeispiele sind mit `decide` bewiesen (bei 21 und 26 Parteien mit `maxRecDepth` erhöht), nicht nur ausgewertet.
* **Kalender** unabhängig in Python (`datetime`): alle Wochentage und Tagesabstände in Docstrings, Fragen und Fall.
* **Diff** von `NRWO/Mandatsverteilung.lean`, `AustrianLawLean.lean`, `site/*` und `stand.json` (JSON und Zeilen).

## Funde

### Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine. Geprüft: `ueberVierProzent` (`gesamt ≤ 25 * s` = mindestens 4 %, also „weniger als 4 %“ hat keinen Anspruch; 400 von 10 000
ja, 399 nein), `schwelle` (`parteistimmen ≤ 20 * v` = mindestens 5 %; 50 von 1 000 ja, 49 nein), `bis17Uhr` (`frist < t` oder
`t = frist` und `minute ≤ 1020`), `stichtagZulaessig` (`ausschreibung ≤ stichtag` und `stichtag + 72 ≤ wahltag` = „nicht vor“ und
„nicht nach dem 72. Tag vor“), `anfechtungRechtzeitig` (`einlangen ≤ verlautbarung + 7`), `ausreichend` (`3 ≤`, `1 ≤`, `2600 ≤`),
`vorVorzug` (mehr Vorzugsstimmen, bei Gleichstand der kleinere Index = bessere Reihung), `mandat_sicher`
(`summe < (k + 1) * s q`, also mehr als der `(k+1)`-te Teil), `vorzug_schadet_nie` (`platzAls … true ≤ platzAls … false`: der Platz
mit Schwelle ist nie schlechter). Die einzige `Nat`-Subtraktion mit Klemmgefahr steht in `stichtag_grenzen` (siehe 4.3).

### Klasse 2: Direkte sachliche Widersprüche

**2.1 Zum Kostenbeitrag gibt es eine Entscheidung zur EuWO selbst; die „Analogie“ zum BPräsWG ist unnötig.**
`EuWO/Wahlvorschlag.lean:105-108` (Kopf, Rechtsprechung): „Zum Kostenbeitrag des § 31 Abs 5 EuWO wurde keine Entscheidung gefunden.
Die Rechtsprechung des VfGH zum gleichlautenden letzten Satz des § 7 Abs 9 BPräsWG … wird hier als **Analogie** übernommen“;
ebenso der Docstring von `pruefen` (Z. 300-302: „wie beim BPräsWG nach VfGH WI5/2016, hier als Analogie“).
Quelle: VfGH WI-4/96 - WI-6/96, 26. 11. 1996, VfSlg 14.678/1996 (RIS, abgefragt 11. 12. 2026, Nr. 13 der Trefferliste zu
„Europawahlordnung“, die der Kopf selbst zitiert): Die Bundeswahlbehörde sah einen Wahlvorschlag „mangels der Voraussetzungen des
§31 Abs5 der Europawahlordnung … als nicht eingebracht“ an; der VfGH (Punkt 2.2.1): „Die Bundeswahlbehörde handelte rechtmäßig, wenn
sie den Wahlvorschlag des Anfechtungswerbers nicht veröffentlichte (§36 EuWO) …: … §31 Abs5 EuWO bestimmt aber für diesen … Fall,
daß der Wahlvorschlag als nicht eingebracht gilt“; Punkt 2.2.2: Zurückweisung „mangels Legitimation (§80 EuWO)“. Punkt 2.1 ist
zugleich die Ursprungsstelle für „der tatsächlichen Veröffentlichung [muss] die rechtlich gebotene Publizierung gleichgehalten
werden“ für § 80 EuWO, die WI4/2024 (Punkt III.3) mit „vgl VfSlg 14.678/1996“ übernimmt; WI4/2024 Punkt III.5.2 nennt
VfSlg 14.678/1996 ausdrücklich „zum Kostenbeitrag“. Der Kopf behauptet also „nicht gefunden“ für eine Entscheidung, die in der
eigenen Trefferliste steht (SKILL Achse 1 Punkt 6).
Einschränkung: WI-4/96 sagt nicht ausdrücklich, dass der Mangel „nicht verbesserungsfähig“ ist oder vor anderen Mängeln zu prüfen
sei (der dortige Vorschlag hatte auch nur eine Unterstützungserklärung; der VfGH stützte sich allein auf § 31 Abs 5). Die Reihenfolge
in `pruefen` bleibt insoweit eine Lesart; die Rechtsfolge „nicht eingebracht, zu Recht nicht veröffentlicht, keine Legitimation“
ist für die EuWO entschieden.
*Vorschlag:* WI-4/96 (26. 11. 1996, VfSlg 14.678/1996; der gespeicherte RIS-Text nennt keinen ECLI, vor Übernahme im RIS nachsehen) in den Kopf, die Analogie
streichen, die Reihenfolge als Lesart benennen; einen Satz `anfechtung_wi4_96` (ohne Kostenbeitrag: `pruefen = .nichtEingebracht`
und `anfechtungsberechtigt false … = false`).

**2.2 Ein Wahlvorschlag ohne Parteibezeichnung oder ohne Vertreter wird im Modell zurückgewiesen; §§ 32 Abs 2 und 33 Abs 1 EuWO
sehen dafür einen Ersatz vor.**
`EuWO/Wahlvorschlag.lean:277-279` (`Vorschlag.inhaltNachAbs1`: „Der Vorschlag enthält Parteibezeichnung, Parteiliste und
zustellungsbevollmächtigten Vertreter (§ 31 Abs 1; Tatsache)“), `pruefen` Z. 307 (`if !v.inhaltNachAbs1 then .zurueckweisenInhalt`),
`pruefung_ausgaenge` Z. 321. RIS, abgefragt 11. 12. 2026: § 32 Abs 2 (`NOR12015686`): „Desgleichen sind auch
Wahlvorschläge ohne ausdrückliche Parteibezeichnung nach dem an erster Stelle vorgeschlagenen Bewerber zu nennen.“ § 33 Abs 1 (`NOR40087990`): „Ist in
einem Wahlvorschlag kein zustellungsbevollmächtigter Vertreter angeführt, so gilt der jeweils an erster Stelle des Wahlvorschlags
stehende Bewerber als zustellungsbevollmächtigter Vertreter.“ (Überschrift des § 33: „Wahlvorschlag ohne zustellungsbevollmächtigten
Vertreter“). § 34 Abs 3 Satz 1 verlangt zwar die Zurückweisung, wenn der Vorschlag „nicht den im § 31 Abs. 1 geforderten
Voraussetzungen“ entspricht; für zwei der drei Ziffern des § 31 Abs 1 regelt das Gesetz aber selbst, was gilt, wenn sie fehlen.
*Gegenbeispiel:* Ein Vorschlag wie `musterVorschlag`, nur ohne angeführten Vertreter, ist nach dem Docstring des Feldes
`inhaltNachAbs1 := false` und ergibt `.zurueckweisenInhalt`; nach § 33 Abs 1 gilt der Listenerste als Vertreter, der Vorschlag ist
nicht deshalb zurückzuweisen. Der Kopf führt §§ 32 und 33 nur unter „Nicht modelliert“ (Z. 142-145), obwohl sie das Ergebnis einer
modellierten Funktion ändern.
*Vorschlag:* das Feld auf das beschränken, was ohne Ersatz zurückgewiesen wird (Parteiliste nach Z 2; ein angeführter Vertreter, der
§ 29 nicht erfüllt, ist eine eigene Frage), und §§ 32 Abs 2, 33 Abs 1 im Docstring nennen; oder die Spannung zwischen § 34 Abs 3 und
§§ 32 Abs 2, 33 Abs 1 im Kopf festhalten.

### Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

**3.1 `anfechtungsberechtigt` unterscheidet nicht zwischen voller Legitimation und der auf die Nichtzulassung beschränkten.**
`EuWO/Wahlvorschlag.lean:407-411` (`anfechtungsberechtigt veroeffentlicht v := veroeffentlicht || pruefen v == .entspricht`) und
`anfechtung_wi4_2024` Z. 413-423 (Docstring: „Ein veröffentlichter Vorschlag und ein zu Unrecht nicht veröffentlichter (mit 2 600
Erklärungen) geben die Legitimation.“). Der Kopf zitiert selbst WI4/2024, Punkt III.3: „Die Anfechtungslegitimation des
zustellungsbevollmächtigten Vertreters eines nicht veröffentlichten Wahlvorschlages betrifft lediglich die Überprüfung der
Entscheidung, den Wahlvorschlag nicht zuzulassen und zu veröffentlichen“ (wörtlich im RIS-Volltext). Das `true` für
`anfechtungsberechtigt false musterVorschlag` sagt das nicht; ein Leser nimmt „legitimiert wie ein veröffentlichter Vorschlag“
(§ 80: „wegen jeder behaupteten Rechtswidrigkeit des Wahlverfahrens“). Das Vorbild `BPraesWG.Ergebnis.legitimation` hat dafür eigene
Ausgänge (`.voll`, `.nurNichtzulassung`, `.keine`). Dazu: `pruefen v = .entspricht` heißt nach dem Docstring von `Pruefung.entspricht`
nur „entspricht den modellierten Voraussetzungen“ (ohne Wählbarkeit der Bewerber, § 31 Abs 3, § 32); `anfechtungsberechtigt` macht
daraus „rechtlich gebotene Veröffentlichung“.
*Vorschlag:* dreiwertiger Ergebnistyp wie im BPräsWG-Modell (oder dessen `Legitimation` wiederverwenden), Docstring des Satzes
anpassen.

**3.2 Überwindet keine Partei die Sperrklausel, vergibt `verteilung` alle Mandate an eine Partei ohne Anspruch.**
`EuWO/Mandatsverteilung.lean:116-125` (`teilnehmend`: „Parteien unter der Sperrklausel zählen mit null Stimmen (sie haben keinen
Anspruch)“; `verteilung` = `dhondt` auf diesen Stimmen) und `verteilung_summe` Z. 127-131 („Es werden immer genau `k` Mandate
verteilt“). Bei lauter Nullen entscheidet die Gleichstandsregel `besser` nach dem Index. *Gegenbeispiel (mit `decide` bewiesen):*
26 Parteien zu je 100 Stimmen; jede hat 3,85 % (`ueberVierProzent 100 2600 = false`), `dhondtListe 26 20 (teilnehmend 26 …)` ergibt
für Partei 0 alle 20 Mandate, und `verteilung_summe` gilt auch hier. § 77 Abs 2 sagt: „Parteien, denen … weniger als 4 % … zugefallen
sind, haben keinen Anspruch auf die Zuweisung von Mandaten.“ Was dann gilt, regelt § 77 nicht; das Modell gibt einen bestimmten
Ausgang statt „nicht geregelt“ (AGENTS 3.2, ehrliche Ergebnistypen). Der Fall ist praktisch fern (mindestens 26 Listen), der Befund
`unter_sperrklausel_kein_mandat` setzt richtig „sobald eine Partei die Sperrklausel überwindet“ voraus; die Definition und
`verteilung_summe` sagen es nicht.
*Vorschlag:* Ergebnis `Option` (oder `none`, wenn `summe n (teilnehmend n s) = 0`) oder die Annahme im Docstring von `verteilung`
und `verteilung_summe` nennen.

**3.3 Die Startseite sagt „Vier Prozent reichen nicht für ein Mandat“; das Modell gibt einer Partei mit genau 4 % ein Mandat.**
`site/befunde.md:306`. Bewiesen ist nur, dass 4 % ein Mandat nicht *sichern* (Befund im Modul Z. 64-70: „vier Prozent nicht“;
`vier_prozent_ohne_mandat`). *Gegenbeispiel (mit `decide` bewiesen):* zehn Parteien, Partei 0 mit 400, Parteien 1 bis 8 mit je 1 067,
Partei 9 mit 1 064 Stimmen (Summe 10 000): Partei 0 ist mit genau 4 % über der Sperrklausel und erhält bei 20 Mandaten eines
(`(dhondtListe 10 20 (teilnehmend 10 …)).getD 0 0 = 1`). *Vorschlag:* „Vier Prozent sichern kein Mandat.“

**3.4 § 2 Abs 3 EuWEG (weitergeführte Auslandsösterreicher) ist kein Weg im Modell.**
`EuWO/Wahlrecht.lean:107-114` (die drei Felder: Inland, § 4, § 5), `eintragungsvoraussetzungen` Z. 135-137, `ohne_weg_kein_wahlrecht`
Z. 252-260 („Wer keinen der drei Wege des § 2 Abs 1 EuWEG erfüllt …, ist nicht wahlberechtigt, für jedes Alter und alle Termine“).
§ 10 EuWO verweist auf „die Voraussetzungen für eine Eintragung in die Europa-Wählerevidenz (§ 2 des Europa-Wählerevidenzgesetzes …)“,
also auf den ganzen § 2. § 2 Abs 3 EuWEG (`NOR40251010`): „Erfasste Österreicher, die ihren Hauptwohnsitz in das Ausland verlegen und
diesen Umstand der Gemeinde … schriftlich anzeigen, sind für die Dauer ihres Auslandsaufenthalts, längstens jedoch über einen
Zeitraum von zehn Jahren, in der Europa-Wählerevidenz dieser Gemeinde zu führen.“ Wer so weitergeführt wird, hat keinen Hauptwohnsitz
im Inland und keinen Antrag nach § 4 gestellt; das Modell (alle drei Felder `false`) sagt „nicht wahlberechtigt“. Ob § 10 EuWO ihn
erfasst, ist eine Auslegungsfrage; das Modell entscheidet sie stillschweigend mit „nein“, und „Nicht modelliert“ (Z. 83-87) nennt
§ 2 Abs 3 nicht. *Vorschlag:* viertes Feld oder ein ausdrücklicher Eintrag unter „Nicht modelliert“ mit Issue-Kandidat; der Docstring
von `ohne_weg_kein_wahlrecht` sollte „§ 2 Abs 1“ statt „keinen der Wege“ als Rahmen nennen.

**3.5 „Darf ich … kandidieren?“: die Antwort „Ja“ übergeht die förmliche Erklärung nach § 31 Abs 3 EuWO.**
`Fragen/Europawahl.lean:28-39` (`frage_unionsbuergerin`, Frage: „Darf ich bei der Europawahl in Österreich wählen und kandidieren“;
Antwort: „Ja … Dann sind Sie wahlberechtigt (§ 10 EuWO) und wählbar (§ 29 EuWO)“) und `Faelle/Europawahl.lean:31` („Person A darf
wählen und kandidieren“). Der Satz beweist `wahlberechtigt` und `waehlbar`. § 31 Abs 3 EuWO (`NOR40250920`): „Ein Unionsbürger mit
Hauptwohnsitz im Inland, der nicht die österreichische Staatsbürgerschaft besitzt, hat als Bewerber überdies bis zum
vierundvierzigsten Tag vor der Wahl, 17.00 Uhr, … eine förmliche Erklärung abzugeben“ (u. a., dass er im Herkunftsmitgliedstaat nicht
des passiven Wahlrechts verlustig gegangen ist und nicht gleichzeitig in einem anderen Mitgliedstaat kandidiert); § 34 Abs 3 Satz 2
streicht Bewerber, „deren schriftliche Erklärungen nicht vorliegen“. Für genau die gefragte Person ist die Kandidatur also an eine
weitere Bedingung geknüpft, die weder der Satz noch die Annahmen der Antwort nennen. *Vorschlag:* in Antwort und Fall
„wählbar; kandidieren kann sie, wenn sie zudem bis zum 44. Tag vor der Wahl, 17 Uhr, die förmliche Erklärung nach § 31 Abs 3 abgibt
(nicht modelliert)“.

### Klasse 4: Kleinere Unschärfen

**4.1 „Rz“ für Gliederungspunkte, die der RIS-Text anders zählt.** `EuWO/Wahlvorschlag.lean:88, 91, 95, 96` und `anfechtung_wi4_2024`
Z. 413 („Rz 6“, „Rz 3“, „Rz 7“, „Rz 5.2“, „Rz 6 und 7“). Der RIS-Volltext von WI4/2024 hat keine Randzahlen, sondern Punkte je
Abschnitt; die zitierten Stellen sind Punkt III.3, III.5.2, III.6 und III.7. „Rz 6“ ist mehrdeutig: Punkt I.6 ist die Stellungnahme
einer anderen wahlwerbenden Partei. „Rz 5.2“ kann keine Randzahl sein. *Vorschlag:* „Punkt III.6“ usw.

**4.2 „13 Treffer, darunter sieben Wahlanfechtungen“.** `EuWO/Mandatsverteilung.lean:49-50`. Die Trefferliste (RIS, abgefragt
11. 12. 2026) hat 13 Einträge, davon 11 mit WI-Zahl; das sind neun Entscheidungen (WI4/2024, WI10/2022, WI1/2018, WI6/2016,
WI5/2016, WI2/2015, WI2/2014 mit Rechtssatz, WI-8/04 mit Rechtssatz, WI-4/96 - WI-6/96), dazu B598/97 und G144/96.

**4.3 Off-by-one im Docstring von `stichtag_grenzen`.** `EuWO/Wahlvorschlag.lean:170-175`: „für jeden Wahltag ab dem 72. Tag der
Zählung“, die Annahme ist `hw : 73 ≤ w`. Bei `w = 72` wäre der dritte Teil falsch (`w - 73 = 0 = w - 72`, `Nat` klemmt). *Vorschlag:*
„für jede Tageszahl des Wahltags ab 73“.

**4.4 Der Befund zur Sitzgarantie lässt die Annahme „selbst über der Sperrklausel“ weg und nennt den allgemeinen Satz.**
`EuWO/Mandatsverteilung.lean:64-66`: „Hat eine Partei mehr als den `(k+1)`-ten Teil der Stimmen der Parteien über der Sperrklausel,
erhält sie … sicher ein Mandat (`mandat_sicher`)“. Für die Europawahl trägt das erst `mandat_sicher_europawahl` (Z. 326-330) mit
`hs : ueberVierProzent (s q) (summe n s) = true`; `mandat_sicher` gilt für `dhondt` auf beliebigen Stimmen. *Gegenbeispiel (mit
`decide` bewiesen):* Partei 0 mit 4 000, Parteien 1 bis 20 mit je 300 Stimmen (Summe 10 000): Partei 1 hat 300 > 4 000/21 der Stimmen
der Parteien über der Sperrklausel, liegt aber selbst darunter und erhält kein Mandat. *Vorschlag:* „Hat eine Partei über der
Sperrklausel mehr als …“ und `mandat_sicher_europawahl` nennen (auch in `site/befunde.md:306` und in `frage_vier_prozent`).

**4.5 Postlauf: WI-8/04 sagt dazu nichts; die im Repository festgehaltene Spannung zu § 35 Abs 2 VfGG fehlt.**
`Faelle/Europawahl.lean:42-43`: „der Postlauf zählt mit (§ 84 Abs 2, VfGH WI-8/04)“. Im RIS-Volltext von WI-8/04 kommt „Postlauf“
nicht vor (Suche: 0 Treffer); die Entscheidung trägt nur das Fristende (7. Juli) und die Unanwendbarkeit des § 68 Abs 1 VfGG.
§ 84 Abs 2 EuWO („Die Tage des Postlaufes werden in die Frist eingerechnet.“, `NOR40137016`) trägt die Aussage allein. Für die
gleich gebaute Anfechtung nach dem BPräsWG hält der Kopf von `BPraesWG/Ergebnis.lean` (Abschnitt `## Spannungen`) fest, dass § 35
Abs 2 VfGG den Postlauf nicht einrechnet und erst WI11/2022 das entschieden hat; für die EuWO fehlt eine solche Entscheidung (keine
gefunden), und die EuWO-Module erwähnen § 35 VfGG nicht. (Den Wortlaut des § 35 VfGG habe ich nicht selbst im RIS gelesen; er steht
im genannten Kopf.) *Vorschlag:* im Fall „(§ 84 Abs 2; zum Fristende VfGH WI-8/04)“; im Kopf von `EuWO/Wahlvorschlag.lean` auf die
Spannung im BPräsWG-Modul verweisen und sagen, dass es für die EuWO keine Entscheidung dazu gibt.

**4.6 Kein Nicht-Leerheits-Beispiel für `wahlzahl_gleich_dhondt`.** `EuWO/Mandatsverteilung.lean:133-145`: zwei Annahmen
(`hwZ`, `hKeinGleichstand`) über `teilnehmend n stimmen`, im Paket kein Beispiel, das sie erfüllt, und kein `decide`-Vergleich der
Wahlzahl-Formel an einem EuWO-Beispiel (das NRWO-Modul hat eines für 183 Mandate, mit anderen Stimmen). *Vorschlag:* die Annahmen
für `siebenParteien` mit `k' = 19` zeigen oder `mandateNachWahlzahl` dort mit `decide` gegen `[6, 5, 5, 2, 2, 0, 0]` rechnen.

**4.7 „§ 2 Abs 2 EuWO … setzt nur eine Spätestgrenze“.** `EuWO/Wahlrecht.lean:66-67`. § 2 Abs 2 (`NOR40137011`) setzt zwei Grenzen:
„nicht vor dem Tag der Ausschreibung der Wahl und nicht nach dem zweiundsiebzigsten Tag vor dem Wahltag“; `stichtagZulaessig` bildet
beide ab. Gemeint ist, dass Abs 2 gegenüber dem Wahltag nur eine Spätestgrenze zieht; so sollte es dastehen.

## Was geprüft wurde und stimmt (in der Reihenfolge der Prüfung)

* **Wortlaut der Köpfe** gegen RIS (11. 12. 2026): Art 23a Abs 1 bis 3 B-VG; § 10 und § 29 Abs 1 EuWO (einschließlich Z 1 bis 3 und
  Satz 3); § 2 Abs 1, § 4 Abs 1, § 5 Abs 1 EuWEG; § 2 Abs 1 und 2, § 30 Abs 1, 2, 3, 5, § 31 Abs 1 Z 1 bis 3, Abs 2, 3, 5, § 34 Abs 1
  bis 3, § 35 letzter Satz, § 36 Abs 1, § 37 Abs 1, § 38, § 80 Satz 1, § 84 Abs 1 und 2 EuWO; § 3 Abs 1, § 63 Abs 1 und 3, § 73 Abs 1,
  § 77 Abs 1 bis 9 EuWO: Zeichen für Zeichen, Auslassungen sinnwahrend.
* **Dokumentnummern** (Titellisten EuWO und EuWEG, Einzelseiten): EuWO § 2 `NOR40137011`, § 3 `NOR40250899`, § 10 `NOR40245521`,
  § 29 `NOR40254293`, § 30 `NOR40250919`, § 31 `NOR40250920`, § 34 `NOR40202831`, § 35 `NOR40129406`, § 36 `NOR40250921`, § 37
  `NOR40129408`, § 38 `NOR12015692`, § 63 `NOR40190983`, § 73 `NOR12015727`, § 77 `NOR40161140`, § 80 `NOR40116112`, § 84
  `NOR40137016`; EuWEG § 2 `NOR40251010`, § 3 `NOR40129432`, § 4 `NOR40251011`, § 5 `NOR40152908`; B-VG Art 23a `NOR40188239`;
  Gesetzesnummern 10001436, 10001437, 10000138: alle richtig, in Köpfen und `stand.json` gleich.
* **Fassung 1. 5. 2029:** Der Vergleich der beiden Gesamttexte zeigt genau eine geänderte Stelle, § 39 Abs 7 (§ 91 Abs 18: Fassung der
  Z 36 tritt mit Ablauf des 31. 12. 2027 außer Kraft, Z 37 am 1. 1. 2028 in Kraft); keine modellierte Bestimmung betroffen, wie beide
  Köpfe sagen.
* **Zahl der Mitglieder:** steht nicht in der EuWO (Volltextsuche); § 77 Abs 5 wörtlich. Das Modell rechnet mit jedem `k` ✓.
* **Zahlen und Grenzen beidseitig:**

  | Grenze | im Modell | Rechnung |
  |---|---|---|
  | 16 am Wahltag (§ 10, Art 23a Abs 1) | `wahlalter_grenze`, `frage_sechzehn` | geb. 10. 6. 2013 ja, 11. 6. 2013 nein |
  | 18 am Wahltag (§ 29 Abs 1, Art 23a Abs 3) | `waehlbarkeit_grenze`, `wahlalter_luecke` | 10. 6. 2011 ja, 11. 6. 2011 nein; 17-Jährige wählt, kandidiert nicht |
  | 14 vor 1. Jänner (§ 2 Abs 1 EuWEG) | `vierzehn_grenze` | 1. 1. 2015 ja, 2. 1. 2015 nein (Lesart Anfang des Geburtstags, gekennzeichnet) |
  | § 4 Abs 1 = § 2 Abs 1 EuWEG | `par4_gleich_par2` | für jedes Datum und Jahr bewiesen |
  | Stichtag (§ 2 Abs 2) | `stichtag_grenzen`, `termine` (Fall) | 72. Tag ja, 71. nein, Vortag der Ausschreibung nein; 20. 3. → 10. 6. 2029 = 82 Tage |
  | Vorlage (§ 30 Abs 1) | `vorlage_grenze`, `bis17Uhr_jede_uhrzeit` | 44. Tag 17:00 ja, 17:01 nein, 43. nein, 45. 23:59 ja |
  | Unterstützung (§ 30 Abs 2) | `unterstuetzung_grenzen`, `wege_nicht_addiert` | 2 600/2 599, 3/2 Abgeordnete, 1/0 Mitglieder; Addition als Lesart gekennzeichnet |
  | Sammelzeit | `sammelzeit_mindestens_28`, `sammelzeit_scharf` | 72 − 44 = 28, scharf |
  | Termine | `termine_geordnet` | 31 < 34 < 41 < 44 < 72, 44 − 41 = 3 |
  | 42 Bewerber (§ 31 Abs 1 Z 2, § 36 Abs 1) | `hoechstens_42`, `streichung_reihenfolge` | 43 mit einem Unwählbaren → 42; 43 ordnungsgemäße → 42 (Reihenfolge als Lesart gekennzeichnet) |
  | Kostenbeitrag 3 600 Euro (§ 31 Abs 5, § 38) | `rueckerstattung_faelle` | 360 000 Cent, alle vier Fälle |
  | 4 % (§ 77 Abs 2) | `sperrklausel_grenze` | 400 von 10 000 ja, 399 nein |
  | Sitzgarantie | `vier_prozent_ohne_mandat`, `vier_prozent_ohne_mandat'` | 100 von 2 101 (4,76 %) kein Mandat, 101 eines; 20 b > 2 001 ⇔ b ≥ 101 |
  | 5 % (§ 77 Abs 7) | `schwelle_grenze`, `listenerster_kann_leer_ausgehen`, `vorzugsstimmen_liste_4` | 50/49 von 1 000; 5 540/5 539 von 110 800 |
  | Anfechtung (§ 80, § 84 Abs 2) | `anfechtung_wi8_04`, `frage_anfechtung`, `anfechtungen` | 30. 6. → 7. 7. 2004 ja, 8. 7. nein, 23. 7. nein (23 Tage); 27. 6. → 4. 7. 2029 ja, 5. 7. nein |

* **Kalender:** 20. 3. 2029 Di, 10. 6. 2029 So, 27. 4. 2029 Fr (44 Tage vor dem Wahltag), 28. 4. 2029 Sa (43), 27. 6. 2029 Mi, 4. 7.
  2029 Mi, 5. 7. 2029 Do, 30. 6. 2004 Mi, 7. 7. 2004 Mi: alle Angaben stimmen.
* **Beispielrechnungen:** `beispiel_sieben` (Summe 9 997; 2,95 % und 2,70 % unter der Sperrklausel; 6, 5, 5, 2, 2), `sperrklausel_bindet`
  (Summe 9 406, 370 = 3,93 %, 1 008/3 = 336 < 370, ohne Sperrklausel 19. Mandat an die kleine Partei), `zuweisung_wie_im_text`
  (Reihenfolge 3, 1, 4, 0, 2), `vorzug_gleichstand` (60/60: besserer Listenplatz), `frage_vorzugsstimmen` (60 000 ≥ 50 000): nachgerechnet.
* **Rechtsprechung:** WI4/2024 (30. 7. 2024): Punkt I.2 „mit sechs Unterstützungserklärungen“, III.3 (beide Sätze), III.5.2 („keine
  verfassungsrechtlichen Bedenken“), III.6 und III.7 wörtlich; der Satz `anfechtung_wi4_2024` geht über den Wortlaut hinaus
  (Gleichstellung der gebotenen Veröffentlichung) und heißt zu Recht Rechtsprechungssatz (Umfang siehe 3.1). WI-8/04 (18. 8. 2004,
  VfSlg 17269): Punkt 2.2 („allein auf Grund dieser - speziellen - Regelung (lex specialis) …“, § 68 Abs 1 VfGG „ohne Relevanz“) und
  2.3 („Das Ende der Anfechtungsfrist … fiel somit auf den 7. Juli 2004 … erst am 23. Juli 2004 - also verspätet“) wörtlich; der Kopf
  von `EuWO/Mandatsverteilung.lean` gibt Gegenstand (§ 77 Abs 7, Listenerster) und Ausgang („ohne dass … eingehen konnte“) richtig
  wieder und behauptet keine Sachentscheidung; die Lage in `listenerster_kann_leer_ausgehen` ist als Anwendung gekennzeichnet.
  „Keine Rechtsprechung zu §§ 10, 29 EuWO“ und „keine Entscheidung zu Sperrklausel und Vorzugsstimmen der EuWO“: Stichwortsuche in den
  gespeicherten Volltexten (WI2/2014 betrifft Briefwahl und Stimmzettel, WI1/2018 die NÖ LWO) bestätigt das.
* **Lesarten** gekennzeichnet: Anfang des Geburtstags; „Jahr der Eintragung“ = Jahr des Stichtags; 17:00 noch rechtzeitig; „oder“ in
  § 30 Abs 2 nicht additiv; Sammeln erst ab dem Stichtag; Reihenfolge der Streichungen; „abgegebene gültige Stimmen“ = Summe der
  Parteisummen; Losentscheid durch Index ersetzt (unter „Nicht modelliert“). Die Rechtsfolge einer verspäteten Vorlage ist ehrlich als
  eigener Ausgang `fristVersaeumt` geführt.
* **Prosa gegen Sätze:** `vierzehn_nie_bindend` (Annahme `wahltag.jahr ≤ stichtag.jahr + 1` steht im Befund), `vierzehn_bindend_bei_fruehem_stichtag`
  (geb. 1. 3. 2013: am 10. 6. 2029 sechzehn, das 14. Lebensjahr aber erst am 1. 3. 2027 vollendet, also nicht vor dem 1. 1. 2027 ✓),
  `verteilung_monoton` (ohne Zusatzannahme, auch über die Sperrklausel hinweg; `teilnehmend_eigene`, `teilnehmend_fremde` richtig),
  `dhondt_monoton_allgemein`, `unter_sperrklausel_kein_mandat` (Annahme im Befund genannt; `hjpos` folgt schon aus `hjs`),
  `vorzug_schadet_nie` (vergleicht den Platz mit und ohne Schwelle bei sonst gleichen Daten, so im Befund), `meiste_vorzugsstimmen_erstes_mandat`
  (`0 < m` im Docstring: „ab 1“), `zu_wenig_unterstuetzung_zurueckweisen`, `vergleich_bpraeswg`, `ohne_weg_kein_wahlrecht` (siehe 3.4):
  Richtung und Quantoren stimmen.
* **Namen in Code-Schrift:** alle in Köpfen, Befunden, Fragen, Fall und `site/*` genannten Deklarationen existieren
  (`Datum.vollendetAmAnfang` in `Grundlagen/Lebensalter.lean`, `BPraesWG.Wahlvorschlag.rechtzeitig`,
  `BPraesWG.Wahlvorschlag.unterstuetzungen_verbesserungsfaehig`, `NRWO.Mandatsverteilung.wahlzahl_nicht_monoton`,
  `NRWO.Mandatsverteilung.besser`, `dhondtListe_eq_dhondt` usw.).
* **Nicht-Leerheit:** Jeder Satz mit Annahmen hat ein Beispiel, das sie erfüllt (Ausnahme 4.6); jeder Ausgang von `pruefen`
  (`pruefung_ausgaenge`), `anfechtungsberechtigt`, `rueckerstattung` und `gewaehlt` wird erreicht.
* **Kernlogik (AGENTS 3.2):** keine `Bool := true/false` in Strukturen, keine `Wertung`, keine Projektion; Tatsachen sind Pflichtfelder
  (`Europawaehler`, `Vorschlag`, `Bewerber`, `Unterstuetzung`); Muster nur in `inlaenderin`, `unionsbuergerin`, `musterVorschlag`, `ok`.
* **`NRWO/Mandatsverteilung.lean`:** nur `summe_inc`, `dhondt_gewinner_schlaegt_nichtgewonnen` und `schubfach_summe` von `private`
  auf öffentlich, dazu ein Docstring für `summe_inc`; sonst keine Änderung.
* **Integration:** `AustrianLawLean.lean` fünf Importe; `site/build.py` `EuWO` in `THEMA_GESETZ` 7 und `"Europawahl": 7` in
  `FRAGEN_GRUPPE` (nur Daten); `site/module.md` vier Zeilen, die genannten Sätze existieren; `site/befunde.md` ein Absatz (siehe 3.3,
  4.4); `stand.json` 210 Zeilen hinzu, keine weg: 21 neue `normen`-Einträge, kein Eintrag verändert. Keine Namen von Privatpersonen
  (Suche nach den Namen und Parteien aus WI-8/04 und WI4/2024: kein Treffer).

## Hinweise (keine Funde)

* `stand.json` hat für das Paket keinen `judikatur`-Eintrag, obwohl die Köpfe WI4/2024 und WI-8/04 zitieren (`AGENTS.md` Abschnitt 2
  nennt `judikatur` unter dem Mindestumfang). Die Normsuche „EuWO“ ergab im RIS keine Treffer; ein Eintrag mit `notiz` (Suchworte,
  gelesene Entscheidungen) würde den Stand trotzdem festhalten.
* Issue-Kandidaten: 2.2 (Verhältnis § 34 Abs 3 zu §§ 32 Abs 2, 33 Abs 1), 3.4 (§ 2 Abs 3 EuWEG und § 10 EuWO), 4.5 (Postlauf bei der
  Anfechtung der Europawahl und § 35 Abs 2 VfGG).

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 WI-4/96 zum Kostenbeitrag | Gegen den RIS-Volltext geprüft (Punkte 2.1, 2.2.1, 2.2.2): bestätigt. Im Kopf von `EuWO/Wahlvorschlag.lean` zitiert, die Analogie zum BPräsWG gestrichen, die Reihenfolge in `pruefen` als Lesart benannt; neuer Rechtsprechungssatz `anfechtung_wi4_96`. |
| 2.2 §§ 32 Abs 2, 33 Abs 1 | Bestätigt. Das Feld heißt jetzt `Vorschlag.parteiliste` (nur § 31 Abs 1 Z 2); der Docstring nennt den Ersatz nach § 32 Abs 2 und § 33 Abs 1, beide im Kopf zitiert (`NOR12015686`, `NOR40087990`). |
| 3.1 Umfang der Legitimation | Bestätigt. Dreiwertiger Typ `Legitimation` (`voll`, `nurNichtzulassung`, `keine`) und `legitimation` statt `anfechtungsberechtigt`; `anfechtung_wi4_2024` zeigt alle drei Ausgänge; der Docstring nennt, dass „rechtlich geboten“ nur die modellierten Voraussetzungen prüft. |
| 3.2 keine Partei über der Sperrklausel | Bestätigt. Neues Ergebnis `mandate : Option` (`none`, wenn keine Partei teilnimmt), Beispiel `keine_partei_ueber_vier` (26 Parteien); Docstrings von `verteilung` und `verteilung_summe` nennen die Annahme; Eintrag unter „Nicht modelliert“. |
| 3.3 Überschrift auf der Startseite | Bestätigt. Befund jetzt „Vier Prozent sichern kein Mandat.“ mit `mandat_sicher_europawahl` und dem Beispiel. |
| 3.4 § 2 Abs 3 EuWEG | Bestätigt. Viertes Feld `weitergefuehrtNachAbs3` als Weg (Lesart: § 10 EuWO verweist auf den ganzen § 2), Abs 3 im Kopf zitiert, Beispiel `weitergefuehrt_wahlberechtigt`, Eintrag unter „Nicht modelliert“; `ohne_weg_kein_wahlrecht` angepasst. Offene Auslegungsfrage, Issue-Kandidat. |
| 3.5 förmliche Erklärung § 31 Abs 3 | Bestätigt. Frage `frage_unionsbuergerin`, Fall und Befund nennen die Erklärung als zusätzliche, nicht modellierte Voraussetzung der Kandidatur. |
| 4.1 „Rz“ | Durch „Punkt III.3“, „III.5.2“, „III.6“, „III.7“ ersetzt. |
| 4.2 Trefferzahl | Korrigiert: neun Entscheidungen über Wahlanfechtungen, zwei Rechtssätze, B598/97 und G144/96. |
| 4.3 Off-by-one in `stichtag_grenzen` | Docstring: „für jede Tageszahl `w ≥ 73` des Wahltags“. |
| 4.4 Annahme der Sitzgarantie | Befund im Kopf, Frage und Startseite nennen „über der Sperrklausel“ und `mandat_sicher_europawahl`. |
| 4.5 Postlauf | Fall: „(§ 84 Abs 2; zum Fristende VfGH WI-8/04)“; Kopf von `EuWO/Wahlvorschlag.lean` verweist auf die Spannung im BPräsWG-Modul und sagt, dass für die Europawahl keine Entscheidung gefunden wurde. |
| 4.6 Beispiel zu `wahlzahl_gleich_dhondt` | Neuer Satz `beispiel_sieben_wahlzahl`: die 20. größte Teilzahl 2 536/6 erfüllt `istKGroessteTeilzahl`, und die Division ergibt dieselben Mandate 6, 5, 5, 2, 2, 0, 0 wie das schrittweise Verfahren. Die Annahmen des allgemeinen Satzes selbst werden nicht an einem Beispiel instanziert (sie enthalten `dhondt` direkt, das mit `decide` nicht auswertbar ist). |
| 4.7 § 2 Abs 2 | Formulierung: gegenüber dem Wahltag nur eine Spätestgrenze, die andere Grenze ist die Ausschreibung. |
| Hinweis `judikatur` in `stand.json` | Einträge „EuropawahlO §80“ und „EuropawahlO §77“ (VfGH) über die Übergabe. |

## Nachprüfung

Geprüft am 11. 12. 2026: die Erledigung der Funde im committeten Stand (`EuWO/Wahlrecht.lean`, `EuWO/Wahlvorschlag.lean`,
`EuWO/Mandatsverteilung.lean`, `Fragen/Europawahl.lean`, `Faelle/Europawahl.lean`, `site/befunde.md`) und die danach noch nicht
committete Änderung an `EuWO/Wahlvorschlag.lean` und `EuWO/Mandatsverteilung.lean` (VfGH WI2/2024, ECLI zu WI-4/96, Notizen zu den
Abfragen über die Schnittstelle). `EuWO/Wahlvorschlag.lean` im Arbeitsbaum wurde einzeln mit `lean -M 2048` übersetzt: ohne Fehler.

### Erledigung der Funde

Alle Funde sind im Code erledigt, wie die Tabelle sagt:

* **2.1:** Kopf zitiert WI-4/96 (Punkte 2.2.1, 2.2.2 wörtlich gegen den RIS-Volltext), Analogie gestrichen, Reihenfolge in `pruefen`
  als Lesart benannt; `anfechtung_wi4_96` beweist für jeden Vorschlag ohne Kostenbeitrag `pruefen = .nichtEingebracht` und
  `legitimation false v = .keine`.
* **2.2:** Feld `Vorschlag.parteiliste` (nur § 31 Abs 1 Z 2), Docstring nennt § 32 Abs 2 und § 33 Abs 1; „Nicht modelliert“ angepasst.
* **3.1:** `Legitimation` mit `voll`, `nurNichtzulassung`, `keine`; `legitimation` und `anfechtung_wi4_2024` zeigen alle drei
  Ausgänge; der Docstring sagt, dass „rechtlich geboten“ nur die modellierten Voraussetzungen prüft.
* **3.2:** `mandate : Option (Nat → Nat)` mit `none` bei `summe n (teilnehmend n stimmen) = 0`; `keine_partei_ueber_vier` (26 Parteien)
  mit `decide`; Docstrings von `verteilung` und `verteilung_summe` nennen die Annahme. „Erst ab 26 Listen möglich“ stimmt (25 Listen
  zu je unter 4 % ergeben weniger als 100 %).
* **3.3, 4.4:** `site/befunde.md:306` „Vier Prozent sichern kein Mandat“, mit „über der Sperrklausel“ und `mandat_sicher_europawahl`;
  ebenso Befund im Kopf und `frage_vier_prozent`.
* **3.4:** Feld `weitergefuehrtNachAbs3` als vierter Weg (als Lesart gekennzeichnet), § 2 Abs 3 EuWEG im Kopf zitiert,
  `weitergefuehrt_wahlberechtigt`, `ohne_weg_kein_wahlrecht` mit vierter Annahme; Auslegungsfrage unter „Nicht modelliert“.
* **3.5:** `frage_unionsbuergerin`, Fall und Befund nennen die förmliche Erklärung nach § 31 Abs 3 als nicht geprüfte Voraussetzung.
* **4.1, 4.2, 4.3, 4.5, 4.7:** wie in der Tabelle umgesetzt (Punkte III.x; neun Entscheidungen; `w ≥ 73`; „zum Fristende VfGH
  WI-8/04“ und Verweis auf die Spannung im BPräsWG-Modul; zwei Grenzen des § 2 Abs 2).
* **4.6:** `beispiel_sieben_wahlzahl` rechnet die Wahlzahl 2 536/6 mit der unabhängigen Zählbedingung und der Division nach;
  die Annahmen von `wahlzahl_gleich_dhondt` selbst werden nicht instanziert, das sagt die Tabelle offen. Das genügt dem Zweck
  (Gegenprobe der Formulierung des Gesetzes an einem Beispiel).

### Prüfung der neuen Änderung

* **Zitat WI2/2024** (Rechtssatz, RIS-Schnittstelle, abgefragt 11. 12. 2026, `ECLI:AT:VFGH:2024:WI2.2024`, 17. 6. 2024): „Nach §80
  EuWO muss die Anfechtung innerhalb einer Woche vom Tag der Verlautbarung der Feststellung der Bundeswahlbehörde (§78 EuWO) erhoben
  werden. Da diese Verlautbarung noch nicht erfolgt ist und sich die vorliegende Anfechtung daher gegen eine künftige Wahl richtet,
  steht ihrer Behandlung ein Prozesshindernis entgegen.“ steht wörtlich so im Rechtssatz. Der Befund „richtet sich … gegen eine
  künftige Wahl und ist unzulässig“ gibt ihn richtig wieder. Dass es auf das *Einlangen* vor der Verlautbarung ankommt (so
  `anfechtung_wi2_2024`, „für alle Tage“), sagt der Leitsatz derselben Entscheidung: „Einlangen der Wahlanfechtung am VfGH vor
  Verlautbarung der Feststellung der Bundeswahlbehörde“; der Satz geht über den Wortlaut des § 80 hinaus und heißt zu Recht
  Rechtsprechungssatz. *Hinweis:* den Leitsatz im Kopf mitzitieren, weil erst er das Einlangen nennt.
* **Zitate WI-4/96 und WI4/2024:** Punkt 2.2.2 („Aus diesen Erwägungen war die Wahlanfechtung mangels Legitimation zurückzuweisen
  (§80 EuWO).“) jetzt als ganzer Satz, wörtlich; die übrigen Zitate aus 2.2.1 und WI4/2024 (I.1 „Kundmachung der Bundeswahlbehörde vom
  26. Juni 2024“) wörtlich.
* **Neue Grenze beidseitig:** `anfechtungRechtzeitig` ist jetzt `verlautbarung ≤ einlangen && einlangen ≤ verlautbarung + 7`.
  `anfechtung_2024_grenzen`: 25. 6. 2024 nein, 26. 6. ja, 3. 7. ja, 4. 7. nein; beide Grenzen auf beiden Seiten. 26. 6. 2024 und
  3. 7. 2024 sind Mittwoche (Python). `anfechtung_wi2_2024` ist für alle Tageszahlen bewiesen (`einlangen < verlautbarung`). Die
  bestehenden Sätze `anfechtung_wi8_04`, `frage_anfechtung` und `anfechtungen` (Fall) bleiben richtig: dort liegt jedes Einlangen am
  oder nach dem Tag der Verlautbarung.
* **Prosa gegen Sätze:** Docstrings von `anfechtungRechtzeitig`, `anfechtung_wi2_2024` und Befund passen zur Ungleichung (`<` heißt
  „vor dem Tag“, der Tag selbst ist zulässig).

### Funde der Nachprüfung

**Klasse 1:** keine. **Klasse 2:** keine. **Klasse 3:** keine.

**Klasse 4 (1):**

**N.1 Am Tag der Verlautbarung, aber vor ihr: der Docstring sagt „nicht modelliert“, die Funktion sagt „rechtzeitig“.**
`EuWO/Wahlvorschlag.lean`, Docstring von `anfechtungRechtzeitig`: „ob sie am Tag der Verlautbarung selbst, aber vor ihr, einlangen
kann, ist nicht modelliert (Tageszahlen)“; die Funktion gibt für `einlangen = verlautbarung` aber `true`, und
`anfechtung_2024_grenzen` nennt den 26. Juni ohne Vorbehalt „rechtzeitig“. Eine Anfechtung, die am 26. 6. 2024 morgens einlangt und
damit vor einer Kundmachung am selben Tag, wäre nach WI2/2024 („Da diese Verlautbarung noch nicht erfolgt ist“) unzulässig, im
Modell rechtzeitig. Die Grenze ist eine Lesart (Auflösung in Tagen), sie ist richtig benannt, wirkt aber im Ergebnis als „ja“.
*Vorschlag:* im Docstring von `anfechtung_2024_grenzen` „26. Juni rechtzeitig (Lesart: Einlangen nach der Verlautbarung am selben
Tag)“ und im Docstring der Funktion „gilt im Modell als rechtzeitig“ statt „nicht modelliert“.

### Hinweise (keine Funde)

* Nicht nachprüfbar mit den gespeicherten Quellen: die Treffer der Schnittstelle für „EuropawahlO §80“ (fünf Rechtssätze), §77 (keine)
  und § 31 (G144/96) sowie der ECLI `ECLI:AT:VFGH:1996:WI4.1996`. Gespeichert ist nur die Abfrage zu „EuropawahlO §78“ (zwei Treffer:
  WI2/2024 und WI2/2014); der gespeicherte RIS-Volltext von WI-4/96 nennt keinen ECLI. Der ECLI folgt dem Schema der übrigen
  Entscheidungen (etwa `ECLI:AT:VFGH:2004:WI8.2004` für WI-8/04); vor dem Push einmal im RIS bestätigen.
* `anfechtung_wi2_2024` und `anfechtung_2024_grenzen` stehen zwischen `inductive Legitimation` und `legitimation`; besser bei
  `anfechtung_wi8_04`, wo `anfechtungRechtzeitig` steht.
* `stand.json` hat weiter keinen `judikatur`-Eintrag; die Normbezeichnung des RIS ist jetzt bekannt (der gespeicherte Rechtssatz von WI2/2024 nennt „EuropawahlO §78, §80“), ein Eintrag etwa für „EuropawahlO §80“ ist damit möglich.

### Erledigung der Nachprüfung

| Punkt | Erledigung |
|---|---|
| N.1 Tag der Verlautbarung | Docstring von `anfechtungRechtzeitig` sagt jetzt, dass das Modell in Tagen rechnet und ein Einlangen am Tag der Verlautbarung als rechtzeitig gilt (Lesart); `anfechtung_2024_grenzen` nennt die Lesart beim 26. Juni. |
| ECLI WI-4/96 und Treffer der Schnittstelle | Abfrage `ris.py judikatur "EuropawahlO §80" --gericht Vfgh` am 11. 12. 2026 wiederholt und aufbewahrt: fünf Rechtssätze, darunter WI-4/96 - WI-6/96 mit `ECLI:AT:VFGH:1996:WI4.1996`. |
| Leitsatz WI2/2024 | Im Kopf von `EuWO/Wahlvorschlag.lean` mitzitiert. |
| Stelle der Sätze zu WI2/2024 | Verschoben, sie stehen jetzt unmittelbar nach `anfechtung_wi8_04`. |
| `judikatur` in `stand.json` | Einträge „EuropawahlO §80“ und „EuropawahlO §77“ (beide VfGH) in der Übergabe. |

Inoffiziell, keine Rechtsauskunft.
