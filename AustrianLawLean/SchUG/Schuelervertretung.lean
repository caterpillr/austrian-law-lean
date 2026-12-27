import AustrianLawLean.SchUG.Rueckwaertsfrist

/-!
# Klassensprecher, Schulsprecher und ihre Rechte (§§ 57a bis 59b SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 57a (`NOR12121788`), § 58 (`NOR40273731`), § 59 (`NOR40212108`), § 59a (`NOR40019427`), § 59b (`NOR40019428`).

* **Wer gewählt werden kann:** Klassensprecher ab der 5. Schulstufe. In der Volksschule bis zur 4. Klasse gibt es keine Schülervertreter.
* **Wahl:** Gewählt ist, wer auf mehr als der Hälfte der Stimmzettel an erster Stelle steht. Sonst gibt es eine Stichwahl.
* **Abwahl:** Ein Drittel der Wahlberechtigten beantragt sie, mehr als die Hälfte aller Wahlberechtigten muss dafür stimmen.
* **Mehr Rechte ab der 9. Schulstufe:** Teilnahme an Konferenzen, Anhörung vor einem Ausschluss, Mitentscheidung über die Parallelklasse und über Unterrichtsmittel.
* **Während des Unterrichts:** fünf Stunden Versammlung im Semester (Berufsschule vier im Schuljahr), dazu bis zu drei Schülervertreterstunden im Semester.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): zu den §§ 57a, 58, 59, 59a und 59b kein Treffer.

## Zweifel

* **Stichwahl bei Gleichstand (§ 59a Abs 8):** Haben mehrere auf dem zweiten Platz gleich viele erste Stellen, entscheiden die Wahlpunkte. Unklar ist, ob nur zwischen diesen oder unter allen, die für die Stichwahl infrage kommen. Führen beide Lesarten zu verschiedenen Paaren, ist das Ergebnis `offen`. Ebenso bei gleichen Punkten.
* **Drei Schülervertreterstunden (§ 59b Abs 2):** Das Gesetz sagt nicht, ob die drei Stunden für jede Klasse gelten oder für die ganze Schule. Sicher erlaubt ist, was in beiden Lesarten passt.
* **Untersagung (§ 59b Abs 2 Satz 3):** Dem Wortlaut nach müssen beide Gründe zusammenkommen: kein ordnungsgemäßer Unterricht und eine Gefahr für die Sicherheit. Liegt nur einer vor, ist es `offen`, ob „und“ hier wörtlich gemeint ist.

## Nicht modelliert

* @nicht-modelliert 10009600/p57a: Rechte jedes Schülers auf Mitgestaltung und Anhörung.
* @nicht-modelliert 10009600/p58/abs1: Grundsatz der Schülermitverwaltung.
* @nicht-modelliert 10009600/p58/abs3: Mitgestaltung des Schullebens.
* @nicht-modelliert 10009600/p58/abs4/satz2: Lehrer dürfen an Veranstaltungen der Schüler teilnehmen.
* @nicht-modelliert 10009600/p58/abs5: Unterstützung durch die Schulleitung.
* @nicht-modelliert 10009600/p59/abs1/satz2: Eine Vertretung für Schulen mit mehreren Schularten.
* @nicht-modelliert 10009600/p59/abs2: Welche Schülervertreter es an welcher Schule gibt.
* @nicht-modelliert 10009600/p59/abs3: Stellvertreter.
* @nicht-modelliert 10009600/p59/abs4: Aufgaben von Klassensprecher, Abteilungssprecher und Schulsprecher.
* @nicht-modelliert 10009600/p59/abs5/satz1: Versammlung der Schülervertreter.
* @nicht-modelliert 10009600/p59/abs5/satz2: Aufgaben der Versammlung.
* @nicht-modelliert 10009600/p59/abs5/satz3: Information durch den Schulsprecher.
* @nicht-modelliert 10009600/p59/abs5/satz4: Einberufung durch den Schulsprecher.
* @nicht-modelliert 10009600/p59a/abs1: Grundsätze der Wahl.
* @nicht-modelliert 10009600/p59a/abs2: Wer wahlberechtigt ist.
* @nicht-modelliert 10009600/p59a/abs3/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p59a/abs3/z1a: Vertreter der Klassensprecher.
* @nicht-modelliert 10009600/p59a/abs3/z2: Abteilungssprecher.
* @nicht-modelliert 10009600/p59a/abs3/z3: Tagessprecher.
* @nicht-modelliert 10009600/p59a/abs3/z4: Schulsprecher.
* @nicht-modelliert 10009600/p59a/abs4: Wahl der Stellvertreter zur selben Zeit.
* @nicht-modelliert 10009600/p59a/abs5: Wahltermin, möglichst in den ersten fünf Wochen des Schuljahres.
* @nicht-modelliert 10009600/p59a/abs6: Stimmzettel.
* @nicht-modelliert 10009600/p59a/abs9: Wer Stellvertreter wird.
* @nicht-modelliert 10009600/p59a/abs10/satz1: Keine Bestätigung der Wahl.
* @nicht-modelliert 10009600/p59a/abs10/satz2: Ende der Funktion durch Zeitablauf, Ausscheiden oder Rücktritt.
* @nicht-modelliert 10009600/p59a/abs11/satz3: Dauer nach einer Neuwahl.
* @nicht-modelliert 10009600/p59a/abs12: Wahlordnung, durch Verordnung.
* @nicht-modelliert 10009600/p59b/abs1: Wer eine Schülervertreterstunde einberuft.
* @nicht-modelliert 10009600/p59b/abs2/satz1: Anzeige bei der Schulleitung.
* @nicht-modelliert 10009600/p59b/abs3: Außerhalb der Unterrichtszeit gibt es keine Aufsicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 57a bis 59b SchUG: Rechte und Wahl der Schülervertreter, Versammlungen | `rechte_ab_neunter_stufe`, `stichwahl_beispiele`, `gewaehlt_hoechstens_einer`, `abwahl_beispiele`, `versammlung_stunden`

namespace AustrianLawLean.SchUG.Schuelervertretung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-! ### Rechte (§ 58 Abs 2) -/

/-- Die Rechte der Schülervertreter gegenüber Lehrern, Schulleitung und Behörden. -/
inductive Recht where
  | anhoerung
  | information
  | vorschlaege
  /-- Teilnahme an Lehrerkonferenzen. -/
  | konferenzteilnahme
  /-- Mitsprache bei der Gestaltung des Unterrichts. -/
  | mitspracheUnterricht
  /-- Beteiligung an der Wahl der Unterrichtsmittel. -/
  | wahlUnterrichtsmittel
  /-- Anhörung im Verfahren über einen Ausschluss. -/
  | anhoerungAusschluss
  /-- Mitentscheidung über die Versetzung in eine Parallelklasse. -/
  | mitentscheidungParallelklasse
  /-- Mitentscheidung bei der Festlegung von Unterrichtsmitteln. -/
  | mitentscheidungUnterrichtsmittel
  deriving DecidableEq, Repr

/-- § 58 Abs 2: Steht dieses Recht den Schülervertretern in der Schulstufe zu? Vier Rechte gibt es erst ab der 9.
    * @key 10009600/p58/abs2/z1
    * @key 10009600/p58/abs2/z2
    * @key 10009600/p58/abs2/satz1 -/
def stehtZu (r : Recht) (schulstufe : Nat) : Bool :=
  match r with
  | .konferenzteilnahme | .anhoerungAusschluss | .mitentscheidungParallelklasse | .mitentscheidungUnterrichtsmittel => decide (9 ≤ schulstufe)
  | _ => true

/-- Worum es in einer Lehrerkonferenz geht. -/
inductive Thema where
  /-- Noten einzelner Schüler, auch Aufsteigen und Wechsel des Leistungsniveaus. -/
  | noten
  /-- Dienstrecht der Lehrer. -/
  | dienstrecht
  /-- Wahl von Lehrervertretern. -/
  | wahlLehrervertreter
  | anderes
  deriving DecidableEq, Repr

/-- § 58 Abs 2 Z 1 lit d: Dürfen Vertreter der Schüler bei diesem Thema an der Konferenz teilnehmen?
    * @key 10009600/p58/abs2/z1/litd -/
def beiKonferenz (schulstufe : Nat) (t : Thema) : Bool := stehtZu .konferenzteilnahme schulstufe && t == .anderes

/-! ### Wahl und Abwahl (§ 59a) -/

/-- § 59 Abs 1 Satz 1 und § 59a Abs 3 Z 1: Kann ein Schüler dieser Schulstufe Klassensprecher werden?
    * @key 10009600/p59/abs1/satz1
    * @key 10009600/p59a/abs3/z1 -/
def alsKlassensprecherWaehlbar (schulstufe : Nat) (schuelerDerKlasse : Bool) : Bool := decide (5 ≤ schulstufe) && schuelerDerKlasse

/-- Ein Kandidat nach dem ersten Wahlgang. -/
structure Kandidat where
  name : String
  /-- Auf so vielen Stimmzetteln steht er an erster Stelle. -/
  erste : Nat
  /-- Seine Wahlpunkte. -/
  punkte : Nat
  deriving DecidableEq, Repr

/-- Was der erste Wahlgang ergibt. -/
inductive Ergebnis where
  | gewaehlt (name : String)
  | stichwahl (namen : List String)
  /-- Das Gesetz gibt keine sichere Antwort, etwa bei gleichen Punkten. -/
  | offen
  deriving DecidableEq, Repr

/-- § 59a Abs 7: Steht der Kandidat auf mehr als der Hälfte der Stimmzettel an erster Stelle?
    * @key 10009600/p59a/abs7 -/
def Kandidat.hatMehrheit (stimmzettel : Nat) (k : Kandidat) : Bool := decide (stimmzettel < 2 * k.erste)

/-- Wer von den Kandidaten unter die ersten zwei kommt, wenn `mindestensGleich a b` heißt, dass `a` mindestens so gut liegt wie `b`. Bei Gleichstand auf dem zweiten Platz sind es nicht genau zwei. -/
def ersteZwei (mindestensGleich : Kandidat → Kandidat → Bool) (ks : List Kandidat) : List Kandidat :=
  ks.filter fun k => decide ((ks.filter fun a => a != k && mindestensGleich a k).length < 2)

/-- § 59a Abs 7 und 8: Ergebnis des ersten Wahlgangs. Ohne Mehrheit kommen die beiden mit den meisten ersten Stellen in die Stichwahl, bei Gleichstand zählen die Punkte. Verschiedene Kandidaten haben verschiedene Namen.
    * @key 10009600/p59a/abs8/satz1
    * @key 10009600/p59a/abs8/satz2 -/
def ersterWahlgang (stimmzettel : Nat) (ks : List Kandidat) : Ergebnis :=
  match ks.find? (·.hatMehrheit stimmzettel) with
  | some k => .gewaehlt k.name
  | none =>
    -- Wer infrage kommt: höchstens einer hat mehr erste Stellen.
    let kreis := ks.filter fun k => decide ((ks.filter fun a => decide (k.erste < a.erste)).length < 2)
    -- Lesart 1: erst die ersten Stellen, bei Gleichstand die Punkte. Lesart 2: unter allen, die infrage kommen, nur die Punkte.
    let paar1 := ersteZwei (fun a b => decide (b.erste < a.erste ∨ (a.erste = b.erste ∧ b.punkte ≤ a.punkte))) kreis
    let paar2 := if kreis.length = 2 then kreis else ersteZwei (fun a b => decide (b.punkte ≤ a.punkte)) kreis
    if paar1.length = 2 ∧ paar1 = paar2 then .stichwahl (paar1.map (·.name)) else .offen

/-- § 59a Abs 10 Satz 3 und 4: Ist ein Schülervertreter abgewählt? Ein Drittel der Wahlberechtigten muss die Abwahl beantragt haben, mehr als die Hälfte aller Wahlberechtigten dafür stimmen. `none`: Die Zahlen sind unmöglich, etwa mehr Stimmen als Wahlberechtigte.
    * @key 10009600/p59a/abs10/satz3
    * @key 10009600/p59a/abs10/satz4 -/
def abgewaehlt (wahlberechtigte antragsteller dafuer : Nat) : Option Bool :=
  if wahlberechtigte = 0 ∨ wahlberechtigte < antragsteller ∨ wahlberechtigte < dafuer then none
  else some (decide (wahlberechtigte ≤ 3 * antragsteller ∧ wahlberechtigte < 2 * dafuer))

/-- § 59a Abs 11 Satz 1 und 2: Muss sofort neu gewählt werden, wenn ein Schülervertreter ausscheidet? Bei Klassen- und Jahrgangssprechern immer, bei anderen nur ohne Stellvertreter.
    * @key 10009600/p59a/abs11/satz1
    * @key 10009600/p59a/abs11/satz2 -/
def neuwahl (klassensprecher stellvertreterVorhanden : Bool) : Bool := klassensprecher || !stellvertreterVorhanden

/-! ### Stunden während des Unterrichts (§ 59 Abs 5, § 59b) -/

/-- § 59 Abs 5 Satz 5 und 6: Darf eine Versammlung der Schülervertreter während des Unterrichts stattfinden? `bisher`: die Unterrichtsstunden, die im Semester, an Berufsschulen im Schuljahr, schon dafür verwendet wurden. Darüber hinaus braucht es die Genehmigung der Schulleitung, und nur, wenn jemand sonst wegen der Verkehrsmittel nicht kommen könnte.
    * @key 10009600/p59/abs5/satz5
    * @key 10009600/p59/abs5/satz6 -/
def versammlungErlaubt (berufsschule : Bool) (bisher stunden : Nat) (genehmigt sonstKeineTeilnahme : Bool) : Bool :=
  decide (bisher + stunden ≤ if berufsschule then 4 else 5) || (genehmigt && sonstKeineTeilnahme)

/-- § 59b Abs 2 Satz 2: Passt eine Schülervertreterstunde während des Unterrichts noch in die drei Stunden des Semesters? `bisherKlasse` und `bisherSchule`: Stunden, die in dieser Klasse und in der ganzen Schule schon verbraucht sind.
    * @key 10009600/p59b/abs2/satz2 -/
def vertreterstundeErlaubt (bisherKlasse bisherSchule stunden : Nat) : Wertung :=
  if bisherSchule + stunden ≤ 3 then .ja else if bisherKlasse + stunden ≤ 3 then .offen else .nein

/-- § 59b Abs 2 Satz 3: Muss die Schulleitung die Schülervertreterstunde untersagen?
    * @key 10009600/p59b/abs2/satz3 -/
def zuUntersagen (unterrichtGestoert sicherheitGefaehrdet : Bool) : Wertung :=
  if unterrichtGestoert && sicherheitGefaehrdet then .ja else if unterrichtGestoert || sicherheitGefaehrdet then .offen else .nein

/-! ### Sätze -/

/-- **Mehr Rechte ab der 9. Schulstufe:** Konferenzen, Anhörung vor einem Ausschluss und Mitentscheidung gibt es davor nicht. Gehört werden und informiert werden müssen Schülervertreter immer. -/
theorem rechte_ab_neunter_stufe :
    [Recht.konferenzteilnahme, .anhoerungAusschluss, .mitentscheidungParallelklasse, .mitentscheidungUnterrichtsmittel].map (fun r => (stehtZu r 8, stehtZu r 9)) =
      [(false, true), (false, true), (false, true), (false, true)] ∧
    [Recht.anhoerung, .information, .vorschlaege, .mitspracheUnterricht, .wahlUnterrichtsmittel].map (stehtZu · 5) = [true, true, true, true, true] := by decide

/-- **Notenkonferenz:** Dort dürfen Schülervertreter nie dabei sein. -/
theorem nicht_bei_noten (schulstufe : Nat) :
    beiKonferenz schulstufe .noten = false ∧ beiKonferenz schulstufe .dienstrecht = false ∧ beiKonferenz schulstufe .wahlLehrervertreter = false ∧
    beiKonferenz 9 .anderes = true ∧ beiKonferenz 8 .anderes = false := by simp [beiKonferenz, stehtZu]

/-- **Klassensprecher** gibt es ab der 5. Schulstufe, und nur aus der eigenen Klasse. -/
theorem klassensprecher_ab_fuenfter :
    alsKlassensprecherWaehlbar 4 true = false ∧ alsKlassensprecherWaehlbar 5 true = true ∧ alsKlassensprecherWaehlbar 5 false = false := by decide

/-- **Zwei können nicht zugleich gewählt sein:** Haben zwei Kandidaten zusammen höchstens so viele erste Stellen, wie es Stimmzettel gibt, hat höchstens einer die Mehrheit. -/
theorem gewaehlt_hoechstens_einer (n : Nat) (a b : Kandidat) (h : a.erste + b.erste ≤ n) : ¬ (a.hatMehrheit n = true ∧ b.hatMehrheit n = true) := by
  simp only [Kandidat.hatMehrheit, decide_eq_true_eq]
  omega

/-- **Wahl mit 24 Stimmzetteln:** 13 erste Stellen genügen, 12 nicht. Dann gibt es eine Stichwahl der ersten beiden. -/
theorem stichwahl_beispiele :
    ersterWahlgang 24 [⟨"Anna", 13, 60⟩, ⟨"Ben", 11, 70⟩] = .gewaehlt "Anna" ∧ ersterWahlgang 24 [⟨"Anna", 12, 60⟩, ⟨"Ben", 12, 70⟩] = .stichwahl ["Anna", "Ben"] ∧
    ersterWahlgang 24 [⟨"Anna", 10, 60⟩, ⟨"Ben", 8, 50⟩, ⟨"Cem", 6, 70⟩] = .stichwahl ["Anna", "Ben"] ∧
    ersterWahlgang 24 [⟨"Anna", 10, 60⟩, ⟨"Ben", 7, 50⟩, ⟨"Cem", 7, 55⟩] = .stichwahl ["Anna", "Cem"] := by decide

/-- **Wo das Gesetz keine sichere Antwort gibt:** Liegen auf dem zweiten Platz zwei mit gleichen Punkten, oder hätte der Erste weniger Punkte als beide dahinter, ist das Paar für die Stichwahl offen. -/
theorem stichwahl_offen :
    ersterWahlgang 24 [⟨"Anna", 10, 60⟩, ⟨"Ben", 7, 50⟩, ⟨"Cem", 7, 50⟩] = .offen ∧
    ersterWahlgang 24 [⟨"Anna", 10, 40⟩, ⟨"Ben", 7, 50⟩, ⟨"Cem", 7, 55⟩] = .offen ∧
    ersterWahlgang 24 [⟨"Anna", 8, 40⟩, ⟨"Ben", 8, 50⟩, ⟨"Cem", 8, 55⟩] = .stichwahl ["Ben", "Cem"] := by decide

/-- **Abwahl in einer Klasse mit 24:** Acht müssen sie beantragen, 13 dafür stimmen. Wer nicht abstimmt, zählt wie ein Nein. -/
theorem abwahl_beispiele :
    abgewaehlt 24 8 13 = some true ∧ abgewaehlt 24 7 13 = some false ∧ abgewaehlt 24 8 12 = some false ∧ abgewaehlt 3 1 2 = some true ∧
    abgewaehlt 3 3 3 = some true ∧ abgewaehlt 3 4 2 = none ∧ abgewaehlt 3 1 4 = none ∧ abgewaehlt 0 0 0 = none := by decide

/-- **Klassensprecher weg:** Neuwahl, auch wenn es einen Stellvertreter gibt. Beim Schulsprecher rückt der Stellvertreter nach. -/
theorem klassensprecher_neuwahl : neuwahl true true = true ∧ neuwahl false true = false ∧ neuwahl false false = true := by decide

/-- **Versammlung während des Unterrichts:** fünf Stunden im Semester, an Berufsschulen vier im Schuljahr. Mehr nur mit Genehmigung und nur, wenn sonst jemand wegen der Verkehrsmittel für die Schulfahrt nicht teilnehmen könnte. -/
theorem versammlung_stunden :
    versammlungErlaubt false 3 2 false false = true ∧ versammlungErlaubt false 3 3 false false = false ∧ versammlungErlaubt true 2 2 false false = true ∧
    versammlungErlaubt true 3 2 false false = false ∧ versammlungErlaubt false 5 1 true true = true ∧ versammlungErlaubt false 5 1 true false = false ∧
    versammlungErlaubt false 5 1 false true = false := by decide

/-- **Schülervertreterstunden:** drei im Semester. Hat eine andere Klasse schon Stunden verbraucht, ist es offen. -/
theorem vertreterstunde_beispiele :
    vertreterstundeErlaubt 2 2 1 = .ja ∧ vertreterstundeErlaubt 0 3 1 = .offen ∧ vertreterstundeErlaubt 3 3 1 = .nein ∧ vertreterstundeErlaubt 2 5 1 = .offen := by decide

/-- **Untersagen** muss die Schulleitung sicher nur, wenn beides zusammenkommt. -/
theorem vertreterstunde_untersagen :
    zuUntersagen true true = .ja ∧ zuUntersagen true false = .offen ∧ zuUntersagen false true = .offen ∧ zuUntersagen false false = .nein := by decide

end AustrianLawLean.SchUG.Schuelervertretung
