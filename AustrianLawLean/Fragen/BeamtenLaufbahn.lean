import AustrianLawLean.BDG.Aufloesung
import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.BDG.Laufbahn

/-!
# Fragen: Beamte des Bundes: Probezeit, Wiederaufnahme und Austritt

Beispielfragen zu den §§ 10, 11, 16, 20 und 21 BDG 1979. Gefragt wird für Beamtinnen und Beamte des Bundes, nicht für
Vertragsbedienstete, Landes- oder Gemeindebedienstete. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fünf Fragen zu Probezeit, Definitivstellung, Wiederaufnahme, Austritt und Ausbildungskosten der Bundesbeamten | `bdg_frage_probezeit_ohne_grund`, `bdg_frage_definitiv_nach_einstellung`, `bdg_frage_wiederaufnahme_60`, `bdg_frage_austritt_widerrufen`, `bdg_frage_ausbildungskosten_nach_zwei_jahren`

namespace AustrianLawLean.Fragen.BeamtenLaufbahn

/-! ## Probezeit und Definitivstellung -/

open BDG.Ernennung in
/-- **Frage:** Ich bin in Österreich beim Bund im provisorischen Dienstverhältnis und noch in der Probezeit. Darf mir ohne Angabe eines Grundes
    gekündigt werden? **Antwort:** Ja, in den ersten sechs Monaten braucht die Kündigung keinen Grund (§ 10 Abs 3 BDG).
    Sie darf aber nicht tragend auf einem der in § 10 Abs 5 bis 7 genannten Anlässe beruhen. Nach der Probezeit muss der
    Grund angegeben werden. -/
theorem bdg_frage_probezeit_ohne_grund :
    pruefeKuendigung true none none = .zulaessigInProbezeit ∧
    pruefeKuendigung false none none = .unzulaessigGrundFehlt := by
  decide

open BDG.Ernennung in
/-- **Frage:** Ich bin Beamtin des Bundes in Österreich, habe 72 Monate provisorischen Dienst, ein Disziplinarverfahren gegen mich wurde im Jänner 2027
    eingestellt. Hindert das die Definitivstellung noch? **Antwort:** Nein, nach Einstellung oder Freispruch wirkt die
    Hemmung nicht nach (§ 11 Abs 5 BDG). Definitiv wird das Dienstverhältnis aber nur auf Antrag und wenn die
    Definitivstellungserfordernisse erfüllt sind. -/
theorem bdg_frage_definitiv_nach_einstellung :
    definitivstellung true true 72 0 0 ⟨2027, 2, 1⟩ (.abgeschlossen ⟨2027, 1, 15⟩ .einstellung) = .trittEin ∧
    definitivstellung false true 72 0 0 ⟨2027, 2, 1⟩ (.abgeschlossen ⟨2027, 1, 15⟩ .einstellung) = .keinAntrag := by
  decide

/-! ## Wiederaufnahme und Austritt -/

open BDG.Laufbahn Grundlagen.Wertung in
/-- **Frage:** Ich wurde als Beamter des Bundes in Österreich wegen Dienstunfähigkeit in den Ruhestand versetzt, bin wieder gesund und werde bald 60. Kann
    ich wieder in den Dienststand aufgenommen werden? **Antwort:** Nur vor dem 60. Geburtstag (§ 16 Abs 2 BDG). Dazu
    müssen Sie wieder dienstfähig sein, voraussichtlich noch fünf Jahre Dienst leisten können und dienstliche Gründe
    dafür sprechen. Selbst dann ist es Ermessen, ein Anspruch besteht nicht. -/
theorem bdg_frage_wiederaufnahme_60 :
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 5, 9⟩ true true .ja .ja = Wertung.ja ∧
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 5, 10⟩ true true .ja .ja = Wertung.nein := by
  decide

open BDG.Aufloesung in
/-- **Frage:** Ich habe als Beamtin des Bundes in Österreich meinen Austritt zum Ablauf des Mai 2027 erklärt. Bis wann kann ich ihn zurücknehmen?
    **Antwort:** Bis spätestens einen Monat vor dem Wirksamwerden, also noch im April 2027 (§ 21 Abs 3 BDG). Später
    geht es nur, wenn die Dienstbehörde ausdrücklich zustimmt. -/
theorem bdg_frage_austritt_widerrufen :
    austrittWiderrufWirksam (monatszahl 2027 5) (monatszahl 2027 4) false = true ∧
    austrittWiderrufWirksam (monatszahl 2027 5) (monatszahl 2027 5) false = false ∧
    austrittWiderrufWirksam (monatszahl 2027 5) (monatszahl 2027 5) true = true := by
  decide

/-! ## Ausbildungskosten -/

open BDG.Aufloesung in
/-- **Frage:** Ich trete als Beamter des Bundes in Österreich 24 Monate nach einer Ausbildung aus, deren Kosten 12 000 Euro waren. Muss ich zahlen?
    **Antwort:** Die Hälfte, also 6 000 Euro, weil sich der Ersatz je vollendetem Dienstmonat um ein Achtundvierzigstel
    verringert (§ 20 Abs 4 BDG). Das gilt, wenn die Kosten das Sechsfache des Referenzbetrags übersteigen (hier
    angenommen) und Sie nicht Universitätslehrerin oder Universitätslehrer oder Pilot sind. -/
theorem bdg_frage_ausbildungskosten_nach_zwei_jahren :
    ausbildungskostenErsatz .austritt none 1200000 100000 24 false false = 600000 := by
  decide

end AustrianLawLean.Fragen.BeamtenLaufbahn
