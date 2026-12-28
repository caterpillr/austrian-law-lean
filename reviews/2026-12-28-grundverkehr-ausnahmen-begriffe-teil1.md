# Grundverkehr Ausnahmen und Begriffe, Teil 1: Kärnten und Oberösterreich (28. 12. 2026)

Unabhängige Prüfung nach `.agents/skills/semantische-pruefung`. Umfang: `KGVG/Ausnahmen.lean`, `OoeGVG/Ausnahmen.lean`,
der Kärntner und oberösterreichische Teil von `Fragen/GrundverkehrAusnahmen.lean` und die geänderten Köpfe in `KGVG/` und
`OoeGVG/`. Grundlage sind nur die gespeicherten RIS-Gesamtfassungen; nichts neu abgerufen, keine Rechtsprechung geprüft,
die Inkrafttretensdaten der Paragraphen nicht nachgeprüft. Zuerst wurden die Antworten allein aus dem Gesetzestext
festgehalten, dann die Module gelesen. Die mit »Ausgabe« belegten Ergebnisse sind mit `#eval` nachgerechnet.
Klassen: 1 falsches Ergebnis, 2 Widerspruch oder verfehlter Ergebnistyp, 3 überzogene oder nicht ausgewiesene Lesart,
4 Unschärfe oder Prosa.

## Funde der Klasse 1

### 1. Kärnten: Übergabe an zwei Kinder gemeinsam ist im Modell nicht befreit

`KGVG/Ausnahmen`: `Miterwerb.andere`, `verwandtenAusnahme`, `fremder_miterwerb`, Kopfabschnitt „Lesarten“.

§ 8 Abs 2 lit f nennt Verträge „zwischen Verwandten in gerader Linie sowie mit Wahlkindern, Geschwistern, Nichten und
Neffen“, alle in der Mehrzahl. Der Nebensatz „auch dann, wenn der Ehegatte … gemeinsam mit dieser erwirbt“ erweitert den
Kreis um den Partner. Er schließt nicht aus, dass zwei Personen des Kreises gemeinsam erwerben. Im Modell ist jeder
weitere Erwerber außer dem Partner `andere` und ergibt ein festes `nein`.

Beispiel: Der Vater übergibt den ganzen Hof an zwei Töchter. Ausgabe für `erwerberin := .geradeLinie`,
`miterwerb := .andere`: `nein`, `ergebnis` prüft also § 10. Nach dem Wortlaut erwerben nur Verwandte in gerader Linie.

Vorschlag: Miterwerb durch eine weitere Person des Kreises als eigener Fall (`ja`, höchstens `offen`). Docstring von
`fremder_miterwerb` und die Zeile im Kopf entsprechend einschränken.

### 2. Kärnten: jede Überlassung des Hofs gilt als „Verpachtung“

`KGVG/Ausnahmen.uebergabeOderPacht`, verwendet in `paarAusnahme` und `verwandtenAusnahme`.

Lit d Z 2, lit e Z 2 und lit f nennen nur „die Übergabe oder die Verpachtung“. `Art.ueberlassung` ist laut
`KGVG.Genehmigung` „Bestandnahme oder sonstige Überlassung der Bodennutzung“. Das Gesetz trennt beides ausdrücklich
(§ 8 Abs 1 lit c, Abs 2 lit c und lit h: „sonstige Überlassung“). Eine unentgeltliche Überlassung des ganzen Betriebs an
ein Kind ist keine Verpachtung; das Modell sagt `ja` (Ausgabe).

Vorschlag: Pacht und sonstige Überlassung als Eingabe unterscheiden, oder `offen` als ausgewiesene Lesart.

### 3. Oberösterreich: die Übergabe eines halben Hofs erfüllt lit d

`OoeGVG/Ausnahmen.litD`.

§ 4 Abs 1 lit d verlangt, dass „durch die Übertragung Alleineigentum eines nahen Angehörigen … oder Miteigentum von nahen
Angehörigen, die Ehegatten, … sind, begründet wird“. Der Docstring nennt das Alleineigentum, die Funktion hat dafür aber
keine Eingabe: Bei einem Erwerber gibt sie dessen Angehörigkeit zurück.

Beispiel: Der Vater überträgt der Tochter die Hälfte aller Grundstücke des Betriebs. Es entsteht Miteigentum von Vater und
Tochter, weder ihr Alleineigentum noch Miteigentum von Ehegatten. `alleGrundstuecke` ist wahr (alle werden, zur Hälfte,
übertragen), Ausgabe `litD true false [.ja]`: `ja`.

Vorschlag: Eingabe „nach der Übertragung gehört alles den Erwerbenden“, oder sie ausdrücklich in `alleGrundstuecke`
aufnehmen und mit einem Beispiel zeigen.

### 4. Oberösterreich: Wohnwagen abseits des Campingplatzes ist ohne Weiteres ein Freizeitwohnsitz

`OoeGVG/Ausnahmen.freizeitwohnsitz`, `ausgeschlossen`, Kopfzitat zu § 2 Abs 6.

§ 2 Abs 6 Satz 1 begründet einen Freizeitwohnsitz „in einem Gebäude bzw. in einem Teil eines Gebäudes (Wohnung)“. Dieses
Merkmal fehlt im Kopfzitat und in der Funktion. Ein Wohnwagen ist dem Wortlaut nach kein Gebäude. Z 4 lässt im
Umkehrschluss daran denken, dass lang abgestellte Wagen erfasst sind. Der Text ist also mindestens unklar.

Beispiel: Wagen drei Monate auf einer Wiese, Zweck Erholung. Ausgabe
`freizeitwohnsitz … (.wohnwagenSonst 1.6. 1.9.) .ja`: `some ja`.

Vorschlag: für `wohnwagenSonst` ab zwei Monaten höchstens `offen`, beide Lesarten im Kopf, das Gebäudemerkmal zitieren.

## Funde der Klasse 3

### 5. Kärnten: „Übergabe“ als jede Eigentumsübertragung ist nicht als Lesart ausgewiesen

`uebergabeOderPacht`, `Fragen.frage_ktn_hofuebergabe`. Auch der Verkauf des ganzen Hofs zum vollen Preis an einen Neffen
ist im Modell frei. „Übergabe“ kann die bäuerliche Übergabe meinen (vgl. lit h „Übergabsvertrag“) oder jede Übertragung.
Die Lesart steht nur als Docstring-Halbsatz, nicht unter „Lesarten“; ein Satz oder Beispiel zum Unterschied fehlt.

### 6. Oberösterreich: die Zählweise der Fristen steht nicht im Kopf

`ausgeschlossen`, `lebensgefaehrten` und ihre Beispiele.

* Zwei Monate: Ein Wagen, abgestellt „von 1.6. bis 31.7.“, gilt als „kürzer als zwei Monate“. Zählen beide Tage voll,
  sind es genau zwei Monate. Der Docstring von `ausgeschlossen` meint mit `bis` den Tag der Entfernung, der Konstruktor
  `wohnwagenSonst` sagt „abgestellt von … bis“. Die Bedeutung von `bis` festlegen.
* Drei Jahre: Beginn 1.3.2023, am 28.2.2026 `nein`. Gerechnet in vollen Tagen ist das der letzte Tag des dritten Jahres.

Beide Beispiele legen den Grenztag fest, ohne dass „Lesarten“ die Zählweise nennt (AGENTS.md, Fristen).

## Funde der Klasse 4

7. `litD` mit `untereinanderPaar := true` und drei Erwerbern ergibt `ja` (Ausgabe). Drei Personen können nicht
   untereinander Ehegatten sein; die unmögliche Eingabe sollte `nein` oder ausgeschlossen sein.
8. `ausgeschlossen (.wohnwagenSonst 1.8. 1.6.)`, Ende vor Beginn, ergibt `true` (Ausgabe).
9. `Fragen.frage_ktn_feld_ehefrau`: „Braucht … keine Genehmigung? Antwort: Nein, sie ist nicht … befreit“ ist doppelt
   verneint. Besser „Ist die Schenkung … befreit?“. Die Antwort sollte sagen, dass die Schenkung des **halben** Ackers
   Miteigentum begründet und nach lit d Z 1 frei ist (`gegenstand := .gemeinschaft`); wer „ein einzelnes Feld“ liest,
   wählt sonst `.einzelnes`. Dasselbe gehört in den Docstring von `Gegenstand.einzelnes` und `feld_zwischen_ehegatten`.
10. `naheAngehoerig` mit `.partner` setzt bei Lebensgefährten die drei Jahre des Abs 8 voraus; das sagt weder der
    Docstring noch verbindet ein Aufruf `lebensgefaehrten` damit.
11. `naheAngehoerig` und `litD` liefern eine `Wertung`, `OoeGVG.Genehmigung.Erwerb` und `Freizeit` verlangen `Bool`. Ein
    `offen` (Wahleltern) lässt sich nicht weiterreichen, und anders als in Kärnten setzt keine Funktion beides zusammen.
    Der Docstring von `OoeGVG.Genehmigung.ergebnis` nennt § 1 Abs 3 nicht (das Kärntner Gegenstück verweist auf seine
    Ausnahmen).
12. Kopf von `KGVG/Genehmigung`, Zitatblock: „lit d: Ehegatten, lit e bis i: Verwandte, … nicht im Einzelnen modelliert“
    ist überholt und falsch zugeordnet (lit e sind eingetragene Partner, lit f Verwandte).

## Ohne Fund

* Kärnten: ganzer Hof an die Tochter frei; einzelnes Feld an den Ehegatten (zur Gänze) nicht nach lit d frei; Stiefkind
  nicht frei; Neffe samt Ehefrau frei; Neffe an Onkel `offen` (ausgewiesen); Ausgedinge nur als Fruchtgenuss oder
  Nutzung. Lit g, h, i und der zweite Fall der lit a entsprechen dem Wortlaut. `ergebnis` setzt mit `Genehmigung.ergebnis`
  richtig zusammen; die Ausländerprüfung des 3. Abschnitts ist ausdrücklich vorbehalten.
* Oberösterreich: Cousin nein, Stiefeltern ja (verschwägert in gerader Linie), Wahleltern `offen`, Pflegeeltern nein,
  Pflegekind und Partner eines Kindes ja; zwei Geschwister nicht nach lit d; § 1 Abs 3 Z 1 bis 4 mit den Bestätigungen.
* Zitate: Die „…“-Stellen beider Module stehen im Gesetzestext (abgesehen von Ziffernzählung und Großschreibung).

## Stichprobe zum Prüfblatt („ohne Wirkung“)

Nachgelesen: K § 17 (nur die zivilrechtlichen Folgen), K § 10 (Voraussetzungen der Genehmigung; lit l Z 1 nennt
Angehörige nur beim Preisangebot) und OÖ § 16 (die Erklärung ist Grundbuchsnachweis, sie befreit nicht): alle drei
bestätigt. Am Rand: OÖ § 7 Abs 2 Z 2 verwendet die nahen Angehörigen wie § 5 Abs 5, steht aber unter „ohne Wirkung“,
während § 5 Abs 5 als wirksam geführt ist.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | `Miterwerb.weitereKreisperson`: gemeinsamer Erwerb zweier Personen des Kreises ist `offen`, mit Lesart und Beispiel. |
| 2 | Eingabe `Zusatz.verpachtung`: Eine Überlassung ist nach lit d bis f nur als Verpachtung erfasst. |
| 3 | `litD` hat die Eingabe `gehoertDanachGanz`; Satz `halber_hof_nicht`. |
| 4 | Gebäudemerkmal zitiert; Wohnwagen ab zwei Monaten abseits des Campingplatzes höchstens `offen`, beide Lesarten im Kopf. |
| 5 | Eingabe `Zusatz.uebergabe` (Wertung) statt stiller Lesart; Lesart im Kopf und Beispiel. |
| 6 | Zählweise beider Fristen mit Gegenlesart im Kopf. |
| 7 | Mehr als zwei Erwerbende ergeben `nein`. |
| 8 | Ende vor Anfang ergibt `none`. |
| 9 | Frage neu gefasst (ganzer Acker, halber Acker); Docstring von `Gegenstand.einzelnes` ergänzt. |
| 10 | Docstring von `naheAngehoerig` verweist auf § 2 Abs 8. |
| 11 | Unter „Nicht modelliert“ vermerkt; `OoeGVG.Genehmigung.ergebnis` verweist auf § 1 Abs 3. |
| 12 | Kopf von `KGVG/Genehmigung` berichtigt. |
