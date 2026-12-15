import AustrianLawLean.TMSG.Anspruch
import AustrianLawLean.TMSG.Leistungen
import AustrianLawLean.OoeSHG.Anspruch
import AustrianLawLean.KtnSHG.Anspruch
import AustrianLawLean.KtnSHG.Lebensunterhalt

/-!
# Fragen: Mindestsicherung und Sozialhilfe in Tirol, Oberösterreich und Kärnten

Beispielfragen an die Module zu § 3 und § 6 MSG Tir, § 6 und § 14 MSG Tir, § 6 Oö. SHG und § 6 und § 12 K-SHG 2021. Die
Antworten gelten im Modell (siehe Dateikopf der Module). Beträge sind Parameter; „1 000 Euro“ ist ein angenommener Richtsatz, kein
Betrag einer Verordnung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeLaender3

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Wer bekommt Mindestsicherung in Tirol? -/

open AustrianLawLean.TMSG.Anspruch in
/-- **Frage:** Ich bin Drittstaatsangehöriger, dauerhaft in Tirol niedergelassen, und lebe seit fünf Jahren hier. Habe ich Anspruch auf
    Mindestsicherung nach dem Tiroler Mindestsicherungsgesetz? Und wie ist es nach 59 Monaten?
    **Antwort:** Ja, nach 60 Monaten rechtmäßigem Aufenthalt (§ 3 Abs 1 Satz 1, Lesart der Fünfjahresfrist). Nach 59 Monaten Nein
    auf den Anspruch, denn vor Ablauf der Frist gilt nur die Gleichstellung nach Satz 2, und die ist hier nicht zwingend geboten.
    Ist sie es und stellt die Fremdenbehörde es im Einzelfall fest, ändert sich das. Ob Sie nach Abs 3 eine Leistung auf Grundlage
    des Privatrechts bekommen, ist nicht modelliert. -/
theorem frage_tirol_fuenf_jahre :
    anspruch { musterFremd 60 with status := .gleichstellbar, zwingendGeboten := nein } = ja ∧
    anspruch { musterFremd 59 with status := .gleichstellbar, zwingendGeboten := nein } = nein := by
  decide

open AustrianLawLean.TMSG.Leistungen in
/-- **Frage:** Meine Wohnung kostet monatlich 16 Prozent mehr als der Höchstbetrag. Übernimmt das Land Tirol die Kaution?
    **Antwort:** Nein, die Kaution wird nicht übernommen, denn mehr als 15 Prozent über dem Höchstbetrag schließt sie aus
    (§ 14 Abs 3 lit d Satz 3). Bis 115 Prozent ist sie nur anteilig zu übernehmen; die Kürzung ist nicht modelliert. -/
theorem frage_tirol_kaution :
    kautionUebernehmbar 116000 100000 = false ∧ kautionUebernehmbar 115000 100000 = true := by
  decide

/-! ## Mindestsicherung und Sozialhilfe in Oberösterreich -/

open AustrianLawLean.OoeSHG.Anspruch in
/-- **Frage:** Ich bin Asylwerber in Oberösterreich und brauche Unterstützung für Miete und Lebensunterhalt. Bekomme ich soziale Hilfe
    in Form eines öffentlich-rechtlichen Bescheids?
    **Antwort:** Nein, Asylwerber bekommen soziale Hilfe nur auf der Grundlage des Privatrechtes, und nur wenn eine vergleichbare
    Leistung nicht aus einer anderen gesetzlichen Grundlage geltend gemacht werden kann (§ 6 Abs 3 Oö. SHG). Gibt es eine
    solche Leistung, bekommen Sie nichts von diesem Gesetz. -/
theorem frage_ooe_asylwerber :
    form { musterFremd 0 with status := .asylwerber } = .privatrechtlich ∧
    form { musterFremd 0 with status := .asylwerber, vergleichbarAnderswo := true } = .keine := by
  decide

open AustrianLawLean.OoeSHG.Anspruch in
/-- **Frage:** Ich bin seit zwei Jahren rechtmäßig in Oberösterreich und möchte Hilfe zur Arbeit oder eine einmalige Hilfe in einer
    besonderen sozialen Lage. Kann ich das schon bekommen?
    **Antwort:** Nein, für Hilfe zur Arbeit (§ 18) und einmalige Hilfen (§ 19) gilt die Fünfjahresregel des § 6 Abs 4 Oö. SHG.
    Die Gleichstellung nach Abs 4 Satz 2 (etwa für Drittstaatsangehörige mit festgestellter Gleichstellung) kennt das Modell nicht.
    Andere Hilfen nach § 6 Abs 1 bleiben davon unberührt; eine Frage zur Höhe beantwortet das Modell nicht. -/
theorem frage_ooe_zwei_jahre_18_19 :
    fuenfJahreFuer1819 (musterFremd 24) = false ∧ form (musterFremd 24) = .oeffentlichRechtlich := by
  decide

/-! ## Mindestsicherung und Sozialhilfe in Kärnten -/

open AustrianLawLean.KtnSHG.Anspruch in
/-- **Frage:** Ich habe subsidiären Schutz und lebe seit sieben Jahren in Kärnten. Bekomme ich Sozialhilfe?
    **Antwort:** Nein, subsidiär Schutzberechtigte sind nach § 6 Abs 5 Z 5 K-SHG ausgeschlossen, auch nach mehr als fünf Jahren.
    Im Tiroler Mindestsicherungsgesetz steht dazu nichts Ausdrückliches; dort gilt die Fünfjahresregel des Wortlauts. -/
theorem frage_ktn_subsidiaer :
    anspruch { musterFremd 84 with status := .subsidiaer } = nein := by
  decide

open AustrianLawLean.KtnSHG.Lebensunterhalt in
/-- **Frage:** Ich wohne mit einer erwachsenen Person und einem minderjährigen Kind zusammen, bei einem Richtsatz von 1 000 Euro. Wie
    hoch ist die Summe der Leistungen? Steigt sie, wenn eine dritte Erwachsene einzieht?
    **Antwort:** Die Summe beträgt 1 610 Euro (zwei Erwachsene 1 400 Euro, das Kind 210 Euro). Mit einer dritten Erwachsenen steigt
    sie auf 2 060 Euro (drei Erwachsene 1 850 Euro, das Kind 210 Euro). Ja, sie steigt (§ 12 Abs 2 Z 2 K-SHG, Lesart der Z 2 lit b). -/
theorem frage_ktn_haushalt :
    summe 100000 (haushaltErwachsenPct 2 + minderjaehrigPct 1) = 161000 ∧
    summe 100000 (haushaltErwachsenPct 3 + minderjaehrigPct 1) = 206000 ∧
    summe 100000 (haushaltErwachsenPct 3) = 185000 ∧
    summe 100000 (haushaltErwachsenPct 3) > summe 100000 (haushaltErwachsenPct 2) := by
  decide

end AustrianLawLean.Fragen.SozialhilfeLaender3
