import AustrianLawLean.BKUVG.Leistungen
import AustrianLawLean.BKUVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# B-KUVG: ASVG-Regeln für Vertragsbedienstete, Krankengeld, Ersatz des Dienstgebers, Anpassung, Ausnahmen in der Unfallversicherung (§§ 84 bis 86)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 84 (`NOR40262637`), § 85 (`NOR40167915`), § 85a (`NOR40211634`), § 85b (`NOR40247781`), § 86 (`NOR40211635`).

Dazu ergänzend gelesen: § 281 (NOR40247782) sowie §§ 293 Abs 2 (NOR40269767) und 298 (NOR40280111) zur Anwendung des § 85b. § 85 rechnet `BKUVG.Leistungen`; hier steht nur der Ausweichsatz.

Zitate:
* **§ 85a:** „jeweils bis zum Ende des folgenden Quartals zu ersetzen.“
* **§ 86 Abs 1:** „Die in den §§ 87 bis 116 festgelegten Bestimmungen hinsichtlich der Leistungen der Unfallversicherung sind auf die Versicherten nach § 1 Abs. 1 Z 25 bis 37 nicht anzuwenden.“
* **§ 293 Abs 2 (ergänzend):** „§ 85b ist in den Kalenderjahren 2026 und 2027 nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt beim OGH und beim VwGH zu § 84 (beim VwGH ohne Treffer).
* **OGH RS0131566** (ECLI:AT:OGH0002:2017:RS0131566): Lückenschluss beim Beobachtungszeitraum des Wochengelds (§ 162 Abs 3 ASVG, § 84 Abs 1 B-KUVG); Wochengeld rechnet dieses Modul nicht. Nicht am Entscheidungstext geprüft.

## Spannungen

**Reine Wortlautfragen**
* § 85a verpflichtet die Dienstgeber der Versicherten nach § 1 Abs 1 Z 34 bis 36, § 84 Abs 4 nennt nur die Z 34 lit a und b und 35. Für Z 36 rechnet das Modell die Ersatzpflicht nach § 85a, aber keine Krankengeldregel nach § 84 (offen).

## Befunde

* **Anpassung der Bemessungsgrundlage ruht 2026 bis 2028** (`bkuvg_anpassung_ruht_bis_2028`, § 293 Abs 2, § 298).

## Annahmen

* Die Aufzählung des § 84 Abs 1 ist die Auswahl, die diese Arten nennt; die Bestimmungen des ASVG zu Verwirkung, Zusammentreffen, Erwerbseinkommen, Entziehung, Erlöschen, Auszahlung, Wartezeit und Schutzfrist stehen in den ASVG-Modulen.
* „Quartal“ in § 85a ist das Quartal, in dem die Anstalt das Krankengeld gezahlt hat (Lesart).

## Nicht modelliert

* @nicht-modelliert 10008215/p84/abs5/satz2: Anmerkung zur Fassung der Überschrift (Verweis der Novelle).
* @nicht-modelliert 10008215/p84/abs5/satz3: Anmerkung: der zu ersetzende Ausdruck lautet richtig anders; keine Rechtsfolge.

Mutationsprüfung (1. Jänner 2027): die zwei überlebenden Mutanten an `bemessungsJahr + 1 < jahr` sind gleichwertig, weil der Fall Gleichheit vorher abgefangen ist; `bkuvg_bemessung_tag` ruft `BKUVG.Leistungen.tagesgrundlage`, dort geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84 bis 86 B-KUVG (ASVG-Regeln, Krankengeld, Ersatz, Anpassung, Unfallversicherung) | `bkuvg_anpassung_ruht_bis_2028`, `bkuvg_asvg_regeln`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.Sonderrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BKUVG.Beitraege (rundeKaufm)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## ASVG-Regeln für Vertragsbedienstete und andere (§ 84) -/

/-- Die Ansprüche, deren ASVG-Regeln § 84 anordnet (Auswahl). -/
inductive AsvgRegel where
  | krankengeld
  | rehabilitationsgeld
  | wiedereingliederungsgeld
  /-- Wochengeld und Sonderwochengeld. -/
  | wochengeld
  | jugendlichenuntersuchung
  deriving DecidableEq, Repr

/-- § 84 Abs 1 bis 5: Ist die ASVG-Regel auf die Person anzuwenden? Abs 1: Versicherte nach § 1 Abs 1 Z 17 bis 19, 21 bis 33, 37 bis 39 und Abs 6 (alle Arten); Abs 2: Selbstversicherte nach § 7a Abs 2 Z 1,
    nicht aber Z 5 (`selbstversichertP7a`); Abs 3: Z 20 nur Wochengeld; Abs 4: Z 34 lit a, b und Z 35 Krankengeld und Wochengeld; Abs 5: Z 5, nur Bedienstete der früheren Versicherungsanstalt der österreichischen
    Eisenbahnen (`vaebBediensteter`), Krankengeld, Rehabilitations-, Wiedereingliederungs- und Wochengeld. Sonst sagt § 84 nichts (`offen`), auch für Beamte.
    @key 10008215/p84/abs1
    @key 10008215/p84/abs2
    @key 10008215/p84/abs3
    @key 10008215/p84/abs4
    @key 10008215/p84/abs5/satz1 -/
def asvgRegelAnwendbar (r : AsvgRegel) (nr : Pflichtversicherung.Nr) (selbstversichertP7a vaebBediensteter : Bool) : Wertung :=
  if selbstversichertP7a && nr != .z 5 then ja
  else match nr with
    | .abs6 => ja
    | .z n =>
      if (decide (17 ≤ n) && decide (n ≤ 19)) || (decide (21 ≤ n) && decide (n ≤ 33)) || (decide (37 ≤ n) && decide (n ≤ 39)) then ja
      else if n == 20 then (if r = .wochengeld then ja else offen)
      else if n == 35 then (if r = .krankengeld || r = .wochengeld then ja else offen)
      else if n == 5 && vaebBediensteter then (if r = .jugendlichenuntersuchung then offen else ja)
      else offen
    | .z34ab => if r = .krankengeld || r = .wochengeld then ja else offen
    | .z14a | .z14b | .z34c => offen

theorem bkuvg_asvg_regeln :
    asvgRegelAnwendbar .krankengeld (.z 17) false false = ja ∧ asvgRegelAnwendbar .krankengeld .abs6 false false = ja ∧
    asvgRegelAnwendbar .krankengeld (.z 1) false false = offen ∧ asvgRegelAnwendbar .wochengeld (.z 20) false false = ja ∧
    asvgRegelAnwendbar .krankengeld (.z 20) false false = offen ∧ asvgRegelAnwendbar .wochengeld .z34ab false false = ja ∧
    asvgRegelAnwendbar .rehabilitationsgeld .z34ab false false = offen ∧ asvgRegelAnwendbar .krankengeld (.z 35) false false = ja ∧
    asvgRegelAnwendbar .krankengeld (.z 36) false false = offen ∧ asvgRegelAnwendbar .rehabilitationsgeld (.z 5) false true = ja ∧
    asvgRegelAnwendbar .rehabilitationsgeld (.z 5) false false = offen ∧ asvgRegelAnwendbar .jugendlichenuntersuchung (.z 5) false true = offen ∧
    asvgRegelAnwendbar .krankengeld (.z 1) true false = ja ∧ asvgRegelAnwendbar .krankengeld (.z 5) true false = offen ∧
    asvgRegelAnwendbar .wiedereingliederungsgeld (.z 16) false false = offen ∧ asvgRegelAnwendbar .wiedereingliederungsgeld (.z 39) false false = ja ∧
    asvgRegelAnwendbar .wiedereingliederungsgeld (.z 40) false false = offen := by
  decide

/-! ## Bemessung, Ersatz des Dienstgebers, Anpassung (§§ 85, 85a, 85b) -/

/-- § 85 Satz 1: Das Dreißigstel der um ein Sechstel erhöhten Beitragsgrundlage je Kalendertag (Cent); gerechnet in `BKUVG.Leistungen.tagesgrundlage`.
    @key 10008215/p85/t1/satz1 -/
def bemessungsgrundlageTag (beitragsgrundlageMonat : Nat) : Nat := Leistungen.tagesgrundlage beitragsgrundlageMonat

theorem bkuvg_bemessung_tag : bemessungsgrundlageTag 300000 = 11666 := by decide

/-- § 85 Satz 2: Gibt es keinen Monat mit vollem Entgeltanspruch, ist der Monat des Eintritts des Versicherungsfalls maßgebend.
    @key 10008215/p85/t1/satz2 -/
def massgebendeBeitragsgrundlage (letzterVollerMonat : Option Nat) (eintrittsMonat : Nat) : Nat := letzterVollerMonat.getD eintrittsMonat

/-- § 85a: Die Dienstgeber der Versicherten nach § 1 Abs 1 Z 34 bis 36 ersetzen der Anstalt das geleistete Krankengeld samt 5 % davon (Verwaltungsaufwand), in Cent, kaufmännisch gerundet;
    für andere sagt § 85a nichts (`none`).
    @key 10008215/p85a/t1 -/
def aufwandsersatz (nr : Pflichtversicherung.Nr) (krankengeld : Nat) : Option Nat :=
  if nr = .z34ab ∨ nr = .z34c ∨ nr = .z 35 ∨ nr = .z 36 then some (krankengeld + rundeKaufm (krankengeld * 5) 100) else none

/-- § 85a: Der Ersatz ist bis zum Ende des folgenden Quartals zu leisten (`quartal` 1 bis 4 des Aufwands; Lesart: Quartal, in dem die Anstalt gezahlt hat). Ergebnis: letzter Tag. -/
def aufwandsersatzFrist (jahr quartal : Nat) : Option Datum :=
  match quartal with
  | 1 => some ⟨jahr, 6, 30⟩
  | 2 => some ⟨jahr, 9, 30⟩
  | 3 => some ⟨jahr, 12, 31⟩
  | 4 => some ⟨jahr + 1, 3, 31⟩
  | _ => none

/-- Die Leistungen, deren Bemessungsgrundlage § 85b anpasst. -/
inductive Anpassungsleistung where
  | rehabilitationsgeld
  | wiedereingliederungsgeld
  | krankengeld
  deriving DecidableEq, Repr

/-- § 85b Abs 1 und 2 mit §§ 281, 293 Abs 2, 298: Ist die Bemessungsgrundlage mit Wirkung vom 1. Jänner `jahr` (oder bei Entstehen danach) mit dem Anpassungsfaktor zu vervielfachen? Voraussetzung ist ein
    Anspruch und ein Bemessungszeitraum im Vorjahr; Krankengeld nur, wenn die Satzung es festlegt. Nicht anzuwenden 2026 bis 2028 und vor 2023 (erstmals 1. Jänner 2023). Ältere Bemessungszeiträume: offen.
    @key 10008215/p85b/abs1/satz1
    @key 10008215/p85b/abs1/satz2
    @key 10008215/p85b/abs2 -/
def anpassung (l : Anpassungsleistung) (jahr bemessungsJahr : Nat) (anspruch satzungKrankengeld : Bool) : Wertung :=
  if decide (jahr < 2023) || (decide (2026 ≤ jahr) && decide (jahr ≤ 2028)) then nein
  else if !anspruch then nein
  else if l = .krankengeld && !satzungKrankengeld then nein
  else if bemessungsJahr + 1 = jahr then ja
  else if bemessungsJahr + 1 < jahr then offen
  else nein

theorem bkuvg_anpassung_ruht_bis_2028 :
    anpassung .rehabilitationsgeld 2025 2024 true false = ja ∧ anpassung .rehabilitationsgeld 2026 2025 true false = nein ∧
    anpassung .rehabilitationsgeld 2027 2026 true false = nein ∧ anpassung .wiedereingliederungsgeld 2028 2027 true false = nein ∧
    anpassung .wiedereingliederungsgeld 2029 2028 true false = ja ∧ anpassung .rehabilitationsgeld 2022 2021 true false = nein ∧
    anpassung .rehabilitationsgeld 2023 2022 true false = ja ∧ anpassung .krankengeld 2029 2028 true false = nein ∧
    anpassung .krankengeld 2029 2028 true true = ja ∧ anpassung .rehabilitationsgeld 2029 2028 false false = nein ∧
    anpassung .rehabilitationsgeld 2029 2029 true false = nein ∧ anpassung .rehabilitationsgeld 2029 2027 true false = offen := by
  decide

/-- Ränder der Ziffernbereiche des § 84 Abs 1 und die Einschränkungen der Z 35 (nur Kranken- und Wochengeld). -/
theorem bkuvg_asvg_regeln_raender :
    asvgRegelAnwendbar .rehabilitationsgeld (.z 19) false false = ja ∧ asvgRegelAnwendbar .rehabilitationsgeld (.z 21) false false = ja ∧
    asvgRegelAnwendbar .rehabilitationsgeld (.z 33) false false = ja ∧ asvgRegelAnwendbar .rehabilitationsgeld (.z 34) false false = offen ∧
    asvgRegelAnwendbar .rehabilitationsgeld (.z 16) false false = offen ∧ asvgRegelAnwendbar .rehabilitationsgeld (.z 36) false false = offen ∧
    asvgRegelAnwendbar .rehabilitationsgeld (.z 37) false false = ja ∧ asvgRegelAnwendbar .rehabilitationsgeld (.z 40) false false = offen ∧
    asvgRegelAnwendbar .rehabilitationsgeld (.z 35) false false = offen ∧ asvgRegelAnwendbar .wochengeld (.z 35) false false = ja ∧
    asvgRegelAnwendbar .krankengeld .z14a false false = offen ∧ asvgRegelAnwendbar .rehabilitationsgeld (.z 20) false false = offen := by
  decide

theorem bkuvg_krankengeld_ersatz :
    aufwandsersatz (.z 35) 100000 = some 105000 ∧ aufwandsersatz .z34ab 30 = some 32 ∧ aufwandsersatz (.z 36) 100000 = some 105000 ∧
    aufwandsersatz (.z 17) 100000 = none ∧ aufwandsersatzFrist 2027 1 = some ⟨2027, 6, 30⟩ ∧ aufwandsersatzFrist 2027 2 = some ⟨2027, 9, 30⟩ ∧
    aufwandsersatzFrist 2027 3 = some ⟨2027, 12, 31⟩ ∧ aufwandsersatzFrist 2027 4 = some ⟨2028, 3, 31⟩ ∧ aufwandsersatzFrist 2027 5 = none ∧
    massgebendeBeitragsgrundlage (some 300000) 250000 = 300000 ∧ massgebendeBeitragsgrundlage none 250000 = 250000 := by
  decide

/-! ## Unfallversicherung: welche Bestimmungen gelten (§ 86) -/

/-- Welche Leistungsbestimmungen der Unfallversicherung anzuwenden sind. -/
inductive UvRecht where
  /-- §§ 87 bis 116. -/
  | p87bis116
  /-- §§ 117 bis 117b. -/
  | p117bis117b
  | offen
  deriving DecidableEq, Repr

/-- § 86 Abs 1: Auf Versicherte nach § 1 Abs 1 Z 25 bis 37 sind die §§ 87 bis 116 nicht anzuwenden; für sie gelten die §§ 117 bis 117b. Für andere schließt § 86 die §§ 87 bis 116 nicht aus (ob sie
    unfallversichert sind, ist eine andere Frage). Abs 2: Lehrlinge (Z 38) und Dienstnehmer nach Abs 6 folgen den entsprechenden Dienstnehmern (`entsprechend`, deren Ziffer); ohne sie offen.
    @key 10008215/p86/abs1/satz1
    @key 10008215/p86/abs1/satz2
    @key 10008215/p86/abs2 -/
def uvLeistungsrecht (nr : Pflichtversicherung.Nr) (entsprechend : Option Nat) : UvRecht :=
  let bereich (n : Nat) : UvRecht := if n == 38 then .offen else if decide (25 ≤ n) && decide (n ≤ 37) then .p117bis117b else .p87bis116
  match nr with
  | .z34ab | .z34c => .p117bis117b
  | .z14a | .z14b => .p87bis116
  | .abs6 => (entsprechend.map bereich).getD .offen
  | .z n => if n == 38 then (entsprechend.map bereich).getD .offen else bereich n

theorem bkuvg_uv_leistungsrecht :
    uvLeistungsrecht (.z 24) none = .p87bis116 ∧ uvLeistungsrecht (.z 25) none = .p117bis117b ∧ uvLeistungsrecht (.z 37) none = .p117bis117b ∧
    uvLeistungsrecht (.z 39) none = .p87bis116 ∧ uvLeistungsrecht .z34c none = .p117bis117b ∧ uvLeistungsrecht (.z 38) none = .offen ∧
    uvLeistungsrecht (.z 38) (some 17) = .p87bis116 ∧ uvLeistungsrecht .abs6 (some 30) = .p117bis117b ∧ uvLeistungsrecht .abs6 none = .offen ∧
    uvLeistungsrecht .z14a none = .p87bis116 := by
  decide

/-- Ein Lehrling (Z 38) ist selbst kein entsprechender Dienstnehmer. -/
theorem bkuvg_uv_entsprechend : uvLeistungsrecht .abs6 (some 38) = .offen ∧ uvLeistungsrecht .abs6 (some 39) = .p87bis116 ∧ uvLeistungsrecht .abs6 (some 37) = .p117bis117b := by decide

end AustrianLawLean.BKUVG.Sonderrecht
