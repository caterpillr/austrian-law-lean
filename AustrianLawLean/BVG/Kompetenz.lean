/-!
# Kompetenzverteilung: Generalklausel (Art 15 Abs 1 B-VG)

„Soweit eine Angelegenheit nicht ausdrücklich durch die Bundesverfassung der Gesetzgebung oder auch
der Vollziehung des Bundes übertragen ist, verbleibt sie im selbständigen Wirkungsbereich der Länder.“

Die Kataloge der Art 10 bis 14 B-VG sind hier nicht ausgeschrieben, sondern ein Parameter
`bundesKompetenz`. Der Punkt ist: Die Generalklausel macht die Verteilung lückenlos,
egal wie die Kataloge aussehen.

Nicht modelliert: Trennung von Gesetzgebung und Vollziehung (Art 11, 12),
Grundsatzgesetzgebung, Art 15 Abs 2 ff, Kompetenzfeststellung durch den VfGH u. v. m.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Kompetenz

inductive Gebietskoerperschaft
  | bund
  | land
  deriving DecidableEq, Repr

/-- Art 15 Abs 1: was nicht ausdrücklich dem Bund übertragen ist, bleibt bei den Ländern. -/
def zustaendig {Angelegenheit : Type} (bundesKompetenz : Angelegenheit → Bool)
    (a : Angelegenheit) : Gebietskoerperschaft :=
  if bundesKompetenz a then .bund else .land

/-- Lückenlosigkeit: jede Angelegenheit ist Bundes- oder Landessache. -/
theorem lueckenlos {A : Type} (bk : A → Bool) (a : A) :
    zustaendig bk a = .bund ∨ zustaendig bk a = .land := by
  unfold zustaendig; split <;> simp

/-- Was nicht im Bundeskatalog steht, ist Landessache. -/
theorem nicht_bund_dann_land {A : Type} (bk : A → Bool) (a : A)
    (h : bk a = false) : zustaendig bk a = .land := by
  simp [zustaendig, h]

end AustrianLawLean.BVG.Kompetenz
