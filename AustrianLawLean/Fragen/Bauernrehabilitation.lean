import AustrianLawLean.BSVG.PvRehabilitation
import AustrianLawLean.BSVG.PvGesundheitsvorsorge

/-!
# Fragen: Rehabilitation und Kur für Bäuerinnen und Bauern (BSVG)

Beispielfragen an die Module `BSVG/PvRehabilitation.lean` und `BSVG/PvGesundheitsvorsorge.lean`. Wo der Text schweigt, ist die
Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernrehabilitation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Anspruch -/

/-- **Frage:** Sie sind als Bäuerin in Österreich pensionsversichert und können Ihren Hof wegen eines Rückenleidens nicht mehr wie bisher führen. Haben Sie Anspruch auf eine berufliche Rehabilitation?
    **Antwort:** Ja, wenn Sie versichert sind und wegen Ihrer Gesundheit die Erwerbsunfähigkeitspension schon erfüllen, wahrscheinlich erfüllen oder bald erfüllen werden (§ 122 BSVG). Medizinische und andere Maßnahmen dagegen gewährt der Versicherungsträger nach pflichtgemäßem Ermessen (§ 150a BSVG). Dafür muss Ihre Arbeitskraft durch die Beeinträchtigung herabgesunken sein. -/
theorem frage_bauern_reha_anspruch :
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .versichert .beruflich ja
      (PvErwerbsunfaehigkeit.rehaAnspruch ⟨2027, 1, 1⟩ true ja) = ja ∧
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .versichert .klinik ja (PvErwerbsunfaehigkeit.rehaAnspruch ⟨2027, 1, 1⟩ true ja) = offen ∧
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .versichert .klinik nein ja = nein := by decide +kernel

/-- **Frage:** Sie bekommen in Österreich schon die Alterspension der Bauern. Können Sie noch eine Rehabilitation bekommen?
    **Antwort:** Ja, aber nur eine medizinische, also in einer Rehabilitationsklinik oder ambulant (§ 150 Abs 1 BSVG). Berufliche Maßnahmen gibt es für Sie nicht. Ob Sie die Rehabilitation bekommen, entscheidet der Versicherungsträger nach pflichtgemäßem Ermessen. Diese Regel gilt seit dem 30. Juli 2026. -/
theorem frage_bauern_reha_alterspension :
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .alterspension .klinik nein nein = offen ∧
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .alterspension .ambulant nein nein = offen ∧
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .alterspension .beruflich ja ja = nein ∧
    PvRehabilitation.aufgabenbereich ⟨2026, 7, 30⟩ .alterspension .klinik nein = ja ∧
    PvRehabilitation.aufgabenbereich ⟨2026, 7, 29⟩ .alterspension .klinik nein = offen := by decide

/-! ## Geld -/

/-- **Frage:** Sie sind in Österreich bäuerlich pensionsversichert und beginnen am 1. Jänner 2027 eine medizinische Rehabilitation. Ab wann bekommen Sie Übergangsgeld?
    **Antwort:** Erst ab der neunten Woche, hier ab dem 26. Februar 2027 (§ 156 Abs 1 BSVG). Bei einer Ausbildung gebührt es von Anfang an, bei beruflichen Maßnahmen nach § 122 ab dem Pensionsstichtag. Die Höhe richtet sich nach der Erwerbsunfähigkeitspension, mindestens nach dem Ausgleichszulagen-Richtsatz; Erwerbseinkommen und Arbeitslosengeld werden abgezogen. -/
theorem frage_bauern_reha_uebergangsgeld :
    PvRehabilitation.uebergangsgeldDemGrunde .medizinisch true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 25⟩ = nein ∧
    PvRehabilitation.uebergangsgeldDemGrunde .medizinisch true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩ = ja ∧
    PvRehabilitation.uebergangsgeld .ausbildung true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 50000 false 0 135157 0 0 0
      = some 13515700 ∧
    PvRehabilitation.uebergangsgeld .ausbildung true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 150000 false 0 135157 20000 10000 0
      = some 12000000 := by decide +kernel

/-- **Frage:** Sie führen in Österreich einen Hof und fahren auf Kosten der Pensionsversicherung zur Kur. Was zahlen Sie dazu, und bekommen Sie Geld für diese Zeit?
    **Antwort:** Sie zahlen 2027 je Tag 11,57, 19,83 oder 28,11 Euro, je nach Einkommen, bei einem bloßen Zuschuss zur Kur nichts (§ 161 Abs 5 BSVG). Ob nach 28 Tagen im Jahr noch etwas anfällt, ist offen. Familiengeld (1,96 Euro am Tag, für Angehörige in Österreich mit geringem Einkommen) oder Taggeld (0,87 Euro) gibt es nur, wenn Ihre eigene Arbeit bis zur Kur für den Betrieb nötig war. Für das Taggeld muss außerdem ein Anspruch auf Krankengeld weggefallen sein. -/
theorem frage_bauern_reha_kur :
    PvGesundheitsvorsorge.zuzahlung 2027 100000 0 1 false false = some 1157 ∧
    PvGesundheitsvorsorge.zuzahlung 2027 200000 0 1 false false = some 1983 ∧
    PvGesundheitsvorsorge.zuzahlung 2027 300000 0 1 false false = some 2811 ∧
    PvGesundheitsvorsorge.zuzahlung 2027 300000 0 1 true false = some 0 ∧
    PvGesundheitsvorsorge.zuzahlung 2027 100000 20 9 false false = none ∧
    PvGesundheitsvorsorge.unterbringungsgeld true true true ja true false false false = .familiengeld ∧
    PvGesundheitsvorsorge.unterbringungsgeld true true false ja false false false false = .keines ∧
    PvGesundheitsvorsorge.unterbringungsgeld true true true nein false false false false = .keines ∧
    PvGesundheitsvorsorge.tagessatz .familiengeld = some 196 ∧ PvGesundheitsvorsorge.tagessatz .taggeld = some 87 := by
  decide +kernel

/-! ## Angehörige und Mitwirkung -/

/-- **Frage:** Bekommen in Österreich auch die Angehörigen einer Bäuerin Rehabilitation, etwa ein Kind mit Behinderung?
    **Antwort:** Das kann sein: Der Versicherungsträger kann eine Klinik-Rehabilitation oder soziale Maßnahmen gewähren, und er berücksichtigt dabei, wie ausgelastet seine Einrichtungen sind (§ 150a Abs 2 BSVG). Voraussetzung ist, dass ohne die Maßnahme dem Versicherten Auslagen entstünden, die seine wirtschaftlichen Verhältnisse übersteigen. Berufliche Maßnahmen gibt es für Angehörige nach dieser Regel nicht. -/
theorem frage_bauern_reha_angehoerige :
    PvRehabilitation.angehoerigenReha .klinik ja ja = offen ∧ PvRehabilitation.angehoerigenReha .klinik ja nein = nein ∧
    PvRehabilitation.angehoerigenReha .beruflich ja ja = nein ∧ PvRehabilitation.angehoerigenReha .klinik nein ja = nein := by decide

/-- **Frage:** Was passiert in Österreich, wenn Sie als versicherter Bauer eine Rehabilitation abbrechen oder nicht mitmachen?
    **Antwort:** Wenn Ihnen die Maßnahme zumutbar ist, werden das Übergangsgeld und allfällige Zuschüsse und Zulagen versagt (§ 159 BSVG). Zumutbar ist sie je nach Dauer und Umfang Ihrer Ausbildung und Ihrer bisherigen Tätigkeit. Ist sie nicht zumutbar, wird nichts versagt. -/
theorem frage_bauern_reha_ablehnen :
    PvRehabilitation.versagung ja ja = ja ∧ PvRehabilitation.versagung ja nein = nein ∧
    PvRehabilitation.versagung nein ja = nein ∧ PvRehabilitation.versagung ja offen = offen := by decide

end AustrianLawLean.Fragen.Bauernrehabilitation
