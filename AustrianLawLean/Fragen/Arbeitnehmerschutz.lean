import AustrianLawLean.ASchG.Gefahrenermittlung
import AustrianLawLean.ASchG.Sicherheitsvertrauenspersonen
import AustrianLawLean.ASchG.Praeventivdienste
import AustrianLawLean.ASchG.Bildschirmarbeit
import AustrianLawLean.ASchG.Strafbestimmungen

/-!
# Fragen: Arbeitnehmerschutz

Beispielfragen an die Module von AP 72 (ArbeitnehmerInnenschutzgesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Arbeitnehmerschutz

/-! ## Sicherheitsvertrauenspersonen -/

open ASchG.Sicherheitsvertrauenspersonen in
/-- **Frage:** In unserer Firma arbeiten regelmäßig 12 Leute, wir haben keinen Betriebsrat. Müssen wir
    eine Sicherheitsvertrauensperson bestellen? **Antwort:** Ja, ab mehr als 10 regelmäßig beschäftigten
    Arbeitnehmern sind Sicherheitsvertrauenspersonen zu bestellen (§ 10 Abs 4 Z 1 ASchG); ohne
    Betriebsrat sind alle Arbeitnehmer schriftlich zu informieren, und bei Einwänden von mindestens
    einem Drittel muss eine andere Person bestellt werden. -/
theorem frage_svp_pflicht_12 :
    pflicht { arbeitnehmer := 12, belegschaftsorgan := false } = true := by
  decide

open ASchG.Sicherheitsvertrauenspersonen in
/-- **Frage:** Wir sind 30 Beschäftigte und haben bisher keine Sicherheitsvertrauensperson. Ist das nach
    § 130 Abs 1 Z 12 ASchG strafbar? **Antwort:** Nein, die Pflicht besteht zwar (mehr als 10), die
    Strafbarkeit nach Z 12 beginnt aber erst bei mehr als 50 Arbeitnehmern; ob eine andere Ziffer des
    § 130 greift, sagt das Modell nicht. -/
theorem frage_svp_strafe_30 :
    strafbarNachZ12 { arbeitnehmer := 30, belegschaftsorgan := false } false = false := by
  decide

/-! ## Begehungen und Präventionszeit -/

open ASchG.Praeventivdienste in
/-- **Frage:** Wir sind ein Büro mit 8 Beschäftigten, nur Schreibtischarbeit. Genügt es, wenn alle drei
    Kalenderjahre eine Begehung stattfindet? **Antwort:** Ja, in Arbeitsstätten mit 1 bis 10
    Arbeitnehmern, in denen nur Büroarbeitsplätze eingerichtet sind, muss mindestens einmal in drei
    Kalenderjahren begangen werden (§ 77a Abs 2 Z 1a ASchG). -/
theorem frage_begehung_buero_8 :
    begehungsintervall { regelmaessig := 8, nurBuero := true } = some 3 := by
  decide

open ASchG.Praeventivdienste in
/-- **Frage:** Wir haben 52 Beschäftigte, davon 3 Lehrlinge. Gilt für uns noch die Betreuung durch
    Begehungen wie für Betriebe bis 50? **Antwort:** Ja, bis zu 53 Arbeitnehmer zählen mit, wenn die
    Grenze von 50 nur wegen der Lehrlinge oder begünstigten Behinderten überschritten wird (§ 77a Abs 5
    letzter Satz ASchG; nicht in Lehrwerkstätten und ähnlichen Ausbildungsstätten, Abs 7). -/
theorem frage_begehung_52_mit_lehrlingen :
    betreuung { regelmaessig := 52, lehrlingeUndBegBehinderte := 3 } = .begehungen := by
  decide

open ASchG.Praeventivdienste in
/-- **Frage:** Unser Betrieb hat 60 Beschäftigte, alle in Vollzeit an Büroarbeitsplätzen, keine
    Nachtarbeit. Muss die jährliche Präventionszeit insgesamt 72 Stunden betragen?
    **Antwort:** Ja, die Präventionszeit beträgt 1,2 Stunden je Arbeitnehmer an Büroarbeitsplätzen, das
    sind 72 Stunden (§ 82a Abs 2 Z 1 ASchG). Davon müssen mindestens 40 vH (28,8 Stunden) auf
    Sicherheitsfachkräfte und 35 vH (25,2 Stunden) auf Arbeitsmediziner entfallen; die restlichen 25 vH
    (18 Stunden) dürfen auch sonstige Fachleute leisten (§ 82a Abs 5 ASchG). -/
theorem frage_praeventionszeit_60_buero :
    praeventionszeit { bueroH := 6000, sonstigeH := 0 } = 720 ∧
    anteileErfuellt 720 288 252 180 = true ∧ anteileErfuellt 720 287 252 181 = false ∧
    anteileErfuellt 720 288 251 181 = false := by
  decide

/-! ## Bildschirmarbeit und Strafen -/

open ASchG.Bildschirmarbeit in
/-- **Frage:** Ich sitze den ganzen Tag am Bildschirm und brauche laut Augenuntersuchung eine
    Bildschirmbrille für 150 Euro. Muss ich etwas dazuzahlen? **Antwort:** Nein, wenn eine normale Brille
    am Bildschirm nicht genügt und die 150 Euro für den Schutz nötig sind. Der Arbeitgeber zahlt, was die
    Sozialversicherung nicht übernimmt (§ 68 Abs 4 ASchG, § 12 der Bildschirmarbeitsverordnung). Eine
    teurere Fassung auf eigenen Wunsch zahlen Sie selbst. -/
theorem frage_bildschirmbrille :
    bildschirmbrille true .ja .nein = .ja ∧ bildschirmbrille true .ja .ja = .nein ∧
    brillenkosten 15000 15000 3000 = ⟨12000, 3000, 0⟩ ∧ (brillenkosten 25000 15000 3000).beschaeftigter = 10000 := by
  decide

open ASchG.Strafbestimmungen in
/-- **Frage:** Die Behörde hat gegen mich als Arbeitgeber wegen einer nicht durchgeführten Evaluierung
    der Gefahren 100 Euro Geldstrafe verhängt, es ist die erste Übertretung. Liegt das im gesetzlichen
    Rahmen? **Antwort:** Nein, der Rahmen des § 130 Abs 1 ASchG beginnt im Erstfall bei 166 Euro. -/
theorem frage_strafe_evaluierung :
    imRahmen .gefahrenermittlung false 100 = false := by
  decide

end AustrianLawLean.Fragen.Arbeitnehmerschutz
