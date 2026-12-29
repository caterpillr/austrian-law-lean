# Unabhängiges Review: SUG und ÜHG (29. Dezember 2026)

Geprüft: `AustrianLawLean/SUG/Anspruch.lean`, `SUG/Leistung.lean`, `UeberbrG/Anspruch.lean`,
`Fragen/UebergangArbeitslosigkeitPension.lean` (keine Datei geändert).
`tools/zitate.py` über die drei Module: OK. Gebaut wurde nicht (im Baum läuft ein Build); die Gegenbeispiele sind aus den
Definitionen von Hand gerechnet.

## Klasse 1 (falsches Rechtsergebnis)

1. **§ 21a AlVG: Monatsbetrag statt Tagesbetrag.** `SUG/Leistung`, `anrechnung`, Fall `.voruebergehend`.
   § 21a Abs 1 AlVG (`NOR40053737`) rechnet nur „auf das an den verbleibenden Anspruchstagen gebührende Arbeitslosengeld“ an;
   nach Abs 3 ist der **tägliche** Betrag 90 vH des Rests, geteilt durch die Zahl der Tage im Kalendermonat. Das Modell gibt
   die ganzen 90 vH als „anzurechnenden Betrag eines Kalendermonats“ aus und zieht damit zu viel ab.
   Beispiel: April, 100 € über der Grenze, 20 verbleibende Anspruchstage: richtig 90 € / 30 × 20 = 60 €, Modell 90 €.
   Fix: `AlVG.Leistungshoehe.anrechnungTag` verwenden (gibt es schon) und mit den verbleibenden Anspruchstagen
   malnehmen (neue Eingaben Jahr, Monat, Tage; Ergebnis als Bruch); Beispiele und Doc-Kommentar anpassen.
2. **Beginn vor Erfüllung der Voraussetzungen.** `SUG/Anspruch`, `beginn`: Ohne Rückwirkung kommt immer `antragstag`
   zurück, auch wenn er vor `seit` liegt. `beginn (d 2024 3 1) (d 2024 2 1) false false false = d 2024 2 1`, obwohl die
   Voraussetzungen (§ 1) erst ab 1. März erfüllt sind (Antrag vor Ende des Dienstverhältnisses ist der normale Fall).
   `laeuftAm` übernimmt diesen Tag. Fix: vorne `if lt antragstag seit then seit` (als Lesart nennen) oder `Option`/`none`;
   Beispiel dazu.
3. **ÜHG: § 22 AlVG und Verfügbarkeit fehlen.** `UeberbrG/Anspruch`, `anspruch`. § 2 Abs 1 ÜHG wendet das AlVG ab § 7 an.
   Nach § 22 Abs 1 AlVG (`NOR40144548`) hat keinen Anspruch, wer die Voraussetzungen einer Alterspension erfüllt oder eine
   Altersleistung bzw. einen Ruhegenuss bezieht; § 7 Abs 1 verlangt, der Vermittlung zur Verfügung zu stehen. Keines ist
   Eingabe oder unter „Nicht modelliert“ genannt (`ruhebezug` deckt nur den Bezug aus dem Ausscheiden, nicht die erfüllte
   Anspruchsvoraussetzung). Wer die Alterspension beanspruchen könnte, bekommt `.zuGewaehren`.
   Fix: Feld `alterspensionOderNichtVerfuegbar : Wertung` (in die `und`-Kette, verneint), Beispiele, Lesart im Kopf; die
   Antwort von `frage_ueberbrueckung` ergänzen. (§ 7 AlVG Abs 3 habe ich nicht nachgelesen; vorher lesen.)

## Klasse 2 (irreführend)

4. **Falscher Stichtag in `laeuftAm`.** Beginn vor 2011 ergibt `offen`, begründet mit Art. V Abs 22. Abs 22 sagt aber:
   § 4 Abs 1 neu gilt für Anfallstage „nach dem 31. Dezember **2009**“. 2011 ist der Stichtag des § 1 (Abs 25), den die
   Funktion laut Doc-Kommentar gar nicht prüft. `laeuftAm (d 2010 3 1) none none (d 2010 4 1)` = `offen`, nach Wortlaut `ja`.
   Fix: eigene Konstante `geltungsbeginn2010` (1. 1. 2010) in `laeuftAm`, Beispiele 31. 12. 2009 (`offen`) und 1. 1. 2010.
5. **„Keine Entscheidung … gelesen; die Trefferlisten stehen in `SUG/Anspruch`“** (`SUG/Leistung`, Kopf): Dort stehen nur
   Abfragen zu §§ 1 und 4. Zu § 5 gibt es bei der Justiz drei Rechtssätze (Abfrage „SUG §5“, 29. 12. 2026), darunter zwei
   zur modellierten Anrechnung:
   * RS0109688 (10ObS75/98x): § 292 ASVG ist auf § 5 Abs 2 und 3 analog anzuwenden; alle anderen Einkünfte in Geld oder
     Geldeswert sind anzurechnen (Fall: Aufwandsentschädigung eines Gemeinderats, also angerechnet, obwohl sie nach
     RS0086758 den Anspruch nicht hindert).
   * RS0072837 (10ObS12/88): § 292 Abs 8 ASVG (bzw. § 149 Abs 7 GSVG, § 140 Abs 7 BSVG) ist beim anzurechnenden Einkommen
     immer anzuwenden (pauschaliertes Einkommen; § 292 Abs 8 nicht nachgelesen).
   * RS0050739 (Rückforderung, § 25 AlVG): nichts Modelliertes.
   Fix: Abschnitt „Rechtsprechung“ in `SUG/Leistung` mit beiden Rechtssätzen; bei `anrechnung` nennen, dass ein nach § 292
   Abs 8 ASVG anzusetzendes Einkommen in `cent` enthalten sein muss. In `SUG/Anspruch` ergänzen: Justiz „SUG §4“ 0 Treffer
   (selbst abgefragt; ebenso „SUG §13“ 0).
6. **`frage_ueberbrueckung_sonst`**: „Steht nach dem ÜHG fest, dass ich nichts bekomme? Offen“. Ein privater Arbeitnehmer
   hat nach dem ÜHG keinen Anspruch; „offen“ weckt eine falsche Erwartung. Fix: „Das ÜHG nennt Ihren Dienstgeber nicht und
   gibt daraus nichts; ob anderes Recht (AlVG, Landesrecht) etwas gibt, prüft das Modell nicht.“

## Klasse 3 (fehlende Bedingung, Unschärfe)

7. `SUG/Anspruch`, `anspruch`: Antrag vor 2011 ergibt auch dann `offen`, wenn eine Voraussetzung fehlt, die schon die alte
   Fassung `NOR40059378` verlangt (arbeitsfähig, arbeitswillig, arbeitslos, Wartezeit; „feststehend schlägt offen“).
   Fix: diese Prüfung vor den Fassungszweig ziehen (Z 2 vorher gegen die alte Fassung vergleichen) oder im Kopf begründen.
8. `frage_zurechnung` / `anwartschaftsZeit`: Die 100 früheren Tage zählen für die Anwartschaft nur, soweit sie in die
   Rahmenfrist des § 14 AlVG fallen (§ 2 Abs 1 ÜHG; § 14 hier nicht nachgelesen). Fix: im Doc-Kommentar und in der Antwort
   „innerhalb der Rahmenfrist“ vorbehalten.

## Klasse 4

9. `nachAbzug`-Beispiel „1 000 Euro, 5,10 vH: 889 Euro“: Der Pensionistensatz (§ 73 Abs 1 ASVG, `NOR40269463`, ab
   1. 6. 2025) ist 6 vH; § 7 Abs 3 SUG verweist darauf. Fix: `nachAbzug 100000 600 = 88000 * 10000`.
10. `abzuege_hoechstens_brutto`: „zehren die Leistung nie auf“ stimmt bei genau 94 vH nicht (Rest 0). Fix: „übersteigen
    die Leistung nie“.
11. `frage_ueberbrueckung`: Satz verstümmelt („… für Arbeitslosengeld bin nicht gesperrt“). Fix: „… für Arbeitslosengeld,
    bin nicht gesperrt …“.
12. `frage_erweitert`: „Antwort: Offen: … Ermessen“, der Satz beweist `.ermessen` (nicht `.offen`). Fix: „Ermessen“.
13. `vorschuss_ohne_wartezeit` ist `rfl`; im Doc-Kommentar „ausgewiesen“ nennen.

## Eigener Durchgang vor dem Modell (Grenztage)

| Fall | Eigene Antwort | Modell |
|---|---|---|
| Geburt 2. 7. 1970, Ende und Antrag 2. 1. 2024 | ja | ja |
| Ende 2023, Antrag 2024 an der Grenze | offen | offen |
| Antrag 31. 12. 2010 / 31. 12. 2035 / 1. 1. 2036 | alte Fassung / möglich / nein | offen / möglich / nein |
| Voraussetzungen ab Samstag, Meldung Montag | rückwirkend ab Samstag | gleich |
| Antrag vor Erfüllung der Voraussetzungen | erst ab Erfüllung | ab Antrag (Nr. 2) |
| Leistung ab März 2010, April 2010 | § 4 Abs 1 neu gilt | offen (Nr. 4) |
| Vorübergehende Beschäftigung | Tagesbetrag × Resttage | ganzer Monatsbetrag (Nr. 1) |
| Sonderzahlung mit Lücken | aliquot strittig | beide Lesarten |
| ÜHG, Alterspension beanspruchbar | nein | zu gewähren (Nr. 3) |
| ÜHG, privater Dienstgeber | kein Anspruch nach ÜHG | nicht geregelt (Nr. 6) |

## „Ohne Wirkung“ nachgelesen

§ 15 SUG (Gleichstellung des Wegfalls in der Pensionsversicherung), § 12 SUG (Kostenersatz), § 4 ÜHG (Krankenversicherung
als Folge des Bezugs): Die Einstufung „keine Wirkung auf den Anspruch“ trägt.

## Abgleich mit reviews/2026-12-28-uebergang-arbeitslosigkeit-pension.md (erst danach gelesen)

Nr. 1 und 4 oben sind Fehler in Behebungen des früheren Reviews (dort Nr. 2 und 11: neuer Fall `voruebergehend` rechnet den
Monatsbetrag; „vor 2011“ statt „vor 2010“). Nr. 3 ergänzt dessen Nr. 9 (nur §§ 9 bis 11, 16). Nr. 2, 5, 6, 7 sind neu.

## Erledigung

| Nr. | Was getan wurde |
| --- | --- |
| 1 | Behoben: `anrechnungVoruebergehend` rechnet den Tagesbetrag (`AlVG.Leistungshoehe.anrechnungTag`) mal verbleibende Anspruchstage; der Fall ist aus `anrechnung` entfernt. |
| 2 | Behoben: `beginn` gibt nie einen Tag vor `seit` zurück (als Lesart genannt), mit Beispiel. |
| 3 | Behoben: neue Wertungen `kannUndDarfAufnehmen` (§ 7 Abs 2 und 3 AlVG) und `altersleistung` (§ 22 AlVG), mit Beispielen; Kopf und Frage ergänzt. |
| 4 | Behoben: eigene Konstante `geltungsbeginn2010` in `laeuftAm`, Beispiele an beiden Seiten. |
| 5 | Behoben: RS0109688 und RS0072837 in `SUG/Leistung`, § 292 Abs 8 ASVG bei `anrechnung`; Abfragen zu §§ 4 und 13 in `SUG/Anspruch`. |
| 6 | Behoben: Antwort der Frage umformuliert. |
| 7 | Im Kopf begründet: Frühere Fassungen und Übergangsfälle sind nicht durchgeprüft, darum bleibt `offen`. |
| 8 | Behoben: Vorbehalt der Rahmenfrist (§ 14 AlVG) bei `anwartschaftsZeit` und in der Frage. |
| 9 | Behoben: Beispiel mit 6 vH. |
| 10 | Behoben: „übersteigen die Leistung nie“. |
| 11 | Behoben. |
| 12 | Behoben: Antwort nennt das Ermessen. |
| 13 | Behoben: als ausgewiesen gekennzeichnet. |
