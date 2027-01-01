import AustrianLawLean.BgldLKFG.Klubfinanzierung
import AustrianLawLean.NOeLKFG.Klubbeitrag
import AustrianLawLean.OoeLKFG.Landesbeitrag

/-!
# Fragen: Klubfinanzierung in Burgenland, Niederösterreich und Oberösterreich

Fragen zu Terminen und Voraussetzungen der Förderung der Landtagsklubs, Fassung am 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagsklubsFinanzierung

open AustrianLawLean.Grundlagen AustrianLawLean.Landtagsklubs

/-! ## Burgenland -/

/-- **Frage:** Bekommt Ihr Klub im Burgenland die Unterstützung zu festen Terminen im Jahr?
    **Antwort:** Ja, in vier gleich großen Teilbeträgen, jeweils zum 1. Februar, 1. Mai, 1. August und 1. November
    (§ 3 Abs 1 Bgld LKFG). Ändert sich die Zahl der Klubmitglieder, wird ab dem nächsten Monatsersten neu berechnet (§ 3 Abs 2). -/
theorem frage_bgld_termine :
    BgldLKFG.zahlungstermine 2027 = [⟨2027, 2, 1⟩, ⟨2027, 5, 1⟩, ⟨2027, 8, 1⟩, ⟨2027, 11, 1⟩] := by
  decide

/-! ## Niederösterreich -/

/-- **Frage:** Ihre Partei hat drei Abgeordnete im Niederösterreichischen Landtag und kein Mitglied der Landesregierung. Können die
drei einen Landtagsklub bilden?
    **Antwort:** Nein. Ein Klub entsteht erst, wenn mehr als drei Abgeordnete derselben Partei angehören; mit vier
    Abgeordneten ist es so weit (§ 1 Abs 1 NÖ LKFG). Ob ein Regierungsmitglied der Partei mitzählt, sagt der Text nicht; mit einem
    solchen wäre die Antwort offen. -/
theorem frage_noe_drei_nein :
    NOeLKFG.klubBildetMitRegierung 3 0 = .nein ∧ NOeLKFG.klubBildetMitRegierung 4 0 = .ja ∧
      NOeLKFG.klubBildetMitRegierung 3 1 = .offen := by
  decide

/-- **Frage:** Der neugewählte Niederösterreichische Landtag tagt erstmals am 15. Jänner 2027. Ab wann bekommt ein
Klub, der dann entsteht, die Förderung?
    **Antwort:** Ab dem 1. April 2027: die Förderung gebührt ab dem Quartal, das auf die erste Sitzung folgt (§ 2 Abs 3
    NÖ LKFG). -/
theorem frage_noe_beginn :
    NOeLKFG.foerderBeginn ⟨2027, 1, 15⟩ = ⟨2027, 4, 1⟩ := by
  decide

/-! ## Oberösterreich -/

/-- **Frage:** Bis wann muss Ihr Klub in Oberösterreich den Antrag für den Landesbeitrag des Jahres 2027 stellen?
    **Antwort:** Bis 31. Dezember 2026; dieser Tag ist vorbei. Wer den Antrag für 2027 nicht gestellt hat, verliert den
    Anspruch auf den Landesbeitrag für 2027 (§ 1 Abs 3 Oö LKFG). Der nächste Termin ist der 31. Dezember 2027 für das Jahr 2028. -/
theorem frage_ooe_antrag :
    OoeLKFG.antragsfrist 2027 = ⟨2026, 12, 31⟩ := by
  decide

/-- **Frage:** Bekommt Ihr Klub in Oberösterreich einen Aufschlag von 3 %, wenn 3 der 7 Landtagsabgeordneten des Klubs Frauen sind?
    **Antwort:** Ja. Mehr als 40 % der Abgeordneten des Klubs sind Frauen; 3 von 7 sind 42,9 % (§ 2 Abs 3 Oö LKFG). Bei genau
    2 von 5 (40 %) gibt es keinen Aufschlag. -/
theorem frage_ooe_zuschlag :
    OoeLKFG.frauenanteilUeber40 3 7 = true ∧ OoeLKFG.frauenanteilUeber40 2 5 = false := by
  decide

end AustrianLawLean.Fragen.LandtagsklubsFinanzierung
