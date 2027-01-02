# Review: StmkFischKursV, StmkJagdKursV, OoNaturwacheV (frischer Reviewer, 2. Jänner 2027)

Fi = StmkFischKursV/Kurs.lean, Ja = StmkJagdKursV/Kurs.lean, OÖ = OoNaturwacheV/Eignung.lean, Fr = Fragen/AufsichtsorganeKurse.lean

## Befunde (Klasse, Ort: Text, Änderung)

- **1** site/beitraege/befunde/APneu.md und uebergabe.json `befund` (nicht Teil der Modellkopien, mitgefunden): „Fischerei- oder Jagdaufsichtsorgane ... höchstens 160 bzw. 100 Euro ... 16 von 20“. Falsch für die Jagd: Jagd-§ 6 „darf höchstens 80 Euro betragen“. 160/100 sind Aufseher-/Fortbildungskurs Fischerei; Test und Stichtag 1.6.2025 nur Fischerei (Test nur Aufseherkurs); „kostet höchstens“ -> „darf höchstens betragen“.
- **1** Ja `imSinneDerVerordnung` (+Docstring „Ein bestelltes oder zu bestellendes ... nur dann“): § 1 Abs 2 „gelten bestellte und beeidete Jagdaufsichtsorgane und zu bestellende Jagdaufsichtsorgane, deren ... länger als 5 Jahre ... zurückliegt“. Die Fünfjahresbedingung hängt an den zu bestellenden („beabsichtigten Bestellung“); bestellte und beeidete sind immer erfasst. Das Modell gibt ihnen bei junger Prüfung `some false`. Eingabe „bestellt und beeidet“ ergänzen.
- **1** Ja Kopf `## Befunde`: „Der Kurs gehört nur zu Jagdaufsichtsorganen, deren Prüfung mehr als fünf Jahre zurückliegt“. Aus demselben Satz falsch (vgl. auch das Zitat § 34 Abs 11 in StmkJagdG/Jagdschutz: Kursbestätigung alle fünf Jahre). Streichen bzw. „zu bestellende“.
- **1** Fi `wiederholungOhneKurs`, Zweig `else offen`: § 5 Abs 1 „innerhalb von zwei Monaten einmal wiederholt werden“. Bei negativ.tag > frist.tag (31.12.2025, auch 29./30.12.) ist JEDES spätere Datum `offen`, auch 2030. Nach dem Fristende (samt Verschiebung) `nein`. Die Begründung „keine Frage des Kalenders“ trägt nicht: `plusMonate` klemmt selbst nach § 902 Abs 2 ABGB / § 32 Abs 2 AVG.
- **1** Fi Docstring `stmkfischkursv_wiederholung_beispiele`: „2. Dezember ist `offen` (Fristende am Sonntag ...)“. Der 1.12.2025 ist ein Montag; es gibt nichts zu verschieben, 2.12. ist nach § 5 Abs 1 `nein`. Auch das Theorem ändern.
- **2** Fi Sieben-Tage-Band und „Kalender für die Bausteine gibt es nur für 2026“: Letzteres ist falsch (`Grundlagen.Fristende.argKalender` gilt für jedes Jahr). Das Band ist als Lesart NICHT vertretbar, weil es auch bei Fristende an Werktagen gilt; mit `Regel.ende`/`argKalender` rechnen (`.am`/`.offen`), nur dazwischen `offen`.
- **2** Fi `wiederholungOhneKurs`: `wieder` vor `negativ` gibt `ja`; Tage vor dem 1.6.2025 geben `ja`/`nein`, obwohl es laut Modul keinen Test gab (§ 9a Abs 3 „§ 5 ... mit 1. Juni 2025 in Kraft“). Beides `none`/abfangen (Rückgabetyp anpassen).
- **2** Fi Kopf `## Nicht modelliert`, § 5 Abs 2 als „ohne Rechtsfolge“: „Nach Absolvierung eines positiven Tests hat der Landesfischereiverband eine Kursbescheinigung ... auszustellen“. Pflicht mit Voraussetzung „positiver Test“; modellieren.
- **2** Fi § 5 Abs 1 letzter Satz „Der Wiederholungstermin ist dem Kursteilnehmer rechtzeitig mitzuteilen.“ fehlt in Zitat und `Nicht modelliert`, obwohl `@key p5/abs1`.
- **2** Fi § 2 Abs 1 „spätestens zwei Wochen vor Kursbeginn die Kurseinladung zu übermitteln“ nicht modelliert; die geltende Fassung ließe sich ab 1.6.2025 (wie der Test) rechnen, davor `none`.
- **2** Fi `rueckerstattungCent`: § 8 „Erscheint ein geladener Teilnehmer trotz Bezahlung nicht ...“. Voraussetzungen „geladen“ und „nicht erschienen“ fehlen als Eingaben; auch kein Stichtag, obwohl der Kopf „Vor dem 25. September 2014 ... `none`“ sagt (gilt auch nicht für `dauerZulaessig`, `teilnahmeZulaessig`, Wiederholung; Satz einschränken).
- **2** Ja `zahlungRechtzeitig` (`@key p2/abs3`): § 2 Abs 3 „den Kursbeitrag zu entrichten und ihre Identität nachzuweisen“. Identitätsnachweis weder Eingabe noch als nicht modelliert genannt.
- **2** OÖ `bestellbar` = `ja`: § 1 Abs 1 „dürfen nur Personen bestellt werden, die“ ist notwendige Bedingung; § 54 des Gesetzes ist ungelesen. `ja` als „Voraussetzungen des § 1 erfüllt“ benennen/dokumentieren, nicht als „kann bestellt werden“.
- **2** OÖ `alterVollendet`, 29. Februar: Klemmung auf 28.2. (geb. 29.2.2004 -> 28.2.2025 erfüllt) ist eine Lesart ohne Beleg; Gegenlesart (Ablauf des 28.2.) nennen oder `Grundlagen.Vollendung` verwenden. Entscheidende Quelle hier nicht geprüft.
- **1** OÖ Kopf `## Annahmen`: „ist am Tag, an dem die Person 21 wird, noch nicht erfüllt, am Tag danach schon“. Widerspricht Code, Docstring, Theorem und Befund (am Geburtstag erfüllt) und § 1 Abs 1 Z 2 „das 21. Lebensjahr vollendet haben“. Satz berichtigen.
- **3** OÖ Kopf `## Geltungsbeginn`: „Inkrafttreten mit dem Tag der Kundmachung“; § 4 Abs 1 „mit Ablauf des Tages ihrer Kundmachung“, also am Folgetag.
- **3** Fi „§ 8 Satz 4“ (`rueckerstattungCent`, `rueckerstattung_haelfte`, Kopf): § 8 hat drei Sätze, die Rückerstattung ist Satz 3.
- **3** Fi Befund „Der Mindestumfang ... gilt in Modulen ... (`stmkfischkursv_dauer_grenze`)“: Der Satz beweist nur 480/240 Minuten, nichts über Module. Kopfsatz „Die Verordnung ist auf Kurse nach diesem Tag anzuwenden“ (Geltung seit 2025?) ist falsch formuliert: Nur die Änderungen gelten ab 1.6.2025.
- **3** Fr `frage_fisch_beitrag_2025`: Anmeldung/Zahlung am 2.6.2025, Fi liest aber den Tag des Kurses als maßgeblich; Kurstag nennen.
- **3** Fr `frage_ooe_pruefung_offen`: „ohne die Prüfung ist Ihre Bestellung nicht beschlossen“ ist unverständlich. § 1 Abs 2 verlangt die Feststellung durch Prüfung: „derzeit nicht, solange die Prüfung fehlt; `offen` nur, wenn das Ergebnis aussteht“.
- **3** Fr `frage_ooe_pruefung_offen`: „30 Jahre alt“, Daten 1.1.1996 -> 1.1.2027 ergeben 31. `frage_ooe_staatsbuergerschaft_nein`: „40 Jahre“, 1.1.1986 ergibt 41.
- **3** Ja `Modultabelle`: „(LGBl. Nr. 9/2015 usw.)“ ist laut Präambel die Novelle des Jagdgesetzes, nicht die Nummer der Verordnung.
- **4** Fi Befund „um 20 Euro ... bzw. 20 Euro“; Ja „Die Kursterminen“.

## Geprüft ohne Befund

- Mindestdauer 8 h / 4 h Fischerei, 4 h Jagd, Grenzen einschließlich; Test 20 Fragen, mindestens 16, nur Aufseherkurs.
- Höchstbeträge 160/100 (ab 1.6.2025), 140/80 (25.9.2014 bis 31.5.2025), Jagd 80 Euro, in Cent, Grenze einschließlich; früherer § 5 ohne Test (LST40017541); Stichtage 31.5./1.6.2025 und 25.9.2014.
- Rückerstattung Hälfte des bezahlten Betrags; Teilnahme erst nach Zahlung (gleicher Tag als Lesart genannt); „einmal“.
- Fünfjahresgrenze 1.3.2021: 1.3.2026 nicht, 2.3.2026 ja (für zu bestellende); Inkrafttreten 7.7.2015.
- OÖ: vier Voraussetzungen kumulativ, schriftliche und mündliche Prüfung, Tatsachen vor Wertungen, 29.11.2002 laut RIS-Dokument; Altersbeispiele 2005/2006.
- Fr: Antworten zu Test (15 von 20), Wiederholung 30.12.2025 (Ende Montag 15.12.), Jagd-Beitrag, Jagd-Geltung, OÖ-Alter und Staatsbürgerschaft stimmen im Ergebnis.
- Nicht geprüft: Unionsrecht zum Staatsbürgerschaftserfordernis (keine Quelle), § 54 Oö. NSchG, Rechtsprechung.

**Urteil:** Nicht freigeben: Jagd-Geltungsbereich, Befundtext (80 statt 100 Euro) und Wiederholungsfrist sind vor dem Commit zu berichtigen.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| Befund APneu.md / uebergabe (160/100 für die Jagd) | Befund neu gefasst: Jagd nur 80 Euro, Test und Stichtag nur Fischerei |
| Ja imSinneDerVerordnung (§ 1 Abs 2, bestellte Organe) | Funktion nimmt „bestellt“ auf: ältere Prüfung ja; jüngere bei bestellten Organen offen, bei zu bestellenden nein |
| Ja Befund Geltungsbereich | Befund auf zu bestellende Organe eingeschränkt, bestellte offen |
| Fi wiederholungOhneKurs, `else offen` über Jahre | Fristende über Regel.zivilrecht und argKalender (Fristende-Bausteine), zweite Grenze am Monatsende; nach dem späteren Ende nein |
| Fi Beispiel 2.12.2025 (Sonntag) | Beispiel korrigiert: 1.12.2025 ist Montag, 2.12. ist nein; 1.3.2026 ja (Verschiebung), 3.3. offen, 4.3. nein |
| Fi Sieben-Tage-Band und Kalender 2026 | Band entfernt; Kalender argKalender gilt für alle Jahre (Fristende) |
| Fi wiederholungOhneKurs vor 1.6.2025 | Nur dokumentiert: die Funktion gilt nur für Tests ab 1.6.2025; keine Stichtagsfunktion (offen) |
| Fi § 5 Abs 2 Kursbescheinigung | Als Pflicht im Abschnitt Nicht modelliert benannt; keine Funktion (offen) |
| Fi § 5 Abs 1 Satz 4 Mitteilung | In der Doc-Zeile als nicht modelliert benannt (offen) |
| Fi § 2 Abs 1 Einladungsfrist | Offen; Fassung vor 2025 nicht gelesen (Nicht modelliert) |
| Fi Rückerstattung: geladen/nicht erschienen | Voraussetzungen im Doc genannt; keine Eingaben (offen) |
| Ja zahlungRechtzeitig, Identitätsnachweis | Im Doc als nicht modelliert genannt |
| OÖ bestellbar = ja | Doc: ja heißt Voraussetzungen erfüllt, nicht Behörde bestellt; § 54 ungelesen (offen) |
| OÖ Schaltjahr (29. Februar) | Als Lesart im Annahmen-Abschnitt benannt; Grundlagen.Vollendung nicht geprüft (offen) |
| OÖ Annahmen zum 21. Geburtstag | Berichtigt: am Geburtstag erfüllt |
| OÖ Inkrafttreten Kundmachung | Berichtigt: mit Ablauf des Tages der Kundmachung; RIS-Datum 29.11.2002 |
| Fi § 8 Satz 4 statt Satz 3 | Berichtigt (Satz 3) |
| Fi Befund Module / Kopfsatz Geltung | Befund präzisiert (Summe der Module); Kopfsatz auf die geänderten Vorschriften umformuliert |
| Fr Frage 2025 (Kurstag) | Frage nennt den Kurstag |
| Fr OÖ Prüfung offen | Antwort präzisiert: ‚offen‘ solange das Ergebnis aussteht |
| Fr Alter 30/40 | Berichtigt: 31 und 41 Jahre (Geburt 1.1.1996 und 1.1.1986) |
| Ja Modultabelle (LGBl. 9/2015) | Berichtigt: Gesetzesnummer 20001256 |
| Fi Befund „20 Euro bzw. 20 Euro“, Ja „Kursterminen“ | Kurstermine berichtigt; Befund mit 20 Euro bleibt (richtig: +20 Euro je Kursart) |

Nicht geändert (offen, in PR.md): Einladungsfrist § 2 Abs 1, Kursbescheinigungspflicht § 5 Abs 2, Stichtag der Wiederholungsfunktion vor 1.6.2025, Voraussetzungen der Rückerstattung als Eingabe, § 54 des OÖ Landesgesetzes, Unionsrecht zur Staatsbürgerschaft, Rechtsprechung je Paragraph.
