import AustrianLawLean.FLAG.Anspruchsberechtigte
import AustrianLawLean.FLAG.Ausland
import AustrianLawLean.FLAG.Mehrkindzuschlag
import AustrianLawLean.FLAG.Waisen
import AustrianLawLean.FLAG.Rueckforderung
import AustrianLawLean.FLAG.Schulfahrtbeihilfe

/-!
# Fragen zur Familienbeihilfe: Anspruch, Zuschlag, Rückforderung, Schulfahrt

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienbeihilfeAnspruch

open AustrianLawLean.FLAG

/-! ## Wer bekommt die Familienbeihilfe, und wie viel Zuschlag? -/

/-- **Frage:** Die Eltern leben mit dem Kind zusammen und streiten, wer die Familienbeihilfe bekommt; niemand hat
    nachgewiesen, wer überwiegend den Haushalt führt. Bekommt sie die Mutter?

    **Antwort:** Ja. Bis zum Nachweis des Gegenteils wird vermutet, dass die Mutter den Haushalt führt, und ihr Anspruch geht
    vor (§ 2a Abs 1 FLAG), solange sie nicht verzichtet hat. -/
example : Anspruchsberechtigte.vorrang ⟨2026, 12, 25⟩ ⟨true, none, false⟩ = some .mutter := by decide

/-- **Frage:** Kann ich auf die Familienbeihilfe für einen Monat verzichten, für den ich sie schon bekommen habe?

    **Antwort:** Nein. Rückwirkend geht ein Verzicht nur für Zeiträume, für die noch nichts bezogen wurde (§ 2a Abs 2 FLAG). -/
example : Anspruchsberechtigte.verzichtZulaessig true = false := by decide

/-- **Frage:** Eine österreichische Staatsbürgerin hat für ihr Kind Anspruch auf 150 € ausländische Beihilfe; die inländische
    wäre 200,40 €. Bekommt sie die Differenz?

    **Antwort:** Ja, 50,40 € (§ 4 Abs 2 und 3 FLAG), sofern kein EU-Recht vorgeht. Ausbezahlt wird über Antrag nach Ablauf des
    Kalenderjahres oder nach Ende des ausländischen Anspruchs (§ 4 Abs 4). -/
example : Ausland.ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some 15000) = some 5040 := by decide

/-- **Frage:** Gibt es Familienbeihilfe für ein Kind, das sich ständig in einem Staat außerhalb der EU und des EWR (nicht der
    Schweiz) aufhält?

    **Antwort:** Nein (§ 5 Abs 3 FLAG). Anderes kann für Kinder von Personen gelten, die im Auftrag einer Gebietskörperschaft
    im Ausland Dienst tun (§ 53 Abs 5), und nach zwischenstaatlichen Abkommen. -/
example : Ausland.kindAusgeschlossen false .drittstaat false false = some true := by decide

/-- **Frage:** Drei Kinder mit Familienbeihilfe leben in Österreich, das Familieneinkommen des Vorjahres war 55 001 €. Gibt es
    für 2026 den Mehrkindzuschlag?

    **Antwort:** Nein. Die Grenze von 55 000 € ist überschritten (§ 9a Abs 1 FLAG). -/
example : Mehrkindzuschlag.monatsbetragCent ⟨2026, 1, 1⟩ 5500100
    [Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind] = some 0 := by decide

/-- **Frage:** Und bei genau 55 000 €?

    **Antwort:** Ja, für das dritte Kind 24,40 € im Monat, wenn für alle drei Kinder Familienbeihilfe gewährt wird, sie ständig
    in Österreich oder im EWR leben und der Zuschlag beantragt wird (§§ 9, 9a, 9b FLAG). -/
example : Mehrkindzuschlag.monatsbetragCent ⟨2026, 1, 1⟩ 5500000
    [Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind] = some 2440 := by decide

/-! ## Waisen, Rückforderung und Schulweg -/

/-- **Frage:** Hat eine minderjährige Vollwaise, die in Österreich lebt, selbst Anspruch auf Familienbeihilfe?

    **Antwort:** Ja (§ 6 Abs 1 FLAG), wenn sie auch ihren Lebensmittelpunkt in Österreich hat, keine Grundversorgung und keine
    gleichartige ausländische Beihilfe bezieht, ihr kein Ehegatte oder früherer Ehegatte Unterhalt leisten muss, keiner anderen
    Person Familienbeihilfe für sie zu gewähren ist, die Voraussetzungen für Fremde erfüllt sind und nicht die öffentliche Hand
    den ganzen Unterhalt trägt. -/
example : Waisen.anspruch ⟨2026, 12, 25⟩ Waisen.musterVollwaise = some true := by decide

/-- **Frage:** Die Eltern eines minderjährigen Kindes leben, zahlen aber nicht den überwiegenden Unterhalt. Die öffentliche Hand
    trägt den ganzen Unterhalt. Hat das Kind selbst Anspruch auf Familienbeihilfe?

    **Antwort:** Nein (§ 6 Abs 5 FLAG, VwGH Ro 2020/16/0048). Trägt das Kind selbst etwas zu seinem Unterhalt bei, ist er nicht
    zur Gänze gedeckt. -/
example : Waisen.anspruch ⟨2026, 12, 25⟩
    ⟨.lebtBekannt, .lebtBekannt, false, true, true, true, false, false, false, false, false, true, false⟩ = some false := by decide

/-- **Frage:** Muss man zu Unrecht bezogene Familienbeihilfe auch ohne eigenes Verschulden zurückzahlen?

    **Antwort:** Ja, soweit der Anspruch des Finanzamts nicht verjährt ist (§ 26 Abs 1 FLAG, VwGH Ra 2022/16/0017). Die
    Oberbehörde kann anweisen, bei Unbilligkeit davon abzusehen. -/
example : Rueckforderung.rueckzahlungCent ⟨2026, 1, 1⟩ 240480 0 = some 240480 ∧ Rueckforderung.absehen .ja = .offen := by decide

/-- **Frage:** Gibt es Schulfahrtbeihilfe für einen 1,9 km langen Schulweg, wenn das Kind nicht behindert ist und keinen
    Zweitwohnsitz am Schulort hat?

    **Antwort:** Nein. Der Weg muss mindestens 2 km lang sein (§ 30a Abs 1 FLAG). -/
example : Schulfahrtbeihilfe.anspruch { Schulfahrtbeihilfe.musterLage with wegMeter := 1900 } = false := by decide

/-- **Frage:** Bekommt man im Schuljahr 2026/27 für 12 km Schulweg an fünf Tagen je Woche 45 € im Monat?

    **Antwort:** Ja, wenn für das Kind Familienbeihilfe gewährt wird, die Schule erfasst ist, auf der Strecke weder Freifahrt
    noch unentgeltliche Beförderung noch ein Fahrausweis zum Pauschalpreis möglich ist, ein Aufwand entsteht und keine höheren
    Fahrtkosten nachgewiesen werden (§§ 30a, 30b, 30c Abs 2 und 3, 30d Abs 4 FLAG). Ausbezahlt wird einmal je Schuljahr nach
    Ablauf des Unterrichtsjahres (§ 30e Abs 4). -/
example : Schulfahrtbeihilfe.monatlichCent ⟨2026, 12, 25⟩ Schulfahrtbeihilfe.musterLage 5 = some 4500 := by decide

end AustrianLawLean.Fragen.FamilienbeihilfeAnspruch
