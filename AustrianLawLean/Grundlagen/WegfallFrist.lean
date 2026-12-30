import AustrianLawLean.Grundlagen.Fristende

/-!
# Drei Monate nach dem Wegfall einer befristeten Pension

Gemeinsamer Baustein für die Wendung „spätestens innerhalb von drei Monaten nach deren Wegfall beantragt“ in § 256 Abs 1 Satz 2 ASVG
(Fassung vom 31. Dezember 2013) und § 258 Abs 2 ASVG. Verwendet in `ASVG/Knappschaft275`, `ASVG/UebergangPension658` und
`ASVG/Witwenpension258`.

## Annahmen und Lesarten

* Früheste Lesart des Fristendes: der Tag drei Monate nach dem letzten Tag der Befristung (fehlt er im Zielmonat, der Monatsletzte).
* Späteste Lesart: Endet die Befristung an einem Monatsletzten, der Monatsletzte drei Monate später; sonst wie oben.
* Ob das Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen (§ 33 Abs 2 AVG).
* Zwischen dem frühesten und dem spätesten möglichen Ende ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 256 aF, 258 Abs 2 ASVG: drei Monate nach dem Wegfall einer befristeten Pension | `wegfall_drei_monate`

set_option autoImplicit false

namespace AustrianLawLean.Grundlagen.WegfallFrist

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende fristendeAvg33)

/-- Ist ein Antrag am Tag `antrag` innerhalb von drei Monaten nach dem Wegfall gestellt? `ende`: letzter Tag der befristeten
    Pension. -/
def rechtzeitigNachWegfall (ende antrag : Datum) : Wertung :=
  let frueh := ende.plusMonate 3
  let spaet : Datum :=
    if ende.tag == Datum.tageImMonat ende.jahr ende.monat then ⟨frueh.jahr, frueh.monat, Datum.tageImMonat frueh.jahr frueh.monat⟩
    else frueh
  (Ende.aus frueh.toTag (fristendeAvg33 spaet).toTag).rechtzeitig antrag.toTag

/-- Ende am 28. Februar 2027: sicher rechtzeitig bis 28. Mai, sicher zu spät nach 31. Mai, dazwischen offen. Ende am 15. März 2027:
    der 15. Juni zählt, der 16. nicht. Ende am 24. September 2026: Der 24. Dezember ist frei, der 28. offen. -/
theorem wegfall_drei_monate :
    rechtzeitigNachWegfall ⟨2027, 2, 28⟩ ⟨2027, 5, 28⟩ = ja ∧ rechtzeitigNachWegfall ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ = offen ∧
    rechtzeitigNachWegfall ⟨2027, 2, 28⟩ ⟨2027, 6, 1⟩ = nein ∧
    rechtzeitigNachWegfall ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = ja ∧ rechtzeitigNachWegfall ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = nein ∧
    rechtzeitigNachWegfall ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = ja ∧ rechtzeitigNachWegfall ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = offen ∧
    rechtzeitigNachWegfall ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = nein := by decide +kernel

end AustrianLawLean.Grundlagen.WegfallFrist
