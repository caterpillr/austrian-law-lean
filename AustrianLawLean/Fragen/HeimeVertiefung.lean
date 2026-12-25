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
/-- **Frage:** In unserem Heim in Tirol leben 80 Menschen. Acht von uns wollen eine Bewohnerversammlung. Reicht das?
    **Antwort:** Ja. Ein Zehntel von 80 sind acht, und mindestens fünf Personen sind es auch (§ 7 Abs 5 THPG). Sieben wären zu wenig. -/
theorem frage_versammlung :
    versammlungZuVeranlassen ⟨2026, 3, 1⟩ 80 8 = some true ∧ versammlungZuVeranlassen ⟨2026, 3, 1⟩ 80 7 = some false := by
  decide +kernel

open TirHPG.Betrieb in
/-- **Frage:** Darf eine Pflegerin in Tirol von einer Bewohnerin 500 Euro als Dank annehmen?
    **Antwort:** Nein, wenn 500 Euro nicht ‚geringer Wert‘ sind und kein Notariatsakt für einen wohltätigen oder gemeinnützigen Zweck vorliegt (§ 12 THPG). Ob der Betrag gering ist, sagt das Gesetz nicht in Zahlen, das Modell setzt es hier voraus. -/
theorem frage_geschenk : zuwendungZulaessig ⟨2026, 3, 1⟩ .nein false .nein = some .nein := by decide +kernel

open TirHPG.Hilfeleistung in
/-- **Frage:** Meine Mutter ist am 2. März 2026 in Tirol ins Pflegeheim gezogen. Den Antrag auf Hilfe zur Pflege stellen wir erst am 3. September 2026. Gibt es die Leistung ab dem Einzug?
    **Antwort:** Nein, erst ab dem Antragstag: Die sechs Monate des § 26 Abs 1 THPG endeten am 2. September 2026. **Annahmen:** Sie war bei der Aufnahme geschäftsfähig, und die Aufnahme liegt nach dem 1. September 2024. -/
theorem frage_heim_antrag_zu_spaet :
    anspruchsBeginn ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ = some .abAntrag := by decide +kernel

open TirHPG.Hilfeleistung in
/-- **Frage:** Ich habe in Tirol am 10. März 2025 auf eine Unterhaltszahlung verzichtet, als ich schon pflegebedürftig war. Kann man mir wegen dieses Verzichts am 11. März 2030 noch die stationäre Pflege versagen?
    **Antwort:** Nein, für die stationäre Pflege ist die Versagung auf fünf Jahre ab dem Verzicht befristet (§ 30 Abs 2 THPG). Für die stationäre Betreuung nennt das Gesetz diese Befristung nicht; mobile Pflege sperrt ein Verzicht gar nicht. Andere Versagungsgründe, etwa fehlende Mitwirkung, bleiben. -/
theorem frage_verzicht :
    versagungErlaubt .stationaerePflege false (some ⟨2025, 3, 10⟩) ⟨2030, 3, 11⟩ = some false := by decide +kernel

open TirHPG.Kostenersatz in
/-- **Frage:** Mein Vater bekommt in Tirol Hilfe zur Pflege. Muss ich als sein Kind die Kosten ersetzen?
    **Antwort:** Nein. Kinder, Enkelkinder und Großeltern sind nach § 34 Abs 3 THPG nicht zum Kostenersatz verpflichtet. **Annahme:** Es geht um den Kostenersatz nach diesem Gesetz, nicht um Ihren eigenen Vertrag. Andere Ansprüche Ihres Vaters gegen Sie als Unterhalt, etwa aus einem Übergabsvertrag, können auf das Land übergehen (§ 35 THPG). -/
theorem frage_kinder :
    ersatzpflichtDritter .stationaerePflege .kind .ja ⟨2026, 5, 1⟩ = some .nein := by decide +kernel

open TirHPG.Kostenersatz in
/-- **Frage:** Bis wann kann das Land Tirol Kostenersatz (§§ 33 und 34 THPG) für Leistungen aus dem Jahr 2026 verlangen, der nicht im Grundbuch gesichert ist?
    **Antwort:** Offen, wenn eine Hemmung oder Unterbrechung im Spiel ist; sonst bis zum 31. Dezember 2029, drei Jahre nach Ablauf des Jahres 2026 (§ 36 THPG). Für die Rückerstattung zu Unrecht bezogener Leistungen (§ 31) gilt diese Frist nicht. -/
theorem frage_heim_verjaehrung :
    nichtVerjaehrt 2026 ⟨2029, 12, 31⟩ false = some .ja ∧ nichtVerjaehrt 2026 ⟨2030, 1, 5⟩ false = some .nein ∧
      nichtVerjaehrt 2026 ⟨2030, 1, 5⟩ true = some .offen := by decide +kernel

open TirHPG.Hilfeleistung in
/-- **Frage:** Ich habe einmal auf eine Unterhaltszahlung verzichtet. Kann man mir deshalb die mobile Pflege zu Hause in Tirol versagen?
    **Antwort:** Nein. Für die mobile Pflege gilt § 30 Abs 1 lit b THPG nicht (§ 26 Abs 2). Fehlende Mitwirkung kann aber seit 1. September 2024 zur Versagung führen. -/
theorem frage_mobile_pflege :
    versagungErlaubt .ambulant false (some ⟨2025, 3, 10⟩) ⟨2026, 1, 1⟩ = some false ∧
      versagungErlaubt .ambulant true none ⟨2026, 1, 1⟩ = some true := by decide +kernel

/-! ## Wien -/

open WrWWPG.Bewohner in
/-- **Frage:** Unser Wiener Heim hat genau 50 Bewohner. Brauchen wir eine Bewohnerservicestelle?
    **Antwort:** Nein, die ist erst ab 51 vorgesehen (§ 5 Abs 1 WWPG: ‚mehr als 50‘). Gemeint ist, für wie viele Bewohner das Heim bestimmt ist, nicht die momentane Belegung. Ein Recht auf Versammlungen und Vertreterwahlen gibt § 4 Abs 2 Z 19 aber schon ‚ab 50 Personen‘. -/
theorem frage_fuenfzig :
    servicestelleNoetig ⟨2026, 3, 1⟩ 50 = some false ∧ versammlungsrecht ⟨2026, 3, 1⟩ 50 = some .ja := by decide +kernel

open WrWWPG.Bewohner in
/-- **Frage:** Bis wann muss ein Wiener Heim den Statistikbericht über 2027 abgeben?
    **Antwort:** Bis Dienstag, 29. Februar 2028: ‚bis spätestens Ende Februar des Folgejahres‘ (§ 19 Abs 1 WWPG), und 2028 ist ein Schaltjahr. -/
theorem frage_statistik : statistikEnde 2027 = ⟨2028, 2, 29⟩ := by decide +kernel

open WrWWPG.Strafen in
/-- **Frage:** Ein Heim in Wien lässt die Aufsicht nicht hinein. Wie hoch kann die Strafe sein?
    **Antwort:** Offen ist die Höhe im Einzelfall; höchstens 20.000 Euro (ersatzweise sechs Wochen), § 31 Abs 1 Z 1 WWPG. -/
theorem frage_aufsicht :
    hoechstEuro .aufsichtNichtErmoeglicht = 20000 ∧ hoechstErsatzTage .aufsichtNichtErmoeglicht = 42 := by decide

/-! ## Kärnten -/

open KtnHG.Bewohner in
/-- **Frage:** Unser Kärntner Heim erhöht zum 1. April 2026 die Tarife und sagt es am 10. März 2026. Ist das rechtzeitig?
    **Antwort:** Nein. § 6 Abs 2 lit g K-HG verlangt mindestens vier Wochen; der 10. März ist zu spät, spätestens am 4. März. **Annahme:** Der Bewilligungsbescheid sieht von dieser Pflicht nicht ab (§ 16 Abs 11 K-HG). -/
theorem frage_tarif :
    tariferhoehungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = some false ∧
      tariferhoehungRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ = some true := by decide +kernel

open KtnHG.Bewohner in
/-- **Frage:** Darf eine Mitarbeiterin eines gemeinnützigen Kärntner Heims ein größeres Geldgeschenk ohne Notariatsakt annehmen?
    **Antwort:** Nein. Die Verträge des Trägers mit den Beschäftigten müssen sie an das Verbot binden, unabhängig von der Art des Trägers (§ 6 Abs 2 lit j Z 2 K-HG). **Annahme:** Der Vertrag enthält die vorgeschriebene Verpflichtung, der Wert ist nicht gering, und der Bewilligungsbescheid sieht von dieser Pflicht nicht ab (§ 16 Abs 11 K-HG). -/
theorem frage_mitarbeiterin : beschaeftigteDarfAnnehmen ⟨2026, 3, 1⟩ .nein false = some .nein := by decide +kernel

open KtnHG.Strafen in
/-- **Frage:** Kann man in Kärnten für das Führen eines Heims ohne Bewilligung ins Gefängnis kommen, wenn man die Strafe nicht zahlt?
    **Antwort:** Nein, § 20 Abs 3 K-HG verbietet Ersatzfreiheitsstrafen. Die Geldstrafe liegt beim ersten Mal zwischen 3.000 und 30.000 Euro (für Einrichtungen nach § 16 Abs 2a zwischen 1.500 und 15.000). **Annahme:** Es geht um die Verwaltungsstrafe nach dem K-HG, nicht um eine gerichtlich strafbare Tat. -/
theorem frage_haft :
    ersatzfreiheitsstrafeErlaubt 42 = false ∧ rahmenEuro .a false = (3000, 30000) := by decide

end AustrianLawLean.Fragen.HeimeVertiefung
