import AustrianLawLean.ASGG.Zustaendigkeit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wo klage ich mit Wohnsitz im Ausland gegen den Bescheid der Sozialversicherung? (§ 7 Abs 2 bis 4 ASGG)

Fassung: RIS, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 7 (`NOR40119934`) gilt ab 1. August 2010 bis 31. Dezember 2026, § 7 (`NOR40279872`) ab 1. Jänner 2027 (BGBl. I Nr. 70/2026); die Rechtzeitigkeit der Geltendmachung nach § 38 Abs 3 rechnet `ASGG.Zustaendigkeitsmangel37.geltendmachung38`. Der Unterschied liegt in Abs 2 Z 4.

**Befund** (`asgg_ab2027_klagenfurt`): Für Versicherte in Bosnien und Herzegowina, Nordmazedonien, Kroatien oder Slowenien wird für Klagen ab 2027 das Landesgericht Klagenfurt zuständig statt des Landesgerichts für Zivilrechtssachen Graz.

Zitate:
* § 7 Abs 2 ASGG: „Hat der Versicherte keinen Wohnsitz oder gewöhnlichen Aufenthalt im Inland, so sind in nachstehender Reihenfolge nur folgende Gerichte örtlich zuständig: Bei einem Wohnsitz oder gewöhnlichen Aufenthalt des Versicherten“
  * Z 1: „in der Bundesrepublik Deutschland das Landesgericht Innsbruck sowie nach der Wahl des Versicherten auch die Landesgerichte Feldkirch, Linz und Salzburg,“
  * Z 2: „in Liechtenstein oder der Schweiz das Landesgericht Feldkirch,“
  * Z 3: „in Italien das Landesgericht Innsbruck sowie nach der Wahl des Versicherten auch das Landesgericht Klagenfurt,“
  * Z 4 bis 2026: „in Bosnien-Herzegowina, der Ehemaligen jugoslawischen Republik Mazedonien, Kroatien oder Slowenien das Landesgericht für Zivilrechtssachen Graz oder“
  * Z 5: „in einem anderen Land oder bei Fehlen eines Wohnsitzes oder gewöhnlichen Aufenthalts das Gericht, in dessen Sprengel der Sitz des Beklagten liegt.“
* § 7 Abs 2 Z 4 ASGG ab 2027 (`NOR40279872`): „in Bosnien und Herzegowina, Nordmazedonien, Kroatien oder Slowenien das Landesgericht Klagenfurt oder“
* § 7 Abs 3 ASGG: „Verlegt der Versicherte während des Verfahrens, jedoch vor Schluß der mündlichen Streitverhandlung erster Instanz seinen Wohnsitz (gewöhnlichen Aufenthalt), sodaß nach den Abs. 1 oder 2 ein anderes als das angerufene Gericht zuständig wäre, so geht, wenn der Versicherte dies geltend macht (§ 38 Abs. 3), die Zuständigkeit auf das Gericht des neuen Wohnsitzes (gewöhnlichen Aufenthalts) über.“
* § 7 Abs 4 Satz 2 ASGG: „Für die im § 65 Abs. 1 Z 7 genannten Rechtsstreitigkeiten ist nur das Gericht zuständig, in dessen Sprengel sich der Sitz des Gerichtes erster Instanz befindet, das über die Eröffnung des Insolvenzverfahrens oder in einer Angelegenheit nach dem § 1 Abs. 1 Z 1 bis 6 des Insolvenz-Entgeltsicherungsgesetzes (IESG), einen Beschluß gefaßt oder ein Urteil nach dem § 1a Abs. 1 IESG erlassen hat; hat ein ausländisches Gericht eine dieser Entscheidungen getroffen, die auf Grund von völkerrechtlichen Verträgen im Inland anerkannt wird, ist nur das Arbeits- und Sozialgericht Wien zuständig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Stichtag:** Gerechnet wird nach dem Tag der Klage. § 98 Abs 34 ASGG nennt nur das Inkrafttreten am 1. Jänner 2027, keine Übergangsregel; bei anhängigen Klagen bleibt nach § 29 JN (`JN.Zustaendigkeitsdauer`) das einmal zuständige Gericht zuständig. Dass das auch bei einer Gesetzesänderung so ist, ist Lesart.
* **Mehrere Wohnsitze im Ausland:** ‚in nachstehender Reihenfolge‘ wird als Vorrang der früheren Ziffer gelesen (`asgg_reihenfolge`). Die Gegenlesart, die alle zutreffenden Gerichte zur Wahl stellt, ist nicht gerechnet.

## Rechtsprechung

OGH-Rechtssätze zu `ASGG §7`, abgefragt am 28. Dezember 2026 (3 Treffer). VwGH und VfGH nicht abgefragt.
* OGH **RS0065225** (`ECLI:AT:OGH0002:1995:RS0065225`, 10Nds1/95; 2024-10-29): »Der Zweck der durch die ASGGNov 1994 (BGBl 1994/624) geschaffenen Zuständigkeitsregelung des § 7 Abs 2 Z 4 ASGG war, vor allem im Interesse des Versicherten die Zufahrtswege und damit auch die Zureisekosten zu verkürzen beziehungsweise zu senken (1654 BlgNR 18 GP, 13).« Betrifft die Fassung mit Graz.
* OGH **RS0046279** (`ECLI:AT:OGH0002:1994:RS0046279`, 10Nds2/94; 10Nc35/26t; 2026-09-17): »Die Zuständigkeitsnorm des § 7 ASGG steht einer Delegierung nicht entgegen: sie schließt zwar die Gerichtsstände der JN aus, lässt aber § 31 JN unberührt.« Die Delegierung ist nicht modelliert.
* OGH **RS0085478** (`ECLI:AT:OGH0002:1989:RS0085478`, 10ObS305/89; 10ObS76/26p; 2026-08-25): zu den Merkmalen von Wohnsitz und gewöhnlichem Aufenthalt (§ 66 JN); sie sind hier Eingaben.

## Nicht modelliert

Die Orte nach Abs 1 und Abs 4 Satz 1 rechnet `ASGG.Zustaendigkeit`. Die Materialien zu BGBl. I Nr. 70/2026 sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 2 bis 4 ASGG: Sozialrechtsklage mit Wohnsitz im Ausland, Umzug im Verfahren; OGH RS0065225 | `asgg_deutschland_wahl`, `asgg_ab2027_klagenfurt`, `asgg_umzug_nur_auf_antrag`

namespace AustrianLawLean.ASGG.Wohnsitzausland7

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ASGG.Zustaendigkeit (Sozialsache Orte massgebend)

/-- Die Länder, die § 7 Abs 2 unterscheidet. -/
inductive Land where
  | deutschland
  | liechtenstein
  | schweiz
  | italien
  | bosnienHerzegowina
  | nordmazedonien
  | kroatien
  | slowenien
  | anderes
  deriving DecidableEq, Repr

/-- Die Gerichte, die § 7 Abs 2 nennt. -/
inductive Gericht where
  | lgInnsbruck
  | lgFeldkirch
  | lgLinz
  | lgSalzburg
  | lgKlagenfurt
  | lgzrsGraz
  | sitzDesBeklagten
  deriving DecidableEq, Repr

/-- Die Ziffer des Abs 2, unter die ein Land fällt. -/
def ziffer : Land → Nat
  | .deutschland => 1
  | .liechtenstein | .schweiz => 2
  | .italien => 3
  | .bosnienHerzegowina | .nordmazedonien | .kroatien | .slowenien => 4
  | .anderes => 5

/-- Die erste zutreffende Ziffer bei den Wohnsitzen oder gewöhnlichen Aufenthalten im Ausland; ohne einen solchen gilt Z 5. -/
def ersteZiffer (laender : List Land) : Nat :=
  laender.foldl (fun z l => min z (ziffer l)) 5

/-- Ein anderes Land steht in Z 5, ebenso der Fall ohne Wohnsitz und gewöhnlichen Aufenthalt. -/
theorem asgg_ziffer_fuenf : ziffer .anderes = 5 ∧ ersteZiffer [] = 5 := by decide

/-- Seit wann die erste gelesene Fassung gilt. -/
def aelteste : Datum := ⟨2010, 8, 1⟩

/-- Ab wann die Z 4 das Landesgericht Klagenfurt nennt. -/
def stichtagKlagenfurt : Datum := ⟨2027, 1, 1⟩

/-- § 7 Abs 2: das Pflichtgericht und die Gerichte, die die versicherte Person stattdessen wählen kann, nach der Ziffer. -/
def gerichteNachZiffer (klage : Datum) : Nat → Gericht × List Gericht
  | 1 => (.lgInnsbruck, [.lgFeldkirch, .lgLinz, .lgSalzburg])
  | 2 => (.lgFeldkirch, [])
  | 3 => (.lgInnsbruck, [.lgKlagenfurt])
  | 4 => (if Datum.le stichtagKlagenfurt klage then .lgKlagenfurt else .lgzrsGraz, [])
  | _ => (.sitzDesBeklagten, [])

/-- § 7 Abs 2: die Gerichte bei Wohnsitz und gewöhnlichem Aufenthalt nur im Ausland. `none` vor dem ältesten gelesenen Stand.
    @key 10000813/p7/abs2
    @key 10000813/p7@NOR40279872/abs2 -/
def gerichte (klage : Datum) (ausland : List Land) : Option (Gericht × List Gericht) :=
  if Datum.lt klage aelteste then none else some (gerichteNachZiffer klage (ersteZiffer ausland))

/-- Ob das Gericht nach § 7 Abs 2 zuständig ist. -/
def auslandZustaendig (klage : Datum) (ausland : List Land) (g : Gericht) : Option Bool :=
  (gerichte klage ausland).map fun p => p.1 == g || p.2.contains g

/-- **Deutschland:** Innsbruck, nach Wahl auch Feldkirch, Linz oder Salzburg, sonst keines. -/
theorem asgg_deutschland_wahl :
    [Gericht.lgInnsbruck, .lgFeldkirch, .lgLinz, .lgSalzburg, .lgKlagenfurt, .lgzrsGraz, .sitzDesBeklagten].map
      (auslandZustaendig ⟨2026, 12, 28⟩ [.deutschland]) =
      [some true, some true, some true, some true, some false, some false, some false] := by
  decide

/-- Die übrigen Ziffern: Schweiz und Liechtenstein Feldkirch, Italien Innsbruck oder Klagenfurt, sonst der Sitz des Beklagten; auch
    ohne jeden Wohnsitz. -/
theorem asgg_uebrige_laender :
    gerichte ⟨2026, 12, 28⟩ [.schweiz] = some (.lgFeldkirch, []) ∧
    gerichte ⟨2026, 12, 28⟩ [.liechtenstein] = some (.lgFeldkirch, []) ∧
    gerichte ⟨2026, 12, 28⟩ [.italien] = some (.lgInnsbruck, [.lgKlagenfurt]) ∧
    gerichte ⟨2026, 12, 28⟩ [.anderes] = some (.sitzDesBeklagten, []) ∧
    gerichte ⟨2026, 12, 28⟩ [] = some (.sitzDesBeklagten, []) := by
  decide

/-- **Z 4 wechselt am 1. Jänner 2027** von Graz nach Klagenfurt, für jedes der vier Länder; an beiden Randtagen geprüft. -/
theorem asgg_ab2027_klagenfurt :
    [Land.bosnienHerzegowina, .nordmazedonien, .kroatien, .slowenien].map
      (fun l => (gerichte ⟨2026, 12, 31⟩ [l], gerichte ⟨2027, 1, 1⟩ [l])) =
      List.replicate 4 (some (.lgzrsGraz, []), some (.lgKlagenfurt, [])) := by
  decide

/-- Vor dem 1. August 2010 (ältester gelesener Stand) sagt das Modell nichts. -/
theorem asgg_vor_2010 : gerichte ⟨2010, 7, 31⟩ [.deutschland] = none ∧ (gerichte ⟨2010, 8, 1⟩ [.deutschland]).isSome = true := by
  decide

/-- Lesart ‚in nachstehender Reihenfolge‘: Wer in Slowenien und in Deutschland wohnt, hat die Gerichte der Z 1 und nicht Graz. -/
theorem asgg_reihenfolge :
    gerichte ⟨2026, 12, 28⟩ [.slowenien, .deutschland] = some (.lgInnsbruck, [.lgFeldkirch, .lgLinz, .lgSalzburg]) ∧
    gerichte ⟨2026, 12, 28⟩ [.anderes, .italien] = some (.lgInnsbruck, [.lgKlagenfurt]) := by
  decide

/-- Wo geklagt wird: in den Sprengeln des Inlands, bei den in Abs 2 genannten Gerichten oder beim Arbeits- und Sozialgericht Wien. -/
inductive Ort where
  | sprengel (s : List Nat)
  | ausland (g : Gericht × List Gericht)
  | asgWien
  deriving DecidableEq, Repr

/-- § 7 Abs 1, 2 und 4: Leistungssachen nach Abs 1 oder 2; Ersatz der Sozialhilfe nach dem Sitz des Klägers; Insolvenz-Entgelt nach
    dem Sitz des Insolvenzgerichts, bei anerkannter Entscheidung eines ausländischen Gerichts das Arbeits- und Sozialgericht Wien.
    `none`: nicht geregelt oder offen.
    @key 10000813/p7/abs4/satz2 -/
def oertlich (s : Sozialsache) (klage : Datum) (o : Orte) (ausland : List Land) (auslandsentscheidungAnerkannt : Wertung) : Option Ort :=
  if !(massgebend s o).isEmpty then
    if s == .insolvenzEntgelt && auslandsentscheidungAnerkannt != .nein then none else some (.sprengel (massgebend s o))
  else match s with
    | .leistung => (gerichte klage ausland).map Ort.ausland
    | .sozialhilfeErsatz => none
    | .insolvenzEntgelt => if auslandsentscheidungAnerkannt = .ja then some .asgWien else none

/-- Die Fälle: Inland geht vor; ohne Wohnsitz im Inland gilt Abs 2; beim Insolvenz-Entgelt führt nur eine anerkannte ausländische
    Entscheidung nach Wien, eine offene nirgends. -/
theorem asgg_oertlich_faelle :
    oertlich .leistung ⟨2026, 12, 28⟩ ⟨[1], [], []⟩ [.deutschland] .nein = some (.sprengel [1]) ∧
    oertlich .leistung ⟨2026, 12, 28⟩ ⟨[], [], []⟩ [.schweiz] .nein = some (.ausland (.lgFeldkirch, [])) ∧
    oertlich .sozialhilfeErsatz ⟨2026, 12, 28⟩ ⟨[], [2], []⟩ [] .nein = some (.sprengel [2]) ∧
    oertlich .sozialhilfeErsatz ⟨2026, 12, 28⟩ ⟨[], [], []⟩ [] .nein = none ∧
    oertlich .insolvenzEntgelt ⟨2026, 12, 28⟩ ⟨[], [], []⟩ [] .ja = some .asgWien ∧
    oertlich .insolvenzEntgelt ⟨2026, 12, 28⟩ ⟨[], [], []⟩ [] .nein = none ∧
    oertlich .insolvenzEntgelt ⟨2026, 12, 28⟩ ⟨[], [], []⟩ [] .offen = none ∧
    oertlich .insolvenzEntgelt ⟨2026, 12, 28⟩ ⟨[], [], [3]⟩ [] .nein = some (.sprengel [3]) ∧
    oertlich .insolvenzEntgelt ⟨2026, 12, 28⟩ ⟨[], [], [3]⟩ [] .ja = none := by
  decide

/-- Wie die versicherte Person den Umzug geltend gemacht hat (§ 38 Abs 3). -/
inductive Geltendmachung where
  | nicht
  /-- unverzüglich, spätestens am Beginn der nächsten Tagsatzung -/
  | rechtzeitig
  | verspaetet
  deriving DecidableEq, Repr

/-- § 7 Abs 3: ob die Zuständigkeit auf das Gericht des neuen Wohnsitzes übergeht. Abs 3 nennt nur die Abs 1 und 2, also nur
    Leistungssachen.
    @key 10000813/p7/abs3 -/
def zustaendigkeitGehtUeber (s : Sozialsache) (umzugVorSchlussDerVerhandlung anderesGerichtZustaendig : Bool) (g : Geltendmachung) : Bool :=
  s == .leistung && umzugVorSchlussDerVerhandlung && anderesGerichtZustaendig && g == .rechtzeitig

/-- **Umzug allein genügt nicht:** Die Zuständigkeit geht nur über, wenn der Umzug vor Schluss der mündlichen Verhandlung liegt, ein
    anderes Gericht zuständig wäre und die versicherte Person es rechtzeitig geltend macht. -/
theorem asgg_umzug_nur_auf_antrag :
    zustaendigkeitGehtUeber .leistung true true .rechtzeitig = true ∧
    zustaendigkeitGehtUeber .leistung true true .nicht = false ∧
    zustaendigkeitGehtUeber .leistung true true .verspaetet = false ∧
    zustaendigkeitGehtUeber .leistung false true .rechtzeitig = false ∧
    zustaendigkeitGehtUeber .leistung true false .rechtzeitig = false ∧
    zustaendigkeitGehtUeber .insolvenzEntgelt true true .rechtzeitig = false ∧
    zustaendigkeitGehtUeber .sozialhilfeErsatz true true .rechtzeitig = false := by
  decide

end AustrianLawLean.ASGG.Wohnsitzausland7
