# Review: Oö. LVBG, Zuteilung, Nebenbeschäftigung, Bezüge, Mandate, Jubiläum (§§ 10a, 13, 14, 15, 28, 30a, 30c, 30d, 79 Abs 3, 80 Abs 7), 28. 12. 2026

Geprüft: `OoeLVBG/Zuteilung.lean`, `OoeLVBG/Nebenbeschaeftigung.lean`, `OoeLVBG/Bezuege.lean`, `OoeLVBG/Mandat.lean`,
`OoeLVBG/Jubilaeum.lean`, `Fragen/OoeLandesdienstBezuege.lean`. Zuerst wurden Gesetzestext, Fragen, Signaturen und Grenztage für sich
gelesen (beim Herausziehen der Fragen waren deren Antworten allerdings mit sichtbar), dann die Modelle. Die Gegenbeispiele zu den
Befunden 1 bis 4, 8 und 10 sind mit Lean nachgerechnet; das Fragen-Modul baut mit `--wfail`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

Die Grenztage stimmen mit der eigenen Lösung überein (§ 10a: 91, 92, 365, 366, 457 Tage; § 14: 400,00 und 400,01 Euro, 31. 12. 2014,
Einbringung 1. 6. 2026; § 15 Abs 5: 28. 2. und 1. 3. 2026 und 2031; § 28 Abs 4: 1. 1. 2024, 1. 1. und 2. 1. 2031; § 30a Abs 3: 15. 3.
und 31. 10.). Die Befunde liegen daneben.

## Klasse 1: falsches Ergebnis

1. **`Mandat.freieZeit`, Vertragslehrer.** § 69a Abs 2: „§ 30d ist mit der Maßgabe anzuwenden, dass bei Vertragslehrern die Gewährung der
   erforderlichen freien Zeit bis zum Höchstausmaß von 45 Unterrichtsstunden, bei Bürgermeistern bis zu 90 Unterrichtsstunden möglich ist.“
   `freieZeit` gibt für jede Person 90 bzw. 180, ohne Eingabe und ohne Hinweis. § 69a kommt weder im Modul noch im Prüfblatt vor. Auch
   § 69a Abs 1 (bei § 30a Abs 2 Schuljahr statt Kalenderjahr) fehlt.
   Vorschlag: Eingabe `vertragslehrer` (45/90) oder ausdrückliche Annahme und `none`; § 69a zitieren.
2. **`Nebenbeschaeftigung.darfAusgeuebt`, § 14 Abs 2 fehlt.** `darfAusgeuebt ⟨2026,12,28⟩ false [30000] false false = some true`, auch
   wenn die Tätigkeit nach Abs 2 verboten ist (Befangenheit, Behinderung der Dienstaufgaben). Abs 2 gilt unabhängig vom Entgelt und auch für
   Konsiliarfachärzte (Abs 9 nimmt nur Abs 3 bis 8 aus). Der Docstring („sonst nur ohne Genehmigungspflicht“) nennt die Voraussetzung nicht.
   Vorschlag: `verboten h` als Eingabe, Ergebnis `Wertung`.
3. **`Nebenbeschaeftigung.vorlaeufigErlaubt` gegen Abs 7a Satz 2.** Wer die Grenze bei einer schon zulässig ausgeübten Tätigkeit erstmals
   erreicht, darf sie „jedenfalls bis zur Entscheidung des Dienstgebers“ ausüben. Die Funktion hat dafür keine Eingabe und antwortet auf die
   Frage des Docstrings („darf … ohne endgültige Entscheidung ausgeübt werden?“) am 1. 7. 2026 mit `some .nein`, ebenso bei
   `maengelauftrag`. Vorschlag: Feld `grenzeErstmals`, oder die Funktion auf die Fiktion bzw. Weisung beschränken und so benennen
   (`vorlaeufigGenehmigt`).
4. **`Zuteilung.dauerZulaessig`, Zuteilung über den Jahreswechsel.** Der Zweig `tageImJahr ≤ 91` liest `tageGesamt` nicht.
   `zulaessig { muster with tageImJahr := 60, tageGesamt := 425 } = some .ja`, ebenso mit 91 und 900. Eine solche Zuteilung hat im Vorjahr
   13 Wochen weit überschritten und dauert insgesamt über ein Jahr. Ohne Zustimmung und ohne betriebliche Notwendigkeit ist ihre Fortsetzung
   nicht „ja“; die eigene Lesart des Moduls lässt bei 425 Tagen höchstens `offen` zu.
   Vorschlag: `.ja` nur, wenn auch die ganze Zuteilung nie über Abs 2 hinausging (etwa `tageGesamt ≤ 91`, sonst eigene Eingabe für das
   Vorjahr oder `offen`/Prüfung nach Abs 3).

## Klasse 2: fehlende Voraussetzung oder überzogene Aussage

5. **`Bezuege.lean`, Lesart zu § 15 Abs 4** sagt: „Das Modell gibt dann keinen zusätzlichen Abzug und `offen` über die Gesamthöhe.“ Ein
   `offen` gibt es nicht: `abzugBeurteilung` hat den Typ `Option Rat` und liefert `some 0`. Satz streichen oder den Ausgang einbauen.
6. **§ 15 Abs 4, Ende der Kürzung.** `@key 10000420/p15/abs4` steht an `abzugBeurteilung`; „bleibt bis zu dem Monatsersten aufrecht, der der
   nächsten auf ‚entsprechend‘ lautenden Dienstbeurteilung folgt“ ist weder modelliert noch unter ‚Nicht modelliert‘ genannt.
7. **`Mandat.ausserDienstHoheFunktion`: „Landtagspräsidium“.** § 30c Z 3 nennt nur die Erste Präsidentin bzw. den Ersten Präsidenten (und
   Klubobleute). Docstring und Konstruktor `landtagsPraesidentOderKlubobmann` erfassen dem Wortlaut nach auch Zweite und Dritte Präsidenten.
8. **`Mandat.freistellungZuGewaehren`** gibt `.ja` („zu gewähren“), ohne § 30d Abs 4 („dürfen nicht zu einer erheblichen Beeinträchtigung
   des Dienstbetriebes führen“). Die Begründung „ohne Zahl“ trägt nicht: Das ist eine `Wertung`-Eingabe. Abs 2 („nur dann“) ist zudem eine
   notwendige Bedingung.
9. **Ausgenommene Bedienstete im selben Gesetz** fehlen (die Köpfe nennen nur § 2): § 72a Abs 3 nimmt Verwaltungspraktikanten von §§ 10a,
   15, 28 und 30 bis 30d aus; § 30a Abs 4 letzter Satz und § 23e Abs 3 schließen §§ 10 und 10a in ihren Fällen aus. `Zuteilung.zulaessig`
   beantwortet solche Fälle nach § 10a.
10. **`vorlaeufigErlaubt`, unausgesprochene Annahmen:** genehmigungspflichtig und kein Konsiliarfacharzt. Für beide Gruppen, die ohne
    Genehmigung ausüben dürfen, liefert die Funktion vor Ablauf der zwei Monate `.nein`. In Docstring und Lesarten nennen.
11. **`darfAusgeuebt`, `grenzeErstmals`:** „bis zur Entscheidung“ ist nicht abgebildet; nach einer Untersagung liefert die Funktion weiter
    `some true`. Eingabe `entschieden` oder Annahme im Docstring („es ist noch nicht entschieden“).
12. **Prüfblatt, §§ 81 bis 88:** „keine Stelle nennt §§ 10a, 13, 14, 15, 28, 30a-d“ ist falsch. § 81 Abs 1 nennt § 15 Abs 5 (Frist und
    Kürzung beginnen für Altfälle mit Inkrafttreten der Novelle 2009). Am Ergebnis von `pruefungsKuerzung` ab 1. 8. 2021 ändert das bei
    Fristablauf als `beginn` nichts; die Regel gehört aber in den Kopf. Die Textsuche sollte geschützte Leerzeichen normalisieren.

## Klasse 3 und 4: kleiner

13. **`Nebenbeschaeftigung.lean`, Befund „Unter 401 Euro frei“** ist falsch: 400,50 Euro liegen unter 401 und verlangen das Ansuchen
    (`ansuchenNoetig … [40050] = some true`). Richtig: „Bis einschließlich 400 Euro frei“.
14. `abzugBeurteilung`: Offen bleibt, ob `monatsbezugCent` der Bezug mit oder ohne die entfallene Leistungszulage ist (Basis der 10 %).
    Die Frage rechnet mit „3 000 Euro Bezug“, ohne das zu sagen.
15. `Zuteilung`: unmögliche Eingaben (`tageImJahr := 300, tageGesamt := 10`, oder mehr als 366 Tage im Jahr) liefern ein Ergebnis statt
    `none`. Ob mehrere Zuteilungen eines Jahres zusammenzählen, steht nicht unter ‚Lesarten‘.
16. `Mandat.ausserDienstNationalrat` gilt nach § 30a Abs 3 auch für Bundesrat und Landtag; der Name führt irre.
17. `Jubilaeum.prozente`: Ein Beitritt nach der Fälligkeit ist keine „unmögliche Reihenfolge“, sondern nicht modelliert. Im Kopf „§§ 28“.
18. Zu §§ 30a und 30c wurde keine Rechtsprechung abgefragt (im Kopf offen gesagt); vor dem PR nachholen.

## Gate und Nachprüfung

* `tools/module_erzeugen.py --pruefen` ist rot: Die fünf neuen Module fehlen in `AustrianLawLean.lean` und `site/module.md`. In `stand/`
  wurden in `Ooe-LVBG-10000420.json` keine Einträge für die neuen Paragraphen gesehen.
* `tools/stellen.py` meldet für die neuen Module „kein Text im Zwischenspeicher“; die Tags sind damit maschinell nicht geprüft.
  `tools/zitate.py` ist für alle fünf Module grün, `tools/hinweise.py --nur-fehler` und `tools/stand_daten.py pruefen` ebenfalls.
* Rechtsprechung: Die Abfrage „Oö. LVBG § 14“ (VwGH) ließ sich nicht wiederholen, weil das API-Fenster tagsüber geschlossen ist
  (`ris_gate.py`). Die „0 Treffer“ sind daher nicht unabhängig bestätigt.
* Ohne Wirkung nachgelesen: § 10b (verweist nur auf den Begriff des § 10a), § 12 (Entsendung), § 78a (alte Noten; für Stichtage ab 2021
  ohne Folge). Bei § 81 trifft die Einstufung nicht zu (Befund 12).

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 | § 69a: Eingabe `vertragslehrer` in `Mandat.freieZeit` (45/90), Zitat, @key; § 69a Abs 1 unter Nicht modelliert |
| 2 | `darfAusgeuebt` nimmt die Hindernisse nach § 14 Abs 2 als Eingabe und gibt eine `Wertung` |
| 3 | `Ansuchen.grenzeErstmals`: ja ohne Befristung, mit Untersagung offen |
| 4 | `Zuteilung.tageJeKalenderjahr` (Liste); die Ein-Jahres-Grenze liest die Summe, sobald ein Jahr über 91 Tage liegt |
| 5 | Satz in `Bezuege.lean` berichtigt |
| 6 | `kuerzungBesteht` für Ende der 10 %, mit Beispielen und @key |
| 7 | Konstruktor und Docstring: Erste Präsidentin bzw. Erster Präsident oder Klubobleute |
| 8 | `freistellungZuGewaehren` mit Wertung `beeintraechtigt` (Abs 4) |
| 9 | `Zuteilung.ausgenommen` (§ 72a Abs 3, § 30a Abs 4, § 23e Abs 3, § 81 Abs 3); Köpfe nennen § 72a Abs 3 als Annahme |
| 10 | Annahmen im Docstring von `vorlaeufigErlaubt` genannt |
| 11 | Eingabe `entschieden` |
| 12 | Prüfblatt berichtigt, § 81 Abs 1 im Kopf von `Bezuege.lean` |
| 13 | Befund: „Bis einschließlich 400 Euro“ |
| 14 | Bezugsgröße als Lesart genannt, Frage ergänzt |
| 15 | mehr als 366 Tage je Jahr gibt `none`; Zusammenrechnung als Lesart |
| 16 | umbenannt in `ausserDienstMandat` |
| 17 | Docstring und Kopf berichtigt |
| 18 | Abfrage nachgeholt: §§ 30a, 30c, 69a je 0 Treffer |
