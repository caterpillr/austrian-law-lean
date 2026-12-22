# Review: AlVG § 82 Allaussagen (Altersteilzeit82Allaussagen, Fragen/AltersteilzeitUebergang)

**Gegenstand:** `AustrianLawLean/AlVG/Altersteilzeit82Allaussagen.lean` und `AustrianLawLean/Fragen/AltersteilzeitUebergang.lean` (neu). Beide beweisen Allaussagen über die unveränderten Definitionen in `AustrianLawLean/AlVG/Altersteilzeit82.lean`.

**Methode:** Skill `semantische-pruefung` und AGENTS.md Abschnitt 3. Jeden Satz mit Docstring, Befund und Fragetext verglichen, dazu die Definitionen und der im Kopf von `Altersteilzeit82` zitierte Wortlaut samt `## Spannungen`. Der Bau beider Module (`--wfail`) ist grün. Das RIS wurde nicht abgefragt. Richtung und Quantoren habe ich am Satz selbst nachgelesen, nicht nur am Namen.

**Gesamturteil:** Die Beweise tragen im Wesentlichen, was die Sätze sagen. Es gibt keine falsche Aussage im Code (Klasse 1: keine Fälle). Die Funde betreffen Prosa, die mehr oder anderes sagt als der Satz, und zwei Stellen, an denen eine Lesart des Ausgangsmoduls als Befund erscheint.

## Klasse 1 (falsche Aussage, Modellfehler)

Keine.

## Klasse 2 (Prosa behauptet mehr oder anderes als der Beweis)

1. **`wochen_monoton` und Befund Abs 8: Richtung verkehrt.** Der Befund sagt, die erforderlichen Wochen „steigen mit dem Laufzeitbeginn nie“. Bewiesen ist das Gegenteil, nämlich dass sie nie fallen (spätere Laufzeit gibt mindestens so viele Wochen). Die Überschrift des Docstrings „(steigt nie)“ ist ebenfalls verkehrt, der Docstring-Text („sinken … nie“) stimmt. Der Name `wochen_monoton` ist richtig.
2. **`frage_hoechstdauer_nie_laenger`: „Nein“ ist zu stark.** Der Satz beweist `m ≤ n` nur, wenn beide Höchstdauern `some (.halbjahre _)` sind. Für Laufzeiten ab 1. 1. 2029 liefert das Modell `some .offen`. Das Ausgangsmodul hält dazu fest, dass wörtlich Z 1 (viereinhalb Jahre) und Z 2 (vier Jahre) weiter zutreffen. Dann wäre die Dauer ab 2029 gerade länger als die dreieinhalb Jahre für 2028. Die Frage „Kann die Höchstdauer bei späterem Beginn länger sein?“ mit einem unbedingten „Nein“ zu beantworten, entscheidet diese Lesart (AGENTS 3.2, offene Lesarten). Der Nachsatz nennt `some .offen`, die Antwort bleibt aber „Nein“. Besser: „Soweit das Modell eine Dauer bestimmt, nein; ab 2029 offen.“ Dieselbe Verkürzung im Befund Abs 8 („wird mit dem Laufzeitbeginn nie länger“) und in der Überschrift von `hoechstdauer_antiton`: Die Hypothese „beide bestimmt“ steht nur im Satz und im Docstring, nicht im Befund.
3. **`frage_blockzeit_neufassung`: „nur“ unbewiesen, Antwort doppeldeutig.** Die Antwort sagt „Offen bleibt die Frage nur für Laufzeiten bis 31. Oktober 2026 mit späterem Anspruchsbeginn“. Das neue Modul beweist nur die Richtung „Laufzeit nach dem 31. 10. 2026 ergibt `ja`“. Die Umkehrung (offen höchstens dort) steht allein als Einzelbeispiel in `blockzeit_beispiele` und im Docstring von `neueBerechnung194`. Entweder den Satz nachliefern (`neueBerechnungBlockzeit l a = .offen → neuesRechtBlockzeit l = false ∧ Datum.lt l a ∧ Datum.lt (d 2026 10 31) a`) oder „nur“ streichen. Die Frage „Ist offen, ob die Neufassung gilt?“ mit „Nein“ kann außerdem als „die Neufassung gilt nicht“ gelesen werden. Besser: „Nein, nicht offen: sie gilt.“
4. **Frage Blockzeit und Satz `neues_recht_blockzeit_gdw`: Reichweite.** Die Frage spricht von „die Neufassung des § 27 für den Lohnausgleich“. Satz 4 erfasst nur § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz. Der Rest der Berechnung bleibt nach Satz 3 bei der Fassung BGBl. I Nr. 118/2023 (`lohnausgleichFassung`). Die Reichweite im Fragetext und im Befund („Die Neufassung gilt“) nennen. Außerdem hat `neuesRechtBlockzeit` keinen Blockzeit-Parameter, die Sätze gelten also für Blockzeitvereinbarungen nur dem Docstring nach (Satz 4 sagt „Blockzeitvereinbarungen“).
5. **Befund Abs 8, Erfüllung: „schadet nur bis 54 Monate nach Laufzeitbeginn nicht“.** Bewiesen ist `some true → … ∧ m ≤ 54`, also eine obere Schranke und eine Implikation. Für Laufzeit 2027 gilt 48, für 2028 42 Monate. „54“ ist nur der größte Wert. „nur … nicht“ lädt zum Umkehrschluss ein („danach schadet es“), das Modell liefert dort aber `none`, nicht „schadet“ (AGENTS: Schweigen ist nicht „nein“). Formulierung: „Eine bloße Erfüllung schadet nicht, solange höchstens 6 Monate je Halbjahr der Höchstdauer, also höchstens 54 Monate, seit Laufzeitbeginn vergangen sind; danach sagt Abs 8 nichts.“ Gleiches im Docstring von `erfuellung_schranken`.
6. **Befund Abs 6 Satz 2 unvollständig.** „Satz 2 greift für jeden Antragstag bis 31. Dezember 2023“. `abs6_satz2_gdw` verlangt außerdem weiblich und höchstens sechs Monate nach dem Regelpensionsalter. Im Befund ergänzen: „bei weiblichen Versicherten und höchstens sechs Monaten …“. Der Docstring des Satzes ist vollständig.
7. **Befund Abs 5: „747 Tage“ nur als Beispiel belegt.** `tage_covid_schranke` begrenzt durch `covidEnde.toTag + 1 - covidBeginn.toTag`. Dass dies 747 ist, zeigt nur das `example` (`decide +kernel`, mit `tageImCovidZeitraum … = 747`). Die Rechnung selbst (15. 3. 2020 bis 31. 3. 2022 einschließlich = 747) ist richtig. Ein eigener Satz (`covidEnde.toTag + 1 - covidBeginn.toTag = 747`) würde den Befund tragen, sonst „nach dem Beispiel“. Die Formulierung „Höchstzahl“ in der Überschrift von `tage_covid_schranke` und `@key abs5/satz5` legt nahe, Satz 5 nenne eine Höchstzahl. Der Text nennt keine. Die Schranke folgt aus dem Zeitraum und aus der Modellierung (`tageImCovidZeitraum`).
8. **Befund Abs 5: „nie mehr als die Länge der Unterbrechung“.** Das gilt für `tage_covid_im_intervall` (Tage im Zeitraum), nicht für `jahreszeitraum_schranken`. Der Satz `tage_covid_im_intervall` fehlt in der Namensliste des Befunds Abs 5, der Befund nennt ihn nicht.

## Klasse 3 (Lesart, Lücke)

1. **„Die Lesarten … bleiben unentschieden“ (Dateikopf) trifft nicht für alle Befunde zu.** Das Ausgangsmodul entscheidet in diesen Fällen eine Lesart, und die Allaussagen schreiben sie fort, ohne sie unter „Annahmen“ zu nennen:
   * **Abs 8 Schlussteil Satz 2 (Spannungen: „Zeitraum in Abs 8 Schlussteil Satz 2“):** Der Zeitraum wird ab Laufzeitbeginn in vollen Monaten gerechnet. `erfuellung_schranken` und `erfuellung_monoton_monate` und die „54 Monate“ im Befund gelten nur unter dieser Lesart. In Annahme (2) nennen oder den Befund als „im Modell, gerechnet ab Laufzeitbeginn“ kennzeichnen.
   * **Abs 6 Satz 2 („Ende 2023“):** Jahr höchstens 2023 setzt den 31. 12. 2023 als letzten Antragstag voraus (Lesart, Spannungen).
   * **Abs 6 Satz 1:** Der Stichtag 1. 1. 2023 für „Inkrafttreten des BGBl. I Nr. 11/2023“ ist Annahme (3) des Ausgangsmoduls, `abs6_satz1_gdw` („Jahr höchstens 2022“) hängt daran.
   * **Abs 8 Z 1 bis 3:** Die Wahl der späteren Ziffer ist in Annahme (2) genannt, dort richtig, aber in `frage_hoechstdauer_nie_laenger` nicht (siehe Klasse 2, Nr. 2).
2. Keine neue stillschweigend entschiedene Lesart in Abs 1, 2, 5 Satz 1 und Abs 7: `berechnung_blockzeit_ja` ist unter jeder Lesart der Spannung „Blockzeit und Anspruchsbeginn“ richtig, weil bei Laufzeit nach dem 31. 10. 2026 auch ein späterer Anspruchsbeginn danach liegt. Der offene Fall (Laufzeit davor, Anspruch ab 1. 11. 2026) wird nicht berührt.

## Klasse 4 (Kleinigkeiten)

1. **„gültiger Tag“:** Die Hypothesen (`1 ≤ monat ≤ 12`, `tag ≤ 31`) lassen den 31. Februar zu. Das macht die Sätze nur stärker, aber „kein Kalendertag außerhalb dieser Grenzen“ im Dateikopf suggeriert, innerhalb der Grenzen sei es einer. Besser: „Monat 1 bis 12, Tag höchstens 31“.
2. **Beispiele zu allgemeinen Sätzen:** `tage_covid_im_intervall` hat kein eigenes `example` (das Beispiel nennt nur `tage_covid_schranke` und `jahreszeitraum_schranken`). Das Beispiel zu `neues_recht_blockzeit_mono` („Beispiel zu den drei Sätzen“) zeigt keinen späteren Beginn `l'` nach einem Beginn `l`. `covid_schadet_nein_oder_wertung` hat ein passendes Beispiel (ja, offen, nein).
3. **`erfuellung_monoton_monate`:** Nach Annahme (3) des Moduls heißt „monoton“ nie fallend. Hier ist die Aussage (weniger Monate schaden auch nicht) nie steigend in den Monaten, also nach der eigenen Vereinbarung „antiton“. Die Namen der anderen Sätze (`hoechstdauer_antiton`, `aufwandsersatz_antiton`, `wochen_monoton`, `neues_recht_blockzeit_mono`) stimmen. Umbenennen in `erfuellung_antiton_monate` oder die Annahme anpassen.
4. **`wochen_schranken`, Rest 4 bei Division durch 8:** Das ist eine Zahleneigenschaft der Tabelle (Stufen zu 8 Wochen ab 788), keine Rechtsaussage. Sie schadet nicht, gehört aber nicht in den Befund als Aussage über den Text (`@key abs8/s1/satz1` deckt bereits `wochenTabelle_zeilenweise` im Ausgangsmodul).
5. **`covid_schadet_nein_oder_wertung`:** Der Satz „die Bedingungen des Satzes machen aus keiner Wertung ein `ja`“ ist missverständlich (bei Wertung `ja` kann das Ergebnis `ja` sein). Gemeint: Das Ergebnis ist nie `ja`, wenn die Wertung nicht `ja` ist.
6. **Abs 2 Befund:** „Voraussetzungen des Satzes 1“ umfasst auch die Frist vor dem 1. Jänner 2005. Für `nein` gemeint sind nur Übergangsrecht und fehlender Bezug (`nu`, `bez`).
7. **Frage Höchstdauer:** „Höchstdauer der Altersteilzeit“, der Text spricht von Altersteilzeitgeld „für längstens“ viereinhalb Jahre (Fachbegriff des Gesetzes, AGENTS 4.).
8. **`abs1_fenster_alle_tage`:** Die Hypothese `1 ≤ w.tag` und `1 ≤ w.monat` sind für den Beweis nicht nötig (der Satz gilt auch ohne sie). Harmlos.

## Geprüft und in Ordnung

* Richtung der Namen: `hoechstdauer_antiton` (spätere Laufzeit, nie länger), `aufwandsersatz_antiton` (späteres maßgebliches Jahr, nie mehr, bei gleichem Antragstag), `wochen_monoton`, `neues_recht_blockzeit_mono` stimmen mit dem Beweis überein.
* `_gdw` nur bei echten Äquivalenzen: `abs1_fenster_alle_tage`, `abs2_ja_gdw`, `abs2_nein_gdw`, `covid_zeitraum_alle_tage`, `abs6_satz1_gdw`, `abs6_satz2_gdw`, `neues_recht_blockzeit_gdw`, `wochen_aussage_gdw`. `covid_schadet_ja` und `erfuellung_schranken` sind Implikationen und so benannt und beschrieben.
* Wortlaut: Fenster 1. 4. bis 31. 12. 2003, 15. 3. 2020 bis 31. 3. 2022 (747 Tage einschließlich, nachgerechnet), Wochentabelle 788 bis 884, 54 Monate gleich 9 Halbjahre mal 6, Abs 7 Satz 4 und 5 sind mit dem Kopf von `Altersteilzeit82` und den Definitionen stimmig.
* Offen bleibt `abs2NichtEntgegen` mit Satz 2 und Bedingung fehlend (`nein`) beziehungsweise vorhanden (`offen`): das Modul folgt der Regel „nur dann, wenn“.
* `@key`-Zuordnungen plausibel. Allgemeine Sätze haben bis auf die in Klasse 4 genannten ein `example` mit konkreten Daten.
* Hilfssätze und `decide`-Sätze (`datum_*`, `last_filter_mono`, `wochen_tabelle_*`) sind als „ausgewiesen“ oder „Hilfssatz“ gekennzeichnet.
* Der Bau beider Module mit `--wfail` ist grün.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 Wochen, Richtung | Befund und Überschrift von `wochen_monoton` auf „sinken nie / fällt nie“ geändert. |
| K2-2 Höchstdauer „Nein“ | Frage `frage_hoechstdauer_nie_laenger` und Befund: „soweit das Modell eine Dauer bestimmt“; ab 2029 offen mit Hinweis auf Z 1 und Z 2; Docstring von `hoechstdauer_antiton` nennt die Hypothese. |
| K2-3 „nur“ unbewiesen | Neuer Satz `berechnung_blockzeit_offen_nur`, Beispiel und Frage angepasst („nicht offen: sie gilt“). |
| K2-4 Reichweite | Fragetext, Befund und Docstring nennen § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz und den fehlenden Blockzeit-Parameter. |
| K2-5 Erfüllung „nur“ | Befund und Docstring von `erfuellung_schranken` als Implikation formuliert, danach `none`. |
| K2-6 Abs 6 Satz 2 | Befund um weiblich und sechs Monate ergänzt. |
| K2-7 747 | Neuer Satz `covid_zeitraum_747`; „Höchstzahl“ in „Schranke des Modells“ geändert. |
| K2-8 Namensliste | `tage_covid_im_intervall` im Befund genannt, eigenes Beispiel ergänzt. |
| K3 Lesarten | Annahme (2) nennt die fortgeschriebenen Lesarten (spätere Ziffer, Zählung ab Laufzeitbeginn, Ende 2023, Stichtag 1. 1. 2023). |
| K4-1 | Kopf: Grenzen statt „gültiger Tag“; K4-2 Beispiele ergänzt; K4-3 Umbenennung in `erfuellung_antiton_monate`; K4-4 Rest 4 nicht mehr im Befund; K4-5 Satz umformuliert; K4-6 im Befund Abs 2 nicht geändert (Docstring der Sätze nennt die Frist); K4-7 „Altersteilzeitgeld … gebühren“ in der Frage; K4-8 harmlos, belassen. |
