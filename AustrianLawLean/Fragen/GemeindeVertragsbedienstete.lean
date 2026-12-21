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
/-- **Frage:** Eine Tiroler Gemeinde will einer Vertragsbediensteten kündigen, deren Dienstverhältnis noch nicht ununterbrochen ein
Jahr gedauert hat (zum Beispiel nach elf Monaten). Darf sie das mündlich und ohne Angabe von Gründen tun?
    **Antwort:** Ja, was Form und Begründung betrifft: Nach § 94 Abs 1 G-VBG darf der Dienstgeber unter einem ununterbrochenen
    Jahr auch mündlich und ohne Angabe des Grundes kündigen (für jede ununterbrochene Dauer unter zwölf Monaten). Ob die Kündigung
    sonst wirksam ist (Kündigungsbeschränkungen außerhalb des § 94 Abs 1, Frist), ist nicht modelliert. -/
theorem frage_tirol_muendlich_unter_einem_jahr (d : Nat) (h : d < 12) : kuendigungsform d = .muendlichOhneGrund := by
  simp [kuendigungsform, h]

open AustrianLawLean.StmkGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in der Steiermark kündigt einer vollbeschäftigten Vertragsbediensteten, deren Dienstverhältnis noch nicht
ununterbrochen ein Jahr gedauert hat (zum Beispiel nach elf Monaten), ohne Angabe von Gründen. Ist das zulässig?
    **Antwort:** Offen. Der Text ordnet die schriftliche Kündigung mit Grund erst nach einem Jahr an; was vor einem Jahr gilt, sagt
    er nicht ausdrücklich, und das Modell gibt deshalb für jede Dauer unter zwölf Monaten ‚nicht geregelt‘ aus. -/
theorem frage_stmk_unter_einem_jahr (d : Nat) (h : d < 12) : begruendungStmk d false = .nichtGeregelt := by
  simp [begruendungStmk, h]

open AustrianLawLean.SbgGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in Salzburg hat einen befristeten Vertrag zweimal um je zwölf Monate verlängert. Ist das zulässig?
    **Antwort:** Ja, zwei Verlängerungen mit zusammen genau 24 Monaten bleiben im Rahmen des § 11 Abs 1 Gem-VBG. Wird das
    Dienstverhältnis darüber hinaus fortgesetzt, gilt es nach Abs 2 als unbefristet. -/
theorem frage_sbg_befristung_zwei_jahre : befristungVerlaengerung false 2 24 false = .zulaessig := by decide

open AustrianLawLean.SbgGVBG.Dienstverhaeltnis in
/-- **Frage:** Eine Gemeinde in Salzburg hat einen befristeten Vertrag zweimal verlängert, die Verlängerungen dauern zusammen zwei
Jahre und zehn Tage. Ist das zulässig?
    **Antwort:** Nein, die Verlängerungen dürfen nach § 11 Abs 1 Gem-VBG zwei Jahre „nicht überschreiten“; zehn Tage über den
    24 vollen Monaten überschreiten die Grenze. -/
theorem frage_sbg_befristung_zwei_jahre_und_tage : befristungVerlaengerung false 2 24 true = .unzulaessig := by decide

open AustrianLawLean.SbgGVBG.Dienstverhaeltnis in
/-- **Frage:** Ist in Salzburg nach fünf Jahren und zwei Monaten Dienstzeit (zugerechnete Dauer) die Länge der Kündigungsfrist drei
Monate?
    **Antwort:** Ja, die Staffel des § 117 Gem-VBG nennt für fünf Jahre bis unter zehn Jahre drei Monate (hier für jede zugerechnete
    Dauer von 60 bis 119 Monaten). Das Ende der Frist (Ablauf eines Kalendermonats, § 117 Satz 2) ist nicht modelliert. -/
theorem frage_sbg_frist_fuenf_jahre (d : Nat) (h1 : 60 ≤ d) (h2 : d < 120) : kuendigungsfrist d = .monate 3 := by
  unfold kuendigungsfrist
  repeat' (first | split)
  all_goals first | rfl | omega

end AustrianLawLean.Fragen.GemeindeVertragsbedienstete
