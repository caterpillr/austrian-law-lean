import AustrianLawLean.StmkFleischUGV.Gebuehren
import AustrianLawLean.StmkFleischUGG.Gesetz
import AustrianLawLean.KrntFleischUG.Gesetz
import AustrianLawLean.KrntFleischUG.Tarif

/-!
# Fragen: Fleischuntersuchungsgebühren in Kärnten und der Steiermark

Beispielfragen an die Module `StmkFleischUGV.Gebuehren` (StFlUGV 2024, Beträge 2026), `StmkFleischUGG.Gesetz` (Steiermärkisches
Fleischuntersuchungsgebührengesetz 2007), `KrntFleischUG.Gesetz` (Kärntner Fleischuntersuchungsgebührengesetz 2015) und
`KrntFleischUG.Tarif` (Kärntner Fleischuntersuchungsgebührenverordnung, Beträge 2026). Stand 31. Dezember 2026. Beträge in Cent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fleischuntersuchung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie führen in der Steiermark einen Schlachtbetrieb und lassen 2026 in einem Schlachtvorgang sieben Einheiten schlachten und das Fleisch untersuchen. Zahlen Sie noch die Pauschale?
    **Antwort:** Nein. Die Pauschale gibt es nur bis sechs Einheiten, darüber wird nach Zeit abgerechnet; setzt der Bund die Gebühr Ihres Betriebs fest, gilt ohnehin seine Verordnung (§ 3 Abs 1 Z 1 StFlUGV 2024, § 2 Abs 1 Stmk. Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_stmk_sieben_einheiten :
    StmkFleischUGV.Gebuehren.pauschaleErgebnis ⟨2026, 3, 3⟩ ⟨7, false, false, false⟩ = .zeitgebuehr ∧
    StmkFleischUGV.Gebuehren.pauschaleErgebnis ⟨2026, 3, 3⟩ ⟨7, false, false, true⟩ = .bundesverordnung := by
  decide

/-- **Frage:** In der Steiermark wird 2026 bei Ihnen höchstens die Hälfte der Tiere der ersten Einheit untersucht, vor und nach der Schlachtung. Zahlen Sie für diese Einheit weniger?
    **Antwort:** Ja. Sie zahlen für die erste Einheit 18,80 statt 37,60 Euro, solange nicht der Bund die Gebühr Ihres Betriebs festsetzt (§ 2 Abs 4 StFlUGV 2024). -/
theorem frage_fleisch_stmk_halbe_erste :
    StmkFleischUGV.Gebuehren.pauschaleErgebnis ⟨2026, 3, 3⟩ ⟨1, true, false, false⟩ = .betrag 1880 := by
  decide

/-- **Frage:** In der Steiermark verlangen Sie 2026 eine Untersuchung an einem Samstag, der kein Feiertag ist, um 10 Uhr. Kostet die Pauschale mehr?
    **Antwort:** Ja, um 50 Prozent: aus 37,60 Euro werden 56,40 Euro. Nachts an Werktagen sowie an Sonn- und Feiertagen sind es 100 Prozent; setzt der Bund die Gebühr Ihres Betriebs fest, gilt seine Verordnung (§ 2 Abs 7 StFlUGV 2024). -/
theorem frage_fleisch_stmk_samstag :
    StmkFleischUGV.Gebuehren.mitZuschlag (StmkFleischUGV.Gebuehren.zuschlagAufVerlangen true .samstagTag) 3760 = 5640 ∧
    StmkFleischUGV.Gebuehren.mitZuschlag (StmkFleischUGV.Gebuehren.zuschlagAufVerlangen true .werktagNacht) 3760 = 7520 ∧
    StmkFleischUGV.Gebuehren.mitZuschlag (StmkFleischUGV.Gebuehren.zuschlagAufVerlangen true .sonnOderFeiertag) 3760 = 7520 := by
  decide

/-- **Frage:** Sie haben in der Steiermark am 10. März 2026 den Gebührenbescheid bekommen. Reicht es, wenn die Zahlung am 10. April eingeht?
    **Antwort:** Ja. Die Gebühr ist einen Monat nach der Zustellung fällig, am 11. April wäre es zu spät (§ 4 Abs 1 Stmk. Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_stmk_faellig :
    StmkFleischUGG.Gesetz.zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja ∧
    StmkFleischUGG.Gesetz.zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** In der Steiermark sind Sie mit zwei monatlichen Gebührenvorschreibungen im Verzug. Darf die Behörde von jedem Betrieb einen Vorschuss verlangen?
    **Antwort:** Nein. Nur von Betrieben nach § 64 Abs 4 LMSVG; von ihnen darf sie ihn in diesem Fall verlangen, muss aber nicht (§ 5a Stmk. Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_stmk_vorschuss :
    StmkFleischUGG.Gesetz.darfVorschussVorschreiben ⟨2026, 3, 1⟩ false .offen 2 = .nein ∧
    StmkFleischUGG.Gesetz.darfVorschussVorschreiben ⟨2026, 3, 1⟩ true .offen 2 = .ja := by
  decide

/-- **Frage:** In Kärnten gehen die Aufzeichnungen zu einer Untersuchung vom 10. März 2026 erst am 16. April an die Abgabenbehörde. Wird noch aus der Ausgleichskasse abgerechnet, wenn niemand die Frist verlängert?
    **Antwort:** Nein. Die Frist endete am 15. April; nur eine Verlängerung der Landesregierung auf Antrag, um höchstens sechs Monate, ändert das (§ 8 Abs 2 und 3 Kärntner Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_ktn_aufzeichnungen :
    KrntFleischUG.Gesetz.abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ .keine = .nein ∧
    KrntFleischUG.Gesetz.abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ (.bewilligtBis ⟨2026, 5, 15⟩) = .ja := by
  decide +kernel

/-- **Frage:** Ihr Kärntner Betrieb nach § 64 Abs 4 LMSVG schuldet Fleischuntersuchungsgebühren, die am 5. Jänner 2026 fällig waren, und hat sie am 6. Mai noch nicht bezahlt. Gibt es die nächste Untersuchung nur gegen Vorschuss?
    **Antwort:** Ja, weil der Rückstand länger als drei Monate dauert. Haben Sie inzwischen bezahlt oder wurde Ihnen die Zahlung gestundet, braucht es keinen Vorschuss (§ 11 Abs 1 Kärntner Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_ktn_vorschuss :
    KrntFleischUG.Gesetz.vorschussVerlangt true true ⟨2026, 1, 5⟩ ⟨2026, 5, 6⟩ = .ja ∧
    KrntFleischUG.Gesetz.vorschussVerlangt true false ⟨2026, 1, 5⟩ ⟨2026, 5, 6⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie haben in Kärnten die Mitteilung über die Fleischuntersuchungsgebühren am 2. März 2026 bekommen und erst am 1. April einen Bescheid beantragt. Gilt die Mitteilung trotzdem als Ihre Abgabenerklärung?
    **Antwort:** Ja. Der Antrag hätte binnen zwei Wochen gestellt werden müssen, hier bis 16. März (§ 12 Abs 1 Kärntner Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_ktn_bescheid :
    KrntFleischUG.Gesetz.istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 1⟩) = .ja := by
  decide +kernel

/-- **Frage:** Droht Ihnen in Kärnten nach dem Fleischuntersuchungsgebührengesetz eine Ersatzfreiheitsstrafe, wenn Sie die Geldstrafe für hinterzogene Gebühren nicht zahlen können?
    **Antwort:** Nein. Nach diesem Gesetz droht eine Geldstrafe bis zu 2.500 Euro, sofern die Tat nicht anderswo strenger bestraft wird, und keine Ersatzfreiheitsstrafe (§ 14 Abs 1 und 3 Kärntner Fleischuntersuchungsgebührengesetz). -/
theorem frage_fleisch_ktn_strafe :
    KrntFleischUG.Gesetz.strafrahmen ⟨2026, 1, 1⟩ = .hoechstens 250000 false := by
  decide

/-- **Frage:** In Kärnten dauert 2026 die Kontrolle in Ihrem Betrieb an einem Tag zwei Stunden. Zahlen Sie dafür mehr als 150,78 Euro?
    **Antwort:** Nein. Je Tag sind für diese Kontrolluntersuchung höchstens 150,78 Euro zu zahlen, sofern nicht der Bund die Gebühr Ihres Betriebs festsetzt (§ 1 Abs 3 Kärntner Fleischuntersuchungsgebührenverordnung). -/
theorem frage_fleisch_ktn_kontrolle :
    KrntFleischUG.Tarif.kontrolle ⟨2026, 3, 1⟩ false 120 = .betrag 15078 := by
  decide

/-- **Frage:** Sie verlangen in Kärnten, dass die Beurteilung Ihres Fleisches überprüft wird, und die Überprüfung bestätigt sie nicht. Müssen Sie die Überprüfung bezahlen?
    **Antwort:** Nein. Dann trägt die Ausgleichskasse die Gebühren (§ 3 Abs 2 Kärntner Fleischuntersuchungsgebührenverordnung). -/
theorem frage_fleisch_ktn_ueberpruefung :
    KrntFleischUG.Tarif.ueberpruefungsGebuehr ⟨2026, 3, 1⟩ false 60 60 5000 100 = .betrag 0 := by
  decide

end AustrianLawLean.Fragen.Fleischuntersuchung
