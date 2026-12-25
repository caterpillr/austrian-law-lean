import AustrianLawLean.BSpG.Strafe
import AustrianLawLean.BSpG.Geschaeft
import AustrianLawLean.BSpG.Konzession

/-!
# Fragen: Bausparkassen (Geschäft, Konzession, Strafe)

Beispielfragen an die Module `BSpG.Strafe`, `BSpG.Geschaeft` und `BSpG.Konzession`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BausparkassenAufsicht

open AustrianLawLean.Grundlagen.Wertung

open BSpG.Strafe in
/-- **Frage:** Eine Bausparkasse ist im Jänner 2012 bei der Zuteilung von den Allgemeinen Bedingungen abgewichen, um andere
    Sparer zu bevorzugen. Galt für diese Tat eine Höchststrafe von 60 000 Euro?
    **Antwort:** Nein, 30 000 Euro; die 60 000 Euro gelten für Taten ab 1. Mai 2012 (Tatzeitrecht, § 1 Abs 2 VStG). Ob die
    Tat noch bestraft werden kann, prüft das Modell nicht; die Strafbarkeit ist in der Regel nach drei Jahren verjährt
    (§ 31 Abs 2 VStG). -/
theorem frage_bspg_alte_tat : hoechststrafe ⟨2012, 1, 15⟩ = some (.euro 30000) := by decide

open BSpG.Geschaeft in
/-- **Frage:** Eine Bausparkasse vergibt sonstige Wohnbaudarlehen, refinanziert aus der Zuteilungsmasse, im Ausmaß des
    Sechsfachen ihrer anrechenbaren Eigenmittel. Liegt das im Rahmen des § 2 Abs 1 Z 2 lit b?
    **Antwort:** Nein, die Grenze ist das Fünffache. -/
theorem frage_sechsfach : sonstigeDarlehenImRahmen ⟨2026, 12, 25⟩ 600000000 0 100000000 = some false := by decide

open BSpG.Geschaeft in
/-- **Frage:** Dürfen die nicht aus der Zuteilungsmasse refinanzierten Darlehen derselben Art das Fünffache der Eigenmittel
    zusätzlich überschreiten, ohne dass die Grenze verletzt ist?
    **Antwort:** Ja, sie zählen nach § 2 Abs 1 Z 2 lit b nicht (andere Aufsichtsvorschriften sind nicht geprüft). -/
theorem frage_andere_refinanzierung : sonstigeDarlehenImRahmen ⟨2026, 12, 25⟩ 500000000 9000000000 100000000 = some true := by
  decide

open BSpG.Konzession in
/-- **Frage:** Meine Bausparkasse ändert die Gebühren in ihren Allgemeinen Bedingungen. Braucht sie dafür eine Bewilligung der
    FMA?
    **Antwort:** Nein. Die Gebühren stehen in § 4 Abs 1 Z 8; § 7 Abs 1 nennt nur Z 1 bis 7, für sonstige Bestimmungen genügt
    die Anzeige nach § 7 Abs 2. -/
theorem frage_gebuehren : bewilligungspflichtig (.bedingung .gebuehren) = false := by decide

open BSpG.Konzession in
/-- **Frage:** Ich zahle in einen Bausparvertrag ein, und die Bausparkasse überträgt ihren Bestand auf eine andere. Muss ich
    zustimmen, damit die Übertragung wirksam wird?
    **Antwort:** Nein. Nötig sind die Übertragung auf eine andere Bausparkasse, ein schriftlicher Vertrag und die Bewilligung der FMA; die Zustimmung der Bausparer ist ohne
    Einfluss (§ 13 Abs 1 und 2). -/
theorem frage_zustimmung : uebertragungWirksam true true true false = true := by decide

open BSpG.Konzession in
/-- **Frage:** Eine Bausparkasse, die am 31. Jänner eine Gebührenänderung anzeigt, will sie am 28. Februar in Kraft setzen. War
    die Anzeige rechtzeitig?
    **Antwort:** Offen. Vorwärts gerechnet (31. Jänner plus ein Monat) ist der 28. Februar, rückwärts (ein Monat vor dem
    28. Februar) der 28. Jänner; der Text sagt nicht, welche Zählung gilt. -/
theorem frage_monatsende : anzeigeRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some .offen := by decide

end AustrianLawLean.Fragen.BausparkassenAufsicht
