import AustrianLawLean.Wahlen.Stichzeit

/-!
# Burgenländische Landtagswahlordnung 1995: Briefwahl, gültige Stimme, Vorzugsstimmen (§§ 54c, 60 bis 62 LTWO)

Fassung: RIS, Fassung vom 28. Dezember 2026, CC BY 4.0. Landtagswahlordnung 1995 (Gesetzesnummer `10000427`). Dokumentnummern:
§ 54c `LBG40026903`, § 60 `LBG40009985`, § 61 `LBG40024393`, § 62 `LBG40009987`.

Zitate:
* **§ 54c Abs 3 LTWO:** „Die Stimmabgabe im Wege der Briefwahl ist nichtig, wenn 1. die Wahlkarte nicht spätestens am zweiten Tag vor dem
  Wahltag bis 14 Uhr bei der zuständigen Gemeinde eingelangt ist, oder die Wahlkarte nicht am Wahltag während der Öffnungszeiten des
  Wahllokals bei einer Wahlbehörde innerhalb des Wahlkreises des Wahlberechtigten oder nicht bei einer Sonderwahlbehörde gemäß § 10
  Abs. 1 Z 1 abgegeben wurde, […] 3. die Wahlkarte nicht zugeklebt ist, […] 5. die Wahlkarte kein Wahlkuvert enthält, 6. die Wahlkarte
  zwei oder mehrere Wahlkuverts enthält“
* **§ 60 Abs 3 LTWO:** „Der Wähler kann auf der Wahlkreisliste (§§ 35, 40) höchstens drei Wahlwerbern je eine Vorzugsstimme geben.“
* **§ 60 Abs 4 LTWO:** „Jeder Wähler ist berechtigt, auf dem Stimmzettel einem Wahlwerber auf der Landesliste (§ 81) eine Vorzugsstimme zu
  geben.“
* **§ 61 Abs 3 Z 6 LTWO:** „Werden Vorzugsstimmen Wahlwerbern verschiedener Parteilisten gegeben, so gilt die Vorzugsstimme oder gelten die
  Vorzugsstimmen nur für den oder die Wahlwerber dessen oder deren Partei zusätzlich bezeichnet wurde.“
* **§ 61 Abs 4 Z 2 LTWO:** „Der Wähler hat zwar keine gültige Vorzugsstimme oder keine gültigen Vorzugsstimmen gemäß Abs. 3 abgegeben, aber
  mehreren Wahlwerbern derselben Parteiliste auf der Landesliste sowie auf der Wahlkreisliste entgegen § 60 Abs. 3 sowie § 60 Abs. 4 in
  den hiefür vorgesehenen Kästchen auf dem amtlichen Stimmzettel des Wahlkreises eindeutig Vorzugsstimmen gegeben und zusätzlich keine
  andere Partei gewählt.“
* **§ 61 Abs 5 LTWO:** „… so gilt der Stimmzettel als gültige Stimme für diese Partei, selbst wenn eine andere Partei bezeichnet wurde.“
* **§ 62 Abs 2 LTWO:** „Leere Wahlkuverts zählen als ungültige Stimmzettel.“
* **§ 62 Abs 3 LTWO:** „Enthält ein Wahlkuvert mehrere Stimmzettel, die auf verschiedene Parteien lauten, so zählen sie, wenn sich ihre
  Ungültigkeit nicht schon aus anderen Gründen ergibt, als ein ungültiger Stimmzettel.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 54c gilt in dieser Fassung seit 3. September 2024, die §§ 60 bis 62 sind älter (§ 61 seit 24. Dezember 2021, §§ 60 und 62 seit 5.
Februar 2010). `giltAb` ist der 3. September 2024: `briefwahlNichtig` gibt davor `offen`, `pruefeAm` und `kuvertAm` geben `none`. `pruefe` und `kuvert`
rechnen die geltende Fassung ohne Datum. Frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen des RIS: VfGH und VwGH zu § 61, VfGH auch zu § 62: kein Treffer; die Suche
‚Landtagswahlordnung Burgenland Vorzugsstimme‘ in den Entscheidungstexten des VfGH ergab ebenfalls nichts. Das sagt nur, dass diese Abfragen
nichts ergaben, nicht, dass es keine Entscheidung gibt.

## Befunde

* **Die Vorzugsstimme schlägt das Parteikreuz (`vorzugsstimme_schlaegt_kreuz`):** Eine gültige Vorzugsstimme zählt für ihre Partei, auch
  wenn daneben eine andere Partei angekreuzt ist (§ 61 Abs 5), sofern alle gültigen Vorzugsstimmen dieselbe Partei betreffen.
* **Überzählige Stimmen der einen Liste nehmen der gültigen Stimme der anderen nichts, zum Beispiel in den Fällen von
  `ueberzahl_schadet_nicht` (§ 61 Abs 3 Z 4 und 5, Abs 4 Z 1).**
* **Ohne Vorzugsstimme braucht es genau eine Partei (`ohne_vorzug`).**

## Annahmen (Lesarten)

(1) Jede Vorzugsstimme ist eine eigene Person; die Reihung innerhalb einer Liste spielt für die Gültigkeit keine Rolle. (2) Die
Höchstzahl (eine auf der Landesliste, drei auf der Wahlkreisliste) wird vor der Regel für verschiedene Parteien (§ 61 Abs 3 Z 6)
geprüft; die Regel trifft nur die danach gültigen Stimmen. (3) § 61 Abs 4 Z 2 verlangt Überschreitungen „auf der Landesliste sowie auf der Wahlkreisliste“: Ob eine Überschreitung auf nur
einer der beiden Listen reicht, ist offen.
(4) Ob die vom Wahltag zurückgerechnete Frist des § 54c Abs 3 Z 1 nach § 88 Abs 1 auf den nächsten Werktag rückt, ist offen (siehe
`Wahlen.Stichzeit`). (5) Überzählige Vorzugsstimmen für eine Partei und ein Kreuz bei einer anderen: § 61 Abs 4 nennt den Fall
nicht; ob nach § 62 Abs 1 Z 5 noch eindeutig ist, welche Partei gewählt wurde, ist offen. Ebenso, wenn Vorzugsstimmen für verschiedene
Parteien alle ungültig sind und ein Kreuz genau eine Partei bezeichnet.

## Nicht modelliert

Die Eindeutigkeit von Zeichen und Worten (§ 61 Abs 1 und 7, § 62 Abs 1 Z 4 und 5; Eingabe), der amtliche Stimmzettel (§ 62 Abs 1 Z 1),
die eidesstattliche Erklärung und die Beschädigung der Wahlkarte (§ 54c Abs 3 Z 2, 4 und 7; Eingabe), die Briefwahl in der Behörde
(§ 54c Abs 3a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54c, 60 bis 62 LTWO Burgenland: Briefwahl, Vorzugsstimmen, gültige Stimme, mehrere Stimmzettel | `vorzugsstimme_schlaegt_kreuz`, `ohne_vorzug`

namespace AustrianLawLean.BgldLTWO.Stimme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Wahlen.Stichzeit

/-- Beginn der jüngsten verwendeten Fassungen (§§ 3 und 54c, LGBl. Nr. 53/2024). -/
def giltAb : Datum := ⟨2024, 9, 3⟩

/-- Jedes Ergebnis über eine bestimmte Wahl wird so gelesen: Für Wahltage vor `giltAb` weiß das Modell es nicht. -/
def amWahltag {α : Type} (wahltag : Datum) (ergebnis : α) : Option α :=
  if Datum.lt wahltag giltAb then none else some ergebnis

/-- Wie eine Briefwahlkarte zur Wahlbehörde kommt (§ 54c Abs 1 und 2). -/
inductive Weg where
  /-- An die zuständige Gemeinde, mit Zeitpunkt des Einlangens (Tageszahl und Minute). -/
  | gemeinde (eingang : Eingang)
  /-- Am Wahltag während der Öffnungszeiten bei einer Wahlbehörde des Wahlkreises oder bei der Sonderwahlbehörde. -/
  | wahltagWahlbehoerde

/-- Äußerer Befund der Wahlkarte (§ 54c Abs 3 Z 2 bis 7). -/
structure Karte where
  unbeschaedigt : Bool
  zugeklebt : Bool
  erklaerung : Bool
  kuverts : Nat
  datenErkennbar : Bool

/-- § 54c Abs 3 Z 1 mit § 88 Abs 1: rechtzeitig am zweiten Tag vor dem Wahltag bis 14 Uhr bei der Gemeinde (nach beiden Lesarten der
    Verschiebung `ja`, nach keiner `nein`, sonst `offen`) oder am Wahltag bei einer Wahlbehörde. Wer erst am Wahltag oder danach bei der
    Gemeinde einlangt, ist in jeder Lesart verspätet (Z 1: „vor dem Wahltag“). -/
def rechtzeitig (wahltag : Nat) : Weg → Wertung
  | .gemeinde e => if wahltag ≤ e.tag then .nein else rueck wahltag 2 840 e
  | .wahltagWahlbehoerde => .ja

/-- § 54c Abs 3: Die Stimmabgabe im Wege der Briefwahl ist nichtig. -/
def briefwahlNichtig (wahltag : Datum) (w : Weg) (k : Karte) : Wertung :=
  if Datum.lt wahltag giltAb then .offen else
  (ofBool (!k.unbeschaedigt || !k.zugeklebt || !k.erklaerung || k.kuverts != 1 || !k.datenErkennbar)).oder (rechtzeitig (Datum.toTag wahltag) w).nicht

/-- Ein ausgefüllter Stimmzettel: angezeichnete Parteien, Vorzugsstimmen auf der Landesliste und auf der Wahlkreisliste (je Stimme die
    Partei des Wahlwerbers). -/
structure Zettel where
  parteien : List Nat
  landes : List Nat
  kreis : List Nat

/-- Gehören alle Stimmen der Liste zu derselben Partei? -/
def einePartei : List Nat → Bool
  | [] => true
  | p :: r => r.all (· == p)

/-- § 61 Abs 3 Z 1, 4 und 5: die gültigen Vorzugsstimmen der Landesliste (höchstens eine) und der Wahlkreisliste (höchstens drei). -/
def innerhalbHoechstzahl (z : Zettel) : List Nat :=
  (if z.landes.length ≤ 1 then z.landes else []) ++ (if z.kreis.length ≤ 3 then z.kreis else [])

/-- § 61 Abs 3 Z 6: Bei Vorzugsstimmen für verschiedene Parteien gelten nur die der zusätzlich bezeichneten Partei (bei keiner oder
    mehreren bezeichneten Parteien keine). Überzählige Stimmen (Z 4 und 5) zählen dafür nicht mit (Lesart 2). -/
def gueltigeVorzugsstimmen (z : Zettel) : List Nat :=
  if einePartei (innerhalbHoechstzahl z) then innerhalbHoechstzahl z
  else match z.parteien with
    | [p] => (innerhalbHoechstzahl z).filter (· == p)
    | _ => []

/-- Ergebnis der Gültigkeitsprüfung. -/
inductive Ergebnis where
  | gueltig (partei : Nat)
  | ungueltig
  /-- Der Text lässt es offen (Lesarten 3 und 5): bei einem Zettel gültig für `partei` oder ungültig; bei einem Kuvert mit offenen
      Zetteln verschiedener Parteien ist `partei` nur die erste davon. -/
  | offen (partei : Nat)
  deriving DecidableEq, Repr

/-- § 61 Abs 4 Z 3 und § 62 Abs 1 Z 2 und 3: Ohne Vorzugsstimmen zählt genau eine bezeichnete Partei. -/
def nachPartei (parteien : List Nat) : Ergebnis :=
  match parteien with
  | [p] => .gueltig p
  | _ => .ungueltig

/-- Lesart 5: Neben ungültigen Vorzugsstimmen, für die § 61 Abs 4 nichts sagt, macht ein Kreuz für genau eine Partei den Zettel nicht
    sicher gültig (`offen`); ohne ein solches Kreuz ist er ungültig. -/
def nurKreuz (parteien : List Nat) : Ergebnis :=
  match nachPartei parteien with
  | .gueltig q => .offen q
  | x => x

/-- § 61 Abs 4 Z 2: Mehrere Vorzugsstimmen derselben Partei über die Höchstzahl hinaus, ohne andere bezeichnete Partei. Ist zugleich
    genau eine andere Partei angezeichnet, regelt § 61 Abs 4 den Fall nicht; ob die Partei dann eindeutig hervorgeht (§ 62 Abs 1 Z 5),
    ist offen (Lesart 5). -/
def nachUeberzahl (z : Zettel) (p : Nat) : Ergebnis :=
  if z.parteien.all (· == p) then
    if 1 < z.landes.length && 3 < z.kreis.length then .gueltig p
    else if 1 < z.landes.length || 3 < z.kreis.length then (if z.parteien.isEmpty then .offen p else .gueltig p)
    else nachPartei z.parteien
  else nurKreuz z.parteien

/-- §§ 61, 62: Gültigkeit eines Stimmzettels. Ist keine Vorzugsstimme gültig, stehen aber welche für verschiedene Parteien auf dem Zettel,
    nennt § 61 Abs 4 den Fall nicht: Ein Kreuz für genau eine Partei bleibt `offen` (Lesart 5). -/
def pruefe (z : Zettel) : Ergebnis :=
  match gueltigeVorzugsstimmen z with
  | p :: _ => .gueltig p
  | [] =>
    match z.landes ++ z.kreis with
    | p :: _ => if einePartei (z.landes ++ z.kreis) then nachUeberzahl z p else nurKreuz z.parteien
    | [] => nachPartei z.parteien

/-- § 61 Abs 6 und § 62 Abs 2 und 3: das Wahlkuvert mit seinen Stimmzetteln. Die offenen Zettel hängen an den Lesarten 3 und 5:
    Stehen zwei Parteien fest, ist die Stimme ungültig; steht eine fest, schadet nur ein offener Zettel einer anderen Partei; steht keine
    fest, ist sie bei offenen Zetteln einer Partei offen. Bei offenen Zetteln verschiedener Parteien ist sie nur dann sicher ungültig, wenn
    alle an derselben Lesart 3 hängen (kein Kreuz); sonst kann einer gelten und der andere nicht (`offen`). -/
def kuvert (zettel : List Zettel) : Ergebnis :=
  let e := zettel.map pruefe
  let offene := e.filterMap (fun x => match x with | .offen p => some p | _ => none)
  match e.filterMap (fun x => match x with | .gueltig p => some p | _ => none) with
  | p :: r => if !r.all (· == p) then .ungueltig else if offene.all (· == p) then .gueltig p else .offen p
  | [] => match offene with
    | [] => .ungueltig
    | q :: r =>
      let ohneKreuz := zettel.all (fun z => match pruefe z with | .offen _ => z.parteien.isEmpty | _ => true)
      if !r.all (· == q) && ohneKreuz then .ungueltig else .offen q

/-- §§ 61, 62 für die Wahl am `wahltag`. -/
def pruefeAm (wahltag : Datum) (z : Zettel) : Option Ergebnis := amWahltag wahltag (pruefe z)

/-- § 61 Abs 6 und § 62 für die Wahl am `wahltag`. -/
def kuvertAm (wahltag : Datum) (z : List Zettel) : Option Ergebnis := amWahltag wahltag (kuvert z)

/-! ## Sätze -/

/-- **Satz (Vorzugsstimme schlägt Kreuz, § 61 Abs 5):** Sind die gültigen Vorzugsstimmen alle von einer Partei, zählt der Zettel für
    sie, gleich welche Partei angezeichnet ist. -/
theorem vorzugsstimme_schlaegt_kreuz (p : Nat) (parteien landes kreis : List Nat) (r : List Nat)
    (h : einePartei (innerhalbHoechstzahl ⟨parteien, landes, kreis⟩) = true)
    (hv : innerhalbHoechstzahl ⟨parteien, landes, kreis⟩ = p :: r) :
    pruefe ⟨parteien, landes, kreis⟩ = .gueltig p := by
  have : gueltigeVorzugsstimmen ⟨parteien, landes, kreis⟩ = p :: r := by
    unfold gueltigeVorzugsstimmen
    rw [ite_eq_left h]
    exact hv
  simp [pruefe, this]

/-- **Satz (Überzahl der anderen Liste, § 61 Abs 3 Z 4 und 5, Abs 4 Z 1):** Vier Stimmen für eine andere Partei auf der Wahlkreisliste
    oder zwei auf der Landesliste nehmen der gültigen Stimme der anderen Liste nichts, auch gegen ein Kreuz. -/
theorem ueberzahl_schadet_nicht :
    pruefe ⟨[], [1], [2, 2, 2, 2]⟩ = .gueltig 1 ∧ pruefe ⟨[], [2, 2], [1]⟩ = .gueltig 1 ∧
    pruefe ⟨[3], [1], [2, 2, 2, 2]⟩ = .gueltig 1 := by
  decide

/-- **Satz (ohne Vorzugsstimme):** Ohne jede Vorzugsstimme ist der Zettel genau dann gültig für `p`, wenn genau `p` angezeichnet ist. -/
theorem ohne_vorzug (parteien : List Nat) (p : Nat) :
    pruefe ⟨parteien, [], []⟩ = .gueltig p ↔ parteien = [p] := by
  have : pruefe ⟨parteien, [], []⟩ = nachPartei parteien := by
    simp [pruefe, gueltigeVorzugsstimmen, einePartei, innerhalbHoechstzahl]
  rw [this]
  unfold nachPartei
  split
  · simp
  · rename_i h
    constructor
    · intro x; simp at x
    · intro x; exact absurd x (h p)

/-- **Satz (Höchstzahlen, § 61 Abs 3 Z 4 und 5):** Zwei Stimmen auf der Landesliste machen nur diese ungültig, vier auf der
    Wahlkreisliste nur jene. -/
theorem hoechstzahlen_bgld_ltwo :
    innerhalbHoechstzahl ⟨[], [1], [1, 1, 1]⟩ = [1, 1, 1, 1] ∧ innerhalbHoechstzahl ⟨[], [1, 1], [1, 1, 1]⟩ = [1, 1, 1] ∧
    innerhalbHoechstzahl ⟨[], [1], [1, 1, 1, 1]⟩ = [1] := by
  decide

/-- **Satz (verschiedene Parteien, § 61 Abs 3 Z 6):** Vorzugsstimmen für zwei Parteien (innerhalb der Höchstzahlen) zählen nur für die
    bezeichnete; ist keine bezeichnet, ist der Zettel ungültig. Ist eine dritte bezeichnet, bleibt keine Vorzugsstimme gültig, und ob das Kreuz
    zählt, ist offen (Lesart 5). -/
theorem verschiedene_parteien :
    pruefe ⟨[2], [1], [2]⟩ = .gueltig 2 ∧ pruefe ⟨[], [1], [2]⟩ = .ungueltig ∧ pruefe ⟨[3], [1], [2]⟩ = .offen 3 := by
  decide

/-- **Satz (Überzahl, § 61 Abs 4 Z 2):** Zu viele Stimmen auf beiden Listen zählen für die Partei; auf nur einer Liste ohne
    bezeichnete Partei ist es offen, mit ihr gültig; mit anderer bezeichneter Partei ist offen, ob das Kreuz zählt (Lesart 5). -/
theorem ueberzahl :
    pruefe ⟨[], [1, 1], [1, 1, 1, 1]⟩ = .gueltig 1 ∧ pruefe ⟨[], [1, 1], []⟩ = .offen 1 ∧
    pruefe ⟨[1], [1, 1], []⟩ = .gueltig 1 ∧ pruefe ⟨[2], [1, 1], [1, 1, 1, 1]⟩ = .offen 2 := by
  decide

/-- **Satz (Kuvert, § 61 Abs 6, § 62):** leeres Kuvert ungültig, gleiche Parteien zählen einmal, verschiedene gar nicht, ein
    ungültiger Zettel neben einem gültigen schadet nicht. -/
theorem kuvert_faelle_bgld_ltwo :
    kuvert [] = .ungueltig ∧ kuvert [⟨[1], [], []⟩, ⟨[1], [], []⟩] = .gueltig 1 ∧
    kuvert [⟨[1], [], []⟩, ⟨[2], [], []⟩] = .ungueltig ∧ kuvert [⟨[1], [], []⟩, ⟨[1, 2], [], []⟩] = .gueltig 1 ∧
    kuvert [⟨[], [1, 1], []⟩] = .offen 1 := by
  decide

/-- **Satz (offene Zettel im Kuvert):** Was feststeht, bleibt: zwei Parteien ungültig, gleiche Partei gültig; nur ein offener Zettel
    einer anderen Partei lässt die Antwort offen. Zwei offene Zettel verschiedener Parteien sind ungültig, wenn beide nur an Lesart 3 hängen,
    sonst offen. -/
theorem kuvert_offen :
    kuvert [⟨[1], [], []⟩, ⟨[2], [], []⟩, ⟨[], [1, 1], []⟩] = .ungueltig ∧ kuvert [⟨[1], [], []⟩, ⟨[], [1, 1], []⟩] = .gueltig 1 ∧
    kuvert [⟨[2], [], []⟩, ⟨[], [1, 1], []⟩] = .offen 2 ∧ kuvert [⟨[], [1, 1], []⟩, ⟨[], [2, 2], []⟩] = .ungueltig ∧
    kuvert [⟨[], [1, 1], []⟩, ⟨[3], [1], [2]⟩] = .offen 1 := by
  decide

/-- **Satz (Briefwahl, § 54c Abs 3):** Wahl am 19. Jänner 2025: Freitag, 17., 14 Uhr rechtzeitig, eine Minute später nicht; die Abgabe
    am Wahltag bei einer Wahlbehörde ist rechtzeitig; jeder Mangel der Karte macht nichtig. -/
theorem briefwahl_grenze :
    let k : Karte := ⟨true, true, true, 1, true⟩
    let w : Datum := ⟨2025, 1, 19⟩
    let d := Datum.toTag w
    briefwahlNichtig w (.gemeinde ⟨d - 2, 840⟩) k = .nein ∧ briefwahlNichtig w (.gemeinde ⟨d - 2, 841⟩) k = .ja ∧
    briefwahlNichtig w .wahltagWahlbehoerde k = .nein ∧
    briefwahlNichtig w .wahltagWahlbehoerde { k with kuverts := 0 } = .ja ∧
    briefwahlNichtig w .wahltagWahlbehoerde { k with kuverts := 2 } = .ja ∧
    briefwahlNichtig w .wahltagWahlbehoerde { k with zugeklebt := false } = .ja ∧
    briefwahlNichtig w .wahltagWahlbehoerde { k with erklaerung := false } = .ja ∧
    briefwahlNichtig w .wahltagWahlbehoerde { k with unbeschaedigt := false } = .ja ∧
    briefwahlNichtig w .wahltagWahlbehoerde { k with datenErkennbar := false } = .ja := by
  decide +kernel

/-- **Satz (zweiter Tag davor ein Feiertag):** Wahl am 28. Oktober 2029, der 26. ist Nationalfeiertag: Am Samstag, 27., hängt es an
    der Verschiebung. -/
theorem briefwahl_feiertag :
    briefwahlNichtig ⟨2029, 10, 28⟩ (.gemeinde ⟨Datum.toTag ⟨2029, 10, 27⟩, 600⟩) ⟨true, true, true, 1, true⟩ = .offen := by
  decide +kernel

/-- **Satz (Einlangen nach dem Wahltag, § 54c Abs 3 Z 1):** Wahl am 28. Oktober 2029: Der zweite Tag davor ist der Nationalfeiertag;
    eine Karte, die erst am Montag, 29., bei der Gemeinde einlangt, ist nichtig. -/
theorem briefwahl_nach_wahltag :
    briefwahlNichtig ⟨2029, 10, 28⟩ (.gemeinde ⟨Datum.toTag ⟨2029, 10, 29⟩, 600⟩) ⟨true, true, true, 1, true⟩ = .ja := by
  decide +kernel

/-! ## Beispiele (Geltungsbeginn) -/

example : pruefeAm ⟨2024, 9, 2⟩ ⟨[1], [], []⟩ = none ∧ pruefeAm ⟨2024, 9, 3⟩ ⟨[1], [], []⟩ = some (.gueltig 1) ∧
    kuvertAm ⟨2020, 1, 26⟩ [] = none ∧ kuvertAm ⟨2025, 1, 19⟩ [] = some .ungueltig ∧
    briefwahlNichtig ⟨2020, 1, 26⟩ .wahltagWahlbehoerde ⟨true, true, true, 1, true⟩ = .offen := by
  decide +kernel

end AustrianLawLean.BgldLTWO.Stimme
