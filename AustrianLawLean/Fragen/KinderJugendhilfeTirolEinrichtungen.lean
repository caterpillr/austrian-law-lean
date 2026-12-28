import AustrianLawLean.TKJHG.Untersagung
import AustrianLawLean.TKJHG.Pflegearten
import AustrianLawLean.TKJHG.Auskunft

/-!
# Fragen: Kinder- und Jugendhilfe in Tirol, Einrichtungen, Pflegeplätze und Akten

Beispielfragen an die Module `TKJHG/Untersagung`, `TKJHG/Pflegearten` und `TKJHG/Auskunft`. Die Antworten gelten im Modell, für die
genannten Angaben und für die am 27. 12. 2026 geltende Fassung des Tiroler Kinder- und Jugendhilfegesetzes. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderJugendhilfeTirolEinrichtungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.TKJHG.Untersagung
open AustrianLawLean.TKJHG.Pflegearten
open AustrianLawLean.TKJHG

/-- **Frage:** Sie führen in Tirol eine bewilligte Einrichtung für betreutes Wohnen und wollen am 30. März 2026 eine Wohnung
aufgeben. Reicht es, wenn Sie das der Landesregierung drei Wochen vorher melden?
**Antwort:** Nein, beim betreuten Wohnen müssen Sie das spätestens vier Wochen vorher schriftlich anzeigen. Am
2. März wäre es rechtzeitig, am 9. März zu spät. -/
theorem frage_auflassung_betreutes_wohnen :
    anzeigeWohnung .betreutesWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 2⟩ = .ja ∧
    anzeigeWohnung .betreutesWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 9⟩ = .nein := by decide +kernel

/-- **Frage:** Gilt diese Vier-Wochen-Frist in Tirol auch, wenn Sie beim Innen- und Außenwohnen eine Wohnung aufgeben?
**Antwort:** Offen, denn beim Innen- und Außenwohnen nennt das Gesetz die vier Wochen nur für die Inbetriebnahme. Anzeigen
müssen Sie das trotzdem; wer erst nach dem geplanten Tag meldet, ist zu spät. -/
theorem frage_auflassung_innen_aussen :
    anzeigeWohnung .innenAussenWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 29⟩ = .offen ∧
    anzeigeWohnung .innenAussenWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 31⟩ = .nein ∧
    anzeigeWohnung .innenAussenWohnen .inbetriebnahme ⟨2026, 3, 30⟩ ⟨2026, 3, 29⟩ = .nein := by decide +kernel

/-- **Frage:** Müssen in Tirol schon für die Bewilligung eines betreuten Wohnens genug Personal und geeignete Räume da sein?
**Antwort:** Nein, für die Bewilligung selbst verlangt das Gesetz nur ein sozialpädagogisches Konzept, ein Personalkonzept und
die wirtschaftlichen Voraussetzungen. Anforderungen an den Betrieb gelten trotzdem, und ist in einer angezeigten Wohnung keine
fachgerechte Betreuung möglich, wird ihre Inbetriebnahme untersagt. -/
theorem frage_betreutes_wohnen_personal :
    bewilligungBetreutesWohnen ⟨2026, 1, 1⟩ ⟨.ja, .nein, .nein, .ja, true⟩ = .ja ∧
    wohnungUntersagen ⟨2026, 1, 1⟩ .nein = .ja := by decide +kernel

/-- **Frage:** Sie durften in Tirol eine Einrichtung wegen dringenden Bedarfs schon vor der Bewilligung betreiben. Endet diese
Erlaubnis, wenn die Bewilligung dann erteilt wird?
**Antwort:** Ja, die Erlaubnis endet mit der Bewilligung, ebenso mit deren Versagung oder wenn der Betrieb untersagt
wird. -/
theorem frage_kenntnisnahme_ende :
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨true, false, false, ⟨2025, 12, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨false, true, false, ⟨2025, 12, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨false, false, true, ⟨2025, 12, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨false, false, false, ⟨2025, 12, 1⟩⟩ = some false := by decide +kernel

/-- **Frage:** Sie wollen in Tirol im Auftrag der Behörde Pflegemutter oder Pflegevater werden und haben sich noch nicht
ausbilden lassen. Reicht Ihre Bewerbung schon, damit das Pflegeverhältnis beginnen kann?
**Antwort:** Nein, beim gewöhnlichen öffentlichen Pflegeverhältnis braucht es außer Ihrer Erklärung auch Eignung,
Pflegeplatzerhebung, Ausbildung und Vermittlung. -/
theorem frage_pflege_ausbildung :
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .ja, false, true, true⟩ = .nein ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .ja, true, true, true⟩ = .ja := by decide +kernel

/-- **Frage:** Ihre 13-jährige Tochter lebt mit Ihnen, und Sie bewerben sich in Tirol als Pflegeperson. Brauchen Sie auch für sie
eine Registerbescheinigung?
**Antwort:** Nein, nur die Bewerberin oder der Bewerber selbst und die strafmündigen Haushaltsmitglieder, also ab dem
Tag nach dem 14. Geburtstag, brauchen sie. Statt der Bescheinigung reicht auch die schriftliche Zustimmung zur Einholung der Auskünfte. -/
theorem frage_register_haushalt :
    registerauskunftNoetig ⟨2026, 3, 1⟩ ⟨⟨2012, 6, 15⟩, false, false, false⟩ = some false ∧
    registerauskunftNoetig ⟨2026, 6, 16⟩ ⟨⟨2012, 6, 15⟩, false, false, false⟩ = some true ∧
    registerauskunftErfuellt ⟨2026, 3, 1⟩ ⟨⟨1985, 1, 1⟩, true, false, true⟩ = some true := by decide +kernel

/-- **Frage:** Darf eine private Agentur in Tirol gegen Gebühr Pflegeplätze vermitteln?
**Antwort:** Nein, Pflegeplätze dürfen nur durch den Kinder- und Jugendhilfeträger vermittelt werden, und dafür darf kein Entgelt
eingehoben werden. -/
theorem frage_vermittlung_agentur :
    vermittlerBefugt ⟨2026, 1, 1⟩ false = .nein ∧ vermittlungsentgeltHoechstensCent ⟨2026, 1, 1⟩ = some 0 := by decide +kernel

/-- **Frage:** Sie hatten als Kind in Tirol volle Erziehung durch die Jugendhilfe und sind 2010 geboren. Muss die Jugendhilfe Ihre Akte noch haben,
wenn Sie 60 sind?
**Antwort:** Ja, sie muss die Unterlagen 50 Jahre ab Ihrem 18. Geburtstag aufbewahren, also bis Sie 68 sind. -/
theorem frage_akte_volle_erziehung :
    Auskunft.jahre .traeger .volleErziehung = some 50 ∧
    Auskunft.aufzubewahren ⟨2070, 6, 16⟩ ⟨2010, 6, 15⟩ .traeger .volleErziehung = some true := by decide +kernel

/-- **Frage:** Bei Ihnen gab es in Tirol nur eine Gefährdungsmeldung. Muss die Jugendhilfe das aufheben, bis Sie 30 sind?
**Antwort:** Nein, hier sind es zehn Jahre ab Ihrem 18. Geburtstag, also bis Sie 28 sind. -/
theorem frage_akte_gefaehrdungsmeldung :
    Auskunft.jahre .traeger .gefaehrdung = some 10 ∧
    Auskunft.aufzubewahren ⟨2040, 6, 16⟩ ⟨2010, 6, 15⟩ .traeger .gefaehrdung = some false := by decide +kernel

end AustrianLawLean.Fragen.KinderJugendhilfeTirolEinrichtungen
