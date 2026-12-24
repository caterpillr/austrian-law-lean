import AustrianLawLean.ABGB.Fund
import AustrianLawLean.ABGB.Verjaehrung

/-!
# Fragen: Fund und Verjährung

Beispielfragen an die Module von AP 84. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FundUndVerjaehrung

/-! ## Fund und Finderlohn -/

open ABGB.Fund in
/-- **Frage:** Ich habe in der Straßenbahn eine liegen gelassene Geldbörse mit 300 Euro gefunden und beim
    Fundservice abgegeben. Bekomme ich Finderlohn, wenn die Besitzerin sie abholt?
    **Antwort:** Ja, nach § 393 ABGB 5 vH des gemeinen Wertes bei vergessenen Sachen, also 15 Euro. Hätte
    die Börse auf dem Gehsteig gelegen, wäre sie verloren und es wären 10 vH, also 30 Euro. **Annahme:** Sie haben die
    Anzeigepflichten nicht schuldhaft verletzt (§ 394 Z 2 ABGB) und die Börse wäre nicht auch sonst ohne Gefährdung
    wiedererlangt worden (Z 3); sonst wäre der Anspruch ausgeschlossen, und bei offener Frage bleibt er offen. -/
theorem frage_finderlohn :
    finderlohn (Fund.ohneAusschluss (einordnung ⟨true, true, true⟩) 30000) = .betrag 1500 ∧
    finderlohn (Fund.ohneAusschluss (einordnung ⟨true, true, false⟩) 30000) = .betrag 3000 := by
  decide

open ABGB.Fund in
/-- **Frage:** Ich habe einen Fünf-Euro-Schein auf der Straße gefunden. Muss ich ihn beim Fundamt abgeben?
    **Antwort:** Nein, bis 10 Euro besteht keine Anzeigepflicht (§ 391 Z 2 ABGB). Anders ist es, wenn
    erkennbar ist, dass die Wiedererlangung für den Verlustträger von erheblicher Bedeutung ist, und
    bei mehr als 10 Euro. -/
theorem frage_anzeigepflicht :
    anzeigepflicht 500 false false = false ∧ anzeigepflicht 500 false true = true ∧
    anzeigepflicht 1100 false false = true := by
  decide

open ABGB.Fund AVG.Fristen in
/-- **Frage:** Ich habe eine Sache im Wert von 80 Euro gefunden und am 1. März 2026 beim Fundservice
    angezeigt und abgegeben. Niemand hat sich gemeldet. Gehört sie mir schon am 2. September 2026?
    **Antwort:** Nein, nicht allein durch Zeitablauf: Bei einem Wert bis 100 Euro läuft zwar nur ein halbes
    Jahr ab der Anzeige (§ 395 ABGB, Ende am 1. September 2026), aber an der abgegebenen Sache erwerbe ich
    das Eigentum erst mit der Ausfolgung an mich. Bei mehr als 100 Euro dauert die Frist ein Jahr. -/
theorem frage_eigentum_finder :
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 1) true false = .fristLaeuft ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) true false = .eigentumErstMitAusfolgung ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) true true = .eigentumMitAusfolgung ∧
    eigentum (some ⟨2026, 3, 1⟩) 30000 none (tagNr 2026 9 2) true true = .fristLaeuft := by
  decide

/-! ## Verjährung -/

open ABGB.Verjaehrung AVG.Fristen in
/-- **Frage:** Ein Installateur hat am 20. November 2023 eine Reparatur fertig gestellt, ich habe nie
    bezahlt. Er klagt am 5. Dezember 2026, und ich wende Verjährung ein. Muss ich trotzdem zahlen?
    **Antwort:** Nein, die Forderung für Arbeiten in einem gewerblichen Betrieb verjährt in drei Jahren
    (§ 1486 Z 1 ABGB), hier mit Ablauf des 20. November 2026. Hätte ich am 15. September 2026 eine
    Rate bezahlt (Anerkenntnis, § 1497 ABGB), wäre die Forderung noch nicht verjährt. -/
theorem frage_handwerker :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩, hindernis := .keines }
    ausgang v (tagNr 2026 12 5) true false = .verjaehrtUndEingewendet ∧
    ausgang { v with anerkenntnisse := [⟨2026, 9, 15⟩] } (tagNr 2026 12 5) true false
      = .nichtVerjaehrt := by
  decide

open ABGB.Verjaehrung AVG.Fristen in
/-- **Frage:** Die drei Jahre für eine Handwerkerrechnung enden an einem Samstag (5. Dezember 2026). Ist eine
    Klage am Montag danach schon zu spät?
    **Antwort:** Nein, der Montag reicht noch, der Dienstag nicht mehr (§ 903 ABGB, Art 5 des Europäischen
    Fristenübereinkommens). Ihre Klage muss an diesem Tag aber bei Gericht einlangen, Absenden genügt nicht
    (OGH 1 Ob 55/13i). Warten Sie nicht so lange. Vorausgesetzt ist, dass Sie die Klage ordentlich weiterbetreiben
    und nichts anderes vereinbart ist. Außerdem gab es kein Anerkenntnis und nichts, was die Frist verlängert. -/
theorem frage_fristende_samstag :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    klageWirkt { v with klage := some (tagNr 2026 12 7), klageGehoerigFortgesetzt := .ja } = .ja ∧
    klageWirkt { v with klage := some (tagNr 2026 12 8), klageGehoerigFortgesetzt := .ja } = .nein := by
  decide

open ABGB.Verjaehrung AVG.Fristen in
/-- **Frage:** Ich habe vergessen, mich auf die Verjährung zu berufen. Prüft das Gericht sie von Amts
    wegen?
    **Antwort:** Nein, auf die Verjährung ist ohne Einwendung der Parteien nicht von Amts wegen Bedacht zu
    nehmen (§ 1501 ABGB); die verjährte Forderung wird zugesprochen. -/
theorem frage_einwendung :
    ausgang { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩, hindernis := .keines } (tagNr 2026 12 5) false false
      = .verjaehrtNichtEingewendet := by
  decide

open ABGB.Verjaehrung in
/-- **Frage:** Kann ich im Vertrag vereinbaren, dass Forderungen statt nach drei erst nach zehn Jahren
    verjähren?
    **Antwort:** Nein, eine längere als die gesetzliche Verjährungsfrist kann nicht bedungen werden, und
    auf die Verjährung kann im Voraus nicht verzichtet werden (§ 1502 ABGB). -/
theorem frage_verjaehrung_vereinbaren :
    vereinbarung 3 10 false = .unwirksam ∧ vereinbarung 3 3 true = .unwirksam := by
  decide

end AustrianLawLean.Fragen.FundUndVerjaehrung
