import AustrianLawLean.KrntGTG.Teilung

/-!
# Fragen: Grundstücksteilung und Grundabtretung in Kärnten (K-GTG)

Beispielfragen an `KrntGTG/Teilung.lean` (Kärntner Grundstücksteilungsgesetz, Gesetzesnummer 10000102, Fassung 1. Jänner 2027).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KrntGTG

open AustrianLawLean.KrntGTG

/-- **Frage:** Ich möchte in Kärnten ein Grundstück teilen, und die Teilung geschieht im Zuge eines Enteignungsverfahrens zugunsten des Landes.
    Brauche ich dafür eine Genehmigung der Gemeinde nach dem Kärntner Grundstücksteilungsgesetz?
    **Antwort:** Nein. Nach § 1 Abs 2 lit a unterliegt diese Teilung nicht diesem Gesetz. -/
theorem gtg_frage_enteignung_ohne_genehmigung : brauchtGenehmigung .enteignung = false := rfl

/-- **Frage:** Die Gemeinde in Kärnten möchte meine Teilung ablehnen, weil ein Bebauungsplan einen Mindestabstand vorschreibt, den das Gebäude auf
    meinem Grundstück schon seit Jahren unterschreitet, und dieser Widerspruch besteht allein in dieser Verringerung. Darf sie das deshalb ablehnen?
    **Antwort:** Nein, wegen dieses Widerspruchs allein nicht. Das ist die Ausnahme in § 2 Z 2 (Annahme des Beispiels: Die Verringerung
    betrifft nur Abstände, die im vorhandenen Baubestand bereits verwirklicht sind). -/
theorem gtg_frage_abstand_im_bestand : z2 gtg_muster_abstand = .nein := gtg_muster_abstand_z2

/-- **Frage:** Ich habe in Kärnten ein Grundstück von 100 Quadratmetern, und die Gemeinde verlangt davon 21 Quadratmeter für eine neue Straße.
    Muss ich das abtreten?
    **Antwort:** Nein. Nach § 3 Abs 3 sind höchstens 20 Prozent zulässig, also höchstens 20 Quadratmeter. Liegt auf der anderen Straßenseite
    ein Vorteil und bis zur Achse nur ein Ausmaß von 10 Quadratmetern, sind nach § 3 Abs 4 sogar nur 10 Quadratmeter zulässig
    (Annahme des Beispiels: Die Straße liegt bis zur Achse, 10 m²). -/
theorem gtg_frage_zwanzig_prozent :
    imRahmen gtg_beispielFlaechen 21 = false ∧ lageGrenze .neuMitVorteil gtg_beispielFlaechen 20 = false :=
  ⟨by decide, by decide⟩

/-- **Frage:** Die Gemeinde in Kärnten hat vor etwas mehr als fünf Jahren eine Teilung genehmigt, und mein Grund wurde für eine Straße abgetreten, aber dort
    wurde nie begonnen. Kann ich den Grund zurückverlangen?
    **Antwort:** Ja, wenn keine Verlängerung der Durchführungsfrist durch Bescheid erfolgt ist, die Frist von fünf Jahren nach Rechtskraft
    abgelaufen ist und der Zeitraum von fünf Jahren danach noch nicht vorbei ist (§ 3a Abs 1). Beispiel: Rechtskraft 1. März 2020, Abfrage am
    1. Juni 2025: Der Anspruch besteht (Annahme des Beispiels: keine Verlängerung). -/
theorem gtg_frage_rueckuebereignung : rueckuebereignungW false ⟨2020, 3, 1⟩ ⟨2025, 6, 1⟩ 0 = .ja := by decide

end AustrianLawLean.Fragen.KrntGTG
