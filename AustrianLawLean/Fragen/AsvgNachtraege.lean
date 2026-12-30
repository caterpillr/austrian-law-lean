import AustrianLawLean.ASVG.NachtraegeNovellen
import AustrianLawLean.ASVG.RueckerwerbErstattung17

/-!
# Fragen: Alte Ansprüche aus der Sozialversicherung nachholen

Beispielfragen an die Module `ASVG/NachtraegeNovellen.lean` und `ASVG/RueckerwerbErstattung17.lean` (Übergangsartikel des ASVG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AsvgNachtraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-- **Frage:** Sie litten am 1. Jänner 1977 an einer Krankheit, die erst damals in Österreich als Berufskrankheit anerkannt wurde, und haben nie einen Antrag gestellt. Ist es heute zu spät?
    **Antwort:** Nein. Die Leistung aus der Unfallversicherung beginnt dann erst mit dem Monatsersten nach dem Antrag (Art. VI Abs 26 BGBl. Nr. 704/1976). Voraussetzung ist unter anderem, dass die Krankheit nach 1955 aufgetreten ist. -/
theorem frage_berufskrankheit_1977 :
    NachtraegeNovellen.beginn .n1977 .berufskrankheit false ja ⟨1975, 5, 1⟩ ⟨2026, 12, 30⟩ = .ab ⟨2027, 1, 1⟩ := by
  decide +kernel

/-- **Frage:** Sie haben sich bei Ihrer Heirat in Österreich die Pensionsbeiträge auszahlen lassen. Können Sie die Versicherungszeiten noch zurückkaufen?
    **Antwort:** Ja, als Frau auf Antrag und gegen Rückzahlung des aufgewerteten Betrags, ohne Frist (Art. II Abs 15 BGBl. Nr. 17/1969). Ob das eine schon laufende Pension erhöht, ist offen. Fragen Sie vor der Zahlung beim Versicherungsträger, der erstattet hat. -/
theorem frage_heirat_rueckkauf :
    RueckerwerbErstattung17.rueckerwerbMoeglich ⟨2026, 12, 30⟩ true ja nein true = ja := by
  decide +kernel

/-- **Frage:** Ihr Arbeitsunfall in Österreich war 1985 und geschah, weil Schutzvorschriften grob missachtet wurden. Kann es dafür noch eine Integritätsabgeltung geben?
    **Antwort:** Ja, möglich, wenn Sie wegen des Unfalls Anspruch auf eine Versehrtenrente haben, erheblich und dauernd beeinträchtigt sind und sich Ihr Zustand seither nicht wesentlich gebessert hat (§ 213a ASVG, Art. VI Abs 10 BGBl. Nr. 642/1989). Stellen Sie den Antrag beim Unfallversicherungsträger. Wie hoch die Beeinträchtigung sein muss, legen Richtlinien fest, die hier nicht geprüft sind. -/
theorem frage_integritaet_1985 :
    NachtraegeNovellen.integritaetAltfall ⟨2026, 12, 30⟩ ⟨1985, 6, 1⟩ true ja Integritaetsabgeltung213a.musterfall = some ja := by
  decide +kernel

end AustrianLawLean.Fragen.AsvgNachtraege
