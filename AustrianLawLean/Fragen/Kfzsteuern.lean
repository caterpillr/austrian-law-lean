import AustrianLawLean.KfzStG.Berechnung
import AustrianLawLean.VersStG.Kraftraeder
import AustrianLawLean.VersStG.Steuerschuld
import AustrianLawLean.VersStG.Motorbezogen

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

/-- **Frage:** Mein Elektro-Moped hat 4 kW. Zahle ich motorbezogene Versicherungssteuer? Und wenn ich eines mit 5 kW nehme?
    **Antwort:** Nein, mit 4 kW ist es nach § 4 Abs 3 Z 6 VersStG ausgenommen. Mit 5 kW zahlen Sie dagegen mindestens 2,00 Euro im
    Monat, gleich ob der Versicherungsvertrag vor oder ab dem 1. Jänner 2027 geschlossen wird und gleich wie schwer das Kraftrad ist:
    Nach § 6 Abs 1 Z 1 lit a sind mindestens 4 Kilowatt anzusetzen (ab 2027 zusätzlich mindestens 10 Kilogramm), nach der Lesart
    des Modells von der um 5 Kilowatt verringerten Leistung. Einen gleitenden
    Übergang gibt es nicht. Dass die Grenze von 100 Kubikzentimetern (Z 7) ein elektrisches Kraftrad nicht befreit, ist
    ebenfalls eine Lesart (Z 7 nennt keinen Antrieb; sonst wäre Z 6 ohne Wirkung). Beim Verbrennungsmotor liegt die Grenze bei 100 Kubikzentimetern (§ 4 Abs 3 Z 7). -/
theorem frage_elektromoped_4_oder_5_kw (abschluss : Grundlagen.Datum) (kg : Nat) :
    VersStG.Kraftraeder.elektroMitAusnahme abschluss 4 kg = 0 ∧
    2000 ≤ VersStG.Kraftraeder.elektroMitAusnahme abschluss 5 kg :=
  VersStG.Kraftraeder.krad_elektro_ausnahme_sprung abschluss kg

/-- **Frage:** Mein Elektro-Motorrad hat 10 kW und wiegt 400 kg. Wird die motorbezogene Versicherungssteuer mit einem neuen Vertrag ab
    1. Jänner 2027 billiger?
    **Antwort:** Nein, sie steigt von 2,50 Euro auf 9,00 Euro im Monat. Die Fassung ab 2027 verlangt 0,40 statt 0,50 Euro je Kilowatt über 5,
    dazu aber 0,04 Euro je Kilogramm über 225 (hier 175 kg, 7,00 Euro). Nicht teurer wird sie nur, wenn das Zweifache der
    angesetzten Kilogramm höchstens das Fünffache der angesetzten Kilowatt ist oder die alte Steuer schon 40 Euro erreicht
    (`VersStG.Kraftraeder.krad_fassungsvergleich`). -/
theorem frage_elektromotorrad_schwer_2027 :
    VersStG.Kraftraeder.elektro ⟨2026, 12, 31⟩ 10 400 = 2500 ∧
    VersStG.Kraftraeder.elektro ⟨2027, 1, 1⟩ 10 400 = 9000 := by
  decide

/-- **Frage:** Ich kaufe einen Plug-in-Hybrid mit 90 kW Verbrennungsmotor und 45 g/km (gewichtet kombiniert). Zahle ich mehr, wenn ich
    ihn erst im Jänner 2028 statt im Dezember 2027 erstmals zulasse?
    **Antwort:** Nein, weniger: 30,24 statt 38,16 Euro im Monat. Der Abzugsbetrag vom gewichtet kombinierten CO2-Wert steigt nach § 6
    Abs 1 Z 2 lit c sublit cc von 24 (2027) auf 36 g/km (2028), der Abzug von der Leistung sinkt nur um 1 kW. Bei einem Benziner ohne
    externe Aufladung ist es umgekehrt: Dasselbe Fahrzeug wird bei späterer Erstzulassung nie billiger. -/
theorem frage_plugin_hybrid_2028 :
    VersStG.Motorbezogen.hybrid 2027 90 45 = 38160 ∧ VersStG.Motorbezogen.hybrid 2028 90 45 = 30240 ∧
    (∀ kw co2, VersStG.Motorbezogen.verbrenner 2027 kw co2 ≤ VersStG.Motorbezogen.verbrenner 2028 kw co2) :=
  ⟨by decide, by decide, fun kw co2 => VersStG.Motorbezogen.verbrenner_spaeter_nie_billiger (by decide) kw co2⟩

/-- **Frage:** Mein Elektroauto hat 50 kW und wiegt 1 050 kg. Zahle ich weniger als mein Nachbar mit 55 kW und 1 100 kg?
    **Antwort:** Nein, beide zahlen 5,50 Euro im Monat. Nach § 6 Abs 1 Z 2 lit a sind mindestens 10 Kilowatt über 45 und 200 Kilogramm
    über 900 anzusetzen (Lesart des Modells: die Mindestwerte gelten für die verringerten Werte); bis 55 kW und 1 100 kg zahlt also
    jedes Elektroauto denselben Betrag, darüber mehr. -/
theorem frage_elektroauto_sockel :
    VersStG.Motorbezogen.elektroPkw 50 1050 = 5500 ∧ VersStG.Motorbezogen.elektroPkw 55 1100 = 5500 := by
  decide

/-- **Frage:** Mein Benziner wurde 1985 erstmals zugelassen, ich kann nicht nachweisen, dass er die Schadstoffgrenzwerte einhält, und
    ich zahle die Versicherung monatlich. Erhöht sich die motorbezogene Versicherungssteuer um 30 % oder um 32 %?
    **Antwort:** Offen. § 6 Abs 3 VersStG verlangt bei monatlicher Zahlung 10 % mehr, Abs 4 „zusätzlich zu Abs. 3“ 20 %. Ob die beiden
    Prozentsätze zusammengezählt werden (30 %) oder die 20 % auf die schon erhöhte Steuer kommen (32 %), sagt der Wortlaut nicht; bei 70 kW
    sind das 37,076 oder 37,646 Euro statt 28,52 Euro. Bei jährlicher Zahlung sind es nach beiden Lesarten 20 %. -/
theorem frage_oldtimer_zuschlag :
    VersStG.Motorbezogen.mitZuschlaegen .zusammengezaehlt true .monatlich (VersStG.Motorbezogen.verbrennerAlt 70) = 37076 ∧
    VersStG.Motorbezogen.mitZuschlaegen .nacheinander true .monatlich (VersStG.Motorbezogen.verbrennerAlt 70) = 37646 ∧
    VersStG.Motorbezogen.mitZuschlaegen .zusammengezaehlt true .jaehrlich 28520 =
      VersStG.Motorbezogen.mitZuschlaegen .nacheinander true .jaehrlich 28520 := by
  decide

/-- **Frage:** Mein Diesel-Lieferwagen (Klasse N1, bis 3,5 t, 190 kW) wurde vor dem 1. Oktober 2020 erstmals zugelassen, ich zahle die
    Versicherung monatlich. Ist bei der motorbezogenen Versicherungssteuer mit 72 Euro im Monat Schluss?
    **Antwort:** Nein, es sind 79,20 Euro. Die 72 Euro sind der Höchstbetrag vor dem Zuschlag für die Zahlungsweise; bei monatlicher
    Zahlung kommen 10 % dazu (§ 6 Abs 3 VersStG). So liest es das Modell (Lesart) und so rechnet die Finanzverwaltung (KfzBStR 2021
    Rz 1695, kein Gesetz); eine Entscheidung des VwGH dazu wurde nicht gefunden.
    Für rein elektrische Fahrzeuge gelten andere Werte (höchstens 76 Euro, ohne Zuschlag). -/
theorem frage_lieferwagen_deckel :
    (VersStG.Motorbezogen.Uebrige.uebrigeVor2020 190).monatlichMitZuschlag .monatlich = 79200 := by decide

end AustrianLawLean.Fragen.Kfzsteuern
