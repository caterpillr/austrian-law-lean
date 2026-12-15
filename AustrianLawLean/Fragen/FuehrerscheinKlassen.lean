import AustrianLawLean.FSG.KlassenAllaussagen

/-!
# Fragen: Was darf ich mit meiner Führerscheinklasse lenken?

Beispielfragen zu `FSG.KlassenAllaussagen` (§ 2 Abs 1 und 3 FSG). Die Antworten gelten im Modell (siehe Dateikopf von `FSG.Klassen`); Anhänger, die Erweiterung des Abs 1a und die
Ausnahmen des § 1 Abs 3 Satz 2 ff sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinKlassen

open FSG.Klassen
open FSG.KlassenAllaussagen

/-- **Frage:** Ich habe nur die Klasse A2. Darf ich ein Motorrad lenken, das die Grenzen der Klasse A1 einhält (höchstens 125 ccm, 11 kW, 0,1 kW/kg), aber von einem Fahrzeug mit mehr als doppelter Leistung abgeleitet ist (also selbst nicht in die Klasse A2 fällt)?
    **Antwort:** Ja, nach dem Modell (Lesart der Tabelle des § 2 Abs 3 FSG als einstufig, keine Rechtsprechung dazu gefunden): Das Motorrad fällt in die Klasse A1, und die Lenkberechtigung A2 umfasst die Lenkberechtigung A1 (§ 2 Abs 3 Z 2 FSG); in A2
    fällt es nach Abs 1 Z 3 letzter Halbsatz nicht. Das gilt für jedes solche Motorrad (`a2_abgeleitet_nur_ueber_a1`). Hält es die Grenzen der Klasse A1 nicht ein (etwa 250 ccm), ist es durch A2 nicht gedeckt. Ausnahmen des § 1 Abs 3 Satz 2 ff und Genehmigungsvorbehalte sind nicht geprüft. -/
theorem frage_a2_abgeleitetes_motorrad :
    let m : Fahrzeug := { Fahrzeug.leer .motorrad with hubraumCcm := 125, leistungWatt := 11000, eigengewichtKg := 110, abgeleitetVonDoppelterLeistung := true }
    inKlasse .A2 m = false ∧ deckt [.A2] m = true := by
  decide

/-- **Frage:** Ich habe nur die Klasse A2. Darf ich ein Motorrad mit 36 kW lenken?
    **Antwort:** Nein, nach dem Modell: A2 reicht nur bis 35 kW, und A2 umfasst nur die Klassen A2, A1 und AM; ein Motorrad mit mehr als 35 kW braucht die Klasse A. Das gilt für jedes Motorrad
    über 35 kW, welche Merkmale es sonst hat (`a2_besitz_grenze`); mit der Klasse A ist es immer gedeckt (`a_deckt_jedes_motorrad`). -/
theorem frage_a2_36_kw :
    let m : Fahrzeug := { Fahrzeug.leer .motorrad with hubraumCcm := 900, leistungWatt := 36000, eigengewichtKg := 200 }
    deckt [.A2] m = false ∧ deckt [.A] m = true := by
  decide

/-- **Frage:** Ich habe nur die Klasse C1. Darf ich einen Lastwagen mit 7501 kg höchster zulässiger Gesamtmasse lenken?
    **Antwort:** Nein, nach dem Modell: C1 reicht bis 7500 kg (§ 2 Abs 1 Z 7 FSG); der Besitz von C1 allein deckt keinen Kraftwagen über 7500 kg (`c1_nie_ueber_7500`, für jeden Kraftwagen). Für einen Lastwagen
    ist darüber die Klasse C nötig; sie deckt auch die Kraftwagen der Klasse C1. Ein Omnibus mit mehr als acht Plätzen fällt dagegen in D oder D1, nicht in C. -/
theorem frage_c1_7501_kg :
    let lkw : Fahrzeug := { Fahrzeug.leer .kraftwagen with plaetze := 2, gesamtmasseKg := 7501 }
    deckt [.C1] lkw = false ∧ deckt [.C] lkw = true ∧ deckt [.C] { lkw with gesamtmasseKg := 7500 } = true := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinKlassen
