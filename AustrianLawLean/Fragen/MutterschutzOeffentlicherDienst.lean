import AustrianLawLean.MSchG.Dienstwohnung16
import AustrianLawLean.MSchG.OeffentlicherDienst18
import AustrianLawLean.MSchG.OeffentlicherDienst23
import AustrianLawLean.MSchG.HaushaltHeimarbeit24
import AustrianLawLean.MSchG.StrafenUebergang35

/-!
# Fragen: Mutterschutz im öffentlichen Dienst, im Haushalt und in der Dienstwohnung

Beispielfragen an die Module zu den §§ 16 bis 37 MSchG. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MutterschutzOeffentlicherDienst

open AustrianLawLean.MSchG

open OeffentlicherDienst23 in
/-- **Frage:** Ich bin Landeslehrerin und erst ein Jahr im Dienst. Habe ich trotzdem Anspruch auf Elternteilzeit?
    **Antwort:** Ja. Drei Dienstjahre und eine Mindestgröße wie in der Privatwirtschaft verlangt das Gesetz hier nicht.
    Voraussetzung ist, dass das Kind unter acht ist, dass es bei Ihnen lebt oder Sie die Obsorge haben und dass der
    Vater nicht gleichzeitig in Karenz ist. Die Stunden pro Woche müssen eine ganze Zahl ergeben. -/
theorem frage_lehrerin_teilzeit :
    teilzeitAnspruch .art14Abs2 .landeslehrerin ⟨2026, 9, 1⟩ ⟨2025, 10, 1⟩ ⟨2026, 12, 27⟩ true false
      = some (.nach .teilzeit) ∧
    teilzeitAnspruch .art14Abs2 .landeslehrerin ⟨2026, 9, 1⟩ ⟨2025, 10, 1⟩ ⟨2026, 12, 27⟩ true true
      = some (.nach .keinAnspruch) ∧
    ausmass 2000 1100 .nein = .ja ∧ ausmass 2000 1150 .nein = .nein := by
  decide +kernel

open Dienstwohnung16 in
/-- **Frage:** Ich bin schwanger und wohne in einer Dienstwohnung. Reicht ein schriftlicher Vertrag mit meinem Chef, damit
    ich ausziehen muss?
    **Antwort:** Nein. Solange Sie Kündigungsschutz haben, geht eine solche Vereinbarung nur vor Gericht und nach
    Belehrung. Sonst ist sie unwirksam. Wann der Anspruch auf die Wohnung ohne Vereinbarung endet, regelt diese Bestimmung
    nicht. Für Hausangestellte, die im Haushalt mitwohnen, gilt sie nicht. -/
theorem frage_dienstwohnung :
    vereinbarungWohnung false true true false false = .unwirksam ∧
    vereinbarungWohnung false true true true true = .formErfuellt ∧
    vereinbarungWohnung true true true false false = .nichtAnwendbar := by
  decide

open HaushaltHeimarbeit24 in
/-- **Frage:** Ich bin Haushaltshilfe, wohne bei der Familie und bin schwanger. Kann man mich kündigen?
    **Antwort:** Nicht unbedingt. Weiß die Familie von der Schwangerschaft, geht es nur mit Zustimmung des Gerichts. Die
    gibt es nur aus drei Gründen: Die Familie kann sich keine Hilfe mehr leisten, der Grund für Ihre Anstellung ist
    weggefallen, oder Sie stimmen vor Gericht nach Belehrung zu. Eine Kündigung ohne diese Zustimmung ist unwirksam. -/
theorem frage_haushaltshilfe :
    kuendigungHaushalt .schwanger true false true false = .rechtsunwirksam ∧
    kuendigungHaushalt .schwanger true false false true = .rechtsunwirksam ∧
    kuendigungHaushalt .schwanger true false true true = .wirksamMitGerichtszustimmung ∧
    zustimmungsgrund27 .nein .nein .nein = .nein ∧ zustimmungsgrund27 .ja .nein .nein = .ja := by
  decide

open OeffentlicherDienst18 in
/-- **Frage:** In meiner Karenz wäre ich als Beamtin unkündbar geworden. Ist diese Zeit verloren?
    **Antwort:** Nein. Während des Kündigungsschutzes und vier Monate danach ruht nur der Eintritt. Danach wirkt er auf den
    Tag zurück, an dem er ohne diese Pause gekommen wäre. Einen Antrag nach dem Dienstrecht müssen Sie stellen. -/
theorem frage_definitivstellung :
    definitivstellung ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = .nochGesperrt ∧
    definitivstellung ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = .rueckwirkendAb ⟨2026, 1, 1⟩ := by
  decide +kernel

open StrafenUebergang35 in
/-- **Frage:** Wird ein Betrieb bestraft, wenn er eine Schwangere am Feiertag verbotenerweise arbeiten lässt?
    **Antwort:** Ja. Die Strafe reicht von 70 bis 1 820 Euro, im Wiederholungsfall von 220 bis 3 630 Euro. Sie gilt nicht,
    wenn eine strengere Strafe vorgeht, und nicht für Organe von Bund, Land oder Gemeinde. Eine verbotene Kündigung steht
    nicht in dieser Liste; sie ist stattdessen unwirksam. -/
theorem frage_strafe :
    folge37 .p7 ⟨2026, 12, 27⟩ .dienstgeber .nein false = some (.geldstrafe 7000 182000) ∧
    folge37 .p7 ⟨2026, 12, 27⟩ .dienstgeber .nein true = some (.geldstrafe 22000 363000) ∧
    folge37 .p7 ⟨2026, 12, 27⟩ .dienstgeber .ja false = some .strengereStrafeGehtVor ∧
    folge37 .p7 ⟨2026, 12, 27⟩ .organBundOderLand .nein false = some .anzeigeOberstesOrgan ∧
    folge37 .p10 ⟨2026, 12, 27⟩ .dienstgeber .nein false = some .keineNachParagraph37 ∧
    AustrianLawLean.MSchG.Mutterschutz.kuendigung .schwanger true false false = .rechtsunwirksam := by
  decide +kernel

end AustrianLawLean.Fragen.MutterschutzOeffentlicherDienst
