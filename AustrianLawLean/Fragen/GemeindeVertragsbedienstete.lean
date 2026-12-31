import AustrianLawLean.SbgGVBG.Dienstverhaeltnis
import AustrianLawLean.TirGVBG.Dienstverhaeltnis
import AustrianLawLean.StmkGVBG.Dienstverhaeltnis
import AustrianLawLean.StmkGVBG.Entgeltfortzahlung
import AustrianLawLean.StmkGVBG.Freistellung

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

/-! ## Langer Krankenstand und Pflegefreistellung (Steiermark, ab 31. Dezember 2026) -/

open AustrianLawLean.Grundlagen in
open AustrianLawLean.StmkGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie arbeiten als Vertragsbedienstete bei einer steirischen Gemeinde (ohne eigenes Statut) und sind seit 1. März
2027 ununterbrochen im Krankenstand. Die Gemeinde hat Sie am 1. Oktober 2027 nachweislich vom bevorstehenden Ende verständigt und
nicht gekündigt. Endet Ihr Dienstverhältnis trotzdem nach einem Jahr?
    **Antwort:** Ja, mit Ablauf des 29. Februar 2028, wenn Sie nicht vorher die Fortsetzung vereinbart haben; eine Kündigung
    braucht es nicht mehr. Ein besonderer Kündigungsschutz, etwa für begünstigte Behinderte, ist dabei nicht geprüft
    (§ 24 Abs 9 GVBG). -/
theorem frage_stmk_krankenstand_ein_jahr :
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ true false false false = some (.mitAblauf ⟨2028, 2, 29⟩) := by decide

open AustrianLawLean.Grundlagen in
open AustrianLawLean.StmkGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde (ohne eigenes Statut), sind seit 1. März 2027 im Krankenstand und
die Gemeinde verständigt Sie erst am 15. Jänner 2028 nachweislich. Ist Ihr Dienstverhältnis am 29. Februar 2028 zu Ende?
    **Antwort:** Nein, es endet erst drei Monate nach der Verständigung, am 15. April 2028, und auch dann nur, wenn Sie bis dahin
    weder den Dienst wieder angetreten noch die Fortsetzung vereinbart haben (§ 24 Abs 9 GVBG). -/
theorem frage_stmk_krankenstand_spaet_verstaendigt :
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2028, 1, 15⟩ true false false false = some (.nachVerstaendigung ⟨2028, 4, 15⟩) := by decide

open AustrianLawLean.Grundlagen in
open AustrianLawLean.StmkGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde (ohne eigenes Statut), sind seit 1. Jänner 2026 im Krankenstand,
wurden im Juni 2026 nachweislich verständigt und nicht gekündigt. Endet Ihr Dienstverhältnis mit Ende des Jahres 2026 von selbst?
    **Antwort:** Das ist offen. Die Jahresfrist läuft mit dem 31. Dezember 2026 ab, an dem die neue Regel gerade in Kraft tritt;
    nach ihr endet das Dienstverhältnis von selbst; bisher konnte die Gemeinde kündigen, und ob es ohne Kündigung endete, war
    nicht geklärt. Eine Übergangsregel fehlt
    (§ 24 Abs 9 GVBG). -/
theorem frage_stmk_krankenstand_2026 :
    endeAbs9 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ true false false false = some .offen := by decide

open AustrianLawLean.StmkGVBG.Freistellung in
/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde (ohne eigenes Statut). Die Person, die Ihr gesundes 19-jähriges Kind
ständig betreut, fällt 2027 aus. Bekommen Sie dafür Pflegefreistellung?
    **Antwort:** Nein, dafür nicht mehr: Die Freistellung zur Betreuung gilt seit 31. Dezember 2026 nur für Kinder unter 18
    Jahren. Ist das Kind krank, kann ein anderer Grund gelten (§ 30b GVBG). -/
theorem frage_stmk_betreuung_erwachsenes_kind :
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .betreuungsausfall, alter := 19, krank := false } = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.GemeindeVertragsbedienstete
