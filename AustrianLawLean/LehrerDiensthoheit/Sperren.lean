import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinsame Sperren der Diensthoheit über Landeslehrpersonen: Strafsperre und einstimmige Entlassung

Keine Rechtsauskunft. Siehe README.

Was in zwei Gesetzen gleich ist:
* **Strafsperre:** Die Steiermark (Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966, § 12 Abs 3 und § 18 Abs 3) und Tirol
  (Lehrer-Diensthoheitsgesetz 2014, § 13 Abs 1) lassen Personen innerhalb von drei Jahren nach einer Disziplinarstrafe nicht in eine
  Kommission bestellen.
* **Einstimmige Entlassung:** Die Steiermark (§ 22 Abs 3) und Tirol (§ 17 Abs 5 letzter Satz) verhängen die Disziplinarstrafe der
  Entlassung nur einstimmig.

Die Module `StmkLDHG` und `TirLDHG` benutzen diese Funktionen und geben den Geltungsbeginn ihrer Fassung hinein.

Fassungen: Steiermark § 12 (`LST40028708`), § 18 (`LST40028712`), § 22 (`LST40013398`); Tirol § 13 (`LTI40041349`), § 17 (`LTI40054385`).

## Geltungsbeginn

Die Bausteine haben keine eigene Fassung. Die Funktion `strafSperreWertung` bekommt den Geltungsbeginn der Fassung des jeweiligen Gesetzes als
Parameter `geltungsbeginn`; vor diesem Tag gibt sie `offen` aus. `StmkLDHG` (§ 12 und § 18: seit 6. 1. 2022) und `TirLDHG` (§ 13: seit 1. 1. 2019)
setzen ihn.

## Lesarten

* **Lesart Dreijahresfrist:** Die Sperre endet nach „drei Jahren“ nach der Verhängung (Stmk § 12 Abs 3) bzw. läuft „innerhalb der letzten
  drei Jahre“ vor der Bestellung (Tirol § 13 Abs 1). Beides rechnet `Datum.plusMonate` mit 36 Monaten. Vor diesem Tag ist die Bestellung
  nicht zulässig (`nein`); am Tag selbst und danach sagt die Sperre nichts mehr (`offen`).
* **Lesart Gleichstand bei der Entlassung:** Der Satz verlangt Einstimmigkeit. Eine Gegenstimme schließt die Entlassung aus (`nein`).
  Ohne Gegenstimme ist diese Voraussetzung erfüllt, die Entlassung aber nicht schon beschlossen (`offen`).

## Befunde

* **Die Sperre ist nie ein sicheres Ja.** `strafSperre_nie_ja` und `einstimmig_nie_ja`: Beide Sätze nennen nur notwendige Bedingungen
  (‚darf nicht bestellt werden‘, „darf nur einstimmig verhängt werden“). Für ein Ja fehlen weitere Voraussetzungen, die die Funktionen nicht
  prüfen. Beide Sätze folgen aus den Definitionen (ausgewiesen).
* **Die Frist ist nach dem Tag der Grenze nicht mehr gesperrt, aber auch nicht erlaubt.** Die Funktionen geben danach `offen`, weil andere
  Voraussetzungen (Dienststand, Zuweisung, Vorschlag) fehlen können.

## Nicht modelliert

* Die Verhängung selbst (Rechtskraft der Strafe) ist eine Tatsache der Eingabe; das Modell prüft sie nicht.
-/

-- Modultabelle: §§ 12, 18, 22 Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966, §§ 13, 17 Lehrer-Diensthoheitsgesetz 2014 (Tirol) | `strafSperre_nie_ja`, `einstimmig_nie_ja`

namespace AustrianLawLean.LehrerDiensthoheit.Sperren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Strafsperre (Stmk § 12 Abs 3 und § 18 Abs 3, Tirol § 13 Abs 1): Eine Bestellung am Tag `am` innerhalb von drei Jahren nach der
    Disziplinarstrafe vom Tag `strafe` ist nicht zulässig (`nein`). Ab dem Tag der Drei-Jahres-Grenze und danach `offen`. Vor der Strafe
    (`am < strafe`) und vor dem Geltungsbeginn `geltungsbeginn` der Fassung `offen`.
    `strafe` ist in der Steiermark der Tag der rechtskräftigen Verhängung. Tirol § 13 Abs 1 sagt nur ‚verhängt‘; ob dort eine noch nicht
    rechtskräftige Strafe sperrt, ist nicht entschieden (Lesart).
    @key 20000110/p12/abs3/satz1 @key 20000110/p18/abs3/satz1 @key 20000562/p13@LTI40041349/abs1 -/
def strafSperreWertung (geltungsbeginn strafe am : Datum) : Wertung :=
  if Datum.lt am geltungsbeginn then .offen
  else if Datum.le strafe am && Datum.lt am (Datum.plusMonate strafe 36) then .nein
  else .offen

/-- Ausgewiesen: Eine Strafe am 1. März 2020 sperrt eine Bestellung am 28. Februar 2023. -/
example : strafSperreWertung ⟨2019, 1, 1⟩ ⟨2020, 3, 1⟩ ⟨2023, 2, 28⟩ = .nein := by decide

/-- Ausgewiesen: Am 1. März 2023 ist die Grenze erreicht; die Sperre sagt dort nichts mehr. -/
example : strafSperreWertung ⟨2019, 1, 1⟩ ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ = .offen := by decide

/-- Ausgewiesen: Vor dem Geltungsbeginn der Fassung bleibt es bei `offen`. -/
example : strafSperreWertung ⟨2019, 1, 1⟩ ⟨2016, 3, 1⟩ ⟨2017, 3, 1⟩ = .offen := by decide

/-- Ausgewiesen (folgt aus der Definition): Die Strafsperre ist nur eine notwendige Bedingung, sie liefert nie `ja`. -/
theorem strafSperre_nie_ja (gb strafe am : Datum) : strafSperreWertung gb strafe am ≠ .ja := by
  unfold strafSperreWertung
  split <;> (try split) <;> intro h <;> cases h

/-- Entlassung nur einstimmig (Stmk § 22 Abs 3, Tirol § 17 Abs 5 letzter Satz): Eine Gegenstimme (`nein > 0`) schließt die Entlassung aus.
    Ohne Gegenstimme bleibt `offen`: die Einstimmigkeit ist eine notwendige Bedingung, keine Entscheidung. -/
def einstimmigEntlassung (nein : Nat) : Wertung :=
  if 0 < nein then .nein else .offen

/-- Ausgewiesen: Eine Gegenstimme genügt für `nein`. -/
example : einstimmigEntlassung 1 = .nein := by decide

/-- Ausgewiesen: Ohne Gegenstimme bleibt es bei `offen`. -/
example : einstimmigEntlassung 0 = .offen := by decide

/-- Ausgewiesen (folgt aus der Definition): Die Einstimmigkeit ist nur eine notwendige Bedingung, sie liefert nie `ja`. -/
theorem einstimmig_nie_ja (nein : Nat) : einstimmigEntlassung nein ≠ .ja := by
  unfold einstimmigEntlassung
  split <;> intro h <;> cases h

end AustrianLawLean.LehrerDiensthoheit.Sperren
