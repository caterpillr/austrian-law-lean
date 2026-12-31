# Semantische Gegenprüfung HSchG, FWBG, SBBG (Fragen)
Basis: nur die RIS-Textdateien (Stand 28. 12. 2026). H = HSchG/Hinweisgeber.lean, F = FWBG/Wettbewerb.lean, S = SBBG/Sozialbetrug.lean, Q = Fragen/LohndumpingHinweise.lean. Klasse: 1 falsches Ergebnis, 2 falsche/ungedeckte Behauptung, 3 Lesart nicht markiert, 4 Wortlaut/Kleines.

| Datei:Zeile | Kl. | Gesetz | Lean | Beleg |
|---|---|---|---|---|
| H:98-100, 24-27, 63, 183 | 1 | §28 Abs 1 S 2: für die Einrichtung interner Stellen 6 Monate Übergangsfrist ab Inkrafttreten (25.2.2023) | ab 250 Pflicht schon am 25.2.2023; Kopf nennt die Frist nur für <250 unklar (dort ist sie durch Abs 2 überholt) | `internePflicht 250 false ⟨2023,2,25⟩ = true`; richtig erst ab ca. 25.8.2023 |
| F:122-123, 141-144, 24-27 | 1 | §11 Abs 5 S 3: Altverträge *müssen bis 1.5.2022 angepasst* sein; Abschnitt gilt ab Tag nach Kundmachung | Vertrag vor 1.5.2022: immer `offen`, auch Zahlung 2026; ebenso Neuvertrag März 2022 | `zahlung_altvertrag`: Vertrag 1.12.2021, Zahlung 4.6.2026 = `offen` statt `nein` |
| F:34-36, 89-90, 112 | 1 | Anh I Z 1: Lieferzeiträume gelten *in jedem Fall* als höchstens ein Monat | vereinbartes Ende unverändert, liefert `ja`; kein Feld für den Beginn, nicht einmal `offen` | Zeitraum Jänner bis März: Zahlung Ende April gilt als `ja` |
| F:50-51 | 2 | §5a Abs 3: Lieferant *oder* Käufer *oder* beide in der EU | Befund: "Ist der Käufer nicht in der EU niedergelassen, gilt der Abschnitt nicht" | falsch bei EU-Lieferant und Drittstaatskäufer; der Name `inEU` sagt nicht, wessen Sitz |
| F:152-155, 117, 197 | 1 | §5c Abs 3: Verbot Anh I Z 1 lit a gilt nicht für Schulprogramm, Gesundheitsbehörden, Wein/Most; Anh I Z 6 S 2 hat Ausnahme | `.eins` immer `ja`, Zahlung nach Frist immer `nein`; keine Eingabe | nur unter "Nicht modelliert"; "unter allen Umständen" (F:147) deckt das nicht |
| F:127-128, 180 | 1 | Anh I Z 2 betrifft nur *verderbliche* Erzeugnisse | keine Eingabe/Annahme; Storno haltbarer Ware 10 Tage vorher = `ja` | Q:47 nennt "verderblich", die Funktion nicht |
| F:132-139, 62-63 | 3 | §5a Abs 2 Z 6 galt bis 30.12.2025 | kein Datum: auch für 2024 `false` für Lieferanten über 350 Mio., Z-6-Text unbekannt | müsste für Altfälle `none`/`offen` sein |
| F:27-28, 127, 132, 152 | 2 | §11 Abs 5 | "Stornierung und Anwendungsbereich gelten ebenso nur mit dieser Fassung": keine der Funktionen hat einen Stichtag | Storno 2019 liefert `ja` |
| F:117, H:108-117, H:36-38 | 3 | Text schweigt zur Verschiebung | Gegenlesart fest § 33 Abs 2 AVG (Samstag, Karfreitag, 24.12.), auch für private Zahlung und interne Stelle; Rahmen nicht genannt bzw. nur im Beispiel (H:58) | für Leistungen läge §903 ABGB näher (dort kein 24.12.); Rechtsfrage selbst unsicher |
| S:19-21, 100-105, 113-125 | 2 | §12 Abs 5 (BGBl I 108/2024, 1.9.2024): §5 Abs 7, §8 Abs 7 und Abs 10 wurden neu gefasst | Kopf datiert die *heutige* Fassung auf 2018 (Abs 2) bzw. 2020 (Abs 4) | Abs 2/4 sind ältere Novellen derselben Absätze |
| S:107-109, 113-125 | 1 | wie oben; Kopf: ältere Fassung ungeprüft, dann `none` | 1.7.2020 bis 31.8.2024 (bzw. ab 2018) Antwort aus heutigem Text | `widerspruchRechtzeitig` für Zustellung 2021 = `some` |
| S:80-92, 44 | 2 | §8a Abs 1 Z 2: Vermögen aus rechtskräftig festgestelltem *oder* mitgeteiltem Unternehmen | "Z 2 (nur auf Mitteilung nach §8 Abs 4)"; `rechtskraeftig` = Z 1 | Z-2-Fall aus festgestelltem Unternehmen: nur 30 Tage, Verlängerung nur Z 1 |
| Q:64 | 2 | wie oben | "Nur wenn das Unternehmen rechtskräftig festgestellt ist, ... bis zu 90 Tage" | bei Z 2 trotz Feststellung höchstens 30 |
| S:89-98 | 3 | §8a Abs 2: 30 Tage; bei Z 1 *Verlängerung* nach Notwendigkeit und Verhältnismäßigkeit | Z 1: 90 Tage sofort und ohne Wertung `some true` | Verlängerung fehlt als Eingabe |
| Q:78 | 2 | §8 Abs 4, 7: Widerspruch gegen die *Mitteilung* des Verdachts; Bescheide (Abs 8, 9) haben Beschwerde | "Der Bescheid über den Verdacht wurde zugestellt" | falsches Rechtsmittelobjekt |
| S:34-35 | 2 | §8 Abs 12 Z 2 Beschwerdefrist 1 Woche | "Widerspruch und Beschwerde ... Das Modell rechnet beide Enden" | keine Beschwerde-Funktion |
| S:74 | 2 | §9 Haftung | Modultabelle nennt §9 (und §12) als behandelt | §9 laut S:67-68 nicht modelliert |
| S:113-115, Q:71-72 | 1 | §5 Abs 7 S 4: unbestätigter Verdacht ist *unverzüglich* zu löschen | `some true` bis zum 5. Jahrestag; Antwort zum "bloßen Verdacht" verschweigt das | S:58-59 nennt es nur als nicht modelliert; kein Parameter |
| S:123-125, 160-163 | 3 | §8 Abs 10 S 2 regelt nur natürliche Personen | juristische Person: `some true` = "zulässig" auch 2040 | Umkehrschluss aus Schweigen |
| H:108-109, Q:23 | 1 | §9 Abs 1: *unverzüglich*, spätestens nach 7 Tagen | Tag 1 bis 7 stets `ja`, "unverzüglich" weder Eingabe noch Annahme | Bestätigung am 7. Tag ohne Grund für Zuwarten gilt als rechtzeitig |
| H:144-147, 49-50, 169 | 1 | §23: Vergeltung ist glaubhaft zu machen; überwiegt kein anderes Motiv, kann sie angenommen werden | keine Eingabe "glaubhaft gemacht": nie `ja`; `vergeltung_nie_ja` folgt nur daraus | gelungene Glaubhaftmachung ergibt `offen` |
| H:70-73 | 2 | §8 Abs 12: Protokolldaten 3 Jahre nach Ende der Pflicht; §19 Abs 2: 31.3. und 31.5. | "keine Frist und kein Ergebnis" | auch §13 Abs 8 und §17 Abs 5 (7 Tage) fehlen in "Nicht modelliert" |
| H:139-140 | 3 | §8 Abs 11: länger nur, soweit für *bereits eingeleitete* Verfahren *erforderlich* | jedes laufende Verfahren = `true` | Erforderlichkeit fehlt (Feldname/Annahme) |
| H:96-97 | 4 | §11 Abs 2: Vorjahresschnitt nur bei *wechselnder* Zahl | allgemein "Jahresdurchschnitt des Vorjahres" | |
| F:43-44 (Befund), 180 | 4 | | "nie `nein`" (Storno) ist nur an zwei Daten gezeigt | kein Allsatz |
| F:24-25 | 4 | §0 nennt Wirksamkeit 1.1.2022 (BGBl I 239/2021) | "der Tag steht nicht im abgerufenen Text" | §0-Anm. 2 (unsicher, betrifft dort den Titel) |
| Q:23, 64, 72 | 4 | | "Bis wann/wie lange?" wird mit "Ja" beantwortet | |

Geprüft und in Ordnung: Umsatzgrenzen §5a Abs 2 und 4 in Cent samt Rändern; Anh I Z 1 späterer Zeitpunkt, Käuferfestlegung, 30/60 Tage; 29/30 Tage Storno; Beträge §5g Abs 8 und §24; Datumsbeispiele (3./4.6., 19./20.6., 3./4.7., 8./9./10.12., 24./28.12.2026); 17.12.2023 für unter 250.

## Erledigung

| Fund | Erledigung |
|---|---|
| H: § 28 Abs 1 Satz 2 Übergangsfrist für Stellen ab 250 | Pflicht ab 25. August 2023 (`uebergangsfristEnde`); 50 bis 249 ab 17. Dezember 2023, Frage der Übergangsfrist als Lesart offen (Dateikopf) |
| H: § 9 Abs 1 „unverzüglich“ | nur die äußerste Grenze modelliert; im Dateikopf, Docstring und Fragetext genannt |
| H: § 23 Glaubhaftmachung | `vergeltungAnnahme` nimmt die Glaubhaftmachung als Eingabe; `ja` nur bei gelungener Glaubhaftmachung (`vergeltung_ja_nur_glaubhaft`) |
| H: § 13 Abs 8, § 17 Abs 5, § 8 Abs 12, § 19 fehlen in „Nicht modelliert“ | ergänzt |
| H: § 8 Abs 11 Erforderlichkeit | Eingabe `verfahrenErforderlich` statt „läuft“ |
| H: § 11 Abs 2 Vorjahresschnitt | Docstring: nur bei wechselnder Zahl |
| F: § 5a Abs 3 EU-Sitz | Eingabe `inEU` = Lieferant oder Käufer; Dateikopf korrigiert |
| F: § 5c Abs 3 und Anhang I Z 6 Satz 2 | Eingabe `ausnahme` in `verbotNach5c` |
| F: Anhang I Z 2 nur verderbliche Erzeugnisse | Eingabe `verderblich`; sonst `offen` |
| F: Lieferzeitraum-Fiktion (ein Monat) | als Lesart umgesetzt (`lieferzeitraumBeginn`, Ende höchstens einen Monat nach Beginn) |
| F: Altverträge vor 1. Mai 2022 | `zahlungZulaessigAbStichtag`: Stichtag ist der Zahlungstag, nicht der Vertragstag; davor `offen` |
| F: Stornierung, Anwendungsbereich ohne Fassung | Stichtag 1. Mai 2022 (`offen` davor); `abschnittAnwendbarAm` mit Z 6 bis 30. Dezember 2025 `offen` |
| S: § 12 Abs 5 (BGBl I 108/2024) | Stichtag 1. September 2024 für § 5 Abs 7, § 8 Abs 7 und Abs 10 (`none` davor); frühere Fassungen nicht abgerufen |
| S: § 8a Abs 1 Z 1 und Z 2 verwechselt | `Grund.transaktion` (Z 1, 90 Tage) und `Grund.herkunft` (Z 2, 30 Tage); Frage und Dateikopf angepasst |
| S: Widerspruch gegen „Bescheid“ | Mitteilung nach § 8 Abs 4; Frage korrigiert; Beschwerde nach § 8 Abs 12 Z 2 als nicht modelliert genannt |
| S: Modultabelle nennt § 9 | entfernt |
| S: § 5 Abs 7 Satz 3 unbestätigter Verdacht | Eingabe `unbestaetigt` (sofort löschen); Frage ergänzt |
| S: § 8 Abs 10 juristische Person | `none` (nicht geregelt), nicht „zulässig“ |
| Q: Antworten „Ja“ bei „Bis wann“ | Antwort nennt jetzt die Unverzüglichkeit |
| Teilweise: Verschiebungsrahmen (Klasse 3) | Dateikopf nennt den AVG-Kalender als Lesart; § 903 ABGB und Art 5 EuFrÜb als offen |
| Nicht geändert: § 0 Anm. zu 1. Jänner 2022 (Klasse 4) | Der Dateikopf sagt, dass der Tag der Kundmachung nicht im abgerufenen Text steht |
