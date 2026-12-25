# Bericht: Übersicht „Aufbewahren und Löschen“ (25. Dezember 2026)

Seite `site/aufbewahrung.md`, Modul `Aufbewahrung/Uebersicht.lean`, Fragen `Fragen/Aufbewahren.lean`, Test
`verify/test_uebersicht_aufbewahrung.py`. Neue kleine Fachmodule: `GlBG/Bewerbung.lean` (§§ 15, 29 Abs 1, sechs Monate nach Ablehnung),
`VerG/Aufbewahrung.lean` (§ 22 Abs 1, großer Verein).

## Zeilen: Funktion und Fundstelle

| Zeile | Funktion | Paragraph (NOR) |
|---|---|---|
| Kassenbon beim Einkauf | ohne Lean-Zahl | § 132a BAO (NOR40274682) |
| Rechnung für ein Gerät oder andere Ware vom Händler | `VGG.Frist.fristMonate`, `verjaehrungEnde` (`zahl_gewaehrleistung`) | § 10 (NOR40279639), § 28 VGG (NOR40237889) |
| Unterlagen zum Kauf von Haus oder Wohnung | `ABGB.VerjaehrungHemmung.Sache.jahre`, `verjaehrungEnde` | § 933 ABGB (NOR40237220) |
| Rechnung für Arbeiten am Haus | wie Hauskauf | § 933 ABGB (NOR40237220) |
| Kaufbeleg für eine bewegliche Sache von Privat | wie Hauskauf (beweglich) | § 933 ABGB (NOR40237220) |
| Zahlungsbeleg zur Rechnung eines Betriebs | `ABGB.Verjaehrung.Frist.jahre` | § 1486 ABGB (NOR40108842) |
| Nachweis Ihrer Mietzahlungen | `ABGB.Verjaehrung.Frist.jahre` | § 1486 ABGB (NOR40108842) |
| Lohnabrechnungen und eigene Arbeitsaufzeichnungen | `ABGB.Verjaehrung.Frist.jahre` | § 1486 ABGB (NOR40108842) |
| Unterlagen zu Schaden oder Unfall | `ABGB.Verjaehrung.Frist.jahre` | § 1489 ABGB (NOR12019236) |
| Belege zur Arbeitnehmerveranlagung | `BAO.Verjaehrung.verjaehrungsfrist` | § 207 (NOR40161286), § 209 BAO (NOR40178362) |
| Bücher, Aufzeichnungen und Belege (Unternehmen, auch Vermietung) | `BAO.AufzeichnungenUndKasse.fristjahr` | § 132 BAO (NOR12057374) |
| Unterlagen nach dem Unternehmensgesetzbuch (auch Geschäftsbriefe) | `…fristjahr`, `UGB.GeschaefteAufbewahrung.fristende` | § 212 UGB (NOR40167603) |
| Zweitschrift der Kassenbelege | `…fristjahr` | § 132a BAO (NOR40274682) |
| Unterlagen zu Grundstücken (Umsatzsteuer) | `UStG.Aufzeichnung.aufbewahrungsjahre` | § 18 UStG (NOR40263529) |
| Lohnkonto | `…fristjahr` | § 76 EStG (NOR40263371), § 132 BAO (NOR12057374) |
| Arbeitszeitaufzeichnungen | `…fristjahr` (Empfehlung) | § 26 AZG (NOR40206209), § 132 BAO (NOR12057374) |
| Urlaubsaufzeichnungen | `UrlG.Verjaehrung.letzterTagMonate` | § 8 (NOR12097977), § 4 UrlG (NOR40137145) |
| Kleiner Verein: Einnahmen-Ausgaben-Rechnung | ohne Lean-Zahl | § 21 VerG (NOR40029832) |
| Großer Verein (über 1 Million Euro in zwei Jahren hintereinander) | `VerG.Aufbewahrung.aufbewahrungsjahre` | § 22 VerG (NOR40167773) |
| Belege zur Betriebskostenabrechnung (Vermieter) | `…fristjahr` | § 18 UStG (NOR40263529), § 132 BAO (NOR12057374) |
| Unterlagen zu einer abgelehnten Bewerbung | `GlBG.Bewerbung.klagefristMonate` | § 15 (NOR40151377), § 29 GlBG (NOR40100145) |
| Ärztin oder Arzt | `AerzteG.Dokumentation` | § 51 ÄrzteG (NOR40279710) |
| Spital (Krankengeschichte) | `KAKuG.Krankengeschichte.fristZulaessig` | § 10 KAKuG (NOR40203841) |
| Freiberufliche Pflege | `GuKG.Pflichten.aufbewahrungJahre` | § 5 GuKG (NOR40264584) |
| Freiberufliche Hebamme | `HebG.Pflichten.aufbewahrungspflicht` | § 9 HebG (NOR40156286) |
| Freiberuflich medizinisch-technisch (z. B. Physiotherapie) | `MTDG.Pflichten.aufbewahren` | § 34 MTDG (NOR40264039) |
| Psychologin oder Psychologe | `PsychG.Berufspflichten.aufbewahren` | § 35 Psychologengesetz (NOR40205109) |
| Psychotherapeutin oder Psychotherapeut | `PsychThG.Pflichten.aufbewahren` | § 44 PsychThG (NOR40261815) |
| Mediatorin oder Mediator | `ZivMediatG.Pflichten.aufbewahrungsEnde` | § 17 ZivMediatG (NOR40041422) |
| Notariat (Urkunden ab 2000, elektronisch gespeichert) | `NO.Aktenverwahrung.vernichtbar110a` | § 110a NO (NOR40097922) |
| Samen- oder Eizellspende (Krankenanstalt) | `FMedG.Aufzeichnungen.pflichtAm` | § 15 (NOR40203414), § 20 FMedG (NOR40168506) |
| Blutspendeeinrichtung | `BSG.Dokumentation.jahre` | § 11 BSG (NOR40061668) |
| Bank und Wertpapierfirma: aufgezeichnete Telefonate und Nachrichten zu Aufträgen | `WAG.Aufzeichnung.aufbewahrung` | § 33 WAG (NOR40203229) |
| Gewerbebetrieb mit Geldwäschepflichten | `GewO.Aufbewahrung365y.umgang` | § 365y GewO (NOR40224736) |
| Bank (Geldwäsche-Unterlagen) | `FMGwG.Sorgfaltspflichten.aufbewahrungBis` | § 21 FM-GwG (NOR40230839) |

## Auslegungen und Empfehlungen (auf der Seite als solche gekennzeichnet)

* Arbeiten am Haus: ob Werkleistungen als unbewegliche Sache gelten, sagt § 933 nicht in jedem Fall; die Seite rät „sicherheitshalber“ 3 Jahre.
* Arbeitszeit und kleiner Verein: das Gesetz nennt keine Dauer; 7 Jahre sind Empfehlung („klug“).
* Urlaub: „mindestens 2 Jahre, besser länger“ (Karenz verlängert, ohne Hinweis des Arbeitgebers verjährt der Unionsteil nicht).
* Berufe ohne Fristbeginn im Gesetz: Empfehlung ab Ende der Behandlung.
* § 22 VerG: ob dieselbe Größe in beiden Jahren über der Grenze liegen muss, ist offen; das Modell lässt den gemischten Fall offen.
* Video: § 13 DSG nennt 72 Stunden; wegen VwGH Ra 2023/04/0075 gibt die Seite keine Frist als Pflicht an.

## Nicht erfasst oder ohne Modell

* Kassenbon (§ 132a Abs 5 BAO), Mietrecht-Abrechnung (§ 19 Abs 1 Z 2 MRG), DSGVO-Löschung, Videoüberwachung, Zeile kleiner Verein: nur Link.
* Verlängerungen durch Verfahren (§ 132 BAO, § 212 UGB) nur in den Fachmodulen.
* Zugang zu den Daten beim Notariat: nicht Gegenstand der Zeile.
* Fristen aus Verordnungen, Kollektivverträgen und Landesrecht.

## Korrekturen an bestehenden Modulen

Keine. Die am 25. Dezember am RIS gelesenen Bestimmungen stimmten mit den Modulen überein. Die Seite Fristen führt Handwerkerarbeiten bei
2 Jahren; ob Arbeiten an einem Haus unter 3 Jahre fallen, ist nicht entschieden (keine Änderung, nur vermerkt).

## Mutationen

* Seite und Modul gegen den Test: 17 von 17 rot (Dauer, Pflicht/klug, NOR, Modulpfad, Höchstdauer, mindestens/höchstens, Beginn, VwGH, 72
  Stunden, 12/22 Jahre, Beispieldatum, Zeilentext, Berufsbezeichnung, gelöschte Zeile, `jahre`, `art`, `hoechstens`).
* Lean-Mutation: `GlBG/Bewerbung` 2 von 2 gültigen getötet; `VerG/Aufbewahrung` zunächst 8 Grenzmutanten überlebt, nach Ergänzung der
  Grenzfälle 14 von 14 getötet.
