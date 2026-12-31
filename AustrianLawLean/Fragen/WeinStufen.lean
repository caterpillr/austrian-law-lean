import AustrianLawLean.WeinG.Qualitaetsstufen
import AustrianLawLean.WeinG.Pruefnummer
import AustrianLawLean.WeinG.Strafen
import AustrianLawLean.WeinG.Lese

/-!
# Fragen: Wein (Qualitätsstufen, Prüfnummer, Lese, Strafen)

Beispielfragen an `WeinG/Qualitaetsstufen.lean`, `WeinG/Pruefnummer.lean`, `WeinG/Lese.lean` und `WeinG/Strafen.lean`
(§§ 9 bis 12, 25, 57, 61 Weingesetz 2009). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WeinStufen

open AustrianLawLean.WeinG
open AustrianLawLean.WeinG.Qualitaetsstufen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)

/-- **Frage:** Ihr Wein in Österreich hat 8,0 % vol Alkohol. Dürfen Sie ihn als Qualitätswein verkaufen?
    **Antwort:** Nein, außer er ist ein Prädikatswein: Qualitätswein braucht mindestens 9,0 % vol, Prädikatswein
    mindestens 5,0 % vol. Die anderen Voraussetzungen müssen in beiden Fällen auch erfüllt sein (§ 10 Abs 1 Weingesetz 2009). -/
theorem frage_alkohol_qualitaetswein :
    qualitaetswein ⟨2026, 9, 1⟩ false { musterWein with alkohol := 80 } = .nichtErfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ true { musterWein with alkohol := 80 } = .erfuellt := by decide +kernel

/-- **Frage:** Ihr Wein in Österreich hat 18° KMW. Dürfen Sie ihn als Spätlese verkaufen?
    **Antwort:** Nein. Für Spätlese braucht der Saft mindestens 19° KMW (§ 11 Abs 1 Z 1 Weingesetz 2009). -/
theorem frage_spaetlese_grade :
    stufeErfuellt ⟨2026, 9, 1⟩ 180 (musterPraedikat .spaetlese) = .nichtErfuellt := by decide +kernel

/-- **Frage:** Sie haben in Österreich Ihre Trauben für Spätlese im Jahr 2026 geerntet. Dürfen Sie den Wein noch 2026 zur
    Prüfnummer einreichen?
    **Antwort:** Nein. Spätlese darf erst ab 1. Jänner 2027 eingereicht werden (§ 11 Abs 3 Weingesetz 2009). -/
theorem frage_einreichung_spaetlese :
    einreichbar .spaetlese 2026 ⟨2026, 12, 31⟩ = some false ∧ einreichbar .spaetlese 2026 ⟨2027, 1, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Ihnen wurde in Österreich eine staatliche Prüfnummer wegen einer gerichtlich strafbaren Handlung entzogen.
    Bekommen Sie bald wieder eine?
    **Antwort:** Nein, nicht innerhalb von zwei Jahren ab der Zustellung des Entziehungsbescheids, wenn der Entzug aus
    einem der gesetzlichen Gründe erfolgte (§ 25 Abs 10 Weingesetz 2009). -/
theorem frage_neue_pruefnummer :
    Pruefnummer.weitereVersagen true .ja ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben in Österreich als Betrieb mit Sitz im Inland heuer schon fünf kostenlose
    Untersuchungen zur Prüfnummer erhalten. Muss die sechste Untersuchung kostenlos sein?
    **Antwort:** Nein. Der Tarif muss nur bis zu fünf Untersuchungen je Betrieb und Jahr kostenlos stellen, mit zusammen
    höchstens 20 000 Litern (§ 25 Abs 12 Weingesetz 2009). -/
theorem frage_sechste_untersuchung :
    Pruefnummer.tarifMussKostenlosSein true true 5 5000 100 = .nein := by decide

/-- **Frage:** Sie wollen in Österreich Prädikatswein lesen und melden Ihre Absicht am Lesetag um 9:30 Uhr der Gemeinde.
    Reicht das?
    **Antwort:** Nein. Die Absichtsmeldung ist am Lesetag bis 9 Uhr abzugeben (§ 12 Abs 3 Weingesetz 2009). -/
theorem frage_absicht_zu_spaet :
    Lese.absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 570 none = .nichtFristgerecht := by decide +kernel

/-- **Frage:** Sie haben in Österreich eine Verwaltungsübertretung nach dem Weingesetz am 2. März 2026 beendet, und bis
    30. März 2027 ist nichts gegen Sie geschehen. Kann man Sie noch verfolgen?
    **Antwort:** Nein. Ohne Verfolgungshandlung binnen Jahresfrist ist die Verfolgung unzulässig (§ 61 Abs 5
    Weingesetz 2009). Das gilt, wenn kein Erfolg der Tat erst später eingetreten ist. -/
theorem frage_verfolgung_verjaehrt :
    Strafen.verfolgungUnzulaessig kalender2026 ⟨2026, 3, 2⟩ none [] (tagNr 2027 3 30) = some true := by decide +kernel

/-- **Frage:** Sie verwenden in Österreich fahrlässig eine staatliche Prüfnummer unbefugt. Droht Ihnen dafür eine
    gerichtliche Strafe nach § 57 Weingesetz 2009?
    **Antwort:** Nein. Nach § 57 ist diese Tat nur bei Vorsatz und Täuschungszweck gerichtlich strafbar; eine
    Verwaltungsstrafe nach § 61 Abs 3 kommt in Betracht (§ 57 Abs 1 Z 3 und Abs 3 Weingesetz 2009). -/
theorem frage_pruefnummer_fahrlaessig :
    Strafen.gericht ⟨2026, 9, 1⟩ 3 .fahrlaessig .ja .nein = .nichtNachP57 := by decide +kernel

end AustrianLawLean.Fragen.WeinStufen
