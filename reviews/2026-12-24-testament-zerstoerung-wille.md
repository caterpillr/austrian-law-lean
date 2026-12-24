# Review Testament vernichtet: Wille, Irrtum, fremde Hand (§§ 570, 572, 718, 721, 722 ABGB)

Geprüft: `ABGB/TestamentZerstoerung.lean`, `Fragen/TestamentZerstoerung.lean`, die Änderung an `ABGB/TestamentWiderruf.lean`.
Urteil: **noch nicht reif**. Ein Ergebnis zum verlorenen Testament ist falsch, eine Verneinung beruht auf einem Umkehrschluss.
Keine Rechtsauskunft.

## Befunde

### Klasse 1 (falsches Ergebnis)

1. **`folge`, ungeklärte Hand bei offenem Willen.**
   - Modell: `beweisFehlt` nur, wenn `wille v = .ja`. `folge ⟨.ungeklaert, .alle, .ja, .offen, .nein, .nein, _, _, .nein⟩` ergibt
     `offen`, ebenso mit `inhaltBewiesen = .ja`. `zerstoerungsfolge_ausgaenge` hält `offen` für `aufhebungswille = .offen` fest.
   - Richtig: Das ist der Normalfall des verschwundenen Originals. Niemand weiß, wer es vernichtet hat, also auch nicht, mit welchem
     Willen. Nach RS0012797 muss, wer sich auf die Urkunde beruft, den Zufall beweisen. Gelingt das nicht, ist sie nicht
     durchsetzbar. Dass der Aufhebungswille positiv feststeht, verlangt der Rechtssatz nicht.
   - Vorschlag: `hand = .ungeklaert` und `urkunden = .alle` ergibt `beweisFehlt`, unabhängig von `wille`. So bleibt
     `zerstoerungsfolge_monoton` richtig (die Bedingung `wille v ≠ .nein` wäre nicht monoton). `ohne_testierfaehigkeit_bleibt` braucht dann
     auch `hand ≠ .ungeklaert`: Ohne geklärten Hergang steht nicht fest, dass in testierunfähigem Zustand vernichtet wurde.

### Klasse 2 (Typ, Voraussetzung)

2. **`umfang`, `nurEine`: Umkehrschluss aus RS0120603.**
   - Modell: `willeKlarAufVernichtung = .ja` und `zweitesNurAusIrrtumErhalten = .nein` ergibt `widerrufW = .nein` und
     `imZweifelKeinWiderruf` (dritte Aussage von `zweites_original_aus_irrtum`).
   - Text: § 721 Satz 2 ist eine Zweifelsregel. RS0120603 nennt einen Weg, den Zweifel zu beseitigen, nicht den einzigen.
     Beispiel (im Rechtssatz nicht entschieden): Der Verfügende weiß vom zweiten Original beim Notar, zerreißt seines und erklärt vor
     Zeugen, das Testament solle nicht mehr gelten. Hier besteht womöglich kein Zweifel, das Modell sagt fest „nein“.
   - Die Annahme im Kopf nennt die Lücke, das Ergebnis trägt sie aber nicht.
   - Vorschlag: eigene Wertung für sonstige Umstände, die den Zweifel beseitigen, als `(wille klar und Irrtum) oder sonstige`.

3. **`folge`, `dritterMitErmessen`: `offen`, obwohl das praktische Ergebnis feststehen kann.**
   - `inhaltBewiesen = .nein` ergibt `offen`. Ein Widerruf ist ausgeschlossen, und ohne Inhalt lässt sich die Urkunde in keiner
     Lesart durchsetzen: `beweisFehlt`.
   - `offen` darf nur die Frage betreffen, ob sie bei bewiesenem (oder offenem) Inhalt weiter gilt.

### Klasse 4 (Text)

4. **Veraltete Aussagen in Nachbarmodulen.** Im Kopf von `ABGB.TestamentWiderruf` stehen weiter „Das Modell kennt den
   Widerrufswillen nicht“, „Ein Widerruf im Irrtum ist im Modell nicht abgebildet“ und „siehe Annahmen“ zu RS0120603. Der neue
   Satz darunter schränkt das nicht erkennbar ein. `ABGB.LetzterWilleIrrtum` führt den Irrtum beim Widerruf (RS0153228) als
   nicht modelliert.
5. **§ 572 „angegebene Beweggrund“.** Der Kopf zitiert den Wortlaut, das Feld `motivirrtumEinzigerGrund` verlangt keine Angabe.
   Das ist richtig (RS0132880, 2 Ob 111/26a), steht aber nirgends im Modul. Ein Hinweis auf die Spannung in
   `ABGB.LetzterWilleIrrtum` genügt.
6. **`Folge.imZweifelKeinWiderruf`** kommt auch bei `nurEine` ohne Willen, ohne Testierfähigkeit, bei Irrtum oder bei Vernichtung
   ohne Wissen des Verfügenden. Dort ist der Grund nicht § 721 Satz 2, und es besteht kein Zweifel. Docstring anpassen oder den
   Ausgang nach dem Grund trennen.
7. **`zerstoerungsfolge_ausgaenge`:** „jede Art der Hand“ stimmt nicht, `.werkzeug` fehlt.
8. **`frage_versehentlich_zerrissen`:** Unter „Angenommen“ fehlen „nur eine Urkunde“ und „Inhalt bewiesen“. Der zweite Teil des
   Satzes (`bleibtWirksam`) hängt an beidem.
9. **`wortlautLage`:** `inhaltBewiesen` wird zu `zufallUndInhaltBewiesen`. Bei ungeklärter Hand oder Dritten mit Ermessen
   unterstellt das den Zufall. „Die entsprechende Eingabe“ sagt zu viel; die Sätze darüber sind davon nicht betroffen.

## Geprüft und in Ordnung

* Grenztage: Tod am 31. 12. 2016 `none`, am 1. 1. 2017 Ergebnis (§ 1503 Abs 7 Z 1 und 2).
* Die Angabe zur alten Fassung des § 721 (`NOR12018446`) stimmt.
* Die Zitate in »…« (RS0012774, RS0153228, RS0012801, RS0012797, RS0099181, RS0120603) stimmen mit den Rechtssätzen überein.
  `tools/zitate.py` meldet OK, `tools/hinweise.py` keine Fehler.
* Werkzeug und Dritter mit Ermessen, Motivirrtum als einziger Grund, Inhaltsbeweis im Irrtumsfall (ausgewiesene Lesart) und
  `fall_2ob111` entsprechen 2 Ob 111/26a.
* §§ 571, 719 und 724 sind für den Widerruf durch Vernichten ohne Wirkung.
* Die Abfrage „ABGB §721“ (Justiz) wiederholt: 12 Treffer wie im Kopf angegeben.

Nicht geprüft: Gesamtbau und Gate.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 ungeklärte Hand | `folge`: `.ungeklaert` und `.alle` ergibt `beweisFehlt` vor jeder Wertung; neuer Satz `ungeklaert_beweisFehlt`, `ohne_testierfaehigkeit_bleibt` verlangt eine geklärte Hand. |
| 2 `umfang` | neue Wertung `weitereUmstaende`; `nein` nur, wenn weder RS0120603 noch andere Umstände. |
| 3 Dritter mit Ermessen | `inhaltBewiesen = .nein` ergibt `beweisFehlt`, Beispiel in `zerstoerungsfolge_ausgaenge`. |
| 4 Nachbarmodule | Sätze in `ABGB.TestamentWiderruf` und `ABGB.LetzterWilleIrrtum` auf dieses Modul bezogen. |
| 5 § 572 | in den Annahmen ausgewiesen. |
| 6 `imZweifelKeinWiderruf` | Docstring nennt beide Gründe. |
| 7 `zerstoerungsfolge_ausgaenge` | `.werkzeug` ergänzt. |
| 8 Frage | Annahmen ergänzt. |
| 9 `wortlautLage` | Docstring sagt, dass der Vergleich grob ist. |

Zum Prüfblatt: §§ 722 und 717 hatten 11 und 8 Treffer.
