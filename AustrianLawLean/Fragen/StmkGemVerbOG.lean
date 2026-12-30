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

/-- **Frage:** Ihre Gemeinde in der Steiermark gehört einem durch Landesgesetz gebildeten Gemeindeverband an und hat 5 000 Einwohner. Wie viele Vertreter entsendet sie in die Verbandsversammlung?
**Antwort:** Ja, zwei Vertreter. Erst ab 5 001 Einwohnern sind es drei. Maßgeblich ist das letzte Volkszählungsergebnis. Bei einem Verband, der durch Vereinbarung der Gemeinden entstanden ist, gibt es diese Tabelle nicht; dort bestimmt die Satzung die Zahl, und das Gesetz verlangt mindestens einen Vertreter ([§ 13 Abs 2 und 3, § 7 Abs 2]). -/
theorem frage_stmk_vertreter :
    vertreterZahl 5000 = 2 ∧ vertreterZahl 5001 = 3 ∧ vertreterZahlAm ⟨2015, 1, 1⟩ false 5000 = none := by
  decide

/-- **Frage:** Ihre Gemeinde in der Steiermark will aus einem durch Vereinbarung gebildeten Gemeindeverband austreten. Der Verband verliert dadurch nicht seinen Zweck, und Ihre Gemeinde kann die Aufgaben selbst erledigen. Muss der Verband den Austritt annehmen?
**Antwort:** Ja, er kann die Annahme dann nicht verweigern. Ist eine der beiden Bedingungen nicht erfüllt, sagt das Gesetz nichts Bestimmtes: Das ist offen, nicht nein ([§ 4 Abs 2]). Die Genehmigung der Aufsichtsbehörde bleibt nötig ([§ 4 Abs 4]). -/
theorem frage_stmk_austritt :
    ausscheidenNichtVerweigerbar .ja .ja = .ja ∧ ausscheidenNichtVerweigerbar .nein .ja = .offen := by
  decide

/-- **Frage:** Der Gemeindeverband in der Steiermark verlangt für die Benützung seiner Anlage Beiträge. Die Anlage kostet 80 Euro im Jahr. Darf der Verband insgesamt 70 Euro an Beiträgen einnehmen, darf er 100 Euro einnehmen?
**Antwort:** Nein bei 70 Euro: Die Beiträge müssen mindestens die Kosten decken. Ja bei 100 Euro, weil die Beiträge das Doppelte der Kosten (160 Euro) nicht übersteigen dürfen. Gemeint ist die Summe aller Beiträge, nicht ein einzelner ([§ 8 Abs 3]). -/
theorem frage_stmk_beitrag :
    beitragZulaessig 8000 7000 = false ∧ beitragZulaessig 8000 10000 = true := by
  decide

/-- **Frage:** Muss ein steirischer Gemeindeverband einen Verbandsvorstand haben?
**Antwort:** Ja, wenn er zehn oder mehr Gemeinden hat, keine Aufgaben des übertragenen Wirkungsbereiches besorgt und kein Standesamts- oder Staatsbürgerschaftsverband ist. Besorgt er übertragene Aufgaben oder ist er ein Standesamts- oder Staatsbürgerschaftsverband, gibt es keinen Vorstand ([§ 15 Abs 1]). Bei weniger als zehn Gemeinden darf er entfallen; das ist offen ([§ 17 Abs 1]). -/
theorem frage_stmk_vorstand :
    vorstandVorgesehen 10 false false = .ja ∧ vorstandVorgesehen 3 true false = .nein ∧ vorstandVorgesehen 9 false false = .offen := by
  decide

/-- **Frage:** Ein Gemeindeverband in der Steiermark wurde am 1. März 2027 wirksam gebildet. Bis wann muss die Verbandsversammlung die Aufwandsersätze festsetzen?
**Antwort:** Rechnerisch bis zum 1. Juni 2027. Ob ein Samstag, Sonntag oder Feiertag diesen Tag verschiebt, sagt das Gesetz nicht ausdrücklich: Das ist offen ([§ 21a Abs 3]). -/
theorem frage_stmk_aufwandsersatz :
    aufwandsersatzFristRechnerisch ⟨2027, 3, 1⟩ = some ⟨2027, 6, 1⟩ := by
  decide

end AustrianLawLean.Fragen.StmkGemVerbOG
