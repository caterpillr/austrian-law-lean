# Review vor dem PR: §§ 68, 69 AbgEO (Jahresfrist, Schweigen, Rundung) und § 299 Abs 1 EO

Zweite Gegenprüfung von `AbgEO/Forderungen.lean`, `EO/Umfang299.lean`, `Fragen/Abgabenexekution.lean`, `Faelle/Abgabenexekution.lean`,
`site/befunde.md`, `site/module.md` und `CORRECTIONS.md` gegen §§ 68, 69, 90a AbgEO, § 299 EO und die gespeicherten RIS-Seiten
(RS0003941, 9 Ob 9/18s, VwGH Ro 2015/16/0012, Trefferlisten). Grenzdaten von Hand nachgerechnet; kein Build, keine neue RIS-Abfrage.

## Funde

Klasse 1 und 2: keine.

### Klasse 3

**P1. `EO/Umfang299.lean`, `## Befunde` zu `unterbrechung299_abgeo`: „dasselbe“ ist weiter gefasst als der Satz und gilt nicht für jeden Verlauf.**
Der Befund sagt: für jedes Ende ab 2006 und jeden Neubeginn nicht davor gibt `unterbrechungNach299` nach dem Wortlaut dasselbe wie
`AbgEO.Forderungen.erstreckung`. Der Satz vergleicht nur `.aufrecht`, `.karenz` und `.unterbrochen`, nicht `.neuerlichGeltend`. Gerade dort
weicht der Wortlaut ab: § 68 Abs 1 Satz 3 AbgEO endet mit „nicht jedoch, wenn das Arbeitsverhältnis oder sonstige Rechtsverhältnis aufrecht
bleibt“, § 299 Abs 1 Satz 3 EO hat diesen Halbsatz nicht. `erstreckung true (.neuerlichGeltend true ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩)` ist
`besteht`; `unterbrechungNach299 .wortlaut` gibt bei `.neuerlichGeltend` mit denselben Daten `nichtGeregelt`. Vorschlag: im Befund „nach einer
Unterbrechung (`.unterbrochen`)“ sagen und den Unterschied beim neuerlich geltend zu machenden Anspruch nennen.

### Klasse 4

* **„gleichlautend“** (Kopf von `AbgEO/Forderungen.lean`, Docstring `erstreckungNachRsp`, `frage_dienstgeberwechsel`): Gleich sind die hier
  herangezogenen Sätze 1 und 2 (bis auf ‚Pfandrechtes‘/‚Pfandrechts‘), Satz 3 nicht (siehe P1). Besser: ‚in Satz 2 gleichlautend‘.
* **RS0003941 als Stütze für das Erlöschen nach mehr als einem Jahr:** Die Folgerung ist als eigene gekennzeichnet. Ihre Quelle ist aber
  schwach: Der Rechtssatz ist in 9 ObA 107/01b als gegenteilig geführt und sagt nichts zur Dauer. Näher läge der Beisatz T1 (Erstreckung
  ‚innerhalb‘ der damaligen Frist) oder der Umkehrschluss zur Jahresfrist selbst, jeweils als eigene Folgerung.
* **9 Ob 9/18s:** Die Aussage zur Identität des Drittschuldners ist eine Hilfsbegründung (die analoge Anwendung des § 299 EO auf die
  vertragliche Verpfändung wird nur unterstellt). Der Kopf nennt die Verpfändung, nicht den Hilfscharakter.
* **RS0003989** (OGH, 9 ObA 22/87, zu § 69 Abs 2 AbgEO, Pfandrangtausch) steht in der gespeicherten Justiz-Trefferliste zu § 69 und betrifft
  den modellierten Rang, fehlt aber unter `## Rechtsprechung`. Die Aussage ‚zur Jahresfrist und Rundung nichts gefunden‘ bleibt richtig.
* **Kopf, ‚Ein Jahr‘:** „bis zum Jahrestag des ersten Tages der Unterbrechung oder zum Tag nach dem Jahrestag des Endes“ lässt offen, welcher
  Tag gilt. Das Modell nimmt den späteren (`hoechstensEinJahr`, `max`).
* **Schalttag am Ende:** Für ein Ende am 29. Februar 2028 (Jahrestag auf den 28. Februar 2029 geklemmt: 28. 2. `besteht`, 1. 3. `offen`,
  2. 3. `nicht geregelt`) gibt es keinen Satz und kein Beispiel; `unterbrechung_schalttag` deckt nur das Ende am 28. Februar 2027.

## Ohne Befund

* **Jahresfrist:** `hoechstensEinJahr` stimmt an den Enden 31. 12. 2026, 28. 2. 2027, 28. 2. 2028 und 29. 2. 2028. `unterbrechung_grenze`,
  `unterbrechung_schalttag` und `frage_unterbrechung` sagen, was ihre Docstrings sagen.
* **Übergang:** § 90a Abs 5 stimmt mit dem Kopf überein; ‚nach‘ dem 31. Dezember 2005 ist ab 1. Jänner 2006 (`unterbrechung_ohne_antwort`).
  Dass der Beginn einer Karenz nicht geprüft wird, ist ausgewiesen.
* **Rundung:** `rundungsfenster`, `aufrunden_uebersteigt`, `zuteilungW_beispiele`, `voll_gedeckt_ohne_rundung`, `frage_rang` und
  `rang_im_fall` stimmen rechnerisch und mit ihrer Prosa.
* **Hypothesen:** `bis_jahrestag_besteht` und `unterbrechung299_abgeo` haben erfüllbare Voraussetzungen (Beispiele vorhanden).
* **Entscheidungen:** Die Zitate aus RS0003941 und VwGH Ro 2015/16/0012 (J02, J03) stehen so im Text; Daten und ECLI zu RS0003941 und
  9 Ob 9/18s stimmen.
* **`site/befunde.md`, `site/module.md`, `CORRECTIONS.md`:** nicht weiter gefasst als die Sätze; die Zeile der Modultabelle gleicht dem Kopf.
* **Funde der ersten Gegenprüfung** (`reviews/2026-12-23-abgeo-forderungen-lesarten.md`): F1 bis F5 sind im jetzigen Stand behoben.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| P1 | Befund in `EO/Umfang299.lean` auf aufrecht, Karenz und `.unterbrochen` beschränkt, Unterschied beim neuerlich geltend zu machenden Anspruch genannt. |
| ‚gleichlautend‘ | In `AbgEO/Forderungen.lean` und `Fragen/Abgabenexekution.lean` auf Satz 2 beschränkt. |
| RS0003941 | Unverändert: als eigene Folgerung gekennzeichnet, mit dem Hinweis, dass es zur Dauer keine Entscheidung gibt. |
| 9 Ob 9/18s | Im Kopf als Hilfsbegründung bezeichnet. |
| RS0003989 | Unter `## Rechtsprechung` ergänzt, als nicht modelliert. |
| ‚Ein Jahr‘ | Kopf: Das Modell nimmt den späteren Tag. |
| Schalttag am Ende | `example` für das Ende am 29. Februar 2028 ergänzt. |
