import AustrianLawLean.Grundlagen.DatumJahreObergrenze

/-!
# Fragen: Wie lang kann eine Frist von vielen Jahren rechnerisch höchstens sein?

Beispielfragen zu `Grundlagen/DatumJahreObergrenze.lean`. „Rechnerisch“ heißt: derselbe Tag im Jahr `k` später (der
29. Februar im Nichtschaltjahr als 28. Februar), vor der Verschiebung über freie Tage; Beginn ab dem Jahr 2000. Die
Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JahresfristObergrenze

open Grundlagen.Datum in
/-- **Frage:** Kann eine Frist von 400 Jahren rechnerisch länger als 146 097 Tage sein (ein Schalttag je vier Jahre wären 146 100)?
    **Antwort:** Nein. Für jedes gültige Datum ab 2000 sind es höchstens 146 097 Tage (`jahre_laenge_obergrenze_alle`), und
    diese Länge kommt vor: vom 1. Jänner 2000 bis zum 1. Jänner 2400. -/
theorem frage_400_jahre_hoechstens (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusJahre d 400) ≤ toTag d + 146097 ∧
    toTag (plusJahre ⟨2000, 1, 1⟩ 400) = toTag ⟨2000, 1, 1⟩ + 146097 := by
  refine ⟨?_, by decide +kernel⟩
  have h := jahre_laenge_obergrenze_alle d 400 hd h2000
  have e : jahreObergrenzeAlle 400 = 146097 := by decide
  omega

open Grundlagen.Datum in
/-- **Frage:** Kann eine Frist von 200 Jahren rechnerisch 73 050 Tage lang sein (50 Schalttage)?
    **Antwort:** Nein, höchstens 73 049 Tage, weil das Jahr 2100 (oder ein anderes Jahrhundertjahr, das nicht durch 400 teilbar
    ist) im Fenster liegt; 73 049 Tage kommen vor, etwa vom 1. Jänner 2000 bis zum 1. Jänner 2200. -/
theorem frage_200_jahre_hoechstens (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusJahre d 200) ≤ toTag d + 73049 ∧
    toTag (plusJahre ⟨2000, 1, 1⟩ 200) = toTag ⟨2000, 1, 1⟩ + 73049 := by
  refine ⟨?_, by decide +kernel⟩
  have h := jahre_laenge_obergrenze_alle d 200 hd h2000
  have e : jahreObergrenzeAlle 200 = 73049 := by decide
  omega

end AustrianLawLean.Fragen.JahresfristObergrenze
