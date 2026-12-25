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

/-- **Frage:** Sie betreiben in Kärnten einen Aufzug. Muss die Behörde eine zusätzliche Überprüfung anordnen, wenn sie aus
    Sicherheitsgründen nötig ist?
    **Antwort:** Nein, sie darf es, muss aber nicht. Ordnet sie die Überprüfung nach dem Kärntner Aufzugsgesetz an, geht das auf
    Ihre Kosten. -/
theorem ktn_ausserordentlich :
    KtnAG.Betrieb.ausserordentlich ⟨2027, 1, 1⟩ .ja = .darfAufKostenBetreiber := by decide

/-- **Frage:** Sie sind Eigentümer eines Aufzugs in Niederösterreich. Muss die Baubehörde eine zusätzliche Überprüfung anordnen,
    wenn sie aus Sicherheitsgründen nötig ist?
    **Antwort:** Ja, nach der NÖ Aufzugsordnung 2016 muss sie das. Die Kosten tragen Sie als Eigentümer. -/
theorem noe_ausserordentlich :
    NOeAufzO.Betrieb.ausserordentlich ⟨2027, 1, 1⟩ .ja = .mussAufKostenEigentuemer := by decide

/-- **Frage:** Sie betreiben in Tirol einen Aufzug, und die Behörde hat eine zusätzliche Überprüfung angeordnet. Zahlen Sie auch
    dann, wenn dabei keine Mängel gefunden werden?
    **Antwort:** Offen. Das Tiroler Aufzugs- und Hebeanlagengesetz verpflichtet Sie zur Zahlung, wenn Mängel festgestellt werden,
    und sagt zum anderen Fall nichts. -/
theorem tir_kosten_ohne_maengel : TirAufzHG.Betrieb.betreiberTraegtKosten ⟨2027, 1, 1⟩ false = .offen := by decide

/-- **Frage:** Ihr Aufzug in Niederösterreich wurde gesperrt, weil niemand für seine Betreuung zuständig war. Muss die Sperre
    aufgehoben werden, sobald ein Prüfbefund in Ordnung ist?
    **Antwort:** Nein. Nach der NÖ Aufzugsordnung 2016 müssen Sie außerdem nachweisen, dass die Betreuung jetzt ausreichend
    gesichert ist. -/
theorem noe_sperre_betreuung : NOeAufzO.Betrieb.sperreAufzuheben ⟨2027, 1, 1⟩ true true false = some false := by decide

/-- **Frage:** Die Behörde in Kärnten hat Ihnen den Betrieb eines Aufzugs untersagt. Dürfen Sie ihn wieder benützen, sobald der
    Aufzugsprüfer die Behebung der Mängel bestätigt hat?
    **Antwort:** Nein. Nach dem Kärntner Aufzugsgesetz müssen Sie zuerst warten, bis die Behörde das Verbot aufgehoben hat. -/
theorem ktn_nach_untersagung : KtnAG.Betrieb.wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true false = some false := by decide

/-- **Frage:** Ein Güteraufzug in Ihrem Haus in Tirol läuft ohne Wärter und ohne Betreuungsunternehmen; das Haus ist keine
    gewerbliche Betriebsanlage, und es ist kein Hubtisch nur für Güter. Muss die Behörde den Betrieb verbieten?
    **Antwort:** Ja, das Tiroler Aufzugs- und Hebeanlagengesetz verlangt das mit Bescheid. In gewerblichen Betriebsanlagen gilt
    dieses Gesetz nicht. -/
theorem tir_ohne_waerter : TirAufzHG.Betrieb.untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, false, false, false, true⟩ = some true := by decide

/-- **Frage:** Sie sind in einem Personenaufzug in Niederösterreich eingeschlossen. Reicht es, wenn der Wärter 40 Minuten nach
    Ihrem Notruf eintrifft?
    **Antwort:** Nein. Die NÖ Aufzugstechnikverordnung 2017 erlaubt höchstens 30 Minuten. -/
theorem noe_befreiung : NOeAufzO.Betrieb.befreiungRechtzeitig ⟨2027, 1, 1⟩ 40 .ja = .nein := by decide

/-- **Frage:** Ihr alter Personenaufzug von 1970 in Niederösterreich hat kein CE-Zeichen und wurde nicht umgebaut. Reicht eine
    Sicherheitsprüfung erst im Jänner 2019?
    **Antwort:** Nein. Die Frist nach der NÖ Aufzugstechnikverordnung 2017 lief am 31. Dezember 2018 ab. -/
theorem noe_baujahr_1970 :
    NOeAufzO.Sicherheitspruefung.pruefungRechtzeitig ⟨true, false, false, 1970, false⟩ ⟨2019, 1, 2⟩ = .nein := by decide +kernel

/-- **Frage:** Ihr Personenaufzug in Tirol hat kein CE-Zeichen und fährt genau 0,15 Meter je Sekunde. Müssen Sie ihn
    sicherheitstechnisch prüfen lassen?
    **Antwort:** Nein. Die Prüfpflicht beginnt erst, wenn er schneller fährt. -/
theorem tir_geschwindigkeit :
    TirAufzHG.Sicherheitspruefung.pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, 15, false, false, false, 1990, false⟩ = .nein := by decide

/-- **Frage:** Sie betreiben in Kärnten einen alten Aufzug ohne CE-Zeichen, der nicht nach der
    Aufzüge-Sicherheitsverordnung in Verkehr gebracht wurde. War die Prüfung am 1. Mai 2013 noch rechtzeitig?
    **Antwort:** Nein. Die Frist nach der Kärntner Aufzugsverordnung endete am 30. April 2013. -/
theorem ktn_pruefung_2013 :
    KtnAG.Sicherheitspruefung.pruefungRechtzeitig ⟨true, false, false⟩ ⟨2013, 5, 1⟩ = .nein := by decide +kernel

/-- **Frage:** Jemand betreibt in Niederösterreich einen Aufzug trotz Gefahr weiter, und die Tat gehört vor ein Strafgericht.
    Kommt dafür zusätzlich eine Verwaltungsstrafe nach der NÖ Aufzugsordnung 2016 in Betracht?
    **Antwort:** Nein. Diese Verwaltungsstrafe gibt es nur, wenn die Tat nicht vor ein Strafgericht gehört. -/
theorem noe_gerichtlich : NOeAufzO.Betrieb.strafrahmen ⟨2027, 1, 1⟩ .trotzGebrechenBetrieben true = none ∧
    (NOeAufzO.Betrieb.strafrahmen ⟨2027, 1, 1⟩ .trotzGebrechenBetrieben false).isSome = true := by decide

end AustrianLawLean.Fragen.Aufzugsbetrieb
