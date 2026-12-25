import AustrianLawLean.TirHPG.Betrieb
import AustrianLawLean.TirHPG.Hilfeleistung
import AustrianLawLean.TirHPG.Kostenersatz
import AustrianLawLean.WrWWPG.Bewohner
import AustrianLawLean.WrWWPG.Strafen
import AustrianLawLean.KtnHG.Bewohner
import AustrianLawLean.KtnHG.Strafen

/-!
# Fragen: Rechte und Pflichten rund um Heime in Tirol, Wien und Kärnten

Beispielfragen an die vertieften Module zum Landes-Heimrecht (THPG, WWPG, K-HG). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Wo der Text offen lässt, ist die Antwort ‚Offen‘. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeimeVertiefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Tirol -/

open TirHPG.Betrieb in
/-- **Frage:** Sie wohnen in Tirol in einem Heim mit 80 Bewohnern. Acht von Ihnen wollen eine Bewohnerversammlung. Reicht das?
    **Antwort:** Ja. Ein Zehntel von 80 sind acht Personen, und mindestens fünf sind es auch. Sieben wären zu wenig. -/
theorem frage_versammlung :
    versammlungZuVeranlassen ⟨2026, 3, 1⟩ 80 8 = some true ∧ versammlungZuVeranlassen ⟨2026, 3, 1⟩ 80 7 = some false := by
  decide +kernel

open TirHPG.Betrieb in
/-- **Frage:** Sie pflegen in einem Heim in Tirol. Dürfen Sie von einer Bewohnerin 500 Euro als Dank annehmen?
    **Antwort:** Offen, ob 500 Euro als geringer Wert gelten. Ist der Betrag gering, dürfen Sie ihn annehmen. Sonst geht das nur
    mit einem Notariatsakt für einen wohltätigen oder gemeinnützigen Zweck. -/
theorem frage_geschenk :
    zuwendungZulaessig ⟨2026, 3, 1⟩ .offen false .nein = some .offen ∧ zuwendungZulaessig ⟨2026, 3, 1⟩ .ja false .nein = some .ja ∧
      zuwendungZulaessig ⟨2026, 3, 1⟩ .nein false .nein = some .nein ∧ zuwendungZulaessig ⟨2026, 3, 1⟩ .nein true .ja = some .ja := by
  decide +kernel

open TirHPG.Hilfeleistung in
/-- **Frage:** Ihre Mutter ist am 2. März 2026 in Tirol ins Pflegeheim gezogen, und den Antrag auf Hilfe stellen Sie erst am 3. September 2026. Gibt es die Leistung ab dem Einzug?
    **Antwort:** Nein, erst ab dem Antragstag. Die sechs Monate endeten am 2. September 2026. Das gilt, wenn Ihre Mutter beim
    Einzug geschäftsfähig war. -/
theorem frage_heim_antrag_zu_spaet :
    anspruchsBeginn .stationaerePflege ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ = some .abAntrag ∧
      anspruchsBeginn .stationaerePflege ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ = some .abAufnahme := by decide +kernel

open TirHPG.Hilfeleistung in
/-- **Frage:** Sie haben in Tirol am 10. März 2025 auf eine Unterhaltszahlung verzichtet, als Sie schon pflegebedürftig waren. Kann man Ihnen deshalb am 11. März 2030 noch die stationäre Pflege versagen?
    **Antwort:** Nein. Diese Versagung endet fünf Jahre nach dem Verzicht. Bei der stationären Betreuung gibt es diese Grenze
    nicht. Andere Gründe, etwa fehlende Mitwirkung, bleiben. -/
theorem frage_verzicht :
    versagungErlaubt .stationaerePflege false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some false ∧
      versagungErlaubt .stationaereBetreuung false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some true ∧
      versagungErlaubt .stationaerePflege true (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some true := by decide +kernel

open TirHPG.Kostenersatz in
/-- **Frage:** Ihr Vater bekommt in Tirol Hilfe zur Pflege im Heim. Müssen Sie als sein Kind die Kosten ersetzen?
    **Antwort:** Nein, das Land Tirol darf von Ihnen keinen Kostenersatz verlangen. Unterhalt an Ihren Vater können Sie aber
    trotzdem schulden. Diesen Anspruch muss Ihr Vater grundsätzlich selbst geltend machen. Auf das Vermögen von Angehörigen darf
    für die Heimkosten nicht zugegriffen werden. -/
theorem frage_kinder :
    ersatzpflichtDritter .stationaerePflege .kind .ja .keinVermoegen ⟨2026, 5, 1⟩ = some .nein ∧
      geht_ueber .stationaerePflege true .kind true .keinVermoegen ⟨2026, 5, 1⟩ = some .nein ∧
      ersatzpflichtDritter .stationaerePflege .unterhaltspflichtiger .ja .vermoegen ⟨2026, 5, 1⟩ = some .nein := by
  decide +kernel

open TirHPG.Kostenersatz in
/-- **Frage:** Das Land Tirol verlangt im Jänner 2030 Kostenersatz für Hilfe aus dem Jahr 2026. Geht das noch?
    **Antwort:** Nein, die Frist endet in der Regel am 31. Dezember 2029. Das gilt für Ansprüche, die nicht im Grundbuch
    gesichert sind. War die Frist gehemmt oder unterbrochen, ist es offen. -/
theorem frage_heim_verjaehrung :
    nichtVerjaehrt 2026 ⟨2029, 12, 31⟩ false = some .ja ∧ nichtVerjaehrt 2026 ⟨2030, 1, 5⟩ false = some .nein ∧
      nichtVerjaehrt 2026 ⟨2030, 1, 5⟩ true = some .offen := by decide +kernel

open TirHPG.Hilfeleistung in
/-- **Frage:** Sie haben einmal auf eine Unterhaltszahlung verzichtet. Kann man Ihnen deshalb in Tirol die mobile Pflege zu Hause versagen?
    **Antwort:** Nein. Ein Verzicht sperrt die mobile Pflege nicht. Fehlende Mitwirkung kann aber seit 1. September 2024 ein
    Grund sein. -/
theorem frage_mobile_pflege :
    versagungErlaubt .ambulant false (some ⟨2025, 3, 10⟩) ⟨2026, 1, 1⟩ = some false ∧
      versagungErlaubt .ambulant true none ⟨2026, 1, 1⟩ = some true := by decide +kernel

/-! ## Wien -/

open WrWWPG.Bewohner in
/-- **Frage:** Ihr Wiener Heim ist für genau 50 Bewohner da. Braucht es eine Bewohnerservicestelle?
    **Antwort:** Nein, erst ab 51. Gemeint ist, für wie viele Menschen das Heim bestimmt ist. Versammlungen und die Wahl von
    Vertretern stehen Ihnen aber schon ab 50 Personen zu. -/
theorem frage_fuenfzig :
    servicestelleNoetig ⟨2026, 3, 1⟩ 50 = some false ∧ servicestelleNoetig ⟨2026, 3, 1⟩ 51 = some true ∧
      versammlungsrecht ⟨2026, 3, 1⟩ 50 = some .ja := by decide +kernel

open WrWWPG.Bewohner in
/-- **Frage:** Sie führen ein Heim in Wien. Reicht es, den Statistikbericht über 2027 erst am 1. März 2028 abzugeben?
    **Antwort:** Nein. Er muss bis spätestens Ende Februar beim Magistrat sein. 2028 ist ein Schaltjahr, also bis Dienstag, 29. Februar. -/
theorem frage_statistik : statistikEnde 2027 = ⟨2028, 2, 29⟩ := by decide +kernel

open WrWWPG.Strafen in
/-- **Frage:** Ein Heim in Wien lässt die Aufsicht nicht herein. Kann die Strafe höher als 20.000 Euro sein?
    **Antwort:** Nein, höchstens 20.000 Euro. Wird die Strafe nicht bezahlt, sind bis zu sechs Wochen Haft möglich. -/
theorem frage_aufsicht :
    hoechstEuro .aufsichtNichtErmoeglicht = 20000 ∧ hoechstErsatzTage .aufsichtNichtErmoeglicht = 42 := by decide

/-! ## Kärnten -/

open KtnHG.Bewohner in
/-- **Frage:** Ihr Heim in Kärnten erhöht zum 1. April 2026 die Tarife und sagt es Ihnen am 10. März 2026. Ist das rechtzeitig?
    **Antwort:** Nein. Der Heimvertrag muss vorsehen, dass Erhöhungen mindestens vier Wochen vorher bekanntgegeben werden.
    Spätestens am 4. März wäre rechtzeitig gewesen. Das gilt, wenn die Bewilligung das Heim nicht davon befreit. -/
theorem frage_tarif :
    tariferhoehungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = some false ∧
      tariferhoehungRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ = some true := by decide +kernel

open KtnHG.Bewohner in
/-- **Frage:** Sie arbeiten in einem gemeinnützigen Heim in Kärnten. Dürfen Sie ein größeres Geldgeschenk ohne Notariatsakt annehmen?
    **Antwort:** Nein. Ihr Vertrag muss Ihnen das verbieten, auch wenn das Heim gemeinnützig ist. Das gilt, wenn die Klausel im
    Vertrag steht, das Geschenk nicht gering ist und die Bewilligung das Heim nicht davon befreit. -/
theorem frage_mitarbeiterin : beschaeftigteDarfAnnehmen ⟨2026, 3, 1⟩ .nein false = some .nein := by decide +kernel

open KtnHG.Strafen in
/-- **Frage:** Sie führen in Kärnten ein Heim ohne Bewilligung und zahlen die Strafe nicht. Müssen Sie dafür ins Gefängnis?
    **Antwort:** Nein, das Heimgesetz verbietet eine Haft statt der Geldstrafe. Die Strafe liegt beim ersten Mal zwischen 3.000 und 30.000 Euro.
    Bei Heimen für höchstens neun Personen, die nicht überwiegend Hilfe brauchen, ist der Rahmen halb so hoch. -/
theorem frage_haft :
    ersatzfreiheitsstrafeErlaubt 42 = false ∧ rahmenEuro .a false = (3000, 30000) ∧ rahmenEuro .b false = (1500, 15000) := by decide

end AustrianLawLean.Fragen.HeimeVertiefung
