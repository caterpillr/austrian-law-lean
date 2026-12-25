# Bericht: Übersicht „Aufbewahren und Löschen“ (25. Dezember 2026)

Seite `site/aufbewahrung.md`, Modul `Aufbewahrung/Uebersicht.lean`, Fragen `Fragen/Aufbewahren.lean`, Test
`verify/test_uebersicht_aufbewahrung.py`. Neue kleine Fachmodule: `GlBG/Bewerbung.lean` (§§ 15, 29 Abs 1, sechs Monate nach Ablehnung, Verfahren vor der Kommission),
`VerG/Aufbewahrung.lean` (§ 22 Abs 1, großer Verein). `RAO/Aktenaufbewahrung.lean` (§ 12 Abs 2).

## Zeilen: Funktion und Fundstelle

| Zeile | Funktion | Paragraph (NOR) |
|---|---|---|
| Kassenbon beim Einkauf | ohne Lean-Zahl | § 132a BAO (NOR40274682) |
| Rechnung für ein Gerät oder andere Ware vom Händler | `VGG.Frist.fristMonate`, `verjaehrungEnde` (`zahl_gewaehrleistung`) | § 10 (NOR40279639), § 28 VGG (NOR40237889) |
| Unterlagen zum Kauf von Haus oder Wohnung | `ABGB.VerjaehrungHemmung.Sache.jahre` (Untergrenze) | § 933 ABGB (NOR40237220), § 30 EStG (NOR40279891) |
| Rechnungen für Arbeiten am Haus oder an der Wohnung | wie Hauskauf | wie Hauskauf; OGH RS0018734, RS0018787 |
| Kaufbeleg für eine bewegliche Sache von Privat | wie Hauskauf (beweglich) | § 933 ABGB (NOR40237220) |
| Zahlungsbeleg zur Rechnung eines Betriebs | `ABGB.Verjaehrung.Frist.jahre` | § 1486 ABGB (NOR40108842) |
| Nachweis Ihrer Mietzahlungen | `ABGB.Verjaehrung.Frist.jahre` | § 1486 ABGB (NOR40108842) |
| Lohnabrechnungen und eigene Arbeitsaufzeichnungen | `ABGB.Verjaehrung.Frist.jahre` | § 1486 ABGB (NOR40108842) |
| Unterlagen zu Schaden oder Unfall | `ABGB.Verjaehrung.Frist.jahre` | § 1489 ABGB (NOR12019236) |
| Belege zur Arbeitnehmerveranlagung (7 Jahre, Empfehlung) | `BAO.Verjaehrung.endeJahr` | § 207 (NOR40161286), § 209 (NOR40178362), § 138 BAO (NOR12043912) |
| Bücher, Aufzeichnungen und Belege (Unternehmen, auch Vermietung) | `BAO.AufzeichnungenUndKasse.fristjahr` | § 132 BAO (NOR12057374) |
| Unterlagen nach dem Unternehmensgesetzbuch (auch Geschäftsbriefe) | `…fristjahr`, `UGB.GeschaefteAufbewahrung.fristende` | § 212 UGB (NOR40167603) |
| Zweitschrift der Kassenbelege | `…fristjahr` | § 132a BAO (NOR40274682) |
| Unterlagen zu Grundstücken (Umsatzsteuer) | `UStG.Aufzeichnung.aufbewahrungsjahre` | § 18 UStG (NOR40263529) |
| Lohnkonto | `…fristjahr` | § 76 EStG (NOR40263371), § 132 BAO (NOR12057374) |
| Arbeitszeitaufzeichnungen | `…fristjahr` (`zahl_beleg`, Empfehlung) | § 26 AZG (NOR40206209), § 132 BAO (NOR12057374) |
| Urlaubsaufzeichnungen (7 Jahre, Empfehlung) | `…fristjahr` (`zahl_beleg`) | § 8 UrlG (NOR12097977), § 132 BAO (NOR12057374) |
| Kleiner Verein: Einnahmen-Ausgaben-Rechnung | ohne Lean-Zahl | § 21 VerG (NOR40029832) |
| Großer Verein (über 1 Million Euro in zwei Jahren hintereinander) | `VerG.Aufbewahrung.aufbewahrungsjahre` | § 22 VerG (NOR40167773) |
| Belege zur Betriebskostenabrechnung (Vermieter) | `…fristjahr` | § 18 UStG (NOR40263529), § 132 BAO (NOR12057374) |
| Unterlagen zu einer abgelehnten Bewerbung (7 Monate, Empfehlung) | `GlBG.Bewerbung.klagefristMonate`, `klageEndeMitVerfahren` | § 15 (NOR40151377), § 29 GlBG (NOR40100145) |
| Ärztin oder Arzt | `AerzteG.Dokumentation` | § 51 ÄrzteG (NOR40279710) |
| Spital (Krankengeschichte) | `KAKuG.Krankengeschichte.fristZulaessig` | § 10 KAKuG (NOR40203841) |
| Freiberufliche Pflege | `GuKG.Pflichten.aufbewahrungJahre` | § 5 GuKG (NOR40264584) |
| Freiberufliche Hebamme | `HebG.Pflichten.aufbewahrungspflicht` | § 9 HebG (NOR40156286) |
| Freiberuflich medizinisch-technisch (z. B. Physiotherapie) | `MTDG.Pflichten.aufbewahren` | § 34 MTDG (NOR40264039) |
| Psychologin oder Psychologe | `PsychG.Berufspflichten.aufbewahren` | § 35 Psychologengesetz (NOR40205109) |
| Psychotherapeutin oder Psychotherapeut | `PsychThG.Pflichten.aufbewahren` | § 44 PsychThG (NOR40261815) |
| Urteile und gerichtliche Vergleiche | `ABGB.Verjaehrung.Frist.jahre .dreissig` | § 1478 (NOR12019224), § 1479 (NOR12019225); OGH 3 Ob 157/22t |
| Rechtsanwältin oder Rechtsanwalt (Akten) | `RAO.Aktenaufbewahrung.pflichtBesteht` | § 12 RAO (NOR40221680) |
| Zahnärztin oder Zahnarzt; Sanitäter | ohne Modul | § 19 ZÄG (NOR40279023), § 5 SanG (NOR40027446) |
| Mietvertrag und Kaution; Pensionsnachweise; Wertpapierkäufe | ohne Modul | § 1486 ABGB, § 247 ASVG (NOR40196110), § 93 EStG (NOR40254915) |
| Mediatorin oder Mediator | `ZivMediatG.Pflichten.aufbewahrungsEnde` | § 17 ZivMediatG (NOR40041422) |
| Samen- oder Eizellspende (Krankenanstalt) | `FMedG.Aufzeichnungen.pflichtAm` | § 15 (NOR40203414), § 20 FMedG (NOR40168506) |

## Auslegungen und Empfehlungen (auf der Seite als solche gekennzeichnet)

* Haus und Wohnung (Kauf und Arbeiten): aufheben, solange die Immobilie Ihnen gehört, nach dem Verkauf bis zum Ende der Steuerfristen
  (Arbeiten an einem Haus zählen als unbewegliche Sache, RS0018734).
* Arbeitszeit und kleiner Verein: das Gesetz nennt keine Dauer; 7 Jahre sind Empfehlung („klug“).
* Urlaub und Veranlagung: 7 Jahre, Bewerbung: 7 Monate (Empfehlungen).
* Berufe ohne Fristbeginn im Gesetz: Empfehlung ab Ende der Behandlung.
* § 22 VerG: ob dieselbe Größe in beiden Jahren über der Grenze liegen muss, ist offen; das Modell lässt den gemischten Fall offen.
* Video: § 13 DSG nennt 72 Stunden; wegen VwGH Ra 2023/04/0075 gibt die Seite keine Frist als Pflicht an.

## Nicht erfasst oder ohne Modell

* Kassenbon, Mietvertrag, Pensionsnachweise, Wertpapierkäufe, Zahnärzte, Sanitäter, Mietrecht-Abrechnung, DSGVO, Videoüberwachung, kleiner
  Verein: nur Link.
* Verlängerungen durch Verfahren (§ 132 BAO, § 212 UGB) nur in den Fachmodulen.
* Fristen aus Verordnungen, Kollektivverträgen und Landesrecht.

## Korrekturen an bestehenden Modulen

Die Seite Fristen führte Arbeiten an Haus oder Wohnung bei 2 Jahren; nach RS0018734 und RS0018787 sind es 3 Jahre. Berichtigt (siehe
`CORRECTIONS.md` und das Review).

## Mutationen

* Seite und Modul gegen den Test: 17 von 17 rot (Dauer, Pflicht/klug, NOR, Modulpfad, Höchstdauer, mindestens/höchstens, Beginn, VwGH, 72
  Stunden, 12/22 Jahre, Beispieldatum, Zeilentext, Berufsbezeichnung, gelöschte Zeile, `jahre`, `art`, `hoechstens`).
* Lean-Mutation: `GlBG/Bewerbung` 2 von 2 gültigen getötet; `VerG/Aufbewahrung` zunächst 8 Grenzmutanten überlebt, nach Ergänzung der
  Grenzfälle 14 von 14 getötet.

## Gate

Volles Gate am 25. Dezember 2026 auf `fd347ac26`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
