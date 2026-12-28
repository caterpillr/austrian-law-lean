import AustrianLawLean.FSGGV.Herz10
import AustrianLawLean.FSGGV.Anfaelle12
import AustrianLawLean.FSGGV.Psyche13
import AustrianLawLean.FSGGV.AerzteKosten22
import AustrianLawLean.StVO.FahrzeugUndLadung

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
    **Antwort:** Nein, von selbst nicht. Nach sechs anfallsfreien Monaten kann die Behörde die Lenkberechtigung für Auto und Motorrad befristet und mit Kontrollen erteilen oder belassen, wenn eine fachärztliche Stellungnahme sie befürwortet. Zeigen EEG oder MRT Zeichen einer Epilepsie, ist es ein Jahr, für Lkw und Bus zehn Jahre. Fahren Sie bis zur Entscheidung nicht. Sprechen Sie mit Ihrer Ärztin oder Ihrem Arzt. -/
theorem fsggv_frage_erster_anfall :
    nachAnfall .eins .erstanfall ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ .ja .nein .nein .ja .ja .ja .ja = .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } ∧
    nachAnfall .eins .erstanfall ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ .nein .nein .nein .ja .ja .ja .ja = .nichtErteilbar ∧
    fall 1 1 .ja = some .mehrereOderEpilepsie ∧
    nachAnfall .eins .mehrereOderEpilepsie ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ .ja .nein .nein .ja .ja .ja .ja = .nichtErteilbar ∧
    zeitraumMonate .zwei .mehrereOderEpilepsie = 120 := by
  decide

open FSGGV.Herz10 FSGGV.Psyche13 in
/-- **Frage:** Ich bekomme einen Herzschrittmacher: Verliere ich in Österreich deshalb die Lenkberechtigung für das Auto?
    **Antwort:** Nicht unbedingt. Kann sich der Schrittmacher auf die Fahrtüchtigkeit auswirken, brauchen Sie auch für das Auto eine befürwortende fachärztliche Stellungnahme. Den Einbau selbst nennt die Gesundheitsverordnung in ihrer Liste der Herzerkrankungen nur für Lkw und Bus. Die Grunderkrankung, etwa eine Rhythmusstörung mit Ohnmacht, kann aber auch beim Auto eine wirksame Behandlung verlangen. -/
theorem fsggv_frage_schrittmacher :
    implantat ⟨2026, 12, 27⟩ .ja .ja .ja = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    implantat ⟨2026, 12, 27⟩ .ja .ja .nein = .nichtErteilbar ∧
    herz ⟨2026, 12, 27⟩ .abs1 5 "" .eins .ja .ja .offen = .offen ∧
    herz ⟨2026, 12, 27⟩ .abs1 5 "" .zwei .ja .ja .offen = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    herz ⟨2026, 12, 27⟩ .abs1 1 "" .eins .ja .nein .offen = .nichtErteilbar := by
  decide

open FSGGV.Anfaelle12 in
/-- **Frage:** Meine mittelschwere Schlafapnoe ist behandelt und unter Kontrolle: Muss ich für den österreichischen Autoführerschein trotzdem zu Kontrollen?
    **Antwort:** Ja. Für das Auto sind ärztliche Kontrollen im Abstand von höchstens drei Jahren vorgeschrieben, für Lkw und Bus höchstens ein Jahr. Voraussetzung ist eine eingehaltene Behandlung und eine gebesserte Tagesmüdigkeit, falls Sie welche hatten. Dazu kommen eine Befristung und eine amtsärztliche Nachuntersuchung. -/
theorem fsggv_frage_apnoe :
    apnoe ⟨2026, 12, 27⟩ .eins .mittelschwer .ja .ja .ja = .unterBedingungen { kontrollAuflage := true, abstand := .hoechstens 36 } ∧
    apnoe ⟨2026, 12, 27⟩ .zwei .mittelschwer .ja .ja .ja = .unterBedingungen { kontrollAuflage := true, abstand := .hoechstens 12 } := by
  decide

open FSGGV.Psyche13 StVO.FahrzeugUndLadung in
/-- **Frage:** Ich bekomme von meiner Ärztin starke Schmerzmittel, die die Fahrtauglichkeit beeinträchtigen können: Darf ich meinen österreichischen Führerschein behalten?
    **Antwort:** Nicht unbedingt. Wer solche Mittel bekommt, braucht für die Lenkberechtigung eine befürwortende fachärztliche Stellungnahme. Mit ihr kann die Behörde sie erteilen oder belassen. Unabhängig davon dürfen Sie nicht fahren, wenn Sie beeinträchtigt sind. Sprechen Sie mit Ihrer Ärztin, bevor Sie fahren. -/
theorem fsggv_frage_schmerzmittel :
    medizinisch ⟨2026, 12, 27⟩ .ja .nein = .nichtErteilbar ∧ medizinisch ⟨2026, 12, 27⟩ .ja .ja = .unterBedingungen {} ∧ medizinisch ⟨2026, 12, 27⟩ .ja .offen = .offen ∧
    verbot .nein .ja false = .sonstigeUntuechtigkeit := by
  decide

open FSGGV.AerzteKosten22 in
/-- **Frage:** Kostet das ärztliche Gutachten für den österreichischen B-Führerschein beim sachverständigen Arzt 35 Euro?
    **Antwort:** Ja, für die Gruppe 1 sind 35 Euro zu zahlen, für die Gruppe 2 50 Euro und für eine Wiederholungsuntersuchung 30 Euro. Müssen Sie zum Amtsarzt, bekommt der sachverständige Arzt nur die Hälfte. Für das Gutachten beim Amtsarzt fallen eigene Gebühren an. Kosten für Fachärzte oder eine verkehrspsychologische Untersuchung kommen dazu. -/
theorem fsggv_frage_kosten :
    honorarArzt ⟨2026, 12, 27⟩ .eins false false = some 3500 ∧ honorarArzt ⟨2026, 12, 27⟩ .zwei false false = some 5000 ∧
    honorarArzt ⟨2026, 12, 27⟩ .eins true false = some 3000 ∧ honorarArzt ⟨2026, 12, 27⟩ .eins false true = some 1750 ∧
    gebuehrAmtsarzt ⟨2026, 12, 27⟩ false true = some 3020 := by
  decide

open FSGGV.AerzteKosten22 in
/-- **Frage:** Darf in Österreich mein Hausarzt, der mich seit Jahren regelmäßig betreut, das Führerscheingutachten machen?
    **Antwort:** Nein, wenn er Sie in den letzten fünf Jahren regelmäßig betreut hat. Ausgenommen ist nur eine Vertretung. Er muss außerdem als sachverständiger Arzt bestellt sein. Eine Liste liegt bei der Behörde auf. -/
theorem fsggv_frage_hausarzt :
    darfUntersuchen true false = false ∧ darfUntersuchen true true = true := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinKrankheit
