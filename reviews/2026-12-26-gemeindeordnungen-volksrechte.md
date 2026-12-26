# Review: Mitbestimmen in der Gemeinde (Oö. GemO, NÖ GemO, K-AGO)

Gegenstand: `OoeGO/Volksrechte.lean`, `NOeGO/Volksrechte.lean`, `KtnAGO/Volksrechte.lean` und die Abschnitte Oberösterreich,
Niederösterreich und Kärnten in `Fragen/GemeindeVolksrechte.lean`. Zuerst Normtexte und eigene Antworten, dann Modell. Die
sieben Antworten der Fragen stimmen im Ergebnis mit dem Wortlaut überein.

## Funde
### 1. Klasse 1: `initiativeZulaessig` wendet den neuen Ausschluss auf die alte Fassung an
Die Funktion gilt ab 1. 1. 2019 und verneint immer bei `befragungPerBeschluss`. § 38b Abs 2 Oö. GemO in der Fassung bis
30. 7. 2026 nennt aber nur „Die Bestellung und die Wahl von Organen der Gemeinde, Angelegenheiten der Bediensteten der Gemeinde
sowie Angelegenheiten, die ausschließlich den Inhalt einer konkreten individuellen behördlichen Entscheidung betreffen“. „die
Herbeiführung einer Volksbefragung mittels eines Gemeinderatsbeschlusses“ kam erst mit LGBl. Nr. 55/2026 dazu. Der Kopf
(‚dieselben Schwellen, aber …‘) erwähnt den Unterschied nicht.

### 2. Klasse 2: Beispiele zu den dienstfreien Tagen (Oö. GemO)
§ 38 Abs 5: „In diese Frist sind Tage nicht einzurechnen, an denen das Gemeindeamt keinen Dienstbetrieb hat.“ Dazu zählen auch
Samstage, Sonntage und Feiertage. Bei Amtstagen Montag bis Freitag und Kundmachung am 1. 9. 2026 endet die Frist am 9. 10., mit
zwei zusätzlichen Schließtagen am 13. 10.; die achtwöchige Frist der Initiative (§ 38b Abs 3) endet erst am 19. 11.
* `initiativeUnterstuetzungRechtzeitig ⟨2026,9,1⟩ ⟨2026,10,29⟩ 0 = some .nein` und die Beispiele mit `ohneDienst` = 0 oder 2
  setzen ein Amt voraus, das am Wochenende arbeitet.
* `frage_ooe_amt_geschlossen` fragt nach „zwei Tagen geschlossen“ und gibt 2 ein. Das Ja stimmt (es gälte auch ohne die zwei
  Tage), aber wer so rechnet, bekommt ab dem 2. 10. ein falsches Nein. Frage, Docstring von `unterstuetzungRechtzeitig` und
  Beispiele sollten sagen, dass die Wochenenden mitzuzählen sind.

### 3. Klasse 2: Die Übergangsfrage wird doch entschieden (Oö. GemO)
Der Kopf sagt, ob für Anträge vor dem 31. 7. 2026 die alte Fassung gilt, entscheide das Modell nicht. Tatsächlich wählt
`kundmachungRechtzeitig` die Fassung nach der Einbringung, `unterstuetzungRechtzeitig` nach der Kundmachung,
`beschlussRechtzeitig` nach dem Erreichen der Mindestzahl. Ein Antrag vom 30. 7. hat so die alte Kundmachungsregel und die
neue Sammelfrist. Entweder ein Anknüpfungstag oder `offen` für Verfahren über den 31. 7. hinweg.

### 4. Klasse 2: K-AGO Volksentscheid (§§ 51 bis 54) fehlt ganz
„Der Gemeinderat kann durch Verordnung bestimmen, dass ein vom Gemeinderat gefasster Beschluss in Angelegenheiten des eigenen
Wirkungsbereiches der Gemeinde einem Volksentscheid unterzogen wird.“ Das ist die Kärntner Abstimmung der Gemeindebürger (Tag
ein Sonntag, Stichtag ein Monatserster, keine Abgaben und Tarife, § 54 Mehrheiten). Er ist weder modelliert noch unter
‚Nicht modelliert‘ genannt. Achtung: § 54 Abs 1 zählt die gültigen, Abs 4 die abgegebenen Stimmen.

### 5. Klasse 2: fehlende Voraussetzungen
* `initiativeGegenstandZulaessig` (NÖ, `@key p16/abs2`): § 16 Abs 2 verlangt Aufgaben oder Maßnahmen, „soweit sie im Interesse
  der Gemeinde oder einzelner Ortsteile liegen“. Ohne diese Eingabe kommt ein sicheres Ja.
* `petitionZuBehandeln`, `qualifiziertePetition` und damit `frage_ktn_petition` (K): § 61a Abs 1 und 3 erfassen nur Eingaben „in
  den Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde“. Weder Eingabe noch genannte Annahme.
* `befragungstagZulaessig` (NÖ): verneint jeden Nicht-Sonntag. § 64 Abs 2 sagt nur „spätestens am siebenten dem Tage der
  Ausschreibung nachfolgenden Sonntag“. Ob die sinngemäß anzuwendende Gemeinderatswahlordnung (§ 65 Abs 1) einen Sonn- oder
  Feiertag verlangt, ist nicht belegt (hier nicht gelesen); für Werktage bis zum Beleg `offen`, ein Feiertag nicht `nein`.
* `berichtRechtzeitig` (K): verneint den 2. 7. 2029, obwohl der 30. 6. 2029 ein Samstag ist (sonst im Modell `offen`), bejaht
  einen Bericht vor Ablauf des Berichtsjahres und antwortet ohne Stichtag auch für Jahre vor 2023 (Kopf: „`none`“).

### 6. Klasse 3
* `fuenf_prozent_fristen` beweist nur drei Daten, nichts über die gemeinsame Schwelle; Befund und Docstring sagen mehr.
* Oö: Rücknahme der Initiative „bis zur Beratung im Gemeinderat“ (§ 38b Abs 3) sowie Bezeichnung und Begründung sind weder
  modelliert noch als nicht modelliert genannt.
* K: § 55 Abs 3 „beim Bürgermeister“ steht im Docstring von `begehrenFormgerecht`, ist aber keine Eingabe. Kundmachung und
  Zustellung nach § 56 und die eigenhändigen Unterschriften samt Angaben nach § 60 Abs 2 fehlen ohne Hinweis.
* `kundmachungRechtzeitig` (alte Fassung) bejaht auch den Tag der Einbringung, verlangt war „Am Tag nach der Einbringung“.
* NÖ § 16b Abs 1: `offen` ist vertretbar; der Befund könnte die zweite Lesart nennen (keine Pflicht nur, wenn erledigt und kein Beharren).

## Gegenprobe der Vorarbeit
Nachgelesen: NÖ § 120 (nur Fristen des V. Hauptstücks, trifft zu), K §§ 46 und 49 (Fragestunde der Gemeinderatsmitglieder,
trifft zu), K § 61 (Kundmachung und Vorsitz, trifft zu). Die Liste der Paragraphen übergeht K §§ 51 bis 54 (Fund 4).
Rechtsprechungsabfrage wiederholt (‚GdO OÖ 1990‘ § 38, VwGH): 0 Treffer; zusätzlich K § 61a, VwGH: 0 Treffer (nur Rechtssätze). Übergangsrecht zu LGBl. Nr. 55/2026 nicht gelesen.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | Behoben: Ausschluss der Befragung durch Gemeinderatsbeschluss erst ab 31. 7. 2026; Kopf ergänzt, Beispiel zur alten Fassung. |
| 2 | Behoben: Docstring, Lesart, Frage und Beispiele zählen Wochenenden und Feiertage als Tage ohne Dienstbetrieb. |
| 3 | Behoben: Fristfunktionen knüpfen an den Tag der Einbringung an; reicht ein alter Antrag über den 31. 7. 2026, ist das Ergebnis `offen`. |
| 4 | Behoben: §§ 51 bis 54 K-AGO modelliert (`volksentscheidZulaessig`, `volksentscheidTerminZulaessig`, `beschlussGilt`, `volksentscheid_nie_beides`). |
| 5, § 16 Abs 2 NÖ | Behoben: Wertung `imGemeindeinteresse`. |
| 5, § 61a K | Behoben: Eingabe `eigenerBereich`. |
| 5, Befragungstag NÖ | Behoben: ein anderer Tag als ein Sonntag im Zeitraum ist `offen`. |
| 5, Bericht K | Behoben: `berichtRechtzeitig` ist `Option Wertung` mit Verschiebung `offen`, Bericht vor Jahresende `offen`, vor 2023 `none`. |
| 6, `fuenf_prozent_fristen` | Behoben: neuer Satz `fuenf_prozent_gemeinsam` für alle Zahlen. |
| 6, Lücken | Unter ‚Nicht modelliert‘ bzw. als Annahme im Docstring genannt. |
| 6, alte Kundmachung | Behoben: der Tag der Einbringung ist `nein`. |
| 6, NÖ § 16b | Zweite Lesart im Befund genannt. |
