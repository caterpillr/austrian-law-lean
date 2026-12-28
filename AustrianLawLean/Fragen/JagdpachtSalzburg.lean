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
/-- **Frage:** Ein 114 ha großes Stück Gemeinschaftsjagd ist in Salzburg ganz von einem Eigenjagdgebiet umschlossen. Ist das
    ein Jagdeinschluss?
    **Antwort:** Ja, unter 115 ha und ganz umschlossen (§ 17 Abs 2). Bei 115 ha wäre es keiner. -/
theorem frage_jagdeinschluss : jagdeinschluss 114 true false = true ∧ jagdeinschluss 115 true false = false := by decide

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Die Jagdkommission in Salzburg will die Gemeinschaftsjagd ohne Versteigerung vergeben. Von zehn Grundeigentümern
    widersprechen fünf binnen vier Wochen. Gilt die Zustimmung als erteilt?
    **Antwort:** Nein, schon die Hälfte der Eigentümer genügt, um sie zu verhindern (§ 30 Abs 2). -/
theorem frage_widerspruch : zustimmungErteilt ⟨10, 5, 100, 0⟩ = false := by decide

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Bei der Versteigerung einer Gemeinschaftsjagd in Salzburg bietet niemand. Der Ausrufpreis war 4 000 Euro. Wird mit
    demselben Preis neu ausgeschrieben?
    **Antwort:** Nein, mit der Hälfte, also 2 000 Euro (§ 29 Abs 6). -/
theorem frage_ausrufpreis : neuerAusrufpreis 400000 = 200000 := by decide

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Ein Grundeigentümer in Salzburg hat 2026 einen Anteil am Jagdpachtzins von 6,99 Euro
    und begehrt ihn nicht binnen acht Wochen nach Ablauf der
    Einspruchsfrist. Bekommt
    er ihn noch?
    **Antwort:** Nein, Anteile unter 7 Euro verfallen, wenn sie nicht binnen dieser acht Wochen begehrt werden (§ 34 Abs 3). Die
    Landesregierung kann den Betrag durch Verordnung neu festsetzen. -/
theorem frage_verfall : anteilVerfaellt ⟨2026, 1, 1⟩ 699 false = some true := by decide

open AustrianLawLean.SbgJagdG.Paechter in
/-- **Frage:** Darf eine GmbH ohne Jagdkarte eine Jagd in Salzburg pachten, wenn sie einen Jagdleiter bestellt hat?
    **Antwort:** Ja, wenn auch sonst nichts gegen sie spricht (§ 25 Abs 1 lit b, Abs 2 und 3). -/
theorem frage_gmbh : pachtfaehig ⟨2026, 1, 1⟩ (.juristisch true) ⟨.nein, false⟩ = some .ja := by decide

open AustrianLawLean.SbgJagdG.Paechter in
/-- **Frage:** Von zwei Mitgliedern einer Jagdgesellschaft in Salzburg scheidet eines mit Zustimmung des Verpächters aus; der Fortsetzung durch das
    andere stimmt er nicht zu. Läuft die Pacht weiter?
    **Antwort:** Nein, sie ist erloschen (§ 26 Abs 6). -/
theorem frage_gesellschaft : ausscheiden ⟨2026, 1, 1⟩ 1 .ja false = some .erloschen := by decide

open AustrianLawLean.SbgJagdG.Pachtende in
/-- **Frage:** Der Pächter einer Jagd in Salzburg zahlt den Pachtzins nicht. Kann die Jagdbehörde die Pacht ohne Antrag von Jägerschaft oder
    Jagdkommission auflösen?
    **Antwort:** Nein, bei diesem Grund nur auf Antrag (§ 37 Abs 1 lit d). -/
theorem frage_aufloesung : aufloesbar ⟨2026, 1, 1⟩ .d .amts false .ja = some .nein := by decide

open AustrianLawLean.SbgJagdG.Pachtende in
/-- **Frage:** Der Pächter einer Gemeinschaftsjagd in Salzburg ist am 2. März 2026 gestorben. Die Vertretung des Nachlasses erklärt am 3. Juni schriftlich, die Pacht
    fortsetzen zu wollen, und zeigt einen Jagdleiter an. Rechtzeitig?
    **Antwort:** Nein, die drei Monate endeten am 2. Juni (§ 36 Abs 1). -/
theorem frage_tod : pachtBleibtVorlaeufig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ true true = .nein := by decide +kernel

open AustrianLawLean.SbgJagdG.Verpachtung in
/-- **Frage:** Der Vertrag über eine Jagdpacht in Salzburg wurde am Montag, 2. März 2026, geschlossen. Der Pächter leistet die Kaution am 30. März.
    Rechtzeitig?
    **Antwort:** Ja, das sind genau vier Wochen ab Abschluss (§ 32 Abs 1). -/
theorem frage_kaution : kautionRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.JagdpachtSalzburg
