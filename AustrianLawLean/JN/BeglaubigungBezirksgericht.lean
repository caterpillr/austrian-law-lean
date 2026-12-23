import AustrianLawLean.Grundlagen.Datum

/-!
# Beglaubigung am Bezirksgericht, mehrere Bezirksgerichte an einem Ort (§§ 121, 122 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 121 (`NOR40279834`), § 122 (`NOR12020919`).
Vorfassung des § 121, gelesen und verglichen: das Dokument `NOR12020918`. Die geltende Fassung des § 121 gilt seit 1. August 2026, die Vorfassung von 1. Jänner 1898
bis 31. Juli 2026, § 122 seit 1. Mai 1983.

Zitate:
* **§ 121 JN:** „Die Beglaubigung von Unterschriften und die Vidimirung von Abschriften können von jedem Bezirksgerichte vorgenommen werden.“
* **§ 122 JN:**
  * § 122 Satz 1: „Sind die zur nicht streitigen Gerichtsbarkeit gehörigen Rechtssachen bei dem Bezirksgericht an einem Ort anzubringen, für den mehrere Bezirksgerichte eingerichtet sind, so wird das zuständige Gericht durch den Wohnsitz, den gewöhnlichen Aufenthalt oder, wenn sie an diesem Ort keines von beiden hat, durch den Aufenthalt derjenigen Personen bestimmt, deren allgemeiner Gerichtsstand in Streitsachen für die Zuständigkeit entscheiden soll.“
  * § 122 Satz 2: „Hat diese Person an diesem Ort weder Wohnsitz noch Aufenthalt, so kann die Rechtssache bei jedem der an diesem Ort befindlichen Bezirksgericht anhängig gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** Die Vorfassung des § 121 nannte zusätzlich ‚die gerichtliche Aufnahme letztwilliger Anordnungen‘; das Budgetbegleitgesetz
2027-2028 (BGBl. I Nr. 62/2026) strich diese Wortfolge und setzte § 121 mit 1. August 2026 in Kraft (§ 123 Abs 4 JN). § 122 gilt seit 1. Mai 1983.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: ‚JN §121‘ (1 Treffer, gelesen), ‚JN §122‘ (1, gelesen). Volltextsuche ‚Beglaubigung‘ mit ‚§ 121 JN‘:
2 Treffer (5 Ob 123/01a zur früheren Rechtslage, 5 Ob 7/21x). VwGH und VfGH: nicht abgefragt.

* § 121, OGH **RS0115385** (`ECLI:AT:OGH0002:2001:RS0115385`): »Mit der Beurkundung des gegenständlichen Rechtsgeschäftes zu Gerichtsprotokoll hat das Bezirksgericht die Grenzen gerichtlicher Amtsbefugnisse überschritten.« Einordnung: Zur Vorfassung und zur Grenze der Befugnisse; das Beurkunden eines Rechtsgeschäfts zu Protokoll ist nicht Teil des § 121. Nicht gerechnet.
* § 122, OGH **RS0106074** (`ECLI:AT:OGH0002:1996:RS0106074`): »Der Gerichtsstand des § 122 JN gilt auch für solche nichtstreitigen Angelegenheiten, deren Zuständigkeit nicht besonders geregelt ist.« Einordnung: Bestätigt die weite Reichweite; das Modell fragt nur, ob die Sache zur nicht streitigen Gerichtsbarkeit gehört.

## Spannungen

**Wortlautfragen:** Haben Wohnsitz und gewöhnlicher Aufenthalt am Ort verschiedene Sprengel, nennt § 122 keine Rangfolge; das Modell nennt beide.
Ob ‚weder Wohnsitz noch Aufenthalt‘ in Satz 2 den gewöhnlichen Aufenthalt einschließt, ergibt sich aus Satz 1.

## Befunde

Seit dem 1. August 2026 nimmt § 121 keine letztwilligen Anordnungen mehr auf; das Bezirksgericht beglaubigt Unterschriften und Abschriften.
Wie die Beglaubigung abläuft, regeln §§ 186 bis 191 AußStrG (`AustrianLawLean.AussStrG.Beurkundungen`).

## Annahmen

Gerichte am Ort sind Sprengelnummern. Ob die Sache vor das Bezirksgericht gehört (sachliche Zuständigkeit), ist eine Eingabe. Wohnsitz und Aufenthalt am Ort sind Eingaben als Sprengel; `none`: an diesem Ort keiner.

## Nicht modelliert

Die Aufnahme letztwilliger Anordnungen und die Gültigkeit der vor dem 1. August 2026 errichteten (ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121, 122 JN, OGH RS0106074 | `jn121_stichtag_august`, `jn122_wohnsitz_vor_aufenthalt`, `jn122_freie_wahl`

namespace AustrianLawLean.JN.BeglaubigungBezirksgericht

open AustrianLawLean.Grundlagen (Datum)

/-- Die Handlungen der beiden Fassungen des § 121. -/
inductive Akt121 where
  | unterschriftBeglaubigen
  | abschriftVidimieren
  | letztwilligeAnordnungAufnehmen
  deriving DecidableEq, Repr

/-- Antwort des § 121. -/
inductive Antwort121 where
  /-- Jedes Bezirksgericht kann das vornehmen. -/
  | jedesBezirksgericht
  /-- Die geltende Fassung nennt die Handlung nicht mehr. -/
  | nichtMehrGenannt
  /-- Vor Beginn der JN. -/
  | vorDemGesetz
  deriving DecidableEq, Repr

/-- § 121: Kann jedes Bezirksgericht diese Handlung vornehmen? Unterschriften beglaubigen und Abschriften vidimieren seit 1898; letztwillige
Anordnungen nur bis 31. Juli 2026.
@key 10001697/p121@NOR40279834/t1
@key 10001697/p123/abs4 -/
def vornahmeAmBezirksgericht (am : Datum) (a : Akt121) : Antwort121 :=
  if Datum.lt am ⟨1898, 1, 1⟩ then .vorDemGesetz
  else if a = .letztwilligeAnordnungAufnehmen && !Datum.lt am ⟨2026, 8, 1⟩ then .nichtMehrGenannt
  else .jedesBezirksgericht

/-- Am 31. Juli 2026 alle drei Handlungen, ab 1. August 2026 die letztwillige Anordnung nicht mehr. -/
theorem jn121_stichtag_august :
    vornahmeAmBezirksgericht ⟨2026, 7, 31⟩ .letztwilligeAnordnungAufnehmen = .jedesBezirksgericht ∧
      vornahmeAmBezirksgericht ⟨2026, 8, 1⟩ .letztwilligeAnordnungAufnehmen = .nichtMehrGenannt ∧
      vornahmeAmBezirksgericht ⟨2026, 8, 1⟩ .unterschriftBeglaubigen = .jedesBezirksgericht ∧
      vornahmeAmBezirksgericht ⟨2026, 8, 1⟩ .abschriftVidimieren = .jedesBezirksgericht ∧
      vornahmeAmBezirksgericht ⟨1897, 12, 31⟩ .abschriftVidimieren = .vorDemGesetz ∧
      vornahmeAmBezirksgericht ⟨1898, 1, 1⟩ .abschriftVidimieren = .jedesBezirksgericht := by decide

/-- Die Anknüpfungen der Person, deren allgemeiner Gerichtsstand entscheiden soll: Sprengel am Ort, `none`: dort keiner. -/
structure Person122 where
  wohnsitz : Option Nat
  gewoehnlicherAufenthalt : Option Nat
  aufenthalt : Option Nat

/-- § 122: Bei welchen Bezirksgerichten am Ort kann die Sache anhängig gemacht werden? `vorBezirksgericht`: Die Sache ist ‚bei dem Bezirksgericht
an einem Ort anzubringen‘ (nicht beim Gerichtshof, etwa das Firmenbuch). `none`: § 122 greift nicht (streitige Sache, Sache vor dem Gerichtshof
oder nur ein Gericht am Ort) oder der Tag liegt vor dem 1. Mai 1983 (älterer Stand nicht gelesen). Wohnsitz und gewöhnlicher Aufenthalt gehen dem Aufenthalt vor; ohne alles jedes Bezirksgericht am Ort.
@key 10001697/p122/t1/satz1
@key 10001697/p122/t1/satz2 -/
def zustaendigeAmOrt (am : Datum) (nichtStreitig vorBezirksgericht : Bool) (gerichteAmOrt : List Nat) (p : Person122) : Option (List Nat) :=
  if Datum.lt am ⟨1983, 5, 1⟩ || !nichtStreitig || !vorBezirksgericht || gerichteAmOrt.length < 2 then none
  else
    let vorrang := p.wohnsitz.toList ++ p.gewoehnlicherAufenthalt.toList
    some (if !vorrang.isEmpty then vorrang.eraseDups
      else match p.aufenthalt with
        | some a => [a]
        | none => gerichteAmOrt)

/-- Wohnsitz und gewöhnlicher Aufenthalt gehen dem bloßen Aufenthalt vor; der Aufenthalt entscheidet, wenn beides fehlt. -/
theorem jn122_wohnsitz_vor_aufenthalt :
    zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1, 2, 3] ⟨some 1, none, some 2⟩ = some [1] ∧
      zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1, 2, 3] ⟨none, some 2, some 3⟩ = some [2] ∧
      zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1, 2, 3] ⟨some 1, some 1, none⟩ = some [1] ∧
      zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1, 2, 3] ⟨some 1, some 2, none⟩ = some [1, 2] ∧
      zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1, 2, 3] ⟨none, none, some 3⟩ = some [3] := by decide

/-- Ohne Wohnsitz und Aufenthalt freie Wahl; in Streitsachen, in Sachen vor dem Gerichtshof oder bei nur einem Gericht greift § 122 nicht. -/
theorem jn122_freie_wahl :
    zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1, 2, 3] ⟨none, none, none⟩ = some [1, 2, 3] ∧ zustaendigeAmOrt ⟨2026, 1, 1⟩ false true [1, 2, 3] ⟨none, none, none⟩ = none ∧
      zustaendigeAmOrt ⟨2026, 1, 1⟩ true false [1, 2, 3] ⟨some 1, none, none⟩ = none ∧
      zustaendigeAmOrt ⟨2026, 1, 1⟩ true true [1] ⟨none, none, none⟩ = none ∧
      zustaendigeAmOrt ⟨1983, 4, 30⟩ true true [1, 2] ⟨some 1, none, none⟩ = none ∧
      zustaendigeAmOrt ⟨1983, 5, 1⟩ true true [1, 2] ⟨some 1, none, none⟩ = some [1] := by decide

end AustrianLawLean.JN.BeglaubigungBezirksgericht
