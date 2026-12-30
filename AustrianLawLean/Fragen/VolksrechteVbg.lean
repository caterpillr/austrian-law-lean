import AustrianLawLean.VbgVolksabstG.Abstimmung
import AustrianLawLean.VbgVolksabstG.Befragung

/-!
# Fragen: Volksbegehren und Volksabstimmung in Vorarlberg

Beispielfragen an die Module `VbgVolksabstG.Abstimmung`, `VbgVolksabstG.Gemeinde` und `VbgVolksabstG.Befragung` (Landes-Volksabstimmungsgesetz Vorarlberg, Gesetzesnummer 20000076, Fassung in Kraft am
29. Dezember 2026). Die Antworten gelten im Modell (siehe die Dateiköpfe der Module), nicht für jeden Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksrechteVbg

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie wollen in Vorarlberg eine Volksabstimmung per Stimmkarte mitmachen, Abstimmungstag ist der Sonntag 7. Februar 2027. Können Sie die
Stimmkarte am Donnerstag, 4. Februar 2027, schriftlich beantragen?
**Antwort:** Nein, außer die Stimmkarte kann persönlich an eine von Ihnen bevollmächtigte Person übergeben werden. Dann ist der schriftliche Antrag
bis Freitag, 5. Februar 2027, 12.00 Uhr, zulässig (§ 49 Abs 3 des Landes-Volksabstimmungsgesetzes). Ohne Übergabe endet die schriftliche Frist am
Mittwoch, 3. Februar 2027. -/
theorem frage_vbg_stimmkarte_donnerstag :
    AustrianLawLean.VbgVolksabstG.stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 4⟩ false = .nein ∧
      AustrianLawLean.VbgVolksabstG.stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 4⟩ true = .ja := by
  decide +kernel

/-- **Frage:** Ihr Volksbegehren wurde in Vorarlberg von der Landeswahlbehörde abgewiesen. Bekommen Sie die Kaution zurück?
**Antwort:** Ja, die Hälfte, also 360 Euro von 720 Euro (§ 9 Abs 2 des Landes-Volksabstimmungsgesetzes). Ganz zurück gibt es sie nur, wenn das
Volksbegehren zustande kommt oder Sie den Antrag zurückziehen. Die Hälfte gibt es auch, wenn im Eintragungsverfahren wenigstens die Hälfte der
erforderlichen Unterschriften zusammenkommt. -/
theorem frage_vbg_kaution_abgewiesen :
    AustrianLawLean.VbgVolksabstG.kautionErstattung false false true false = 360 ∧
      AustrianLawLean.VbgVolksabstG.kautionErstattung false true false false = 720 := by
  decide

/-- **Frage:** Der Landtag hat in Vorarlberg eine Volksabstimmung beschlossen, und die Landesregierung hat davon am 3. Jänner 2027 erfahren (Kenntnis). Darf die
Abstimmung am Sonntag, 2. Mai 2027, stattfinden?
**Antwort:** Nein. Zwischen der Kenntnis der Landesregierung (hier 3. Jänner 2027, der Tag selbst zählt nicht mit) und dem Abstimmungstag dürfen höchstens 16 Wochen liegen (§ 39 Abs 4 des
Landes-Volksabstimmungsgesetzes); der 2. Mai 2027 ist der 119. Tag danach. Liegen außerordentliche Verhältnisse vor, für die der Text eine
längere Frist nennt (§ 39 Abs 4 Satz 3), ist das offen. Der Sonntag 25. April 2027 wäre zulässig. -/
theorem frage_vbg_16_wochen :
    AustrianLawLean.VbgVolksabstG.abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2027, 5, 2⟩ .nein .nein = .nein ∧
      AustrianLawLean.VbgVolksabstG.abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2027, 5, 2⟩ .nein .ja = .offen ∧
      AustrianLawLean.VbgVolksabstG.abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2027, 4, 25⟩ .nein .nein = .ja := by
  decide +kernel

/-- **Frage:** Ihre Gemeinde in Vorarlberg hat 2 000 Stimmberechtigte. Genügen 374 Unterstützungserklärungen für eine Volksabstimmung in der
Gemeinde?
**Antwort:** Nein, Sie brauchen mindestens 375. Gezählt werden 20 % der ersten 1 500 und 15 % der restlichen 500 Stimmberechtigten
(§ 61 Abs 1 des Landes-Volksabstimmungsgesetzes). -/
theorem frage_vbg_gemeinde_unterstuetzer :
    AustrianLawLean.VbgVolksabstG.unterstuetzungGenuegt 2000 374 = false ∧ AustrianLawLean.VbgVolksabstG.unterstuetzungGenuegt 2000 375 = true := by
  decide

/-- **Frage:** Die Gemeindevertretung Ihrer Gemeinde in Vorarlberg lehnt ab, eine von genügend Unterstützern verlangte Volksabstimmung
durchzuführen. Ist die Sache damit erledigt?
**Antwort:** Nein, dann findet anstelle der Volksabstimmung eine Volksbefragung statt. Die Ablehnung ist zu begründen und zu veröffentlichen
(§ 62 Abs 5 und § 86 Abs 1 lit d des Landes-Volksabstimmungsgesetzes). -/
theorem frage_vbg_abgelehnte_abstimmung :
    AustrianLawLean.VbgVolksabstG.gvFolge false .ablehnen = .volksbefragungStattdessen ∧
      AustrianLawLean.VbgVolksabstG.befragungAnzuordnen ⟨false, false, false, 1000, 0, true⟩ = true := by
  decide

/-- **Frage:** In Ihrer Vorarlberger Gemeinde wird eine Volksabstimmung über die Widmung Ihres Grundstücks beantragt. Können Sie sich als
Eigentümer in dem Verfahren über die Zulässigkeit als Partei beteiligen?
**Antwort:** Nein, so hat das Landesverwaltungsgericht Vorarlberg 2020 zur damaligen Fassung des Gesetzes entschieden (LVwG-375-1/2020-R11). Die
Entscheidung betrifft raumplanungsrechtliche Fragen (§ 60 Abs 1 des Landes-Volksabstimmungsgesetzes). -/
theorem frage_vbg_eigentuemer_partei :
    AustrianLawLean.VbgVolksabstG.parteistellungZulaessigkeit .eigentuemerBeiWidmungsfrage = .nein := by
  decide

/-- **Frage:** Sie wollen in Vorarlberg eine Volksbefragung auf Landesebene. Reichen dafür 5 000 Unterstützungserklärungen, die Sie innerhalb der
festgesetzten Frist vorlegen?
**Antwort:** Ja, mit 5 000 Erklärungen samt der Bestätigung des Bürgermeisters ist die Befragung durchzuführen (§ 74 Abs 1 und § 75 Abs 1 des
Landes-Volksabstimmungsgesetzes). Voraussetzung ist, dass der Antrag zuvor für zulässig erklärt wurde. -/
theorem frage_vbg_befragung_5000 :
    AustrianLawLean.VbgVolksabstG.befragungDurchzufuehren 5000 ⟨2027, 3, 1⟩ ⟨2027, 5, 9⟩ false = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.VolksrechteVbg
