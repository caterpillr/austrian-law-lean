import AustrianLawLean.TTG.Transport

/-!
# Tiertransportgesetz 2007: Transporte von Jungtieren (§ 20a Abs 2 und 3)

Keine Rechtsauskunft. Siehe README.

Vorausgesetzt wird, dass der Transport in den Geltungsbereich fällt (§ 1: in Verbindung mit einer wirtschaftlichen Tätigkeit).

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tiertransportgesetz 2007 (Gesetzesnummer 20005398), § 20a
`NOR40245963`, § 24 `NOR40245960`.

## Geltungsbeginn

§ 20a in dieser Fassung gilt seit 1. September 2022 (§ 24 Abs 10); vorher gab es ihn nicht. Jede Funktion nimmt den Stichtag und
antwortet für frühere Tage „nicht modelliert“ (`none` bzw. `offen`).

## Modellierte Bestimmungen

* **§ 20a Abs 2 Satz 1:** „Unbeschadet von Abs. 1 dürfen Kälber, Lämmer, Kitze (Zickel), Fohlen und Ferkel auch bis zu einem Alter von drei
  Wochen innerbetrieblich, sowie von und zur Alm- und/oder Weidefläche transportiert werden.“
* **§ 20a Abs 2 Satz 2:** „Darüber hinaus dürfen diese Tiere innerösterreichisch einmalig direkt zwischen zwei landwirtschaftlichen Betrieben
  transportiert werden, wenn die Tiere zur Bestandsergänzung: 1. innerhalb des Bundeslandes, in dem sich der Betrieb befindet, oder
  2. außerhalb des eigenen Bundeslandes bis höchstens 100 km transportiert werden.“
* **§ 20a Abs 3:** „Transporte von Kälbern, Lämmern, Kitzen (Zickeln), Fohlen und Ferkeln, die älter als drei Wochen sind, müssen so
  abgeschlossen werden, dass keine Ruhezeit gemäß Anhang 1, Kapitel V Ziffer 1.5. der Verordnung (EG) Nr. 1/2005 erforderlich ist. Beträgt
  die Beförderungszeit bis zur Ruhezeit gemäß Anhang 1, Kapitel V Ziffer 1.5 der Verordnung (EG) Nr. 1/2005 weniger als acht Stunden,
  dürfen die Transporte nach erfolgter Ruhezeit fortgesetzt werden. Die Transporte müssen danach so abgeschlossen werden, dass keine weitere
  Ruhezeit gemäß Anhang 1, Kapitel V Ziffer 1.5 der Verordnung (EG) Nr. 1/2005 erforderlich ist.“

## Unionsrecht daneben

Die Verordnung (EG) Nr. 1/2005 gilt unmittelbar neben § 20a. Nach Anhang I Kapitel I Nummer 2 Buchstabe e gelten weniger als drei Wochen
alte Ferkel, weniger als eine Woche alte Lämmer und weniger als zehn Tage alte Kälber als nicht transportfähig, außer sie werden über
weniger als 100 km befördert (CELEX 32005R0001, am 25. Dezember 2026 über CELLAR gelesen). `abs2` rechnet das nicht; `euZuJung` prüft diese
eine Regel. Buchstabe c (Nabelwunde) und die übrigen Regeln der Verordnung sind nicht modelliert.

## Lesarten

* **Drei Wochen sind 21 Tage** (wie in `TTG.Transport`); „bis zu“ schließt den 21. Tag ein, „älter als“ beginnt mit dem 22. Tag.
* **Erlaubnis, kein Verbot (Abs 2):** Abs 2 nennt Fälle, in denen junge Tiere transportiert werden dürfen. Für andere Transporte sagt er
  nichts; ob sie erlaubt sind, ergibt sich aus Abs 1 (Ausfuhr) und aus der Verordnung (EG) Nr. 1/2005 (nicht modelliert). Das Modell gibt dort
  `nichtInAbs2`, nie „verboten“.
* **„außerhalb des eigenen Bundeslandes bis höchstens 100 km“:** Der Satz lässt offen, ob die 100 km die ganze Fahrt oder nur den Teil
  außerhalb des eigenen Bundeslandes messen. Liegen beide Maße bei höchstens 100 km, ist die Antwort `erlaubt`; liegen beide darüber,
  `nichtInAbs2`; sonst `offen`.
* **Ziel im eigenen Bundesland:** Liegt ein Teil der Strecke außerhalb, ist das Ergebnis bei einer ganzen Fahrt bis 100 km `erlaubt`
  (Z 1 nach dem Ziel, sonst Z 2 mit beiden Maßen), darüber `offen`.
* **Abs 3 und die Zahl der Ruhezeiten:** Wer eine zweite Ruhezeit braucht, erfüllt Abs 3 nie.

## Rechtsprechung

`ris.py judikatur "TTG 2007 §20a"` (Landesverwaltungsgerichte) am 25. Dezember 2026: keine Treffer; unter „TTG 2007 §21“ beim
Verwaltungsgerichtshof (9 Rechtssätze, alle gelesen) betrifft keiner § 20a.

## Befunde

* **Innerbetrieblich und zur Alm immer (`innerbetrieblich_und_alm`):** Für die fünf Arten bis 21 Tage gilt das ohne Entfernungs- oder
  Einmaligkeitsbedingung.
* **Innerhalb des Bundeslandes nennt § 20a keine Entfernungsgrenze (`im_bundesland_ohne_grenze`), das Unionsrecht für sehr junge Ferkel,
  Lämmer und Kälber schon (`ferkel_ttg_und_eu`).**
* **Eine zweite Ruhezeit ist nie zulässig (`zwei_ruhezeiten_nie`), eine erste nur nach weniger als acht Stunden (`eine_ruhezeit_gdw`).**

## Nicht modelliert

* Die Ruhezeiten selbst (Anhang I Kapitel V der Verordnung (EG) Nr. 1/2005): Ob eine erforderlich ist, ist Eingabe.
* § 20a Abs 4 und 7 (Evaluierung, Änderung der Anlage 2): Aufträge an den Bundesminister.
* @nicht-modelliert 20005398/p20a/abs1: Altersbedingung der Ausfuhr steht in `TTG.Transport`.
* @nicht-modelliert 20005398/p20a/abs4: Auftrag zur Evaluierung und zum Bericht, ohne Rechtsfolge für einen Transport.
* @nicht-modelliert 20005398/p20a/abs5: Verbot der Direktausfuhr steht in `TTG.Transport`.
* @nicht-modelliert 20005398/p20a/abs6: Verbot für Zuchttiere steht in `TTG.Transport`.
* @nicht-modelliert 20005398/p20a/abs7: Verordnungsauftrag zur Anlage 2.
-/

-- Modultabelle: § 20a Abs 2 und 3 TTG 2007 | `innerbetrieblich_und_alm`, `eine_ruhezeit_gdw`

namespace AustrianLawLean.TTG.Jungtiere

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TTG

/-- Die Tierarten, die § 20a Abs 2 und 3 nennen; `andere` für alle übrigen. -/
inductive Art where
  | kalb
  | lamm
  | kitz
  | fohlen
  | ferkel
  | andere
  deriving DecidableEq, Repr

/-- Die Art des Transports, soweit § 20a Abs 2 sie unterscheidet. `zwischenBetrieben`: direkt zwischen zwei landwirtschaftlichen Betrieben;
    `kmGesamt` ist die ganze Fahrt, `kmAusserhalb` der Teil außerhalb des Bundeslandes des eigenen Betriebs. -/
inductive Weg where
  | innerbetrieblich
  | vonZurAlmOderWeide
  | zwischenBetrieben (innerOesterreich direkt erstmals bestandsergaenzung : Bool) (imBundesland : Bool) (kmGesamt kmAusserhalb : Nat)
  | sonstiger
  deriving DecidableEq, Repr

/-- Ergebnis zu § 20a Abs 2. -/
inductive Ergebnis where
  /-- Abs 2 erlaubt den Transport (Abs 1 und die Verordnung (EG) Nr. 1/2005, etwa `euZuJung`, bleiben daneben zu beachten). -/
  | erlaubt
  /-- Ob die 100-km-Grenze eingehalten ist, hängt an der Lesart. -/
  | offen
  /-- Abs 2 erfasst den Transport nicht; das Modell sagt nicht, ob er aus anderem Grund erlaubt oder verboten ist. -/
  | nichtInAbs2
  /-- Die Frage stellt sich nicht: andere Tierart oder älter als drei Wochen. -/
  | nichtErfasst
  /-- Widersprüchliche Eingabe: Der Teil außerhalb des Bundeslandes ist länger als die ganze Fahrt, oder das Ziel liegt
  außerhalb, aber kein Teil der Fahrt. -/
  | eingabeWiderspruechlich
  deriving DecidableEq, Repr

/-- § 20a Abs 2: Darf ein Tier bis zu drei Wochen (21 Tage) auf diesem Weg transportiert werden? `none` vor dem 1. September 2022.
    @key 20005398/p20a/abs2 -/
def abs2 (stichtag : Datum) (art : Art) (alterTage : Nat) (weg : Weg) : Option Ergebnis :=
  if Datum.lt stichtag fassung2022 then none
  else some (
    if art == .andere || decide (21 < alterTage) then .nichtErfasst
    else match weg with
      | .innerbetrieblich => .erlaubt
      | .vonZurAlmOderWeide => .erlaubt
      | .sonstiger => .nichtInAbs2
      | .zwischenBetrieben inner direkt erstmals ergaenzung imLand km kmAus =>
        if km < kmAus || (!imLand && kmAus == 0) then .eingabeWiderspruechlich
        else if !(inner && direkt && erstmals && ergaenzung) then .nichtInAbs2
        else if imLand then (if kmAus == 0 || km ≤ 100 then .erlaubt else .offen)
        else if km ≤ 100 then .erlaubt
        else if kmAus ≤ 100 then .offen
        else .nichtInAbs2)

/-- § 20a Abs 3: Erfüllt ein Transport eines Tiers älter als drei Wochen die Ruhezeitbedingung? `ruhezeiten` ist die Zahl der nach Anhang I
    Kapitel V Ziffer 1.5 erforderlichen Ruhezeiten, `minutenBisRuhe` die Beförderungszeit bis zur ersten. `none` für andere Arten, jüngere
    Tiere und für Stichtage vor dem 1. September 2022.
    @key 20005398/p20a/abs3 -/
def abs3 (stichtag : Datum) (art : Art) (alterTage ruhezeiten minutenBisRuhe : Nat) : Option Bool :=
  if Datum.lt stichtag fassung2022 || art == .andere || decide (alterTage ≤ 21) then none
  else some (ruhezeiten == 0 || (ruhezeiten == 1 && decide (minutenBisRuhe < 480)))

/-- Anhang I Kapitel I Nummer 2 Buchstabe e der Verordnung (EG) Nr. 1/2005: Ist das Tier wegen Alter und Strecke nicht transportfähig?
    Alter „weniger als“ drei Wochen (Ferkel), eine Woche (Lämmer), zehn Tage (Kälber), Strecke ab 100 km. Andere Arten nennt die Stelle nicht
    (`false` heißt nur: nicht nach dieser Regel). -/
def euZuJung (art : Art) (alterTage km : Nat) : Bool :=
  decide (100 ≤ km) && ((art == .ferkel && decide (alterTage < 21)) || (art == .lamm && decide (alterTage < 7)) ||
    (art == .kalb && decide (alterTage < 10)))

/-! ## Sätze -/

/-- Innerbetrieblich sowie von und zur Alm oder Weide darf jedes der fünf Tiere bis 21 Tage transportiert werden. -/
theorem innerbetrieblich_und_alm (t : Datum) (art : Art) (a : Nat) (ht : Datum.lt t fassung2022 = false) (hart : art ≠ .andere)
    (ha : a ≤ 21) : abs2 t art a .innerbetrieblich = some .erlaubt ∧ abs2 t art a .vonZurAlmOderWeide = some .erlaubt := by
  have h : ¬ 21 < a := by omega
  simp [abs2, ht, hart, h]

example : abs2 ⟨2026, 12, 25⟩ .kalb 10 .innerbetrieblich = some .erlaubt ∧ abs2 ⟨2026, 12, 25⟩ .kalb 10 .vonZurAlmOderWeide = some .erlaubt :=
  innerbetrieblich_und_alm _ _ _ (by decide) (by decide) (by decide)

/-- Bleibt der einmalige direkte Transport zur Bestandsergänzung ganz im eigenen Bundesland, gilt keine Entfernungsgrenze. (Liegt
    bei Ziel im Bundesland ein Teil der Strecke außerhalb, ist das Ergebnis bei mehr als 100 km `offen`.) -/
theorem im_bundesland_ohne_grenze (t : Datum) (art : Art) (a km : Nat) (ht : Datum.lt t fassung2022 = false)
    (hart : art ≠ .andere) (ha : a ≤ 21) : abs2 t art a (.zwischenBetrieben true true true true true km 0) = some .erlaubt := by
  have h : ¬ 21 < a := by omega
  simp [abs2, ht, hart, h]

example : abs2 ⟨2026, 12, 25⟩ .ferkel 14 (.zwischenBetrieben true true true true true 250 0) = some .erlaubt :=
  im_bundesland_ohne_grenze _ _ _ _ (by decide) (by decide) (by decide)
example : abs2 ⟨2026, 12, 25⟩ .ferkel 14 (.zwischenBetrieben true true true true true 250 30) = some .offen := by decide
-- Ziel im Bundesland, ein Teil außerhalb: bis 100 km Fahrt erlaubt, darüber offen.
example : abs2 ⟨2026, 12, 25⟩ .ferkel 14 (.zwischenBetrieben true true true true true 50 5) = some .erlaubt ∧
    abs2 ⟨2026, 12, 25⟩ .ferkel 14 (.zwischenBetrieben true true true true true 100 100) = some .erlaubt ∧
    abs2 ⟨2026, 12, 25⟩ .ferkel 14 (.zwischenBetrieben true true true true true 101 5) = some .offen := by decide
-- Unmögliche Eingaben: Teil außerhalb länger als die Fahrt, oder Ziel außerhalb ohne Strecke außerhalb.
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true true false 50 0) = some .eingabeWiderspruechlich ∧
    abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true true true 50 51) = some .eingabeWiderspruechlich := by decide

/-- Ein zweiter Transport (nicht „einmalig“) fällt nie unter Satz 2. -/
theorem zweimal_nie (t : Datum) (art : Art) (a km kmAus : Nat) (inner direkt erg imLand : Bool)
    (ht : Datum.lt t fassung2022 = false) (hart : art ≠ .andere) (ha : a ≤ 21) (hk : kmAus ≤ km) (hz : imLand = true ∨ 0 < kmAus) :
    abs2 t art a (.zwischenBetrieben inner direkt false erg imLand km kmAus) = some .nichtInAbs2 := by
  have h : ¬ 21 < a := by omega
  have hk' : ¬ km < kmAus := by omega
  have hz' : (!imLand && kmAus == 0) = false := by
    rcases hz with rfl | hz
    · rfl
    · have : kmAus ≠ 0 := by omega
      simp [this]
  simp [abs2, ht, hart, h, hk', hz']

example : abs2 ⟨2026, 12, 25⟩ .lamm 14 (.zwischenBetrieben true true false true true 20 0) = some .nichtInAbs2 :=
  zweimal_nie _ _ _ _ _ _ _ _ _ (by decide) (by decide) (by decide) (by decide) (Or.inl rfl)

/-- Eine Ruhezeit ist nach Abs 3 genau dann zulässig, wenn die Beförderungszeit bis zu ihr weniger als acht Stunden beträgt. -/
theorem eine_ruhezeit_gdw (t : Datum) (art : Art) (a m : Nat) (ht : Datum.lt t fassung2022 = false) (hart : art ≠ .andere)
    (ha : 21 < a) : abs3 t art a 1 m = some true ↔ m < 480 := by
  have h : ¬ a ≤ 21 := by omega
  simp [abs3, ht, hart, h]

example : abs3 ⟨2026, 12, 25⟩ .kalb 30 1 479 = some true :=
  (eine_ruhezeit_gdw _ _ _ _ (by decide) (by decide) (by decide)).2 (by decide)

/-- Zwei oder mehr erforderliche Ruhezeiten erfüllt Abs 3 nie. -/
theorem zwei_ruhezeiten_nie (t : Datum) (art : Art) (a n m : Nat) (ht : Datum.lt t fassung2022 = false) (hart : art ≠ .andere)
    (ha : 21 < a) (hn : 2 ≤ n) : abs3 t art a n m = some false := by
  have h : ¬ a ≤ 21 := by omega
  have h0 : n ≠ 0 := by omega
  have h1 : n ≠ 1 := by omega
  simp [abs3, ht, hart, h, h0, h1]

example : abs3 ⟨2026, 12, 25⟩ .fohlen 40 2 60 = some false :=
  zwei_ruhezeiten_nie _ _ _ _ _ (by decide) (by decide) (by decide) (by decide)

/-- Das TTG und das Unionsrecht fallen auseinander: Ein 14 Tage altes Ferkel darf nach § 20a Abs 2 innerhalb des Bundeslandes 120 km
    transportiert werden, ist aber nach der Verordnung für diese Strecke nicht transportfähig. -/
theorem ferkel_ttg_und_eu :
    abs2 ⟨2026, 12, 25⟩ .ferkel 14 (.zwischenBetrieben true true true true true 120 0) = some .erlaubt ∧ euZuJung .ferkel 14 120 = true := by
  decide

example : euZuJung .ferkel 14 99 = false ∧ euZuJung .ferkel 14 100 = true ∧ euZuJung .ferkel 21 500 = false := by decide
example : euZuJung .lamm 6 100 = true ∧ euZuJung .lamm 7 100 = false ∧ euZuJung .kalb 9 100 = true ∧ euZuJung .kalb 10 100 = false := by decide
example : euZuJung .kitz 1 500 = false := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true true false 50 101) = some .eingabeWiderspruechlich := by decide

/-! ## Grenzfälle -/

example : abs2 ⟨2022, 8, 31⟩ .kalb 10 .innerbetrieblich = none := by decide
example : abs2 ⟨2022, 9, 1⟩ .kalb 21 .innerbetrieblich = some .erlaubt := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 22 .innerbetrieblich = some .nichtErfasst := by decide
example : abs2 ⟨2026, 12, 25⟩ .andere 10 .innerbetrieblich = some .nichtErfasst := by decide
example : abs2 ⟨2026, 12, 25⟩ .kitz 10 .sonstiger = some .nichtInAbs2 := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true true false 100 100) = some .erlaubt := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true true false 101 100) = some .offen := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true true false 101 101) = some .nichtInAbs2 := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben false true true true false 50 50) = some .nichtInAbs2 := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true false true true false 50 50) = some .nichtInAbs2 := by decide
example : abs2 ⟨2026, 12, 25⟩ .kalb 10 (.zwischenBetrieben true true true false false 50 50) = some .nichtInAbs2 := by decide
example : abs3 ⟨2026, 12, 25⟩ .kalb 22 0 0 = some true := by decide
example : abs3 ⟨2026, 12, 25⟩ .kalb 21 0 0 = none := by decide
example : abs3 ⟨2022, 8, 31⟩ .kalb 30 0 0 = none := by decide
example : abs3 ⟨2026, 12, 25⟩ .andere 30 0 0 = none := by decide
example : abs3 ⟨2026, 12, 25⟩ .kalb 30 1 480 = some false := by decide

end AustrianLawLean.TTG.Jungtiere
