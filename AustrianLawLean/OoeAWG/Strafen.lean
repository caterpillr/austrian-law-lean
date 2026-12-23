import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Abfallwirtschaftsgesetz 2009: Geldstrafen-Obergrenzen (§ 25 Abs 1, 2, 3 und 3a)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 23. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0.
Oö. Abfallwirtschaftsgesetz 2009 (`LOO`, Gesetzesnummer `20000574`). Dokumentnummer von § 25: `LOO40022868`, ab 1. Jänner 2022. Die Beträge stehen in der Fassung mit den Änderungen LGBl. Nr. 90/2013 und Nr. 86/2021; frühere Beträge sind nicht abgefragt, das Modell sagt für Taten davor nichts (`none`).

Zitate:
* **§ 25 Abs 1 Oö AWG 2009:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 36.000 Euro zu bestrafen.“ (Z 1 bis 3: Abfälle aus anderen Ländern ohne Anzeige, Auflagen nicht eingehalten, Beseitigung trotz Untersagung)
* **§ 25 Abs 2 Oö AWG 2009:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 8.500 Euro zu bestrafen.“ (Z 1 bis 10: sperrige Abfälle, Abfallbehälter, Abfuhrtermine und weitere Pflichten)
* **§ 25 Abs 3 Oö AWG 2009:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 3.500 Euro zu bestrafen.“ (Z 1 bis 7, unter anderem Z 7: „entgegen § 22 Abs. 3 keine Auskunft erteilt“)
* **§ 25 Abs 3a Oö AWG 2009:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 18.000 Euro zu bestrafen.“ (Veranstalter: Z 2 „entgegen § 4a Abs. 4 kein Abfallkonzept für Veranstaltungen erstellt oder rechtzeitig vorlegt“)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 25 Oö AWG 2009 gefunden. Abgefragt am 23. Dezember 2026 im RIS mit dem Suchbegriff „Abfallwirtschaftsgesetz“: VwGH 0 Treffer (Rechtssätze und Entscheidungstexte); Landesverwaltungsgerichte 6 Treffer in den Rechtssätzen und 4 in den Entscheidungstexten, alle aus Burgenland oder zum Bundesgesetz (AWG 2002). Die Justiz ist für dieses Verwaltungsrecht nicht abgefragt. Die Modelle dieser Datei enthalten die ausgewiesenen Lesarten (siehe Annahmen). Auch die Suchworte ‚Oö. AWG 2009‘ und ‚Oö AWG 2009‘ (VwGH, VfGH, Landesverwaltungsgerichte, 24. Dezember 2026) ergaben keinen Treffer.

## Geltungsbeginn

Gelesen: § 29 Inkrafttreten (1. August 2009) und § 28 Übergangsbestimmungen (ohne Wirkung auf § 25). Die Beträge stehen mit den Anmerkungen LGBl. Nr. 90/2013 (Abs 1, 3) und LGBl. Nr. 86/2021 (Abs 2, 3, 3a); die RIS-Fassung von § 25 gilt ab 1. Jänner 2022 (Dokument `LOO40022868`). Für Taten vor diesem Tag liefert `hoechstbetragAm` `none`. Frühere Beträge (vor 2022) sind nicht abgefragt und werden nicht geschätzt.

## Befunde

* **Vier Absätze, vier Obergrenzen (`hoechstbetrag`):** 3 500 Euro (Abs 3), 8 500 Euro (Abs 2), 18 000 Euro (Abs 3a) und 36 000 Euro (Abs 1). Die Reihenfolge der Beträge hält `hoechstbetrag_ordnung` fest (ausgewiesen, ein Vergleich der Konstanten).
* **Eine Obergrenze, kein Mindestbetrag (`imRahmen`):** Der Text nennt nur „bis zu“. Im Modell liegt ein Betrag bis zur Obergrenze im Rahmen, ein höherer nicht; an den Grenzen geprüft (`strafe_grenze`). Die Bemessung innerhalb des Rahmens (§ 19 VStG) ist nicht modelliert.
* **Die Beträge gelten für Taten ab dem 1. Jänner 2022 (`hoechstbetragAm`):** Die Fassung von § 25 gilt seit diesem Tag. Vor diesem Tag ergibt das Modell `none`, nie den heutigen Betrag (`betrag_vor_fassung`).
* **Der Tatbestand selbst ist nicht modelliert:** Ob ein Verhalten einem Z zugehört, ist eine Tatfrage; das Modell nimmt den Absatz als Eingabe und gibt nur den Höchstbetrag aus.

**Annahmen (Lesarten):** (1) Die Tat zählt nach dem Tag, an dem sie begangen wurde (Tatzeit; § 1 Abs 2 VStG mit Günstigkeitsvergleich, nicht im Text dieser Sitzung gelesen), nicht nach dem Tag der Entscheidung. (2) Ob mehrere Tatbestände zusammentreffen, ist nicht modelliert; das Modell gibt je Absatz einen Höchstbetrag, keine Summe.

## Nicht modelliert

Die einzelnen Tatbestände der Z 1 bis 10 in Abs 2, der Z 1 bis 7 in Abs 3 und der Z 1 und 2 in Abs 3a, die Ersatzfreiheitsstrafe (der Text nennt sie nicht), die Verjährung (§ 31 VStG, nicht geprüft), die Verwendung der Strafgelder (§ 25 Abs 4) und der Geltungsbereich (§ 3 Abs 2) und die Übergangsbestimmung § 28.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 Abs 1, 2, 3, 3a Oö AWG 2009 | `hoechstbetrag`, `hoechstbetragAm`, `strafe_grenze`

namespace AustrianLawLean.OoeAWG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Absätze des § 25 mit einer Geldstrafe. -/
inductive Absatz where
  | abs1
  | abs2
  | abs3
  | abs3a
  deriving DecidableEq, Repr

/-- § 25 Abs 1 bis 3a: die Obergrenze der Geldstrafe in Euro, je Absatz. -/
def hoechstbetrag : Absatz → Nat
  | .abs1 => 36000
  | .abs2 => 8500
  | .abs3 => 3500
  | .abs3a => 18000

/-- Die Fassung von § 25 gilt ab dem 1. Jänner 2022. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2022, 1, 1⟩ stichtag

/-- Die Obergrenze für eine Tat, begangen am Stichtag; `none`, wo die Fassung nicht abgefragt ist. -/
def hoechstbetragAm (stichtag : Datum) (a : Absatz) : Option Nat :=
  if fassungGilt stichtag then some (hoechstbetrag a) else none

/-- Ein Betrag liegt im Rahmen des Absatzes, wenn er die Obergrenze nicht übersteigt. -/
def imRahmen (a : Absatz) (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechstbetrag a)

/-! ## Beträge und ihre Reihenfolge -/

theorem hoechstbetrag_werte :
    hoechstbetrag .abs1 = 36000 ∧ hoechstbetrag .abs2 = 8500 ∧
      hoechstbetrag .abs3 = 3500 ∧ hoechstbetrag .abs3a = 18000 := by
  decide

/-- Die Obergrenzen steigen: Abs 3 unter Abs 2 unter Abs 3a unter Abs 1. -/
theorem hoechstbetrag_ordnung :
    hoechstbetrag .abs3 < hoechstbetrag .abs2 ∧ hoechstbetrag .abs2 < hoechstbetrag .abs3a ∧
      hoechstbetrag .abs3a < hoechstbetrag .abs1 := by
  decide

/-! ## Grenzen des Rahmens (kleinste Einheit: 1 Euro) -/

theorem strafe_grenze :
    imRahmen .abs3 3500 = true ∧ imRahmen .abs3 3501 = false ∧
      imRahmen .abs2 8500 = true ∧ imRahmen .abs2 8501 = false ∧
      imRahmen .abs3a 18000 = true ∧ imRahmen .abs3a 18001 = false ∧
      imRahmen .abs1 36000 = true ∧ imRahmen .abs1 36001 = false := by
  decide

/-- Nicht-Leerheit: ein Betrag von einem Euro liegt in jedem Rahmen. -/
example : ∀ a : Absatz, imRahmen a 1 = true := by
  intro a
  cases a <;> decide

/-! ## Fassung -/

/-- Vor dem 1. Jänner 2022 ist die Obergrenze unbekannt (`none`), auch für einen Betrag, der heute passen würde. -/
theorem betrag_vor_fassung :
    hoechstbetragAm ⟨2021, 12, 31⟩ .abs1 = none ∧
      hoechstbetragAm ⟨2022, 1, 1⟩ .abs1 = some 36000 := by
  decide

end AustrianLawLean.OoeAWG.Strafen
