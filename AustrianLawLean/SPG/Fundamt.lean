import AustrianLawLean.ABGB.Fund
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Was macht das Fundamt mit einer gefundenen Sache? (§ 42a SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 42a (`NOR40185358`) in Kraft ab 1. August 2016.

* **Verloren:** Meldet sich der Eigentümer, bekommt er die Sache vom Fundamt.
* **Bekanntgabe:** Funde über 100 Euro macht das Fundamt öffentlich bekannt, Funde über 1 000 Euro in größerem Umfang.
* **Gefunden:** Meldet sich niemand, bekommt der Finder die Sache, wenn er rechtzeitig kommt.
* **Vorsicht bei Funden bis 100 Euro:** Der Finder hat nur sechs Wochen, und das Gesetz verlangt dafür keine Verständigung.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 42a SPG. Es gab keine Treffer.

## Befunde

* **Sechs Wochen ohne Warnung** (`spg_finder_abholfrist`): Bei einem Wert bis 100 Euro läuft die Frist von selbst, sobald ein halbes Jahr seit der Anzeige vorbei ist. Erst bei mehr als 100 Euro muss das Fundamt den Finder verständigen, und er hat ab dann zwei Monate.
* **Ohne Verständigung kein Verfall** (`spg_finder_abholfrist`): Bei mehr als 100 Euro beginnt die Frist erst damit.
* **Genau 100 und 1 000 Euro** (`spg_fund_bekanntgabe`): Beide Grenzen müssen überschritten sein.

## Auslegung

* **Beginn der Anwartschaft:** Das Modell nimmt an, dass der Finder sie mit Ablauf der Frist nach § 395 ABGB erwirbt: ein halbes Jahr oder ein Jahr nach der Anzeige.
* **Wert:** Für die Frist nach dem ABGB zählt der Wert beim Fund. Ob für das Fundamt derselbe Wert zählt, sagt § 42a nicht; das Modell nimmt es an.
* **Letzter Tag:** Er zählt noch mit. Fällt er auf ein Wochenende oder einen Feiertag, antwortet das Modell bis zum nächsten Werktag `offen`: Ob sich die Frist verlängert, sagt § 42a nicht. Wer sicher gehen will, holt die Sache vorher ab.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 42a gilt so seit 1. August 2016; für frühere Funde ist es nicht gedacht.

## Nicht modelliert

* @nicht-modelliert p42a/abs4/satz1, p42a/abs4/satz2, p42a/abs4/satz3: Verwertung verfallener Sachen und wer die Einnahmen bekommt.
* Finderlohn und Anzeige: siehe `ABGB.Fund`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 42a SPG, § 395 ABGB | `spg_fund_bekanntgabe`, `spg_fund_verkauf`, `spg_finder_abholfrist`

namespace AustrianLawLean.SPG.Fundamt

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wie das Fundamt den Fund bekannt macht. -/
inductive Bekanntgabe where
  /-- Der Eigentümer oder rechtmäßige Besitzer bekommt die Sache. -/
  | ausfolgen
  /-- Nur aufbewahren. -/
  | nurAufbewahren
  /-- Anschlag auf der Amtstafel oder ortsüblich. -/
  | ortsueblich
  /-- So, dass ein größerer Personenkreis davon erfährt. -/
  | groessererKreis
  deriving DecidableEq, Repr

/-- § 42a Abs 1: Was geschieht mit dem Fund? `wert` in Cent.
    * @key p42a/abs1/satz1
    * @key p42a/abs1/satz2
    * @key p42a/abs1/satz3 -/
def bekanntgabe (ausfolgungMoeglich : Bool) (wert : Nat) : Bekanntgabe :=
  if ausfolgungMoeglich then .ausfolgen else if 100000 < wert then .groessererKreis else if 10000 < wert then .ortsueblich else .nurAufbewahren

/-- § 42a Abs 2: Darf das Fundamt die Sache verkaufen? Dann tritt der Erlös an ihre Stelle.
    * @key p42a/abs2/satz1
    * @key p42a/abs2/satz2 -/
def darfVerkaufen (bedeutsamerWertverlust kostenUnverhaeltnismaessig : Wertung) : Wertung := oder bedeutsamerWertverlust kostenUnverhaeltnismaessig

/-- § 395 ABGB: Letzter Tag der Frist, nach der dem Finder die Sache zusteht. -/
def anwartschaft (anzeige : Datum) (wert : Nat) : Datum := plusMonate anzeige (ABGB.Fund.fristMonate wert)

/-- § 42a Abs 3 Satz 2 und 3: Letzter Tag, an dem der Finder die Sache abholen kann. `verstaendigt`: Tag der Verständigung. `none`: Die Frist läuft noch nicht. -/
def letzterAbholtag (anzeige : Datum) (wert : Nat) (verstaendigt : Option Datum) : Option Datum :=
  if wert ≤ 10000 then some (plusTage (anwartschaft anzeige wert) 42) else verstaendigt.map (plusMonate · 2)

inductive Finder where
  /-- Noch kann sich der Eigentümer melden. -/
  | nochNicht
  | abholbar
  /-- Die Frist endete an einem Wochenende oder Feiertag; ob der nächste Werktag noch reicht, ist nicht geklärt. -/
  | offen
  /-- Der Finder bekommt die Sache nicht mehr. -/
  | verfallen
  deriving DecidableEq, Repr

/-- § 42a Abs 3: Bekommt der Finder die Sache, wenn sich bis dahin niemand gemeldet hat?
    * @key p42a/abs3/satz1
    * @key p42a/abs3/satz2
    * @key p42a/abs3/satz3 -/
def finder (anzeige : Datum) (wert : Nat) (verstaendigt : Option Datum) (tag : Datum) : Finder :=
  if le tag (anwartschaft anzeige wert) then .nochNicht
  else match letzterAbholtag anzeige wert verstaendigt with
    | some d => match Grundlagen.MaterielleFrist.inFristVerschiebungOffen {} d tag with
      | .ja => .abholbar
      | .offen => .offen
      | .nein => .verfallen
    | none => .abholbar

/-- Befund: Genau 100 und genau 1 000 Euro liegen noch unter der Grenze. -/
theorem spg_fund_bekanntgabe :
    bekanntgabe true 200000 = .ausfolgen ∧ bekanntgabe false 10000 = .nurAufbewahren ∧ bekanntgabe false 10001 = .ortsueblich ∧
    bekanntgabe false 100000 = .ortsueblich ∧ bekanntgabe false 100001 = .groessererKreis := by
  decide

/-- Verderbliches und teuer zu Lagerndes darf das Fundamt verkaufen. -/
theorem spg_fund_verkauf :
    darfVerkaufen ja nein = ja ∧ darfVerkaufen nein ja = ja ∧ darfVerkaufen nein nein = nein ∧ darfVerkaufen offen nein = offen := by
  decide

/-- Befund: Ein Fund um 80 Euro, angezeigt am 10. Jänner 2026, ist vom 11. Juli bis 21. August abholbar. Ein Fund um 300 Euro (und jeder über 100 Euro) ist ab 11. Jänner 2027 abholbar und verfällt erst zwei Monate nach der Verständigung. Endet diese Frist am Samstag, dem 20. März 2027, ist der Montag danach `offen`. -/
theorem spg_finder_abholfrist :
    let a : Datum := ⟨2026, 1, 10⟩
    finder a 8000 none ⟨2026, 7, 10⟩ = .nochNicht ∧ finder a 8000 none ⟨2026, 7, 11⟩ = .abholbar ∧ finder a 8000 none ⟨2026, 8, 21⟩ = .abholbar ∧
    finder a 8000 none ⟨2026, 8, 22⟩ = .verfallen ∧ finder a 10000 none ⟨2026, 8, 22⟩ = .verfallen ∧ finder a 30000 none ⟨2027, 1, 10⟩ = .nochNicht ∧
    finder a 10001 none ⟨2029, 1, 11⟩ = .abholbar ∧ finder a 30000 none ⟨2029, 1, 11⟩ = .abholbar ∧ finder a 30000 (some ⟨2027, 1, 20⟩) ⟨2027, 3, 20⟩ = .abholbar ∧
    finder a 30000 (some ⟨2027, 1, 20⟩) ⟨2027, 3, 22⟩ = .offen ∧ finder a 30000 (some ⟨2027, 1, 20⟩) ⟨2027, 3, 23⟩ = .verfallen := by
  decide +kernel

end AustrianLawLean.SPG.Fundamt
