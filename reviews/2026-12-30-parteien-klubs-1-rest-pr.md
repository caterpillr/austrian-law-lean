# Review vor dem PR: Parteienförderung Burgenland und Steiermark (30. 12. 2026)

Verglichen: `BgldParteienfoerderung/Foerderung.lean`, `StmkParteienfoerderung/Foerderung.lean`, `Fragen/ParteienLaender.lean` mit den geltenden Gesamttexten
(Bgld. PaFöG 2024, 20001470; PFöLVG, 20000209). Erst die Antworten aus dem Wortlaut, dann das Modell. Ohne RIS, ohne Build. Frühere Fassungen nicht gelesen.

## Klasse 1: Rundung und Ungleichungsaussagen

1. **`StmkParteienfoerderung.parteiJahresanteil` ist `offen`, obwohl § 13 das Ergebnis festlegt.** Gerundet wird nur, wenn der Stimmanteil auf den Cent aufgeht.
   § 13 rundet aber den Förderbetrag nach § 3 Abs 4. Beispiel: 100 000 Wahlberechtigte, 3 Parteien, 1 von 3 Stimmen: 50 000 + 373 333,33… = 423 333,33… Euro,
   also 423 300 Euro; das Modell sagt `offen`. Behebung: den Bruch `z = sockelJeParteiCent * summe + st * stimmen` bilden und direkt auf Vielfache von
   `q = 10000 * summe` runden (`2 * (z % q)` gegen `q`; Gleichheit `offen`), Prüfung `summe = 0 ∨ summe < stimmen` behalten; Beispiel ergänzen; den Befund
   „Der Steigerungsanteil geht nur glatt auf …“ anpassen.
2. **Bgld `## Befunde`, Valorisierung:** „Die Abweichung zum Ausgangsbetrag ist höchstens 50 Cent (`valorisiert_nah`)“ ist falsch. Der Satz vergleicht mit dem
   ungerundeten Eingabewert; vom Ausgangsbetrag des Gesetzes weicht der valorisierte Betrag beliebig weit ab. Behebung: „zum ungerundeten valorisierten Wert“.

## Klasse 2: Sachliche Widersprüche

3. **`frage_bgld_hoechstsumme`: „Nein. Die Höchstsumme … beträgt 300.000 Euro“.** § 11 valorisiert § 4 Abs 1 erster Satz (auch die 100 000 Euro Außenwerbung)
   jährlich ab 2021; der geltende Betrag steht nicht im Gesetz. Ob 310 000 Euro zu viel sind, ist offen (die Frage zum Jahresbetrag daneben sagt das richtig).
   Behebung: Antwort „Offen: mit dem Ausgangsbetrag wäre es zu viel; maßgeblich ist der nach § 11 kundgemachte Betrag“; der Satz zeigt beide Seiten, etwa
   `¬ grenzeEingehalten 31000000 9000000 ∧ grenzeEingehaltenMit 32000000 10000000 31000000 9000000`.
4. **§ 5 Abs 3 gilt für „Mandataren und Mitgliedern“.** `Spendenart.mandatar`, Docstrings und Befunde nennen nur Mandatare. Ein Mitglied mit 500 Euro wird als
   `.gewoehnlich` geprüft und als `ueberschritten` gemeldet. Behebung: Art als „der Partei zuordenbarer Mandatar oder zuordenbares Mitglied“ benennen (etwa
   `mandatarOderMitglied`), Befund und Docstring ändern.
5. **Docstring `spendenHoechstCent`: „`neuAntretend` … nur …, wenn beide Jahre (Wahljahr und Jahr davor) zutreffen“.** Die Grenze gilt je Kalenderjahr; § 5 Abs 2
   gibt das Fünffache im Wahljahr und ebenso im Jahr davor. Behebung: „wenn das Kalenderjahr der Spende das Wahljahr oder das Jahr davor ist“.
6. **`spendeEinhaltungMit … .beides` ist zwischen 100 und 500 Euro `offen`** (Beispiel 200 Euro). Eine neu antretende Partei darf nach Satz 2 jedenfalls das
   Fünffache annehmen; Satz 3 erhöht nur. Behebung: bei `.beides` bis `5 * grund` `eingehalten`, darüber `offen`; Beispiel anpassen.
7. **Stmk-Kopf: § 17a Fassung LGBl. Nr. 117/2025 „seit 23. Dezember 2025; Vorfassung“.** Nach § 18a Abs 4 tritt § 17a mit 1. Jänner 2026 in Kraft; der Zusatz
   „; Vorfassung“ ist ein Satzrest. Behebung: „mit 1. Jänner 2026 (§ 18a Abs 4)“.

## Klasse 3: Zu weit gehende Aussagen, fehlende Fälle

8. **`spendeEinhaltung`: „Bis 100 Euro ist jede Spende zulässig, bei jeder Art.“** § 5 Abs 1 übernimmt § 6 PartG (Spendenverbote unabhängig von der Höhe), und
   dieser ist nicht modelliert. Geprüft ist nur der Höchstbetrag. Behebung: „Bis 100 Euro hält jede Spende den Höchstbetrag ein; die Verbote nach § 6 PartG
   (§ 5 Abs 1) sind nicht geprüft“, ebenso unter „Nicht modelliert“.
9. **`rateCent` und Befund „Die vier Raten sind gleich groß“:** Im Jahr einer Landtagswahl gilt für die Raten vor und nach dem Wahltag ein verschiedener
   Prozentanteil (§ 2 Abs 4). Behebung: Docstring und Befund auf „außerhalb eines Wahljahres“ einschränken.
10. **`frage_stmk_busse` und Stmk-Kopf, Übergang:** Die Frage spricht von „der Landtagswahl“ ohne Datum und wendet §§ 15a, 17a in der Fassung ab 1. Jänner 2026
    an. Eine Wahl vor 2026 liegt vor dieser Fassung, die Vorfassung ist nicht gelesen. Der Kopf („Die Höchstbeträge des § 15a gelten seit 20. September 2019“)
    behauptet unveränderte Beträge ohne gelesene Vorfassung. Behebung: in Frage und Antwort „Landtagswahl nach dem 1. Jänner 2026“; den Satz im Kopf auf das
    Inkrafttreten der Bestimmung ohne Aussage zu den Beträgen kürzen.

## Klasse 4: Kleinere Unschärfen

* Stmk „Nicht modelliert“ nennt `januarBetrag`; die Funktion heißt `januarBetragCent`.
* Stmk „Nicht modelliert“: Der Punkt zu gemeinsamen Wahlvorschlägen (§ 15a Abs 1) steht unter „§ 4 bis § 6g“.
* Stmk Befund „eine Grenze, die vom Ausgabenbetrag abhängt“: gemeint ist, sie hängt von der Art der Wahl ab.
* `Spendenart.nichtImLandtag`: Gemischte Spenden (nur teilweise zweckgewidmet) sind nicht erfasst; der nicht gewidmete Teil bleibt an die einfache Grenze
  gebunden. Unter „Nicht modelliert“ nennen.
* Prüfblatt (nicht Teil des PR): „no effect“ bei § 4 Abs 2 (Schlussteil: anteilige Anrechnung ändert die Summe), § 5 Abs 1 (Verbote nach § 6 PartG) und
  § 5 Abs 4 (Sachzuwendungen zählen nicht) trifft nicht zu; zu § 5 Abs 3 steht „not modelled“, er ist modelliert.

## Erledigung

Jeder Fund ist gegen den Gesamttext geprüft. A1, B5, D1 und D2 stammen aus `2026-12-30-buendel-aussagen-pr.md`.

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `parteiJahresanteil` rundet den genauen Bruch nach § 13 (`bruchAufHundertEuro`), Mitte bleibt `offen`; Beispiele (423 300 Euro, Mitte, `unmoeglich`, Vergleich mit `aufHundertEuro`) und Befund angepasst. |
| 2, D2 | Behoben: Befund und Docstring sagen ‚ungerundeter valorisierter Wert‘. |
| 3, A1 | Behoben: Antwort ‚offen‘; der Satz zeigt beide Seiten (Ausgangsbeträge und ein höherer kundgemachter Betrag). |
| 4 | Behoben: Art heißt `mandatarOderMitglied`; Befund und Docstring nennen Mandatare und Mitglieder. |
| 5 | Behoben: `neuAntretend` heißt Kalenderjahr der Spende ist Wahljahr oder Jahr davor. |
| 6 | Behoben: `beides` bis zum Fünffachen `eingehalten`, darüber `offen`; als Lesart mit Gegenlesart im Kopf. `spendenHoechstCent .beides` bleibt `offen`. |
| 7 | Behoben: § 17a in Kraft mit 1. Jänner 2026 (§ 18a Abs 4), Satzrest entfernt. |
| 8 | Behoben: Docstring und ‚Nicht modelliert‘ nennen § 6 PartG als nicht geprüft. |
| 9 | Behoben: `rateCent` und Befund auf Jahre ohne Landtagswahl eingeschränkt. |
| 10 | Behoben: Frage nennt eine Landtagswahl nach dem 1. Jänner 2026; der Kopf nennt nur das Inkrafttreten. |
| B5 | Behoben: beide Antworten sagen, dass der Satz nur ohne Anpassung rechnet. |
| D1 | Behoben: Der Satzteil zum § 4 Abs 2 Schlussteil ist als Wortlaut ohne Satz gekennzeichnet. |
| Klasse 4: `januarBetrag`, gemeinsame Wahlvorschläge, ‚Ausgabenbetrag‘ | Behoben (`januarBetragCent`; eigener Punkt zu § 15a Abs 1 Sätze 3 und 4; Grenze hängt von der Art der Wahl ab). |
| Klasse 4: gemischte Spenden | Behoben: unter ‚Nicht modelliert‘ genannt. |
| Klasse 4: Prüfblatt | Nicht geändert: Das Prüfblatt gehört nicht zum PR. Die Einwände sind hier festgehalten. |
