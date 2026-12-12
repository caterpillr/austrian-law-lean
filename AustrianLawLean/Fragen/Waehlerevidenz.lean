import AustrianLawLean.WEviG.Eintragung
import AustrianLawLean.WEviG.Berichtigung
import AustrianLawLean.WEviG.Kosten

/-!
# Fragen: Wählerevidenz

Beispielfragen an die Module zum Wählerevidenzgesetz 2018 (`WEviG/Eintragung.lean`, `WEviG/Berichtigung.lean`,
`WEviG/Kosten.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.Waehlerevidenz

/-! ## Eintragung -/

open WEviG.Eintragung in
/-- **Frage:** Ich bin Österreicherin, am 20. Mai 2010 geboren, wohne mit Hauptwohnsitz in meiner Gemeinde und bin
    nicht vom Wahlrecht ausgeschlossen. Stehe ich schon im Februar 2024 in der Wählerevidenz?
    **Antwort:** Nein, im Februar 2024 noch nicht: Sie müssen das 14. Lebensjahr vor dem 1. Jänner des Jahres der
    Eintragung vollendet haben (§ 2 Abs 1 WEviG), das ist bei Ihnen am 20. Mai 2024 der Fall; im Februar 2025
    werden Sie erfasst. Wer am 31. Dezember 2009 geboren ist, wird schon 2024 erfasst. Angenommen: kein Ausschluss
    vom Wahlrecht zum Nationalrat. -/
theorem frage_vierzehn_jahre :
    eintragbarImInland musterPerson ⟨2024, 2, 2⟩ = false ∧
    eintragbarImInland musterPerson ⟨2025, 2, 2⟩ = true ∧
    eintragbarImInland { musterPerson with geburt := ⟨2009, 12, 31⟩ } ⟨2024, 2, 2⟩ = true := by
  decide

open WEviG.Eintragung in
/-- **Frage:** Ich habe eine Auskunftssperre im Melderegister, weil ich Angst vor einem Ex-Partner habe. Darf mich
    die Gemeinde trotzdem in die Wählerevidenz eintragen?
    **Antwort:** Ja, die Eintragung hängt nach § 2 Abs 1 WEviG nicht von einer Auskunftssperre ab. Der VfGH hat zum
    Wiener Wählerverzeichnis entschieden, dass für eine Ausnahme von der öffentlichen Einsicht für Personen mit
    Auskunftssperre keine gesetzliche Grundlage besteht (VfGH WIV90/2020); die Übertragung auf § 2 WEviG ist eine
    Anwendung dieser Entscheidung. Angenommen: alle Voraussetzungen des § 2 Abs 1 sind erfüllt. -/
theorem frage_auskunftssperre :
    eintragbarImInland musterPerson ⟨2025, 2, 2⟩ = true ∧
    eintragbarImInland { musterPerson with melderechtlicheAuskunftssperre := false } ⟨2025, 2, 2⟩ = true := by
  decide

open WEviG.Eintragung in
/-- **Frage:** Ich bin Österreicherin, lebe seit Jahren in Kanada und war nie in der Europa-Wählerevidenz. Mein
    letzter Hauptwohnsitz in Österreich war Linz (Gemeinde 4). Komme ich auch ohne Antrag in die Wählerevidenz?
    **Antwort:** Nein, Auslandsösterreicher werden nur auf Antrag eingetragen (§ 3 Abs 1 WEviG); mit Antrag in die
    Wählerevidenz der Gemeinde Ihres letzten Hauptwohnsitzes im Inland (Linz), weil es keine Eintragung in der
    Europa-Wählerevidenz gibt. Angenommen: sonst alle Voraussetzungen erfüllt. -/
theorem frage_antrag_ausland :
    let p : Auslandsperson :=
      { geburt := ⟨2000, 4, 3⟩, oesterreicher := true, hauptwohnsitzImAusland := true,
        vomWahlrechtAusgeschlossen := false, antragGestellt := false }
    eintragbarImAusland p ⟨2026, 6, 15⟩ = false ∧
    eintragbarImAusland { p with antragGestellt := true } ⟨2026, 6, 15⟩ = true ∧
    eintragungsort ⟨none, some 4, none, []⟩ = some (4, .letzterHauptwohnsitz) := by
  decide

open WEviG.Eintragung in
/-- **Frage:** Ich bin am Montag, 16. März 2026 aus dem Ausland in die Wählerevidenz eingetragen worden. Muss ich
    die Erklärung, dass ich weiter dort wohne, spätestens am 16. März 2036 abgeben?
    **Antwort:** Nein, die Frist von zehn Jahren (§ 3 Abs 3 WEviG) endet nach § 32 Abs 2 AVG mit dem Ablauf des
    16. März 2036, das ist ein Sonntag; sie endet deshalb nach § 33 Abs 2 AVG am Montag, 17. März 2036. Die
    Gemeinde muss Sie spätestens drei Monate vor der Streichung informieren (Lesart: gerechnet nach § 32 Abs 2
    AVG). Angenommen: Wochenendkalender, Feiertage nach 2027 sind nicht berücksichtigt. -/
theorem frage_zehn_jahre :
    erklaerungsfristEnde ⟨[], []⟩ ⟨2026, 3, 16⟩ = (⟨2036, 3, 17⟩ : Grundlagen.Datum).toTag ∧
    erklaerungsfristEnde ⟨[], []⟩ ⟨2026, 3, 16⟩ ≠ (⟨2036, 3, 16⟩ : Grundlagen.Datum).toTag := by
  decide

/-! ## Berichtigung -/

open WEviG.Berichtigung in
/-- **Frage:** Jemand hat beantragt, meinen Nachbarn in die Wählerevidenz aufzunehmen (Berichtigungsantrag), er langte am
    Donnerstag, 10. Dezember 2026 bei der Gemeinde ein. Muss die Gemeinde den Nachbarn schon bis Donnerstag,
    24. Dezember 2026 verständigen?
    **Antwort:** Nein, die Frist von zwei Wochen (§ 7 Abs 1 WEviG) würde am 24. Dezember 2026 enden; dieser Tag ist
    nach § 33 Abs 2 AVG frei, ebenso Christtag, Stefanitag (Samstag) und der Sonntag; die Frist endet am
    Montag, 28. Dezember 2026. Angenommen: Berichtigungsantrag zur Aufnahme einer Person (§ 7 Abs 1); das Modell lässt die Frist für Anträge auf
    Streichung gleich laufen. -/
theorem frage_weihnachten :
    verstaendigungEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 10) = AVG.Fristen.tagNr 2026 12 28 ∧
    verstaendigungEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 10) ≠ AVG.Fristen.tagNr 2026 12 24 := by
  decide

/-! ## Kosten -/

open WEviG.Kosten in
/-- **Frage:** Wie viel zahlt der Bund für das Jahr 2026 an die Gemeinden für die Wählerevidenz, wenn am
    31. Dezember 2025 rund 6,4 Millionen Personen erfasst waren?
    **Antwort:** 3 456 000 Euro, nämlich 54 Cent je Person (§ 14 Abs 1 WEviG mit Anmerkung 1: 54 Cent ab 1. Mai
    2026). Das gilt nach der Lesart des Modells, dass für ein Kalenderjahr der am 31. Dezember dieses Jahres geltende
    Satz anzuwenden ist (§ 14 Abs 3 letzter Satz); nach der Gegenlesart (Satz vom 31. Dezember 2025, 49 Cent) wären es
    3 136 000 Euro. Die Zahl der erfassten Personen ist hier angenommen. -/
theorem frage_pauschale_2026 :
    pauschale 2026 6400000 = some 345600000 ∧ 345600000 = 3456000 * 100 ∧
    (WEviG.Kosten.satzFuerJahr 2025).map (· * 6400000) = some 313600000 ∧ 313600000 = 3136000 * 100 := by
  decide

end AustrianLawLean.Fragen.Waehlerevidenz
