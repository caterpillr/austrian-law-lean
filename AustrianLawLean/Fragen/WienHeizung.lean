import AustrianLawLean.WHLKG.Heizanlagen
import AustrianLawLean.WHLKG.Maengel
import AustrianLawLean.WHLKG.Inspektion
import AustrianLawLean.WHLKG.Strafen
import AustrianLawLean.WHLKG.Grenzwerte
import AustrianLawLean.WHLKG.Mittelgross
import AustrianLawLean.WHLKG.Betreiber
import AustrianLawLean.WHLKG.Effizienz

/-!
# Fragen: Heizung in Wien (Überprüfung, Grenzwerte, Mängel, Inspektion, Anzeigen, Strafen)

Beispielfragen an die Module zum Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienHeizung

open AustrianLawLean.WHLKG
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

/-- **Frage:** Sie haben in Wien eine Gastherme mit 24 kW, die nicht nur Wasser wärmt. Dürfen bei der Messung 150 mg Kohlenmonoxid je
    Kubikmeter herauskommen (nach Abzug der Messtoleranz, umgerechnet wie vorgeschrieben)?

    **Antwort:** Nein. Bei Gasgeräten unter 50 kW sind höchstens 100 mg erlaubt, nur bei Warmwasserbereitern 200 mg (§ 16 Abs 1
    WHLKG). -/
theorem frage_wien_gastherme_co :
    (Grenzwerte.klein .gas .uebrige 24000 .co).eingehalten 150 = .nein ∧
    (Grenzwerte.klein .gas .warmwasserbereiter 24000 .co).eingehalten 150 = .ja := by decide

/-- **Frage:** Sie heizen in Wien mit einem händisch beschickten Kessel mit 30 kW und normgerechtem Holz. Darf der Abgasverlust 20 % betragen?

    **Antwort:** Ja. Für händisch beschickte Feuerungen für feste Brennstoffe unter 50 kW liegt die Grenze bei 20 %, für automatisch
    beschickte bei 19 % (§ 16 Abs 1 WHLKG). -/
theorem frage_wien_holzkessel_verlust :
    (Grenzwerte.klein .festHaendisch .uebrige 30000 .abgasverlust).eingehalten 20 = .ja ∧
    (Grenzwerte.klein .festAutomatisch .uebrige 30000 .abgasverlust).eingehalten 20 = .nein := by decide

/-- **Frage:** Sie betreiben in Wien seit 2015 einen Gaskessel mit 2 MW Feuerungswärmeleistung. Gelten für ihn schon die neuen
Grenzwerte für mittelgroße Anlagen?

    **Antwort:** Nein. Für vor dem 20. Dezember 2018 in Betrieb genommene Anlagen von 1 bis 5 MW gelten sie ab dem 1. Jänner 2030;
    andere Grenzwerte bleiben davon unberührt (§ 18a Abs 2 Z 1 WHLKG). -/
theorem frage_wien_mittelgross_alt :
    Mittelgross.grenze ⟨2026, 12, 30⟩ (Mittelgross.muster 2000 ⟨2015, 1, 1⟩ .sonstige .erdgas) .nox = .nochNicht := by decide

/-- **Frage:** Sie nehmen in Wien einen neuen Gaskessel mit 2 MW in Betrieb. Liegt die Grenze für Stickoxide bei 100 mg je
Kubikmeter?

    **Antwort:** Ja. Für nach dem 19. Dezember 2018 in Betrieb genommene Erdgaskessel dieser Größe sind es 100 mg je Normkubikmeter
    (§ 18a Abs 2 Z 4 WHLKG). -/
theorem frage_wien_mittelgross_neu :
    Mittelgross.grenze ⟨2026, 12, 30⟩ (Mittelgross.muster 2000 ⟨2026, 1, 1⟩ .sonstige .erdgas) .nox = .hoechstens 100 := by decide

/-- **Frage:** Ihre Kesselanlage in Wien ist seit 2020 in Betrieb, hat 2 MW und lief in den letzten fünf Jahren je 300 Stunden. Sind Sie von den Grenzwerten befreit?

    **Antwort:** Offen. Seit Juli 2022 nennt das Gesetz nur „Bestehende“ Anlagen, ohne den Ausdruck zu erklären, spricht aber
    daneben weiter von neueren Anlagen (§ 18a Abs 4 WHLKG). -/
theorem frage_wien_wenige_stunden :
    Mittelgross.befreit ⟨2026, 12, 30⟩ (Mittelgross.muster 2000 ⟨2020, 1, 1⟩ .sonstige .erdgas) [300, 300, 300, 300, 300]
      = .offen := by decide

/-- **Frage:** Sie haben in Wien eine Feuerungsanlage mit 25 MW. Genügt eine Messung alle drei Jahre?

    **Antwort:** Nein. Über 20 MW ist jährlich zu messen; alle drei Jahre reicht nur von 1 bis 20 MW. Über 10 MW
    Brennstoffwärmeleistung sind die Abgase außerdem laufend zu überwachen (§ 22a Abs 1, § 21 Abs 1 WHLKG). Diese laufende Überwachung
    ist im Modell nicht nachgebaut; der Satz prüft nur die Messabstände. -/
theorem frage_wien_messung_jaehrlich : Betreiber.messabstand 25000 = some 1 ∧ Betreiber.messabstand 20000 = some 3 := by decide

/-- **Frage:** Sie tauschen in Wien den Ölkessel gegen einen Gaskessel, und die Thermostatregelung in jedem Raum würde 3 500 Euro
kosten, der ersetzte Kessel 10 000 Euro. Müssen Sie sie einbauen?

    **Antwort:** Nein, das rechnet sich nach dem Gesetz nicht: Bei fossilen Erzeugern gilt der Einbau nur unter 30 % der Gesamtkosten
    des ersetzten Kessels als wirtschaftlich. Sie müssen das aber der Behörde vor der Inbetriebnahme des neuen Kessels anzeigen und
    belegen (§ 14a Abs 2 bis 4 WHLKG).

    Der Satz prüft bei der Anzeige nur, dass eine Anzeige am Vortag der Inbetriebnahme rechtzeitig ist. Die Anzeigepflicht und der Beleg
    („Die mangelnde technische oder wirtschaftliche Realisierbarkeit ist in der Anzeige zu belegen.“) sind Wortlaut des § 14a Abs 3
    ohne eigenen Satz. -/
theorem frage_wien_thermostate :
    Effizienz.regelungWirtschaftlich ⟨2026, 12, 30⟩ .fossilFluessigOderGas 350000 1000000 = some .nein ∧
    Effizienz.regelungPflicht ⟨2026, 12, 30⟩ false true .nein = some .nein ∧
    Effizienz.anzeigeRechtzeitig ⟨2026, 12, 30⟩ ⟨2026, 12, 29⟩ = some .ja := by decide

/-- **Frage:** Ihr Bürohaus in Wien hat eine Heizanlage mit 150 kW, und eine Gebäudeautomatisierung ist technisch machbar und rechnet sich. Haben Sie dafür
bis Ende 2029 Zeit?

    **Antwort:** Ja. Für Nicht-Wohngebäude mit mehr als 70 kW ist bis zum 31. Dezember 2029 auszurüsten, über 290 kW gibt es für die
    Automatisierung keine solche Frist (§ 14b Abs 1 und 1a WHLKG). -/
theorem frage_wien_buerohaus :
    Effizienz.ausruestung ⟨2026, 12, 30⟩ false 150000 .ja .automatisierung = some (.bis ⟨2029, 12, 31⟩) ∧
    Effizienz.ausruestung ⟨2026, 12, 30⟩ false 300000 .ja .automatisierung = some .besteht := by decide

end AustrianLawLean.Fragen.WienHeizung
