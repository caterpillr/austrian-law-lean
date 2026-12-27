import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.AZG.Normalarbeitszeit4
import AustrianLawLean.AZG.Ueberstunden7
import AustrianLawLean.AZG.Nachtarbeit12a

/-!
# Fragen: Arbeitszeit im Alltag

Beispielfragen zum Arbeitszeitgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.ArbeitszeitImAlltag

/-! ## Überstunden und Arbeitszeit -/

open AZG.Ueberstunden7 AZG.Arbeitszeit in
/-- **Frage:** Ihr Chef verlangt, dass Sie diese Woche 60 Stunden arbeiten. Müssen Sie das?
    **Antwort:** Nein. Über zehn Stunden am Tag oder 50 in der Woche dürfen Sie Überstunden ohne Grund ablehnen (§ 7 Abs 6 AZG). Sie
    dürfen deswegen nicht benachteiligt werden. Mehr als 60 Stunden in der Woche ist nur in Ausnahmefällen erlaubt. -/
theorem sechzig_stunden_woche :
    ablehnung ⟨2026, 1, 1⟩ true 12 60 = .ohneGrund ∧ pflicht ⟨2026, 1, 1⟩ true 12 60 .ja .nein .ja .nein true = .nein ∧
    benachteiligungVerboten true true = true ∧
    hoechstgrenzenVerstoesse [12, 12, 12, 12, 12] = [] ∧ hoechstgrenzenVerstoesse [12, 12, 12, 12, 13] = [.tagesarbeitszeit, .wochenarbeitszeit] ∧
    tagUeberZwoelfMoeglich .sonstige = false ∧ wocheUeberSechzigMoeglich .sonstige = false := by
  decide

open AZG.Geltungsbereich1 in
/-- **Frage:** Sie arbeiten 40 Stunden bei einer Firma und 25 Stunden bei einer zweiten. Ist das erlaubt?
    **Antwort:** Nein. Beide Arbeitsverhältnisse zusammen dürfen die Höchstgrenzen nicht überschreiten (§ 2 Abs 2 AZG). 65 Stunden in der
    Woche liegen über der Grenze von 60 Stunden. -/
theorem zwei_jobs_zusammen :
    zusammenVerstoesse [⟨.arbeitsverhaeltnis, [8, 8, 8, 8, 8]⟩, ⟨.arbeitsverhaeltnis, [4, 4, 4, 4, 4, 5]⟩] = [.wochenarbeitszeit] ∧
    zusammenVerstoesse [⟨.arbeitsverhaeltnis, [8, 8, 8, 8, 8]⟩, ⟨.arbeitsverhaeltnis, [4, 4, 4, 4, 4]⟩] = [] := by
  decide

open AZG.Normalarbeitszeit4 in
/-- **Frage:** Sie haben Gleitzeit und bleiben zwölf Stunden. Sind das Überstunden?
    **Antwort:** Offen. Zwölf Stunden sind Normalarbeitszeit nur, wenn die Vereinbarung Zeitguthaben ganztägig verbrauchen lässt und das
    im Zusammenhang mit dem Wochenende nicht ausschließt. Sonst sind es höchstens zehn. Angeordnete Stunden über acht am Tag oder 40 in
    der Woche sind Überstunden. -/
theorem gleitzeit_zwoelf_stunden :
    gleitzeitTag ⟨2026, 1, 1⟩ true true = some 12 ∧ gleitzeitTag ⟨2026, 1, 1⟩ false true = some 10 ∧
    gleitzeitTag ⟨2026, 1, 1⟩ true false = some 10 ∧ gleitzeitUeberstunden ⟨2026, 1, 1⟩ [12] = some 4 := by
  decide

/-! ## Nachtarbeit und Viertagewoche -/

open AZG.Nachtarbeit12a in
/-- **Frage:** Sie arbeiten regelmäßig nachts und haben ein zehnjähriges Kind. Bekommen Sie einen Tagesarbeitsplatz?
    **Antwort:** Offen. Der Anspruch besteht nur entsprechend den betrieblichen Möglichkeiten. Außerdem muss die Betreuung ihn unbedingt
    erfordern (§ 12c AZG). Ist beides erfüllt, haben Sie ihn für die Dauer der Betreuungspflichten. -/
theorem tagesarbeitsplatz_mit_kind :
    versetzung .ja .ja .offen .nein .ja (some 10) = .offen ∧ versetzung .ja .ja .ja .nein .offen (some 10) = .offen ∧
    versetzung .ja .ja .ja .nein .ja (some 10) = .ja ∧ versetzung .ja .ja .nein .nein .ja (some 10) = .nein := by
  decide

open AZG.Normalarbeitszeit4 in
/-- **Frage:** Ihre kleine Firma hat keinen Betriebsrat. Reicht eine Vereinbarung mit Ihnen für die Viertagewoche mit zehn Stunden?
    **Antwort:** Ja, wenn sie schriftlich ist und die 40 Stunden regelmäßig auf vier Tage verteilt werden (§ 4 Abs 8 AZG). Mündlich
    reicht es nicht. In Baubetrieben gibt es diese Regel nicht. -/
theorem viertagewoche_ohne_betriebsrat :
    hoechstNormal (.viertage false false true .ja false) = some ⟨10, some 40⟩ ∧
    hoechstNormal (.viertage false false false .ja false) = some regel ∧
    hoechstNormal (.viertage false false true .nein false) = some regel ∧
    hoechstNormal (.viertage false false true .ja true) = some regel := by
  decide

end AustrianLawLean.Fragen.ArbeitszeitImAlltag
