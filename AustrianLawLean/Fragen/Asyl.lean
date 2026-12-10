import AustrianLawLean.AsylG.Schutzstatus
import AustrianLawLean.AsylG.Aufenthaltsberechtigung
import AustrianLawLean.AsylG.Familienverfahren

/-!
# Fragen: Asyl und Bleiberecht

Beispielfragen an die Module von AP 73 (Asylgesetz 2005). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Asyl

/-! ## Gültigkeit des Aufenthaltstitels -/

open AsylG.Schutzstatus in
/-- **Frage:** Ich habe subsidiären Schutz und mein Titel wurde schon einmal verlängert. Wird er bei
    der nächsten Verlängerung um fünf Jahre verlängert? **Antwort:** Ja, nach der ersten Verlängerung um
    drei Jahre verlängert sich der Aufenthaltstitel jeweils um fünf Jahre (60 Monate, § 8 Abs 4 AsylG). -/
theorem frage_subsidiaer_verlaengerung :
    gueltigkeitMonate .subsidiaer 2 = some 60 := by
  decide

open AsylG.Schutzstatus in
/-- **Frage:** Ich war am 12. Juni 2026 Asylberechtigter mit einer befristeten Aufenthaltsberechtigung. Muss ich
    sie verlängern lassen? **Antwort:** Nein, sie „gilt ab diesem Stichtag unbefristet weiter“ (§ 75 Abs 34
    Satz 1 AsylG); wer erst nach dem Stichtag den Antrag stellt, bekommt dagegen den ersten Titel für 36 Monate
    (Asyl, Art 24 Abs 4 Statusverordnung, § 3 Abs 1 AsylG). -/
theorem frage_altfall_befristet :
    ersttitel .asyl 20211201 true true = .unbefristetWeiter ∧
    ersttitel .asyl 20261201 false false = .monate 36 := by
  decide

/-! ## Entzug und Rückkehr -/

open AsylG.Schutzstatus in
/-- **Frage:** Gegen mich wurde Anklage wegen einer Vorsatztat erhoben. Heißt das, dass mir der Asylstatus
    entzogen wird? **Antwort:** Nein, die Anklage macht das Entzugsverfahren nur vordringlich zu
    behandeln (§ 7 Abs 1 Z 2 AsylG); ob entzogen wird, richtet sich nach der Statusverordnung. -/
theorem frage_anklage_entzug :
    vordringlich { anklage := true } = true := by
  decide

open AsylG.Schutzstatus in
/-- **Frage:** Mir wurde der Asylstatus nach sechs Jahren entzogen, ich bin nicht straffällig geworden und
    wohne in Wien. Gilt für mich eine Schranke bei der Rückkehrentscheidung? **Antwort:** Ja, sind
    zwischen Zuerkennung und Entzug mindestens fünf Jahre vergangen, kann eine Rückkehrentscheidung nur
    nach § 9 Abs 5 BFA-VG erlassen werden, wenn man nicht straffällig ist und den Hauptwohnsitz im
    Bundesgebiet hat (§ 7 Abs 2 AsylG). -/
theorem frage_rueckkehr_nach_sechs_jahren :
    schrankeNachFuenfJahren 72 false true = true := by
  decide

/-! ## Familie -/

open AsylG.Familienverfahren AsylG.Schutzstatus in
/-- **Frage:** Meine Frau hat Asyl bekommen. Ich stelle jetzt einen Antrag, es läuft kein
    Entzugsverfahren gegen sie. Bekomme ich denselben Schutz? **Antwort:** Ja, der Antrag gilt als Antrag
    auf denselben Schutz und ist unter den Voraussetzungen des Art 23 Statusverordnung zuzuerkennen
    (§ 34 Abs 1 und 2 AsylG). -/
theorem frage_familienverfahren_ehemann :
    familienverfahren .asyl true false false = .gleicherSchutz := by
  decide

/-! ## Bleiberecht -/

open AsylG.Aufenthaltsberechtigung in
/-- **Frage:** Ich lebe seit fünf Jahren durchgängig in Österreich, davon nur 30 Monate rechtmäßig. Kann
    ich eine „Aufenthaltsberechtigung plus“ nach § 56 AsylG bekommen? **Antwort:** Nein, nötig sind
    mindestens drei Jahre (36 Monate) rechtmäßiger Aufenthalt; mit 30 Monaten fehlt die Voraussetzung
    der Z 2. -/
theorem frage_paragraph_56_zu_wenig_rechtmaessig :
    titel56 { durchgaengigMonate := 60, rechtmaessigMonate := 30, modul1OderErwerb := true } = none := by
  decide

open AsylG.Aufenthaltsberechtigung in
/-- **Frage:** Ich habe eine „Aufenthaltsberechtigung plus“ nach § 55 AsylG. Kann ich sie nach Ablauf
    verlängern lassen? **Antwort:** Nein, die Titel nach §§ 55 und 56 sind nicht verlängerbar; danach
    kommt ein Titel nach dem NAG in Betracht. -/
theorem frage_paragraph_55_verlaengern :
    Grundlage.art8.verlaengerbar = false := by
  decide

end AustrianLawLean.Fragen.Asyl
