# Semantisches Review vom 24. Dezember 2026: ZDG Zuweisung und Aufschub

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

* `AustrianLawLean/ZDG/Zuweisung.lean` (neu), `AustrianLawLean/ZDG/Aufschub.lean` (neu).
* `AustrianLawLean/ZDG/Dauer.lean`: Änderung im Abschnitt `## Nicht modelliert`.
* `AustrianLawLean/Fragen/Zivildienst.lean`: `frage_genehmigung_19_jaenner`, `frage_frueherer_arbeitgeber`, `frage_aufschub_grenze`, `frage_aufschub_nachteil`.

## Prüfumfang

* Vorgehen: zuerst nur Normtext, Fragen und Signaturen; eigene Antworten und Grenztage notiert, dann mit dem Modell verglichen. Alle vier Antworten
  auf die Fragen stimmen mit den eigenen überein. Gleich sind auch: § 8 Abs 2 (Antritt 1. 3. 2027: 18. 1. ja, 19. 1. nein), § 8 Abs 4, § 9 Abs 2
  (auch 29. 2. 2024 bis 28. 2. 2025), § 14 (Geburt 1. 1.), § 21 Abs 2 und 3, § 56 Abs 2. Abweichungen stehen unten.
* Normtext: geltende Gesamtfassung; Vorfassungen der §§ 8, 9, 12, 12a, 13, 14, 22, 56 stichprobenweise.
* Rechtsprechung: Rechtssätze des VwGH zu „ZDG 1986 §14“ (alle 79), „§13“ und „§8“ abgefragt. Die angeführten Zitate und Wiedergaben (95/11/0337,
  2004/11/0252, Ra 2022/11/0061, 2008/11/0005, 99/11/0044, 2013/11/0165, 2000/11/0009) stehen so in den Rechtssätzen.
* `tools/zitate.py` für beide Module ohne Fehler. Gegenproben mit `#eval` in einer Testdatei außerhalb des Repos. Kein Bau der ganzen Bibliothek,
  kein übriges Gate.

## Gesamturteil

Die Normzitate und die Grundregeln stimmen. Falsch ist ein Befund zum 15. September, ein als Schlüsselsatz geführter Satz beweist seine Aussage
nicht, § 22 Abs 1a rechnet die Frist von Hand, und § 8 Abs 3 Satz 6 und 7 sind zu Unrecht als folgenlos ausgeklammert.

**Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 3, Klasse 4: 5.**

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Sachliche Widersprüche und unbewiesene Kernaussagen

**2.1 Befund „31. Dezember und 1. Jänner desselben Jahres“ ist falsch**
Fundstelle: `Aufschub.lean`, `## Befunde`, erster Punkt (Zeile 76 bis 78).
Dort steht: „bei Geburt am 31. Dezember und am 1. Jänner desselben Jahres ist das derselbe Tag, ein Jahr früher oder später ein anderes“.
Gegenbeispiel: `aufschubHoechstens ⟨2004, 1, 1⟩ = ⟨2031, 9, 15⟩`, `aufschubHoechstens ⟨2004, 12, 31⟩ = ⟨2032, 9, 15⟩`. Gleich ist der Tag bei Geburt am
31. 12. 2004 und am 1. 1. **2005** (so auch das Beispiel im selben Modul). Die Funktion ist richtig, der Befund nicht. Der zweite Halbsatz hat keinen
Bezug.
Vorschlag: „bei Geburt am 31. Dezember und am darauf folgenden 1. Jänner ist es derselbe Tag“.

**2.2 `aufschub_hoechstens` beweist nicht, dass der Aufschub nie über die Grenze reicht**
Fundstelle: `Aufschub.lean`, `aufschub_hoechstens` (Zeile 249 bis 253); Modultabelle und Befund nennen ihn als tragenden Satz.
Docstring: „Der Aufschub reicht nie über den 15. September …“. Die Aussage ist `aufschubBis g a = a ∨ aufschubBis g a = aufschubHoechstens g`. Sie
enthält keinen Vergleich. Mutant `aufschubBis g a := a` (ohne jede Grenze) erfüllt sie.
Vorschlag: `Datum.le (aufschubBis g a) (aufschubHoechstens g) = true` beweisen, dazu „gleich `a`, wenn `a` nicht später ist“.

**2.3 § 22 Abs 1a: 30 Tage als `Tag + 30`, ein freies Fristende wird nicht behandelt**
Fundstelle: `Zuweisung.lean`, `dreissigsterTag`, `zuBeheben` (Zeile 335 bis 352).
`AGENTS.md` 3.2 verlangt für Fristenden die Bausteine mit Kalender, „nie als `Tag + n` mit eigenem Vergleich“. Bei Fristende am freien Tag ist hier
offen, ob § 33 Abs 2 AVG verschiebt; das Modul behandelt das bei § 56 Abs 2 so, bei § 22 Abs 1a nicht, und nennt auch keine Lesart.
Gegenbeispiel: Antritt 1. 4. 2027, der 30. Tag ist Samstag, der 1. 5. 2027 (Staatsfeiertag). `zuBeheben ⟨2027,4,1⟩ (some ⟨2027,5,3⟩) ⟨2027,5,4⟩ .ja`
ergibt `some .ja` (Bescheid ist zu beheben), ebenso `none` am Sonntag, dem 2. 5. Bei Verschiebung auf Montag, den 3. 5., wäre beides „nein“.
Vorschlag: über `rechtzeitigMitOderOhneVerschiebung` rechnen (dazwischen `offen`), mit Beispiel auf diesem Datum; oder die Lesart „bloßer Zeitraum,
keine Verschiebung“ begründen und die Gegenlesart zeigen.

**2.4 `aufnahmeZulaessig` übergeht die Zwei-Drittel-Mitteilung (§ 8 Abs 3 Satz 6 und 7)**
Fundstelle: `Zuweisung.lean`, `aufnahmeZulaessig` und `@nicht-modelliert 10005603/p8/abs3/satz2-7` (Zeile 220 bis 229).
Begründung im Modul: „ohne Rechtsfolge für den Pflichtigen“. Der Text ordnet aber an: Nach der Mitteilung „hat die Zivildienstserviceagentur
entsprechende Zuweisungen vorzunehmen“, und „Während der Geltungsdauer dieser Mitteilung bedarf es keiner weiteren Bedarfsanmeldung“. Satz 7 hebt
also genau die Schranke auf, die die Funktion prüft.
Gegenbeispiel: Rechtsträger mit Mitteilung nach Satz 6, keine laufende Bedarfsanmeldung: `aufnahmeZulaessig tag false false 0 0 1` ergibt
`some false`.
Vorschlag: Mitteilung als Eingabe (dann Schranke nach zugelassenen Plätzen bzw. `none`), und den Grund im Tag berichtigen.

## Klasse 3: Überzogen oder unvollständig

**3.1 `gilt` entscheidet zwei Fragen still**
Fundstelle: `Aufschub.lean`, `gilt` (Zeile 126 bis 134).
(a) Nachweis nach dem Fälligkeitstag, aber im weiteren Monat: `gilt ⟨2027,3,1⟩ (some ⟨2027,3,15⟩) ⟨2029,1,1⟩ = .nein`. § 13 Abs 4 Satz 2 lässt den
Bescheid erst „nach einem weiteren Monat“ außer Kraft treten, wenn „ein solcher Nachweis nicht erbracht“ wird; dass ein Nachweis im Monat nichts
mehr rettet, ist weder gesagt noch als Lesart ausgewiesen (näher liegt das Gegenteil).
(b) Jeder frühere Nachweis zählt, auch der eines früheren Zeitraums: `gilt ⟨2027,3,1⟩ (some ⟨2024,3,1⟩) ⟨2035,1,1⟩ = .ja`. Der Nachweis ist „jedes
dritte Jahr“ (beim Aufschub jedes zweite) zu erbringen.
Außerdem trifft die Pflicht nur den auf Antrag Befreiten; eine Befreiung von Amts wegen hat keine Eingabe dafür.
Vorschlag: Eingabe „Nachweis für diesen Fälligkeitstag erbracht am“, bis Ende des weiteren Monats `ja` (oder `offen`), Antrag als Voraussetzung.

**3.2 § 14 Abs 2 innerhalb des ersten Jahres: die ständige Linie fehlt, keine `## Spannungen`**
Fundstelle: `Aufschub.lean`, `## Rechtsprechung` (Zeile 65 bis 72), `aufschubZwei`.
Das Modul nennt 2013/11/0165 und 2000/11/0009 und gelesen wurden nur die 20 jüngsten Treffer. 2000/11/0009 steht in einer Linie mit dem
Stammrechtssatz 98/11/0129 (ebenso 98/11/0115, 98/11/0150, 99/11/0055, 2000/11/0139): Nach einem Aufschub gemäß Abs 1 und Antrag aus anderem
Grund, entschieden innerhalb der Jahresfrist ohne Zuweisung, ist der Antrag an Satz 2 zu messen (außerordentliche Härte). Dagegen stehen 98/11/0122
(sonst an Satz 1 zu messen) und 2012/11/0081 (Stammrechtssatz zu 2013/11/0165). `AGENTS.md` 4 Punkt 8 verlangt dafür einen Eintrag unter
`## Spannungen`; er fehlt.
Folge im Modell: `aufschubZwei ⟨true, .nein, false, true, true, .nein, false, .ja⟩ = .nein`, obwohl nach der genannten Linie (auch nach 2000/11/0009,
wie das Modul es wiedergibt) die Härte genügt. Der Satz-2-Weg hängt am Feld `weiterfuehrendOhneZuweisung`, das für einen Schüler (so der Fall
2000/11/0009) nicht passt.
Vorschlag: Vor Ablauf des Jahres Härte `.ja` mindestens `offen` bzw. `ja`, Spannung mit beiden Linien eintragen.

**3.3 `aufschubEins` und `aufschubZwei` prüfen die Höchstgrenze nicht**
Fundstelle: `Aufschub.lean`, `AufschubEins`, `AufschubZwei`.
„längstens jedoch bis zum Ablauf des 15. September“ ist auch eine Voraussetzung: Danach ist nicht mehr aufzuschieben. Beide Funktionen haben weder
Geburtsdatum noch Tag und antworten `ja` auch für einen Antrag nach diesem Tag; `aufschubBis` liefert dann ein Datum in der Vergangenheit.
Vorschlag: Tag und Geburtsdatum als Eingaben oder die Einschränkung als Annahme dort nennen, wo das Ergebnis gelesen wird.

## Klasse 4: Kleinere Unschärfen

* **4.1** `Zuweisung.lean`, `## Befunde`, „Genau ein Jahr genügt“: Die Zählung ist im Docstring von `erwerbHindertNicht` eine Lesart, im Befund nicht.
  Zudem passt „das Jahr seit dem Ende ist noch nicht um“ nicht zu § 902 Abs 2 ABGB, nach dem das Jahr erst mit Ablauf des 1. 3. 2027 um ist; die
  Regel folgt dem Abstand „weniger als ein Jahr“, nicht dem Fristablauf.
* **4.2** `genehmigungZulaessig` nimmt unmögliche Eingaben an: Genehmigung am 5. 3. 2027 nach dem Antritt am 1. 3. 2027 mit `werktage := 3` und beiden
  Zustimmungen ergibt `some .ja` (`AGENTS.md`: unmögliche Eingaben abfangen).
* **4.3** `nichtMehrHeranzuziehen` hat keinen Stichtag. Die Fassung vor 2006 (`NOR12063477`) verlangt die Bestätigung des Bundeskanzlers und
  befreit nur „in der in § 7 Abs. 2 festgelegten Dauer“. Der Kopf sagt, für ältere abweichende Fälle gebe es `none`.
* **4.4** `Dauer.lean`: Die geänderten Verweise auf `ZDG.Aufschub` und `ZDG.Dienstfreistellung` stimmen. Der folgende Punkt „Zuweisung und
  Einrichtungen (§§ 4, 8)“ als nicht modelliert ist seit `ZDG.Zuweisung` überholt (Verweis ergänzen).
* **4.5** § 76c Abs 39 nennt als Inkrafttreten ‚XX. XXXX 202X‘. Das Modul weist darauf hin. Zu prüfen bleibt nach `AGENTS.md` 4 Punkt 8a, ob das ein
  Fehler im kundgemachten Text oder nur in der Konsolidierung ist (BGBl. I Nr. 104/2024 wurde hier nicht gelesen).

## Prüfblatt der Arbeit

* Drei Abschnitte mit „keine Wirkung“ nachgelesen: § 3 (Art der Dienstleistungen), § 21a (allgemeine Bekanntmachung, Bereitstellungsschein), § 23
  (Dienstzeit; die Meldung nach Abs 4 läuft, wie angegeben, über § 66). Kein Widerspruch für die neuen Regeln.
* Abfrage „ZDG 1986 §14“ wiederholt: 79 Treffer wie angegeben. Die ungelesenen älteren Treffer ändern aber die Einordnung (3.2).
* Die Zeile zu §§ 32, 33 AVG nennt § 22 Abs 1a nicht, und der dort gerechnete Grenztag (31. 3. 2027, Mittwoch) kann den Fund 2.3 nicht zeigen.

## Erledigung

Jeder Fund wurde gegen den Code (und, wo nötig, gegen den RIS-Text und die Rechtssätze) geprüft.

| Fund | Entscheidung |
| --- | --- |
| 2.1 Befund zum 15. September | behoben (31. Dezember und darauf folgender 1. Jänner) |
| 2.2 `aufschub_hoechstens` | behoben: der Satz zeigt jetzt `Datum.le … (aufschubHoechstens g)` |
| 2.3 Frist von 30 Tagen in § 22 Abs 1a | behoben: über `Fristende`, freier Tag ergibt `offen`, Beispiel Antritt 1. April 2027 |
| 2.4 § 8 Abs 3 Satz 6 und 7 | behoben: Eingabe `zweiDrittelMitteilung`; darüber hinaus `none`, die Obergrenze ist nicht geführt |
| 3.1 § 13 Abs 4 | behoben: `aufAntrag`, Nachweis je Fälligkeit, Nachweis im weiteren Monat `offen` |
| 3.2 § 14 Abs 2 vor Ablauf des Jahres | behoben: außerordentliche Härte dort `offen`, Spannung im Modulkopf, `haerte_vor_ablauf` |
| 3.3 Höchstgrenze in `aufschubEins`/`aufschubZwei` | behoben: Entscheidungstag und Geburtsdatum als Eingaben |
| 4.1 „Genau ein Jahr genügt“ | behoben: als Lesart gekennzeichnet |
| 4.2 Genehmigung nach Antritt | behoben |
| 4.3 § 12a vor 2006 | behoben: `none` |
| 4.4 Verweis in `ZDG.Dauer` | behoben |
| 4.5 Platzhalter in § 76c Abs 39 | im Modulkopf festgehalten; eine Seite unter „Fehler“ braucht ein Issue, das bleibt dem Autor |
