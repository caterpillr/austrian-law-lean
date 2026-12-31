# Semantisches Review: Atomhaftungsgesetz 1999 und Heeresentschädigungsgesetz

Stand 29. Dezember 2026. Grundlage: die lokalen Gesamttexte beider Gesetze. Zuerst wurde blind (nur Gesetzestext und Signaturen) beantwortet, dann mit Modellen und Fragen verglichen. Keine RIS- oder Netzabfragen, keine Prüfung der Rechtsprechung. Die drei Gegenbeispiele K1.1 bis K1.3 sind mit `lake env lean --stdin` nachgerechnet. Der Gesamtbau, die Gates und `tools/zitate.py` wurden nicht ausgeführt.

## Klasse 1: falsches Ergebnis für einen Fall, den jemand fragen kann

### K1.1 Die 30-Jahres-Frist fehlt, das Modell sagt danach „nein“

* **Datei, Deklaration:** `AustrianLawLean/AtomHG/Haftung.lean`, `verjaehrungsWertung`; dazu Kopf, Abschnitt „Lesarten“, und `## Befunde`.
* **§ 20 Satz 1:** „Ersatzansprüche nach diesem Bundesgesetz verjähren in drei Jahren von dem Tag an, an dem der Ersatzberechtigte vom Schaden und vom Haftpflichtigen Kenntnis erlangt hat, ohne Rücksicht auf diese Kenntnis oder bei Herbeiführung des Schadens durch eine oder mehrere gerichtlich strafbare Handlungen, die nur vorsätzlich begangen werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind, aber in 30 Jahren seit dem Eintritt des Schadens.“
* **Modell:** Rechnet nur drei Jahre ab Kenntnis. Schaden 1. 6. 1999, Kenntnis 1. 1. 2028, Stichtag 7. 1. 2030 ergibt `.nein`, obwohl die 30 Jahre seit 1. 6. 2029 abgelaufen sind. Die Lesart „‚nein‘ bis zum Ende der drei Jahre … ist in jeder Lesart richtig“ ist falsch. Auch „Nicht modelliert“ nennt die 30 Jahre nicht.
* **Vorschlag:** Zweites Fristende `schaden + 30 Jahre` rechnen (bei Vorbeugekosten frühestens ab der Zahlung, § 20 Satz 2: „diese Fristen“). `.nein` nur, wenn beide Enden nicht überschritten sind, sonst `.offen`. Dazu Grenzsätze auf beiden Seiten. Weil Eintritt und Verursachung (§ 29 Abs 1) verschiedene Tage sein können, den Parameter `schaden` entsprechend benennen oder trennen. Den Straftatfall (30 statt 3 Jahre) als Eingabe führen oder unter „Nicht modelliert“ nennen.

### K1.2 Die COVID-19-Hemmung für Gerichtsfristen wird auf die Anzeige an die AUVA angewandt

* **Datei, Deklaration:** `AustrianLawLean/HEG/Entschaedigung.lean`, `anzeigeEnde`, `anzeigeRechtzeitig`.
* **§ 37 Satz 1:** „Die Bezieher von einkommensabhängigen Leistungen sind verpflichtet, jede ihnen bekannte Veränderung in den Einkommensverhältnissen binnen zwei Wochen der Allgemeinen Unfallversicherungsanstalt anzuzeigen.“
* **Modell:** Benutzt `HemmungFruehjahr2020.ende`. Dieser Baustein gilt nach seinem eigenen Kopf (§ 2 1. COVID-19-JuBG) nur für Fristen, „in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist“. Kenntnis 13. 3. 2020, Anzeige 30. 4. 2020 ergibt `.ja`; zwei Wochen enden am 27. 3. 2020.
* **Vorschlag:** `r.ende kal (kenntnis.toTag + 14)` ohne Hemmung. Wer eine andere COVID-Norm für anwendbar hält, braucht dafür einen Beleg, sonst `.offen` im Zeitraum. Im Prüfblatt, Tabelle 2, steht „dann `offen`“; auch das stimmt nicht.

### K1.3 Anzeigen vor dem Inkrafttreten werden nach HEG beurteilt

* **Datei, Deklaration:** `HEG/Entschaedigung.lean`, `anzeigeEnde` (nur `kenntnis.lt ⟨2000,1,1⟩`), Kopf „Geltungsbeginn“.
* **§ 46 Abs 1:** „Dieses Bundesgesetz tritt mit 1. Juli 2016 in Kraft.“
* **Modell:** Kenntnis 3. 3. 2010, Anzeige 17. 3. 2010 ergibt `.ja`. Der Kopf behauptet, für „Anzeigen davor“ liefere das Modell `none`, `nichtGeregelt` oder `offen`.
* **Vorschlag:** `if kenntnis.lt inkrafttreten then none`, mit Grenzsatz 30. 6. / 1. 7. 2016. Für eine vor dem 1. 7. 2016 bekannt gewordene Veränderung ist `offen` richtig. `erhoehungVerlangtEinstellung` hat gar keinen Stichtag; im Kopf sagen oder einen Parameter ergänzen.

### K1.4 Die Besitzstandsfrage nennt die Voraussetzung „übernommene Rente“ nicht

* **Datei, Deklaration:** `AustrianLawLean/Fragen/HaftungBesondereGesetzeRest.lean`, `frage_besitzstand`; ebenso der Doc-Kommentar von `neufeststellungRente`.
* **§ 18 Abs 1:** „Bei einer Neufeststellung einer von der Allgemeinen Unfallversicherungsanstalt übernommenen Beschädigtenrente (§ 15) …“
* **Modell/Frage:** „Meine Heeresentschädigung wird neu festgestellt … Ja, wenn …“. Wer seine Rente erst nach dem HEG selbst bekommen hat, erhält ein falsches „Ja“: § 18 gilt nur für aus dem HVG übernommene Renten.
* **Vorschlag:** Frage und Antwort auf „meine aus der Heeresversorgung übernommene Beschädigtenrente“ einschränken, die Voraussetzung im Doc-Kommentar nennen oder als Eingabe führen. In der Antwort auch sagen, dass „die alte Rente“ die zuletzt rechtskräftig zuerkannte Leistung ist.

## Klasse 2: falsche oder zu weite Aussage, unscharfe Grenze

### K2.1 Befunde im HEG-Modul sind falsch oder nennen Sätze, die es nicht gibt
* `HEG/Entschaedigung.lean`, `## Befunde`.
* „Eine Mindestbemessungsgrundlage gilt nur für den Rentenanfall im Jahr 2016“. § 3 Abs 2: „An die Stelle dieses Betrages treten ab 1. Jänner eines jeden Jahres die … vervielfachten Beträge.“ Es gibt sie jedes Jahr, nur gerechnet ist 2016. **Vorschlag:** „Das Modell rechnet die Mindestbemessungsgrundlage nur für 2016; spätere Jahresbeträge gibt es, sie stehen nicht im Gesetz.“
* „Die neu festgestellte Rente bleibt im Besitzstand … keine Besserung vorausgesetzt“. § 18 Abs 1: es besteht „der Anspruch jedenfalls in der Höhe der zuletzt bestehenden rechtskräftig zuerkannten Leistung weiter“. Es bleibt die **bisherige** Leistung. „Keine Besserung vorausgesetzt“ liest sich, als wäre Abs 2 gleichgültig. **Vorschlag:** „Ist die neue Rente niedriger als der übergeleitete Betrag, bleibt die bisherige Leistung, außer bei Besserung.“
* `erhoehung_grenze` und `anzeige_frist` existieren nicht (richtig: `erhoehung_grenze_heg`, `anzeige_frist_heg`).
* „nur einzustellen, wenn … unter 50 vH sinkt“: Daneben stehen § 25 Abs 2 und § 26 Abs 1. „nur“ streichen.

### K2.2 Befunde im AtomHG-Modul
* `AtomHG/Haftung.lean`, `## Befunde`.
* `radionuklid_befreit` existiert nicht (gemeint: `radionuklid_schwelle`).
* „genau dann ausreichend, wenn beide Teile erreicht sind (`betrieb_deckung_grenze`)“: Der Satz sind drei Beispiele, keine Äquivalenz. Kein Satz prüft zu niedrige Zinsen und Kosten bei ausreichendem Hauptbetrag; `decide (minZins ≤ zinsKosten)` könnte fehlen, und alle Sätze und Fragen blieben wahr. **Vorschlag:** Satz `deckungAusreichend h z mh mz = true ↔ mh ≤ h ∧ mz ≤ z`. Auch „Betriebsbewilligung“ ist falsch; gemeint ist die Haftpflichtversicherung des Betriebsunternehmers (§ 6 Abs 2).
* „gibt nie ‚verjährt‘ aus (`verjaehrung_grenze_atomhg`)“: Zwei Zahlenbeispiele beweisen das nicht. **Vorschlag:** Allsatz `verjaehrungsWertung … ≠ .ja`.
* `befoerdererHauptbetrag`, `befoerdererZinsKosten` (§ 7 Abs 2: „40 600 000 Euro … zuzüglich 4 060 000 Euro“, Ausgangsmaterial „4 060 000 Euro … zuzüglich 406 000 Euro“) und `radionuklidVersicherungssumme` stehen in keinem Satz. Die Zahlen stimmen, sind aber ungesichert. **Vorschlag:** je ein Grenzbeispiel.

### K2.3 Deckungsvorsorge bis 370 GBq ist nicht „offen“
* `AtomHG/Haftung.lean`, `radionuklidDeckung` („Deckungspflicht des Halters“).
* § 10 Abs 1: „Der Halter eines Radionuklides hat … durch Eingehen einer Versicherung oder in anderer geeigneter Weise dafür Vorsorge zu treffen …“
* Die Pflicht zur Vorsorge steht für jeden nicht befreiten Halter fest; offen sind Art, Ausmaß und damit, ob es eine Haftpflichtversicherung sein muss.
* **Vorschlag:** Funktion und Doc-Kommentar als „Pflicht zur Haftpflichtversicherung“ fassen (dann trägt `.offen`), und in Doc-Kommentar und `frage_radionuklid_privat` sagen, dass eine Vorsorge in jedem Fall nötig ist. „Ist die Quelle schwächer, ist das Ausmaß offen“ sagt das nicht deutlich.

### K2.4 Höchstbetrag zu weit benannt
* `AtomHG/Haftung.lean`, `ersatzBegrenzt`, `hoechstbetrag_stichtag`; Kopf von `Fragen/HaftungBesondereGesetzeRest.lean`.
* § 11 Abs 4: „… auch den Verdienstentgang von Personen, die durch vorbeugende Maßnahmen (Abs. 3) oder wegen der Gefahren ionisierender Strahlung in der Ausübung ihrer Erwerbstätigkeit gehindert sind, sowie eine angemessene Entschädigung der erlittenen Beeinträchtigungen. Diese Ansprüche sind der Höhe nach … begrenzt.“
* „Sonst wird der Anspruch auf den Höchstbetrag je Person gekürzt“ und „Ein Anspruch von 50 000 Euro wird auf 40 600 Euro gekürzt“ klingen, als wäre auch ein Körperschaden gedeckelt.
* **Vorschlag:** In beiden Doc-Kommentaren „Anspruch nach § 11 Abs 4“ sagen, besser auch im Namen. Der Fragen-Kopf kündigt eine Frage „zum Höchstbetrag“ an, die es nicht gibt: ergänzen oder streichen.

### K2.5 Nachhaftung als feststehend bewiesen
* `AtomHG/Haftung.lean`, `nachhaftung_ende`, „Lesarten“.
* § 6 Abs 1: „zumindest bis zum Ablauf von zehn Jahren nach Beendigung des Betriebs der Kernanlage aufrechtzuerhalten“.
* Das ist die Mindestdauer eines Zustands, keine Frist für eine Handlung. Ob sie vom Samstag auf den Montag rückt, ist offen (AGENTS.md, „Fristen: Rahmen, Beginn, Richtung“: weder still verschieben noch still unverschoben lassen). Der Satz behauptet „bis Montag aufrechtzuerhalten“ mit `Regel.zivilrecht`; „Lesarten“ nennt das nicht.
* **Vorschlag:** `Ende.offen` zwischen Samstag, 15. 3., und Montag, 17. 3. 2025, oder die Lesart mit Gegenlesart im Kopf nennen. `none` bei Betriebsende vor 2000 dokumentieren.

### K2.6 „Nicht modelliert“ ist lückenhaft oder falsch begründet
* **AtomHG:** Es fehlen §§ 1 bis 5 (die Haftung selbst, samt der rechenbaren Ausschlüsse des § 5 Abs 2 und des Entlastungsbeweises in § 4), § 9 Abs 1, § 14, § 26, § 27 und § 29 Abs 2. Die Sammelbegründung „keine Beträge und keine Fristen“ verschweigt § 13 Abs 5: „… ist die Fortsetzung der Verjährung eines Anspruchs nach diesem Bundesgesetz gehemmt.“ Das ist eine Verjährungsregel und gehört ausdrücklich genannt.
* **HEG, § 1 Abs 7:** „Ein Anspruch auf Versehrtenrente fällt abweichend von § 204 ASVG frühestens mit Beginn des Kalendermonats nach dem Eintritt der Schädigung an, sofern der Antrag innerhalb von zwei Jahren nach deren Eintritt gestellt wurde, sonst mit Beginn des Kalendermonats nach der Antragstellung.“ Das ist voll aus dem Text rechenbar; die Begründung „Verweise ins ASVG sind nicht gerechnet“ trifft nicht zu. **Vorschlag:** modellieren (für Betroffene wohl die wichtigste Rechenregel des Gesetzes) oder ehrlich als offen führen.
* **HEG, weitere:** § 26 Abs 1 („bei Wegfall der Grundrentenleistung einzustellen“), § 7 und § 37 Sätze 2 bis 4 fehlen ganz. § 9 ist eine klare Vorrangregel, nicht „ohne Rechenregel“. §§ 19 bis 22 stehen unter „Richtsätze … nicht im Gesetz“, obwohl 70 vH (§ 19) und 27 Jahre (§ 22) im Text stehen.

### K2.7 `frage_anzeige_heg` ohne Adressatenkreis und Ausnahme
* § 37 Satz 2: „Die Anzeigepflicht entfällt nach der ersten Meldung einer aus Altersgründen gewährten Pension.“
* Die Frage setzt nicht voraus, dass jemand eine einkommensabhängige Leistung bezieht, und kennt den Entfall nicht. **Vorschlag:** „Ich beziehe eine einkommensabhängige Leistung …“ und den Entfall in der Antwort nennen.

### K2.8 Rechtsprechungsabschnitte verweisen ins Leere
* Beide Modulköpfe, „Rechtsprechung“ bzw. „Spannungen“.
* „die Antworten stehen im Prüfblatt“ (AtomHG) ist falsch: Das Prüfblatt führt die Abfragen als offen. `RIS-WANT.md` und Prüfblatt liegen nicht im Repository. „Spannungen: Keine“ ist ohne Abfrage nicht belegt.
* **Vorschlag:** „Rechtsprechung nicht abgefragt“ bzw. „keine geprüft“; vor der Veröffentlichung die Abfragen nachholen (PAKET.md verlangt sie für die Kernbestimmungen und mindestens einen Rechtsprechungssatz oder den belegten Negativbefund).

### K2.9 Die Module sind nicht eingebunden
* `AustrianLawLean.lean`, `site/module.md` und `stand/` nennen weder `AtomHG` noch `HEG` noch die Fragen-Datei; der Diff enthält nur die drei `.lean`-Dateien. Ein Bau von `AustrianLawLean` prüft sie so nicht. **Vorschlag:** `tools/module_erzeugen.py`, Stand-Einträge (`tools/integrieren.py --eintraege`), dann das ganze Gate.

## Klasse 3: Wortlaut und Kleinigkeiten

* `AtomHG` Kopf, Zitat § 20 Satz 1: Die Auslassung „…“ entfernt gerade die Alternative, um die es in den Lesarten geht. Den Satz ganz zitieren.
* `stichtag2002`: Für §§ 6 und 7 folgt der Stichtag aus § 29 Abs 3, nicht aus Abs 4; Abs 4 betrifft nur §§ 11 und 25 (auch im Kopf, „Geltungsbeginn“).
* `stichtag1999`: Kopf „nach dem 1. Jänner 1999“, Code und Doc „ab dem“. § 29 Abs 1 sagt „nach diesem Zeitpunkt“, § 31 „vor diesem Zeitpunkt“; einheitlich schreiben.
* `frage_verjaehrung_atomhg`: „Nein … weil der 1. Juni 2024 ein Samstag ist“. Am 1. 6. 2024 wäre der Anspruch auch ohne Verschiebung nicht verjährt (letzter Tag). Das „weil“ streichen oder nach dem 3. 6. fragen.
* `hoechstbetrag_stichtag` prüft nebenbei auch `deckungAusreichendAm` und `radionuklidDeckungAm`; Name und Doc-Kommentar sagen das nicht.
* `AtomHG` „Nicht modelliert“, § 25: Der Halbsatz „sagt nichts über den Tatbestand des Halters oder Beförderers, der nicht Verwaltungsübertreter ist“ ist unverständlich.
* `HEG` „Nicht modelliert“: „§ 1 … Abs 3 bis 15“. § 1 hat neun Absätze.
* `HEG` „Lesarten“: „Die ‚der zuletzt bestehenden …‘ ist eine Eingabe“ ist grammatisch kaputt.
* `verjaehrungsWertung`: „Kenntnis vor dem Schaden … `offen`“ greift nicht, wenn eine spätere `zahlung` den Beginn hinter den Schaden schiebt.

## Prüfblatt: drei Abschnitte mit Kennzeichen 0

* **AtomHG § 5 („Schäden an der Anlage; keine Zahl“): nicht richtig.** § 5 Abs 2 schließt Ansprüche aus (Anlage, Sachen auf dem Gelände, Transportmittel), Abs 1 erweitert die Haftung. Das ändert ein Ergebnis, also **E**.
* **HEG § 15 („Verweis für § 18“): nicht richtig.** Abs 1 bestimmt, welche Renten überhaupt unter § 18 fallen, samt Ausnahme („Dies gilt nicht für die Fälle nach Art. II Abs. 4 …“). Diese Voraussetzung fehlt im Modell (K1.4), also **E**.
* **HEG § 16: richtig.** Er regelt, dass das Bundesamt über den ganzen Zeitraum und über Minderung oder Erhöhung entscheidet; in keine gerechnete Größe greift das ein.
* Nebenbei: HEG § 12 Abs 1 („zwei Sonderzahlungen“) ist mehr als Zuständigkeit und sollte **E** sein.

## Prüfung ohne Befund

* Beträge §§ 6 Abs 2 und 7 Abs 2 in Cent: alle acht Werte richtig; Grenze „mindestens“ als `≤`. Getrennte Prüfung von Hauptbetrag und Zinsen/Kosten ist als Lesart genannt.
* § 10 Abs 2 „mehr als 370 Gigabecquerel“ strikt (370 000 / 370 001 MBq); Abs 4 „mehr als 50 000 Einwohnern“ strikt; die Befreiung steht vor der Aktivitätsprüfung.
* § 11 Abs 4: 40 600 Euro richtig, `min`, Stichtag 31. 12. 2001 / 1. 1. 2002 richtig.
* § 25: 36 000 und 3 600 Euro richtig, Zuordnung der drei Verstöße, Schlussteil, Subsidiarität, Stichtag 2002.
* § 20: Beginn mit Kenntnis, bei Vorbeugekosten der spätere Tag; das Dreijahresende 1. 6. 2024 (Samstag) → 3. 6. 2024 passt zur im Kopf genannten Lesart. Das Fehlen von `.ja` ist vorsichtig (Fehler nur in der 30-Jahres-Richtung, K1.1).
* § 10 Stichtag 12. 6. 2003 stimmt mit dem lokalen Dokument `NOR40041918` überein.
* HEG § 3: 10 206,00 Euro, „unter“ als `max`, andere Jahre `none`, Anfälle vor dem 1. 7. 2016 `none`.
* HEG § 18 Abs 1 und 2: „geringer“ strikt, gleich hoch gilt die neue Rente, Besserung `nichtGeregelt`.
* HEG § 26 Abs 2: „unter 50 vH“ strikt; „sinkt“ als Lesart mit `.offen`; `frage_erhoehung` stimmt.
* HEG § 37: 14 Tage, Kenntnistag nicht mitgezählt, 17./18. März 2017 stimmen; die Verschiebungsregel ist Parameter.
* `frage_deckung_betrieb` und die Zahl in `frage_radionuklid_privat` stimmen mit dem Text.

## Erledigung

| Befund | Erledigung |
|---|---|
| K1.1 30-Jahres-Frist | Behoben: `verjaehrungsWertung` gibt „nein“ nur bis zum früheren Ende von drei Jahren ab Beginn und dreißig Jahren ab Schaden; Satz `verjaehrung_30_jahre`. |
| K1.2 COVID-Hemmung bei § 37 | Behoben: keine Hemmung-Rechnung; Frist im Zeitraum 22. 3. bis 30. 4. 2020 ist `offen` (Lesart); Satz `anzeige_frist_heg`. |
| K1.3 HEG vor 2016 | Behoben: `anzeigeEnde` ist vor dem Inkrafttreten `none`, `anzeigeRechtzeitig` dann `offen`; Satz mit Kenntnis 2010. |
| K1.4 Übergeleitete Rente (§ 15) | Behoben: Parameter `uebergeleitet`; `nichtGeregelt` ohne Übergabe; Frage angepasst. |
| K2.1 HEG-Befunde | Berichtigt; Namen der Sätze korrigiert. |
| K2.2 AtomHG-Befunde | Berichtigt; `radionuklid_befreit` entfernt; „genau dann“ und „nie verjährt“ nur als belegte Aussagen. |
| K2.3 Vorsorge unter 370 GBq | Docstring und Lesart: Pflicht steht fest, Art offen. |
| K2.4 Höchstbetrag | Docstring: nur § 11 Abs 4; neue Frage zum Höchstbetrag. |
| K2.5 Nachhaftung | Als Lesart der Verschiebungsregel gekennzeichnet. |
| K2.6 Nicht modelliert | Lücken ergänzt (§§ 1–5, § 13 Abs 5, § 26 Abs 1, § 37 Sätze 2–4); § 1 Abs 7 Satz 4 HEG gerechnet (`rentenbeginn_monat`). |
| K2.7 Anzeige, Adressat | Frage um Adressatenkreis und Entfall nach Altersrente ergänzt. |
| K2.8 Köpfe | Verweise auf RIS-WANT und Prüfblatt entfernt; Spannungen als nicht geprüft; Rechtsprechung mit Fundstellen. |
| K2.9 Einbindung | Erledigt durch die Integration (AustrianLawLean.lean, site/module.md, stand/, Fragen-Gruppe). |
| K3 (Zitat § 20, Stichtag § 29 Abs 3, „nach“/„ab“, Samstag-Begründung, Wortlaut) | Behoben. |
| Prüfblatt (§ 5 AtomHG, § 15 HEG, Tabelle 2 COVID) | Berichtigt. |
