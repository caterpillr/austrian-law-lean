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
    **Antwort:** Nein. Die Bemessungsgrundlage ist mit der Höchstbeitragsgrundlage in der Krankenversicherung begrenzt (§ 2 Abs 1 letzter
    Satz WFBG 2018). Im Modell zahlt man im Monat 2026 ab 6 930 Euro immer 51,97 Euro (Wien); ein Dienstgeber zahlt denselben Betrag. -/
theorem frage_hoechstgrenze :
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 800000) = some 5197 ∧
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 2000000) = some 5197 := by
  decide

open AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag AustrianLawLean.WFBG.BeitragAllaussagen in
/-- **Frage:** Ich habe zwei Teilzeitstellen mit je 5 000 Euro im Monat. Wird der Beitrag aus 10 000 Euro berechnet?
    **Antwort:** Ja, aus 10 000 Euro: Der Deckel gilt je Dienstverhältnis (§ 2 Abs 1 letzter Satz WFBG 2018), also je 5 000 Euro, die unter der
    Höchstbeitragsgrundlage von 6 930 Euro (2026) liegen. Hätte ein einziges Dienstverhältnis 10 000 Euro gezahlt, wären es nur 6 930 Euro. -/
theorem frage_zwei_stellen :
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 + bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 = 1000000 ∧
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 693000 := by
  decide

open AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag AustrianLawLean.WFBG.BeitragAllaussagen in
/-- **Frage:** Zahle ich in Wien auf jeden Euro Gehalt mehr Wohnbauförderungsbeitrag als in Tirol?
    **Antwort:** Ja, bei Beträgen ab 2,67 Euro Bemessungsgrundlage in jedem Fall; Wien verlangt 0,75, Tirol 0,5 Prozent. Bei kleinen Beträgen
    kann die Abrundung auf den Cent beide gleich machen (Modellannahme der Rundung): bei 2,00 Euro zahlen beide 1 Cent. Bei 3 000 Euro zahlt
    man in Wien 22,50 Euro, in Tirol 15,00 Euro. -/
theorem frage_wien_tirol :
    beitrag .wien 267 = some 2 ∧ beitrag .tirol 267 = some 1 ∧
    beitrag .wien 200 = some 1 ∧ beitrag .tirol 200 = some 1 ∧
    beitrag .wien 300000 = some 2250 ∧ beitrag .tirol 300000 = some 1500 := by
  decide

end AustrianLawLean.Fragen.Wohnbaufoerderungsbeitrag
