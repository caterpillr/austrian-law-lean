# Review: Wasseranschluss (NÖ WLAG, Oö. WVG 2015, Vlbg. WVG)

Geprüft gegen die RIS-Texte (Stand 29. 12. 2026). Klasse 1: falsches Ergebnis oder irreführende Aussage. 2: fehlende Bedingung oder Grenze. 3: Wortlaut, Doku.
Die Grenzwerte 50 m (NÖ, OÖ) und 100 m (Vlbg) sowie die Beträge und Ersatzfreiheitsstrafen (NÖ § 12 Abs 2 und 3, Vlbg 7 000 Euro) stimmen.

## NÖ Wasserleitungsanschlussgesetz

- `NOeWLAG/Anschlusszwang.lean:123` `anschlusszwang`, **1**: § 2 Abs 1 Z 6 befreit nur „für den Wasserbedarf zu Betriebszwecken“, Z 5 nur „soweit“. Modell: `z5`/`z6 = some true` ergibt `nichtBesteht` für die ganze Liegenschaft, also auch für den Haushaltsbedarf.
- `Fragen/WasserAnschluss.lean:29` `frage_noe_anschluss_60m`, **1**: Z 3 misst ab „deren Grenze“ der Liegenschaft. Die Frage sagt „Mein Haus liegt 60 m … entfernt“ und antwortet „Nein“. Bei einer Grundgrenze unter 50 m ist das falsch.
- `NOeWLAG/Anschlusszwang.lean:41` Rechtsprechung, **1**: Der LVwG-Rechtssatz sagt nur, die Ausnahme sei „über Antrag mit Bescheid festzustellen“. „Stützt die Lesart … der Bescheid nur feststellt“ trägt er so nicht.
- `NOeWLAG/Anschlusszwang.lean:93` Feld `z2`, **2**: Z 2 verlangt eine Anlage, „auf welche die Voraussetzung des § 4 Abs. 2 nicht zutrifft“ (keine wirtschaftliche Bedrohung). Weder Eingabe noch Doc noch „Nicht modelliert“.
- `Fragen/WasserAnschluss.lean:21` `frage_noe_anschluss_30m`, **2**: § 1 Abs 1 verlangt Versorgungsbereich und gemeinnütziges öffentliches Unternehmen. Die Frage nennt beides nicht (nur `muster` setzt es) und antwortet „Ja“.
- `NOeWLAG/Anschlusszwang.lean:91` Feld `z1`, **3**: „im Zeitpunkt der Inbetriebnahme … bereits bestehende“ Anlage, die den Bedarf deckt; der Doc sagt nur „bestehende eigene Anlage“.
- `NOeWLAG/WCSpuelung.lean:81` `uebergangGenehmigt`, **1**: § 13 Abs 4 verlangt, dass die Spülung beim Inkrafttreten bestand und „entsprechend § 2a Abs. 1 Z 1 bis 3“ betrieben wird. Eingabe ist nur das Meldejahr, Ergebnis trotzdem `some true` (auch für 1900).
- `NOeWLAG/WCSpuelung.lean:81`, **2**: § 13 Abs 2: Im Bereich des Verbands Triestingtal und Südbahn gilt das Gesetz ab „31. Dezember 1965“. Dort endet die Frist früher; 1971 ergibt trotzdem `some true`. Nicht erwähnt.
- `NOeWLAG/WCSpuelung.lean:71` `voraussetzungen`, **2**: § 2a Abs 1 gilt „in Gebäuden mit Aufenthaltsräumen“. Weder Eingabe noch unter „Nicht modelliert“.
- `Fragen/WasserAnschluss.lean:47` `frage_noe_wc_brunnen`, **2**: Antwort „Ja, aber nur mit Genehmigung“ lässt aus: „Vor Inbetriebnahme … zu bestätigen“ (§ 2a Abs 2; ohne Bestätigung strafbar, § 12 Abs 1 Z 10).
- `NOeWLAG/WCSpuelung.lean:45` Befund `entziehung_nur_bei_z1_bis_z3`, **3**: `entziehungPflicht` hat kein Z-4-Argument; der Satz prüft nur zwei Belegungen und beweist weder „nur“ noch etwas über Z 4. Er setzt zudem eine erteilte Genehmigung voraus.
- `NOeWLAG/WCSpuelung.lean:15`, **3**: „§ 2a … neu eingefügt“ am 7. 12. 2016 ist aus den Texten nicht belegt; § 13 Abs 4 verweist für Altfälle von 1969 auf § 2a. Ein RIS-Fassungsdatum ist nicht notwendig das Datum der Einfügung.
- `NOeWLAG/Strafen.lean:95` `strafbar` und Befund `:46`, **1**: § 12 Abs 4 nennt nur „§ 125 und § 126 Abs. 1 Z 5 StGB“. Eingabe `gerichtlichesDelikt` und Befund sagen „ein gerichtliches Delikt“; bei einem anderen Delikt ergäbe sich fälschlich `some false`.
- `NOeWLAG/Strafen.lean` „Geltungsbeginn“, **3**: „keine Aussage“ für Taten vor dem 7. 12. 2016 gilt nur für `hoechstbetragAm`, nicht für `strafbar` und `ersatzstrafeTage`.

## Oö. Wasserversorgungsgesetz 2015

- `OoeWVG/Ausnahmen.lean:98` `ausnahmeAnschluss`, **1**: § 6 Abs 2 gilt nur „für Objekte mit zum Zeitpunkt des Entstehens der Anschlusspflicht bestehender eigener Wasserversorgungsanlage“. Keine Eingabe; ohne solche Anlage ergibt sich `some true`.
- `OoeWVG/Ausnahmen.lean:91` `erloeschen`, `erloeschen_grenze`, **1**: § 7 Abs 2 verlangt die Vorlage „innerhalb von fünf Jahren und sechs Monaten“. `befundVorgelegt` kennt keinen Zeitpunkt; `erloeschen 67 true = some false`, obwohl eine Vorlage nach Fristablauf das Erlöschen nicht verhindert. Auch „nicht älter als sechs Monate“ fehlt.
- `OoeWVG/Ausnahmen.lean:75` `antragRechtzeitig`, **2**: „spätestens binnen vier Wochen“. Mit Hinweis ist auch Tag 400 nur `none`; eine Verschiebung des Fristendes erklärt höchstens wenige Tage, danach steht „verspätet“ fest.
- `OoeWVG/Ausnahmen.lean:58` „Nicht modelliert“, **2**: Die vier Voraussetzungen des § 7 Abs 1 (Befund, Menge, keine Verbindung, keine hygienische Gefährdung) sind weder modelliert noch als fehlend genannt; genannt ist nur die Befristung.
- `OoeWVG/Anschluss.lean:89` `anschlusspflicht`, **2**: Bewilligte Ausnahmen (§ 6 Abs 2) und nach § 14 Abs 5 fortwirkende alte Ausnahmen sind keine Eingabe; Ergebnis `besteht`. § 14 Abs 5 wird nirgends genannt.
- `OoeWVG/Anschluss.lean:78` `Objekt`, **2**: Objektbegriff (§ 3 Z 4) und Vorhandensein einer Gemeinde-Wasserversorgungsanlage (§ 5 Abs 1) sind weder Eingabe noch genannte Annahme.
- `OoeWVG/Ausnahmen.lean:20`, **3**: „§ 5 Abs 5 Satz 2 und 4“ zitiert tatsächlich Satz 3 und 4.
- `OoeWVG/Ausnahmen.lean` Befund `kosten_grenze`, **3**: Dass die Ausnahme scheitert, beweist `kosten_zu_niedrig_scheitert`, nicht `kosten_grenze`.

## Vorarlberger Wasserversorgungsgesetz

- `Fragen/WasserAnschluss.lean:102` `frage_vbg_strafe`, **1**: § 11 Abs 3: „von der Bezirkshauptmannschaft“ zu bestrafen. Die Frage nennt die Gemeinde als Strafbehörde und die Antwort bestätigt das stillschweigend.
- `VbgWVG/Anschluss.lean:148` `versorgungsbereichZulaessig` und Befund `:49`, **2**: § 3 erlaubt „nur bebaute oder zur Bebauung bestimmte Grundstücke“ bis 100 m. Die Funktion prüft nur die Entfernung und heißt „zulässig“.
- `Fragen/WasserAnschluss.lean:94` `frage_vbg_eigene_quelle`, **2**: § 4 Abs 4 hat drei Bedingungen. Die Antwort lässt „die Einräumung von Rechten gemäß § 9 nicht erforderlich“ aus.
- `VbgWVG/Anschluss.lean:99` Feld `eisenbahn`, **2**: § 4 Abs 2 lit a befreit „Betriebswasserleitungen“, und nur „soweit“; das Modell befreit das ganze Bauwerk samt Wohnzweck.
- `VbgWVG/Anschluss.lean:164` ff., **3**: `zwang_schliesst_recht_aus`, `offen_bleibt_offen` prüfen je nur ein Beispiel, die Namen und Befunde sind allgemein formuliert; `frage_vbg_strafe` entfaltet nur eine Konstante.

Nicht geprüft: Rechtsprechung außerhalb der NÖ-Auszüge (auch das Vlbg-LVwG-Zitat und die Trefferzahlen), Dokumentnummern, Fassungsdaten und frühere Fassungen, spätere Verordnungen, `site/`, `stand/`, kein Lean-Build.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| NÖ § 2 Abs 1 Z 5 und Z 6 | `anschlusszwang`: Eingabe `bedarf`, Z 6 nur für den Betriebsbedarf; Z 5 ergibt `nurSoweit` |
| NÖ § 2 Abs 1 Z 1 und Z 2 | Doc ergänzt; Eingabe `z2Bedrohung` (§ 4 Abs 2) |
| NÖ Fragen (30 m, 60 m, Brunnen, WC) | Versorgungsbereich, Grundstücksgrenze, Land und Bestätigung vor Inbetriebnahme genannt |
| LVwG-Rechtssatz | nur noch, was er sagt; die Wirkung ohne Bescheid ist als Lesart genannt |
| NÖ § 13 Abs 4 und Abs 2 | Eingaben Bestand und Betrieb nach § 2a Abs 1 Z 1 bis 3; Verbandsgebiet mit 1967/1968/1969 |
| NÖ § 2a Abs 1, Befund zu Z 4 | Annahme „Gebäude mit Aufenthaltsräumen“ genannt; Satz umbenannt und Befund berichtigt |
| NÖ § 12 Abs 4 | nur § 125 und § 126 Abs 1 Z 5 StGB; Funktion heißt `nichtAusgeschlossen` |
| NÖ § 12 Geltungsbeginn | Kopf sagt, welche Funktion die Zeit prüft |
| OÖ § 6 Abs 2 | Eingabe `bestandBeiEntstehen` |
| OÖ § 7 Abs 2 | `erloeschen` mit Vorlagemonat; verspätete Vorlage hindert das Erlöschen nicht |
| OÖ Antragsfrist | Tag 29 bis 33 offen (§ 33 Abs 2 AVG), ab 34 verspätet |
| OÖ § 7 Abs 1 | als nicht modelliert mit allen Voraussetzungen genannt |
| OÖ § 14 Abs 4 und 5, § 6 Abs 2 | Eingaben `altAnschluss`, `ausnahmeBewilligt` |
| OÖ § 3 Z 4, § 5 Abs 1 | Annahme im Kopf |
| OÖ Zitat § 5 Abs 5, Befund `kosten_grenze` | Satz 3 und 4; Befund nennt `kosten_zu_niedrig_scheitert` |
| OÖ Rechtsprechung | Die Angabe „kein Rechtssatz zu §§ 5 und 6“ war falsch: VwGH Ra 2019/07/0119 zu § 6 Abs 2 Z 4 ergänzt |
| Vlbg § 11 Abs 3 | Frage nennt die Bezirkshauptmannschaft |
| Vlbg § 3 | Funktion heißt `innerhalbEntfernungsgrenze` |
| Vlbg § 4 Abs 4, Abs 2 lit a, Abs 3 | Frage nennt alle drei Bedingungen; lit a nicht für Wohnzwecke; Eingabe `ausnahmeBewilligt` |
| Vlbg Befunde | `kein_recht_neben_zwang` für jede Eingabe; die allgemeinen Aussagen ohne Allsatz entfernt |
| Vlbg § 4 frühere Fassung | verglichen; `anspruchAm` gilt ab 26. April 1999 |

## Zweites Review (29. 12. 2026)

Unabhängig, ohne Kenntnis der Antworten des Modells begonnen. Zeilen: Fund und Erledigung.

| Fund | Klasse | Was getan wurde |
| --- | --- | --- |
| `uebergangGenehmigt`: § 13 Abs 4 NÖ erst 2016 angefügt, Frist 1969 gerechnet | 1 | zwei Lesarten im Kopf; wo sie auseinandergehen `none`; die Verbandsgebiet-Frist entfällt. Die frühere Angabe, § 2a sei nicht belegt neu, war falsch und ist berichtigt |
| `site/befunde.md`: „Haus jenseits von 50 m“ für NÖ falsch | 1 | Grundstücksgrenze und Gebäude unterschieden |
| `erloeschen`: Vorlage vor Ablauf von fünf Jahren zählte | 1 | vor dem 60. Monat offen |
| `erloeschen`: Befristung auf zehn Jahre fehlte | 2 | ergänzt, Satz `befristung_zehn_jahre` |
| `antragRechtzeitig`: Postlauf | 2 | Eingabe im Kopf erklärt (§ 33 Abs 3 AVG) |
| Kosten nach § 6 Abs 2 Z 4 enthalten § 8 Abs 1 | 3 | Docstring ergänzt |
| § 12 Abs 4: Klammer mit zwei Bestimmungen | 3 | Lesart genannt |
| frühere Fassungen der §§ 1, 2, 12 liegen vor | 3 | verglichen; `anschlusszwangAm` und `hoechstbetragAm` ab 2015 |
| Frage zur Strafe: zuständige Behörde | 3 | Bezirksverwaltungsbehörde |
| Rechtsprechung zu § 2a | 3 | berichtigt |
| Übersichtsseiten | 3 | Zeilen werden beim Zusammenstellen des Beitrags eingetragen |
