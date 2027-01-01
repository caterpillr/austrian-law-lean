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
    § 4 Abs 1 Satz 4). -/
example : nummerPflicht false .ja = .ja := rfl

example : nummerPflicht true .ja = .nein := rfl

/-- **Frage:** Sie haben in Tirol Ihre Wohnung mit der Bezeichnung versehen, die die Gemeinde durch Verordnung vorschreibt. Müssen Sie das
    der Gemeinde melden?
    **Antwort:** Ja, binnen einem Monat, nachdem Sie die Bezeichnung angebracht haben. Wer am 15. April 2027 damit fertig ist, hat wegen
    Wochenende und Pfingsten bis 18. Mai 2027 Zeit (§ 4 Abs 7 und 8). -/
example : mitteilungRechtzeitig ⟨2027, 4, 15⟩ ⟨2027, 5, 18⟩ = .ja := by decide +kernel

/-- **Frage:** Der Straßenverwalter will in Tirol eine Straße bauen und die Straßentafeln entfernen. Er teilt der Gemeinde den Arbeitsbeginn
    am 1. März 2027 mit, Baubeginn ist der 15. März 2027. Reicht das?
    **Antwort:** Nein. Die Anzeige muss mindestens vier Wochen vorher erfolgen (§ 3 Abs 2). Was daraus folgt, regelt das Gesetz nicht. -/
example : anzeigeFrist ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .nein := by decide

/-! ## Tirol: Strafen -/

/-- **Frage:** Sie haben in Tirol ein Straßenschild von einem Haus abgeschraubt, ohne dazu befugt zu sein. Können Sie dafür bestraft
    werden?
    **Antwort:** Ja, mit bis zu 720 Euro, wenn Sie am Tag der Tat über 14 Jahre alt sind (am 14. Geburtstag selbst noch nicht) und Sie ein
    Verschulden trifft, also mindestens Fahrlässigkeit (§ 9 des Gesetzes, §§ 4 und 5 Verwaltungsstrafgesetz). -/
example : strafbar false .nein ⟨2027, 1, 15⟩ .straßentafelOderNummernschild ⟨1990, 1, 1⟩ .ja = .ja := by decide

/-! ## Salzburg: Hebeanlagen -/

/-- **Frage:** Fällt ein Personenaufzug in einem Salzburger Wohnhaus, der zwischen zwei Ebenen senkrecht fährt, unter das
    Hebeanlagengesetz?
    **Antwort:** Ja, wenn er an starren Führungen fährt und keine Ausnahme des § 1 Abs 1 zutrifft, etwa für Baustellenaufzüge. Senkrecht
    liegt über der verlangten Neigung von 15° (§§ 1 und 2 Salzburger Hebeanlagengesetz). -/
example : istAufzug true true 900 .personen = .ja := by decide

/-- **Frage:** Sie haben in Salzburg einen neuen Lift eingebaut, das Prüfzeugnis ist ausgestellt, aber noch keine Abschrift im
    Hebeanlagenbuch. Dürfen Sie den Lift in Betrieb nehmen?
    **Antwort:** Nein. Die Inbetriebnahme ist erst zulässig, wenn das Prüfzeugnis ausgestellt und eine Abschrift in das Buch aufgenommen
    ist (§ 5 Abs 3). -/
example : inbetriebnahmeVerboten true false = true := rfl

/-- **Frage:** Sie betreiben in Salzburg einen neu eingebauten Lift und nehmen ihn ohne Prüfzeugnis in Betrieb. Wie hoch kann die
    Geldstrafe sein?
    **Antwort:** Bis zu 25.000 Euro, wenn Sie über 14 Jahre alt sind und Sie ein Verschulden trifft, also mindestens Fahrlässigkeit. Wird
    die Strafe nicht bezahlt und ist sie uneinbringlich, drohen bis zu sechs Wochen Ersatzfreiheitsstrafe (§ 13 Abs 1 Z 1 und Abs 2
    Salzburger Hebeanlagengesetz). -/
example : ohnePruefzeugnisStrafbar true true true true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .ja = .ja ∧
    SalzburgHebeanlagen.strafeZulaessig 2500000 = true := by decide

end AustrianLawLean.Fragen.AltstadtRest
