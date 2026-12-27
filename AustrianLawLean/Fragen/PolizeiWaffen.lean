import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.EinspruchRechtsverletzung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.WaffGG.HundUndEinheit

/-!
# Fragen: Wann darf die Polizei Waffen einsetzen?

Beispielfragen zum Waffengebrauchsgesetz 1969. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeiWaffen

open AustrianLawLean.Grundlagen.Wertung.Wertung

open WaffGG.Lebensgefahr in
/-- **Frage:** Darf die Polizei auf mich schießen, wenn ich davonlaufe? **Antwort:** Nein, nicht allein deshalb. In Österreich ist ein lebensgefährlicher Schuss auf Fliehende nur bei jemandem erlaubt, der einer Vorsatztat mit mehr als einem Jahr Höchststrafe überführt oder dringend verdächtig und allgemein gefährlich ist, oder bei einem allgemein gefährlichen Geisteskranken (so das Gesetz). Auch dann muss die Polizei vorher warnen, darf Unbeteiligte voraussichtlich nicht gefährden, und der Schuss muss unbedingt erforderlich sein. Greifen Sie auf der Flucht jemanden an, gelten die Regeln der Notwehr. -/
theorem frage_schuss_davonlaufen :
    { beispielFlucht with fall := .keiner }.erlaubt = nein ∧ beispielFlucht.erlaubt = ja ∧ { beispielFlucht with fall := .verdaechtiger { beispielMordverdacht with hoechststrafeMonate := 12 } ja }.erlaubt = nein ∧
    { beispielFlucht with fall := .verdaechtiger beispielMordverdacht nein }.erlaubt = nein ∧ { beispielFlucht with fall := .geisteskrank ja ja }.erlaubt = ja ∧ { beispielFlucht with fall := .geisteskrank ja nein }.erlaubt = nein ∧
    { beispielFlucht with warnung := ⟨.nichts, nein, nein, false⟩ }.erlaubt = nein ∧ { beispielFlucht with unbeteiligteGefaehrdet := ja }.erlaubt = nein ∧ { beispielFlucht with unbedingtErforderlich := nein }.erlaubt = nein ∧
    beispielNotwehr.erlaubt = ja := by
  decide

open WaffGG.Lebensgefahr in
/-- **Frage:** Muss die Polizei warnen, bevor sie schießt? **Antwort:** Ja, vor einem lebensgefährlichen Schuss auf einen Menschen, außer sie wehrt gerade in Notwehr einen Angriff auf einen Menschen ab. Die Warnung muss in Österreich ausdrücklich, deutlich wahrnehmbar und unmittelbar vorher kommen, bei einer Menschenmenge mehrmals. Ein Warnschuss genügt, das bloße Zielen mit der Pistole nicht. -/
theorem frage_schuss_warnung :
    { beispielFlucht with warnung := ⟨.zuruf ja, ja, ja, false⟩ }.erlaubt = ja ∧ beispielFlucht.erlaubt = ja ∧ { beispielFlucht with warnung := ⟨.nurZielen, ja, ja, false⟩ }.erlaubt = nein ∧
    { beispielFlucht with warnung := ⟨.zuruf ja, nein, ja, false⟩ }.erlaubt = nein ∧ { beispielFlucht with warnung := ⟨.zuruf ja, ja, nein, false⟩ }.erlaubt = nein ∧ { beispielFlucht with gegenMenge := true }.erlaubt = nein ∧
    { beispielFlucht with gegenMenge := true, warnung := ⟨.zuruf ja, ja, ja, true⟩ }.erlaubt = ja ∧ beispielNotwehr.warnung.zeichen = .nichts ∧ beispielNotwehr.erlaubt = ja := by
  decide

open WaffGG in
/-- **Frage:** Darf die Polizei auf einen Dieb schießen, um die Beute zu retten? **Antwort:** Nein, nicht lebensgefährlich, wenn es nur um Geld oder Sachen geht. In Österreich darf die Polizei ein Leben in Notwehr nur gefährden, um einen Menschen zu verteidigen. Weniger gefährliche Waffen wie den Einsatzstock darf sie auch bei einem Angriff auf Vermögen einsetzen, wenn nichts Milderes reicht. Greift der Dieb einen Menschen an oder flieht ein allgemein gefährlicher Verdächtiger einer schweren Vorsatztat, kann ein Schuss als letztes Mittel erlaubt sein. -/
theorem frage_schuss_dieb :
    { Lebensgefahr.beispielNotwehr with fall := .notwehr ja nein }.erlaubt = nein ∧ Waffengebrauch.beispielEinsatz.erlaubt = ja ∧ { Waffengebrauch.beispielEinsatz with mildere := ⟨nein, nein⟩ }.erlaubt = nein ∧
    Lebensgefahr.beispielNotwehr.erlaubt = ja ∧ Lebensgefahr.beispielFlucht.erlaubt = ja ∧ { Lebensgefahr.beispielFlucht with unbedingtErforderlich := nein }.erlaubt = nein := by
  decide

open WaffGG.Waffengebrauch in
/-- **Frage:** Darf die Polizei bei einer friedlichen Sitzblockade Pfefferspray oder Einsatzstöcke einsetzen? **Antwort:** Ja, aber nur, wenn die Blockade eine rechtmäßige Amtshandlung vereiteln soll, etwa eine rechtmäßige Räumung, oder eine rechtmäßige Festnahme durchzusetzen ist. Zuerst muss die Polizei in Österreich Milderes wählen: auffordern, androhen, wegtragen. Erst wenn das nicht wirkt oder ungeeignet scheint, darf sie die am wenigsten gefährliche geeignete Waffe schonend einsetzen, und der Schaden darf nicht offensichtlich zu groß sein. Einen Hund auf die Menschen hetzen darf sie bei bloß passivem Widerstand nicht. -/
theorem frage_sitzblockade :
    let r := { beispielEinsatz with anlass := .widerstand ja ja }
    r.erlaubt = ja ∧ { r with anlass := .widerstand ja nein }.erlaubt = nein ∧ { r with anlass := .festnahme ja }.erlaubt = ja ∧ { r with mildere := ⟨nein, nein⟩ }.erlaubt = nein ∧ { r with mildere := ⟨ja, nein⟩ }.erlaubt = ja ∧
    { r with schwaechsteGeeigneteWaffe := nein }.erlaubt = nein ∧ { r with schonend := nein }.erlaubt = nein ∧ { r with schadenOffensichtlichZuGross := ja }.erlaubt = nein ∧
    (WaffGG.HundUndEinheit.Hundeinsatz.widerstand nein).erlaubt r = nein := by
  decide

open WaffGG in
/-- **Frage:** Wann darf die Polizei einen Hund auf mich hetzen? **Antwort:** In Österreich nur in Notwehr, wenn Sie aktiv und gewaltsam Widerstand leisten, oder um Sie rechtmäßig festzunehmen oder festzuhalten. Für die Festnahme müssen Sie einer Vorsatztat mit mehr als einem Jahr Höchststrafe überführt oder dringend verdächtig sein oder als Geisteskranker (so das Gesetz) allgemein gefährlich sein. Immer gilt: Reicht ein milderes Mittel, ist es verboten. Wer nur sitzen bleibt oder nur wegen einer Verwaltungsübertretung davonläuft, auf den darf deshalb kein Hund gehetzt werden. -/
theorem frage_polizeihund :
    let f := { Waffengebrauch.beispielEinsatz with anlass := .festnahme ja }
    let w := { Waffengebrauch.beispielEinsatz with anlass := .widerstand ja ja }
    (HundUndEinheit.Hundeinsatz.notwehr ja).erlaubt Waffengebrauch.beispielEinsatz = ja ∧ (HundUndEinheit.Hundeinsatz.widerstand ja).erlaubt w = ja ∧ (HundUndEinheit.Hundeinsatz.widerstand nein).erlaubt w = nein ∧
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨true, true, 13, ja⟩).erlaubt f = ja ∧ (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨true, true, 12, ja⟩).erlaubt f = nein ∧
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨false, true, 0, ja⟩).erlaubt f = nein ∧ (HundUndEinheit.Hundeinsatz.geisteskrank ja ja ja).erlaubt f = ja ∧
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨true, true, 13, ja⟩).erlaubt { f with mildere := ⟨nein, nein⟩ } = nein := by
  decide

open WaffGG.Waffengebrauch in
/-- **Frage:** Darf die Polizei einen Taser verwenden? **Antwort:** Das lässt das Waffengebrauchsgesetz offen. Es zählt in Österreich vier Arten von Dienstwaffen auf: Einsatzstöcke, Reizmittel wie Pfefferspray, Wasserwerfer und Schusswaffen. Ob ein Taser als Schusswaffe gilt, steht dort nicht; für die Justizwache sagt das Strafvollzugsgesetz es seit September 2025 ausdrücklich. Hat der Polizist keine geeignete Dienstwaffe zur Verfügung, darf er auch andere Waffen nehmen, dann gelten dieselben strengen Regeln. -/
theorem frage_taser :
    Waffenart.elektroschock.istDienstwaffe true = offen ∧ Waffenart.einsatzstock.istDienstwaffe true = ja ∧ (Waffenart.reizmittel ja).istDienstwaffe true = ja ∧ Waffenart.wasserwerfer.istDienstwaffe true = ja ∧
    (Waffenart.schusswaffe false).istDienstwaffe true = ja ∧ mittelErlaubt offen ja = offen ∧ mittelErlaubt offen nein = ja := by
  decide

open WaffGG.HundUndEinheit in
/-- **Frage:** Wer entscheidet über den Wasserwerfer bei einer Demonstration? **Antwort:** Tritt die Polizei als geschlossene Einheit auf, entscheidet in Österreich der Leiter der zuständigen Sicherheitsbehörde oder sein Vertreter. Er muss vorher den Kommandanten anhören und die Art der Waffe festlegen. Vorher muss alles andere Erfolgversprechende gescheitert sein, vor allem mehrmaliges Auffordern und Androhen. Nur bei Gefahr im Verzug entfällt das, und kommt dann auch die Weisung nicht rechtzeitig, entscheidet der Kommandant selbst. -/
theorem frage_wasserwerfer :
    let w : Weisung := ⟨true, true, true, true⟩
    richtigEntschieden (some w) nein nein false = ja ∧ richtigEntschieden (some { w with vomBehoerdenleiter := false }) nein nein false = nein ∧ richtigEntschieden (some { w with kommandantVorherAngehoert := false }) nein nein false = nein ∧
    richtigEntschieden (some { w with bestimmtWaffenart := false }) nein nein false = nein ∧ richtigEntschieden none ja ja true = ja ∧ richtigEntschieden none ja nein true = nein ∧ richtigEntschieden none nein ja true = nein ∧
    darfAngeordnetWerden nein nein = nein ∧ darfAngeordnetWerden ja nein = ja ∧ darfAngeordnetWerden nein ja = ja := by
  decide

open VwGVG.Beschwerde in
/-- **Frage:** Die Polizei hat mich mit Pfefferspray besprüht. Wie lange kann ich mich beschweren? **Antwort:** Sechs Wochen, beim Landesverwaltungsgericht, wenn die Polizei nicht auf Anordnung der Staatsanwaltschaft gehandelt hat. In Österreich beginnt die Frist, wenn Sie von dem Einsatz wissen; konnten Sie sich wegen des Einsatzes nicht beschweren, etwa weil Sie festgehalten wurden, erst danach. Bei einer Anordnung der Staatsanwaltschaft, etwa einem Haftbefehl, wenden Sie sich an diese: mit einer Beschwerde gegen die gerichtliche Bewilligung binnen 14 Tagen, mit einem Einspruch gegen das Vorgehen binnen sechs Wochen. Das Landesverwaltungsgericht prüft, ob der Einsatz rechtmäßig war. Schadenersatz gibt es dort nicht, das ist ein eigenes Verfahren. -/
theorem frage_waffeneinsatz_beschwerde :
    beschwerdefristWochen .zwangsgewalt = 6 ∧ fristbeginn (.z3 (some 3) .keine) = some 3 ∧ fristbeginn (.z3 (some 3) .besteht) = none ∧ fristbeginn (.z3 (some 3) (.weggefallen 8)) = some 8 ∧
    (let tag := AVG.Fristen.tagNr 2026 12 4
     StPO.Beschluesse.beschwerdefristEnde Grundlagen.Fristende.argKalender tag = tag + 14 ∧ StPO.EinspruchRechtsverletzung.einspruchsfristEnde Grundlagen.Fristende.argKalender tag = tag + 42) := by
  decide +kernel

end AustrianLawLean.Fragen.PolizeiWaffen
