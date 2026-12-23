import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Zustaendigkeit

/-!
# Gericht für die Kraftloserklärung von Urkunden (§ 115 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 115 (`NOR40216584`).

Zitate:
* **§ 115 JN:**
  * § 115 Abs 1: „Aufforderungen zum Zwecke der Amortisirung von Staatsobligationen und der denselben gleichgeachteten Creditpapiere sind bei demjenigen Gerichtshofe erster Instanz zu beantragen, an dessen Amtssitze die bezüglichen Creditbücher geführt werden.“
  * § 115 Abs 2: „Für die Amortisirung von abhanden gekommenen Wechseln, sowie von Urkunden, deren Amortisirung sich zufolge gesetzlicher Vorschrift nach Artikel 73 der Wechselordnung zu richten hat, ist das Handelsgericht (Handelssenat des Landesgerichtes) des Zahlungsortes zuständig.“
  * § 115 Abs 2a Satz 1: „Für die Amortisierung von Aktien, Pfandbriefen, Schuldverschreibungen, Dividenden- und Zinsscheinen (Coupons), Sparurkunden, Depotscheinen, Genussscheinen und ähnlichen für den Verkehr bestimmten Wertpapieren, die von Aktiengesellschaften, Kreditinstituten oder Versicherungsunternehmen ausgegeben wurden, ist der Gerichtshof erster Instanz zuständig, in dessen Sprengel sich der Sitz des Unternehmens befindet.“
  * § 115 Abs 2a Satz 2: „Wurde das zu amortisierende Wertpapier von einer Zweigniederlassung selbständig ausgegeben, so kann der Antrag auch bei dem für den Ort der Zweigniederlassung zuständigen Gerichtshof erster Instanz gestellt werden.“
  * § 115 Abs 2b Satz 1: „Für die Amortisierung von Wertpapieren, die von anderen Personen ausgegeben wurden und die entweder auf Überbringer lauten oder denen auf Überbringer lautende Coupons beiliegen, ist der Gerichtshof erster Instanz zuständig, in dessen Sprengel der Ausstellungsort des Wertpapiers, bei mehreren Ausstellungsorten der erstgenannte, liegt.“
  * § 115 Abs 2b Satz 2: „Dies gilt auch dann, wenn diese Wertpapiere nachträglich vinkuliert oder zu Namenspapieren gemacht wurden.“
  * § 115 Abs 3: „Der Gerichtsstand zur Einleitung und Bewilligung der Amortisirung aller anderen Urkunden ist nach den darüber erlassenen besonderen Bestimmungen zu beurtheilen.“
  * § 115 Abs 4: „In Ermangelung einer anderweitigen Vorschrift ist für das Amortisirungsverfahren und die Bewilligung der Amortisirung das Bezirksgericht zuständig, bei welchem die um Amortisirung ansuchende Partei zur Zeit des Ansuchens ihren allgemeinen Gerichtsstand in Streitsachen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** § 115 in dieser Fassung seit 1. Jänner 2019 (Art. 5 BGBl. I Nr. 61/2019); die Fassung davor (`NOR12020912`, seit 1. März 1993)
hatte die Abs 2a und 2b nicht. Die Kundmachung war am 22. Juli 2019, die Fassung gilt rückwirkend ab 1. Jänner 2019. „Hat sich im
Zeitraum vom 1. Jänner 2019 bis zum Tag der Kundmachung dieses Bundesgesetzes ein Bezirksgericht für ein Amortisierungsverfahren im
Sinn des § 115 Abs. 2a oder 2b JN für zuständig erachtet, so bleibt dieses Gericht weiter zuständig.“ (Art. 5 BGBl. I Nr. 61/2019;
gerechnet in `weiterZustaendigesBezirksgericht`).

Die Wörter der Bestimmung sind alt: ‚Amortisierung‘ (Kraftloserklärung), ‚Creditbücher‘.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 115 (2 Treffer). Nicht abgefragt: VwGH und VfGH.

* § 115, OGH **RS0045955** (`ECLI:AT:OGH0002:1958:RS0045955`, 1Ob183/58): »Für die Kraftloserklärung von Wertpapieren, die von einer inländischen AG ausgegeben wurden, ist die ausschließliche inländische Gerichtsbarkeit gegeben. Ein Kraftloserklärungserkenntnis eines ausländischen Gerichtes ist wirkungslos.« Einordnung: Zur Zuständigkeit nach § 115; nicht gesondert modelliert.
* § 115, OGH **RS0045979** (`ECLI:AT:OGH0002:1954:RS0045979`, 3Ob388/54): »Zuständigkeit des inländischen Gerichtes für die Kraftloserklärung der sechsprozentigen Stadtanleihe 1927.« Einordnung: Zur Zuständigkeit nach § 115; nicht gesondert modelliert.

## Spannungen

**Wortlautfragen ohne belegtes Auseinandergehen:**

* Die Abs 2 und 3 nennen besondere Vorschriften; welches Gericht sie bestimmen, ist Eingabe.

## Befunde

* Vor dem 1. Jänner 2019 gab es die Abs 2a und 2b nicht; für diese Papiere galt Abs 4 (oder besondere Vorschriften).

## Annahmen

* Die Sprengel sind nur inländische.

## Nicht modelliert

Die Voraussetzungen und das Verfahren der Kraftloserklärung; das Kraftloserklärungsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 115 JN, OGH RS0045955 | `jnKraftlosZustaendigkeit`, `jnKraftlosUebergang2019`

namespace AustrianLawLean.JN.Kraftloserklaerung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsart)

/-- Die Art der Urkunde. -/
inductive Urkunde where
  /-- Staatsobligationen und gleichgeachtete Kreditpapiere: Sitz der Creditbücher. -/
  | staatsobligation (buecherSprengel : Nat)
  /-- Wechsel und Urkunden nach Art. 73 Wechselordnung: Zahlungsort. -/
  | wechsel (zahlungsortSprengel : Nat)
  /-- Aktien, Pfandbriefe, Coupons, Sparurkunden und ähnliche von AG, Kreditinstitut oder Versicherung. -/
  | wertpapierUnternehmen (sitz : Nat) (zweigniederlassung : Option Nat)
  /-- Inhaberpapiere oder solche mit Inhabercoupons anderer Ausgeber, auch nachträglich vinkuliert. -/
  | inhaberpapierSonst (ausstellungsorte : List Nat)
  /-- Alle anderen Urkunden. -/
  | sonstige
  deriving DecidableEq, Repr

structure Antrag where
  urkunde : Urkunde
  am : Datum
  /-- Besondere Bestimmungen nennen ein Gericht (Abs 3 und die anderweitige Vorschrift des Abs 4). -/
  besondereVorschrift : Option (Nat × Gerichtsart)
  /-- Sprengel des allgemeinen Gerichtsstands der ansuchenden Partei. -/
  ansuchende : List Nat
  /-- Tag, an dem sich ein Bezirksgericht für dieses Verfahren für zuständig erachtet hat, und sein Sprengel; `none`: keines
  (Art. 5 BGBl. I Nr. 61/2019). -/
  bezirksgericht2019 : Option (Datum × Nat)

/-- Welche Gerichtsart und welche Sprengel. -/
structure Gericht115 where
  art : Gerichtsart
  sprengel : List Nat
  /-- Das Zahlungsort-Gericht ist ein Handelsgericht (Handelssenat des Landesgerichtes). -/
  handelsgericht : Bool
  deriving DecidableEq, Repr

def neu115 : Datum := ⟨2019, 1, 1⟩

/-- Tag der Kundmachung des BGBl. I Nr. 61/2019. -/
def kundmachung61von2019 : Datum := ⟨2019, 7, 22⟩

/-- Art. 5 BGBl. I Nr. 61/2019 Satz 2: Sprengel des Bezirksgerichts, das weiter zuständig bleibt, weil es sich vom 1. Jänner 2019 bis
zum 22. Juli 2019 (beide Tage eingeschlossen) für ein Verfahren nach § 115 Abs 2a oder 2b für zuständig erachtet hat.
@key 10001697/art5/t1 -/
def weiterZustaendigesBezirksgericht (befasst : Option (Datum × Nat)) : Option Nat :=
  befasst.bind fun b => if Datum.le neu115 b.1 && Datum.le b.1 kundmachung61von2019 then some b.2 else none

/-- § 115 Abs 4: Bezirksgericht am allgemeinen Gerichtsstand der ansuchenden Partei, soweit keine andere Vorschrift. -/
def abs4 (a : Antrag) : Gericht115 :=
  match a.besondereVorschrift with
  | some (s, art) => ⟨art, [s], false⟩
  | none => ⟨.bezirksgericht, a.ansuchende, false⟩

/-- § 115 Abs 1 bis 4.
@key 10001697/p115/abs1
@key 10001697/p115/abs2
@key 10001697/p115/abs2a/satz1
@key 10001697/p115/abs2a/satz2
@key 10001697/p115/abs2b/satz1
@key 10001697/p115/abs2b/satz2
@key 10001697/p115/abs3
@key 10001697/p115/abs4 -/
def kraftlosGericht (a : Antrag) : Gericht115 :=
  let neueRegel (neu : Gericht115) : Gericht115 :=
    if Datum.lt a.am neu115 then abs4 a
    else match weiterZustaendigesBezirksgericht a.bezirksgericht2019 with
      | some s => ⟨.bezirksgericht, [s], false⟩
      | none => neu
  match a.urkunde with
  | .staatsobligation s => ⟨.gerichtshofErsterInstanz, [s], false⟩
  | .wechsel z => ⟨.gerichtshofErsterInstanz, [z], true⟩
  | .wertpapierUnternehmen sitz zweig => neueRegel ⟨.gerichtshofErsterInstanz, sitz :: zweig.toList, false⟩
  | .inhaberpapierSonst orte => neueRegel ⟨.gerichtshofErsterInstanz, orte.head?.toList, false⟩
  | .sonstige => abs4 a

def antrag (u : Urkunde) (tag : Datum) (befasst : Option (Datum × Nat) := none) : Antrag := ⟨u, tag, none, [8], befasst⟩

/-- Art. 5 BGBl. I Nr. 61/2019: die Grenztage der Zuständigkeit schon befasster Bezirksgerichte. -/
theorem jnKraftlosUebergang2019 :
    weiterZustaendigesBezirksgericht (some (⟨2018, 12, 31⟩, 6)) = none ∧
      weiterZustaendigesBezirksgericht (some (⟨2019, 1, 1⟩, 6)) = some 6 ∧
      weiterZustaendigesBezirksgericht (some (⟨2019, 7, 22⟩, 6)) = some 6 ∧
      weiterZustaendigesBezirksgericht (some (⟨2019, 7, 23⟩, 6)) = none ∧ weiterZustaendigesBezirksgericht none = none ∧
      kraftlosGericht (antrag (.wertpapierUnternehmen 3 none) ⟨2019, 7, 22⟩ (some (⟨2019, 3, 1⟩, 6))) = ⟨.bezirksgericht, [6], false⟩ ∧
      kraftlosGericht (antrag (.inhaberpapierSonst [5]) ⟨2019, 7, 23⟩ (some (⟨2019, 7, 23⟩, 6))) =
        ⟨.gerichtshofErsterInstanz, [5], false⟩ ∧
      kraftlosGericht (antrag (.wechsel 2) ⟨2019, 3, 1⟩ (some (⟨2019, 3, 1⟩, 6))) = ⟨.gerichtshofErsterInstanz, [2], true⟩ := by decide

theorem jnKraftlosZustaendigkeit :
    kraftlosGericht (antrag (.staatsobligation 1) ⟨2026, 1, 1⟩) = ⟨.gerichtshofErsterInstanz, [1], false⟩ ∧
      kraftlosGericht (antrag (.wechsel 2) ⟨2026, 1, 1⟩) = ⟨.gerichtshofErsterInstanz, [2], true⟩ ∧
      kraftlosGericht (antrag (.wertpapierUnternehmen 3 (some 4)) ⟨2026, 1, 1⟩) = ⟨.gerichtshofErsterInstanz, [3, 4], false⟩ ∧
      kraftlosGericht (antrag (.wertpapierUnternehmen 3 none) ⟨2018, 12, 31⟩) = ⟨.bezirksgericht, [8], false⟩ ∧
      kraftlosGericht (antrag (.wertpapierUnternehmen 3 none) ⟨2019, 1, 1⟩) = ⟨.gerichtshofErsterInstanz, [3], false⟩ ∧
      kraftlosGericht (antrag (.inhaberpapierSonst [5, 6]) ⟨2026, 1, 1⟩) = ⟨.gerichtshofErsterInstanz, [5], false⟩ ∧
      kraftlosGericht (antrag (.inhaberpapierSonst [5]) ⟨2019, 1, 1⟩) = ⟨.gerichtshofErsterInstanz, [5], false⟩ ∧
      kraftlosGericht (antrag (.inhaberpapierSonst [5]) ⟨2018, 12, 31⟩) = ⟨.bezirksgericht, [8], false⟩ ∧
      kraftlosGericht (antrag .sonstige ⟨2026, 1, 1⟩) = ⟨.bezirksgericht, [8], false⟩ ∧
      kraftlosGericht { antrag .sonstige ⟨2026, 1, 1⟩ with besondereVorschrift := some (7, .gerichtshofErsterInstanz) } =
        ⟨.gerichtshofErsterInstanz, [7], false⟩ := by decide

end AustrianLawLean.JN.Kraftloserklaerung
