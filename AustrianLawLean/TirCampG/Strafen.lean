import AustrianLawLean.TirCampG.Bewilligung

/-!
# Tiroler Campinggesetz 2001 (TirCampG): welche Tat welchen Strafrahmen hat (§ 16 Abs 1 und 3)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026, CC BY 4.0. Campinggesetz 2001, Tiroler (Gesetzesnummer `20000099`), § 16 `LTI40051522` (seit 16. 11. 2024). Gelesene frühere Fassungen: `LTI40002816` (ab 1. 6. 2001), `LTI40036905` (26. 11. 2014 bis 25. 3. 2021), `LTI40045716` (bis 15. 11. 2024). Die Höchstbeträge rechnet `TirCampG.Bewilligung.hoechststrafeEuro`.

Zitate (wörtlich):
* **§ 16 Abs 1 lit c TirCampG:** „einen Campingplatz ohne vorherige Anzeige nach den §§ 4 Abs. 1 oder 6 Abs. 2 lit. a errichtet, wesentlich ändert oder betreibt oder trotz Untersagung nach § 4 Abs. 4 lit. c betreibt,“
* **§ 16 Abs 2 TirCampG:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juni 2001 (§ 18 Abs 1); Stichtag ist der Tag der Tat (§ 1 Abs 2 VStG). Vor dem 1. Jänner 2002 `none` (Schilling). § 16 Abs 1 lit f umfasst die Pflichten aus § 17 Abs 3 und 4 erst seit 26. März 2021.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (LVwG Tirol, Norm ‚CampingG Tir 2001 §16‘, drei Treffer). Zu lit c auch **LVwG-2025/15/3075-1, 22. Dezember 2025** (ein Parkplatz ohne campingtypische Einrichtung ist kein Campingplatz; ordentliche Revision zugelassen), zu lit d LVwG-2021/22/2370-13.

* **LVwG Tirol LVwG-2024/18/1327-2, 11. Juli 2024** (ECLI:AT:LVWGTI:2024:LVwG.2024.18.1327.2): Die seit dem LGBl. Nr. 48/2021 bestehende Anzeigepflicht für Mobilheime hat keinen Straftatbestand; lit c erfasst nur den Campingplatz. Das Straferkenntnis wurde behoben und das Verfahren eingestellt (§ 45 Abs 1 Z 1 VStG). Das Gericht: »Da sohin der Tatvorwurf mangels Strafbestimmung nicht sanktionierbar ist«.

## Befunde

* **Ein nicht angezeigtes Mobilheim ist straflos (`mobilheim_ohne_anzeige_straflos`):** Die Anzeigepflicht nach § 4 Abs 1 besteht, ein Straftatbestand für ihre Verletzung fehlt (LVwG Tirol). Ist mit dem Mobilheim zugleich der Campingplatz wesentlich geändert, greift lit c (ob das so ist, gibt der Aufrufer als Tatsache ein). Verstöße gegen die Größen- oder Flächengrenzen des § 6 Abs 1 treffen den Inhaber über lit f.

## Spannungen

### Die Materialien wollten die Mobilheim-Anzeige strafbewehrt, der Wortlaut tut es nicht
**Art:** Materialien

**Wortlaut:** § 16 Abs 1 lit c TirCampG nennt „einen Campingplatz ohne vorherige Anzeige nach den §§ 4 Abs. 1“ (`LTI40051522`); Mobilheime kommen dort nicht vor.

**Materialien:** wiedergegeben im Erkenntnis LVwG-2024/18/1327-2 (Materialien nicht selbst gelesen): Die Erläuterungen sagen, die Neuerungen würden ‚durch entsprechend ergänzte Strafbestimmungen abgesichert‘, soweit sie nicht schon darunter fallen.

**Modell:** folgt dem Wortlaut und dem Erkenntnis (`mobilheim_ohne_anzeige_straflos`); die Gegenlesart wäre `.litC`.

**Annahmen (Lesarten):** (1) lit a bis g werden als Eingabe gewählt; ob die Tat den Tatbestand erfüllt, prüft das Modell nicht. (2) Ob eine Pflicht zur Tatzeit schon bestand (die Pflichten aus § 17 Abs 3 und 4 erst ab der Fassung LGBl. Nr. 48/2021), prüft das Modell nicht.

## Nicht modelliert

Der Versuch (er ist strafbar, das Modell beurteilt nur vollendete Taten). Die Ersatzfreiheitsstrafe (VStG § 16), die Verjährung (§ 31 VStG), die Zweckwidmung der Strafgelder über lit a und b hinaus, die Anstiftung und Beihilfe (§ 7 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 Abs 1 und 3 TirCampG: Tatbestand, Höchststrafe, Gemeindeanteil | `mobilheim_ohne_anzeige_straflos`, `strafrahmen_je_tat`

namespace AustrianLawLean.TirCampG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.TirCampG.Bewilligung (hoechststrafeEuro)

/-- Die Tatbestände des § 16 Abs 1. -/
inductive Tat where
  /-- lit a: Kampieren außerhalb. -/
  | litA
  /-- lit b: Vorschreibungen einer Verordnung nach § 3 Abs 6. -/
  | litB
  /-- lit c: Campingplatz ohne Anzeige errichtet, geändert, betrieben, oder trotz Untersagung. -/
  | litC
  /-- lit d: vor Fristablauf errichtet oder geändert. -/
  | litD
  /-- lit e: Auftrag nach § 4 Abs 10 erster Satz nicht befolgt. -/
  | litE
  /-- lit f: Pflichten des Inhabers (§ 6, § 7 Abs 4 lit b, § 8 Abs 1, § 17 Abs 3 und 4). -/
  | litF
  /-- lit g: Vorschreibungen in Entscheidungen. -/
  | litG
  /-- Ein Mobilheim errichtet, getauscht oder versetzt ohne die Anzeige nach § 4 Abs 1; `aendertPlatz`: damit ist zugleich der Campingplatz
      wesentlich geändert. -/
  | mobilheimOhneAnzeige (aendertPlatz : Bool)
  deriving DecidableEq, Repr

/-- § 16 Abs 1: fällt die Tat unter lit a oder b (niedriger Rahmen)? -/
def ausLitAB : Tat → Bool
  | .litA | .litB => true
  | _ => false

/-- Ergebnis für den Strafrahmen. -/
inductive Rahmen where
  /-- Höchststrafe in Euro. -/
  | bisEuro (euro : Nat)
  /-- Kein Straftatbestand. -/
  | keinTatbestand
  /-- Das Modell kennt den Tag nicht (vor 2002). -/
  | unbekannt
  deriving DecidableEq, Repr

/-- § 16 Abs 1: der Strafrahmen der am `stichtag` (Tattag) begangenen Tat. -/
def strafrahmen (stichtag : Datum) (tat : Tat) : Rahmen :=
  match hoechststrafeEuro stichtag (ausLitAB tat) with
  | none => .unbekannt
  | some e =>
    match tat with
    | .mobilheimOhneAnzeige false => .keinTatbestand
    | _ => .bisEuro e

/-- § 16 Abs 3: Geldstrafen nach lit a und b fließen der Gemeinde zu. -/
def fliesstGemeindeZu (tat : Tat) : Bool := ausLitAB tat

theorem strafrahmen_je_tat :
    strafrahmen ⟨2026, 6, 1⟩ .litA = .bisEuro 600 ∧ strafrahmen ⟨2026, 6, 1⟩ .litB = .bisEuro 600 ∧
      strafrahmen ⟨2026, 6, 1⟩ .litC = .bisEuro 7300 ∧ strafrahmen ⟨2026, 6, 1⟩ .litG = .bisEuro 7300 ∧
      strafrahmen ⟨2023, 6, 1⟩ .litA = .bisEuro 220 ∧ strafrahmen ⟨2001, 6, 1⟩ .litC = .unbekannt := by
  decide

theorem mobilheim_ohne_anzeige_straflos :
    strafrahmen ⟨2026, 6, 1⟩ (.mobilheimOhneAnzeige false) = .keinTatbestand ∧
      strafrahmen ⟨2026, 6, 1⟩ (.mobilheimOhneAnzeige true) = .bisEuro 7300 ∧
      strafrahmen ⟨2001, 6, 1⟩ (.mobilheimOhneAnzeige false) = .unbekannt := by
  decide

theorem gemeinde_nur_ab :
    fliesstGemeindeZu .litA = true ∧ fliesstGemeindeZu .litB = true ∧ fliesstGemeindeZu .litC = false ∧ fliesstGemeindeZu .litF = false := by
  decide

end AustrianLawLean.TirCampG.Strafen
