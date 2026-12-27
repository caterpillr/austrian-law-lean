# Semantische Gegenprüfung: PsychG 2013 §§ 12a bis 12j (27. 12. 2026, zweiter Durchgang)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Gegenstand: `PsychG/{Anerkennung,Dienstleistung}.lean`, `Fragen/PsychologenAnerkennung.lean` und die kleinen Änderungen daneben. Zuerst
Gesetzestext, Fragen und Signaturen (eigene Antworten notiert), dann Modell, erst danach der erste Bericht. Ohne Lean-Lauf (die Module
lagen nicht gebaut vor) und ohne RIS-Abfrage; Beispiele sind von Hand aus den Definitionen abgelesen. Klassen: 1 falsches Rechtsergebnis,
2 unehrlicher Typ, Umkehrschluss oder Widerspruch, 3 fehlende Prüfung, 4 Text. `A` = `PsychG/Anerkennung.lean`,
`D` = `PsychG/Dienstleistung.lean`.

Die eigenen Antworten auf die Fragen stimmen mit dem Modell überein, ebenso die Grenztage (2. und 3. Juni 2026, Strafregisterauszug,
Gastlehre am 6., 7., 8. und 9. März, Fortsetzung bis 2. März 2028). Die Zitate in „…“ der drei Dateien stehen wörtlich in den
zwischengespeicherten RIS-Texten. § 50 Abs 9 nennt „§§ 12a bis 12k“; Inhaltsverzeichnis und Text der Gesamtfassung vom 27. Dezember 2026
enden bei § 12j. Eine künftige oder frühere Fassung mit § 12k liegt im Zwischenspeicher nicht.

## Klasse 1

Kein Fund.

## Klasse 2

1. **`D:dienstleistungZulaessig`.** § 12h Abs 6 Satz 2: Der Bundesminister hat „die Ausübung von Tätigkeiten gemäß Abs. 1 zu untersagen“.
   Die Funktion sagt `ja`, ohne die Untersagung zu kennen; auch wem die Tätigkeit untersagt ist, bekommt `ja`. Vorschlag: Eingabe
   `untersagt : Bool` (dann `nein`); im Docstring sagen, dass die Meldung nach Abs 2 eigens zu prüfen ist (`meldungZeitgerecht`,
   `meldungVollstaendig`) und `nein` nur heißt, dass § 12h die Ausübung nicht trägt.
2. **`A:berechtigtNachAnerkennung`.** § 12b Abs 6: „Die Berechtigung zur Berufsausübung … entsteht erst mit Eintragung“. Das ist eine
   notwendige Bedingung. `berechtigtNachAnerkennung true true true true = true` sagt „berechtigt“, auch wenn die Berechtigung später
   entzogen ist oder ruht (`PsychG.Berufsliste`). Vorschlag: als Entstehung benennen (`entstehungNachAnerkennung`, Docstring: späteres
   Ruhen und Entziehen nicht geprüft).
3. **`A:fortsetzungVollstaendig`.** § 12b Abs 5 Satz 3 regelt nur die „Aussetzung des Verfahrens von länger als sechs Monaten“.
   Bei `lang = false` liefert die Funktion `true` ohne jeden Nachweis (`false false false false false = true`): Schweigen wird zu
   „vollständig“. Vorschlag: `Option Bool` mit `none` bei kurzer Aussetzung, oder die Funktion `zusatznachweiseErfuellt` nennen und das im
   Docstring sagen.
4. **`A:zugangZurAbschlusspruefung`.** § 12i Abs 1: „Im Ausland erworbene Urkunden über eine erfolgreich absolvierte postgraduelle
   Ausbildung … gelten als Nachweis für den Zugang“. Bei `postgraduell = false` sagt die Funktion `some false` („kein Zugang“), obwohl
   § 12i zu anderen Urkunden schweigt. Die Voraussetzung „im Ausland erworben“ ist keine Eingabe; eine inländische Ausbildung
   (Zugang nach § 12 Abs 5) bekäme ebenfalls `some true` oder `some false`. Vorschlag: Eingabe `imAusland`; `none`, wenn nicht im Ausland
   oder nicht postgraduell; im Docstring sagen, dass `some false` nur heißt, die Urkunde gilt nicht nach § 12i als Nachweis.
5. **`A:neueNachweiseNoetig`** gegen den Modulkopf. Der Kopf sagt: „Die Funktionen mit einem Tag geben für frühere Tage `none`.“
   `neueNachweiseNoetig ⟨2019, 1, 1⟩ ⟨2020, 1, 1⟩` ergibt `some true`. Vorschlag: `none` vor `inkraft` wie bei `einzustellen`, mit Beispiel.

## Klasse 3

6. **`@key` ohne Rechnung.** `A:teilzugangZuGewaehren` trägt `p12g/abs2` („Die §§ 12a bis 12f sind anzuwenden“), rechnet aber nur Abs 1;
   `A:taetigkeitImLehrgangErlaubt` trägt `p12c/abs1`, liest aber weder die Bewertung (Z 3) noch das Dienstverhältnis (Z 4);
   `A:entscheidungRechtzeitig` trägt `p12b/abs3/satz3` („gilt nicht als Aufforderung zur Vorlage fehlender Dokumente“) ohne Eingabe dazu.
   Vorschlag: die Schlüssel durch `@nicht-modelliert` mit Grund ersetzen oder auf die berechneten Stellen beschränken.
7. **`D:meldungVollstaendig`, `bescheinigungAktuell`.** Nach § 12h Abs 2 Z 1 muss aus der Bescheinigung hervorgehen, dass die Person die
   Befähigungsnachweise „besitzt und die … Psychologie berufsmäßig im Herkunftsstaat rechtmäßig ausübt“. Eingabe ist nur ihr Alter;
   die Meldung kann `ja` sein, ohne dass der Inhalt feststeht. Vorschlag: Eingabe `bescheinigungInhalt` oder Annahme im Docstring.
8. **`A:entscheidungRechtzeitig`, `ausgesetzt = true`.** Auch am zweiten Tag nach dem Einlangen ist das Ergebnis `offen`, obwohl die vier
   Monate des § 12b Abs 3 nach keiner Lesart um sind (eine Aussetzung verkürzt die Frist nicht). Vorschlag: `offen` nur, wenn das
   Ergebnis ohne Aussetzung nicht `ja` ist.

## Klasse 4

9. **`site/befunde.md`:** § 50 Abs 9 ist eine Inkrafttretensbestimmung, keine „Übergangsbestimmung“. Der Verweis auf den fehlenden § 12k
   ist ein Befund am Text; nach `AGENTS.md` (8a) gehört so etwas eher nach `site/fehler/` als unter „Spannungen“.
10. **Satznamen nicht eindeutig:** `nachweis_beispiele`, `fristen_beispiele`, `einstellung_beispiele` (`A`) gibt es auch in anderen
    Modulen. Vorschlag: Zusatz `_plg12`.
11. **`D:Gastlehre`:** § 12j Abs 1 nennt „Berufssitz oder Dienstort“; die Feldnamen und Docstrings nennen nur den Berufssitz.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `dienstleistungZulaessig` hat die Eingabe `untersagt`. |
| 2 | Umbenannt in `entstehungNachAnerkennung`; Docstring nennt die Grenze. |
| 3 | Umbenannt in `zusatznachweiseErfuellt`; Docstring nennt die Grenze. |
| 4 | `zugangZurAbschlusspruefung` hat die Eingabe `imAusland` und gibt sonst `none`. |
| 5 | `neueNachweiseNoetig` gibt `none` für eine Aussetzung vor dem 1. Jänner 2025. |
| 6 | `@key` durch `@nicht-modelliert` mit Grund ersetzt. |
| 7 | Annahme zum Inhalt der Bescheinigung im Docstring von `meldungVollstaendig`. |
| 8 | Während einer Aussetzung gilt innerhalb der Frist `ja`, erst danach `offen`. |
| 9 | Befundtext: Inkrafttretensbestimmung. Eine Seite unter „Fehler“ wurde nicht angelegt. |
| 10 | Sätze umbenannt (`_plg12`). |
| 11 | Docstring der Gastlehre nennt „Berufssitz oder Dienstort“. |
