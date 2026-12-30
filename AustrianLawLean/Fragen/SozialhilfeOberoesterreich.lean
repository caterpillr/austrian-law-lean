import AustrianLawLean.OoeSHG.Ersatz
import AustrianLawLean.OoeSHG.Verjaehrung
import AustrianLawLean.OoeSHG.Rueckerstattung
import AustrianLawLean.OoeSHG.Leistung

/-!
# Fragen: Sozialhilfe in Oberösterreich (Ersatz, Rückerstattung, Heimplatz)

Beispielfragen an die Module `OoeSHG.Ersatz`, `OoeSHG.Verjaehrung`, `OoeSHG.Rueckerstattung` und `OoeSHG.Leistung`. Die Antworten
gelten im Modell (siehe Dateikopf der Module) für soziale Hilfe nach dem Oö. Sozialhilfegesetz 1998, vor allem Hilfe zur Pflege.
Für die Sozialhilfe zum Lebensunterhalt und Wohnen gilt das Oö. Sozialhilfe-Ausführungsgesetz mit eigenen Regeln über Rückerstattung,
Ersatz und Verjährung (dort §§ 28 bis 34); sie stehen in den Fragen `Fragen.SozialhilfeOoe`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeOberoesterreich

open AustrianLawLean.OoeSHG

/-- **Frage:** Ihre Mutter lebt in Oberösterreich in einem Pflegeheim, und die Sozialhilfe zahlt. Sie sind erwachsen. Müssen Sie als Kind die Heimkosten ersetzen?
    **Antwort:** Nein, in Oberösterreich nicht als unterhaltspflichtige Angehörige. Hat Ihre Mutter gegen Sie einen vertraglich oder gerichtlich festgesetzten Anspruch, kann er aber auf den Sozialhilfeträger übergehen. -/
theorem kind_heimkosten_oberoesterreich :
    Ersatz.angehoerigePflicht ⟨2026, 5, 1⟩ (.kind false) true .ja .nein .nein = some .nein := by decide +kernel

/-- **Frage:** Ihr Enkel bekommt in Oberösterreich Sozialhilfe, etwa zur Pflege. Kann man von Ihnen als Großmutter Ersatz verlangen?
    **Antwort:** Nein, in Oberösterreich nicht wegen Ihrer Unterhaltspflicht. Ein vertraglich oder gerichtlich festgesetzter Anspruch Ihres Enkels gegen Sie kann trotzdem übergehen. -/
theorem grossmutter_oberoesterreich :
    Ersatz.angehoerigePflicht ⟨2026, 5, 1⟩ .grosselternteil false .ja .nein .nein = some .nein := by decide +kernel

/-- **Frage:** Ihr Ehemann bekommt in Oberösterreich Hilfe zur Pflege, auf die er einen Anspruch hat, und dafür wurde noch kein Kostenbeitrag gezahlt. Müssen Sie als Ehefrau im Rahmen Ihrer Unterhaltspflicht Ersatz leisten?
    **Antwort:** Ja, in Oberösterreich grundsätzlich, soweit Sie ihm Unterhalt schulden. Keinen Ersatz schulden Sie, wenn er Ihnen wegen des Verhaltens Ihres Mannes sittlich nicht zuzumuten ist oder den Erfolg der Hilfe gefährdet. Auch Ihre wirtschaftliche Existenz darf nicht bedroht werden. Bei besonderer Härte wird der Ersatz zumindest zum Teil nachgesehen. Ältere Forderungen können verjährt sein. -/
theorem ehegatte_oberoesterreich :
    Ersatz.angehoerigePflicht ⟨2026, 5, 1⟩ .ehegatte false .ja .nein .nein = some .ja ∧
      Ersatz.angehoerigeSchuldet true false .nein .ja = .ja := by
  decide +kernel

/-- **Frage:** Die Behörde in Oberösterreich verlangt 2030 von Ihnen Kostenersatz für Hilfe zur Pflege aus dem Jahr 2026. Seither haben Sie kein Schreiben dazu bekommen. Geht das noch?
    **Antwort:** Nein, in Oberösterreich ist der Anspruch dann verjährt. Er verjährt nach mehr als drei Jahren ab dem Ende des Jahres der Hilfe, hier also mit Ablauf des 31. Dezember 2029. Für die Rückzahlung zu Unrecht bezogener Hilfe gilt diese Frist nicht. -/
theorem verjaehrt_2030 :
    Verjaehrung.verjaehrt 2026 ⟨2030, 1, 5⟩ none = some .ja := by decide +kernel

/-- **Frage:** Sie bekommen in Oberösterreich Hilfe zur Pflege und haben seit drei Monaten ein höheres Einkommen. Sie haben das nicht gemeldet, und die Hilfe kam Ihnen dadurch zu Unrecht weiter zu. Müssen Sie zurückzahlen?
    **Antwort:** Ja, in Oberösterreich müssen Sie die zu Unrecht bezogene Hilfe zurückzahlen oder angemessen ersetzen. Änderungen beim Einkommen sind binnen zwei Wochen anzuzeigen. Die Behörde kann die Rückzahlung aber teilweise oder ganz nachsehen. -/
theorem einkommen_nicht_gemeldet :
    Rueckerstattung.rueckerstattung ⟨2026, 3, 1⟩ .ja .ja .nein .nein = some .ja := by decide +kernel

/-- **Frage:** Sie ziehen in Oberösterreich in den Bereich einer anderen Bezirkshauptmannschaft und leben im Pflegeheim. Wird deshalb Ihre Hilfe eingestellt?
    **Antwort:** Nein, in Oberösterreich nicht, wenn es um Hilfe im Heim oder in einer Wohnform für pflegebedürftige chronisch Kranke geht. Bei anderer Hilfe nach dem Sozialhilfegesetz führt der Umzug zur Einstellung. -/
theorem umzug_bezirk :
    Rueckerstattung.folge false true true false ≠ .einstellen ∧ Rueckerstattung.folge false true false false = .einstellen := by
  decide

/-- **Frage:** Sie lassen sich in Oberösterreich im Rahmen der Sozialhilfe beraten. Müssen Sie dafür einen Kostenbeitrag zahlen?
    **Antwort:** Nein, in Oberösterreich darf für eine solche Beratung kein Kostenbeitrag verlangt werden. -/
theorem beratung_kostenlos :
    Leistung.beitragspflichtig ⟨2026, 1, 1⟩ .beratung false = some false := by decide +kernel

/-- **Frage:** Sie brauchen in Oberösterreich wegen Ihres Alters Pflege, die man nicht anders abdecken kann, aber das Heim hat Ihnen noch keinen Platz zugesagt. Haben Sie schon einen Rechtsanspruch auf den Heimplatz?
    **Antwort:** Nein, in Oberösterreich gehört auch die Zusage der Einrichtung dazu. -/
theorem ohne_zusage_kein_recht :
    Leistung.rechtsanspruchHeim ⟨2026, 1, 1⟩ .ja .ja .nein false = some .nein := by decide +kernel

end AustrianLawLean.Fragen.SozialhilfeOberoesterreich
