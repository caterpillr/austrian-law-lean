import AustrianLawLean.SKAG.Patient
import AustrianLawLean.SKAG.Gebuehren
import AustrianLawLean.SKAG.Betrieb
import AustrianLawLean.StKAG.Patient
import AustrianLawLean.StKAG.Gebuehren
import AustrianLawLean.StKAG.Betrieb

/-!
# Fragen: Spital in Salzburg und der Steiermark (Krankengeschichte, Entlassung, Begleitung, Rechnung)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für die am 25. Dezember 2026 geltenden Fassungen des Salzburger Krankenanstaltengesetzes 2000 (SKAG) und des
Steiermärkischen Krankenanstaltengesetzes 2012 (StKAG). Wo eine Frage eine Krankenanstalt ‚öffentlich‘ nennt, ist eine Anstalt
mit Öffentlichkeitsrecht gemeint.
-/

namespace AustrianLawLean.Fragen.KrankenanstaltenPatienten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Frage: Darf ein Salzburger Spital eine im März 2014 abgeschlossene Krankengeschichte im April 2024 wegwerfen?

Nein. Sie ist mindestens dreißig Jahre ab ihrem Abschluss aufzubewahren (§ 35 Abs 8 SKAG). -/
theorem krankengeschichte_nach_zehn_jahren :
    SKAG.Patient.mindestfristAbgelaufen .krankengeschichte ⟨2014, 3, 10⟩ ⟨2024, 4, 10⟩ = .nein := by decide +kernel

/-- Frage: Gilt das auch für Aufzeichnungen über eine ambulante Behandlung, also dreißig Jahre?

Nein. In Salzburg sind es für ambulante Untersuchungen und Behandlungen mindestens zehn Jahre (§ 35 Abs 8 SKAG); im April 2024 ist die Frist zu Aufzeichnungen
aus März 2014 abgelaufen. -/
theorem ambulant_nach_zehn_jahren :
    SKAG.Patient.mindestfristAbgelaufen .ambulant ⟨2014, 3, 10⟩ ⟨2024, 4, 10⟩ = .ja := by decide +kernel

/-- Frage: Darf ein Salzburger Spital ein Röntgenbild, das dreißig Jahre lang verlässlich lesbar bleibt, nach elf Jahren vernichten?

Offen. In Salzburg (§ 35 Abs 8 SKAG) lässt der Satz nicht eindeutig erkennen, ob die kürzere Frist für haltbare Bilder gilt. -/
theorem roentgen_haltbar_offen :
    SKAG.Patient.mindestfristAbgelaufen (.bildOderVideo true) ⟨2014, 3, 10⟩ ⟨2025, 4, 10⟩ = .offen := by decide +kernel

/-- Frage: Muss ein steirisches Spital den Partner aufnehmen, der die Patientin nur begleiten will, wenn Platz ist?

Ja. Nach § 68 Abs 2 StKAG sind nicht anstaltsbedürftige Begleitpersonen aufzunehmen, wenn dies räumlich möglich ist. -/
theorem steirische_begleitung : StKAG.Patient.begleitperson ⟨2026, 3, 9⟩ false true = .muss := by decide +kernel

/-- Frage: Und in Salzburg, wenn die ärztliche Leitung zustimmt und Platz ist, aber kein besonderer Grund vorliegt?

Nein. § 55 SKAG lässt das nur in besonders berücksichtigungswürdigen Fällen zu. -/
theorem salzburger_begleitung :
    SKAG.Patient.begleitperson ⟨2026, 3, 9⟩ false .nein true true = .nichtZulaessig := by decide +kernel

/-- Frage: Kann ein Salzburger Spital jemanden entlassen, der wiederholt gegen die Anstaltsordnung (Hausordnung) verstößt, obwohl er noch
Spitalspflege braucht, wenn er nicht unabweisbar ist?

Ja. § 56 Abs 1 SKAG sagt, dass er dann zu entlassen ist. -/
theorem hausordnung_salzburg :
    SKAG.Patient.zuEntlassen ⟨2026, 3, 9⟩ ⟨.nein, false, .ja, .nein, false⟩ = .ja := by decide +kernel

/-- Frage: Darf ein behördlich eingewiesener Patient auf eigenen Wunsch früher gehen?

Nein. In Salzburg und in der Steiermark ist die vorzeitige Entlassung dann nicht zulässig. -/
theorem eingewiesen_nicht_frueher :
    SKAG.Patient.vorzeitig ⟨2026, 3, 9⟩ true = .unzulaessig ∧
      StKAG.Patient.vorzeitig ⟨2026, 3, 9⟩ true = .unzulaessig := by decide +kernel

/-- Frage: Darf ein öffentliches Spital in Salzburg oder der Steiermark eine Leiche obduzieren, wenn es dafür keine Anordnung und kein öffentliches oder
wissenschaftliches Interesse gibt und weder der Verstorbene noch die Angehörigen zugestimmt haben?

Nein (§ 57 SKAG, § 71 StKAG). -/
theorem obduktion_ohne_zustimmung :
    SKAG.Patient.obduktion ⟨2026, 3, 9⟩ true false .nein false false = .darfNicht ∧
      StKAG.Patient.obduktion ⟨2026, 3, 9⟩ true false .nein false false = .darfNicht := by decide +kernel

/-- Frage: Wird in der Steiermark durch ein Ansuchen um Ratenzahlung die Frist für den Einspruch gegen die Spitalsrechnung
gewahrt?

Nein. Ansuchen um Zahlungsaufschub oder Teilzahlung gelten nicht als Einspruch (§ 85 Abs 3 StKAG). -/
theorem raten_kein_einspruch :
    StKAG.Gebuehren.wirksamerEinspruch ⟨2026, 3, 9⟩ ⟨⟨2026, 3, 10⟩, true, true, true, true⟩ none argKalender = .nein := by
  decide +kernel

/-- Frage: Kostet eine Spitalsrechnung in der Steiermark Verzugszinsen, wenn sie sieben Wochen nach der Vorschreibung noch offen
ist?

Ja. Nach Ablauf von sechs Wochen sind die gesetzlichen Verzugszinsen zu verrechnen. -/
theorem sieben_wochen_zinsen :
    StKAG.Gebuehren.verzugszinsenPflicht ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = .ja := by decide +kernel

/-- Frage: Kann ein Salzburger Spital eine bestrittene Rechnung im Verwaltungsweg eintreiben?

Nein. Das Vollstreckungsverfahren ist einzustellen; der Anspruch kann aber gerichtlich geltend gemacht werden (§ 67 Abs 3 SKAG). -/
theorem bestritten_nicht_verwaltungsweg :
    SKAG.Gebuehren.vollstreckung ⟨2026, 3, 9⟩ true true = .einzustellen := by decide +kernel

/-- Frage: Muss ein öffentliches Spital in Salzburg oder der Steiermark jemanden aufnehmen, der gesetzlich (sozial)
krankenversichert ist, Spitalspflege braucht, kein Notfall (nicht unabweisbar) ist und in Österreich wohnt, wenn es für die Behandlung
eingerichtet ist und Platz hat?

Ja (§ 54 Abs 2 SKAG, §§ 67 und 87 StKAG). Fehlen Platz oder Einrichtung, bleibt es im Modell offen; Unabweisbare sind immer aufzunehmen. Eine private Versicherung allein genügt dafür nicht. -/
theorem sozialversichert_aufnehmen :
    SKAG.Betrieb.aufnahme ⟨2026, 3, 9⟩ true ⟨.ja, false, .nein, true, .nein, .nein⟩ = .muss ∧
      StKAG.Betrieb.aufnahme ⟨2026, 3, 9⟩ true ⟨.ja, false, .nein, true, .nein, .nein⟩ = .muss := by decide +kernel

end AustrianLawLean.Fragen.KrankenanstaltenPatienten
