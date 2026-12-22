import AustrianLawLean.StmkFischG.Fangregeln

/-!
# Fragen: Fischerei in der Steiermark

Beispielfragen an die Module `StmkFischG.Fischerkarte` und `StmkFischG.Fangregeln`. Die Antworten gelten im Modell (siehe
Dateiköpfe der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiSteiermark

open StmkFischG Fischerkarte Fangregeln

/-- **Frage:** Ich löse meine steirische Fischerkarte im Dezember 2026 für das Jahr 2026 und im Jahr 2027 für 2027. Wie
    viel kostet sie jeweils, wenn ich keine Ermäßigung habe?
    **Antwort:** 29,00 Euro für das Kalenderjahr 2026 und 40,50 Euro für 2027. Der höhere Betrag steht seit 1. 9. 2026 im
    Gesetz, gilt aber „erstmals für das Kalenderjahr 2027“ (§ 9 Abs 5 und § 30 Abs 9 Stmk. Fischereigesetz 2000).
    Der Betrag für 2027 ist der Gesetzesbetrag; eine Anpassung durch Verordnung der Landesregierung nach § 9 Abs 5a ist nicht gefunden (nicht modelliert). -/
theorem frage_kartenpreis :
    abgabeFischerkarte 2026 = .betrag 2900 ∧ abgabeFischerkarte 2027 = .gesetzesbetrag 4050 := by
  decide

/-- **Frage:** Meine Tochter ist zwölf und möchte mit mir angeln. Sie hat keine Fischerkarte. Darf sie, und darf sie auch
    allein am Wasser fischen?
    **Antwort:** Ja, aber nur in Begleitung und unter Aufsicht eines berechtigten Fischers: Wer das 14. Lebensjahr noch nicht
    vollendet hat, darf den Fischfang ohne Fischerkarte nur so ausüben (§ 9 Abs 1 Stmk. Fischereigesetz 2000). Nein, allein
    hat sie keine öffentliche Berechtigung. Zusätzlich braucht der Fischfang die Erlaubnis des Fischereiberechtigten (§ 11,
    nicht modelliert). -/
theorem frage_kind_zwoelf :
    berechtigung beispielKind = .ohneKarteUnterAufsicht ∧
    berechtigung { beispielKind with begleitetVonBerechtigtem := false } = .fehlt := by
  decide

/-- **Frage:** Ich habe am 1. Oktober eine Bachforelle von 20 cm gefangen. Verbietet die Verordnung über die
    Schonzeiten die Mitnahme? Und bei einer Regenbogenforelle von 30 cm?
    **Antwort:** Ja bei der Bachforelle: Sie ist vom 16. 9. bis 15. 3. geschont und mit 20 cm unter der Mindestfanglänge
    von 23 cm. Nein bei der Regenbogenforelle: Ihre Schonzeit endet am 15. 3.; mit 30 cm ist sie über dem Mindestmaß von 23 cm.
    Das „Nein“ heißt nur: Diese Verordnung verbietet die Entnahme nicht; eine Erlaubnis folgt daraus nicht (andere
    Vorschriften und Abweichungen der Bezirksverwaltungsbehörde nach § 12 Abs 2 sind nicht modelliert). -/
theorem frage_forellen_oktober :
    entnahme ⟨.bachforelle, ⟨10, 1⟩, 200⟩ = .verbotenBeides ∧
    entnahme ⟨.regenbogenforelle, ⟨10, 1⟩, 300⟩ = .keinVerbotNachVerordnung := by
  decide

/-- **Frage:** Ich habe am 1. August 2027 eine Fischergastkarte bekommen. Bis wann gilt sie, und gilt sie noch am
    29. August 2027?
    **Antwort:** Offen. Das Gesetz sagt „Gültigkeitsdauer von vier Wochen“ (§ 9 Abs 2) und nicht, ob der Ausgabetag mitzählt.
    Zählt er mit, gilt sie bis zum 28. 8. 2027, und am 29. 8. nicht mehr; beginnt die Frist erst mit dem Tag nach der Ausgabe,
    gilt sie bis einschließlich 29. 8. 2027. Bis zum 28. 8. gelten beide Lesarten. -/
theorem frage_gastkarte_vier_wochen :
    gastkarteGueltig .ausgabetagZaehltMit ⟨2027, 8, 1⟩ ⟨2027, 8, 28⟩ = true ∧
    gastkarteGueltig .beginntNachAusgabe ⟨2027, 8, 1⟩ ⟨2027, 8, 28⟩ = true ∧
    gastkarteGueltig .ausgabetagZaehltMit ⟨2027, 8, 1⟩ ⟨2027, 8, 29⟩ = false ∧
    gastkarteGueltig .beginntNachAusgabe ⟨2027, 8, 1⟩ ⟨2027, 8, 29⟩ = true := by
  decide

end AustrianLawLean.Fragen.FischereiSteiermark
