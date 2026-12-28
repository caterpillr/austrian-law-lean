import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kardiotechnikergesetz: Vertrauenswürdigkeit und Ausschlussgrund nach § 9 Abs 2

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Kardiotechnikergesetz (KTG), Gesetzesnummer 10011129, Fassung vom 28. Dezember 2026
(BGBl. I Nr. 96/1998, zuletzt geändert durch BGBl. I Nr. 50/2021 laut Kopf des RIS-Textes, Abruf 28. 12. 2026).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zitate mit Dokumentnummern (`NOR…`):

* **§ 9 Abs 1 Z 2 bis 5** (`NOR40204897`, Auszug): „2. die für die Erfüllung der Berufspflichten erforderliche gesundheitliche Eignung und
  Vertrauenswürdigkeit besitzen, […] 5. in die Kardiotechnikerliste eingetragen sind.“
* **§ 9 Abs 2** (`NOR40204897`): „Nicht vertrauenswürdig ist, 1. wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu
  einer mehr als einjährigen Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist, und 2. wenn nach der Eigenart der
  strafbaren Handlung und nach der Persönlichkeit des Verurteilten die Begehung der gleichen oder ähnlichen strafbaren Handlung bei Ausübung
  des kardiotechnischen Dienstes zu befürchten ist.“

## Geltungsbeginn

Modelliert ist die Fassung vom 28. Dezember 2026. Abruf der Fassung vom 1. Jänner 2020 (RIS, `ris.py Kardiotechnikergesetz § 9 --datum 2020-01-01`):
dieselbe Dokumentnummer (`NOR40204897`), also unveränderter Wortlaut des § 9.

## Lesarten

* **„mit Vorsatz begangener strafbarer Handlungen“:** Die Verurteilung muss wegen einer vorsätzlichen Tat ergangen sein; das ist eine
  Tatsache (Eingabe `vorsaetzlich`). Fahrlässige Taten fallen nicht unter Z 1.
* **„und“ zwischen Z 1 und Z 2:** Beide Merkmale müssen erfüllt sein. Der Wortlaut verbindet sie mit „und“ und nicht mit „oder“.
* **„mehr als einjährig“:** Eingabe ist das ausgesprochene Strafausmaß in Monaten und Tagen; mehr als einjährig ist es, wenn es zwölf
  Monate übersteigt.
* **Z 2 ist eine Wertung** („zu befürchten“) und trägt den Typ `Wertung`; `offen` bleibt offen.

## Rechtsprechung

Keine Entscheidung angeführt. Abfragen am 28. 12. 2026 (`Kardiotechnikergesetz`, Vwgh und Lvwg): 0 Treffer. Die Suche ist noch nicht verlässlich: abgefragt wurde unter dem vollen Gesetzesnamen, nicht unter der Kurzbezeichnung, die das RIS bei
Entscheidungen führt. Die Modelle sind
aus dem Wortlaut gebildet.

## Befunde

* Keine. Die Sätze unten geben das „und“ und die Tilgung des Wortlauts wieder.

## Nicht modelliert

* **§ 9 Abs 1 Z 1 (Handlungsfähigkeit), Z 3 (Qualifikationsnachweis, §§ 10 bis 12), Z 4 (Sprache):** nicht modelliert.
* **§ 9 Abs 1 Z 2 (gesundheitliche Eignung):** nicht modelliert.
* **Tätigkeit als Kardiotechniker (§ 35 Abs 1 zweite Alternative), Ausbildung im Inland und Inkrafttreten:** nicht modelliert.
* **§ 15 (Berufsausübung nur im Dienstverhältnis zu einer Krankenanstalt) und § 16 (Entziehung der Berufsberechtigung):** nicht modelliert.
* **§ 9 Abs 1 Z 5 (Eintragung in die Kardiotechnikerliste):** nicht modelliert; die Liste hängt an § 19.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KardioG.Berufsberechtigung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Kardiotechnikergesetzes: 1. Jänner 1999 (§ 36 Abs 1 KTG). -/
def inkrafttreten : Datum := ⟨1999, 1, 1⟩

/-- § 9 Abs 2 Z 1: „mehr als einjährig“. Eingabe ist das ausgesprochene Strafausmaß in Monaten und Tagen, nicht der Vollzug. -/
def mehrAlsEinJahr (monate tage : Nat) : Bool :=
  decide (12 < monate) || (decide (monate = 12) && decide (0 < tage))

/-- § 9 Abs 2: Ausschlussgrund der Nicht-Vertrauenswürdigkeit. Die Wertung sagt, ob der Ausschlussgrund vorliegt:
`ja` (Z 1 und Z 2 erfüllt), `nein` (Z 1 nicht erfüllt oder die Verurteilung getilgt), `offen` (Z 1 erfüllt, Z 2 offen).
Die Tatsachen sind Pflichtfelder: keine Voreinstellung. -/
def ausschlussgrundAbs2 (vorsaetzlich mehrAlsEinJahr' ungetilgt : Bool) (befuerchtung : Wertung.Wertung) :
    Wertung.Wertung :=
  if vorsaetzlich && mehrAlsEinJahr' && ungetilgt then befuerchtung else Wertung.Wertung.nein

/-- Beurteilung an einem Tag: vor dem Inkrafttreten gab es § 9 Abs 2 nicht (`none`). Wann die Verurteilung erging, ist nach dem
Wortlaut ohne Bedeutung, solange sie nicht getilgt ist. -/
def ausschlussgrundAbs2Ab (stichtag : Datum) (monate tage : Nat) (vorsaetzlich ungetilgt : Bool) (befuerchtung : Wertung.Wertung) :
    Option Wertung.Wertung :=
  if Datum.lt stichtag inkrafttreten then none
  else some (ausschlussgrundAbs2 vorsaetzlich (mehrAlsEinJahr monate tage) ungetilgt befuerchtung)

/-! ## Beispiele und Grenzen (beidseitig) -/

/-- Ein Jahr ist nicht mehr als einjährig, ein Jahr und ein Tag schon. -/
example : mehrAlsEinJahr 12 0 = false := by decide
example : mehrAlsEinJahr 12 1 = true := by decide
example : mehrAlsEinJahr 13 0 = true := by decide

/-- Ausschlussgrund: beide Merkmale, nicht getilgt, Befürchtung ja. -/
example : ausschlussgrundAbs2 true true true .ja = .ja := by decide

/-- Ausschlussgrund: Z 1 erfüllt, Befürchtung offen. -/
example : ausschlussgrundAbs2 true true true .offen = .offen := by decide

/-- Ausschlussgrund: Z 1 nicht erfüllt (keine Freiheitsstrafe über einem Jahr), auch wenn die Befürchtung ja wäre: nein. -/
example : ausschlussgrundAbs2 true false true .ja = .nein := by decide

/-- Ausschlussgrund: fahrlässige Tat, auch bei Befürchtung ja: nein (Z 1 verlangt Vorsatz). -/
example : ausschlussgrundAbs2 false true true .ja = .nein := by decide

/-- Ausschlussgrund: getilgt, auch bei Befürchtung ja: nein. -/
example : ausschlussgrundAbs2 true true false .ja = .nein := by decide

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition). Ohne Befürchtung (Z 2 nicht erfüllt) liegt der Ausschlussgrund nie vor (§ 9 Abs 2 „und“). -/
theorem ausschlussgrund_braucht_befuerchtung (v m u : Bool) :
    ausschlussgrundAbs2 v m u .nein = .nein := by
  unfold ausschlussgrundAbs2
  split <;> decide

/-- Ausgewiesen (entfaltet die Definition). Ist die Verurteilung getilgt, ergibt die Funktion `nein`, wie auch die Befürchtung ausfällt (§ 9 Abs 2 Z 1 „solange … nicht getilgt“). -/
theorem getilgt_kein_ausschluss (v m : Bool) (b : Wertung.Wertung) :
    ausschlussgrundAbs2 v m false b = .nein := by
  simp [ausschlussgrundAbs2]

/-- Beurteilung vor dem Inkrafttreten: kein Ergebnis (`none`). -/
example : ausschlussgrundAbs2Ab ⟨1998, 12, 31⟩ 18 0 true true .ja = none := by decide

/-- Beurteilung ab dem Inkrafttreten, 18 Monate, nicht getilgt, Befürchtung ja: `ja`. -/
example : ausschlussgrundAbs2Ab ⟨1999, 1, 1⟩ 18 0 true true .ja = some .ja := by decide

end AustrianLawLean.KardioG.Berufsberechtigung
