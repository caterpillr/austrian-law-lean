# Review: Salzburger Sozialhilfegesetz (PR-Prüfung), 28. 12. 2026

Gesetzesnummer 10000242. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Umfang und Methode

`SbgSHG/{Leistungsanspruch,Richtsatz,Heim,Rueckerstattung,Kostentragung}.lean`, `Fragen/SozialhilfeSalzburg.lean`, Zeilen in `site/module.md`.
Zuerst Gesetzestext, öffentliche Fragen und Signaturen, dann Vergleich. Nachgesehen: § 6 zum 1. 6. 2023, § 9, § 40 zum 1. 1. 2000, § 58,
Rechtssätze zu §§ 7, 12, 12a und 50 (VwGH). Nicht gebaut.

## Funde

Klassen: 1 falsches Ergebnis, 2 zu bestimmt oder irreführend, 3 fehlende Prüfung, 4 Text.

| Nr. | Klasse | Datei, Deklaration | Fund und Beleg | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Richtsatz`, `kategorie`, `## Spannungen` | Ehegatte oder eingetragener Partner und `angehoerige` führen ohne Bedingung zu `haupt`. VwGH 2001/11/0075 (X06, Stammrechtssatz 97/08/0510): Haupt- und Mitunterstützte setzt voraus, „daß auch die Angehörigen unterhaltsberechtigt und hilfebedürftig sind“. X07: Ist nur die antragstellende Person hilfebedürftig, gilt jedenfalls der Alleinunterstütztenrichtsatz. Beispiel: Ehegatte mit ausreichendem eigenem Einkommen, das Modell gibt 418,50 statt 464,50 Euro. Die Bedingung ist nur beim Lebensgefährten umgesetzt. | Hilfebedürftigkeit auch bei Partner und Angehörigen als Eingabe; Grenzbeispiele in beide Richtungen; Spannung auf alle drei erweitern (Rechtssatz zur früheren Fassung nennen). |
| 2 | 2 | `Fragen`, `eu_erste_drei_monate` | Die Frage lautet „seit zwei Monaten in Salzburg“, die Antwort „Nein“. § 6 Abs 4 Z 1 stellt auf die ersten drei Monate des Aufenthalts „im Inland“ ab. Wer vorher in Wien gelebt hat, ist nicht ausgeschlossen. | Frage: „seit zwei Monaten in Österreich, jetzt in Salzburg“. |
| 3 | 2 | `Leistungsanspruch`, `andereHilfe`, `andere_hilfe_grenzen` | „Eine tatsächlich geleistete Hilfe stets“ schließt aus. § 7 sagt „soweit“, § 6 Abs 1 „nicht oder nicht ausreichend“, VwGH 2003/10/0213 (X01) „im erforderlichen Ausmaß“. Eine Teilleistung (etwa 100 Euro) ergibt `true` und über `keineHilfeVonAnderen := false` dann `bedarfGedeckt`. | Eingabe heißt „im erforderlichen Ausmaß geleistet“ bzw. durchsetzbar „im erforderlichen Umfang“; Docstring berichtigen, Teilleistung als Beispiel. |
| 4 | 2 | `Fragen`, `vier_personen_flaeche`, `sonderzahlung_alleinstehend`, `vierzig_naechte_weg`, `erkennen_muessen` | Die vier Fragen nennen Salzburg nicht. Die Wohnflächenfrage antwortet „Ja“, ohne zu sagen, dass wer Anspruch auf Sozialunterstützung hat, keinen Anspruch auf diese Hilfe hat (§ 6 Abs 1a). Für die meisten Familien gilt heute das SUG. | Land in jede Frage; in der Wohnfrage die Voraussetzung „Anspruch auf diese Sozialhilfe, nicht Sozialunterstützung“. |
| 5 | 3 | `site/meldepflichten.md` | Die Anzeigepflicht nach § 50 Abs 1 (jede maßgebliche Einkommensänderung, unverzüglich) fehlt auf der Übersicht. | Zeile ergänzen oder im Paketbericht begründen, warum nicht. |
| 6 | 3 | `Rueckerstattung`, `Grund`, `rueckerstattung` | § 50 Abs 2 Satz 1 erfasst nur „durch“ falsche Angaben, Verheimlichung oder Anzeigeverletzung empfangene Leistungen. Die Felder sagen nur „Falsche Angaben“ usw.; eine für die Überzahlung unerhebliche falsche Angabe ergibt `.ja`. | Felder und Docstring: „die Leistung wurde durch … empfangen“. |
| 7 | 3 | `Leistungsanspruch`, `anspruch` | Vor dem 17. 7. 2026 liefert ein Art-50-Titel `offen`, auch ohne rechtmäßigen Aufenthalt oder bei Ausschluss nach Abs 4 Z 1, obwohl das Ergebnis dann feststeht. | `offen` erst, wenn Rechtmäßigkeit vorliegt und Abs 4 nicht ausschließt, mit Beispiel. |
| 8 | 4 | `Richtsatz`, Kopf; `site/fehler/` | § 12 Abs 3 verweist auf die „Voraussetzung gemäß § 9“; § 9 ist seit LGBl. Nr. 64/2010 entfallen (`LSB40017318`). Das ist ein Verweis ins Leere. Auch die Lücke in § 12 Abs 2 Z 1 hat keine Fehlerseite (AGENTS 8a). | Seite(n) unter `site/fehler/` oder Vermerk; Issue nur durch den Eigentümer. |
| 9 | 4 | `Leistungsanspruch`, `## Nicht modelliert` | „§§ 9 bis 11“ nennt den entfallenen § 9 als Teil des Lebensbedarfs. | „§§ 10, 11, 13, 14“. |
| 10 | 4 | `Heim`, `## Geltungsbeginn` | „begrenzt Art II Abs 5 LGBl. Nr. 28/1995 die Pflegeentgelte“ steht im Präsens. Nach § 58 Abs 9 tritt die Bestimmung mit einer Verordnung über Obergrenzen für private Heime außer Kraft. | „begrenzte bis zum Inkrafttreten der Verordnung (§ 58 Abs 9)“. |
| 11 | 4 | `Kostentragung`, `haelftig`, `## Geltungsbeginn` | § 61 Abs 21 lässt den „vorletzten Satz“ des § 41 außer Kraft treten; im konsolidierten Text ist der vorletzte Satz der Verweis auf § 40 Abs 10, nicht die Hälfteregel. Das Modul liest ohne Hinweis die Hälfteregel. | Als Lesart im Kopf nennen. |
| 12 | 4 | `Richtsatz`, `## Spannungen` | Die Rechtsprechung ist nur umschrieben; AGENTS 8 verlangt das Zitat in »…«. | Wortlaut von X08 (und X06) zitieren. |
| 13 | 4 | `Leistungsanspruch`, `## Befunde`, `rechtsanspruch_nur_lebensbedarf` | Der Satz entfaltet nur die Definition (`!dienste`) und steht als Befund. | Als ausgewiesen kennzeichnen oder aus den Befunden nehmen. |
| 14 | 4 | `Fragen`, `nicht_pfaendbar` | § 49 schützt den Anspruch auf die Leistung, nicht das ausbezahlte Geld auf dem Konto. „Kann jemand meine Sozialhilfe pfänden? Nein“ sagt mehr. | „Den Anspruch nicht; für Guthaben am Konto gilt das Exekutionsrecht.“ |

## Ohne Befund

* § 6 Abs 1a, 3 und 4; Fassung 2023 gleich bis auf Abs 3 Z 2 lit d, wie im Kopf angegeben.
* § 17 Abs 1, 4a, 7 (mit § 58 Abs 6), 8, 9, 10 und 10b; § 40 Abs 4, 5, 8, 10; § 41 Termine und Raten.
* § 12 Abs 1, 6, 7; § 12a; § 50 Abs 3 und 5; Grenztag 17./18. 7. 2020.
* Zitierte Rechtssätze zu §§ 7, 12a und 50 stimmen sinngemäß. Nicht nachgelesen: VwGH zu § 6 (Ra 2017/10/0107, 98/03/0130), § 17 und 2000/11/0228.
* `site/befunde.md` hat keinen Eintrag zu diesem Paket.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | behoben: `kategorie` verlangt Hilfebedürftigkeit von Partner, Lebensgefährten und Angehörigen; Beispiele auf beiden Seiten; Spannung erweitert |
| 2 | behoben: Frage nennt ‚in Österreich‘ |
| 3 | behoben: Parameter `imAusmassGeleistet`, Docstring und Beispiel zur Teilleistung |
| 4 | behoben: Land in allen vier Fragen, Voraussetzung in der Wohnflächenfrage |
| 5 | behoben: Zeile zur Anzeigepflicht auf `site/meldepflichten.md` |
| 6 | behoben: Felder `durch…`, Docstrings |
| 7 | behoben: Art 50 vor dem 17. 7. 2026 ist nur noch offen, wenn sonst Anspruch bestünde; Beispiele |
| 8 | Vermerk im Modulkopf (`Richtsatz`); keine Fehlerseite, weil sie ein Issue braucht; die Lücke in § 12 Abs 2 steht als Befund im Modul |
| 9 | behoben |
| 10 | behoben |
| 11 | als Lesart im Kopf genannt |
| 12 | behoben: X06 und X08 wörtlich |
| 13 | behoben: als ausgewiesen gekennzeichnet, aus den Befunden genommen |
| 14 | behoben: Frage und Antwort auf den Anspruch beschränkt |
