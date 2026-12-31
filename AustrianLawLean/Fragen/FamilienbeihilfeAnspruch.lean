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

/-- **Frage:** Sie sind die Mutter, leben mit dem Vater und Ihrem Kind zusammen, und niemand hat nachgewiesen, wer überwiegend
    den Haushalt führt. Bekommen Sie die Familienbeihilfe?

    **Antwort:** Ja. Bis zum Gegenbeweis nimmt das Gesetz an, dass die Mutter den Haushalt führt, und dann geht Ihr Anspruch vor.
    Das gilt, solange Sie nicht verzichtet haben. -/
example : Anspruchsberechtigte.vorrang ⟨2026, 12, 25⟩ ⟨true, none, false⟩ = some .mutter := by decide

/-- **Frage:** Können Sie auf Familienbeihilfe verzichten, die Sie für einen vergangenen Monat schon bekommen haben?

    **Antwort:** Nein. Rückwirkend geht ein Verzicht nur für Zeiträume, für die Sie noch nichts bekommen haben. -/
example : Anspruchsberechtigte.verzichtZulaessig true = false := by decide

/-- **Frage:** Sie sind österreichische Staatsbürgerin und haben für Ihr Kind Anspruch auf 150 € Kinderbeihilfe aus einem Staat
    außerhalb der EU, des EWR und der Schweiz; in Österreich wären es 200,40 €. Bekommen Sie den Unterschied?

    **Antwort:** Ja, 50,40 €. Sie beantragen das nach Ablauf des Jahres oder wenn der Anspruch im Ausland endet. -/
example : Ausland.ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some (.drittstaat, 15000)) = some 5040 := by
  decide

/-- **Frage:** Ihr Kind lebt ständig in einem Staat außerhalb der EU, des EWR und der Schweiz. Bekommen Sie in Österreich
    Familienbeihilfe?

    **Antwort:** Nein, weil das Kind ständig im Ausland lebt. Anderes kann für Familien gelten, deren Elternteil im Auftrag von
    Bund, Land oder Gemeinde im Ausland arbeitet, oder nach Abkommen mit diesem Staat. -/
example : Ausland.kindAusgeschlossen false .drittstaat none false = some true := by decide

/-- **Frage:** Sie bekommen Familienbeihilfe für drei Kinder in Österreich, und das zu versteuernde Einkommen (steht im
    Steuerbescheid) von Ihnen und Ihrem Partner, der mehr als sechs Monate mit Ihnen lebte, war 2025 zusammen 55 001 €. Gibt es
    2026 den Mehrkindzuschlag?

    **Antwort:** Nein, die Grenze von 55 000 € ist überschritten. Bis genau 55 000 € wären es 24,40 € im Monat für das dritte
    Kind, wenn Sie den Zuschlag beantragen. -/
example : Mehrkindzuschlag.monatsbetragCent ⟨2026, 1, 1⟩ 5500100
    [Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind] = some 0 ∧
    Mehrkindzuschlag.monatsbetragCent ⟨2026, 1, 1⟩ 5500000
    [Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind] = some 2440 := by decide

/-! ## Waisen, Rückforderung und Schulweg -/

/-- **Frage:** Sie sind unter 18, haben beide Eltern verloren und leben in Österreich. Bekommen Sie selbst Familienbeihilfe?

    **Antwort:** Ja, in der Regel bekommen Sie sie dann selbst. Ihr Lebensmittelpunkt muss in Österreich sein, niemand anderer
    darf die Beihilfe für Sie bekommen, und ein Ehepartner darf Ihnen keinen Unterhalt schulden. Grundversorgung, eine
    vergleichbare Beihilfe aus einem anderen Staat oder ein fehlendes Aufenthaltsrecht können im Weg stehen. Ob es auch gilt, wenn die öffentliche Hand Ihren ganzen
    Unterhalt trägt, ist offen. -/
example : Waisen.anspruch ⟨2026, 12, 25⟩ .inland Waisen.musterVollwaise = some true ∧
    Waisen.anspruch ⟨2026, 12, 25⟩ .inland { Waisen.musterVollwaise with unterhaltGanzOeffentlich := true } = none := by decide

/-- **Frage:** Sie sind minderjährig, Ihre Eltern leben, sorgen aber nicht überwiegend für Sie, und die öffentliche Hand zahlt
    Ihren ganzen Lebensunterhalt. Bekommen Sie selbst Familienbeihilfe?

    **Antwort:** Nein, dann leider nicht, weil Ihr Unterhalt schon ganz gedeckt ist. Zahlen Sie selbst etwas dazu, etwa aus
    eigenem Einkommen, ist er nicht mehr ganz gedeckt, und Sie können den Anspruch haben. -/
example : Waisen.anspruch ⟨2026, 12, 25⟩ .inland
    ⟨.lebtBekannt, .lebtBekannt, false, true, true, true, false, false, false, false, none, true, false⟩ = some false ∧
    Waisen.anspruch ⟨2026, 12, 25⟩ .inland
    ⟨.lebtBekannt, .lebtBekannt, false, false, true, true, false, false, false, false, none, true, false⟩ = some true := by decide

/-- **Frage:** Sie haben Familienbeihilfe bekommen, die Ihnen nicht zustand, und Sie können nichts dafür. Müssen Sie sie
    zurückzahlen?

    **Antwort:** Ja, solange das Finanzamt das Geld noch fordern darf, also nicht verjährt ist. Wäre die Rückzahlung im
    Einzelfall unbillig, kann die übergeordnete Behörde anweisen, davon abzusehen. -/
example : Rueckforderung.rueckzahlungCent ⟨2026, 1, 1⟩ 240480 0 = some 240480 ∧ Rueckforderung.absehen .ja = .offen := by decide

/-- **Frage:** Ihr Kind ist nicht behindert, hat keine Unterkunft am Schulort und geht 1,9 km zur Schule. Bekommen Sie
    Schulfahrtbeihilfe?

    **Antwort:** Nein. Der Schulweg muss mindestens 2 km lang sein. -/
example : Schulfahrtbeihilfe.anspruch { Schulfahrtbeihilfe.musterLage with wegMeter := 1900 } = false := by decide

/-- **Frage:** Sie bekommen Familienbeihilfe, und Ihr Kind fährt im Schuljahr 2026/27 an fünf Tagen je Woche 12 km zur Schule.
    Bekommen Sie 45 € Schulfahrtbeihilfe im Monat?

    **Antwort:** Ja, wenn auf der Strecke weder Freifahrt noch ein günstiger Fahrausweis zum Pauschalpreis möglich ist. Die
    Schule muss erfasst sein, und Ihnen muss ein Aufwand entstehen. Ausgezahlt wird einmal nach dem Unterrichtsjahr. -/
example : Schulfahrtbeihilfe.monatlichCent ⟨2026, 12, 25⟩ Schulfahrtbeihilfe.musterLage 5 = some 4500 := by decide

end AustrianLawLean.Fragen.FamilienbeihilfeAnspruch
