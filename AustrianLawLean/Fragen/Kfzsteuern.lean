import AustrianLawLean.KfzStG.Berechnung
import AustrianLawLean.VersStG.Kraftraeder
import AustrianLawLean.VersStG.Steuerschuld

/-!
# Fragen: Kraftfahrzeugsteuer und Versicherungssteuer

Beispielfragen an die Module von AP 118 (`KfzStG`, `VersStG`). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kfzsteuern

open KfzStG

/-- **Frage:** Ich habe einen Pkw mit Haftpflichtversicherung. Zahle ich Kraftfahrzeugsteuer?
    **Antwort:** Nein, der Pkw ist nach dem Kraftfahrzeugsteuergesetz nicht steuerbar: Nach § 1 Abs 1 Z 1 lit c KfzStG
    unterliegt ein inländisch zugelassener Pkw bis 3,5 Tonnen der Steuer nur, solange keine Kraftfahrzeug-Haftpflichtversicherung
    besteht, auf die § 6 VersStG anzuwenden ist. Sie zahlen stattdessen die motorbezogene Versicherungssteuer. Besteht
    die Versicherung nicht (Lücke), zahlen Sie die Kraftfahrzeugsteuer. -/
theorem frage_pkw_haftpflicht :
    Steuerpflicht.ergebnis Steuerpflicht.pkwVersichert Steuerpflicht.Befreiung.keine = .nichtSteuerbar ∧
    Steuerpflicht.ergebnis Steuerpflicht.pkwOhneVersicherung Steuerpflicht.Befreiung.keine = .steuerpflichtig := by
  decide

/-- **Frage:** Mein Lkw hat ein höchstes zulässiges Gesamtgewicht von 7 500 kg. Rechnet sich die Steuer mit 1,55 Euro je Tonne?
    **Antwort:** Der Satz stimmt (§ 5 Abs 1 Z 4 KfzStG: bei bis zu 12 Tonnen 1,55 Euro je angefangene Tonne, hier 8 Tonnen, also 12,40 Euro),
    aber es gilt ein Mindestbetrag von 15 Euro im Monat; Sie zahlen 15 Euro. Ab 12 001 kg gelten 1,70 Euro je Tonne (13 Tonnen: 22,10 Euro). -/
theorem frage_lkw_mindestbetrag :
    Steuersatz.schwerMonat 7500 false = 150000 ∧ 15500 * Steuersatz.tonnen 7500 = 124000 ∧
    Steuersatz.schwerMonat 12000 false = 186000 ∧ Steuersatz.schwerMonat 12001 false = 221000 := by
  decide

/-- **Frage:** Mein Pkw (7,20 Euro motorbezogene Versicherungssteuer im Monat) und mein 12-Tonnen-Lkw (18,60 Euro Kraftfahrzeugsteuer im Monat)
    fahren mit einem Wechselkennzeichen. Zahle ich beide Steuern?
    **Antwort:** Nein, nach § 2 Abs 2 KfzStG ist die Steuer nur für das Fahrzeug mit der höchsten Steuer zu entrichten, also für den Lkw. Die schon
    bezahlte motorbezogene Versicherungssteuer des Pkw (21,60 Euro für das Quartal) wird angerechnet: Sie zahlen für das Quartal 55,80 minus 21,60 gleich
    34,20 Euro Kraftfahrzeugsteuer. -/
theorem frage_wechselkennzeichen_lkw :
    Berechnung.wechselZahllast
      [{ monatSteuer := 72000, befreit := false, versStEntrichtet := 216000 },
       { monatSteuer := Steuersatz.schwerMonat 12000 false, befreit := false, versStEntrichtet := 0 }] 3 = 342000 := by
  decide

/-- **Frage:** Ich habe ein Zugfahrzeug über 3,5 Tonnen und drei Anhänger mit 5, 12 und 20 Tonnen. Muss ich für alle Anhänger Steuer zahlen?
    **Antwort:** Nein, nach § 1 Abs 2 Z 2 KfzStG sind Anhänger, die die Zahl der ziehenden Fahrzeuge übersteigen (überzählige Anhänger), steuerfrei,
    und zwar die mit der niedrigeren Bemessungsgrundlage. Bei einem Zugfahrzeug zahlt nur der 20-Tonnen-Anhänger: 1,90 Euro je Tonne gleich 38 Euro im
    Monat. Bei drei Zugfahrzeugen zahlen alle drei (15,00 plus 18,60 plus 38,00 Euro). Ein Anhänger, den ein Fahrzeug eines anderen Steuerschuldners zieht, zählt nicht mit. -/
theorem frage_ueberzaehlige_anhaenger :
    Berechnung.eigeneSteuer 1 [5000, 12000, 20000] = 380000 ∧
    Berechnung.eigeneSteuer 3 [5000, 12000, 20000] = 150000 + 186000 + 380000 := by
  decide

/-- **Frage:** Ich schließe einen Versicherungsvertrag für mein neues Elektromotorrad (20 kW, 180 kg) am 31. Dezember 2026 ab, mein Nachbar am
    1. Jänner 2027. Zahlen wir dieselbe motorbezogene Versicherungssteuer?
    **Antwort:** Nein: Für Versicherungsverhältnisse, die vor dem 1. Jänner 2027 abgeschlossen wurden, gilt nach § 12 Abs 3 Z 36 VersStG die alte Fassung:
    0,50 Euro je Kilowatt über 5, also 7,50 Euro im Monat; Ihr Nachbar zahlt nach der neuen Fassung 0,40 Euro je Kilowatt über 5 (6,00 Euro)
    und 0,04 Euro je Kilogramm des um 225 verringerten Gewichts, mindestens 10 Kilogramm (0,40 Euro): 6,40 Euro. Eine Kraftfahrzeugsteuer
    fällt für ein Kraftrad mit Haftpflichtversicherung gar nicht an; trifft sie ein Kraftrad ausnahmsweise (ohne diese Versicherung, bei ausländischer Zulassung, bei widerrechtlicher Verwendung), gilt dafür ab 2027 für alle die neue
    Fassung. -/
theorem frage_elektrokraftrad_vertragstag :
    VersStG.Kraftraeder.elektro ⟨2026, 12, 31⟩ 20 180 = 7500 ∧ VersStG.Kraftraeder.elektro ⟨2027, 1, 1⟩ 20 180 = 6400 ∧
    Steuersatz.kradElektro .ab2027 20 180 = 64000 := by
  decide

end AustrianLawLean.Fragen.Kfzsteuern
