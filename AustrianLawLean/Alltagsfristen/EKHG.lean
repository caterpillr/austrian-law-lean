import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.EKHG.Haftung

/-!
# Fristen aus dem EKHG für die Übersicht (§ 18 EKHG)

Die Zeile der Fristen-Seite zur Unfallanzeige. Sie zählt ab Kenntnis von Schaden und Ersatzpflichtigem; die Folge des Versäumens kommt aus
`EKHG.Haftung.anzeigeVerlust`. Ob das Ende auf den nächsten Werktag rückt, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Unfallanzeige beim Ersatzpflichtigen binnen drei Monaten (§ 18 EKHG) | `ekhg_anzeige_drei_monate`

namespace AustrianLawLean.Alltagsfristen.EKHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anzeige des Unfalls beim Ersatzpflichtigen (§ 18). -/
  | unfallAnzeige
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .unfallAnzeige => .monate 3

def beginn : Zeile → Beginn
  | .unfallAnzeige => .eintrittEreignis

def frei : Zeile → Frei
  | .unfallAnzeige => .offen

/-- Drei Monate; ohne Anzeige und ohne Ausnahme sind die Ansprüche nach dem EKHG verloren. -/
theorem ekhg_anzeige_drei_monate :
    dauer .unfallAnzeige = .monate 3 ∧
    AustrianLawLean.EKHG.Haftung.anzeigeVerlust false nein nein = ja ∧
    AustrianLawLean.EKHG.Haftung.anzeigeVerlust true nein nein = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.EKHG
