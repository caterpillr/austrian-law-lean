import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# Fragen: NÖ Vater-Karenzurlaubsgesetz 2000

Beispielfragen an das Modul `AustrianLawLean.NOeVKG.Karenzurlaub`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls),
für die Fassung am 29. Dezember 2026 und für Geburten nach dem 17. August 2021. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NoeVaterKarenzurlaub

/-! ## Karenz des Vaters im Landesdienst (Niederösterreich) -/

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Sie sind Landesbediensteter in Niederösterreich, Ihr Kind wird am 1. März 2027 geboren, die Mutter hat keinen eigenen
Karenzanspruch und es ist keine Früh-, Mehrlings- oder Kaiserschnittgeburt. Dürfen Sie schon am 26. April 2027 in Karenz gehen?
**Antwort:** Nein, frühestens ab dem 27. April 2027, also acht Wochen nach der Geburt (§ 4 Abs 2). -/
theorem frage_frueheste_karenz : AustrianLawLean.Grundlagen.Datum.le (fruehesterBeginn geburtBeispiel) ⟨2027, 4, 26⟩ = false ∧
    fruehesterBeginn geburtBeispiel = ⟨2027, 4, 27⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Dasselbe Kind in Niederösterreich ist eine Frühgeburt. Dürfen Sie dann am 27. April 2027 in Karenz gehen?
**Antwort:** Nein, dann frühestens ab dem 25. Mai 2027, also zwölf statt acht Wochen nach der Geburt (§ 4 Abs 2 Satz 1). -/
theorem frage_fruehgeburt : AustrianLawLean.Grundlagen.Datum.le (fruehesterBeginn fruehgeburtBeispiel) ⟨2027, 4, 27⟩ = false ∧
    fruehesterBeginn fruehgeburtBeispiel = ⟨2027, 5, 25⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Sie sind Vater im niederösterreichischen Landesdienst. Können Sie nur einen Monat Karenz nehmen, vom 27. April bis
zum 26. Mai 2027?
**Antwort:** Nein, die Karenz muss mindestens zwei Monate dauern (§ 4 Abs 3). Vom 27. April bis 26. Juni 2027 wären es zwei Monate. -/
theorem frage_ein_monat : dauerZweiMonateReicht ⟨2027, 4, 27⟩ ⟨2027, 5, 26⟩ = false ∧
    dauerZweiMonateReicht ⟨2027, 4, 27⟩ ⟨2027, 6, 26⟩ = true := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Ihr Kind wurde in Niederösterreich am 1. März 2027 geboren, nur Sie nehmen Karenz und es gab keinen gemeinsamen Monat.
Können Sie bis 1. Dezember 2028 in Karenz bleiben und später noch die aufgeschobenen drei Monate nehmen?
**Antwort:** Nein, die Karenz davor muss spätestens am 30. November 2028 enden, dem Ende des 21. Lebensmonats (§ 7 Abs 1). Mit
gemeinsamem Monat (§ 6 Abs 2) endet sie schon am 31. Oktober 2028. -/
theorem frage_aufschub_frist : aufschubFristEingehalten ⟨2027, 3, 1⟩ ⟨2028, 12, 1⟩ false false = false ∧
    aufschubFristEingehalten ⟨2027, 3, 1⟩ ⟨2028, 11, 30⟩ false false = true ∧
    aufschubFrist ⟨2027, 3, 1⟩ false true = ⟨2028, 10, 31⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Sie kündigen Ihrem Dienstgeber in Niederösterreich im Dezember 2026 eine Karenz für März 2027 an. Sind Sie schon vor
der Geburt vor Kündigung geschützt?
**Antwort:** Nein, der Kündigungs- und Entlassungsschutz beginnt erst mit der Geburt des Kindes am 1. März 2027 (§ 10 Abs 2). -/
theorem frage_kuendigungsschutz : schutzBeginn ⟨2027, 3, 1⟩ ⟨2026, 12, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

open AustrianLawLean.NOeVKG.Karenzurlaub in
/-- **Frage:** Ihr Kind wird in Niederösterreich am 1. März 2027 geboren, und Sie wollen so früh wie möglich in Karenz. Bis wann müssen
Sie das Ihrem Dienstgeber melden?
**Antwort:** Spätestens am 26. April 2027, acht Wochen nach der Geburt (§ 5 Abs 1). Melden Sie zu spät, haben Sie keinen Anspruch
mehr auf diese Karenz. Der Dienstgeber kann sie trotzdem gewähren, wenn keine zwingenden dienstlichen Gründe entgegenstehen. -/
theorem frage_meldefrist : meldefristFruehesterBeginn ⟨2027, 3, 1⟩ = ⟨2027, 4, 26⟩ ∧
    versaeumnisHindertNicht .nein = .ja ∧ versaeumnisHindertNicht .ja = .nein := by decide +kernel

end AustrianLawLean.Fragen.NoeVaterKarenzurlaub
