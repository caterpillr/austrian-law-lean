import AustrianLawLean.KtnAG.Betrieb
import AustrianLawLean.KtnAG.Sicherheitspruefung
import AustrianLawLean.NOeAufzO.Betrieb
import AustrianLawLean.NOeAufzO.Sicherheitspruefung
import AustrianLawLean.TirAufzHG.Betrieb
import AustrianLawLean.TirAufzHG.Sicherheitspruefung

/-!
# Fragen zum Betrieb von Aufzügen in Kärnten, Niederösterreich und Tirol

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aufzugsbetrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Aufzüge: Betrieb, Sperre, Prüfung und Strafen -/

/-- **Frage:** In Kärnten: Muss die Behörde eine außerordentliche Überprüfung eines Aufzugs anordnen, wenn sie aus Sicherheitsgründen
    nötig ist?
    **Antwort:** Nein, nach § 8 Abs 5 K-AG „kann“ sie das; sie darf es auf Kosten des Betreibers. -/
theorem ktn_ausserordentlich :
    KtnAG.Betrieb.ausserordentlich ⟨2027, 1, 1⟩ .ja = .darfAufKostenBetreiber := by decide

/-- **Frage:** In Niederösterreich: Muss die Baubehörde eine außerordentliche Überprüfung anordnen, wenn sie aus Sicherheitsgründen
    nötig ist?
    **Antwort:** Ja, nach § 8 Abs 1 NÖ Aufzugsordnung 2016 „hat“ sie das anzuordnen, auf Kosten des Eigentümers. -/
theorem noe_ausserordentlich :
    NOeAufzO.Betrieb.ausserordentlich ⟨2027, 1, 1⟩ .ja = .mussAufKostenEigentuemer := by decide

/-- **Frage:** In Tirol: Zahlt der Betreiber die außerordentliche Überprüfung auch dann, wenn keine Mängel gefunden werden?
    **Antwort:** Offen, § 10 Abs 5 legt dem Betreiber die Kosten auf, wenn Mängel festgestellt werden, und sagt zum anderen Fall nichts. -/
theorem tir_kosten_ohne_maengel : TirAufzHG.Betrieb.betreiberTraegtKosten ⟨2027, 1, 1⟩ false = .offen := by decide

/-- **Frage:** In Niederösterreich: Ein Aufzug wurde wegen fehlender Betreuung gesperrt. Ist die Sperre schon aufzuheben, wenn nur
    ein positiver Befund vorliegt?
    **Antwort:** Nein, nach § 11 Abs 2 muss auch die ausreichende Vorsorge für die Betreuung nachgewiesen sein. -/
theorem noe_sperre_betreuung : NOeAufzO.Betrieb.sperreAufzuheben ⟨2027, 1, 1⟩ true true false = some false := by decide

/-- **Frage:** In Kärnten: Darf ein Aufzug nach einer Untersagung wieder benützt werden, sobald der Aufzugsprüfer die Behebung der
    Mängel bestätigt hat?
    **Antwort:** Nein, erst wenn die Behörde die Untersagung aufgehoben hat (§ 10 Abs 2 letzter Satz K-AG). -/
theorem ktn_nach_untersagung : KtnAG.Betrieb.wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true false = some false := by decide

/-- **Frage:** In Tirol: Muss die Behörde den Betrieb eines Güteraufzugs untersagen, der ohne Wärter und ohne Betreuungsunternehmen
    läuft?
    **Antwort:** Ja, sie hat den Betrieb mit Bescheid zu untersagen (§ 12 Abs 3 lit e). -/
theorem tir_ohne_waerter : TirAufzHG.Betrieb.untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, false, false, false, true⟩ = some true := by decide

/-- **Frage:** In Niederösterreich: Reicht es, wenn der Wärter 40 Minuten nach dem Notruf beim Personenaufzug eintrifft?
    **Antwort:** Nein, es dürfen höchstens 30 Minuten vergehen (§ 17 Abs 2 NÖ Aufzugstechnikverordnung 2017). -/
theorem noe_befreiung : NOeAufzO.Betrieb.befreiungRechtzeitig ⟨2027, 1, 1⟩ 40 .ja = .nein := by decide

/-- **Frage:** In Niederösterreich: Ein nicht umgebauter Personenaufzug von 1970 ohne CE-Kennzeichnung wird erst im Jänner 2019
    sicherheitstechnisch geprüft. Ist das noch rechtzeitig?
    **Antwort:** Nein, die Frist lief am 31. Dezember 2018 ab (§ 13 Abs 2 NÖ Aufzugstechnikverordnung 2017). -/
theorem noe_baujahr_1970 :
    NOeAufzO.Sicherheitspruefung.pruefungRechtzeitig ⟨true, false, false, 1970, false⟩ ⟨2019, 1, 2⟩ = .nein := by decide +kernel

/-- **Frage:** In Tirol: Muss ein Personenaufzug ohne CE-Kennzeichnung, der genau 0,15 m/s fährt, sicherheitstechnisch geprüft werden?
    **Antwort:** Nein, erst bei mehr als 0,15 m/s. -/
theorem tir_geschwindigkeit :
    TirAufzHG.Sicherheitspruefung.pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, 15, false, false, false, 1990, false⟩ = .nein := by decide

/-- **Frage:** In Kärnten: War die Prüfung eines alten Aufzugs, der weder nach der Aufzüge-Sicherheitsverordnung in Verkehr gebracht
    wurde noch ein CE-Kennzeichen trägt, am 1. Mai 2013 noch rechtzeitig?
    **Antwort:** Nein, die Frist endete am 30. April 2013 (§ 3 Kärntner Aufzugsverordnung). -/
theorem ktn_pruefung_2013 :
    KtnAG.Sicherheitspruefung.pruefungRechtzeitig ⟨true, false, false⟩ ⟨2013, 5, 1⟩ = .nein := by decide +kernel

/-- **Frage:** In Niederösterreich: Ist eine gerichtlich strafbare Tat zusätzlich mit der Verwaltungsstrafe nach der Aufzugsordnung
    bedroht?
    **Antwort:** Nein, § 16 Abs 1 gilt nur, „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
    Handlung bildet“. -/
theorem noe_gerichtlich : NOeAufzO.Betrieb.strafrahmen ⟨2027, 1, 1⟩ .trotzGebrechenBetrieben true = none := by decide

end AustrianLawLean.Fragen.Aufzugsbetrieb
