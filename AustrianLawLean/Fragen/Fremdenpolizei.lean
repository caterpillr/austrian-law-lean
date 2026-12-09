import AustrianLawLean.FPG.Aufenthalt
import AustrianLawLean.FPG.Ausreisefrist
import AustrianLawLean.FPG.Einreiseverbot
import AustrianLawLean.FPG.Abschiebung
import AustrianLawLean.FPG.SchubhaftDauer
import AustrianLawLean.FPG.Strafen

/-!
# Fragen: Fremdenpolizei

Beispielfragen an die Module von AP 136 (Fremdenpolizeigesetz 2005 und BFA-Verfahrensgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module); Wertungen wie Fluchtgefahr oder Gefährdung sind dort Parameter. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fremdenpolizei

/-! ## Ausreise -/

open FPG.Ausreisefrist in
open AustrianLawLean.AVG.Fristen (tagNr) in
/-- **Frage:** Meine Rückkehrentscheidung ist am Dienstag, 8. Dezember 2026, durchsetzbar geworden. Es liegen keine Gefährdung der öffentlichen Ordnung, keine Fluchtgefahr und keine besonderen Umstände vor. Habe ich bis Dienstag, 22. Dezember 2026, Zeit, freiwillig auszureisen?
    **Antwort:** Ja, die Frist für die freiwillige Ausreise beträgt 14 Tage ab Durchsetzbarkeit (§ 55 Abs 2 FPG); der Tag der Durchsetzbarkeit zählt nicht mit, der letzte Tag ist also der 22. Dezember, ein Werktag, an dem auch die Verschiebung des Fristendes nach § 33 Abs 2 AVG nichts ändert. Mit einer Gefährdung oder Fluchtgefahr (§ 55 Abs 4 FPG)
    gäbe es gar keine Frist, und ein Einreiseverbot nach § 53 Abs 2 oder 3 FPG würde die Gefährdung als gegeben behandeln. -/
theorem frage_ausreisefrist_vierzehn_tage :
    frist ⟨false, false, false, false, false, false, 0⟩ = .tage 14 ∧
    ausreiseRoh (beginn (tagNr 2026 12 8) none) 14 = tagNr 2026 12 22 ∧
    ausreiseVerschoben (beginn (tagNr 2026 12 8) none) 14 = tagNr 2026 12 22 ∧
    frist ⟨false, false, false, true, false, false, 0⟩ = .keine := by
  decide

/-! ## Einreiseverbot -/

open FPG.Einreiseverbot in
/-- **Frage:** Ich bin wegen einer Verwaltungsübertretung mit einer Geldstrafe von 1 000 Euro rechtskräftig bestraft worden, sonst nichts. Kann das Bundesamt zusammen mit der Rückkehrentscheidung ein Einreiseverbot für sechs Jahre erlassen?
    **Antwort:** Nein, mit der Geldstrafe von 1 000 Euro gilt ein Grund nach § 53 Abs 2 Z 2 FPG als gegeben, und dann darf das Einreiseverbot höchstens fünf Jahre dauern. Zehn Jahre oder unbefristet gibt es nur, wenn bestimmte Tatsachen die Annahme einer schwerwiegenden Gefahr rechtfertigen (§ 53 Abs 3 FPG); eine Strafe von 999,99 Euro
    wäre noch kein Fall der Z 2. -/
theorem frage_einreiseverbot_sechs_jahre :
    hoechstdauer { leer with geldstrafeCent := 100000 } = .jahre 5 ∧
    abs2Z2 99999 false = false ∧
    hoechstdauer { leer with geldstrafeCent := 100000, schwerwiegendeGefahr := true } = .jahre 10 := by
  decide

/-! ## EWR-Bürger ohne Anmeldung -/

open FPG.Aufenthalt in
/-- **Frage:** Ich bin Staatsbürgerin eines anderen EWR-Staates, am 1. Juli 2026 nach Österreich gezogen und arbeite hier seit dem ersten Tag. Ich habe mich bei der Behörde nie angemeldet. Halte ich mich am 9. Dezember 2026 unrechtmäßig im Bundesgebiet auf?
    **Antwort:** Nein, als Arbeitnehmerin sind Sie nach § 51 Abs 1 Z 1 NAG zum Aufenthalt für mehr als drei Monate berechtigt, und die Anzeige binnen vier Monaten ab Einreise (§ 53 Abs 1 NAG) ändert am Bestehen des Rechts nichts; die Anmeldebescheinigung ist ein Nachweis. Sie haben die Frist (nach Modell 1. November 2026) versäumt,
    das bleibt eine Pflichtverletzung, aber kein unrechtmäßiger Aufenthalt. Das ist die Lesart des Modells; ob die Pflichtverletzung zu einer Strafe führt, ist nicht modelliert. -/
theorem frage_ewr_ohne_anmeldung :
    ewrRechtmaessig ⟨⟨2026, 7, 1⟩, ⟨2026, 12, 9⟩, true, false, false, false⟩ = true ∧
    anzeigeVersaeumt ⟨⟨2026, 7, 1⟩, ⟨2026, 12, 9⟩, true, false, false, false⟩ = true ∧
    ewrRechtmaessig ⟨⟨2026, 7, 1⟩, ⟨2026, 12, 9⟩, false, false, false, false⟩ = false := by
  decide

/-! ## Schubhaft -/

open FPG.SchubhaftDauer in
open AustrianLawLean.AVG.Fristen (tagNr) in
/-- **Frage:** Ich bin volljährig und am 31. Oktober 2026 in Schubhaft genommen worden. Es liegt kein besonderer Fall vor (kein Antrag nach § 51 FPG, keine Gründe nach § 80 Abs 4 FPG, kein Antragsteller). Darf die Schubhaft am 1. Mai 2027 noch aufrechterhalten werden?
    **Antwort:** Nein, die Schubhaftdauer darf bei Volljährigen grundsätzlich sechs Monate nicht überschreiten (§ 80 Abs 2 Z 2 FPG); sechs Monate ab 31. Oktober enden im Modell am 30. April 2027, an dem die Schubhaft noch zulässig ist, am 1. Mai nicht mehr. Ob die Schubhaft bis dahin verhältnismäßig ist, ist eine andere Frage; die Höchstdauer
    ist eine Obergrenze. Liegt einer der Gründe nach Abs 4 vor, wären es höchstens 18 Monate, also bis 30. April 2028. -/
theorem frage_schubhaft_sechs_monate :
    zulaessigBis (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 4 30) = true ∧
    zulaessigBis (gewoehnlich ⟨2026, 10, 31⟩) (tagNr 2027 5 1) = false ∧
    zulaessigBis { gewoehnlich ⟨2026, 10, 31⟩ with abs4 := true } (tagNr 2027 5 1) = true := by
  decide

/-! ## Duldung und Strafe -/

open FPG.Abschiebung in
open AustrianLawLean.BFAVG.Privatleben in
/-- **Frage:** Das Bundesamt hat festgestellt, dass meine Rückkehrentscheidung nur vorübergehend unzulässig ist (§ 9 Abs 3 BFA-VG), und mir eine Karte für Geduldete ausgestellt. Mache ich mich strafbar, wenn ich weiter in Österreich bleibe?
    **Antwort:** Nein, solange Sie geduldet sind, liegt keine Verwaltungsübertretung nach § 120 Abs 1a FPG vor (§ 120 Abs 5 Z 2 FPG), obwohl der Aufenthalt nach § 31 Abs 1a Z 3 FPG nicht rechtmäßig ist und Ihre Ausreiseverpflichtung nach § 46a Abs 1 FPG unberührt bleibt. Die Duldung nach Z 4 besteht, solange die Rückkehrentscheidung vorübergehend unzulässig ist (§ 46a Abs 1 Z 4 FPG); ausdrücklich „mit Wegfall der Hinderungsgründe“ endet nach Abs 2 nur die Duldung nach Z 3. Die Karte gilt ein Jahr ab dem Ausstellungsdatum
    (§ 46a Abs 5 FPG) und wird bei weiterem Vorliegen der Voraussetzungen auf Antrag verlängert. Bei Ausstellung am 9. Dezember 2026 ist der letzte Tag der 8. Dezember 2027. -/
theorem frage_duldung_straffrei :
    ausspruch ⟨true, false, false, false⟩ = .unzulaessigVorUebergehend ∧
    duldungGrundAbs1Z4 ⟨true, false, false, false⟩ = true ∧
    FPG.Strafen.ergebnis ⟨.aufenthalt, false, false, true, false, false, false, false, false⟩ = .keineUebertretung .geduldet ∧
    kartenEnde ⟨2026, 12, 9⟩ 0 = AustrianLawLean.AVG.Fristen.tagNr 2027 12 8 := by
  decide

end AustrianLawLean.Fragen.Fremdenpolizei
