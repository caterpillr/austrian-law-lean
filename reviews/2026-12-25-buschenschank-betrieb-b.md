# Semantische Prüfung: Buschenschank-Betrieb, Steiermark und Wien (25. 12. 2026)

Geprüft: `AustrianLawLean/StmkBuG/Betrieb.lean`, `WrBuG/Betrieb.lean`, `WrBuG/Standort.lean`, `Buschenschank/Fristen.lean`,
die Köpfe von `StmkBuG/Ausschank.lean` und `WrBuG/Ausschank.lean` und die Fragen Steiermark und Wien in
`Fragen/BuschenschankBetrieb.lean`, gegen den gespeicherten RIS-Text und `judikatur-wien.txt`. Antworten und Grenztage
wurden vorher aus dem Wortlaut bestimmt. Nicht gebaut.

Grenztage: Stmk § 3 Abs 3 (Montag, 1. 6. 2026: Frist 8. 6., ab 9. 6.), Wien § 4 Abs 3a (Beginn 4. 7. 2026: 12. 6. ja,
13. 6. offen, 14. 6. nein), § 5 Abs 2 (Zukauf 1. 10. 2026: 1. 10. 2028 offen), § 4 Abs 3e (1. 2. bis 30. 11.; Woche ab
8. 6. ohne Feiertag, Woche ab 1. 6. mit Fronleichnam) stimmen mit dem Code überein. Die Strafliste in `WrBuG.strafbar`
entspricht § 12 Abs 1.

## Klasse 1: falsches Ergebnis

1. **`WrBuG.regelstandortZulaessig`: Das Verbot gewerblich wirkender Räume fehlt.** § 4 Abs 1 Satz 2 und 3 verbietet Räume,
   die anderen als landwirtschaftlichen Erwerbszwecken dienen und einen gewerblichen Betrieb annehmen lassen (Ausnahme:
   Heurigenbuffet bzw. die dort genannten Gewerbe). Für solche Räume, etwa nach Abs 2 angemietete oder betriebseigene mit
   zweitem Gewerbe, liefert die Funktion `some .ja`. Das steht auch nicht unter `## Nicht modelliert`; das Prüfblatt führt
   Abs 1 als modelliert. Die Steiermark hat dafür `raeumeZulaessig`. Behebung: Eingaben für beide Merkmale und die
   Ausnahme, mit Beispiel auf beiden Seiten.

## Klasse 2: irreführend oder nicht gekennzeichnet

2. **`WrBuG.vorschreibungOffensteht` und `frage_wien_ein_nachbar`: § 7 Abs 4c fehlt.** Zugunsten erst nach Errichtung
   zugezogener Nachbarn ist eine Vorschreibung nur zur Vermeidung einer Gefahr für Leben oder Gesundheit zulässig. Ein
   solcher Nachbar ohne Gefährdung ergibt `some .ja`. Der Kopf nennt Abs 4c als nicht modelliert, Funktion und Antwort
   nennen die Annahme nicht. Behebung: Eingaben `spaeterZugezogen` und `gesundheitsgefahr`, oder die Annahme im
   Doc-Kommentar und in der Antwort nennen.
3. **`WrBuG.preisregelErfuellt` und `frage_wien_saft`: Die Kennzeichnung fehlt.** § 10 Abs 1 verlangt auch, das günstige
   Getränk „besonders zu kennzeichnen“. Die Frage „Genügt ein Viertel Traubensaft um 6,00 Euro?“ wird mit „Ja“ beantwortet.
   Auch `## Nicht modelliert` erwähnt die Kennzeichnung nicht. Behebung: Antwort „Beim Preis ja; das Getränk muss
   zusätzlich besonders gekennzeichnet sein“ und Kopfzeile ergänzen, oder ein Eingabefeld.
4. **`WrBuG.alkoholAusschankVerboten`: Schweigen wird als „nicht verboten“ gelesen.** `false` ergibt `some false`, also auch
   für ein nicht störendes Kind; § 8 Abs 2 selbst verweist auf das Ausschankverbot des Wiener Jugendschutzgesetzes. Die
   Funktion reicht zudem nur die Eingabe durch. Behebung: bei `false` `none`.
5. **`StmkBuG.alsEigenerWein`: „im eigenen Betrieb mit Kellerwirtschaft erzeugt“ fehlt** (§ 1 Abs 1). Eigene Trauben, die
   fremd gekeltert wurden, ergeben `some true` auf die Frage „Zählt der Wein als eigener?“. Die Voraussetzung steht auch
   nicht unter `## Nicht modelliert`. Behebung: Eingabe, oder Doc-Kommentar auf die Herkunft des Rohprodukts beschränken und
   die Lücke nennen.
6. **Steiermark: § 5 Abs 1 lit a (Getränke: Glühwein, Glühobstwein, Mineral- und Sodawasser, Fruchtsäfte, Milch) ist weder
   modelliert noch als nicht modelliert genannt.** Der bisherige Hinweis „Die Menge der Getränke und Speisen (§ 5)“ wurde aus
   `StmkBuG/Ausschank.lean` gestrichen; dort steht jetzt nur „Speisen (§ 5)“. `StmkBuG/Betrieb.lean` nennt § 5 nur bei den
   Speisen, das Prüfblatt führt § 5 als modelliert. Behebung: unter `## Nicht modelliert` eintragen.
7. **Steiermark § 7: Es fehlen die Tatbestände des Abs 1 und der zweite Anlass des Abs 2.** Modelliert sind nur Höhe und
   Stufen. Die Liste lit a bis e (ohne § 1 Abs 1a und § 6 Abs 4) und die Bestrafung „wegen unbefugter Ausübung des
   Gastgewerbes“, die in Abs 2 mitzählt, stehen weder im Modell noch unter `## Nicht modelliert` oder in der Lesart zur
   Zählung. Behebung: beides im Kopf und in der Docstring von `folgeNachStrafe` nennen.
8. **`## Befunde` in `WrBuG/Betrieb.lean`: „Aufgabe der Betriebsstätte endgültig“.** § 5 Abs 2 sagt nur „erlischt“. Wer
   wieder eine Betriebsstätte in Wien hat, kann nach § 1 wieder berechtigt sein; `erloschen_grenzen` beweist nichts über
   Dauer. Behebung: „Aufgabe der Betriebsstätte lässt das Recht erlöschen (ohne Frist)“.
9. **Rechtsprechung in `WrBuG/Standort.lean`, VwGH 84/01/0032 X01: „grundsätzlich“ fehlt.** Der Rechtssatz sagt, die
   unbefristete Beschränkung gelte „grundsätzlich auch über das Ausschankjahr hinaus“. Behebung: Wort ergänzen.

## Klasse 3: Namen und Prosa

10. `StmkBuG.raeumeZulaessig`: Der Parameter `gewerblichErscheinend` steht für zwei kumulative Merkmale (dient anderen als
    landwirtschaftlichen Erwerbszwecken **und** wirkt gewerblich). Wer nur das Erscheinungsbild eingibt, erhält zu Unrecht
    `false`. Behebung: zwei Eingaben oder ein Name, der beides sagt.
11. `WrBuG.zweiterStandortZulaessig`: „Zulaessig“ prüft nur, ob § 5 Abs 1 nicht entgegensteht; Anmeldung, Gebiet, Zeit
    bleiben ungeprüft. Behebung: etwa `einStandortGebotSteht_nichtEntgegen`, oder das in der Docstring sagen.
12. Unbestimmte Begriffe als `Bool` (AGENTS.md verlangt `Wertung`): `schwer` in `StmkBuG.folgeNachStrafe`,
    `gewerblichErscheinend`, `stoertRuheUndOrdnung`. Behebung: `Wertung` oder die Annahme an der Funktion nennen.
13. `## Befunde` in `WrBuG/Betrieb.lean` nennt `erloschen` (Definition) als Beleg; der Satz heißt `erloschen_grenzen`.
14. `StmkBuG/Betrieb.lean`, `## Lesarten`: „entscheidet das Modell nicht“ und „Gezählt werden rechtskräftig bestrafte
    Übertretungen“ passen schlecht zum Befund „beim zweiten [schweren Verstoß] sechs Monate“. Behebung: sagen, dass die
    Aufruferin die Nummer bestimmt, und den Befund ohne Festlegung auf die Zählung formulieren.
15. `StmkBuG.verlaengerungNutzbar`: `untersagt` meint eine fristgerechte Untersagung; § 3 Abs 4 (spätere Untersagung) und der
    Rahmen der Angaben bleiben außen vor. Behebung: Docstring ergänzen.

## Klasse 4: Kleinigkeiten

16. „Jede Funktion nimmt einen Stichtag“ (`WrBuG/Betrieb.lean`, `WrBuG/Standort.lean`) stimmt nicht für
    `untersagungsdauerZulaessig`, `jeLiterNichtTeurer`, `inSaison`.
17. `WrBuG.strafbar` gilt erst ab 1. 4. 2023, § 12 laut Kopf seit 25. 10. 2013; den Grund (Liste nennt Abs 3e bis 3g in der
    Fassung von § 4) nennen.
18. `WrBuG.wochentageZulaessig` prüft die genannten Vorbedingungen (eine Woche, keine Doppel) nicht;
    `preisregelErfuellt` nimmt 0 ml an.
19. `frage_wien_fuenf_tage`: Die vier Tage gelten außerhalb des Betriebsstandortes **und der sonstigen Betriebsflächen**;
    die Antwort nennt nur den Betriebsstandort.
20. `WrBuG/Standort.lean`, `## Nicht modelliert`: Die übrigen Voraussetzungen des § 4 Abs 3a (besondere Gelegenheit in einem
    Heurigengebiet, nur für deren Dauer) fehlen in der Liste.

## Prüfblatt und Rechtsprechung

* Nachgeprüft: Wien §§ 6, 9, 13, 14 (kein Effekt bzw. nicht; im Kopf genannt, § 13 entfallen), Steiermark § 3 Abs 4 bis 6
  (nicht; im Kopf genannt), Steiermark §§ 7a, 8, 9 (kein Effekt außer § 8 Abs 3; zutreffend). Abweichend vom Prüfblatt sind
  Wien § 4 Abs 1 (Fund 1) und Steiermark § 5 (Fund 6) nicht vollständig modelliert; Wien § 7 Abs 4c hat Wirkung (Fund 2).
* Abfrage wiederholt (`judikatur "BuschenschankG Wr" --gericht Vwgh`): 17 Treffer wie angegeben. ECLI und Inhalt von
  95/01/0233 X01 und X05, 84/05/0154 X03 und 83/04/0295 X05 passen zum gespeicherten Text (Ausnahme: Fund 9).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | behoben: `Raeume` mit den Merkmalen aus § 4 Abs 1 Satz 2 und 3 (`standort_grenzen`) |
| 2 | behoben: § 7 Abs 4c als Eingaben (`nachbarschutz`, Frage angepasst) |
| 3 | Kennzeichnung nicht modelliert, in Kopf, Docstring und Frage genannt |
| 4 | behoben: `none` statt `false` |
| 5 | behoben: Eingabe `imEigenenBetriebErzeugt` |
| 6 | unter „Nicht modelliert“ genannt |
| 7 | unter „Nicht modelliert“ genannt |
| 8 | Befund berichtigt |
| 9 | „grundsätzlich“ ergänzt |
| 10 | behoben: drei Eingaben statt einer |
| 11 | umbenannt in `gleichzeitigerStandortAusgenommen` |
| 12 | unverändert `Bool`: die Aufruferin stellt die Tatsache fest, der Docstring sagt „(festgestellt)“, wo es darauf ankommt |
| 13 | Befund nennt jetzt den Satz `erloschen_grenzen` |
| 14 | Wortlaut zur Zählweise berichtigt |
| 15 | Docstring berichtigt |
| 16 | Satz eingeschränkt |
| 17 | Grund für den 1. 4. 2023 genannt |
| 18 | behoben: Doppelnennungen zählen einmal, andere Woche und 0 ml ergeben `none` |
| 19 | Frage berichtigt |
| 20 | unter „Nicht modelliert“ ergänzt |
