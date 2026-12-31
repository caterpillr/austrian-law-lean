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

/-- Was § 39 Abs 1 und 2 für eine beantragte Freistellung gibt. -/
inductive Anspruch where
  /-- Anspruch nach Abs 1. -/
  | anspruch
  /-- Über drei bis fünf Wochen: Der Dienstgeber kann ausdehnen (Abs 2). -/
  | kannAusdehnen
  /-- Nur ein Teil des Beantragten ist gedeckt: Anspruch auf die restlichen `tage` bis zu drei Wochen. -/
  | teilweise (tage : Nat)
  /-- Keine Freistellung nach § 39 in diesem Umfang. -/
  | keine
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 1, 2 und 5: `bisher` sind die in dieser Funktionsperiode schon genommenen Tage, bei dauernd Nachgerückten einschließlich der
    Tage, die der ausgeschiedene Personalvertreter genommen hat (Abs 5). `geeignet` ist die Wertung nach Abs 3, `ausnahmefall` die nach Abs 2.
    `none` ohne Arbeitstage je Woche. @key p39/abs1 @key p39/abs2 @key p39/abs5 -/
def bildungsfreistellung (tageJeWoche bisher beantragt : Nat) (geeignet ausnahmefall : Wertung) : Option Anspruch :=
  if tageJeWoche = 0 ∨ 7 < tageJeWoche then none
  else some <|
    match geeignet with
    | .nein => .keine
    | g =>
      let rest : Anspruch := if bisher < 3 * tageJeWoche then .teilweise (3 * tageJeWoche - bisher) else .keine
      if bisher + beantragt ≤ 3 * tageJeWoche then (match g with | .ja => .anspruch | _ => .offen)
      else if bisher + beantragt ≤ 5 * tageJeWoche ∧ ausnahmefall ≠ .nein then
        (match g, ausnahmefall with | .ja, .ja => .kannAusdehnen | _, _ => .offen)
      else (match g with | .ja => rest | _ => .offen)

/-- § 39 Abs 4: die Mitteilung mindestens vier Wochen vor Beginn des Zeitraums. @key p39/abs4/satz1 -/
def mitteilungRechtzeitig (beginn mitteilung : Datum) : Wertung :=
  if Datum.lt beginn inkraft then .offen else spaetestensVor beginn mitteilung 28

/-- **Über fünf Wochen wird der Antrag nie als Ganzes gewährt**, auch nicht im Ausnahmefall. -/
theorem stmkgpvg_nie_ueber_fuenf_wochen (t b n : Nat) (g a : Wertung) (h : 5 * t < b + n) :
    bildungsfreistellung t b n g a ≠ some .anspruch ∧ bildungsfreistellung t b n g a ≠ some .kannAusdehnen := by
  have h3 : ¬(b + n ≤ 3 * t) := by omega
  have h5 : ¬(b + n ≤ 5 * t) := by omega
  unfold bildungsfreistellung
  by_cases h0 : t = 0 ∨ 7 < t
  · simp [h0]
  · by_cases hr : b < 3 * t <;> cases g <;> simp [h0, h3, h5, hr]

/-- Die Stufen: 150, 151, 700, 701, 3 000, 3 001, 6 000, 6 001. -/
theorem stmkgpvg_dienstfrei_stufen :
    dienstfreiGestellt 150 = 0 ∧ dienstfreiGestellt 151 = 1 ∧ dienstfreiGestellt 700 = 1 ∧ dienstfreiGestellt 701 = 2 ∧
    dienstfreiGestellt 3000 = 2 ∧ dienstfreiGestellt 3001 = 3 ∧ dienstfreiGestellt 6000 = 3 ∧ dienstfreiGestellt 6001 = 4 := by
  decide

/-- Bei Fünftagewoche: 15 Tage Anspruch, der 16. nur im Ausnahmefall, der 26. gar nicht; Nachgerückte erben den Verbrauch. -/
theorem stmkgpvg_bildung_grenzen :
    bildungsfreistellung 5 10 5 .ja .nein = some .anspruch ∧ bildungsfreistellung 5 10 6 .ja .nein = some (.teilweise 5) ∧
    bildungsfreistellung 5 10 6 .ja .ja = some .kannAusdehnen ∧ bildungsfreistellung 5 15 10 .ja .ja = some .kannAusdehnen ∧
    bildungsfreistellung 5 15 11 .ja .ja = some .keine ∧
    bildungsfreistellung 5 10 16 .ja .ja = some (.teilweise 5) ∧ bildungsfreistellung 5 0 5 .nein .ja = some .keine ∧
    bildungsfreistellung 5 0 5 .offen .nein = some .offen ∧ bildungsfreistellung 0 0 1 .ja .ja = none := by
  decide

set_option maxRecDepth 100000 in
/-- Beginn am 28. Mai 2027: Mitteilung am 30. April rechtzeitig, am 1. Mai zu spät. -/
theorem stmkgpvg_mitteilung_frist :
    mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 4, 30⟩ = .ja ∧ mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 1⟩ = .nein := by
  decide

end AustrianLawLean.StmkGPVG.Freistellung
