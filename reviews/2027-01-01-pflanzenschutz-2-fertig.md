# Review Weinbau (Kärnten, Niederösterreich, Burgenland) und Pflanzenschutzgeräte (Salzburg)

Nur gelesen, nichts gebaut. Grenztage aus dem Gesetzestext nachgerechnet, dann mit dem Modell verglichen. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 2, K2: 8, K3: 4, K4: 6**

## K1 (falsches Rechtsergebnis)

### K1-1 Nicht genutzte Genehmigung: die Verordnung (EU) 2026/471 fehlt
`NOeWeinbauG/Weinbau.lean`: `nichtInanspruchnahmeStrafbar`, `hoechststrafeJeHektarEuro`, `krankheit_befreit_nicht`; `KrntKWG2020/Weinbau.lean`: `nichtInanspruchnahmeStrafbar`, `hoechststrafeAchtzigProzentCent`; Frage `frage_noe_krankheit`; Befund im Modulkopf und in `site/beitraege/befunde/APneu.md`.

Die Verordnung (EU) 2026/471 vom 24. Februar 2026 (CELEX `32026R0471`, in Kraft am zwanzigsten Tag nach der Kundmachung) fasst Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013 neu. Sie gilt unmittelbar und geht dem Landesrecht vor.

* Wiederbepflanzung: „Gegen Erzeuger, die eine gemäß Artikel 66 erteilte Genehmigung während der Gültigkeitsdauer dieser Genehmigung nicht in Anspruch genommen haben, werden keine Verwaltungssanktionen gemäß Artikel 90a Absatz 4 verhängt.“ Das gilt nach dem vorangehenden Satz für Genehmigungen, die ab dem 18. März 2026 erteilt werden oder an diesem Tag gültig sind. Das Modell gibt dafür `ja` und bis 250 Euro je Hektar.
* Neuauspflanzung und Umwandlung, vor dem 1. Jänner 2025 erteilt: keine Sanktion, wenn der Behörde vor Ablauf und spätestens bis 31. Dezember 2026 mitgeteilt wurde, dass die Genehmigung nicht genutzt wird.
* Höhere Gewalt: Die Behörde kann „auf begründeten Antrag“ von der Sanktion absehen, wenn ein Fall des Art 3 Abs 1 der Verordnung (EU) 2021/2116 vorliegt. Dazu zählt lit f, „länger andauernde Berufsunfähigkeit des Begünstigten“.

Die Antwort „Nein“ auf die Frage, ob lange Krankheit vor der Strafe schützt, hält damit nicht. § 14 Abs 7 NÖ („Krankheit … keinen Fall höherer Gewalt“) steht dazu in Spannung.

Vorschlag: Bei Wiederbepflanzung `nein` (mit Stichtag), bei Neuauspflanzung eine Eingabe für die Mitteilung, bei längerer Krankheit `offen`. Die Frage mit „Das ist offen“ beantworten, eine Spannung (Unionsrecht) eintragen und den Befund anpassen. In Kärnten braucht die Funktion dafür die Art der Genehmigung. Der Text der Verordnung ist vor dem Einbau nochmals zu lesen. Auch § 3 Abs 6 K-WG 2020 (drei Jahre ab Erteilung, nicht gerechnet) weicht von der neuen Gültigkeitsdauer ab.

### K1-2 `versuchsRodungVersaeumt` (NÖ) ohne Versuchsergebnis
§ 10 Abs 8: „**Bei negativem Versuchsergebnis** sind die Pflanzungen innerhalb von zwei Monaten nach Abschluss des Versuches zu roden.“ Die Funktion hat keine Eingabe dafür. Nach positivem Ergebnis liefert sie nach zwei Monaten ohne Rodung `some ja` (versäumt). Nur der Docstring nennt die Voraussetzung.

Vorschlag: Eingabe `negativ : Wertung`, Beispiel `nein → nein`. § 9 Abs 4 und § 14 Abs 3 Z 3 ändern daran nichts.

## K2 (irreführende Aussage oder Lesart)

### K2-1 Salzburg, Frage zur Prüfung innerhalb von vier Monaten
`frage_sbg_vier_monate_alter_termin`, `naechsterBeginn`. § 4 Abs 1 gilt „vorbehaltlich Abs 3“, und nach § 4 Abs 3 Satz 2 „beginnt mit dem Tag der neuerlichen Überprüfung ein neues Überprüfungsintervall“. Bei einer angeordneten Prüfung am 20. März geht die Restzeit also verloren. Die Antwort „Nein“ und der Docstring von `naechsterBeginn` sagen davon nichts. Beide setzen außerdem ein positives Prüfergebnis voraus.

Vorschlag: „Nein, wenn die Prüfung nicht von der Landesregierung angeordnet wurde und das Gerät besteht“; dieselbe Annahme in den Docstring.

### K2-2 Kärnten, Beginn der Meldestrafe
`meldeStrafeGiltAm`, Abschnitt „Geltungsbeginn“, `@nicht-modelliert …/abs1/z1`. § 16 Abs 2 verschiebt nur „§ 14 Abs. 1 Z 1 **iVm § 11 Abs. 2 oder 3** sowie § 14 Abs. 1 Z 2“. Die Meldepflicht nach § 7 Abs 4 unter Z 1 gilt seit dem 15. Dezember 2020. Der Kopf sagt dagegen, die Meldestrafe des § 14 Abs 1 Z 1 gelte erst ab 1. Jänner 2021.

Vorschlag: Kopf, Vermerk und Docstring auf § 11 Abs 2 oder 3 einschränken und § 7 Abs 4 ausdrücklich ausnehmen; auch Z 2 nennen.

### K2-3 Kärnten, `strafrahmenAuspflanzungCent`
Docstring: „Strafrahmen für unzulässig ausgepflanzte Fläche“. § 14 Abs 3 erfasst nur nicht klassifizierte Rebsorten (unzulässig oder ohne Bewilligung) und Rebvermehrungsgut ohne Bewilligung. Eine Neuauspflanzung ohne Genehmigung nach § 3 fällt nicht darunter (dafür § 13 Z 1 und § 14 Abs 4).

Vorschlag: Die beiden Tatbestände im Docstring nennen.

### K2-4 Kärnten, Frage zum 16. Februar
`frage_krnt_antrag_16_februar`. „Genehmigung für neue Weinreben“ kann auch eine Wiederbepflanzung sein. Diese ist nach § 4 Abs 3 nicht an das Fenster gebunden (bis Ende des zweiten folgenden Weinwirtschaftsjahres). Das „Nein“ gilt dafür nicht.

Vorschlag: In der Frage „für eine Neuauspflanzung (nicht als Ersatz gerodeter Reben)“.

### K2-5 Salzburg, Kopf zum Übergang widerspricht dem Code
Lesart „Übergang (§ 13 Abs 3)“: Ohne Bestätigung falle die Prüfung unter keine Regel (`none`, nicht „ungültig“). `uebergangsPruefung d nein` liefert bis 31. März 2017 aber `some nein`. `none` kommt nur bei späterem Datum.

Vorschlag: Kopf an den Code anpassen oder `some nein` ändern.

### K2-6 Salzburg, Lesart „Jahrestag“
Der Kopf sagt, die Gegenlesart würde „nur diesen einen Tag anders behandeln“. Das stimmt nicht: Bei einer Prüfung am 1. März 2024 endet das Intervall dann am 28. Februar 2027. Die Plakette liefe nach § 6 Abs 6 Z 1 bis 30. April statt bis 31. Mai. Auch das Vier-Monats-Fenster verschiebt sich.

Vorschlag: Satz berichtigen; für Prüfungen am Monatsersten `offen` erwägen.

### K2-7 Burgenland, `volles_kontingent_sperrt`
Docstring: „Ein Abschuss ist bei erfülltem Kontingent von 500 nie erlaubt, auch wenn alle anderen Voraussetzungen vorliegen.“ Bewiesen ist nur `kontingentFrei b h = false`, nichts über `abschussErlaubt`.

Vorschlag: Den Satz über `abschussErlaubt` formulieren oder den Docstring kürzen.

### K2-8 NÖ, Kopf zum Frühjahr 2020
„die Funktionen mit Fristen aus einer Anzeige geben … `offen`“. Das tut nur `beginnErlaubt`, nicht `anzeigeFruehGenug`.

Vorschlag: Nur `beginnErlaubt` nennen.

## K3 (Lücke)

* **`einsatzWertung` (Salzburg):** § 7 Abs 3 macht aus der Ungültigerklärung nach § 4 Abs 3 bei gleichwertigen Bescheinigungen ein Einsatzverbot im Land. Es gibt keine Eingabe dafür; ein verbotenes Gerät mit fremder Plakette ergibt `some ja` („steht nicht entgegen“). Vorschlag: Feld `einsatzVerboten : Wertung`.
* **`abschussErlaubt` (Burgenland):** § 11 Abs 1 Satz 1 („Der Abschuss von Staren während der Brut- und Aufzuchtzeit ist verboten.“) ist weder Eingabe noch ausgewiesene Annahme. Der Satz im Docstring dazu ist unverständlich. Vorschlag: Eingabe `ausserhalbBrutzeit : Wertung` oder die Lesart (ab 15. Juli ist die Brutzeit vorbei) ausdrücklich nennen.
* **`vertreibungErlaubt` (Burgenland):** § 3 Abs 1 und § 5 Abs 1 regeln gemeinsame Maßnahmen der Gemeinde. Dass die Gemeinde sie durchführt, ist keine Eingabe. Vorschlag: im Docstring als Annahme nennen.
* **Vollständigkeitsliste des Pakets:** Als „ohne Wirkung“ geführt sind auch § 12 NÖ (Abs 3 ist die Pflicht, an der § 14 Abs 2 hängt), § 8 K-WG (Rodungspflicht in Abs 3, Rodungsgrund nach § 13 Z 4) und § 4 Abs 3 Salzburg (ändert das Ergebnis, siehe K2-1).

## K4 (Text)

* `gemeindenHueter`: Gegenüber Z 2 fehlt auch Eisenstadt; der Docstring nennt nur Tobaj. Die Liste selbst stimmt.
* Die Köpfe sagen, die Funktionen mit Datum gäben vor Inkrafttreten `none`. Das trifft nicht zu für `imVertreibungsZeitraum`, `imAbschussZeitraum`, `kontrolleInDreiTagen` (Burgenland), `auftragsFristZulaessig` (NÖ), `plaketteWirkt` und `gleichwertigWirkt` (Salzburg).
* `beginnErlaubt`: Der Docstring nennt den „Tag eines untersagenden Bescheids (`none` = keiner)“, der Parameter ist ein `Bool`.
* Kärnten: Im Kopf steht `versuchsRodung` statt `versuchsRodungVersaeumt`. Der Satz „Die zweite Stufe setzt nach den Worten der ersten Stufe …“ ist verdreht. Der erste Satz des Docstrings von `versuchsRodungVersaeumt` sagt nicht, was `ja` heißt.
* `naechsterBeginn` führt für die verspätete Prüfung § 13 Abs 3 Satz 4 an; der gilt nur für die Übergangsprüfungen.
* `frage_noe_krankheit`: „Wer weniger als 80 Prozent … auspflanzt“ lässt „innerhalb der Gültigkeitsdauer“ weg (bei der Neufassung nach K1-1 mitnehmen).

## Geprüft ohne Fund

Gemeindelisten der §§ 3 und 9 Burgenland; Antragsfenster 14./15. Jänner und 15./16. Februar; 1 % und 80 %; Zeiträume 10. Juli, 15. Juli und 15. November; Netzmaße und 1./2. März 2026; Rodungsfristen in Kärnten und NÖ samt Wochenendfällen; Meldefrist von acht Wochen; Plakettenende 31. Mai/1. Juni. Eine neue Abfrage der VwGH-Rechtssätze zu „WeinbauG NÖ 2019“ ergab null Treffer, wie im Kopf angegeben.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| K1-1 | Verordnung (EU) 2026/471 selbst gelesen. `unionsrechtOhneSanktion` in `WeinbauLaender/Gemeinsam.lean`; beide `nichtInanspruchnahmeStrafbar` mit Art und Daten der Genehmigung; Krankheit ab 18. 3. 2026 `offen`; Frage, Befund und Spannungen angepasst. |
| K1-2 | `versuchsRodungVersaeumt` (NÖ) mit Eingabe `negativ`. |
| K2-1 | Frage und `naechsterBeginn` nennen bestandene und nicht angeordnete Prüfung. |
| K2-2 | `meldeStrafeGiltAm` unterscheidet die Katastermeldung (ab 2021) von § 7 Abs 4. |
| K2-3, K2-4 | Docstring von `strafrahmenAuspflanzungCent` und Kärntner Frage berichtigt. |
| K2-5 bis K2-8 | Kopftexte und Docstrings berichtigt. |
| K3 | Salzburg: Eingabe `verbotNachNachpruefung`; Burgenland: Eingabe `brutUndAufzuchtzeit`, Annahme zur Gemeinde; Prüfblatt berichtigt. |
| K4 | Prosa berichtigt. |
