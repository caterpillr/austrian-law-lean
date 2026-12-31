import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeVKG.Teilzeit
import AustrianLawLean.NoeMSchLG.Karenz
import AustrianLawLean.NoeMSchLG.Mutterschutz
import AustrianLawLean.NoeMSchLG.Teilzeit

/-!
# Schutzfrist, Karenz und Elternteilzeit im niederösterreichischen Landes- und Gemeindedienst (NÖ MSchLG, NÖ VKUG)

Die Zeilen auf der Seite Fristen: §§ 4, 15, 15a, 15b und 15f NÖ MSchLG und § 11 NÖ VKUG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schutzfrist nach der Geburt im NÖ Landes- und Gemeindedienst, acht bis sechzehn Wochen; Karenzmeldungen der Mutter (§§ 4, 15, 15b NÖ MSchLG); Meldefristen der Elternteilzeit (§ 11 NÖ VKUG, §§ 15a, 15f NÖ MSchLG) | `noe_schutzfrist_acht_wochen`, `noe_karenz_meldungen`, `noe_teilzeit_meldefristen`, `noe_anschluss_meldungen`

namespace AustrianLawLean.Alltagsfristen.NoeMSchLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei Zusatz)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschäftigungsverbot nach der Entbindung (§ 4 Abs 1). -/
  | schutzfristNachGeburt
  /-- Bekanntgabe von Beginn und Dauer des Karenzurlaubs (§ 15 Abs 5 Satz 1). -/
  | karenzBekanntgabe
  /-- Meldung der Absicht, Karenz aufzuschieben (§ 15b Abs 4 Z 1). -/
  | aufschubAbsicht
  /-- Der Vater meldet die Teilzeit zum frühestmöglichen Beginn und weist nach, dass die Mutter keine Karenz nimmt (§ 11 Abs 6 NÖ VKUG). -/
  | vaterTeilzeit
  /-- Die Mutter meldet die Teilzeit im Anschluss (§ 15f Abs 7 Satz 2 NÖ MSchLG). -/
  | mutterAnschluss
  /-- Die Mutter meldet die Teilzeit zum frühestmöglichen Beginn (§ 15f Abs 7 Satz 1 NÖ MSchLG). -/
  | mutterTeilzeit
  /-- Der Vater meldet die Teilzeit im Anschluss (§ 11 Abs 6 Schlussteil NÖ VKUG). -/
  | vaterAnschlussTeilzeit
  /-- Die Mutter meldet die Karenz im Anschluss an den Vater (§ 15a Abs 3 NÖ MSchLG). -/
  | mutterKarenzNachVater
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schutzfristNachGeburt => .wochen 8
  | .karenzBekanntgabe => .wochen 8
  | .aufschubAbsicht => .monate 18
  | .vaterTeilzeit => .wochen 8
  | .mutterAnschluss => .monate 3
  | .mutterTeilzeit => .wochen 8
  | .vaterAnschlussTeilzeit => .monate 3
  | .mutterKarenzNachVater => .monate 3

def beginn : Zeile → Beginn
  | .schutzfristNachGeburt => .entbindung
  | .karenzBekanntgabe => .entbindung
  | .aufschubAbsicht => .entbindung
  | .vaterTeilzeit => .entbindung
  | .mutterAnschluss => .karenzEnde
  | .mutterTeilzeit => .entbindung
  | .vaterAnschlussTeilzeit => .rueckwaertsKarenzEndeMutter
  | .mutterKarenzNachVater => .karenzEnde

def frei : Zeile → Frei
  | .schutzfristNachGeburt => .keine
  | .karenzBekanntgabe => .offen
  | .aufschubAbsicht => .offen
  | .vaterTeilzeit => .offen
  | .mutterAnschluss => .offen
  | .mutterTeilzeit => .offen
  | .vaterAnschlussTeilzeit => .offen
  | .mutterKarenzNachVater => .offen

def zusatz : Zeile → Zusatz
  | .schutzfristNachGeburt => .hoechstens (.wochen 16)
  | .karenzBekanntgabe => .hoechstens (.wochen 16)
  | .aufschubAbsicht => .keiner
  | .vaterTeilzeit => .keiner
  | .mutterAnschluss => .keiner
  | .mutterTeilzeit => .hoechstens (.wochen 16)
  | .vaterAnschlussTeilzeit => .keiner
  | .mutterKarenzNachVater => .keiner

/-- Geburt am 1. März 2027: Schutzfrist bis 26. April, bei Früh-, Mehrlings- oder Kaiserschnittgeburt bis 24. Mai; Arbeit ab dem Tag danach. -/
theorem noe_schutzfrist_acht_wochen :
    dauer .schutzfristNachGeburt = .wochen 8 ∧ zusatz .schutzfristNachGeburt = .hoechstens (.wochen 16) ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ true 0 = ⟨2027, 5, 24⟩ ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.beschaeftigungErlaubtAb ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 27⟩ := by decide +kernel

/-- Geburt am 1. März 2027: Die Bekanntgabe nach § 15 Abs 5 ist bis zum Ende der Schutzfrist (26. April, mit zwölf Wochen 24. Mai) fällig.
Die Absicht des Aufschubs ist bis zum Ablauf des 18. Lebensmonats, dem 31. August 2028, zu melden. -/
theorem noe_karenz_meldungen :
    dauer .karenzBekanntgabe = dauer .schutzfristNachGeburt ∧ dauer .aufschubAbsicht = .monate 18 ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    AustrianLawLean.NOeVKG.Karenzurlaub.fristEnde ⟨2027, 3, 1⟩ 18 = ⟨2028, 8, 31⟩ := by decide +kernel

/-- Bei Geburt am 1. März 2027 ist die Meldung des Vaters am 26. April rechtzeitig, am Tag danach nicht; bei Ende der Karenz am
    1. Juni 2027 meldet die Mutter am 1. März rechtzeitig, am 2. März nicht. -/
theorem noe_teilzeit_meldefristen :
    dauer .vaterTeilzeit = .wochen 8 ∧ dauer .mutterAnschluss = .monate 3 ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ true = .nein ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-- Geburt am 1. März 2027: Die Mutter meldet bis 26. April; der Vater meldet bei Ende der Karenz der Mutter am 29. Februar 2028 bis
    29. November 2027; die Mutter meldet bei Ende der Vaterkarenz am 15. November 2027 bis 13. August. -/
theorem noe_anschluss_meldungen :
    dauer .mutterTeilzeit = dauer .schutzfristNachGeburt ∧ dauer .vaterAnschlussTeilzeit = .monate 3 ∧
    dauer .mutterKarenzNachVater = .monate 3 ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 4, 26⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 4, 26⟩ ⟨2027, 4, 27⟩ true = .nein ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitAnschluss .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 11, 29⟩ = .ja ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitAnschluss .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 12, 1⟩ = .nein ∧
    AustrianLawLean.NoeMSchLG.Karenz.meldungNachVater ⟨2027, 5, 11⟩ ⟨2027, 11, 15⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 8, 13⟩ = .ja ∧
    AustrianLawLean.NoeMSchLG.Karenz.meldungNachVater ⟨2027, 5, 11⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NoeMSchLG
