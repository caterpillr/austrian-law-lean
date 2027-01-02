import AustrianLawLean.WrEEffG.Oeffentliche

/-!
# Fragen: Wiener Energieeffizienzgesetz 2026 für öffentliche Einrichtungen

Beispielfragen an das Modul `WrEEffG.Oeffentliche` (Fassung vom 17. Juli 2026, RIS). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrEnergieeffizienz

open AustrianLawLean.Grundlagen AustrianLawLean.WrEEffG

/-- **Frage:** Reicht es für Wien, im Jahr 2027 den Energieverbrauch seiner öffentlichen Einrichtungen um 1,9 % gegenüber 2021 zu senken?
**Antwort:** Offen. Das Gesetz verlangt, dass der Verbrauch jährlich um mindestens 1,9 % gegenüber dem Basisjahr 2021 sinkt (§ 5 Abs 1), sagt aber nicht,
ob sich die Senkung über die Jahre addiert. Nach einer strengeren Lesart müsste der Verbrauch 2027 um 6 mal 1,9 % unter 2021 liegen, das reicht nicht;
nach der anderen Lesart genügen 1,9 %. Der öffentliche Verkehr ist von der Pflicht ausgenommen, Einsparungen dort dürfen aber angerechnet werden (§ 5 Abs 2 und 3). -/
theorem frage_einsparung_2027_offen :
    einsparzielErreicht .kumulativ 1000 981 6 = false ∧ einsparzielErreicht .jeJahr 1000 981 6 = true := by decide

/-- **Frage:** Muss eine Wiener Magistratsabteilung ein Amtsgebäude mit 800 m² Nutzfläche prüfen, ob sich Energieleistungsverträge lohnen, wenn sie es renoviert?
**Antwort:** Ja, zu prüfen ist, ob solche Verträge zweckmäßig sind (§ 10 Abs 1 Satz 2). Ob sie bei einem eigenen Gebäude zu nutzen sind, verlangt Satz 1 nur, soweit das technisch und kosteneffizient durchführbar ist: das ist offen. -/
theorem frage_amtsgebaeude_800 : pruefpflichtNach10 true true 800 = true := by decide

/-- **Frage:** Muss eine Wiener öffentliche Einrichtung, die keine Gebietskörperschaft ist, eine Geldstrafe zahlen, wenn sie ihre Renovierungsquote verfehlt?
**Antwort:** Nein, nach diesem Gesetz ist das keine Verwaltungsübertretung. Strafbar sind nur die Verletzung der Auskunftspflicht,
unrichtige Angaben und das Unterlassen der Übermittlung zum Gebäudeinventar, mit einer Geldstrafe bis zu 10.000 Euro (§ 19 Abs 1). -/
theorem frage_quote_verfehlt_keine_strafe : strafe .uebrige .renovierung = .keineUebertretung := rfl

/-- **Frage:** Darf die Stadt Wien bis zum 11. Oktober 2027 mit geschätzten Verbrauchsdaten rechnen?
**Antwort:** Ja, für diese Zeit dürfen indikative Daten verwendet werden (§ 20 Abs 1). Bis dahin sind der Ausgangswert und die Schätzung aber an den tatsächlichen Verbrauch anzugleichen (§ 20 Abs 1). Die Lesart schließt den 11. Oktober 2027 ein. -/
theorem frage_geschaetzte_daten : indikativDatenZulaessig ⟨2027, 10, 11⟩ = true := by decide

end AustrianLawLean.Fragen.WrEnergieeffizienz
