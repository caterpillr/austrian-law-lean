# Review Tiroler G-VBG 2012, Bezahlung (§§ 43 bis 68a): Vorrückung, Zulagen, Anfall, Fahrtkosten und Fragen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Leser. Zuerst Gesetzestext und eigene Antworten, dann Code. Die Fälle mit „nachgerechnet“ sind mit `#eval` in einer Testdatei außerhalb des Repositorys ausgewertet; ein voller Build und das Gate liefen nicht.

Pfade: `V` = AustrianLawLean/TirGVBG/Vorrueckung.lean, `Z` = …/TirGVBG/Zulagen.lean, `A` = …/TirGVBG/Anfall.lean, `FK` = …/TirGVBG/Fahrtkosten.lean, `F` = AustrianLawLean/Fragen/TirGVBGBesoldung.lean.

Eigene Antworten vorab (Grenztage): § 43 Jahrestag 31. 3. führt zum 1. 1., 1. 4. und 30. 9. zum 1. 7., 1. 10. zum folgenden 1. 1. § 44: Belehrung 1. 9. 2026, Mitteilung bis 1. 12. 2026, Nachweis bis 1. 9. 2027. § 48: Ereignis 10. 3. 2027, Meldung bis 12. 4. (10. 4. ist ein Samstag). § 64: Änderung 3. 3. 2027, Meldung bis 10. 3., Wirkung 1. 4. § 64a: Beginn 15. 3. 2027, bis 31. 3. rechtzeitig, April strittig. § 52 Abs 5: Abwesenheit ab 10. 3., Grenztag 9. 4. Diese Tage trifft der Code. Abweichungen stehen unten.

Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung): kein Fund.

## Klasse 2 (Ergebnis widerspricht dem Gesetz)

**K2-1. § 121 fehlt ganz: Zulagen, Vorrückung und Vordienstzeiten für Personal, für das sie nicht gelten.** `Z`: `pflegedienstzulage`, `gefahrenErschwernisMonat`, `zulage58Zulaessig`, `leitungsZulagenZulaessig`; `V`: `stufeAm`, `angerechnetHalbmonate`, `hoeherZulaessig`, `ergaenzungszulage`.
§ 121: Für Vertragsbedienstete nach § 115 (Gesundheits- oder Sozialbetreuungsberuf an Krankenanstalt oder Altenwohn- und Pflegeheim, Dienstverhältnis nach dem 31. 12. 2019 begründet, übergeführt oder nach § 45a gewechselt) gelten die §§ 37, 39 bis 47, § 52 Abs 1 lit b, h, j, k, m, §§ 54, 58, 60, 61, 63, 68, 68a nicht.
Fall (nachgerechnet): diplomierte Pflegekraft, 2021 im Gemeinde-Pflegeheim angestellt: `pflegedienstzulage ⟨2026,9,1⟩ true .krankenpflegeOderHebamme .b 5 = some 21000`. Richtig: keine Zulage nach § 46 (stattdessen §§ 122 ff, 132).
Weder Modulköpfe noch „Nicht modelliert“ noch das Prüfblatt nennen § 115 oder § 121. Vorschlag: Eingabe „fällt unter § 115“ (Ergebnis `some 0` bei den Zulagen, `none` bei Vorrückung und Vordienstzeiten) oder mindestens die Grenze in jedem Kopf und in den Fragen.

**K2-2. `ansuchenRechtzeitig` sagt sicher „nein“, obwohl das Fristende auf einen Sonntag fällt.** `FK`.
§ 64a Abs 2: „bis zum Ablauf des ersten Kalendermonats“. Das Modul und seine Nachbarn verschieben Erklärungsfristen nach § 903 ABGB (`kinderzulageAb`, `anrechenbar`, `zuschussAb`), hier nicht.
Fall (nachgerechnet): Ticket ab 1. 1. 2027, Ansuchen am Montag, 1. 2. 2027: `some .nein`. Der 31. 1. 2027 ist ein Sonntag, das Ansuchen ist rechtzeitig (Lesart wie bei den anderen Fristen). Ebenso 31. 10. 2027 (Sonntag). Auch die weite Grenze bei Beginn mitten im Monat ist betroffen. Vorschlag: `Regel.zivilrecht.ende`, Grenzbeispiel.

**K2-3. `stufeAm` gibt eine sichere Stufe ohne die Hemmung durch Karenzurlaub.** `V`.
§ 86 Abs 1: Die Zeit eines Karenzurlaubes zählt für zeitabhängige Rechte nicht (Ausnahmen Abs 2 bis 4, Abs 3 zur Hälfte für die Vorrückung).
Fall: Stichtag 1. 1. 2020, drei Jahre Karenzurlaub nach § 83 ohne Anrechnungsgrund: `stufeAm … ⟨2026,1,1⟩ false = some 4` (nachgerechnet); richtig wäre 2. Auch eine höhere Einstufung nach § 44a und eine Überstellung nach § 45 gehen nicht ein. `Nicht modelliert` sagt davon nichts. Vorschlag: gehemmte Zeit als Eingabe oder im Doc-Kommentar und im Kopf als Voraussetzung nennen.

**K2-4. `hoeherZulaessig` erklärt eine niedrigere Einstufung für zulässig.** `V`.
§ 44a erlaubt nur, „um bis zu drei Entlohnungsstufen höher“ einzustufen. Zu niedrigeren Einstufungen sagt er nichts.
Fall (nachgerechnet): `hoeherZulaessig 5 2 .nein .nein = .ja`. Vorschlag: `neu = regulaer` ergibt `.ja`, `neu < regulaer` ergibt `.nein` oder einen eigenen Ausgang „nicht von § 44a erfasst“.

**K2-5. `anrechenbar` wendet die Meldefrist auf Zeiten an, in denen es sie nicht gab.** `V`.
Die Fassung des § 44 vom Juni 2025 kennt keine Belehrung und keine Frist. Die Fassung bis 31. 8. 2026 hat sie als Abs 16 und 17; für vorher angetretene Dienste gilt nach Art 9 Abs 4 LGBl 62/2025 der 30. 9. 2025 als Tag der Belehrung (steht im § 0 bei den Übergangsartikeln).
Fall (nachgerechnet): `anrechenbar ⟨2020,1,2⟩ ⟨2020,5,4⟩ ⟨2020,6,1⟩ = .nein`. Vorschlag: `none`/`.offen` vor dem Inkrafttreten dieser Frist, den 30. 9. 2025 im Kopf nennen.

**K2-6. §§ 55 und 55b ohne die Ausnahme für Spitalsärzte.** `Z`: `sonntagsverguetung`, `kurzfristigeAnordnung`.
§ 52 Abs 10 zählt die Nebengebühren der Ärzte an Krankenanstalten abschließend auf; §§ 55 und 55b fehlen dort. `nachtdienstzulage` hat den Parameter `arzt`, diese beiden nicht.
Fall (nachgerechnet): `sonntagsverguetung ⟨2026,1,4⟩ false 692800 40 8 = some 64000`, auch für einen Spitalsarzt, dem nichts davon gebührt.

## Klasse 3 (überzogen oder unvollständig)

**K3-1. Fragen ohne die Voraussetzung „Entlohnungsschema I oder II“.** `F`: `frage_vorrueckung_april`, `frage_vordienstzeiten`.
Wer ab 2020 in einem Gemeinde-Pflegeheim als Pflegekraft angestellt wurde, ist „bei einer Tiroler Gemeinde“, für ihn gelten §§ 43 und 44 aber nicht (§ 121 lit c; Erfahrungsanstieg und Zeiten nach §§ 123 bis 125). Beide Antworten sind für ihn falsch.

**K3-2. `frage_vorrueckung_april` antwortet ohne Vorbehalt.** `F`, `V` (`termin`, `stichtag_erster_april`).
Das Modul nennt die Entscheidung am 1. April selbst eine **Lesart** zu „vor dem Ablauf“; die Frage sagt nur „Nein“. Sie setzt außerdem voraus, dass kein Karenzurlaub dazwischenliegt (K2-3). Vorschlag: „nach der hier gewählten Lesart, ohne Karenzurlaub“.

**K3-3. `nachAustritt` hat kein Ende des Zeitraums.** `A`.
§ 50 Abs 3 Satz 2: Der Anspruch läuft nur bis zum Ablauf der befristeten Zeit oder der Kündigung durch den Dienstgeber.
Fall (nachgerechnet): `nachAustritt true 100 200000 0 = 200000`, der hundertste Monat. Vorschlag: Eingabe „Monate bis zum fiktiven Ende“, danach 0.

## Klasse 4 (kleinere Unschärfen)

* **K4-1.** `Z`, Abschnitt „Geltungsbeginn“: „§§ 55, 55a, 68: 1. Jänner 2025“ als Funktionen mit Stichtag. `leitungsZulagenZulaessig` und `stellvertreterZulaessig` haben keinen Stichtag; `kurzfristigeAnordnung` (§ 55b, seit 1. 10. 2023), `zulage58Zulaessig` und `gefahrenErschwernisMonat` auch nicht.
* **K4-2.** `A`, `sonderzahlungNachEndeBis`: Ende 31. 1. 2027 ergibt den 28. 2. 2027, einen Sonntag (nachgerechnet). „ohne Verschiebung“ steht da ohne Grund und ohne Gegenlesart, obwohl § 903 ABGB auch Leistungen erfasst und die Meldefristen ihn anwenden.
* **K4-3.** `V`, `vorrueckungsstichtag`: Das Kappen auf den Monatsletzten ist eine nicht genannte Lesart und kann ein halbes Jahr ausmachen (31. 10. minus ein Monat ergibt 30. 9., Vorrückung im Juli; 1. 10. ergäbe Jänner).
* **K4-4.** `V`, `angerechnetHalbmonate`: Alter Fall § 149 Abs 1 fehlt. Wer seit vor dem 1. 10. 1995 ununterbrochen bei Gebietskörperschaften ist und ab 1. 9. 2026 ein neues Gemeinde-Dienstverhältnis beginnt, fällt nicht unter § 44, sondern unter § 26 VBG 1948 (Fassung BGBl 43/1995). Auch § 149 Abs 4 wäre neben § 157 Abs 9 zu nennen.
* **K4-5.** `V`: Der Typ `Art` wird nirgends verwendet.
* **K4-6.** `FK`, `zuschussAb`: Eine verspätet gemeldete Verringerung oder ein Wegfall (Abs 7 Satz 3, „in den übrigen Fällen“) ist weder modelliert noch unter „Nicht modelliert“ genannt.
* **K4-7.** `Z`, `verwaltungsdienstzulage`: Der schriftliche Verzicht nach § 157 Abs 5 ist weder Eingabe noch genannt.
* **K4-8.** `Z`, Befunde: „Turnusdienst am Sonntag bringt die Zulage“ stützt sich auf `turnus_ohne_verguetung`, das nur die fehlende Vergütung zeigt. Der erste Befund („wenn beide … oder die Regel überhaupt greift“) ist unverständlich.
* **K4-9.** `F`: `frage_kinderzulage_haushalt`, `frage_zwei_kilometer`, `frage_ticket_frist` und `frage_pauschale_krank` nennen Tirol nicht; die letzten drei auch die Gemeinde nicht. „pauschalierte Nebengebühr“ ist für Laien schwer (etwa „monatliche Pauschale, zum Beispiel für Erschwernisse“).
* **K4-10.** `F`, `frage_ticket_frist`: Es fehlt der tröstende Teil von Abs 2 Satz 2: Auch wenn der 1. April zu spät wäre, entsteht der Anspruch ab diesem Tag; verloren ginge nur der März-Anteil.

## Prüfblatt und Rechtsprechung

* Nachgelesen: § 47 (nur Verordnungsermächtigung) und § 160 Abs 2 (ohne Wirkung auf die modellierten Fassungen): stimmt. § 157: Abs 4 ohne Rechenweg stimmt im Kern, aber die Zeile übergeht Abs 5 (K4-7) und Abs 7 (Zulage durch Verordnung).
* In der Tabelle fehlen §§ 86, 115/121 und 149, alle mit Wirkung auf Ergebnisse (K2-1, K2-3, K4-4).
* Abfrage wiederholt: „G-VBG 2012 §44“, Justiz, Rechtssätze und Entscheidungstexte: je 0 Treffer. Das Werkzeug warnt, dass neuere Entscheidungstexte kaum eine Norm tragen; die Null dort belegt wenig.

## Erledigung

| Fund | Erledigt |
|---|---|
| K2-1 | §§ 115 und 121 modelliert (`TirGVBG.Vorrueckung.achterAbschnitt`); `stufeAm`, `angerechnetHalbmonate` und die Funktionen zu §§ 46, 58, 68, 68a haben die Eingabe `abschnitt8`. |
| K2-2 | `ansuchenRechtzeitig` verschiebt das Fristende nach der Regel des Zivilrechts (Lesart); Beispiel 1. Februar 2027. |
| K2-3 | `stufeAm` hat die nach § 86 nicht zählenden Monate als Eingabe. |
| K2-4 | `hoeherZulaessig` gibt bei niedrigerer Einstufung `nein`. |
| K2-5 | `anrechenbar` gibt bei Dienstbeginn vor dem 1. September 2026 `none`. |
| K2-6 | `sonntagsverguetung` und `kurzfristigeAnordnung` berücksichtigen § 52 Abs 10. |
| K3-1, K3-2, K4-9, K4-10 | Fragen nennen Tirol, Entlohnungsschema, Lesart, Karenz; Fragen zu Pauschale und Jahresticket neu gefasst. |
| K3-3 | `nachAustritt` endet mit dem fiktiven Zeitraum. |
| K4-1 | §§ 55b, 58, 68, 68a haben nun einen Stichtag. |
| K4-2 | `sonderzahlungNachEndeBis` rechnet mit der Verschiebung (Lesart). |
| K4-3, K4-4, K4-7 | Lesart und Lücken im Kopf genannt; § 149 Abs 1 als Eingabe `alt149`. |
| K4-5 | Unbenutzter Typ gestrichen. |
| K4-6 | `zuschussAb` behandelt die Verringerung nach Satz 3. |
| K4-8 | Befunde neu gefasst. |
