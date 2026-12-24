# Review: Hausbesorgergesetz, Dienstverhinderung, Entlassung, Austritt, Räumung und Pflichten

Gegenstand: `AustrianLawLean/HbG/Dienstverhinderung.lean`, `HbG/Entlassung.lean`, `HbG/Raeumung.lean`, `HbG/Pflichten.lean`,
die Änderungen in `HbG/Beendigung.lean` und `HbG/Entgelt.lean`, `AustrianLawLean/Fragen/Hausbesorger.lean`. Gelesen: die
Gesamtfassung §§ 1 bis 31, die gespeicherten früheren Fassungen der §§ 14, 14b und 17 und die Trefferlisten zu §§ 4, 17, 20
und 30. Nichts neu aus dem RIS geholt, nicht gebaut.

## Erst aus dem Text allein beantwortet

* § 14 Abs 1: Arbeitsjahr ab 31. 12. 2000 alte, ab 1. 1. 2001 neue Fassung.
* § 22 Abs 2: Zustellung 2. 3. 2026, letzter Tag 16. 3.; Zustellung 20. 3. 2026, 14. Tag Karfreitag, letzter Tag 7. 4.
* § 21: Aufforderung 2. 3. 2026, letzter Tag 10. 3.; Aufforderung 10. 4. 2026, Samstag 18. 4., also 20. 4.
* § 23 Abs 3: Ablauf 30. 4. 2026, höchstens 30. 9. (Kündigung, Austritt) bzw. 28. 5. (Entlassung).
* § 30: Baubewilligung 1. 4. 1957 und 1. 7. 1970 liegen nicht „nach“ dem jeweiligen Stichtag; am 1. 7. 1970 gilt aber
  jedenfalls Abs 3.
* Ausnahmen, nach denen gesucht wurde: Beschäftigungsverbote, die § 14b nicht nennt (Fund 1); nicht strafbare Handlungen bei
  §§ 20 und 21 (Fund 2); Arbeitsunfall in der Frage zur groben Fahrlässigkeit (Fund 8).

Die Grenztage stimmen mit dem Modell überein. Die Antworten der Fragen stimmen bis auf die Einschränkung in Fund 8.

## Funde

### Klasse 1

1. **`HbG/Dienstverhinderung.lean`, `entfaellt14b` mit `Abwesenheit.beschaeftigungsverbotMSchG`: Entgelt entfällt bei
   Verboten, die § 14b nicht nennt.** § 14b Abs 1 nennt nur die Verbote „gemäß § 3 Abs. 1 und 3 und des § 5 Abs. 1“ MSchG (in
   beiden Fassungen). § 17 Abs 3 nennt „§§ 3 bis 5 Abs. 1“. Das Modell hat für beide Listen einen Konstruktor. Gegenbeispiel:
   Beschäftigungsverbot nach § 4 MSchG (etwa schwere körperliche Arbeit, gerade bei Reinigungsdiensten). Das Modell sagt für
   Entgelt und Materialkosten `entfaellt`; § 14b Abs 1 lässt sie nicht entfallen. Abhilfe: Konstruktor teilen (Verbote nach
   § 3 Abs 1 und 3, § 5 Abs 1 und die übrigen aus §§ 3 bis 5 Abs 1), bei den übrigen `nichtGeregelt`.
2. **`HbG/Entlassung.lean`, `z2`, `z3`, `austrittZ1`: Die Voraussetzung „strafbar“ fehlt.** § 20 Z 2 und Z 3 verlangen eine
   „strafbare Handlung“, § 21 Z 1 „strafbarer Handlungen gegen die Sicherheit der Ehre, die körperliche Sicherheit“. Keine
   der drei Funktionen hat dafür eine Eingabe, die Docstrings sprechen nur von „Handlung“. Gegenbeispiel: Der Hausbesorger
   beschädigt versehentlich eine Sache eines Mieters (nicht gerichtlich strafbar).
   `z2 .hausbesorger .eigentum .hausbewohner .nein = .ja`, also `entlassungsgrund = .ja`. Ebenso beim Rempler ohne
   Strafbarkeit und beim Austritt. Abhilfe: Pflichtfeld bzw. Wertung `strafbar`. Bei § 21 ist zu prüfen, ob das Wort auch die
   „Verletzungen der Sittlichkeit“ erfasst (offene Lesart).

### Klasse 2

3. **`Dienstverhinderung.lean`, `entgelt`: „nach Antritt des Dienstes“ wird auf § 14 Abs 4 übertragen.** Die Bedingung steht
   nur in Abs 1. Abs 4 (Arbeitsunfall, Berufskrankheit) nennt sie nicht. Trotzdem ergibt
   `.arbeitsunfallOderBerufskrankheit` mit `nachDienstantritt := false` seit 2001 `nichtGeregelt`, mit dem Docstring „§ 14
   Abs 1 regelt den Fall nicht“. Bei der Verschuldensfrage geht das Modell dagegen von `offen` aus. Abhilfe: nur bei Krankheit
   `nichtGeregelt`, beim Unfall Staffel oder `offen`.
4. **`Dienstverhinderung.lean`, `weitereVerhinderung`: Verschulden still entschieden.** Die Funktion hat keine
   Verschuldenseingabe. Eine grob fahrlässig herbeigeführte weitere Krankheit nach Ausschöpfung gibt `some (49, …)`. Abs 3
   wiederholt den Ausschluss nicht, spricht aber vom Entgelt bei „weiterer Dienstverhinderung“ neben Abs 1. Das ist
   mindestens dieselbe offene Lesart wie bei Abs 4, die das Modell dort als `offen` führt. Sie steht weder im Docstring noch
   in den Befunden.
5. **`Raeumung.lean`, `widerruf`: „tritt ein Grund ein“ fehlt.** § 23 Abs 5 verlangt, dass der Entlassungsgrund während der
   Verlängerung eintritt. Die Eingabe `entlassungsgrund` sagt das nicht, und der Docstring („ein Entlassungsgrund nach § 20,
   etwa aus `HbG.Entlassung.entlassungsgrund`“) lädt dazu ein, den alten Grund einzusetzen. Gegenbeispiel: Verlängerung nach
   Entlassung wegen Untreue; mit demselben Grund ergibt `widerruf true true false false .ja = .ja`, die Verlängerung wäre
   immer sofort zu widerrufen. Abhilfe: Parameter und Docstring auf den neu eingetretenen Grund festlegen.
6. **`Pflichten.lean`, `reinigungstakt`: Lesart fest verdrahtet.** Der Einleitungssatz der Z 1 erfasst Räume, die „alle oder
   wenigstens … mehrere“ Bewohner nutzen, lit a sagt „allen Hausbewohnern zugänglich“. Das Modell gibt für `.stiege .mehrere`
   `none` (keine Pflicht). Gegenbeispiel: Haus mit zwei Stiegen, jede nur den Bewohnern ihrer Stiege zugänglich; nach dem
   Modell ist keine zu reinigen. „Alle“ kann auch die auf die Fläche angewiesenen Bewohner meinen. Der Befund sagt
   „Wortlaut“, nennt aber keine Gegenlesart. Abhilfe: Lesart mit Gegenlesart ausweisen oder `offen` führen.
7. **`Entlassung.lean`, Dateikopf „Geltungsbeginn“: „für frühere Tage ist `verzug` mit `none` gesichert“ ist falsch.**
   `verzug` gibt eine `Wertung`, kein `Option`, und prüft kein Datum. Satz streichen oder die Sperre einbauen.
8. **`Fragen/Hausbesorger.lean`, `frage_grobe_fahrlaessigkeit`: Arbeitsunfall nicht ausgeschlossen.** Die Frage spricht von
   einer selbst zugezogenen „Verletzung“; die Antwort ist ein unbedingtes „Nein“. War es ein Arbeitsunfall, sagt das Modell
   selbst `offen` (`entgelt_unfall_verschuldet_offen`). Abhilfe: in der Frage „in der Freizeit“ (kein Arbeitsunfall) ergänzen.

### Klasse 3

9. **`Pflichten.lean`, `mindestausstattung` am 1. 7. 1970: `offen` sagt nicht, was feststeht.** Der Tag liegt sicher nach dem
   1. 4. 1957, also gilt mindestens Wohn- und Kochraum (§ 30 Abs 3); offen ist nur, ob darüber hinaus § 13 Abs 1 gilt. Der
   Docstring von `Ausstattung.offen` sollte das sagen.
10. **„Nicht modelliert“ und Prüfblatt unvollständig.** `Pflichten.lean` nennt § 4 im Titel, sagt aber nichts dazu, dass
    Abs 1 Z 1 lit e (nur als Eingabe erwähnt), Abs 1 Z 2, Abs 4 und Abs 5 fehlen; ebenso fehlen § 13 Abs 2 und Abs 6.
    `Beendigung.lean` nennt § 25 eine „Formvorschrift ohne berechenbaren Inhalt“; Satz 2 („Andere Angaben darf das Zeugnis
    nicht enthalten“) ist eine prüfbare Regel. Im Prüfblatt ist § 3 als „no effect“ geführt, obwohl er Pflichten enthält
    (Anzeige, Hausordnung), die über § 20 Z 4 Folgen haben können. § 29 hat eine Rechtsfolge (günstigere Ansprüche bleiben)
    und ist eher „nicht modelliert“. § 30a: „no effect“ trifft zu.

### Klasse 4

11. **`Raeumung.lean`, Dateikopf:** „die Fristfunktionen geben für Zustellungen oder Todestage vor dem 1. Juli 1970 `none`“
    gilt nicht für `rekursfrist` (und `raeumungsfristEnde` hat keine Sperre).
12. **`Dienstverhinderung.lean`, „Nicht modelliert“, letzter Punkt:** „Die frühere Fassung des § 14 Abs 3 und 4:
    gleichlautend; § 14a …“ ist kein verständlicher Satz. „Gleichlautend“ gehört nicht unter „Nicht modelliert“.

## Judikatur

Die Trefferzahlen zu § 20 (zehn) und § 30 (zwei) stimmen mit den gespeicherten Listen überein, ebenso § 17 (sechs) und § 4
(22). Die Zitate zu RS0062970, RS0062904, RS0062905, RS0062879, RS0063184, RS0063230, RS0062902 und RS0134746 passen zu den
Listen; keiner wird über seinen Wortlaut hinaus angewandt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: eigener Konstruktor `uebrigesBeschaeftigungsverbotMSchG`; § 14b gibt dafür `nichtGeregelt`, § 17 Abs 3 erfasst ihn weiter. |
| 2 | Behoben: Wertung `strafbar` in `z2`, `z3`, `austrittZ1`; bei Verletzungen der Sittlichkeit ohne Strafbarkeit `offen` (Lesart, `sittlichkeit_ohne_strafbarkeit_offen`). |
| 3 | Behoben: `nichtGeregelt` vor Dienstantritt nur noch bei Krankheit. |
| 4 | Behoben: `weitereVerhinderung` nimmt die Verschuldenswertung; nicht verneint ergibt `offen` (Lesart). |
| 5 | Behoben: Parameter `neuerEntlassungsgrund`, Docstring und Befund verlangen den während der Verlängerung eingetretenen Grund. |
| 6 | Behoben: Lesart benannt, Gegenlesart `reinigungstaktGegenlesart`, Satz `reinigung_lesarten`. |
| 7 | Behoben: Satz ersetzt; die Funktionen führen keinen Stichtag. |
| 8 | Behoben: Frage nennt die Freizeit (kein Arbeitsunfall). |
| 9 | Behoben im Docstring von `Ausstattung.offen`. |
| 10 | Behoben: Liste in `HbG.Pflichten` ergänzt; § 25 modelliert (`zeugnisAngabeErlaubt`); Verweis in `HbG.Beendigung` berichtigt. |
| 11 | Behoben: Kopf nennt nur `einwendungsfrist` und `raeumungsfristNachTod`. |
| 12 | Behoben: Satz neu gefasst. |

Nach dem Review geändert, nicht erneut unabhängig geprüft (Meldungen der Prüfläufe): Fristfunktionen in `HbG/Raeumung.lean` und
`verzug` in `HbG/Entlassung.lean` rechnen erst ab 1. 1. 2000 (davor `none` bzw. `offen`); `antragsfristGewahrt` führt die
Verschiebung der rückwärts gerechneten Antragsfrist als offen; `entlassungsgrundAm` gibt vor 1975 `none`; zwei Satznamen
sind jetzt eindeutig.
