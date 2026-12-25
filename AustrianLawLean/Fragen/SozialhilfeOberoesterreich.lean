import AustrianLawLean.OoeSHG.Ersatz
import AustrianLawLean.OoeSHG.Verjaehrung
import AustrianLawLean.OoeSHG.Rueckerstattung
import AustrianLawLean.OoeSHG.Leistung

/-!
# Fragen: Sozialhilfe in Oberösterreich (Ersatz, Rückerstattung, Heimplatz)

Beispielfragen an die Module `OoeSHG.Ersatz`, `OoeSHG.Verjaehrung`, `OoeSHG.Rueckerstattung` und `OoeSHG.Leistung`. Die Antworten
gelten im Modell (siehe Dateikopf der Module) für soziale Hilfe nach dem Oö. Sozialhilfegesetz 1998, vor allem Hilfe zur Pflege.
Für die Sozialhilfe zum Lebensunterhalt und Wohnen gilt das Oö. Sozialhilfe-Ausführungsgesetz mit eigenen Regeln über Rückerstattung,
Ersatz und Verjährung (dort §§ 28 bis 34); sie sind hier nicht gerechnet. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeOberoesterreich

open AustrianLawLean.OoeSHG

/-- **Frage:** Meine Mutter ist in Oberösterreich in einem Pflegeheim, das Land zahlt. Ich bin erwachsen. Muss ich die Heimkosten
    ersetzen?
    **Antwort:** Nein. Volljährige Kinder dürfen für Sozialhilfe, die einem Elternteil in einer stationären Einrichtung geleistet
    wurde, nicht als unterhaltspflichtige Angehörige zum Ersatz herangezogen werden (§ 47 Abs 2 Z 3 Oö. SHG). Vertraglich oder
    gerichtlich festgesetzte Ansprüche Ihrer Mutter gegen Sie können nach § 49 trotzdem übergehen, laufende Ausgedingeleistungen
    aus einem Übergabsvertrag bei Hilfe im Heim aber nicht (§ 49 Abs 1 Satz 2). -/
theorem kind_heimkosten_oberoesterreich :
    Ersatz.angehoerigePflicht ⟨2026, 5, 1⟩ (.kind false) true .ja .nein .nein = some .nein := by decide +kernel

/-- **Frage:** Mein Enkel bekommt in Oberösterreich Hilfe nach dem Sozialhilfegesetz (etwa zur Pflege). Kann man von mir als Großmutter Ersatz verlangen?
    **Antwort:** Nein, nicht als unterhaltspflichtige Angehörige (§ 47 Abs 2 Z 1); festgesetzte Ansprüche nach § 49 bleiben möglich. -/
theorem grossmutter_oberoesterreich :
    Ersatz.angehoerigePflicht ⟨2026, 5, 1⟩ .grosselternteil false .ja .nein .nein = some .nein := by decide +kernel

/-- **Frage:** Mein Ehemann bekommt in Oberösterreich Hilfe zur Pflege nach dem Sozialhilfegesetz. Muss ich im Rahmen meiner Unterhaltspflicht Ersatz leisten?
    **Antwort:** Ja, wenn auf die Hilfe ein Rechtsanspruch besteht und kein Kostenbeitrag ausgeschlossen ist (§ 45), Sie
    unterhaltspflichtig sind, der Ersatz nicht wegen seines Verhaltens sittlich ungerechtfertigt wäre, den Erfolg der Hilfe nicht
    gefährdet und Ihre wirtschaftliche Existenz nicht bedroht (§ 47 Abs 1, § 52 Abs 1). Bei besonderer Härte ist der Ersatz mindestens
    zum Teil nachzusehen (§ 52 Abs 5). Diese Umstände sind Annahmen. -/
theorem ehegatte_oberoesterreich :
    Ersatz.angehoerigePflicht ⟨2026, 5, 1⟩ .ehegatte false .ja .nein .nein = some .ja ∧
      Ersatz.angehoerigeSchuldet true false .nein .ja = .ja := by
  decide +kernel

/-- **Frage:** Die Behörde in Oberösterreich will, dass ich 2030 für Hilfe zur Pflege aus dem Jahr 2026 Kostenersatz leiste. Ich habe seither kein
    Schreiben bekommen. Geht das noch?
    **Antwort:** Nein. Ersatzansprüche nach §§ 46 bis 48 verjähren nach mehr als drei Jahren ab dem Ablauf des Jahres der Hilfe
    (§ 51 Oö. SHG); für 2026 endet die Frist am 31. Dezember 2029. Für die Rückerstattung zu Unrecht bezogener Hilfe (§ 28) gilt
    § 51 nicht. -/
theorem verjaehrt_2030 :
    Verjaehrung.verjaehrt 2026 ⟨2030, 1, 5⟩ none = some .ja := by decide +kernel

/-- **Frage:** Ich bekomme in Oberösterreich Hilfe zur Pflege nach dem Sozialhilfegesetz und habe seit drei Monaten ein höheres Einkommen. Ich habe das nicht
    gemeldet, und die Behörde hat weitergezahlt. Muss ich zu Unrecht Erhaltenes zurückzahlen?
    **Antwort:** Ja, wenn die Hilfe zu Unrecht zukam und die Verletzung der Anzeigepflicht die Ursache war (§ 28 Abs 2). Änderungen der
    Einkommensverhältnisse sind binnen zwei Wochen anzuzeigen (§ 28 Abs 1). -/
theorem einkommen_nicht_gemeldet :
    Rueckerstattung.rueckerstattung ⟨2026, 3, 1⟩ .ja .ja .nein .nein = some .ja := by decide +kernel

/-- **Frage:** Ich bin in Oberösterreich in eine andere Bezirkshauptmannschaft gezogen. Wird deshalb meine Hilfe im Pflegeheim eingestellt?
    **Antwort:** Nein, wenn es sich um Hilfe im Sinn des § 17 Abs 5 (Heim) handelt; bei anderer Hilfe nach dem Oö. Sozialhilfegesetz schon (§ 27 Abs 1). -/
theorem umzug_bezirk :
    Rueckerstattung.folge false true true false ≠ .einstellen ∧ Rueckerstattung.folge false true false false = .einstellen := by
  decide

/-- **Frage:** Kann ich in Oberösterreich für eine Beratung nach dem Sozialhilfegesetz zu einem Kostenbeitrag herangezogen werden?
    **Antwort:** Nein. Für persönliche Hilfe in Form von Beratung darf kein Kostenbeitrag verlangt werden (§ 9 Abs 3). -/
theorem beratung_kostenlos :
    Leistung.beitragspflichtig ⟨2026, 1, 1⟩ .beratung false = some false := by decide +kernel

/-- **Frage:** Ich brauche wegen meines Alters Pflege, die man nicht anders abdecken kann, aber das Heim hat mir noch keinen Platz
    zugesagt. Habe ich in Oberösterreich schon ein Recht auf den Heimplatz?
    **Antwort:** Nein. Der Rechtsanspruch nach § 17 Abs 5 verlangt auch die Zusicherung der Einrichtung. -/
theorem ohne_zusage_kein_recht :
    Leistung.rechtsanspruchHeim ⟨2026, 1, 1⟩ .ja .ja .nein false = some .nein := by decide +kernel

/-- **Frage:** Mein Vater hat 2015 in Oberösterreich Hilfe nach dem Sozialhilfegesetz bekommen. Sagt das Modell, ob er sie nach der damaligen Regel aus seinem
    Vermögen ersetzen musste?
    **Antwort:** Offen. Die Fassungen vor 2018 sind nicht modelliert; für einen Entscheidungstag davor gibt das Modell keine Antwort. -/
theorem vor_2018_nicht_modelliert :
    Ersatz.empfaengerPflicht ⟨2017, 12, 31⟩ .ja .nein = none := by decide +kernel

end AustrianLawLean.Fragen.SozialhilfeOberoesterreich
