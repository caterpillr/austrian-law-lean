import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TRDG.Kosten

/-!
# Tiroler Rettungsdienstgesetz 2009: Kosten des Einsatzes, Vergütung, Finanzkraftbeitrag, Fälligkeit, Wertsicherung (§§ 9 bis 12)

Fassung: RIS, Landesrecht Tirol, abgefragt am 25. Dezember 2026 (Gesetzesnummer `20000411`), CC BY 4.0. Dokumentnummern:
§ 9 (`LTI40034967`, seit 1. Jänner 2014; davor `LTI40027192`), § 10 (`LTI40027193`), § 11 (`LTI40035814`, seit 1. Jänner 2014;
davor `LTI40027194` und `LTI40030552`), § 12 (`LTI40027195`), § 19 (`LTI40027202`).

## Geltungsbeginn

Das Gesetz trat am 1. Oktober 2009 in Kraft (§ 19 Abs 1). Für frühere Tage antworten die Funktionen mit `none`. Die
früheren Fassungen der §§ 9 und 11 weichen in den hier gerechneten Regeln nicht ab: § 9 nannte zusätzlich die Berufung an den
unabhängigen Verwaltungssenat, § 11 eine andere Rechtsgrundlage für die Finanzkraft und die Anwendung des AVG beim Bescheid.

Zitate:
* **§ 9 Abs 2 Tiroler Rettungsdienstgesetz 2009 (Satz 1):** „Werden Grundstücke zu den im Abs. 1 genannten Zwecken benützt, so haben die
  Eigentümer der betroffenen Grundstücke bzw. die sonst hierüber Verfügungsberechtigten gegenüber dem Land Tirol Anspruch auf Vergütung
  für die ihnen dadurch verursachten Vermögensnachteile.“
* **§ 10 Abs 1:** „Wenn nicht besondere gesetzliche Bestimmungen oder Vereinbarungen über den Ersatz der Kosten einer Leistung des
  öffentlichen Rettungsdienstes bestehen, hat die Kosten für die Aufwendungen des Rettungseinsatzes derjenige zu tragen, zu dessen
  Gunsten der Rettungseinsatz erfolgt ist.“
* **§ 10 Abs 2:** „Wer mutwillig Leistungen des öffentlichen Rettungsdienstes veranlasst, hat dem Land Tirol die dadurch entstehenden
  Aufwendungen zu ersetzen. Über den Ersatz dieser Aufwendungen entscheiden im Streitfall die ordentlichen Gerichte.“
* **§ 11 Abs 2:** „Die Gemeinden haben weiters jährlich einen Beitrag an das Land Tirol zu entrichten, der dem nach Abs. 1 zu
  entrichtenden Gesamtbeitrag entspricht. Dieser Beitrag ist auf die einzelnen Gemeinden im Verhältnis ihrer Finanzkraft nach § 21
  Abs. 5 des Tiroler Mindestsicherungsgesetzes, LGBl. Nr. 99/2010, in der jeweils geltenden Fassung aufzuteilen.“
* **§ 11 Abs 3 Satz 2:** „Der Beitrag der Gemeinde ist je zu 25 v. H. zum Ende eines Kalenderquartals (31. März, 30. Juni,
  30. September und 31. Dezember) zur Zahlung fällig.“
* **§ 11 Abs 4:** „Der Beitrag der Gemeinden wird durch Bindung an den von der Bundesanstalt Statistik Österreich verlautbarten
  Verbraucherpreisindex 2005 oder den an dessen Stelle tretenden Index wertgesichert. Als Bezugsgröße für die Anpassung dient die für
  den Monat des Inkrafttretens dieses Gesetzes veröffentlichte Indexzahl. Die Anpassung erfolgt jeweils zum Ende eines Kalenderjahres.“
* **§ 12 Abs 1 (Satz 1):** „Das Land Tirol kann als Träger von Privatrechten in Tirol tätige Rettungsorganisationen, ausgenommen
  Rettungseinrichtungen im Sinn des § 2 Abs. 3, nach Maßgabe der im Landesvoranschlag jeweils hierfür vorgesehenen Mittel fördern.“
* **§ 12 Abs 4:** „Ein Anspruch auf Gewährung einer Förderung besteht nicht.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS mit der Norm ‚RettungsdienstG Tir‘ (Justiz, Vwgh, Lvwg): Justiz und Lvwg ohne Treffer, Vwgh zwei
Rechtssätze aus Ro 2021/08/0011 zu § 3 (Sozialversicherung der Helfer), die die hier gerechneten Regeln nicht betreffen. Die Suche nach
‚Rettungsbeitrag‘ (Vfgh, Vwgh) und nach mutwilligen Einsätzen (Justiz, Entscheidungstexte) ergab keine Treffer.

## Befunde

* **Vergütung nur für benützte Grundstücke (`bauliche_anlage_nicht_geregelt`):** § 9 Abs 1 verpflichtet zur Duldung an Grundstücken und
  baulichen Anlagen, Abs 2 nennt als Anlass der Vergütung nur die Benützung von Grundstücken. Für bauliche Anlagen antwortet das Modell
  ‚nicht geregelt‘, nicht ‚kein Anspruch‘; Ansprüche nach anderem Recht prüft es nicht.
* **Mutwilligkeit verdrängt den Kostenträger nach Abs 1 nicht ausdrücklich (`mutwillig_neben_beguenstigtem`):** Abs 2 begründet
  einen Ersatz an das Land; ob daneben die begünstigte Person nach Abs 1 haftet, sagt der Text nicht. Das Modell lässt die Haftung
  nach Abs 1 daneben bestehen (**Lesart**).
* **Abgerundete Anteile überschreiten den Gesamtbetrag nicht (`anteil_summe_hoechstens`):** Für zwei Gemeinden mit zusammen der ganzen
  Finanzkraft bewiesen; die Rundung ordnet der Text nicht an (Lesart).

## Nicht modelliert

* § 9 Abs 1 Hindernisbeseitigung und das „erforderliche Ausmaß“ (Wertungen); die Festsetzung nach § 65 Tiroler Straßengesetz.
* § 10 Abs 1: welche besonderen Bestimmungen oder Vereinbarungen bestehen (Eingabe); die Höhe der Aufwendungen.
* § 11 Abs 2: Berechnung der Finanzkraft (Eingabe); Abs 3 Satz 1 Bescheid. Ob eine Gemeinde den Beitrag schon schuldet (§ 18 Abs 2,
  bis zur Aufnahme durch die Rettungseinrichtung nicht), steht in `TRDG.Kosten`; `anteilCent` und `rechtzeitig` setzen die Pflicht voraus.
* § 11 Abs 4: die Indexzahlen (Eingabe) und ihr Verlauf; ob eine Indexsenkung den Beitrag senkt, folgt aus der Formel, nicht aus
  einer eigenen Anordnung des Textes (Lesart).
* § 12 Abs 2 und 3 (Sachförderung, Richtlinien), § 13 bis § 16, § 17 (siehe `TRDG.Strafen`), § 18 (siehe `TRDG.Kosten`).
-/
-- Modultabelle: §§ 9 bis 12 TRDG (Kosten, Vergütung, Finanzkraftbeitrag, Fälligkeit, Wertsicherung) | `vorrang_verdraengt_abs1`, `finanzkraft_anteil_monoton`, `rate_summe`, `wertgesichert_monoton`

namespace AustrianLawLean.TRDG.Finanzierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 19 Abs 1: Inkrafttreten am 1. Oktober 2009. -/
def geltungsbeginn : Datum := ⟨2009, 10, 1⟩

/-- Antwort nur für Tage ab dem Inkrafttreten. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none

/-! ## Vergütung (§ 9 Abs 2) -/

/-- Was beim Einsatz benützt wurde (§ 9 Abs 1 nennt beides, Abs 2 nur Grundstücke). -/
inductive Benuetzt where
  | grundstueck
  | baulicheAnlage
  deriving DecidableEq, Repr

/-- Ergebnis zur Vergütung nach § 9 Abs 2. -/
inductive Verguetung where
  /-- Anspruch gegen das Land auf die Vermögensnachteile (Festsetzung auf Antrag). -/
  | gegenLand
  /-- Kein Vermögensnachteil, also nichts zu vergüten. -/
  | ohneNachteil
  /-- Der Berechtigte ist weder Eigentümer noch sonst verfügungsberechtigt. -/
  | nichtBerechtigt
  /-- Abs 2 nennt die Benützung baulicher Anlagen nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 9 Abs 2 Satz 1. `eigentuemerOderVerfuegungsberechtigt` und `nachteil` (durch die Benützung verursacht) sind Tatsachen. -/
def verguetung (tag : Datum) (was : Benuetzt) (eigentuemerOderVerfuegungsberechtigt nachteil : Bool) : Option Verguetung :=
  geltend tag <|
    if !eigentuemerOderVerfuegungsberechtigt then .nichtBerechtigt
    else match was with
      | .baulicheAnlage => .nichtGeregelt
      | .grundstueck => if nachteil then .gegenLand else .ohneNachteil

/-- Die Vergütung steht nur beim Grundstück mit Nachteil zu. -/
theorem trdg_verguetung_gdw (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (was : Benuetzt) (e n : Bool) :
    verguetung tag was e n = some .gegenLand ↔ e = true ∧ was = .grundstueck ∧ n = true := by
  cases was <;> cases e <;> cases n <;> simp [verguetung, geltend, hg]

/-- Für bauliche Anlagen schweigt Abs 2. -/
theorem bauliche_anlage_nicht_geregelt :
    verguetung ⟨2026, 6, 1⟩ .baulicheAnlage true true = some .nichtGeregelt := by decide

example : verguetung ⟨2026, 6, 1⟩ .grundstueck true true = some .gegenLand :=
  (trdg_verguetung_gdw ⟨2026, 6, 1⟩ (by decide) .grundstueck true true).mpr ⟨rfl, rfl, rfl⟩
example : verguetung ⟨2026, 6, 1⟩ .grundstueck true false = some .ohneNachteil := by decide
example : verguetung ⟨2026, 6, 1⟩ .grundstueck false true = some .nichtBerechtigt := by decide
/-- Grenze des Inkrafttretens. -/
example : verguetung ⟨2009, 9, 30⟩ .grundstueck true true = none ∧
    verguetung ⟨2009, 10, 1⟩ .grundstueck true true = some .gegenLand := by decide

/-! ## Kosten des Einsatzes (§ 10) -/

/-- Wer nach § 10 die Kosten bzw. Aufwendungen trägt. -/
structure Kostenfolge where
  /-- § 10 Abs 1: die Person, zu deren Gunsten der Einsatz erfolgt ist. `false` bei vorrangiger Regelung. -/
  beguenstigteNachAbs1 : Bool
  /-- § 10 Abs 1: es gehen besondere gesetzliche Bestimmungen oder Vereinbarungen vor; wer dann zahlt, sagt dieses Gesetz nicht. -/
  anderweitigGeregelt : Bool
  /-- § 10 Abs 2: die veranlassende Person ersetzt dem Land die Aufwendungen. -/
  veranlasserAnsLand : Wertung
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 2. `vorrang` sind besondere Bestimmungen oder Vereinbarungen über den Kostenersatz (Tatsache);
`beguenstigte` sagt, ob der Einsatz überhaupt zu jemandes Gunsten erfolgt ist; `mutwillig` ist eine Wertung über die Veranlassung.
Ob Abs 1 neben Abs 2 greift, ordnet der Text nicht an; das Modell führt beide Folgen nebeneinander. -/
def kostentraeger (tag : Datum) (vorrang beguenstigte : Bool) (mutwillig : Wertung) : Option Kostenfolge :=
  geltend tag
    { beguenstigteNachAbs1 := beguenstigte && !vorrang
      anderweitigGeregelt := vorrang
      veranlasserAnsLand := mutwillig }

/-- § 10 Abs 1: Ohne vorrangige Regelung trägt die begünstigte Person die Kosten; mit ihr sagt Abs 1 nichts. -/
theorem vorrang_verdraengt_abs1 (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (b : Bool) (w : Wertung) :
    (kostentraeger tag true b w).map Kostenfolge.beguenstigteNachAbs1 = some false ∧
      (kostentraeger tag false true w).map Kostenfolge.beguenstigteNachAbs1 = some true := by
  simp [kostentraeger, geltend, hg]

/-- Ausgewiesen (entfaltet die Definition): Der Ersatz an das Land hängt allein an der Mutwilligkeit, auch wenn eine Vereinbarung über die Kosten besteht. -/
theorem mutwillig_neben_vorrang (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (v b : Bool) (w : Wertung) :
    (kostentraeger tag v b w).map Kostenfolge.veranlasserAnsLand = some w := by
  simp [kostentraeger, geltend, hg]

/-- Mutwillige Alarmierung zugunsten einer anderen Person: beide Folgen stehen nebeneinander. -/
theorem mutwillig_neben_beguenstigtem :
    kostentraeger ⟨2026, 6, 1⟩ false true .ja = some ⟨true, false, .ja⟩ := by decide

example : (kostentraeger ⟨2026, 6, 1⟩ true true .nein).map Kostenfolge.beguenstigteNachAbs1 = some false :=
  (vorrang_verdraengt_abs1 ⟨2026, 6, 1⟩ (by decide) true .nein).1
example : (kostentraeger ⟨2026, 6, 1⟩ true false .offen).map Kostenfolge.veranlasserAnsLand = some .offen :=
  mutwillig_neben_vorrang _ (by decide) _ _ _
example : kostentraeger ⟨2026, 6, 1⟩ false false .nein = some ⟨false, false, .nein⟩ := by decide
example : kostentraeger ⟨2009, 9, 30⟩ false true .nein = none := by decide

/-! ## Finanzkraftbeitrag (§ 11 Abs 2) -/

/-- § 11 Abs 2: Anteil einer Gemeinde am Gesamtbetrag im Verhältnis ihrer Finanzkraft (`eigene` zu `eigene + uebrige`), abgerundet auf
Cent (Lesart; der Text ordnet keine Rundung an). Ohne Finanzkraft aller Gemeinden ist die Aufteilung unbestimmt (`none`). -/
def anteilCent (tag : Datum) (gesamtCent eigene uebrige : Nat) : Option Nat :=
  if eigene + uebrige = 0 then none
  else geltend tag (gesamtCent * eigene / (eigene + uebrige))

/-- Rechenschritt: Mehr eigene Finanzkraft (bei gleicher Finanzkraft der übrigen) bedeutet nie einen kleineren Anteil. -/
theorem finanzkraft_anteil_monoton_nat (G a b r : Nat) (hab : a ≤ b) (hr : 0 < a + r) :
    G * a / (a + r) ≤ G * b / (b + r) := by
  have hbr : 0 < b + r := by omega
  rw [Nat.le_div_iff_mul_le hbr]
  have h1 : G * a / (a + r) * (a + r) ≤ G * a := Nat.div_mul_le_self _ _
  have h2 : a * (b + r) ≤ b * (a + r) := by
    have h3 : a * r ≤ b * r := Nat.mul_le_mul_right r hab
    have e1 : a * (b + r) = a * b + a * r := Nat.mul_add a b r
    have e2 : b * (a + r) = b * a + b * r := Nat.mul_add b a r
    have e3 : a * b = b * a := Nat.mul_comm a b
    omega
  have h4 : G * a / (a + r) * (b + r) * (a + r) ≤ G * b * (a + r) := by
    have h5 : G * a / (a + r) * (a + r) * (b + r) ≤ G * a * (b + r) := Nat.mul_le_mul_right _ h1
    have h6 : G * (a * (b + r)) ≤ G * (b * (a + r)) := Nat.mul_le_mul_left G h2
    have e1 : G * a / (a + r) * (b + r) * (a + r) = G * a / (a + r) * (a + r) * (b + r) := Nat.mul_right_comm _ _ _
    have e2 : G * a * (b + r) = G * (a * (b + r)) := Nat.mul_assoc _ _ _
    have e3 : G * b * (a + r) = G * (b * (a + r)) := Nat.mul_assoc _ _ _
    omega
  exact Nat.le_of_mul_le_mul_right h4 hr

/-- Rechenschritt zu `anteil_summe_hoechstens`. -/
theorem anteil_summe_nat (G a b : Nat) : G * a / (a + b) + G * b / (a + b) ≤ G := by
  cases hn : a + b with
  | zero => simp
  | succ k =>
    have h1 : G * a / (k + 1) * (k + 1) ≤ G * a := Nat.div_mul_le_self _ _
    have h2 : G * b / (k + 1) * (k + 1) ≤ G * b := Nat.div_mul_le_self _ _
    have h3 : (G * a / (k + 1) + G * b / (k + 1)) * (k + 1) ≤ G * (k + 1) := by
      have e1 : (G * a / (k + 1) + G * b / (k + 1)) * (k + 1) = G * a / (k + 1) * (k + 1) + G * b / (k + 1) * (k + 1) :=
        Nat.add_mul _ _ _
      have e2 : G * a + G * b = G * (k + 1) := by rw [← Nat.mul_add, hn]
      omega
    exact Nat.le_of_mul_le_mul_right h3 (by omega)

/-- Mehr eigene Finanzkraft (bei gleicher Finanzkraft der übrigen) bedeutet nie einen kleineren Anteil. -/
theorem finanzkraft_anteil_monoton (tag : Datum) (G a b r x y : Nat) (hab : a ≤ b) (ha : 0 < a + r) (hx : anteilCent tag G a r = some x)
    (hy : anteilCent tag G b r = some y) : x ≤ y := by
  unfold anteilCent geltend at hx hy
  rw [ite_eq_right (by omega : ¬ a + r = 0)] at hx
  rw [ite_eq_right (by omega : ¬ b + r = 0)] at hy
  split at hx
  · rename_i h
    simp only [h, ↓reduceIte] at hy
    injection hx with hx
    injection hy with hy
    subst hx hy
    exact finanzkraft_anteil_monoton_nat G a b r hab ha
  · cases hx

/-- Zwei Gemeinden, die zusammen die ganze Finanzkraft haben: Die abgerundeten Anteile übersteigen den Gesamtbetrag nie. -/
theorem anteil_summe_hoechstens (tag : Datum) (G a b x y : Nat) (hx : anteilCent tag G a b = some x)
    (hy : anteilCent tag G b a = some y) : x + y ≤ G := by
  unfold anteilCent geltend at hx hy
  split at hx
  · cases hx
  · rename_i h0
    rw [ite_eq_right (by omega : ¬ b + a = 0), Nat.add_comm b a] at hy
    split at hx
    · rename_i h
      simp only [h, ↓reduceIte] at hy
      injection hx with hx
      injection hy with hy
      subst hx hy
      exact anteil_summe_nat G a b
    · cases hx

example : (25000 : Nat) ≤ 40000 := finanzkraft_anteil_monoton ⟨2026, 6, 1⟩ 100000 1 2 3 25000 40000 (by decide) (by decide) (by decide) (by decide)
example : (33333 : Nat) + 66666 ≤ 100000 := anteil_summe_hoechstens ⟨2026, 6, 1⟩ 100000 1 2 33333 66666 (by decide) (by decide)

/-- Beispiel: 100 000 Cent, Finanzkraft 1 zu 2: 33 333 und 66 666 Cent. -/
example : anteilCent ⟨2026, 6, 1⟩ 100000 1 2 = some 33333 ∧ anteilCent ⟨2026, 6, 1⟩ 100000 2 1 = some 66666 := by decide
example : anteilCent ⟨2026, 6, 1⟩ 100000 0 0 = none := by decide
example : anteilCent ⟨2009, 9, 30⟩ 100000 1 2 = none := by decide

/-! ## Fälligkeit (§ 11 Abs 3) -/

/-- Die vier Zahlungstermine eines Jahres: 31. März, 30. Juni, 30. September, 31. Dezember. -/
def termin (jahr : Nat) : Fin 4 → Datum
  | 0 => ⟨jahr, 3, 31⟩
  | 1 => ⟨jahr, 6, 30⟩
  | 2 => ⟨jahr, 9, 30⟩
  | 3 => ⟨jahr, 12, 31⟩

/-- Ob die Rate `q` am Tag `zahlung` noch rechtzeitig gezahlt wird. Fällt der Termin auf einen freien Tag, sagt das Gesetz nicht, ob er
rückt; das Modell antwortet zwischen dem Termin und dem nächsten Werktag `offen`. -/
def rechtzeitig (jahr : Nat) (q : Fin 4) (zahlung : Datum) : Option Wertung :=
  geltend (termin jahr q) (rechtzeitigMitOderOhneVerschiebung (termin jahr q) zahlung)

/-- § 11 Abs 3 Satz 2: je 25 v. H.; die ersten drei Raten werden abgerundet, die vierte trägt den Rest (Lesart). -/
def rateCent (beitragCent : Nat) : Fin 4 → Nat
  | 3 => beitragCent - 3 * (beitragCent / 4)
  | _ => beitragCent / 4

/-- Die vier Raten ergeben den ganzen Beitrag. -/
theorem rate_summe (b : Nat) : rateCent b 0 + rateCent b 1 + rateCent b 2 + rateCent b 3 = b := by
  simp only [rateCent]; omega

example : rateCent 1001 0 + rateCent 1001 1 + rateCent 1001 2 + rateCent 1001 3 = 1001 := rate_summe 1001
example : rateCent 1001 0 = 250 ∧ rateCent 1001 3 = 251 := by decide

/-- 31. März 2026 ist ein Dienstag: am Termin rechtzeitig, am Tag danach nicht. -/
theorem faellig_maerz : rechtzeitig 2026 0 ⟨2026, 3, 31⟩ = some .ja ∧ rechtzeitig 2026 0 ⟨2026, 4, 1⟩ = some .nein := by
  decide +kernel

/-- 31. Dezember 2028 ist ein Sonntag, der 1. Jänner 2029 Neujahr: bis zum 2. Jänner 2029 offen, ab dem 3. Jänner nicht mehr. -/
theorem faellig_dezember_sonntag :
    rechtzeitig 2028 3 ⟨2028, 12, 31⟩ = some .ja ∧ rechtzeitig 2028 3 ⟨2029, 1, 2⟩ = some .offen ∧
      rechtzeitig 2028 3 ⟨2029, 1, 3⟩ = some .nein := by decide +kernel

/-- Termine vor dem Inkrafttreten gibt es nicht: 30. September 2009 ist `none`, 31. Dezember 2009 nicht. -/
example : rechtzeitig 2009 2 ⟨2009, 9, 30⟩ = none ∧ rechtzeitig 2009 3 ⟨2009, 12, 31⟩ = some .ja := by decide +kernel

/-! ## Wertsicherung (§ 11 Abs 4) -/

/-- § 11 Abs 4: der Beitrag je Einwohnergleichwert (4 Euro = 400 Cent nach Abs 1), angepasst im Verhältnis der Indexzahlen
(`basis`: Indexzahl für Oktober 2009, `aktuell`: Indexzahl zum Ende des Kalenderjahres), in derselben Einheit (etwa Zehntelpunkte),
abgerundet (Lesart). Ohne Basis ist nichts zu rechnen. -/
def wertgesichertCent (basis aktuell : Nat) : Option Nat :=
  if basis = 0 then none else some (400 * aktuell / basis)

/-- Bei unverändertem Index bleibt der Beitrag bei 4 Euro. -/
theorem wertgesichert_basis (b : Nat) (h : 0 < b) : wertgesichertCent b b = some 400 := by
  simp [wertgesichertCent, Nat.ne_of_gt h, Nat.mul_div_cancel 400 h]

/-- Ein höherer Index bedeutet nie einen kleineren Beitrag. -/
theorem wertgesichert_monoton (basis a b x y : Nat) (hab : a ≤ b) (ha : wertgesichertCent basis a = some x)
    (hb : wertgesichertCent basis b = some y) : x ≤ y := by
  unfold wertgesichertCent at ha hb
  split at ha
  · cases ha
  · rename_i h
    simp only [h, ↓reduceIte] at hb
    injection ha with ha
    injection hb with hb
    subst ha hb
    exact Nat.div_le_div_right (Nat.mul_le_mul_left 400 hab)

example : wertgesichertCent 1000 1000 = some 400 := wertgesichert_basis 1000 (by decide)
example : (400 : Nat) ≤ 440 := wertgesichert_monoton 1000 1000 1100 400 440 (by decide) (by decide) (by decide)
/-- Ein Index um ein Zehntel höher hebt 4 Euro auf 4,40 Euro; ein niedrigerer Index senkt den Betrag rechnerisch. -/
example : wertgesichertCent 1000 1100 = some 440 ∧ wertgesichertCent 1000 900 = some 360 ∧ wertgesichertCent 0 1000 = none := by
  decide

/-! ## Förderungen (§ 12) -/

/-- Stellung einer Organisation zur Förderung nach § 12. -/
inductive Foerderung where
  /-- Förderung möglich, aber nach § 12 Abs 4 ohne Anspruch. -/
  | moeglichOhneAnspruch
  /-- Nicht unter § 12 Abs 1: keine Rettungsorganisation in Tirol oder Rettungseinrichtung nach § 2 Abs 3. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 4: Rettungsorganisationen mit Tätigkeit in Tirol, ausgenommen Rettungseinrichtungen nach § 2 Abs 3. Ein Ergebnis
„Anspruch“ gibt es nicht (Abs 4). -/
def foerderung (tag : Datum) (rettungsorganisationInTirol rettungseinrichtung : Bool) : Option Foerderung :=
  geltend tag (if rettungsorganisationInTirol && !rettungseinrichtung then .moeglichOhneAnspruch else .nichtErfasst)

/-- Eine Rettungseinrichtung nach § 2 Abs 3 ist von der Förderung ausgenommen. -/
theorem rettungseinrichtung_ausgenommen :
    foerderung ⟨2026, 6, 1⟩ true true = some .nichtErfasst ∧
      foerderung ⟨2026, 6, 1⟩ true false = some .moeglichOhneAnspruch := by decide

end AustrianLawLean.TRDG.Finanzierung
