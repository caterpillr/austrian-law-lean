import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EO.Unterhaltsexekution
import AustrianLawLean.IO.Schuldenregulierung
import AustrianLawLean.IO.Abschoepfung
import AustrianLawLean.VKrG.Verbraucherkredit

/-!
# Fragen: Schulden, Pfändung und Privatkonkurs

Beispielfragen an die Module von AP 14. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schulden

/-! ## Lohnpfändung -/

open EO.Existenzminimum in
/-- **Frage:** Ich verdiene netto 2 400 Euro im Monat, bekomme 13. und 14. Gehalt und zahle für zwei Kinder
    Unterhalt. Darf die Bank, bei der ich einen Kredit habe, mehr als 300 Euro im Monat von meinem
    Gehalt pfänden (Richtsatz 2026: 1 308,39 Euro)?
    **Antwort:** Nein, im Modell sind 285 Euro pfändbar, 2 115 Euro bleiben unpfändbar. -/
theorem frage_gehalt_pfaendbar :
    pfaendbar .monat richtsatz2026 true 2 240000 = 28500 ∧
    pfaendbar .monat richtsatz2026 true 2 240000 ≤ 30000 := by
  decide

open EO.Existenzminimum in
/-- **Frage:** Wird auch mein 13. oder 14. Gehalt von 2 000 Euro netto gepfändet, wenn ich zwei Kindern
    Unterhalt zahle?
    **Antwort:** Ja, aber nicht voll: Nach § 290b EO hat jede Sonderzahlung einen eigenen Freibetrag, im
    Modell sind von 2 000 Euro 85 Euro pfändbar. -/
theorem frage_sonderzahlung :
    0 < pfaendbarSonderzahlung richtsatz2026 2 200000 ∧
    pfaendbarSonderzahlung richtsatz2026 2 200000 = 8500 := by
  decide

open EO.Existenzminimum EO.Unterhaltsexekution in
/-- **Frage:** Kann mein Kind, das seinen Unterhalt exekutiert, bei meinem Nettogehalt von 2 400 Euro
    (zwei Unterhaltspflichten) mehr pfänden als die Bank?
    **Antwort:** Ja, bei der Exekution wegen Unterhalt bleiben mir nur 75 % des Freibetrags, im Modell sind
    973,95 Euro statt 285 Euro pfändbar. -/
theorem frage_kind_pfaendet_mehr :
    pfaendbar .monat richtsatz2026 true 2 240000 < pfaendbar291b .monat richtsatz2026 true 2 1 240000 ∧
    pfaendbar291b .monat richtsatz2026 true 2 1 240000 = 97395 := by
  decide

/-! ## Privatkonkurs -/

open IO.Abschoepfung in
/-- **Frage:** Dauert die Abtretung des pfändbaren Einkommens im Abschöpfungsverfahren mit Tilgungsplan
    drei Jahre und mit Abschöpfungsplan fünf Jahre?
    **Antwort:** Ja, nach § 199 Abs 2 IO: drei Jahre beim Tilgungsplan, fünf Jahre beim Abschöpfungsplan, ab
    Rechtskraft des Einleitungsbeschlusses; danach die Restschuldbefreiung. -/
theorem frage_privatkonkurs_dauer :
    Plan.laufzeitJahre .tilgungsplan = 3 ∧ Plan.laufzeitJahre .abschoepfungsplan = 5 ∧
    restschuldbefreiung .tilgungsplan 3 false false = true := by
  decide

/-! ## Verbraucherkredit -/

open VKrG.Verbraucherkredit in
/-- **Frage:** Kann ich zehn Tage nach Vertragsabschluss von einem Verbraucherkredit zurücktreten, wenn
    ich die Vertragsbedingungen und Informationen am Abschlusstag bekommen habe?
    **Antwort:** Ja, nach § 25 VKrG 2026 innerhalb von vierzehn Tagen ab Vertragsabschluss ohne Angabe von
    Gründen; es zählt der Tag, an dem die Erklärung abgesandt wird. -/
theorem frage_kredit_ruecktritt :
    rechtzeitig { abschlusstag := 0, infoTag := some 0, absendetag := 10 } = true := by
  decide

open VKrG.Verbraucherkredit in
/-- **Frage:** Darf die Bank eine Entschädigung verlangen, wenn ich einen Kredit mit festem Zinssatz und
    zwei Jahren Restlaufzeit vorzeitig mit 8 000 Euro zurückzahle?
    **Antwort:** Nein, bis zu 10 000 Euro innerhalb von zwölf Monaten darf keine Entschädigung verlangt
    werden (§ 29 Abs 3 Z 3 VKrG 2026). -/
theorem frage_vorzeitige_rueckzahlung :
    hoechstEntschaedigung { betragCent := 800_000, restMonate := 24, restzinsenCent := 150_000 } = 0 := by
  decide

end AustrianLawLean.Fragen.Schulden
