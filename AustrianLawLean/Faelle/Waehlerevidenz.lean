import AustrianLawLean.WEviG.Eintragung
import AustrianLawLean.WEviG.Berichtigung
import AustrianLawLean.WEviG.Kosten

/-!
# Fall: Mira, die Wählerevidenz und der Berichtigungsantrag (fiktiver Fall)

## Sachverhalt

Mira (erfundene Person) ist Österreicherin, am 20. Mai 2010 geboren und wohnt mit Hauptwohnsitz in Graz
(Gemeinde 1). Für sie besteht eine melderechtliche Auskunftssperre; vom Wahlrecht zum Nationalrat ist sie nicht
ausgeschlossen.

* Im Februar 2024 steht sie noch nicht in der Wählerevidenz der Gemeinde, im Februar 2025 steht sie darin.
* Ein Nachbar stellt am Donnerstag, 10. Dezember 2026 einen Berichtigungsantrag auf Aufnahme einer
  Person Y, die am 31. Dezember 2011 geboren ist, in die Wählerevidenz. Die Gemeinde verständigt Y am
  Montag, 28. Dezember 2026; die Verständigung wird Y am Dienstag, 29. Dezember 2026 zugestellt.
* Mira übersiedelt später in die Nähe von Vancouver (Hauptwohnsitz im Ausland), ohne je in der Europa-Wählerevidenz
  eingetragen gewesen zu sein. Am Montag, 15. März 2032 beantragt sie ihre Eintragung nach § 3 WEviG; die Gemeinde trägt sie am selben
  Tag ein. Ihr letzter
  Hauptwohnsitz in Österreich war Graz.
* Der Bund hat für 2026 an die Gemeinden nach der Lesart des Modells 54 Cent je am 31. Dezember 2025 erfasster
  Person zu zahlen (nach der Gegenlesart 49 Cent); in Graz waren
  das (erfundene Zahl) 250 000 Personen.

## Was der Fall zeigt

* **Die Altersgrenze ist ein Stichtag zum Jahresbeginn (`mira_inland`):** Mira wird erst 2025 erfasst, obwohl sie
  am 20. Mai 2024 14 wurde; die Auskunftssperre ändert daran nichts (VfGH WIV90/2020, Anwendung).
* **Inland und Ausland erfassen denselben Jahrgang (`y_inland_und_ausland`):** Y (31. Dezember 2011) gehört 2026
  im Inland und im Ausland zum Jahrgang, der erfasst wird, 2025 noch in keinem von beiden.
* **Weihnachten verschiebt die Zwei-Wochen-Frist (`antrag_fristen`):** Die Verständigung von Y ist bis
  28. Dezember 2026 zu leisten, nicht bis 24. Dezember; die Einwendungsfrist ab Zustellung am 29. Dezember 2026
  endet am Dienstag, 12. Jänner 2027 (der Tag, an dem zwei Wochen rechnerisch enden, ist ein Werktag).
* **Auslandsösterreicherin (`mira_ausland`):** Mira wird nur auf Antrag eingetragen, in Graz (letzter
  Hauptwohnsitz im Inland, § 3 Abs 1); die Eintragung dauert höchstens zehn Jahre ohne Erklärung. Die Frist endet
  am Montag, 17. März 2042 (der 15. März 2042 ist ein Samstag); gestrichen wird frühestens am 18. März 2042, und
  die Information muss spätestens am 18. Dezember 2041 erfolgt sein (Lesart: drei Monate nach § 32 Abs 2 AVG).
* **Pauschale (`pauschale_graz`):** 250 000 mal 54 Cent sind 135 000 Euro für 2026 (Lesart des § 14 Abs 3).

## Verwendete Normen

§§ 2, 3, 7, 13, 14 WEviG 2018 (`WEviG/Eintragung.lean`, `WEviG/Berichtigung.lean`, `WEviG/Kosten.lean`),
§§ 32, 33 AVG (`AVG/Fristen.lean`).

## Nicht modelliert

Der Ausgang des Berichtigungsverfahrens, die Ermittlung der Wohnsitzgemeinde im Inland und die Feiertage nach dem
Jahr 2027 (für die Zehnjahresfrist gilt ein Wochenendkalender).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Waehlerevidenz

open WEviG Eintragung Berichtigung Kosten

/-- Mira im Inland: Februar 2024 noch nicht, Februar 2025 ja, auch mit Auskunftssperre. -/
theorem mira_inland :
    eintragbarImInland musterPerson ⟨2024, 2, 2⟩ = false ∧
    eintragbarImInland musterPerson ⟨2025, 2, 2⟩ = true ∧
    eintragbarImInland { musterPerson with melderechtlicheAuskunftssperre := false } ⟨2025, 2, 2⟩ = true := by
  decide

/-- Person Y (31. Dezember 2011): im Jahr 2026 im Inland und im Ausland im Jahrgang, der erfasst wird; im Jahr
    2025 weder noch. -/
theorem y_inland_und_ausland :
    vierzehnVorJahresbeginn ⟨2011, 12, 31⟩ ⟨2026, 3, 1⟩ = true ∧
    alterAusland ⟨2011, 12, 31⟩ ⟨2026, 3, 1⟩ = true ∧
    vierzehnVorJahresbeginn ⟨2011, 12, 31⟩ ⟨2025, 3, 1⟩ = false ∧
    alterAusland ⟨2011, 12, 31⟩ ⟨2025, 3, 1⟩ = false := by
  decide

/-- Die Fristen des Berichtigungsantrags vom 10. Dezember 2026: Verständigung bis 28. Dezember 2026; Einwendungen
    bei Zustellung am 29. Dezember 2026 bis Dienstag, 12. Jänner 2027. -/
theorem antrag_fristen :
    verstaendigungEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 10) = AVG.Fristen.tagNr 2026 12 28 ∧
    einwendungsfristEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 29) = AVG.Fristen.tagNr 2027 1 12 ∧
    AVG.Fristen.wtNr (AVG.Fristen.tagNr 2027 1 12) = 1 := by
  decide

/-- Mira im Ausland: Antrag am 15. März 2032 (Wochenendkalender), eingetragen in Graz; Ende der zehn Jahre
    17. März 2042, früheste Streichung 18. März 2042, letzte rechtzeitige Information am 18. Dezember 2041. -/
theorem mira_ausland :
    let p : Auslandsperson :=
      { geburt := ⟨2010, 5, 20⟩, oesterreicher := true, hauptwohnsitzImAusland := true,
        vomWahlrechtAusgeschlossen := false, antragGestellt := true }
    eintragbarImAusland p ⟨2032, 3, 15⟩ = true ∧
    eintragbarImAusland { p with antragGestellt := false } ⟨2032, 3, 15⟩ = false ∧
    eintragungsort ⟨none, some 1, none, []⟩ = some (1, .letzterHauptwohnsitz) ∧
    erklaerungsfristEnde ⟨[], []⟩ ⟨2032, 3, 15⟩ = (⟨2042, 3, 17⟩ : Grundlagen.Datum).toTag ∧
    fruehesteStreichung ⟨[], []⟩ ⟨2032, 3, 15⟩ = (⟨2042, 3, 18⟩ : Grundlagen.Datum).toTag ∧
    informationRechtzeitig ⟨2041, 12, 18⟩ ⟨2042, 3, 18⟩ = true ∧
    informationRechtzeitig ⟨2041, 12, 19⟩ ⟨2042, 3, 18⟩ = false := by
  decide

/-- Die Pauschale für Graz 2026: 250 000 Personen mal 54 Cent gleich 13 500 000 Cent, das sind 135 000 Euro. -/
theorem pauschale_graz :
    pauschale 2026 250000 = some 13500000 ∧ 13500000 = 135000 * 100 := by
  decide

end AustrianLawLean.Faelle.Waehlerevidenz
