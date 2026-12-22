import AustrianLawLean.EO.Verwertungsversuch280

/-!
# Auktionshallen und Lagerzins (§§ 433, 434 EO)

Was über die Auktionshallen bekannt zu machen ist (§ 433) und wie der Lagerzins rechnet (§ 434): Satz je angefangenem Monat bei Verwahrung nach § 259 und je Tag sonst, Bemessungsgrundlage in ihrer Rangfolge, wer zahlt und ab wann, wer ihn vorschreibt und wie er bei Verwahrung einzubringen ist. Die Verwahrung rechnet über `Verwahrung258.verwahrung259`, die Berichtigung über `Versteigerungsort274.berichtigung274b`.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 433 (`NOR40233537`), § 434 (`NOR40233948`).

Zitierte Normen außerhalb der Fassung: EO § 259 (`NOR40237117`, in `Verwahrung258`, über `Verwahrung258.verwahrung259`), § 274b Abs 2 (`NOR40237121`, in `Versteigerungsort274`, über `Versteigerungsort274.berichtigung274b`), § 281 (`NOR40233783`, in `Verwertungsversuch280`, im Vergleich mit `Verwertungsversuch280.versaeumt281`; die Frist über `Saeumnis55a.fristEnde56`).

Zitate:
* **§ 433 EO:**
  * § 433: „In der Ediktsdatei ist bekannt zu machen, bei welchen Gerichten Auktionshallen betrieben werden.“
* **§ 434 EO:**
  * § 434 Abs 1 Satz 1: „Für die Lagerung in der Auktionshalle ist ein Lagerzins zu entrichten.“
  * § 434 Abs 1 Satz 2: „Er beträgt bei Verwahrung nach § 259 für jeden angefangenen Monat der Verwahrung 1/2% vom Wert der eingelagerten Sachen; sonst für einen Tag 1%.“
  * § 434 Abs 1 Satz 3: „Ist die Sache bereits verkauft worden, so ist Bemessungsgrundlage das Meistbot oder der Kaufpreis, sonst der Schätzwert oder mangels einer Schätzung der vom Vollstreckungsorgan bei der Pfändung angegebene voraussichtlich erzielbare Erlös.“
  * § 434 Abs 2 Satz 1: „Zur Zahlung sind verpflichtet“
  * § 434 Abs 2 Z 1: „der betreibende Gläubiger für die Verwahrung nach § 259;“
  * § 434 Abs 2 Z 2: „der Ersteher oder der Käufer, wenn er die erworbenen Sachen nicht rechtzeitig weggebracht hat, beginnend mit dem zweiten Tag nach der Versteigerung oder dem Verkauf;“
  * § 434 Abs 2 Z 3: „der Verpflichtete oder ein sonstiger Empfangsberechtigter, wenn er innerhalb von 14 Tagen nach Zustellung der Aufforderung die Sache nicht abgeholt hat, beginnend mit dem fünfzehnten Tag nach Zustellung der Aufforderung.“
  * § 434 Abs 3 Satz 1: „Der Lagerzins ist von dem Gericht, bei dem die Auktionshalle eingerichtet ist, vorzuschreiben und nach den Bestimmungen des GEG einzubringen.“
  * § 434 Abs 3 Satz 2: „Für die Einbringung des Lagerzinses bei Verwahrung gilt außerdem § 274b Abs. 2 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 433 (0 Treffer), § 434 (1 Treffer, gelesen). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt.
* § 434, LG Eisenstadt **RES0000069** (`ECLI:AT:LG00309:2005:RES0000069`, 13R17/05f; 2005-03-03): Die Norm-Angabe des Treffers lautet ‚§434 ZPO, §520 ZPO, §292b EO‘; Gericht zweiter Instanz, betrifft Rekurs und Unterhalt, nicht den Lagerzins: nicht einschlägig.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Monatsbeginn (§ 434 Abs 1 Satz 2):** ‚für jeden angefangenen Monat der Verwahrung‘ sagt nicht, ob der neue Monat am Tag gleicher Zahl oder am Tag danach beginnt: Lesart `Monatslesart434`; die Lesarten weichen nur an diesem Tag ab (`monate434_lesarten`).
* **Rundung (§ 434 Abs 1 Satz 2):** Eine Rundung nennt der Text nicht: der Lagerzins ist der Rahmen zwischen Ab- und Aufrunden auf ganze Cent (`lagerzinsRahmen434`).
* **Frist in Z 3:** Ob innerhalb von 14 Tagen abgeholt wurde, rechnet das Modell wie die Abholfrist des § 281 (`Saeumnis55a.fristEnde56`): materielle Frist (`Fristart78`), ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Der Beginn mit dem ‚fünfzehnten Tag nach Zustellung‘ steht im Text und wird nicht verschoben: Wer am verschobenen letzten Tag abholt, zahlt nichts; ist die Frist versäumt, zählt schon dieser Tag (`fuenfzehnterTag434_und_281`).

## Befunde

Das Modul `Lagerzins434` bildet §§ 433 und 434 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Lagerzins und Abholfrist des § 281 (`fuenfzehnterTag434_und_281`):** Wird die Aufforderung am 28. November 2026 zugestellt, fallen die 14 Tage auf Samstag, 12. Dezember, und enden am Montag, dem 14.: Bis dahin ist die Abholfrist nach § 281 nicht versäumt (`Verwertungsversuch280.versaeumt281`), und wer am 14. abholt, zahlt keinen Lagerzins. Wird erst am 15. abgeholt, ist sie versäumt, und der Lagerzins läuft schon ab dem 13.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Ein Tag der Lagerung zählt, wenn er zwischen dem ersten und dem letzten Tag (Eingaben) liegt, beide mitgerechnet.
* Bei Verwahrung nach § 259 beginnt die Monatszählung mit dem ersten Verwahrungstag.
* ‚Nicht rechtzeitig weggebracht‘ (Z 2) ist eine Wertung; § 434 nennt dort keine Frist. Das Ende nennen Z 2 und Z 3 nicht: Weil der Lagerzins ‚für die Lagerung‘ zu entrichten ist (Abs 1 Satz 1), läuft er bis zum Tag, an dem die Sache weggebracht oder abgeholt wird, dieser mitgerechnet.
* Das Vorschreiben und Einbringen nach dem GEG rechnet das Modul nicht.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026, nach dem Review): 115 Mutanten, 87 gültig, 87 getötet, 0 überlebt, 28 ungültig. Von Hand mutiert (keine gültigen Werkzeugmutanten): `glaeubigerZahlt434`; getötet. Drei Handmutanten zum Tag des Wegbringens in `ersteherZahlt434`: getötet.

## Nicht modelliert

Nicht abgebildet sind die Einbringung nach dem GEG, die Art der Bekanntmachung in der Ediktsdatei und die Frage, wann eine Sache weggebracht sein muss.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 433, 434 EO | `monate434_lesarten`, `empfaengerZahlt434_grenzen`, `fuenfzehnterTag434_und_281`

namespace AustrianLawLean.EO.Lagerzins434

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Versteigerungsort274 (Lesart274b Berichtigung274b berichtigung274b)

/-! ## Auktionshallen (§ 433) -/

/-- **§ 433:** Ist in der Ediktsdatei bekannt zu machen, dass bei diesem Gericht eine Auktionshalle betrieben wird? Wird sie betrieben (Tatsache), `besteht`; sonst ‚nicht geregelt‘.
    * @key p433/t1 -/
def bekanntmachung433 (betrieben : Bool) : Ausgang := if betrieben then .besteht else .nichtGeregelt

/-! ## Lagerzins (§ 434) -/

/-- **§ 434 Abs 1 Satz 1:** Ist für die Lagerung ein Lagerzins zu entrichten? Bei Lagerung in der Auktionshalle `besteht`; sonst ‚nicht geregelt‘.
    * @key p434/abs1/satz1 -/
def pflicht434 (inAuktionshalle : Bool) : Ausgang := if inAuktionshalle then .besteht else .nichtGeregelt

/-- **§ 434 Abs 1 Satz 3 (Bemessungsgrundlage in Cent):** Ist die Sache verkauft, das Meistbot oder der Kaufpreis; sonst der Schätzwert; mangels Schätzung der bei der Pfändung angegebene voraussichtlich erzielbare Erlös. Keiner oder null: `none`.
    * @key p434/abs1/satz3 -/
def grundlage434 (meistbotOderKaufpreis schaetzwert angegebenerErloes : Option Nat) : Option Nat :=
  match meistbotOderKaufpreis, schaetzwert, angegebenerErloes with
  | some m, _, _ => if m = 0 then none else some m
  | none, some s, _ => if s = 0 then none else some s
  | none, none, some a => if a = 0 then none else some a
  | none, none, none => none

/-- Wann ein Verwahrungsmonat ‚angefangen‘ ist (§ 434 Abs 1 Satz 2, Wortlautfrage). -/
inductive Monatslesart434 where
  /-- Am Tag gleicher Zahl beginnt schon der neue Monat. -/
  | beginntAmMonatstag
  /-- Der Monat endet mit dem Tag gleicher Zahl; der neue beginnt am Tag danach. -/
  | endetAmMonatstag
  deriving DecidableEq, Repr

/-- **§ 434 Abs 1 Satz 2 (angefangene Monate):** Wie viele Monate der Verwahrung sind vom ersten Verwahrungstag bis zum letzten angefangen? Der Monatstag ist der Tag gleicher Zahl, fehlt er, der letzte Tag des Monats (`Datum.plusMonate`). Ein letzter Tag vor dem ersten: `none`.
    * @key p434/abs1/satz2 -/
def monate434 (l : Monatslesart434) (beginn ende : KalenderTag) : Option Nat :=
  if ende.val.toTag < beginn.val.toTag then none
  else
    let m := ende.val.jahr * 12 + ende.val.monat - (beginn.val.jahr * 12 + beginn.val.monat)
    let mt := (Datum.plusMonate beginn.val m).toTag
    match l with
    | .beginntAmMonatstag => some (if ende.val.toTag < mt then m else m + 1)
    | .endetAmMonatstag => some (if ende.val.toTag ≤ mt then max 1 m else m + 1)

/-- Der Betrag Zähler durch Nenner als Rahmen (abgerundet, aufgerundet). -/
def lagerzinsRahmen434 (zaehler nenner : Nat) : Nat × Nat := (zaehler / nenner, (zaehler + nenner - 1) / nenner)

/-- **§ 434 Abs 1 Satz 2 (Verwahrung nach § 259):** 1/2 % des Werts (Cent) je angefangenem Monat. Ein Wert von null oder ein letzter Tag vor dem ersten: `none`.
    * @key p434/abs1/satz2 -/
def lagerzinsMonatlich434 (l : Monatslesart434) (wert : Nat) (beginn ende : KalenderTag) : Option (Nat × Nat) :=
  if wert = 0 then none else (monate434 l beginn ende).map fun n => lagerzinsRahmen434 (n * wert) 200

/-- **§ 434 Abs 1 Satz 2 (sonst):** 1 % des Werts (Cent) je Tag, vom ersten bis zum letzten Tag. Ein Wert von null oder ein letzter Tag vor dem ersten: `none`.
    * @key p434/abs1/satz2 -/
def lagerzinsTaeglich434 (wert : Nat) (beginn ende : KalenderTag) : Option (Nat × Nat) :=
  if wert = 0 then none
  else if ende.val.toTag < beginn.val.toTag then none
  else some (lagerzinsRahmen434 ((ende.val.toTag - beginn.val.toTag + 1) * wert) 100)

/-- **§ 434 Abs 1 Satz 2 (Rang):** bei Verwahrung nach § 259 monatlich, ‚sonst‘ täglich.
    * @key p434/abs1/satz2 -/
def lagerzins434 (l : Monatslesart434) (verwahrungNach259 : Bool) (wert : Nat) (beginn ende : KalenderTag) : Option (Nat × Nat) :=
  if verwahrungNach259 then lagerzinsMonatlich434 l wert beginn ende else lagerzinsTaeglich434 wert beginn ende

/-! ## Wer zahlt (§ 434 Abs 2) -/

/-- **§ 434 Abs 2 Z 1:** Ist der betreibende Gläubiger zur Zahlung verpflichtet? Für die Verwahrung nach § 259 (Ausgang von `Verwahrung258.verwahrung259`): bei Verwahrung `besteht`, offen `offen`; sonst ‚nicht geregelt‘.
    * @key p434/abs2/satz1
    * @key p434/abs2/z1 -/
def glaeubigerZahlt434 (verwahrung : Ausgang) : Ausgang :=
  match verwahrung with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 434 Abs 2 Z 2:** Ist der Ersteher oder Käufer für diesen Tag verpflichtet? Wenn er die Sachen nicht rechtzeitig weggebracht hat (Wertung), ‚beginnend mit dem zweiten Tag nach der Versteigerung oder dem Verkauf‘ bis zum Tag des Wegbringens (`none`: noch nicht weggebracht); davor und danach ‚nicht geregelt‘. Ein Tag oder ein Wegbringen vor dem Verkauf: `none`.
    * @key p434/abs2/satz1
    * @key p434/abs2/z2 -/
def ersteherZahlt434 (verkauf tag : KalenderTag) (weggebracht : Option KalenderTag) (rechtzeitigWeggebracht : Wertung) : Option Ausgang :=
  if tag.val.toTag < verkauf.val.toTag then none
  else if weggebracht.any (fun w => decide (w.val.toTag < verkauf.val.toTag)) then none
  else if tag.val.toTag < verkauf.val.toTag + 2 then some .nichtGeregelt
  else if weggebracht.any (fun w => decide (w.val.toTag < tag.val.toTag)) then some .nichtGeregelt
  else some (folgeWenn (Wertung.nicht rechtzeitigWeggebracht))

/-- **§ 434 Abs 2 Z 3:** Ist der Verpflichtete oder ein sonstiger Empfangsberechtigter für diesen Tag verpflichtet? Wenn er die Sache nicht innerhalb von 14 Tagen nach Zustellung der Aufforderung abgeholt hat (Abholtag, `none`: nicht abgeholt; Frist wie bei § 281, materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen), ‚beginnend mit dem fünfzehnten Tag nach Zustellung‘ bis zum Abholtag; sonst ‚nicht geregelt‘. Der Beginn mit dem fünfzehnten Tag rückt nicht: Solange die verschobene Frist läuft und nicht abgeholt ist, ist für einen Tag ab dem fünfzehnten `offen`, ob zu zahlen ist (es hängt davon ab, ob noch rechtzeitig abgeholt wird). Ein Tag oder Abholtag vor der Zustellung: `none`.
    * @key p434/abs2/satz1
    * @key p434/abs2/z3 -/
def empfaengerZahlt434 (k : Fristkalender) (zustellung tag : KalenderTag) (abholtag : Option KalenderTag) : Option Ausgang :=
  if tag.val.toTag < zustellung.val.toTag then none
  else if abholtag.any (fun a => decide (a.val.toTag < zustellung.val.toTag)) then none
  else if tag.val.toTag < zustellung.val.toTag + 15 then some .nichtGeregelt
  else if abholtag.any (fun a => decide (a.val.toTag < tag.val.toTag)) then some .nichtGeregelt
  else
    let ende := Saeumnis55a.fristEnde56 .materiell k zustellung 14
    match abholtag with
    | some a => some (folgeWenn (Bewilligung7.fristAbgelaufen7 ende a.val.toTag))
    | none => some (if Bewilligung7.fristAbgelaufen7 ende tag.val.toTag = .ja then .besteht else .offen)

/-! ## Vorschreibung und Einbringung (§ 434 Abs 3) -/

/-- **§ 434 Abs 3 Satz 1:** Hat dieses Gericht den Lagerzins vorzuschreiben? Das Gericht, bei dem die Auktionshalle eingerichtet ist (Gerichtsnummern).
    * @key p434/abs3/satz1 -/
def vorschreibung434 (hallengericht gericht : Nat) : Ausgang := if gericht = hallengericht then .besteht else .nichtGeregelt

/-- **§ 434 Abs 3 Satz 2 mit § 274b Abs 2:** Woraus ist der Lagerzins bei Verwahrung zu berichtigen? Sinngemäß aus dem Kostenvorschuss, mangels eines solchen aus dem Verkaufserlös (`Versteigerungsort274.berichtigung274b`, Lesart wie dort); ohne Verwahrung sagt Satz 2 nichts (der ganze Betrag ungeregelt).
    * @key p434/abs3/satz2 -/
def berichtigung434 (l : Lesart274b) (verwahrung : Bool) (zins : Nat) (vorschuss : Option Nat) : Option Berichtigung274b :=
  if verwahrung then berichtigung274b l zins vorschuss else some ⟨0, 0, zins⟩

/-! ## Sätze -/

/-- **§§ 433, 434 Abs 1 Satz 1:** -/
theorem pflicht434_beispiele :
    bekanntmachung433 true = .besteht ∧ bekanntmachung433 false = .nichtGeregelt ∧
    pflicht434 true = .besteht ∧ pflicht434 false = .nichtGeregelt := by decide

/-- **§ 434 Abs 1 Satz 3 (Rang):** Meistbot vor Schätzwert vor angegebenem Erlös; null ist kein Betrag. -/
theorem grundlage434_beispiele :
    grundlage434 (some 1) (some 2) (some 3) = some 1 ∧ grundlage434 none (some 2) (some 3) = some 2 ∧
    grundlage434 none none (some 3) = some 3 ∧ grundlage434 none none none = none ∧
    grundlage434 (some 0) (some 2) none = none ∧ grundlage434 none (some 0) (some 3) = none ∧
    grundlage434 none none (some 0) = none := by decide

/-- **§ 434 Abs 1 Satz 2 (Monate, Grenzen):** Verwahrung ab 31. Jänner 2026: am 27. Februar ein Monat; am 28. Februar (Monatstag) je nach Lesart zwei oder einer; am 1. März zwei. Lesarten weichen nur am Monatstag ab. Ein letzter Tag vor dem ersten: `none`. -/
theorem monate434_lesarten :
    monate434 .beginntAmMonatstag (kt 2026 1 31) (kt 2026 1 31) = some 1 ∧
    monate434 .endetAmMonatstag (kt 2026 1 31) (kt 2026 1 31) = some 1 ∧
    monate434 .beginntAmMonatstag (kt 2026 1 31) (kt 2026 2 27) = some 1 ∧
    monate434 .endetAmMonatstag (kt 2026 1 31) (kt 2026 2 27) = some 1 ∧
    monate434 .beginntAmMonatstag (kt 2026 1 31) (kt 2026 2 28) = some 2 ∧
    monate434 .endetAmMonatstag (kt 2026 1 31) (kt 2026 2 28) = some 1 ∧
    monate434 .beginntAmMonatstag (kt 2026 1 31) (kt 2026 3 1) = some 2 ∧
    monate434 .endetAmMonatstag (kt 2026 1 31) (kt 2026 3 1) = some 2 ∧
    monate434 .beginntAmMonatstag (kt 2026 1 10) (kt 2027 1 10) = some 13 ∧
    monate434 .endetAmMonatstag (kt 2026 1 10) (kt 2027 1 10) = some 12 ∧
    monate434 .beginntAmMonatstag (kt 2026 1 10) (kt 2027 1 9) = some 12 ∧
    monate434 .beginntAmMonatstag (kt 2026 1 10) (kt 2026 1 9) = none ∧
    monate434 .endetAmMonatstag (kt 2026 1 10) (kt 2026 2 11) = some 2 := by decide +kernel

/-- **§ 434 Abs 1 Satz 2 (Beträge):** 1 000 Euro Wert: ein Monat 5 Euro, zwei Monate 10 Euro, ein Tag 10 Euro, drei Tage 30 Euro; Rundungsrahmen bei ungeraden Beträgen; Wert null oder verkehrte Daten `none`. -/
theorem lagerzins434_beispiele :
    lagerzins434 .beginntAmMonatstag true 100000 (kt 2026 1 10) (kt 2026 1 31) = some (500, 500) ∧
    lagerzins434 .beginntAmMonatstag true 100000 (kt 2026 1 10) (kt 2026 2 10) = some (1000, 1000) ∧
    lagerzins434 .endetAmMonatstag true 100000 (kt 2026 1 10) (kt 2026 2 10) = some (500, 500) ∧
    lagerzins434 .beginntAmMonatstag false 100000 (kt 2026 1 10) (kt 2026 1 10) = some (1000, 1000) ∧
    lagerzins434 .beginntAmMonatstag false 100000 (kt 2026 1 10) (kt 2026 1 12) = some (3000, 3000) ∧
    lagerzins434 .beginntAmMonatstag true 101 (kt 2026 1 10) (kt 2026 1 10) = some (0, 1) ∧
    lagerzins434 .beginntAmMonatstag false 150 (kt 2026 1 10) (kt 2026 1 10) = some (1, 2) ∧
    lagerzins434 .beginntAmMonatstag false 101 (kt 2026 1 10) (kt 2026 1 10) = some (1, 2) ∧
    lagerzins434 .beginntAmMonatstag true 0 (kt 2026 1 10) (kt 2026 1 10) = none ∧
    lagerzins434 .beginntAmMonatstag false 0 (kt 2026 1 10) (kt 2026 1 10) = none ∧
    lagerzins434 .beginntAmMonatstag false 100 (kt 2026 1 10) (kt 2026 1 9) = none ∧
    lagerzins434 .beginntAmMonatstag true 100 (kt 2026 1 10) (kt 2026 1 9) = none := by decide +kernel

/-- **§ 434 Abs 2 Z 1 und 2:** -/
theorem zahler434_beispiele :
    glaeubigerZahlt434 (Verwahrung258.verwahrung259 true .ja false false) = .besteht ∧
    glaeubigerZahlt434 .offen = .offen ∧ glaeubigerZahlt434 .nichtGeregelt = .nichtGeregelt ∧
    glaeubigerZahlt434 .ausgeschlossen = .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 8) none .nein = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 9) none .nein = some .besteht ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 9) none .ja = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 9) none .offen = some .offen ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 7) none .nein = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 6) none .nein = none := by decide +kernel

/-- **§ 434 Abs 2 Z 2 (Tag des Wegbringens):** Verkauf am 7. Dezember 2026, zu spät weggebracht am 14.: Der Lagerzins läuft am 13. und am 14., ab dem 15. nicht mehr. Wer schon am 8. wegbringt, zahlt für keinen Tag; ein Wegbringen vor dem Verkauf ist unmöglich, am Tag des Verkaufs möglich. -/
theorem ersteherZahlt434_wegbringen :
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 13) (some (kt 2026 12 14)) .nein = some .besteht ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 14) (some (kt 2026 12 14)) .nein = some .besteht ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 15) (some (kt 2026 12 14)) .nein = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 15) (some (kt 2026 12 14)) .offen = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 8) (some (kt 2026 12 14)) .nein = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 9) (some (kt 2026 12 8)) .nein = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 9) (some (kt 2026 12 7)) .nein = some .nichtGeregelt ∧
    ersteherZahlt434 (kt 2026 12 7) (kt 2026 12 9) (some (kt 2026 12 6)) .nein = none := by decide +kernel

/-- **§ 434 Abs 2 Z 3 (Grenzen):** Aufforderung am 1. Dezember 2026: ab dem 16. Dezember (fünfzehnter Tag) zahlt, wer nicht abgeholt hat; wer am 15. abholt, nie; wer am 20. abholt, vom 16. bis zum 20. -/
theorem empfaengerZahlt434_grenzen :
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 15) none = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 16) none = some .besteht ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 16) (some (kt 2026 12 15)) = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 16) (some (kt 2026 12 16)) = some .besteht ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 20) (some (kt 2026 12 20)) = some .besteht ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 21) (some (kt 2026 12 20)) = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 11 30) none = none ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 20) (some (kt 2026 11 30)) = none ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 1) none = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 1) (some (kt 2026 12 1)) = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 12 1) (kt 2026 12 15) (some (kt 2026 12 20)) = some .nichtGeregelt := by decide +kernel

/-- **§ 434 Abs 3:** Vorschreibung am Hallengericht; Einbringung bei Verwahrung sinngemäß § 274b Abs 2. -/
theorem berichtigung434_beispiele :
    vorschreibung434 1 1 = .besteht ∧ vorschreibung434 1 2 = .nichtGeregelt ∧
    berichtigung434 .restAusErloes true 100 none = some ⟨0, 100, 0⟩ ∧
    berichtigung434 .restAusErloes true 100 (some 60) = some ⟨60, 40, 0⟩ ∧
    berichtigung434 .nurOhneVorschuss true 100 (some 60) = some ⟨60, 0, 40⟩ ∧
    berichtigung434 .restAusErloes true 100 (some 0) = none ∧
    berichtigung434 .restAusErloes false 100 (some 60) = some ⟨0, 0, 100⟩ := by decide

/-- **§ 434 Abs 2 Z 3 und § 281:** Aufforderung am 28. November 2026, die 14 Tage fallen auf Samstag, 12. Dezember, und enden am Montag, dem 14. Bei Abholung am 14. ist für den 13. nichts zu zahlen; bei Abholung am 15. läuft der Lagerzins schon ab dem 13. Ist am 13. noch nicht abgeholt, ist es für diesen Tag `offen`, versäumt ist die Abholfrist des § 281 da noch nicht. -/
theorem fuenfzehnterTag434_und_281 :
    empfaengerZahlt434 (argKalender .offen) (kt 2026 11 28) (kt 2026 12 13) none = some .offen ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 11 28) (kt 2026 12 13) (some (kt 2026 12 14)) = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 11 28) (kt 2026 12 13) (some (kt 2026 12 15)) = some .besteht ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 11 28) (kt 2026 12 12) (some (kt 2026 12 15)) = some .nichtGeregelt ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 11 28) (kt 2026 12 15) none = some .besteht ∧
    Verwertungsversuch280.versaeumt281 (argKalender .offen) (kt 2026 11 28) (kt 2026 12 13) false false = some .nichtGeregelt := by
  decide +kernel

/-- **§ 434 Abs 2 Z 3 (Karfreitag):** Aufforderung am 20. März 2026, die 14 Tage enden rechnerisch am Karfreitag, 3. April. Bei Abholung am Dienstag, 7. April, ist für den 4. `offen`, ob zu zahlen ist (ob das Ende rückt); bei Abholung am 8. ist ab dem 4. zu zahlen. -/
theorem empfaengerZahlt434_karfreitag :
    empfaengerZahlt434 (argKalender .offen) (kt 2026 3 20) (kt 2026 4 4) (some (kt 2026 4 7)) = some .offen ∧
    empfaengerZahlt434 (argKalender .offen) (kt 2026 3 20) (kt 2026 4 4) (some (kt 2026 4 8)) = some .besteht := by
  decide +kernel

end AustrianLawLean.EO.Lagerzins434
