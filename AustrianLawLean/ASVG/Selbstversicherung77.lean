import AustrianLawLean.ASVG.FreiwilligeVersicherung16
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Beiträge der Weiter- und Selbstversicherten (§ 77 ASVG) und zwei Grenzen bei der Pflege (§ 18b)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 18b (`NOR40250330`), § 77
(`NOR40188778`). Die Beträge 2027 in § 77 Abs 4 stehen in BGBl. II Nr. 386/2026. Die Voraussetzungen, Beginn und Ende der
Selbstversicherung nach §§ 18b und 19a stehen in `ASVG/Pflichtversicherung` und `ASVG/FreiwilligeVersicherung16`, der Monatsbeitrag
nach § 19a in `ASVG/Pflichtversicherung`.

Zitate:
* **§ 18b Abs 2 ASVG:** „frühestens mit dem ersten Tag des Monats, in dem die Pflege aufgenommen wird, spätestens jedoch mit dem
  Monatsersten, der dem Tag der Antragstellung folgt.“
* **§ 77 Abs 2a ASVG:** „wovon auf die Krankenversicherung 27,3% und auf die Pensionsversicherung 72,7% entfallen.“
* **§ 77 Abs 8 ASVG:** „Für die nach § 18b Selbstversicherten sind die Beiträge zur Gänze aus Mitteln des Bundes zu tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (VwGH, ‚ASVG §18b‘: 24 Treffer, die ersten 20 gelesen; ‚§19a‘: 12 Treffer, alle gelesen; OGH und VfGH
nicht abgefragt).
* **VwGH Ro 2014/08/0084** (`ECLI:AT:VWGH:2017:RO2014080084.J01`): »Eine "erhebliche" Beanspruchung der Arbeitskraft ist indessen« »bei
  einem durchschnittlichen Pflegeaufwand ab 14 Stunden wöchentlich bzw. ab 60 Stunden monatlich anzusetzen.«
* **VwGH Ro 2015/08/0022 und Ro 2014/08/0085** (`ECLI:AT:VWGH:2016:RO2014080085.J01`): Rückwirkend gibt es die Versicherung höchstens ab
  dem Monatsersten vor der Antragstellung im Vorjahr (»frühestmöglicher Beginn ist somit der vor der Antragstellung liegende Monatserste
  des Vorjahres«), wegen § 225 Abs 1 Z 3 ASVG.
* **VwGH Ro 2024/08/0010** (`ECLI:AT:VWGH:2025:RO2024080010.J01`): Der Ruhegenuss einer Beamtin oder eines Beamten ist keine Leistung aus
  einer eigenen Pensionsversicherung und schließt die Selbstversicherung nach Abs 1a Z 1 nicht aus.

## Spannungen

### § 18b Abs 2 und § 225 Abs 1 Z 3: Der gewählte Beginn reicht nicht beliebig zurück
**Art:** Höchstgericht

**Wortlaut:** § 18b Abs 2: „frühestens mit dem ersten Tag des Monats, in dem die Pflege aufgenommen wird“.

**Rechtsprechung:** VwGH Ro 2014/08/0085: »frühestmöglicher Beginn ist somit der vor der Antragstellung liegende Monatserste des
Vorjahres«.

**Modell:** `beginnPflegeMitGrenze` verlangt beides: den Wortlaut nach `ASVG/FreiwilligeVersicherung16` und nicht vor dem Monatsersten des
Antragsmonats im Vorjahr.

## Befunde

* **Pflege zahlt der Bund (`asvg_pflege_kostet_nichts`):** Die Beiträge zur Selbstversicherung bei Pflege naher Angehöriger trägt zur
  Gänze der Bund.
* **Höchstens ein Jahr zurück (`asvg_pflege_rueckwirkung`):** Auch wer schon länger pflegt, kann die Selbstversicherung nicht früher
  als mit dem Monatsersten des Antragsmonats im Vorjahr beginnen lassen.

## Annahmen und Lesarten

* Beim Beitrag nach § 77 Abs 2a ist die Rundung der Teile nicht geregelt: Ergebnis in Tausendsteln eines Cents.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig. Gleichwertig sind auch der Tag 0 statt 1 in `beginnPflegeMitGrenze`
(kein Datum hat den Tag 0) und die vertauschten Argumente in `pvBeitrag` (Grundlage mal Satz).

## Nicht modelliert

* @nicht-modelliert 10008147/p77/abs1/satz2: § 51d ist anzuwenden; eigener Zusatzbeitrag.
* @nicht-modelliert 10008147/p77/abs3: Beitragssatz der Selbstversicherung in der Unfallversicherung in der Satzung.
* @nicht-modelliert 10008147/p77/abs4/satz2: Die Vervielfachung mit dem Anpassungsfaktor ergibt die Beträge in `hoeherUv`.
* @nicht-modelliert 10008147/p77/abs4/satz3: Die Vervielfachung mit der Aufwertungszahl ergibt die Beträge in `hoeherUv`.
* @nicht-modelliert 10008147/p77/abs8/satz2: Anmerkung mit den Beträgen.
* @nicht-modelliert 10008147/p77/abs2a/satz2: Der Monatsbeitrag nach § 19a steht in `ASVG/Pflichtversicherung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18b, 77 ASVG, VwGH Ro 2014/08/0084, Ro 2014/08/0085 | `asvg_pflege_kostet_nichts`, `asvg_pflege_rueckwirkung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Selbstversicherung77

open AustrianLawLean.ASVG
open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Zwei Grenzen der Höchstgerichte zu § 18b -/

/-- Ist die Beanspruchung der Arbeitskraft ‚erheblich‘? Nach VwGH Ro 2014/08/0084 ab 14 Stunden je Woche oder 60 je Monat. -/
def erheblicheBeanspruchung (stundenJeWoche stundenJeMonat : Nat) : Bool :=
  decide (14 ≤ stundenJeWoche) || decide (60 ≤ stundenJeMonat)

theorem asvg_erhebliche_beanspruchung :
    erheblicheBeanspruchung 14 0 = true ∧ erheblicheBeanspruchung 13 59 = false ∧ erheblicheBeanspruchung 0 60 = true := by decide

/-- § 18b Abs 2 mit VwGH Ro 2014/08/0085: Der Beginn nach dem Wortlaut (`FreiwilligeVersicherung16.beginnPflege`), aber nicht vor
    dem Monatsersten des Antragsmonats im Vorjahr. -/
def beginnPflegeMitGrenze (antrag gewaehlt pflegeAufnahme : Datum) : Option Datum :=
  if (⟨antrag.jahr - 1, antrag.monat, 1⟩ : Datum).le gewaehlt then
    FreiwilligeVersicherung16.beginnPflege antrag gewaehlt pflegeAufnahme
  else none

theorem asvg_pflege_rueckwirkung :
    beginnPflegeMitGrenze ⟨2027, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2024, 1, 5⟩ = some ⟨2026, 3, 1⟩ ∧
    beginnPflegeMitGrenze ⟨2027, 3, 10⟩ ⟨2026, 2, 28⟩ ⟨2024, 1, 5⟩ = none ∧
    FreiwilligeVersicherung16.beginnPflege ⟨2027, 3, 10⟩ ⟨2026, 2, 28⟩ ⟨2024, 1, 5⟩ = some ⟨2026, 2, 28⟩ := by decide

/-! ## § 77: Beiträge der Weiter- und Selbstversicherten -/

/-- § 77 Abs 1: Beitrag der in der Krankenversicherung Selbstversicherten (nicht § 19a) von 7,55 % der Beitragsgrundlage; Zahlungen
    einer Selbsthilfeeinrichtung für die Gruppe werden angerechnet. Die Rundung ist nicht geregelt: Ergebnis in Zehntausendsteln eines Cents; `bgl` und `gruppenzahlung` in Cent.
    @key 10008147/p77/abs1/satz1
    @key 10008147/p77/abs1/satz3 -/
def kvBeitrag (bgl gruppenzahlung : Nat) : Nat := bgl * 755 - gruppenzahlung * 10000

/-- § 77 Abs 2 Satz 1: Weiter- und Selbstversicherte in der Pensionsversicherung (nicht § 19a) zahlen den Satz des § 51 Abs 1 Z 3
    (22,8 %).
    @key 10008147/p77/abs2/satz1 -/
def pvBeitrag (bgl : Nat) : Nat := Beitragsgrundlage.beitrag bgl Beitragsgrundlage.pvGesamt

/-- § 77 Abs 2 Satz 2: Die frei gewählten Beiträge zur Höherversicherung dürfen im Jahr das Sechzigfache der täglichen
    Höchstbeitragsgrundlage nicht übersteigen.
    @key 10008147/p77/abs2/satz2 -/
def hoeherPvZulaessig (jahresbeitrag hbgTag : Nat) : Bool := decide (jahresbeitrag ≤ 60 * hbgTag)

/-- § 77 Abs 2a Satz 1: Aufteilung des Monatsbeitrags auf Kranken- und Pensionsversicherung in Tausendsteln eines Cents.
    @key 10008147/p77/abs2a/satz1 -/
def aufteilung19a (beitragCent : Nat) : Nat × Nat := (beitragCent * 273, beitragCent * 727)

/-- § 77 Abs 4: Jahresbeitrag und Bemessungsgrundlage in Cent zur Höherversicherung in der Unfallversicherung; `stufe2` ist die
    höhere der beiden.
    @key 10008147/p77/abs4/satz1 -/
def hoeherUv (jahr : Nat) (stufe2 : Bool) : Option (Nat × Nat) :=
  match jahr with
  | 2026 => some (if stufe2 then (2571240, 23360) else (1705765, 15550))
  | 2027 => some (if stufe2 then (2658662, 24435) else (1763761, 16265))
  | _ => none

/-- Für welche Versicherten die Beiträge anderen zur Last fallen (§ 77 Abs 6 bis 8). -/
inductive Tragungsfall where
  /-- Sonst (Abs 5): die versicherte Person selbst. -/
  | sonst
  /-- Abs 6: Weiterversicherung wegen Pflege mit gänzlicher Beanspruchung, Pflegegeld mindestens Stufe 3, erste Person je
      Pflegefall. -/
  | weiterversichertPflege (stufe : Stufe) (gaenzlich ersteImFall : Bool)
  /-- Abs 7 Satz 1: § 16 Abs 2a und 2b. -/
  | familienKrankenversicherung
  /-- Abs 7 Satz 2: § 18a. -/
  | pflegeBehindertesKind
  /-- Abs 8: § 18b. -/
  | pflege
  deriving DecidableEq, Repr

/-- Anteile am Beitrag in Dritteln: (versicherte Person, Ausgleichsfonds für Familienbeihilfen, Bund). -/
def tragung : Tragungsfall → Nat × Nat × Nat
  | .sonst => (3, 0, 0)
  | .weiterversichertPflege s g e => if decide (3 ≤ s.nr) && g && e then (0, 0, 3) else (3, 0, 0)
  | .familienKrankenversicherung => (0, 3, 0)
  | .pflegeBehindertesKind => (0, 2, 1)
  | .pflege => (0, 0, 3)

/-- Die Zuordnung ist § 77 Abs 5 bis 8.
    @key 10008147/p77/abs5
    @key 10008147/p77/abs6/satz1
    @key 10008147/p77/abs6/satz2
    @key 10008147/p77/abs7/satz1
    @key 10008147/p77/abs7/satz2
    @key 10008147/p77/abs8/satz1 -/
theorem asvg_tragung_faelle :
    tragung .sonst = (3, 0, 0) ∧ tragung (.weiterversichertPflege .s3 true true) = (0, 0, 3) ∧
    tragung (.weiterversichertPflege .s2 true true) = (3, 0, 0) ∧
    tragung (.weiterversichertPflege .s3 false true) = (3, 0, 0) ∧
    tragung (.weiterversichertPflege .s3 true false) = (3, 0, 0) ∧
    tragung .familienKrankenversicherung = (0, 3, 0) ∧ tragung .pflegeBehindertesKind = (0, 2, 1) := by decide

/-! ## Sätze -/

/-- Befund: Die nach § 18b Selbstversicherten zahlen nichts, der Bund trägt die Beiträge zur Gänze. -/
theorem asvg_pflege_kostet_nichts : tragung .pflege = (0, 0, 3) := by decide








theorem asvg_beitraege_77 :
    kvBeitrag 100000 0 = 75500000 ∧ kvBeitrag 100000 8000 = 0 ∧ kvBeitrag 100000 1000 = 65500000 ∧ pvBeitrag 100000 = 22800 ∧
    hoeherPvZulaessig (60 * 24700) 24700 = true ∧ hoeherPvZulaessig (60 * 24700 + 1) 24700 = false ∧
    hoeherUv 2027 false = some (1763761, 16265) ∧ hoeherUv 2027 true = some (2658662, 24435) ∧
    hoeherUv 2026 false = some (1705765, 15550) ∧ hoeherUv 2026 true = some (2571240, 23360) ∧ hoeherUv 2028 true = none := by
  decide

/-- Aufteilung des Monatsbeitrags 2027 und ein großer Beitrag nach Abs 1. -/
theorem asvg_aufteilung_und_satz :
    aufteilung19a 8733 = (2384109, 6348891) ∧ kvBeitrag 100000000 0 = 75500000000 := by decide

end AustrianLawLean.ASVG.Selbstversicherung77
