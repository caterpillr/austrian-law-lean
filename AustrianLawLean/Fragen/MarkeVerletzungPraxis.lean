import AustrianLawLean.MarkSchG.Durchsetzung
import AustrianLawLean.MarkSchG.Vertreter
import AustrianLawLean.ProdPiratG2020.Kosten

/-!
# Fragen: Privatverkauf, Zoll, Vertreter und Gericht in Markensachen

Fragen von Privatpersonen und kleinen Betrieben zum Markenschutzgesetz 1970 und zur Zollbeschlagnahme (Produktpirateriegesetz 2020).
Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/` und `ProdPiratG2020/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MarkeVerletzungPraxis

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MarkSchG.Verletzung AustrianLawLean.MarkSchG.Durchsetzung AustrianLawLean.MarkSchG.Vertreter
  AustrianLawLean.ProdPiratG2020.Kosten

private def privat : Benutzung :=
  { geschaeftlichInland := false, zeichen := .gleich, waren := .gleich, verwechslungsgefahr := .ja }

/-- **Frage:** Ist es in Österreich eine Markenverletzung, wenn ich privat etwas Gebrauchtes mit fremder Marke verkaufe? **Antwort:** Nein, wenn Sie
    wirklich nur privat verkaufen: Das Verbotsrecht des Inhabers erfasst nur die Benutzung im geschäftlichen Verkehr (§ 10 Abs 1 MSchG). Wo
    privates Verkaufen aufhört und geschäftliches beginnt, ist hier nicht gerechnet. Verkaufen Sie häufig oder mit Gewinnabsicht, fragen Sie
    nach. -/
theorem frage_privat_verkaufen :
    hatVerbotsrecht privat = .nein ∧ verbot privat = .keinVerbotNachDiesenTatbestaenden ∧
    hatVerbotsrecht { privat with geschaeftlichInland := true } = .ja := by decide

/-- **Frage:** Die Zollbehörde in Österreich hält mein Paket wegen Fälschungsverdachts zurück. Gilt es als Zustimmung zur Vernichtung, wenn ich nicht
    antworte? **Antwort:** Ja, wenn nach Ablauf der Frist weder Sie noch der andere Beteiligte zugestimmt oder fristgerecht widersprochen haben
    (§ 3 Produktpirateriegesetz 2020). Die Frist beträgt zehn Arbeitstage ab der Mitteilung, bei verderblichen Waren außerhalb einer
    Kleinsendung drei (Art 23 und 26 der Verordnung (EU) Nr. 608/2013). Wollen Sie die Vernichtung nicht, widersprechen Sie rechtzeitig. -/
theorem frage_zoll_schweigen :
    vernichtungFiktion true true false false = .einverstanden ∧ vernichtungFiktion true false false false = .fristLaeuft ∧
    vernichtungFiktion true true false true = .nichtFiktiv ∧ widerspruchsfristArbeitstage (.allgemein false) = 10 ∧
    widerspruchsfristArbeitstage .kleinsendung = 10 ∧ widerspruchsfristArbeitstage (.allgemein true) = 3 := by decide

/-- **Frage:** Brauche ich für eine Markenanmeldung beim Österreichischen Patentamt einen Vertreter, wenn ich in Österreich wohne? **Antwort:**
    Nein, § 61 Abs 4 MSchG verlangt einen Vertreter nur von Personen, die im Europäischen Wirtschaftsraum und in der Schweiz weder Wohnsitz noch
    Niederlassung haben. Haben Sie dort keines von beiden, brauchen Sie einen, vor der Nichtigkeitsabteilung einen Rechtsanwalt, Patentanwalt oder Notar. -/
theorem frage_anmeldung_vertreter :
    vertreterNoetig true .patentamt = .keiner ∧ vertreterNoetig false .patentamt = .vertreter ∧
    vertreterNoetig false .nichtigkeitsabteilung = .freierBeruf := by decide

/-- **Frage:** Wird in Österreich wegen einer Markenverletzung beim Handelsgericht Wien geklagt? **Antwort:** Ja, für Klagen und einstweilige
    Verfügungen nach dem Markenschutzgesetz ist ausschließlich das Handelsgericht Wien zuständig (§ 56a MSchG; für Klagen ab 2014). -/
theorem frage_welches_gericht :
    handelsgerichtWien ⟨2027, 1, 4⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.MarkeVerletzungPraxis
