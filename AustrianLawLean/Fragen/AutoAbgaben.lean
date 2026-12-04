import AustrianLawLean.NoVAG.Abgabe
import AustrianLawLean.VersStG.Motorbezogen
import AustrianLawLean.WrParkG.Parkometer

/-!
# Fragen: Auto-Abgaben

Beispielfragen an die Module von AP 51. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AutoAbgaben

/-! ## Auto-Abgaben: NoVA, motorbezogene Versicherungssteuer und Parken in Wien -/

open NoVAG in
/-- **Frage:** Ich kaufe 2026 ein rein elektrisches Auto. Muss ich Normverbrauchsabgabe zahlen?
    **Antwort:** Nein, nach § 3 Abs 1 Z 1 NoVAG sind Fahrzeuge befreit, die auf Grund ihres Antriebes
    einen CO2-Emissionswert von 0 g/km haben. Ein Benziner mit 133 g/km zahlt dagegen
    (Bemessungsgrundlage 30 000 Euro): 2 050 Euro. -/
theorem frage_nova_elektro :
    Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 0, bemessungsgrundlage := 4000000 } {}
      = .befreit .co2Null ∧
    Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 } {}
      = .steuerpflichtig 205000 := by
  decide

open NoVAG in
/-- **Frage:** Ich habe im November 2026 einen Neuwagen unwiderruflich und schriftlich bestellt, geliefert
    wird im Jänner 2027. Darf ich die NoVA-Werte des Jahres 2026 anwenden?
    **Antwort:** Ja, Sie dürfen die Werte des Jahres 2026 weiter anwenden: Nach § 6 Abs 7 NoVAG gilt das
    für Verträge vor dem 1. Dezember, wenn die Lieferung vor dem 1. April des Folgejahres erfolgt. Bei
    133 g/km sind das 2 050 statt 2 350 Euro. Hätten Sie erst im Dezember bestellt, gälten die Werte 2027. -/
theorem frage_nova_altwerte :
    Tarif.altwerteAnwendbar 2026 11 2027 1 = true ∧ Tarif.altwerteAnwendbar 2026 12 2027 1 = false ∧
    Tarif.steuerPkw 2026 133 3000000 = 205000 ∧ Tarif.steuerPkw 2027 133 3000000 = 235000 := by
  decide

open VersStG.Motorbezogen in
/-- **Frage:** Ich fahre ein Elektroauto mit 100 kW und 1 800 kg. Zahle ich keine motorbezogene
    Versicherungssteuer?
    **Antwort:** Nein, rein elektrische Pkw sind nicht befreit: Nach § 6 Abs 1 Z 2 lit a VersStG
    zahlen Sie 35,25 Euro im Monat (kW-Teil 15,75 Euro, Gewichtsteil 19,50 Euro). Eine Ausnahme wegen
    des Elektroantriebs gibt es nach § 4 Abs 3 Z 6 VersStG nur für elektrische Krafträder bis 4 kW. -/
theorem frage_versicherungssteuer_elektro :
    elektroPkw 100 1800 = 35250 ∧ kraftradAusgenommen true 4 0 = true := by
  decide

open VersStG.Motorbezogen in
/-- **Frage:** Ich habe zwei Autos mit Wechselkennzeichen, das eine kostet 35,25 Euro und das andere
    62,64 Euro motorbezogene Versicherungssteuer im Monat. Zahle ich beide?
    **Antwort:** Nein, nach § 6 Abs 6 VersStG ist die Steuer nur für das Kraftfahrzeug zu entrichten, das
    der höchsten Steuer unterliegt, also 62,64 Euro im Monat. -/
theorem frage_wechselkennzeichen :
    wechselkennzeichen [35250, 62640] = 62640 := by
  decide

open WrParkG.Parkometer in
/-- **Frage:** Das Kontrollorgan in Wien will mich wegen eines fehlenden Parkscheins mit
    Organstrafverfügung 100 Euro zahlen lassen. Geht das?
    **Antwort:** Nein, nach § 4 Abs 4 Parkometergesetz 2006 können mit Organstrafverfügung nur
    Geldstrafen bis zu 90 Euro eingehoben werden. 90 Euro wären zulässig. -/
theorem frage_organstrafverfuegung_wien :
    organstrafverfuegung .abgabeVerkuerzt 100 true true = false ∧
    organstrafverfuegung .abgabeVerkuerzt 90 true true = true := by
  decide

open WrParkG.Parkometer in
/-- **Frage:** Der Wiener Magistrat fragt meine GmbH schriftlich, wem sie ihr Firmenauto überlassen hat.
    Genügt die Antwort „einer Gesellschaft“?
    **Antwort:** Nein, nach der Rechtsprechung des VwGH (Ra 2014/17/0032) ist die physische Person zu
    nennen, der das Fahrzeug überlassen war; die Frist beträgt nach § 2 Abs 2 Parkometergesetz 2006
    zwei Wochen ab Zustellung. -/
theorem frage_auskunft_gesellschaft :
    auskunftGenuegt false .gesellschaft = false ∧ auskunftGenuegt false .person = true ∧
    auskunftRechtzeitig .schriftlich false 14 = true := by
  decide

end AustrianLawLean.Fragen.AutoAbgaben
