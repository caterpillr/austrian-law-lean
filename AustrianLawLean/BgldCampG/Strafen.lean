import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BgldCampG.Bewilligung
import AustrianLawLean.BgldCampG.Betrieb
import AustrianLawLean.BgldCampG.Anzeige

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz: Welche Ziffer des § 29 welche Tat erfasst

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026 und künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026), CC BY 4.0. Gesetzesnummer `10000156`. Dokumentnummern: § 29 bis 31. Dezember 2026 `LBG40019966`, ab 1. Jänner 2027 `LBG40029901`; § 3 `LBG40029882`, § 4 `LBG40029883`. Die Höchstbeträge der Fälle bis 2026 stehen in `BgldCampG.Bewilligung`.

Zitate (wörtlich, Fassung vom 1. Jänner 2027):
* **§ 29 Abs 1 Z 2:** „wer als Inhaber eines Camping- oder Mobilheimplatzes oder als Verantwortlicher einer Vorschrift der §§ 12, 13, 14, 15 Abs. 2 und 3 und 17 Abs. 2 zuwiderhandelt;“
* **§ 29 Abs 1 Z 2a:** „wer als Inhaber eines Mikrocampingplatzes oder als Verantwortlicher einer Vorschrift der §§ 14, 15 Abs. 2 und 3 und § 17 Abs. 2 zuwiderhandelt;“
* **§ 29 Abs 1 Z 1a:** „wer vor Verstreichen der Frist gemäß § 3 Abs. 2 oder § 4 Abs. 2 oder trotz Untersagung gemäß § 3 Abs. 3 oder § 4 Abs. 3 einen Mikrocampingplatz oder einen Wohnmobilstellplatz errichtet oder betreibt;“
* **§ 3 Abs 5:** „Die §§ 11 bis 17 gelten auch für Wohnmobilstellplätze.“
* **§ 4 Abs 5:** „Die §§ 12, 14, 15, 16 und 17 gelten sinngemäß auch für Mikrocampingplätze.“
* **§ 29 Abs 2 Z 3:** „auf Flächen, die dem ruhenden Verkehr dienen, nicht nur kurzzeitig Wohnwägen oder Wohnmobile abstellt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

`stichtag` ist der Tag der Tat (§ 1 VStG). § 29 in der Fassung bis 2026 gilt seit 17. Juli 2018; davor ‚unbeantwortet‘. Ab 1. Jänner 2027 gilt die neue Fassung (Abs 1 Z 1a, 1b, 1c, 2a, 6a; Abs 2 Z 1 bis 3).

## Rechtsprechung

Keine Entscheidung zu § 29 gefunden (Abfragen wie in `BgldCampG.Verfahren`).

## Befunde

* **Neue Platzarten, unvollständige Strafliste (`mikro_wechsel_nicht_genannt`, `wohnmobil_pflicht_nicht_genannt`):** § 4 Abs 5 lässt § 12 (Anzeige des Inhaberwechsels) sinngemäß auch für Mikrocampingplätze gelten, Z 2a nennt § 12 aber nicht, und Z 2 nennt nur Camping- und Mobilheimplätze. Ebenso nennt keine Ziffer den Inhaber eines Wohnmobilstellplatzes wegen der nach § 3 Abs 5 anzuwendenden §§ 12 bis 17. Das Ergebnis ‚nicht genannt‘ ist eine Aussage über den Wortlaut des § 29; ob Auslegung eine Strafe trägt (etwa über das Wort ‚Verantwortlicher‘ oder über § 3 Abs 5), entscheidet das Modell nicht.
* **Benützer ab 2027 (`benuetzer_2027`):** Bis 2026 nennt Abs 2 den Benützer eines Mobilheimplatzes, ab 2027 nur noch den Benützer; weil die genannten Vorschriften Mobilheime und Zeltlager betreffen, bleibt für andere Platzarten offen, was das ändert.
* **Dauerparken wird strafbar (`abstellen_2027`):** Ab 2027 ist das nicht nur kurzzeitige Abstellen von Wohnwagen oder Wohnmobilen auf Flächen des ruhenden Verkehrs eine Übertretung; vorher nach § 29 nicht.
* **Die wiederkehrenden Mängel bleiben straffrei, wenn sie rechtzeitig behoben werden (§ 27 Abs 7):** siehe `BgldCampG.Betrieb`.

**Annahmen (Lesarten):** (1) Die Ziffern werden nach der genannten Platzart ausgelesen; ‚Verantwortlicher‘ ist der in der jeweiligen Ziffer gemeinte Verantwortliche derselben Platzart. (2) Subsidiarität, Verschulden und Verfolgungsverjährung (§§ 5, 31 VStG) sind nicht geprüft.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die Z 1, 4, 5, 6, 7 und 8 des Abs 1 (Bewilligung, Zeltlager, Anschluss, Betrieb entgegen der Bewilligung, Verordnungen, Richtlinien und Prüfpflichten), Abs 2 Z 2 im Einzelnen (welche Bestimmung das Abstellen verbietet), die Verfolgungsverjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29 Abs 1 und 2 BgldCampG: welche Ziffer welche Tat erfasst | `mikro_wechsel_nicht_genannt`, `wohnmobil_pflicht_nicht_genannt`, `benuetzer_2027`, `abstellen_2027`, `neue_taten_grenzen`

namespace AustrianLawLean.BgldCampG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Platzarten des Gesetzes. -/
inductive Platzart where
  | camping
  | mobilheim
  | mikrocamping
  | wohnmobil
  deriving DecidableEq

/-- Betriebspflichten, deren Verletzung § 29 Abs 1 erfasst. -/
inductive Pflicht where
  | wechselAnzeigen12
  | erreichbarkeit13
  | platzordnung14
  | ueberpruefungDulden15
  | einstellungAnzeigen17
  | zustandBeiEinstellung17
  deriving DecidableEq

/-- Ergebnis: eine Ziffer des § 29 Abs 1, die Pflicht gilt für die Platzart nicht (§ 13 für Mikrocampingplätze, § 4 Abs 5), keine Ziffer für diese Platzart genannt, oder (vor dem Stichtag) unbeantwortet. -/
inductive Ziffer where
  | z2
  | z2a
  | z3
  | pflichtGiltNicht
  | nichtGenannt
  | unbeantwortet
  deriving DecidableEq

/-- § 29 Abs 1 Z 2, 2a und 3: Welche Ziffer erfasst die Verletzung dieser Pflicht durch den Inhaber dieser Platzart? Mikrocamping und Wohnmobil als Platzarten gibt es erst ab 2027. -/
def ziffer (stichtag : Datum) (a : Platzart) (p : Pflicht) : Ziffer :=
  if Datum.lt stichtag ⟨2018, 7, 17⟩ then .unbeantwortet
  else match a, Datum.le ⟨2027, 1, 1⟩ stichtag with
    | .camping, _ | .mobilheim, _ => if p = .zustandBeiEinstellung17 then .z3 else .z2
    | _, false => .unbeantwortet
    | .mikrocamping, true =>
      if p = .zustandBeiEinstellung17 then .z3
      else if p = .platzordnung14 ∨ p = .ueberpruefungDulden15 ∨ p = .einstellungAnzeigen17 then .z2a
      else if p = .erreichbarkeit13 then .pflichtGiltNicht else .nichtGenannt
    | .wohnmobil, true => .nichtGenannt

theorem camping_ziffern :
    ziffer ⟨2026, 12, 23⟩ .camping .wechselAnzeigen12 = .z2 ∧
      ziffer ⟨2027, 1, 1⟩ .mobilheim .erreichbarkeit13 = .z2 ∧
      ziffer ⟨2027, 1, 1⟩ .camping .zustandBeiEinstellung17 = .z3 ∧
      ziffer ⟨2018, 7, 16⟩ .camping .platzordnung14 = .unbeantwortet ∧
      ziffer ⟨2026, 12, 31⟩ .mikrocamping .platzordnung14 = .unbeantwortet := by
  decide

theorem mikro_wechsel_nicht_genannt :
    ziffer ⟨2027, 1, 1⟩ .mikrocamping .wechselAnzeigen12 = .nichtGenannt ∧
      ziffer ⟨2027, 1, 1⟩ .mikrocamping .erreichbarkeit13 = .pflichtGiltNicht ∧
      ziffer ⟨2027, 1, 1⟩ .mikrocamping .platzordnung14 = .z2a ∧
      ziffer ⟨2027, 1, 1⟩ .mikrocamping .ueberpruefungDulden15 = .z2a ∧
      ziffer ⟨2027, 1, 1⟩ .mikrocamping .einstellungAnzeigen17 = .z2a ∧
      ziffer ⟨2027, 1, 1⟩ .mikrocamping .zustandBeiEinstellung17 = .z3 := by
  decide

theorem wohnmobil_pflicht_nicht_genannt (stichtag : Datum) (p : Pflicht)
    (h : Datum.le ⟨2027, 1, 1⟩ stichtag = true) (h2 : Datum.lt stichtag ⟨2018, 7, 17⟩ = false) :
    ziffer stichtag .wohnmobil p = .nichtGenannt := by
  simp [ziffer, h, h2]

example : ziffer ⟨2027, 6, 1⟩ .wohnmobil .platzordnung14 = .nichtGenannt :=
  wohnmobil_pflicht_nicht_genannt _ _ (by decide) (by decide)

/-! ## Neue Tatbestände ab 2027 (Abs 1 Z 1a, 1b, 1c, 6a) -/

/-- Die neuen Tatbestände des § 29 Abs 1. -/
inductive NeueTat where
  /-- Z 1a: errichtet oder betreibt, vor Ablauf der Wartefrist (§ 3 Abs 2, § 4 Abs 2) oder trotz Untersagung. -/
  | zuFruehOderUntersagt (errichtetOderBetreibt : Bool) (vorFristablauf : Wertung) (trotzUntersagung : Bool)
  /-- Z 1b: Verweildauer überschritten (§ 1 Abs 2 bis 4, § 20 Abs 4). -/
  | verweildauer (b : Anzeige.Bereitstellung) (tage : Nat)
  /-- Z 1c, Mikrocampingplatz: Standplätze oder Personen über der Höchstzahl (§ 1 Abs 4). -/
  | anzahlMikro (standplaetze personen : Nat)
  /-- Z 1c, Wohnmobilstellplatz: mehr Standplätze als erlaubt (§ 1 Abs 3). -/
  | anzahlWohnmobil (standplaetze : Nat)
  /-- Z 6a: errichtet oder betreibt einen Wohnmobilstell- oder Mikrocampingplatz entgegen § 2. -/
  | entgegenPar2 (voraussetzungenDesPar2Erfuellt : Wertung)

/-- § 29 Abs 1 Z 1a, 1b, 1c, 6a: Ist die Tat erfasst? Vor 2027 `none` (die Tatbestände gibt es nicht). Beim Mikrocampingplatz sind
    fünf Standplätze und zehn Personen durch „oder“ verbunden (§ 1 Abs 4): sind beide überschritten ja, keine nein, sonst offen. -/
def neueTatErfasst (stichtag : Datum) (t : NeueTat) : Option Wertung :=
  if Datum.lt stichtag ⟨2027, 1, 1⟩ then none
  else some (match t with
    | .zuFruehOderUntersagt e vor u => Wertung.und (Wertung.ofBool e) (Wertung.oder vor (Wertung.ofBool u))
    | .verweildauer b tage => Wertung.ofBool (decide (Anzeige.hoechstverweildauerTage b < tage))
    | .anzahlMikro s p => if 5 < s ∧ 10 < p then .ja else if 5 < s ∨ 10 < p then .offen else .nein
    | .anzahlWohnmobil s => Wertung.ofBool (decide (20 < s))
    | .entgegenPar2 w => Wertung.nicht w)

/-- Höchststrafe in Euro, wenn die Tat feststeht (§ 29 Abs 1: bis zu 2 200 Euro). -/
def neueTatHoechststrafe (stichtag : Datum) (t : NeueTat) : Option Nat :=
  if neueTatErfasst stichtag t = some .ja then some 2200 else none

theorem neue_taten_erst_2027 :
    neueTatErfasst ⟨2026, 12, 31⟩ (.verweildauer .mikrocampingplatz 8) = none ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.verweildauer .mikrocampingplatz 7) = some .nein ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.verweildauer .mikrocampingplatz 8) = some .ja ∧
      neueTatHoechststrafe ⟨2027, 1, 1⟩ (.verweildauer .mikrocampingplatz 8) = some 2200 ∧
      neueTatHoechststrafe ⟨2027, 1, 1⟩ (.verweildauer .mikrocampingplatz 7) = none := by
  decide

theorem neue_taten_grenzen :
    neueTatErfasst ⟨2027, 1, 1⟩ (.anzahlMikro 5 10) = some .nein ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.anzahlMikro 6 10) = some .offen ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.anzahlMikro 5 11) = some .offen ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.anzahlMikro 6 11) = some .ja ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.anzahlWohnmobil 20) = some .nein ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.anzahlWohnmobil 21) = some .ja ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.zuFruehOderUntersagt true .ja false) = some .ja ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.zuFruehOderUntersagt true .nein true) = some .ja ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.zuFruehOderUntersagt true .nein false) = some .nein ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.zuFruehOderUntersagt true .offen false) = some .offen ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.zuFruehOderUntersagt false .ja true) = some .nein ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.entgegenPar2 .ja) = some .nein ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.entgegenPar2 .nein) = some .ja ∧
      neueTatErfasst ⟨2027, 1, 1⟩ (.entgegenPar2 .offen) = some .offen := by
  decide

/-! ## Benützer und Abstellen (Abs 2) -/

/-- § 29 Abs 2 (Z 1 ab 2027): Trifft Abs 2 den Benützer dieser Platzart wegen Verstoßes gegen die dort genannten Vorschriften? Bis 2026 nennt der Text den Benützer eines Mobilheimplatzes. Ab 2027 nennt Z 1 nur den Benützer; die genannten Vorschriften (§ 18 Abs 3, §§ 23 bis 26) betreffen aber Zeltlager und Mobilheime, sodass für andere Platzarten `none` steht. Vor dem 17. Juli 2018 `none`. -/
def benuetzerErfasst (stichtag : Datum) (a : Platzart) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 7, 17⟩ then none
  else if a = .mobilheim then some true
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some false else none

theorem benuetzer_2027 :
    benuetzerErfasst ⟨2026, 12, 31⟩ .camping = some false ∧
      benuetzerErfasst ⟨2026, 12, 31⟩ .mobilheim = some true ∧
      benuetzerErfasst ⟨2027, 1, 1⟩ .mobilheim = some true ∧
      benuetzerErfasst ⟨2027, 1, 1⟩ .camping = none := by
  decide

/-- § 29 Abs 2 Z 3: Nicht nur kurzzeitiges Abstellen von Wohnwagen oder Wohnmobilen auf Flächen des ruhenden Verkehrs. `false` sagt nur, dass Z 3 nicht greift (Z 2 ist nicht geprüft). `nurKurzzeitig` ist eine Feststellung (das Gesetz nennt keine Stundenzahl). Vor 2027 gibt es diesen Tatbestand nicht. -/
def abstellenStrafbar (stichtag : Datum) (flaecheDesRuhendenVerkehrs nurKurzzeitig : Bool) : Bool :=
  Datum.le ⟨2027, 1, 1⟩ stichtag && flaecheDesRuhendenVerkehrs && !nurKurzzeitig

/-- § 29 Abs 2: Höchststrafe in Euro am Tattag für das Abstellen nach Z 3; `none`: Z 3 greift nicht. -/
def abstellenHoechststrafe (stichtag : Datum) (flaecheDesRuhendenVerkehrs nurKurzzeitig : Bool) : Option Nat :=
  if abstellenStrafbar stichtag flaecheDesRuhendenVerkehrs nurKurzzeitig then some 730 else none

theorem abstellen_strafrahmen :
    abstellenHoechststrafe ⟨2027, 1, 1⟩ true false = some 730 ∧ abstellenHoechststrafe ⟨2027, 1, 1⟩ true true = none ∧
      abstellenHoechststrafe ⟨2026, 12, 31⟩ true false = none := by
  decide

theorem abstellen_2027 :
    abstellenStrafbar ⟨2027, 1, 1⟩ true false = true ∧ abstellenStrafbar ⟨2026, 12, 31⟩ true false = false ∧
      abstellenStrafbar ⟨2027, 1, 1⟩ true true = false ∧ abstellenStrafbar ⟨2027, 1, 1⟩ false false = false := by
  decide

/-- Ein 2027 eingerichteter Mikrocampingplatz ohne Platzordnung: Z 2a, Höchststrafe 2 200 Euro. -/
theorem beispiel_mikro_ohne_ordnung :
    ziffer ⟨2027, 4, 1⟩ .mikrocamping .platzordnung14 = .z2a ∧
      Bewilligung.strafeAbs1 ⟨2027, 4, 1⟩ = some 2200 ∧
      Betrieb.ordnungVollstaendig ⟨2027, 4, 1⟩ Betrieb.beispielOrdnung = some false := by
  decide

end AustrianLawLean.BgldCampG.Strafen
