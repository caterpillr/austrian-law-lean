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

/-- **Frage (Kärnten):** Muss die Behörde eine außerordentliche Überprüfung anordnen, wenn sie aus Sicherheitsgründen nötig ist?
    **Nein**, § 8 Abs 5 K-AG sagt „kann“; sie darf, auf Kosten des Betreibers. -/
theorem ktn_ausserordentlich :
    KtnAG.Betrieb.ausserordentlich ⟨2027, 1, 1⟩ .ja = .darfAufKostenBetreiber := by decide

/-- **Frage (Niederösterreich):** Muss die Baubehörde sie anordnen, wenn sie aus Sicherheitsgründen nötig ist? **Ja**,
    § 8 Abs 1 NÖ AO 2016: „hat … anzuordnen“, auf Kosten des Eigentümers. -/
theorem noe_ausserordentlich :
    NOeAufzO.Betrieb.ausserordentlich ⟨2027, 1, 1⟩ .ja = .mussAufKostenEigentuemer := by decide

/-- **Frage (Tirol):** Zahlt der Betreiber die außerordentliche Überprüfung auch, wenn keine Mängel gefunden werden? **Offen**:
    § 10 Abs 5 ordnet die Kostentragung nur an, wenn Mängel festgestellt werden, und schweigt sonst. -/
theorem tir_kosten_ohne_maengel : TirAufzHG.Betrieb.betreiberTraegtKosten ⟨2027, 1, 1⟩ false = .offen := by decide

/-- **Frage (Niederösterreich):** Wird ein seit 2027 gesperrter Aufzug wieder freigegeben, sobald der Befund positiv ist, wenn
    er wegen fehlender Betreuung gesperrt wurde? **Nein**, nicht ohne nachgewiesene Vorsorge (§ 11 Abs 2 letzter Satz). -/
theorem noe_sperre_betreuung : NOeAufzO.Betrieb.sperreAufzuheben ⟨2027, 1, 1⟩ true true false = some false := by decide

/-- **Frage (Kärnten):** Darf der Aufzug nach einer Untersagung wieder benützt werden, sobald der Aufzugsprüfer die Mängelbehebung
    bestätigt hat? **Nein**, erst wenn die Behörde die Untersagung aufgehoben hat (§ 10 Abs 2 letzter Satz). -/
theorem ktn_nach_untersagung : KtnAG.Betrieb.wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true false = some false := by decide

/-- **Frage (Tirol):** Kann die Behörde den Betrieb eines Güteraufzugs untersagen, für den weder ein Wärter noch ein
    Betreuungsunternehmen bestellt ist? **Ja**, sie hat ihn mit Bescheid zu untersagen (§ 12 Abs 3 lit e). -/
theorem tir_ohne_waerter : TirAufzHG.Betrieb.untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, false, false, false, true⟩ = some true := by decide

/-- **Frage (Niederösterreich):** Reicht es, wenn der Wärter 40 Minuten nach dem Notruf bei den Eingeschlossenen ist?
    **Nein**, mehr als 30 Minuten dürfen nicht vergehen (§ 17 Abs 2 NÖ ATV 2017). -/
theorem noe_befreiung : NOeAufzO.Betrieb.befreiungRechtzeitig ⟨2027, 1, 1⟩ 40 .ja = .nein := by decide

/-- **Frage (Niederösterreich):** Aufzug von 1970 ohne CE-Kennzeichnung, sicherheitstechnische Prüfung erst im Jänner 2019: noch
    rechtzeitig? **Nein**, die Frist lief am 31. Dezember 2018 ab (§ 13 Abs 2 NÖ ATV 2017; nicht umgebaut). -/
theorem noe_baujahr_1970 :
    NOeAufzO.Sicherheitspruefung.pruefungRechtzeitig ⟨true, false, false, 1970, false⟩ ⟨2019, 1, 2⟩ = .nein := by decide +kernel

/-- **Frage (Tirol):** Muss ein Personenaufzug ohne CE-Kennzeichnung mit 0,15 m/s sicherheitstechnisch geprüft werden?
    **Nein**, erst bei mehr als 0,15 m/s. -/
theorem tir_geschwindigkeit :
    TirAufzHG.Sicherheitspruefung.pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, 15, false, false, false, 1990, false⟩ = .nein := by decide

/-- **Frage (Kärnten):** War die Prüfung eines alten Aufzugs (nicht nach ASV, ohne CE) am 1. Mai 2013 noch rechtzeitig?
    **Nein**, die Frist endete am 30. April 2013 (§ 3 K-AV). -/
theorem ktn_pruefung_2013 :
    KtnAG.Sicherheitspruefung.pruefungRechtzeitig ⟨true, false, false⟩ ⟨2013, 5, 1⟩ = .nein := by decide +kernel

/-- **Frage (Niederösterreich):** Ist eine gerichtlich strafbare Tat zusätzlich mit der Verwaltungsstrafe des § 16 bedroht?
    **Nein**, § 16 Abs 1 gilt nur, „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
    Handlung bildet“. -/
theorem noe_gerichtlich : NOeAufzO.Betrieb.strafrahmen ⟨2027, 1, 1⟩ .trotzGebrechenBetrieben true = none := by decide

end AustrianLawLean.Fragen.Aufzugsbetrieb
