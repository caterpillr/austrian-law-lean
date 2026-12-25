import AustrianLawLean.NRWO.Vorzugsstimmen

/-!
# Nationalratswahl: nicht gewählte Bewerber, Berufung und Nachrücken (§§ 111 und 112 NRWO 1992)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Gesetzesnummer `10001199`): § 111 (`NOR40250869`), § 112
(`NOR12014009`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 111 Abs 1 NRWO 1992: „Wahlwerber, die nicht gewählt wurden oder eine auf sie gefallene Wahl nicht angenommen haben,
sowie solche, die ihr Mandat angenommen, in der Folge aber zurückgelegt haben, bleiben auf der Parteiliste
(Regionalparteiliste, Landesparteiliste, Bundesparteiliste), solange sie nicht ausdrücklich ihre Streichung aus der
Parteiliste verlangt haben (Abs. 4).“

§ 111 Abs 2 NRWO 1992: „Hierbei bestimmt sich die Reihenfolge ihrer Berufung für nicht gewählte Regionalbewerber
nach § 98 Abs. 5, bei nicht gewählten Bewerbern auf Landesparteilisten nach § 102 Abs. 5, und bei nicht gewählten
Bewerbern auf Bundeswahlvorschlägen nach der Reihenfolge der Bundesparteiliste.“

§ 111 Abs 3 NRWO 1992: „(3) Lehnt ein zu berücksichtigender Wahlwerber, der für ein freigewordenes Mandat berufen
wird, diese Berufung ab, so bleibt er dennoch in der Reihe auf der Parteiliste.“

§ 112 Abs 1 NRWO 1992: „(1) Ist auf dem Landeswahlvorschlag die Landesparteiliste durch Tod oder durch Streichung
(§ 111 Abs. 4) erschöpft, so hat die für die Berufung zuständige Landeswahlbehörde den zustellungsbevollmächtigten
Vertreter der Partei, die den Landeswahlvorschlag eingebracht hat, aufzufordern, binnen 14 Tagen bekanntzugeben,
welche von den auf den übrigen Landeswahlvorschlägen aufscheinenden zu berücksichtigenden Wahlwerber im Fall der
Erledigung von Mandaten von der Landeswahlbehörde auf freiwerdende Mandate zu berufen sind.“

## Geltungsbeginn

§ 111 gilt in der Fassung ab 12. Juli 2013 (`NOR40152585`) mit demselben Inhalt wie heute; die Fassung ab 2024 ändert
nur ‚zurückgelegt‘ in ‚zurücklegt‘. Die Funktion `berufen` gibt für Wahltage vor dem 12. Juli 2013 `none`. § 112 gilt
seit 1993.

## Rechtsprechung

Abfrage im VfGH zu „NRWO §111“: 0 Rechtssätze (25. 12. 2026).

## Befunde

* **Auf der Bundesparteiliste zählen beim Nachrücken die Vorzugsstimmen nicht** (`bund_nach_liste`): Bei der
  Zuweisung nach der Wahl reiht § 108 Abs 2 nach Vorzugsstimmen, beim Nachrücken gilt nach § 111 Abs 2 (und § 108
  Abs 3 letzter Satz) allein die Liste. Derselbe Bewerber kann nach der Wahl vorne und beim Nachrücken hinten stehen.
* **Wer ablehnt, bleibt in der Reihe,** wer die Streichung verlangt, nicht.

## Auslegung

* **§ 111 Abs 1 Satz 1** lässt den Ausgeschiedenen auf der Liste. Dass er für das gerade frei gewordene Mandat nicht wieder
  berufen wird (Parameter `ausscheidend` der Reihe), ist eine Lesart.

## Nicht modelliert

* @nicht-modelliert 10001199/p111/abs2/satz5: Verständigung der berührten Wahlbehörden.
* @nicht-modelliert 10001199/p111/abs2/satz6: Verlautbarung und Bekanntgabe des Berufenen.
* § 111 Abs 2 Satz 3 und 4 im Verfahren (Aufforderung, Entscheidung der Behörde, Verlautbarung) außer der Frist;
  § 113 (Wahlschein): Vollzug.
* Welches Amt mit dem Mandat unvereinbar ist (§ 111 Abs 3 Satz 2): Eingabe.
* § 98 Abs 5 Satz 3 (Erschöpfung der Regionalparteiliste): wie § 112 Abs 1, hier nur die Frist von 14 Tagen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111, 112 NRWO 1992: Berufung nicht gewählter Bewerber | `bund_nach_liste`, `rueckkehr_faelle`

namespace AustrianLawLean.NRWO.Nachruecken

open AustrianLawLean.NRWO.Vorzugsstimmen (Ebene reihung)

/-- Beginn der inhaltlich heutigen Fassung des § 111: 12. Juli 2013, als Tageszahl. -/
def geltungsbeginn : Nat := AVG.Fristen.tagNr 2013 7 12

/-- Die Reihe, aus der berufen wird: auf Regional- und Landeslisten nach den Vorzugsstimmen (§ 98 Abs 5, § 102
    Abs 5), auf der Bundesparteiliste nach der Liste. Wer aus dieser Liste schon ein Mandat hat (`mandat`; wer anderswo gewählt ist, bleibt in der Reihe und wird
    nach § 111 Abs 2 zur Erklärung aufgefordert), die Streichung verlangt hat, gerade
    ausscheidet oder verstorben ist (`tot`), ist nicht dabei.
    @key 10001199/p111/abs1/satz1
    @key 10001199/p111/abs2/satz1-2
    @key 10001199/p111/abs4
    @key 10001199/p98/abs5/satz1-2
    @key 10001199/p102/abs5
    @key 10001199/p108/abs3/satz3-4 -/
def reihe (e : Ebene) (partei : Nat) (vorzuege mandat gestrichen ausscheidend tot : List Nat) : List Nat :=
  let grund := match e with
    | .bund => List.range vorzuege.length
    | _ => reihung e partei vorzuege
  grund.filter fun i =>
    !mandat.contains i && !gestrichen.contains i && !ausscheidend.contains i && !tot.contains i

/-- § 111 Abs 3 Satz 1: berufen wird der erste der Reihe, der nicht bei dieser Besetzung ablehnt.
    Das gilt für jedes freie Mandat, auch nach dem Verzicht eines Regierungsmitglieds (§ 111 Abs 1 Satz 2).
    @key 10001199/p111/abs1/satz2
    @key 10001199/p111/abs3/satz1 -/
def berufen (wahltag : Nat) (e : Ebene) (partei : Nat)
    (vorzuege mandat gestrichen ablehnend ausscheidend tot : List Nat) :
    Option (Option Nat) :=
  if wahltag < geltungsbeginn then none
  else some ((reihe e partei vorzuege mandat gestrichen ausscheidend tot).find? fun i => !ablehnend.contains i)

/-- § 111 Abs 3 Satz 2: Wer ein unvereinbares Amt innehat und es nicht binnen acht Tagen ab Freiwerden des Mandats
    nachweislich zurücklegt, gilt als ablehnend. `zurueckgelegt`: Tag des Nachweises, `none` ohne Nachweis;
    `heute`: Tag der Beurteilung. `none`, solange die acht Tage laufen und kein Nachweis vorliegt.
    @key 10001199/p111/abs3/satz2 -/
def giltAlsAblehnung (unvereinbar : Bool) (freiwerden heute : Nat) (zurueckgelegt : Option Nat) : Option Bool :=
  if !unvereinbar then some false
  else match zurueckgelegt with
    | some t => some (decide (freiwerden + 8 < t))
    | none => if freiwerden + 8 < heute then some true else none

/-- Wann ein Mitglied der Bundesregierung oder Staatssekretär sein Mandat zurückbekommt (§ 111 Abs 1 Satz 3). -/
inductive Rueckkehr where
  /-- Das Mandat wird erneut zugewiesen. -/
  | mandatZurueck
  /-- Er hat binnen acht Tagen verzichtet. -/
  | verzichtet
  /-- Er ist noch im Amt, oder die acht Tage laufen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 111 Abs 1 Satz 3: `ausgeschieden`: Tag des Ausscheidens aus dem Amt (in den Fällen des Art 71 B-VG der
    Enthebung von der Fortführung), `none` solange er im Amt ist; `verzicht`: Tag, an dem der Verzicht bei der
    Wahlbehörde einlangt. Lesart: Die acht Tage laufen ab dem Ausscheiden.
    @key 10001199/p111/abs1/satz3 -/
def rueckkehr (ausgeschieden verzicht : Option Nat) (heute : Nat) : Rueckkehr :=
  match ausgeschieden with
  | none => .offen
  | some a => match verzicht with
    | some v => if v ≤ a + 8 then .verzichtet else .mandatZurueck
    | none => if a + 8 < heute then .mandatZurueck else .offen

/-- § 111 Abs 1 Satz 4 und 5: Wer wieder nicht gewählter Bewerber wird, wenn das Regierungsmitglied zurückkehrt:
    jener, der das Mandat ausübt, außer ein anderer Abgeordnete der Liste hat vor seiner Berufung erklärt, es für den
    Ausgeschiedenen ausüben zu wollen; bei mehreren Erklärungen zählt die zuletzt abgegebene. `erklaerungen`: Paare
    aus Tag der Erklärung und Abgeordnetem. Stammen die zuletzt abgegebenen Erklärungen am selben Tag von verschiedenen
    Abgeordneten, ist es nicht zu entscheiden (`none`); der Text nennt keine Uhrzeit.
    @key 10001199/p111/abs1/satz4-5 -/
def weicht (ausuebend : Nat) (erklaerungen : List (Nat × Nat)) : Option Nat :=
  match erklaerungen with
  | [] => some ausuebend
  | e :: es =>
    let spaetester := es.foldl (fun t x => max t x.1) e.1
    match ((e :: es).filter (fun x => x.1 == spaetester)).map (·.2) with
    | a :: rest => if rest.all (· == a) then some a else none
    | [] => none

/-- § 111 Abs 2 Satz 3 und 4: Wer schon anderswo gewählt ist, hat acht Tage für die Erklärung; ohne sie entscheidet
    die Wahlbehörde. `erklaert`: Tag des Einlangens.
    @key 10001199/p111/abs2/satz3-4 -/
def wahlbehoerdeEntscheidet (aufgefordert : Nat) (erklaert : Option Nat) (heute : Nat) : Bool :=
  match erklaert with
  | some t => decide (aufgefordert + 8 < t)
  | none => decide (aufgefordert + 8 < heute)

/-- § 112 Abs 1: Ist die Landesparteiliste durch Tod oder Streichung erschöpft, fordert die Behörde zur Nennung von
    Wahlwerbern anderer Landeswahlvorschläge auf. Erschöpft ist die Liste, wenn jeder nicht gewählte Bewerber tot
    oder gestrichen ist; Ablehnende bleiben auf der Liste (§ 111 Abs 3). Gab es keinen nicht gewählten Bewerber, ist die Erschöpfung ‚durch Tod oder Streichung‘ nicht geregelt (`none`).
    @key 10001199/p112/abs1 -/
def landeslisteErschoepft (nichtGewaehlt : List Nat) (tot gestrichen : List Nat) : Option Bool :=
  if nichtGewaehlt.isEmpty then none else some (nichtGewaehlt.all fun i => tot.contains i || gestrichen.contains i)

/-- § 112 Abs 1 (und § 98 Abs 5): Die Frist von 14 Tagen für die Bekanntgabe.
    @key 10001199/p98/abs5/satz3 -/
def nennungRechtzeitig (aufgefordert einlangen : Nat) : Bool := decide (einlangen ≤ aufgefordert + 14)

/-- Wer bei Erschöpfung eines Bundeswahlvorschlags zu berufen ist (§ 112 Abs 2): Der Vertreter ergänzt um Bewerber
    der Landeswahlkreise, die noch nicht auf dem Bundeswahlvorschlag stehen. `aufLandeswahlvorschlag`: auf der Landes-
    oder einer Regionalparteiliste dieser Partei.
    @key 10001199/p112/abs2 -/
def ergaenzungZulaessig (aufLandeswahlvorschlag aufBundesliste : Bool) : Bool :=
  aufLandeswahlvorschlag && !aufBundesliste

/-- § 111 Abs 1 und 4, für jede Liste: Wer ein Mandat hat, gestrichen ist, ablehnt, gerade ausscheidet oder tot ist,
    wird nie berufen. -/
theorem berufen_nicht (wahltag : Nat) (e : Ebene) (partei : Nat)
    (vorzuege mandat gestrichen ablehnend aus tot : List Nat) (i : Nat)
    (h : berufen wahltag e partei vorzuege mandat gestrichen ablehnend aus tot = some (some i)) :
    i ∉ mandat ∧ i ∉ gestrichen ∧ i ∉ ablehnend ∧ i ∉ aus ∧ i ∉ tot := by
  unfold berufen at h
  split at h
  · cases h
  · injection h with h
    have h1 := List.find?_some h
    have h2 := List.mem_of_find?_eq_some h
    simp [reihe, List.mem_filter] at h1 h2
    exact ⟨h2.2.1.1.1, h2.2.1.1.2, h1, h2.2.1.2, h2.2.2⟩

/-- Am selben Wahltag: Nach der Wahl reiht § 108 den Bewerber mit den meisten Vorzugsstimmen nach vorne, beim
    Nachrücken auf der Bundesparteiliste gilt nach § 111 Abs 2 die Liste. -/
theorem bund_nach_liste :
    Vorzugsstimmen.reihung .bund 1000 [0, 0, 500] = [2, 0, 1] ∧
    berufen geltungsbeginn .bund 1000 [0, 0, 500] [] [] [] [] [] = some (some 0) ∧
    berufen geltungsbeginn .region 1000 [0, 0, 500] [] [] [] [] [] = some (some 2) := by decide

example : ∀ i, berufen geltungsbeginn .bund 1000 [0, 0, 500] [] [0] [] [] [] = some (some i) → i ∉ [0] :=
  fun i h => (berufen_nicht _ _ _ _ _ _ _ _ _ i h).2.1

/-- § 111 Abs 3 Satz 1: Lehnt der Erste ab, kommt der Nächste; bei der nächsten Erledigung ist er wieder Erster.
    (Ausgewiesen: folgt aus der Definition.) -/
theorem nrwo_ablehnung_bleibt :
    berufen geltungsbeginn .region 1000 [10, 200, 0] [] [] [1] [] [] = some (some 0) ∧
    berufen geltungsbeginn .region 1000 [10, 200, 0] [0] [] [] [] [] = some (some 1) ∧
    berufen geltungsbeginn .region 1000 [10, 200, 0] [] [] [] [] [1] = some (some 0) := by decide

theorem nrwo_vor_geltungsbeginn_nachruecken :
    berufen (geltungsbeginn - 1) .region 1000 [10] [] [] [] [] [] = none := by decide

/-- § 111 Abs 3 Satz 2 beidseitig: Nachweis am achten Tag rettet, am neunten nicht mehr. -/
theorem unvereinbar_grenze :
    giltAlsAblehnung true 100 120 (some 108) = some false ∧ giltAlsAblehnung true 100 120 (some 109) = some true ∧
    giltAlsAblehnung true 100 109 none = some true ∧ giltAlsAblehnung true 100 108 none = none ∧
    giltAlsAblehnung false 100 200 none = some false := by decide

/-- § 111 Abs 1 Satz 3: Verzicht am achten Tag wirkt, ein späterer nicht. -/
theorem rueckkehr_faelle :
    rueckkehr (some 100) (some 108) 120 = .verzichtet ∧ rueckkehr (some 100) (some 109) 120 = .mandatZurueck ∧
    rueckkehr (some 100) none 109 = .mandatZurueck ∧ rueckkehr (some 100) none 108 = .offen ∧
    rueckkehr none none 500 = .offen := by decide

/-- § 111 Abs 1 Satz 5: Ohne Erklärung weicht der Ausübende; bei mehreren zählt die letzte, nicht die erste; zwei am selben
    Tag bleiben offen, in beiden Reihenfolgen. -/
theorem weicht_faelle :
    weicht 7 [] = some 7 ∧ weicht 7 [(10, 1)] = some 1 ∧ weicht 7 [(10, 1), (20, 2), (15, 3)] = some 2 ∧
    weicht 7 [(20, 1), (20, 2)] = none ∧ weicht 7 [(20, 2), (20, 1)] = none ∧ weicht 7 [(20, 2), (20, 2)] = some 2 := by decide

theorem nrwo_doppelt_grenze :
    wahlbehoerdeEntscheidet 100 (some 108) 200 = false ∧ wahlbehoerdeEntscheidet 100 (some 109) 200 = true ∧
    wahlbehoerdeEntscheidet 100 none 109 = true ∧ wahlbehoerdeEntscheidet 100 none 108 = false := by decide

/-- § 112: Ablehnung erschöpft die Liste nicht, Tod und Streichung schon; die Frist von 14 Tagen beidseitig. -/
theorem erschoepfung_faelle :
    landeslisteErschoepft [1, 2] [1] [2] = some true ∧ landeslisteErschoepft [1, 2] [1] [] = some false ∧
    landeslisteErschoepft [] [] [] = none ∧
    nennungRechtzeitig 100 114 = true ∧ nennungRechtzeitig 100 115 = false ∧
    ergaenzungZulaessig true false = true ∧ ergaenzungZulaessig true true = false ∧
    ergaenzungZulaessig false false = false := by decide

end AustrianLawLean.NRWO.Nachruecken
