import AustrianLawLean.Grundlagen.Auslegungsquellen
import AustrianLawLean.OTPG.Verstorbene

/-!
# Fragen: Auslegungsquellen

Beispielfragen an die Module von AP 104 (`Grundlagen.Auslegungsquellen`, `OTPG.Verstorbene`). Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Auslegungsquellen

/-! ## Informationsseiten, Erlässe, Richtlinien und Gesetze -/

open Grundlagen.Auslegungsquellen in
/-- **Frage:** Auf oesterreich.gv.at steht, wie eine Behörde eine Regelung versteht. Bindet mich diese Auskunft?
    **Antwort:** Nein, im Modell nicht. Die Seite ist eine Auslegungsquelle ohne Rang: kein Gesetz, keine Verordnung und keine
    Weisung an dich (Art 18 Abs 1 B-VG: die Verwaltung darf nur auf Grund der Gesetze ausgeübt werden). Ob du dich nach Treu und
    Glauben auf eine Auskunft berufen kannst, ist nicht modelliert. -/
theorem informationsseite_bindet_nicht :
    bindung informationsseiteMinisterium .privatperson false false = .bindetNicht ∧
    (Grundlage.auslegung informationsseiteMinisterium).rang? = none := by
  decide

open Grundlagen.Auslegungsquellen in
/-- **Frage:** Das Ministerium hat den Finanzämtern in einem Erlass vorgeschrieben, wie sie eine Bestimmung anzuwenden haben (generelle
    Weisung, nicht im Bundesgesetzblatt kundgemacht). Darf das Finanzamt in meinem Fall davon abweichen?
    **Antwort:** Nein, das nachgeordnete Organ ist an die Weisung gebunden (Art 20 Abs 1 B-VG), außer sie wäre von einem unzuständigen
    Organ erteilt oder die Befolgung würde gegen strafgesetzliche Vorschriften verstoßen. Der Erlass bindet nur das Finanzamt, nicht dich. Ob der Bescheid dann
    rechtmäßig ist, sagt das Modell nicht: Die Verwaltung darf nur auf Grund der Gesetze handeln (Art 18 Abs 1 B-VG), und das Gericht prüft
    ihn am Gesetz, nicht am Erlass (nächste Frage). -/
theorem finanzamt_an_erlass_gebunden :
    bindung erlassAnFinanzaemter .nachgeordnetesOrgan false false = .bindet ∧
    bindung erlassAnFinanzaemter .nachgeordnetesOrgan false true = .bindetNicht ∧
    bindung erlassAnFinanzaemter .privatperson false false = .bindetNicht := by
  decide

open Grundlagen.Auslegungsquellen in
/-- **Frage:** Die Einkommensteuerrichtlinien des Finanzministeriums nehmen eine bestimmte Auslegung an. Darf das Gericht davon abweichen?
    **Antwort:** Ja. Die Richtlinie ist eine Auslegungsquelle ohne Rang und bindet das Gericht nicht (Art 87 Abs 1 B-VG, Art 134 Abs 7 B-VG;
    VwGH 97/15/0005: „keine für den VwGH beachtliche Rechtsquelle“, mangels Kundmachung im Bundesgesetzblatt). Das Finanzamt, das an
    eine Weisung gebunden ist, darf es dagegen nicht (Frage davor). Der Lean-Satz rechnet die Definition von `bindung` aus (ein Gericht
    ist nie gebunden); die Begründung liegt in den genannten Texten und in OGH RS0109975 (Beisatz T1: „keine für Gerichte verbindliche
    Rechtsquelle“). -/
theorem gericht_nicht_an_richtlinie_gebunden :
    bindung { art := .richtlinie, weisung := true : Quelle } .gericht false false = .bindetNicht ∧
    bindung { art := .richtlinie, weisung := true : Quelle } .nachgeordnetesOrgan false false = .bindet := by
  decide

open Grundlagen.Auslegungsquellen Grundlagen.Stufenbau in
/-- **Frage:** Kann ein Erlass ein Gesetz ändern?
    **Antwort:** Nein. Ein Erlass ohne Außenwirkung ist nur Auslegung oder Weisung und hebt keine Norm auf. Schreibt er dagegen
    Bürgerinnen und Bürgern etwas vor, ist er nach seinem Inhalt eine Verordnung (VfGH V 95/2021) und ohne Kundmachung im
    Bundesgesetzblatt II gesetzwidrig; auch eine kundgemachte Verordnung ändert ein Gesetz nicht (Art 18 Abs 2 B-VG), außer als
    Notverordnung nach Art 18 Abs 3 (nicht modelliert). -/
theorem erlass_aendert_gesetz_nicht :
    Grundlage.derogiert (.auslegung erlassAnFinanzaemter) bundesgesetzBsp = false ∧
    erlassMitAussenwirkung.einordnung = .verordnung ∧
    erlassMitAussenwirkung.gesetzwidrigWegenKundmachung = true ∧
    darfAendern .verordnungBund .bundesgesetz false = false := by
  decide

/-! ## Organspende: eine Annahme, die nur auf einer Informationsseite beruht -/

open Grundlagen.Auslegungsquellen OTPG.Verstorbene in
/-- **Frage:** Ein Angehöriger sagt den Ärzten, die verstorbene Person habe ihnen zu Lebzeiten mündlich gesagt, sie lehne eine
    Organspende ab. Zählt das im Modell als Widerspruch, und worauf beruht diese Annahme?
    **Antwort:** Ja, im Modell zählt es als Erklärung der oder des Verstorbenen, die den Ärzten vorliegt. Die Annahme beruht aber nur auf
    einer Auslegungsquelle (Informationsseite des Ministeriums auf oesterreich.gv.at, ohne Rang); Wortlaut des § 5 Abs 1 OTPG,
    Erläuterungen und Rechtsprechung sagen dazu nichts. Die eigene Ablehnung der Angehörigen zählt nicht. -/
theorem boten_erklaerung_nur_auf_informationsseite :
    ({ vomVerstorbenen := true, liegtAerztenVor := true } : Widerspruch).wirksam = true ∧
    ({ vonAngehoerigen := true } : Widerspruch).wirksam = false ∧
    botenAnnahme.gruendung = .nurAuslegung := by
  decide

end AustrianLawLean.Fragen.Auslegungsquellen
