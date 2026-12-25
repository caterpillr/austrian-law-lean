import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.SbgWFG.Rueckzahlung
import AustrianLawLean.SbgWFG.Mietwohnung
import AustrianLawLean.SbgWFG.Wohnbeihilfe
import AustrianLawLean.SbgWFG.Vertrag

/-!
# Fragen: Wohnbauförderung in Salzburg

Alltagsfragen an die Module zum Salzburger Wohnbauförderungsgesetz 2025. Die Antworten gelten im Modell (siehe die Dateiköpfe):
Sie beschreiben nur die dort modellierten Voraussetzungen, nicht die Verordnungen, Richtlinien und Förderhöhen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungSalzburg

open AustrianLawLean.SbgWFG

/-! ## Haushalt und Wohnfläche -/

/-- **Frage:** Ich bin im vierten Monat schwanger und beantrage eine Förderung in Salzburg. Zählt das Kind schon mit?
    **Antwort:** Offen nach den Angaben, denn es kommt auf den Tag an: Das ungeborene Kind zählt, wenn eine ärztliche Bestätigung
    vorliegt, die Schwangerschaft seit mehr als drei Monaten besteht und Sie selbst Förderungswerberin sind oder dem Haushalt angehören
    (§ 3 Abs 2 Z 2 lit b). Genau drei Monate nach dem Beginn genügt noch nicht, am Tag danach schon (angenommen, die übrigen
    Voraussetzungen liegen vor). -/
theorem frage_ungeborenes_kind :
    Personen.ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ = false ∧
    Personen.ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = true := by decide

/-- **Frage:** Wir sind ein Ehepaar unter 45 mit drei Kindern. Sind 100 m² förderbar?
    **Antwort:** Ja: Für wachsende Familien sind 90 m² förderbar, ab dem dritten Kind je 10 m² mehr (§ 11 Abs 2 Z 1), höchstens
    150 m². Beim Zugang zu einer Mietwohnung über 70 m² wird nach Wohnräumen bemessen (§ 12). -/
theorem frage_wachsende_familie : Personen.flaecheWachsendeFamilie 3 0 = 100 := by decide

/-- **Frage:** Ich erziehe allein zwei Kinder. Sind das in Salzburg 90 m²?
    **Antwort:** Offen: § 11 Abs 2 Z 2 gibt Alleinerziehern 80 m² und 10 m² je weiterer „sonstiger“ nahestehender Person; ob ein
    zweites Kind zählt, sagt der Text nicht. Förderbar sind also 80 m² sicher und vielleicht 90 m². Vorausgesetzt ist, dass die
    Kinder die einzigen weiteren Personen im Haushalt sind. -/
theorem frage_alleinerzieherin : Personen.flaecheAlleinerzieher 2 0 = (80, 90) := by decide

/-! ## Rückzahlung -/

/-- **Frage:** Ich löse meinen Förderungsvertrag für eine Eigentumswohnung nach zehn Jahren auf; der Zuschuss war 30.000 € und
    nicht rückzahlbar. Muss ich alles zurückzahlen?
    **Antwort:** Nein, anteilig 18.000 €: Es zählt der Teil der Förderungsdauer, der noch offen ist, hier 180 von 300 Monaten
    (§ 19 Abs 1 Z 1 lit a). Vorausgesetzt ist eine Förderungsdauer von 25 Jahren. -/
theorem frage_rueckzahlung_eigentum :
    Rueckzahlung.nichtRueckzahlbar true false 3000000 300 120 = (1800000, 1800000) := by decide

/-- **Frage:** Kann man bei einer geförderten Mietwohnanlage mehr zurückzahlen müssen, als man bekommen hat?
    **Antwort:** Ja, bei einem nicht rückzahlbaren Zuschuss: Außerhalb der Eigentumsförderung ist das Eineinhalbfache des anteiligen Betrags zurückzuzahlen, im ersten Monat
    also 150 % des Zuschusses (§ 19 Abs 1 Z 1 lit b); mit Ausübung der Mietkaufoption entfällt die Vervielfachung. -/
theorem frage_eineinhalbfach :
    Rueckzahlung.nichtRueckzahlbar false false 3000000 300 0 = (4500000, 4500000) ∧
    Rueckzahlung.nichtRueckzahlbar false true 3000000 300 0 = (3000000, 3000000) := by decide

/-! ## Mieten und Beihilfe -/

/-- **Frage:** Ich miete als Hausstandsgründer im August 2026 eine geförderte Wohnung in Salzburg. Ist mein Vertrag auf vier Jahre
    befristet?
    **Antwort:** Nein, seit dem 16. Juli 2026 auf fünf Jahre (§ 25 Abs 3 Z 2 in der Fassung LGBl Nr 63/2026). -/
theorem frage_hausstand : Mietwohnung.hausstandBefristungJahre ⟨2026, 8, 1⟩ = some 5 := by decide

/-- **Frage:** Darf mein Vermieter in einer geförderten Wohnung vier Bruttomonatsmieten Kaution verlangen?
    **Antwort:** Nein, höchstens drei; erlaubt ist sie, wenn kein Finanzierungsbeitrag nach § 17 WGG eingehoben wird (§ 25 Abs 5); wird einer
    eingehoben, verstehen wir die Kaution als ausgeschlossen. Vorausgesetzt ist, dass die Wohnung nach dem Gesetz von 2025
    gefördert wurde; für ältere Förderungen gilt das frühere Recht. -/
theorem frage_kaution : Mietwohnung.kautionZulaessig 240000 60000 false = false := by decide

/-- **Frage:** Kann mir trotz Wohnbeihilfe mehr als ein Viertel meines Haushaltseinkommens an Wohnkosten bleiben?
    **Antwort:** Ja: Die höchstens 25 % gelten nur für den Aufwand, der auf die förderbare Fläche entfällt. Bei 600 € Aufwand,
    80 m² statt 65 m² und 1.500 € Einkommen sind es 187,50 € Beihilfe, selbst bleiben 412,50 € (27,5 %). Vorausgesetzt ist, dass Ihnen 20 % des Einkommens zumutbar sind (die Verordnung
    bestimmt den Satz). -/
theorem frage_eigenanteil :
    Wohnbeihilfe.hoehe ⟨2026, 1, 1⟩ 60000 80 65 0 150000 20 none = some 18750 ∧ 150000 * 25 / 100 < 60000 - 18750 := by
  decide

/-- **Frage:** Ich habe das Ansuchen um Wohnbeihilfe erst spät gestellt. Bekomme ich sie rückwirkend für ein Jahr?
    **Antwort:** Nein, rückwirkend höchstens sechs Monate, und nur wenn ein unvorhergesehenes oder unabwendbares Ereignis ohne
    Verschulden glaubhaft gemacht wird (§ 34 Abs 1). -/
theorem frage_rueckwirkend : Wohnbeihilfe.rueckwirkendZulaessig ⟨2025, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .ja = .nein := by decide

/-! ## Vertrag und Kündigung -/

/-- **Frage:** Ich habe die Zusicherung vom 2. März 2026 noch nicht unterschrieben. Gilt sie im April 2027 noch?
    **Antwort:** Nein: Ohne schriftliche Annahme binnen zwölf Monaten ab Ausstellungsdatum gilt sie als widerrufen (§ 37 Abs 3). -/
theorem frage_zusicherung : Vertrag.annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel

/-- **Frage:** Meine Förderung stammt von 2019. Gelten für die Kündigung die neuen Regeln von 2025?
    **Antwort:** Ja, für die Kündigung (§ 39) sind nach § 50 Abs 1 Z 1 die neuen Bestimmungen anzuwenden (wie auch für einige
    andere); die Förderungsvoraussetzungen bleiben die alten. Vorausgesetzt ist eine Förderung nach dem
    Wohnbauförderungsgesetz 2015. -/
theorem frage_altfall :
    Vertrag.gilt2025 .kuendigung ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .foerderungsvoraussetzungen ⟨2019, 6, 1⟩ false = .nein := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungSalzburg
