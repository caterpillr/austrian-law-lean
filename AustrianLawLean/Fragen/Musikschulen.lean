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

/-- Frage (Kärnten): Kann die Landesregierung mir das Schulgeld erlassen, wenn ich es nicht zahlen kann?
    Antwort: Ja, sie kann (Befugnis, keine Pflicht), wenn die Musikschule vorher angehört wurde und der Grund als besonders
    berücksichtigungswürdig feststeht. Ohne Anhörung: Nein. Sonst: Offen. -/
def ktnErlassFrage (anhoerungErfolgt : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  AustrianLawLean.KtnMSchG.Schulgeld.ermaessigungNachGrund anhoerungErfolgt beruecksichtigungswuerdig

/-- Beispiel: Anhörung erfolgt, Grund offen: ‚offen‘. -/
example : ktnErlassFrage true .offen = .offen := rfl

/-- Frage (Kärnten): Bekomme ich Schulgeld zurück, wenn ich das Schuljahr wegen eines Umzugs abbrechen muss und das Schulgeld
    vollständig bezahlt habe?
    Antwort: Ja, wenn der Umzug als besonders berücksichtigungswürdig anerkannt ist. Wie viel zurückkommt (anteilsmäßig), regelt das
    Gesetz nicht. Bei Teilzahlung: Offen, der Satz schweigt. -/
def ktnRueckerstattungFrage (nichtImStande vollstaendigGeleistet : Bool) (grund : Wertung) : Wertung :=
  AustrianLawLean.KtnMSchG.Schulgeld.rueckerstattungPflicht nichtImStande vollstaendigGeleistet grund

/-- Beispiel: Umzug anerkannt, Schuljahr nicht beendbar, voll bezahlt: ‚ja‘. -/
example : ktnRueckerstattungFrage true true .ja = .ja := rfl

/-- Beispiel: Teilzahlung: ‚offen‘, der Satz schweigt. -/
example : ktnRueckerstattungFrage true false .ja = .offen := rfl

/-- Frage (Niederösterreich): Ist eine Ermäßigung von mehr als der Hälfte des Schulgeldes möglich?
    Antwort: Nein, nicht nach § 6 Abs 4 (dort bis zu 50 %), solange es kein voller Erlass ist; ob ein voller Erlass
    zulässig ist, ist offen. Die Hälfte in ganzen Cent, abgerundet: bei 1 000 Cent 500 Cent. -/
def noeUeberHaelfteFrage (sozial foerderungswuerdig : Wertung) (abzugCent schulgeldCent : Nat) : Wertung :=
  AustrianLawLean.NOeMSchG.Schulgeld.ermaessigungZulaessig sozial foerderungswuerdig abzugCent schulgeldCent

/-- Beispiel: Abzug 501 bei 1 000 Cent: ‚nein‘. -/
example : noeUeberHaelfteFrage .ja .ja 501 1000 = .nein := rfl

/-- Beispiel: Abzug 500 bei 1 000 Cent, ein Grund ist ‚ja‘: ‚ja‘. -/
example : noeUeberHaelfteFrage .ja .nein 500 1000 = .ja := rfl

/-- Frage (Niederösterreich): Darf die Musikschule für mich einen höheren Beitrag verlangen, wenn ich außerhalb des Gebietes wohne?
    Antwort: Ja, sie darf (es kann ein erhöhtes Schulgeld festgelegt werden), sie muss es nicht. In der Fassung vom 1. Jänner 2015
    bis 17. November 2020 gilt dasselbe für diesen Fall (Lesart); vor 2015 ist nichts geprüft. -/
def noeErhoehungFrage (stichtagFassung : AustrianLawLean.NOeMSchG.Schulgeld.NOeFassung) : Option Bool :=
  AustrianLawLean.NOeMSchG.Schulgeld.erhoehungNachStichtag stichtagFassung false false true

/-- Beispiel: Die Antwort nach der heutigen Fassung ist erfasst. -/
example : noeErhoehungFrage .abNov2020 = some true := rfl

/-- Frage (Oberösterreich): Bekomme ich eine Ermäßigung des Schulgeldes, ohne etwas zu beantragen?
    Antwort: Nein. Die Ermäßigung oder der Erlass setzt einen Antrag voraus (Lesart des Modells). -/
def ooeAntragFrage (antrag : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  AustrianLawLean.OoeMSchG.Schulgeld.ermaessigungNachAntrag antrag beruecksichtigungswuerdig

/-- Beispiel: Ohne Antrag: ‚nein‘, auch wenn der Fall berücksichtigungswürdig wäre. -/
example : ooeAntragFrage false .ja = .nein := rfl

/-- Frage (Tirol): Gibt es im Landesgesetz eine Ermäßigung des Schulgeldes?
    Antwort: Offen. Das Gesetz regelt keine Ermäßigung; ob eine Verordnung oder Richtlinie eine vorsieht, ist nicht geprüft. Das
    Schweigen des Gesetzes ist kein Nein. -/
def tirErmaessigungFrage : Option Wertung :=
  AustrianLawLean.TirMSchG.Schulgeld.ermaessigungNachGesetz

/-- Beispiel: Die Antwort aus dem Gesetz ist ‚nicht geregelt‘. -/
example : tirErmaessigungFrage = none := rfl

/-- Frage (Tirol): Bekommt eine beteiligte Gemeinde, die ein Drittel der Leistungen nach § 6
    Abs 1 lit b und c erbringt, ein Drittel der Schulgeld-Einnahmen?
    Antwort: Ja, abgerundet auf ganze Cent: bei 1 000 Cent 333 Cent. Ein Cent bleibt dabei ungeteilt (Lesart). Das Land behält nach
    § 9 Abs 4 nichts davon. -/
def tirAnteilFrage (leistung gesamt einnahmeCent : Nat) : Option Nat :=
  AustrianLawLean.TirMSchG.Schulgeld.anteilCent leistung gesamt einnahmeCent

/-- Beispiel: Eine Gemeinde mit einem Drittel der Leistung erhält 333 Cent von 1 000 Cent. -/
example : tirAnteilFrage 1 3 1000 = some 333 := rfl

end AustrianLawLean.Fragen.Musikschulen
