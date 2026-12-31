import AustrianLawLean.UG.Studium
import AustrianLawLean.UG.Beurlaubung
import AustrianLawLean.UG.Zulassungsvoraussetzungen
import AustrianLawLean.UG.Pruefungen
import AustrianLawLean.UG.Studienbeitrag
import AustrianLawLean.StudFG.Beihilfe
import AustrianLawLean.StudFG.Studienwechsel
import AustrianLawLean.HSG.Beitrag

/-!
# Fragen: Studium und Studienförderung

Beispielfragen an die Module von AP 11. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Studium

/-! ## Prüfungen und Zulassung -/

open UG.Pruefungen in
/-- **Frage:** Ich bin schon dreimal bei derselben Prüfung durchgefallen. Darf ich noch einmal antreten?
    **Antwort:** Ja. Nach § 77 Abs 2 UG darf man negativ beurteilte Prüfungen dreimal wiederholen, das sind
    vier Antritte. Nach dem dritten negativen Antritt ist also noch eine Wiederholung erlaubt; die ist
    bei einer Prüfung in einem einzigen Prüfungsvorgang kommissionell abzuhalten. Fällt man auch im vierten
    Antritt durch, erlischt die Zulassung zum Studium (§ 68 Abs 1 Z 3 UG). Die Satzung der Universität kann
    mehr Wiederholungen erlauben, das ist im Modell ein Parameter. -/
theorem frage_pruefung_wiederholen :
    nachNegativ {} false true false 3 = .wiederholungMoeglich .zwingend ∧
    nachNegativ {} false true false 4 = .zulassungErloschen := by
  decide

open UG.Studium UG.Beurlaubung UG.Zulassungsvoraussetzungen in
/-- **Frage:** Wird meine Zulassung gelöscht, wenn ich in den ersten zwei Jahren keine 16 ECTS schaffe?
    **Antwort:** Ja, wenn Sie ab dem Wintersemester 2022/23 zu einem Bachelor- oder Diplomstudium zugelassen wurden
    (§ 143 Abs 78 UG); dann erlischt sie mit dem 1. November bzw. 1. April (§§ 59a, 68 Abs 1 Z 2a UG). Beurlaubte
    Semester zählen nicht mit, und Studierende mit einer Behinderung sind ausgenommen. Mit 15 ECTS nach vier Semestern
    ist die Zulassung weg, mit 16 nicht. Danach ist dasselbe Studium an derselben Universität zwei Studienjahre lang
    gesperrt (§ 63 Abs 7 UG). -/
theorem frage_mindeststudienleistung :
    mindeststand true 2022 4 15 false = .zulassungErloschen ∧
    mindeststand true 2021 4 15 false = .ausgenommen ∧
    mindeststand true 2022 4 16 false = .erfuellt ∧
    mindestStatus 4 15 true = .ausgenommen ∧
    keinHindernisAbs7 .mindestleistung ⟨true, true, false, false, .offen⟩ ⟨2026, 11, 1⟩ ⟨2028, 9, 30⟩ = .nein := by
  decide +kernel

open UG.Studium in
/-- **Frage:** Zählt eine anerkannte Prüfung aus einem früheren Studium für die 16 ECTS?
    **Antwort:** Nein. Anerkennungen zählen für die Mindeststudienleistung nur dann, wenn die Prüfung
    während der betreffenden Semester erbracht wurde (§ 59a Abs 1 Satz 2 UG). Eine Prüfung, die du
    vor dem Studienbeginn oder in einem anderen Studium davor abgelegt hast, zählt nicht mit. -/
theorem frage_anerkennung_zaehlt :
    anrechenbareEcts [{ ects := 8, anerkannt := true, waehrendDerSemester := false }] = 0 := by
  decide

/-! ## Studienbeitrag -/

open UG.Studienbeitrag in
/-- **Frage:** Ich bin österreichischer Staatsbürger und studiere ein Bachelorstudium mit sechs Semestern
    vorgesehener Studienzeit. Muss ich im achten Semester Studienbeitrag zahlen?
    **Antwort:** Nein. Nach § 91 Abs 1 UG fällt der Studienbeitrag von 363,36 Euro erst an, wenn die
    vorgesehene Studienzeit um mehr als zwei Semester überschritten ist, also ab dem neunten Semester.
    Auch dann wird er erlassen, wenn man im vorigen oder im laufenden Semester Studienbeihilfe bezogen hat
    (§ 92 Abs 1 Z 7 UG). Wer aus einem Drittstaat mit Studierenden-Aufenthaltstitel kommt, zahlt dagegen ab
    dem ersten Semester 726,72 Euro. -/
theorem frage_studienbeitrag :
    studienbeitrag .euEwrGleichgestellt 6 8 false UG.Studienbeitrag.Erlass.keine = .keineBeitragspflicht ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false UG.Studienbeitrag.Erlass.keine = .zuZahlen 36336 ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false { UG.Studienbeitrag.Erlass.keine with beihilfe := true } = .erlassAufAntrag ∧
    studienbeitrag .drittstaatStudierende 6 1 false UG.Studienbeitrag.Erlass.keine = .zuZahlen 72672 := by
  decide

open UG.Studienbeitrag HSG.Beitrag in
/-- **Frage:** Mir wurde der Studienbeitrag erlassen. Muss ich trotzdem den ÖH-Beitrag zahlen?
    **Antwort:** Ja. Der Erlass nach § 92 UG betrifft nur den Studienbeitrag. Den Studierendenbeitrag
    nach § 38 HSG 2014 zahlen alle ordentlichen Mitglieder der ÖH, solange die Hochschulvertretung ihn
    nicht ermäßigt oder erlassen hat. Ohne ihn ist die Meldung der Fortsetzung des Studiums unwirksam
    (§ 62 Abs 2 UG). -/
theorem frage_oeh_beitrag (betrag : Nat) :
    meldungWirksam .erlassAufAntrag true false false (pflicht betrag false) = false ∧
    meldungWirksam .erlassAufAntrag true true false (pflicht betrag false) = true := by
  simp [meldungWirksam, pflicht, vorausgesetztErfuellt]

/-! ## Studienbeihilfe und Studienwechsel -/

open StudFG.Studienwechsel in
/-- **Frage:** Verliere ich die Studienbeihilfe, wenn ich nach drei Semestern das Studium wechsle?
    **Antwort:** Ja. Wer das Studium nach dem dritten Semester wechselt, hat nach § 17 Abs 1 Z 2 StudFG
    keinen günstigen Studienerfolg, und der Anspruch erlischt (§ 50 Abs 2 Z 3 StudFG). Die Sperre dauert so
    viele Semester, wie man im alten Studium war (hier drei). Anerkannte Prüfungen aus dem alten Studium
    verkürzen sie; ihr Umfang wird auf ganze Semester aufgerundet: Schon eine Prüfung (5 ECTS)
    bringt ein Semester (VwGH). Im Modell wird die Summe aufgerundet, zwei Prüfungen zu je 5 ECTS
    bringen dann auch nur eines; ob das Gesetz so zu lesen ist, ist nicht entschieden. Bei einem Wechsel nach dem
    zweiten Semester verliert man die Beihilfe dadurch nicht, wenn es höchstens der zweite Wechsel ist und
    man im alten Studium einen günstigen Studienerfolg nachgewiesen hat (§ 17 Abs 1 Z 1 und 3 StudFG). Das
    bisher Ausgezahlte muss man nicht zurückzahlen, wenn in den ersten beiden Semestern wenigstens die
    Hälfte der Nachweise (15 ECTS im Bachelor) erbracht wurde. Angenommen: Der Wechsel nach drei Semestern wurde nicht durch ein
    unabwendbares Ereignis ohne Ihr Verschulden erzwungen (§ 17 Abs 2 Z 2 StudFG; das ist eine Wertung der Umstände). Bleibt
    das offen, ist auch die Antwort offen. Nach zwei Semestern spielt es keine Rolle. -/
theorem frage_beihilfe_wechsel :
    gruende { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } = some [.zuSpaet] ∧
    (beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } true true true).map
      erloeschenDurchWechsel = some true ∧
    gruende { semesterImVorstudium := 2 } = some [] ∧
    (beihilfeAntragNachWechsel { semesterImVorstudium := 2 } true true true).map erloeschenDurchWechsel = some false ∧
    wartezeit 3 0 = 3 ∧ wartezeit 3 5 = 2 ∧ wartezeit 3 10 = 2 ∧
    rueckzahlungErsteSemester 30 15 false = false := by
  decide

end AustrianLawLean.Fragen.Studium
