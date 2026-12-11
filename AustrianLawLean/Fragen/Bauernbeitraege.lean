import AustrianLawLean.BSVG.Beitragsgrundlage
import AustrianLawLean.BSVG.Beitrag

/-!
# Fragen: Beiträge der Bäuerinnen und Bauern

Beispielfragen an `BSVG.Beitragsgrundlage` und `BSVG.Beitrag` (Betriebsführer mit festgestelltem Einheitswert, ohne
Beitragsgrundlagenoption, Hundertsätze und Beträge 2026). Die Antworten gelten im Modell (siehe Dateikopf der Module;
die Stufen des Hundertsatzes und die Rundung sind dort als Lesart und Annahme ausgewiesen), Stand 11. 12. 2026. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernbeitraege

/-! ## Einheitswert und Beitragsgrundlage -/

open BSVG.Beitragsgrundlage in
/-- **Frage:** Unser Hof hat einen Einheitswert von 2 050 Euro. Zahlen wir 2026 Kranken- und Pensionsversicherung aus
    der Mindestbeitragsgrundlage?
    **Antwort:** Ja: Unter 2 100 Euro Einheitswert liegt der Versicherungswert 2026 unter 551,10 Euro, und es gilt die
    Mindestbeitragsgrundlage (§ 23 Abs 10 lit a sublit aa BSVG). Ab 2 100 Euro liegt die Beitragsgrundlage darüber.
    In der Unfallversicherung ohne Option reicht die Mindestgrundlage (1 091,21 Euro) bis unter 4 100 Euro Einheitswert. -/
theorem frage_mindest_2050 :
    bgl hundertsaetze2026 2050 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = mindestKvPv2026 ∧
    mindestKvPv2026 < bgl hundertsaetze2026 2100 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 ∧
    bgl hundertsaetze2026 4050 mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = mindestUv2026 :=
  ⟨(mindest_genau 2050).1 (by decide), (mindest_genau 2100).2 (by decide), ((uv_mindest_genau 4050).1 (by decide)).1⟩

open BSVG.Beitragsgrundlage in
/-- **Frage:** Der Einheitswert unseres Hofes steigt um 100 Euro. Steigt der monatliche Versicherungswert 2026 (aus dem die
    Beitragsgrundlage in der Kranken- und Pensionsversicherung folgt) stärker, wenn der Einheitswert vorher 6 000 Euro
    war, als wenn er 4 000 Euro war?
    **Antwort:** Ja: Von 6 000 auf 6 100 Euro steigt der Versicherungswert um 29,60 Euro (Hundertsatz der Stufe 5 100
    bis 8 700 Euro), von 4 000 auf 4 100 Euro um 26,63 Euro. Ab 8 700 Euro wird der Schritt kleiner; kein Schritt von
    100 Euro bringt mehr als 29,60 Euro (Lesart der Stufen in § 23 Abs 2 BSVG, siehe Dateikopf). Die Beitragsgrundlage
    selbst steigt nur so weit, wie der Versicherungswert über der Mindest- und unter der Höchstgrundlage liegt. -/
theorem frage_grenzbetrag :
    grenzbetrag hundertsaetze2026 6000 = 2960 ∧ grenzbetrag hundertsaetze2026 4000 = 2663 ∧
    ∀ ew, grenzbetrag hundertsaetze2026 ew ≤ 2960 :=
  ⟨by decide, by decide, fun ew => (grenzbetrag_hoechst_in_stufe2 ew).1⟩

/-! ## Beiträge im Monat -/

open BSVG.Beitrag in
/-- **Frage:** Kann ein Betriebsführer ohne Option und ohne mitversicherte Angehörige 2026 an Beiträgen nach § 24
    Abs 1 und 2 BSVG (Kranken- und Pensionsversicherung) zusammen mehr als 2 000 Euro im Monat zahlen, wenn der Hof nur
    groß genug ist?
    **Antwort:** Nein: Die Beitragsgrundlage ist mit 8 085 Euro gedeckelt (§ 23 Abs 9 lit a BSVG), daraus sind es
    höchstens 1 924,23 Euro (6,8 und 17 Prozent); am anderen Ende mindestens 131,16 Euro. Mit einem Angehörigen kommt
    der Zusatzbeitrag nach § 24b BSVG dazu (3,4 Prozent, an der Höchstgrenze 274,89 Euro, nicht modelliert), dann
    kann es mehr sein. -/
theorem frage_hoechstens :
    ∀ ew, selbst pvSelbst2026 (BSVG.Beitragsgrundlage.bgl BSVG.Beitragsgrundlage.hundertsaetze2026 ew
      BSVG.Beitragsgrundlage.mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026) < 200000 :=
  fun ew => Nat.lt_of_le_of_lt (eigenleistung2026_grenzen ew).2.1 (by decide)

open BSVG.Beitrag in
/-- **Frage:** Ich bin Bäuerin, habe das Regelpensionsalter erreicht, beziehe meine Alterspension und führe den Betrieb
    2027 weiter (Beitragsgrundlage 4 000 Euro). Zahle ich nach dem Gesetzesbeschluss des Nationalrates vom 10. Dezember
    2026 mehr Pensionsbeitrag selbst als nach dem Wortlaut, der heute im RIS steht?
    **Antwort:** Ja: nach dem Wortlaut im RIS 9,36 Prozent, 374,40 Euro im Monat (§ 24 Abs 6 Z 2 BSVG ab 1. Jänner
    2027), nach dem Beschluss (815 d.B. XXVIII. GP) 9,58 Prozent, 383,20 Euro; dafür decken die beiden Teile dann den
    vollen Eigenanteil von 17,4 Prozent. Ob und wann der Beschluss kundgemacht wird, ist am 11. 12. 2026 offen. -/
theorem frage_aufschub_beschluss :
    (pvPerson2027 true 400000).selbst = 37440 ∧ (pvPerson2027Beschluss true 400000).selbst = 38320 ∧
    (pvPerson2027 true 400000).selbst < (pvPerson2027Beschluss true 400000).selbst := by
  decide

end AustrianLawLean.Fragen.Bauernbeitraege
