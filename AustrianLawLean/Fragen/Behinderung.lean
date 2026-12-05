import AustrianLawLean.BEinstG.Beschaeftigungspflicht
import AustrianLawLean.BEinstG.Kuendigung
import AustrianLawLean.BEinstG.Diskriminierung

/-!
# Fragen: Behinderung im Betrieb

Beispielfragen an die Module von AP 58. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Behinderung

/-! ## Beschäftigungspflicht und Ausgleichstaxe -/

open AustrianLawLean.BEinstG.Beschaeftigungspflicht in
/-- **Frage:** Unser Betrieb hat im ganzen Jahr 2026 durchgehend 120 Dienstnehmer, aber niemanden mit einem
    Grad der Behinderung von mindestens 50 vH. Was kostet uns das im Monat?
    **Antwort:** Ja, es fällt eine Ausgleichstaxe an: Die Pflichtzahl ist 120 / 25 = 4, es fehlen vier
    Personen, und für Betriebe mit 100 bis 399 Dienstnehmern beträgt die Taxe 2026 485 Euro je fehlender
    Person und Monat, also 1 940 Euro im Monat (§ 9 Abs 2 BEinstG, Verordnung BGBl. II Nr. 280/2025). -/
theorem frage_taxe_120 :
    taxeMonatCent 2026 ⟨120, []⟩ = some 194000 := by
  decide

open AustrianLawLean.BEinstG.Beschaeftigungspflicht in
/-- **Frage:** Wir haben 24 Dienstnehmer und keinen begünstigten Behinderten. Müssen wir eine
    Ausgleichstaxe zahlen?
    **Antwort:** Nein, die Beschäftigungspflicht beginnt erst bei 25 Dienstnehmern (§ 1 Abs 1 BEinstG). -/
theorem frage_unter_25 :
    taxeMonatCent 2026 ⟨24, []⟩ = some 0 := by
  decide

open AustrianLawLean.BEinstG.Beschaeftigungspflicht in
/-- **Frage:** Ich habe einen Grad der Behinderung von 45 vH und bin österreichischer Staatsbürger. Zähle
    ich für meinen Arbeitgeber als begünstigter Behinderter?
    **Antwort:** Nein, begünstigt ist man erst ab einem Grad der Behinderung von 50 vH (§ 2 Abs 1 BEinstG). -/
theorem frage_grad_45 :
    ({ grad := 45 } : Person).beguenstigt = false := by
  decide

/-! ## Kündigung eines begünstigten Behinderten -/

open AustrianLawLean.BEinstG.Kuendigung in
/-- **Frage:** Ich bin seit sechs Jahren im Betrieb, begünstigter Behinderter (schon bei der Einstellung
    festgestellt) und kein Betriebsratsmitglied. Mein Chef kündigt mich ohne vorherige Zustimmung des
    Behindertenausschusses. Ist die Kündigung wirksam?
    **Antwort:** Nein, sie ist rechtsunwirksam, weil der Behindertenausschuss vorher zustimmen muss; eine
    nachträgliche Zustimmung gibt es nur im Ausnahmefall, wenn der Chef von der Begünstigung nichts wusste
    und nichts wissen musste (§ 8 Abs 2 BEinstG). -/
theorem frage_kuendigung_ohne_zustimmung :
    wirkung { dauerMonate := 72, beguenstigt := true, feststellung := .vorDienstbeginn } .keine false
      = .rechtsunwirksam := by
  decide

open AustrianLawLean.BEinstG.Kuendigung in
/-- **Frage:** Ich bin seit zwei Jahren im Betrieb (eingetreten 2024), schon bei der Einstellung als
    begünstigter Behinderter festgestellt. Muss mein Chef für die Kündigung den Behindertenausschuss fragen?
    **Antwort:** Nein, in den ersten vier Jahren eines nach dem 31. Dezember 2010 begründeten
    Dienstverhältnisses gilt der besondere Kündigungsschutz nicht, wenn die Begünstigung nicht erst im
    Dienstverhältnis festgestellt wurde und kein Konzernwechsel vorliegt (§ 8 Abs 6 lit b, § 27 Abs 8
    BEinstG). Die Kündigung richtet sich dann nach dem übrigen Recht. -/
theorem frage_zwei_jahre :
    wirkung { dauerMonate := 24, beguenstigt := true, feststellung := .vorDienstbeginn } .keine false
      = .keinBesondererSchutz := by
  decide

/-! ## Diskriminierung wegen Behinderung -/

open AustrianLawLean.BEinstG.Diskriminierung in
/-- **Frage:** Mir wurde am Tag 0 gekündigt, ich vermute wegen meiner Behinderung (Grad 30 vH). Ich habe am
    Tag 15 das Schlichtungsverfahren beim Sozialministeriumservice beantragt. Kann ich die Kündigung noch
    gerichtlich anfechten?
    **Antwort:** Nein, das Schlichtungsverfahren muss binnen 14 Tagen ab Zugang der Kündigung beantragt
    werden, sonst ist die Anfechtung verfristet; dass der Grad unter 50 vH liegt, spielt für den
    Diskriminierungsschutz keine Rolle (§ 7k Abs 1 und 2 Z 2 BEinstG, OGH RS0126582). -/
theorem frage_schlichtung_zu_spaet :
    klageStatus { einleitung := some 15, bestaetigung := some 40 } 45 = .verfristet := by
  decide

end AustrianLawLean.Fragen.Behinderung
