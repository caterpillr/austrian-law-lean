import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: hochwassergeschützte Gestaltung (§ 47)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 31. Dezember 2026 (Gesetzesnummer 20000726). § 47 (`LOO40015662`, seit
1. Jänner 2015, Anm. LGBl. Nr. 89/2014). Vorfassung `LOO40013737` (1. Juli 2013 bis 31. Dezember 2014): dort 20 cm statt 50 cm in Abs 4 Z 4
und Abs 5 Z 1 lit a, für Lagerräume nur die Ausführung ohne Austritt (keine Höhe). Vor dem 1. Juli 2013 ist jede Antwort `offen`.

Zitate (wörtlich):
* **§ 47 Abs 1:** „Neu-, Zu- und Umbauten von Gebäuden sind im 100-jährlichen Hochwasserabflussbereich sowie in der roten oder gelben
  Gefahrenzone im Sinn forst- oder wasserrechtlicher Vorschriften des Bundes hochwassergeschützt zu planen und auszuführen.“
* **§ 47 Abs 2 Z 2:** „den Neu-, Zu- und Umbau von Nebengebäuden mit einer bebauten Fläche bis 35 m², sofern sie nicht zur Tierhaltung
  oder zur Lagerung wassergefährdender Stoffe bestimmt sind.“
* **§ 47 Abs 4 Z 4:** „die Fußbodenoberkanten von Wohnräumen, Stallungen und Räumen mit wichtigen betrieblichen Einrichtungen
  mindestens 50 cm über dem Niveau des Hochwasserabflussbereichs (Abs. 1) liegen“.
* **§ 47 Abs 6:** „Abs. 5 gilt nicht für Bereiche, die auf Grund technischer Hochwasserschutzmaßnahmen mindestens vor 300-jährlichen
  Hochwässern geschützt sind.“

## Annahmen und Lesarten

1. Fußbodenoberkanten in cm über dem Niveau des Hochwasserabflussbereichs (negativ: darunter). Die Grenze ist „mindestens 50 cm“.
2. **Abs 4.** Die Liste ist „insbesondere“: Sind die aufgezählten Punkte erfüllt, ist damit nur gesagt, dass die genannten Mindestmaße
   eingehalten sind, nicht dass der Schutz ausreicht (Ergebnis `keinMangelErkennbar`, nie „ausreichend“). Fehlt das Maß bei Wohnräumen,
   ist es ein Mangel. Für die Z 1 bis 3 gibt es keine Zahl; sie sind nicht geprüft.
3. **Abs 2 Z 2** verlangt „bis 35 m²“ (35 m² noch erfasst) und dass das Nebengebäude weder zur Tierhaltung noch zur Lagerung
   wassergefährdender Stoffe bestimmt ist.
4. **Abs 5.** Er gilt für Bereiche, die wegen technischer Maßnahmen nicht mehr im 100-jährlichen Abflussbereich liegen, außer der Schutz
   reicht mindestens bis zum 300-jährlichen Hochwasser (Abs 6). Ob die rote oder gelbe Gefahrenzone gleich behandelt wird, sagt Abs 5
   nicht: Eine Lage in der Gefahrenzone zählt nach Abs 1.

## Geltungsbereich

Vorausgesetzt ist, dass für das Vorhaben auch die Oö. Bauordnung 1994 gilt (§ 1 Abs 3).

## Geltungsbeginn

§ 47 gilt in der geltenden Fassung seit 1. Jänner 2015, in der Vorfassung seit 1. Juli 2013 (§ 88 Abs 1). Sachverhalte vor dem 1. Juli
2013 bleiben nach dem Oö. BauTG 1994 (§ 88 Abs 2). Die Novelle *LGBl. Nr. 89/2014* trat am
1. Jänner 2015 in Kraft und enthält keine Übergangsregel für anhängige Verfahren.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach ‚Bautechnikgesetz Einfriedung‘ (VwGH: 19 Treffer, die zehn jüngsten gelesen) und ‚Bautechnikgesetz‘ (LVwG
Oberösterreich: 5 Treffer, alle gelesen) gesucht. Die Normensuche zu § 47 beim VwGH ergab keine Treffer (beim LVwG nicht abgefragt). Keine
Entscheidung ist im Modell verwertet.

## Befunde

* Ein Nebengebäude mit 35 m² braucht keinen Hochwasserschutz, eines mit 36 m² schon; ein kleines Nebengebäude zur Tierhaltung auch
  (`nebengebaeude_grenze`).
* Hinter einem Damm, der nur vor dem 200-jährlichen Hochwasser schützt, gilt Abs 5; ab dem 300-jährlichen nicht mehr
  (`schutzdamm_grenze`).
* Für Vorhaben aus 2013 und 2014 genügten 20 cm: dieselbe Fußbodenhöhe von 30 cm war damals kein Mangel, ab 2015 ist sie einer
  (`mindesthoehe_seit_2015`).

## Nicht modelliert

* § 53 Abs 1 Z 4 mit Abs 2 und Abs 3 Satz 1 (Ausnahmen der Baubehörde vom Niveau der Räume): jedes Ergebnis zu Lagerräumen und
  Wohnräumen gilt vorbehaltlich eines solchen Bescheids.
* § 53 Abs 3 Satz 2 (weitere Ausnahmen der Baubehörde im Einzelfall bei Änderungen an am 1. Juli 2013 bestehenden Anlagen):
  jedes `mangel` gilt vorbehaltlich eines solchen Bescheids.
* Abs 3 Satz 2 und 3 (Auflagen, Bedingungen, Bebauungsplan); Abs 4 Z 1 bis 3 (Abdichtung, Schutzeinrichtungen, Baustoffe) und Abs 5
  Z 2 (wasserbeständige Baustoffe) als Prüfung; ob eine Lage im Abflussbereich oder in der Gefahrenzone liegt (Eingabe).

## Stellen ohne Modell

@nicht-modelliert 20000726/p47/abs3: Begriff „ausreichender Hochwasserschutz“ und Sicherstellung durch Auflagen oder Bebauungsplan; die Maße stehen in Abs 4 und 5
@nicht-modelliert 20000726/p47/abs4/satz1: Einleitung der Aufzählung („insbesondere“); das Modell sagt deshalb nie „ausreichend“
@nicht-modelliert 20000726/p47/abs4/z1-3: Abdichtung, Schutzeinrichtungen und Baustoffe, ohne Zahl und ohne prüfbaren Maßstab
@nicht-modelliert 20000726/p47/abs4/s1: Fundstellenangabe
@nicht-modelliert 20000726/p47/abs5/z2: wasserbeständige Baustoffe, ohne Maßstab
@nicht-modelliert 20000726/p47/abs5/s1: Fundstellenangabe
-/

-- Modultabelle: Oö. BauTG § 47 (Hochwasserschutz bei Neu-, Zu- und Umbau, Ausnahmen, 50 cm Fußbodenhöhe, Schutzdämme) | `nebengebaeude_grenze`, `schutzdamm_grenze`, `wohnraum_genau`

namespace AustrianLawLean.OoeBauTG.Hochwasser

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn des Gesetzes (§ 88 Abs 1). -/
def beginn : Datum := ⟨2013, 7, 1⟩

/-- Beginn der Fassung mit 50 cm (LGBl. Nr. 89/2014). -/
def beginnFuenfzig : Datum := ⟨2015, 1, 1⟩

/-- Die Mindesthöhe der Fußbodenoberkante in cm über dem Niveau; `none` vor dem Gesetz. -/
def mindesthoeheCm (stichtag : Datum) : Option Int :=
  if stichtag.lt beginn then none else some (if stichtag.lt beginnFuenfzig then 20 else 50)

/-- Wo das Gebäude liegt. -/
inductive Lage where
  /-- Im 100-jährlichen Hochwasserabflussbereich oder in einer roten oder gelben Gefahrenzone. -/
  | hochwasserOderGefahrenzone
  /-- Nur noch wegen technischer Schutzmaßnahmen nicht mehr im 100-jährlichen Abflussbereich; `schutzJaehrlichkeit`: gegen welches
      Hochwasser die Maßnahmen mindestens schützen. -/
  | hinterSchutz (schutzJaehrlichkeit : Nat)
  /-- Außerhalb. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- Das Gebäude oder der Umbau. -/
structure Bauwerk where
  /-- Neu-, Zu- oder Umbau. -/
  neuZuOderUmbau : Bool
  /-- Muss aus seiner Funktion heraus an diesem Standort stehen (Abs 2 Z 1: Schifffahrtseinrichtung, Pumpengebäude, Lagerhalle …). -/
  standortgebunden : Wertung
  /-- Nebengebäude. -/
  nebengebaeude : Bool
  /-- Bebaute Fläche in m². -/
  bebauteQm : Nat
  /-- Zur Tierhaltung bestimmt. -/
  tierhaltung : Bool
  /-- Zur Lagerung wassergefährdender Stoffe bestimmt. -/
  wassergefaehrdend : Bool
  deriving DecidableEq, Repr

/-- Antwort, ob hochwassergeschützt geplant werden muss. -/
inductive Pflicht where
  /-- Nach Abs 1 (Abs 3, 4). -/
  | nachAbs1
  /-- Nach Abs 5 sinngemäß. -/
  | nachAbs5
  /-- Dieser Paragraph verlangt es nicht. -/
  | keine
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ausnahme nach Abs 2: `ja`, wenn sie greift.
    @key 20000726/p47/abs2 -/
def ausgenommen (b : Bauwerk) : Wertung :=
  Wertung.oder b.standortgebunden
    (Wertung.ofBool (b.nebengebaeude && decide (b.bebauteQm ≤ 35) && !b.tierhaltung && !b.wassergefaehrdend))

/-- Welche Pflicht trifft das Vorhaben (Abs 1, 2, 5, 6)? Ein Schutz bis zum 300-jährlichen Hochwasser nimmt Abs 5 weg.
    @key 20000726/p47/abs1
    @key 20000726/p47/abs5/satz1-2
    @key 20000726/p47/abs6 -/
def pflicht (stichtag : Datum) (lage : Lage) (b : Bauwerk) : Pflicht :=
  if stichtag.lt beginn then .offen
  else if !b.neuZuOderUmbau then .keine
  else
    let ziel : Pflicht := match lage with
      | .hochwasserOderGefahrenzone => .nachAbs1
      | .hinterSchutz j => if j < 300 then .nachAbs5 else .keine
      | .ausserhalb => .keine
    if ziel = .keine then .keine
    else match ausgenommen b, ziel with
      | .nein, z => z
      -- Abs 5 nennt „Abs. 1 bis 3 sinngemäß“, die Ausnahme des Abs 2 gilt also mit.
      | .ja, _ => .keine
      | .offen, _ => .offen

/-- Befund aus den Fußbodenhöhen. -/
inductive Hoehe where
  /-- Die geprüfte Höhe wird nicht erreicht und auch keine zugelassene Ersatzmaßnahme liegt vor. -/
  | mangel
  /-- Kein Mangel in den geprüften Zahlen; die übrigen Anforderungen sind nicht geprüft. -/
  | keinMangelErkennbar
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Wohnräume, Stallungen und Räume mit wichtigen betrieblichen Einrichtungen in Lage nach Abs 1 (Abs 4 Z 4): mindestens 50 cm (bis
    2014: 20 cm) über dem Niveau.
    @key 20000726/p47/abs4/z4 -/
def fussbodenNachAbs1 (stichtag : Datum) (ueberNiveauCm : Int) : Hoehe :=
  match mindesthoeheCm stichtag with
  | none => .offen
  | some m => if m ≤ ueberNiveauCm then .keinMangelErkennbar else .mangel

/-- Lagerraum für wassergefährdende Stoffe (Abs 4 Z 5 und Abs 5 Z 3): 50 cm über dem Niveau oder so ausgeführt, dass kein Stoff
    austritt; bis 2014 zählte nur die Ausführung.
    @key 20000726/p47/abs4/z5
    @key 20000726/p47/abs5/z3 -/
def lagerraum (stichtag : Datum) (ueberNiveauCm : Int) (austrittVerhindert : Wertung) : Hoehe :=
  if stichtag.lt beginn then .offen
  else if !stichtag.lt beginnFuenfzig && decide (50 ≤ ueberNiveauCm) then .keinMangelErkennbar
  else match austrittVerhindert with
    | .ja => .keinMangelErkennbar
    | .nein => .mangel
    | .offen => .offen

/-- Wohnräume hinter einem Schutz (Abs 5 Z 1): Mindesthöhe über dem ursprünglichen Niveau, oder Wände, Böden und Öffnungen
    abgedichtet.
    @key 20000726/p47/abs5/z1 -/
def wohnraumNachAbs5 (stichtag : Datum) (ueberUrsprungCm : Int) (abgedichtetUndBereit : Wertung) : Hoehe :=
  match mindesthoeheCm stichtag with
  | none => .offen
  | some m =>
    if m ≤ ueberUrsprungCm then .keinMangelErkennbar
    else match abgedichtetUndBereit with
      | .ja => .keinMangelErkennbar
      | .nein => .mangel
      | .offen => .offen

/-! ## Sätze und Beispiele -/

/-- Beispiel-Nebengebäude. -/
def musterSchuppen : Bauwerk :=
  { neuZuOderUmbau := true, standortgebunden := .nein, nebengebaeude := true, bebauteQm := 35, tierhaltung := false,
    wassergefaehrdend := false }

/-- Befund: Ein Nebengebäude bis 35 m² ohne Tiere und Gefahrstoffe ist ausgenommen; ein m² mehr, Tiere oder Gefahrstoffe nicht. -/
theorem nebengebaeude_grenze :
    pflicht ⟨2026, 1, 1⟩ .hochwasserOderGefahrenzone musterSchuppen = .keine ∧
    pflicht ⟨2026, 1, 1⟩ .hochwasserOderGefahrenzone { musterSchuppen with bebauteQm := 36 } = .nachAbs1 ∧
    pflicht ⟨2026, 1, 1⟩ .hochwasserOderGefahrenzone { musterSchuppen with tierhaltung := true } = .nachAbs1 ∧
    pflicht ⟨2026, 1, 1⟩ .hochwasserOderGefahrenzone { musterSchuppen with wassergefaehrdend := true } = .nachAbs1 ∧
    pflicht ⟨2026, 1, 1⟩ .ausserhalb { musterSchuppen with bebauteQm := 36 } = .keine ∧
    pflicht ⟨2026, 1, 1⟩ .hochwasserOderGefahrenzone { musterSchuppen with neuZuOderUmbau := false } = .keine ∧
    pflicht ⟨2026, 1, 1⟩ .hochwasserOderGefahrenzone { musterSchuppen with bebauteQm := 36, standortgebunden := .offen } = .offen ∧
    pflicht ⟨2013, 6, 30⟩ .hochwasserOderGefahrenzone musterSchuppen = .offen := by decide

/-- Befund: Der technische Schutz nimmt Abs 5 erst ab dem 300-jährlichen Hochwasser weg. -/
theorem schutzdamm_grenze :
    pflicht ⟨2026, 1, 1⟩ (.hinterSchutz 299) { musterSchuppen with bebauteQm := 36 } = .nachAbs5 ∧
    pflicht ⟨2026, 1, 1⟩ (.hinterSchutz 300) { musterSchuppen with bebauteQm := 36 } = .keine ∧
    pflicht ⟨2026, 1, 1⟩ (.hinterSchutz 100) musterSchuppen = .keine := by decide

/-- Ab 2015 sind die 50 cm genau: ab 50 kein Mangel in dieser Zahl, darunter Mangel. -/
theorem wohnraum_genau (s : Datum) (h : mindesthoeheCm s = some 50) (x : Int) : fussbodenNachAbs1 s x = .mangel ↔ x < 50 := by
  unfold fussbodenNachAbs1
  rw [h]
  dsimp only
  split <;> simp <;> omega

/-- Befund: 30 cm waren 2014 genug, seit 2015 sind sie ein Mangel. -/
theorem mindesthoehe_seit_2015 :
    fussbodenNachAbs1 ⟨2014, 12, 31⟩ 30 = .keinMangelErkennbar ∧ fussbodenNachAbs1 ⟨2015, 1, 1⟩ 30 = .mangel ∧
    fussbodenNachAbs1 ⟨2014, 12, 31⟩ 19 = .mangel ∧ fussbodenNachAbs1 ⟨2014, 12, 31⟩ 20 = .keinMangelErkennbar ∧
    fussbodenNachAbs1 ⟨2013, 6, 30⟩ 90 = .offen := by decide

example : fussbodenNachAbs1 ⟨2026, 1, 1⟩ 49 = .mangel :=
  (wohnraum_genau _ (by decide) 49).2 (by decide)

example : lagerraum ⟨2026, 1, 1⟩ 50 .nein = .keinMangelErkennbar ∧ lagerraum ⟨2026, 1, 1⟩ 49 .nein = .mangel ∧
    lagerraum ⟨2014, 6, 1⟩ 80 .nein = .mangel ∧ lagerraum ⟨2026, 1, 1⟩ 49 .ja = .keinMangelErkennbar ∧
    lagerraum ⟨2026, 1, 1⟩ 49 .offen = .offen ∧ lagerraum ⟨2013, 6, 30⟩ 90 .ja = .offen ∧
    wohnraumNachAbs5 ⟨2026, 1, 1⟩ 50 .nein = .keinMangelErkennbar ∧ wohnraumNachAbs5 ⟨2026, 1, 1⟩ 0 .ja = .keinMangelErkennbar ∧
    wohnraumNachAbs5 ⟨2026, 1, 1⟩ 0 .nein = .mangel ∧ wohnraumNachAbs5 ⟨2026, 1, 1⟩ 0 .offen = .offen ∧
    wohnraumNachAbs5 ⟨2013, 6, 30⟩ 90 .ja = .offen := by decide

end AustrianLawLean.OoeBauTG.Hochwasser
