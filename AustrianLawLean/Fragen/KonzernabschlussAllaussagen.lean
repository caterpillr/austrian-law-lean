import AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen

/-!
# Fragen: Konzernabschluss nach §§ 244 bis 246 UGB

Beispielfragen an das Modul `UGB.KonzernabschlussPflichtAllaussagen`. Die Antworten gelten im Modell (Annahmen im Dateikopf von `UGB.KonzernabschlussPflicht`; Fassung vom 16. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KonzernabschlussAllaussagen

open UGB.KonzernabschlussPflicht

/-- **Frage:** Eine GmbH hält genau die Hälfte der Stimmrechte an einer anderen Gesellschaft. Hat sie damit schon die Mehrheit der Stimmrechte im Sinn des § 244 Abs 2 Z 1 UGB?
**Antwort:** Nein. Im Modell (nur eigene Stimmrechte, keine Zurechnung und keine Abzüge) ist genau die Hälfte für jede Stimmenzahl keine Mehrheit; bei 50 von 100 Stimmen fehlt eine Stimme, bei 51 ist die Mehrheit da. Ob eine Beherrschung aus den anderen Merkmalen
der Z 2 bis 4 folgt, steht auf einem anderen Blatt (diese Wertungen kommen vom Aufrufer). -/
theorem frage_haelfte_keine_mehrheit :
    (∀ n : Nat, (Stimmrechte.mk n 0 0 0 (2 * n) 0).mehrheit = false) ∧
    (Stimmrechte.mk 51 0 0 0 100 0).mehrheit = true :=
  ⟨mehrheit_haelfte_nie, by decide⟩

/-- **Frage:** Bei einem Mutterunternehmen mit Sitz in Frankreich (EU) und einem Nennkapital von 20 Millionen Euro halte ich 5 vom Hundert und bin damit knapp über 700 000 Euro. Kann ich als qualifizierte Minderheit die Aufstellung eines Teilkonzernabschlusses verlangen (§ 245 Abs 1 Z 1 lit c UGB)?
**Antwort:** Nein. Im Modell zählt bei einem Nennkapital ab 14 Millionen Euro bei Sitz in EU oder EWR allein der Betrag von 1 400 000 Euro (10 vom Hundert wären 2 000 000 Euro); die 700 000 Euro und die 5 vom Hundert gelten für ein übergeordnetes Mutterunternehmen im Drittland (Z 2).
Bei Sitz in einem Drittland wären 700 000 Euro genug. Die Drittland-Schwelle ist nie strenger als die EU-Schwelle. -/
theorem frage_minderheit_eu_700000 :
    (∀ a n : Nat, 1400000000 ≤ n → (qualifizierteMinderheit .euOderEwr a n = true ↔ 140000000 ≤ a)) ∧
    qualifizierteMinderheit .euOderEwr 70000001 2000000000 = false ∧ qualifizierteMinderheit .drittland 70000001 2000000000 = true ∧
    (∀ a n : Nat, qualifizierteMinderheit .euOderEwr a n = true → qualifizierteMinderheit .drittland a n = true) :=
  ⟨fun a n hn => minderheit_eu_ab_14_millionen a n hn, by decide, by decide, fun a n h => minderheit_eu_dann_drittland a n h⟩

/-- **Frage:** Meine Gruppe hat nur in diesem Jahr die Größenmerkmale des § 246 UGB überschritten und im Vorjahr eingehalten. Ändert sich damit schon etwas an der Befreiung vom Konzernabschluss?
**Antwort:** Nein. Im Modell (Lesart nach RS0125598, wie im Dateikopf von `UGB.KonzernabschlussPflicht`) ändert ein einzelner abweichender Stichtag den Stand der Befreiung nie, gleich ob man bisher befreit war oder nicht; ein Wechsel setzt zwei übereinstimmende Stichtage voraus.
Beispiel: bisher befreit, Vorjahr zutreffend, dieses Jahr nicht: weiter befreit. -/
theorem frage_ein_stichtag :
    (∀ (bisher zv zj : Bool), zv ≠ zj → wirksamBefreit bisher zv zj = bisher) ∧ wirksamBefreit true true false = true :=
  ⟨fun b zv zj h => wirksamBefreit_abweichend_bleibt b zv zj h, by decide⟩

/-- **Frage:** Bei einer der fünf Voraussetzungen des § 245 Abs 2 UGB für die befreiende Wirkung ist noch offen, ob sie erfüllt ist, bei einer anderen steht fest, dass nicht. Ist das Ergebnis offen?
**Antwort:** Nein. Im Modell ist es `nein`, sobald eine der fünf Voraussetzungen feststeht verneint ist, auch wenn andere offen sind; `ja` gibt es nur, wenn alle fünf `ja` sind. -/
theorem frage_befreiung_ein_nein :
    (∀ a b c d e : AustrianLawLean.Grundlagen.Wertung.Wertung, (a = .nein ∨ b = .nein ∨ c = .nein ∨ d = .nein ∨ e = .nein) → voraussetzungenAbs2 a b c d e = .nein) ∧
    voraussetzungenAbs2 .ja .nein .offen .ja .ja = .nein :=
  ⟨fun a b c d e h => voraussetzungenAbs2_nein_wenn_eine_nein a b c d e h, by decide⟩

end AustrianLawLean.Fragen.KonzernabschlussAllaussagen
