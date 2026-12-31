# StKBFG 2019 (Sozialstaffel, Kürzung, Betriebsmonate, Überbrückungshilfe): zweite Prüfung vor dem PR

## Gelesen

`StKBFG/Sozialstaffel.lean`, `StKBFG/Kuerzung.lean`, `StKBFG/Ueberbrueckung.lean`, `Fragen/KinderbetreuungFoerderungSteiermark.lean`,
die Änderung an `StKBFG/Betreuung.lean`. Gesetzestext: §§ 1, 3, 4, 9, 10, 29a, 28c, DVO 2023 §§ 4 und 5, ältere Fassungen der
§§ 3, 4, 9, 10 aus den gespeicherten RIS-Seiten. Zuerst der Text mit eigenen Antworten, dann das Modell, danach das frühere Review
(`reviews/2026-12-30-stkbfg-sozialstaffel.md`). Aus den Abschnitten ‚ohne Wirkung‘ bzw. ‚nicht geprüft‘ des Prüfblatts
nachgelesen: §§ 2, 6, 28 und 28a. Alle drei Einstufungen halten. Keine Abfragen an das RIS.

## Bestätigt

- Alle 40 Tabellenwerte (§ 9 Abs 2, § 10 Abs 2), die neun Obergrenzen und die Untergrenzen der Stufen stimmen (Abgleich je Zeile
  per Skript). Schritt 250,86 Euro; 3 386,67 Euro Stufe 10, 3 386,68 Euro Stufe 11.
- Kürzung 10/30/50/70/100 und 20 je Monat, wortgleich seit 1. 1. 2024; 407 minus vereinbarte Stunden; Zahlung bis Ende des zweiten
  Folgemonats; 63/37; Fenster von `gesetzstaffel` und `gesetzstaffelTagesmutter`; 23./24. Dezember.
- `wochenBetrag` (nach dem ersten Review ergänzt) teilt richtig; zur Verwendung siehe Fund 2.
- Wörtliche Zitate der drei Modulköpfe stehen im Text (Skript und `tools/zitate.py`). `tools/stellen.py`: 0 Fehler, 0 Warnungen.
  Der ganze Build lief in dieser Prüfung nicht.

## Funde

Klassen: 1 falsches Ergebnis, 2 schwerwiegend (fehlende Voraussetzung oder Ausnahme), 3 Ungenauigkeit, 4 Prosa. Klasse 1: keine.

1. **Klasse 2, `Fall`, `Fall.voraussetzungen`, `ersatzMonat`:** § 9 Abs 1 Z 1 zweiter Satz sagt, dass ‚in den in § 4 Abs. 4
   beschriebenen Anlassfällen der Sozialstaffel-Beitragsersatz gewährt wird‘ (verspäteter Antrag auf Ausnahmegenehmigung). `Fall`
   kennt das nicht. Wer bei voll gekürzter Personalförderung `gruppeFoerdert := false` setzt, erhält `some 0`. Der Tag
   `@key p9/abs1` führt den Satz als modelliert. Vorschlag: Eingabe für den Anlassfall nach § 4 Abs 4, die neben
   `gruppeFoerdert` und `nurWegenKinderzahl` genügt. Ob das ‚wobei‘ nur für wochenweise geöffnete Einrichtungen gilt, als Lesart
   nennen. Den Mindestbetriebszeitraum von einer Woche als nicht modelliert ausweisen.
2. **Klasse 2, `ersatzMonat` mit `wochenBetrag`:** § 9 Abs 5 dritter und vierter Satz gewähren bei wochenweiser Einschreibung in
   den Hauptferien den Ersatz wochenweise. `ersatzMonat … 250000 0 8 false true false` (Hauptferien, kein voller Betriebsmonat)
   gibt `some 0`, und `wochenBetrag 0` bleibt 0. Richtig rechnet nur der Aufruf mit `vollerBetriebsmonat := true` und danach
   `wochenBetrag`; das steht nirgends. Vorschlag: eigene Funktion `ersatzWoche` (Monatsersatz mit Hauptferien und vollem Monat,
   dann geteilt durch vier) mit Beispiel, und im Docstring von `ersatzMonat` sagen, dass er nur die monatsweise Gewährung abbildet.
3. **Klasse 3, `Fall`, `tagesmutterVoraussetzungen`, `tabelle`:** § 9 Abs 1 und § 10 Abs 1 gelten für Kinder ‚bis zum
   Schuleintritt‘. Das ist weder Eingabe noch Annahme; `tabelle .kindergarten 10` liefert `some .abDrei`. Vorschlag: Feld
   `vorSchuleintritt` in beiden Voraussetzungen oder ausdrückliche Annahme im Kopf.
4. **Klasse 3, `ferienBetriebswochen`, `frage_stmk_ferien`:** Bei drei oder mehr Wochen neben den Weihnachtsferien ist die Antwort
   ganz `none`. Zwei Wochen zählen aber in jeder Lesart; offen ist nur die dritte (so schon der Vorschlag im ersten Review,
   Fund 6). Vorschlag: sichere Mindestzahl und mögliche Höchstzahl getrennt ausgeben; in der Antwort ‚zwei Wochen zählen sicher,
   die dritte ist offen‘.
5. **Klasse 3, `frage_stmk_ohne_nachweis`:** Gefragt ist, ob der Kindergarten den ermäßigten Beitrag verrechnen kann. § 9 Abs 6
   sagt ‚maximal der Elternbeitrag der höchsten Einkommensstufe‘: weniger darf er. Die Antwort ‚Nein‘ ist auf diese Frage falsch.
   Vorschlag: ‚Haben Sie darauf Anspruch?‘ fragen.
6. **Klasse 3, `tabelle` (Zweijährige):** Für Kindergarten und heilpädagogischen Kindergarten ist ab 2 fest `abDrei` gewählt, für
   alterserweiterte Gruppe und Kinderhaus bleibt dieselbe Wendung ‚ab dem 3. Lebensjahr‘ offen. Der Docstring nennt die Lesart
   nicht, kein Satz zeigt den Unterschied (AGENTS.md, offene Lesarten). Vorschlag: für 2 auch dort `none`.
7. **Klasse 3, `## Befunde` in `Sozialstaffel.lean`:** ‚höchstens der Höchstbeitrag und kein Ersatz‘ nennt nur
   `ohne_unterlagen_kein_ersatz`; die erste Hälfte hat nur ein Beispiel. Vorschlag: Satz zu `hoechstbeitragMonat` mit
   `unterlagen = false` ergänzen.
8. **Klasse 3, Tags `@key p9/abs6`, `@key p9/abs1`:** Sie decken den ganzen Absatz, also auch Nachzahlung, Aufbewahrung und
   Kontrolle, die der Kopf als nicht modelliert führt. Vorschlag: satzweise `@key` und `@nicht-modelliert`.
9. **Klasse 4, `monatsbeitrag`:** Die Tabelle geht von Einschreibung ‚an 5 Tagen pro Woche‘ aus; das ist weder Eingabe noch
   Annahme. Vorschlag: unter Lesarten nennen.
10. **Klasse 4, `gesamtkuerzung_hoechstens_hundert`, `kuerzung_ab_fuenf`:** Beide entfalten nur die Definition, stehen aber als
    Befund und Schlüsselsatz in der Modultabelle. Vorschlag: im Docstring als ausgewiesen kennzeichnen.
11. **Klasse 4, Übersichtsseite:** Die Frist ‚bis zum 20.‘ (§ 3 Abs 5 Z 6) steht noch nicht unter `site/beitraege/fristen/`
    (AGENTS.md 3c: im selben Paket). Vorschlag: Zeile samt Modul und Prüfsumme ergänzen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (Anlassfall § 4 Abs 4) | `Fall.anlassfallAbsVier` und `nurWochenweise`, `Fall.gruppeErfuellt` und `voraussetzungen` als `Option Bool`: für nur wochenweise geöffnete Einrichtungen gewährt, sonst offen (`spaeter_antrag_offen`); Lesart im Dateikopf |
| 2 (wochenweiser Ersatz) | Neue Funktion `ersatzWoche` mit Beispiel |
| 3 (bis zum Schuleintritt) | Als Annahme unter Lesarten und im Docstring genannt |
| 4 (Ferien neben Weihnachten) | Antwort nennt die zwei sicheren Wochen; die Frage belegt beides |
| 5 (ohne Nachweise) | Frage auf den Anspruch umgestellt |
| 6 (Zweijährige im Kindergarten) | Lesart und Gegenlesart im Docstring von `tabelle`; `tabelle_zweijaehrige` zeigt den Wert |
| 7 (Höchstbeitrag ohne Satz) | `ohne_unterlagen_hoechstbeitrag` |
| 8 (Stellen-Tags) | Tags je Satz, die übrigen Sätze als nicht modelliert benannt |
| 9 (fünf Tage) | Unter Lesarten genannt |
| 10 (entfaltende Sätze) | Als ausgewiesen gekennzeichnet, nicht mehr Schlüsselsätze |
| 11 (Frist bis zum 20.) | Keine Übersichtszeile: Die Fristenseite kennt nur Dauern ab einem Ereignis, nicht „bis zum 20. des Folgemonats“, und die Frist trifft nur Tageseltern mit dieser Förderung |
