import AustrianLawLean.UmwG.Umwandlung
import AustrianLawLean.GmbHG.Kapitalherabsetzung54

/-!
# Umwandlungsgesetz: Umwandlung in eine Personengesellschaft (§ 5 UmwG)

Eine GmbH oder AG kann auch in eine neue **Personengesellschaft** umgewandelt werden, also in eine offene Gesellschaft oder eine Kommanditgesellschaft. Das Vermögen geht auf sie über, die bisherigen Gesellschafter machen dort weiter. Wer nicht mitmacht, bekommt eine Abfindung. Wie viele zustimmen müssen, rechnet `UmwG.Umwandlung.zustimmung`; dieses Modul rechnet die Zustimmung nach der Versammlung, die Besetzung, den Inhalt des Beschlusses, die Einlagen und die Entstehung.

Fassung: RIS, Umwandlungsgesetz (Gesetzesnummer `10003417`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 5 (`NOR40070274`).

* **Zustimmung später:** Wer in der Versammlung nicht dafür war oder fehlte, kann noch drei Monate lang zustimmen. Die Unterschrift muss beglaubigt sein.
* **Beschluss:** Er nennt die Gesellschafter, ihre Beteiligung, Firma, Rechtsform und Sitz der neuen Gesellschaft.
* **Entstehung:** Die Personengesellschaft gibt es ab der Eintragung des Beschlusses im Firmenbuch.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu § 5 UmwG (Justiz), gelesen als Rechtssätze.

* **OGH 6 Ob 235/07p** (auch 6 Ob 236/07k, ähnlich 6 Ob 267/08w), zum heutigen Recht: »muss bei der errichtenden Umwandlung die Höhe der übernommenen Einlagen der Höhe des Stammkapitals entsprechen. Es steht den Gesellschaftern frei, ob sie sich als Kommanditist oder Komplementär beteiligen. Die Personengesellschaft kann auch bloß mit einem Gesellschafter der Kapitalgesellschaft gegründet werden. Dabei muss mindestens ein weiterer Gesellschafter hinzutreten.« Das ist der Beisatz T4 zum Rechtssatz RS0109701, der zum alten Recht entstand. So `einlagenGenuegen` und `besetzungMoeglich`.
* **OGH RS0109702** (6 Ob 335/97a, 7 Ob 38/98h, 6 Ob 27/99k): »Der ausgeschlossene Minderheitsgesellschafter kann die Verletzung zwingender Umwandlungsvorschriften (der Beteiligungsvorschrift des § 5 Abs 1 UmwG idgF; des § 7 Abs 1 UmwG alt) mit Anfechtungsklage nach § 41 GmbHG bekämpfen.« Nach der Eintragung geht das nicht mehr (`UmwG.Ablauf.klageNachEintragung`).

**Materialien:** Erläuterungen zu 32 BlgNR XX. GP: Auch wer sich enthalten oder dagegen gestimmt hat, kann später zustimmen. Erläuterungen zu 1334 BlgNR XXII. GP: siehe Spannungen.

## Befunde

* **Ein einziger Gesellschafter genügt, wenn jemand Neuer dazukommt** (`umwg_besetzung`). Allein kann er keine Personengesellschaft bilden. Der Neue darf höchstens ein Zehntel bekommen.
* **Die Zustimmung kann man drei Monate lang nachholen** (`umwg_zustimmung_spaeter`). Ein Brief ohne Beglaubigung reicht nicht.

## Spannungen

### Müssen die Einlagen in der KG so hoch sein wie das Stammkapital?
**Art:** Höchstgericht

**Wortlaut:** § 5 Abs 1 sagt nur, wie viele der Anteile die Beteiligten bisher haben müssen. Seit 20. Mai 2006 fehlen die Worte, dass sie im gleichen Ausmaß beteiligt sein müssen.

**Rechtsprechung:** Die Erläuterungen zur Änderung (1334 BlgNR XXII. GP) sagen: »Die Übernahme einer Kommanditeinlage in gleicher Höhe wie die Stammeinlage in der GmbH ist daher nicht mehr erforderlich; dem Gläubigerschutz dient vor allem § 226 AktG.« Der OGH verlangt trotzdem auch zum neuen Text, dass die Einlagen zusammen so hoch sind wie das Stammkapital (6 Ob 235/07p, 7. November 2007, Beisatz T4 zu RS0109701).

**Modell:** `einlagenGenuegen` fragt nach der Sicht. Nach der Rechtsprechung reichen niedrigere Einlagen nicht, nach den Erläuterungen schon.

## Auslegung

* **Drei Monate ab dem Beschluss:** Das Gesetz sagt nicht, ob die Erklärung in dieser Zeit nur abgegeben oder auch angekommen sein muss. Abgegeben in der Frist, angekommen danach: `offen`. Ob die Frist an einem freien Tag endet oder weiterläuft, bestimmen § 903 ABGB und Art 5 des Europäischen Fristenübereinkommens.
* **Zustimmung vor dem Beschluss:** Das Gesetz spricht nur von der Zeit danach. Das Modell sagt `offen`.
* **Höhere Einlagen als das Stammkapital:** Der Beisatz sagt ‚entsprechen‘. Ob mehr schadet, ist im Modell nach der Rechtsprechung `offen`.

## Zeitlicher Bereich

Die Funktionen geben das Recht für Beschlüsse ab 20. Mai 2006 wieder. `zustimmungAusserhalb` gibt für frühere Beschlüsse kein Ergebnis; die anderen fragen nicht nach dem Datum. Die drei Monate für die Zustimmung sind keine Frist gegenüber einem Gericht. Die Hemmung im Frühjahr 2020 (§ 2 1. COVID-19-JuBG) gilt für sie daher nicht.

## Nicht modelliert

* @nicht-modelliert p5/abs5/satz1: Verweis auf §§ 2 bis 4; sie stehen in `UmwG.Umwandlung` und `UmwG.Ablauf` und gelten hier sinngemäß.
* Wer die Abfindung zahlt, sagt § 5 nicht. Die Regeln der §§ 106 ff UGB über die Anmeldung einer Personengesellschaft stehen in den Modulen zum UGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 UmwG (Umwandlung in eine OG oder KG: Zustimmung innerhalb von drei Monaten, Mindestbesetzung, Inhalt des Beschlusses, Höhe der Einlagen, Anmeldung und Entstehung), OGH RS0109701 | `umwg_zustimmung_spaeter`, `umwg_zustimmung_erreicht`, `umwg_grosser_gesellschafter_genuegt`, `umwg_besetzung`, `umwg_einlagen`, `umwg_beschluss_inhalt`, `umwg_entstehung`

namespace AustrianLawLean.UmwG.Errichtung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.UmwG.Umwandlung (zustimmung)

/-! ## Zustimmung (§ 5 Abs 2) -/

/-- **§ 5 Abs 2:** Haben genug zugestimmt? Hält ein Gesellschafter neun Zehntel (`groessterAnteil`), braucht es Zustimmung von neun Zehnteln des ganzen Kapitals, sonst die von allen. Spätere Zustimmungen zählen mit.
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2 -/
def genugZustimmung (groessterAnteil kapital zustimmende : Nat) : Bool :=
  match zustimmung groessterAnteil kapital with
  | .neunZehntel => decide (9 * kapital ≤ 10 * zustimmende)
  | .alle => decide (kapital ≤ zustimmende)

/-- Bei 90 zu 10 entscheidet der Große. Bei 60 zu 40 müssen beide zustimmen, und schon ein fehlender Anteil verhindert die Umwandlung. -/
theorem umwg_zustimmung_erreicht :
    genugZustimmung 90 100 90 = true ∧ genugZustimmung 90 100 89 = false ∧ genugZustimmung 60 100 100 = true ∧ genugZustimmung 60 100 99 = false := by
  decide

/-- Wer selbst neun Zehntel hält, kann die Umwandlung allein beschließen, bei jeder Größe des Kapitals. -/
theorem umwg_grosser_gesellschafter_genuegt (a k : Nat) (h : 9 * k ≤ 10 * a) : genugZustimmung a k a = true := by
  simp [genugZustimmung, zustimmung, h]

/-- Letzter Tag der drei Monate ab dem Beschluss (§ 5 Abs 2 Satz 3), mit beiden Regeln für freie Tage. -/
def zustimmungsende (k : Fristkalender) (beschluss : KalenderTag) : Ende :=
  AustrianLawLean.GmbHG.Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate beschluss.val 3).toTag

/-- **§ 5 Abs 2 Satz 3:** Zählt eine Zustimmung, die nach der Versammlung erklärt wurde? Sie braucht eine gerichtlich oder notariell beglaubigte Unterschrift und muss in den drei Monaten kommen. `none` für Beschlüsse vor dem 20. Mai 2006 und wenn die Erklärung ankommt, bevor sie abgegeben ist.
    * @key p5/abs2/satz3 -/
def zustimmungAusserhalb (k : Fristkalender) (beschluss erklaert angekommen : KalenderTag) (beglaubigt : Bool) : Option Wertung :=
  if Datum.lt beschluss.val ⟨2006, 5, 20⟩ ∨ angekommen.val.toTag < erklaert.val.toTag then none
  else some (
    if !beglaubigt then .nein
    else if erklaert.val.toTag < beschluss.val.toTag then .offen
    else match (zustimmungsende k beschluss).rechtzeitig angekommen.val.toTag, (zustimmungsende k beschluss).rechtzeitig erklaert.val.toTag with
      | .ja, _ => .ja
      | _, .nein => .nein
      | _, _ => .offen)

/-- Beschluss am 2. Februar 2026: Zustimmen kann man bis Samstag, 2. Mai 2026; ob Montag, der 4. Mai, noch reicht, hängt davon ab, welche Regel für freie Tage gilt. Ohne Beglaubigung zählt es nie. -/
theorem umwg_zustimmung_spaeter :
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 4 30) (kt 2026 4 30) true = some .ja ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 4 30) (kt 2026 5 5) true = some .offen ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 5 5) (kt 2026 5 5) true = some .nein ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 4 30) (kt 2026 4 30) false = some .nein ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 2 1) (kt 2026 2 3) true = some .offen ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 2 2) (kt 2026 2 2) true = some .ja ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 2 4) (kt 2026 2 3) true = none ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2006 5 19) (kt 2006 6 1) (kt 2006 6 1) true = none ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2006 5 20) (kt 2006 6 1) (kt 2006 6 1) true = some .ja := by
  decide +kernel

/-! ## Gesellschafter, Einlagen, Beschluss (§ 5 Abs 1 und 3) -/

/-- **§ 5 Abs 1 Satz 1 und 2, OGH RS0109701 (Beisatz):** Reicht die Zahl der Gesellschafter? Mindestens einer aus der Kapitalgesellschaft, insgesamt mindestens zwei. Die Anteile prüft `UmwG.Umwandlung.personengesellschaftZulaessig`.
    * @key p5/abs1/satz1
    * @key p5/abs1/satz2 -/
def besetzungMoeglich (bisherige neue : Nat) : Bool := decide (1 ≤ bisherige) && decide (2 ≤ bisherige + neue)

/-- **§ 5 Abs 1 Satz 2 Halbsatz 2:** Bekommt ein bisheriger Gesellschafter eine Abfindung? Wenn er an der neuen Gesellschaft nicht beteiligt ist.
    * @key p5/abs1/satz2 -/
def abfindung (beteiligtSich : Bool) : Bool := !beteiligtSich

/-- Ein bisheriger und ein neuer Gesellschafter genügen, einer allein nicht. -/
theorem umwg_besetzung :
    besetzungMoeglich 1 1 = true ∧ besetzungMoeglich 1 0 = false ∧ besetzungMoeglich 2 0 = true ∧ besetzungMoeglich 0 2 = false ∧
    abfindung false = true ∧ abfindung true = false := by
  decide

/-- Welche Sicht zur Höhe der Einlagen gilt. -/
inductive EinlagenSicht where
  /-- OGH RS0109701, 6 Ob 235/07p: so hoch wie das Stammkapital. -/
  | rechtsprechung
  /-- Erläuterungen zu 1334 BlgNR XXII. GP: nicht mehr nötig. -/
  | materialien
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1, OGH RS0109701:** Sind die Einlagen in der Personengesellschaft hoch genug? Beträge in Cent, zusammengezählt. -/
def einlagenGenuegen (s : EinlagenSicht) (stammkapital einlagen : Nat) : Wertung :=
  match s with
  | .materialien => .ja
  | .rechtsprechung => if einlagen < stammkapital then .nein else if einlagen = stammkapital then .ja else .offen

/-- 35 000 Euro Stammkapital: Einlagen von 35 000 Euro genügen immer, solche von 10 000 Euro nach der Rechtsprechung nicht. -/
theorem umwg_einlagen (s : EinlagenSicht) :
    einlagenGenuegen s 3500000 3500000 = .ja ∧ einlagenGenuegen .rechtsprechung 3500000 1000000 = .nein ∧
    einlagenGenuegen .rechtsprechung 3500000 3499999 = .nein ∧ einlagenGenuegen .rechtsprechung 3500000 3500001 = .offen ∧
    einlagenGenuegen .materialien 3500000 1000000 = .ja := by
  cases s <;> decide

/-- Was der Umwandlungsbeschluss festsetzen muss (§ 5 Abs 3). -/
inductive Beschlusspunkt where
  | namenDerGesellschafter
  | ausmassDerBeteiligung
  | firma
  | rechtsform
  | sitz
  deriving DecidableEq, Repr

/-- **§ 5 Abs 3:** Was fehlt im Beschluss?
    * @key p5/abs3 -/
def beschlussFehlt (enthalten : List Beschlusspunkt) : List Beschlusspunkt :=
  [.namenDerGesellschafter, .ausmassDerBeteiligung, .firma, .rechtsform, .sitz].filter (fun p => !enthalten.contains p)

/-- Alle fünf Angaben müssen darin stehen. -/
theorem umwg_beschluss_inhalt :
    beschlussFehlt [.firma, .sitz] = [.namenDerGesellschafter, .ausmassDerBeteiligung, .rechtsform] ∧
    beschlussFehlt [.namenDerGesellschafter, .ausmassDerBeteiligung, .firma, .rechtsform, .sitz] = [] ∧
    beschlussFehlt [.namenDerGesellschafter, .ausmassDerBeteiligung, .rechtsform] = [.firma, .sitz] := by
  decide

/-! ## Anmeldung und Entstehung (§ 5 Abs 4 und 5) -/

/-- **§ 5 Abs 4:** Haben alle angemeldet? Die Vertretung der Kapitalgesellschaft und jeder Gesellschafter der neuen Personengesellschaft (ein Wert je Gesellschafter), beim Gericht am Sitz der Kapitalgesellschaft.
    * @key p5/abs4 -/
def anmeldungInOrdnung (vertretung amSitzDerKapitalgesellschaft : Bool) (gesellschafter : List Bool) : Bool :=
  vertretung && amSitzDerKapitalgesellschaft && gesellschafter.all id

/-- **§ 5 Abs 5 Satz 2:** Gibt es die Personengesellschaft am Tag `tag` schon?
    * @key p5/abs5/satz2 -/
def entstanden (eintragung : Option KalenderTag) (tag : KalenderTag) : Bool :=
  match eintragung with
  | none => false
  | some e => Datum.le e.val tag.val

/-- Fehlt die Anmeldung eines einzigen Gesellschafters, ist sie unvollständig. Vor der Eintragung gibt es die neue Gesellschaft nicht. -/
theorem umwg_entstehung :
    anmeldungInOrdnung true true [true, true] = true ∧ anmeldungInOrdnung true true [true, false] = false ∧
    anmeldungInOrdnung false true [true, true] = false ∧ anmeldungInOrdnung true false [true, true] = false ∧
    entstanden (some (kt 2026 3 2)) (kt 2026 3 1) = false ∧ entstanden (some (kt 2026 3 2)) (kt 2026 3 2) = true ∧
    entstanden none (kt 2026 3 2) = false := by
  decide

end AustrianLawLean.UmwG.Errichtung
