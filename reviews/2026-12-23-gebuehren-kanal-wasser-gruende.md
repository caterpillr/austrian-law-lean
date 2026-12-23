# Semantische Prüfung: Kanal- und Wassergebühren, Gründe für den Überschuss (2026-12-23)

Gegenstand: `GemeindeAbg/Kanal.lean` (`fagHoehe` samt Sätzen, Rechtsprechung, Spannung, Annahme 7), `GemeindeAbg/Wasser.lean`
(Rechtsprechung, Annahme 7, Satz), `Fragen/Gebuehrengruende.lean`, der neue Eintrag in `site/befunde.md`.

Geprüft gegen: VfGH B260/01 (Rechtssatz und Entscheidungstext), V76/2023 ua (Rechtssatz und Entscheidungstext, Erwägungen Abschnitt
IV), § 17 FAG 2024; zum Vergleich der Abschnitt „Rechtsprechung“ in `GemeindeAbg/Abfall.lean` (G229/02, G76/02).

## Ergebnis

Der Kern trägt: Zwischen dem einfachen und dem doppelten Jahreserfordernis braucht es Gründe mit innerem Zusammenhang (B260/01; V76/2023 ua,
IV.2.4.4). Die wörtlichen Zitate stimmen (das Zitat zu B260/01 steht so im Rechtssatz). Die Richtung aller Ungleichungen stimmt, die Grenzen
(genau das Einfache: ja; genau das Doppelte: Wertung) auch. Die Anwendung auf Wien (Landesermächtigung nachrangig), Kärnten und Salzburg
(Verweis auf die bundesgesetzliche Ermächtigung) und Oberösterreich ohne Landesgesetz (Fall V76/2023) ist vertretbar. Funde:

## Klasse 2: sachliche Widersprüche

**2.1 `Wasser.gebuehrPruefen_zulaessig_gdw_fagHoehe` setzt für Niederösterreich zwei verschiedene Größen gleich.**
`Wasser.gebuehrPruefen` erwartet für Niederösterreich die Summe aus Anschlussabgaben und Gebühren (§ 10 Abs 5). Annahme 7 sagt, bei
`Kanal.fagHoehe` sei nur der Gebührenertrag gemeint. Der Satz schließt Niederösterreich ein und übergibt an beide dasselbe `a`.
Gegenbeispiel: Erfordernis 100, Gebühren 150, Anschlussabgaben 100. `gebuehrPruefen .niederoesterreich 100 250 = .unzulaessig`,
`fagHoehe 100 150 .ja = .ja`. Vorschlag: Niederösterreich im Satz ausschließen (`l ≠ .niederoesterreich`) und das Beispiel behalten, oder die
Summe und den Gebührenertrag getrennt führen.

**2.2 Ein alter Docstring widerspricht der neuen Aussage.** `Kanal.gebuehr_doppeltes_erfordernis`: „Aufkommen bis genau zum Doppelten ist
zulässig“. Nach Annahme 7 und Spannung heißt `.zulaessig` nur „nicht über dem Doppelten“. Der Docstring soll das so sagen.

## Klasse 3: überzogen oder unvollständig

**3.1 Tatsache zu V76/2023 ua.** `Kanal.lean`, Rechtsprechung: „Die Gebühren blieben unter dem Doppelten“. In IV.2.4.4 ist das nur das
Vorbringen der Gemeinde und der Landesregierung. Der VfGH hält fest, der Kostendeckungsgrad sei aus den Unterlagen „zunächst nicht gänzlich
nachvollziehbar“. Vorschlag: „Nach dem Vorbringen der Gemeinde und der Landesregierung blieben …“.

**3.2 Reichweite der Aufhebung.** `site/befunde.md` („hat Gebührenordnungen auch deshalb aufgehoben“) und
`frage_ueberschuss_ohne_zweck` („hat Gebührenordnungen … als gesetzwidrig erkannt“): Geprüft und aufgehoben wurden nur Teile der
Gebührenordnungen, die Bestimmungen zur Mindestgebühr (Leitsatz: „Aufhebung von Teilen“). Vorschlag: „Bestimmungen über Mindestgebühren in
Gebührenordnungen“.

**3.3 Die Dokumentation in den Verordnungsakten fehlt im Modell.** Für den VfGH war „von entscheidender Bedeutung“, dass aus den
Verordnungsakten nicht hervorging, wofür die Überschüsse verwendet werden. Das erst im Verfahren genannte Lenkungsziel (Wasser sparen) half
nicht. `fagHoehe` gibt bei `zusammenhang = .ja` das Ergebnis `.ja`, ohne zu sagen, dass der Zweck beim Erlassen erkennbar sein muss.
Gegenbeispiel: Ein Zusammenhang besteht tatsächlich, die Akten schweigen. Vorschlag: im Docstring von `fagHoehe` (und in Annahme 7) als
Annahme nennen, dass `.ja` einen aus den Verordnungsakten erkennbaren Zusammenhang meint, oder dafür eine eigene Eingabe führen.

**3.4 „Über dem Doppelten nein“ ohne den Vorbehalt.** § 17 Abs 3 FAG 2024 gilt „vorbehaltlich weitergehender Ermächtigung durch die
Landesgesetzgebung“. Der Docstring von `fagHoehe` und von `fagHoehe_nein_gdw` sagt ohne Einschränkung „nicht gedeckt“; nur
`frage_ueber_dem_doppelten` nennt den Vorbehalt. Vorschlag: „durch § 17 Abs 3 Z 4 FAG 2024 nicht gedeckt; eine weitergehende
landesgesetzliche Ermächtigung ist nicht modelliert“.

## Klasse 4: kleinere Unschärfen

**4.1** `Kanal.bis_zum_doppelten_reicht_nicht`: Der Docstring nennt V76/2023 ua (Oberösterreich), der Satz rechnet mit
`.niederoesterreich`; für `.oberoesterreich` liefert `gebuehrPruefen` `.keineRegelGelesen`. Die 150 % stammen nicht aus dem Fall.
Vorschlag: „Zahlenbeispiel zur Regel aus B260/01 und V76/2023 ua“.

**4.2** Rechtsprechung zu B260/01: Die 17,5 % und die Zweckbindung beruhen auf dem unwidersprochen gebliebenen Vorbringen der Marktgemeinde
(Punkt 1.3). Das gehört dazugesagt.

**4.3** Außerhalb der beiden Module: `Grundlagen/Abgabenarten.lean` führt als „Nicht gefunden (offen)“ einen Rechtssatz, der das doppelte
Jahreserfordernis des § 17 Abs 3 Z 4 FAG zum Äquivalenzprinzip ins Verhältnis setzt. Der Rechtssatz zu B260/01 tut das. Auch
`Fragen/Abgabenarten.lean` („ob es die Grenze des FAG verengt, ist offen“) sollte auf B260/01 und V76/2023 ua verweisen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `Wasser.gebuehrPruefen_zulaessig_gdw_fagHoehe` nimmt Niederösterreich aus (Voraussetzung `l ≠ .niederoesterreich`), Grund im Docstring. |
| 2.2 | Docstring von `Kanal.gebuehr_doppeltes_erfordernis` spricht nur noch von der Zahlengrenze und verweist auf `fagHoehe`. |
| 3.1 | Kopf von `Kanal`: „unter dem Doppelten“ als Vorbringen von Gemeinde und Landesregierung, Zweifel des VfGH am Kostendeckungsgrad genannt. |
| 3.2 | Befundtext und Frage sprechen von Bestimmungen der Gebührenordnungen. |
| 3.3 | Docstring von `fagHoehe` und Frage `frage_folgekosten`: `.ja` setzt voraus, dass der Zweck aus den Verordnungsakten erkennbar ist. Kein eigenes Feld: Die Wertung bleibt eine. |
| 3.4 | Vorbehalt der weitergehenden landesgesetzlichen Ermächtigung in beiden Docstrings. |
| 4.1 | Docstring von `bis_zum_doppelten_reicht_nicht`: Rechtsprechung B260/01 und V76/2023 ua, Zahlen als Beispiel. |
| 4.2 | Kopf von `Kanal`: unwidersprochenes Vorbringen der Marktgemeinde. |
| 4.3 | Nicht geändert (außerhalb dieses Beitrags); als offener Punkt vermerkt. |
