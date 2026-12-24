# Review: WKlG § 12 Abs 5, beide Lesarten zum „Ausmaß der Überschreitung“ (Issue #1058)

Gegenstand: `AustrianLawLean/WKlG/Bebauung.lean`, `AustrianLawLean/Faelle/Kleingarten.lean`,
`AustrianLawLean/Fragen/Kleingarten.lean`. Gelesen: § 12 WKlG (`LWI40016494`, frühere Fassungen `LWI40013151`,
`LWI40001409`), LVwG Wien VGW-112/067/2255/2025 im Volltext, die Trefferlisten und gespeicherten Texte der Suche.
Nichts neu aus dem RIS geholt, nicht gebaut.

## Erst aus dem Text allein beantwortet

* Balkon 1,30 m, 4 m lang: 0,4 m². Nach dem Wortlaut die nächstliegende Lesart; die volle Zurechnung (5,2 m²) verträgt sich
  schlecht mit „im Ausmaß der Überschreitung“.
* 180 m² Garten, ganzjähriges Wohnen (Grenze 45 m²), Balkon 1,40 m × 5 m: Streifen 1 m², ganz 7 m². Haus 44 m²: eingehalten
  bzw. verletzt. Haus 38 m²: nach beiden eingehalten. 38 m² + 1 cm²: Streifen eingehalten
  (39 m² + 1 cm²), ganz verletzt (45 m² + 1 cm²). 44 m² + 1 cm²: nach beiden verletzt.
* 1,20 m und 70 cm: nichts; 1,21 m und 71 cm: 1 cm mal Länge (Gegenlesart: ganze Ausladung).

Das Modell rechnet in allen Punkten ebenso. Bei Rechnung, Grenzen und allgemeinen Sätzen (`ausmass_unterschied`,
`ausmass_gleich_gdw`, `ausmass_sprung`, `bebauteFlaecheNach_le`, `flaeche_lesart_offen_gdw`,
`flaeche_lesart_entschieden`) kein Fund.

## Funde

### Klasse 1

Keine.

### Klasse 2

1. **`site/module.md` ist nicht neu erzeugt, das Gate scheitert.** Die Zeile `-- Modultabelle:` in `WKlG/Bebauung.lean`
   nennt jetzt `flaeche_lesart_offen_gdw`, `site/module.md` nicht. `python3 tools/module_erzeugen.py --pruefen` endet mit
   Fehler. Abhilfe: `python3 tools/module_erzeugen.py`, Datei mitnehmen.
2. **`## Spannungen`, „Art: Gerichte“.** Die Webseite beschriftet diese Art mit „Gerichte entscheiden verschieden“
   (`SPANNUNG_ARTEN` in `site/build.py`). Belegt ist genau eine Entscheidung; eine abweichende wurde nicht gefunden. Die
   Seite behauptet also etwas, das niemand gezeigt hat. Besser „Einschränkung“ (das Gericht lässt im Ergebnis den Freibetrag
   weg, den der Wortlaut gibt).

### Klasse 3

3. **`variante_haengt_an_lesart`: Der Doc-Kommentar sagt mehr als der Satz.** „ein Haus bis 38 m²“, „bis einschließlich
   44 m² offen“, „darüber passt es nach keiner“ sind Bereichsaussagen; bewiesen sind nur die vier Punkte 38 m²,
   38 m² + 1 cm², 44 m² und 44 m² + 1 cm². Abhilfe: über die Hausfläche quantifizieren (drei Bereiche) oder „im Beispiel
   bei …“ schreiben.
4. **`frage_balkon_lesart`: „Das Modell entscheidet die Frage nicht“ stimmt so nicht.** `bebauteFlaeche`, `maengel` und
   `zulaessigkeit` rechnen fest nach der Streifen-Lesart (so auch der Abschnitt „Modell:“ der Spannung); der Fall gibt mit
   `zulaessigkeit … .ja = .ja`, obwohl die Fläche nach der Gegenlesart verletzt ist. Offen lässt die Frage nur
   `flaecheBeideLesarten`. Abhilfe: genau das sagen.
5. **„Stand der Suche“ überzeichnet, was gelesen ist.**
   * „die neuesten noch nicht zitierten gelesen: keiner zur Frage“: Die Texte wurden gespeichert und nach Stichwörtern
     durchsucht, die Passagen nicht vollständig gelesen.
   * „2008/05/0133, hier nicht einschlägig“: Der Text wurde in dieser Suche nicht geholt. Belegt ist nur der schon in
     `WKlG/Verfahren.lean` zitierte Rechtssatz, der zu Balkon und Dachvorsprung nichts sagt.
   * „LVwG 34 Treffer …, zur Frage nur VGW-112/067/2255/2025“: 24 der 34 Treffer wurden nicht geholt, bei einem Teil der
     übrigen nur Kopf und Stichwörter geprüft. Richtig ist „unter den zehn neuesten nur …, die übrigen nicht gelesen“.

   Die wiederholte Stichwortsuche (Balkon, Dachvorsprung, Vordach, Ausladung, „zugerechnet“, „Ausmaß der Überschreitung“)
   über die gespeicherten Texte ergab keine weitere Entscheidung, die § 12 Abs 5 auf eine Überschreitung anwendet; in
   2012/05/0194 steht nur der Normtext.
6. **Spannung: „der bloße Überschuss über 70 cm ergäbe nach eigener Rechnung etwa 10,9 m²“.** Nach „Das Gericht kommt so
   auf …“ liest sich „nach eigener Rechnung“ als Rechnung des Gerichts. Das Gericht rechnet das nicht. Die Zahl stimmt
   (5,36 + 2,40 × 2,30 ≈ 10,9) und setzt 2,40 m Breite voraus. Abhilfe: „Selbst gerechnet (Breite 2,40 m) wären es mit dem
   bloßen Überschuss etwa 10,9 m²; diese Zahl steht nicht in der Entscheidung.“
7. **Ältere Aussagen blieben ohne den neuen Vorbehalt.**
   * `## Befunde`, „Balkon mit Freibetrag“: „bringt nur diesen Zentimeter mal seine Länge“ ohne Hinweis auf die Lesart.
   * Doc-Kommentar von `balkon_freibetrag`: „Es gibt keinen Sprung. Für jeden Bauteil.“, während `ausmass_sprung` und der
     neue Befund das auf die Streifen-Lesart beschränken.
   * `Faelle/Kleingarten.lean`, Punkt „Mit 44 m² Haus und 16 m² Terrasse ist keine modellierte Grenze verletzt“: gilt nur
     nach der Streifen-Lesart; der Vorbehalt steht nur beim Punkt darüber.

### Klasse 4

8. Spannung: Das Zitat enthält „§ 12 Abs. 5 BO für Wien“. Gemeint ist offenbar § 12 Abs 5 WKlG; ein Satz außerhalb des
   Zitats sollte das Versehen nennen.
9. Spannung: „weil das Wohnhaus mit 49,96 m² die 50 m² schon fast ausschöpfte“ trägt allein nicht; genauer: Mit den 5,36 m²
   des Poolhauses waren die 50 m² schon ohne Vorsprung überschritten. Dass es für das Ergebnis auf den Vorsprung nicht ankam,
   stimmt.
10. Spannung, „Modell:“: `ausmass_sprung` ist ein allgemeiner Satz über die zugerechnete Fläche, kein Beispiel für
    verschiedene Ergebnisse. Besser `variante_haengt_an_lesart` nennen.
11. `maengel` und `zulaessigkeit`: Die Doc-Kommentare nennen die fest verwendete Lesart nicht.
12. `CORRECTIONS.md` hat keine Zeile zur geschärften Lesart (AGENTS.md, Korrekturenliste). Der Befund in `site/befunde.md`
    nennt die Lesart, aber nicht, dass das Ergebnis in Grenzfällen offen ist.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | `site/module.md` im Integrationscommit neu erzeugt. |
| 2 | Art der Spannung auf „Einschränkung“ geändert. |
| 3 | `variante_haengt_an_lesart` für jede Haus- und Terrassenfläche bewiesen; die Zahlen stehen als Beispiel darunter. |
| 4 | Antwort in `frage_balkon_lesart` berichtigt. |
| 5 | „Stand der Suche“ sagt jetzt, was abgerufen, durchsucht und nicht gelesen ist. |
| 6, 9 | Die 10,9 m² sind als Rechnung des Moduls bezeichnet; die Begründung zur Entscheidungserheblichkeit nennt Wohnhaus und Poolhaus. Außerdem gestrichen: die Aussage, das Gericht gebe den Wortlaut an anderer Stelle wieder (die Stelle gehört zur wiedergegebenen Bescheidbegründung). |
| 7, 11 | Lesart-Vorbehalt im Befund, bei `balkon_freibetrag`, `maengel` und im Fall ergänzt. |
| 8 | Hinweis, dass „BO für Wien“ in der Entscheidung das WKlG meint. |
| 10 | Unterschiedsbeispiel verweist auf `variante_haengt_an_lesart`. |
| 12 | Zeile in `CORRECTIONS.md` und Ergänzung in `site/befunde.md` im Integrationscommit. |
