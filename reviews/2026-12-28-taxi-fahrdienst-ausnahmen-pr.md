# Review vor dem PR: Taxi-Betriebsordnungen Salzburg, Tirol, Oberösterreich, Niederösterreich (Fahrdienst)

Geprüft: `AustrianLawLean/{TaxiSbg,TaxiTirol,TaxiOOe,TaxiNOe}/Fahrdienst.lean` und `AustrianLawLean/Fragen/TaxiFahrdienst.lean`, besonders die
nach dem ersten Review ergänzten Teile (Geltungsbeginn, Stichtag Tirol, Parameternamen, Rechtsprechung). Verfahren: zuerst die Gesetzestexte
(RIS, Fassung 27. Dezember 2026), die Fragen ohne Antworten und die Signaturen, dann der Code; danach die gespeicherten früheren Fassungen,
die Trefferlisten vom 28. Dezember und das frühere Review. Keine neuen RIS-Abfragen, kein Bau.

Ohne Befund: die wörtlichen Zitate der vier Module (jedes mit dem Normtext verglichen), die Grenzen 60/61 Minuten, 3000/3001, 31. Dezember 2023
und 2025, Jahrestag und Vierjahrestag in Sbg § 14, die Stichtage 1. April 2023, 1. März 2022, 15. Mai 2021, die Tafelmaße.

## Klasse 1: falsches Ergebnis oder falsche Behauptung

1. **Abschnitt `## Rechtsprechung` aller vier Module (TaxiSbg Z. 38, TaxiTirol Z. 40, TaxiOOe Z. 37, TaxiNOe Z. 34): „Unter den
   Trefferlisten … ist keine Entscheidung zu den hier modellierten Bestimmungen gefunden worden“ trifft für Salzburg und Tirol nicht zu.** Die
   gespeicherten Trefferlisten enthalten nach ihren Kurzangaben unter anderem: LVwG Salzburg LVwG-2/96/6-2015 (6. 8. 2015, „Rauchen im Taxi
   eines verlässlichen Berufskraftfahrers …“; § 3), LVwG Tirol LVwG-2022/27/1053-1 (28. 4. 2022, „Bargeldlose Bezahlung, Taxi“; § 3 Abs 6),
   LVwG-2017/41/0471-2 (22. 8. 2017, „… Umherfahren“) und LVwG-2014/17/2389-5 (11. 8. 2015, „Umherfahren mit eingeschalteter Taxileuchte …“;
   § 2 Abs 7, teils zur Vorgängerverordnung). Die Volltexte sind nicht gelesen. Vorschlag: den Satz streichen und je Land diese Treffer als
   „gefunden, nicht gelesen“ nennen; für OÖ und NÖ höchstens „in den Kurzangaben der Trefferlisten nichts Einschlägiges gesehen“.

## Klasse 2: fehlende Bedingung, zu sicher oder irreführend

2. **`Fragen.TaxiFahrdienst.frage_sbg_begutachtung` (Z. 30): „Ja“ aus einer einzigen notwendigen Bedingung.** § 14 Abs 1: „dürfen nur
   Kraftfahrzeuge verwendet werden, deren … Begutachtung … nicht länger als ein Jahr zurückliegt“. Ist die Erstzulassung länger als vier Jahre
   her, braucht es daneben die jährliche Begutachtung nach Abs 3 auf §§ 2 und 15 bis 24; auch §§ 2, 15 und 19 müssen erfüllt sein.
   `pruefungAktuellSbg` sagt das im Docstring, die Antwort nicht (Fund 9 des früheren Reviews ist in der Frage nicht erledigt). Vorschlag:
   „Die Jahresfrist des § 14 Abs 1 ist am 1. März 2026 noch gewahrt, am 2. März nicht mehr. Ob Sie das Taxi verwenden dürfen, hängt auch an den
   übrigen Anforderungen.“
3. **`frage_sbg_euro` (Z. 38): „war schon vor Juli 2019 zugelassen“ genügt nicht.** § 2 Abs 6 Z 1: „bereits vor dem … Zeitpunkt als Taxi,
   Mietwagen oder Gästewagen … zum Verkehr zugelassen“. Ein damals privat zugelassenes Auto braucht Euro 6; die Antwort „Ja“ (Euro 5) wäre
   falsch. Vorschlag: in die Frage „als Taxi, Mietwagen oder Gästewagen zugelassen“.
4. **`frage_tirol_hund` (Z. 57): „Muss mich das Taxi mitnehmen? Ja.“** § 12 Abs 3 ordnet die Beförderung des Hundes an. Die Beförderungspflicht
   selbst besteht nach § 10 Abs 1 nur für Fahrten ab der Standortgemeinde und nach Abs 2 nicht, wenn der Auftrag rechtswidrig oder dem Lenker
   nicht zumutbar wäre (Sicherheit, Hygiene, Gesundheit). Vorschlag: „Wegen des Hundes darf das Taxi Sie nicht abweisen: er ist mitzubefördern.
   Die allgemeinen Grenzen der Beförderungspflicht (§ 10) bleiben.“
5. **`TaxiTirol.mitfahrtZulaessig` (Z. 132), `TaxiSbg.mitbefoerderungErlaubt` (Z. 275), `TaxiNOe.mitbefoerderungErlaubt` (Z. 187),
   `TaxiOOe.mitfahrerZulaessig` (Z. 159): „zulässig“ aus der Zustimmung allein.** Die Texte sagen „dürfen … nur mit Zustimmung … mitbefördert
   werden“: ohne Zustimmung nein, mit ihr nicht schon ja (Sitzplatzverbot für Tiere, Ausschlussgründe wie bissiger Hund ohne Maulkorb, Sbg § 8
   Z 2). Vorschlag: `Option Bool` mit `some false` ohne Zustimmung und `none` mit ihr, oder Namen und Docstring auf „Zustimmungserfordernis
   erfüllt“ beschränken.

## Klasse 3: nicht mitbewiesen, Lücken

6. **Antworten sagen mehr als die Sätze.** `frage_sbg_essen`: „ebenso das Rauchen“ fehlt im Satz. `frage_sbg_euro`: „seit Juli 2021“ ist nicht
   bewiesen (nur 27. 12. 2026; die Funktion gibt vor April 2023 `none`). `frage_tirol_konzert`: „und demselben Bezirk“ fehlt (`.selberBezirk`).
   `frage_tirol_hund`: Maulkorb und Leine stehen weder im Satz noch in einer Funktion. `frage_ooe_hund`: die Assistenzhund-Ausnahme fehlt
   (`tierAufSitzplatz false true true = true`). Vorschlag: Konjunkte ergänzen oder Text kürzen.
7. **`TaxiSbg`, erster Befund (Z. 45) und `klima_auch_bestand` (Z. 103):** „Auch der Altbestand braucht seit Juli 2021 …“. Die Funktion hat
   keine Fahrzeug-Eingabe, und der Satz beginnt 2023; er beweist weder etwas über den Altbestand noch über 2021. Vorschlag: „im modellierten
   Zeitraum (seit April 2023) ohne Unterschied für den Bestand“ und „seit Juli 2021“ als Lesen von Abs 7 kennzeichnen.
8. **`TaxiTirol.hoechststrafeEuro` (Z. 243), Stichtag 2025:** Die Fassung 2024/2025 des § 21 Abs 2 lit c drohte dieselbe Strafe für die nicht
   mitgeführte Ausnahmegenehmigung nach § 3 Abs 8 oder 9 an. Für diesen Fall ergibt `.andere` mit Stichtag 2025 `none`, was der Docstring als
   „§ 21 Abs 2 gibt für diesen Fall keinen Rahmen“ liest. Der Dateikopf sagt es, der Docstring nicht. Vorschlag: Stichtaggrenze für diese Funktion
   auf 1. Jänner 2026 (Inkrafttreten der gelesenen Fassung) oder den Vorbehalt in den Docstring.
9. **Sbg § 9 (`tierAufSitzplatzSbg`, Z. 158):** Dokumentnummer `LSB40021112` fehlt im Dateikopf und in `stand/`; die Norm wird damit nicht auf
   Änderungen überwacht.
10. **`TaxiSbg.Betrieb`, `## Nicht modelliert`, führt weiter §§ als nicht modelliert, die jetzt in `Fahrdienst` stehen** (Fund 14 des früheren
    Reviews, offen gelassen). Vor dem PR auf die neuen Module verweisen.

## Klasse 4: Text

11. `TaxiTirol/Fahrdienst.lean` importiert `Grundlagen.Datum` zweimal (Z. 1 und 3).
12. `TaxiOOe.euro6BeiNeuzulassung` (Z. 87): „frühere Fassung nicht gelesen“ widerspricht dem Abschnitt „Geltungsbeginn“, der die Fassung 2022
    bis 2023 beschreibt.
13. Modultabellen: OÖ nennt § 7, der unter „Nicht modelliert“ steht; Tirol nennt § 17 nicht, obwohl `ausserDienstKennzeichnung` ihn abbildet.
14. NÖ: Dass „Inkrafttreten dieser Verordnung“ in § 4 Z 5 den 1. März 2022 meint (nicht die Stammfassung), steht nicht unter den Lesarten.
15. „keine Rechtsprechung“ und „Geltungsbeginn“ sind eigene Wörter in „…“; Hausstil ist ‚…‘.
16. Ohne Satz oder Beispiel: `preisUnaufgefordert`, `bekleidungZulaessig`, `auftragUebernehmbar` (OÖ), `ausserDienstKennzeichnung` (Tirol),
    `kuerzesterWegPflicht`, `belegPflicht`, `ankuendigungZulaessig` (Sbg).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Die Abschnitte ‚Rechtsprechung‘ nennen die Treffer zu Salzburg und Tirol als gefunden und nicht gelesen; zu OÖ und NÖ steht, dass nur die Kurzangaben gesehen wurden. |
| 2, 3, 4, 6 | Antworten und Sätze in `Fragen/TaxiFahrdienst` angeglichen. |
| 5 | `mitfahrtZulaessig`, `mitbefoerderungErlaubt` (Sbg, NÖ), `mitfahrerZulaessig`: fehlende Zustimmung ergibt `some false`, sonst `none`. |
| 7 | Befund zur Klimaanlage nennt den Prüfzeitraum ab 1. April 2023. |
| 8 | Vorbehalt zu 2025 im Doc-Kommentar von `hoechststrafeEuro`. |
| 9 | Die Funktion zu § 9 der Salzburger Verordnung ist entfernt; § 9 steht unter ‚Nicht modelliert‘. |
| 10 | Die vier Module `Betrieb` verweisen unter ‚Nicht modelliert‘ auf `Fahrdienst`. |
| 11 bis 15 | Berichtigt. |
| 16 | Beispiele ergänzt. |

## Nachtrag aus der Schlussdurchsicht

* Tirol, `gewinnenZulaessig`: Wer verbotenerweise umherfährt und angehalten wird, ergab `some false`. § 2 Abs 7 Satz 2 (‚jedoch‘)
  lässt offen, ob die Aufnahme dann erlaubt ist; jetzt `none`.
* Fragen: Konzert in Tirol mit ‚gleichzeitig‘ und ‚oder‘ wie im Text; Bestand in Niederösterreich nennt die Lesart zum Stichtag.
