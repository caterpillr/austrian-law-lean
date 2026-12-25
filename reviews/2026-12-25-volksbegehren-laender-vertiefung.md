# Review: Vertiefung Volksbegehren und Volksabstimmung in Kärnten, Salzburg und Wien

Geprüft am 25. Dezember 2026: die neuen Module `KtnVbegG/Anmeldung.lean`, `KtnVbegG/Eintragung.lean`, `KtnVbegG/Ergebnis.lean`,
`SbgVAVbG/Antrag.lean`, `SbgVAVbG/Volksabstimmung.lean`, `WrVbegG/Antrag.lean`, `Fragen/VolksrechteLaender.lean` und die geänderten Köpfe
der drei `Volksbegehren.lean`. Gelesen gegen die Normtexte des RIS; Antworten zu den Fragen und Grenztage wurden vor dem Lesen der
Rümpfe aus dem Wortlaut bestimmt. Nichts gebaut, keine Mutation, kein Gate.

**Ergebnis:** K1: 4, K2: 6, K3: 5, K4: 4.

## K1: falsches Ergebnis gegen das Gesetz

### K1.1 Salzburg: Einspruchsfrist, die an einem Samstag-Feiertag endet, wird als offen geführt
`SbgVAVbG/Volksabstimmung.lean`, `einspruchRechtzeitig`, `einspruch_grenzen`, Annahme (4).

§ 20 Abs 1 erfasst das Ende an einem Sonntag „oder anderen öffentlichen Ruhetag“: keine Verschiebung. Die Funktion prüft nur
`Datum.wochentag ende = 5` und schickt damit auch einen Samstag, der gesetzlicher Feiertag ist, in die Verschiebung. Beispiel im Modul
selbst: Ende Samstag, 25. Dezember 2027; für den 27. Dezember kommt `some .offen`, richtig ist `some .nein`. Ebenso 1. Mai 2027. Annahme (4)
sagt das Richtige („Sonntag oder Feiertag wird nicht verschoben“), der Code widerspricht ihr.

Fix: Zweig `offen` nur, wenn `ende` ein Samstag und `ARG.Feiertage.istFeiertag ende = false` ist. Die Erwartung für 2027-12-27 auf `.nein`
ändern, ein Beispiel mit einem gewöhnlichen Samstag behalten.

### K1.2 Salzburg: jeder nicht behebbare Mangel führt zum Nein
`SbgVAVbG/Antrag.lean`, `feststellung`, `nicht_behebbar_scheitert`, `feststellung_grenzen`, Befund 1;
`Fragen/VolksrechteLaender.lean`, `frage_salzburg_verbesserung`.

§ 19 Abs 1 sagt nur, welche Mängel man beheben lassen kann. Ob ein Volksbegehren vorliegt, entscheidet nach Abs 2, ob der Antrag die
Erfordernisse erfüllt. Ein nicht behebbarer Mangel, der kein Erfordernis zu Fall bringt, schadet nicht. Gegenbeispiel: 10 500 gültige
Erklärungen und eine weitere ohne Geburtsdatum. Der Mangel betrifft die Erklärungen; das Modell gibt `some .nein`. Richtig: die eine
Erklärung zählt nicht, die übrigen genügen. Die Frage zeigt dasselbe: `beispielAntrag` hat schon 10 000 Unterstützungen, das Modell
verneint trotzdem.

Fix: Ein nicht behebbarer Mangel ändert das Ergebnis nicht durch seine bloße Existenz; eine Nachbesserung zählt nicht, geprüft werden die
Erfordernisse des Antrags ohne sie (`unterstuetzungen` = gültige ohne die mangelhaften und nachgereichten). Ob der Mangel ein Erfordernis
verletzt, ist eine eigene Eingabe. `nicht_behebbar_scheitert` entsprechend einschränken; in der Frage `unterstuetzungen := 9999` setzen und
sagen, dass das Nachreichen nicht zählt.

### K1.3 Kärnten: „7 499 Eintragungen reichen nicht“
`Fragen/VolksrechteLaender.lean`, `frage_kaernten_ergebnis`; `KtnVbegG/Ergebnis.lean`, `liegtVor`, Befund „7 500 reichen, 7 499 nicht“.

§ 15 Abs 1 und 2 rechnet die gültigen Eintragungen (Z 2) und die Personen mit Unterstützungserklärung (Z 3) zusammen, dazu § 22 Abs 4.
7 499 Eintragungen und eine Unterstützungserklärung einer anderen Person sind ein Volksbegehren. Die Frage fragt nach Eintragungen, die
Antwort verneint.

Fix: Frage auf „7 499 Personen, Unterstützungserklärungen und Eintragungen zusammen“ umstellen, oder einen Satz mit 7 499 Eintragungen und
einer Unterstützung (`gesamtzahl`, Ergebnis `some true`) dazunehmen. Befund ebenso.

### K1.4 Kärnten: Stichtag an Beginn bzw. Durchführung statt am Einleitungsantrag
`KtnVbegG/Eintragung.lean`, `kundmachungRechtzeitig`; `KtnVbegG/Ergebnis.lean`, `ersatzRechtzeitig`.

§ 22 Abs 3: Ist der Einleitungsantrag vor dem 1. Juli 2025 eingebracht, gilt für das Verfahren das Gesetz von 1975. Beide Funktionen prüfen
den Beginn des Eintragungszeitraums bzw. die Durchführung. Bei einem Antrag vom 1. Juni 2025 mit Beginn im September 2025 antworten sie
mit `.ja`/`.nein` nach neuem Recht. Der Kopf von `Eintragung.lean` sagt selbst, maßgeblich sei der Tag des Antrags.

Fix: beiden den Tag des Einleitungsantrags als Parameter geben (davor `.offen`), Beispiele ergänzen.

## K2: Prosa sagt mehr als das Modell, fehlende Lesart oder Voraussetzung

### K2.1 Online um 20.00 Uhr: § 8 Abs 4 fehlt
`Eintragung.lean`, `rechtzeitig`, Annahme (1), `online_grenze`; `frage_kaernten_online`.

§ 8 Abs 4 Satz 2: Die Möglichkeit ist „um 20 Uhr“ zu deaktivieren. Die Antwort „Ja“ für 20.00 Uhr (Minute 1200) entscheidet eine Grenze,
gegen die diese Bestimmung spricht; sie wird nirgends genannt.

Fix: Minute 1200 als offen führen (Ergebnistyp `Wertung`) oder § 8 Abs 4 als Gegenlesart nennen und die Antwort so fassen: vor 20 Uhr ja, um
20 Uhr selbst offen.

### K2.2 „Die Funktionen mit Stichtag geben davor `none`“ gilt nicht für `loeschung`
`Anmeldung.lean`, Abschnitt Geltungsbeginn und `loeschung`. `loeschung ⟨2023,1,4⟩ none false ⟨2025,1,1⟩` ergibt `.ja`, obwohl das Gesetz
noch nicht galt. Fix: Stichtag einbauen (davor `.offen`) oder den Satz auf `stattgeben` einschränken und die Annahme nennen.

### K2.3 Identität bei der Eintragung fehlt
`Eintragung.lean`, `Person`, `berechtigt` (Docstring „§ 10 und § 12 Abs 2: Darf die Person eine Eintragung tätigen?“). § 12 Abs 2 und 4
verlangen den Identitätsnachweis; bei nicht behobenen Zweifeln ist nicht zuzulassen. `berechtigt` gibt dann `some true`, und „Nicht
modelliert“ schweigt. Fix: Feld `identitaetGeklaert` wie in `Unterstuetzer`.

### K2.4 § 22 Abs 4 und die 2 000 Unterstützungen
`Anmeldung.lean`, „Nicht modelliert“: Die Hinzurechnung alter Erklärungen „steht in `KtnVbegG.Ergebnis`“. § 22 Abs 4 weicht auch von § 7
ab, `Ergebnis.lean` rechnet sie aber nur für § 15 (`gesamtzahl`). Fix: bei `stattgeben` sagen, dass `unterstuetzungen` die gültigen
Alterklärungen einschließt (oder sie als eigene Eingabe addieren), und den Satz berichtigen.

### K2.5 Wien: Lichtbildausweis auch beim Besuch nach § 7 Abs 2a
`WrVbegG/Antrag.lean`, `Erklaerung.persoenlich`, `formalErfuellt`. `persoenlich` heißt „vor dem Magistrat geleistet“; § 7 Abs 1 Satz 3
verlangt den Ausweis nur beim „persönlichen Erscheinen beim Magistrat“. Wer nach Abs 2a zu Hause aufgesucht wird, erscheint nicht, bekommt
im Modell ohne Lichtbildausweis aber `verweigern`. Fix: drei Wege unterscheiden (Erscheinen, Besuch, Beglaubigung); beim Besuch ohne Ausweis
`offen`.

### K2.6 Name und Befund reichen weiter als der Beweis
* `gleichstand_keine_kundmachung` (`Volksabstimmung.lean`) beweist `bejaht … = .nein` und den Tabelleneintrag der Verfassung, nichts über
  `wirkung` oder eine Kundmachung. Der Befund führt ihn als Beleg. Fix: Konjunkt `wirkung t .gesetzesbeschluss ⟨n,n,u,0,0⟩ =
  some .keineKundmachung` (mit Stichtagshypothese) ergänzen.
* `jede_person_einmal` (`Ergebnis.lean`) rechnet drei Beispiele; der Befund sagt allgemein „keine doppelt“. Fix: „im Beispiel“ schreiben oder
  den Allsatz beweisen.

## K3: kleinere Lücken

1. `Anmeldung.lean`, `darfUnterstuetzen` und `stattgeben`: Nach Einbringung des Einleitungsantrags ist die Abgabe deaktiviert (§ 4 Abs 5);
   ein Antrag nach Ablauf der Frist des § 4 Abs 7 (Registrierung gelöscht) erhält trotzdem `some true`. Fix: unter „Nicht modelliert“ bzw.
   als Annahme nennen oder als Eingaben führen.
2. `WrVbegG/Antrag.lean`, `bestaetigung`: § 9 (Pflicht zur Bestätigung endet mit Einbringung des Antrags) fehlt als Bedingung; im Kopf dieses
   Moduls nicht genannt. Fix: Eingabe `antragSchonEingebracht` oder Eintrag unter „Nicht modelliert“.
3. `WrVbegG/Antrag.lean`, `antragVollstaendig` („§ 3 lit a bis d: ist alles da?“): Name, Beruf, Anschrift und eigenhändige Unterschrift der
   Bevollmächtigten (lit c) sind keine Eingabe. Fix: Feld oder ausgewiesene Annahme.
4. `Eintragung.lean`, `mindestoeffnung`: verlangt stets fünf Einträge. Eine Randwoche des Zeitraums oder eine Woche mit Feiertag liefert
   `false`, obwohl § 11 Abs 2 dazu nichts Näheres sagt. Fix: im Docstring auf eine volle Woche ohne Feiertag beschränken.
5. `Volksabstimmung.lean`, `einsichtReicht`: § 7 Abs 5 Satz 3 steht im Zusammenhang der Auflage, wenn die Länge des Antrags keinen Anschlag
   zulässt. Fix: diese Voraussetzung im Docstring nennen.

## K4: Unschärfen

1. `Ergebnis.lean`: Titel nennt §§ 14 und 17 („Vorlage an den Landtag“), modelliert ist davon nichts. Titel kürzen.
2. `Eintragung.lean`, `rechtzeitig`: Es gibt keinen Beginn des Zeitraums; „tag im Zeitraum“ als Annahme auch im Kopf nennen.
3. `klausel_unbeachtlich` gilt nach Definition (`rfl`): im Docstring ausweisen und aus der Modultabelle nehmen.
4. `zugelassen`: Dass § 3 Abs 5 Zulassungsvoraussetzung ist, obwohl § 4 Abs 2 nur Abs 2 und 3 nennt, gehört als Lesart zu den Annahmen.
   Im Befund zum Gleichstand steht das Gesetzeswort ‚andernfalls‘ in der Form für eigene Wörter statt in „…“.

## Prüfblatt

Nachgelesen: K-VbegG §§ 13, 18, 20 (§ 20 neu gefasst, Datenschutz: ohne Wirkung, bestätigt), Sbg. VAVbG §§ 15, 21 (ohne Wirkung,
bestätigt), WVBegG § 9 (nicht ohne Wirkung auf `bestaetigung`, siehe K3.2). Die Abfrage ‚Volksbegehren UND Bevollmächtigte‘ bei den
Landesverwaltungsgerichten (Rechtssätze) ergibt wie vermerkt zehn Treffer; nach Gericht und Normen keiner zu den drei Gesetzen. Die
Grenztagtabelle des Prüfblatts hat keinen Fall mit Feiertag am Samstag (K1.1).

## Ohne Fund

Antworten zu Kurzbezeichnung, zweiter Eintragung, gemischtem Stimmkuvert, Gleichstand, Wiener Klauseln, Ausweis (als Lesart) und
nachgeholter Eintragung stimmen mit dem eigenen Ergebnis überein. Löschfrist 2027/2028, 2 000er-Grenze, Sechs-Wochen-Kundmachung (samt
Fronleichnam), Acht-Wochen-Ersatz, Drittel und Mehrheit bei 36 Abgeordneten und die Zählung mit offenen Kuverts sind stimmig.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1.1 Samstag-Feiertag | `einspruchRechtzeitig` verschiebt nur einen Samstag, der kein Feiertag ist; `einspruch_grenzen` angepasst. |
| K1.2 nicht behebbarer Mangel | `Mangel` hat das Feld `verletztErfordernis`; nur solche Mängel stehen entgegen; Frage mit 9 999 Unterstützungen. |
| K1.3 7 499 Eintragungen | Frage und Befund sprechen von Personen insgesamt. |
| K1.4 Stichtag | `kundmachungRechtzeitig` und `ersatzRechtzeitig` nehmen den Tag des Einleitungsantrags. |
| K2.1 20.00 Uhr | `rechtzeitig` gibt `Wertung`; 20.00 Uhr ist `offen`, § 8 Abs 4 genannt. |
| K2.2 `loeschung` | Anmeldungen vor dem 1. Juli 2025 `offen`; Satz im Kopf eingeschränkt. |
| K2.3 Identität | Feld `identitaetGeklaert` in `KtnVbegG.Eintragung.Person`. |
| K2.4 § 22 Abs 4 und § 7 | Im Docstring von `stattgeben` und unter Nicht modelliert berichtigt. |
| K2.5 Hausbesuch | Feld `besuch`; ohne Ausweis `offen`. |
| K2.6 Gleichstand, `jede_person_einmal` | Konjunkt zu `wirkung` ergänzt; Befund auf Beispiele eingeschränkt. |
| K3.1 bis K3.3 | Als Annahme bzw. unter Nicht modelliert ausgewiesen (§ 4 Abs 5 und 7, § 9, § 3 lit c). |
| K3.4, K3.5 | Docstrings von `mindestoeffnung` und `einsichtReicht` eingeschränkt. |
| K4.1 bis K4.4 | Titel, Annahme zum Beginn, `klausel_unbeachtlich` ausgewiesen, Lesart zu § 3 Abs 5, Zitatzeichen. |
