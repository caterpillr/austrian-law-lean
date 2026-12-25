# Review (zweite semantische Prüfung): GKTG Abschlussregeln und § 11 GKG

Datum: 25. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2). Zuerst eigene Antworten aus den
RIS-Texten (NOR40095045, NOR12028899, NOR12028902, NOR12028903, NOR40095050, NOR40095052, NOR12028907, NOR40095055,
NOR40095067, NOR40095068, NOR40173200, NOR12028921, NOR12028922, NOR40204961) nur zu den Fragen und Signaturen, dann Vergleich
mit dem Modell. Dateien: `AustrianLawLean/GKTG/Sonderfaelle.lean`, `GKTG/Zahlung.lean`, die Änderungen in
`GKTG/Amtshandlungen.lean` und `Fragen/Notargebuehren.lean`. Das erste Review wurde nicht gelesen.

## Gesamturteil

**Noch nicht:** zuerst die Funde 1.1 und 1.2 (falsche Antwort bzw. falscher Betrag) und 2.1, 2.2 beheben. Grenztage, „mehr als ein
Drittel“, die Rundung in § 20, § 6 Abs 1 neben § 11 GKG (bis null) und die Umsatzsteuer-Lücke in § 11 Abs 1 Z 3 GKG stimmen mit
dem Text überein.

| Klasse | Zahl |
|---|---|
| 1 Falsche Rechtsfolge | 2 |
| 2 Unehrlicher Typ / Widerspruch / Umkehrschluss | 2 |
| 3 Fehlende Prüfung | 2 |
| 4 Text | 8 |

## Klasse 1

### 1.1 Genau ein Drittel: § 19 Satz 2 deckelt, die Antwort sagt „Nein, keine Kürzung“

Datei: `Fragen/Notargebuehren.lean`, `frage_rechtshilfe_drittel`; `GKTG/Sonderfaelle.lean`, `mehrereKommissaere`, `paragraph20`.

§ 19 Satz 2: „Dies gilt sinngemäß, wenn bei einem Verlassenschaftsverfahren **außer im Fall des § 20** mehr als ein
Gerichtskommissär einschreitet.“ § 20 erfasst nur Schätzungen ersuchter Notare, die „mehr als ein Drittel“ ergeben (so liest es
auch das Modul).

Bei genau einem Drittel liegt nach dieser Lesart kein Fall des § 20 vor. Es schreiten aber mehrere Notare ein, also ist die
**Summe** ihrer Gebühren mit der Gebühr nach § 13 begrenzt. Das Modul rechnet selbst so: `mehrereKommissaere ⟨2026,3,2⟩ false
false [397420, 60000] 397420 = some 397420`. Die Antwort „Nein“ lässt dagegen den ersuchenden Notar 397420 behalten; mit den 60000
der ersuchten wäre die Grenze überschritten. Wessen Gebühr sinkt, sagt das Gesetz nicht.

Vorschlag: Antwort ändern, etwa: „Nicht nach § 20, der erst bei mehr als einem Drittel kürzt. Dann gilt aber § 19: Alle
beteiligten Notare zusammen bekommen (ohne Erhöhung nach § 5) höchstens die Gebühr für das ganze Verfahren. Wem davon wie viel
abgezogen wird, sagt das Gesetz nicht.“ Dazu ein Satz mit `mehrereKommissaere` bei genau einem Drittel. Im Kopf-Befund „§ 19
Satz 2 und § 20 schließen sich aus“ die Folge an der Grenze nennen.

### 1.2 Verschuldeter Nachtrag: Vergleichsgebühr im heutigen Tarif statt im damaligen

Datei: `GKTG/Sonderfaelle.lean`, `deckelNachtrag`, `nachtragVerschuldet`, `verschuldeter_nachtrag_deckelt`;
`frage_vergessene_liegenschaft`.

LG Eisenstadt 13 R 7/05k (Entscheidungstext) rechnet die gedachte Gebühr „Unter Heranziehung der damals geltenden Bestimmungen
des GKTG“ und zieht davon die damals **tatsächlich bestimmte** Gebühr ab (»Davon sind die bereits bestimmten S 3.972,--
abzuziehen«). Beide Funktionen nehmen einen einzigen Stand `st` für alt und neu und rechnen die alte Gebühr neu aus.

Gegenbeispiel (alt 100 000 Euro, neu 5 000 Euro, nachgerechnet): Stand `euro2002` 35,50 Euro, `vo2010` 42,60 Euro, `vo2023`
55,40 Euro. War die erste Abhandlung vor August 2010, erlaubt `nachtragVerschuldet .vo2023` dem Notar rund 20 Euro mehr, als die
Entscheidung zulässt; dem Erben entstehen Mehrkosten. Die Frage rechnet fest mit `.vo2023` und setzt stillschweigend voraus, dass
auch die erste Gebühr nach diesem Stand bestimmt wurde.

Vorschlag: `deckelNachtrag (stAlt : Stand) (alt neu bestimmt : Nat) := gebuehr13 stAlt (alt + neu) - bestimmt`, dazu die
Obergrenze `gebuehr13 stNeu neu`. Mindestens aber in Docstring und Antwort sagen: „wenn auch die erste Gebühr nach den heutigen
Beträgen bestimmt wurde; sonst zählt der damalige Tarif“.

## Klasse 2

### 2.1 „Barauslagen und Umsatzsteuer sind damit nicht beurteilt“ ist falsch

Datei: `Fragen/Notargebuehren.lean`, Docstring von `frage_vergessene_liegenschaft`.

Der Rechtssatz RES0000064 spricht vom Gebührenanspruch, die Entscheidung dahinter (13 R 7/05k) hat die Barauslagen aber
ausdrücklich beurteilt: »Sonst gebühren dem Gerichtskommissär über die schon 1995 verzeichneten Barauslagen keine weiteren mehr,
weil sich sein Aufwand bei einer Einbeziehung der Liegenschaft EZ 599 diesbezüglich nicht erhöht hätte.« Umsatzsteuer wurde auf
den begrenzten Betrag gerechnet (»inklusive S 1.552,60 an USt«).

Vorschlag: „Das Gericht hat auch keine zusätzlichen Barauslagen zugesprochen, die erst durch die Nachtragsabhandlung entstanden
sind.“ Dieselbe Stelle belegt die Differenzrechnung: Sie ist nicht nur eine eigene Lesart, sondern so rechnet die Entscheidung
(Kopf von `Sonderfaelle.lean`, „Der Rechtssatz sagt nicht, wie …“, und Docstring von `deckelNachtrag` ergänzen).

### 2.2 `ersatzfaehig`: „nicht angemessen“ macht den ganzen Posten zu „nein“

Datei: `GKTG/Sonderfaelle.lean`, `ersatzfaehig`.

§ 10 Abs 1: „die **angemessenen Kosten** notwendiger Ermittlungen“. „Angemessen“ begrenzt die Höhe. Bei überhöhten, aber
notwendigen und vom Notar ersuchten Ermittlungen ist der angemessene Teil zu ersetzen. `ersatzfaehig (.ermittlung .nein .ja true)`
ergibt `.nein`, also nichts.

Vorschlag: nur `notwendig` (und das Ersuchen) entscheiden über das Ob; die Angemessenheit als Betrag führen (angemessener Betrag
als Eingabe, `min`) oder bei `angemessen = .nein` `.offen` mit dem Hinweis, dass der angemessene Teil zu ersetzen ist.

## Klasse 3

### 3.1 § 12 Abs 3: Die Sätze gelten gerade für den Hof nicht

Datei: `GKTG/Sonderfaelle.lean`, `anerben_nicht_getrennt`, `anerben_beide_richtungen`.

„Bei Amtshandlungen nach anerbenrechtlichen Vorschriften“ geht es um Höfe; dafür liegt § 13 Abs 2 nahe (sagt der Docstring
selbst). Beide Sätze rechnen nur `gebuehr13` (Abs 1). Der Befund gilt also für den untypischen Fall. Vorschlag: im Docstring und
in der Modultabelle „ohne den Hoftarif des § 13 Abs 2“ deutlich nennen oder ein Beispiel mit `gebuehr13Lw` ergänzen. Außerdem
heißt `anerben_nicht_getrennt` anders, als er beweist (Monotonie); der Vergleich mit getrennten Gebühren steht im anderen Satz.

### 3.2 § 9 Z 1 lit b: „oder“ wird zu „und“, ohne Kennzeichnung

Datei: `GKTG/Sonderfaelle.lean`, `Verrichtung.wegzeit`.

Text: „außerhalb der Kanzlei **oder** außerhalb der für die Abhandlung von Amtstagen bestimmten Räume“. Docstring: „außerhalb der
Kanzlei **und** der für Amtstage bestimmten Räume“. Die Lesart ist vernünftig, gehört aber als solche benannt, mit einem Beispiel
(Amtshandlung im Amtstagsraum).

## Klasse 4

1. `GKTG/Amtshandlungen.lean`, „Nicht modelliert“: „Die §§ 23, 24 und 26 außer der Rundung sind nicht modelliert.“ § 24 Abs 3 ist
   in `Zahlung.lean` modelliert. Vorschlag: „§§ 23, 26 und § 24 Abs 1 und 2“.
2. `theorem uebergang_grenzen` gibt es viermal im Projekt (auch `BPGG/Uebergang1993BPGG.lean`,
   `WGG/MietzinsNachEigentumsuebertragung.lean`, `KGEG/Hoehe.lean`); AGENTS.md verlangt eindeutige Namen. Vorschlag:
   `uebergang25_gktg_grenzen` (Modultabelle mitändern).
3. Antworten mit Fachjargon: „beides **Lesarten**“ (`frage_haftung_geschwister`) und „eine **Lesart** des Modells“
   (`frage_vergessene_liegenschaft`). Vorschlag: „Der Gesetzestext lässt beides zu.“ bzw. „Wie die Mehrkosten gerechnet werden,
   folgt der Rechnung in dieser Entscheidung.“
4. `frage_kind_ueberschuldet`: „darf das Gericht … auch ganz absehen“. § 11 Abs 1 Z 1 GKG ordnet an: „**ist** … ein niedrigerer
   Betrag festzusetzen oder von einer Zahlungsverpflichtung abzusehen“. Vorschlag: „muss das Gericht weniger festsetzen und darf
   dabei bis auf null gehen“.
5. `Haftung.festgesetzt` / `haftungUebrige`: Docstring „Summe“ der festgesetzten Beträge, gerechnet wird `voll - (a - betrag)`.
   Wegen des Aufrundens in `anteil` ist die Summe der Anteile bis zu einige Zehncent höher (drei gleiche Anteile von 1 000 Euro:
   1 000,20). Als „volle Gebühr weniger Erlass“ bezeichnen. Die Funktion kennt nur einen Begünstigten; das nennen.
6. `gkg_weiter_als_gktg`: Docstring allgemein („Was § 6 GKTG zulässt …“), Satz nur für beide Wertungen `.ja` und den 2. März
   2026. Vorschlag: „Sind beide Voraussetzungen bejaht, …“.
7. `gruendeGebot`: § 6 Abs 3 betrifft die Ermäßigung nach § 6, § 5 Abs 1 letzter Satz die Erhöhung nach § 5 Abs 1. Für die
   Ermäßigung nach § 11 GKG und die Erhöhung nach § 5 Abs 2 ordnet der zitierte Text nichts an; `false` bedeutet dort nicht
   „Gebot verletzt“. Im Docstring eingrenzen.
8. `andere_sache_wie_inventar` entfaltet nur Definitionen (`rfl`); im Docstring als ausgewiesen kennzeichnen.

## Geprüft ohne Fund

* Rechtssätze und Entscheidungen: Abfragen ‚GKTG §8‘ (1 Treffer, RES0000064) und ‚GKTG §6‘ (1 Treffer, RES0000086) wiederholt,
  Ergebnis wie im Kopf. Volltextsuche ‚Gerichtskommissionstarifgesetz‘ (4 Treffer) gelesen: LG Ried 6 R 6/17z (§ 54a ZPO) und
  LG St. Pölten 10 R 23/06v (Amtsbestätigung) ändern an diesen Regeln nichts. Das Zitat aus 13 R 305/05h stimmt. Zusätzlich
  ‚GKG §11‘ (Justiz): 0 Treffer; diese Abfrage fehlt im Kopf von `Zahlung.lean` und kann ergänzt werden.
* Prüfblatt, drei „no effect“: § 26 (Vollziehung), Art XVI (Umsetzung von Unionsrecht), Art XII § 1 BGBl. I Nr. 68/2008
  (Inkrafttreten, Aufträge nach dem 31. 12. 2008; § 22 Abs 1 Z 1 bleibt gleich). Keine Auswirkung auf die neuen Regeln.
* Frühere Fassungen §§ 8, 9, 19, 20 GKTG und § 11 GKG (1970, 2015) wie in den Köpfen beschrieben.
* `python3 tools/stellen.py --streng`: keine Meldung zu `GKTG/`, `10002206` oder `10002173`. Die übrigen Fehler des Laufs stammen
  aus anderen Modulen (Texte fehlen im Zwischenspeicher). Die geprüften Dateien tragen keine Stellen-Schlüssel und werden davon
  nicht erfasst.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `frage_rechtshilfe_drittel` nennt jetzt § 19 Satz 2; neuer Satz `genau_drittel_deckelt`; Befund im Kopf ergänzt. |
| 1.2 | `deckelNachtrag`, `nachtragVerschuldet` rechnen mit dem damaligen Tarif und der bestimmten Gebühr (Eingaben); Beispiele für drei Stände; Entscheidungstext am RIS nachgelesen und im Kopf zitiert. |
| 2.1 | Antwort und Kopf sagen, dass die Entscheidung keine zusätzlichen Barauslagen zugesprochen hat. |
| 2.2 | `ersatzfaehig` entscheidet nur über den Grund (notwendig, Ersuchen); die Höhe begrenzt `ermittlungsErsatz`. |
| 3.1 | Satz heißt `anerben_monoton`; Docstring sagt, dass er für Höfe nicht gilt. |
| 3.2 | Lesart im Docstring genannt. |
| 4 (1) bis (8) | Alle übernommen (§ 24 Abs 3, Satzname `uebergang25_gktg_grenzen`, Fachwörter, ‚muss‘ in § 11 GKG, Haftung, Docstrings, Rechtsprechungsabfrage). |
