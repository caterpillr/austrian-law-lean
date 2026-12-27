import AustrianLawLean.SPG.Beschwerde
import AustrianLawLean.WaffGG.HundUndEinheit

/-!
# Fragen: Wann darf die Polizei Waffen einsetzen?

Beispielfragen zum Waffengebrauchsgesetz 1969. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeiWaffen

open AustrianLawLean.Grundlagen.Wertung.Wertung

open WaffGG.Lebensgefahr in
/-- **Frage:** Darf die Polizei auf mich schießen, wenn ich davonlaufe? **Antwort:** Nein, Davonlaufen allein genügt nie. In Österreich darf sie auf Fliehende nur lebensgefährlich schießen, wenn sie allgemein gefährlich sind und andere an Leib oder Leben bedrohen oder einer Gewalttat verdächtig sind. Dazu muss der dringende Verdacht einer Vorsatztat mit mehr als einem Jahr Höchststrafe kommen oder eine Geisteskrankheit (so das Gesetz). Auch dann muss die Polizei vorher warnen, darf Unbeteiligte voraussichtlich nicht gefährden, und der Schuss muss unbedingt erforderlich sein. Bei einem Angriff auf Menschen und bei einem gewaltsamen Aufruhr gelten eigene Regeln. -/
theorem frage_schuss_davonlaufen :
    let g : Gewaltbezug := ⟨ja, ja⟩
    { beispielFlucht with fall := .keiner }.erlaubt = nein ∧ beispielFlucht.erlaubt = ja ∧ { beispielFlucht with fall := .verdaechtiger ja { beispielMordverdacht with hoechststrafeMonate := 12 } ja g }.erlaubt = nein ∧
    { beispielFlucht with fall := .verdaechtiger ja beispielMordverdacht nein g }.erlaubt = nein ∧ { beispielFlucht with fall := einbrecherOhneGewalt }.erlaubt = nein ∧
    { beispielFlucht with fall := .geisteskrank ja ja ja g }.erlaubt = ja ∧ { beispielFlucht with fall := .geisteskrank ja ja nein g }.erlaubt = nein ∧ { beispielFlucht with fall := .geisteskrank ja ja ja ⟨nein, nein⟩ }.erlaubt = nein ∧
    { beispielFlucht with warnung := ⟨.nichts, nein, nein, false⟩ }.erlaubt = nein ∧ { beispielFlucht with unbeteiligteGefaehrdet := ja }.erlaubt = nein ∧ { beispielFlucht with unbedingtErforderlich := nein }.erlaubt = nein ∧
    beispielNotwehr.erlaubt = ja ∧ { beispielFlucht with fall := .aufruhr ja ja ja ja }.erlaubt = ja := by
  decide

open WaffGG.Lebensgefahr in
/-- **Frage:** Muss die Polizei warnen, bevor sie schießt? **Antwort:** Ja, vor einem lebensgefährlichen Schuss auf einen Menschen, außer sie wehrt gerade in Notwehr einen Angriff auf einen Menschen ab. Die Warnung muss in Österreich ausdrücklich, deutlich wahrnehmbar und unmittelbar vorher kommen, bei einer Menschenmenge mehrmals. Ein Warnschuss genügt, das bloße Zielen mit der Pistole nicht. -/
theorem frage_schuss_warnung :
    { beispielFlucht with warnung := ⟨.zuruf ja, ja, ja, false⟩ }.erlaubt = ja ∧ beispielFlucht.erlaubt = ja ∧ { beispielFlucht with warnung := ⟨.nurZielen, ja, ja, false⟩ }.erlaubt = nein ∧
    { beispielFlucht with warnung := ⟨.zuruf ja, nein, ja, false⟩ }.erlaubt = nein ∧ { beispielFlucht with warnung := ⟨.zuruf ja, ja, nein, false⟩ }.erlaubt = nein ∧ { beispielFlucht with gegenMenge := true }.erlaubt = nein ∧
    { beispielFlucht with gegenMenge := true, warnung := ⟨.zuruf ja, ja, ja, true⟩ }.erlaubt = ja ∧ beispielNotwehr.warnung.zeichen = .nichts ∧ beispielNotwehr.erlaubt = ja := by
  decide

open WaffGG in
/-- **Frage:** Darf die Polizei auf einen Dieb schießen, um die Beute zu retten? **Antwort:** Nein, nicht lebensgefährlich, wenn es nur um Geld oder Sachen geht. Das gilt in Österreich auch, wenn der Dieb sonst entkommt: Hat er keine Gewalt angewendet und bedroht er niemanden, verbietet das Recht auf Leben den Schuss. Weniger gefährliche Waffen wie den Einsatzstock darf die Polizei auch bei einem Angriff auf Vermögen einsetzen, wenn nichts Milderes reicht. Greift der Dieb einen Menschen so an, dass dessen Leben oder Freiheit bedroht ist, kann ein Schuss als letztes Mittel erlaubt sein. -/
theorem frage_schuss_dieb :
    { Lebensgefahr.beispielNotwehr with fall := .notwehr ja nein }.erlaubt = nein ∧ { Lebensgefahr.beispielFlucht with fall := Lebensgefahr.einbrecherOhneGewalt }.erlaubt = nein ∧ Waffengebrauch.beispielEinsatz.erlaubt = ja ∧
    { Waffengebrauch.beispielEinsatz with mildere := ⟨nein, nein⟩ }.erlaubt = nein ∧ Lebensgefahr.beispielNotwehr.erlaubt = ja ∧ { Lebensgefahr.beispielNotwehr with unbedingtErforderlich := nein }.erlaubt = nein := by
  decide

open WaffGG.Waffengebrauch in
/-- **Frage:** Darf die Polizei bei einer friedlichen Sitzblockade Pfefferspray oder Einsatzstöcke einsetzen? **Antwort:** Nur ausnahmsweise, wenn die Blockade eine rechtmäßige Amtshandlung vereiteln soll, etwa eine rechtmäßige Räumung, oder eine rechtmäßige Festnahme durchzusetzen ist. Zuerst muss die Polizei in Österreich Milderes wählen: auffordern, androhen, wegtragen. Erst wenn das nicht wirkt oder ungeeignet scheint, darf sie die am wenigsten gefährliche geeignete Waffe schonend einsetzen, und der Schaden darf nicht offensichtlich zu groß sein. Für den Einsatz eines Polizeihunds oder lebensgefährliche Schüsse genügt passiver Widerstand allein nie. -/
theorem frage_sitzblockade :
    let r := { beispielEinsatz with anlass := .widerstand ja ja }
    r.erlaubt = ja ∧ { r with anlass := .widerstand ja nein }.erlaubt = nein ∧ { r with anlass := .festnahme ja }.erlaubt = ja ∧ { r with mildere := ⟨nein, nein⟩ }.erlaubt = nein ∧ { r with mildere := ⟨ja, nein⟩ }.erlaubt = ja ∧
    { r with schwaechsteGeeigneteWaffe := nein }.erlaubt = nein ∧ { r with schonend := nein }.erlaubt = nein ∧ { r with schadenOffensichtlichZuGross := ja }.erlaubt = nein ∧
    (WaffGG.HundUndEinheit.Hundeinsatz.widerstand nein ja ja).erlaubt beispielVorgehen = nein ∧ { WaffGG.Lebensgefahr.beispielFlucht with fall := .aufruhr ja nein ja ja }.erlaubt = nein := by
  decide

open WaffGG in
/-- **Frage:** Wann darf die Polizei einen Hund auf mich hetzen? **Antwort:** In Österreich nur in Notwehr, bei aktivem gewaltsamem Widerstand oder um Sie rechtmäßig festzunehmen oder festzuhalten. Für die Festnahme müssen Sie einer Vorsatztat mit mehr als einem Jahr Höchststrafe überführt oder dringend verdächtig sein oder als Geisteskranker (so das Gesetz) allgemein gefährlich sein. Immer gilt: Reicht ein milderes Mittel, ist es verboten. Passiver Widerstand allein genügt nie, und auch nicht, dass Sie wegen einer Verwaltungsübertretung davonlaufen. -/
theorem frage_polizeihund :
    let v := Waffengebrauch.beispielVorgehen
    (HundUndEinheit.Hundeinsatz.notwehr ja).erlaubt v = ja ∧ (HundUndEinheit.Hundeinsatz.widerstand ja ja ja).erlaubt v = ja ∧ (HundUndEinheit.Hundeinsatz.widerstand nein ja ja).erlaubt v = nein ∧
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨true, true, 13, ja⟩).erlaubt v = ja ∧ (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨true, true, 12, ja⟩).erlaubt v = nein ∧
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨false, true, 0, ja⟩).erlaubt v = nein ∧ (HundUndEinheit.Hundeinsatz.geisteskrank ja ja ja).erlaubt v = ja ∧
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ⟨true, true, 13, ja⟩).erlaubt { v with mildere := ⟨nein, nein⟩ } = nein := by
  decide

open WaffGG.Waffengebrauch in
/-- **Frage:** Darf die Polizei einen Taser verwenden? **Antwort:** Das lässt das Waffengebrauchsgesetz offen. Es zählt in Österreich vier Arten von Dienstwaffen auf: Einsatzstöcke, Reizmittel wie Pfefferspray, Wasserwerfer und Schusswaffen. Ob ein Taser als Schusswaffe gilt, steht dort nicht; für die Justizwache sagt das Strafvollzugsgesetz es seit September 2025 ausdrücklich. Hat der Polizist keine geeignete Dienstwaffe zur Verfügung, darf er auch zu anderen Waffen greifen. In jedem Fall gelten dieselben strengen Regeln wie für die übrigen Waffen. -/
theorem frage_taser :
    Waffenart.elektroschock.istDienstwaffe true = offen ∧ Waffenart.einsatzstock.istDienstwaffe true = ja ∧ (Waffenart.reizmittel ja).istDienstwaffe true = ja ∧ Waffenart.wasserwerfer.istDienstwaffe true = ja ∧
    (Waffenart.schusswaffe false).istDienstwaffe true = ja ∧ mittelwahl offen ja ja = .offen ∧ mittelwahl offen ja nein = .nichtGehindert := by
  decide

open WaffGG.HundUndEinheit in
/-- **Frage:** Wer entscheidet über den Wasserwerfer bei einer Demonstration? **Antwort:** Tritt die Polizei als geschlossene Einheit auf, entscheidet in Österreich der Leiter der zuständigen Sicherheitsbehörde oder sein Vertreter. Er muss vorher den Kommandanten anhören und die Art der Waffe festlegen. Vorher muss alles andere Erfolgversprechende gescheitert sein, vor allem mehrmaliges Auffordern und Androhen. Nur bei Gefahr im Verzug entfällt das, und kommt dann auch die Weisung nicht rechtzeitig, entscheidet der Kommandant selbst. -/
theorem frage_wasserwerfer :
    let w : Weisung := ⟨true, true, true, true⟩
    richtigEntschieden (some w) nein nein false = ja ∧ richtigEntschieden (some { w with vomBehoerdenleiter := false }) nein nein false = nein ∧ richtigEntschieden (some { w with kommandantVorherAngehoert := false }) nein nein false = nein ∧
    richtigEntschieden (some { w with bestimmtWaffenart := false }) nein nein false = nein ∧ richtigEntschieden none ja ja true = ja ∧ richtigEntschieden none ja nein true = nein ∧ richtigEntschieden none nein ja true = nein ∧
    anordnungNichtVerfrueht nein nein = nein ∧ anordnungNichtVerfrueht ja nein = ja ∧ anordnungNichtVerfrueht nein ja = ja := by
  decide

open VwGVG.Beschwerde in
/-- **Frage:** Die Polizei hat mich mit Pfefferspray besprüht. Wie lange kann ich mich beschweren? **Antwort:** Sechs Wochen, in der Regel beim Landesverwaltungsgericht. In Österreich beginnt die Frist, wenn Sie von dem Einsatz wissen; konnten Sie sich deswegen nicht beschweren, etwa weil Sie festgehalten wurden, erst danach. Handelte die Polizei auf Anordnung der Staatsanwaltschaft, etwa bei einem Haftbefehl, erheben Sie binnen sechs Wochen Einspruch bei der Staatsanwaltschaft, außer die Polizei ging offenkundig über die Anordnung hinaus: Dann bleibt das Landesverwaltungsgericht zuständig. Wollen Sie auch den Haftbefehl selbst bekämpfen, haben Sie nur 14 Tage. Lassen Sie sich deshalb rasch beraten. -/
theorem frage_waffeneinsatz_beschwerde :
    beschwerdefristWochen .zwangsgewalt = 6 ∧ fristbeginn (.z3 (some 3) .keine) = some 3 ∧ fristbeginn (.z3 (some 3) .besteht) = none ∧ fristbeginn (.z3 (some 3) (.weggefallen 8)) = some 8 ∧
    SPG.Beschwerde.Gegenstand.zwang.rechtsweg = .landesverwaltungsgericht ∧ (SPG.Beschwerde.Gegenstand.anordnungStaatsanwaltschaft false).rechtsweg = .einspruch ∧
    (SPG.Beschwerde.Gegenstand.anordnungStaatsanwaltschaft true).rechtsweg = .beschwerdeGegenBewilligung ∧
    (let tag := AVG.Fristen.tagNr 2026 12 4
     StPO.Beschluesse.beschwerdefristEnde Grundlagen.Fristende.argKalender tag = tag + 14 ∧ StPO.EinspruchRechtsverletzung.einspruchsfristEnde Grundlagen.Fristende.argKalender tag = tag + 42) := by
  decide +kernel

end AustrianLawLean.Fragen.PolizeiWaffen
