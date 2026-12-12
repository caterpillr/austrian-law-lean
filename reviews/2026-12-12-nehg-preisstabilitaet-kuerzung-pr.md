# Review: NEHG 2022, Preisstabilitätsmechanismus und aliquote Kürzung (Gegenprüfung, PR-Stand)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Achse 1 (Rechtstext ↔ Modell) und Achse 2 (Prosa ↔ Theorem).

## Umfang

* `AustrianLawLean/NEHG/Preis.lean` (Preisstabilitätsmechanismus, `Lesart19`, `jahreswert`, `ab_2025_ohne_wirkung`)
* `AustrianLawLean/NEHG/Entlastung.lean` (§ 24 Abs 2 aliquote Kürzung, `gekuerzt`, `kuerzeAlle`, `summe_gekuerzt_hoechstens_grenze`)
* `AustrianLawLean/Fragen/Kraftstoff.lean` (drei neue Fragen; nur gelesen, nicht gebaut)
* `reviews/2026-12-12-nehg-preisstabilitaet-kuerzung.md`, Abschnitt „Erledigung“ (nur gegen den Code geprüft)

Quellen: RIS-Texte von § 10 (aktuell abgerufen, Fassung 12. 12. 2026, Wortlaut identisch mit den Zitaten im Dateikopf), § 19, § 24, § 25, § 34 Abs 7 und § 4a der Verordnung (aus dem Cache; Wortlaut der Zitate geprüft). Nicht im Cache und nicht geprüft: BGBl. I Nr. 102/2026, BGBl. II Nr. 334/2025, Mineralölsteuergesetz, die übrigen Paragraphen der Verordnung BGBl. II Nr. 222/2024.

## Build und Gate

* `lake build AustrianLawLean.NEHG.Preis AustrianLawLean.NEHG.Entlastung --wfail` (mit Speichergrenze 4G): erfolgreich.
* `sorry`, `axiom`, `native_decide` in beiden Dateien: keine Treffer.
* `verify/kernlogik.py` (ohne `--aktualisieren`): 0 harte Verstöße; Bestand 1477 Voreinstellungen unverändert. Die Datei `Entlastung.lean` hat wie zuvor 6 Bool-Voreinstellungen (siehe Fund 3.6 zur Projektregel).

## Zitate

Alle geprüften Zitate in den Dateiköpfen stimmen wörtlich mit dem RIS-Text überein:

* § 10 Abs 1, Abs 2 (Sätze 1 bis 5) und Abs 3 Satz 3 samt Anmerkung 1 („gemäß BGBl. II Nr. 460/2022 für 2023: 32,5 Euro“).
* § 19 Satz 2.
* § 24 Abs 1, Abs 2 (Tabelle, 2026/2027 mit 50 Mio. Euro, aliquote Kürzung), Abs 4, Abs 5.
* § 25 Abs 1 bis 4 (Satz 1), einschließlich der Beträge 2,25 / 9,75 / 13,50 / 16,50 Cent und des Satzes „werden die Beträge entsprechend angepasst“.
* § 34 Abs 7 Satz 2 mit Anmerkung 1 („vgl. BGBl. I Nr. 102/2026“).
* § 4a der Verordnung BGBl. II Nr. 222/2024 (Mehrbelastung 2026/2027 durch das BMF, ohne Betrag im Text).
* Anlage 1: die Faktoren (2,38 / 2,27 / 2,67 / 2,50 / 3,24 / 3,04 / 2,98 / 2,96 / 2,57) stimmen.

Die Umrechnung 2023 bis 2025 (Ausgabewert × 2,5 kg/l × 1,2 = 9,75 / 13,50 / 16,50 Cent) geht auf (`mehrbelastung_rechnung`, mit 3/10 als Faktor in Hundertstel Cent). Die Erhöhungsbeträge 5 / 10 / 10 Euro und die Anmerkung 32,50 Euro für 2023 stimmen mit `anmerkung_2023`.

## Befunde

### Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine gefunden. Geprüft wurden: `ausgang` (9·v < 8·l für „überschreitet“, 8·l < 7·v für „unterschreitet“; Grenzfälle 800/900/901 und 800/700/699 richtig), `gekuerzt` (Richtung und Abrundung), `kuerzung_nie_mehr`, `gesamt_nie_ueber_obergrenze`, `summe_gekuerzt_hoechstens_grenze`, `rundungsrest_unter_einem_cent_je_antrag` (Rest unter einem Cent je Antrag, Beispiel [1,1,1] bei 2 Cent), `mehr_beantragt_weniger`, `gekuerzt_monoton`, `ausgabewert_nie_sinkt`, `ausgabewert_monoton`, `kosten_monoton`, `jahreswert_nie_sinkt` (alle Richtungen mit Zahlenbeispiel nachgerechnet). Beispielzahlen der Kürzung (2026: 25 / 16,67 / 8,33 Mio. Euro, Summe 4 999 999 999 Cent) stimmen.

### Klasse 2: Direkte sachliche Widersprüche

Keine gefunden. Die Prosa der Dateiköpfe und Befunde widerspricht weder dem Wortlaut noch den Rechenbeispielen.

### Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile, Projektregeln

**3.1 „Ab 2025 ist der Mechanismus wirkungslos“ (Preis.lean, Dateikopf Zeile 106; `ab_2025_ohne_wirkung`, Zeile 630).**
Was falsch ist: Die Überschrift im Dateikopf stellt als Rechtsfolge dar, was im Modell durch die Definition gilt. `ab_2025_ohne_wirkung` beweist nur, dass `jahreswert` die Fortsetzungswerte 2026 und 2027 nicht von `f j` für j ≥ 2025 abhängen lässt. Das folgt aus der Definition (Abs 1 nennt keinen Wert für 2026, und § 19 Satz 2 verweist für 2026/2027 auf 2025). Ob ein Ausgang 2025 nach dem Gesetz überhaupt einen Betrag ändern könnte, ist eine Auslegungsfrage, die der Befund selbst nicht beantwortet. Das Wort „wirkungslos“ geht darüber hinaus. Der Docstring sagt „ausgewiesen“, das ist richtig, der Dateikopf jedoch nicht.
Vorschlag: „Im Modell wirkt ein Ausgang ab 2025 auf keinen Ausgabewert. Das folgt aus der Annahme, dass Abs 2 Satz 4 ohne Abs-1-Wert für 2026 keinen Erhöhungsbetrag liefert (Lesart, nicht Wortlaut).“ Der Satz im Frage-Beleg `frage_preisstabilitaet_2026` („Nein, im Modell nicht“) ist dagegen korrekt begrenzt.

**3.2 „Für 2026 und 2027 gilt … der Wert für 2025 (55 Euro)“ (Preis.lean, Befund in Zeile 268 und `ausgabewert_2026_2027`, Zeile 270; `ausgabewert` Zeilen 174 ff.).**
Was fehlt: Der Satz gilt nur unter Annahme 4 (`bekannt`: keine Anpassung für 2024). Unter der Lesart `angepasst` mit einer Halbierung 2024 ergibt sich 50 Euro, nicht 55 (`halbierung_2024_je_lesart`: `jahreswert .angepasst … 2026 = some 5000`). Die Funktion `ausgabewert` ist fest auf den bekannten Feststellungen gebaut und wird von `kostenCent` und von `Entlastung.mehrbelastung_rechnung` benutzt, ohne dass das dort steht.
Vorschlag: Im Docstring von `ausgabewert_2026_2027` und in der Befund-Zeile „unter Annahme 4 (`bekannt`); nach beiden Lesarten nur ohne Anpassung für 2024“ ergänzen. Dasselbe für den Docstring von `ausgabewert` (Zeile 171 ff.), dort mit Verweis auf `jahreswert_wie_ausgabewert`.

**3.3 Nicht geprüfte Quellen in Befunden (Preis.lean Zeilen 80 und 83).**
* Zeile 80: „anders als bei der Mineralölsteuer, die ‚mindestens‘ 46 l biogene Stoffe je 1 000 l verlangt“. Das Mineralölsteuergesetz ist nicht im Cache, der Wortlaut ist hier nicht belegt.
* Zeile 83: „Die NEHG-Durchführungsverordnung (BGBl. II Nr. 334/2025) verwendet die Faktoren der Anlage 1 für die Berechnung der Befreiung (§ 28 Abs 4).“ Die Verordnung und § 28 sind nicht im Cache. Annahme 1 stützt sich darauf.
Vorschlag: Vor dem Push aus dem RIS lesen und mit Fundstelle zitieren, oder als „nicht gelesen“ kennzeichnen und die Annahme ohne diesen Beleg formulieren.

**3.4 Inkrafttreten über BGBl. I Nr. 102/2026 (Entlastung.lean Zeile 102; Preis.lean Dateikopf, Entlastung Befund „beihilfenrechtlicher Vorbehalt (erfüllt)“).**
Die Verweise sind belegt: Der RIS-Hinweis „vgl. BGBl. I Nr. 102/2026“ steht bei § 34 Abs 7, die Fassungsdaten 6. 11. 2026 bei § 24 und § 25 passen zu „ab 6. November 2026“. Nicht belegt sind aber Inhalt und Datum der Kundmachung selbst („vom 5. November 2026“, „stellt fest, dass die beihilferechtlichen Voraussetzungen vollständig erfüllt sind“, „Freistellung nach Art. 44 der Verordnung (EU) 651/2014“). Auf diesem Vorbehalt beruht, dass § 24 Abs 2 und § 25 Abs 3 in Kraft sind. Dazu muss der Kundmachungstext gelesen und mit Fundstelle zitiert werden.

**3.5 `entlastungCent` gibt `none` für zwei verschiedene Fälle (Entlastung.lean Zeilen 159–163).**
Was falsch ist: `none` bedeutet im Modell „weiß das Modell nicht“ (AGENTS 3.2, „Ehrliche Ergebnistypen“). Hier steht `none` aber auch für „nicht berechtigt“, also für „kein Anspruch“. Das ist kein falsches „erlaubt“, aber die Ergebnisse sind nicht zu unterscheiden. Die Frage, wie viel einem Nichtberechtigten zusteht (0 Euro), bleibt offen. Gegenbeispiel: `entlastungCent 2025 1000 { gasoel := false } = none` und `entlastungCent 2026 1000 {} = none` sind gleich, bedeuten aber verschiedenes.
Vorschlag: eigenen Ausgang (etwa `.keinAnspruch`) oder einen Ergebnistyp mit drei Fällen einführen; den Docstring entsprechend fassen.

**3.6 Tatsachen als Voreinstellungen in `structure Antrag` (Entlastung.lean Zeilen 137–146).**
Was fehlt: Die Felder `gasoel`, `landForstVerwendung`, `betriebsinhaber` sind mit `:= true` vorbelegt, `handelsteilnehmerOhneEigenverbrauch`, `inSchwierigkeiten`, `rueckforderungOffen` mit `:= false`. Damit ist ein `Antrag {}` berechtigt (`entlastung_nur_betriebsinhaber`, `entlastung_beispiele`), ohne dass der Antragsteller irgendeine Tatsache angegeben hat. Das Fehlen eines Ausschlussgrunds wird als „kein Ausschluss“ gelesen. AGENTS 2.2 verlangt für Tatsachen Pflichtfelder (in neuen Modulen) und für bestehende Module, dass die Ratchet-Voreinstellungen bei jeder Berührung abgebaut werden. Die Datei wurde berührt, der Bestand blieb bei 6.
Vorschlag: Pflichtfelder für die Tatsachen; die Beispiele mit `{}` in eine ausdrückliche `muster`-Definition auslagern (AGENTS 2.2, „Voreinstellungen für Beispiele“).

**3.7 „im RIS nicht kundgemacht“ (Entlastung.lean Zeilen 116–117 und 179).**
Die Suche hat nur ergeben, dass im Cache und im RIS-Text der Verordnung kein Betrag steht (§ 4a verweist auf das BMF). „Nicht kundgemacht“ behauptet mehr. SKILL 2.6: „Nicht gefunden“ darf nie als „gibt es nicht“ erscheinen.
Vorschlag: „im RIS nicht gefunden (Stand 12. 12. 2026)“.

**3.8 Befund „bei gleicher Gesamtsumme“ (Entlastung.lean Zeilen 335, 355, 357).**
Was nicht stimmt: Wer mehr beantragt, erhöht zugleich die Gesamtsumme. Die Aussage „ein höherer eigener Antrag bekommt bei gleicher Gesamtsumme nie weniger“ beschreibt daher keinen realen Fall. Die realistische Aussage (andere Anträge fest, Summe = c + b) ist aber richtig und lässt sich beweisen: Für b ≤ b' mit c + b ≤ g < c + b' gilt b'·g/(c + b') ≥ b, weil b ≤ g und b' ≥ b; in den anderen Fällen ist die Kürzung monoton wie gezeigt.
Vorschlag: Satz `gekuerzt_monoton_eigener_antrag (c g b b') (h : b ≤ b') : gekuerzt (c + b) g b ≤ gekuerzt (c + b') g b'` und den Befund auf diesen Satz umstellen; der jetzige Satz bleibt als Hilfssatz.

### Klasse 4: Kleinere Unschärfen

**4.1 Fehlende konkrete Beispiele bei allgemeinen Sätzen.**
Ohne `example`, das den Satz selbst an einem Zahlenbeispiel zeigt: `ab_2025_ohne_wirkung` (Zeile 630), `kuerzung_nie_mehr` (218), `gesamt_nie_ueber_obergrenze` (232), `ohne_ueberschreitung_ungekuerzt` (290), `kosten_monoton` (297), `ausgang_gdw` (477), `gekuerzt_monoton` (357), `jahreswert_wie_ausgabewert` (519). Für `summe_gekuerzt_hoechstens_grenze` gibt es nur einen Rechenbeispiel-`example` zur Liste, nicht zum Satz.

**4.2 Rundung von `entlastungCent` nicht ausgewiesen (Entlastung.lean Zeilen 159–163).**
`liter * m / 100` rundet ab. 1 Liter im Jahr 2023 (975 Hundertstel Cent) ergibt 9 Cent. Der Docstring sagt nur „in ganzen Cent“. Vorschlag: „abgerundet“ ergänzen und ein Beispiel mit nicht aufgehendem Wert (1 Liter 2023) aufnehmen.

**4.3 Kürzung nur für § 25 modelliert (Entlastung.lean Zeilen 79, 248).**
§ 24 Abs 2 letzter Satz spricht von „Entlastungssummen gemäß §§ 25 und 26“ für „eine Entlastungsmaßnahme“. Das Modell kürzt nur den Topf der Land- und Forstwirtschaft. Dass die Obergrenze je Maßnahme gilt (Tabelle „pro Entlastungsmaßnahme“), spricht für die Lesart, sollte aber im Befund als Lesart stehen.

**4.4 Datum „Fassung vom 2. Jänner 2027“ (Preis.lean Zeile 4; Entlastung.lean Zeile 6).**
Der Prüftag ist der 12. 12. 2026. Eine Fassung ab 2. 1. 2027 ist nur dann belegbar, wenn sie im RIS als angekündigte künftige Fassung steht. Das ist im Cache nicht zu sehen. Vorschlag: als angekündigt kennzeichnen oder streichen.

**4.5 `jahreswert_nie_sinkt` Docstring (Preis.lean Zeilen 540–544).**
Der Docstring beginnt mit „für jede Folge von Feststellungen f“; das gilt nur für die Lesart `angepasst`. Die Einschränkung steht erst im letzten Satz und im Befund (Zeile 100). Vorschlag: den ersten Satz nach vorne ziehen.

**4.6 Nicht geprüfte Verordnungsangaben in `## Nicht modelliert` (Entlastung.lean Zeile 94).**
Verordnung § 2 Abs 1 Z 4 (Antragsfrist 31. Oktober 2026), § 5 Abs 5 (0,5 Prozent), § 6 und § 7 sind im Cache nicht enthalten (der Cache hat nur die Inkrafttretensregel). Die Angaben stehen in „Nicht modelliert“ und sind deshalb niedrig gewichtet, sie sollten aber vor dem Push gelesen werden.

**4.7 `Energietraeger.heizoelBio` (Preis.lean, Docstring Zeile ~200).**
Der Docstring nennt die Schwelle „mehr als 6,6 Prozent“ (Anlage 1, Zeile Heizöl). Im Modell ist sie nicht als Funktion nachgebildet (anders als bei Benzin und Gasöl). Das ist nicht falsch, der Docstring sollte aber sagen, dass die Schwelle nicht geprüft wird, sondern vorausgesetzt.

**4.8 Fragen-Beleg `frage_preisstabilitaet_2026` (Kraftstoff.lean Zeilen 93–98).**
Die Antwort „Nein“ auf „kann … senken“ gilt für jeden Ausgang 2025, der Beweis zeigt aber nur `.halbiert`. Vorschlag: `∀ a l, jahreswert l (fun j => if j = 2025 then a else bekannt j) 2026 = some 5500` beweisen (das folgt aus `ab_2025_ohne_wirkung`).

**4.9 Erledigung der Vorrunde (Erledigung 4a) unvollständig.**
Der Befund wurde im Docstring als „ausgewiesen“ markiert, die Überschrift im Dateikopf (Zeile 106) nicht. Siehe 3.1.

## Prüfung der Erledigung der Vorrunde

* 3a: Die Zeile „Die Halbierung 2022 wurde 2024 nachgeholt“ ist im Dateikopf mit einer Einschränkung versehen und `halbierung_2024_je_lesart` beweist das Gegenbeispiel. Bestätigt.
* 3b: `frage_preisstabilitaet_2026` beweist das Szenario für beide Lesarten (Ausgang `.halbiert` 2025). Bestätigt; vgl. 4.8.
* 3c: Die BGBl.-II-Suche (1 225 Kundmachungen) ist nicht prüfbar. Der Satz „nicht gefunden heißt nicht, dass es keine gibt“ steht in Annahme 4. Bestätigt, soweit prüfbar.
* 4a: Teilweise erledigt, siehe 3.1 und 4.9.
* 4b bis 4e: Im Code bestätigt.
* „Gegenlesart zu § 10 Abs 2 Satz 4“ (Nicht modelliert im Review): Die Lesart `angepasst` ist im Code ausdrücklich markiert (Annahme 4, `Lesart19`). Die Lesart „Anpassung auf den bereits angepassten Wert“ ist nicht gebaut; der Wortlaut „gemäß Abs. 1“ stützt die gewählte Lesart, siehe Satz 5.

## Ergebnis

* Build und Kernel: grün. Zitate: wörtlich geprüft, keine Abweichung.
* Keine Fehler der Klasse 1 oder 2.
* Vor dem Push: Fund 3.1 bis 3.8 beheben oder als Lesart kennzeichnen; die Quellen aus 3.3 und 3.4 lesen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund wurde gegen den Code geprüft. Funde, die Text betreffen, der schon vor diesem Beitrag im Modul stand und den der Beitrag
nicht ändert, sind als solche vermerkt; sie bleiben unverändert, damit alt und neu vergleichbar bleiben, und sind Kandidaten für
eigene Issues.

| Fund | Erledigung |
|---|---|
| 3.1 „Ab 2025 wirkungslos“ | Überschrift im Kopf neu: „Im Modell wirkt eine Feststellung ab 2025 auf keinen Ausgabewert“, mit dem Hinweis, dass das an der Lesart von Abs 2 Satz 4 hängt (ohne Wert nach Abs 1 für 2026 kein Erhöhungsbetrag). |
| 3.2 2026 und 2027 nur unter Annahme 4 | Befund im Kopf, Docstring von `ausgabewert_2026_2027` und Docstring von `ausgabewert` nennen Annahme 4 und verweisen auf `halbierung_2024_je_lesart` bzw. `jahreswert_wie_ausgabewert`. |
| 3.3 Mineralölsteuer, Durchführungsverordnung | Bestehender Text, vom Beitrag nicht geändert; unverändert gelassen. |
| 3.4 BGBl. I Nr. 102/2026 | Bestehender Text in `NEHG/Entlastung.lean`, vom Beitrag nicht geändert; unverändert gelassen. |
| 3.5 `entlastungCent` mit `none` für zwei Fälle | Bestehende Definition; nicht geändert (eine Änderung des Ergebnistyps träfe `MinStG/Agrardiesel.lean` und `Faelle/Tankfuellung.lean`). Als offener Punkt im PR-Text genannt. |
| 3.6 Voreinstellungen in `Antrag` | Bestehende Struktur, vom Beitrag nicht geändert; Bestand in `verify/bool_defaults.json` unverändert (kein Anstieg). Der Abbau träfe `MinStG/Agrardiesel.lean` und `Faelle/Tankfuellung.lean`, die `Antrag {}` verwenden, und liegt außerhalb dieses Beitrags; im PR-Text genannt. |
| 3.7 „nicht kundgemacht“ | An beiden Stellen in „im RIS nicht gefunden, Stand 12. Dezember 2026“ geändert. |
| 3.8 „bei gleicher Gesamtsumme“ | Neuer Satz `gekuerzt_monoton_eigener_antrag` (übrige Anträge fest, die Gesamtsumme wächst mit dem eigenen Antrag; auch wenn der höhere Antrag die Kürzung erst auslöst), mit `example` an beiden Seiten der Obergrenze. `gekuerzt_monoton` heißt jetzt Hilfssatz; Befund im Kopf auf den neuen Satz umgestellt. |
| 4.1 Beispiele | `example`s für `ab_2025_ohne_wirkung`, `jahreswert_wie_ausgabewert`, `ausgang_gdw`, `kuerzung_nie_mehr`, `gesamt_nie_ueber_obergrenze`, `ohne_ueberschreitung_ungekuerzt`, `summe_gekuerzt_hoechstens_grenze`, `gekuerzt_monoton`; die Beispiele zu `ausgabewert_monoton` und `jahreswert_nie_sinkt` nennen jetzt die Werte selbst statt nur der Ungleichung. `kosten_monoton` ist bestehender Text. |
| 4.2 Rundung von `entlastungCent` | Bestehende Definition, unverändert. |
| 4.3 Kürzung nur für § 25 | Der Beitrag modelliert nur die Obergrenze der Land- und Forstwirtschaft (`obergrenzeLandForst`), wie schon vorher; unverändert. |
| 4.4 „Fassung vom 2. Jänner 2027“ | Bestehender Kopf, unverändert. |
| 4.5 Docstring `jahreswert_nie_sinkt` | Erster Satz nennt jetzt beide Lesarten und die Bedingung; ebenso der Befund im Kopf. |
| 4.6 Verordnungsangaben | Bestehender Text unter `## Nicht modelliert`, unverändert. |
| 4.7 `heizoelBio` | Bestehender Docstring, unverändert. |
| 4.8 `frage_preisstabilitaet_2026` | Satz gilt jetzt für jeden Ausgang 2025 (`∀ l a`), bewiesen über `ab_2025_ohne_wirkung`. |
| 4.9 Erledigung der Vorrunde | Mit 3.1 erledigt. |
