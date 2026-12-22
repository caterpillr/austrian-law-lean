import AustrianLawLean.Grundlagen.DatumJahreUntergrenze

/-!
# Fragen: Wie kurz kann eine Frist von vielen Jahren rechnerisch sein?

Beispielfragen zu `Grundlagen/DatumJahreUntergrenze.lean`. „Rechnerisch“ heißt: derselbe Tag im Jahr `k` später (der
29. Februar im Nichtschaltjahr als 28. Februar), vor der Verschiebung über freie Tage; Beginn ab dem Jahr 2000. Die
Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jahresfrist

open Grundlagen.Datum in
/-- **Frage:** Ist eine Frist von 104 Jahren rechnerisch immer mindestens 37 985 Tage lang (365 Tage je Jahr und ein
    Schalttag je vier Jahre, abzüglich eines Jahrhundertjahres)?
    **Antwort:** Nein. Vom 1. März 2096 bis zum 1. März 2200 sind es 37 984 Tage, weil 2100 und 2200 keine Schaltjahre sind.
    Für jede Länge von `k` Jahren gilt die Untergrenze `365 · k + schalttageMin k` (`jahre_laenge_alle`), und sie wird bei
    einem Beginn am 1. Jänner eines Jahres ab 2000 erreicht (`jahre_untergrenze_scharf`); für 104 Jahre ist sie 37 984. -/
theorem frage_104_jahre (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 37984 ≤ toTag (plusJahre d 104) ∧
    toTag (plusJahre ⟨2096, 3, 1⟩ 104) = toTag ⟨2096, 3, 1⟩ + 37984 := by
  refine ⟨?_, by decide⟩
  have h := jahre_laenge_alle d 104 hd h2000
  have e : jahreUntergrenzeAlle 104 = 37984 := by decide
  omega

open Grundlagen.Datum in
/-- **Frage:** Sind 400 Jahre rechnerisch immer mindestens 146 097 Tage lang (97 Schaltjahre)?
    **Antwort:** Ja, für jedes gültige Datum ab 2000 (`jahre_laenge_alle`, `jahreUntergrenzeAlle 400`), und diese Länge kommt
    vor: Vom 1. Jänner 2000 bis zum 1. Jänner 2400 sind es genau 146 097 Tage. Die Obergrenze von ebenfalls
    146 097 beweist nicht dieser Satz, sondern `jahre_laenge_obergrenze_alle` in `Grundlagen/DatumJahreObergrenze.lean`. -/
theorem frage_400_jahre (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 146097 ≤ toTag (plusJahre d 400) ∧
    toTag (plusJahre ⟨2000, 1, 1⟩ 400) = toTag ⟨2000, 1, 1⟩ + 146097 := by
  refine ⟨?_, by decide⟩
  have h := jahre_laenge_alle d 400 hd h2000
  have e : jahreUntergrenzeAlle 400 = 146097 := by decide
  omega

end AustrianLawLean.Fragen.Jahresfrist
