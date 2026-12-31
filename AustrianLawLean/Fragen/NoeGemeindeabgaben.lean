import AustrianLawLean.NoeGemeindeAbgabentarif.Totenbeschau

/-!
# Fragen: Gemeinde-Verwaltungsabgaben in Niederösterreich 2027

Beispielfragen zum NÖ Gemeinde-Verwaltungsabgabentarif (`NoeGemeindeAbgabentarif`). Die Antworten gelten im Modell (siehe
Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NoeGemeindeabgaben

open NoeGemeindeAbgabentarif

/-- **Frage:** Sie haben bei Ihrer Gemeinde in Niederösterreich im Dezember 2026 eine Bewilligung beantragt, die erst im Jänner 2027
    rechtskräftig wird. Zahlen Sie noch den alten Betrag?
    **Antwort:** Nein, maßgebend ist der Tag, an dem die Bewilligung rechtskräftig verliehen ist. Für die allgemeine Bewilligung sind
    es dann 11,60 statt 11,20 Euro (Tarif 2027 Post 1; § 4 NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz). -/
theorem frage_jahreswechsel :
    abgabe (.berechtigung (some ⟨2027, 1, 1⟩)) .tp1 = some (.cent 1160) ∧
    abgabe (.berechtigung (some ⟨2026, 12, 31⟩)) .tp1 = some (.cent 1120) := by
  decide

/-- **Frage:** Sie bauen in Niederösterreich ein Haus mit 150 Quadratmetern neuer Geschoßfläche im gewöhnlichen Bewilligungsverfahren. Was kostet die Baubewilligung der
    Gemeinde 2027 an Verwaltungsabgabe?
    **Antwort:** Das sind 124 Euro, denn 150 Quadratmeter zu je 0,60 Euro lägen unter dem Mindestbetrag (Tarif 2027 Post 29). -/
theorem frage_haus : neubau .j2027 15000 = .cent 12400 := by decide

/-- **Frage:** Kostet die nachträgliche Baubewilligung für ein ohne Bewilligung gebautes Haus in Niederösterreich immer doppelt so
    viel?
    **Antwort:** Nein, verdoppelt werden die Ansätze, doch gilt 2027 wohl ein Höchstbetrag von 1.462 Euro je einzelner Abgabe; das ist nicht eindeutig. Ab 2437 Quadratmetern
    neuer Geschoßfläche zahlt man deshalb gleich viel wie für die rechtzeitige Bewilligung, ab 1219 Quadratmetern schon weniger als das Doppelte (Tarif 2027 Posten 29 und 34; § 2 NÖ
    Landes- und Gemeinde-Verwaltungsabgabengesetz). -/
theorem frage_nachtraeglich :
    neubauNachtraeglich .j2027 15000 = .cent 24800 ∧ neubauNachtraeglich .j2027 243700 = neubau .j2027 243700 ∧
    neubau .j2027 121900 = .cent 73140 ∧ neubauNachtraeglich .j2027 121900 = .cent 146200 := by decide

/-- **Frage:** Ein Angehöriger ist in Ihrer Gemeinde in Niederösterreich an einem Werktag von Montag bis Freitag um 20 Uhr
    beschaut worden. Was kostet die Totenbeschau 2027?
    **Antwort:** Das sind 223 Euro, der Satz für die Nacht von Montag bis Freitag. Maßgebend ist, wann die Beschau endet
    (Tarif 2027 Post 20). -/
theorem frage_totenbeschau : totenbeschau .j2027 .wochentag [.wochentag] 1200 = .cent 22300 := by decide

/-- **Frage:** Müssen Sie in Niederösterreich die Verwaltungsabgabe der Gemeinde zahlen, wenn Sie das nicht können, ohne Ihren
    Unterhalt zu gefährden?
    **Antwort:** Nein, soweit die Zahlung Ihren notwendigen Unterhalt oder den der Personen gefährdet, für die Sie sorgen müssen. Den
    übrigen Teil müssen Sie zahlen (§ 8 NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz). -/
theorem frage_unterhalt :
    einzuheben 8150 (.hoechstens 0) = some 0 ∧ einzuheben 8150 (.hoechstens 2000) = some 2000 := by decide

/-- **Frage:** Sie holen mit zwei Geschwistern gemeinsam eine Bewilligung bei Ihrer Gemeinde in Niederösterreich ein. Zahlt jeder die
    Abgabe?
    **Antwort:** Nein, sie ist nur einmal zu zahlen. Nach dem Gesetz haftet dabei jeder von Ihnen für den ganzen Betrag (§ 5 NÖ Landes- und
    Gemeinde-Verwaltungsabgabengesetz). -/
theorem frage_noegemeindeabgaben_gemeinsam : gemeinsamGesamt 1160 3 = some 1160 := by decide

end AustrianLawLean.Fragen.NoeGemeindeabgaben
