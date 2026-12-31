# Review: Tiermehl-Gesetz und Anpassungsverordnungen 2002 und 2004 (29. 12. 2026)

Geprüft: `TiermehlG/{Geltung,Verfuetterung,Strafen}.lean`, `Fragen/TiermehlG.lean` gegen die Gesamttexte (Gesetz 20001064, Verordnungen
20003227 und 20003501). Zuerst wurden die Fragen und Grenztage nur aus dem Text beantwortet, dann verglichen. Ohne RIS- und Web-Abfrage, ohne Build.

## Funde

1. **Klasse 1: Ab 1. Mai 2004 gilt ohne geltend gemachte Ausnahme `verboten`** (`Verfuetterung.ergebnis`, `verboten_ohne_ausnahme`).
   § 3 Abs 2 in der Fassung 2004: „Das Verbot des Abs. 1 gilt nicht, sofern in der Verordnung (EG) Nr. 999/2001 oder der Verordnung (EG)
   Nr. 1774/2002 sowie darauf beruhender Rechtsvorschriften Ausnahmen festgelegt sind.“ Diese Ausnahmen gelten kraft Rechts, nicht erst durch
   Berufung, und sind nicht gelesen. Gegenbeispiel: Milch ans Kalb ist mit `ausnahme := .milch` `offen`, derselbe Sachverhalt mit `.keine`
   `verboten`. Die Annahme steht nur im Modulkopf, nicht beim Ergebnis; der Docstring von `verboten_ohne_ausnahme` („in jeder Fassung“, „Stoffs
   des § 2 Abs 1“, den es seit 2004 so nicht mehr gibt) nennt sie nicht. Vorschlag: `offen`, oder die EU-Ausnahme als `Wertung` im `Fall`.
2. **Klasse 2: Z 5 bei Wiederkäuern fest entschieden** (`Verfuetterung.ergebnis`, Zweig `.fett`; Kopf „Was modelliert ist“). Z 5: „in der
   Ernährung für andere Tiere als Wiederkäuer und als Bestandteil von Zusatzstoffzubereitungen“. Der Kopf sagt, das Modell entscheide nicht, ob der
   zweite Teil eine weitere Voraussetzung oder eine zweite Verwendung ist, und rät zu `offen`. Der Code liefert bei Wiederkäuern aber `verboten`,
   ohne `bedingungen` zu lesen; unter der Lesart „zweite Verwendung“ wäre Fett als Bestandteil einer Zusatzstoffzubereitung ausgenommen.
3. **Klasse 2: „noch nicht in Kraft“ für 1. 1. bis 10. 7. 2001** (`Geltung.stand`, `stand_vor_gelesenAb`; Kopf „nicht geregelt“). Docstrings:
   „wenn das Gesetz an diesem Tag noch nicht in Kraft ist“ und „Vor dem Inkrafttreten gibt es kein Ergebnis“. Nach § 9 Abs 1 gilt das Gesetz seit
   1. Jänner 2001; `none` heißt dort nur „Fassung nicht gelesen“. Am 1. Juni 2001 war das Verfüttern nicht ungeregelt.
4. **Klasse 2: Neuer § 1 (2004) als bloßer Zweck übergangen** (Prüfblatt § 1 „no effect“; Module, „Nicht modelliert“). § 1 in der Fassung 2004
   enthält ein eigenes Gebot: „Tierische Nebenprodukte dürfen in Futter- oder Düngemitteln nur in Übereinstimmung mit der Verordnung (EG)
   Nr. 1774/2002“ (weiter auch 999/2001) verwendet werden. Ein Verstoß kommt unter § 8 Z 4 („verwendet“) in Betracht. Weder modelliert noch als
   nicht modelliert genannt; Düngemittel fehlen ganz.
5. **Klasse 3: Eier als `milch`** (`Verfuetterung`, Kopf „Eier“; `Ausnahme.milch`). Eier vor dem 1. April 2002, wie vorgesehen als `.milch`
   eingegeben, ergeben `ausgenommen`; der Kopf nennt das selbst „falsch“. Ein eigener Konstruktor `eier` (vor 2002 ohne Ausnahme) behebt es.
6. **Klasse 3: Z 1 oder Z 4 ohne Offen-Ausgang** (`Strafen.strafeAm`, `ausgang`). Die offene Lesart ist nur dadurch geführt, dass der Aufrufer die
   `Tat` wählt; `strafeAm ⟨2003,1,1⟩ .verfuettern` gibt ohne Vorbehalt 436000. Der Docstring sollte das beim Ergebnis sagen.
7. **Klasse 3: EU-Stand heute** (`Geltung`, `Verfuetterung`). Die Antworten gelten für jeden Tag ab 2004. Nach Kenntnis des Prüfers, hier nicht
   nachgelesen, ist die Verordnung 1774/2002 aufgehoben (Nachfolgerin 1069/2009) und Anhang IV von 999/2001 mehrfach geändert. Das gehört
   mit „nicht geprüft“ unter „Nicht modelliert“.
8. **Klasse 4: Milch-Frage** (`frage_milch_2004`, `beispiel_milch_2002_und_2004`). Offen ist vor allem, ob § 3 Abs 2 (EU-Recht) Milch ausnimmt; für
   Wiederkäuer erfasst Satz 2 („tierischen Proteinen“) Milcheiweiß dem Wortlaut nach. Die Antwort nennt nur die Begriffsfrage.
9. **Klasse 4: Rind-Frage „Fassung 2001 bis 2002“** (`frage_rind_fischmehl`, `wiederkaeuer_schliesst_fischmehl_aus`): bewiesen nur für
   `.grundfassung`; `.anpassung2002` gilt im Code ebenso, ist aber nicht belegt.
10. **Klasse 4: Wortwahl.** `Strafen`, „Was modelliert ist“: „nach dem Stichtag 1. Jänner 2002“ statt „ab“. `Geltung`: die Überschrift
    ‚Zielbestimmung‘ steht in „…“, das Gesetzeswortlaut vorbehalten ist.

## Stichproben

* Grenztage: 10./11. 7. 2001, 31. 3./1. 4. 2002, 30. 4./1. 5. 2004, 31. 12. 2001/1. 1. 2002 stimmen mit dem Ergebnis aus dem Text überein (bis auf Fund 3).
* Fragen: Schwein Fischmehl ja, Rind nein, Februar 2002 bis 4 360 € stimmen; Milch ab 2004 offen (Begründung: Fund 8).
* Gelatine-Ausnahme ohne Wiederkäuer-Vorbehalt beim Zieltier, Z 1 und Z 3 mit Vorbehalt und Bedingungen, Beträge der Z 1 bis 4: stimmen.
* Prüfblatt „no effect“: § 1 (in der Fassung 2004 nicht haltbar, Fund 4), § 5 (Entfernungspflicht ohne eigene Strafdrohung in § 8 Z 1 bis 3,
  für § 3 ohne Wirkung), § 10 (nur Vollziehung): § 5 und § 10 bestätigt.
* Rechtsprechung: offline nur die Titelsuche laut `INDEX.md` (Vwgh, Lvwg, Vfgh: keine Rechtssätze) nachvollziehbar; Justiz und Volltext nicht gesucht.
* VStG § 22 Abs 1 und § 31: Angaben in `Strafen` stimmen mit den gespeicherten Texten.

## Verdict

Grundfassung und Anpassung 2002 sowie die Strafrahmen sind textgetreu. Vor dem PR Fund 1 bis 4 beheben (kleine Änderungen an `ergebnis`,
Docstrings und „Nicht modelliert“); 5 bis 10 nach Möglichkeit mit.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 EU-Ausnahmen ab 2004 | behoben: ab 2004 entscheidet die Eingabe `bedingungen` (greift eine Ausnahme nach EU-Recht: ja, nein, offen); `verboten_ohne_ausnahme` setzt `nein` |
| 2 Z 5 bei Wiederkäuern | behoben: nur bei `bedingungen = nein` `verboten`, sonst `offen` |
| 3 „noch nicht in Kraft“ | behoben: `none` heißt „Fassung nicht gelesen“ |
| 4 § 1 n. F. | unter „Nicht modelliert“ genannt |
| 5 Eier | eigener Fall `Ausnahme.eier` |
| 6 Z 1 oder Z 4 | Docstring von `strafeAm` nennt die offene Lesart; der Tatbestand bleibt Eingabe |
| 7 EU-Stand | als nicht geprüft unter „Nicht modelliert“ |
| 8 bis 10 | Frage zur Milch neu gefasst, Fassung bei der Rind-Frage genannt, Wortwahl |
