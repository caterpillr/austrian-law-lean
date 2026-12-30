import AustrianLawLean.ASVG.Sozialhilfeersatz324
import AustrianLawLean.ASVG.Legalzession332
import AustrianLawLean.ASVG.DienstgeberRegress334

/-!
# Fragen: Pension im Pflegeheim und Regress nach einer Verletzung

Beispielfragen an `ASVG/Sozialhilfeersatz324.lean` (§§ 324 und 105 Abs 2 ASVG), `ASVG/Legalzession332.lean` (§§ 332 und 336) und
`ASVG/DienstgeberRegress334.lean` (§§ 334 und 335). Die Antworten gelten im Modell (siehe Dateikopf der Module), für Österreich.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PensionImHeimUndRegress

open AustrianLawLean.ASVG
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Pension im Heim -/

/-- **Frage:** Sie ziehen in Österreich ins Pflegeheim, und das Land zahlt mit. Wie viel von Ihrer Pension bleibt Ihnen?
    **Antwort:** Mindestens ein Fünftel geht nicht auf die Sozialhilfe über. Auf sie gehen höchstens 80 Prozent über, nie mehr als die Kosten der Verpflegung (§ 324 Abs 3 ASVG). Müssen Sie für den Unterhalt eines Angehörigen sorgen, sind es höchstens 50 Prozent, je weiterem um 10 Prozentpunkte weniger. Nach dem Recht Ihres Bundeslandes können weitere Beiträge aus Ihrem Einkommen dazukommen. Für das Pflegegeld gilt eine eigene Regel. -/
theorem frage_heim_rest (l : Sozialhilfeersatz324.Lesart) (pension kosten : Nat) (a : List (Nat × Nat)) (richtsatz : Nat) :
    pension - pension * 80 / 100 ≤ Sozialhilfeersatz324.restPension l pension kosten a richtsatz ∧
    Sozialhilfeersatz324.restPension .grenze 150000 300000 [] 0 = 30000 ∧
    Sozialhilfeersatz324.restPension .grenze 150000 300000 [(75000, 90000)] 130000 = 75000 ∧
    Sozialhilfeersatz324.grenzeProzent 2 = 40 ∧
    Sozialhilfeersatz324.uebergang324 l pension kosten a richtsatz ≤ kosten :=
  ⟨Sozialhilfeersatz324.rest_mindestens_ein_fuenftel l pension kosten a richtsatz, by decide, by decide,
    by decide, Sozialhilfeersatz324.uebergang_hoechstens_kosten l pension kosten a richtsatz⟩

/-- **Frage:** Bekommen Sie in einem österreichischen Pflegeheim noch die 13. und 14. Pension, wenn ein Teil Ihrer Pension an die Sozialhilfe geht?
    **Antwort:** Nur, wenn sie ungeschmälert bei Ihnen ankommen. Die Versicherung zahlt sie in diesem Fall sonst nicht aus (§ 105 Abs 2 ASVG). Fragen Sie im Heim und bei der Sozialhilfestelle nach, ob Sie die Zahlungen behalten. -/
theorem frage_heim_sonderzahlung (s : Nat) :
    Sozialhilfeersatz324.sonderzahlungImHeim s true = s ∧ Sozialhilfeersatz324.sonderzahlungImHeim s false = 0 :=
  Sozialhilfeersatz324.sonderzahlung_bleibt_im_heim s

/-! ## Verletzung durch einen anderen -/

/-- **Frage:** Jemand hat Sie in Österreich verletzt. Holt sich die Krankenkasse das Geld beim Schädiger, und was bleibt Ihnen?
    **Antwort:** Ja, soweit Sie vom Schädiger Ersatz verlangen können und die Versicherung leisten muss (§ 332 Abs 1 ASVG). Beim Arbeitskollegen und beim Dienstgeber gelten Grenzen (§§ 332 und 333 ASVG). Haben Sie Mitschuld, bekommt die Versicherung ihre Leistungen zuerst aus dem gekürzten Ersatz. Das Schmerzengeld bleibt Ihnen. -/
theorem frage_regress_kasse :
    Legalzession332.uebergang .heilungskosten false (Legalzession332.anspruchNachQuote 1000 1 2) 400 = 400 ∧
    Legalzession332.bleibt .heilungskosten false (Legalzession332.anspruchNachQuote 1000 1 2) 400 = 100 ∧
    Legalzession332.uebergang .heilungskosten true 1000 400 = 0 ∧
    Legalzession332.regressKollege true .leicht false 0 = .ausgeschlossen ∧
    Legalzession332.uebergang .schmerzengeld false 1000 400 = 0 := by decide

/-- **Frage:** Wem gehört das Schmerzengeld, wenn Sie in Österreich verletzt wurden und die Kasse Ihre Behandlung bezahlt?
    **Antwort:** Ihnen. Ansprüche auf Schmerzengeld gehen nicht auf die Versicherung über (§ 332 Abs 1 ASVG). Reicht die Haftpflichtversicherung nicht, geht ein gerichtlich festgestelltes Schmerzengeld den Forderungen der Versicherungsträger vor (§ 336 ASVG). -/
theorem frage_schmerzengeld_kasse (kasse : Bool) (anspruch leistung : Nat) :
    Legalzession332.bleibt .schmerzengeld kasse anspruch leistung = anspruch ∧ Legalzession332.schmerzengeldVorweg 1000 400 = 400 :=
  ⟨(Legalzession332.schmerzengeld_bleibt kasse anspruch leistung).2, by decide⟩

/-- **Frage:** Ihr Chef in Österreich hat aus grober Fahrlässigkeit Ihren Arbeitsunfall verursacht. Haftet er gegenüber der Versicherung, auch wenn Sie mitschuld waren?
    **Antwort:** Ja. Er muss den Trägern der Sozialversicherung alle Leistungen nach dem ASVG ersetzen, außer der Integritätsabgeltung, und Ihre Mitschuld ändert daran nichts (§ 334 ASVG). Ihnen selbst schuldet er bei grober Fahrlässigkeit keinen Schadenersatz, außer etwa bei einem Verkehrsunfall (§ 333 ASVG). -/
theorem frage_chef_grob (q1 q2 : Nat) (l : List (DienstgeberRegress334.Leistungsart × Nat)) :
    DienstgeberRegress334.haftet334 true .dienstgeber nein ja = ja ∧
    DienstgeberRegress334.geschuldet334 ja q1 l = DienstgeberRegress334.geschuldet334 ja q2 l ∧
    Dienstgeberhaftung.ergebnis (Dienstgeberhaftung.Fall.mk .koerper true .dienstgeber .grob false .versicherter) 1000 0 0 = .keinErsatz :=
  ⟨rfl, DienstgeberRegress334.mitverschulden_unerheblich ja q1 q2 l, Dienstgeberhaftung.grobe_fahrlaessigkeit_genuegt_nicht _ _ _⟩

/-- **Frage:** Dürfen Sie sich in Österreich mit dem, der Sie verletzt hat, über den Schaden vergleichen, wenn die Versicherung schon leisten muss?
    **Antwort:** Ja, aber unterschreiben Sie nichts, ohne vorher bei Ihrer Sozialversicherung nachzufragen. Nach der Rechtsprechung geht Ihr Anspruch schon mit dem Unfall auf sie über, soweit sie leisten muss. Wusste der Schädiger, dass Sie sozialversichert sind, wirkt der Vergleich nicht gegen die Versicherung. Wusste er es nicht, kann die Versicherung das an Sie Gezahlte auf Ihre Leistungen anrechnen (§ 332 Abs 2 ASVG). -/
theorem frage_vergleich :
    Legalzession332.vergleichWirktGegenVersicherung true = nein ∧ Legalzession332.vergleichWirktGegenVersicherung false = offen ∧
    Legalzession332.anspruchNachAnrechnung 500 300 1000 true = 200 := by decide

end AustrianLawLean.Fragen.PensionImHeimUndRegress
