import AustrianLawLean.TirBKHGVG.Organe

/-!
# Fragen: Gemeindeverbände der Tiroler Bezirkskrankenhäuser

Beispielfragen an das Modul `TirBKHGVG.Organe` (Fassung seit 29. Dezember 2023). Zahlen sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeverbaendeTirol

open AustrianLawLean.TirBKHGVG.Organe

/-- **Frage:** Sie sind Bürgermeister einer Tiroler Gemeinde ohne Bezirkskrankenhaus. Gehören Sie dem Ausschuss des Gemeindeverbandes Ihres
    Bezirkskrankenhauses an, wenn Ihre Gemeinde im zweiten, dritten und vierten Finanzjahr vor Ihrer Bestellung im Schnitt 20 Prozent der
    ungedeckten Kosten getragen hat?
    **Antwort:** Ja, bei einem Schnitt von mindestens 20 Prozent gehören Sie nach § 4 Abs 1 lit b des Bezirkskrankenhäuser-Gemeindeverbände-Gesetzes
    dem Ausschuss an. Liegt er darunter, gilt diese Regel nicht; andere Gründe wie Obmann, Abteilung oder Ambulatorium oder eine Wahl bleiben möglich. -/
theorem frage_bkh_buergermeister_ausschuss :
    buergermeisterImAusschuss false (zwanzigProzent 200 200 200) = true ∧
    buergermeisterImAusschuss false (zwanzigProzent 200 200 199) = false := by
  decide

/-- **Frage:** Sie sitzen in der Versammlung des Gemeindeverbandes eines Tiroler Bezirkskrankenhauses mit elf Mitgliedern und wollen drei Mitglieder
    des Ausschusses vorschlagen. Reichen zwei Unterschriften von Mitgliedern unter Ihrem Wahlvorschlag?
    **Antwort:** Nein. Ein Fünftel von elf sind mehr als zwei, also braucht der Vorschlag mindestens drei Unterschriften von Mitgliedern. Er muss
    außerdem sechs Namen enthalten, und alle Vorgeschlagenen müssen unterschreiben. Übergeben Sie ihn in der Frist, die der Vorsitzende setzt
    (§ 5 Abs 4). -/
theorem frage_bkh_wahlvorschlag :
    wahlvorschlagAnforderung 3 6 2 11 true = false ∧ wahlvorschlagAnforderung 3 6 3 11 true = true := by
  decide

end AustrianLawLean.Fragen.GemeindeverbaendeTirol
