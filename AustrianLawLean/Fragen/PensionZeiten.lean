import AustrianLawLean.ASVG.Beitragszeiten225
import AustrianLawLean.ASVG.Ersatzzeiten227
import AustrianLawLean.ASVG.Verjaehrung68
import AustrianLawLean.ASVG.VersicherungsfallPension223
import AustrianLawLean.ASVG.VersicherungsmonatPension231
import AustrianLawLean.ASVG.WartezeitPension236

/-!
# Fragen: Pension, Versicherungsmonate und Wartezeit (§§ 221 bis 240 ASVG)

Beispielfragen zu den Modulen über Stichtag, Beitrags- und Ersatzzeiten, Versicherungsmonate und Wartezeit. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PensionZeiten

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-- **Frage:** Ich beantrage in Österreich am 2. März 2027 meine Pension. Welcher Tag ist der Stichtag?
    **Antwort:** Stichtag ist der 1. April 2027. Stellen Sie den Antrag an einem Monatsersten, ist dieser Tag selbst der Stichtag.
    Nach dem Stichtag richtet sich, ob Sie Anspruch haben und wie viel Sie bekommen. -/
theorem frage_stichtag_antrag_maerz :
    VersicherungsfallPension223.stichtag (.antragAlterOderMinderung ⟨2027, 3, 2⟩) = some ⟨2027, 4, 1⟩ ∧
    VersicherungsfallPension223.stichtag (.antragAlterOderMinderung ⟨2027, 3, 1⟩) = some ⟨2027, 3, 1⟩ := by decide

/-- **Frage:** Wie viele Versicherungsmonate brauche ich in Österreich für eine Berufsunfähigkeitspension?
    **Antwort:** Bis zum 50. Geburtstag meist 60 Monate in den letzten zehn Jahren. Danach steigt die Zahl mit jedem Lebensmonat,
    bis höchstens 180. Vor dem 27. Geburtstag reichen auch sechs Monate, und nach einem Arbeitsunfall braucht es oft keine. -/
theorem frage_wartezeit_berufsunfaehigkeit :
    WartezeitPension236.mindestmonate .geminderteArbeitsfaehigkeit 480 = 60 ∧
    WartezeitPension236.rahmenmonate .geminderteArbeitsfaehigkeit 480 0 = 120 ∧
    WartezeitPension236.mindestmonate .geminderteArbeitsfaehigkeit 720 = 180 := by decide

/-- **Frage:** Zählt Kindererziehung in Österreich für meine Pension, und wie lange?
    **Antwort:** Ja, für Zeiten vor 2005 meist bis zu 48 Monate je Kind, bei Zwillingen oder mehr 60. Kommt davor das nächste Kind,
    endet die Zeit für das erste früher. Für spätere Zeiten gelten andere Regeln, die diese Antwort nicht abdeckt. -/
theorem frage_kindererziehung_dauer :
    Ersatzzeiten227.erziehungsMonate false 70 none = some 48 ∧ Ersatzzeiten227.erziehungsMonate true 70 none = some 60 ∧
    Ersatzzeiten227.erziehungsMonate false 70 (some (24, none)) = some 24 ∧
    Ersatzzeiten227.imErsatzzeitraum ⟨2004, 12, 31⟩ = true ∧ Ersatzzeiten227.imErsatzzeitraum ⟨2005, 1, 1⟩ = false := by decide

/-- **Frage:** Zählt mein Studium in Österreich für die Pension?
    **Antwort:** Studienzeiten vor 2005 zählen für die Alterspension nur, wenn Sie dafür nachträglich Beiträge zahlen. Ohne
    Beiträge helfen sie nur beim Tod, um die Voraussetzungen zu erfüllen. -/
theorem frage_studium_pension :
    Ersatzzeiten227.ausbildungWirksam .alterOderMinderung .anspruch false false = false ∧
    Ersatzzeiten227.ausbildungWirksam .alterOderMinderung .bemessung true false = true ∧
    Ersatzzeiten227.ausbildungWirksam .tod .anspruch false false = true := by decide

/-- **Frage:** Zählt in Österreich ein Monat mit nur zwei Wochen Arbeit für die Pension?
    **Antwort:** Sofort zählt ein Monat ab 15 versicherten Tagen. Weniger Tage werden mit den folgenden Monaten desselben Jahres
    zusammengerechnet. Bleibt am Jahresende ein Rest, zählt er als ein weiterer Monat. -/
theorem frage_zwei_wochen_monat :
    VersicherungsmonatPension231.monatQualifiziert 14 0 = false ∧ VersicherungsmonatPension231.monatQualifiziert 15 0 = true ∧
    VersicherungsmonatPension231.versicherungsmonateImJahr [14] = 1 ∧
    VersicherungsmonatPension231.versicherungsmonateImJahr [14, 14] = 1 := by decide

/-- **Frage:** Mein Dienstgeber hat mich in Österreich nicht angemeldet. Zählen die Monate trotzdem?
    **Antwort:** Sie können zählen. Ohne Anmeldung läuft die Verjährung der Beiträge nicht, die Versicherungspflicht kann also
    noch festgestellt werden. Melden Sie sich dafür bei der Österreichischen Gesundheitskasse. -/
theorem frage_ohne_anmeldung :
    Beitragszeiten225.istBeitragszeit ⟨2027, 1, 1⟩
      (.pflicht (Verjaehrung68.feststellungNochMoeglich (Fristende.argKalender .offen)
        { faellig := ⟨2018, 3, 31⟩, meldung := .nie, angabenFehlerhaft := false, erkennbar := .nein,
          unterbrechung := none, hemmung := none } ⟨2027, 1, 1⟩) nein) = ja := by decide

/-- **Frage:** Brauche ich in Österreich nach einem Arbeitsunfall eine Mindestzahl an Versicherungsmonaten für die Pension?
    **Antwort:** Nein, wenn Ihre Arbeitsfähigkeit vor allem wegen des Unfalls gemindert ist und Sie beim Unfall versichert waren.
    Dann entfällt die Wartezeit. Dasselbe gilt bei einer Berufskrankheit. -/
theorem frage_wartezeit_arbeitsunfall :
    NeutraleZeiten234.wartezeitEntfaellt ⟨2027, 1, 1⟩ .geminderteArbeitsfaehigkeit ja ja .nein = .ja ∧
    NeutraleZeiten234.wartezeitEntfaellt ⟨2027, 1, 1⟩ .geminderteArbeitsfaehigkeit ja nein .nein = .nein := by decide

end AustrianLawLean.Fragen.PensionZeiten
