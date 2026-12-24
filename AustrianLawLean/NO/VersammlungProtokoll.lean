import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beurkundung von Beratungen und Beschlüssen (§ 87 NO)

Was steht im notariellen Protokoll einer Versammlung, wer muss es unterschreiben und was gilt, wenn jemand nicht unterschreibt?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 87 (`NOR40154372`).

Zitate:
* **§ 87 NO:**
  * § 87 Abs 1 Satz 1: „Über Beratungen und Beschlüsse hat der Notar ein Protokoll aufzunehmen, in dem er Ort und Zeit sowie den Inhalt der Beratungen und der Beschlüsse und alle in seiner Gegenwart vorgekommenen Ereignisse und abgegebenen Erklärungen anzuführen hat, soweit diese Ereignisse und Erklärungen für die Beurteilung der Regelmäßigkeit des Vorganges von Bedeutung sind.“
  * § 87 Abs 1 Satz 2: „Das Protokoll und die Beurkundung sind auf Papier oder in elektronischer Form zu erstellen und zu unterfertigen.“
  * § 87 Abs 2 Satz 1: „Das Protokoll ist vom Vorsitzenden, der die Beratung oder Beschlußfassung geleitet hat, wenn aber niemand den Vorsitz geführt hat, von allen Teilnehmern zu unterschreiben.“
  * § 87 Abs 2 Satz 2: „Unterbleibt diese Unterfertigung, so hat der Notar die dafür maßgeblichen Gründe im Protokoll anzuführen.“
  * § 87 Abs 2 Satz 3: „Auf die Wirksamkeit der Beurkundung hat das Fehlen dieser Unterfertigung keinen Einfluss.“
  * § 87 Abs 3 Satz 1: „Sofern die Voraussetzungen hiezu vorliegen (§ 55), ist auf Verlangen des Vorsitzenden anzugeben, ob der Notar den Vorsitzenden oder andere in der Versammlung anwesende Personen kennt oder auf welche Art ihm die Identität bestätigt worden ist.“
  * § 87 Abs 3 Satz 2: „Außer diesem Fall haftet der Notar nicht für die Identität der in dem Protokoll genannten Personen.“
  * § 87 Abs 4: „Die in Urschrift zu erteilende Beurkundung kann sich auf einzelne Teile des Protokolles beschränken; dies ist in der Beurkundung ersichtlich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §87‘ (1 Treffer, gelesen). VwGH: ‚NO §87‘ (0 Treffer). Nicht abgefragt: VfGH.

* § 87, OGH **RS0112048** (`ECLI:AT:OGH0002:1999:RS0112048`, 6Ob23/99x): Fertigen nur die Mehrheitsgesellschafter einen Notariatsakt, wird die Satzungsänderung mangels notarieller Beurkundung nach § 49 Abs 1 GmbHG nicht eingetragen. Einordnung: GmbH-Recht, nicht hier gerechnet (`AustrianLawLean.GmbHG.Vertragsaenderung49`).

## Spannungen

**Wortlautfragen:**
* § 87 Abs 2 Satz 3 erklärt das Fehlen der Unterfertigung für ohne Einfluss auf die Wirksamkeit; Satz 2 verlangt dennoch, die Gründe anzuführen.

## Befunde

* **Unterschrift** vom Vorsitzenden, ohne Vorsitz von allen Teilnehmern; fehlt sie, hält der Notar die Gründe im Protokoll fest (`no_versammlung_unterschrift`). Nach § 87 Abs 2 Satz 3 wird die Beurkundung dadurch nicht unwirksam.
* **Protokoll:** Ort, Zeit, Beratungen und Beschlüsse gehören immer hinein, Ereignisse und Erklärungen, soweit sie für die Regelmäßigkeit bedeutsam sind (`no_versammlung_inhalt`).

## Annahmen

* Ob Ereignisse und Erklärungen für die Regelmäßigkeit des Vorgangs von Bedeutung sind, ist Wertung. Die Funktionen gelten ab 1. September 2013; davor `none`.

## Nicht modelliert

* @nicht-modelliert p87/abs2/satz3: Das Fehlen der Unterschrift ändert an der Wirksamkeit nichts; es gibt nichts zu rechnen.
* Die Folgen eines unvollständigen Protokolls (dazu schweigt § 87; § 76 Abs 2 gilt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 87 NO (Protokoll von Versammlungen und Beschlüssen, Unterschriften, Identität, Teilbeurkundung), OGH RS0112048 | `no_versammlung_unterschrift`, `no_versammlung_inhalt`

namespace AustrianLawLean.NO.VersammlungProtokoll

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-- Der Inhalt des Protokolls. -/
structure Protokoll87 where
  ortUndZeit : Bool
  inhaltDerBeratungenUndBeschluesse : Bool
  /-- Alle in Gegenwart des Notars vorgekommenen Ereignisse und Erklärungen. -/
  ereignisseUndErklaerungen : Bool
  /-- Diese sind für die Beurteilung der Regelmäßigkeit von Bedeutung. -/
  fuerRegelmaessigkeitBedeutsam : Wertung
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Satz 1:** Fehlt etwas Vorgeschriebenes im Protokoll? Ort und Zeit sowie Beratungen und Beschlüsse immer; Ereignisse und Erklärungen nur, soweit für die Regelmäßigkeit bedeutsam.
    * @key p87/abs1/satz1 -/
def protokollVollstaendig87 (stichtag : Datum) (p : Protokoll87) : Option Wertung :=
  abFassung ⟨2013, 9, 1⟩ stichtag
    (Wertung.und (Wertung.ofBool (p.ortUndZeit && p.inhaltDerBeratungenUndBeschluesse))
      (Wertung.oder (Wertung.ofBool p.ereignisseUndErklaerungen) (Wertung.nicht p.fuerRegelmaessigkeitBedeutsam)))

/-- **§ 87 Abs 1 Satz 2:** Protokoll und Beurkundung auf Papier oder elektronisch, unterfertigt.
    * @key p87/abs1/satz2 -/
def formProtokoll87 (stichtag : Datum) (papierOderElektronisch unterfertigt : Bool) : Option Bool :=
  abFassung ⟨2013, 9, 1⟩ stichtag (papierOderElektronisch && unterfertigt)

/-- Wer unterschreibt. -/
inductive Zeichnende87 where
  | vorsitzender | alleTeilnehmer
  deriving DecidableEq, Repr

/-- **§ 87 Abs 2 Satz 1:** Der Vorsitzende, der geleitet hat; ohne Vorsitz alle Teilnehmer.
    * @key p87/abs2/satz1 -/
def zuUnterschreiben87 (stichtag : Datum) (jemandHatGeleitet : Bool) : Option Zeichnende87 :=
  abFassung ⟨2013, 9, 1⟩ stichtag (if jemandHatGeleitet then .vorsitzender else .alleTeilnehmer)

/-- **§ 87 Abs 2 Satz 2:** Muss der Notar Gründe im Protokoll anführen? Ja, wenn die nach Satz 1 verlangte Unterschrift unterbleibt: mit Vorsitz die des Vorsitzenden, ohne Vorsitz die aller Teilnehmer.
    * @key p87/abs2/satz2 -/
def gruendeAnzufuehren87 (stichtag : Datum) (jemandHatGeleitet vorsitzenderUnterschrieben alleTeilnehmerUnterschrieben : Bool) : Option Bool :=
  (zuUnterschreiben87 stichtag jemandHatGeleitet).map (fun z => match z with
    | .vorsitzender => !vorsitzenderUnterschrieben
    | .alleTeilnehmer => !alleTeilnehmerUnterschrieben)

/-- **§ 87 Abs 3:** Identität: auf Verlangen des Vorsitzenden angeben (wenn § 55 vorliegt); sonst haftet der Notar nicht für die Identität der genannten Personen.
    * @key p87/abs3/satz1
    * @key p87/abs3/satz2 -/
def haftungIdentitaet87 (stichtag : Datum) (aufVerlangenAngegeben : Bool) : Option Ausgang :=
  abFassung ⟨2013, 9, 1⟩ stichtag (if aufVerlangenAngegeben then .nichtGeregelt else .ausgeschlossen)

/-- **§ 87 Abs 4:** Die Urschrift der Beurkundung darf auf Teile des Protokolls beschränkt sein, wenn das ersichtlich gemacht ist.
    * @key p87/abs4 -/
def teilBeurkundung87 (stichtag : Datum) (nurTeile ersichtlichGemacht : Bool) : Option Bool :=
  abFassung ⟨2013, 9, 1⟩ stichtag (!nurTeile || ersichtlichGemacht)

theorem no_versammlung_unterschrift :
    zuUnterschreiben87 ⟨2026, 12, 24⟩ true = some .vorsitzender ∧ zuUnterschreiben87 ⟨2026, 12, 24⟩ false = some .alleTeilnehmer ∧ zuUnterschreiben87 ⟨2013, 8, 31⟩ true = none ∧ zuUnterschreiben87 ⟨2013, 9, 1⟩ true = some .vorsitzender ∧
    gruendeAnzufuehren87 ⟨2026, 12, 24⟩ true false true = some true ∧ gruendeAnzufuehren87 ⟨2026, 12, 24⟩ true true false = some false ∧
    gruendeAnzufuehren87 ⟨2026, 12, 24⟩ false true false = some true ∧ gruendeAnzufuehren87 ⟨2026, 12, 24⟩ false false true = some false ∧ gruendeAnzufuehren87 ⟨2013, 8, 31⟩ true false false = none ∧
    haftungIdentitaet87 ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧ haftungIdentitaet87 ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧ haftungIdentitaet87 ⟨2013, 8, 31⟩ true = none := by decide

theorem no_versammlung_inhalt :
    protokollVollstaendig87 ⟨2026, 12, 24⟩ ⟨true, true, true, .ja⟩ = some .ja ∧ protokollVollstaendig87 ⟨2026, 12, 24⟩ ⟨false, true, true, .ja⟩ = some .nein ∧ protokollVollstaendig87 ⟨2026, 12, 24⟩ ⟨true, false, true, .ja⟩ = some .nein ∧
    protokollVollstaendig87 ⟨2026, 12, 24⟩ ⟨true, true, false, .ja⟩ = some .nein ∧ protokollVollstaendig87 ⟨2026, 12, 24⟩ ⟨true, true, false, .nein⟩ = some .ja ∧ protokollVollstaendig87 ⟨2026, 12, 24⟩ ⟨true, true, false, .offen⟩ = some .offen ∧
    protokollVollstaendig87 ⟨2013, 8, 31⟩ ⟨true, true, true, .ja⟩ = none ∧
    formProtokoll87 ⟨2026, 12, 24⟩ true true = some true ∧ formProtokoll87 ⟨2026, 12, 24⟩ false true = some false ∧ formProtokoll87 ⟨2026, 12, 24⟩ true false = some false ∧ formProtokoll87 ⟨2013, 8, 31⟩ true true = none ∧
    teilBeurkundung87 ⟨2026, 12, 24⟩ true true = some true ∧ teilBeurkundung87 ⟨2026, 12, 24⟩ true false = some false ∧ teilBeurkundung87 ⟨2026, 12, 24⟩ false false = some true ∧ teilBeurkundung87 ⟨2013, 8, 31⟩ true true = none := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_VersammlungProtokoll :
    protokollVollstaendig87 ⟨2013, 9, 1⟩ ⟨true, true, true, .ja⟩ = some .ja ∧
    formProtokoll87 ⟨2013, 9, 1⟩ true true = some true ∧
    gruendeAnzufuehren87 ⟨2013, 9, 1⟩ true false false = some true ∧
    haftungIdentitaet87 ⟨2013, 9, 1⟩ false = some .ausgeschlossen := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn2_VersammlungProtokoll :
    teilBeurkundung87 ⟨2013, 9, 1⟩ true true = some true := by decide

end AustrianLawLean.NO.VersammlungProtokoll
