import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KHVG.Direktanspruch

/-!
# Fristen aus dem KHVG für die Übersicht (§ 29 KHVG)

Die Zeile der Fristen-Seite zur Meldung des Unfalls an die gegnerische Haftpflichtversicherung. Wer sie versäumt, verliert den Anspruch nicht; die Haftung
des Versicherers beschränkt sich auf den Betrag bei rechtzeitiger Meldung (§ 29 Abs 3). Ob das Ende auf den nächsten Werktag rückt, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Unfall der gegnerischen Versicherung binnen vier Wochen schriftlich melden (§ 29 KHVG) | `khvg_meldung_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.KHVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftliche Anzeige an den Versicherer des Schädigers (§ 29 Abs 1). -/
  | meldungVersicherer
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .meldungVersicherer => .wochen 4

def beginn : Zeile → Beginn
  | .meldungVersicherer => .eintrittEreignis

def frei : Zeile → Frei
  | .meldungVersicherer => .offen

/-- Vier Wochen, wie im Modell des Direktanspruchs. -/
theorem khvg_meldung_vier_wochen :
    dauer .meldungVersicherer = .wochen AustrianLawLean.KHVG.Direktanspruch.anzeigeFristWochen := by decide +kernel

end AustrianLawLean.Alltagsfristen.KHVG
