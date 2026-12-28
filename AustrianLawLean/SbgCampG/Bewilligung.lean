import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Campingplatzgesetz: Ausnahmen, Ansuchen, Parteien, Anforderungen und Objekte am Stellplatz (§§ 1 Abs 2, 4, 5, 7 Abs 1, 7a, 7b Abs 2 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 28. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz (Gesetzesnummer `20000849`): § 1 (`LSB40014876`, ab 1. Juli 2013), § 4 (`LSB40031100`, ab 1. August 2026; Vorfassungen `LSB40027941` 1. März 2024 bis 31. Juli 2026 und `LSB40026098` ab 1. Oktober 2022), § 5 (`LSB40014880`), § 7 (`LSB40014882`), § 7a (`LSB40026103`, ab 1. Oktober 2022), § 7b (`LSB40026104`, ab 1. Oktober 2022).

Zitate:
* **§ 4 Abs 3 S.CampG:** „bei Errichtung eines Campingplatzes die Eigentümer der in einem Abstand bis 50 m von der Grenze des Campingplatzes gelegenen Grundstücke“
* **§ 4 Abs 4 S.CampG:** „Wenn das Ansuchen nicht zurück- oder wegen offenkundiger Nichterfüllung von Bewilligungsanforderungen (§ 5) abzuweisen ist, hat die Behörde eine mündliche Verhandlung anzuberaumen.“
* **§ 7 Abs 1 S.CampG:** „Die Bewilligung ist erforderlichenfalls unter Vorschreibung von Nebenbestimmungen zu erteilen, wenn“
* **§ 7a S.CampG:** „jeweils ein Wohnmobil, ein Wohnwagen oder ein Mobilheim,“
* **§ 1 Abs 2 S.CampG:** „das Biwakieren im hochalpinen Gelände;“
* **§ 7b Abs 2 S.CampG:** „sofern die Unterbauten keine Fundamente haben, leicht auf- und abbaubar sind und aus Gründen der Standsicherheit des Vorzeltes bei Winterbetrieb bzw Winterabstellung notwendig sind“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juli 2013 (§ 16 Abs 1); für damals anhängige Verfahren und für ältere Sachverhalte (Gesetz LGBl Nr 66/1966) ist nichts gerechnet. § 4 Abs 1 und 3, § 7a und § 7b haben seit 1. Oktober 2022 diese Gliederung (§ 16 Abs 5), § 4 Abs 1 seit 1. März 2024 und § 4 Abs 3 seit 1. August 2026 die heutige Fassung; die Funktionen dazu nehmen einen Stichtag, außer `ausfertigungen` (heutige Fassung). Anhängige Verfahren führen die bisherigen Vorschriften (§ 16 Abs 6 und 11). Die Funktionen ohne Stichtag (§ 4 Abs 4, §§ 5 und 7 Abs 1) rechnen die heutige Fassung (ältere nicht in jedem Punkt verglichen) und sind höchstens auf Sachverhalte ab 1. Juli 2013 anzuwenden.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. Wie in `SbgCampG.Uebergang`: zu den §§ 4, 5 und 7a, 7b keine gelesene Entscheidung; acht Treffer des LVwG Salzburg nicht gelesen.

## Befunde

* **Nachbarn sind bis einschließlich 50 Meter Partei (`partei_abstand_grenze`), aber nur für ihr Recht nach § 5 Abs 3 Z 4.**
* **Zwei Wohnwagen oder Mobilheime auf einem Stellplatz sind nicht zulässig, ein Auto neben dem Wohnwagen schon (`nur_eine_wohneinheit`).** Offen ist, ob ein Wohnmobil auch als das eine Kraftfahrzeug der Z 5 zählt; deshalb sind Wohnmobil mit Auto und Wohnmobil mit Wohnwagen `offen`.
* **Feste Schutzdächer sind über Wohnmobil, Wohnwagen und Vorzelt möglich, nicht über einem Zelt (`kein_schutzdach_ueber_zelt`, Lesart der Aufzählung).**

## Nicht modelliert

* § 7b Abs 1 (Aufstellen so, dass jederzeit ortsbeweglich): eine Tatsache, eine Folge; § 7b Abs 3 (Fläche) steht in `SbgCampG.Stellplatz`.
* § 4 Abs 2 (Absehen von Unterlagen, weitere Unterlagen: Ermessen), § 6 (mitanzuwendende Naturschutz- und Bauvorschriften; das Entgegenstehen ist Eingabe), die Auflagen nach § 7 Abs 1 und der Vorbehalt späterer Vorschreibungen.
* Was die einzelnen Anforderungen des § 5 Abs 2 und 3 verlangen: Jede ist eine Wertung.
* Die Anpassungsfristen für alte Objekte stehen in `SbgCampG.Uebergang`, die Flächen- und Mobilheimgrenzen in `SbgCampG.Stellplatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 2, 4, 5, 7 Abs 1, 7a, 7b Abs 2 S.CampG | `partei_abstand_grenze`, `nur_eine_wohneinheit`, `kein_schutzdach_ueber_zelt`, `bewilligung_nur_mit_allem`

namespace AustrianLawLean.SbgCampG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 16 Abs 5: §§ 4 Abs 1 und 3, 7a und 7b in dieser Gliederung seit 1. Oktober 2022. -/
def seit2022 : Datum := ⟨2022, 10, 1⟩

/-- § 4 Abs 1 in der Fassung LGBl Nr 14/2024: seit 1. März 2024. -/
def seit2024 : Datum := ⟨2024, 3, 1⟩

/-- § 4 Abs 3 und § 2 Z 2 in der Fassung LGBl Nr 64/2026: seit 1. August 2026. -/
def seit2026 : Datum := ⟨2026, 8, 1⟩

/-! ## Unterlagen zum Ansuchen (§ 4 Abs 1) -/

/-- Die Unterlagen, die § 4 Abs 1 nennt. -/
inductive Unterlage where
  | lageplan
  | betriebsbeschreibung
  | gestaltungskonzept
  | mobilheimHarmonie
  | eigentumsnachweis
  | eigentuemerZustimmung
  | nachbarverzeichnis
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Welche Unterlagen sind anzuschließen? `eigentuemer`: der Antragsteller ist selbst Eigentümer der Grundstücke; `mobilheime`: es sollen Mobilheime aufgestellt werden. `stichtag` ist der Tag, an dem das Ansuchen eingebracht wird (anhängige Verfahren führen die bisherigen Vorschriften, § 16 Abs 11). `none` vor dem 1. März 2024 (ältere Fassungen nicht modelliert). -/
def unterlagen (stichtag : Datum) (eigentuemer mobilheime : Bool) : Option (List Unterlage) :=
  if Datum.lt stichtag seit2024 then none
  else some ([.lageplan, .betriebsbeschreibung, .gestaltungskonzept] ++ (if mobilheime then [.mobilheimHarmonie] else []) ++
    [if eigentuemer then .eigentumsnachweis else .eigentuemerZustimmung, .nachbarverzeichnis])

/-- § 4 Abs 1: bei physischer Vorlage zweifach, sonst elektronisch (Grundsatz). -/
def ausfertigungen (physisch : Bool) : Nat := if physisch then 2 else 1

/-- **Satz:** Wer nicht Eigentümer ist, braucht die Zustimmung statt des Nachweises; Mobilheime bringen eine Unterlage dazu. -/
theorem unterlagen_fremdgrund :
    unterlagen ⟨2026, 9, 1⟩ false true = some [.lageplan, .betriebsbeschreibung, .gestaltungskonzept, .mobilheimHarmonie, .eigentuemerZustimmung, .nachbarverzeichnis] ∧
      unterlagen ⟨2024, 3, 1⟩ true false = some [.lageplan, .betriebsbeschreibung, .gestaltungskonzept, .eigentumsnachweis, .nachbarverzeichnis] ∧
      unterlagen ⟨2024, 2, 29⟩ true false = none ∧
      ausfertigungen true = 2 ∧ ausfertigungen false = 1 := by
  decide

/-! ## Parteien und Verhandlung (§ 4 Abs 3 und 4) -/

/-- Die Rolle gegenüber dem Verfahren. -/
inductive Rolle where
  | antragsteller
  | standortgemeinde
  | landesumweltanwaltschaft
  | nachbareigentuemer
  | sonst
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Parteistellung. `abstandCm`: Abstand des Grundstücks von der Grenze des Campingplatzes, bei wesentlicher Änderung von der beantragten Änderung. ‚Bis 50 m‘ schließt 50 m ein. Die Landesumweltanwaltschaft war nach § 4 Abs 3 Z 4 alter Fassung Partei, seit 1. August 2026 nennt sie der Text nicht mehr. `stichtag` ist der Tag, an dem das Verfahren anhängig wird: am 1. August 2026 schon anhängige Verfahren führen das alte Recht (§ 16 Abs 11). `false` heißt nur ‚nicht nach § 4 Abs 3‘. `none` vor dem 1. Oktober 2022. -/
def istPartei (stichtag : Datum) (r : Rolle) (abstandCm : Nat) : Option Bool :=
  if Datum.lt stichtag seit2022 then none
  else some (match r with
    | .antragsteller | .standortgemeinde => true
    | .nachbareigentuemer => decide (abstandCm ≤ 5000)
    | .landesumweltanwaltschaft => Datum.lt stichtag seit2026
    | .sonst => false)

/-- **Satz (Grenze):** Ein Grundstück in genau 50 m Abstand gibt Parteistellung, eines einen Zentimeter weiter nicht. -/
theorem partei_abstand_grenze :
    istPartei ⟨2026, 9, 1⟩ .nachbareigentuemer 5000 = some true ∧ istPartei ⟨2026, 9, 1⟩ .nachbareigentuemer 5001 = some false ∧
      istPartei ⟨2026, 9, 1⟩ .standortgemeinde 100000 = some true ∧ istPartei ⟨2026, 9, 1⟩ .sonst 0 = some false ∧
      istPartei ⟨2022, 9, 30⟩ .nachbareigentuemer 100 = none ∧
      istPartei ⟨2026, 7, 31⟩ .landesumweltanwaltschaft 0 = some true ∧ istPartei ⟨2026, 8, 1⟩ .landesumweltanwaltschaft 0 = some false := by
  decide

/-- § 4 Abs 4: Eine mündliche Verhandlung ist anzuberaumen, wenn das Ansuchen nicht zurück- oder wegen offenkundiger Nichterfüllung abzuweisen ist. -/
def verhandlung (zurueckzuweisen offenkundigNichtErfuellt : Bool) : Bool := !zurueckzuweisen && !offenkundigNichtErfuellt

theorem verhandlung_faelle :
    verhandlung false false = true ∧ verhandlung true false = false ∧ verhandlung false true = false := by
  decide

/-! ## Bewilligung (§§ 5 und 7 Abs 1) -/

/-- Die Voraussetzungen des § 5 und des § 7 Abs 1 als einzeln beurteilte Merkmale. -/
structure Vorhaben where
  gewidmet : Bool
  verkehrsverbindung : Wertung
  abgrenzung : Wertung
  sanitaerAbwasser : Wertung
  kfzAbstellplaetzeGenuegen : Bool
  technisch : Wertung
  naturschutz : Wertung
  keineGefaehrdung : Wertung
  keineUnzumutbareBeeintraechtigung : Wertung
  rechtStehtNichtEntgegen : Wertung

/-- § 7 Abs 1: Ist die Bewilligung zu erteilen? Alle Anforderungen müssen erfüllt sein; steht eine fest nicht, ist es `nein`, sonst bei einer offenen Wertung `offen`. Nicht für Wohnmobil-Campingplätze (§ 12a Abs 1). -/
def bewilligungZuErteilen (v : Vorhaben) : Wertung :=
  let tat : Wertung := if v.gewidmet && v.kfzAbstellplaetzeGenuegen then .ja else .nein
  Wertung.und tat (Wertung.und v.verkehrsverbindung (Wertung.und v.abgrenzung (Wertung.und v.sanitaerAbwasser
    (Wertung.und v.technisch (Wertung.und v.naturschutz (Wertung.und v.keineGefaehrdung
      (Wertung.und v.keineUnzumutbareBeeintraechtigung v.rechtStehtNichtEntgegen)))))))

/-- Ein Vorhaben, bei dem alles erfüllt ist. -/
def musterVorhaben : Vorhaben :=
  ⟨true, .ja, .ja, .ja, true, .ja, .ja, .ja, .ja, .ja⟩

/-- **Satz:** Ohne Widmung oder ohne genügend Kfz-Abstellplätze wird nicht bewilligt, auch wenn alles andere offen ist. -/
theorem bewilligung_nur_mit_allem :
    bewilligungZuErteilen musterVorhaben = .ja ∧
      bewilligungZuErteilen { musterVorhaben with gewidmet := false, naturschutz := .offen } = .nein ∧
      bewilligungZuErteilen { musterVorhaben with kfzAbstellplaetzeGenuegen := false } = .nein ∧
      bewilligungZuErteilen { musterVorhaben with naturschutz := .offen } = .offen ∧
      bewilligungZuErteilen { musterVorhaben with sanitaerAbwasser := .nein } = .nein := by
  decide

/-! ## Objekte auf dem Stellplatz (§ 7a) -/

/-- Was auf einem Stellplatz steht, als Anzahlen. -/
structure Belegung where
  wohnmobile : Nat
  wohnwagen : Nat
  mobilheime : Nat
  zelte : Nat
  kraftfahrzeuge : Nat

/-- § 7a: Zulässig sind eines von Wohnmobil, Wohnwagen oder Mobilheim (Z 1), beliebig viele Zelte (Z 2) und ein Kraftfahrzeug (Z 5). Ob ein Wohnmobil auch das eine Kraftfahrzeug der Z 5 ist, sagt der Text nicht: Wohnmobil und Auto zusammen sind deshalb `offen`. Zubehör und bauliche Anlagen nach § 7b Abs 2 sind nicht gezählt. `none` vor dem 1. Oktober 2022 (alte Objekte: `SbgCampG.Uebergang`). Nicht für Wohnmobil-Campingplätze (§ 12a Abs 1 und 4). Wohnmobil und Wohnwagen ohne weiteres Kraftfahrzeug sind ebenso `offen` (das Wohnmobil könnte das Kraftfahrzeug sein). -/
def belegungZulaessig (stichtag : Datum) (b : Belegung) : Option Wertung :=
  if Datum.lt stichtag seit2022 then none
  else some (
    if 1 < b.wohnwagen + b.mobilheime || 1 < b.wohnmobile || 1 < b.kraftfahrzeuge then .nein
    else if b.wohnmobile = 1 && b.wohnwagen + b.mobilheime = 1 then (if b.kraftfahrzeuge = 0 then .offen else .nein)
    else if b.wohnmobile = 1 && b.kraftfahrzeuge = 1 then .offen
    else .ja)

/-- **Satz:** Ein Wohnwagen mit Auto und zwei Zelten ist zulässig; ein zweiter Wohnwagen oder ein zweites Auto nicht; ein Wohnmobil mit Auto oder mit einem Wohnwagen ist offen. -/
theorem nur_eine_wohneinheit :
    belegungZulaessig ⟨2026, 9, 1⟩ ⟨0, 1, 0, 2, 1⟩ = some .ja ∧ belegungZulaessig ⟨2026, 9, 1⟩ ⟨1, 1, 0, 0, 0⟩ = some .offen ∧ belegungZulaessig ⟨2026, 9, 1⟩ ⟨1, 1, 0, 0, 1⟩ = some .nein ∧
      belegungZulaessig ⟨2026, 9, 1⟩ ⟨0, 0, 2, 0, 0⟩ = some .nein ∧ belegungZulaessig ⟨2026, 9, 1⟩ ⟨0, 1, 0, 0, 2⟩ = some .nein ∧
      belegungZulaessig ⟨2026, 9, 1⟩ ⟨1, 0, 0, 0, 1⟩ = some .offen ∧ belegungZulaessig ⟨2026, 9, 1⟩ ⟨1, 0, 0, 0, 0⟩ = some .ja ∧
      belegungZulaessig ⟨2022, 9, 30⟩ ⟨2, 2, 0, 0, 0⟩ = none := by
  decide

/-! ## Bauliche Anlagen (§ 7b Abs 2) -/

/-- Art der festen baulichen Anlage. -/
inductive Anlage where
  | unterbauImVorzelt
  | schutzdach
  | anderes
  deriving DecidableEq, Repr

/-- Worüber bzw. wofür die Anlage dient. -/
inductive Einheit where
  | wohnmobil
  | wohnwagen
  | vorzelt
  | zelt
  deriving DecidableEq, Repr

/-- § 7b Abs 2: Ist die feste bauliche Anlage erlaubt? Nur Unterbauten innerhalb von Vorzelten im Eingangsbereich von Wohnmobilen und Wohnwagen oder Schutzdächer über Wohnmobilen, Wohnwagen und Vorzelten; in beiden Fällen ohne Fundament, leicht auf- und abbaubar und für den Winter notwendig. `e` ist die Unterkunft; beim Unterbau sagt `.vorzelt` allein nicht, zu welchem Fahrzeug das Vorzelt gehört (`offen`). `none` vor dem 1. Oktober 2022. -/
def anlageErlaubt (stichtag : Datum) (a : Anlage) (e : Einheit) (ohneFundament leichtAbbaubar : Bool) (winterNotwendig : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2022 then none
  else some (
    let art : Wertung := match a, e with
      | .unterbauImVorzelt, .wohnmobil | .unterbauImVorzelt, .wohnwagen => .ja
      | .unterbauImVorzelt, .vorzelt => .offen
      | .schutzdach, .wohnmobil | .schutzdach, .wohnwagen | .schutzdach, .vorzelt => .ja
      | _, _ => .nein
    Wertung.und art (Wertung.und (if ohneFundament && leichtAbbaubar then .ja else .nein) winterNotwendig))

/-- **Satz:** Über einem Zelt ist kein festes Schutzdach erlaubt, ein Fundament macht jede Anlage unzulässig, und über die Notwendigkeit im Winter entscheidet die Wertung. -/
theorem kein_schutzdach_ueber_zelt :
    anlageErlaubt ⟨2026, 9, 1⟩ .schutzdach .zelt true true .ja = some .nein ∧
      anlageErlaubt ⟨2026, 9, 1⟩ .schutzdach .wohnwagen false true .ja = some .nein ∧
      anlageErlaubt ⟨2026, 9, 1⟩ .schutzdach .wohnwagen true false .ja = some .nein ∧
      anlageErlaubt ⟨2026, 9, 1⟩ .schutzdach .wohnwagen true true .offen = some .offen ∧
      anlageErlaubt ⟨2026, 9, 1⟩ .unterbauImVorzelt .vorzelt true true .ja = some .offen ∧
      anlageErlaubt ⟨2026, 9, 1⟩ .anderes .wohnmobil true true .ja = some .nein ∧
      anlageErlaubt ⟨2026, 9, 1⟩ .unterbauImVorzelt .wohnmobil true true .ja = some .ja ∧
      anlageErlaubt ⟨2022, 9, 30⟩ .anderes .zelt true true .ja = none := by
  decide

/-! ## Ausnahmen vom Gesetz (§ 1 Abs 2) -/

/-- Anlass eines Campierens. -/
inductive Anlass where
  | organisiertVonSchuleErwachsenenbildungJugendwohlfahrt
  | biwakImHochalpinenGelaende
  | einsatzOderUebung
  | sonst
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Wird das Campieren vom Gesetz erfasst? Z 1 bis 3 nehmen aus; Z 3 meint Bundesheer, Feuerwehr, anerkannte Rettungsorganisationen und andere Katastrophenhilfsdienste. `none` vor dem 1. Juli 2013. -/
def gesetzErfasst (stichtag : Datum) (a : Anlass) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 7, 1⟩ then none
  else some (match a with | .sonst => true | _ => false)

theorem ausnahmen_vom_gesetz :
    gesetzErfasst ⟨2026, 9, 1⟩ .organisiertVonSchuleErwachsenenbildungJugendwohlfahrt = some false ∧
      gesetzErfasst ⟨2026, 9, 1⟩ .biwakImHochalpinenGelaende = some false ∧ gesetzErfasst ⟨2026, 9, 1⟩ .einsatzOderUebung = some false ∧
      gesetzErfasst ⟨2026, 9, 1⟩ .sonst = some true ∧ gesetzErfasst ⟨2013, 6, 30⟩ .sonst = none := by
  decide

end AustrianLawLean.SbgCampG.Bewilligung
