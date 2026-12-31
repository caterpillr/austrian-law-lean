import AustrianLawLean.StmkGPVG.Wahl

/-!
# Steiermärkisches Gemeinde-Personalvertretungsgesetz 1994: Dienstfreistellung und Bildungsfreistellung

@nicht-modelliert p38/abs1: Weisungsfreiheit und Benachteiligungsverbot
@nicht-modelliert p38/abs2: Ehrenamt
@nicht-modelliert p38/abs3: ‚notwendige freie Zeit‘ ist ein unbestimmter Begriff
@nicht-modelliert p38/abs4/satz2-4: Nominierungsrecht der Wählergruppen
@nicht-modelliert p38/abs5: dienstrechtliche Laufbahn
@nicht-modelliert p38/abs6: weitere Freistellungen im Ermessen des Dienstgebers
@nicht-modelliert p39/abs3: Art der Veranstaltung; Eingabe `geeignet`
@nicht-modelliert p39/abs4/satz2: Einvernehmen über den Zeitpunkt

Keine Rechtsauskunft. Siehe README.

Fassung: § 38 (`LST40007208`, seit 18. 6. 1994), § 39 (`LST40007209`, seit 18. 6. 1994), RIS, Gesetzesnummer `20000442`, abgefragt am
31. Dezember 2026. CC BY 4.0. Beide Paragraphen haben im Index keine frühere Fassung.

## Geltungsbeginn

Die §§ 38 und 39 stehen seit 18. Juni 1994 unverändert im Index. Das Modul rechnet Kalendertage erst ab dem 1. Jänner 2000; frühere Ereignisse beantwortet es mit `offen`.

## Zitate

* **§ 38 Abs 4:** „Auf Antrag des Dienststellenausschusses – besteht ein Zentralausschuß, auf dessen Antrag – sind vom Bürgermeister in Gemeinden mit mehr als 150 Bediensteten ein, in Gemeinden mit mehr als 700 Bediensteten zwei, in Gemeinden mit mehr als 3000 Bediensteten drei Personalvertreter und für je angefangene weitere 3000 Bedienstete ein weiterer Personalvertreter unter Fortzahlung des Diensteinkommens dienstfrei zu stellen.“
* **§ 39 Abs 1 und 2:** „bis zum Höchstausmaß von drei Wochen innerhalb einer Funktionsperiode unter Fortzahlung des Entgeltes.“
  „Die Dauer der Freistellung kann in Ausnahmefällen vom Dienstgeber bei Vorliegen eines Interesses an einer besonderen Ausbildung bis zu fünf Wochen ausgedehnt werden.“
* **§ 39 Abs 4 und 5:** „Der Personalvertreter hat den Dienstgeber mindestens vier Wochen vor Beginn des Zeitraumes, für den die Freistellung beabsichtigt ist, in Kenntnis zu setzen.“
  „so hat er nur in diesem Ausmaß einen Anspruch gemäß Abs.1 und 2, als der ausgeschiedene Personalvertreter noch keine Bildungsfreistellung in Anspruch genommen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **‚Für je angefangene weitere 3000‘ (§ 38 Abs 4):** ‚Weitere‘ zählt jenseits der ersten 3 000, und ‚mehr als 3000 … drei‘ bleibt: Drei sind
  es von 3 001 bis 6 000, vier ab 6 001. Die Gegenlesart (schon bei 3 001 ein vierter) ließe die Stufe ‚drei‘ leer.
* **Wochen in Tagen (§ 39):** Eine Woche Freistellung sind so viele Arbeitstage, wie die Person in der Woche Dienst hat (`tageJeWoche`).

## Rechtsprechung

Die Suche beim VwGH nach ‚GdPVG Stmk 1994‘ (31. Dezember 2026) ergab fünf Rechtssätze, darunter solche zu § 38 (Benachteiligungsverbot);
keiner betrifft die Zahl der Freigestellten oder § 39.

## Nicht modelliert

* Ob die Ausbildung eine ‚besondere‘ ist und ein Interesse besteht (§ 39 Abs 2): Eingabe `ausnahmefall`.
-/

-- Modultabelle: §§ 38 Abs 4, 39 Gemeinde-Personalvertretungsgesetz 1994, Steiermark (Dienstfreistellung, Bildungsfreistellung) | `stmkgpvg_dienstfrei_stufen`, `stmkgpvg_bildung_grenzen`

namespace AustrianLawLean.StmkGPVG.Freistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkGPVG.Wahl

/-- Ab diesem Tag rechnet das Modul Kalendertage (`Datum.toTag`; das Gesetz steht seit 1994 im Index). -/
def inkraft : Datum := ⟨2000, 1, 1⟩

/-- § 38 Abs 4: Zahl der auf Antrag dienstfrei zu stellenden Personalvertreter in einer Gemeinde mit `n` Bediensteten. Bis 150 keiner nach
    Abs 4 (weitere nach Abs 6 im Ermessen). @key p38/abs4/satz1 -/
def dienstfreiGestellt (n : Nat) : Nat :=
  if n ≤ 150 then 0
  else if n ≤ 700 then 1
  else if n ≤ 3000 then 2
  else 3 + (n - 3001) / 3000

/-- Was § 39 Abs 1 und 2 für eine beantragte Freistellung geben, in Arbeitstagen. -/
inductive Anspruch where
  /-- `anspruch`: Tage, auf die ein Anspruch besteht (bis drei Wochen je Funktionsperiode). `ausdehnung`: die weiteren beantragten Tage
      bis höchstens fünf Wochen. `darueber`: beantragte Tage, für die § 39 keine Freistellung gibt. `ausdehnbar`: ob der Dienstgeber die
      `ausdehnung` nach Abs 2 gewähren kann. -/
  | tage (anspruch ausdehnung darueber : Nat) (ausdehnbar : Wertung)
  /-- Nicht entschieden (Eignung der Veranstaltung nach Abs 3 offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 1, 2 und 5: `bisher` sind die in dieser Funktionsperiode schon genommenen Tage, bei dauernd Nachgerückten einschließlich der
    Tage, die der ausgeschiedene Personalvertreter genommen hat (Abs 5). `geeignet` ist die Wertung nach Abs 3, `ausnahmefall` die nach Abs 2.
    `none` bei unmöglichen Zahlen (keine oder mehr als sieben Arbeitstage je Woche, mehr als fünf Wochen schon genommen).
    @key p39/abs1 @key p39/abs2 @key p39/abs5 -/
def bildungsfreistellung (tageJeWoche bisher beantragt : Nat) (geeignet ausnahmefall : Wertung) : Option Anspruch :=
  if tageJeWoche = 0 ∨ 7 < tageJeWoche ∨ 5 * tageJeWoche < bisher then none
  else some <|
    match geeignet with
    | .nein => .tage 0 0 beantragt .nein
    | .offen => .offen
    | .ja =>
      let anspruch := min beantragt (3 * tageJeWoche - bisher)
      let ausdehnung := min (beantragt - anspruch) (5 * tageJeWoche - bisher - anspruch)
      .tage anspruch ausdehnung (beantragt - anspruch - ausdehnung) (if ausdehnung = 0 then .nein else ausnahmefall)

/-- § 39 Abs 4: die Mitteilung mindestens vier Wochen vor Beginn des Zeitraums. @key p39/abs4/satz1 -/
def mitteilungRechtzeitig (beginn mitteilung : Datum) : Wertung :=
  if Datum.lt beginn inkraft then .offen else spaetestensVor beginn mitteilung 28

/-- **Über fünf Wochen geht es nie:** Anspruch und Ausdehnung zusammen überschreiten die fünf Wochen abzüglich des Verbrauchs nicht,
    auch nicht im Ausnahmefall. -/
theorem stmkgpvg_nie_ueber_fuenf_wochen (t b n x y z : Nat) (g a w : Wertung)
    (h : bildungsfreistellung t b n g a = some (.tage x y z w)) : x + y ≤ 5 * t - b := by
  unfold bildungsfreistellung at h
  split at h
  · exact absurd h (by simp)
  · cases g <;> simp only [Option.some.injEq, Anspruch.tage.injEq, reduceCtorEq] at h <;> omega

/-- Die Stufen: 150, 151, 700, 701, 3 000, 3 001, 6 000, 6 001. -/
theorem stmkgpvg_dienstfrei_stufen :
    dienstfreiGestellt 150 = 0 ∧ dienstfreiGestellt 151 = 1 ∧ dienstfreiGestellt 700 = 1 ∧ dienstfreiGestellt 701 = 2 ∧
    dienstfreiGestellt 3000 = 2 ∧ dienstfreiGestellt 3001 = 3 ∧ dienstfreiGestellt 6000 = 3 ∧ dienstfreiGestellt 6001 = 4 := by
  decide

/-- Bei Fünftagewoche und zehn verbrauchten Tagen: fünf Tage sind Anspruch; ein sechster ist Ausdehnung, die der Dienstgeber nur im
    Ausnahmefall gewähren kann. Bei 16 beantragten sind es 5 Anspruch, 10 Ausdehnung, 1 darüber. Nachgerückte erben den Verbrauch. -/
theorem stmkgpvg_bildung_grenzen :
    bildungsfreistellung 5 10 5 .ja .nein = some (.tage 5 0 0 .nein) ∧
    bildungsfreistellung 5 10 6 .ja .nein = some (.tage 5 1 0 .nein) ∧
    bildungsfreistellung 5 10 6 .ja .ja = some (.tage 5 1 0 .ja) ∧
    bildungsfreistellung 5 10 16 .ja .offen = some (.tage 5 10 1 .offen) ∧
    bildungsfreistellung 5 25 3 .ja .ja = some (.tage 0 0 3 .nein) ∧
    bildungsfreistellung 5 0 5 .nein .ja = some (.tage 0 0 5 .nein) ∧
    bildungsfreistellung 5 0 5 .offen .nein = some .offen ∧ bildungsfreistellung 0 0 1 .ja .ja = none ∧
    bildungsfreistellung 8 0 1 .ja .ja = none ∧ bildungsfreistellung 5 26 1 .ja .ja = none := by
  decide

set_option maxRecDepth 100000 in
/-- Beginn am 28. Mai 2027: Mitteilung am 30. April rechtzeitig, am 1. Mai zu spät. -/
theorem stmkgpvg_mitteilung_frist :
    mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 4, 30⟩ = .ja ∧ mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 1⟩ = .nein := by
  decide

set_option maxRecDepth 100000 in
/-- Sieben Arbeitstage je Woche sind eine mögliche Eingabe. -/
theorem stmkgpvg_bildung_sieben_tage :
    bildungsfreistellung 7 0 1 .ja .nein = some (.tage 1 0 0 .nein) := by
  decide +kernel

end AustrianLawLean.StmkGPVG.Freistellung
