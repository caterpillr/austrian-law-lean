import AustrianLawLean.AMG.Nebenwirkungsmeldung
import AustrianLawLean.AMG.Abgabe
import AustrianLawLean.AMG.Aerztemuster
import AustrianLawLean.AMG.Fachwerbung
import AustrianLawLean.AMG.Werbeinhalt

/-!
# Fragen: Nebenwirkungen, Einkauf, Muster und Werbung bei Arzneimitteln

Alltagsfragen zu §§ 50 bis 75q Arzneimittelgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArzneimittelVertrieb

/-! ## Nebenwirkungen -/

open AMG.Nebenwirkungsmeldung in
/-- **Frage:** Ich lebe in Österreich, und seit ich ein neues Medikament nehme, habe ich Ausschläge. Muss ich das der Behörde melden? **Antwort:** Nein, als Patientin oder Patient sind Sie nicht meldepflichtig, Sie dürfen aber melden (§ 75h AMG). Das geht über das
    Internetportal des Bundesamts für Sicherheit im Gesundheitswesen oder per Post. Sagen Sie es auch Ihrer Ärztin oder Ihrem Arzt: Für sie gilt eine Meldepflicht (§ 75g AMG). -/
theorem frage_patient_nebenwirkung_melden : meldepflicht .patientOderAndere .nebenwirkung true false = .freiwillig := by decide

open AMG.Nebenwirkungsmeldung in
/-- **Frage:** Ich arbeite als Apothekerin in einer öffentlichen Apotheke in Österreich. Ein Kunde erzählt am Schalter von einer vermuteten Nebenwirkung. Muss ich das melden? **Antwort:** Ja, unverzüglich an das Bundesamt für Sicherheit im Gesundheitswesen, wenn es im Inland
    aufgetreten ist und Sie es beruflich erfahren (§ 75g Abs 1 AMG). Das gilt nicht, soweit Sie selbst Zulassungsinhaber sind (dann § 75j). Nutzen Sie die Form, die die Verordnung nach § 75a vorschreibt. -/
theorem frage_apotheke_nebenwirkung_melden : meldepflicht .apotheker .nebenwirkung true true = .unverzueglich := by decide

/-! ## Einkauf -/

open AMG.Abgabe in
/-- **Frage:** Darf ein Supermarkt in Österreich Schmerztabletten verkaufen, die ich ohne Rezept bekomme? **Antwort:** Nein, Arzneimittel geben grundsätzlich nur Apotheken ab (§ 59 Abs 1 AMG). Drogisten dürfen nur Mittel abgeben, die eine Verordnung für sie freigibt (§ 59 Abs 3).
    Holen Sie das Mittel in einer Apotheke. -/
theorem frage_supermarkt_schmerzmittel : pruefeAbgabe .andere ⟨false, true, false, false⟩ .persoenlich false = .nurDurchApotheke := by decide

open AMG.Abgabe in
/-- **Frage:** Darf mir meine Drogerie in Österreich ein rezeptfreies Arzneimittel zuschicken? **Antwort:** Nein, den Versand von Arzneimitteln dürfen nur Apotheken (§ 59 Abs 8 und 9 AMG). Bestellen Sie bei einer öffentlichen Apotheke, die den Fernabsatz dem Bundesamt angezeigt
    hat, oder bei einer befugten Apotheke im EWR. Rezeptpflichtiges wird auch dort nicht versendet. -/
theorem frage_drogerie_versand : pruefeAbgabe .drogistOderGewerbetreibender ⟨false, true, true, false⟩ .fernabsatzInland true = .fernabsatzVerboten := by decide

open AMG.Abgabe in
/-- **Frage:** Eine Versandapotheke aus einem anderen EWR-Staat bietet mir ein rezeptpflichtiges Medikament zum Bestellen nach Österreich an. Ist das erlaubt? **Antwort:** Nein, nach Österreich dürfen im Fernabsatz nur zugelassene oder registrierte,
    nicht rezeptpflichtige Arzneimittel geliefert werden (§ 59 Abs 9 AMG). Lösen Sie Ihr Rezept in einer Apotheke ein. -/
theorem frage_eu_versand_rezeptpflichtig : pruefeAbgabe .oeffentlicheApotheke ⟨true, true, false, false⟩ (.fernabsatzAusEWR true) false = .fernabsatzVerboten := by decide

/-! ## Muster, Geschenke und Werbung -/

open AMG.Aerztemuster in
/-- **Frage:** Ich habe als Arzt in Österreich mehr Ärztemuster, als ich brauche. Darf ich eines gegen Geld an Patienten weitergeben? **Antwort:** Nein, Ärztemuster dürfen nur ohne jedes Entgelt weitergegeben werden (§ 58 Abs 1 AMG). Wenn Sie es weitergeben,
    tun Sie es kostenlos. -/
theorem frage_aerztemuster_gegen_geld : weitergabeZulaessig 500 = false ∧ weitergabeZulaessig 0 = true := by decide

open AMG.Fachwerbung in
/-- **Frage:** Eine Pharmafirma lädt mich als Ärztin in Österreich zu einer Veranstaltung zur Verkaufsförderung ein und will auch die Bewirtung meiner Begleitung zahlen. Darf sie das? **Antwort:** Nein, Bewirtung darf bei solchen Veranstaltungen nicht auf Personen ausgedehnt werden, die
    nicht zur Verschreibung oder Abgabe berechtigt sind (§ 55a Abs 2 AMG). Auch Sie dürfen das nicht annehmen (Abs 4). Zahlen Sie die Bewirtung der Begleitung selbst. -/
theorem frage_begleitung_bewirtung : zuwendung true .andere (.repraesentation .ja) = .verboten := by decide

open AMG.Werbeinhalt in
/-- **Frage:** Darf eine Apotheke oder Firma in Österreich ein Gewinnspiel für Kunden veranstalten, das an den Kauf eines rezeptfreien Arzneimittels geknüpft ist? **Antwort:** Nein, Gewinnspiele im Zusammenhang mit der Abgabe von Arzneimitteln sind unzulässig (§ 53 Abs 3 AMG).
    Bewerben Sie das Mittel ohne Gewinnspiel und mit den Pflichtangaben. -/
theorem frage_gewinnspiel_arzneimittel : pruefeInhalt .laien false (nur .gewinnspiel .ja) = .verstoss := by decide

end AustrianLawLean.Fragen.ArzneimittelVertrieb
