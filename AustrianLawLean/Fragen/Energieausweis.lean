import AustrianLawLean.EAVG.Uebergang
import AustrianLawLean.EAVG.Anwendung
import AustrianLawLean.EAVG.Vorlage
import AustrianLawLean.EAVG.Anzeige
import AustrianLawLean.EAVG.Strafe
import AustrianLawLean.EAVG.Rechtsfolge
import AustrianLawLean.EWG.Begriffe
import AustrianLawLean.EWG.Fernwaerme
import AustrianLawLean.EWG.Verbot

/-!
# Fragen: Energieausweis und Heizung im Neubau

Beispielfragen an die Module von AP 150 (Energieausweis-Vorlage-Gesetz 2012, Erneuerbare-Wärme-Gesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module); Zahlen und Personen sind angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Energieausweis

/-! ## Energieausweis beim Verkauf und bei der Vermietung -/

open EAVG.Vorlage in
/-- **Frage:** Ich lege einem Kaufinteressenten am 9. Dezember 2026 meinen Energieausweis vor, der am 9. Dezember 2016 ausgestellt wurde. Ist er in diesem Moment noch „höchstens zehn Jahre alt“ im Sinn des § 4 Abs 1 EAVG?
    **Antwort:** Ja, im Modell ist ein Ausweis am zehnten Jahrestag seiner Ausstellung noch höchstens zehn Jahre alt; am 10. Dezember 2026 wäre er zu alt (die Gültigkeit von zehn Jahren ab der Erstellung steht in § 10 Abs 2 und § 10a Abs 2 EAVG, das Zählen am Jahrestag ist eine Modellannahme). Ob der Ausweis auch noch zum Tag der Vertragserklärung zehn Jahre alt sein muss („zu diesem Zeitpunkt“), sagt das Gesetz nicht. -/
theorem frage_ausweis_zehn_jahre :
    hoechstensZehnJahreAlt ⟨2016, 12, 9⟩ ⟨2026, 12, 9⟩ = true ∧
    hoechstensZehnJahreAlt ⟨2016, 12, 9⟩ ⟨2026, 12, 10⟩ = false := by
  decide

open EAVG.Anzeige in
/-- **Frage:** Ich stelle am 15. September 2026 ein Inserat für die Vermietung meiner Wohnung auf einer Plattform ein. Mein Energieausweis ist von 2019 und wurde nach der Richtlinie 2010/31/EU erstellt. Reichen im Inserat der Heizwärmebedarf und der Gesamtenergieeffizienz-Faktor?
    **Antwort:** Ja, bei einem Ausweis nach der Richtlinie 2010/31/EU (höchstens zehn Jahre alt) „kann diesfalls wie bisher“ der Heizwärmebedarf und der Gesamtenergieeffizienz-Faktor angegeben werden (§ 10a Abs 2 EAVG). Bei einem Ausweis, der nach der Richtlinie (EU) 2024/1275 erstellt wurde, brauchte das Inserat seit 1. Juli 2026 den Heizwärmebedarf, den Endenergiebedarf und die Gesamtenergieeffizienzklasse (§ 3 EAVG). -/
theorem frage_inserat_alter_ausweis :
    anzeigePruefung ⟨2026, 9, 15⟩ .bestandgabe {} .elektronisch .rl2010 false
      { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = .erfuellt ∧
    anzeigePruefung ⟨2026, 9, 15⟩ .bestandgabe {} .elektronisch .rl2024 false
      { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true }
      = .verletzt [.endenergiebedarf, .gesamtenergieeffizienzklasse] := by
  decide

open EAVG.Strafe in
/-- **Frage:** Der Makler hat unser Verkaufsinserat ohne die Energiekennzahlen veröffentlicht. Er hat uns vorher auf die Pflicht hingewiesen und uns aufgefordert, die Werte zu nennen oder einen Energieausweis einzuholen; wir haben nichts geliefert. Wird der Makler bestraft?
    **Antwort:** Nein, sein Verstoß ist entschuldigt, wenn er den Auftraggeber aufgeklärt und aufgefordert hat und der Auftraggeber nicht nachgekommen ist (§ 9 Abs 1 Satz 2 EAVG). Wir als Verkäufer bleiben strafbar: Geldstrafe bis zu 1 450 Euro (§ 9 Abs 1 Satz 1 EAVG), sofern keine strengere Verwaltungsstrafbestimmung greift. -/
theorem frage_makler_entschuldigt :
    strafbarkeit .neu2026 .anzeigeOhneAngaben .immobilienmakler .keine
      { aufgeklaert := true, aufgefordert := true } = .entschuldigt ∧
    strafbarkeit .neu2026 .anzeigeOhneAngaben .verkaeuferOderBestandgeber .keine
      { aufgeklaert := true, aufgefordert := true } = .strafbar 145000 := by
  decide

set_option maxRecDepth 8192 in
open EAVG.Vorlage in
/-- **Frage:** Wir haben am 24. November 2026 den Kaufvertrag geschlossen. Der Verkäufer muss uns den Energieausweis binnen 14 Tagen aushändigen. Ist der 8. Dezember 2026 der letzte Tag?
    **Antwort:** Nein: Der 14. Tag ist der 8. Dezember 2026, ein Feiertag. Fällt der letzte Tag einer Frist auf einen Sonntag oder anerkannten Feiertag, tritt an dessen Stelle der nächstfolgende Werktag (§ 903 Satz 3 ABGB, gilt nach dem Modell auch für die Leistung „Aushändigen“); die Frist endet also am Mittwoch, 9. Dezember 2026. -/
theorem frage_aushaendigung_frist :
    aushaendigungsende ⟨2026, 11, 24⟩ = ⟨2026, 12, 8⟩ ∧
    aushaendigungsendeMitFeiertagen feiertageBeispiel ⟨2026, 11, 24⟩ = ⟨2026, 12, 9⟩ := by
  decide

/-! ## Heizung im Neubau -/

open EWG.Verbot in
/-- **Frage:** Ein Bauträger errichtet einen neuen Wohnbau mit zwölf Wohnungen und will eine zentrale Gasheizung einbauen. Die Zulassung für die Anlage hat er am 10. Juni 2025 beantragt. Ist das nach dem Erneuerbare-Wärme-Gesetz zulässig?
    **Antwort:** Nein, die Errichtung von Anlagen zur Wärmebereitstellung für neue Baulichkeiten, die mit fossilen Brennstoffen betrieben werden können, ist unzulässig (§ 3 Abs 1 EWG). Die Ausnahme für zentrale Gasanlagen gilt nur, wenn vor dem 29. Februar 2024 eine Zulassung beantragt oder (ohne Zulassungspflicht) das Rechtsgeschäft über den Erwerb abgeschlossen war (§ 3 Abs 2 EWG); bei einem Antrag am 15. Jänner 2024 wäre die Anlage ausgenommen. Eine zentrale Ölheizung wäre in jedem Fall unzulässig. -/
theorem frage_zentrale_gasheizung_neubau :
    zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .brennstoffAnlage .zentral [.gasfoermigFossil],
                    uebergang := { zulassungBeantragtAm := some ⟨2025, 6, 10⟩ } } = .unzulaessig .fossileBrennstoffe ∧
    zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .brennstoffAnlage .zentral [.gasfoermigFossil],
                    uebergang := { zulassungBeantragtAm := some ⟨2024, 1, 15⟩ } } = .ausnahmeUebergang .litB ∧
    zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .brennstoffAnlage .zentral [.fluessigFossil],
                    uebergang := { zulassungBeantragtAm := some ⟨2024, 1, 15⟩ } } = .unzulaessig .fossileBrennstoffe := by
  decide

end AustrianLawLean.Fragen.Energieausweis
