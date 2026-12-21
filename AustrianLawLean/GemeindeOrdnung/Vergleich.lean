import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.KtnAGO.Gemeinderat
import AustrianLawLean.StmkGO.Gemeinderat
import AustrianLawLean.TirGO.Gemeinderat
import AustrianLawLean.BgldGO.Gemeinderat
import AustrianLawLean.NOeGO.Gemeinderat
import AustrianLawLean.OoeGO.Gemeinderat
import AustrianLawLean.SbgGO.Gemeinderat

/-!
# Gemeinderat in sieben Landes-Gemeindeordnungen: Vergleich der Sätze

Keine Rechtsauskunft. Siehe README.

Dieses Modul vergleicht die Modelle der Bundesländer Kärnten, Steiermark, Tirol, Burgenland, Niederösterreich,
Oberösterreich und Salzburg (je ein Modul unter `AustrianLawLean.<Kürzel>.Gemeinderat`). Die Sätze sind über alle sieben
Gesetze gebildet und gelten nur so weit, wie die Modelle die Texte treffen (siehe die Dateiköpfe der Module).

Die Aussagen sind Allaussagen über die Modelle (mit ∀ über die Eingaben), keine Befunde über Einzelfälle.
-/

-- Modultabelle: Vergleich der sieben Modelle: Regelquorum und Gleichstand | `jede_regel_mindestens_haelfte`, `gleichstand_ohne_stimme_abgelehnt`

namespace AustrianLawLean.GemeindeOrdnung.Vergleich

open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Im Modell setzt in allen sieben Gesetzen die Beschlussfähigkeit der Regelsitzung mindestens die Hälfte der Mitglieder
voraus (notwendige Bedingung, nicht hinreichend: Kärnten, Steiermark, Burgenland und Niederösterreich verlangen zwei Drittel).
Salzburg hat für Sonderfälle zwei Drittel, die Regel ist dort die Hälfte. Die Aussage gilt für jede Anwesenheit `a` und jede
Mitgliederzahl `m`; sie sagt nichts über die zweite Sitzung oder über Gesetze außerhalb des Modells. -/
theorem jede_regel_mindestens_haelfte (a m : Nat) :
    (AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig a m true = true → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.StmkGO.Gemeinderat.beschlussfaehig a m true = true → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.TirGO.Gemeinderat.beschlussfaehig a m = true → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.BgldGO.Gemeinderat.beschlussfaehig a m true = true → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.NOeGO.Gemeinderat.beschlussfaehig a m = true → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.OoeGO.Gemeinderat.beschlussfaehig a m true = true → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.SbgGO.Gemeinderat.beschlussfaehigRegel a m true = true → mindestensHaelfte a m = true) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    unfold AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig at h
    simp only [Bool.true_and] at h
    exact zweiDrittel_stark_genug a m h
  · intro h
    unfold AustrianLawLean.StmkGO.Gemeinderat.beschlussfaehig at h
    simp only [Bool.true_and] at h
    exact zweiDrittel_stark_genug a m h
  · intro h
    unfold AustrianLawLean.TirGO.Gemeinderat.beschlussfaehig mehrAlsHaelfteDerMitglieder at h
    unfold mindestensHaelfte
    simp only [decide_eq_true_eq] at h ⊢
    omega
  · intro h
    unfold AustrianLawLean.BgldGO.Gemeinderat.beschlussfaehig at h
    simp only [Bool.true_and] at h
    exact zweiDrittel_stark_genug a m h
  · intro h
    exact zweiDrittel_stark_genug a m h
  · intro h
    unfold AustrianLawLean.OoeGO.Gemeinderat.beschlussfaehig at h
    simp only [Bool.true_and] at h
    exact h
  · intro h
    unfold AustrianLawLean.SbgGO.Gemeinderat.beschlussfaehigRegel at h
    simp only [Bool.true_and] at h
    exact h

/-- Gleichstand (`ja` genau die Hälfte der Anwesenden) ist in sechs der sieben Gesetze abgelehnt; nur in Salzburg gibt es die Eingabe `vorsitzJa` (hier `false`).
In Kärnten ist das eine Lesart (der Text regelt den Gleichstand nicht ausdrücklich, Kopf des Moduls). Der Satz stellt die sechs bewiesenen Einzelsätze zusammen.
Gleichstand ist in sechs der sieben Gesetze abgelehnt. Das siebte,
das Burgenland, entscheidet bei Bescheiden den Gleichstand durch den Vorsitz (`BgldGO.Gemeinderat.beschluss`); der Satz nimmt
es daher aus. In Salzburg ist „Vorsitz hat nicht zugestimmt“ der Fall, in dem die Gegenmeinung gilt, also ebenfalls abgelehnt;
die Stimmzettel-Abstimmung ist nicht modelliert. Der Satz gilt für jede Zahl `n` Anwesender mit genau halber Zustimmung. -/
theorem gleichstand_ohne_stimme_abgelehnt (n : Nat) :
    AustrianLawLean.KtnAGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.StmkGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.TirGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.NOeGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.OoeGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.SbgGO.Gemeinderat.beschluss n (2 * n) false = .abgelehnt := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact AustrianLawLean.KtnAGO.Gemeinderat.beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.StmkGO.Gemeinderat.beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.TirGO.Gemeinderat.beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.NOeGO.Gemeinderat.beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.OoeGO.Gemeinderat.beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.SbgGO.Gemeinderat.gleichstand_ohne_vorsitz_abgelehnt n (2 * n) rfl

end AustrianLawLean.GemeindeOrdnung.Vergleich
