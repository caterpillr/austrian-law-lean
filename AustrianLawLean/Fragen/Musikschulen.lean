import AustrianLawLean.KtnMSchG.Schulgeld
import AustrianLawLean.NOeMSchG.Schulgeld
import AustrianLawLean.OoeMSchG.Schulgeld
import AustrianLawLean.TirMSchG.Schulgeld

/-!
# Fragen: Schulgeld an Landesmusikschulen (Kärnten, Niederösterreich, Oberösterreich, Tirol)

Beispielfragen an die Module `KtnMSchG.Schulgeld`, `NOeMSchG.Schulgeld`, `OoeMSchG.Schulgeld` und `TirMSchG.Schulgeld`. Jede Frage ist
eine Ja-oder-Nein-Frage; die Antwort beginnt mit Ja, Nein oder Offen und nennt die Annahmen. Die Antworten gelten im Modell und für die
Fassungen vom 23. Dezember 2026 (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Musikschulen

open AustrianLawLean.Grundlagen.Wertung

/-- Frage (Kärnten): Kann mir die Landesregierung das Schulgeld erlassen, wenn mein Grund als besonders
    berücksichtigungswürdig anerkannt ist und die Musikschule dazu angehört wurde?
    Antwort: Ja, sie kann es, muss es aber nicht. Fragen Sie die Musikschule, wie man sich dafür an die
    Landesregierung wendet. -/
def ktnErlassFrage (anhoerungErfolgt : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  AustrianLawLean.KtnMSchG.Schulgeld.ermaessigungNachGrund anhoerungErfolgt beruecksichtigungswuerdig

/-- Beispiel: Anhörung erfolgt, Grund anerkannt: ‚ja‘; Grund noch nicht beurteilt: ‚offen‘. -/
example : ktnErlassFrage true .ja = .ja := rfl

example : ktnErlassFrage true .offen = .offen := rfl

/-- Frage (Kärnten): Bekomme ich Schulgeld zurück, wenn ich das Schuljahr wegen eines Umzugs abbrechen muss und das
    Schulgeld voll bezahlt habe?
    Antwort: Ja, wenn der Umzug als besonders berücksichtigungswürdiger Grund anerkannt wird; dann anteilsmäßig (wie
    genau gerechnet wird, sagt das Gesetz nicht). Wer nur in Raten bezahlt hat, hat darüber keine Regel. Fragen Sie die
    Musikschule. -/
def ktnRueckerstattungFrage (nichtImStande vollstaendigGeleistet : Bool) (grund : Wertung) : Option Wertung :=
  AustrianLawLean.KtnMSchG.Schulgeld.rueckerstattungZumStichtag ⟨2026, 12, 23⟩ nichtImStande vollstaendigGeleistet grund

/-- Beispiel: Umzug anerkannt, Schuljahr nicht beendbar, voll bezahlt: ‚ja‘. -/
example : ktnRueckerstattungFrage true true .ja = some .ja := rfl

/-- Beispiel: Teilzahlung: ‚offen‘. -/
example : ktnRueckerstattungFrage true false .ja = some .offen := rfl

/-- Frage (Niederösterreich): Kann die Musikschule mir mehr als die Hälfte des Schulgeldes erlassen, aber nicht alles?
    Antwort: Nein, nach dem Gesetz gehen Ermäßigungen bis zur Hälfte. Ob sie alles erlassen darf, ist offen. Fragen Sie
    beim Erhalter der Musikschule (meist die Gemeinde). -/
def noeUeberHaelfteFrage (sozial foerderungswuerdig : Wertung) (abzugCent schulgeldCent : Nat) : Option Wertung :=
  AustrianLawLean.NOeMSchG.Schulgeld.ermaessigungNachStichtag ⟨2026, 12, 23⟩ sozial foerderungswuerdig abzugCent
    schulgeldCent

/-- Beispiel: Abzug 501 bei 1 000 Cent: ‚nein‘. -/
example : noeUeberHaelfteFrage .ja .ja 501 1000 = some .nein := rfl

/-- Beispiel: Abzug 500 bei 1 000 Cent, ein Grund ist ‚ja‘: ‚ja‘. -/
example : noeUeberHaelfteFrage .ja .nein 500 1000 = some .ja := rfl

/-- Frage (Niederösterreich): Darf die Musikschule für mich mehr verlangen, weil ich außerhalb ihres Gebietes wohne?
    Antwort: Ja, sie darf ein höheres Schulgeld festlegen, sie muss nicht. Den Tarif nennt der Erhalter der
    Musikschule. -/
def noeErhoehungFrage (stichtag : AustrianLawLean.Grundlagen.Datum) : Option Bool :=
  AustrianLawLean.NOeMSchG.Schulgeld.erhoehungNachStichtag stichtag false false true

/-- Beispiel: Die Antwort am 23. Dezember 2026. -/
example : noeErhoehungFrage ⟨2026, 12, 23⟩ = some true := rfl

/-- Frage (Oberösterreich): Bekomme ich eine Ermäßigung des Schulgeldes, ohne etwas zu beantragen?
    Antwort: Nein, Ermäßigung oder Erlass gibt es nur auf Antrag. Wo der Antrag abzugeben ist, sagt der
    Satz nicht; fragen Sie bei der Musikschule. -/
def ooeAntragFrage (antrag : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  AustrianLawLean.OoeMSchG.Schulgeld.ermaessigungNachAntrag antrag beruecksichtigungswuerdig

/-- Beispiel: Ohne Antrag: ‚nein‘, auch wenn der Fall berücksichtigungswürdig wäre. -/
example : ooeAntragFrage false .ja = .nein := rfl

/-- Frage (Tirol): Habe ich in Tirol einen Anspruch auf Ermäßigung des Schulgeldes?
    Antwort: Offen. Das Gesetz regelt keine Ermäßigung; ob eine Verordnung oder Richtlinie eine vorsieht, ist nicht
    geprüft. Fragen Sie die Musikschule. -/
def tirErmaessigungFrage : Option Wertung :=
  AustrianLawLean.TirMSchG.Schulgeld.ermaessigungNachGesetz

/-- Beispiel: Das Gesetz sagt dazu nichts. -/
example : tirErmaessigungFrage = none := rfl

/-- Frage (Tirol): Bekommt eine Gemeinde, die ein Drittel der Leistungen erbringt, ein Drittel der Einnahmen aus dem
    Schulgeld?
    Antwort: Ja, auf ganze Cent abgerundet: von 1 000 Cent 333 Cent. -/
def tirAnteilFrage (leistung gesamt einnahmeCent : Nat) : Option Nat :=
  AustrianLawLean.TirMSchG.Schulgeld.anteilCent leistung gesamt einnahmeCent

/-- Beispiel: Eine Gemeinde mit einem Drittel der Leistung erhält 333 Cent von 1 000 Cent. -/
example : tirAnteilFrage 1 3 1000 = some 333 := rfl

end AustrianLawLean.Fragen.Musikschulen
