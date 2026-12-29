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
    **Antwort:** Ja, was den Personenkreis betrifft (Annahme: Notlage nach § 2 Abs 1 liegt vor, sie ist nicht geprüft), nach 60 Monaten
    rechtmäßigem Aufenthalt (§ 3 Abs 1 Satz 1, Lesart der Fünfjahresfrist). Nach 59 Monaten ist die Antwort offen (Annahmen: Hauptwohnsitz in Tirol,
    kein Ausschluss nach Abs 4): Satz 1 gilt ‚unbeschadet zwingender völkerrechtlicher oder unionsrechtlicher Verpflichtungen‘, und nach Satz 2 sind
    Drittstaatsangehörige vor Ablauf der Frist gleichgestellt, wenn das zwingend geboten und nach Anhörung der Fremdenbehörde festgestellt ist.
    Ist das nicht der Fall, ist die Antwort Nein; ist es der Fall, Ja. Ob Sie nach Abs 3 eine Leistung auf Grundlage des Privatrechts
    bekommen, ist nicht modelliert. -/
theorem frage_tirol_fuenf_jahre :
    anspruch (musterFremd 60) = ja ∧ anspruch (musterFremd 59) = offen ∧
    anspruch { musterFremd 59 with zwingendGeboten := nein } = nein ∧
    anspruch { musterFremd 59 with zwingendGeboten := ja } = ja := by
  decide

open AustrianLawLean.TMSG.Leistungen in
/-- **Frage:** Meine Wohnung kostet monatlich 16 Prozent mehr als der Höchstbetrag. Übernimmt das Land Tirol die Kaution?
    **Antwort:** Nein im Regelfall (nach § 14 Abs 2 können in besonderen Härtefällen Leistungen über die Höchstbeträge hinaus gewährt werden, nicht modelliert), die Kaution wird nach der Regel des Abs 3 lit d nicht übernommen, denn mehr als 15 Prozent über dem Höchstbetrag schließt sie aus
    (§ 14 Abs 3 lit d Satz 3). Bis 115 Prozent ist sie nur anteilig zu übernehmen; die Kürzung ist nicht modelliert. -/
theorem frage_tirol_kaution :
    kautionNichtAusgeschlossen 116000 100000 = false ∧ kautionNichtAusgeschlossen 115000 100000 = true := by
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
    **Antwort:** Nein, wenn Sie Fremde sind und keine Gleichstellung nach § 6 Abs 4 Satz 2 Oö. SHG festgestellt ist (Annahme; Staatsbürger
    und Asylberechtigte sind ohne Wartezeit im Personenkreis, in der engen Lesart des Relativsatzes, siehe `personenkreis1819`). Für Hilfe
    zur Arbeit (§ 18) und einmalige Hilfen (§ 19) gilt die Fünfjahresregel des § 6 Abs 4. Ist die Gleichstellung (zwingend geboten und
    nach Anhörung der Fremdenbehörde festgestellt) noch nicht entschieden, ist die Antwort offen. Andere Hilfen nach § 6 Abs 1 bleiben
    davon unberührt; eine Frage zur Höhe beantwortet das Modell nicht. -/
theorem frage_ooe_zwei_jahre_18_19 :
    personenkreis1819 (musterFremd 24) = nein ∧ form (musterFremd 24) = .oeffentlichRechtlich ∧
      personenkreis1819 { musterFremd 24 with gleichstellungAbs4 := offen } = offen := by
  decide

/-! ## Mindestsicherung und Sozialhilfe in Kärnten -/

open AustrianLawLean.KtnSHG.Anspruch in
/-- **Frage:** Ich habe subsidiären Schutz und lebe seit sieben Jahren in Kärnten. Bekomme ich Sozialhilfe?
    **Antwort:** Nein, für Leistungen nach §§ 12 bis 17 (Annahme; für §§ 18 bis 20 gilt Abs 7 ‚abweichend von Abs. 1 bis 5‘, siehe `KtnSHG.Personenkreis.persoenlich`): subsidiär Schutzberechtigte sind nach § 6 Abs 5 Z 5 K-SHG ausgeschlossen, auch nach mehr als fünf Jahren.
    Im Tiroler Mindestsicherungsgesetz steht dazu nichts Ausdrückliches; dort gilt die Fünfjahresregel des Wortlauts (im Modell hat eine
    Fremde dort nach 84 Monaten den Anspruch, soweit der Personenkreis betroffen ist; die Notlage ist nicht geprüft). -/
theorem frage_ktn_subsidiaer :
    anspruch { musterFremd 84 with status := .subsidiaer } = nein ∧
    AustrianLawLean.TMSG.Anspruch.anspruch (AustrianLawLean.TMSG.Anspruch.musterFremd 84) = ja := by
  decide

open AustrianLawLean.KtnSHG.Lebensunterhalt in
/-- **Frage:** Ich wohne mit einer erwachsenen Person und einem minderjährigen Kind zusammen, bei einem Richtsatz von 1 000 Euro. Wie
    hoch ist die Summe der Leistungen? Steigt sie, wenn eine dritte Erwachsene einzieht?
    **Antwort:** Die Summe beträgt 1 610 Euro (zwei Erwachsene 1 400 Euro, das Kind 210 Euro). Mit einer dritten Erwachsenen (Annahme: alle drei sind leistungsberechtigt, Z 2 lit b) ergibt
    § 12 Abs 2 zwar 2 060 Euro (drei Erwachsene 1 850 Euro, das Kind 210 Euro), die Geldleistungen der Volljährigen sind aber nach § 13 Abs 1 K-SHG (`LKT40018062`, Stand 22. Dezember 2026) je
    Haushaltsgemeinschaft mit 175 v. H. (1 750 Euro) begrenzt; es bleiben 1 960 Euro (Annahmen: alles Geldleistungen, keine Ausnahme nach § 13 Abs 1 oder 2; die Deckelung rechnet das Modell
    nur in dieser Frage, nicht in einer Definition). Ja, sie steigt auch nach der Kürzung (§ 12 Abs 2 Z 2 K-SHG, Lesart der Z 2 lit b). -/
theorem frage_ktn_haushalt :
    summe 100000 (haushaltErwachsenPct 2 + minderjaehrigPct 1) = 161000 ∧
    summe 100000 (haushaltErwachsenPct 3 + minderjaehrigPct 1) = 206000 ∧
    min (summe 100000 (haushaltErwachsenPct 3)) (summe 100000 175) + summe 100000 (minderjaehrigPct 1) = 196000 ∧
    summe 100000 (haushaltErwachsenPct 3) = 185000 ∧
    summe 100000 (haushaltErwachsenPct 3) > summe 100000 (haushaltErwachsenPct 2) := by
  decide

end AustrianLawLean.Fragen.SozialhilfeLaender3
