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
    **Antwort:** Nein, wenn keine Hemmung (§ 62 Abs 2) den Lauf der Fünf-Jahres-Frist gehemmt hat, keine strafrechtliche Frist länger
    läuft (§ 62 Abs 3) und Sie kein gleichartiges neues Vergehen begangen haben (§ 62 Abs 4). Fünf Jahre nach dem Ende des
    Verhaltens ist die Verfolgung ausgeschlossen, wenn bis dahin kein Einleitungsbeschluss gefasst ist (§ 62 Abs 1 Z 2 TÄKG).
    Diese Frist endete am 3. März 2026. Schon sie genügt, auch wenn die Frist ab Kenntnis des Disziplinaranwalts (Z 1) eingehalten
    ist, etwa bei Kenntnis am 1. Juni 2025 und Verfolgungshandlung am 1. Juli 2025. -/
theorem frage_tierarztin_fuenf_jahre :
    z1 ⟨2025, 6, 1⟩ 0 (some ⟨2025, 7, 1⟩) ⟨2026, 3, 4⟩ = .ja ∧
    verfolgbar ⟨2025, 6, 1⟩ ⟨2021, 3, 3⟩ 0 0 (some ⟨2025, 7, 1⟩) (some ⟨2026, 3, 4⟩) ⟨2026, 3, 4⟩ = .nein := by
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
    **Antwort:** Ja, was die Fünf-Jahres-Frist betrifft. Tritt der Erfolg nach dem Ende des Verhaltens ein, läuft die Frist erst
    ab diesem Zeitpunkt (§ 40 Abs 1 ApoKG, Schlussteil); das gilt, wenn der Erfolg zum Tatbestand gehört. Die Frist ab Kenntnis (Z 1)
    prüft diese Antwort nicht. Die Zehn-Jahres-Frist (Z 3) endete aber am 1. Juni 2026: Wurde bis dahin kein Disziplinarerkenntnis
    gefällt, ist die Verfolgung am 31. Dezember 2026 ausgeschlossen, wenn keine Hemmung (Abs 2, 5) und keine längere strafrechtliche
    Frist (Abs 3) läuft und Sie kein neues Disziplinarvergehen begangen haben (Abs 4). -/
theorem frage_apothekerin_schlussteil :
    z2 (beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩)) 0 (some ⟨2021, 4, 1⟩) ⟨2021, 4, 1⟩ = .ja ∧
    z3 (beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩)) 0 none ⟨2026, 12, 31⟩ = .nein := by
  decide +kernel

open AustrianLawLean.ApoKG.Disziplinar in
/-- **Frage:** Ich bin Apotheker in Österreich. Mir wurde das Verbot der Ausübung des Apothekerberufs rechtskräftig am
    5. Mai 2020 auferlegt, und ich habe keine andere noch nicht getilgte Strafe. Wann wird es getilgt?
    **Antwort:** Das ist offen. Die Tilgungsfrist beträgt fünfzehn Jahre ab Rechtskraft (§ 67 Abs 4 Z 4 ApoKG). Sie endet am
    Samstag, 5. Mai 2035. Ob das Ende nach § 84 StPO (über § 70 Abs 1 ApoKG) auf Montag, 7. Mai, rückt und die Tilgung erst am
    8. Mai eintritt, ist eine offene Lesart. Am 8. Mai 2035 ist das Verbot nach beiden Lesarten getilgt. -/
theorem frage_apotheker_verbot_tilgung :
    getilgtAm ⟨2036, 1, 1⟩ ⟨2035, 5, 6⟩ [[(.verbot, some ⟨2020, 5, 5⟩)]] = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Kammerdisziplin
