# Review: Gleichbehandlung Burgenland und Kärnten, Vorrang, Ämter, Fristen (31. 12. 2026)

Geprüft: `BgldGlBG/{Foerderung,Organe}`, `KtnLGlBG/{Foerderung,Organe}`, die geänderten Köpfe in `Entschaedigung`/`Verfahren`,
`Fragen/GleichbehandlungBgldKtn`, Befundeintrag, Prüfblatt. Antworten und Grenztage zuerst aus dem Gesetzestext gebildet.
Die sechs Antworten (Ja/Nein/offen) und die Grenztage stimmen damit überein. Keine Rechtsauskunft.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung, falsches Ergebnis)

Kein Fund.

## Klasse 2 (Widerspruch zum Rechtstext)

1. **Falsche Fundstelle in einer Antwort.** `Fragen.GleichbehandlungBgldKtn.frage_vorrang_burgenland`: „Einen Anspruch auf die
   Stelle gibt das nicht (§ 18 Abs 5 Bgld. GADG).“ § 18 Abs 5 (`LBG40029668`) sagt dazu nichts. Die Rechtsfolgen der §§ 22, 26
   und 27 knüpfen an das Gleichbehandlungsgebot (§§ 5, 8, 9), nicht an § 18. Vorschlag: die Fundstelle streichen oder den Satz
   als Schluss aus den §§ 22 ff kennzeichnen. In Kärnten ist es anders (§§ 18 und 22 K-LGlBG: Ersatz auch bei Verletzung des
   Fördergebots nach § 41); das sagt der Kopf von `KtnLGlBG.Foerderung` nicht, falsch ist er deshalb nicht.

## Klasse 3 (überzogen, nicht mitabgebildet)

2. **§ 2 K-LGlBG verkürzt wiedergegeben.** Kopf von `KtnLGlBG.Foerderung`, „Anwendungsbereich“: „gilt das Gesetz nach § 2 Abs 2
   nicht … für Landarbeiterinnen nach § 2 Abs 3 ebenso wenig“. Beide Absätze (`LKT40015875`) sagen „gilt nicht für das Verbot von
   Diskriminierungen im Zusammenhang mit Dienstverhältnissen von …“. §§ 40 bis 42 sind Fördergebote. Für Landeslehrpersonen
   stützt Abs 2 Satz 2 (nur 5. und 6. Hauptstück) die Annahme, für Landarbeiterinnen (Abs 3) nicht. Vorschlag: Wortlaut
   wiedergeben und den Ausschluss von §§ 40 bis 42 als offene Lesart führen.
3. **`@key` deckt mehr als modelliert.** `vorrangBgld` trägt `p18/abs5` und `p18/abs6` ganz; der Kopf führt „§ 18 Abs 3 und Abs 5
   Satz 2 und 3“ als nicht modelliert (welche Verwendungen und Entlohnungsgruppen mitzählen). Für Abs 6 gelten dieselben Sätze.
   Vorschlag: `@key …/abs5/satz1`, `…/abs6/satz1` und `@nicht-modelliert` für die übrigen Sätze.
4. **Frist des § 67 Abs 1 Satz 2 fehlt ohne tragenden Grund.** `BgldGlBG/Verfahren`: `p67/abs1` „Kontaktpersonen (drei Monate für
   die Bestellung), Organisationsrecht“. Es ist dieselbe Frist wie in Abs 3, 7 und 8, die `ersteBestellungRechtzeitigBgld`
   rechnet. Vorschlag: `p67/abs1/satz2` dort als `@key` aufnehmen (Bedingung: die Periode endete schon beim Inkrafttreten) und
   den Grund in `Verfahren` anpassen.

## Klasse 4 (Prosa)

5. **Frühere Fassung des § 42 K-LGlBG ist abrufbar.** Kopf von `KtnLGlBG.Foerderung` („nicht verglichen“) und Prüfblatt („nicht
   abrufbar“): `LKT40015915` liegt vor. Abs 1 ist gleich, Abs 2 nicht: früher Anteil an den Funktionen (Land: je
   Verwendungsgruppe), jetzt an den verwendeten Bediensteten in der Verwendung oder Funktion. Den Unterschied im Kopf nennen;
   `none` vor dem 1. 5. 2024 kann bleiben.
6. **Funktionsdauer.** Der Kopf von `KtnLGlBG.Organe` nennt §§ 55, 58, 61 und 65; es fehlt § 63 Abs 1 (Gleichbehandlungsbeauftragte
   der Statutarstädte, ebenfalls fünf Jahre), für die `imAmtKtn` auch gilt.

## Stichproben Prüfblatt („keine Wirkung“)

Am RIS-Text nachgelesen: § 12 Bgld. GADG (Bedachtnahme und Soll bei Kommissionen), § 43 (Rechtsstellung; Abs 2 erstreckt die
Regeln auf Ersatzmitglieder und Stellvertretung, ändert kein Ergebnis), § 63 (eigener Wirkungsbereich), § 71 K-LGlBG
(Fortbildung). Die Einstufung hält.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2 | Frage zum Vorrang im Burgenland: der Satz über den Anspruch auf die Stelle ist gestrichen. |
| Klasse 3, Anwendungsbereich | Kopf stützt sich auf § 6 Abs 1 und 3 (dort ausgenommen) und nennt die Anwendung als Lesart. |
| Klasse 3, `@key` | `vorrangBgld` trägt § 18 Abs 5 Satz 1; Satz 2 und 3 als nicht modelliert. |
| Klasse 3, § 67 Abs 1 Satz 2 | An `ersteBestellungRechtzeitigBgld` geschlüsselt (dieselben drei Monate). |
| Klasse 4 | Frühere Fassung von § 42 K-LGlBG als abweichend in Abs 2 vermerkt; § 63 Abs 1 bei der Funktionsdauer. |
