import AustrianLawLean.StmkGemVerbOG.Organe
import AustrianLawLean.StmkGemVerbOG.Kosten

/-!
# Fragen: Gemeindeverbände nach dem Steiermärkischen Gemeindeverbandsorganisationsgesetz

Beispielfragen an die Module zum Steiermärkischen Gemeindeverbandsorganisationsgesetz (Gesetzesnummer 20000050, Stand der Texte:
30. Dezember 2026). Die Antworten gelten im Modell und für die angegebenen Daten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkGemVerbOG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkGemVerbOG

/-- **Frage:** Ihre Gemeinde in der Steiermark gehört einem Gemeindeverband an und hat 5 000 Einwohner. Wie viele Vertreter entsendet sie in die Verbandsversammlung?
**Antwort:** Zwei Vertreter. Erst ab 5 001 Einwohnern sind es drei. Maßgeblich ist das letzte Volkszählungsergebnis ([§ 13 Abs 2 und 3]). -/
theorem frage_stmk_vertreter :
    vertreterZahl 5000 = 2 ∧ vertreterZahl 5001 = 3 := by
  decide

/-- **Frage:** Ihre Gemeinde in der Steiermark will aus einem Gemeindeverband austreten. Der Verband verliert dadurch nicht seinen Zweck, und Ihre Gemeinde kann die Aufgaben selbst erledigen. Muss der Verband den Austritt annehmen?
**Antwort:** Ja, er kann die Annahme dann nicht verweigern. Ist eine der beiden Bedingungen nicht erfüllt, sagt das Gesetz nichts Bestimmtes: Das ist offen ([§ 4 Abs 2]). Die Genehmigung der Aufsichtsbehörde bleibt nötig ([§ 4 Abs 4]). -/
theorem frage_stmk_austritt :
    ausscheidenNichtVerweigerbar .ja .ja = .ja ∧ ausscheidenNichtVerweigerbar .nein .ja = .offen := by
  decide

/-- **Frage:** Der Gemeindeverband in der Steiermark verlangt für die Benützung seiner Anlage einen Beitrag. Die Kosten der Anlage betragen 80 Euro. Darf der Beitrag 70 Euro betragen, darf er 100 Euro betragen?
**Antwort:** Die 70 Euro sind nein: Der Beitrag muss mindestens kostendeckend sein. Die 100 Euro sind ja, weil der Beitrag das Doppelte der Kosten (160 Euro) nicht übersteigen darf ([§ 8 Abs 3]). -/
theorem frage_stmk_beitrag :
    beitragZulaessig 8000 7000 = false ∧ beitragZulaessig 8000 10000 = true := by
  decide

/-- **Frage:** Muss ein steirischer Gemeindeverband einen Verbandsvorstand haben?
**Antwort:** Ja, wenn er zehn oder mehr Gemeinden hat und keine Aufgaben des übertragenen Wirkungsbereiches besorgt. Besorgt er übertragene Aufgaben, gibt es keinen Vorstand. Bei weniger als zehn Gemeinden darf er entfallen; das ist offen ([§ 17 Abs 1]). -/
theorem frage_stmk_vorstand :
    vorstandVorgesehen 10 false = .ja ∧ vorstandVorgesehen 3 true = .nein ∧ vorstandVorgesehen 9 false = .offen := by
  decide

/-- **Frage:** Ein Gemeindeverband in der Steiermark wurde am 1. März 2027 wirksam gebildet. Bis wann muss die Verbandsversammlung die Aufwandsersätze festsetzen?
**Antwort:** Rechnerisch bis zum 1. Juni 2027. Ob ein Samstag, Sonntag oder Feiertag diesen Tag verschiebt, sagt das Gesetz nicht ausdrücklich: Das ist offen ([§ 21a Abs 3]). -/
theorem frage_stmk_aufwandsersatz :
    aufwandsersatzFristRechnerisch ⟨2027, 3, 1⟩ = some ⟨2027, 6, 1⟩ := by
  decide

end AustrianLawLean.Fragen.StmkGemVerbOG
