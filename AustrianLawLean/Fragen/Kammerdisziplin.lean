import AustrianLawLean.TAeKG.Disziplinar
import AustrianLawLean.ApoKG.Disziplinar

/-!
# Fragen: Disziplinarverfahren und Tilgung bei Tierärztekammer und Apothekerkammer

Beispielfragen an die Module `TAeKG.Disziplinar` (§§ 62, 65 TÄKG) und `ApoKG.Disziplinar` (§§ 40, 67 ApoKG). Die Antworten
gelten im Modell (siehe Dateikopf der Module); sie setzen die Tatsachen so voraus, wie die Frage sie nennt. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kammerdisziplin

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Tierärztekammer -/

open AustrianLawLean.TAeKG.Disziplinar in
/-- **Frage:** Ich bin Tierärztin in Österreich. Mein Fehlverhalten endete am 3. März 2021. Die Tierärztekammer hat erst am
    4. März 2026 einen Einleitungsbeschluss gefasst. Darf sie mich noch disziplinär verfolgen?
    **Antwort:** Nein, wenn die Tat nicht zugleich gerichtlich strafbar ist und deshalb länger verjährt, Sie kein neues
    gleichartiges Vergehen begangen haben und die Frist nicht gehemmt war (§ 62 Abs 2 bis 4 TÄKG). Die Frist von fünf Jahren
    nach dem Ende des Verhaltens endete dann am 3. März 2026 (§ 62 Abs 1 Z 2 TÄKG). Der Beschluss kam zu spät. -/
theorem frage_tierarztin_fuenf_jahre :
    z1 ⟨2025, 6, 1⟩ 0 (some ⟨2025, 7, 1⟩) ⟨2026, 3, 4⟩ = .ja ∧
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) .nein .nein ⟨2026, 3, 4⟩ = .nein ∧
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) .ja .nein ⟨2026, 3, 4⟩ = .ja := by
  decide +kernel

open AustrianLawLean.TAeKG.Disziplinar in
/-- **Frage:** Ich bin Tierarzt in Österreich. Gegen mich wurde am 4. Mai 2020 rechtskräftig ein schriftlicher Verweis
    ausgesprochen, und ich habe keine andere noch nicht getilgte Strafe. Gilt er am 5. Mai 2021 noch?
    **Antwort:** Nein. Ein Verweis wird ein Jahr nach der Rechtskraft getilgt (§ 65 Abs 2 Z 1 TÄKG), die Tilgung tritt kraft
    Gesetzes ein (§ 65 Abs 3 TÄKG). Das Fristende ist der 4. Mai 2021, die Tilgung gilt ab dem Tag danach. Käme eine weitere
    rechtskräftige Strafe hinzu, würden die Fristen nur gemeinsam getilgt (§ 65 Abs 5). -/
theorem frage_tierarzt_verweis_getilgt :
    getilgtAm ⟨2021, 5, 5⟩ ⟨2021, 5, 5⟩ [[(.verweis, some ⟨2020, 5, 4⟩)]] = some .ja := by
  decide +kernel

/-! ## Apothekerkammer -/

open AustrianLawLean.ApoKG.Disziplinar AustrianLawLean.Kammern.Disziplinarfristen in
/-- **Frage:** Ich bin Apothekerin in Österreich. Mein Verhalten endete am 1. März 2016. Der Erfolg, der zum Vorwurf gehört,
    trat erst am 1. Juni 2016 ein. Die Apothekerkammer hat am 1. April 2021 den Einleitungsbeschluss gefasst. Ist das noch
    rechtzeitig?
    **Antwort:** Ja, für die Frist von fünf Jahren: Gehört der Erfolg zum Tatbestand, läuft sie erst ab dem 1. Juni 2016
    (§ 40 Abs 1 ApoKG). Vorausgesetzt ist auch, dass die Apothekerkammer innerhalb eines Jahres ab Kenntnis eine Verfolgungshandlung gesetzt hat.
    Ohne Disziplinarerkenntnis ist die Verfolgung am 31. Dezember 2026 dennoch ausgeschlossen, weil die Zehn-Jahres-Frist am
    1. Juni 2026 endete. Das gilt nicht, wenn die Frist gehemmt ist, die Tat gerichtlich strafbar ist und länger verjährt oder
    Sie ein neues Disziplinarvergehen begangen haben (§ 40 Abs 2 bis 5 ApoKG). -/
theorem frage_apothekerin_schlussteil :
    z2 (beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩)) 0 (some ⟨2021, 4, 1⟩) ⟨2021, 4, 1⟩ = .ja ∧
    z3 (beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩)) 0 none ⟨2026, 12, 31⟩ = .nein ∧
    verfolgbarApo ⟨2021, 3, 1⟩ ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩) ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2021, 3, 15⟩)
      (some ⟨2021, 4, 1⟩) none .nein .nein .nein ⟨2026, 12, 31⟩ = .nein := by
  decide +kernel

open AustrianLawLean.ApoKG.Disziplinar in
/-- **Frage:** Ich bin Apotheker in Österreich. Mir wurde das Verbot der Ausübung des Apothekerberufs rechtskräftig am
    5. Mai 2020 auferlegt, und ich habe keine andere noch nicht getilgte Strafe. Wann wird es getilgt?
    **Antwort:** Das ist offen. Die Tilgungsfrist von fünfzehn Jahren ab Rechtskraft endet am Samstag, 5. Mai 2035 (§ 67 Abs 4
    Z 4 ApoKG). Ob das Ende auf Montag, 7. Mai, rückt und das Verbot erst am 8. Mai getilgt ist, ist unklar. Ab dem 8. Mai 2035
    ist es jedenfalls getilgt. -/
theorem frage_apotheker_verbot_tilgung :
    getilgtAm ⟨2036, 1, 1⟩ ⟨2035, 5, 6⟩ [[(.verbot, some ⟨2020, 5, 5⟩)]] = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Kammerdisziplin
