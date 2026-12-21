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
    (AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig a m true = .ja → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.StmkGO.Gemeinderat.beschlussfaehig a m true = .ja → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.TirGO.Gemeinderat.beschlussfaehig a m = .ja → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.BgldGO.Gemeinderat.beschlussfaehig a m true = .ja → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.NOeGO.Gemeinderat.beschlussfaehig a m = .ja → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.OoeGO.Gemeinderat.beschlussfaehig a m true = .ja → mindestensHaelfte a m = true) ∧
    (AustrianLawLean.SbgGO.Gemeinderat.beschlussfaehigRegel a m true = .ja → mindestensHaelfte a m = true) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intro h
  all_goals
    simp only [AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig, AustrianLawLean.StmkGO.Gemeinderat.beschlussfaehig,
      AustrianLawLean.TirGO.Gemeinderat.beschlussfaehig, AustrianLawLean.BgldGO.Gemeinderat.beschlussfaehig,
      AustrianLawLean.NOeGO.Gemeinderat.beschlussfaehig, AustrianLawLean.OoeGO.Gemeinderat.beschlussfaehig,
      AustrianLawLean.SbgGO.Gemeinderat.beschlussfaehigRegel, pruefeZahl_ja, Bool.true_and] at h
    obtain ⟨-, -, h⟩ := h
    simp only [mindestensHaelfte, mindestensZweiDrittel, mehrAlsHaelfteDerMitglieder, decide_eq_true_eq] at h ⊢
    omega

/-- Gleichstand (ja genau die Hälfte der Anwesenden) ist im Modell in sechs der sieben Gesetze abgelehnt. Das siebte, das
Burgenland, entscheidet bei Bescheiden den Gleichstand durch den Vorsitz (`BgldGO.Gemeinderat.beschluss`); der Satz nimmt es aus.
In Salzburg gilt das nur, wenn der Vorsitz nicht zugestimmt hat (Eingabe vorsitzJa: nein): dann gilt die Gegenmeinung; die
Stimmzettel-Abstimmung ist nicht modelliert. In Kärnten ist das Ergebnis eine Lesart (der Text regelt den Gleichstand nicht
ausdrücklich, Kopf des Moduls). Der Satz gilt für jedes `n` und stellt die sechs Einzelsätze zusammen. -/
theorem gleichstand_ohne_stimme_abgelehnt (n : Nat) :
    AustrianLawLean.KtnAGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.StmkGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.TirGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.NOeGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.OoeGO.Gemeinderat.beschluss n (2 * n) = .abgelehnt ∧
    AustrianLawLean.SbgGO.Gemeinderat.beschluss n (2 * n) false = .abgelehnt := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact AustrianLawLean.KtnAGO.Gemeinderat.ktn_beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.StmkGO.Gemeinderat.stmk_beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.TirGO.Gemeinderat.tir_beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.NOeGO.Gemeinderat.noe_beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.OoeGO.Gemeinderat.ooe_beschluss_gleichstand_abgelehnt n
  · exact AustrianLawLean.SbgGO.Gemeinderat.gleichstand_ohne_vorsitz_abgelehnt n (2 * n) rfl

end AustrianLawLean.GemeindeOrdnung.Vergleich
