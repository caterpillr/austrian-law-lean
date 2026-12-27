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
    **Antwort:** Ja, drei Dienstjahre und eine Mindestgröße sind nicht nötig. Ihr Kind muss unter acht sein und bei Ihnen
    leben oder in Ihrer Obsorge sein, und der Vater darf nicht gleichzeitig in Karenz sein. Sie können bis auf die Hälfte
    reduzieren, weniger nur mit Kinderbetreuungsgeld. Ablehnen darf die Behörde nur aus wichtigen dienstlichen Gründen.
    Höchstens sind es sieben Jahre, abzüglich Schutzfrist und Karenz beider Eltern. -/
theorem frage_lehrerin_teilzeit :
    let f : Teilzeitfall23 := ⟨⟨2026, 9, 1⟩, ⟨2025, 10, 1⟩, ⟨2026, 12, 27⟩, true, false, 2, 10, 0, false⟩
    teilzeitAnspruch .art14Abs2 .landeslehrerin f = .regel .teilzeit ∧
    teilzeitAnspruch .art14Abs2 .landeslehrerin { f with vaterInKarenz := true } = .regel .keinAnspruch ∧
    teilzeitAnspruch .art14Abs2 .landeslehrerin { f with karenzBeiderMonate := 82 } = .regel .keinAnspruch ∧
    ausmass .art14Abs2 .landeslehrerin ⟨2026, 9, 1⟩ 2000 1000 .nein .nein = .regel .ja ∧
    ausmass .art14Abs2 .landeslehrerin ⟨2026, 9, 1⟩ 2000 900 .nein .nein = .regel .nein ∧
    ausmass .art14Abs2 .landeslehrerin ⟨2026, 9, 1⟩ 2000 900 .ja .nein = .regel .ja ∧
    ablehnung .art14Abs2 .landeslehrerin ⟨2026, 9, 1⟩ .ja .nein true = .regel .unzulaessig := by
  decide +kernel

open Dienstwohnung16 in
/-- **Frage:** Ich bin schwanger und wohne in einer Dienstwohnung. Reicht ein schriftlicher Vertrag mit meinem Chef, damit
    ich ausziehen muss?
    **Antwort:** Nein. Solange Sie Kündigungsschutz haben, geht eine solche Vereinbarung nur vor Gericht und nach
    Belehrung, sonst ist sie unwirksam. Wann der Anspruch auf die Wohnung ohne Vereinbarung endet, ist hier nicht
    geregelt. Für Hausangestellte, die im Haushalt mitwohnen, gilt das nicht. -/
theorem frage_dienstwohnung :
    vereinbarungWohnung false true true false false = .unwirksam ∧
    vereinbarungWohnung false true true true true = .formErfuellt ∧
    vereinbarungWohnung true true true false false = .nichtAnwendbar := by
  decide

open HaushaltHeimarbeit24 in
/-- **Frage:** Ich bin Haushaltshilfe, wohne bei der Familie und bin schwanger. Kann man mich kündigen?
    **Antwort:** Nicht unbedingt. Weiß die Familie Bescheid, geht es nur mit Zustimmung des Gerichts. Zustimmen soll es
    nur, wenn sich die Familie keine Hilfe mehr leisten kann, der Grund für Ihre Anstellung wegfällt oder Sie vor Gericht
    nach Belehrung einverstanden sind. Weiß die Familie noch nichts, sagen Sie es ihr innerhalb von fünf Arbeitstagen nach
    der Kündigung, mit ärztlicher Bestätigung. Dann ist auch diese Kündigung unwirksam. -/
theorem frage_haushaltshilfe :
    kuendigungHaushalt .schwanger true false false false = some .rechtsunwirksam ∧
    kuendigungHaushalt .schwanger false true false false = some .rechtsunwirksam ∧
    kuendigungHaushalt .schwanger false false false false = some .wirksamOhneKenntnis ∧
    kuendigungHaushalt .schwanger true false true true = some .wirksamMitGerichtszustimmung ∧
    zustimmungsgrund27 .nein .nein .nein = .nein ∧ zustimmungsgrund27 .ja .nein .nein = .ja := by
  decide

open OeffentlicherDienst18 in
/-- **Frage:** In meiner Karenz wäre ich als Beamtin unkündbar geworden. Ist diese Zeit verloren?
    **Antwort:** Nein. Während des Kündigungsschutzes und vier Monate danach ruht nur der Eintritt. Danach wirkt er auf den
    Tag zurück, an dem er ohne diese Pause gekommen wäre, wenn Sie den Antrag nach dem Dienstrecht stellen. Für Land und
    Gemeinde außerhalb eines Betriebs gilt anderes Recht. -/
theorem frage_definitivstellung :
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = .nach .nochGesperrt ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = .nach (.rueckwirkendAb ⟨2026, 1, 1⟩) ∧
    definitivstellung (.landGemeinde .nein) ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = .nichtNach18 := by
  decide +kernel

open StrafenUebergang35 in
/-- **Frage:** Wird ein Betrieb bestraft, wenn er eine Schwangere am Feiertag verbotenerweise arbeiten lässt?
    **Antwort:** Ja. Die Strafe reicht von 70 bis 1 820 Euro, im Wiederholungsfall von 220 bis 3 630 Euro. Sie gilt nicht,
    wenn eine strengere Strafe vorgeht, und nicht für Organe von Bund, Land oder Gemeinde. Eine verbotene Kündigung steht
    nicht in dieser Liste; sie ist stattdessen unwirksam. -/
theorem frage_mutterschutz_strafe :
    folge37 .p7 ⟨2026, 12, 27⟩ .dienstgeber .nein false = some (.geldstrafe 7000 182000) ∧
    folge37 .p7 ⟨2026, 12, 27⟩ .dienstgeber .nein true = some (.geldstrafe 22000 363000) ∧
    folge37 .p7 ⟨2026, 12, 27⟩ .dienstgeber .ja false = some .strengereStrafeGehtVor ∧
    folge37 .p7 ⟨2026, 12, 27⟩ .organBundOderLand .nein false = some .anzeigeOberstesOrgan ∧
    folge37 .p10 ⟨2026, 12, 27⟩ .dienstgeber .nein false = some .keineNachParagraph37 ∧
    AustrianLawLean.MSchG.Mutterschutz.kuendigung .schwanger true false false = .rechtsunwirksam := by
  decide +kernel

end AustrianLawLean.Fragen.MutterschutzOeffentlicherDienst
