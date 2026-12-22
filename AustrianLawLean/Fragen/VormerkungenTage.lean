import AustrianLawLean.FSG.VormerksystemFenster

/-!
# Fragen: Zwei Jahre im Führerscheinregister, tagesgenau

Beispielfragen zu `FSG.VormerksystemFenster` (§ 30a Abs 4 FSG). Die Antworten gelten im Modell (siehe Dateikopf von `FSG.VormerksystemFenster`); den Zeitraum zählt das Modell vom ersten Delikt an, den Randtag
(Jahrestag) lässt es offen. Die Delikte der Fragen liegen alle nach dem 1. September 2026 (Beginn der zitierten Fassung des § 30a);
für ältere Delikte ist das Übergangsrecht nicht geprüft. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VormerkungenTage

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.VormerksystemFenster

/-- **Frage:** Angenommen, mein erstes Vormerkdelikt ist am 15. Jänner 2027. Liegt ein zweites am 14. Jänner 2029 noch „innerhalb von zwei Jahren“, und eines am 16. Jänner 2029?
    **Antwort:** Ja für den 14. Jänner 2029, Nein für den 16. Jänner 2029 (im Modell, Zeitraum ab dem ersten Delikt). Für den 15. Jänner 2029, den zweiten Jahrestag, sagt § 30a Abs 4 nichts Ausdrückliches; das Modell
    gibt dort `offen` (`binnenW_offen_gdw`: genau am Jahrestag und sonst nie). -/
theorem frage_zweites_delikt_randtag :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 14⟩ = ja ∧ binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ = nein ∧
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = offen := by
  decide

/-- **Frage:** Zwischen meinem ersten Vormerkdelikt (15. Jänner 2027) und dem zweiten (20. Jänner 2029) liegen genau 24 Kalendermonate. Gilt das zweite noch als innerhalb von zwei Jahren?
    **Antwort:** Nein, im Modell: Der zweite Jahrestag (15. Jänner 2029) ist vorbei; die Rechnung des Moduls `FSG.Vormerksystem` in ganzen Monaten (höchstens 24) sagt hier Ja, der Kalender Nein (`monatsmodell_zu_grosszuegig`).
    Allgemein stimmen Kalender und Monatsraster überein, außer bei genau `12 n` Monaten Abstand (`binnenW_monatsabstand`, für gültige Daten, das zweite Delikt nicht vor dem ersten). -/
theorem frage_vierundzwanzig_monate :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 20⟩ = nein ∧ monatsmodell 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 20⟩ = true := by
  decide

/-- **Frage:** Delikte am 15. Jänner 2027 und 1. Februar 2027; das dritte am 10. Jänner 2030. Ist das nach § 7 Abs 3 Z 14 FSG noch rechtzeitig (drei Jahre)?
    **Antwort:** Ja, im Modell (Zeitraum ab dem ersten Delikt, Verlängerung auf drei Jahre wegen des zweiten Delikts innerhalb der ersten zwei Jahre); am 15. Jänner 2030, dem dritten Jahrestag, ist es `offen`; am
    20. Jänner 2030 Nein (hier sagt das Monatsraster Ja, der Kalender Nein, `monatsmodell_z14_zu_grosszuegig`). Ob eine bestimmte Tatsache vorliegt, hängt außerdem davon ab, dass die Delikte vorgemerkt und zu berücksichtigen sind. -/
theorem frage_drittes_delikt_tagesgenau :
    z14W ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ ⟨2030, 1, 10⟩ = ja ∧
    z14W ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ ⟨2030, 1, 15⟩ = offen ∧
    z14W ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ ⟨2030, 1, 20⟩ = nein := by
  decide

end AustrianLawLean.Fragen.VormerkungenTage
