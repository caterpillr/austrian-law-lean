import AustrianLawLean.StWG.Geltung
import AustrianLawLean.StWG.Vorarbeiten
import AustrianLawLean.StWG.Erloeschen
import AustrianLawLean.StWG.Leitungsrecht
import AustrianLawLean.StWG.Strafen

/-!
# Fall: eine Freileitung über ein fremdes Feld in Oberösterreich

Eine Netzbetreiberin will eine Freileitung mit 30 000 Volt, ganz in Oberösterreich, über das Feld eines Landwirts führen. Sie
braucht Leitungsrechte, macht Vorarbeiten und bleibt später untätig. Die Fragen: welches Gesetz, ist eine Bewilligung nötig,
sind die Vorarbeiten rechtzeitig kundgemacht, ist das Leitungsrecht einzuräumen und was wird aus der Bewilligung, wenn
drei Jahre nicht gebaut wird? Ein erdachter Sachverhalt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Starkstromleitung

open AustrianLawLean.StWG AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die Anlage: 30 000 Volt, nur in Oberösterreich, nicht auf eigenem Grund. -/
def leitung : Anlage :=
  { volt := 30000, watt := 0, laender := [.oberoesterreich], aufEigenemGelaende := false, nurSonderzweck := false }

/-- Sie ist eine Freileitung und braucht Zwangsrechte am Feld. -/
def leitungsfall : Ausnahmefall :=
  { volt := 30000, freileitung := true, eigenkraft := false, anbindung := .keine, zwangsrechte := true }

/-- Die Leitung ist notwendig, die Enteignung nicht, nichts spricht dagegen. -/
def antrag : Leitungsantrag :=
  { notwendig := .ja, enteignungErforderlich := .nein, interesseEntgegen := .nein, vereinbarungVorhanden := false,
    wesentlichBehindert := .nein }

/-- Es gilt das Oö. Starkstromwegegesetz 1970, und die Leitung ist nicht von der Bewilligung ausgenommen. -/
theorem gesetz_und_bewilligung :
    anwendung leitung = some (.gesetz .ooe) ∧ vonBewilligungAusgenommen .ooe ⟨2026, 3, 2⟩ leitungsfall = some false := by
  decide

/-- Vorarbeiten: Anschlag am 4. März 2026, Beginn am 11. März, eine Woche später. -/
theorem vorarbeiten_rechtzeitig :
    kundmachungRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ = some .ja := by
  decide

/-- Das Leitungsrecht ist einzuräumen und der Eigentümer für die unmittelbaren Beschränkungen zu entschädigen. -/
theorem leitungsrecht_und_entschaedigung :
    einraeumung .ooe ⟨2026, 3, 2⟩ antrag = some (.ergebnis .ja) ∧
      entschaedigungLeitungsrecht .ooe ⟨2026, 3, 2⟩ .ja true = some .ja := by
  decide

/-- Rechtskraft am 10. Jänner 2024, kein Baubeginn bis 1. März 2027: Die Baubewilligung ist erloschen. Damit endet auch das
    Leitungsrecht (§ 15 Abs 3), und die Anlage ist auf Aufforderung des Eigentümers abzutragen. -/
theorem folge_untaetigkeit :
    fristStand .ooe .baubeginn ⟨2024, 1, 10⟩ ⟨2027, 3, 1⟩ none none = some .erloschen ∧
      leitungsrechtWirksam .ooe ⟨2027, 3, 1⟩ .ja = some .nein ∧
      abtragungGeschuldet .ooe ⟨2027, 3, 1⟩ true false false .offen .offen = some .ja := by
  decide

end AustrianLawLean.Faelle.Starkstromleitung
