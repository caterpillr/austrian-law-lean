import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Pflanzenschutzmittelgesetz 2014: Persönliche Voraussetzungen (§ 6 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Pflanzenschutzmittelgesetz 2014 (Gesetzesnummer `20000878`). Dokumentnummer des
§ 6 in der geltenden Fassung `LSB40030719` (seit 1. Juli 2026, LGBl. Nr. 49/2026). Diese Änderung betrifft nach § 29 Abs 14 nicht die
Absätze 1 bis 3, sondern unter anderem Abs 13. Für die Absätze 1 bis 3 gilt: Abs 1 in Kraft seit 1. Jänner 2014, Abs 2 und 3 seit
26. November 2015 (§ 29 Abs 1 Z 1 und Z 3). § 29 nennt keine spätere Änderung dieser Absätze. Die frühere Fassung von § 6 (2017 bis
2026, `LSB40019460`) ist nicht modelliert, betrifft aber Abs 1 bis 3 nach dieser Aufstellung nicht.

Zitate (wörtlich, geltende Fassung):
* **§ 6 Abs 1:** „Personen vor Vollendung des 14. Lebensjahres und Schwangere dürfen Pflanzenschutzmittel nicht verwenden.“
* **§ 6 Abs 2:** „Pflanzenschutzmittel dürfen von beruflichen Verwendern oder Verwenderinnen im Rahmen ihrer beruflichen Tätigkeit
  nur verwendet werden, wenn diese im Besitz einer gültigen Ausbildungsbescheinigung sind.“
* **§ 6 Abs 3:** „Als Berater oder Beraterinnen dürfen nur voll geschäftsfähige Personen, die im Besitz einer gültigen
  Ausbildungsbescheinigung sind, tätig werden, soweit es sich nicht um die Beratung im Rahmen des Verkaufs und Vertriebs von
  Pflanzenschutzmitteln gemäß § 1 der Pflanzenschutzmittelverordnung 2011 handelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft für Abs 2 und 3 seit 26. November 2015 (§ 29 Abs 1 Z 3); Abs 1 seit 1. Jänner 2014. Für einen Stichtag vor dem
26. November 2015 gibt `stehtNichtEntgegenAm` `none` aus. Vor diesem Tag galt die Sachkunde-Übergangsregel des § 29 Abs 3 (bis
25. November 2015: nur sachkundige Personen), die nicht modelliert ist.

Zählweise: „vor Vollendung des 14. Lebensjahres“ wird in vollendeten Lebensjahren gezählt (`alterJahre`). Das ist genau, weil der
Satz nur das Erreichen des 14. Geburtstags unterscheidet.

## Rechtsprechung

Abgefragt im RIS (Titel „Salzburger Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem Gesetz als
Fundstelle. Die Begriffe „Ausbildungsbescheinigung“ und „Verkauf und Vertrieb“ sind nicht durch Entscheidungen ausgefüllt.

## Befunde

* **Kinder unter 14 und Schwangere (`unter14_nein`, `schwanger_nein`):** Diese Verbote gelten ohne weitere Voraussetzung. Das Modell
  gibt dafür `nein`, auch wenn die Person eine Bescheinigung hätte.
* **Berufliche Verwendung braucht die Bescheinigung (`sbgpsmg_beruflich_ohne_bescheinigung_nein`):** Abs 2 nennt die gültige Bescheinigung
  als notwendige Bedingung. Fehlt sie, ist das Ergebnis `nein`, sonst `ja` (= § 6 steht nicht entgegen). Ausgenommen ist die
  Dienstleistungsfreiheit des § 9 (nicht in Österreich niedergelassen): dort genügt eine Bescheinigung nach Art 5 der Richtlinie
  2009/128/EG, sie zählt im Modell zur Bescheinigung. Die Voraussetzungen des § 9 (Niederlassung, Lichtbildausweis) prüft das Modell nicht.
* **Beratung im Verkauf ist von § 6 Abs 3 nicht erfasst (`verkaufsberatung_frei`):** Der Satz „soweit es sich nicht um die Beratung im Rahmen des
  Verkaufs und Vertriebs … handelt“ nimmt diese Beratung aus Abs 3 aus. Sonst braucht der Berater die volle Geschäftsfähigkeit und
  die Bescheinigung.

## Nicht modelliert

* **§ 1 Abs 3** (Ausnahme des Geltungsbereichs für Forstflächen und jagdbare Tiere): nicht modelliert; solche Fälle darf der
  Aufrufer nicht eingeben.
* **§ 9** (Dienstleistungsfreiheit): nur dass die Bescheinigung genügt (siehe Befunde); seine übrigen Voraussetzungen sind nicht modelliert.
* **Abs 4 bis 13** (Ausstellung, fachliche Eignung nach Abs 5, Zuverlässigkeit nach Abs 6 mit den Verurteilungen und Bestrafungen
  der letzten fünf Jahre, Gültigkeit von sechs Jahren, Ungültigkeit, Gleichwertigkeit ausländischer Bescheinigungen): nicht modelliert.
  Der Besitz einer gültigen Bescheinigung ist Eingabe (`bescheinigung`); das Modell prüft nicht, wie sie zustande kommt.
* **Fünf-Jahres-Frist des Abs 6:** eine Rückwärtsfrist mit Monaten und Jahrestagen ist nicht gerechnet, daher nicht im Modell.
* **Die Verwendung im Einzelnen** (§ 3 Abs 1 bis 9: Registereintrag, Kennzeichnung, Aufbrauchfrist, Nachbarn, Unfälle):
  nicht hier; siehe `SbgPSMG.Strafen` für die Strafe.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p6/abs4: In diesem Paket nicht aufgenommen: Ausstellung und Antrag der Ausbildungsbescheinigung (Verfahren).
* @nicht-modelliert p6/abs7: In diesem Paket nicht aufgenommen: Ausstellung und Antrag der Ausbildungsbescheinigung (Verfahren).
* @nicht-modelliert p6/abs5: In diesem Paket nicht aufgenommen: fachliche Eignung und Zuverlässigkeit als Voraussetzungen der Ausstellung; die Bescheinigung ist hier Eingabe.
* @nicht-modelliert p6/abs6: In diesem Paket nicht aufgenommen: fachliche Eignung und Zuverlässigkeit als Voraussetzungen der Ausstellung; die Bescheinigung ist hier Eingabe.
* @nicht-modelliert p6/abs8: In diesem Paket nicht aufgenommen: Gültigkeitsdauer, Inhalt und Ungültigkeit der Bescheinigung; ob sie gültig ist, ist Eingabe.
* @nicht-modelliert p6/abs9: In diesem Paket nicht aufgenommen: Gültigkeitsdauer, Inhalt und Ungültigkeit der Bescheinigung; ob sie gültig ist, ist Eingabe.
* @nicht-modelliert p6/abs10: In diesem Paket nicht aufgenommen: Gültigkeitsdauer, Inhalt und Ungültigkeit der Bescheinigung; ob sie gültig ist, ist Eingabe.
* @nicht-modelliert p6/abs11: In diesem Paket nicht aufgenommen: Gültigkeitsdauer, Inhalt und Ungültigkeit der Bescheinigung; ob sie gültig ist, ist Eingabe.
* @nicht-modelliert p6/abs12: In diesem Paket nicht aufgenommen: Gleichwertigkeit von Bescheinigungen anderer Länder.
* @nicht-modelliert p6/abs13: Zuständige Behörde.

-/

-- Modultabelle: § 6 Abs 1 bis 3 Sbg. PflSchMG 2014 (Alter, Schwangerschaft, Bescheinigung, Beratung) | `unter14_nein`, `verkaufsberatung_frei`

namespace AustrianLawLean.SbgPSMG.Verwendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Tatsachen einer Person. Jedes Feld ist Pflicht; nichts ist voreingestellt. -/
structure Person where
  /-- Vollendete Lebensjahre (§ 6 Abs 1: „vor Vollendung des 14. Lebensjahres“). -/
  alterJahre : Nat
  /-- Tatsache: schwanger (§ 6 Abs 1). -/
  schwanger : Bool
  /-- Tatsache: verwendet Pflanzenschutzmittel im Rahmen einer beruflichen Tätigkeit (§ 6 Abs 2). -/
  beruflich : Bool
  /-- Tatsache: im Besitz einer gültigen Ausbildungsbescheinigung (§ 6 Abs 2 und 3) oder einer gleichwertigen bzw. gleichgestellten
      Bescheinigung (§ 6 Abs 12, § 9). -/
  bescheinigung : Bool
  /-- Tatsache: berät über Pflanzenschutz (§ 6 Abs 3). -/
  berater : Bool
  /-- Tatsache: voll geschäftsfähig (§ 6 Abs 3). -/
  volljaehrigGeschaeftsfaehig : Bool
  /-- Tatsache: die Beratung erfolgt im Rahmen des Verkaufs und Vertriebs (§ 6 Abs 3, Ausnahme). -/
  verkaufsberatung : Bool

/-- Ob § 6 Abs 1 und 2 der Verwendung nicht entgegensteht (`ja` = steht nicht entgegen, `nein` = verboten).

@key p6/abs1
@key p6/abs2 -/
def verwendungSteht (p : Person) : Wertung :=
  if p.alterJahre < 14 ∨ p.schwanger = true then .nein
  else if p.beruflich = true then (if p.bescheinigung = true then .ja else .nein)
  else .ja

/-- Ob § 6 Abs 3 der Beratung nicht entgegensteht. Im Verkauf und Vertrieb gilt Abs 3 nicht.

@key p6/abs3 -/
def beratungSteht (p : Person) : Wertung :=
  if p.berater = false then .ja
  else if p.verkaufsberatung = true then .ja
  else if p.volljaehrigGeschaeftsfaehig = true ∧ p.bescheinigung = true then .ja
  else .nein

/-- Die Regel am Tag `stichtag`. Vor dem 26. 11. 2015 ist nichts modelliert (`none`). -/
def stehtNichtEntgegenAm (stichtag : Datum) (p : Person) : Option Wertung :=
  if Datum.le ⟨2015, 11, 26⟩ stichtag then some (verwendungSteht p) else none

/-- Unter 14 Jahren ist die Verwendung verboten, auch mit Bescheinigung. -/
theorem unter14_nein (p : Person) (h : p.alterJahre < 14) :
    verwendungSteht p = .nein := by
  simp [verwendungSteht, h]

/-- Schwangere dürfen nicht verwenden, unabhängig von Alter und Bescheinigung. -/
theorem schwanger_nein (p : Person) (h : p.schwanger = true) :
    verwendungSteht p = .nein := by
  simp [verwendungSteht, h]

/-- Beruflich ohne Bescheinigung ist die Verwendung nicht zulässig (sofern nicht schon Abs 1 greift). -/
theorem sbgpsmg_beruflich_ohne_bescheinigung_nein (p : Person) (h14 : p.alterJahre ≥ 14) (hs : p.schwanger = false)
    (hb : p.beruflich = true) (hz : p.bescheinigung = false) :
    verwendungSteht p = .nein := by
  have h : ¬ (p.alterJahre < 14 ∨ p.schwanger = true) := by
    intro hh
    rcases hh with hh | hh
    · omega
    · rw [hs] at hh; exact Bool.false_ne_true hh
  simp [verwendungSteht, h, hb, hz]

/-- Verkaufsberatung ist von § 6 Abs 3 nicht erfasst, auch ohne Bescheinigung und Geschäftsfähigkeit. -/
theorem verkaufsberatung_frei (p : Person) (hb : p.berater = true) (hv : p.verkaufsberatung = true) :
    beratungSteht p = .ja := by
  simp [beratungSteht, hb, hv]

/-- Beispiel: 13-Jährige, auch mit Bescheinigung: nein. -/
example : verwendungSteht ⟨13, false, false, true, false, false, false⟩ = .nein := rfl

/-- Beispiel: Grenzfall, mit Vollendung des 14. Lebensjahres endet das Verbot: 14 vollendete Jahre, nicht beruflich: ja. -/
example : verwendungSteht ⟨14, false, false, false, false, false, false⟩ = .ja := rfl

/-- Beispiel: 30-jähriger Landwirt mit Bescheinigung im Beruf: ja. -/
example : verwendungSteht ⟨30, false, true, true, false, false, false⟩ = .ja := rfl

/-- Beispiel: 30-jähriger Landwirt ohne Bescheinigung im Beruf: nein. -/
example : verwendungSteht ⟨30, false, true, false, false, false, false⟩ = .nein := rfl

/-- Beispiel: Berater im Verkauf ohne Bescheinigung: ja. -/
example : beratungSteht ⟨30, false, false, false, true, false, true⟩ = .ja := rfl

/-- Beispiel: Berater außerhalb des Verkaufs, voll geschäftsfähig mit Bescheinigung: ja. -/
example : beratungSteht ⟨30, false, false, true, true, true, false⟩ = .ja := rfl

/-- Beispiel: Berater außerhalb des Verkaufs, beschränkt geschäftsfähig: nein. -/
example : beratungSteht ⟨30, false, false, true, true, false, false⟩ = .nein := rfl

/-- Beispiel: am 30. 12. 2026 gilt die Regel. -/
example : stehtNichtEntgegenAm ⟨2026, 12, 30⟩ ⟨30, false, false, false, false, false, false⟩ = some .ja := by decide

/-- Beispiel: Grenztag: am 26. 11. 2015 gilt die Regel, am Tag davor gibt das Modell keine Antwort. -/
example : stehtNichtEntgegenAm ⟨2015, 11, 26⟩ ⟨30, false, false, false, false, false, false⟩ = some .ja ∧
    stehtNichtEntgegenAm ⟨2015, 11, 25⟩ ⟨30, false, false, false, false, false, false⟩ = none := by decide

end AustrianLawLean.SbgPSMG.Verwendung
