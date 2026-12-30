# Review ASVG Paket 21 (§§ 539 bis 593), Commit c8917c48a

**K1: 1 · K2: 6 · K3: 3 · K4: 9**

Kein falsches Ergebnis in den Anträgen ohne Endfrist, in § 539a, im Steigerungsbetrag oder im Kinderzuschuss gefunden. Die Probleme liegen bei den Fassungsweichen und bei „Nicht modelliert“. Inoffiziell, keine Rechtsauskunft.

## K1

**K1-1 `fassungKrankengeldRuhen`** (`ASVG/FortgeltungAltrecht551.lean:465`): Bei Stichtag bis 31.12.1991 kommt `.neu` heraus, der Beispielsatz behauptet das sogar (31.12.1991).
Normtext § 547 Abs 9: „…in der am 31. Dezember 1991 in Geltung gestandenen Fassung sind auf Versicherungsfälle weiterhin anzuwenden, in denen der Stichtag nach dem 31. Dezember 1991 liegt, wenn der Anspruch auf Krankengeld ausschließlich gemäß § 143 Abs. 1 Z 2 vor dem 1. Jänner 1992 ruhte.“
Vor 1992 gab es die neue Fassung nicht (§ 547 Abs 1 Z 1). Vorschlag: Stichtag vor 1992 ergibt `.alt`; Beispiel ändern. Praktisch ohne Fälle.

## K2

**K2-1 `fassungInvaliditaet572`** (Zeile 445): Eingabe ist nur der Stichtag, auch eine Alterspension mit Stichtag 2000 erhält `.alt`.
§ 572 Abs 9 Satz 2: „Auf Bezieher einer Invaliditäts(Berufsunfähigkeits)pension bzw. einer Knappschaftsvollpension mit Stichtag vor dem 1. Jänner 2001 sind …“. Vorschlag: Pensionsart als Eingabe, sonst `.offen` bzw. „nicht erfasst“.

**K2-2 `fassungWitwen264`** (Zeile 436): Für Oktober bis Dezember 2000 ist der ganze § 264 `.offen`. § 575 Abs 15 betrifft aber nur „§ 264 Abs. 1 in der am 31. Dezember 1999 geltenden Fassung“; § 588 Abs 10 erfasst den ganzen § 264. Die Kollision besteht nur für Abs 1 (dort zusätzlich § 588 Abs 6: § 264 Abs 1 Z 1 und 2 neu nur bei Stichtag nach 30.9.2000, als Auslegungshinweis prüfen). Vorschlag: Absatz als Eingabe; Abs 2 ff. ab Oktober 2000 `.neu`.

**K2-3 Fehlende Voraussetzung** (`ASVG/NachantraegeAltfaelle547.lean:224`, `:271`): `nachantragBeginn` liefert jedem einen Beginn `.ab`, `nachentrichtung592` jedem mit mehr als 180 Monaten ein `.nein`. Der Text verlangt „Personen, die erst auf Grund des § 502 Abs. 6 … Anspruch … erhalten“ bzw. „…Beiträge … nachentrichten können“ (§ 551 Abs 4/17/18, § 588 Abs 13, § 592). `beginn` hat dafür eine Wertung, diese beiden nicht. Vorschlag: gleiche Eingabe `voraussetzung`.

**K2-4 Schlüssel ohne Rechnung:**
* `berechnung` (Zeile 317) trägt `p581/abs5/z6`, hat aber nur `weitererBeitragsmonat`. Z 6 („Die Z 3 bis 5 sind auch bei einem Antrag auf vorzeitige Alterspension nach § 253a … anzuwenden, wenn … nicht entzogen wurde“) ist nicht gerechnet; ohne weiteren Monat ergibt sich auch beim vorzeitigen Antrag `altParagraph253`, obwohl Z 1 nur § 253 Abs 2 bzw. § 276 Abs 2 nennt.
* `amtseinkommenIstGrundlage` (Zeile 516) trägt `p564/abs13/z3` („§ 70 findet keine Anwendung“), das Ergebnis sagt nichts zu § 70. Auch der Halbsatz der Z 2 zu den Sachbezügen bis 31.12.1997 fehlt.
Vorschlag: rechnen oder `@nicht-modelliert`.

**K2-5 `bleibtKnappschaftlich`** (Zeile 373): Docstring und Eingabe verkürzen Satz 3. Verlangt ist, dass die Person am 30.6.1993 „eine Leistung aus der Arbeitsmarktverwaltung beziehen **und unmittelbar vor Inanspruchnahme** dieser Leistung in der knappschaftlichen Pensionsversicherung versichert waren“. „Aus dieser Versicherung eine Leistung … bezog“ ist etwas anderes. Vorschlag: zwei bis drei Eingaben.

**K2-6 `neueFassung86Abs4`** (`NachantraegeAltfaelle547.lean:313`): `false` für Versicherungsfälle bis 1955 ist ein Umkehrschluss aus „gilt auch für Versicherungsfälle, die nach dem 31. Dezember 1955 eingetreten sind“. Vorschlag: `Wertung` mit `.offen`.

## K3

**K3-1 § 563 Abs 4 nicht modelliert, wirkt heute** (`FortgeltungAltrecht551.lean:106`): Die Begründung räumt selbst ein, dass die Regel noch greift, wenn ein Bezieher vom Dezember 1996 stirbt. Solche Personen leben. Normtext: „Abweichend von § 86 Abs. 2 und 3 Z 1 … fallen Hinterbliebenenrenten (Hinterbliebenenpensionen) nach dem Tode eines Renten(Pensions)empfängers, der eine Vorschußzahlung gemäß Abs. 3 bezogen hat, mit Beginn des Kalendermonats, der dem Tod … folgt, an.“ Dazu Vorschusszahlung statt Teilbetrag beim Wegfall (Satz 2, 3) und Sonderzahlung (Satz 4). Beginn und Geld für Hinterbliebene: modellieren und in „Heute noch wirksam“ aufnehmen.

**K3-2 § 551 Abs 9** (Zeile 74): „seither nur Anpassung nach § 108h“ ist eine weiter geltende Regel für laufende Pensionen. Satz 3: „Er gebührt nur in Verbindung mit der Pension gemäß Z 1.“ Satz 1: „Die Pension gemäß Z 1 unterliegt sämtlichen Bestimmungen des ab 1. Juli 1993 geltenden Rechtes.“ Vorschlag: kurz modellieren (Ergänzungsbetrag nur mit Pension, nur Anpassung).

**K3-3 § 575 Abs 10 Satz 1** (Zeile 167): „§ 90 in der Fassung … BGBl. I Nr. 139/1997 ist auf Alterspensionen gemäß den §§ 253 bzw. 276 mit Stichtag vor dem 1. Juli 1993 nicht anzuwenden.“ Das ist keine Frist, sondern gilt für diese Pensionen weiter. Abgelaufen ist nur Satz 2. Vorschlag: Satz 1 als Ja/offen modellieren.

## K4

1. **§ 551 Abs 10 Satz 1, „§ 27“:** am authentischen PDF geprüft. BGBl. Nr. 411/1996 Art. I Z 190, S. 2956 druckt „gemäß § 253 oder § 27“. RIS gibt das richtig wieder; der Fehler steht im Gesetz (gemeint offenkundig § 276, wie in Satz 3 und 4). BGBl. Nr. 335/1993 enthält diesen Absatz noch nicht (dort anders gefasster Abs 9). Den Punkt „Offen“ im Bericht ersetzen und einen Eintrag in `site/fehler/` anlegen. Das Modell (§ 276 über `alterspension`) ist in Ordnung, die Lesart sollte als Annahme dastehen.
2. **Befund zu § 551 Abs 10** (Modulkopf): Seit 1.1.2000 gilt § 581 Abs 5 „mit folgenden Maßgaben“ (neuer Steigerungsbetrag). „Wird nach dem am 30. Juni 1993 geltenden Recht beurteilt“ sollte das nennen.
3. **Spannung „Missbrauch und Absicht“** (`Sachverhalt539a.lean:44`): VwGH Ra 2021/08/0153 (GRS zu 2011/08/0151) betrifft die Zurechnung nach Abs 5 Z 3, nicht den Missbrauch nach Abs 2. Das ist keine Abweichung zwischen Gerichten zur selben Frage. Vorschlag: streichen und als Satz bei der Zurechnung nennen. „Hinreichend, nicht notwendig“ stützt allein das ‚jedenfalls‘ aus 2008/08/0176.
4. **Frage Werkvertrag** (`Fragen/SozialversicherungSchein.lean:19`): Der nächste Schritt ist zu schwach. Ergänzen: Sie können einen Bescheid verlangen (§ 410 ASVG); Beiträge verjähren (§ 68 ASVG), warten Sie nicht. Beides vor dem Einbau am Text prüfen.
5. **Frage Berufskrankheit** (Zeile 39): „Ja, die Leistungen … gibt es“ ist unbedingt; genannt ist nur das Datum 1955. Die übrigen Leistungsvoraussetzungen (etwa Mindestminderung der Erwerbsfähigkeit für eine Rente) bleiben. Besser: „Ja, Sie können den Antrag noch stellen.“
6. `fassungGeburt568` (Zeile 460): Der Docstring nennt „§§ … 122, 176, 227a“ ohne die Absätze. § 568 Abs 3 erfasst nur § 122 Abs 2 Z 3, 4 und Abs 3, § 176 Abs 1 Z 8, § 227a Abs 5 Z 1 und Abs 6.
7. `fassung95` (Zeile 470): § 551 Abs 3 hält nur den Zurechnungs- und den Kinderzuschlag nach altem Recht; der Name lässt ganz § 95 alt erscheinen.
8. **§ 542** (`Sachverhalt539a.lean:67`): „Betroffene heute rund hundert“ ist eine unbelegte Zahl. Streichen; Entsprechendes bei § 541.
9. **§ 564 Abs 5** (`NachantraegeAltfaelle547.lean:54`): Der tragende Grund ist eher, dass die verwiesene Ausnahme inzwischen geändert ist (§ 4 Abs 2 Z 3 GSVG steht in der geltenden Fassung nicht mehr). Den Grund so fassen; BSVG nicht geprüft.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `asvg_539` | § 539 | stimmt; nur Vorausabreden, nachträgliche „nicht erfasst“ |
| `gehalt`, `massgeblich` | § 539a Abs 1 | stimmt (‚Gehalt‘ als gelebtes Geschäft); ohne Wertung keine sichere Pflichtversicherung |
| `ohneSchein` | § 539a Abs 2, 3 | stimmt; Abs 3 nur bei Missbrauch angewandt (Lesart) |
| `beiSchein` | § 539a Abs 4 | stimmt |
| `missbrauchNachVwgh` | VwGH 2008/08/0176 | stimmt |
| `formmangel…`, `anfechtbarkeit…`, `zurechnung` | § 539a Abs 5 | stimmt; § 22 BAO richtig nicht einbezogen |
| `massgeblicheFassung` | § 544 | stimmt |
| `beginn` | § 547 Abs 6, 7, 12, 13; § 564 Abs 8 bis 11; § 575 Abs 11 | stimmt: Personenkreis, 1955/1956, Fristen, ‚frühestens ab‘, Folgemonat bei Unfällen, Antragstag bei Berufskrankheiten |
| `nachantragBeginn` | § 551 Abs 4, 17, 18; § 588 Abs 13; § 592 Abs 3 | Daten stimmen; Voraussetzung fehlt (K2-3) |
| `pruefzeitpunkt` | § 551 Abs 17, § 592 Abs 3 Satz 2 | stimmt |
| `bundesanteilAb` | § 572 Abs 7 Z 2, § 589 Abs 4 | stimmt |
| `neuerlicheEntscheidung588` | § 588 Abs 5 | stimmt |
| `abs10`, `abs10Satz4` | § 551 Abs 10 | stimmt (Stichtag < 1.7.1993, ‚nicht entzogen‘ nur Satz 1) |
| `steigerungsbetrag` | § 581 Abs 5 Z 3 bis 5 | stimmt: Faktor, höhere Grundlage nach § 238, 80 %; exakter Bruch, keine Rundung |
| `berechnung` | § 581 Abs 5 Z 1, 2, 6 | Z 1, 2 stimmen; Z 6 fehlt (K2-4) |
| `kinderzuschuss` | § 551 Abs 11 | stimmt: ab 1.1.2002 mindestens 29,07 € |
| `bleibtKnappschaftlich` | § 551 Abs 16 | Satz 3 verkürzt (K2-5) |
| `bleibtVersichert572`, `stichtag572` | § 572 Abs 4, § 581 Abs 1a | stimmt |
| `neuerAbs2NichtAnwendbar` | § 575 Abs 3 | stimmt |
| `sechstelAusbildungszeit` | § 563 Abs 8 | stimmt |
| `fassung308` | § 563 Abs 11 | stimmt |
| `amtszeitIstBeitragszeit`, `amtseinkommen…` | § 564 Abs 13 | Zeitraum ist keine Eingabe der ersten; Z 3 siehe K2-4 |
| `bezugErwerbseinkommen` | § 572 Abs 8 | stimmt |
| `bemessung581` | § 581 Abs 2 | stimmt |
| `fassungWitwen264` | § 575 Abs 15, § 588 Abs 10 | K2-2 |
| `fassungInvaliditaet572`, `…Uebergangsgeld306` | § 572 Abs 9 | K2-1; Übergangsgeld stimmt |
| `fassungGeburt568` | § 568 Abs 3 | stimmt (Text K4-6) |
| `fassungKrankengeldRuhen` | § 547 Abs 9 | K1-1 |
| `fassung95`, `fassung278` | § 551 Abs 3, § 575 Abs 16 | stimmt (K4-7) |
| `anwendbar` | § 593 Abs 3a | stimmt; die Änderung in `Gesamtrente210` ist nur der Schlüssel, ≤ 31.7.2001 bleibt `.offen` |

## Weitere Prüfpunkte

* **Endfristen:** In den gelesenen Sätzen zu § 547 Abs 6, 7, 12, 13, § 551 Abs 4, 17, 18, § 564 Abs 8 bis 11, § 575 Abs 11, § 588 Abs 13 und § 592 Abs 2, 3 ist kein Endtermin genannt; § 547 Abs 4 hat keine Antragsfrist.
* **§ 568 Abs 3:** kein Widerspruch zu `Ersatzzeiten227` gefunden. § 227a Abs 5 Z 1 und Abs 6 in der Fassung vom 30.6.1997 unterscheiden sich im Vergleich der gelesenen Teile nur in den Leistungsbezeichnungen (Karenzurlaubsgeld; Kinderbetreuungsgeld gab es nicht). §§ 122 und 176 betreffen Geburten vor 1997 nur noch historisch; nicht einzeln verglichen.
* **Rechtsprechung:** Wortlaut bestätigt für OGH RS0083890, RS0085691 (sinngemäß), RS0085248, RS0089482, RS0089950 und VwGH 2008/08/0157, 2008/08/0176, 2009/08/0041, Ra 2021/08/0153.
* **Stichprobe „Nicht modelliert“:** tragfähig: p547/abs2, abs3, abs5, abs8, abs10, abs11, p551/abs5, abs7, abs8, p563/abs3, abs19, p564/abs7a, abs12, abs18, p581/abs2a, abs3, p588/abs8, abs15. Schwach oder falsch: p563/abs4, p551/abs9, p575/abs10, p564/abs5, p542. p548/abs2 („ohne praktische Fälle“) bleibt unbelegt.
* **Befunde:** beide tragen. Befund 1 ist allgemein gehalten, aber richtig.
* **Übersichtsseiten:** keine zwingende Zeile.
* **Werkzeuge:** `stellen --streng` 0/0; `stellen` 0 Fehler; `hinweise` 0/0; `zitate --offline` OK (7 Dokumente nicht im Zwischenspeicher); `kernlogik` 0 harte Verstöße; `vorpruefung` 3 Übersichts-Hinweise, Begründung plausibel.

## Nicht geprüft

Gate, Build, Mutation; VwGH-Sätze Ra 2016/08/0074, Ra 2025/08/0048, Ra 2025/08/0098, Ra 2026/08/0057 und OGH RS0083898, RS0085689, RS0118065, RS0089947 nicht am Text; nicht jede Begründung unter „Nicht modelliert“; frühere Fassungen der §§ 547 bis 593; BSVG zu § 564 Abs 5.
