# Review: junge Erwachsene, TKJHG und StKJHG
Datum: 2026-12-24. Reviewer: unabhängiger Claude-Subagent (nur gelesen, nichts gebaut). Kürzel: T = `TKJHG/JungeErwachsene.lean`, S = `StKJHG/JungeErwachsene.lean`, F = `Fragen/JungeErwachsene2.lean`.
Gelesen: die drei Lean-Dateien, `Grundlagen/Wertung.lean` (Anfang), RIS-Volltexte TKJHG und StKJHG (§§ zum Thema und Umfeld), `judikatur-StKJHG44.txt`.

## Funde

1. **Klasse 1.** S `hilfeMoeglich`. § 31 Abs 1: „können … gewährt werden, wenn zum Zeitpunkt der Vollendung des 18. Lebensjahres bereits Erziehungshilfen gewährt wurden“. Modell: `erziehungshilfeBei18 := false` ergibt `offen`, obwohl die Tatsache feststeht und § 31 die einzige Grundlage der Befugnis ist; T gibt beim gleichartigen Fehlen beider Wege `nein` (AGENTS.md: feststehend fehlende Voraussetzung ist „nein“). Fix: bei `false` `some .nein`, `wennOhneNein` höchstens auf die Wertung `dringendNotwendig` anwenden.
2. **Klasse 1.** T Kopf, „Einverständnis bei der Neugewährung“: „Das Modell verlangt es für beide Wege“. § 5 Abs 3 lässt das offen; `leistungMoeglich` verlangt es bei Neugewährung nicht, sondern gibt ohne Einverständnis `offen` (mit `lebenssituation := .nein` `nein`). Fix: Satz ersetzen durch „bei Neugewährung ohne Einverständnis: offen“; dazu ein Beispiel (bisher fehlt jedes für diesen Zweig).
3. **Klasse 1.** T „Nicht modelliert“: „`beratungBis24` unten nur als Satz über das Alter“. Eine solche Deklaration oder ein solcher Satz existiert nicht; Titel und Zeile `-- Modultabelle` nennen dennoch § 5 Abs 4. Fix: Verweis streichen und Abs 4 aus Titel und Tabellenzeile nehmen, oder Abs 4 modellieren (F Frage 1 sollte die Beratung bis 24 erwähnen).
4. **Klasse 1.** S Kopf „Fassung“: Der RIS-Kopf (§ 0) nennt nicht nur LGBl. 130/2014, 63/2018, 88/2023, 68/2025, sondern auch 12/2018, 110/2023, 19/2026 und 43/2026. Fix: Liste vollständig angeben.
5. **Klasse 2.** S `kostenersatzStmk`. § 42 Abs 2: Rückersatz nur „zu den Kosten der vollen Erziehung (§ 28) und der Betreuung von jungen Erwachsenen (§ 31)“; Abs 3: Erziehungshilfen nach § 27 unentgeltlich. Modell: keine Eingabe zur Art der Hilfe, `ja` auch ohne eine dieser beiden. Fix: Pflichtfeld `volleErziehungOderBetreuung`.
6. **Klasse 2.** T `kostenersatzTirol`. § 15 Abs 2: „die Kosten der vollen Erziehung“. Modell: `sozialerDienstOderUnterstuetzung = false` genügt für `ja`; dass volle Erziehung vorliegt, ist weder Eingabe noch genannte Annahme (etwa bei Beratung nach § 5 Abs 4). Fix: Pflichtfeld `volleErziehung`.
7. **Klasse 2.** T `leistungMoeglich`, S `hilfeMoeglich`. T § 5 Abs 1 (Hauptwohnsitz, sonst gewöhnlicher Aufenthalt in Tirol) und S § 4 Abs 1 (ebenso Steiermark, „Voraussetzung für die Gewährung“) fehlen als Eingabe und unter „Nicht modelliert“; eine Person ohne Anknüpfung erhält `ja`. Fix: Eingabe ergänzen oder ausdrücklich als Annahme nennen.
8. **Klasse 3.** S Kopf und `KostenLage`. § 44 Abs 1 spricht von „vorläufig gemäß § 42 Abs. 2 übernommenen Kosten“, § 42 Abs 2 regelt aber keine vorläufige Übernahme, sondern den Rückersatz „nach den Bestimmungen des § 44“. „Nicht modelliert“ nennt § 42 Abs 2 trotzdem „vorläufige Übernahme der Kosten“ mit „Voraussetzungen des § 42“. Fix: den ins Leere gehenden Verweis benennen und prüfen, ob er als mutmaßlicher Textfehler (AGENTS.md 8a) zu führen ist.
9. **Klasse 3.** T `kostenersatzTirol`, S `kostenersatzStmk`. „nur soweit“ (§ 15 Abs 3) bzw. „soweit“ (§ 44 Abs 1) begrenzt die Höhe; `ja` sagt nichts über den Umfang, und kein Kopf sagt das. Fix: „`ja` = Ersatzpflicht dem Grunde nach, Höhe nicht modelliert“.
10. **Klasse 3.** T Docstrings in Anführungszeichen, die nicht wörtlich im Gesetz stehen: `lebenssituation` „solange … aufgrund …“ (Text: „so lange … als“ … „aufgrund“), `leistungsfaehig` „imstande … dazu“ (Text: „dazu imstande sind“). Fix: wörtlich zitieren.
11. **Klasse 3.** S `stkjhg_kostenersatz_oder`: Docstring „ist der Ersatz nicht feststehend ausgeschlossen“; der Satz hat keine Voraussetzung „imstande“, entfaltet nur die Definition (bei zweimal `nein` ist er ausgeschlossen). Fix: als ausgewiesene Entfaltung bezeichnen oder mit Hypothese `= .ja` die Folge `.ja` beweisen.
12. **Klasse 3.** F letzte Frage: „nicht sicher bejaht“, Eingabe ist aber `dringendNotwendig := .nein` (verneint); auch der Fragesatz („Hilft es … dass“) ist schief. Fix: Frage auf „verneint“ umformulieren (oder `.offen` verwenden).
13. **Klasse 3.** T `tirol_haerte_nein`: „nicht durchsetzbar“; nach § 15 Abs 3 besteht die Verpflichtung dann gar nicht. Zudem tragen `example`s in T die Überschrift „**Satz**“. Fix: „besteht nicht“; bei Beispielen „Beispiel“.
14. **Klasse 4.** T „Nicht modelliert“ nennt § 15 Abs 1, 8 und 9 nicht; S verweist auf Hilfeplanung „§ 38-ähnlich“, sie steht in § 26. F Steiermark-Frage verschweigt, dass auch vorläufige Übernahme und geleisteter Unterhalt angenommen sind. Fix: ergänzen bzw. berichtigen.

## Ergebnis Schritt 1 (vor dem Lesen des Modells)
- (a) Tirol, 19, nur Fortsetzung, ohne Einverständnis: nein. Modell stimmt.
- (b) Tirol, 21: keine junge Erwachsene, Erziehungshilfe endet; Beratung nach § 5 Abs 4 bis 24 bleibt möglich. Modell stimmt für Abs 3, Abs 4 fehlt (Fund 3).
- (c) Steiermark: 17 nicht von § 31 erfasst; 18 erfasst, Kann-Hilfe bei Vorbezug, dringender Notwendigkeit, Zustimmung. Abweichung Fund 1.
- (d) Tirol, leistungsfähiger Großelternteil: befreit (§ 15 Abs 3). Modell stimmt.
- (e) Steiermark, derselbe: ersatzpflichtig, soweit zivilrechtlich unterhaltspflichtig und imstande; keine Ausnahme, keine Härteklausel. Modell stimmt (Fund 5).
- (f) Steiermark, 19, Bedarf unsicher: offen. Modell stimmt.
- „wenn“ ohne „nur“: T § 5 Abs 3 Satz 1 und Abs 4, S § 31 Abs 1; „nur“ steht in T § 5 Abs 3 Satz 2, § 15 Abs 3 und S § 31 Abs 2. Die Lesarten zu „wenn“ sind markiert.
- `decide`-Beispiele von Hand nachgerechnet: korrekt; keine leeren Hypothesen. Die zwei OGH-Zitate in S stimmen mit der Judikaturdatei überein.

## Nicht geprüft
- Geltungsdaten je Paragraph („§ 2, § 5 ab 1. 2. 2021“, „§ 15 ab 1. 1. 2026“): Die Volltextdatei nennt je Paragraph nur die Dokumentnummer (sie stimmt), kein Inkrafttreten.
- Die Angaben „0 Treffer“ bzw. „ohne Treffer“ zur Rechtsprechung (keine eigene Abfrage); kein Lean-Build und kein Gate.

Nachtrag: Zu § 31 StKJHG gilt seit dem VwGH-Fund (Ra 2024/11/0149, 22. 10. 2025, Rz 24) für beide Voraussetzungen des Abs 1 ‚nein‘, wenn sie fehlen. § 42 Abs 2 StKJHG (heutige Fassung seit 1. 1. 2024) regelt den Rückersatz; er ist damit kein offener Punkt mehr.
