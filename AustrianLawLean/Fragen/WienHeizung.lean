import AustrianLawLean.WHLKG.Heizanlagen
import AustrianLawLean.WHLKG.Maengel
import AustrianLawLean.WHLKG.Inspektion
import AustrianLawLean.WHLKG.Strafen

/-!
# Fragen: Heizung in Wien (Überprüfung, Mängel, Inspektion, Strafen)

Beispielfragen an die Module zum Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienHeizung

open AustrianLawLean.WHLKG.Heizanlagen AustrianLawLean.WHLKG.Maengel AustrianLawLean.WHLKG.Inspektion AustrianLawLean.WHLKG.Strafen

/-- **Frage:** Sie haben in Wien eine Gastherme mit 24 kW. Muss sie alle zwei Jahre überprüft werden?
    **Antwort:** Nein. Bei Gasheizkesseln und Gas-Warmwasserbereitern unter 26 kW genügt eine Überprüfung mindestens alle vier
    Jahre (§ 23 Abs 1 Z 1 WHLKG). -/
theorem frage_gastherme_vier_jahre : einfachAlle ⟨.feuerung, .gas, 24000, 26000⟩ = .jahre 4 := by decide

/-- **Frage:** Sie haben in Wien einen Gaskessel mit genau 26 kW. Muss er alle zwei Jahre überprüft werden?
    **Antwort:** Ja. Die vier Jahre gelten nur unter 26 kW (§ 23 Abs 1 Z 2 WHLKG). -/
theorem frage_gas_26kw : einfachAlle ⟨.feuerung, .gas, 26000, 28000⟩ = .jahre 2 := by decide

/-- **Frage:** Sie heizen in Wien mit einem Ölkessel mit 30 kW. Kommt die Überprüfung alle zwei Jahre?
    **Antwort:** Ja. Für standardisierte biogene oder fossile Brennstoffe unter 50 kW gilt dieser Abstand (§ 23 Abs 1 Z 2 WHLKG). -/
theorem frage_oelkessel : einfachAlle ⟨.feuerung, .standardisiert, 30000, 33000⟩ = .jahre 2 := by decide

/-- **Frage:** Sie haben in Wien einen Kaminofen. Muss er nach diesem Gesetz regelmäßig überprüft
    werden?
    **Antwort:** Nein. Raumheizgeräte wie Konvektoren sind von der ersten und wiederkehrenden Überprüfung ausgenommen. Ob nach
    einer Störung eine außerordentliche Überprüfung nötig ist, ist offen, und die Wartungspflichten nach dem WFPolG 2015 bleiben unberührt (§ 21 Abs 1 WHLKG). -/
theorem frage_kaminofen :
    pruefplan ⟨2026, 12, 29⟩ ⟨.feuerung, .standardisiert, 8000, 9000⟩ ⟨false, none, false, true, false⟩ = .ausgenommen := by
  decide

/-- **Frage:** Sie haben in Wien am 15. Jänner 2026 eine neue Heizung in Betrieb genommen. Reicht die erste Überprüfung am
    12. Februar 2026?
    **Antwort:** Ja. Sie muss spätestens innerhalb von vier Wochen nach der Inbetriebnahme erfolgen (§ 23 Abs 1 WHLKG). -/
theorem frage_erste_pruefung : ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 12⟩ = .ja := by decide +kernel

/-- **Frage:** In Wien fällt Ihr Stichtag für die wiederkehrende Überprüfung auf den 10. März 2026. Dürfen Sie noch am 30. Juni
    2026 prüfen lassen?
    **Antwort:** Ja. Der Zeitraum reicht bis drei Monate nach Ablauf des Kalendermonats des Stichtags, und der nächste Stichtag
    verschiebt sich dadurch nicht (§ 21 Abs 3 WHLKG). -/
theorem frage_zeitraum : imZeitraum ⟨2022, 3, 10⟩ 4 1 ⟨2026, 6, 30⟩ = some .ja := by decide +kernel

/-- **Frage:** Ihr Heizkessel in Wien hält die Abgaswerte nicht ein, eine Reparatur hilft. Haben Sie länger als acht Wochen Zeit?
    **Antwort:** Nein. Die Verlängerung auf zwei oder fünf Jahre gilt nur, wenn Wartung oder Reparatur nicht genügen
    (§ 25 Abs 3 WHLKG). -/
theorem frage_reparatur_acht_wochen :
    hoechstfrist { musterSanierung 150 100 with wartungOderReparaturMoeglich := .ja } = .achtWochen := by decide

/-- **Frage:** Ihr Kessel in Wien muss getauscht werden, die Werte sind leicht überschritten, und niemand wird unzumutbar
    belästigt. Haben Sie höchstens fünf Jahre Zeit?
    **Antwort:** Ja. Das gilt, wenn die Emissionsgrenzwerte um höchstens 100 Prozent und die Abgasverluste um höchstens 20 Prozent
    überschritten werden; die im Prüfbericht gesetzte Frist kann kürzer sein (§ 25 Abs 3 Z 2 WHLKG). -/
theorem frage_wienheizung_fuenf_jahre : hoechstfrist (musterSanierung 150 110) = .fuenfJahre := by decide

/-- **Frage:** Die Frist zur Sanierung Ihres Kessels in Wien ist abgelaufen und nichts ist geschehen. Droht die Stilllegung?
    **Antwort:** Ja. Die Behörde hat dann die Stilllegung der Anlage aufzutragen (§ 26 Abs 3 WHLKG). -/
theorem frage_wienheizung_stilllegung : stilllegungAufzutragen true false = true := by decide

/-- **Frage:** Ihr Wohnhaus in Wien hat eine Heizanlage mit 100 kW. Muss sie alle fünf Jahre inspiziert werden?
    **Antwort:** Ja, sofern keine Befreiung zutrifft, etwa ein gleichwertiger Energieleistungsvertrag oder eine passende
    Gebäudeautomatisierung. Seit 15. Juli 2026 gilt das ab mehr als 70 kW, wobei Wärme- und Kälteerzeuger zusammenzählen
    (§ 23a Abs 1, 7 und 8 WHLKG). -/
theorem frage_inspektion_100kw : inspektion ⟨2026, 12, 29⟩ (muster .heizung 100000) = .alle 5 := by decide

/-- **Frage:** Ihre Heizung in Wien hat 60 kW. Muss sie noch regelmäßig inspiziert werden?
    **Antwort:** Nein, seit 15. Juli 2026 beginnt die Inspektion erst über 70 kW. Die Überprüfung nach den §§ 22 und 23 bleibt
    davon unberührt (§ 23a Abs 1 WHLKG). -/
theorem frage_inspektion_60kw : inspektion ⟨2026, 12, 29⟩ (muster .heizung 60000) = .nichtErfasst := by decide

/-- **Frage:** Sie lassen in Wien die Überprüfung Ihrer Heizung ausfallen. Kann das bis zu 21 000 Euro kosten?
    **Antwort:** Ja, das ist die Höchststrafe für Verstöße gegen die Prüfpflichten. Wird die Geldstrafe nicht bezahlt, ist eine
    Ersatzfreiheitsstrafe von bis zu sechs Wochen festzusetzen (§ 34 Abs 1 und 2 WHLKG). -/
theorem frage_wienheizung_strafe : imRahmen ⟨2026, 12, 29⟩ 2100000 6 = some true ∧ imRahmen ⟨2026, 12, 29⟩ 2100001 0 = some false := by decide

end AustrianLawLean.Fragen.WienHeizung
