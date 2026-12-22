import AustrianLawLean.KlGG.FristenAllaussagen

/-!
# Fragen: Fristen im Kleingartenrecht

Beispielfragen zu `KlGG/FristenAllaussagen.lean`. Die Antworten gelten im Modell (Lesart: die Frist läuft ab der Mahnung bzw. der Leistung,
Verschiebung nach Art 5 EuFrÜb). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenFristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.KlGG.FristenAllaussagen
open AustrianLawLean.KlGG.Kuendigung
open AustrianLawLean.KlGG.Pachtzins

/-- **Frage:** Eine Mahnung wegen Pachtzinsrückstands liegt vor. Wenn der Rückstand danach länger als drei Monate dauert (Kündigungsgrund beim
    Generalpächter, § 6 Abs 2 lit d KlGG), dauert er dann bei gleichem Mahndatum und Stichtag auch länger als einen Monat (Kündigungsgrund beim
    Unterpächter, § 12 Abs 2 lit a KlGG)?
    **Antwort:** Ja, als Vergleich der beiden Fristen im Modell, für jede Mahnung ab 2000 (`generalpaechter_ja_dann_unterpaechter_ja`; Generalpächter-
    und Unterpächterrückstand sind verschiedene Schulden mit eigenen Mahnungen, verglichen werden nur die Fristen). Die Umkehrung gilt nicht:
    Mahnung 15. Jänner 2027, Stichtag 1. März: mehr als ein Monat, aber noch nicht drei (`rueckstand_umkehrung_gilt_nicht`). -/
theorem frage_rueckstand_monate :
    (∀ (r : Fristende.Regel) (k : Fristende.Fristkalender) (m s : Datum), m.gueltig = true → 2000 ≤ m.jahr →
      generalpaechterRueckstandUeberFrist r k m s = .ja → unterpaechterRueckstandUeberFrist r k m s = .ja) ∧
    unterpaechterRueckstandUeberFrist .zivilrecht KlGG.Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .ja ∧
    generalpaechterRueckstandUeberFrist .zivilrecht KlGG.Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .nein :=
  ⟨fun r k m s hd h2 h => generalpaechter_ja_dann_unterpaechter_ja r k m s hd h2 h, rueckstand_umkehrung_gilt_nicht⟩

/-- **Frage:** Ich habe vor zwei Jahren beim Abschluss des Unterpachtvertrags dem Generalpächter eine überhöhte Ablöse gezahlt. Kann ich sie noch zurückfordern?
    **Antwort:** Nein, im Modell (Jahre nach § 902 ABGB, Verschiebung nach Art 5 EuFrÜb als Lesart): die Frist beträgt nach § 11 Abs 5 KlGG ein Jahr. Einen überhöhten Unterpachtzins aus einer Zahlung am selben Tag
    könnte man im Modell noch zurückfordern (drei Jahre, § 11 Abs 6 KlGG; ohne Hemmung): Leistung am 10. Mai 2027, Stichtag 10. Mai 2029. Im Modell
    endet bei gleichem, gültigem Leistungstag ab 2000 die Jahresfrist nie nach der Dreijahresfrist (`abloese_ja_dann_pachtzins_ja`); Ablöse und Pachtzins bleiben
    getrennte Ansprüche. -/
theorem frage_abloese_pachtzins :
    abloeseRueckforderbar .zivilrecht KlGG.Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = .nein ∧
    pachtzinsRueckforderbar .zivilrecht KlGG.Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.KleingartenFristen
