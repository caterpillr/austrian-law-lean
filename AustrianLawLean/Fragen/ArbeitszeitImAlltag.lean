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
    **Antwort:** Nicht unbedingt. Über zehn Stunden am Tag oder 50 in der Woche dürfen Sie Überstunden ohne Grund ablehnen, außer in
    Notfällen. Bis dorthin kommt es auf Ihren Vertrag und Ihre Gründe an. Wegen der Ablehnung darf man Sie nicht benachteiligen. Mehr
    als 60 Stunden in der Woche sind nur in Ausnahmefällen erlaubt. -/
theorem sechzig_stunden_woche :
    ablehnung ⟨2026, 1, 1⟩ .nein true 12 60 = .ohneGrund ∧ ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 8 12 48 52 = some 2 ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 12 60 .ja .nein .ja .nein true = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .ja true 12 60 .nein .nein .ja .nein true = .ja ∧ benachteiligungVerboten .ohneGrund .ja = .ja ∧
    hoechstgrenzenVerstoesse [12, 12, 12, 12, 12] = [] ∧ hoechstgrenzenVerstoesse [12, 12, 12, 12, 13] = [.tagesarbeitszeit, .wochenarbeitszeit] ∧
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .sonstige = some false ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .sonstige = some false := by
  decide

open AZG.Geltungsbereich1 in
/-- **Frage:** Sie haben zwei Arbeitsverhältnisse: 40 Stunden bei einer Firma und 25 Stunden bei einer zweiten. Ist das erlaubt?
    **Antwort:** Nein. Beide Arbeitsverhältnisse zusammen dürfen die Höchstgrenzen nicht überschreiten. 65 Stunden in der Woche liegen
    über der Grenze von 60 Stunden. -/
theorem zwei_jobs_zusammen :
    zusammenVerstoesse ⟨2026, 1, 1⟩ [⟨.arbeitsverhaeltnis, [8, 8, 8, 8, 8]⟩, ⟨.arbeitsverhaeltnis, [4, 4, 4, 4, 4, 5]⟩] =
      some [.wochenarbeitszeit] ∧
    zusammenVerstoesse ⟨2026, 1, 1⟩ [⟨.arbeitsverhaeltnis, [8, 8, 8, 8, 8]⟩, ⟨.arbeitsverhaeltnis, [4, 4, 4, 4, 4]⟩] = some [] := by
  decide

open AZG.Normalarbeitszeit4 in
/-- **Frage:** Sie haben Gleitzeit und bleiben zwölf Stunden. Sind das Überstunden?
    **Antwort:** Offen. Zwölf Stunden sind nur dann normale Arbeitszeit, wenn die Vereinbarung ganze freie Tage aus dem Guthaben zulässt,
    auch in Verbindung mit dem Wochenende, und keine ältere günstigere Regel gilt. Sonst sind es höchstens zehn. Angeordnete Stunden über
    acht am Tag oder 40 in der Woche sind Überstunden. -/
theorem gleitzeit_zwoelf_stunden :
    gleitzeitTag ⟨2026, 1, 1⟩ true true .nein = some 12 ∧ gleitzeitTag ⟨2026, 1, 1⟩ true true .offen = none ∧
    gleitzeitTag ⟨2026, 1, 1⟩ false true .nein = some 10 ∧ gleitzeitTag ⟨2026, 1, 1⟩ true false .nein = some 10 ∧
    gleitzeitTag ⟨2026, 1, 1⟩ true true .ja = some 10 ∧ gleitzeitUeberstunden ⟨2026, 1, 1⟩ [12] = some 4 := by
  decide

/-! ## Nachtarbeit und Viertagewoche -/

open AZG.Nachtarbeit12a in
/-- **Frage:** Sie arbeiten regelmäßig nachts und haben ein zehnjähriges Kind. Bekommen Sie einen Tagesarbeitsplatz?
    **Antwort:** Offen. Sie müssen ihn verlangen, und es geht nur um einen geeigneten Arbeitsplatz, soweit der Betrieb das ermöglichen
    kann. Außerdem muss die Betreuung den Wechsel unbedingt erfordern. Dann gilt der Anspruch für die Dauer der Betreuungspflichten. -/
theorem tagesarbeitsplatz_mit_kind :
    versetzung .ja .ja .offen .nein .ja (some 10) = .offen ∧ versetzung .ja .ja .ja .nein .offen (some 10) = .offen ∧
    versetzung .ja .ja .ja .nein .ja (some 10) = .ja ∧ versetzung .ja .ja .nein .nein .ja (some 10) = .nein ∧
    versetzung .nein .ja .ja .nein .ja (some 10) = .nein := by
  decide

open AZG.Normalarbeitszeit4 in
/-- **Frage:** Ihre kleine Firma hat keinen Betriebsrat. Reicht eine Vereinbarung mit Ihnen für die Viertagewoche mit zehn Stunden?
    **Antwort:** Ja, wenn sie schriftlich ist und die 40 Stunden regelmäßig auf vier Tage verteilt werden. Mündlich reicht es nicht. In
    Baubetrieben gibt es diese Regel nicht. -/
theorem viertagewoche_ohne_betriebsrat :
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .ja false) = some ⟨10, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false false .ja false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .nein false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .ja true) = some regel := by
  decide

end AustrianLawLean.Fragen.ArbeitszeitImAlltag
