# Review vor dem PR: Veranstalterpflichten in Tirol und Vorarlberg

Gegenstand: `AustrianLawLean/TirVAG/{Veranstalter,Untersagung,Betriebsanlage,Filmalter}.lean`,
`AustrianLawLean/VbgVAG/Pflichten.lean`, die Änderungen an `TirVAG/Anmeldung.lean` und `VbgVAG/Bewilligung.lean` sowie
`AustrianLawLean/Fragen/VeranstaltungenTirolVorarlberg.lean`. Stand 25. 12. 2026. Quellen: die gespeicherten RIS-Texte beider
Gesetze (auch die nicht modellierten Paragraphen) und § 5 TVG in der Fassung bis 23. 5. 2025 (LTI40049901). Zuerst wurden
Fragen und Grenztage nur nach dem Text beantwortet, dann mit dem Modell verglichen; das frühere Review wurde erst danach
gelesen. Ohne `lake build` und ohne RIS-Abfragen; Ergebnisse sind aus Code und vorhandenen Beispielen gelesen.
Keine Rechtsauskunft.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund.

## Klasse 2: Widerspruch zum Text

### 1. § 18 TVG gilt in der gelesenen Fassung erst ab 21. November 2012, nicht ab 1. September 2012

`TirVAG/Veranstalter.lean`, Zeile 10 (Kopf), `fassung18` (Zeile 92), `ordnerdienst_grenze`. Das RIS-Dokument LTI40034344
(zuletzt geändert durch LGBl. Nr. 129/2012) nennt als Inkrafttretensdatum 21.11.2012. Das Modell antwortet daher für die
Tage vom 1. 9. bis 20. 11. 2012 mit einer Fassung, die noch nicht galt, statt mit `none`
(`ordnerdienstVorzuschreiben ⟨2012, 10, 1⟩ 3001 .nein .nein = some .ja`).

Vorschlag: `fassung18 := 21. 11. 2012`, Kopf ändern, im Beispiel den 20. 11. 2012 (`none`) und den 21. 11. 2012 prüfen.

## Klasse 3: Überzogen oder Fall fehlt

### 2. § 26a: Kundmachung am 21. Februar 2020 gibt ein festes „nein“, obwohl die Unterbrechung greifen kann

`TirVAG.Filmalter.meldungRechtzeitig` (Zeile 110 ff.), Annahme 5. Der Monat ab 21. 2. 2020 endet rechnerisch am Samstag,
21. 3. 2020. Ist die Frist verfahrensrechtlich (nach Annahme 4 offen), rückt das Ende nach § 33 Abs 2 AVG auf Montag,
23. 3.; am 22. 3. war die Frist dann noch nicht abgelaufen und wäre unterbrochen worden. Das Modell lässt `offen` erst bei
Kundmachung ab 22. 2. zu; `meldungRechtzeitig ⟨2020, 2, 21⟩ ⟨2020, 4, 15⟩` ist `some .nein`.

Vorschlag: untere Grenze 21. 2. 2020 (Beispiele am 20. und 21. 2. mit einer Meldung im April).

### 3. § 3 VbgVAG: `mussAnordnen` verschluckt die Befugnis zur Untersagung

`VbgVAG.Pflichten.massnahme` (Zeile 148 ff.). § 3 Abs 2 Satz 2: „Eine Veranstaltung kann auch untersagt werden, wenn“ der
Veranstalter die Auskunftspflicht verletzt oder die Voraussetzungen nach § 2 Abs 2 oder 4 nicht erfüllt. Ist zugleich eine
behebbare Gefahr zu befürchten (etwa minderjähriger Veranstalter, `befuerchtet := .ja`, `anordnungenGenuegen := .ja`), ist
das Ergebnis nur `mussAnordnen`; die Befugnis ist nicht mehr zu sehen. Ebenso bei `offen`.

Vorschlag: die Befugnis als eigene Funktion (oder als zweite Komponente) ausgeben und an diesem Fall ein Beispiel; mindestens
im Docstring von `mussAnordnen` sagen, dass die Untersagung nach Satz 2 daneben möglich bleibt.

## Klasse 4: Kleinere Unschärfen

4. `TirVAG.Betriebsanlage.naechsteRechtzeitig` (Zeile 85): § 12 Abs 1 verpflichtet nur bei einer Betriebsanlage, „die die
   Interessen nach § 3 lit. b oder c beeinträchtigen kann“. Die Funktion liest das nicht und antwortet auch für andere
   Anlagen `nein`. Die Voraussetzung im Docstring als Annahme nennen oder als Eingabe führen.
5. `VbgVAG.Pflichten.abbruchZulaessig` (Zeile 167): § 10 Abs 4 Satz 2 („bis dahin“) setzt einen Auftrag nach Satz 1
   voraus, Mängel binnen angemessener Frist zu beheben. `maengelErfordern := .ja` allein ergibt „zulässig“. Im Docstring die
   Voraussetzung nennen oder als Eingabe führen.
6. „Nicht modelliert“ ist unvollständig: In `TirVAG/Veranstalter.lean` und `TirVAG/Anmeldung.lean` fehlen § 16 Abs 2 bis 8
   (darunter Abbruchpflicht Abs 3, Fiaker Abs 6 mit der Übergangsregel § 33 Abs 8, Rauchverbot Abs 8). In
   `VbgVAG/Pflichten.lean` fehlen § 2 Abs 1, § 2 Abs 4 Satz 2 (Ordnerdienste) und § 3 Abs 3.
7. `TirVAG.Filmalter`, Annahme 2: Die Gegenlesart zu „um höchstens drei Jahre höhere Altersstufe“ (höher als die
   Freigabestufe, in die das Kind nach seinem Alter fällt, statt als das Alter) ist nicht genannt, und kein Beispiel zeigt den
   Unterschied (9 Jahre, Film ab 12: nach dem Modell ja, nach der Gegenlesart nein).
8. Die Modultabellen nennen als Schlüsselsätze Sätze, die nur eine Definition entfalten (`nie_nach_beginn`,
   `gleichartiger_austausch_nie_wesentlich`, `ohne_nachpruefung_nie_wieder`, `ordnerdienst_ueber_3000`, `alt_genug_immer`,
   `ohne_gefahr_und_mangel_keine_massnahme`), ohne sie als ausgewiesen zu kennzeichnen (AGENTS.md, „Namen, Überschriften und
   Befunde“).
9. Der Befund zu § 7 Abs 2 lit b und § 5 Abs 5 steht im Modulkopf und in `site/befunde.md`, aber nicht unter `site/fehler/`
   (AGENTS.md 8a). Die Seite braucht eine Issue-Nummer; das bleibt dem Autor des Beitrags.

## Übergangs- und Inkrafttretensregeln, Fristen, Reichweite

* **Tirol:** § 33 Abs 2, 5 und 6 (alte Berechtigungen, alte Betriebsanlagen) sind als nicht modelliert genannt; Abs 8 fehlt
  mit § 16 Abs 6 (Fund 6). § 34 betrifft nur 2003. Die Umnummerierung des § 5 zum 24. 5. 2025 ist berücksichtigt. Die
  Geltungstage stimmen mit den RIS-Dokumenten überein außer bei § 18 (Fund 1).
* **Vorarlberg:** § 15 Abs 1 und 5 sind genannt; § 16 betrifft nur § 9. Die Geltungstage stimmen.
* **Fristenden:** vier Tage (§ 7), mehr als zwei Jahre (§ 9), zwei Jahre (§ 12), vier Wochen (§ 13) und ein Monat (§ 26a)
  stimmen mit den eigenen Antworten, abgesehen von Fund 2.
* **Reichweite der Erlaubnisse:** Die Straßenmusik-Ausnahme ist auf Volljährigkeit und Verlässlichkeit beschränkt, die
  Begleitung auf Kinder, Erziehungsberechtigte und Stufen bis 14.

## Befund zu § 7 Abs 2 lit b TVG

Bestätigt. § 7 (Stand LGBl. Nr. 85/2023) nennt „§ 5 Abs. 1 bis 3“; bis 23. 5. 2025 war Abs 3 die Regel für juristische
Personen, seit LGBl. Nr. 39/2025 ist es Abs 4, und Abs 3 betrifft die Straßenmusik. Auch § 5 Abs 5 verweist noch auf
„Abs. 3 lit. a“. Weder § 33 noch § 34 erklärt das. `offen` statt `nein` ist vertretbar.

## Geprüft ohne Fund

* Eigene Antworten auf alle Fragen stimmen mit den Sätzen überein.
* Die Zitate in „…“ aus Gesetzestexten in den neuen Modulen stehen wörtlich in den gespeicherten Texten.
* § 10, § 17, § 20, § 22 und § 26 TVG sowie §§ 4, 12 und 13 VbgVAG: keine Wirkung auf die gelieferten Ergebnisse.
* Nicht nachprüfbar: die Zitate in »…« aus den beiden LVwG-Entscheidungen; die Entscheidungstexte liegen nicht im
  Zwischenspeicher (`tools/hinweise.py`: 2 nicht prüfbar).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `fassung18` ist der 21. November 2012, Kopf und Beispiele angepasst. |
| 2 | COVID-Spanne ab 21. Februar 2020, Beispiele zu 20. und 21. Februar. |
| 3 | `untersagungsBefugnis` neu (Befugnis neben der Pflichtmaßnahme), Doc-Kommentar und Beispiel. |
| 4, 5 | Voraussetzungen im Doc-Kommentar als Annahme genannt. |
| 6 | ‚Nicht modelliert‘ ergänzt. |
| 7 | Gegenlesart genannt (ohne eigenes Unterschiedsbeispiel: die Zuordnung eines Alters zu einer Stufe steht nicht im Modell). |
| 8 | Modultabellen auf Sätze bzw. Beispielsätze umgestellt, die keine bloße Entfaltung sind. |
| 9 | Kein Issue angelegt; der Befund steht im Modulkopf und in den Befunden. |

## Nachtrag: Endkontrolle

* Neun Satznamen, die es im Projekt schon gab, umbenannt (`tirol_…`, `vbg_…`, `frage_vorarlberg_veranstaltung_widerruf`).
* Zwei Antworten in Alltagssprache und Sie-Form gefasst; bei den drei Bestrafungen ist die Annahme genannt, dass alle noch zählen.
