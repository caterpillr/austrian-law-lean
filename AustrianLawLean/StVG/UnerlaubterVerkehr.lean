import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung

/-!
# Unerlaubter Verkehr mit Gefangenen (§ 180a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 180a (`NOR40139151`). Frühere Fassungen: `NOR40079554` (2007 bis 2009), `NOR40114298` (2010 bis 31. August 2012).

Zitate:
* **§ 180a StVG:**
  * § 180a Abs 1 Satz 1: „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 1 000 Euro, im Wiederholungsfall bis zu 2 000 Euro zu bestrafen, wer vorsätzlich in ungesetzlicher Weise“
  * § 180a Abs 1 Z 1: „mit einer Person, die sich in vorläufiger Verwahrung oder in ordentlicher Untersuchungshaft befindet, mit einem Strafgefangenen oder einem in einer Justizanstalt zum Vollzug einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme Untergebrachten schriftlich oder mündlich verkehrt oder sich auf andere Weise verständigt oder“
  * § 180a Abs 1 Z 2: „Geld oder Gegenstände einer der in der Z 1 bezeichneten Personen übermittelt oder von einer solchen Person empfängt.“
  * § 180a Abs 2: „Der Versuch ist strafbar.“
  * § 180a Abs 3 Satz 1: „Die Strafvollzugsbediensteten sind zur Feststellung der Identität einer bei einer Verwaltungsübertretung nach Abs. 1 auf frischer Tat betretenen Person ermächtigt.“
  * § 180a Abs 3 Satz 2: „Die Bestimmungen des § 35 Abs. 2 und 3 des Sicherheitspolizeigesetzes, BGBl. Nr. 566/1991, gelten sinngemäß.“
  * § 180a Abs 4: „Ist die Identität einer bei einer Verwaltungsübertretung nach Abs. 1 auf frischer Tat betretenen Person nicht feststellbar, so dürfen die Strafvollzugsbediensteten die Person zum Zweck ihrer unverzüglichen Vorführung vor die Behörde (Abs. 5) festnehmen, soweit diese Maßnahme zu Art und Gewicht der Verwaltungsübertretung nicht außer Verhältnis steht.“
  * § 180a Abs 5: „Die Untersuchung und Bestrafung der Verwaltungsübertretung steht der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, aber der Landespolizeidirektion zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS): Justiz, § 180a 0 Treffer; die Volltextsuche nach „§ 180a StVG“ in den Entscheidungstexten ergab 0 Treffer. Andere Gerichte nicht abgefragt.

## Spannungen

Keine.

## Befunde

* **Nachrang (`stvgVerwaltungsstrafe`):** Die Verwaltungsübertretung besteht nur, wenn die Tat keine gerichtlich strafbare Handlung ist; sie setzt Vorsatz voraus, und der Versuch ist strafbar.
* **Wer geschützt ist (`stvgVerkehrMitUntergebrachten`):** Bei Untergebrachten nur, wer in einer Justizanstalt angehalten wird, nicht in einer Krankenanstalt.
* **Strafhöhe (`stvgGeldstrafeHoechst`):** bis 2009 726 Euro, ab 2010 1 000 Euro, im Wiederholungsfall 2 000 Euro.

**Annahmen:** ‚In ungesetzlicher Weise‘ ist eine Wertung, die nach den Regeln des StVG und der StPO (Untersuchungshaft) zu beurteilen ist. Vor dem 1. Jänner 2007 gibt das Modul keine Antwort.

## Nicht modelliert

* @nicht-modelliert p180a/abs3/satz2: sinngemäße Geltung von § 35 Abs 2 und 3 des Sicherheitspolizeigesetzes, dort geregelte Pflichten bei der Identitätsfeststellung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 180a StVG (Verwaltungsstrafe für unerlaubten Verkehr mit Gefangenen, Identitätsfeststellung, Festnahme) | `stvgVerwaltungsstrafe`, `stvgGeldstrafeHoechst`

namespace AustrianLawLean.StVG.UnerlaubterVerkehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Geltung

/-- Frühester gelesener Stand des § 180a. -/
def standP180a : Datum := ⟨2007, 1, 1⟩

/-- Die Person, mit der der Kontakt stattfindet. -/
inductive Person where
  /-- In vorläufiger Verwahrung oder Untersuchungshaft. -/
  | untersuchungshaft
  | strafgefangener
  /-- In einer Justizanstalt zum Vollzug einer vorbeugenden Maßnahme untergebracht. -/
  | untergebrachtInJustizanstalt
  /-- Untergebracht, aber nicht in einer Justizanstalt (etwa in einer Krankenanstalt). -/
  | untergebrachtAnderswo
  | sonstige
  deriving DecidableEq, Repr

/-- Gehört die Person zum Kreis des Abs 1 Z 1? -/
def erfasst : Person → Bool
  | .untersuchungshaft | .strafgefangener | .untergebrachtInJustizanstalt => true
  | .untergebrachtAnderswo | .sonstige => false

/-- § 180a Abs 1 und 2: Liegt eine Verwaltungsübertretung vor? `gerichtlichStrafbar`: die Tat ist eine in die Zuständigkeit der Gerichte fallende strafbare Handlung; `verstaendigtSich`: verkehrt schriftlich, mündlich oder auf andere Weise;
    `uebergibtOderEmpfaengt`: Geld oder Gegenstände; `vollendetOderVersucht`: die Tat ist vollendet oder versucht.
@key p180a/abs1/satz1
@key p180a/abs1/z1
@key p180a/abs1/z2
@key p180a/abs2 -/
def uebertretung (tag : Datum) (gerichtlichStrafbar vorsaetzlich ungesetzlich verstaendigtSich uebergibtOderEmpfaengt vollendetOderVersucht : Wertung) (p : Person) : Option Folge :=
  if !seit standP180a tag then none
  else some (Folge.wenn (Wertung.und (Wertung.ofBool (erfasst p))
    (Wertung.und (Wertung.nicht gerichtlichStrafbar)
      (Wertung.und vorsaetzlich
        (Wertung.und ungesetzlich
          (Wertung.und (Wertung.oder verstaendigtSich uebergibtOderEmpfaengt) vollendetOderVersucht))))))

/-- § 180a Abs 1: Höchststrafe in Cent. Bis 31. Dezember 2009 726 Euro ohne Stufe für Wiederholung.
@key p180a/abs1/satz1 -/
def geldstrafeHoechstCent (tag : Datum) (wiederholung : Bool) : Option Nat :=
  (fassungAb standP180a ⟨2010, 1, 1⟩ tag).map fun
    | .alt => 72600
    | .neu => if wiederholung then 200000 else 100000

/-- § 180a Abs 3 Satz 1: Dürfen Strafvollzugsbedienstete die Identität feststellen? Nur bei Betretung auf frischer Tat.
@key p180a/abs3/satz1 -/
def identitaetFeststellen (tag : Datum) (aufFrischerTatBetreten : Bool) : Option Folge :=
  if !seit standP180a tag then none
  else some (Folge.angeordnet (Wertung.ofBool aufFrischerTatBetreten))

/-- § 180a Abs 4: Festnahme zur Vorführung: bei Betretung auf frischer Tat, wenn die Identität nicht feststellbar ist und die Maßnahme nicht außer Verhältnis steht. Wurde die Person nicht auf frischer Tat betreten, regelt der Absatz nichts.
@key p180a/abs4 -/
def festnahme (tag : Datum) (aufFrischerTatBetreten identitaetFeststellbar : Bool) (ausserVerhaeltnis : Wertung) : Option Folge :=
  if !seit standP180a tag then none
  else if !aufFrischerTatBetreten then some .nichtGeregelt
  else some (Folge.wenn (Wertung.und (Wertung.ofBool (!identitaetFeststellbar)) (Wertung.nicht ausserVerhaeltnis)))

/-- Wer untersucht und bestraft. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  /-- Bis 31. August 2012. -/
  | bundespolizeibehoerde
  deriving DecidableEq, Repr

/-- § 180a Abs 5: Zuständige Behörde. `imGebietMitEigenerPolizeibehoerde`: Gemeinde, für die die Landespolizeidirektion (bis August 2012: eine Bundespolizeibehörde) zugleich Sicherheitsbehörde erster Instanz ist.
@key p180a/abs5 -/
def behoerde (tag : Datum) (imGebietMitEigenerPolizeibehoerde : Bool) : Option Behoerde :=
  (fassungAb standP180a ⟨2012, 9, 1⟩ tag).map fun f =>
    if !imGebietMitEigenerPolizeibehoerde then .bezirksverwaltungsbehoerde
    else match f with
      | .alt => .bundespolizeibehoerde
      | .neu => .landespolizeidirektion

/-! ## Grenzfälle -/

/-- § 180a Abs 1 und 2. -/
theorem stvgVerwaltungsstrafe :
    uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .ja .nein .ja .strafgefangener = some .besteht
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .nein .ja .ja .untersuchungshaft = some .besteht
      ∧ uebertretung ⟨2026, 12, 1⟩ .ja .ja .ja .ja .ja .ja .strafgefangener = some .ausgeschlossen
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .nein .ja .ja .ja .ja .strafgefangener = some .ausgeschlossen
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .nein .ja .ja .ja .strafgefangener = some .ausgeschlossen
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .nein .nein .ja .strafgefangener = some .ausgeschlossen
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .ja .nein .nein .strafgefangener = some .ausgeschlossen
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .offen .ja .nein .ja .strafgefangener = some .offen
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .ja .nein .ja .sonstige = some .ausgeschlossen
      ∧ uebertretung ⟨2006, 12, 31⟩ .nein .ja .ja .ja .ja .ja .strafgefangener = none := by decide

/-- Untergebrachte: nur in Justizanstalten. -/
theorem stvgVerkehrMitUntergebrachten :
    uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .ja .nein .ja .untergebrachtInJustizanstalt = some .besteht
      ∧ uebertretung ⟨2026, 12, 1⟩ .nein .ja .ja .ja .nein .ja .untergebrachtAnderswo = some .ausgeschlossen := by decide

/-- Strafhöhe und Stichtage. -/
theorem stvgGeldstrafeHoechst :
    geldstrafeHoechstCent ⟨2009, 12, 31⟩ false = some 72600 ∧ geldstrafeHoechstCent ⟨2009, 12, 31⟩ true = some 72600
      ∧ geldstrafeHoechstCent ⟨2010, 1, 1⟩ false = some 100000 ∧ geldstrafeHoechstCent ⟨2010, 1, 1⟩ true = some 200000
      ∧ geldstrafeHoechstCent ⟨2006, 12, 31⟩ false = none := by decide

/-- Identität, Festnahme und Behörde. -/
theorem stvgIdentitaetUndBehoerde :
    identitaetFeststellen ⟨2026, 12, 1⟩ true = some .besteht ∧ identitaetFeststellen ⟨2026, 12, 1⟩ false = some .nichtGeregelt
      ∧ identitaetFeststellen ⟨2006, 12, 31⟩ true = none
      ∧ festnahme ⟨2026, 12, 1⟩ true false .nein = some .besteht ∧ festnahme ⟨2026, 12, 1⟩ true true .nein = some .ausgeschlossen
      ∧ festnahme ⟨2026, 12, 1⟩ true false .ja = some .ausgeschlossen ∧ festnahme ⟨2026, 12, 1⟩ false false .nein = some .nichtGeregelt
      ∧ festnahme ⟨2026, 12, 1⟩ true false .offen = some .offen ∧ festnahme ⟨2006, 12, 31⟩ true false .nein = none
      ∧ behoerde ⟨2012, 8, 31⟩ true = some .bundespolizeibehoerde ∧ behoerde ⟨2012, 9, 1⟩ true = some .landespolizeidirektion
      ∧ behoerde ⟨2026, 12, 1⟩ false = some .bezirksverwaltungsbehoerde ∧ behoerde ⟨2006, 12, 31⟩ false = none := by decide

/-- Am ersten Tag des ältesten gelesenen Stands gibt es eine Antwort. -/
theorem stvgUnerlaubterVerkehrStand :
    identitaetFeststellen ⟨2007, 1, 1⟩ true = some .besteht := by decide

end AustrianLawLean.StVG.UnerlaubterVerkehr
