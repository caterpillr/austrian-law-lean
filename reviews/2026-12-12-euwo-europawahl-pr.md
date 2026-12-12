# Semantische Prüfung: Europawahlordnung (EuWO), Stand 12. 12. 2026

Zweites Review vor dem PR, von einem frischen Agenten (anderes Modell als der Autor) nach
`.agents/skills/semantische-pruefung/SKILL.md`, ohne Kenntnis der Einschätzung des Einreichers. Der Bericht ist
unverändert übernommen; die Erledigung steht am Ende.

## Zuschnitt und Quellen

Geprüft wurden: AustrianLawLean/EuWO/Wahlrecht.lean, EuWO/Wahlvorschlag.lean, EuWO/Mandatsverteilung.lean,
Faelle/Europawahl.lean, Fragen/Europawahl.lean, die drei öffentlich gemachten Lemmata in NRWO/Mandatsverteilung.lean (nur
Sichtbarkeit und Docstring geändert), site/befunde.md, site/module.md, site/build.py, AustrianLawLean.lean, stand.json
(Dokumentnummern) und der frühere Review vom 11. 12. 2026.

Quellen: RIS-Seiten vom 11. 12. 2026 (EuWO gesamt heute und Fassung 2029, EuWEG, Art 23a B-VG, Einzelparagraphen,
VfGH-Trefferliste und Volltexte WI4/2024, WI-4/96, WI-8/04). Über die Schnittstelle des RIS: VfGH-Rechtssätze zu § 80
EuWO (WI2/2024, Datum 17. 6. 2024), NRWO § 21 und eine Suche zu VwGH 95/08/0240 (ohne Treffer). Gesamt rund sieben
Abfragen. Lean-Beweise wurden nicht neu kompiliert; die Zahlenbeispiele und Kalenderangaben sind unabhängig nachgerechnet.

## Ergebnis nach Klassen

* Klasse 1 (verdrehte Ungleichungen, falsche Rundung): 0 Funde.
* Klasse 2 (direkte sachliche Widersprüche): 1 Fund.
* Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile): 5 Funde.
* Klasse 4 (kleinere Unschärfen): 8 Funde.

Richtungen von `ueberVierProzent`, `schwelle`, `bis17Uhr`, `stichtagZulaessig`, `anfechtungRechtzeitig`,
`vierzehnVorJahr`, `waehlbar`, `sammelzeit_mindestens_28` und `vorzug_schadet_nie` sind geprüft.

---

## Klasse 2: direkte sachliche Widersprüche

### 2.1 AustrianLawLean/EuWO/Wahlrecht.lean, Feld `Europawaehler.auslandsoesterreicherNachPar4`

* **Was falsch ist:** Der Docstring nennt als Voraussetzung „Erklärung nach § 4 Abs 6“ für jeden Auslandsösterreicher.
  Der Abschnitt „Nicht modelliert“ sagt richtig, dass die Erklärung nur bei Hauptwohnsitz in einem anderen
  Mitgliedstaat gilt. Kopf und Docstring widersprechen sich.
* **Beleg:** § 4 Abs 6 EuWEG: „Antragsteller, die ihren Hauptwohnsitz in einem Mitgliedstaat der Europäischen Union
  außerhalb Österreichs haben, haben in ihrem Antrag gemäß Abs. 1 darüber hinaus zu erklären, dass …“.
* **Gegenbeispiel:** Ein Österreicher mit Hauptwohnsitz in einem Drittstaat stellt den Antrag mit Belegen, gibt aber
  keine Erklärung ab. Nach Gesetz sind die Voraussetzungen erfüllt, nach Docstring nicht.
* **Vorschlag:** Docstring auf „Erklärung nach § 4 Abs 6 nur bei Hauptwohnsitz in einem anderen EU-Mitgliedstaat“
  umstellen.

---

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 AustrianLawLean/EuWO/Wahlrecht.lean, `weitergefuehrt_wahlberechtigt`

* **Was falsch ist:** Der Docstring sagt „Jeder der vier Wege reicht allein“. Der Satz beweist nur den Weg nach § 2
  Abs 3 EuWEG (positiv) und eine Person ohne jeden Weg (negativ). Die zweite Konjunktion heißt „Inländerin ohne jeden
  Weg“, obwohl die Person mit `oesterreicherImInland := false` keine Inländerin mehr ist.
* **Vorschlag:** Je Weg ein Konjunkt ergänzen oder den Satz kürzen.

### 3.2 AustrianLawLean/EuWO/Mandatsverteilung.lean: `mandat_sicher_europawahl`, `verteilung_monoton`, Befund; site/befunde.md (Eintrag „Vier Prozent sichern kein Mandat“)

* **Was falsch ist:** Der Befund sagt, eine Partei mit mehr als einem Einundzwanzigstel erhalte „nach § 77 Abs 4 bis 6
  sicher ein Mandat“, und „Mehr Stimmen kosten nie ein Mandat“. Bewiesen ist das nur für `verteilung`, also für
  schrittweises D'Hondt mit Gleichstandsregel nach Index. Die Gleichwertigkeit mit der Wahlzahl-Methode
  (`wahlzahl_gleich_dhondt`) hat die Hypothese `hKeinGleichstand`. Der Losentscheid nach § 77 Abs 6 Satz 2 ist nicht
  modelliert.
* **Beleg:** § 77 Abs 6 Satz 2: „… entscheidet das Los.“
* **Vorschlag:** In Befund, Docstring und site/befunde.md die Einschränkung nennen.

### 3.3 AustrianLawLean/EuWO/Mandatsverteilung.lean: `teilnehmend`, Befund zur Gleichwertigkeit, `sperrklausel_bindet`

* **Was falsch ist:** Parteien unter 4 % gehen mit 0 Stimmen in die Teilzahltafel ein. Das ist eine Lesart, sie ist
  nicht als solche gekennzeichnet. § 77 Abs 4 nennt „die Summen der Parteistimmen“ ohne diese Einschränkung. Abs 2
  regelt nur den Anspruch auf Zuweisung. Nimmt man alle zehn Parteien des Beispiels in die Tafel auf, ist die Wahlzahl
  336 statt 1 007/3; die Partei mit 370 Stimmen bekäme 1 Mandat, obwohl sie unter der Sperrklausel liegt. Streicht man
  es, sind nur 19 der 20 Mandate verteilt.
* **Für die Lesart spricht:** Nur mit dem Ausschluss werden alle 20 Mandate ohne Widerspruch zu Abs 2 vergeben.
* **Vorschlag:** Die Lesart im Docstring von `teilnehmend` und im Befund kennzeichnen, mit Begründung.

### 3.4 AustrianLawLean/Fragen/Europawahl.lean `frage_2599`; AustrianLawLean/EuWO/Wahlvorschlag.lean, Befund „Keine Nachfrist“ und Docstring `zu_wenig_unterstuetzung_zurueckweisen`

* **Was falsch ist:** § 30 Abs 1 Satz 2 erlaubt bei „offensichtlichen Mängeln“ eines rechtzeitig vorgelegten
  Vorschlags eine Verbesserung innerhalb der Vorlagefrist. Ob ein Fehlbetrag an Erklärungen ein offensichtlicher Mangel
  ist, ist eine Auslegungsfrage. Das Modell erwägt sie nicht, die Antwort nennt sie nicht.
* **Beleg:** § 30 Abs 1: „Fallen dem Bundeswahlleiter an einem rechtzeitig vorgelegten Wahlvorschlag offensichtliche
  Mängel auf, so hat der Bundeswahlleiter … die Möglichkeit zur Verbesserung einzuräumen …“.
* **Vorschlag:** In Befund und Antwort ergänzen, dass das nicht modelliert ist.

### 3.5 AustrianLawLean/Fragen/Europawahl.lean `frage_anfechtung`; AustrianLawLean/Faelle/Europawahl.lean, „Anfechtung“; AustrianLawLean/EuWO/Wahlvorschlag.lean, `anfechtungRechtzeitig` und Befund

* **Was falsch ist:** Das Modell verlangt, dass die Anfechtung innerhalb der Woche beim VfGH einlangt. § 80 Satz 1 sagt
  nur „innerhalb einer Woche vom Tag der Verlautbarung kann … angefochten werden“, § 84 Abs 2, die Tage des Postlaufs
  werden in die Frist eingerechnet. Dass damit das Einlangen gemeint ist, ist eine Lesart; sie entscheidet den Fall.
  Der Verweis auf VfGH WI-8/04 belegt nur das Fristende, nicht die Postfrage.
* **Vorschlag:** Die Lesart „Einlangen“ ausdrücklich nennen.

---

## Klasse 4: kleinere Unschärfen

### 4.1 AustrianLawLean/EuWO/Wahlvorschlag.lean, `anfechtung_wi4_96`
Als „Rechtsprechungssatz“ bezeichnet, behauptet „für jeden sonst beliebigen Vorschlag“; die Entscheidung betrifft einen
Fall und bestätigt im Wesentlichen den Wortlaut von § 31 Abs 5 und § 80. Vorschlag: Etikett ändern oder „für jeden“
streichen. Die Zitate sind wörtlich richtig.

### 4.2 AustrianLawLean/EuWO/Wahlrecht.lean, `waehlbar_dann_wahlberechtigt`; AustrianLawLean/EuWO/Wahlvorschlag.lean, `hoechstens_42`
Sätze, die nur eine Definition entfalten, ohne „Ausgewiesen“.

### 4.3 AustrianLawLean/EuWO/Mandatsverteilung.lean, `vorzug_schadet_nie` und Befund „Vorzugsstimmen schaden nie“
Der Satz betrifft den Platz des Bewerbers selbst; die Überschrift ist zu allgemein (Vorzugsstimmen können dem
Listenersten das Mandat nehmen). Der Docstring sagt „Wer die Schwelle erreicht“, der Satz hat keine solche Hypothese.

### 4.4 AustrianLawLean/EuWO/Wahlrecht.lean, Feld `Europawaehler.ausgeschlossen`
§ 3 Abs 1 EuWEG: „… kann vom Gericht (§ 446a StPO) unter Zugrundelegung der Umstände des Einzelfalls vom Wahlrecht
ausgeschlossen werden.“ Der Docstring nennt das nicht.

### 4.5 AustrianLawLean/EuWO/Wahlrecht.lean, „Nicht modelliert“
„nach § 91 Abs 18 tritt die Fassung von 2023 mit Ablauf des 31. Dezember 2027 außer Kraft“ ist ungenau; § 91 Abs 18
betrifft § 39 Abs 7 und 8 im Wortlaut der Novellierungsanordnung Z 36 des WRÄG 2023.

### 4.6 AustrianLawLean/EuWO/Wahlrecht.lean, `par4_gleich_par2`, `vierzehn_nie_bindend`
„für jedes Geburtsdatum“: `geburtstag` setzt den 29. Februar in Gemeinjahren auf den 28. Februar; im Kopf nennen.

### 4.7 site/befunde.md (Eintrag „Vier Prozent sichern kein Mandat“); Befund in Mandatsverteilung.lean; `frage_vier_prozent`
„sicher ist ein Mandat … erst, wenn …“ liest sich als notwendige Bedingung; bewiesen ist die hinreichende. „Die Grenze
ist scharf“ ist am Zwei-Parteien-Beispiel gezeigt, nicht allgemein.

### 4.8 AustrianLawLean/EuWO/Wahlrecht.lean, `inlaenderin`
Beispiel-Helfer mit Tatsachenfeldern auf `false`; der Name zeigt nicht, dass es ein Beispiel ist. Kein Verstoß gegen
das Ratchet.

---

## Geprüft ohne Fund

* **Zitate, wörtlich:** Art 23a Abs 1 bis 3 B-VG; § 10 und § 29 Abs 1 EuWO; § 2 Abs 2, § 30 Abs 1, 2 und 5 (Auszüge),
  § 31 Abs 1, 3 und 5, § 34 Abs 1 und 3, § 36 Abs 1, § 37 Abs 1, § 38, § 80, § 84 Abs 2 EuWO; § 3 Abs 1, § 63 Abs 1 und
  3, § 73 Abs 1, § 77 Abs 1 bis 9 EuWO; §§ 2 bis 5 EuWEG (Auszüge); § 21 Abs 1 NRWO. Alle Dokumentnummern stimmen.
* **Entscheidungen:** WI4/2024 (30. 7. 2024; Punkte III.3, III.5.2, III.6, III.7) wörtlich; Verlautbarung am
  26. 6. 2024 stimmt. WI2/2024 (17. 6. 2024) wörtlich. WI-8/04 (18. 8. 2004): Verlautbarung 30. 6., Fristende 7. 7.,
  Anfechtung 23. 7., Anfechtungswerber ist der Listenerste; Zitat wörtlich. WI-4/96 (26. 11. 1996): Punkte 2.2.1 und
  2.2.2 und 50 000 S wörtlich. Keine der 13 Entscheidungen betrifft §§ 10 oder 29 EuWO.
* **Kalender und Zahlen:** Wochentage 20. 3. (Di), 10. 6. (So), 27. 4. (Fr, 44. Tag), 28. 4. (Sa, 43. Tag), 27. 6.
  (Mi), 4. 7. (Mi), 5. 7. (Do); Abstand 82 Tage; 9 997 Stimmen, 2,95 % und 2,70 %, 5 540 als 5-%-Schwelle von 110 800,
  Mandate 6-5-5-2-2, Wahlzahl 2 536/6; Zehn-Parteien-Beispiel (19. Mandat ohne Sperrklausel; 370 = 3,93 %).
* **Kernlogik (AGENTS.md 3.2):** keine `Wertung`, keine `Bool`-Voreinstellungen in Strukturen, keine Projektion einer
  Wertung auf `Bool`; Tatsachen sind Pflichtfelder.
* **Ehrliche Ergebnistypen:** `mandate` mit `none`, `pruefen` mit `fristVersaeumt`, `legitimation` mit drei Ausgängen.

## Offen, nicht verifiziert

* VwGH 95/08/0240 (Grundlagen.Lebensalter): außerhalb dieses Beitrags, hier nicht geprüft.
* § 8 Abs 3 BPräsWG (`vergleich_bpraeswg`): nur am Zitat im BPräsWG-Modul geprüft.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 | Bestätigt (§ 4 Abs 6 EuWEG). Docstring von `auslandsoesterreicherNachPar4` berichtigt: Erklärung nur bei Hauptwohnsitz in einem anderen Mitgliedstaat. Keine Codeänderung (Feld). |
| 3.1 | `weitergefuehrt_wahlberechtigt` hat jetzt je Weg ein Konjunkt (Inland, § 4, § 2 Abs 3, § 5) und die Person ohne Weg; Wortlaut „Inländerin ohne jeden Weg“ ersetzt. |
| 3.2 | Befund im Kopf, Docstrings von `mandat_sicher_europawahl` und `verteilung_monoton` und site/befunde.md nennen jetzt das Modell `verteilung` mit Gleichstand nach dem Index statt durch das Los. |
| 3.3 | Lesart im Docstring von `teilnehmend` gekennzeichnet, mit Begründung aus § 77 Abs 3 („auf die übrigen Parteien“) und dem Gegenbeispiel (sonst bliebe in `sperrklausel_bindet` ein Mandat unverteilt); der Befund zur Gleichwertigkeit verweist darauf. |
| 3.4 | Befund „Keine Nachfrist“, Feld `erklaerungen`, Docstring von `zu_wenig_unterstuetzung_zurueckweisen` und `frage_2599`: Zahl bei Ablauf der Vorlagefrist; ob fehlende Erklärungen ein „offensichtlicher Mangel“ nach § 30 Abs 1 Satz 2 sind, ist ausdrücklich nicht modelliert. |
| 3.5 | Lesart „Einlangen“ im Kopf (Rechtsprechung), im Befund, in `anfechtungRechtzeitig`, in `frage_anfechtung` und im Fall genannt; als Analogie gestützt auf VfGH WI11/2022 zur gleich gebauten Regel des § 123 Abs 2 NRWO (am letzten Tag zur Post gegeben, später eingelangt: verspätet; Zitat im Kopf von `BPraesWG.Ergebnis`). |
| 4.1 | Etikett behalten: Die Gleichstellung der rechtlich gebotenen Veröffentlichung geht über den Wortlaut des § 80 hinaus; der Docstring sagt das jetzt und nennt die Übertragung auf jeden Vorschlag ohne Kostenbeitrag eine Anwendung. |
| 4.2 | Beide als „Ausgewiesen“ gekennzeichnet. |
| 4.3 | Befund und Docstring heißen jetzt „Die Schwelle verschlechtert den eigenen Platz nie“; der Docstring beschreibt den Vergleich `mit = true` gegen `false`. |
| 4.4 | Docstring von `ausgeschlossen` nennt den Ausschluss durch das Gericht nach den Umständen des Einzelfalls. |
| 4.5 | § 91 Abs 18 genau wiedergegeben (§ 39 Abs 7 und 8 im Wortlaut der Z 36 außer Kraft mit Ablauf des 31. 12. 2027, im Wortlaut der Z 37 in Kraft mit 1. 1. 2028). |
| 4.6 | Im Befund zu `par4_gleich_par2` genannt: § 902 Abs 2 ABGB, wie `Datum.geburtstag`. |
| 4.7 | Befund, `frage_vier_prozent` und site/befunde.md: hinreichende Bedingung bewiesen, „weniger reicht nicht in jedem Fall“, Schärfe nur im Beispiel. |
| 4.8 | Docstring von `inlaenderin` als Beispiel gekennzeichnet; keine Umbenennung (der Name wird in Fall und Fragen verwendet). |
| WI2/2024 | Zusätzlich vom Einreicher: Volltext (`JFT_20240617_24W_I00002_00`) gelesen; der Kopf nennt jetzt, dass sich die Anfechtung gegen die Zurückweisung des Wahlvorschlags richtete. |
