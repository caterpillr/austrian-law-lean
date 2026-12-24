import AustrianLawLean.OoeAWG.Anzeige
import AustrianLawLean.OoeAWG.Sammlung
import AustrianLawLean.OoeAWG.Strafen
import AustrianLawLean.StmkAWG.Strafen
import AustrianLawLean.TirAWG.Strafen
import AustrianLawLean.TirAWG.Feststellung

/-!
# Fragen: Landes-Abfallwirtschaftsgesetze in Oberösterreich, Steiermark und Tirol

Beispielfragen an die Module der Familie Landes-Abfallwirtschaft (Oö. AWG 2009, Stmk. AWG 2004, Tiroler AWG). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesAbfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Unsere Gemeinde in Oberösterreich holt die Biotonne alle drei Wochen ab, ohne dass die Abfälle verlangsamt behandelt werden. Ist das erlaubt?
    **Antwort:** Nein. Bei der Biotonne sind höchstens zwei Wochen zulässig, mit Verlangsamung vier Wochen (§ 5 Abs 3 Oö AWG 2009), außer die Abfälle werden selbst ordnungsgemäß kompostiert. Die Fassung gilt seit dem 18. August 2021. -/
theorem frage_biotonne_drei_wochen :
    OoeAWG.Sammlung.biotonneAbstand ⟨2026, 12, 1⟩ 21 false false = some .unzulaessig := by
  decide

/-- **Frage:** Unsere Anzeige zur Beseitigung von Abfällen aus Niederösterreich geht am 3. März 2026 vollständig ein. Dürfen wir am 18. März 2026 beginnen, wenn die Landesregierung bis dahin nichts untersagt und keinen Auflagenbescheid erlassen hat?
    **Antwort:** Ja. Nach dem Ablauf der 14 Tage darf ohne Untersagung mit der Beseitigung begonnen werden (§ 23 Abs 6 Oö AWG 2009). Die Frist endet am 17. März 2026, an einem Dienstag. Vorausgesetzt ist, dass es sich nicht um gefährliche Abfälle oder andere vom Gesetz ausgenommene Abfälle handelt (§ 3 Oö AWG 2009). -/
theorem frage_anzeige_beginn :
    OoeAWG.Anzeige.beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ false false false = some .ja := by
  decide +kernel

/-- **Frage:** Die Bezirksverwaltungsbehörde verhängt gegen einen Veranstalter in Oberösterreich eine Geldstrafe von 20 000 Euro, weil er kein Abfallkonzept vorgelegt hat. Ist das vom Gesetz gedeckt?
    **Antwort:** Nein. Für diesen Verstoß (§ 25 Abs 3a Oö AWG 2009) liegt die Obergrenze bei 18 000 Euro. -/
theorem frage_veranstalter_strafe :
    OoeAWG.Strafen.imRahmen OoeAWG.Strafen.Absatz.abs3a 20000 = false := by
  decide

/-- **Frage:** Die Bezirksverwaltungsbehörde verhängt in der Steiermark wegen eines Verstoßes gegen das Abfallwirtschaftsgesetz eine Geldstrafe von 40 000 Euro. Ist das zulässig?
    **Antwort:** Nein. Der Strafrahmen nach § 18 Abs 1 Steiermärkisches AWG 2004 liegt bei höchstens 30 000 Euro. -/
theorem frage_stmk_strafe :
    StmkAWG.Strafen.imRahmen 40000 = false := by
  decide

/-- **Frage:** Die Tat in der Steiermark ist zugleich gerichtlich strafbar. Darf die Bezirksverwaltungsbehörde trotzdem nach dem Abfallwirtschaftsgesetz bestrafen?
    **Antwort:** Nein. Ist die Tat gerichtlich strafbar oder nach einer anderen Verwaltungsstrafbestimmung mit strengerer Strafe bedroht, verdrängt sie § 18 Abs 1 (Subsidiarität). Ob das zutrifft, ist eine Tatfrage. -/
theorem frage_stmk_subsidiaer :
    StmkAWG.Strafen.ergebnisAm ⟨2010, 6, 1⟩ true true = .verdraengt := by
  decide

/-- **Frage:** Die Bezirksverwaltungsbehörde übermittelt in Tirol einen Feststellungsbescheid, der am 3. März 2026 bei der Landesregierung einlangt. Darf die Landesregierung ihn am 29. April 2026 noch abändern?
    **Antwort:** Nein, nach § 3 Abs 3 Tiroler AWG nicht mehr, wenn es kein Parteiengehör gab: Die acht Wochen laufen dann bis zum 28. April 2026. Das gilt für einen Bescheid nach Abs 2; eine Abänderung nach § 68 AVG bleibt unberührt. -/
theorem frage_tirol_feststellung :
    TirAWG.Feststellung.abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 29⟩ ⟨2026, 4, 29⟩ 0 = some .nein := by
  decide

/-- **Frage:** In Tirol hat jemand eine Verwaltungsübertretung nach § 20 Abs 1 Tiroler AWG versucht, aber nicht vollendet. Ist der Versuch strafbar, und bis zu welchem Betrag?
    **Antwort:** Ja. Der Versuch ist strafbar (§ 20 Abs 3 Tiroler AWG). Das Modell setzt dafür die Obergrenze der vollendeten Tat, 36 000 Euro, an; das ist eine Lesart, denn das Gesetz nennt für den Versuch keinen eigenen Betrag. -/
theorem frage_tirol_versuch :
    TirAWG.Strafen.versuchHoechstbetrag TirAWG.Strafen.Absatz.abs1 = 36000 := by
  decide

end AustrianLawLean.Fragen.LandesAbfall
