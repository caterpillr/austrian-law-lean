# Semantisches Review vom 11. Dezember 2026: TNG 2011 im Nachtragszweig (Fristlage, Anwendungsbereich, Strafrahmen)

Geprüft nach `AGENTS.md` (Abschnitt 3, besonders 3.2) und `.agents/skills/semantische-pruefung/SKILL.md`. Auf
den TNG-2011-Teil beschränkt: BTVG- und SchBG-Dateien sind nicht Gegenstand dieses Berichts.

Geprüfte Dateien (Diff gegen den Hauptzweig gelesen):

* `AustrianLawLean/TNG/Ruecktritt.lean`: neuer Abschnitt „Kalenderdaten“ (`Fristlage.beginnDatum_toTag`,
  `Fristlage.beginnDatum_gueltig`, `Fristlage.lage_abstaende`, `lage_abstaende_erreicht`, `Fristlage.lage_geordnet`,
  `Fristlage.frist_grenzen`, `frist_grenzen_erreicht`, `Fristlage.mangel_verlaengert_kalender`,
  `Fristlage.offen_nur_bei_beiden_maengeln_kalender`, fünf `example`), Kopf- und Befundpunkte dazu;
* `AustrianLawLean/TNG/Begriffe.lean`: `nutzungsobjekt_noetig`, `ohne_nutzungsobjekt_nicht_erfasst`,
  `aufloesungslage_voreinstellung_offen`, Befundpunkte;
* `AustrianLawLean/TNG/Zahlung.lean`: `hoechststrafe_wortlaut`;
* `AustrianLawLean/Fragen/Teilzeitnutzung.lean`: `frage_hoechstens_380_tage`;
* die TNG-Zeile in `site/module.md`.

## Was geprüft wurde und wie

* **RIS, Wortlaut:** Gegen den RIS-Zugang geprüft (je ein Aufruf pro Norm): § 8 TNG 2011 (Abs 1 bis 3), § 9 TNG 2011
  (Abs 1 und 2), § 2 TNG 2011 (Abs 1 Z 1, 2, 5; Abs 2), § 18 TNG 2011 (Abs 1 „bis zu 1 450 Euro“, Abs 2 „bis zu 7 260 Euro“)
  und § 903 ABGB (Satz 3: Sonntag oder anerkannter Feiertag). Alle Zitate stimmen mit dem Wortlaut überein.
  Nicht im RIS nachgelesen: die Zitate von §§ 6 Abs 4 und 5, 10 Abs 1, 11, 13 und 14 im Kopf von `TNG/Ruecktritt.lean`
  (unverändert gegenüber dem Hauptzweig, im Diff nicht berührt).
* **Fristenablauf-Hemmungsgesetz:** Der RIS-Zugang findet unter dem Titel keinen konsolidierten Eintrag. Der
  RIS-Eintrag `NOR12026753` (BGBl. Nr. 37/1961, „Hemmung des Fristenlaufes durch
  Samstage und den Karfreitag“) trägt den Vermerk „aufgehoben durch BGBl. I Nr. 100/2011“ und das Datum 31.12.2011.
  Die Fundstelle Art 8 des BGBl. I Nr. 100/2011 selbst habe ich nicht gelesen (siehe Befund 1).
* **Lean-Sätze gegen Docstring und Befund:** Richtungen der Ungleichungen (`frist_grenzen`: untere Grenze 14 Tage,
  obere 380 Tage; `mangel_verlaengert`: strikt „später als 14 Tage“), Quantoren (`∀ f` mit den Hypothesen
  `beginnDatum.gueltig` und `2000 ≤ jahr`), Konjunktionen (Frage und `frist_grenzen` nennen beide Lesarten), Randfälle
  (`lage_abstaende_erreicht` mit 89, 92, 365, 366 Tagen) und Beispiele nachgerechnet.
* **Daten nachgerechnet** (Kalenderrechnung ohne Lean): 31. 1. 2027 plus drei Monate = 30. 4. 2027 (89 Tage);
  1. 3. 2027 plus drei Monate = 1. 6. 2027 (92); 1. 3. 2027 bis 1. 3. 2028 = 366 (mit 29. 2. 2028); 10. 7. 2027 plus
  14 Tage = 24. 7. 2027; 10. 7. 2027 bis 24. 7. 2028 = 380 Tage; 10. 7. 2027 plus drei Monate = 10. 10. 2027;
  24. 7. 2027 ist ein Samstag, 25. 7. ein Sonntag, 26. 7. ein Montag; 20. 7. 2027 ist ein Dienstag.
* **Kernlogik (3.2):** Keine neue Wertung mit Voreinstellung außer `.offen` (`Aufloesungslage`, `zumutbareVeraeusserung`,
  `grundAusEigenerSphaere`, `wichtigerGrundSonst`); keine Projektion einer Wertung auf `Bool` in den neuen Sätzen;
  `Fristlage`, `Vertrag.nutzungsobjektPasst` und `Lage` haben keine stillen Bool-Voreinstellungen.
* **Hypothesen erfüllbar:** Für jede Hauptaussage gibt es ein Beispiel (`sofort`, `dokument_spaeter`,
  `frist_grenzen_erreicht`, `lage_abstaende_erreicht`, `zusammentreffen_offen`).
* **Lesarten:** Die Lesart der Tageszählung, der Monatsrechnung, der Reihenfolge „Monate vor Tagen“ und der Verschiebung
  sind im Kopf von `TNG/Ruecktritt.lean` als Lesart gekennzeichnet; die neuen Kalendersätze verweisen darauf.
* **Befund-Stichprobe:** `Befunde` zu „Späteres Nachholen“ (15. 3. 2028 und 24. 10. 2027 in `kumulativ_zusatzmangel_verkuerzt`)
  und zu „Offen nur im Zusammentreffen“ (`zusammentreffen_offen`) stimmen mit den Lean-Sätzen überein.
* **Nicht geprüft:** Bau (`lake`) ausdrücklich nicht gelaufen; `site/befunde.md` zeigte im Abgleich keinen Diff gegen den
  Hauptzweig und wurde deshalb nicht bewertet.

## Gesamturteil: nicht übernehmen, bevor Befund 1 behoben ist

Die neuen Kalendersätze (`Fristlage.lage_abstaende`, `Fristlage.frist_grenzen`, `Fristlage.mangel_verlaengert_kalender`,
`Fristlage.offen_nur_bei_beiden_maengeln_kalender`) sind nach Docstring und Lean-Aussage korrekt. Die Begriffs- und
Strafsätze (`nutzungsobjekt_noetig`, `aufloesungslage_voreinstellung_offen`, `hoechststrafe_wortlaut`) stimmen mit dem
RIS-Wortlaut überein.

Der Befund 1 betrifft jedoch die Rechtsgrundlage für die Samstags- und Karfreitagsregel im Modell. Das Fristenablauf-
Hemmungsgesetz ist nicht mehr in Kraft, und die Lean-Ergebnisse für den 25. und 26. Juli 2027 („offen“ bzw. `none`)
beruhen darauf.

## Befunde

### Klasse 1: falsche Rechtsgrundlage, Ergebnis stützt sich auf ein aufgehobenes Gesetz

**1. Fristenablauf-Hemmungsgesetz als geltendes Recht; Samstag und Karfreitag als Verschiebetage**

* Dateien und Stellen: `AustrianLawLean/TNG/Ruecktritt.lean`, Kopf, Punkt „Ende an einem freien Tag (offen)“ (etwa
  Zeilen 68 bis 75, insbesondere Zeile 71 „nach § 1 Abs 1 des Fristenablauf-Hemmungsgesetzes kommen Samstag und
  Karfreitag hinzu“); Befund „Ende an einem freien Tag (`sofort_grenze`, `werktag_grenze`)“ (Zeilen 127 bis 130, „Samstag,
  Sonntag, Feiertag oder Karfreitag“); Docstring von `moeglichFrei` (Zeilen 245 bis 247, „die Tage, die § 903 Satz 3
  ABGB und § 1 Abs 1 des Fristenablauf-Hemmungsgesetzes nennen“); Docstring von `spaetestesEndeNach` (Zeile 253)
  und `spaetestesEnde` (Zeile 258, „sieben Schritte“ mit Karfreitag).
* Weitere Stellen mit derselben Grundlage: `AustrianLawLean/Fragen/Teilzeitnutzung.lean`, Antwort zu
  `frage_ruecktritt_14_tage` (Zeilen 17 bis 19: „§ 903 Satz 3 ABGB mit dem Fristenablauf-Hemmungsgesetz, sagt das Modell
  nicht“); `AustrianLawLean/TNG/Zahlung.lean`, Docstring von `anzahlung_grenze` (Zeilen 157 bis 159, „das Ende könnte sich
  auf den Montag verschieben“).
* Befund: Der Kopf nennt das Fristenablauf-Hemmungsgesetz als geltende Regel. Der zwischengespeicherte RIS-Eintrag
  NOR12026753 zeigt, dass es durch BGBl. I Nr. 100/2011 aufgehoben ist und nur bis 31.12.2011 galt. Für eine Frist im Jahr
  2027 kann es deshalb nicht herangezogen werden. Der Wortlaut des § 903 Satz 3 ABGB (RIS, geprüft) nennt nur Sonntag und
  anerkannte Feiertage; der Samstag ist ein Werktag.
* Gegenbeispiel: Abschluss am 10. 7. 2027, Samstag 24. 7. 2027 ist der letzte Tag. Nach dem Wortlaut des § 903 Satz 3
  ABGB ist dieser Tag nicht verschoben. Ein Absenden am Sonntag 25. 7. oder Montag 26. 7. wäre danach verspätet.
  Das Modell gibt dagegen für 25. 7. und 26. 7. kein Ergebnis aus (`sofort_grenze`: `rechtzeitig … (tag 2027 7 25) true =
  none` und `(tag 2027 7 26) true = none`; `frage_ruecktritt_14_tage`: `(tag 2027 7 26) true = none`;
  `anzahlung_grenze`: 25. und 26. 7. `.offen`). Ob es für die Rücktrittsfrist des TNG eine andere Sonderregel gibt, habe
  ich nicht geprüft.
* Vorschlag: Samstag und Karfreitag aus `moeglichFrei` nehmen (oder die Funktion auf Sonntag und anerkannte Feiertage
  beschränken), den Hemmungsgesetz-Verweis aus Kopf, Befund, Docstrings und Frage streichen, und die Ergebnisse der
  genannten Sätze neu beweisen (`sofort_grenze`, `frage_ruecktritt_14_tage`, `anzahlung_grenze`, `spaetestesEnde_ostern`,
  `spaetestesEnde`). Ob ein Karfreitag ein „anerkannter Feiertag“ im Sinn des § 903 Satz 3 ABGB ist, ist nicht
  geprüft; das gehört als Lesart oder Issue markiert, nicht als Hemmungsgesetz-Regel. Die Gleichsetzung „anerkannter
  Feiertag“ mit § 7 Abs 2 ARG steht im Kopf ohne Kennzeichnung als Lesart.

### Klasse 2: Behauptung, die der Quelle nicht entspricht; nicht gekennzeichnete Lesart

**2. § 903 Satz 3 ABGB wird als Grundlage für Samstage genannt**

* Dateien und Stellen: `AustrianLawLean/Fragen/Teilzeitnutzung.lean`, Frage zu `frage_hoechstens_380_tage`, Antwort
  (Zeilen 43 bis 45: „Ob sich ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag verschiebt
  (§ 903 Satz 3 ABGB), sagt das Modell nicht“); `AustrianLawLean/TNG/Ruecktritt.lean`, Docstring `moeglichFrei`
  (Zeilen 245 bis 247, „Samstag oder Sonntag … die Tage, die § 903 Satz 3 ABGB … nennen“).
* Befund: § 903 Satz 3 ABGB nennt Sonntag und anerkannte Feiertage (RIS geprüft). Der Samstag steht dort nicht. Die
  Behauptung, § 903 Satz 3 nenne den Samstag, ist deshalb nicht gedeckt. Der Fund hängt an Befund 1; er ist eigens
  aufgeführt, weil die Frage auch dann falsch zitiert, wenn das Hemmungsgesetz einmal wieder zur Debatte stünde.
* Vorschlag: Im Kopf und in der Frage nur „Sonntag oder anerkannter Feiertag“ nach § 903 Satz 3 nennen; Samstag als
  Lesart (Hemmungsgesetz, nicht in Kraft) oder ersatzlos streichen.

### Klasse 3: misleading prose oder fehlende Grenze

Keine Befunde.

### Klasse 4: Unschärfe, kein Fehler im Ergebnis

**3. Beispiel `Fristlage.frist_grenzen`-Umfeld: Obergrenze statt tatsächlichem Ende**

* Datei und Deklaration: `AustrianLawLean/TNG/Ruecktritt.lean`, `example` nach `Fristlage.offen_nur_bei_beiden_maengeln_kalender`
  (nach dem Abschnitt „Kalenderdaten“, Docstring: „Das Ende liegt nicht nach dem 3. August 2028 (20. Juli 2027 plus 380
  Tage)“).
* Befund: Die Aussage stimmt, sie ist aber nur eine Obergrenze. Ohne Informationen endet die Frist nach § 9 Abs 1 Satz 2
  drei Monate und 14 Tage nach dem Beginn, also am 3. 11. 2027. Ein exakter Wert zeigt das Beispiel klarer:
  `endeGetrennt { sofort with dokument := ⟨2027, 7, 20⟩, informationen := none }.lage = tag 2027 11 3` (Rechnung:
  20. 10. 2027 plus 14 Tage).
* Vorschlag: Im Docstring den tatsächlichen Wert nennen oder das Beispiel auf die Gleichung umstellen.

**4. Beispiel `Fristlage.mangel_verlaengert_kalender`: Untergrenze statt tatsächlichem Ende**

* Datei und Deklaration: `AustrianLawLean/TNG/Ruecktritt.lean`, `example` mit `Fristlage.mangel_verlaengert_kalender`
  (Docstring: „das Ende liegt nach dem 24. Juli 2027“).
* Befund: Die Aussage stimmt, das Ende ist aber der 15. 9. 2027 (Informationen am 1. 9. 2027 nachgeholt, § 9 Abs 1 Satz 1:
  Beginn am Tag des Erhalts, plus 14 Tage). Der Lean-Satz `tag 2027 9 15 = endeGetrennt { sofort with informationen :=
  some ⟨2027, 9, 1⟩ }.lage` könnte den Docstring genauer machen.

## Hinweise außerhalb des Umfangs

* `AustrianLawLean/Faelle/Timesharing.lean` (Zeile 29) nennt dieselbe Samstagsfrage („ob sie sich auf den Montag verschiebt,
  entscheidet das Modell nicht“). Die Datei ist nicht Teil dieses Berichts; sie erbt Befund 1 und 2.
* `AustrianLawLean/GlBG/Fristen.lean` stellt das Fristenablauf-Hemmungsgesetz als geltenden Wortlaut dar („steht nicht in den
  konsolidierten Gesetzen“). Der Befund 1 gilt dort gleichermaßen. Für die TNG-Dateien war nur der Verweis wichtig.

## Zählung

Klasse 1: 1 Befund (Befund 1, mit Folgestellen). Klasse 2: 1 Befund (Befund 2). Klasse 3: keiner. Klasse 4: 2 Befunde
(Befund 3 und 4).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Klasse 1) | **Bestätigt, soweit es um die Rechtsgrundlage geht; behoben. Der Vorschlag, Samstag und Karfreitag zu streichen, ist nicht übernommen.** Das Bundesgesetz BGBl. Nr. 37/1961 ist nach BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2 und Abs 2 Z 2 mit Ablauf des 31. 12. 2011 aufgehoben (Bundesgesetzblatt im RIS gelesen). Die Tage gehen aber nicht verloren: Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983 (`NOR12010626`, Wortlaut in `PStG/Anzeige.lean`), verlängert eine Frist, deren letzter Tag auf einen „Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird“, fällt; Österreich hat bei der Ratifikation auch den Karfreitag als Feiertag notifiziert (RIS, Gesetzesnummer 10000765). OGH 6 Ob 138/18i nennt das Übereinkommen unmittelbar anwendbar. Ob Art 5 die Rücktrittsfrist des TNG 2011 erfasst, ist nicht entschieden; deshalb bleibt das Modell bei `offen` (`Stand.offen`, `rechtzeitig` gibt `none`) für die Tage bis zum ersten Werktag, und das Gegenbeispiel (Absenden am 26. 7. 2027 „verspätet“) wäre eine Festlegung, die keine Quelle trägt. Geändert: Kopf von `TNG/Ruecktritt.lean` (Punkt „Ende an einem freien Tag“: Art 5 als Grundlage, das Gesetz von 1961 als aufgehoben, Karfreitag seit BGBl. I Nr. 22/2019 kein Feiertag nach dem ARG, `ARG.Feiertage.karfreitag_kein_feiertag`), Docstrings von `TNG.Ruecktritt.moeglichFrei` und `TNG.Ruecktritt.spaetestesEndeNach`, Antwort zu `frage_ruecktritt_14_tage`; eine Zeile in `CORRECTIONS.md`. Kein Satz und keine Definition ändern sich (die Menge der Tage ist dieselbe). Die Gleichsetzung „anerkannter Feiertag“ mit den Feiertagen des § 7 Abs 2 ARG ist unverändert aus dem bestehenden Modul übernommen (ebenso `ABGB/VerjaehrungHemmung.lean`) und nicht Gegenstand dieses Beitrags; für das Ergebnis zählt sie nicht, weil die Tage ohnehin offen bleiben. Außerhalb dieses Beitrags: dieselbe Aussage über das Gesetz von 1961 steht in `GlBG/Fristen.lean`. |
| 2 (Klasse 2) | Behoben. Die Antwort zu `frage_hoechstens_380_tage` sagt jetzt, dass § 903 Satz 3 ABGB Sonntag und anerkannten Feiertag nennt und Art 5 des Übereinkommens auch den Samstag; der Docstring von `moeglichFrei` nennt § 903 Satz 3 ABGB und Art 5 mit den notifizierten Feiertagen. Ebenso der Kopf von `TNG/Zahlung.lean` (Verschiebung „nach § 903 Satz 3 ABGB oder Art 5 des Fristenübereinkommens nicht entschieden“). |
| 3 (Klasse 4) | Übernommen: Unter dem Beispiel steht ein zweites mit dem genauen Ende (3. November 2027, beide Lesarten, `decide`); der Docstring des ersten verweist darauf. |
| 4 (Klasse 4) | Übernommen: zweites Beispiel mit dem genauen Ende (15. September 2027, beide Lesarten, `decide`). |
| Hinweis `Faelle/Timesharing.lean` | Keine Änderung: Die Stelle nennt keine Rechtsgrundlage, nur dass das Modell die Verschiebung nicht entscheidet; das bleibt richtig. |

