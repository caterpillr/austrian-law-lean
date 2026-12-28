# Review HG 2005: Prüfungen, Studienbeitrag, Beurlaubung (§§ 36, 43 bis 46, 52, 58, 59, 61, 69 bis 71, 80)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten. Zuerst die Normtexte, dann die Module gelesen.

Pfade: `P` = AustrianLawLean/HG/Pruefungen.lean, `B` = …/HG/Beitrag.lean, `U` = …/HG/Beurlaubung.lean, `F` = AustrianLawLean/Fragen/PaedagogischeHochschuleStudium.lean. F1, F3 und F4 mit `#eval` nachgerechnet; die übrigen aus den Definitionen gelesen.

## Funde (Klasse 1 falsches Ergebnis, 2 irreführende Aussage, 3 klein, 4 Prosa)

**F1 (1). Beurlaubung auch nach Semesterende „rechtzeitig“.** `U:rechtzeitig`. § 58 Abs 2 Satz 2: „auch **während des Semesters**“. `rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2027,5,1⟩, .ja⟩ = .ja`, obwohl das Wintersemester am 28. 2. 2027 endet (§ 36).
Vorschlag: nach Semesterende `nein` (Winter: letzter Februartag j+1, Sommer: 30. 9.), freier Endtag allenfalls `offen`; Grenzbeispiele.

**F2 (1). § 59 Abs 1 Z 9 gilt nicht für jedes Bachelorstudium der Berufsbildung.** `F:frage_kuendigung`, Doc `U:ausscheidenLoescht`. Z 9 nennt nur die Fachbereiche duale Berufsausbildung sowie Technik und Gewerbe, Erziehung/Bildungs- und Entwicklungsbegleitung, Soziales, und die facheinschlägige Studien ergänzenden Studien. Die Antwort „Ja“ ist für andere Fachbereiche falsch. Vorschlag: Fachbereich in Frage und Antwort nennen; im Doc die Einschränkung (und bei § 61 Z 8 den Hochschullehrgang) als Voraussetzung ausweisen.

**F3 (1). Umkehrschluss: ohne Schuld ist der Beitrag nicht schon geschuldet.** `B:nachforderungCent`. § 71 Abs 4 regelt nur den schuldhaft veranlassten Erlass. `.nein` gibt `some 36336` („zu entrichtender Betrag“), auch bei rechtmäßigem Erlass. Vorschlag: `.nein` → `none` (Abs 4 greift nicht), Beispiel anpassen.

**F4 (2). Offene Lesart zu § 69 Abs 4 im Code entschieden.** `B:beitragMehrereStudien`, `mehrfach_nur_einmal`. Der Satz sagt „nur einmal“, nicht, ob überhaupt zu zahlen ist, wenn die Studienzeit nur in einem von mehreren Studien überschritten ist. `[0, 36336]` → `36336`; unter „Lesarten“ steht nichts. Vorschlag: bei gemischter Liste `none`, oder Lesart mit Gegenlesart ausweisen.

**F5 (2). Alte Fassung § 58: Behinderung.** `U:Grund.gesetzlichAlt`, `U:43` („der Grund der Z 6 kam erst mit BGBl. I Nr. 93/2021 hinzu“). Die dort als frühere Fassung zitierte `NOR40232437` (im RIS zum 1. 6. und 30. 9. 2021) **enthält** Z 6; ohne Z 6 ist `NOR40196596` (1. 3. 2021). `rechtzeitig ⟨.behinderung, .winter, 2021, …⟩ = .nein` ist damit für die zitierte Fassung falsch. Ob „Tag vor dem Inkrafttreten“ (§ 80 Abs 20 Z 4) diese Fassung meint, ist offen. Vorschlag: Behinderung nach altem Recht mitzählen oder `offen`, Kopf und Prüfblatt berichtigen.

**F6 (2). Zeitpunkt des Erlöschens fehlt in der Antwort.** `F:frage_kuendigung`. Wer am 10. 12. 2026 ausscheidet, verliert die Zulassung erst mit Ende des Semesters (28. 2. 2027), außer bei vorzeitiger Auflösung nach § 34 Abs 3 VBG (§ 59 Abs 1 Z 9, schon als `Erloeschen.erloeschenZ9` modelliert). „Erlischt“ ohne Zeitpunkt führt irre. Vorschlag: Satz und zweites Konjunkt ergänzen.

**F7 (2). Doc sagt das Gegenteil des Rückgabewerts.** `B:lehrgangsbeitragFrei`: Frage „Fallen … Lehrgangsbeiträge an? `nein` …“, der Wert für diesen Fall ist `.ja` (frei). Vorschlag: „Ist die Teilnahme beitragsfrei? `ja` …“.

**F8 (3). COVID-Fristen 2020 nicht berücksichtigt.** `P:antragsfristEnde44` rechnet für jedes frühere Datum zwei Wochen. § 2 Abs 1 Z 1 COVID-19-VwBG (`NOR40222503`): 22. 3. bis 30. 4. 2020 zählen bei verfahrenseinleitenden Anträgen nicht. Bekanntgabe 16. 3. 2020, Antrag 20. 4. 2020: Modell `false`. Das Prüfblatt („nicht einschlägig“) stimmt nicht. Vorschlag: vor dem 1. 5. 2020 nicht rechnen oder `Grundlagen`-Baustein zur Hemmung verwenden, mindestens „Nicht modelliert“.

**F9 (3). Altes Recht, erloschene Zulassung.** `P:aufzuheben`: `.erloschenZ3` vor 2022/23 gibt `.nein`. Der alte Text nennt „die oder den Studierenden“ und sagt zu Erloschenen nichts; bei der letzten Wiederholung stellt sich die Frage immer. Vorschlag: `offen`.

**F10 (3). § 69 Abs 1 Z 4 (§ 38d) fehlt für 2022 bis 30. 9. 2024.** `B` rechnet ab 1. 10. 2022, `Studium` kennt das Erweiterungsstudium nach § 38d (acht Semester) nicht. Vorschlag: „Nicht modelliert“ oder Konstruktor mit Stichtag.

**F11 (3). Stillschweigend erfüllte Voraussetzungen.** `B:Gruppe`: Abs 1 und 2 gelten nur für **ordentliche** Studierende, das sagen die Konstruktor-Docs nicht. `B:rueckerstattung`: „bereits bezahlt“ ist keine Eingabe. `B:Hinderung`: nur ein zusammenhängender Zeitraum; zwei Zeiträume mit zusammen mehr als zwei Monaten sind nicht darstellbar. Vorschlag: ausweisen oder Felder ergänzen.

**F12 (3). Identität und Konstante als Modell** (AGENTS.md 3.2): `P:alteBeurteilungNichtig`, `B:befreiungAnspruch`. Vorschlag: nur im Doc bzw. mit Eingaben führen.

**F13 (4). Prosa.**
- `P:beispiel_zwoelf_monate`: Doc „am 18. 1. `nein`“, der Satz prüft den 16. 1. 2027.
- `P` Befund „hindert die vierte Antrittsentscheidung nicht immer“ ist unverständlich; gemeint ist: nach vier negativen Antritten steht der fünfte auch ohne Kenntnis der Satzung zu.
- `P:praktikumWiederholbar`: Doc „Zahl der Wiederholungen“, Ergebnis ist eine `Wertung`.
- `P:Antritt`: „Ein negativer Antritt“, das Feld `nichtigErklaert` betrifft aber typisch eine zuvor positive Beurteilung.
- `P` Kopf: § 63 (`NOR40237323`) unter „Fassung“, im Modul nicht verwendet.
- `B:drittstaat_ab_erstem_semester`: „ab dem ersten Semester“, bewiesen nur für `n = 1`; `∀ n` beweisen.
- Vorbestand, neben dem neuen Abschnitt in `HG/Erloeschen.lean`: `beispiel_z9` wendet die Semesterende-Regel auf den 15. 11. 2026 an; die Fassung davor (`NOR40237296`) hatte diese Regel nicht.

## Prüfblatt und Stichproben

- Nachgelesen, stimmt: § 43 (nur Mentorin ergänzt), § 46 Abs 5 und 7 unverändert, § 45 Abs 1 Z 2 (früher „unerlaubte Hilfsmittel“). Stimmt nicht: COVID „nicht einschlägig“ (F8) und „§ 58 alt … ohne Z 6“ (F5).
- Judikatur wiederholt: „HG §69“ VwGH 0, „HG §71“ BVwG 0, „HG §58“ BVwG 1 (W208 2350516-1; Volltext gelesen, Wiedergabe im Kopf trifft zu).
- Stichtage bestätigt: § 59 zum 2. 12. 2026 `NOR40237296`, zum 3. 12. 2026 `NOR40282030`. Fristen 8. 2. 2027 und 29./31. 10. 2022, „mehr als zwei Monate/Semester/Hälfte“ und vierter/fünfter Antritt: keine Abweichung. `tools/zitate.py`: OK.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| F1 | `Beurlaubung.rechtzeitig`: neues `semesterEnde`; nach Semesterende `nein`. |
| F2, F6 | Voraussetzung im Docstring von `ausscheidenLoescht`; `frage_kuendigung` nennt Fachbereich, Semesterende und § 34 Abs 3 VBG. |
| F3 | `nachforderungCent` gibt ohne Verschulden `none`. |
| F4 | `beitragMehrereStudien` gibt bei verschiedenen Beträgen `none`; Lesart im Kopf. |
| F5 | Frühere Fassung von § 58 mit Z 6 (`Grund.gesetzlichAlt`, Kopf, Beispiel). |
| F7 | Docstring von `lehrgangsbeitragFrei` berichtigt. |
| F8 | `antrag44Rechtzeitig` ist eine `Wertung`; in der COVID-Zeit 2020 nach dem gerechneten Ende `offen`. |
| F9 | Erloschene Zulassung vor 2022/23: `offen`. |
| F10 | § 38d unter „Nicht modelliert“. |
| F11 | Ordentliche Studierende und ein Hinderungszeitraum als Annahmen; `bezahlt` ist Eingabe von `rueckerstattung`. |
| F12 | `alteBeurteilungNichtig` und `befreiungAnspruch` gestrichen. |
| F13 | Prosa berichtigt, `drittstaat_ab_erstem_semester` für jedes Semester; `Erloeschen.beispiel_z9` mit Daten nach dem 3. Dezember 2026, Kopfnotiz zur Zeitregel. |
