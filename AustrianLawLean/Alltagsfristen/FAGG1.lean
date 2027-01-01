import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.FAGG.Finanzdienstleistungen
import AustrianLawLean.FAGG.Verbraucherkauf

/-!
# Fristen aus dem FAGG für die Übersicht (§§ 14, 18b und 18c FAGG)

Die Zeilen der Fristen-Seite: Rücktritt von einem online oder telefonisch geschlossenen Vertrag über Finanzdienstleistungen (`FAGG.Finanzdienstleistungen.fristTage`), Rückgabe erhaltener Beträge danach
(`rueckzahlungBis`) und die Rückzahlung des Händlers nach einem Rücktritt (`FAGG.Verbraucherkauf.rueckabwicklungEnde`). Die Verschiebung an freien Tagen ist bei den beiden letzten nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rücktritt bei Finanzdienstleistungen und Rückzahlung nach Rücktritt (§§ 14, 18b, 18c FAGG) | `fagg_finanz_ruecktritt_fristen`, `fagg_rueckzahlung_fristen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.FAGG1

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Rücktritt von der Finanzdienstleistung (§ 18b Abs 1). -/
  | finanzRuecktritt
  /-- Dasselbe bei der Altersvorsorge (§ 18b Abs 1). -/
  | vorsorgeRuecktritt
  /-- Erhaltenes Geld zurückzahlen (§ 18c Abs 2 Z 2). -/
  | finanzRueckgabe
  /-- Händler zahlt nach dem Rücktritt zurück (§ 14 Abs 1). -/
  | haendlerRueckzahlung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .finanzRuecktritt => .tage 14
  | .vorsorgeRuecktritt => .tage 30
  | .finanzRueckgabe => .tage 30
  | .haendlerRueckzahlung => .tage 14

def beginn : Zeile → Beginn
  | .finanzRuecktritt | .vorsorgeRuecktritt => .vertragOderInfo
  | .finanzRueckgabe => .eintrittEreignis
  | .haendlerRueckzahlung => .zustellung

def frei : Zeile → Frei
  | .finanzRuecktritt | .vorsorgeRuecktritt => .ohneHeiligabend
  | .finanzRueckgabe | .haendlerRueckzahlung => .nichtErfasst

/-- 14 Tage, bei der Altersvorsorge 30 Tage. -/
theorem fagg_finanz_ruecktritt_fristen :
    dauer .finanzRuecktritt = .tage (AustrianLawLean.FAGG.Finanzdienstleistungen.fristTage false) ∧
    dauer .vorsorgeRuecktritt = .tage (AustrianLawLean.FAGG.Finanzdienstleistungen.fristTage true) := by
  decide

/-- Rückgabe nach 30, Rückzahlung des Händlers nach 14 Tagen. -/
theorem fagg_rueckzahlung_fristen :
    AustrianLawLean.FAGG.Finanzdienstleistungen.rueckzahlungBis 100 = 100 + (dauer .finanzRueckgabe).zahl ∧
    AustrianLawLean.FAGG.Verbraucherkauf.rueckabwicklungEnde 100 = 100 + (dauer .haendlerRueckzahlung).zahl := by
  decide

end AustrianLawLean.Alltagsfristen.FAGG1
