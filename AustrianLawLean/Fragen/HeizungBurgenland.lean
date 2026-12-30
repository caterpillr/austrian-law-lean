import AustrianLawLean.BgldHKG.Strafen

/-!
# Fragen zu Heizungen im Burgenland

Antworten aus den Modulen `AustrianLawLean.BgldHKG.Ueberpruefung`, `AustrianLawLean.BgldHKG.Maengel` und
`AustrianLawLean.BgldHKG.Strafen`, Stand der Fassungen am 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeizungBurgenland

open AustrianLawLean.BgldHKG.Ueberpruefung
open AustrianLawLean.BgldHKG.Maengel
open AustrianLawLean.BgldHKG.Strafen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Sie haben im Burgenland eine Gastherme mit 20 kW. Muss sie alle drei Jahre überprüft werden?** Nein, alle vier Jahre genügen
(§ 27 Abs 1 Bgld. HKG). -/
theorem gastherme : einfachIntervall .gasfeuerung 20000 ⟨2027, 1, 1⟩ = .jahre 4 := by decide

/-- **Sie heizen im Burgenland mit einem Holzkessel mit 30 kW. Reicht eine Überprüfung alle vier Jahre?** Nein, er muss alle zwei
Jahre überprüft werden (§ 27 Abs 1 Bgld. HKG). -/
theorem holzheizung : einfachIntervall .feuerung 30000 ⟨2027, 1, 1⟩ = .jahre 2 := by decide

/-- **Ihre Heizung im Burgenland ist im Juni zur Überprüfung fällig. Dürfen Sie den Termin schon im April nehmen?** Ja. Sie haben
drei Monate davor und einen Monat danach Zeit, ohne dass sich der nächste Termin verschiebt (§ 27 Abs 1 Bgld. HKG). -/
theorem frueher : einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 4, 1⟩ = .ja ∧ einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 20⟩ = .nein := by
  decide +kernel

/-- **Ihr Heizkessel im Burgenland mit 30 kW überschreitet die Abgaswerte und muss ausgetauscht werden. Kann die Frist länger als
acht Wochen sein?** Ja, aber nicht von selbst: Zunächst gelten acht Wochen. Kommt es zu einem Bescheid der Behörde und genügen Wartung
oder Reparatur nicht, kann sie bis zu drei Jahre setzen, wenn die Emissionsgrenzwerte um höchstens 100 % und die Abgasverluste um höchstens
20 % überschritten sind oder besondere persönliche Gründe nachgewiesen werden; einen Anspruch darauf haben Sie nicht (§ 32 Abs 1 und 5a
Bgld. HKG). -/
theorem erneuern : hoechstfrist ⟨.emissionen, 30000, false, .nein, .ja, 50, 10, .nein, ⟨2027, 1, 4⟩⟩ = .dreiJahre := by decide

/-- **Darf die Behörde Ihre Heizung im Burgenland mitten in der Heizsaison sperren, wenn keine Gefahr droht?** Nein. Solange die
Heizsaison andauert, wird kein Benützungsverbot ausgesprochen (§ 32 Abs 6 Bgld. HKG). -/
theorem winter : benuetzungsverbot false true false .ja ⟨2027, 1, 4⟩ = .aufgeschoben := by decide

/-- **Sie haben im Burgenland einen neuen Gaskessel einbauen lassen und ihn erst nach zwei Monaten gemeldet. Droht eine Strafe?** Ja.
Die Meldung an den Rauchfangkehrer ist binnen vier Wochen nach Inbetriebnahme fällig (§ 23 Abs 2 und § 51 Abs 1 Z 19 Bgld. HKG). -/
theorem spaete_meldung : meldungUebertretung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩) ⟨2027, 6, 1⟩ = .ja := by decide +kernel

/-- **Ihre Wärmepumpe im Burgenland hat genau 12 kW und wurde nie überprüft. Ist das strafbar?** Nein. Die Überprüfung ist zwar
schon ab 12 kW Pflicht, die Strafbestimmung nennt aber nur Anlagen mit mehr als 12 kW (§ 35 Abs 1 und § 51 Abs 1 Z 30 Bgld. HKG). -/
theorem genau_zwoelf : klimaPflichtig 12000 = true ∧ klimaUebertretung 12000 false ⟨2027, 1, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.HeizungBurgenland
