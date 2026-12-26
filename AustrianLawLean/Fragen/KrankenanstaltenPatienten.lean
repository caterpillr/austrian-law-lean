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
mit Öffentlichkeitsrecht gemeint. Private Spitäler folgen in vielem anderen Regeln.
-/

namespace AustrianLawLean.Fragen.KrankenanstaltenPatienten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Krankenanstalten

/-- **Frage:** Sie waren im März 2014 in einem Salzburger Spital in Behandlung. Darf das Spital Ihre Krankengeschichte im April 2024 wegwerfen?
    **Antwort:** Nein. Salzburger Spitäler müssen Krankengeschichten mindestens dreißig Jahre ab ihrem Abschluss aufbewahren. -/
theorem krankengeschichte_nach_zehn_jahren :
    SKAG.Patient.mindestfristAbgelaufen .krankengeschichte ⟨2014, 3, 10⟩ ⟨2024, 4, 10⟩ = .nein := by decide +kernel

/-- **Frage:** Sie wurden in Salzburg im März 2014 nur ambulant behandelt. Darf das Salzburger Spital die Aufzeichnungen darüber im April 2024 vernichten?
    **Antwort:** Ja. In Salzburg müssen Aufzeichnungen über ambulante Behandlungen mindestens zehn Jahre aufbewahrt werden. Diese Mindestfrist ist im April 2024 abgelaufen. -/
theorem ambulant_nach_zehn_jahren :
    SKAG.Patient.mindestfristAbgelaufen .ambulant ⟨2014, 3, 10⟩ ⟨2024, 4, 10⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben in einem Salzburger Spital ein Röntgenbild von 2014, das dreißig Jahre lang verlässlich lesbar bleibt. Darf das Salzburger Spital es im April 2025 vernichten?
    **Antwort:** Offen. Ob in Salzburg für haltbare Bilder zehn oder dreißig Jahre gelten, sagt der Gesetzestext nicht eindeutig. -/
theorem roentgen_haltbar_offen :
    SKAG.Patient.mindestfristAbgelaufen (.bildOderVideo true) ⟨2014, 3, 10⟩ ⟨2025, 4, 10⟩ = .offen := by decide +kernel

/-- **Frage:** Sie wollen Ihre Partnerin in einem öffentlichen Spital in der Steiermark begleiten, ohne selbst Spitalspflege zu brauchen, und es ist Platz. Muss das steirische Spital Sie aufnehmen?
    **Antwort:** Ja. In öffentlichen Spitälern in der Steiermark sind solche Begleitpersonen aufzunehmen, wenn es räumlich möglich ist. -/
theorem steirische_begleitung : StKAG.Patient.begleitperson ⟨2026, 3, 9⟩ .oeffentlich false true = .muss := by decide +kernel

/-- **Frage:** Sie wollen Ihren Partner in einem öffentlichen Spital in Salzburg begleiten, die ärztliche Leitung würde zustimmen und Platz ist da, aber es gibt keinen besonderen Grund. Darf das Salzburger Spital Sie aufnehmen?
    **Antwort:** Nein. In Salzburg darf eine solche Begleitperson nur in besonders berücksichtigungswürdigen Fällen aufgenommen werden. -/
theorem salzburger_begleitung :
    SKAG.Patient.begleitperson ⟨2026, 3, 9⟩ .oeffentlich false .nein true true = .nichtZulaessig := by decide +kernel

/-- **Frage:** Sie brauchen in einem öffentlichen Salzburger Spital noch Pflege, verstoßen aber wiederholt gegen die Hausordnung, und ein Notfall sind Sie nicht. Müssen Sie in Salzburg damit rechnen, entlassen zu werden?
    **Antwort:** Ja. In Salzburg ist dann zu entlassen. Wer sofort im Spital behandelt werden muss, darf deswegen nicht entlassen werden. -/
theorem hausordnung_salzburg :
    SKAG.Patient.zuEntlassen ⟨2026, 3, 9⟩ .oeffentlich ⟨.nein, false, .ja, .nein, false⟩ = .ja := by decide +kernel

/-- **Frage:** Sie sind in Salzburg oder der Steiermark von einer Behörde in ein Spital eingewiesen worden. Dürfen Sie auf eigenen Wunsch früher gehen?
    **Antwort:** Nein. In Salzburg und in der Steiermark ist eine vorzeitige Entlassung dann nicht zulässig. -/
theorem eingewiesen_nicht_frueher :
    SKAG.Patient.vorzeitig ⟨2026, 3, 9⟩ true = .unzulaessig ∧
      StKAG.Patient.vorzeitig ⟨2026, 3, 9⟩ true = .unzulaessig := by decide +kernel

/-- **Frage:** Ein Angehöriger von Ihnen ist in einem öffentlichen Spital in Salzburg oder der Steiermark verstorben, und es gibt keinen Grund für eine Obduktion wie eine Anordnung oder eine unklare Diagnose. Weder der Verstorbene noch Sie als nächste Angehörige haben zugestimmt. Darf das Salzburger oder steirische Spital dennoch obduzieren?
    **Antwort:** Nein. Ohne einen solchen Grund braucht eine Obduktion in Salzburg und der Steiermark eine Zustimmung. Entweder hat der Verstorbene zu Lebzeiten zugestimmt oder die nächsten Angehörigen stimmen zu. -/
theorem obduktion_ohne_zustimmung :
    SKAG.Patient.obduktion ⟨2026, 3, 9⟩ .oeffentlich false .nein .nein false false = .darfNicht ∧
      StKAG.Patient.obduktion ⟨2026, 3, 9⟩ .oeffentlich false .nein .nein false false false = .darfNicht := by decide +kernel

/-- **Frage:** Sie haben in der Steiermark eine Rechnung eines öffentlichen Spitals bekommen und nur um Ratenzahlung gebeten. Ist damit die Frist für den Einspruch gewahrt?
    **Antwort:** Nein. In der Steiermark gilt ein Ansuchen um Zahlungsaufschub oder Raten nicht als Einspruch. Wer Einwände hat, muss rechtzeitig schriftlich und begründet bei der Stelle Einspruch erheben, die die Rechnung ausgestellt hat. -/
theorem raten_kein_einspruch :
    StKAG.Gebuehren.wirksamerEinspruch ⟨2026, 3, 9⟩ .oeffentlich ⟨⟨2026, 3, 10⟩, true, true, true, true⟩ none argKalender = .nein := by
  decide +kernel

/-- **Frage:** Sie haben die Rechnung eines öffentlichen Spitals in der Steiermark sieben Wochen nach ihrer Vorschreibung noch nicht bezahlt. Fallen Verzugszinsen an?
    **Antwort:** Ja. In der Steiermark sind nach Ablauf von sechs Wochen ab der Fälligkeit die gesetzlichen Verzugszinsen zu verrechnen. -/
theorem sieben_wochen_zinsen :
    StKAG.Gebuehren.verzugszinsenPflicht ⟨2026, 3, 2⟩ .oeffentlich ⟨2026, 4, 20⟩ = .ja := by decide +kernel

/-- **Frage:** Sie bestreiten in Salzburg die Rechnung eines öffentlichen Spitals. Kann das Salzburger Spital den Betrag trotzdem im Verwaltungsweg eintreiben?
    **Antwort:** Nein. In Salzburg wird das Vollstreckungsverfahren im Verwaltungsweg dann eingestellt. Das Spital kann den Anspruch aber vor Gericht geltend machen. -/
theorem bestritten_nicht_verwaltungsweg :
    SKAG.Gebuehren.vollstreckung ⟨2026, 3, 9⟩ .oeffentlich true true = .einzustellen := by decide +kernel

/-- **Frage:** Sie sind gesetzlich krankenversichert, wohnen in Österreich, brauchen Spitalspflege und sind kein Notfall. Muss ein öffentliches Spital in Salzburg oder der Steiermark Sie aufnehmen, wenn es dafür eingerichtet ist und Platz hat?
    **Antwort:** Ja. In Salzburg und der Steiermark müssen öffentliche Spitäler gesetzlich Krankenversicherte dann aufnehmen. Eine private Versicherung allein genügt dafür nicht. -/
theorem sozialversichert_aufnehmen :
    SKAG.Betrieb.aufnahme ⟨2026, 3, 9⟩ .oeffentlich ⟨.ja, false, .nein, true, .nein, .nein⟩ = .muss ∧
      StKAG.Betrieb.aufnahme ⟨2026, 3, 9⟩ .oeffentlich .offen ⟨.ja, false, .nein, true, .nein, .nein⟩ = .muss := by decide +kernel

end AustrianLawLean.Fragen.KrankenanstaltenPatienten
