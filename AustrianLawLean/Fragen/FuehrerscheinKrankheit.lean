import AustrianLawLean.FSGGV.Herz10
import AustrianLawLean.FSGGV.Anfaelle12
import AustrianLawLean.FSGGV.Psyche13
import AustrianLawLean.FSGGV.AerzteKosten22

/-!
# Fragen: Führerschein bei Krankheit

Alltagsfragen an die Module zur Führerscheingesetz-Gesundheitsverordnung (FSGGV/Herz10, Anfaelle12, Psyche13, AerzteKosten22). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.FuehrerscheinKrankheit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open FSGGV.Anfaelle12 in
/-- **Frage:** Ich hatte in Österreich zum ersten Mal einen epileptischen Anfall und bin seit sechs Monaten anfallsfrei: Darf ich damit von selbst wieder Auto fahren?
    **Antwort:** Nein, nicht von selbst. Nach sechs anfallsfreien Monaten kann die Behörde die Lenkberechtigung der Gruppe 1 erteilen oder belassen, wenn eine fachärztliche Stellungnahme sie befürwortet (§ 12a FSG-GV). Sie wird dann auf höchstens fünf Jahre befristet und an ärztliche Kontrollen gebunden. Fahren Sie bis zur Entscheidung nicht und sprechen Sie mit Ihrer Ärztin oder Ihrem Arzt. -/
theorem fsggv_frage_erster_anfall :
    nachAnfall .eins .erstanfall ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ .ja .nein .nein .ja .ja .ja .ja = .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } ∧
    nachAnfall .eins .erstanfall ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ .nein .nein .nein .ja .ja .ja .ja = .nichtErteilbar := by
  decide

open FSGGV.Herz10 in
/-- **Frage:** Ich bekomme einen Herzschrittmacher: Verliere ich in Österreich deshalb die Lenkberechtigung für das Auto?
    **Antwort:** Offen. Den Einbau oder Tausch eines Schrittmachers nennt die Gesundheitsverordnung nur für Lkw und Bus (§ 10 Abs 1 Z 5 FSG-GV). Für das Auto regelt sie den Einbau selbst nicht, die Grunderkrankung kann aber unter § 10 fallen, etwa eine Rhythmusstörung mit Ohnmacht. Dann braucht es eine befürwortende fachärztliche Stellungnahme und eine wirksame Behandlung. -/
theorem fsggv_frage_schrittmacher :
    herz ⟨2026, 12, 27⟩ .abs1 5 "" .eins .ja .ja .offen = .offen ∧
    herz ⟨2026, 12, 27⟩ .abs1 5 "" .zwei .ja .ja .offen = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    herz ⟨2026, 12, 27⟩ .abs1 1 "" .eins .ja .nein .offen = .nichtErteilbar := by
  decide

open FSGGV.Anfaelle12 in
/-- **Frage:** Meine mittelschwere Schlafapnoe ist behandelt und unter Kontrolle: Muss ich für den österreichischen Autoführerschein trotzdem zu Kontrollen?
    **Antwort:** Ja. Die Lenkberechtigung ist dann unter der Auflage ärztlicher Kontrolluntersuchungen im Abstand von höchstens drei Jahren zu erteilen oder zu belassen, für Lkw und Bus höchstens ein Jahr (§ 12b Abs 3 FSG-GV). Voraussetzung ist eine eingehaltene Behandlung und eine gebesserte Tagesmüdigkeit, falls Sie welche hatten. Nach § 2 Abs 1 FSG-GV gehören dazu auch eine Befristung und eine amtsärztliche Nachuntersuchung. -/
theorem fsggv_frage_apnoe :
    apnoe ⟨2026, 12, 27⟩ .eins .mittelschwer .ja .ja .ja = .unterBedingungen { kontrollAuflage := true, abstand := .hoechstens 36 } ∧
    apnoe ⟨2026, 12, 27⟩ .zwei .mittelschwer .ja .ja .ja = .unterBedingungen { kontrollAuflage := true, abstand := .hoechstens 12 } := by
  decide

open FSGGV.Psyche13 in
/-- **Frage:** Ich bekomme von meiner Ärztin starke Schmerzmittel, die die Fahrtauglichkeit beeinträchtigen können: Darf ich meinen österreichischen Führerschein behalten?
    **Antwort:** Offen. Wer solche Mittel aus medizinischen Gründen erhält, darf die Lenkberechtigung nur nach einer befürwortenden fachärztlichen Stellungnahme erteilt oder belassen bekommen (§ 14 Abs 4 FSG-GV). Ohne diese Stellungnahme geht es nicht; mit ihr entscheidet die Behörde. Sprechen Sie mit Ihrer Ärztin, bevor Sie fahren. -/
theorem fsggv_frage_schmerzmittel :
    medizinisch .ja .nein = .nichtErteilbar ∧ medizinisch .ja .ja = .unterBedingungen {} ∧ medizinisch .ja .offen = .offen := by
  decide

open FSGGV.AerzteKosten22 in
/-- **Frage:** Kostet das ärztliche Gutachten für den österreichischen B-Führerschein beim sachverständigen Arzt 35 Euro?
    **Antwort:** Ja, für die Gruppe 1 sind 35 Euro zu zahlen, für die Gruppe 2 50 Euro und für eine Wiederholungsuntersuchung 30 Euro (§ 23 Abs 1 FSG-GV, Fassung seit 1. Oktober 2011). Braucht es eine Zuweisung zum Amtsarzt, bekommt der sachverständige Arzt nur die Hälfte, und für das Gutachten beim Amtsarzt fallen eigene Gebühren an (§ 23 Abs 2). Kosten für Fachärzte oder eine verkehrspsychologische Untersuchung kommen dazu. -/
theorem fsggv_frage_kosten :
    honorarArzt ⟨2026, 12, 27⟩ .eins false false = some 3500 ∧ honorarArzt ⟨2026, 12, 27⟩ .zwei false false = some 5000 ∧
    honorarArzt ⟨2026, 12, 27⟩ .eins true false = some 3000 ∧ honorarArzt ⟨2026, 12, 27⟩ .eins false true = some 1750 ∧
    gebuehrAmtsarzt ⟨2026, 12, 27⟩ false true = some 3020 := by
  decide

open FSGGV.AerzteKosten22 in
/-- **Frage:** Darf in Österreich mein Hausarzt, der mich seit Jahren regelmäßig betreut, das Führerscheingutachten machen?
    **Antwort:** Nein. Ein sachverständiger Arzt darf niemanden untersuchen, den er in den letzten fünf Jahren regelmäßig betreut hat, außer er vertritt nur (§ 22 Abs 3 FSG-GV). Außerdem muss er als sachverständiger Arzt bestellt sein. Eine Liste liegt bei der Behörde auf (§ 22 Abs 7). -/
theorem fsggv_frage_hausarzt :
    darfUntersuchen true false = false ∧ darfUntersuchen true true = true := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinKrankheit
