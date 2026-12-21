import AustrianLawLean.SbgGVBG.Dienstverhaeltnis
import AustrianLawLean.TirGVBG.Dienstverhaeltnis
import AustrianLawLean.StmkGVBG.Dienstverhaeltnis

/-!
# Fragen: Gemeinde-Vertragsbedienstete (Salzburg, Tirol, Steiermark)

Beispielfragen an die Module der drei Gemeinde-Vertragsbedienstetengesetze. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeVertragsbedienstete

/-! ## Gemeinde-Vertragsbedienstete: Probezeit, Befristung und Kündigung -/

open AustrianLawLean.Grundlagen in
open AustrianLawLean.SbgGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in Salzburg nimmt am 1. Jänner 2027 jemanden auf Probe auf. Darf die Probezeit bis einschließlich
31. März 2027 dauern?
    **Antwort:** Offen. Die Höchstdauer von drei Monaten ist eingehalten; ob die Dauer im Verhältnis zur erwarteten Vertragsdauer
    und zur Tätigkeit steht, ist eine Wertung und bleibt offen. -/
theorem frage_sbg_probezeit_bis_maerz : probezeitWirksam ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ .offen = .offen := by decide

open AustrianLawLean.Grundlagen in
open AustrianLawLean.TirGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in Tirol nimmt am 1. Jänner 2027 jemanden auf Probe auf. Darf die Probezeit bis einschließlich
1. Februar 2027 dauern?
    **Antwort:** Offen (nicht geregelt). § 6 Abs 6 sagt: „Für den ersten Monat des Dienstverhältnisses kann eine Probezeit
    vereinbart werden.“ Bis 31. Jänner ist die Probezeit vom Wortlaut gedeckt; dass eine längere unzulässig ist, wäre ein
    Umkehrschluss, den das Modell nicht zieht. -/
theorem frage_tirol_probezeit_bis_februar : probezeitAusgang ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nichtGeregelt := by decide

open AustrianLawLean.TirGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Tiroler Gemeinde will einer Vertragsbediensteten nach elf Monaten Dienstzeit kündigen. Darf sie das mündlich und
ohne Angabe von Gründen tun?
    **Antwort:** Ja, was Form und Begründung betrifft: Nach § 94 Abs 1 G-VBG darf der Dienstgeber unter einem ununterbrochenen
    Jahr auch mündlich und ohne Angabe des Grundes kündigen. Ob die Kündigung sonst wirksam ist (Kündigungsbeschränkungen außerhalb
    des § 94 Abs 1, Frist), ist nicht modelliert. -/
theorem frage_tirol_muendlich_elf_monate : kuendigungsform 11 = .muendlichOhneGrund := by decide

open AustrianLawLean.StmkGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in der Steiermark kündigt einer vollbeschäftigten Vertragsbediensteten nach elf Monaten Dienstzeit ohne
Angabe von Gründen. Ist das zulässig?
    **Antwort:** Offen. Der Text ordnet die schriftliche Kündigung mit Grund erst nach einem Jahr an; was vor einem Jahr gilt, sagt
    er nicht ausdrücklich, und das Modell gibt deshalb ‚nicht geregelt‘ aus. -/
theorem frage_stmk_elf_monate : begruendungStmk 11 false = .nichtGeregelt := by decide

open AustrianLawLean.SbgGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in Salzburg hat einen befristeten Vertrag zweimal um je zwölf Monate verlängert. Ist das zulässig?
    **Antwort:** Ja, zwei Verlängerungen mit zusammen 24 Monaten bleiben im Rahmen des § 11 Abs 1 Gem-VBG. Wird das
    Dienstverhältnis darüber hinaus fortgesetzt, gilt es nach Abs 2 als unbefristet. -/
theorem frage_sbg_befristung_zwei_jahre : befristungVerlaengerung false 2 24 = .zulaessig := by decide

open AustrianLawLean.SbgGVBG.Dienstverhaeltnis in
/-- **Frage:** Ist in Salzburg nach fünf Jahren und zwei Monaten Dienstzeit die Kündigungsfrist drei Monate?
    **Antwort:** Ja, die Staffel des § 117 Gem-VBG nennt für fünf Jahre bis unter zehn Jahre drei Monate. -/
theorem frage_sbg_frist_fuenf_jahre : kuendigungsfrist 62 = .monate 3 := by decide

end AustrianLawLean.Fragen.GemeindeVertragsbedienstete
