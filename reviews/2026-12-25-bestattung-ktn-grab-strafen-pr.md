# Review: Kärntner Bestattungsgesetz, Grabrecht, Totenbeschau, Strafen

Gegenstand: `AustrianLawLean/KtnBStG/Grab.lean`, `Totenbeschau.lean`, `Strafen.lean` und die Kärntner Fragen in
`AustrianLawLean/Fragen/BestattungGrabStmkKtn.lean`. Zuerst Gesetzestext, Fragen und Signaturen gelesen und eigene Antworten
und Grenztage notiert, dann mit dem Modell verglichen. Keine Rechtsauskunft.

Klassen: 1 falsches Rechtsergebnis, 2 Widerspruch oder unehrlicher Ergebnistyp, 3 fehlende Prüfung, 4 Text.

Übereinstimmend nachgerechnet: § 26 Abs 5 (1. September 2026 rechtzeitig, 2. September nicht), § 26 Abs 6, § 24 Abs 1 und 1a,
§ 26a Abs 5, § 27a, § 29 Einleitung (Subsidiarität), § 16 Abs 2 bis 5, § 23a Abs 2a (weniger als die Hälfte). Die als wirkungslos
eingeordneten §§ 4, 5 und 27 sind nachgelesen: keine Änderung an einem Ergebnis.

## Befunde

### 1 (Klasse 1): Vorrang unter Angehörigen bei der Aschenentnahme fehlt

`Totenbeschau.entnahmeZulaessig`, Frage `frage_ktn_schmuckstueck`. § 23a Abs 2a Satz 2 letzter Halbsatz: „die Verwandten gehen
einander hierbei – auch im Falle einander widersprechender Ersuchen – in der in § 14 Abs. 3 zweiter Satz genannten
Reihenfolge vor.“ Das ist weder Eingabe noch Annahme noch unter „Nicht modelliert“. Verlangt das jüngere Kind die Entnahme und
steht ein widersprechendes Ersuchen einer vorgehenden verwandten Person entgegen, liefert das Modell `some .ja`, und die Frage
antwortet „Ja“ mit einer abschließend wirkenden Bedingungsliste.

Vorschlag: Eingabe `vorgehendesWidersprechendesErsuchen : Bool` (Ergebnis `.nein`), Beispiel dazu, Satz in der Antwort.
Im Docstring sagen, dass `entnommen` die insgesamt entnommene Menge aller Verlangen ist.

### 2 (Klasse 2): „Nein“ zum Vermischen ist fester als das Gesetz

`frage_ktn_vermischen`. § 23a Abs 2 steht nicht in § 29 Abs 1 lit b. Die Antwort „Nein“ übergeht aber lit a und lit j
(Bescheide, Verordnungen; der Befund in `Strafen.lean` sagt selbst „können anders erfasst sein“) und § 23a Abs 1, der in lit b
steht und eine Kennzeichnung verlangt, aus der hervorgeht, „von welcher Leiche“ die Asche stammt. Ob das Vermischen zweier
Aschen in einer Urne damit auch Abs 1 verletzt, ist eine offene Lesart.

Vorschlag: Antwort „Offen“: Das Verbot des Abs 2 selbst ist im Katalog nicht genannt; ob Abs 1, ein Bescheid oder eine
Verordnung greift, ist nicht geprüft. Lesart zu Abs 1 im Kopf von `Strafen.lean` nennen.

### 3 (Klasse 2): Umstrittene Lesart zu § 15 Abs 2 fest verdrahtet

`Totenbeschau.aufbahrungAusserhalb` gibt bei vorhandener Halle ohne Ortsüblichkeit `nichtZuErteilen`. Der Kopf nennt selbst eine
Gegenlesart, aber kein Satz zeigt den Unterschied, und `frage_ktn_kirche` stellt „darf er sie nur erteilen, wenn …“ als
Gesetzesinhalt dar. Das Gesetz nennt an dieser Stelle keinen Versagungsgrund.

Vorschlag: diesen Zweig `offen`; in der Antwort „Ohne Bewilligung nicht“ behalten und den zweiten Satz als Frage der
Auslegung kennzeichnen.

### 4 (Klasse 3): Offene Wertung schlägt Feststehendes

`aufbahrungAusserhalb`: `bedenkenfrei = .offen`, `halleVorhanden = true`, `ortsueblich = .nein` gibt `offen`, obwohl im Modell
beide Ausgänge der offenen Wertung zu `nichtZuErteilen` führen. Entfällt, wenn Befund 3 mit `offen` umgesetzt wird; sonst den
Zweig vorziehen.

### 5 (Klasse 3): Ende der Sperre bei Verdacht fehlt

`Totenbeschau.veraenderungZulaessig`: § 3 Abs 2 sperrt „bis zur Durchführung der behördlichen Erhebungen“. Die Eingabe
`verdacht` sagt nicht, dass die Erhebungen noch ausstehen. Wer nach den Erhebungen (vor der Beschau) `verdacht = true` setzt,
bekommt trotz Zustimmung des Totenbeschauers `nein`.

Vorschlag: Docstring „Verdacht und Erhebungen noch nicht durchgeführt“ oder eigene Eingabe.

### 6 (Klasse 2): „Darf“ und „Zulässig“ aus notwendigen Bedingungen

`bestattungNichtZuFrueh` (Docstring „Die Bestattung darf erfolgen, wenn …“, ohne § 8 Abs 2 und die sanitären Interessen als
Vorbehalt des „Darf“) und `fehlgeburtBeseitigungZulaessig` (`some true` allein aus zwei Tagen; „hygienisch einwandfrei“ wird
nicht geprüft).

Vorschlag: Docstring „frühestens, wenn …; `true` heißt nicht, dass sie erlaubt ist“; die zweite Funktion in
`fehlgeburtFruehestensErreicht` umbenennen.

### 7 (Klasse 4): `verdacht_nur_notfall` ist `rfl` und steht als Schlüsselsatz

In der Modultabelle durch einen anderen Satz ersetzen und im Docstring als Entfaltung ausweisen.

### 8 (Klasse 4): Satzname nicht eindeutig

`Grab.dauer_grenzen` gibt es in mehreren Modulen (unter anderem `BgldBuG/Ausschank.lean`, `BauRG/Bestellung.lean`).
Vorschlag: `benuetzungsdauer_grenzen_ktn`, auch in Modultabelle und `## Befunde`.

### 9 (Klasse 4): Rechtsprechung in `Totenbeschau.lean` unvollständig

„Sonst zu diesen Bestimmungen keine Entscheidung“ trifft nicht zu. Die Suche beim Lvwg nach ‚Kärntner Bestattungsgesetz‘ zeigt
KLVwG-981/5/2018 (Normen § 14 Abs 1, § 8 Abs 4) und KLVwG-2042-2043/11/2021 (§ 15 Abs 2). Beide in Gewerbesachen.
Vorschlag: nennen mit dem Hinweis, dass sie die Normen nicht auslegen, soweit die Texte das beim Lesen bestätigen.

### 10 (Klasse 4): Antworttexte und Kleines

* `frage_ktn_umbettung`: „Umbettung ist ein zulässiger Zweck, wenn Sie ein Interesse glaubhaft machen …“ vermengt Zweck und
  Voraussetzungen. Besser: „Offen. Sie brauchen die Bewilligung des Bürgermeisters. Umbettung ist ein zulässiger Zweck; dazu
  müssen Sie ein Interesse glaubhaft machen, und eine Gefahr muss ausgeschlossen sein. Ob dann bewilligt werden muss, sagt
  das Gesetz nicht.“
* `frage_ktn_mitteilung`: „Ja, sogar spätestens am 1. September 2026; eine Mitteilung erst im Laufe des Herbstes ist zu spät.“
* `Grab.verwahrungEndet`: Bei `uebergeben = true` kommt `ja` auch für Stichtage vor der Auflassung; im Docstring als Annahme
  „Übergabe ist am Stichtag erfolgt“ nennen.

Theoremnamen sonst eindeutig. `tools/stellen.py --streng` prüft die drei Module nicht (keine Stellen-Tags).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Vorrang der Verwandten) | Eingabe `vorgehendesWidersprechendesErsuchen`, mit Beispiel und Frage |
| 2 (Vermischen) | Antwort ist jetzt „Offen“ mit den anderen Wegen zur Strafbarkeit |
| 3, 4 (Halle, nicht ortsüblich) | `offen` statt `nichtZuErteilen`; Lesart im Kopf neu gefasst |
| 5 (Erhebungen) | Bedeutung der Eingabe `verdacht` im Kommentar festgehalten |
| 6 (nur notwendig) | Kommentar zu `bestattungNichtZuFrueh`; `fehlgeburtFruehestensErreicht` umbenannt |
| 7 | `verdacht_nur_notfall` ausgewiesen und aus der Modultabelle entfernt |
| 8 | umbenannt in `benuetzungsdauer_grenzen_ktn` |
| 9 | LVwG Kärnten KLVwG-981/5/2018 ergänzt (Volltext am 25. 12. 2026 gelesen) |
| 10 | Fragen zur Umbettung und zur Mitteilung neu gefasst; Annahme „nach der Auflassung übergeben“ bei `verwahrungEndet` in beiden Modulen ergänzt |

## Schlussdurchsicht (Steiermark und Kärnten)

| Fund | Erledigung |
|---|---|
| `KtnBStG/Totenbeschau.lean`: Die Funktion zu § 10 Abs 3 nannte eine Obduktion ohne Zustimmung allgemein unzulässig; für Krankenanstalten gilt eigenes Recht (§ 10 Abs 2) | umbenannt in `grundlageNachParagraph10Abs3`, sagt nur noch, ob die Grundlage des Abs 3 vorliegt; Abgrenzung im Kopf |
| `KtnBStG/Grab.lean`, `ueberpruefungRechtzeitig`: Aschen-Sonderanlagen, deren frühere Fünfjahresfrist vor dem 1. August 2019 ablief, ergaben `ja` | `offen`, Beispiel auf beiden Seiten |
| `KtnBStG/Grab.lean`, `verwahrungEndet`: Auflassung vor dem 1. Dezember 2018 ergab `nein` | `offen`, Beispiel auf beiden Seiten |
| Frage zur Mitteilung: unklarer Satz zum Herbstanfang, 2. September 2026 nicht genannt | neu gefasst, der 2. September ist belegt |
| `StmkLBG/Grab.lean`, `pruefintervall_verlaengert`: Kommentar nannte den 4. Mai 2025 verspätet, das Modell sagt `offen` | Kommentar berichtigt, 5. Mai 2025 ergänzt |
