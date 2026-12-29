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
    WartezeitPension236.mindestmonate .geminderteArbeitsfaehigkeit 720 = 180 ∧
    WartezeitPension236.ohneRahmenErfuellt { WartezeitPension236.beispielFall with
        geburt := ⟨2000, 3, 10⟩, versicherungsfall := ⟨2027, 3, 9⟩, beitragsmonate := 6
        versicherungsmonateNach1955 := 6, monateBisVersicherungsfallOhne16a := 6 } = true ∧
    NeutraleZeiten234.wartezeitEntfaellt ⟨2027, 1, 1⟩ .geminderteArbeitsfaehigkeit ja ja .nein = .ja := by decide

/-- **Frage:** Zählt Kindererziehung in Österreich für meine Pension, und wie lange?
    **Antwort:** Ja, für den Elternteil, der das Kind in Österreich tatsächlich und überwiegend erzogen hat. Für Zeiten vor 2005
    sind das bis zu 48 Monate je Kind, bei Zwillingen oder mehr 60; kommt davor das nächste Kind, endet die Zeit für das erste
    früher. Je Kind und Zeitraum zählt nur ein Elternteil. Für spätere Zeiten und Erziehung im Ausland gelten andere Regeln. -/
theorem frage_kindererziehung_dauer :
    Ersatzzeiten227.erziehungsMonate false 70 none = some 48 ∧ Ersatzzeiten227.erziehungsMonate true 70 none = some 60 ∧
    Ersatzzeiten227.erziehungsMonate false 70 (some (24, none)) = some 24 ∧
    Ersatzzeiten227.imErsatzzeitraum ⟨2004, 12, 31⟩ = true ∧ Ersatzzeiten227.imErsatzzeitraum ⟨2005, 1, 1⟩ = false ∧
    Ersatzzeiten227.istErziehungsErsatzzeit ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ ja nein .eigenesKind = nein ∧
    Ersatzzeiten227.istErziehungsErsatzzeit ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ nein ja .eigenesKind = offen ∧
    Ersatzzeiten227.angerechnetFuer (Ersatzzeiten227.vermutung ⟨true, false⟩ ⟨false, false⟩) nein .vater = nein := by decide

/-- **Frage:** Zählt mein Studium in Österreich für die Pension?
    **Antwort:** Studienzeiten vor 2005 zählen für die Alterspension nur, wenn Sie dafür nachträglich Beiträge zahlen. Ohne
    Beiträge helfen sie nur beim Tod, um die Voraussetzungen zu erfüllen. -/
theorem frage_studium_pension :
    Ersatzzeiten227.ausbildungWirksam .alterOderMinderung .anspruch false false = false ∧
    Ersatzzeiten227.ausbildungWirksam .alterOderMinderung .bemessung true false = true ∧
    Ersatzzeiten227.ausbildungWirksam .tod .anspruch false false = true := by decide

/-- **Frage:** Zählt in Österreich ein Monat mit nur zwei Wochen Arbeit für die Pension?
    **Antwort:** Ja, er kann. Ab 15 versicherten Tagen zählt der Monat für Sie sofort. Weniger Tage werden mit den folgenden
    Monaten desselben Jahres zusammengerechnet. Bleibt am Jahresende ein Rest, zählt er als ein weiterer Monat. -/
theorem frage_zwei_wochen_monat :
    VersicherungsmonatPension231.monatQualifiziert 14 0 = false ∧ VersicherungsmonatPension231.monatQualifiziert 15 0 = true ∧
    VersicherungsmonatPension231.versicherungsmonateImJahr [14] = 1 ∧
    VersicherungsmonatPension231.versicherungsmonateImJahr [14, 14] = 1 := by decide

/-- **Frage:** Mein Dienstgeber hat mich in Österreich nicht angemeldet. Zählen die Monate trotzdem?
    **Antwort:** Sie können zählen. Ohne Anmeldung läuft die Verjährung der Beiträge nicht, die Versicherungspflicht kann also
    noch festgestellt werden. Melden Sie sich dafür bei der Österreichischen Gesundheitskasse. -/
theorem frage_ohne_anmeldung :
    Beitragszeiten225.istBeitragszeit ⟨2027, 1, 1⟩ ⟨2018, 3, 1⟩
      (.pflicht (Verjaehrung68.feststellungNochMoeglich (Fristende.argKalender .offen)
        { faellig := ⟨2018, 3, 31⟩, meldung := .nie, angabenFehlerhaft := false, erkennbar := .nein,
          unterbrechung := none, hemmung := none } ⟨2027, 1, 1⟩) nein) = ja := by decide

/-- **Frage:** Brauche ich in Österreich nach einem Arbeitsunfall eine Mindestzahl an Versicherungsmonaten für die Pension?
    **Antwort:** Für die Pension wegen Arbeitsunfähigkeit und die Hinterbliebenenpension nein, wenn der Unfall die wesentliche
    Ursache ist und Sie beim Unfall versichert waren. Dasselbe gilt bei einer Berufskrankheit. Für die Alterspension ändert der
    Unfall nichts; ab Jahrgang 1955 gilt dafür das Allgemeine Pensionsgesetz. -/
theorem frage_wartezeit_arbeitsunfall :
    let u : WartezeitPension236.WartezeitFall := { WartezeitPension236.beispielFall with
        monateImRahmen := 0, folgeUnfallOderBK := ja, versichertBeimUnfall := ja }
    WartezeitPension236.wartezeitErfuellt u = ja ∧
    WartezeitPension236.wartezeitErfuellt { u with leistung := .hinterbliebene } = ja ∧
    WartezeitPension236.wartezeitErfuellt { u with versichertBeimUnfall := nein } = nein ∧
    WartezeitPension236.wartezeitErfuellt { u with leistung := .alterspension, geburt := ⟨1950, 1, 1⟩ } = nein ∧
    WartezeitPension236.wartezeitErfuellt { u with leistung := .alterspension, geburt := ⟨1955, 1, 1⟩ } = offen := by decide

end AustrianLawLean.Fragen.PensionZeiten
