import AustrianLawLean.GehG.Hilfeleistungen
import AustrianLawLean.GehG.Abfertigung
import AustrianLawLean.GehG.Verwendungsaenderung
import AustrianLawLean.GehG.Abgeltungen

/-!
# Fragen: Zulagen, Abfertigung und Hilfeleistungen der Bundesbeamten

Beispielfragen an die Module zu den §§ 23 bis 42 des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete und nicht Landes-
oder Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteZulagen

/-! ## Austritt und Abfertigung -/

open GehG.Abfertigung in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich, haben noch keinen Anspruch auf eine laufende Ruhestandsleistung, Ihre Probezeit ist vorbei, und Sie treten einen Monat nach der Geburt Ihres Kindes freiwillig aus. Bekommen Sie eine Abfertigung?
    **Antwort:** Ja, wenn das Kind beim Austritt noch lebt, Sie kein weiteres Dienstverhältnis zu einer Gebietskörperschaft haben, noch niemand für dieses Kind eine Abfertigung bezogen hat und kein Anspruch des anderen Elternteils vorgeht (§ 26 Abs 3 Gehaltsgesetz). Die Frist ist sechs Monate ab der Geburt. Ein Austritt ohne solchen Anlass bringt keine Abfertigung. -/
theorem gehg_frage_abfertigung_geburt :
    anspruch musterAusscheiden = .nachAbs3 ∧ anspruch { musterAusscheiden with anlass := .keiner } = .kein ∧
    anspruch { musterAusscheiden with schonBezogen := true } = .kein ∧ anspruch { musterAusscheiden with weiteresDienstverhaeltnis := true } = .kein ∧
    anspruch { musterAusscheiden with andererGehtVor := true } = .kein ∧
    anspruch { musterAusscheiden with anlass := .geburt ⟨2026, 1, 1⟩ true } = .kein := by
  decide +kernel

/-! ## Dienstunfall und Rechtsverteidigung -/

open GehG.Hilfeleistungen in
/-- **Frage:** Sie sind Bundesbeamter in Österreich und wurden wegen einer angeblichen Straftat im Dienst angezeigt. Das Verfahren wurde eingestellt. Werden Ihnen die Verteidigungskosten ersetzt?
    **Antwort:** Auf Antrag bekommen Sie eine Geldaushilfe für die nachgewiesenen und notwendigen Kosten, höchstens das Dreifache des Referenzbetrags (§ 23 Abs 4 Gehaltsgesetz). Auch nach einem Freispruch gilt das. Ohne Einstellung oder Freispruch gibt es diese Aushilfe nicht. Das Beispiel rechnet mit einem angenommenen Referenzbetrag von 3.522,35 Euro. -/
theorem gehg_frage_verteidigungskosten :
    verteidigungsaushilfe musterVerteidigung 2000000 352235 = some 1056705 ∧
    verteidigungsaushilfe { musterVerteidigung with eingestellt := false, freigesprochen := true } 500000 352235 = some 500000 ∧
    verteidigungsaushilfe { musterVerteidigung with eingestellt := false } 500000 352235 = none ∧
    verteidigungsaushilfe { musterVerteidigung with antrag := false } 500000 352235 = none := by
  decide

/-! ## Dienstwohnung -/

open GehG.Hilfeleistungen in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich im Dienststand und wohnen in einer Naturalwohnung des Bundes. Der maßgebende Hauptmietzins ist 800 Euro im Monat. Wie hoch ist die Grundvergütung?
    **Antwort:** 600 Euro, also 75 Prozent (§ 24a Abs 3 Gehaltsgesetz). Für eine Dienstwohnung wären es 50 Prozent. Dazu kommen noch Betriebs-, Heiz- und Warmwasserkosten. -/
theorem gehg_frage_naturalwohnung :
    grundverguetung .dienststand .naturalwohnung false none 80000 = some 60000 ∧ grundverguetung .dienststand .dienstwohnung false none 80000 = some 40000 := by
  decide

/-! ## Abberufung und Ergänzungszulage -/

open GehG.Verwendungsaenderung in
/-- **Frage:** Sie sind Bundesbeamter in Österreich im Allgemeinen Verwaltungsdienst. Durch eine Organisationsänderung verlieren Sie Ihre Funktion und bekommen eine niedrigere Funktionszulage. Wird der Verlust abgefedert?
    **Antwort:** Ja, durch eine Ergänzungszulage: im ersten Jahr 90, im zweiten 75 und im dritten Jahr 50 Prozent des Unterschieds (§ 36 Gehaltsgesetz). Sie entfällt etwa bei einer Überstellung oder wenn Sie früher wieder gleich hoch eingestuft werden. Haben Sie die Gründe selbst zu vertreten, gibt es sie nicht. -/
theorem gehg_frage_ergaenzungszulage :
    vertretenNach35 .organisationsaenderung = .nein ∧
    ergaenzungszulage36 true .nein musterAusschluss false 0 100000 20000 = some 72000 ∧
    ergaenzungszulage36 true .nein musterAusschluss false 12 100000 20000 = some 60000 ∧
    ergaenzungszulage36 true .nein musterAusschluss false 24 100000 20000 = some 40000 ∧
    ergaenzungszulage36 true .ja musterAusschluss false 0 100000 20000 = some 0 := by
  decide

/-! ## Vertretung -/

open GehG.Abgeltungen in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich im Allgemeinen Verwaltungsdienst und vertreten vorübergehend jemanden auf einem Arbeitsplatz, der drei Funktionsgruppen höher eingestuft ist als Ihrer. Bekommen Sie dafür etwas?
    **Antwort:** Erst ab 29 aufeinanderfolgenden Kalendertagen: dann eine Funktionsabgeltung von zwei halben Vorrückungsbeträgen, also einem ganzen (§ 37 Gehaltsgesetz). Bei 28 Tagen gibt es nichts. Die Abgeltung darf zusammen mit Ihrer Zulage die Zulage des vertretenen Arbeitsplatzes nicht übersteigen. -/
theorem gehg_frage_funktionsabgeltung :
    abgeltungHalbe musterFunktionsfall = some 2 ∧ abgeltungHalbe { musterFunktionsfall with bis := ⟨2027, 1, 28⟩ } = some 0 ∧
    deckelung 10000 95000 0 100000 0 0 false = 5000 := by
  decide +kernel

end AustrianLawLean.Fragen.GehaltBeamteZulagen
