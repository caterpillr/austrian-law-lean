import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# Fragen: NÖ Vater-Karenzurlaubsgesetz 2000

Beispielfragen an das Modul `AustrianLawLean.NOeVKG.Karenzurlaub`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls),
für die Fassung am 29. Dezember 2026 und für Geburten nach dem 17. August 2021. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NoeVaterKarenzurlaub

/-! ## Karenz des Vaters im Landesdienst (Niederösterreich) -/

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Ich bin Landesbediensteter in Niederösterreich. Unser Kind wird am 1. März 2027 geboren, die Mutter hat keinen eigenen
Karenzanspruch, und es ist keine Früh-, Mehrlings- oder Kaiserschnittgeburt. Darf ich schon am 26. April 2027 Karenz nehmen?
**Antwort:** Nein, frühestens ab dem 27. April 2027: acht Wochen nach der Geburt (§ 4 Abs 2). -/
theorem frage_frueheste_karenz : AustrianLawLean.Grundlagen.Datum.le (fruehesterBeginn geburtBeispiel) ⟨2027, 4, 26⟩ = false ∧
    fruehesterBeginn geburtBeispiel = ⟨2027, 4, 27⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Ist dasselbe Kind eine Frühgeburt, darf ich dann schon am 27. April 2027 Karenz nehmen?
**Antwort:** Nein, dann frühestens ab dem 25. Mai 2027, zwölf statt acht Wochen nach der Geburt (§ 4 Abs 2 Satz 1). -/
theorem frage_fruehgeburt : AustrianLawLean.Grundlagen.Datum.le (fruehesterBeginn fruehgeburtBeispiel) ⟨2027, 4, 27⟩ = false ∧
    fruehesterBeginn fruehgeburtBeispiel = ⟨2027, 5, 25⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Kann ich einen Monat Karenz nehmen, vom 27. April bis zum 26. Mai 2027?
**Antwort:** Nein, der Karenzurlaub muss mindestens zwei Monate betragen (§ 4 Abs 3). Vom 27. April bis 26. Juni 2027 wären es zwei Monate. -/
theorem frage_ein_monat : dauerZweiMonateReicht ⟨2027, 4, 27⟩ ⟨2027, 5, 26⟩ = false ∧
    dauerZweiMonateReicht ⟨2027, 4, 27⟩ ⟨2027, 6, 26⟩ = true := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Kann ich meinen Karenzurlaub bis zum 1. Dezember 2028 dauern lassen und danach noch den aufgeschobenen Teil (drei Monate)
nehmen, wenn das Kind am 1. März 2027 geboren wurde, nur ich die Karenz nehme und wir keinen gemeinsamen Monat hatten?
**Antwort:** Nein, der Karenzurlaub vor dem Aufschub muss spätestens mit dem 30. November 2028 enden, dem Ende des 21. Lebensmonats (§ 7 Abs 1). Mit gemeinsamem Monat (§ 6 Abs 2) schon mit dem 31. Oktober 2028. -/
theorem frage_aufschub_frist : aufschubFristEingehalten ⟨2027, 3, 1⟩ ⟨2028, 12, 1⟩ false false = false ∧
    aufschubFristEingehalten ⟨2027, 3, 1⟩ ⟨2028, 11, 30⟩ false false = true ∧
    aufschubFrist ⟨2027, 3, 1⟩ false true = ⟨2028, 10, 31⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Bin ich schon vor der Geburt geschützt, wenn ich dem Dienstgeber im Dezember 2026 meine Karenz für März 2027 ankündige?
**Antwort:** Nein, der Kündigungs- und Entlassungsschutz beginnt erst mit der Geburt des Kindes am 1. März 2027 (§ 10 Abs 2). -/
theorem frage_kuendigungsschutz : schutzBeginn ⟨2027, 3, 1⟩ ⟨2026, 12, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.NoeVaterKarenzurlaub
