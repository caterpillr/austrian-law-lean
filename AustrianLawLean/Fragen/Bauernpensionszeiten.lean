import AustrianLawLean.BSVG.PvZeiten
import AustrianLawLean.BSVG.PvWartezeit
import AustrianLawLean.BSVG.PvErstattung
import AustrianLawLean.BSVG.PvKinder

/-!
# Fragen: Pensionszeiten der Bäuerinnen und Bauern (BSVG §§ 102 bis 119)

Beispielfragen an die Module `BSVG/PvZeiten.lean`, `BSVG/PvWartezeit.lean`, `BSVG/PvErstattung.lean` und
`BSVG/PvKinder.lean`, Stand 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernpensionszeiten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Welche Zeiten zählen -/

/-- **Frage:** Ich habe in Österreich als Bäuerin Beiträge für die Pension nicht bezahlt. Zählt die Zeit trotzdem?
    **Antwort:** Nein. Eine Zeit der Pflichtversicherung zählt als Beitragszeit nur, wenn die Beiträge wirksam bezahlt sind
    (§ 106 Abs 1 Z 1 BSVG). Bei Zahlung nur mit der Quote eines Zahlungsplans ist offen, welche Monate zählen. -/
theorem frage_bauern_unbezahlte_beitraege :
    PvZeiten.beitragszeit (.erwerb true nein false) = nein ∧ PvZeiten.beitragszeit (.erwerb true ja false) = ja ∧
    PvZeiten.beitragszeit (.erwerb true ja true) = offen := by decide

/-- **Frage:** Mein Pensionsstichtag in Österreich ist der 1. März 2027. Kann ich für den März noch freiwillig zahlen?
    **Antwort:** Nein, für die Leistung aus diesem Versicherungsfall nicht. Nach dem Stichtag wirkt ein freiwilliger
    Beitrag nur für den Februar, außer eine Ausnahme des Gesetzes greift (§ 109 BSVG). -/
theorem frage_freiwillig_nach_stichtag :
    PvZeiten.beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.freiwillig false) none = ja ∧
    PvZeiten.beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.freiwillig true) none = nein := by decide +kernel

/-! ## Wartezeit -/

/-- **Frage:** Ich habe in Österreich den Hof übergeben und bin 60. Schadet die Zeit danach ohne Versicherung meiner Wartezeit?
    **Antwort:** Nein, wenn Sie in keiner Pensionsversicherung pflichtversichert sind und überwiegend von den Leistungen aus
    der Übergabe leben. Dann ist die Zeit neutral und verlängert den Zeitraum, in dem Ihre Monate liegen müssen. Das gilt
    bei Männern zwischen 55 und 65, bei Frauen zwischen 50 und 60 (§§ 111 Abs 5 und 112 Z 3 BSVG). -/
theorem frage_uebergabe_neutral :
    PvWartezeit.neutral ⟨2000, 1, 1⟩ (.uebergabe true false 60 false ja) false = ja ∧
    PvWartezeit.neutral ⟨2000, 1, 1⟩ (.uebergabe true false 60 true ja) false = nein ∧
    PvWartezeit.neutral ⟨2000, 1, 1⟩ (.uebergabe true true 60 false ja) false = nein := by decide

/-- **Frage:** Wie viele Versicherungsmonate brauche ich in Österreich für die Erwerbsunfähigkeitspension der Bauern?
    **Antwort:** Vor 50 sind es 60 Monate, danach je Lebensmonat ein Monat mehr, höchstens 180 (§ 111 Abs 3 BSVG). Diese
    Monate müssen in einem Zeitraum vor dem Stichtag liegen, und bei Arbeitsunfall, Berufskrankheit oder Dienstbeschädigung
    kann die Wartezeit entfallen. -/
theorem frage_wartezeit_erwerbsunfaehig :
    PvWartezeit.mindestmonate .erwerbsunfaehigkeit 599 = 60 ∧ PvWartezeit.mindestmonate .erwerbsunfaehigkeit 612 = 72 ∧
    PvWartezeit.mindestmonate .erwerbsunfaehigkeit 800 = 180 := by decide

/-! ## Erstattung und Kinder -/

/-- **Frage:** Ich bin in Österreich nur als Bäuerin versichert, aber mit mehreren Tätigkeiten über der Höchstgrenze. Bekomme
    ich Beiträge zurück?
    **Antwort:** Ja. Erstattet werden die Beiträge auf den Betrag über der Grenze in der Höhe, in der Sie sie selbst tragen
    (§ 118b BSVG). Die Grenze ist die Summe der monatlichen Höchstbeitragsgrundlagen Ihrer Beitragsmonate; gilt für Sie das
    Allgemeine Pensionsgesetz und waren Sie ganzjährig versichert, ist es dessen Jahresbetrag. -/
theorem frage_erstattung_nur_bauern :
    PvErstattung.ueberschreitung .nurBsvg false false 11000000 (PvErstattung.hoechstSumme2027 12) 0 = some 626000 ∧
    PvErstattung.erstattungHundertstelCent 0 0 1000 = 100000 ∧
    PvErstattung.ueberschreitung .nurBsvg true true 11000000 (PvErstattung.hoechstSumme2027 12) 10000000 = some 1000000 := by
  decide

/-- **Frage:** Mein Enkel lebt bei mir in Österreich. Gilt er in meiner Bauernpensionsversicherung als Kind?
    **Antwort:** Nur, wenn er ständig in Hausgemeinschaft mit Ihnen lebt, Ihnen gegenüber unterhaltsberechtigt ist und Sie beide
    im Inland wohnen (§ 119 Abs 1 BSVG). Über 18 braucht es außerdem Ausbildung, Freiwilligendienst oder Erwerbsunfähigkeit. -/
theorem frage_enkel_kind :
    PvKinder.istKind .enkel ja ja ja (ASVG.Kindeseigenschaft.ohneGrund 10) nein = ja ∧
    PvKinder.istKind .enkel ja nein ja (ASVG.Kindeseigenschaft.ohneGrund 10) nein = nein := by decide

end AustrianLawLean.Fragen.Bauernpensionszeiten
