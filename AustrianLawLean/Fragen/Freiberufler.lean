import AustrianLawLean.FSVG.Pflichtversicherung
import AustrianLawLean.FSVG.Beitrag
import AustrianLawLean.FSVG.Einkauf

/-!
# Fragen: Sozialversicherung freiberuflich Selbständiger (FSVG)

Beispielfragen an die Module `FSVG.Pflichtversicherung`, `FSVG.Beitrag` und `FSVG.Einkauf`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Freiberufler

/-! ## Wer ist nach dem FSVG pflichtversichert? -/

open FSVG.Pflichtversicherung in
/-- **Frage:** Ich bin Ärztin, im Landesdienst angestellt mit Anspruch auf Ruhegenuss, und führe nebenbei eine Wahlarztordination
    (freiberuflich). Bin ich nach dem FSVG pensions- und unfallversichert?
    **Antwort:** Nein zur Pensionsversicherung, Ja zur Unfallversicherung. Wer in einem Dienstverhältnis zu einer
    öffentlich-rechtlichen Körperschaft mit Anwartschaft auf Ruhegenuss steht, ist von der Pensionsversicherung nach dem FSVG
    ausgenommen (§ 5 Z 2 FSVG); die Ausnahme nimmt die Unfallversicherung nicht aus (§ 2 Abs 2 FSVG). -/
theorem frage_aerztin_landesdienst :
    pv musterAerztinLandesdienst = .nichtVersichert ∧ uv musterAerztinLandesdienst = .pflichtversichert := by
  decide

open FSVG.Pflichtversicherung in
/-- **Frage:** Ich bin Ziviltechniker (Architekt) und stehe im öffentlichen Dienst mit Pensionsanwartschaft. Bin ich dann wie ein
    Arzt von der Pensionsversicherung nach dem FSVG ausgenommen?
    **Antwort:** Nein. Die Ausnahme des § 5 Z 2 FSVG nennt die Ziviltechniker nicht; der VwGH hat entschieden, dass sie nicht
    ausgenommen sind (VwGH 4. 5. 2017, Ro 2014/08/0060). Eine Apothekerin mit demselben Dienstverhältnis wäre ausgenommen. -/
theorem frage_ziviltechniker_beamter :
    pv { musterApotheker with gruppe := .ziviltechniker, oeffDienst := true } = .pflichtversichert ∧
    pv { musterApotheker with oeffDienst := true } = .nichtVersichert := by
  decide

open FSVG.Pflichtversicherung in
/-- **Frage:** Ich bin Wohnsitzarzt (in der Ärzteliste als Wohnsitzarzt eingetragen). Bin ich nach dem FSVG
    pflichtversichert?
    **Antwort:** Nein, weder in der Pensions- noch in der Unfallversicherung. Wohnsitzärzte sind aus der Pflichtversicherung nach
    dem FSVG ausgenommen (§ 2 Abs 2 Z 1 FSVG, VwGH Ra 2022/08/0069); ob eine andere Pflichtversicherung (etwa nach dem GSVG)
    besteht, sagt das Modell nicht. -/
theorem frage_wohnsitzarzt :
    pv { musterAerztin with wohnsitzarzt := true } = .nichtVersichert ∧
    uv { musterAerztin with wohnsitzarzt := true } = .nichtVersichert := by
  decide

open FSVG.Pflichtversicherung in
/-- **Frage:** Ich bin Gesellschafterin einer Gruppenpraxis; ob meine Tätigkeit „freiberuflich“ ist, ist für mich unklar. Bin ich
    pflichtversichert?
    **Antwort:** Ja, in der Pensions- und in der Unfallversicherung (sofern keine Ausnahme nach § 5 FSVG zutrifft). Eine Tätigkeit im
    Rahmen einer Gruppenpraxis ist nach § 2 Abs 2a Z 1 FSVG ausdrücklich eine freiberufliche Tätigkeit nach Abs 2; ohne diese
    Tätigkeit bliebe die Frage offen. -/
theorem frage_gruppenpraxis :
    pv { musterAerztin with freiberuflich := .offen, abs2a := true } = .pflichtversichert ∧
    uv { musterAerztin with freiberuflich := .offen, abs2a := true } = .pflichtversichert ∧
    pv { musterAerztin with freiberuflich := .offen } = .offen ∧
    uv { musterAerztin with freiberuflich := .offen } = .offen := by
  decide

/-! ## Beitrag -/

open FSVG.Beitrag in
/-- **Frage:** Was zahle ich als Ärztin im Monat an Pensionsversicherungsbeitrag, wenn meine Beitragsgrundlage 2026 die
    Höchstbeitragsgrundlage von 8 085 Euro erreicht, und wie viel mehr als ein gewerblich Selbständiger?
    **Antwort:** 1 617,00 Euro (20 Prozent); ein gewerblich Selbständiger zahlt auf derselben Grundlage 1 495,72 Euro (18,5 Prozent),
    das sind 121,28 Euro weniger. Der Bund trägt nach dem FSVG 226,38 Euro (2,8 Prozent), nach dem GSVG 347,65 Euro (4,3 Prozent)
    (§ 8 FSVG, § 27 Abs 2 GSVG). -/
theorem frage_beitrag_hoechst :
    (teile2026 false GSVG.Beitragsgrundlage.hbgMonat2026).versicherte = 161700 ∧
    (GSVG.Beitrag.pvPerson2026 false GSVG.Beitragsgrundlage.hbgMonat2026).selbst = 149572 ∧
    161700 - 149572 = 12128 ∧
    (teile2026 false GSVG.Beitragsgrundlage.hbgMonat2026).bund = 22638 ∧
    GSVG.Beitrag.beitrag GSVG.Beitragsgrundlage.hbgMonat2026 GSVG.Beitrag.pvBund = 34765 := by
  decide

open FSVG.Beitrag in
/-- **Frage:** Ich war in der Pensionsversicherung ausgenommen, die Ausnahme (Dienstverhältnis mit Pensionsanwartschaft) endet am
    15. Mai 2027. Ab wann bin ich pflichtversichert?
    **Antwort:** Ab dem 1. Juni 2027. Fällt der Wegfall der Ausnahme nach § 5 Z 2 FSVG nicht auf einen Monatsersten, beginnt die
    Pflichtversicherung mit dem folgenden Monatsersten (§ 6 Abs 1 Z 3 FSVG); fiele er auf den 1. Mai, begänne sie am 1. Mai. -/
theorem frage_beginn_wegfall :
    beginnZ3 ⟨2027, 5, 15⟩ = ⟨2027, 6, 1⟩ ∧ beginnZ3 ⟨2027, 5, 1⟩ = ⟨2027, 5, 1⟩ := by
  decide

end AustrianLawLean.Fragen.Freiberufler
