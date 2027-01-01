import AustrianLawLean.TirolStrassenNum.Bezeichnung
import AustrianLawLean.TirolStrassenNum.Nummerierung
import AustrianLawLean.SalzburgHebeanlagen.Hebeanlagen

/-!
# Fragen: Tiroler Verkehrsflächen und Gebäudenummern, Salzburger Hebeanlagen

Beispielfragen an die Module `TirolStrassenNum` (Tiroler Gesetz über die Bezeichnung von Verkehrsflächen und die Nummerierung von
Gebäuden, Gesetzesnummer 20000171) und `SalzburgHebeanlagen` (Salzburger Hebeanlagengesetz, Gesetzesnummer 20001002). Die Antworten
gelten im Modell (siehe Dateikopf der Module), in der Fassung in Kraft am 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AltstadtRest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirolStrassenNum.Nummerierung
open AustrianLawLean.TirolStrassenNum
open AustrianLawLean.SalzburgHebeanlagen

/-! ## Tirol: Nummern und Fristen -/

/-- **Frage:** Muss meine Gemeinde in Tirol mein Wohnhaus mit einer Nummer bezeichnen, und die Garage nebenan auch?
    **Antwort:** Ja beim Wohnhaus, Nein bei der Garage. Die Gemeinde muss Gebäude nummerieren; Garagen und Gartenhäuser nicht (Tiroler Gesetz,
    § 4 Abs 1 Satz 3). -/
example : nummerPflicht false .ja = .ja := rfl

example : nummerPflicht true .ja = .nein := rfl

/-- **Frage:** Bin ich als Eigentümer einer Wohnung in Tirol verpflichtet, die Kennzeichnung meiner Wohnung innerhalb eines Monats zu melden?
    **Antwort:** Ja, binnen einem Monat ab der Kenntlichmachung durch die Gemeinde (§ 4 Abs 8). Fällt das Ende auf einen Samstag, Sonntag
    oder Feiertag, sagt das Gesetz nichts; dann ist es offen. Im Beispiel: Kenntlichmachung am 15. April 2027, Mitteilung am 14. Mai 2027 ist
    rechtzeitig. -/
example : mitteilungRechtzeitigWerktag ⟨2027, 4, 15⟩ ⟨2027, 5, 14⟩ = .ja := by decide

/-- **Frage:** Der Straßenverwalter will in Tirol eine Straße bauen und die Straßentafeln entfernen. Er teilt der Gemeinde den Arbeitsbeginn
    am 1. März 2027 mit, Baubeginn ist der 15. März 2027. Reicht das?
    **Antwort:** Nein. Die Anzeige muss mindestens vier Wochen vorher erfolgen (§ 3 Abs 2). Was daraus folgt, regelt das Gesetz nicht. -/
example : anzeigeFrist ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .nein := by decide

/-! ## Tirol: Strafen -/

/-- **Frage:** Ich habe in Tirol ein Straßenschild von einem Haus abgeschraubt. Kann ich dafür bestraft werden?
    **Antwort:** Ja. Wer Straßentafeln oder Nummernschilder unbefugt entfernt, begeht eine Verwaltungsübertretung (§ 9 Abs 1 lit a), mit
    einer Geldstrafe bis zu 720 Euro. -/
example : strafbar false .nein ⟨2027, 1, 15⟩ .straßentafelOderNummernschild = .ja := by decide

/-! ## Salzburg: Hebeanlagen -/

/-- **Frage:** Fällt ein Aufzug in einem Salzburger Wohnhaus, der zwischen zwei Ebenen senkrecht fährt, unter das Hebeanlagengesetz?
    **Antwort:** Ja, wenn er an starren Führungen fährt und keine Ausnahme des § 1 Abs 1 zutrifft. Die Neigung 90° liegt über 15°
    (§ 2 Z 1). -/
example : istAufzug true true 900 = true := by decide

/-- **Frage:** Ein Baustellenaufzug in Salzburg ist ausgenommen: Fällt er trotzdem unter das Gesetz?
    **Antwort:** Nein. Baustellenaufzüge sind nach § 1 Abs 1 Z 2 vom Gesetz ausgenommen. -/
example : gilt [Ausnahme.baustellenaufzug] = false := rfl

/-- **Frage:** Darf ich in Salzburg einen neu eingebauten Lift in Betrieb nehmen, bevor das Prüfzeugnis ausgestellt und in das
    Hebeanlagenbuch eingetragen ist?
    **Antwort:** Nein. Die Inbetriebnahme vor Ausstellung des Prüfzeugnisses und Aufnahme der Abschrift ist unzulässig (§ 5 Abs 3). Ist nur
    eines von beidem erledigt, ist es offen, weil der Wortlaut beides nennt. -/
example : inbetriebnahmeZulaessig false false = .nein := rfl

example : inbetriebnahmeZulaessig true false = .offen := rfl

/-- **Frage:** Wie hoch kann in Salzburg die Geldstrafe sein, wenn ich einen Lift ohne Prüfzeugnis betreibe?
    **Antwort:** Bis zu 25.000 Euro, mit einer Ersatzfreiheitsstrafe bis sechs Wochen, wenn die Strafe nicht eingebracht werden kann
    (§ 13 Abs 1 Z 1 und Abs 2). -/
example : SalzburgHebeanlagen.strafeZulaessig 2500000 = true := by decide

end AustrianLawLean.Fragen.AltstadtRest
