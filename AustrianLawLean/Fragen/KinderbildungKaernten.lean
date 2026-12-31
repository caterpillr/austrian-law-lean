import AustrianLawLean.KKBBG.Ausschluss
import AustrianLawLean.KKBBG.Jahr
import AustrianLawLean.KKBBG.Versorgung
import AustrianLawLean.KKBBG.Kinderschutz

/-!
# Fragen: Kindergarten und Kindertagesstätte in Kärnten (Ausschluss, Ferien, Platz, Elternpflichten)

Beispielfragen an die Module zum Kärntner Kinderbildungs- und -betreuungsgesetz. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbildungKaernten

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.KKBBG.Ausschluss in
/-- **Frage:** Darf ein Kindergarten in Kärnten ein Kind wegen unbezahlter Elternbeiträge sofort und ohne Mahnung
    ausschließen?
    **Antwort:** Nein. Nötig sind eine schriftliche Mahnung an die Eltern und das Einvernehmen mit der Leiterin, außerdem
    müssen die Beiträge wiederholt nicht bezahlt worden sein (§ 14a Abs 1 und 2). -/
theorem frage_ausschluss_ohne_mahnung :
    ausschluss ⟨2027, 1, 11⟩ ⟨.beitraege, .ja, true, false, .offen, false, 0⟩ = .unzulaessig := by
  decide

open AustrianLawLean.KKBBG.Ausschluss in
/-- **Frage:** Kann das Kind in Kärnten auch auf Dauer ausgeschlossen werden, wenn das Problem vorübergehend ist?
    **Antwort:** Nein. Dann ist nur befristet auszuschließen, höchstens zwei Wochen je Ausschluss; bestehen die Gründe danach
    fort, folgt wieder ein befristeter Ausschluss (§ 14a Abs 2). -/
theorem frage_ausschluss_voruebergehend :
    ausschluss ⟨2027, 1, 11⟩ ⟨.andereGefaehrdung, .ja, true, true, .nein, false, 0⟩ = .befristetGeboten ∧
    befristungZulaessig false 0 15 = .nein := by
  decide

open AustrianLawLean.KKBBG.Jahr in
/-- **Frage:** Reicht es in Kärnten, wenn mein Kind die fünf Wochen Ferien in einzelnen Wochen nimmt?
    **Antwort:** Nein, nicht allein: Mindestens zwei der Wochen müssen durchgehend sein. Nur in begründeten Ausnahmefällen
    mit Einverständnis der Trägerin und im notwendigen Ausmaß kann die Ferienzeit verkürzt werden (§ 15 Abs 2). -/
theorem frage_ferien_einzelwochen :
    ferienErfuellt ⟨2027, 1, 1⟩ false [7, 7, 7, 7, 7] none = .nein := by
  decide

open AustrianLawLean.KKBBG.Versorgung in
/-- **Frage:** Habe ich in Kärnten einen Anspruch auf einen Krippenplatz für mein einjähriges Kind?
    **Antwort:** Nein. Die Gemeinde muss für einen Platz ab dem Kindergartenjahr nach dem ersten Geburtstag sorgen, einen
    Rechtsanspruch darauf gibt das nicht. Nur für das verpflichtende Kindergartenjahr ist nicht sicher, ob es einen Anspruch
    gibt (§ 19a Abs 1). -/
theorem frage_platzanspruch_krippe :
    versorgung 2026 ⟨2025, 3, 1⟩ true false false = .auftragOhneAnspruch := by
  decide

open AustrianLawLean.KKBBG.Versorgung in
/-- **Frage:** Muss eine Kärntner Kindergartengruppe, die bis 14 Uhr offen hat, ein Mittagessen anbieten?
    **Antwort:** Ja, weil sie länger als bis 13 Uhr offen ist (§ 19a Abs 3). -/
theorem frage_mittagessen_kaernten : mittagessenPflicht (14 * 60) = true := by
  decide

open AustrianLawLean.KKBBG.Jahr in
/-- **Frage:** Müssen wir in Kärnten melden, wenn ein Geschwisterkind im Haushalt eine meldepflichtige Krankheit hat?
    **Antwort:** Ja, unverzüglich an die Leiterin (§ 16a Abs 4 lit b). -/
theorem frage_krankheit_geschwister : krankheitsmeldungPflicht false true = true := by
  decide

open AustrianLawLean.KKBBG.Kinderschutz in
/-- **Frage:** Wann wird in Kärnten der Sprachstand meines Kindes erstmals festgestellt, wenn es mit zwei Jahren in die
    Kindertagesstätte kommt?
    **Antwort:** Offen ist der genaue Tag; frühestens mit drei Jahren (§ 3b Abs 3). Im Beispiel (geboren am 15. März 2024,
    Eintritt am 1. September 2026) frühestens am 15. März 2027. -/
theorem frage_sprachstand :
    fruehesteFeststellung ⟨2026, 9, 1⟩ ⟨2024, 3, 15⟩ = some ⟨2027, 3, 15⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.KinderbildungKaernten
