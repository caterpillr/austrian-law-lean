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

* **OGH 6 Ob 235/07p** (auch 6 Ob 236/07k, ähnlich 6 Ob 267/08w), zum heutigen Recht: »muss bei der errichtenden Umwandlung die Höhe der übernommenen Einlagen der Höhe des Stammkapitals entsprechen. Es steht den Gesellschaftern frei, ob sie sich als Kommanditist oder Komplementär beteiligen. Die Personengesellschaft kann auch bloß mit einem Gesellschafter der Kapitalgesellschaft gegründet werden. Dabei muss mindestens ein weiterer Gesellschafter hinzutreten.« Das ist der Beisatz T4 zum Rechtssatz RS0109701, der zum alten Recht entstand. So `einlagenGenuegen` und `personenzahlGenuegt`.
* **OGH RS0109702** (6 Ob 335/97a, 7 Ob 38/98h, 6 Ob 27/99k), zur früheren Rechtslage: »Der ausgeschlossene Minderheitsgesellschafter kann die Verletzung zwingender Umwandlungsvorschriften (der Beteiligungsvorschrift des § 5 Abs 1 UmwG idgF; des § 7 Abs 1 UmwG alt) mit Anfechtungsklage nach § 41 GmbHG bekämpfen.« Nach der Eintragung geht das nicht mehr (`UmwG.Ablauf.klageNachEintragung`).

**Materialien:** Erläuterungen zu 32 BlgNR XX. GP zur Fassung 1996, die drei Viertel genügen ließ: Auch wer sich enthalten oder dagegen gestimmt hat, kann später zustimmen. Erläuterungen zu 1334 BlgNR XXII. GP: siehe Spannungen.

## Befunde

* **Ein einziger Gesellschafter genügt, wenn jemand Neuer dazukommt** (`umwg_besetzung`). Allein kann er keine Personengesellschaft bilden. Der Neue darf höchstens ein Zehntel bekommen.
* **Die Zustimmung kann man drei Monate lang nachholen** (`umwg_zustimmung_spaeter`). Ein Brief ohne Beglaubigung reicht nicht.

## Spannungen

### Der OGH verlangt Einlagen in Höhe des Stammkapitals, die Erläuterungen nicht
**Art:** Höchstgericht

**Wortlaut:** § 5 Abs 1 Satz 2 UmwG verlangt „Personen, deren Anteilsrechte zumindest neun Zehntel des Grundkapitals (Stammkapitals) der Kapitalgesellschaft umfassen“ (`NOR40070274`). Zur Höhe der Einlagen sagt er nichts. Seit 20. Mai 2006 fehlen die Worte, dass sie im gleichen Ausmaß beteiligt sein müssen.

**Materialien:** Erläuterungen zur Änderung, 1334 BlgNR XXII. GP: ‚Die Übernahme einer Kommanditeinlage in gleicher Höhe wie die Stammeinlage in der GmbH ist daher nicht mehr erforderlich; dem Gläubigerschutz dient vor allem § 226 AktG.‘

**Rechtsprechung:** OGH 6 Ob 235/07p, 7. November 2007: Es »muss bei der errichtenden Umwandlung die Höhe der übernommenen Einlagen der Höhe des Stammkapitals entsprechen«. Das ist der Beisatz T4 zum Rechtssatz RS0109701.

**Modell:** `einlagenGenuegen` fragt nach der Sicht. Nach der Rechtsprechung reichen niedrigere Einlagen nicht, nach den Erläuterungen schon (`umwg_einlagen`).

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

/-- **§ 5 Abs 2:** Haben genug zugestimmt? Hält ein Gesellschafter neun Zehntel (`groessterAnteil`), braucht es Zustimmung von neun Zehnteln des ganzen Kapitals, sonst die von allen. Spätere Zustimmungen zählen mit. Anteile, die die Gesellschaft selbst hält (`eigene`), gehören keinem Gesellschafter: Bei der Zustimmung aller fehlen sie nicht. Beim gesamten Kapital zählen sie mit. `none`, wenn die Zahlen nicht zusammenpassen.
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2 -/
def genugZustimmung (groessterAnteil eigene kapital zustimmende : Nat) : Option Bool :=
  if kapital ≤ eigene ∨ kapital < groessterAnteil + eigene ∨ kapital < zustimmende + eigene then none
  else some (match zustimmung groessterAnteil kapital with
    | .neunZehntel => decide (9 * kapital ≤ 10 * zustimmende)
    | .alle => decide (kapital ≤ zustimmende + eigene))

/-- Bei 90 zu 10 entscheidet der Große. Bei 60 zu 40 müssen beide zustimmen, und schon ein fehlender Anteil verhindert die Umwandlung. Hält die AG selbst 10 Aktien, A 50 und B 40, genügen die 90 von A und B. -/
theorem umwg_zustimmung_erreicht :
    genugZustimmung 90 0 100 90 = some true ∧ genugZustimmung 90 0 100 89 = some false ∧ genugZustimmung 60 0 100 100 = some true ∧ genugZustimmung 60 0 100 99 = some false ∧
    genugZustimmung 50 10 100 90 = some true ∧ genugZustimmung 50 10 100 89 = some false ∧ genugZustimmung 81 10 100 89 = some false ∧ genugZustimmung 81 10 100 90 = some true ∧
    genugZustimmung 60 0 100 101 = none ∧ genugZustimmung 91 10 100 90 = none ∧ genugZustimmung 50 10 100 91 = none ∧ genugZustimmung 0 100 100 0 = none := by
  decide

/-- Wer selbst neun Zehntel hält, kann die Umwandlung allein beschließen, bei jeder Größe des Kapitals. -/
theorem umwg_grosser_gesellschafter_genuegt (a e k : Nat) (h : 9 * k ≤ 10 * a) (he : e < k) (hk : a + e ≤ k) :
    genugZustimmung a e k a = some true := by
  simp [genugZustimmung, zustimmung, h, Nat.not_le.mpr he, Nat.not_lt.mpr hk]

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
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 5 2) (kt 2026 5 2) true = some .ja ∧
    zustimmungAusserhalb (argKalender .offen) (kt 2026 2 2) (kt 2026 5 4) (kt 2026 5 4) true = some .offen ∧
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
def personenzahlGenuegt (bisherige neue : Nat) : Bool := decide (1 ≤ bisherige) && decide (2 ≤ bisherige + neue)

/-- **§ 5 Abs 1 Satz 2 Halbsatz 2:** Bekommt ein bisheriger Gesellschafter eine Abfindung? Wenn er an der neuen Gesellschaft nicht beteiligt ist.
    * @key p5/abs1/satz2 -/
def abfindung (beteiligtSich : Bool) : Bool := !beteiligtSich

/-- Ein bisheriger und ein neuer Gesellschafter genügen, einer allein nicht. -/
theorem umwg_besetzung :
    personenzahlGenuegt 1 1 = true ∧ personenzahlGenuegt 1 0 = false ∧ personenzahlGenuegt 2 0 = true ∧ personenzahlGenuegt 0 2 = false ∧
    abfindung false = true ∧ abfindung true = false := by
  decide

/-- Welche Sicht zur Höhe der Einlagen gilt. -/
inductive EinlagenSicht where
  /-- OGH RS0109701, 6 Ob 235/07p: so hoch wie das Stammkapital. -/
  | rechtsprechung
  /-- Erläuterungen zu 1334 BlgNR XXII. GP: nicht mehr nötig. -/
  | materialien
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1, OGH RS0109701:** Sind die Einlagen in der Personengesellschaft hoch genug? Beträge in Cent, zusammengezählt. Ob es ganz ohne Einlage geht, sagen die Erläuterungen nicht (`offen`). -/
def einlagenGenuegen (s : EinlagenSicht) (stammkapital einlagen : Nat) : Wertung :=
  match s with
  | .materialien => if einlagen = 0 then .offen else .ja
  | .rechtsprechung => if einlagen < stammkapital then .nein else if einlagen = stammkapital then .ja else .offen

/-- 35 000 Euro Stammkapital: Einlagen von 35 000 Euro genügen immer, solche von 10 000 Euro nach der Rechtsprechung nicht. -/
theorem umwg_einlagen (s : EinlagenSicht) :
    einlagenGenuegen s 3500000 3500000 = .ja ∧ einlagenGenuegen .rechtsprechung 3500000 1000000 = .nein ∧
    einlagenGenuegen .rechtsprechung 3500000 3499999 = .nein ∧ einlagenGenuegen .rechtsprechung 3500000 3500001 = .offen ∧
    einlagenGenuegen .materialien 3500000 1000000 = .ja ∧ einlagenGenuegen .materialien 3500000 0 = .offen ∧ einlagenGenuegen .materialien 3500000 1 = .ja := by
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

/-- **§ 5 Abs 4:** Haben alle angemeldet? Die Vertretung der Kapitalgesellschaft und jeder Gesellschafter der neuen Personengesellschaft (ein Wert je Gesellschafter, mindestens zwei), beim Gericht am Sitz der Kapitalgesellschaft. Was die Anmeldung einer Personengesellschaft sonst braucht, steht im UGB.
    * @key p5/abs4 -/
def alleAngemeldet (vertretung amSitzDerKapitalgesellschaft : Bool) (gesellschafter : List Bool) : Bool :=
  vertretung && amSitzDerKapitalgesellschaft && decide (2 ≤ gesellschafter.length) && gesellschafter.all id

/-- **§ 5 Abs 5 Satz 2:** Gibt es die Personengesellschaft am Tag `tag` schon?
    * @key p5/abs5/satz2 -/
def entstanden (eintragung : Option KalenderTag) (tag : KalenderTag) : Bool :=
  match eintragung with
  | none => false
  | some e => Datum.le e.val tag.val

/-- Fehlt die Anmeldung eines einzigen Gesellschafters, ist sie unvollständig. Vor der Eintragung gibt es die neue Gesellschaft nicht. -/
theorem umwg_entstehung :
    alleAngemeldet true true [true, true] = true ∧ alleAngemeldet true true [true, false] = false ∧ alleAngemeldet true true [] = false ∧ alleAngemeldet true true [true] = false ∧
    alleAngemeldet false true [true, true] = false ∧ alleAngemeldet true false [true, true] = false ∧
    entstanden (some (kt 2026 3 2)) (kt 2026 3 1) = false ∧ entstanden (some (kt 2026 3 2)) (kt 2026 3 2) = true ∧
    entstanden none (kt 2026 3 2) = false := by
  decide

end AustrianLawLean.UmwG.Errichtung
