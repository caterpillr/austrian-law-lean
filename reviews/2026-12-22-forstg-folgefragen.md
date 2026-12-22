# Semantische Prüfung: ForstG-Folgefragen (Waldboden, Untergrenze beim Großkahlhieb)

Geprüft: der Diff (`ForstG/Waldboden.lean`, `ForstG/Wald.lean`, `ForstG/Wiederbewaldung.lean`, `ForstG/WiederbewaldungAllaussagen.lean`,
`Fragen/WaldFlaechen.lean`, `Fragen/WasserWald.lean`) gegen § 1a, § 4, § 82 und § 85 ForstG, die Rechtssätze zu § 82 und eine Abfrage
`ris.py judikatur "ForstG 1975 §1a" --gericht Vwgh --text --anzahl 100` (60 Treffer, gefiltert nach Abs 2, Abs 3 und unbestockten Flächen
gelesen). `lake build` wurde nicht ausgeführt. Von den Werkzeugen lief nur `tools/module_erzeugen.py --pruefen`.

Klassen: 1 verdrehte Ungleichung oder Richtung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlender Teil, 4 kleinere Unschärfe.
Klasse 1 wurde nicht gefunden. Die Grenzwerte (5 000 m², 8 m mal 625 m und 626 m, Hochlage 500 und 501 Höhenmeter, zehnter Jahrestag) stimmen
mit den Definitionen überein.

## Klasse 2

### F1. `istWald` und `nachAbs2`: dauerhaft beseitigter Bewuchs ergibt „kein Wald“, der VwGH sagt das Gegenteil
`AustrianLawLean/ForstG/Waldboden.lean`, `nachAbs2`, `istWald`.
Bei `warWald = true`, `voruebergehend = .nein` und ohne Bewuchs liefert `istWald … .nein` den Wert `.nein`. Die Rechtsprechung sagt:
* VwGH 2009/10/0075, 13. 12. 2010 (`ECLI:AT:VWGH:2010:2009100075.X02`): »Die Entfernung des Bewuchses kann nicht zum Verlust der einmal eingetretenen Waldeigenschaft führen«.
* VwGH 2009/10/0052 (`…X02`): Eine Feststellung „nicht Wald“ kommt in Betracht, wenn die Fläche zehn Jahre unbestockt geblieben und anders verwendet worden ist.
* VwGH 2005/10/0037 und 2006/10/0005: Die Waldeigenschaft bleibt grundsätzlich für die nächsten Jahre erhalten, außer etwa bei einer Rodungsbewilligung.

Gegenbeispiel: Wald wird ohne Bewilligung gerodet und als Parkplatz asphaltiert. Das Modell sagt „kein Wald“.
Vorschlag: Bei früherem Wald und `voruebergehend = .nein` nicht `.nein` liefern. Entweder `.offen`, oder Rodungsbewilligung und „zehn Jahre
unbestockt und anders verwendet“ als Eingaben führen. Die Rechtssätze in den Kopf, als Spannung zum Wortlaut „vorübergehend“.

### F2. Ausnahme vor Abs 3 ist fest verdrahtet, obwohl der Text und der Kopf das nicht hergeben
`Waldboden.lean`, `istWald`, Modellannahme „Ausnahmen zuerst“, `istWald_ausgaenge`.
§ 1a Abs 4 lit a beginnt mit „unbeschadet anderer Bestimmungen dieses Bundesgesetzes“, und lit a erfasst anders als forstlich genutzte Flächen.
Abs 3 gilt „unbeschadet ihrer besonderen Nutzung“. Der Kopf sagt, das Verhältnis sei „damit nicht entschieden“, der Code entscheidet es aber
(`.nein`). Gegenbeispiel: Holzlagerplatz, Ausnahme `andersGenutztOhneDichtenBewuchs`, `nachAbs3 true .ja .ja` ergibt `.nein`.
Vorschlag: Für lit a zusammen mit `abs3 = .ja` oder `.offen` das Ergebnis `.offen`, mit Satz. Den Satz im Kopf anpassen.

### F3. Abs 3 ohne die Rechtsprechung: Ein Holzlagerplatz muss zur Bewirtschaftung erforderlich sein
`Waldboden.lean`, Kopf „Rechtsprechung“, `nachAbs3`, `nebenflaeche_ohne_mindestmass`; `Fragen/WaldFlaechen.lean`, `frage_rueckeweg`.
VwGH Ra 2015/10/0016, 18. 3. 2015 (`ECLI:AT:VWGH:2015:RA2015100016.L01`): »Ein Holzlager- und Manipulationsplatz gilt nur dann gemäß § 1a
Abs. 3 ForstG 1975 als Wald, wenn er zur Bewirtschaftung des Waldes erforderlich ist«. Der Kopf sagt „nicht gesondert abgefragt“.
Vorschlag: Rechtssatz zitieren. „Erforderlich“ als eigene Wertung führen (für Holzlager- und Manipulationsplätze, sonst Analogie) oder im
Docstring von `dient` als Inhalt dieser Wertung nennen. Im Docstring und Befund zu `nebenflaeche_ohne_mindestmass` „Holzlagerplatz“ entsprechend
ergänzen.

### F4. `frage_schmaler_streifen` widerspricht dem geänderten Satz
`AustrianLawLean/Fragen/WasserWald.lean`, Docstring: „bei einer Breite bis zu 50 Metern kommt es nur auf die Länge an … die Fläche spielt dort
keine Rolle (`grosskahlhieb_schmal`)“. `grosskahlhieb_schmal` verlangt jetzt `600 < l ∧ 5000 < b * l`. Gegenbeispiel: 1 m mal 700 m, genau die
neue `frage_sehr_schmaler_streifen`. Der Schlusssatz desselben Docstrings widerspricht dem Anfang ebenfalls.
Vorschlag: „kommt es auf die Länge an, sofern die Fläche über einem halben Hektar liegt“.

### F5. § 85 Abs 1 lit a auf eine Fläche samt Anrechnung angewandt
`Wiederbewaldung.lean`, `grosskahlhieb_bewilligungspflichtig` (Docstring), Befund „Kein Großkahlhieb bis zu einem halben Hektar“, Spannung,
`untergrenze_unterschied` (Docstring).
`flaecheM2` enthält nach der Modellannahme die angrenzenden Kahlflächen und nicht gesicherten Verjüngungen. § 85 Abs 1 lit a betrifft Kahlhiebe
„auf einer zusammenhängenden Fläche“, die angrenzenden Flächen regelt lit b. Gegenbeispiel: eigener Hieb 500 m² mit 650 m Länge neben 6 000 m²
Kahlfläche. Der Satz wäre dann über lit a nicht belegt, sondern allenfalls über lit b (nicht modelliert). Ebenso sagt „ist nicht einmal
bewilligungspflichtig“ (601 m²) zu viel: Geprüft ist nur lit a.
Vorschlag: „erreicht die Größenschwelle, die § 85 Abs 1 lit a (eigene Fläche) bzw. lit b (mit angrenzenden Flächen) nennt“ und „nach lit a
nicht bewilligungspflichtig“. Der Satz selbst ist nur `5000 < f → 5000 ≤ f`; als ausgewiesen kennzeichnen und nicht als Schlüsselsatz führen.

## Klasse 3

### F6. Untergrenze als harte Bedingung in `istGrosskahlhieb`
Vertretbar, aber zu fest. Der Satz steht in einem echten Rechtssatz, ist dort aber nur ein Begründungsschritt zur Konsumtion (Z 30 durch Z 29).
Ein schmaler Streifen war nach dem Rechtssatz nicht Thema. Er leitet die Grenze „gemäß § 82 Abs. 2“ ab, wo der Wortlaut von lit a keine Fläche
nennt, und sagt „übersteigen“, obwohl der von ihm genannte § 85 Abs 1 lit a „ab“ sagt. AGENTS.md („Offene Lesarten nicht im Code entscheiden“,
„Rechtssatz ohne Fall im Text“) spricht für `.offen` im Abweichungsbereich (Wortlaut ja, Fläche höchstens 5 000 m²). Formal zulässig bleibt die
jetzige Fassung, weil sie als Auslegung benannt ist und `untergrenze_unterschied` den Unterschied zeigt.
Vorschlag: `Kahlhieb.offen` (oder eigene `…W`-Sicht) für diesen Bereich. Andernfalls in Spannung und Frage sagen, dass der Rechtssatz den
schmalen Streifen nicht entschieden hat.

### F7. `frage_sehr_schmaler_streifen`: Annahme zur Anrechnung fehlt
`Fragen/WaldFlaechen.lean`. Die Antwort „Nein“ gilt nur ohne angrenzende Kahlflächen und nicht gesicherte Verjüngungen (§ 82 Abs 2 letzter Satz).
Mit 5 000 m² angrenzender Kahlfläche wäre derselbe Streifen ein Großkahlhieb. Es fehlen auch „Rechteck“ und „keine Ausnahmebewilligung“.
Die Annahmen ergänzen.

### F8. `frage_rueckeweg`: Annahme „keine Ausnahme nach Abs 4 oder 5“ fehlt
`Fragen/WaldFlaechen.lean`. Bei `frage_kahlschlag_bleibt_wald` steht sie, hier nicht, obwohl der Satz `ausnahme = none` voraussetzt. Ergänzen,
ebenso „erforderlich“ (F3).

### F9. Pflichtschritte fehlen
* `AustrianLawLean.lean` und `site/module.md` sind nicht neu erzeugt: `tools/module_erzeugen.py --pruefen` meldet FEHLER (beide neuen Module
  fehlen, zwei Tabellenzeilen veraltet). Ohne Import baut das Gate die neuen Sätze nicht.
* `stand/ForstG-10010371.json`: Eintrag für § 85 (`NOR40029341`) fehlt. `dateien` der §§ 1a, 4 und 82 und der Judikatur-Einträge §1a und §82
  um die neuen oder geänderten Dateien ergänzen.
* `CORRECTIONS.md`: Die Änderung von `istGrosskahlhieb` ändert ein veröffentlichtes Ergebnis (1 m mal 601 m, alt Großkahlhieb, neu keiner).
  Die Zeile fehlt.

## Klasse 4

* `Waldboden.lean`, `istWald`: Der Docstring fragt „Ist die Fläche Wald?“. `.nein` heißt aber nur „nicht nach Abs 1 bis 5“. § 4 (Neubewaldung,
  Ersatzaufforstung, Förderung) und § 5 (Feststellung) gehen nicht ein. Im Docstring und unter „Nicht modelliert“ sagen.
* `Waldboden.lean`, `foerderungUnterliegt`: `some false` ohne Auszahlung heißt nur „nicht nach Abs 3“. Abs 1 kann trotzdem greifen. Im Docstring sagen.
* `WiederbewaldungAllaussagen.lean`, Befund zu `untergrenze_nur_schmale_streifen`: „höchstens 8 m breit“ gilt nur für ganze Meter (8,3 m mal
  601 m sind unter 5 000 m²). „in ganzen Metern“ ergänzen.
* `Waldboden.lean`, Befund „Kahlfläche bleibt Wald“: Die Annahme „keine Ausnahme nach Abs 4 oder 5“ fehlt im Befund und im Docstring.

## Nebenbefund

`site/mitarbeit.json` führt Nr. 942 („istGrosskahlhieb kennt die Untergrenze … nicht“) noch als frei. Mit diesem Diff ist der Punkt überholt.

## Erledigung

Die Rechtssätze zu F1 und F3 wurden vor der Änderung im RIS nachgelesen (VwGH, ForstG 1975 § 1a).

| Fund | Erledigung |
|---|---|
| F1 | `Waldboden.nachAbs2`: ja bei nur vorübergehender Verminderung, sonst offen; Satz `dauerhaft_entfernt_offen`; VwGH 2009/10/0075 und 2009/10/0052 im Kopf. |
| F2 | `Waldboden.istWald`: Bei Abs 4 lit a ist die Antwort offen, wenn Abs 2 oder 3 nicht ausscheiden. |
| F3 | Neu `Waldboden.holzlagerplatz` mit der Erforderlichkeit und Satz `holzlagerplatz_nicht_erforderlich`; VwGH Ra 2015/10/0016 und die Abfrage im Kopf. |
| F4 | Antworttext in `Fragen/WasserWald.lean` berichtigt. |
| F5 | Texte auf § 85 Abs 1 lit a und lit b eingegrenzt; `grosskahlhieb_bewilligungspflichtig` ist ausgewiesen und kein Schlüsselsatz mehr. |
| F6 | Beibehalten: Die Untergrenze folgt dem Rechtssatz eines Höchstgerichts, der Unterschied zum Wortlaut ist als Spannung geführt und bewiesen. |
| F7, F8 | Annahmen in den Fragen ergänzt. |
| F9 | Mit dem Integrationscommit (Stand, Modultabelle, Importe, `CORRECTIONS.md`). |
| Klasse 4 | Reichweite der Antworten im Kopf und in den Befunden ergänzt. |
