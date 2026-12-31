import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Katastrophenhilfegesetz: Übertretungen und Strafrahmen (§ 36)

Fassung: RIS, Vorarlberger Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000269). Dokumentnummern je
Bestimmung in Klammern. § 36 ist laut RIS-Fassungsvermerk durch LGBl. Nr. 33/1999, 52/2001, 58/2001, 72/2012, 44/2013 und 54/2015 geändert.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 36 Abs 1 lit a und b** (`LVB40003764`): „Eine Übertretung begeht, wer a) mutwillig einen Katastropheneinsatz veranlasst oder vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der einen Katastropheneinsatz zur Folge hat, auch wenn die für den Katastropheneinsatz ursächlichen Handlungen und Unterlassungen außerhalb Vorarlbergs gesetzt werden, b) vorsätzlich oder grob fahrlässig eine Maßnahme im Rahmen der Katastrophenhilfe behindert oder vereitelt, […]“
* **§ 36 Abs 1 lit c bis i** (`LVB40003764`, gekürzt): „c) für den Einsatzfall bestimmte Geräte und Einrichtungen des Katastrophenhilfsdienstes missbräuchlich verwendet, beschädigt oder außer Betrieb setzt, […] i) den in Verordnungen oder Entscheidungen gemäß §§ 2, 17 und 19 bis 22 enthaltenen Geboten und Verboten zuwiderhandelt.“
* **§ 36 Abs 2** (`LVB40003764`): „Übertretungen gemäß Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 2.000 Euro, bei besonders erschwerenden Umständen in den Fällen der lit. a und b bis zu 14.000 Euro zu bestrafen.“
* **§ 36 Abs 3** (`LVB40003764`): „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. 12. 2026 beim RIS nach der Norm ‚Vorarlberger Katastrophenhilfegesetz‘ (Rechtssätze bei VwGH, VfGH, Justiz und
Landesverwaltungsgerichten, Entscheidungstexte bei VwGH und Landesverwaltungsgerichten): keine Treffer. Das Modul stützt sich auf keine
Entscheidung.

## Befunde

* **Verschulden verlangt, wo der Text es nennt (`uebertretung_ohne_verschulden_nein`)**: Bei lit a und lit b genügt weder leichte Fahrlässigkeit noch
  ein bloßer Umstand; es braucht Mutwillen, Vorsatz oder grobe Fahrlässigkeit (Eingabe). Fehlt das, ist es `nein` für diesen Tatbestand.
* **Die Obergrenze steigt nur bei lit a und b, auf das Siebenfache (`vbg_hoechstbetrag_cent`)**: Mit „besonders erschwerenden Umständen“ steigt die Obergrenze
  von 2.000 Euro auf 14.000 Euro, aber nur bei lit a und b. Bei lit c bis i bleibt es bei 2.000 Euro, auch wenn die Eingabe erschwerend ist.
* **Die Strafe ist ein Höchstbetrag (`vbg_hoechstbetrag_cent`)**: „bis zu“ nennt eine Obergrenze; das Gesetz nennt keinen Mindestbetrag.
* **Auslandshandlungen (lit a)**: Die Übertretung gilt auch, wenn die ursächlichen Handlungen außerhalb Vorarlbergs gesetzt wurden. Das Modell
  kennt keinen Ort, deshalb steht das nicht als eigene Eingabe.

## Geltungsbeginn

§ 36 gilt in der Fassung nach LGBl. Nr. 54/2015 seit 16. September 2015 (RIS). Für Taten bis 15. September 2015 antwortet das Modell `offen` (Stichtag in `uebertretungAm`). Gelesen: § 35, § 36, § 37 im RIS-Volltext.

## Nicht modelliert

* Die Verwaltungsübertretungen c bis i im Einzelnen: welche Anweisungen (§ 5 Abs 3), welche Verpflichtungen (§§ 9a Abs 1, 13 Abs 3, 18 Abs 2, 29a und 29b), welche Meldepflicht (§ 14) und welche Anweisung nach § 19 Abs 3 gemeint sind. Nur die Ziffern stehen als Tatsachen im Text, nicht als Tatbestand.
* Das Verschulden außerhalb von lit a und b: das allgemeine Verwaltungsstrafrecht (VStG § 5, Fahrlässigkeit genügt, wenn der Tatbestand nichts anderes sagt) gilt daneben; nicht geprüft.
* Versuch (Abs 3): nur der Satz, dass er strafbar ist; die Strafe für den Versuch ist nicht gesondert berechnet.
* Das Verhältnis zu gerichtlich strafbaren Handlungen (nicht im Text, daher nicht modelliert); Verjährung nach VStG § 31.
* Die Zuständigkeit der Bezirkshauptmannschaft und die Verfahrensregeln.
* Frühere Fassungen von § 36: die Beträge gelten für die Fassung vom 28. Dezember 2026; ob und wann sie sich geändert haben, ist nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 36 Vbg. Katastrophenhilfegesetz | `uebertretung_ohne_verschulden_nein`, `vbg_hoechstbetrag_cent`

namespace AustrianLawLean.VbgKHG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Gruppen des § 36 Abs 1: lit a (Veranlassung eines Einsatzes), lit b (Behinderung einer Maßnahme), und alle übrigen Buchstaben
    c bis i zusammen (in dieser Gruppe ist die Schwelle des Verschuldens nicht genannt). -/
inductive Art where
  /-- lit a: mutwillig einen Katastropheneinsatz veranlasst oder einen Umstand herbeigeführt. -/
  | veranlassung
  /-- lit b: eine Maßnahme der Katastrophenhilfe behindert oder vereitelt. -/
  | behinderung
  /-- lit c bis i (Geräte, Anweisungen, Verpflichtungen, Meldepflicht, Verordnungen). -/
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Verhalten nach § 36 Abs 1. Alle Felder sind Pflichtangaben, ohne Voreinstellung. -/
structure Tat where
  /-- Die Gruppe des Buchstabens. -/
  art : Art
  /-- Das Verhalten des Buchstabens liegt vor. -/
  verhaltenLiegtVor : Bool
  /-- Mutwille, Vorsatz oder grobe Fahrlässigkeit liegen vor. Bei `veranlassung` und `behinderung` verlangt der Text es. -/
  mutwilligOderVorsatzOderGrob : Wertung
  /-- Besonders erschwerende Umstände (Abs 2, nur für lit a und b). -/
  besondersErschwerend : Bool

/-- Ob die Übertretung nach § 36 Abs 1 vorliegt (ohne Verschulden bei lit c bis i, dort nach VStG § 5, nicht geprüft).
    Bei lit a und b verlangt der Text Mutwillen, Vorsatz oder grobe Fahrlässigkeit: fehlt es, ist es `nein`. -/
def Tat.uebertretung (t : Tat) : Wertung :=
  if !t.verhaltenLiegtVor then .nein
  else match t.art with
    | .andere => .ja
    | _ => t.mutwilligOderVorsatzOderGrob

/-- Verschulden verlangt, wo der Text es nennt: ohne Mutwillen, Vorsatz oder grobe Fahrlässigkeit ist lit a `nein`, auch wenn ein
    Einsatz entstanden ist. -/
theorem uebertretung_ohne_verschulden_nein (t : Tat) (h : t.art ≠ .andere) (v : t.mutwilligOderVorsatzOderGrob = .nein) :
    t.uebertretung = .nein := by
  cases hart : t.art <;> simp_all [Tat.uebertretung]

/-- Stichtag: Taten bis 15. September 2015 sind `offen` (§ 36 in der Fassung LGBl. Nr. 54/2015 seit 16. September 2015, RIS). -/
def stichtag : Datum := ⟨2015, 9, 15⟩

/-- Die Übertretung zum Tatzeitpunkt. Stichtag 15. September 2015: für Taten bis dahin antwortet das Modell `offen` (Änderungen durch LGBl. Nr. 44/2013 und
    später nicht gegengeprüft). -/
def uebertretungAm (tatzeit : Datum) (t : Tat) : Wertung :=
  if Datum.le tatzeit stichtag then .offen else t.uebertretung

/-- Nicht-Leerheit: dieselbe Tat am 15. September 2015 ist `offen`, am 16. September 2015 `ja`. -/
example : uebertretungAm ⟨2015, 9, 15⟩ (Tat.mk .veranlassung true .ja false) = .offen ∧
    uebertretungAm ⟨2015, 9, 16⟩ (Tat.mk .veranlassung true .ja false) = .ja := by decide

/-- Obergrenze der Geldstrafe in Cent (§ 36 Abs 2): 2.000 Euro, bei besonders erschwerenden Umständen nur für lit a und b 14.000 Euro. -/
def hoechstbetragCent (t : Tat) : Nat :=
  match t.art with
  | .veranlassung | .behinderung => if t.besondersErschwerend then 1400000 else 200000
  | .andere => 200000

/-- Ausgewiesen (Konstanten). Die Grenzen: lit a und b mit erschwerenden Umständen 14.000 Euro, sonst 2.000 Euro; lit c bis i bleibt bei 2.000 Euro. -/
theorem vbg_hoechstbetrag_cent :
    hoechstbetragCent ⟨.veranlassung, true, .ja, true⟩ = 1400000 ∧
    hoechstbetragCent ⟨.behinderung, true, .nein, false⟩ = 200000 ∧
    hoechstbetragCent ⟨.veranlassung, true, .ja, false⟩ = 200000 ∧
    hoechstbetragCent ⟨.andere, true, .ja, true⟩ = 200000 ∧
    hoechstbetragCent ⟨.behinderung, true, .nein, true⟩ = 1400000 := by decide

/-- Grenze: 14.000 Euro sind der Höchstbetrag bei erschwerenden Umständen, 14.001 Euro nicht. -/
theorem vbg_hoechstbetrag_grenze :
    hoechstbetragCent ⟨.veranlassung, true, .ja, true⟩ = 1400000 ∧
    ¬ (1400001 ≤ hoechstbetragCent ⟨.veranlassung, true, .ja, true⟩) := by decide

/-- Nicht-Leerheit: lit a mit Mutwillen, ohne erschwerende Umstände, ist eine Übertretung mit Höchstbetrag 2.000 Euro. -/
example : (Tat.mk .veranlassung true .ja false).uebertretung = .ja ∧
    hoechstbetragCent ⟨.veranlassung, true, .ja, false⟩ = 200000 := by decide

/-- Nicht-Leerheit: lit a ohne Verschulden oder ohne das Verhalten ist keine Übertretung (`nein`), bei offenem Verschulden `offen`. -/
example : (Tat.mk .veranlassung true .nein false).uebertretung = .nein ∧ (Tat.mk .andere false .ja false).uebertretung = .nein ∧
    (Tat.mk .veranlassung true .offen false).uebertretung = .offen := by decide

end AustrianLawLean.VbgKHG.Strafen
