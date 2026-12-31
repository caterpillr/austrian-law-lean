# Review: Militärstrafgesetz 1970, übriger Besonderer Teil (§§ 10, 11, 13, 15, 16, 18 bis 38 MilStG)

**Funde: K1: 2 · K2: 5 · K3: 1 · K4: 5.**

K1 = falsches Ergebnis, K2 = falsche oder zu weite Aussage, K3 = fehlt, K4 = Prosa. Inoffiziell, keine Rechtsauskunft.

## Umfang

`AustrianLawLean/MilStG/{Rahmen,Entziehung,Ordnung,Dienstpflichten,Vorgesetzte,Einsatz}.lean`, `AustrianLawLean/Fragen/MilStGBesondererTeil.lean`, Änderung am Kopf von `AustrianLawLean/MilStG/Strafrahmen.lean` sowie das Prüfblatt zum Paket. Zuerst wurden aus dem Gesetzestext eigene Antworten auf die Fragen und Grenzfälle gebildet, dann die Modelle gelesen. Nichts gebaut.

## Quellen

* Gesamtfassung MilStG, Gesetzesnummer 10005361, Stand 30. 12. 2026.
* Rechtssätze des OGH zu „MilStG § n“ (Abfrage des Pakets); zu § 24 selbst wiederholt (4 Treffer, gleich). Die Wortlaut-Zitate in »…« zu RS0109696, RS0087257, RS0087253, RS0087213, RS0087351, RS0087274 und RS0087248 stimmen mit dem Rechtssatztext überein.

Ohne Fund: die Zuordnung `Einsatz.gruppe` (Abs 1, 3 und 4 einzeln gegen den Text), die UND/ODER-Verknüpfung von Beweggrund und Folge, die Schwellen (24 Stunden, 8 Tage, 40 000 Euro, 2 000 Euro, mehr als eine Disziplinarstrafe, Zahl der anderen Soldaten), die Subsidiaritätsklauseln je Bestimmung.

## K1: falsches Ergebnis

**K1-1. § 12 im Einsatz bekommt über § 38 Abs 3 nur „bis drei Jahre“.** `MilStG/Einsatz.lean`, `rahmenEntschieden`, `einsatzRahmen` (Beispiele mit `.litA .p12`); `Fragen/MilStGBesondererTeil.lean`, `frage_einsatz_furcht`.
§ 14: „Wer sich eines Ungehorsams nach § 12 in Gemeinschaft mit mehreren anderen Soldaten **oder im Einsatz** schuldig macht“, sechs Monate bis fünf Jahre. Ein Ungehorsam im Einsatz nach lit a ist also immer § 14. § 14 steht in § 38 Abs 1 und damit in Abs 2 Z 1: mit verwerflichem Beweggrund (auch Furcht, Abs 6) **ein bis fünf Jahre**, mit Folge ein bis zehn Jahre. Abs 3 tritt nach Abs 5 hinter die strengere Drohung des § 14 zurück. Das Modell liefert `bisZu 36`, also weniger als schon der Grundrahmen ohne § 38 (`Strafrahmen.ungehorsamRahmen` mit Einsatz: `vonBis 6 60`). Die Frage antwortet „Ja … bis zu drei Jahren“. Ist die Nichtbefolgung dagegen kein Ungehorsam nach § 12 (weder Auflehnung noch Verharren noch Gefahr), ist § 12 gar nicht erfüllt, und Abs 3 greift ebenso wenig.
Vorschlag: `.p12` bei `.litA` wie `.p14` behandeln (oder als Eingabe ausschließen); die Nennung des § 12 in Abs 3 als Wortlautfrage führen; Frage und Beispiele anpassen (`vonBis 12 60`) und voraussetzen, dass ein Ungehorsam nach § 12 vorliegt.

**K1-2. §§ 22 und 36 ohne Vorsatz.** `MilStG/Ordnung.lean`, `angriffVorgesetzter`; `MilStG/Vorgesetzte.lean`, `angriffUntergebener`.
Keine Eingabe und keine Annahme zum Vorsatz. Wer im Dienst bei einem Unfall fahrlässig einen Vorgesetzten verletzt, gibt `verletzt = true` ein und erhält `bisZu 12`. Nach § 1 MilStG gilt § 7 Abs 1 StGB: ohne besondere Anordnung ist nur vorsätzliches Handeln strafbar. Fahrlässigkeit nennt § 22 Z 2 bzw. § 36 Z 2 nur für die Verletzungsfolge einer Misshandlung. §§ 24, 26 und 29 führen dafür `vorsaetzlich`.
Vorschlag: `vorsaetzlich` als Pflichteingabe (bei Z 2: vorsätzliche Misshandlung), ein Gegenbeispiel. Für §§ 18, 34, 35 und 37 wenigstens die Annahme im Docstring nennen.

## K2: falsche oder zu weite Aussage

**K2-1. „Ohne Gefahr bleibt es bei einem Jahr“ übergeht § 38 Abs 3.** `Fragen/MilStGBesondererTeil.lean`, `frage_wache_einsatz`; `MilStG/Dienstpflichten.lean`, Befund 1 und Docstring von `wache_einsatz_ohne_gefahr`.
§ 24 Abs 1 steht in § 38 Abs 3. Im Einsatz nach lit a reicht ein verwerflicher Beweggrund (auch Furcht) oder eine erhebliche Beeinträchtigung der Ordnung oder Einsatzbereitschaft der Truppe (Abs 1 Z 2, keine „Gefahr“) für bis zu drei Jahre.
Vorschlag: in Frage, Befund und Docstring „nach § 24“ sagen und § 38 Abs 3 als Vorbehalt nennen.

**K2-2. „Soldat (Eingabe der Funktionen)“ stimmt nicht.** `MilStG/Rahmen.lean`, `@nicht-modelliert 10005361/p2/z1`.
Nur `preisgabe` und `preisgabeFahrlaessig` haben `istSoldat`. Alle anderen setzen still voraus, dass der Täter Soldat ist (§ 1): `militaerischerDiebstahl` und `heeresgut` geben auch für die Tat eines Zivilisten einen Rahmen.
Vorschlag: in den Modulköpfen als Annahme nennen („Täter ist Soldat; ausgenommen § 10 Abs 3, § 11 Abs 3, § 28“) und den Satz in `Rahmen` berichtigen.

**K2-3. Als „Rechtsprechungssatz“ geführte Sätze entfalten nur die Definition.** `Entziehung.taeuschung_nur_aufschub`, `Dienstpflichten.kameradschaft_ausruestung`, `Ordnung.befolgt_und_taetlich`.
Die Aussage des Rechtssatzes steckt jeweils allein darin, welchen Wert der Aufrufer eingibt. `taeuschung_nur_aufschub` ist `taeuschung_bis_acht_tage` mit fünf Tagen: Vom Aufschub kommt nichts vor, und über Abs 2 sagt er nur, dass bei `zuEntziehenSucht = false` nach fünf Tagen Abs 1 nicht greift. Ebenso setzt `befolgt_und_taetlich` die Nichtstrafbarkeit nach § 12 als Eingabe `false`.
Vorschlag: als Beispiele zur Eingabe kennzeichnen (nicht „Rechtsprechungssatz“, nicht in der Modultabelle), oder die Tatsache des Rechtssatzes als eigene Eingabe modellieren.

**K2-4. Wirkungsloser Parameter und Satz ohne Inhalt.** `MilStG/Dienstpflichten.lean`, `meldung`, `meldung_ziffer_gleich`.
`_art : Meldefehler` wird nicht gelesen, der Satz ist `rfl` darüber, die Tags `@key …/z1` bis `z3` hängen daran. Z 3 verlangt eine dem Täter **bekannte** Unrichtigkeit; diese Voraussetzung ist nirgends Eingabe.
Vorschlag: je Ziffer die Tatsachen lesen (mindestens `unrichtigkeitBekannt` für Z 3) oder Parameter und Satz streichen.

**K2-5. „Die Antworten“ belegen nicht alles, was sie sagen.** `Fragen/MilStGBesondererTeil.lean`, `frage_taetlich_befolgt`.
Die Antwort verneint die Strafbarkeit wegen Ungehorsams und nennt RS0087213 nicht; der Satz prüft nur `angriffVorgesetzter`. Als Quelle steht allein § 22.
Vorschlag: den zweiten Teil mit `ungehorsamRahmen … = .keinTatbestand` in den Satz nehmen und RS0087213 nennen.

## K3: fehlt

**K3-1. Keine Abfrage zu §§ 21, 28 und 30.** Prüfblatt Abschnitt 3 und die Abfragezeilen der Modulköpfe.
Für diese drei modellierten Bestimmungen ist keine Rechtssatz-Suche verzeichnet (§§ 21 bzw. 28 und 30 fehlen auch in der Zählung).
Vorschlag: nachholen und Trefferzahl eintragen.

## K4: Prosa

**K4-1.** `MilStG/Ordnung.lean`, „Nicht modelliert“: nennt als Subsidiaritätsklauseln nur §§ 13 und 22; § 23 hat ebenfalls eine (gegenüber § 10).

**K4-2.** `MilStG/Ordnung.lean`, `berauschungRahmen`: Liegt eine Tat nach § 10 vor, ist das Ergebnis `verdraengt`, laut `Rahmen.verdraengt` wegen „strengerer Strafe“. § 23 weicht § 10 aber unabhängig von der Strafhöhe (§ 10 Abs 1 erster Fall droht dasselbe an). Docstring von `verdraengt` erweitern.

**K4-3.** `MilStG/Dienstpflichten.lean`, Rechtsprechung: RS0087356 erging 1972 zu § 67 StG und dem Staatsschutzgesetz, also zum früheren Recht; so kennzeichnen.

**K4-4.** Prüfblatt Abschnitt 4: bei §§ 18 und 19 liegt die Grenze bei 0/1 anderen Soldaten, nicht bei 1/2 (so bei §§ 16 und 21).

**K4-5.** Prüfblatt Abschnitt 1: Art. VI (sinngemäße Geltung für Teilnehmer an Inspektionen und Instruktionen, Erweiterung des Täterkreises) fehlt in der Tabelle.

## Prüfblatt, Stichproben

§ 3 (Abs 1 Zurechnung, Abs 2 Ermessen: kein Einfluss auf den Rahmen), § 5 (Weisungen nach § 51 StGB: kein Einfluss) und § 4 (Wirkung nur über § 38 Abs 6 modelliert) sind nach dem Text richtig eingeordnet. „§§ 6 bis 9, 12, 14, 17 schon in `Strafrahmen`“: die §§ 12 und 14 dort ergeben den Widerspruch in K1-1.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1-1 | Behoben: `Einsatz.tatsaechlich` führt im Einsatz nach lit a § 12 als § 14 und die ‚ersten Fälle‘ der §§ 24 Abs 2 und 29 als zweite; Satz `ungehorsam_im_einsatz_ist_schwer`, Beispiele, Frage und Wortlautfrage angepasst. |
| K1-2 | Behoben: Eingabe `vorsaetzlich` bei `angriffVorgesetzter` und `angriffUntergebener` mit Gegenbeispiel; bei §§ 18, 20, 34, 35, 37 die Annahme im Kopf genannt. |
| K2-1 | Behoben: Frage, Befund und Docstring nennen § 38. |
| K2-2 | Behoben: Kopf von `MilStG.Rahmen` nennt die Annahme, dass der Täter Soldat ist. |
| K2-3 | Die drei Sätze heißen jetzt Anwendung; neu der Rechtssatzsatz `zusammenrottung_braucht_drei` (RS0087253). |
| K2-4 | Behoben: Eingabe `kenntUnrichtigkeit` (Z 3), Satz `meldung_z3_ohne_kenntnis` statt `meldung_ziffer_gleich`. |
| K2-5 | Behoben: Die Frage beweist jetzt auch, dass kein Ungehorsam vorliegt. |
| K3-1 | Nachgeholt am 31. 12. 2026: „MilStG § 21“, „§ 28“, „§ 30“ (Justiz) je 0 Treffer. |
| K4-1 bis K4-5 | Behoben (Kopf `Ordnung`, `Rahmen.verdraengt`, RS0087356 als früheres Recht, Prüfblatt, Art. VI). |
