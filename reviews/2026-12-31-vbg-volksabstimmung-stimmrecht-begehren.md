# Zweitprüfung: Vbg LVolksabstG, Stimmrecht, Gemeindebegehren, Stimmkarte, § 95 (31. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Erst Gesetzestext, Fragen und Signaturen, dann der Code. Die fünf Module bauen mit `--wfail`; die unten genannten
Ergebnisse sind mit `#eval` nachgerechnet. Die Geltungsdaten der zwölf Dokumente stimmen mit dem RIS-Zwischenspeicher. Pfade ab `AustrianLawLean/`.

## 1. Verdrehte Ungleichungen oder Rundung

Keine gefunden (Zehnjahresgrenze, § 14 Abs 5, § 20, § 21, § 22, § 43, § 50 Abs 4 an den Grenztagen gegengerechnet).

## 2. Sachliche Widersprüche

1. **Alter am Tag vor dem Geburtstag als sicheres `ja`** (`VbgVolksabstG/Stimmrecht.lean`: `stimmrechtLand`, `stimmrechtGemeinde`,
   `stimmrecht_alter_grenze`; Frage `frage_volksabstimmungvorarlbergstimmrecht_alter`). Geboren 7. März 2011, Abstimmung 6. März 2027: Das Modul stützt
   sich nur auf VwGH 95/08/0240. VwGH 84/03/0354 sagt, das Lebensjahr werde erst am Geburtstag vollendet (Rechtssatz im Kopf von
   `Grundlagen/Lebensalter.lean`), und `GemeindeWahl.vollendetAmWahltag` gibt deshalb für genau diesen Tag `offen`. Richtig wäre `offen`, die Frage
   beginnt dann mit „Offen“, und das Auseinandergehen gehört nach `## Spannungen`. `sechzehnJahreAm` (Abstimmung.lean) ist Altbestand, die neue Antwort
   macht daraus aber eine Auskunft. Der Satz im Kopf „Genügt also der Geburtstag am Tag nach dem Abstimmungstag“ ist zudem verunglückt.
2. **Einsicht an Samstag, Sonntag, Feiertag** (`Ermittlung.einsichtMoeglich`). § 43 Abs 1: An diesen Tagen „keine Gelegenheit zur Einsicht geboten sein
   muss“. Die Funktion gibt für 27., 28. (Ostersonntag) und 29. März 2027 sicher `ja`. Richtig: `offen` oder eine Eingabe, ob Einsicht angeboten wird.
3. **Docstring von `vorlageAnLandtag_grenze` ist falsch:** „Gesetzgebung bis 3. Mai `ja`“. Das Modell gibt für den 3. Mai 2027 `offen` (bewiesen sind
   nur 30. April `ja` und 4. Mai `nein`). Das Prüfblatt nennt den 3. Mai nicht.
4. **Docstring von `broschuere_und_ausfolgung_grenze` ist falsch:** „an Stimmberechtigte bis 23. April, an Gemeinden bis 16. April“. Das Modell gibt
   auch für den 24. und 17. April `ja`, für den 25. und 18. `offen`, erst ab 26. und 19. `nein`. Die Tage dazwischen prüft der Satz nicht.

## 3. Überzogene Behauptungen, fehlende Fälle

1. **§ 53 fehlt** (`Ermittlung.stimmkarteEingelangtRechtzeitig`, Frage `frage_stimmkarte_post`). Jede Wahlbehörde kann die Abstimmungshandlung
   verlängern oder auf den nächsten Tag verschieben (§ 53 Abs 1). Dann schließt das letzte Lokal später, und eine am 8. Februar eingelangte Karte kann
   rechtzeitig sein. Das „Nein“ nennt diese Ausnahme nicht; die Funktion rechnet fest mit dem Abstimmungstag, und weder `## Nicht modelliert` noch das
   Prüfblatt erwähnen § 53. Vorschlag: Eingabe „letzter Tag der Abstimmungshandlung“ oder ausgewiesene Annahme samt Zusatz in der Antwort.
2. **`antragParagraph19` lässt den Beschluss der Gemeindevertretung weg** (§ 19 Abs 1 Satz 1: „Wenn eine Gemeindevertretung beschließt“). Mit den drei
   Eingaben `ja` gibt `antragStattzugeben` `ja`, ohne dass ein Beschluss oder die Vorlage durch den Bürgermeister geprüft ist. Die Begründung bei
   `p19/abs1/satz1` („Auszug als Beilage“) trifft den Satz nicht.
3. **Zurückgezogene Anträge** (`zehnAntraegeBegehren`): Bis zur Entscheidung nach § 21 kann jede Gemeinde zurückziehen (§ 19 Abs 3). Der Docstring
   sagt nicht, dass `anzahl` nur die nicht zurückgezogenen Anträge zählt; zehn Stattgebungen mit einem Rückzug ergäben sonst `ja`.
4. **`frage_unionsbuerger`:** „nein beim Land“ gilt nicht für Deutsche, die auch die österreichische Staatsbürgerschaft haben. Die Annahme „ohne
   österreichische Staatsbürgerschaft“ fehlt in Frage und Antwort.

## 4. Kleinere Unschärfen

* `@key p43/abs1` deckt den ganzen Absatz, modelliert sind nur Beginn und Dauer (nicht Telefonauskunft, Abendtermin, Internetprüfung). § 20 Satz 4
  (Zustellung) steht nur in Prosa, nicht als `@nicht-modelliert`.
* `p42/abs2`: „der Text nennt keine Frist“, er nennt „innerhalb angemessener Frist“.
* Köpfe „alle Funktionen geben davor `none`“ stimmen nicht: `anhoerungsrecht`, `antragParagraph19`, `verfallMoeglich`, `hoechststrafeCent` und die
  Hilfsfunktionen in `Stimmrecht` haben keine Fassungsgrenze.
* Docstrings über den Satz hinaus: „am 30. März `offen`“ (trifft zu, ist aber nicht bewiesen), „ohne vorherige Einladung nie“ (ein Beispiel).
* `frage_zehn_gemeinden`: „es braucht den stattgegebenen Anträgen“ ist kein Deutsch. `frage_doppelt_eingetragen`: „Welche Strafe“ wird mit „Ja“ beantwortet.
* `vorlageAnLandesregierung` mit Vorlage vor der Entscheidung gibt `ja` (unmögliche Eingabe, anders als bei § 21 nicht abgefangen). „Ohne unnötigen
  Aufschub“ und „unverzüglich“ (§§ 14, 20, 22) prüft kein `…Rechtzeitig`; das sollte im Kopf stehen.
* Prüfblatt: §§ 45 bis 53 sind nicht einzeln geführt, obwohl § 53 auf § 50 Abs 4 wirkt. § 7a regelt nicht die Verschiebung; er schließt E-Mail und Fax
  für Anträge nach § 19 aus, das kommt nirgends vor.

## Gegenprobe Prüfblatt

* §§ 3, 44 und 94a selbst gelesen: keine Wirkung auf die neuen Funktionen.
* Gespeicherte Trefferlisten: VwGH und VfGH keine Treffer, LVwG zwei (LVwG-375-1/2020-R11, Parteistellung). Bestätigt. Für die Justiz-Abfrage liegt in
  diesem Ordner keine Seite, sie ist nicht nachgeprüft.
* VStG § 22 Abs 1 und StGB § 261 Abs 2 in den gespeicherten Seiten gelesen: Die Angaben in `Strafen.lean` passen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Alter am Tag vor dem 16. Geburtstag | Behoben: `sechzehnAm` gibt dort `offen`, beim Stimmrecht wie beim Antragsrecht; Lesart im Kopf mit Verweis auf die Spannung in `Grundlagen.Lebensalter`; Satz und Frage angepasst, der verunglückte Satz ist gestrichen. `sechzehnJahreAm` in `Abstimmung.lean` ist unverändert. |
| 2.2 Einsicht an Samstag, Sonntag, Feiertag | Behoben: `einsichtMoeglich` gibt an diesen Tagen `offen`; im Satz mit 27., 28. und 29. März 2027 belegt. |
| 2.3 Docstring Vorlage an den Landtag | Behoben: 1. Mai `ja`, 3. Mai `offen`, 4. Mai `nein`, alle drei bewiesen. |
| 2.4 Docstring Broschüre | Behoben: 24./25./26. und 17./18./19. April im Docstring und im Satz. |
| 3.1 § 53 | Ausgewiesen: Abstimmungstag und Schlusszeit sind die, an denen das letzte Lokal tatsächlich schließt (Kopf, Docstring); die Frage nennt die Annahme. § 53 selbst bleibt nicht modelliert. |
| 3.2 Beschluss der Gemeindevertretung | Behoben: `antragParagraph19` hat zwei neue Eingaben (Beschluss, Vorlage durch den Bürgermeister samt Auszug). |
| 3.3 Zurückgezogene Anträge | Docstring: `anzahl` zählt zurückgezogene Anträge nicht mit. |
| 3.4 `frage_unionsbuerger` | Annahme ‚ohne österreichische Staatsbürgerschaft‘ in Frage und Antwort. |
| 4 Stellen § 43 Abs 1 und § 20 | Tags auf Sätze eingeschränkt, nicht modellierte Sätze einzeln genannt. |
| 4 § 42 Abs 2 | Begründung berichtigt (angemessene Frist ohne Zahl). |
| 4 Geltungsbeginn | Berichtigt: nur die datierten Funktionen geben `none`. |
| 4 Docstrings über den Satz hinaus | 30. März `offen` bewiesen; die Aussage zur Einladung auf das Beispiel beschränkt. |
| 4 Fragen | Beide Formulierungen berichtigt. |
| 4 Unmögliche Reihenfolge, Aufschub | Handlung vor dem auslösenden Ereignis gibt `none` (`vbgvolksabstg_reihenfolge_unmoeglich`); Lesart im Kopf, dass ‚unverzüglich‘ nicht geprüft wird. |
| 4 Prüfblatt | §§ 45 bis 53 und § 7a im Prüfblatt nachgetragen bzw. berichtigt (Arbeitsunterlage außerhalb des Repositorys). |
