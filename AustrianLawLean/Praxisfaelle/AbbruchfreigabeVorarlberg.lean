import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StGG.Eigentum

/-!
# Praxisfall 30: Abbruch eines Gebäudes, Freigabe nur nach Orts- und Landschaftsbild (VfGH G86/2026, Vlbg Baugesetz)

Eine Gesellschaft will ein altes Wohnhaus in Dornbirn abbrechen; die Bürgermeisterin untersagt den Abbruch, weil er das Orts- und Landschaftsbild beeinträchtige. Der VfGH hebt in einem von Amts wegen eingeleiteten Gesetzesprüfungsverfahren § 17 Abs 3 und § 17 Abs 6 des Vorarlberger Baugesetzes als
verfassungswidrig auf: Die Freigabe des Abbruchs hänge ausschließlich vom öffentlichen Interesse am Orts- und Landschaftsbild und von gegenläufigen Gemeinwohlinteressen ab, die wirtschaftlichen Interessen des Eigentümers kämen von vornherein nicht in Betracht. Der Fall rechnet nach, was das Modell (`StGG/Eigentum.lean`) mit den Wertungen
des Gerichts ergibt. **Es ist keine Widmung** (G86/2026 betrifft die Freigabe des Abbruchs eines Gebäudes, nicht die Widmung von Grundstücken); eine Rückwidmung behandelt VfGH V41/2013 (Landesrecht, nicht modelliert).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH G86/2026 (G86/2026-11), 30. 9. 2026 (ein Mittwoch)
* **ECLI:** ECLI:AT:VFGH:2026:G86.2026
* **RIS-Dokumentnummer:** JFT_20260930_26G00086_00 (Rechtssatz: JFR_20260930_26G00086_01; Anlassfall E396/2025: JFR_20260930_25E00396_01)
* **Angewandter Rechtssatz (RIS):** „Die in Prüfung gezogene Regelung bewirkt daher einen unverhältnismäßigen und sohin verfassungswidrigen Eingriff in das Eigentumsgrundrecht, weil ihr zufolge für die behördliche Entscheidung über die ‚Freigabe‘ des Abbruches eines Gebäudes ausschließlich das öffentliche Interesse am Schutz des Orts- und Landschaftsbildes sowie allenfalls gegenläufige Gemeinwohlinteressen ausschlaggebend sind, die Berücksichtigung der wirtschaftlichen Interessen des Eigentümers hingegen von vornherein nicht in Betracht kommt.“
* **Tragende Stelle (Volltext, Rn 24):** „Nach der ständigen Rechtsprechung des Verfassungsgerichtshofes […] gilt der erste Satz des Art5 StGG auch für Eigentumsbeschränkungen. Der Gesetzgeber kann aber angesichts des in Art1 1. ZPEMRK enthaltenen Gesetzesvorbehaltes Eigentumsbeschränkungen verfügen, soweit die Eigentumsbeschränkung im öffentlichen Interesse liegt […] und nicht unverhältnismäßig ist […].“
* **Spruch:** § 17 Abs 3 Vorarlberger Baugesetz, LGBl Nr 52/2001, und § 17 Abs 6, LGBl Nr 52/2001 idF LGBl Nr 23/2003, werden als verfassungswidrig aufgehoben; die Aufhebung tritt mit Ablauf des 31. Oktober 2027 in Kraft; frühere Bestimmungen treten nicht wieder in Kraft. § 19 lit k idF LGBl Nr 29/2011 sowie § 17 Abs 2, § 33 Abs 2 und 3 werden nicht aufgehoben.
  Auch der Gleichheitssatz (Art 7 Abs 1 B-VG, Art 2 StGG) ist verletzt (Rn 34).

## Sachverhalt

Nach der Darstellung der Entscheidung (Anlassverfahren, Rn 2 bis 7): Die beschwerdeführende Gesellschaft ist Eigentümerin eines Grundstücks in der Katastralgemeinde Dornbirn. Mit Eingabe vom 8. Jänner 2024 zeigt sie den beabsichtigten Abbruch des darauf stehenden Wohnhauses an (§ 19 lit k des Baugesetzes). Mit Schreiben vom
19. Februar 2024 teilt die Bürgermeisterin mit, eine „Freigabe“ sei wegen einer negativen Stellungnahme des Amtssachverständigen nicht möglich. Auf den Antrag vom 12. Juni 2024 untersagt die Bürgermeisterin mit Bescheid vom 1. Juli 2024 den Abbruch. Das Landesverwaltungsgericht Vorarlberg weist die Beschwerde mit Erkenntnis vom 7. Jänner 2025 ab (das Gebäude sei ein
Rheintalhaus mit erhaltenswerter Charakteristik). Der VfGH beschließt am 12. März 2026, die Bestimmungen von Amts wegen zu prüfen; er entscheidet am 30. September 2026.

## Wertungen des Gerichts

* **Eigentumsbeschränkung (Wertung des VfGH):** Der VfGH spricht von einer „Eigentumsbeschränkung“, nicht von einer Enteignung. Das Modell setzt: Eigentumsrecht nicht entzogen, keine Vermögensverschiebung, keine Wirkung wie eine Entziehung (`nein`); Einordnung `eigentumsbeschraenkung`.
* **Öffentliches Interesse (Wertung des VfGH, Rn 25):** „der Schutz des Orts- und Landschaftsbildes“ liegt „im öffentlichen Interesse“: `ja`.
* **Wirtschaftliche Interessen (Wertung des VfGH, Rn 33):** Sie kommen „von vornherein nicht in Betracht“: `nein`. Ob die Last für die Gesellschaft wirtschaftlich zumutbar wäre und wie die übrige Abwägung ausfiele, hat der VfGH nicht entschieden: `offen`.
* **Ergebnis des Gerichts:** unverhältnismäßiger, verfassungswidriger Eingriff. **Entschädigung:** nicht Gegenstand (`offen`).

## Ergebnis

Spruch: Aufhebung der beiden Bestimmungen, Inkrafttreten der Aufhebung mit Ablauf des 31. 10. 2027; im Anlassfall wird das Erkenntnis des Landesverwaltungsgerichts aufgehoben (E396/2025). Das Modell kommt mit den Wertungen des Gerichts zum selben Ergebnis: **verletzt, unverhältnismäßig** (`ergebnis_nach_g86`). **Die Regelung ist nicht deshalb
zulässig, weil sie die wirtschaftlichen Interessen berücksichtigte**: Mit bejahter Berücksichtigung bleibt das Ergebnis `offen` an der Verhältnismäßigkeit (`gegenprobe`); der VfGH sagt nur, dass die Außerachtlassung unverhältnismäßig ist.

## Verwendete Module

* `AustrianLawLean.StGG.Eigentum`: `pruefeEigentum`, `Eingriffsfall`, `Massnahme`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `wochentag`

## Nicht nachgerechnet

* Der Gleichheitssatz (Rn 34), die Prüfung von § 19 lit k und § 33 Abs 2 und 3 (nicht aufgehoben), das Verhältnis zu den §§ 45 bis 47 des Baugesetzes (Erhaltungspflicht, Beseitigung), VfSlg 20.052/2016 (Holzschindeln) und VfSlg 13.587/1993 (nur zitiert nach der Wiedergabe im Volltext), die Verbindung zum Denkmalschutz (`DMSG/*`) und alles, was nach der Entscheidung geschah.
* Die Zeiträume vor der Entscheidung (Verwaltungsverfahren) sind nach der Darstellung der Entscheidung durchgerechnet, nicht mit dem Akt verglichen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.AbbruchfreigabeVorarlberg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StGG.Eigentum

/-- Eingabe der Anzeige (Montag), Mitteilung der Bürgermeisterin (Montag), Antrag auf Entscheidung (Mittwoch), Bescheid (Montag), Erkenntnis des Landesverwaltungsgerichts (Dienstag), Prüfungsbeschluss (Donnerstag),
    Entscheidung (Mittwoch), Ablauf der Aufhebungsfrist (Sonntag). -/
theorem wochentage :
    (Datum.mk 2024 1 8).wochentag = 0 ∧ (Datum.mk 2024 2 19).wochentag = 0 ∧ (Datum.mk 2024 6 12).wochentag = 2 ∧
    (Datum.mk 2024 7 1).wochentag = 0 ∧ (Datum.mk 2025 1 7).wochentag = 1 ∧ (Datum.mk 2026 3 12).wochentag = 3 ∧
    (Datum.mk 2026 9 30).wochentag = 2 ∧ (Datum.mk 2027 10 31).wochentag = 6 := by
  decide

/-- Die Fristen: 42 Tage von der Anzeige bis zur Mitteilung, 175 Tage bis zum Bescheid, 190 Tage vom Bescheid bis zum Erkenntnis des Landesverwaltungsgerichts, 202 Tage vom Prüfungsbeschluss bis zur Entscheidung, 396 Tage von der Entscheidung bis zum Ablauf
    der Aufhebungsfrist. Grenzen: Der Ablauf ist der 31. 10. 2027; der Tag davor (30. 10.) liegt 395, der Tag danach (1. 11.) 397 Tage nach der Entscheidung. -/
theorem fristen :
    (Datum.mk 2024 2 19).toTag - (Datum.mk 2024 1 8).toTag = 42 ∧ (Datum.mk 2024 7 1).toTag - (Datum.mk 2024 1 8).toTag = 175 ∧
    (Datum.mk 2025 1 7).toTag - (Datum.mk 2024 7 1).toTag = 190 ∧ (Datum.mk 2026 9 30).toTag - (Datum.mk 2026 3 12).toTag = 202 ∧
    (Datum.mk 2027 10 31).toTag - (Datum.mk 2026 9 30).toTag = 396 ∧
    (Datum.mk 2027 10 30).toTag - (Datum.mk 2026 9 30).toTag = 395 ∧ (Datum.mk 2027 11 1).toTag - (Datum.mk 2026 9 30).toTag = 397 := by
  decide

/-- Die Maßnahme nach der Wertung des Gerichts: eine Eigentumsbeschränkung. -/
def abbruchuntersagung : Massnahme :=
  { eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .nein }

/-- Der Sachverhalt mit den Wertungen des VfGH: Eigentum geschützt, Landesgesetz vorhanden, öffentliches Interesse `ja` (Rn 25), wirtschaftliche Interessen nicht berücksichtigt `nein` (Rn 33);
    Zumutbarkeit und übrige Abwägung nicht entschieden. Die Eigentümerin ist eine Gesellschaft (juristische Person): Art 5 StGG und Art 1 des 1. ZP gelten für sie. -/
def sachverhaltG86 : Eingriffsfall :=
  { massnahme := abbruchuntersagung, eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .ja, oeffentlichesInteresse := .ja,
    wirtschaftlicheInteressenBeruecksichtigt := .nein }

/-- Das Ergebnis nach den Wertungen des VfGH: Eigentumsbeschränkung, verletzt (unverhältnismäßig); die Entschädigung ist offen (nicht Gegenstand). -/
theorem ergebnis_nach_g86 :
    pruefeEigentum sachverhaltG86 =
      { einordnung := .eigentumsbeschraenkung, ergebnis := .verletzt .unverhaeltnismaessig, entschaedigung := .offen } := by
  decide

/-- Gegenprobe: Würden die wirtschaftlichen Interessen berücksichtigt (`ja`), bleibt das Ergebnis `offen` an der Verhältnismäßigkeit (Zumutbarkeit und übrige Abwägung sind nicht entschieden): Die Regelung wäre nicht schon deshalb zulässig. Und ohne öffentliches
    Interesse (`nein`) wäre sie verletzt (kein legitimes Ziel), ohne Gesetz ebenfalls. -/
theorem gegenprobe :
    (pruefeEigentum { sachverhaltG86 with wirtschaftlicheInteressenBeruecksichtigt := .ja }).ergebnis = .offen .verhaeltnismaessigkeit ∧
    (pruefeEigentum { sachverhaltG86 with wirtschaftlicheInteressenBeruecksichtigt := .ja, oeffentlichesInteresse := .nein }).ergebnis
      = .verletzt .keinLegitimesZiel ∧
    (pruefeEigentum { sachverhaltG86 with gesetzlicheGrundlage := .nein }).ergebnis = .verletzt .keineGesetzlicheGrundlage := by
  decide

end AustrianLawLean.Praxisfaelle.AbbruchfreigabeVorarlberg
