import AustrianLawLean.WFBG.BeitragAllaussagen

/-!
# Fragen: Wohnbauförderungsbeitrag

Beispielfragen an `WFBG/BeitragAllaussagen.lean` (Wohnbauförderungsbeitragsgesetz 2018 und die Tarife der Länder). Die Antworten gelten im
Modell (siehe Dateikopf der Module); die Rundung nach unten ist eine Annahme des Modells. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wohnbaufoerderungsbeitrag

open AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag AustrianLawLean.WFBG.BeitragAllaussagen in
/-- **Frage:** Ich verdiene als Angestellte in Wien mehr als die Höchstbeitragsgrundlage. Steigt mein Wohnbauförderungsbeitrag, wenn ich noch
    mehr verdiene?
    **Antwort:** Nein (Annahmen: Wien, Tarifstand 7. 12. 2026, Höchstbeitragsgrundlage 2026, laufendes Entgelt, Rundung nach unten). Die Bemessungsgrundlage ist mit der Höchstbeitragsgrundlage in der Krankenversicherung begrenzt (§ 2 Abs 1 letzter
    Satz WFBG 2018). Im Modell zahlt man im Monat 2026 ab 6 930 Euro immer 51,97 Euro (Wien); den Betrag des Dienstgebers regelt § 2 Abs 3 (gleiche Höhe), das Modell rechnet nur einen Tarif je Land. -/
theorem frage_hoechstgrenze (laufend : Nat) (h : 693000 ≤ laufend) :
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 laufend) = some 5197 := by
  have := beitrag_ueber_deckel_gleich .wien ASVG.Beitragsgrundlage.hbgTag2026 laufend (by have : ASVG.Beitragsgrundlage.hbgTag2026 = 23100 := rfl; omega)
  rw [this]; rfl

open AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag AustrianLawLean.WFBG.BeitragAllaussagen in
/-- **Frage:** Ich habe zwei Teilzeitstellen mit je 5 000 Euro im Monat. Wird die Bemessungsgrundlage aus 10 000 Euro berechnet?
    **Antwort:** Ja, aus 10 000 Euro: Der Deckel gilt je Dienstverhältnis (§ 2 Abs 1 letzter Satz WFBG 2018), also je 5 000 Euro, die unter der
    Höchstbeitragsgrundlage von 6 930 Euro (2026) liegen. Hätte ein einziges Dienstverhältnis 10 000 Euro gezahlt, wären es nur 6 930 Euro. -/
theorem frage_zwei_stellen :
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 + bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 = 1000000 ∧
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 693000 ∧
    beitrag .wien 1000000 = some 7500 ∧ beitrag .wien 693000 = some 5197 := by
  decide

open AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag AustrianLawLean.WFBG.BeitragAllaussagen in
/-- **Frage:** Zahle ich in Wien auf dieselbe Bemessungsgrundlage mehr Wohnbauförderungsbeitrag als in Tirol?
    **Antwort:** Ja, bei Beträgen ab 2,67 Euro Bemessungsgrundlage in jedem Fall; Wien verlangt 0,75, Tirol 0,5 Prozent. Bei kleinen Beträgen
    kann die Abrundung auf den Cent beide gleich machen (Modellannahme der Rundung): bei 2,00 Euro zahlen beide 1 Cent. Bei 3 000 Euro zahlt
    man in Wien 22,50 Euro, in Tirol 15,00 Euro. -/
theorem frage_wien_tirol :
    beitrag .wien 267 = some 2 ∧ beitrag .tirol 267 = some 1 ∧
    beitrag .wien 200 = some 1 ∧ beitrag .tirol 200 = some 1 ∧
    beitrag .wien 266 = some 1 ∧ beitrag .tirol 266 = some 1 ∧
    beitrag .wien 300000 = some 2250 ∧ beitrag .tirol 300000 = some 1500 := by
  decide

end AustrianLawLean.Fragen.Wohnbaufoerderungsbeitrag
