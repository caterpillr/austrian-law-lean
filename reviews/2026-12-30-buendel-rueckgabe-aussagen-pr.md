# Review Aussagen und Prosa: Kunstrückgabe, Musiktherapie, Gemeindeverbände, Salzburger UUIG

Stand 30. Dezember 2026. Geprüft wurden Satzaussagen, Docstrings, Modulköpfe, Fragen und die Befundzeilen unter
`site/beitraege/befunde/` gegen `upstream/main`. Beweise wurden nicht gelesen. Das RIS wurde nicht abgefragt; für §§ 9, 10, 30
und 31 MusThG diente der Zwischenspeicher. Das Gate lief nicht. Ein einzelnes `#eval` hat Fund U1 bestätigt.

Klassen: 1 = falsches Ergebnis in einer Kernfrage, 2 = Text oder Ergebnis sagt mehr als oder anderes als belegt, 3 = Form.
Kein Fund der Klasse 1. Keine unerfüllbaren Hypothesen gefunden. Keine stillen Bool-Voreinstellungen.

## Salzburger UUIG (`SbgUIG/Umweltinformation.lean`, `Fragen/StatistikGeodaten1.lean`)

* **U1 (Klasse 2), `rechtzeitigErledigung`, `covidOffen`:** Die COVID-Prüfung läuft immer mit `verlaengerteFrist`, auch bei
  `verlaengert = .nein`. `rechtzeitigErledigung ⟨2020,2,1⟩ ⟨2020,3,10⟩ .nein` ergibt `offen`. Die Grundfrist endete aber vor
  dem 22. 3. 2020 (29. 2., Samstag, spätestens 2. 3.), also stünde `nein` fest. Der Kopf sagt „vom Ereignis bis zu ihrem eigenen
  Ende“. Vorschlag: die Grundfrist und die verlängerte Frist je für sich mit `covidOffen` prüfen.
* **U2 (Klasse 2), `frage_frist_eine_monat`, `frage_bescheid_zwei_monate`:** Die Fragen beginnen mit „Bis wann“, die Antworten mit
  „Ja, bis zum …“. Vorschlag: als Ja/Nein-Frage stellen („Muss die Antwort bis 11. Februar da sein?“). Die erste Antwort nennt
  dabei „spätestens“, obwohl sie danach Verlängerung und (anderswo) offenes Wochenende kennt.
* **U3 (Klasse 2), `frage_bescheid_zwei_monate`:** Der Satz zeigt nur, dass der 15. 3. 2027 rechtzeitig ist, nicht, dass er der
  letzte Tag ist. Es fehlt die Aussage für den 16. 3. Die Ausnahme des § 31 Abs 4 (Datenschutz) nennt die Antwort nicht.
* **U4 (Klasse 2), `site/beitraege/befunde/APneu.md`:** „Schnellere Antwort, längere Frist“. Für „schnellere Antwort“ gibt es
  keinen Beleg; die Höchstfrist wurde nur länger (ein Monat statt vier Wochen). Auch „ehrlich“ streichen.
* **U5 (Klasse 2), Modultabelle:** Als Schlüsselsätze stehen nur ausgerechnete Beispiele (`beispiel_fassungsgrenze`,
  `beispiel_samstag_frist`, `uuig_ueberschreitung_beispiel`). Der einzige allgemeine Satz, `verlaengerung_kuerzt_nie`, fehlt dort.
  Er hat auch keinen Docstring (der steht bei `…_wertung`).
* **U6 (Klasse 3):** Titel, Modultabelle und Fragenkopf nennen § 26, der nach „Nicht modelliert“ nicht gerechnet wird.
* **U7 (Klasse 3):** `uuig_ueberschreitung_beispiel`: Der Docstring spricht von „den vier Fällen“ des Z 4; der vierte Fall im Satz
  betrifft `.zustand`, und `.nein .ja` fehlt.
* **U8 (Klasse 3):** Kopf zu `rechtzeitigGeheimhaltung`: „ab dem Zugang der Verständigung“ und „das Modell nimmt den Tag der
  Verständigung“ widersprechen sich im Wortlaut. Gemeint ist der Tag des Zugangs.
* **U9 (Klasse 3):** `frage_samstag_offen` beginnt mit „Das ist offen.“ statt „Offen.“. Die Datei heißt `StatistikGeodaten1`,
  enthält aber nur das UUIG.

## Musiktherapie (`MusThG/*`, `Fragen/MusiktherapiePflichten.lean`)

* **M1 (Klasse 2), `frage_musiktherapie_auskunft_vertretung`:** „Einsicht … ohne diese Einschränkung zu“ macht aus dem Schweigen
  des § 30 Abs 2 eine Erlaubnis. Vorschlag: „§ 30 Abs 2 nennt diese Einschränkung nicht; ob sie dort trotzdem gilt, lässt das
  Modell offen“, oder die Lesart im Kopf benennen. Die Befundzeile in `befunde/MusThG.md` ist vorsichtiger formuliert. Der Satz
  zeigt außerdem nur den Fall `gefaehrdet = ja`, nicht das „kommt darauf an“.
* **M2 (Klasse 3), Fragen:** `frage_musiktherapie_telefon` und `…_auskunft_vertretung` beginnen mit „Das ist offen“,
  `frage_musiktherapie_strafe` mit „Bis zu 4 000 Euro“ (weder Ja, Nein noch Offen).
* **M3 (Klasse 3), `massnahmen_vor_entziehung`:** Der Satz gilt für jeden Tag, vor 2025 ist das Ergebnis aber `offen`. Der
  Docstring „wird nicht entzogen“ liest das wie ein Nein. Vorschlag: „seit 1. 1. 2025“. Der Satz folgt aus der Definition und
  steht trotzdem als Schlüsselsatz und Befund.
* **M4 (Klasse 3), `wiedereintragung_fruehestens_nach_fuenf_jahren`:** Der Docstring nennt die Voraussetzung „Rechtskraft seit
  1. 1. 2025“ nicht. Der Satz folgt fast aus der Definition.
* **M5 (Klasse 3):** `versicherung_zu_klein` und `bachelor_nie_eigenverantwortlich` folgen aus der Definition und sind nicht als
  ausgewiesen gekennzeichnet. `versicherung_zu_klein` ist der einzige Schlüsselsatz der Pflichten.
* **M6 (Klasse 3), Befunde `Ausbildung`:** „mindestens den Umfang des Diplomwegs“ meint nur die drei bezifferten Posten.
  Vorschlag: „bei den drei bezifferten Mindestzahlen“.
* **M7 (Klasse 3), Kopf `Strafen`:** „Seit 2013 beträgt auch die allgemeine Verfolgungsverjährung ein Jahr“ steht ohne
  Fundstelle. Belegen oder streichen.

## Gemeindeverbände (`OoeGemVerbG`, `BgldGemVerbG`, `Fragen/Gemeindeverbaende.lean`)

* **G1 (Klasse 2), Titel `BgldGemVerbG/Organe.lean`:** Er nennt „Kostenaufteilung“; „Nicht modelliert“ sagt, sie sei nicht
  modelliert. Aus dem Titel streichen.
* **G2 (Klasse 2), `bgld_/ooe_fruehestes_ende_rechnerisch`:** Die Sätze entfalten im Wesentlichen `Fristende.Ende.aus` und stehen
  als Befund. „Eine Verschiebung verlängert eine Frist nur“ sagt über das späte Ende nichts aus, was der Satz beweist. Oö.:
  „Gilt für alle Fristen …, sofern der Stichtag in der Fassung liegt“ verschweigt die zweite Hypothese (kein COVID-Zeitraum).
  Befund streichen oder als ausgewiesen kennzeichnen.
* **G3 (Klasse 2), `BgldGemVerbG.versammlungZulaessig`:** `true` heißt „zulässig“, geprüft sind nur Mindestvertretung und neun
  Vertreter. Docstring und Beispiele sollten „genügt § 8 Abs 1 Satz 1 und 3“ sagen. Anders als die übrigen Funktionen hat sie
  auch keine Datumsschranke (laut Kopf seit 1986 unverändert, für Tage davor antwortet sie trotzdem).
* **G4 (Klasse 3), `OoeGemVerbG/Organe.lean`:** Das Beispiel zu `vertreterNeuwahlFrist` sagt „Montag, 28. 3. 2027“; es ist ein
  Sonntag.
* **G5 (Klasse 3), beide Module:** Der Docstring von `ende` steht vor `covidBeruehrt`; `ende` hat keinen.
* **G6 (Klasse 3):** Docstring `nachwahlFrist`: „Lesart nur für den Wahltag, den die Gemeinde meldet“ ist unverständlich.
  Oö.-Kopf: „Die Regeln oben“, obwohl oben keine stehen.
* **G7 (Klasse 3):** „Lücke COVID-19 2020“ steht unter „Befunde“, ist aber eine Grenze des Modells und gehört zu „Nicht
  modelliert“.
* **G8 (Klasse 3), `befunde/APneu.md`:** „Das Oö. und das Bgld. Gemeindeverbandsgesetz“; das oberösterreichische heißt
  Gemeindeverbändegesetz.

## Kunstrückgabe (`KunstRG/Rueckgabe.lean`, `Fragen/KunstRG.lean`)

* **K1 (Klasse 2), Befunde im Kopf:** „Fehlt die Hälfte der Mitglieder, kommt kein Beschluss zustande“ ist falsch gesagt: Bei
  vier von acht fehlt die Hälfte, und der Beirat ist beschlussfähig. Richtig: „Ist weniger als die Hälfte anwesend“.
* **K2 (Klasse 3):** `befreiung_nach_jahrestag`, `beispiel_befreiung_jahrestag` (ausgerechnet) und
  `rueckgabefaehig_nein_ohne_bundeseigentum` folgen aus der Definition; die ersten beiden sind Schlüsselsätze der Modultabelle.
  Der Docstring „Ohne ihn lieferte die Funktion nie `nein`“ ist unverständlich.
* **K3 (Klasse 3), Kopf:** „Darum antworten die Funktionen mit dem Stichtag …“: `ziffer1` bis `ziffer3` und `beschlussfaehig`
  haben keine Datumsschranke.
* **K4 (Klasse 3), `befunde/APneu.md`:** „an die Ursprungseigentümer“ lässt den Nationalfonds (§ 2 Abs 1 Z 2) weg. „Befugnisse,
  keinen Anspruch“ ist Gesetzestext (§ 2 Abs 2), den kein Satz des Modells trägt.


## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| U1 | Behoben (siehe Umweltinformation, Fund 1). |
| U2, U3 | Behoben: Fragen umgestellt, erster verspäteter Tag im Satz. |
| U4, U5 | Behoben. |
| M1 | Behoben: Die Antwort sagt nur, was § 30 Abs 2 nicht nennt. |
| G1, G2, G3 | Behoben: Titel, Befunde und Funktionsname geändert. |
| K1 | Behoben: „weniger als die Hälfte anwesend“. |
| Klasse 3 | Antwortanfänge, Wochentag, Docstrings und Gesetzesname berichtigt. |
