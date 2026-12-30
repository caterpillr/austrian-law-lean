# Review KontRegG (Gesetzesnummer 20009248): Kontenregister, Konteneinschau, Fragen

Gesamturteil: nicht freigeben, bevor die Funde der Klasse 1 behoben sind (Nr. 1–4).
Verfahren: erst Gesetzestext und Signaturen, dann die Module. In Schritt 1 waren auch Antworten und Sätze der Fragen-Datei sichtbar (ganz ausgegeben).
Eigene Antworten: (a) § 4 Abs 5 idgF ab dem Tag nach Kundmachung BGBl I 25/2021 (§ 15 Abs 6); die Schranke selbst kann älter sein.
(b) 19.7.2022: § 7 nennt nur die Übermittlungspflicht; 20.7.2022: alle Pflichten des § 3. (c) letztes Jahr 2030, für das Register.
(d) Außenprüfung fehlt, ESt/KSt/USt-Veranlagung: Ergänzungsauftrag, Bedenken, § 161 Abs 2 BAO, Stellungnahme; dazu Abs 1.

## Funde

| # | Datei:Zeile, Deklaration | Befund | Kl. | Wortlaut |
|---|---|---|---|---|
| 1 | Fragen/KontenregisterKonteneinschau.lean:32–34, `frage_aufbewahrung_2020` | Falsch: fragt nach der Aufbewahrungspflicht einer Bank. § 5 regelt die Daten des Kontenregisters (Verantwortlicher: BMF), nicht die der Bank. Auch „Ab 1.1.2031 ist die Aufbewahrungspflicht vorbei“ gilt nur für das Register; Bankpflichten sind nicht geprüft. | 1 | Überschrift „Führung des Kontenregisters“; § 5 Abs 1 „Das Kontenregister ist … zu führen. Die erfassten Daten sind zehn Jahre … aufzubewahren“ |
| 2 | Fragen…:18–19, `frage_veranlagung_bankauskunft` | Falsch: der Ergänzungsauftrag wird auch der Registereinsicht (§ 4 Abs 5) zugeschrieben. Er steht nur in § 8 Abs 3; `abs5Schranke` hat ihn selbst nicht. Die Frage („welche Konten ich habe“) betrifft zudem das Register. Antwort trennen. | 1 | § 4 Abs 5: „es sei denn, dass die Abgabenbehörde Bedenken … hat, Ermittlungen gemäß § 161 Abs. 2 … einleitet und … Stellungnahme hatte“ |
| 3 | Konteneinschau.lean:157–174, `Unterlagen`, `vorlageReicht` | Fehlende Bedingung: in Fällen des § 8 Abs 4 ist auch die Würdigung der Stellungnahme vorzulegen. Kein Feld dafür; die Vorlage ist „ja“, obwohl sie fehlt. | 1 | § 9 Abs 2 Z 1: „in den Fällen des § 8 Abs. 4 auch die Würdigung der Stellungnahme der Person, die nicht Partei … ist“ |
| 4 | Konteneinschau.lean:158–169, 234–237, `aufZ1Gestuetzt` | Falsch bzw. unsicher: § 8 Abs 1 Z 1–3 sind kumulativ, jedes Verlangen nach Abs 1 beruht also auch auf Z 1. Mit `aufZ1Gestuetzt := false` entfällt der Anhörungsnachweis und das Ergebnis ist „ja“. Z 1 nennt den Gegenstand des Parteiengehörs, keine wählbare Grundlage. Außerdem gibt es keine „Z 1a“ (Z. 158, 167): gemeint ist Abs 1a. | 1 | § 8 Abs 1 „wenn 1. …, 2. … und 3. …“; § 9 Abs 2 Z 1 „zu § 8 Abs. 1 Z 1 oder 1a“ |
| 5 | Konteneinschau.lean:148–154, `auskunftZulaessig`; Fragen…:18 | Überzogen: „zulässig = ja“ ohne Bewilligung des BFG und ohne Schriftform/Unterfertigung. Umbenennen oder im Docstring und in der Antwort sagen (auch die Voraussetzungen des Abs 1 fehlen in der Antwort). | 2 | § 9 Abs 2 „Auskunftsverlangen (§ 8) bedürfen der Bewilligung“; § 8 Abs 2 |
| 6 | Konteneinschau.lean:162, `unterfertigt` | Fehlende Alternative: nur „vom Leiter der Abgabenbehörde“. Unterschrift durch Bereichs- oder Fachbereichsleiter wäre fälschlich „nein“. | 2 | § 8 Abs 2 Sätze 3–5 („auch vom Bereichsleiter“, „Fachbereichsleiter“) |
| 7 | Konteneinschau.lean:115–116, `ergaenzungsErfolglos` | Mehrdeutig: „die Zweifel bleiben“ ist eine Lesart, der Wortlaut ist sprachlich schief. Als Lesart kennzeichnen. | 2 | § 8 Abs 3 „nach Ausräumung von Zweifeln durch einen Ergänzungsauftrag“ |
| 8 | Kontenregister.lean:181, 207–210, `gericht_ahndet_nie` | Widerspruch: „nein“ auch vor dem 2.8.2016, obwohl laut Modulkopf nichts gelesen ist („offen“). | 2 | § 7 Abs 3; Kopf Z. 22 |
| 9 | Fragen…:20 („Seit 23. Jänner 2021 gilt das“) | Überzogen: liest sich, als gäbe es die Schranke erst seit 2021. § 15 Abs 6 datiert nur die Fassung; die frühere ist nicht gelesen. „In dieser Fassung seit …“. | 2 | § 15 Abs 6 |
| 10 | Kontenregister.lean:28–29; Konteneinschau.lean:197 | Verdreht formuliert: „Die Schranke … hält nur, wenn alle Angaben vorliegen“. Sie hält gerade dann auf, wenn eine fehlt; mit allen steht sie nicht entgegen. | 2 | § 4 Abs 5 „nicht zulässig, es sei denn“ |
| 11 | Fragen…:41 („nur durch die Finanzstrafbehörde“) | Überzogen: das Gesetz schließt nur das Gericht (iSd FinStrG) aus; die Beschwerde an das BFG bleibt. Auch: „Wer“ trifft die handelnde Person; die Haftung der Bank als Verband steht nicht in diesem Gesetz und ist nicht geprüft. | 3 | § 7 Abs 1 und 3 |
| 12 | Fragen…:33 | „Ja, bis …“ auf eine „Wie lange“-Frage. | 3 | – |
| 13 | Konteneinschau.lean:32, 67 | `abs3Schranke` gibt es nicht (`abs3SchrankeFrei`). | 3 | – |
| 14 | Konteneinschau.lean:176–193, 208, `Rekurs`, `verwertung_nur_zu_unrecht` | Kein Ausgang „kein Rekurs erhoben“ (dann kein Verbot nach Abs 5). Der Satz mit „nur“ zeigt `.anhaengig` nicht. | 3 | § 9 Abs 5 |

## Geprüft ohne Befund

- `suchbegriffZulaessig`, `frage_kategorie_suche` (§ 4 Abs 2).
- `abs5SchrankeFrei`/`abs5Schranke`: drei Angaben, nur Veranlagung außerhalb der Außenprüfung; Datumsschranke als „offen“.
- `aufbewahrungNoetig`: 3.5.2020 → bis 31.12.2030; der Wortlaut nennt nur Konto und Depot (keine Schließfächer), die Funktion behauptet nichts anderes.
- `hoechststrafe` (200 000 / 100 000), `strafbarNach7`: 19./20.7.2022 entspricht NOR40185977 und NOR40246335; leichte Fahrlässigkeit „offen“.
- `z1`, `abs1` (Alternative in Z 1, Z 2 und Z 3 kumulativ, Ermittlungsverfahren), `abs3SchrankeFrei` (vier Angaben), `abs4Wert` (§ 8 Abs 4 Satz 1).
- `verwertungsverbot` für „zu Unrecht“, „bestätigt“, „anhängig“; Befund zu § 9 Abs 3 („tunlichst“, keine Frist).
- Nicht geprüft: Zitate und Trefferzahlen zur Rechtsprechung (kein Text im `.ris-cache` gefunden, RIS nicht abgefragt), die Kundmachungstage 23.1.2021, 24.12.2025, 2.7.2026, der Lean-Build.

## Erledigung

| # | Befund | Erledigung |
| --- | --- | --- |
| 1 | Frage zu § 5 als Bankpflicht | Frage umformuliert: Aufbewahrung im Kontenregister, Pflicht trifft das Finanzministerium; Ja-Antwort mit Lesart, Löschung offen |
| 2 | Ergänzungsauftrag der Registereinsicht zugeschrieben | Antwort getrennt: § 4 Abs 5 ohne Ergänzungsauftrag, § 8 Abs 3 mit |
| 3 | Würdigung der Stellungnahme (§ 9 Abs 2 Z 1) fehlt | Feld `wuerdigungStellungnahme`, gefordert nur bei `nichtInhaber` (§ 8 Abs 4); Beispiel im Modul |
| 4 | `aufZ1Gestuetzt` erlaubte Vorlage ohne Anhörungsnachweis; „Z 1a“ | Feld entfernt, Nachweis immer verlangt; „Abs 1a“ statt „Z 1a“ |
| 5 | `auskunftZulaessig` klingt nach Freigabe | Docstring und Antwort: Bewilligung (§ 9) und Form (§ 8 Abs 2) nicht geprüft |
| 6 | Unterfertigung nur durch den Leiter | Docstring nennt Bereichs-, Fachbereichsleiter und Leiter des Amtes für Betrugsbekämpfung |
| 7 | Wortlaut „die Zweifel bleiben“ | als Lesart gekennzeichnet |
| 8 | `gericht_ahndet_nie` vor 2016 „nein“ | Datumsschranke vor die Fallunterscheidung gezogen; Satz mit Hypothese `stichtag ≥ 2. 8. 2016` |
| 9 | „Seit 23. Jänner 2021 gilt das“ | „In dieser Fassung gilt das seit …; frühere Fälle offen“ |
| 10 | „hält nur, wenn alle Angaben vorliegen“ | umformuliert (Schranke steht entgegen, solange eine Angabe fehlt) |
| 11 | „nur durch die Finanzstrafbehörde“ | Antwort: Zuständigkeit; das Verfahren nach dem FinStrG ist nicht geprüft |
| 12 | „Ja, bis…“ auf „Wie lange“ | Frage umformuliert; Antwort beginnt mit Ja, wie die Regel verlangt |
| 13 | `abs3Schranke` existiert nicht | in `abs3SchrankeFrei` geändert |
| 14 | kein Ausgang „kein Rekurs“ | Konstruktor `keinRekurs` (nein: § 9 Abs 5 greift nicht) |
