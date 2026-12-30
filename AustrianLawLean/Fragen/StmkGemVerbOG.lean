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

/-- **Frage:** Ihre Gemeinde in der Steiermark gehört einem durch Landesgesetz gebildeten Gemeindeverband an und hat 5 000 Einwohner. Entsendet sie zwei Vertreter in die Verbandsversammlung?
**Antwort:** Ja, es sind zwei. Erst ab 5 001 Einwohnern sind es drei. Maßgeblich ist das letzte Volkszählungsergebnis. Bei einem Verband, der durch Vereinbarung der Gemeinden entstanden ist, gibt es diese Tabelle nicht; dort bestimmt die Satzung die Zahl, und das Gesetz verlangt mindestens einen Vertreter (§ 13 Abs 2 und 3, § 7 Abs 2). -/
theorem frage_stmk_vertreter :
    vertreterZahl 5000 = 2 ∧ vertreterZahl 5001 = 3 ∧ vertreterZahlAm ⟨2015, 1, 1⟩ false 5000 = none := by
  decide

/-- **Frage:** Ihre Gemeinde in der Steiermark will aus einem durch Vereinbarung gebildeten Gemeindeverband austreten. Der Sie erklären den Austritt schriftlich. Der Verband verliert dadurch nicht seinen Zweck, und Ihre Gemeinde kann die Aufgaben selbst erledigen. Muss der Verband den Austritt annehmen?
**Antwort:** Ja, er kann die Annahme dann nicht verweigern. Ist eine der beiden Bedingungen nicht erfüllt, sagt das Gesetz nichts Bestimmtes: Das ist offen, nicht nein (§ 4 Abs 2). Die Genehmigung der Aufsichtsbehörde bleibt nötig (§ 4 Abs 4). -/
theorem frage_stmk_austritt :
    ausscheidenNichtVerweigerbar .ja .ja = .ja ∧ ausscheidenNichtVerweigerbar .nein .ja = .offen := by
  decide

/-- **Frage:** Ein Gemeindeverband in der Steiermark, den Gemeinden durch Vereinbarung gebildet haben, verlangt Beiträge für die Benützung seiner Anlage. Die Anlage kostet 80 Euro im Jahr. Reicht es, wenn er insgesamt 70 Euro einnimmt?
**Antwort:** Nein, die Beiträge müssen mindestens die Kosten decken. 100 Euro lägen im erlaubten Rahmen, denn die Obergrenze ist das Doppelte, also 160 Euro. Die beiden Grenzen gelten für die Beiträge zusammen, nicht für den einzelnen Beitrag (§ 8 Abs 3). -/
theorem frage_stmk_beitrag :
    beitragImRahmen .vereinbarung 8000 7000 = some false ∧ beitragImRahmen .vereinbarung 8000 10000 = some true := by
  decide

/-- **Frage:** Muss ein steirischer Gemeindeverband einen Verbandsvorstand haben?
**Antwort:** Ja, wenn er zehn oder mehr Gemeinden hat, keine Aufgaben des übertragenen Wirkungsbereiches besorgt und kein Standesamts- oder Staatsbürgerschaftsverband ist. Besorgt er übertragene Aufgaben, entfällt der Vorstand (§ 17 Abs 1). Ein Standesamts- oder Staatsbürgerschaftsverband hat nur Versammlung und Obmann (§ 15 Abs 1). Bei weniger als zehn Gemeinden darf der Vorstand entfallen; ob es ihn dann gibt, ist offen (§ 17 Abs 1). -/
theorem frage_stmk_vorstand :
    vorstandVorgesehen 10 false false = .ja ∧ vorstandVorgesehen 3 true false = .nein ∧ vorstandVorgesehen 9 false false = .offen := by
  decide

/-- **Frage:** Ein Gemeindeverband in der Steiermark wurde am 1. März 2027 wirksam gebildet. Reicht es, wenn die Verbandsversammlung die Aufwandsersätze am 1. Juni 2027 festsetzt?
**Antwort:** Ja, die drei Monate enden an diesem Tag. Er ist ein Dienstag, ein Wochenende spielt hier also keine Rolle (§ 21a Abs 3). -/
theorem frage_stmk_aufwandsersatz :
    aufwandsersatzFristRechnerisch ⟨2027, 3, 1⟩ = some ⟨2027, 6, 1⟩ := by
  decide

end AustrianLawLean.Fragen.StmkGemVerbOG
