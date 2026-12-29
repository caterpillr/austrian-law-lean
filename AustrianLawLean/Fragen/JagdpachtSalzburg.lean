import AustrianLawLean.SbgJagdG.Jagdgebiet
import AustrianLawLean.SbgJagdG.Verpachtung
import AustrianLawLean.SbgJagdG.Paechter
import AustrianLawLean.SbgJagdG.Pachtende

/-!
# Fragen: Jagdpacht in Salzburg

Beispielfragen zum Salzburger Jagdgesetz 1993, §§ 15 bis 40. Die Antworten gelten im Modell (siehe Dateikopf der
Module), nach der am 28. Dezember 2026 geltenden Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdpachtSalzburg

/-! ## Jagdpacht in Salzburg -/

open AustrianLawLean.SbgJagdG.Jagdgebiet in
/-- **Frage:** Ein 114 ha großes Stück Gemeinschaftsjagd ist in Salzburg ganz von einer Eigenjagd umschlossen. Ist das ein
Jagdeinschluss?
**Antwort:** Ja. Es liegt unter 115 ha und ist ganz umschlossen (§ 17 Abs 2 Sbg. Jagdgesetz). Bei 115 ha wäre es keiner. -/
theorem frage_jagdeinschluss : jagdeinschluss 114 true false = true ∧ jagdeinschluss 115 true false = false := by decide

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Die Jagdkommission in Salzburg will die Gemeinschaftsjagd ohne Versteigerung vergeben, und fünf von zehn
Grundeigentümern widersprechen binnen vier Wochen. Gilt die Zustimmung als erteilt?
**Antwort:** Nein. Schon die Hälfte der Eigentümer genügt, um das zu verhindern (§ 30 Abs 2 Sbg. Jagdgesetz). -/
theorem frage_widerspruch_sbg : zustimmungErteilt ⟨10, 5, 100, 0⟩ = false := by decide

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Bei der Versteigerung einer Gemeinschaftsjagd in Salzburg bietet niemand, der Ausrufpreis war 4 000 Euro. Wird mit
demselben Preis neu ausgeschrieben?
**Antwort:** Nein, mit der Hälfte, also 2 000 Euro (§ 29 Abs 6 Sbg. Jagdgesetz). -/
theorem frage_ausrufpreis : neuerAusrufpreis 400000 = 200000 := by decide

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Sie haben als Grundeigentümer in Salzburg 2026 einen Anteil am Jagdpachtzins von 6,99 Euro und verlangen ihn nicht
binnen acht Wochen nach Ablauf der Einspruchsfrist. Bekommen Sie ihn noch?
**Antwort:** Nein. Anteile unter 7 Euro verfallen, wenn sie nicht binnen dieser acht Wochen begehrt werden (§ 34 Abs 3 Sbg.
Jagdgesetz). Die Landesregierung kann den Betrag durch Verordnung neu festsetzen. -/
theorem frage_verfall_sbg : anteilVerfaellt ⟨2026, 1, 1⟩ 699 false = some true := by decide

open AustrianLawLean.SbgJagdG.Paechter in
/-- **Frage:** Darf in Salzburg eine GmbH ohne Jagdkarte eine Jagd pachten, wenn sie einen Jagdleiter bestellt hat?
**Antwort:** Ja, wenn auch sonst nichts gegen sie spricht (§ 25 Abs 1 lit b, Abs 2 und 3 Sbg. Jagdgesetz). -/
theorem frage_gmbh : pachtfaehig ⟨2026, 1, 1⟩ (.juristisch true) ⟨.nein, false⟩ = some .ja := by decide

open AustrianLawLean.SbgJagdG.Paechter in
/-- **Frage:** Von zwei Mitgliedern einer Jagdgesellschaft in Salzburg scheidet eines mit Zustimmung des Verpächters aus, der
Fortsetzung durch das andere stimmt er aber nicht zu. Läuft die Pacht weiter?
**Antwort:** Nein, sie ist erloschen (§ 26 Abs 6 Sbg. Jagdgesetz). -/
theorem frage_gesellschaft : ausscheiden ⟨2026, 1, 1⟩ 1 .ja false = some .erloschen := by decide

open AustrianLawLean.SbgJagdG.Pachtende in
/-- **Frage:** Der Pächter einer Jagd in Salzburg zahlt den Pachtzins nicht. Kann die Jagdbehörde die Pacht ohne Antrag der
Jägerschaft oder der Jagdkommission auflösen?
**Antwort:** Nein, bei diesem Grund nur auf Antrag (§ 37 Abs 1 lit d Sbg. Jagdgesetz). -/
theorem frage_aufloesung : aufloesbar ⟨2026, 1, 1⟩ .d .amts false .ja = some .nein := by decide

open AustrianLawLean.SbgJagdG.Pachtende in
/-- **Frage:** Der Pächter einer Gemeinschaftsjagd in Salzburg ist am 2. März 2026 gestorben, und die Vertretung des Nachlasses
erklärt am 3. Juni schriftlich die Fortsetzung und zeigt einen Jagdleiter an. Ist das rechtzeitig?
**Antwort:** Nein. Die drei Monate endeten am 2. Juni (§ 36 Abs 1 Sbg. Jagdgesetz). -/
theorem frage_tod_sbg : pachtBleibtVorlaeufig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ true true = .nein := by decide +kernel

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Ein Jagdpachtvertrag in Salzburg wurde am Montag, 2. März 2026, geschlossen, und der Pächter leistet die Kaution am
30. März. Ist das rechtzeitig?
**Antwort:** Ja. Das sind genau vier Wochen ab Abschluss (§ 32 Abs 1 Sbg. Jagdgesetz). -/
theorem frage_kaution_sbg : kautionRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.JagdpachtSalzburg
