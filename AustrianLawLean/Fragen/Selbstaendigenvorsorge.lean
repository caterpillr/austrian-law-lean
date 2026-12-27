import AustrianLawLean.BMSVG.Uebertritt47
import AustrianLawLean.BMSVG.Selbstaendigenvorsorge49
import AustrianLawLean.BMSVG.SelbstaendigenAuszahlung55

/-!
# Fragen: Selbständigenvorsorge und Wechsel in die neue Abfertigung

Beispielfragen an die Module zum BMSVG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Zur Abfertigung der Arbeitnehmer siehe `Fragen.AbfertigungNeu`.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Selbstaendigenvorsorge

open AustrianLawLean.BMSVG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- **Frage:** Ich habe mein Gewerbe in Österreich vor einem Jahr ruhend gemeldet: Bekomme ich das Geld aus
    der Selbständigenvorsorge schon?
    **Antwort:** Nein. Nach zwei Jahren Ruhen geht es mit 36 Beitragsmonaten seit der ersten Zahlung oder
    letzten Auszahlung, oder ohne diese Monate, wenn Sie seit fünf Jahren keine Beiträge mehr zu leisten
    haben. Mit einer Eigenpension können Sie sofort verfügen. Ob Zeiten als Arbeitnehmer mitzählen, nennt
    das Gesetz nicht. -/
theorem frage_selbst_gewerbe_ruht_ein_jahr :
    SelbstaendigenAuszahlung55.anspruch ⟨2027, 3, 1⟩ none (some (.ruhenGewerbe, ⟨2026, 3, 1⟩)) 60 false false
      = .nein ∧
    SelbstaendigenAuszahlung55.anspruch ⟨2028, 3, 2⟩ none (some (.ruhenGewerbe, ⟨2026, 3, 1⟩)) 36 false false
      = .ja ∧
    SelbstaendigenAuszahlung55.anspruch ⟨2027, 3, 1⟩ (some ⟨2027, 1, 1⟩) (some (.ruhenGewerbe, ⟨2026, 3, 1⟩)) 6
      false false = .ja ∧
    SelbstaendigenAuszahlung55.anspruch ⟨2032, 3, 2⟩ none (some (.ruhenGewerbe, ⟨2026, 3, 1⟩)) 6 true false = .ja := by
  decide

/-- **Frage:** Ich gehe in Österreich in Pension: Muss ich mich um die Auszahlung der Selbständigenvorsorge
    kümmern?
    **Antwort:** Nein. Verfügen Sie nicht selbst, zahlt die Kasse von sich aus: drei Monate nachdem sie von
    der Pension verständigt wurde, zum Ende des folgenden Monats. Wollen Sie etwas anderes, etwa die
    Weiterveranlagung, müssen Sie es vorher verlangen. -/
theorem frage_selbst_pension_auszahlung :
    AuszahlungFaellig15.pensionsAuszahlung ⟨2026, 3, 10⟩ false = some ⟨2026, 7, 31⟩ ∧
    AuszahlungFaellig15.pensionsAuszahlung ⟨2026, 3, 10⟩ true = none ∧
    SelbstaendigenAuszahlung55.verfuegungZulaessig .weiterveranlagung
      (SelbstaendigenAuszahlung55.anspruch ⟨2026, 3, 10⟩ (some ⟨2026, 3, 1⟩) none 6 false false) false
      .pensionskasse false false = .ja := by decide +kernel

/-- **Frage:** Ich bin in Österreich seit drei Jahren selbständige Ärztin und nach dem FSVG
    pensionsversichert: Kann ich jetzt noch freiwillig in die Selbständigenvorsorge eintreten?
    **Antwort:** Nein. Freiberufler können sich nur innerhalb eines Jahres ab dem erstmaligen Beginn ihrer
    Pflichtversicherung verpflichten. -/
theorem frage_selbst_freiberuflerin_drei_jahre :
    Selbstaendigenvorsorge49.gruppen62 ⟨false, false, false, false, false, true, false, false, false⟩
      = [.freiberuflerFsvg] ∧
    Selbstaendigenvorsorge49.beitrittMoeglich argKalender .freiberuflerFsvg ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    Selbstaendigenvorsorge49.beitrittMoeglich argKalender .freiberuflerFsvg ⟨2024, 1, 1⟩ ⟨2024, 12, 31⟩ = .ja := by
  decide +kernel

/-- **Frage:** Mein Arbeitgeber in Österreich will, dass ich in die neue Abfertigung wechsle: Muss ich?
    **Antwort:** Nein. Der Wechsel braucht eine schriftliche Vereinbarung, der auch Sie zustimmen. Ohne
    Ihre Unterschrift bleibt es bei der alten Abfertigung. -/
theorem frage_selbst_wechsel_nicht_verpflichtend :
    Uebertritt47.uebertrittMoeglich true ⟨⟨2027, 1, 1⟩, true, true, false, none⟩ = .nein ∧
    Uebertritt47.uebertrittMoeglich true ⟨⟨2027, 1, 1⟩, true, true, true, none⟩ = .ja := by decide

/-- **Frage:** Bleibt mir die alte Abfertigung, wenn ich in Österreich nur für die Zukunft in die neue
    wechsle?
    **Antwort:** Ja. Die Zahl der Monatsgehälter nach Ihren Dienstjahren am Stichtag bleibt fest. Gerechnet
    wird sie mit Ihrem letzten Monatsgehalt. Ob Sie dafür am Ende einen Anspruch haben, richtet sich
    weiter nach dem alten Recht, das ihn etwa bei Selbstkündigung in der Regel ausschließt. -/
theorem frage_selbst_nur_teilweise_gewechselt :
    (Uebertritt47.eingefroren 8 300000 .kuendigungDurchArbeitgeber).2 = 900000 ∧
    (Uebertritt47.eingefroren 8 350000 .kuendigungDurchArbeitgeber).2 = 1050000 ∧
    (Uebertritt47.eingefroren 8 350000 .kuendigungDurchArbeitnehmer).1 = .ausgeschlossenVorbehalt23a := by
  decide

/-- **Frage:** Ich habe mein Gewerbe in Österreich ruhend gemeldet und der Vorsorgekasse nichts gesagt: Ist
    das Geld verloren?
    **Antwort:** Nein. Geben Sie binnen sechs Monaten nach dem Entstehen des Anspruchs keine Erklärung ab,
    wird es weiter veranlagt. -/
theorem frage_selbst_ohne_erklaerung :
    SelbstaendigenAuszahlung55.weiterveranlagt argKalender .ruhenOderEnde ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none = .ja ∧
    SelbstaendigenAuszahlung55.weiterveranlagt argKalender .ruhenOderEnde ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Selbstaendigenvorsorge
