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

/-- Frage: Die Eltern leben zusammen und streiten, wer die Familienbeihilfe bekommt; niemand hat nachgewiesen, wer den
    Haushalt führt. Bekommt sie die Mutter? Ja, im Modell nach § 2a Abs 1 Satz 2 FLAG (Vermutung). -/
example : Anspruchsberechtigte.vorrang ⟨2026, 12, 25⟩ ⟨true, none, false⟩ = some .mutter := by decide

/-- Frage: Kann ein Verzicht für einen Monat abgegeben werden, für den die Beihilfe schon bezogen wurde? Nein (§ 2a Abs 2). -/
example : Anspruchsberechtigte.verzichtZulaessig true = false := by decide

/-- Frage: Bekommt eine österreichische Staatsbürgerin mit 150 € ausländischer und 200,40 € inländischer Beihilfe eine
    Differenz? Ja, im Modell 50,40 € (§ 4 Abs 2 und 3; jährlich über Antrag, Abs 4; ohne Unionsrecht). -/
example : Ausland.ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some 15000) = some 5040 := by decide

/-- Frage: Gibt es Familienbeihilfe für ein Kind, das sich ständig außerhalb des EWR aufhält? Nein (§ 5 Abs 3; der Aufenthalt in
    einem EWR-Staat steht nach § 53 Abs 1 dem in Österreich gleich; für die Schweiz und für Abkommen gibt das Modell keine
    Antwort). -/
example : Ausland.kindAusgeschlossen false .drittstaat false = some true := by decide

/-- Frage: Gibt es 2026 bei drei Kindern und 55 001 € Familieneinkommen im Vorjahr den Mehrkindzuschlag? Nein
    (§ 9a Abs 1). -/
example : Mehrkindzuschlag.monatsbetragCent ⟨2026, 1, 1⟩ 550000001
    [Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind] = some 0 := by decide

/-- Frage: Gibt es ihn bei genau 55 000 €? Ja, für das dritte Kind 24,40 € im Monat (§§ 9, 9a). -/
example : Mehrkindzuschlag.monatsbetragCent ⟨2026, 1, 1⟩ 55000
    [Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind, Mehrkindzuschlag.inlandsKind] = some 2440 := by decide

/-- Frage: Hat eine minderjährige Vollwaise mit Wohnsitz in Österreich selbst Anspruch? Ja (§ 6 Abs 1), wenn sie
    ihr kein Unterhalt vom Ehegatten zu leisten ist und keine andere Person die Beihilfe bekommt. -/
example : Waisen.anspruch ⟨2026, 12, 25⟩ Waisen.musterVollwaise = some true := by decide

/-- Frage: Hat ein Kind mit lebenden Eltern, die nicht überwiegend Unterhalt leisten, einen eigenen Anspruch, wenn die
    öffentliche Hand den Unterhalt zur Gänze trägt? Nein (§ 6 Abs 5 nach VwGH Ro 2020/16/0048). Für minderjährige Vollwaisen
    nennt § 6 Abs 1 diesen Ausschluss nicht. -/
example : Waisen.anspruch ⟨2026, 12, 25⟩
    ⟨.lebtBekannt, .lebtBekannt, false, true, true, true, false, false, false, false, false⟩ = some false := by decide
example : Waisen.anspruch ⟨2026, 12, 25⟩ { Waisen.musterVollwaise with unterhaltGanzOeffentlich := true } = some true := by
  decide

/-- Frage: Muss zu Unrecht bezogene Familienbeihilfe auch ohne eigenes Verschulden zurückgezahlt werden? Ja (§ 26 Abs 1,
    VwGH Ra 2022/16/0017); ein Absehen wegen Unbilligkeit bleibt Ermessen der Oberbehörde. -/
example : Rueckforderung.rueckzahlungCent ⟨2026, 1, 1⟩ 240480 0 = some 240480 ∧ Rueckforderung.absehen .ja = .offen := by decide

/-- Frage: Gibt es Schulfahrtbeihilfe für einen 1,9 km langen Schulweg eines Schülers ohne Behinderung? Nein
    (§ 30a Abs 1). -/
example : Schulfahrtbeihilfe.anspruch { Schulfahrtbeihilfe.musterLage with wegMeter := 1900 } = false := by decide

/-- Frage: Bekommt man 2026/27 bei 12 km Schulweg an fünf Tagen je Woche 45 € im Monat? Ja,
    der Monatssatz ist 45 € (§ 30c Abs 2 lit c), wenn kein Pauschalpreis-Fahrausweis
    möglich ist und ein Aufwand entsteht; ausbezahlt wird einmal je Schuljahr nach Ablauf des Unterrichtsjahres (§ 30e Abs 4). -/
example : Schulfahrtbeihilfe.monatlichCent ⟨2026, 12, 25⟩ Schulfahrtbeihilfe.musterLage 5 = some 4500 := by decide

end AustrianLawLean.Fragen.FamilienbeihilfeAnspruch
