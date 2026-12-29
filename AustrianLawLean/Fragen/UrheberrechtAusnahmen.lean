import AustrianLawLean.UrhG.Nutzung
import AustrianLawLean.UrhG.Speichermedienverguetung
import AustrianLawLean.UrhG.Unterricht
import AustrianLawLean.UrhG.Quellenangabe
import AustrianLawLean.UrhG.BildUndKunst
import AustrianLawLean.UrhG.RedenPresseUndMusik
import AustrianLawLean.UrhG.SchalltraegerUndRundfunk

/-!
# Fragen: Darf ich das ohne Einwilligung? (freie Werknutzungen, §§ 41 bis 59c UrhG)

Alltagsfragen zum Urheberrechtsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Ein `nein` heißt oft nur, dass diese eine Ausnahme nicht hilft. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtAusnahmen

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

open UrhG.Nutzung in
/-- **Frage:** Dürfen Sie in Österreich eine ganze Zeitschrift für sich privat abfotografieren, wenn das Heft noch im Handel ist?
    **Antwort:** Nein, ohne Einwilligung nicht (§ 42 Abs 8 Z 1 UrhG). Anders ist es beim Abschreiben oder bei vergriffenen Heften. Die Vorlage ist hier als rechtmäßig angenommen. -/
theorem zeitschrift_abfotografieren :
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, ganzesBuchZeitschriftNoten := true, vorlageOffensichtlichRechtswidrig := .nein } = .nurMitEinwilligungAbs8 ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, ganzesBuchZeitschriftNoten := true, nichtErschienenOderVergriffen := true, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs4 ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .privat, ganzesBuchZeitschriftNoten := true, abschreiben := true, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs1 := by decide

open UrhG.Speichermedienverguetung in
/-- **Frage:** Sie haben in Österreich eine Speicherkarte gekauft und nehmen damit nur eigene Urlaubsfotos auf. Können Sie die eingerechnete Speichermedienvergütung zurückverlangen?
    **Antwort:** Ja, wenn die Vergütung bezahlt ist, der Preis sie enthält, Sie keine Privatkopien fremder Werke darauf machen lassen und das glaubhaft machen (§ 42b Abs 6 Z 2 UrhG). Ansprechpartner ist die Verwertungsgesellschaft. Für ein Kopiergerät gibt es diese Rückzahlung nicht. -/
theorem speicherkarte_rueckzahlung :
    rueckzahlung false true .speichermedium ja ja ja ja = ja ∧ rueckzahlung false true .geraet ja ja ja ja = nein := by decide

open UrhG.Speichermedienverguetung in
/-- **Frage:** Schulden Sie in Österreich als Privatkunde der Verwertungsgesellschaft selbst eine Speichermedienvergütung?
    **Antwort:** Nein, nach § 42b Abs 3 UrhG schuldet sie, wer die Medien als erster gewerbsmäßig in Verkehr bringt. -/
theorem privatkunde_schuldet_nicht :
    haftung .letztverbraucher .speichermedien 0 false = .nichtNachAbs3 ∧ haftung .ersterInverkehrbringer .speichermedien 0 false = .schuldner := by decide

open UrhG.Unterricht in
/-- **Frage:** Darf eine Schule in Österreich acht Prozent aus einem Schulbuch in ihre passwortgeschützte Lernplattform stellen, nur für die eigene Klasse, ohne Lizenzangebot?
    **Antwort:** Ja, nach § 42g UrhG, wenn es um Veranschaulichung ohne kommerziellen Zweck geht. Dafür ist eine Vergütung geschuldet, die nur eine Verwertungsgesellschaft verlangen kann. Die Quelle ist anzugeben, außer das ist unmöglich (§ 57 Abs 3a Z 3a). Bei elf Prozent kommt es darauf an, ob das ausnahmsweise noch geringfügig ist. -/
theorem lernplattform_schulbuch :
    digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with umfang := umfangEingehalten .schulwerk 8 nein nein } = ja ∧
    digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with umfang := umfangEingehalten .schulwerk 11 offen nein } = offen ∧
    UrhG.verguetungGeschuldet (digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with umfang := umfangEingehalten .schulwerk 8 nein nein }) = ja ∧
    UrhG.nurUeberVerwertungsgesellschaft ja false = nein ∧
    UrhG.Quellenangabe.quelleAnzugeben .digitalerUnterricht42g nein nein = ja ∧ UrhG.Quellenangabe.quelleAnzugeben .digitalerUnterricht42g ja nein = nein := by decide

open UrhG.BildUndKunst in
/-- **Frage:** Dürfen Sie eine Statue, die für den Hauptplatz einer österreichischen Stadt geschaffen wurde und dort bleibend steht, fotografieren und das Foto auf Ihre Website stellen?
    **Antwort:** Ja, das ist die Freiheit des Straßenbildes (§ 54 Abs 1 Z 5 UrhG). Eine Nachbildung als Statue ist nicht erfasst. Persönlichkeitsrechte abgebildeter Personen sind eine eigene Frage. -/
theorem statue_am_hauptplatz :
    strassenbildGreift .vervielfaeltigen ja = ja ∧ strassenbildGreift .zeigen ja = ja ∧ strassenbildGreift .plastikNachformen ja = nein := by decide

open UrhG.RedenPresseUndMusik in
/-- **Frage:** Ihr Verein in Österreich liest im Pfarrsaal aus einem erschienenen Roman vor, der Eintritt ist frei und niemand bekommt Geld. Geht das ohne Bewilligung?
    **Antwort:** Ja, wenn die Lesung keinem Erwerbszweck dient (§ 50 UrhG). Bekommt die Vorleserin ein Honorar, hilft § 50 nicht. -/
theorem lesung_im_pfarrsaal :
    lesungGreift ja ja ja nein false false = ja ∧ lesungGreift ja ja ja nein true false = nein := by decide

open UrhG.SchalltraegerUndRundfunk in
/-- **Frage:** Dürfen Sie in Ihrem Café in Österreich ohne Bewilligung das Radio laufen lassen?
    **Antwort:** Nein, dafür brauchen Sie die Bewilligung der Verwertungsgesellschaft (§ 59 UrhG). Mit ihr dürfen Musik und Texte laufen, Filme nicht. -/
theorem radio_im_cafe :
    radioImLokalGreift .tonkunst nein = nein ∧ radioImLokalGreift .tonkunst ja = ja ∧ radioImLokalGreift .sprachwerk ja = ja ∧ radioImLokalGreift .andere ja = nein := by decide

open UrhG.Nutzung UrhG.BildUndKunst in
/-- **Frage:** Dürfen Sie in Österreich ein Hochzeitsfoto vom Studio zu Hause für sich einscannen und ausdrucken?
    **Antwort:** Ja, einzelne Stücke zum privaten Gebrauch (§ 42 Abs 1 und 4 UrhG, für einfache Lichtbilder über § 74 Abs 7). Die Vorlage ist hier als rechtmäßig angenommen. § 55 über Abzüge bestellter Bildnisse greift bei Fotos erst, wenn weitere Stücke vom Berechtigten nicht oder nur sehr schwer zu bekommen sind. Ob ein Copyshop das gegen Entgelt darf, ist eine eigene Frage (§ 42a). -/
theorem hochzeitsfoto_scannen :
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs4 ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs1 ∧
    bildnisAbzugGreift .bestellerOderErbe false .fotografischOderGedruckt ja ja nein nein = nein ∧ bildnisAbzugGreift .bestellerOderErbe false .fotografischOderGedruckt ja ja nein ja = ja := by decide

end AustrianLawLean.Fragen.UrheberrechtAusnahmen
