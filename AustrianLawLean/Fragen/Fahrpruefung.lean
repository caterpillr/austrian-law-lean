import AustrianLawLean.FSG.PruefungAllaussagen

/-!
# Fragen: Fahrprüfung, Fristen und vorläufiger Führerschein

Beispielfragen an `FSG/PruefungAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf von `FSG/Pruefung.lean`: Fristen
nach den dort genannten Lesarten). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fahrpruefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Pruefung
open AustrianLawLean.FSG.PruefungAllaussagen

/-- **Frage:** Ich habe am 1. Februar 2026 die Theorieprüfung bestanden und am 10. Juni 2025 die Ausbildung in der Fahrschule abgeschlossen; die Unterweisung in lebensrettenden Sofortmaßnahmen
    habe ich nachgewiesen. Darf ich am 10. Dezember 2026 zur praktischen Prüfung antreten?
    **Antwort:** Ja. Die Ausbildung darf nicht länger als 18 Monate zurückliegen (§ 10 Abs 2 FSG; Lesart: Ende der Monatsfrist am 10. Dezember 2026), und auch die Theorie gilt noch
    (§ 11 Abs 6 FSG: 18 Monate nach ihrem Bestehen, im Modell bis 1. August 2027). Am 11. Dezember 2026 wäre es wegen der Ausbildung nicht mehr möglich, auch wenn der Nachweis noch offen wäre.
    Fällt der letzte Tag der 18 Monate auf ein Wochenende oder einen Feiertag, ist nicht geklärt, ob eine Prüfung am nächsten Werktag noch genügt.
    Je nach Datum sind die 18 Monate 546 bis 550 Tage lang (`frist_18_monate_laenge`). -/
theorem frage_praxis_frist :
    zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧
    theorieGiltNoch ⟨2026, 2, 1⟩ ⟨2026, 12, 10⟩ = .ja ∧
    zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    zulassungPraxis true .offen ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    zulassungPraxis true .ja ⟨2025, 6, 12⟩ ⟨2026, 12, 14⟩ = .offen := by
  decide +kernel

/-- **Frage:** Ich bin am Donnerstag, dem 10. Dezember 2026, durch die praktische Prüfung gefallen. Wann darf ich es frühestens wieder versuchen?
    **Antwort:** Am Mittwoch, dem 23. Dezember 2026 (§ 11 Abs 6 FSG: nicht vor Ablauf von zwölf Tagen; Lesart: gezählt ab dem Tag nach der Prüfung, also 13 Tage danach).
    Seit 1. September 2026 ist das der Wochentag vor dem Prüfungswochentag (`wiederholung_wochentag`). -/
theorem frage_wiederholung :
    wiederholungFruehestens ⟨2026, 12, 10⟩ = ⟨2026, 12, 23⟩ ∧
    wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 22⟩ = .nein ∧
    wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ich habe den vorläufigen Führerschein am 10. Dezember 2026 bekommen. Gilt er auch noch am 7. Jänner 2027?
    **Antwort:** Ja, wenn der Führerschein bis dahin nicht zugestellt ist und ich einen gültigen, amtlichen Lichtbildausweis dabeihabe: Er gilt längstens vier Wochen (§ 13 Abs 2 FSG; und nur innerhalb Österreichs), im Modell
    bis zum 28. Tag nach der Aushändigung, am 8. Jänner 2027 nicht mehr. -/
theorem frage_vorlaeufiger :
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 7⟩ false true = true ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 8⟩ false true = false ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 7⟩ false false = false := by
  decide +kernel

/-- **Frage:** Mein Führerschein war befristet und ist am 12. Juli 2023 abgelaufen. Ich habe erst am Montag, dem 13. Jänner 2025, einen neuen beantragt. Muss ich noch einmal zur Fahrprüfung?
    **Antwort:** Nein, wenn es um dieselbe Klasse geht und anzunehmen ist, dass ich noch fahren kann (§ 10 Abs 4 FSG). Die 18 Monate enden am Sonntag, dem 12. Jänner 2025, und rücken auf den Montag. Für das FSG hat das noch kein Gericht
    entschieden, es folgt aus den allgemeinen Regeln für Fristen. Am Dienstag wäre es zu spät. -/
theorem frage_wiedererteilung_wochenende :
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 13⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 14⟩ true .ja = .nein := by
  decide +kernel

/-- **Frage:** Bei meiner Theorieprüfung wurde im Juni 2025 wegen eines Funkknopfs mit Helfern außerhalb des Raums abgebrochen. Darf ich im Oktober 2026 wieder antreten?
    **Antwort:** Ja. Die damals geltenden neun Monate sind im März 2026 abgelaufen; die seit 1. September 2026 geltenden 18 Monate leben das nicht wieder auf. Das ist eine Auslegung (§ 5 ABGB), nicht von einem Gericht entschieden.
    Nächster Schritt: über die Fahrschule zur Prüfung anmelden; wird das abgelehnt, nach der Begründung fragen und sich beraten lassen. -/
theorem frage_taeuschung_alt :
    taeuschungWiederholungErlaubt ⟨2025, 6, 10⟩ ⟨2026, 10, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Fahrpruefung
