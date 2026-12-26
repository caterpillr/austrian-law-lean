import AustrianLawLean.KOVG.Krankenversicherung
import AustrianLawLean.KOVG.Auszahlung
import AustrianLawLean.KOVG.Verfahren

/-!
# Fragen: Kriegsopferversorgung, Versicherung, Auszahlung und Verfahren

Beispielfragen an die Module `KOVG/Krankenversicherung.lean`,
`KOVG/Auszahlung.lean` und `KOVG/Verfahren.lean`. Die Antworten gelten im Modell nach der Fassung vom 26. Dezember 2026
(Annahmen und Lesarten im Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KriegsopferVerfahren

open AustrianLawLean.KOVG AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich beziehe als Witwe eine Rente nach dem KOVG.
Bin ich trotzdem in der Versicherung der Kriegshinterbliebenen, wenn ich schon über meinen Beruf krankenversichert bin?
**Antwort:** Nein. Wer auf Grund anderer Vorschriften bei einem Krankenversicherungsträger versichert ist, ist von der
Versicherung der Kriegshinterbliebenen ausgenommen (§ 70 KOVG). -/
theorem frage_doppelt_versichert :
    Krankenversicherung.versicherung ⟨2026, 1, 1⟩ .witwe true = some .keine := by decide

/-- **Frage:** Wir sind zwei versicherte Hinterbliebene in einem Haushalt. Zahlt jeder den Beitrag?
**Antwort:** Nein. Gehören mehrere Versicherte einem Haushalt an, leistet nur der Hauptversicherte den Beitrag (§ 74 Abs 1
KOVG). -/
theorem frage_zwei_im_haushalt :
    Krankenversicherung.beitragPflichtTausendstelCent ⟨2026, 1, 1⟩ 100000 false = some 0 := by decide

/-- **Frage:** Ich bin ohne Grund nicht zu einer stationären ärztlichen Untersuchung erschienen und wurde nie auf die Folgen hingewiesen.
Darf die Rente eingestellt werden?
**Antwort:** Nein. § 62 KOVG verlangt, dass auf die Folgen nachweislich aufmerksam gemacht wurde. -/
theorem frage_ohne_belehrung :
    Auszahlung.darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .nein, false, .ja, .ja⟩ = some .nein := by decide

/-- **Frage:** Bekomme ich im Mai eine Sonderzahlung in voller Höhe meiner Rente samt Kleider- und Wäschepauschale?
**Antwort:** Nein. Am 1. Mai und 1. Oktober wird die Rente ein zweites Mal gezahlt, aber ohne das Kleider- und
Wäschepauschale (§ 109 KOVG). -/
theorem frage_sonderzahlung :
    Auszahlung.sonderzahlungCent ⟨2026, 5, 1⟩ true false 80000 2000 = some 80000 := by decide

/-- **Frage:** Mein Bescheid wurde mir am 6. März 2026 zugestellt. Ist meine Beschwerde vom 18. April noch rechtzeitig?
**Antwort:** Nein. Die sechs Wochen enden am Freitag, dem 17. April 2026 (§ 93 Abs 3 KOVG). -/
theorem frage_beschwerde_frist :
    Verfahren.fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 18⟩ .beschwerde false = some .nein := by decide +kernel

/-- **Frage:** Ein Bescheid wird nach Jahren von Amts wegen zu meinen Gunsten abgeändert. Bekomme ich alles ab der
Fälligkeit nachgezahlt?
**Antwort:** Nein, höchstens für drei Jahre vor dem neuen Bescheid; gerechnet von der Erlassung dieses Bescheides (§ 86 Abs 4 KOVG). -/
theorem frage_nachzahlung :
    Verfahren.nachzahlungAb ⟨2015, 1, 1⟩ ⟨2026, 5, 10⟩ = some ⟨2023, 5, 10⟩ := by decide

end AustrianLawLean.Fragen.KriegsopferVerfahren
