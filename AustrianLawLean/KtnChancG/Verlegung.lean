import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# K-ChG: Verlegung des Hauptwohnsitzes in ein anderes Bundesland (§ 5 Abs 8, 9, 11 und 13)

Keine Rechtsauskunft. Siehe README.

Kärntner Chancengleichheitsgesetz (K-ChG, Gesetzesnummer 20000218), § 5 (`LKT40018031`). § 5 Abs 8: Die Leistung läuft weiter, wenn die
Verlegung durch die Leistung bedingt ist; Abs 9: geschützte Arbeit auf einem Einzelarbeitsplatz, „nur dann“ und
„höchstens weitere sechs Monate“; Abs 11: sonst bis zum Ende des Monats der Verlegung, „sofern das andere Land erst ab
diesem Zeitpunkt vergleichbare Leistungen gewährt“; Abs 13: die Regeln gelten nur, soweit Gegenseitigkeit besteht.

## Geltungsbeginn

Die Fassung ist die des RIS-Abrufs vom 29. 12. 2026; sie gilt seit 1. 5. 2023 (RIS-Index; davor andere Fassung, nicht
verglichen). Die Funktion gibt `none` aus, wenn der Stichtag
oder der Tag der Verlegung vor `fassungAb` (1. 5. 2023) liegt: ‚nicht geprüft‘, nie ‚nein‘.

## Zählweise (Lesarten)

* ‚Sechs Monate‘ ab dem Tag der Verlegung: letzter Tag ist der nach der Zahl entsprechende Tag des sechsten Folgemonats
  (§ 902 Abs 2 ABGB, `Datum.plusMonate`). Gegenlesart: Vortag dieses Tages. Das Gesetz sagt nicht, ob der Tag der
  Verlegung mitzählt.
* ‚Diesem Zeitpunkt‘ in Abs 11 ist das Ende des Monats (Spiegelbild zu Abs 12, ‚erst nach Ablauf des Monats‘). Beginnt
  das andere Land nach dem letzten Tag des Monats, endet die Leistung an diesem Tag; beginnt es früher, sagt der Wortlaut
  nichts (`offen`).
* Die Grenze „höchstens“ in Abs 9 ist eine Obergrenze: Beginnt das andere Land früher, ist das Ende `offen`.

## Befunde

* **Einzelarbeitsplatz: höchstens sechs Monate nach dem Wegzug**, und nur, wenn das andere Land erst danach leistet.
* **Gegenseitigkeit ist Voraussetzung der Sonderregeln.** Fehlt sie, gelten sie nicht (`wegzug_ohne_gegenseitigkeit`).

## Nicht modelliert

* § 5 Abs 10 und 12 (Zuzug nach Kärnten).
* Der Begriff ‚Aufenthalt‘ (§ 5 Abs 7) ist Tatsache der Eingabe.

-/

-- Modultabelle: § 5 Abs 8, 9, 11, 13 K-ChG: Leistung nach Verlegung aus Kärnten | `wegzug_ohne_gegenseitigkeit`

namespace AustrianLawLean.KtnChancG.Verlegung

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 5 (RIS-Index). -/
def fassungAb : Datum := ⟨2023, 5, 1⟩

/-- Der letzte Kalendertag des Monats von `d` (K-ChG § 5 Abs 11). -/
def monatsEnde (d : Datum) : Datum :=
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Was nach einem Wegzug mit der Leistung geschieht. -/
inductive Ausgang where
  /-- Die Leistung läuft unverändert weiter (§ 5 Abs 8). -/
  | weiter
  /-- Die Leistung läuft bis einschließlich dem genannten Tag. -/
  | bisTag (letzter : Datum)
  /-- Keine Leistung aus diesem Gesetz nach dem Tag der Verlegung: die Hauptwohnsitz-Regel greift, und kein
      Sonderfall erlaubt die Fortsetzung. -/
  | keine
  /-- Der Wortlaut entscheidet den Fall nicht eindeutig (siehe Kopf, Zählweise). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen eines Wegzugs. Die Tatsachen (`tag`, `anderesLandAb`, `einzelarbeitsplatz`) sind
    Pflichtfelder: ohne Angabe gibt es kein Ergebnis. -/
structure Wegzug where
  /-- Tag, an dem der Hauptwohnsitz verlegt wird. -/
  tag : Datum
  /-- Tatsache: Tag, ab dem das andere Land vergleichbare Leistungen gewährt; `none`, wenn unbekannt. -/
  anderesLandAb : Option Datum
  /-- Tatsache: Hilfe durch geschützte Arbeit auf einem Einzelarbeitsplatz. -/
  einzelarbeitsplatz : Bool
  /-- Wertung: die Verlegung ist durch die Leistung bedingt (§ 5 Abs 8). -/
  durchLeistungBedingt : Wertung.Wertung
  /-- Wertung: Gegenseitigkeit mit dem anderen Land (§ 5 Abs 13). -/
  gegenseitigkeit : Wertung.Wertung
  deriving Repr

/-- Die Fortsetzung bei bestehender Gegenseitigkeit (§ 5 Abs 8, 9 und 11).
    @key 20000218/p5/abs8
    @key 20000218/p5/abs9
    @key 20000218/p5/abs11 -/
def fortsetzung (v : Wegzug) : Ausgang :=
  match v.durchLeistungBedingt with
  | .offen => .offen
  | .ja =>
      -- Abs 8 („auch dann“) und Abs 9 (Einzelarbeitsplatz) zugleich: der Wortlaut sagt nicht, welcher vorgeht.
      if v.einzelarbeitsplatz then .offen else .weiter
  | .nein =>
      match v.anderesLandAb with
      | none => .offen
      | some ab =>
          if v.einzelarbeitsplatz then
            -- Abs 9: „nur dann … höchstens weitere sechs Monate“, wenn das andere Land erst danach gewährt.
            if Datum.lt v.tag ab then
              if Datum.lt (Datum.plusMonate v.tag 6) ab then .bisTag (Datum.plusMonate v.tag 6)
              else .offen
            else if Datum.lt ab v.tag then .keine
            else .offen
          else
            -- Abs 11: ‚sofern das andere Land erst ab diesem Zeitpunkt (Monatsende) gewährt‘.
            if Datum.lt (monatsEnde v.tag) ab then .bisTag (monatsEnde v.tag) else .offen

/-- Die Fortsetzung nach dem Wegzug (§ 5 Abs 8, 9, 11, 13). Gilt die Fassung am Stichtag oder am Tag der Verlegung
    nicht, ist das Ergebnis `none`. Ist die Gegenseitigkeit offen, steht ‚keine‘ trotzdem fest, wenn die Sonderregeln
    auch mit Gegenseitigkeit nichts gäben.
    @key 20000218/p5/abs13 -/
def wegzug (stichtag : Datum) (v : Wegzug) : Option Ausgang :=
  if Datum.lt stichtag fassungAb || Datum.lt v.tag fassungAb then none
  else match v.gegenseitigkeit with
    | .nein => some .keine
    | .ja => some (fortsetzung v)
    | .offen => some (if fortsetzung v = .keine then .keine else .offen)

/-! ## Sätze -/

/-- Ohne Gegenseitigkeit gibt es keine Fortsetzung, wenn die Fassung gilt (§ 5 Abs 13: „nur insoweit“). -/
theorem wegzug_ohne_gegenseitigkeit (stichtag : Datum) (v : Wegzug)
    (hf : Datum.lt stichtag fassungAb = false) (ht : Datum.lt v.tag fassungAb = false) (hg : v.gegenseitigkeit = .nein) :
    wegzug stichtag v = some .keine := by
  simp [wegzug, hf, ht, hg]

/-- Einzelarbeitsplatz: Verlegung am 15. März 2027, anderes Land ab 1. Dezember 2027: bis 15. September 2027. -/
example : wegzug ⟨2027, 3, 15⟩
    ⟨⟨2027, 3, 15⟩, some ⟨2027, 12, 1⟩, true, .nein, .ja⟩ = some (.bisTag ⟨2027, 9, 15⟩) := by
  decide

/-- Sechs-Monats-Grenze: Beginnt das andere Land am letzten Tag der Frist, ist das Ende offen. -/
example : wegzug ⟨2027, 3, 15⟩
    ⟨⟨2027, 3, 15⟩, some ⟨2027, 9, 15⟩, true, .nein, .ja⟩ = some .offen := by
  decide

/-- Monatsende: Verlegung am 10. Mai 2027, anderes Land ab 1. Juni 2027: bis 31. Mai 2027. -/
example : wegzug ⟨2027, 5, 10⟩
    ⟨⟨2027, 5, 10⟩, some ⟨2027, 6, 1⟩, false, .nein, .ja⟩ = some (.bisTag ⟨2027, 5, 31⟩) := by
  decide

/-- Beginnt das andere Land noch im Monat der Verlegung, sagt der Wortlaut nichts. -/
example : wegzug ⟨2027, 5, 10⟩
    ⟨⟨2027, 5, 10⟩, some ⟨2027, 5, 10⟩, false, .nein, .ja⟩ = some .offen := by
  decide

/-- Durch die Leistung bedingte Verlegung ohne Einzelarbeitsplatz: weiter. -/
example : wegzug ⟨2027, 5, 10⟩
    ⟨⟨2027, 5, 10⟩, none, false, .ja, .ja⟩ = some .weiter := by
  decide

/-- Offene Gegenseitigkeit, aber auch mit Gegenseitigkeit nichts: ‚keine‘. -/
example : wegzug ⟨2027, 5, 10⟩
    ⟨⟨2027, 5, 10⟩, some ⟨2027, 5, 1⟩, true, .nein, .offen⟩ = some .keine := by
  decide

/-- Verlegung vor der Fassung: `none`, nicht ‚nein‘. -/
example : wegzug ⟨2027, 1, 1⟩
    ⟨⟨2023, 4, 30⟩, some ⟨2023, 6, 1⟩, false, .nein, .ja⟩ = none := by
  decide

end AustrianLawLean.KtnChancG.Verlegung
