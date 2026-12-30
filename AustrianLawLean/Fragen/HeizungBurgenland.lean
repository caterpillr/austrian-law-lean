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

/-- **Frage:** Sie haben im Burgenland eine Gastherme mit 20 kW. Muss sie alle drei Jahre überprüft werden?
    **Antwort:** Nein. Alle vier Jahre genügen (§ 27 Abs 1 Bgld. HKG). Vereinbaren Sie den nächsten Termin rechtzeitig mit einer prüfberechtigten Person. -/
theorem gastherme : einfachIntervall .gasfeuerung 20000 ⟨2027, 1, 1⟩ = .jahre 4 := by decide

/-- **Frage:** Sie heizen im Burgenland mit einem Holzkessel mit 30 kW. Reicht eine Überprüfung alle vier Jahre?
    **Antwort:** Nein. Der Kessel muss alle zwei Jahre überprüft werden (§ 27 Abs 1 Bgld. HKG). Vereinbaren Sie den nächsten Termin rechtzeitig. -/
theorem holzheizung : einfachIntervall .feuerung 30000 ⟨2027, 1, 1⟩ = .jahre 2 := by decide

/-- **Frage:** Ihre Heizung im Burgenland ist im Juni zur Überprüfung fällig. Dürfen Sie den Termin schon im April nehmen?
    **Antwort:** Ja. Sie haben drei Monate davor und einen Monat danach Zeit. Der nächste Termin verschiebt sich dadurch nicht (§ 27 Abs 1 Bgld. HKG). -/
theorem frueher : einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 4, 1⟩ = .ja ∧ einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 20⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihr Heizkessel im Burgenland mit 30 kW überschreitet die Abgaswerte und muss ausgetauscht werden. Kann die Frist länger als acht Wochen sein?
    **Antwort:** Ja, aber nicht von selbst: Zunächst gelten höchstens acht Wochen. In einem Bescheid kann die Behörde bis zu drei Jahre setzen, wenn Wartung oder Reparatur nicht genügen. Die Grenzwerte dürfen dafür nur begrenzt überschritten sein, oder Sie weisen besondere persönliche Gründe nach. Einen Anspruch haben Sie nicht (§ 32 Abs 1 und 5a Bgld. HKG). -/
theorem erneuern : hoechstfrist ⟨.emissionen, 30000, false, .nein, .ja, 50, 10, .nein, ⟨2027, 1, 4⟩⟩ = .dreiJahre := by decide

/-- **Frage:** Darf die Behörde Ihre Heizung im Burgenland mitten in der Heizsaison sperren, wenn keine Gefahr droht?
    **Antwort:** Nein. Solange die Heizsaison dauert, wird kein Benützungsverbot ausgesprochen (§ 32 Abs 6 Bgld. HKG). Beheben Sie den Mangel trotzdem innerhalb der gesetzten Frist. -/
theorem winter : benuetzungsverbot false true false .ja ⟨2027, 1, 4⟩ = .aufgeschoben := by decide

/-- **Frage:** Sie haben im Burgenland einen neuen Gaskessel einbauen lassen und ihn erst nach zwei Monaten gemeldet. Droht eine Strafe?
    **Antwort:** Ja. Die Meldung an den Rauchfangkehrer ist binnen vier Wochen nach der Inbetriebnahme fällig (§ 23 Abs 2 und § 51 Abs 1 Z 19 Bgld. HKG). Haben Sie noch nicht gemeldet, holen Sie das sofort nach. -/
theorem spaete_meldung : meldungUebertretung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩) ⟨2027, 6, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Ihre Wärmepumpe im Burgenland hat genau 12 kW und wurde nie überprüft. Ist das strafbar?
    **Antwort:** Nein, nicht nach dieser Strafbestimmung: Sie nennt nur Anlagen mit mehr als 12 kW. Die Überprüfung ist trotzdem schon ab 12 kW Pflicht (§ 35 Abs 1 und § 51 Abs 1 Z 30 Bgld. HKG). Lassen Sie die Anlage überprüfen. -/
theorem genau_zwoelf : klimaPflichtig 12000 = true ∧ klimaUebertretung 12000 false ⟨2027, 1, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.HeizungBurgenland
