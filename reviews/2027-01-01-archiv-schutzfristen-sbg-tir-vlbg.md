# Review: Archivgesetze Salzburg, Tirol, Vorarlberg (Schutzfristen und Angebotsfristen)

## Befunde

1. **Klasse 1.** `VlbgArchivG/Schutzfrist.lean:33-46` (Spannungen), `Fragen/ArchivSbgTirVlbg.lean` (`frage_archiv_vlbg_uebergabe`). Die Entscheidung LVwG-383-1/2025-R12 sagt das **Gegenteil**. Der zitierte Satz »… ist jedoch verfassungswidrig …« steht im wiedergegebenen **Beschwerdevorbringen** (Punkt 8 der Beschwerde, vor dem festgestellten Sachverhalt). Das Gericht hat die Beschwerde abgewiesen und zu § 15 Abs 2 ausgeführt: »Diese Regelung ist daher nicht unsachlich, sondern gerechtfertigt.« (6.3). Auch LVwG-383-2/2025-R12 weist ab. Titel, Zitat, Art und der Satz in der Frage sind zu streichen bzw. umzukehren; eine Spannung ist daraus nicht belegt.
2. **Klasse 1.** `sperrfristFunktion` (`SbgArchivG` :105-109, `TirArchivG` :116-118). § 4 Abs 4 bzw. § 9 Abs 4 regelt nur den **Beginn**; Abs 3 gilt weiter („über 20 Jahre hinaus einer Schutzfrist bis zum Tod“). Eingabe: Ausscheiden 1.1.2000, Stichtag 1.1.2026, Unterlagen mit Art-9-Daten über eine lebende Person: Modell `abgelaufen`, Text: gesperrt. Es gibt keine Eingabe dafür. Auch die Ausnahme „vorab öffentlich“ (Abs 1) fehlt dort (Ergebnis `laeuft` statt `keineSchutzfrist`).
3. **Klasse 1.** `lage` (Sbg :98, Tir :108): `vorUebergabeOeffentlich := true`, `besonders := true`, `tod := .lebt` ergibt `keineSchutzfrist`. Die Ausnahme steht nur in Abs 1; Abs 3 spricht eigenständig von „Öffentliches Archivgut, das … enthält“. Die Lesart ist offen, im Code fest zur freigebenden Seite entschieden, widerspricht der strengeren Lesart im Kopf von `Landesarchive/Schutzfrist.lean` (`personenLageOhne`), und das im Kopf angekündigte Beispiel fehlt. Sollte `offen` oder `personenLageOhne` sein.
4. **Klasse 1.** `aktTeilSpaetestens` (Vlbg :90). § 6 Abs 1 Satz 2 verlangt das Anbieten nur, „sofern die in diesem Kalenderjahr erfassten Dokumente nicht mehr ständig benötigt werden“. Die Bedingung fehlt als Eingabe (auch in den Befunden :52-53). Außerdem liefert `aktTeilSpaetestens 1990 = 31.12.2010` ein Datum vor `gilt_ab`, entgegen dem Geltungsbeginn der ungelesenen Vorfassung.
5. **Klasse 1.** `frage_archiv_vlbg_funktion`: „Nein, noch nicht“ ist falsch. § 10 Abs 2 Satz 2: „Bis dorthin besteht ein Recht auf Zugang nur, soweit keine Geheimhaltungsgründe … entgegenstehen“, also besteht es ohne solche Gründe. Das Modell gibt `nurOhneGeheimhaltung`; Antwort muss „Das ist offen“ sein.
6. **Klasse 1.** `frage_archiv_tir_akte`: „Ja“ nach Fristablauf gilt nicht allgemein. § 10 Abs 3 Tir: „Das Recht auf Zugang … besteht nicht, wenn“ Geheimhaltung weiter erforderlich ist, der Aufwand unverhältnismäßig wäre oder konservatorische Gründe dagegen sprechen. Gefragt ist „einsehen“, belegt ist nur der Fristablauf.
7. **Klasse 1.** `frage_archiv_sbg_person`, `frage_archiv_tir_person`: „Nein, noch nicht“ folgt nicht aus dem Lauf der Frist. Vor Ablauf gilt in Salzburg das IFG (§ 5 Abs 1; auch § 5a Abs 2), in Tirol IFG oder Bewilligung (§ 9 Abs 6 lit b, § 10 Abs 4 „vor und nach dem Ablauf der Schutzfrist“). Entweder nach dem Ablauf der Schutzfrist fragen oder „Das ist offen“.
8. **Klasse 2.** Vlbg :46 und :51 nennen `vorUebergabe_offen` und `zugriffFunktionaer_abgelaufen`; beide Deklarationen gibt es nicht. Der Befund „Zugang nach Abs 1 erst …“ hat keinen Satz.
9. **Klasse 2.** Vlbg :30-31: `anbietenSpaetestens` sei `none`, „wenn das Angebot vor diesem Tag fällig geworden wäre“. Der Code prüft den Beginn: `anbietenSpaetestens ⟨2024,1,1⟩ = none`, obwohl erst 2044 fällig.
10. **Klasse 2.** Sbg „Nicht modelliert“ (:55-62): § 3 Abs 2 bis 4 enthalten sehr wohl Fristen (zehn Jahre, 30 Jahre, digital über die Verweisung). § 6, § 6a sind Erhaltung und digitales Archivgut (nicht „Zugang und Wertung“); § 7 bis § 9 sind Landesarchiv, Gemeindearchive, Behörden (nicht „Übergangs- und Schlussbestimmungen“).
11. **Klasse 2.** Tir :25 und Doc-Kommentare zu `bereitstellenJahre`, `bereitstellenSpaetestens`: Die Gemeindefrist steht in **§ 6 Abs 2**, nicht in § 6 Abs 1 (Einrichtung des Gemeindearchivs). § 7 Abs 2 (ebenfalls 20 Jahre) fehlt, obwohl § 7 im Kopf als modelliert steht.
12. **Klasse 2.** Befunde Sbg/Tir: „Eine lebende Person sperrt das Archivgut“ gilt nur mit Art-9-Daten, ohne Einwilligung, nicht vorab öffentlich, ab `gilt_ab`.
13. **Klasse 4.** `frage_archiv_vlbg_uebergabe`: Gefragt ist, welche Regel gilt; das sagt § 15 Abs 2 (alte §§ 6 Abs 7 und 10, während der Schutzfrist alter § 11). Offen ist nur das Ergebnis. Der alte Wortlaut ist in LVwG-383-1 (5.2) wiedergegeben; `:19` lässt den Halbsatz zu § 11 weg.
14. **Klasse 4.** Tir: § 5 Abs 1 und § 6 Abs 2 sagen „nicht mehr benötigt“, ohne „ständig“ (Doc zu `bereitstellenSpaetestens`). `frage_archiv_tir_person` antwortet auf „Wann“ mit „Nein“; `frage_archiv_sbg_person` „auch nach dem Tod … mindestens 20 Jahre“ liest sich als 20 Jahre ab Tod (es zählt die letzte Bearbeitung).

## Eigene Antworten
- Sbg/Tir, Bearbeitung 1.1.2026: Frist 20 Jahre, Jahrestag 1.1.2046, sicher abgelaufen ab 2.1.2046; vor 1.9.2025 andere Fassung.
- Art-9-Daten: mindestens 20 Jahre und bis zum Tod; Tod unfeststellbar, geboren 1950: 1.1.2050; Einwilligung: nur 20 Jahre.
- Funktionäre Sbg/Tir: Beginn mit Ausscheiden, Abs 3 gilt zusätzlich; Ausscheiden 1.6.2010: Jahrestag 1.6.2030.
- Sbg Anbieten: spätestens 30, digital 10 Jahre (Ausnahme länger), Rechtsträger § 3 Abs 2: 10. Tir: 20 Jahre.
- Vlbg: Akt-Teil 2010 bis 31.12.2030, wenn nicht mehr benötigt; Funktionäre: vor 20 Jahren Zugang ohne Geheimhaltungsgründe; Übergabe vor 5.9.2025: altes Recht.

## Nicht geprüft
Vorfassungen im RIS; Beweise nicht gebaut; Rechtsprechung Tirol und LVwG-488-4 nur in Auszügen; Kulturförderungsgesetze; `Datum.plusJahre`; Dokumentnummern nur gegen INDEX.md stichprobenartig.

## Erledigung

| Nr. | Klasse | Was geschah |
| --- | --- | --- |
| 1 | 1 | Bestätigt: die Verfassungsrüge stand im Beschwerdevorbringen, das Gericht hielt die Regel für gerechtfertigt. Abschnitt „Spannungen“ (`VlbgArchivG/Schutzfrist.lean`) neu gefasst: keine Spannung belegt. Fragen-Antwort zur Übergabe ohne Spannungs-Behauptung. |
| 2 | 1 | Bestätigt. `sperrfristFunktion` nimmt jetzt die Unterlagen auf und wendet die Regel nach dem Tod für personenbezogene Unterlagen an (Sbg, Tir). |
| 3 | 1 | Bestätigt. Vorab öffentlich und besondere Kategorien ohne Einwilligung ergibt `offen` (Lesart nicht im Code entschieden); sonst unverändert `keineSchutzfrist`. |
| 4 | 1 | Bestätigt. `aktTeilSpaetestens` verlangt die Eingabe `nichtMehrBenoetigt` und gibt `Option`; `none` bei Tagen vor `gilt_ab`. Beispiele angepasst. |
| 5 | 1 | Bestätigt. Antwort auf „Dürfen Sie zugreifen“ ist „Das ist offen“ mit den zwei Fällen (ohne Geheimhaltungsgründe jetzt, mit solchen nicht). |
| 6 | 1 | Bestätigt. Antwort „Ja“ nennt jetzt den Vorbehalt des § 10 Abs 3 Tir (Geheimhaltung, Verwaltungsaufwand, Konservierung; nicht modelliert). |
| 7 | 1 | Bestätigt. Sbg (§ 5 Abs 1 IFG vor Ablauf) und Tir (§ 9 Abs 6, § 10 Abs 4): Antwort „Das ist offen“. |
| 8 | 2 | Bestätigt. Nicht existierende Deklarationen aus den Befunden entfernt (`zugriffFunktionaer`). |
| 9 | 2 | Bestätigt. `anbietenSpaetestens` und `nachfolgeSpaetestens` prüfen den Fristende-Tag gegen `gilt_ab`, nicht den Beginn. Beispiele angepasst. |
| 10 | 2 | Bestätigt. Sbg „Nicht modelliert“ korrigiert: § 3 Abs 2 und 3 (zehn und 30 Jahre) sind benannt, § 6 bis § 12 richtig beschrieben. |
| 11 | 2 | Bestätigt. Tir: Gemeinden § 6 Abs 2, sonstiges Archivgut § 7 Abs 2; Doc-Kommentare angepasst. |
| 12 | 2 | Bestätigt. Befund zur lebenden Person auf die Bedingungen eingeschränkt. |
| 13 | 4 | Teilweise. Antwort unverändert „Das ist offen“. Der Halbsatz zu § 11 (alte Fassung während der Schutzfrist) steht nicht im Kopf; offen, Nachtrag bei der Nacharbeit. |
| 14 | 4 | Teilweise. Tir-Wortlaut „nicht mehr benötigt“ (ohne „ständig“) im Doc übernommen; „mindestens 20 Jahre“ in der Sbg-Frage präzisiert. Die Tir-Personenfrage ist neu gefasst. |
