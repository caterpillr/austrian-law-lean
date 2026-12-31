import AustrianLawLean.StmkVolksrechteG.Initiative

/-!
# Steiermärkisches Volksrechtegesetz: die Volksabstimmung in der Gemeinde (§§ 130 bis 154)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung am 29. Dezember 2026, CC BY 4.0. Fassung je
Bestimmung: § 130 `LST40009098`, § 137 `LST40009100`, § 138 `LST40009101`, § 139 `LST40009102`, § 141 `LST40009104`, § 142 `LST40017347`,
§ 143 `LST40009106`, § 145 `LST40009108`, § 152 `LST40009114`, § 153 `LST40009115`, § 154 `LST40009116`.

Wortlaut (Auszug):

* § 130 Abs 1: „Das Recht der Volksabstimmung ist das Recht der Gemeindebürger zu entscheiden, ob ein Beschluß des Gemeinderates in
  Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde Geltung erlangen soll. In der Volksabstimmung entscheidet die unbedingte Mehrheit
  der abgegebenen gültigen Stimmen.“
* § 130 Abs 2: „Beschlüsse des Gemeinderates in Angelegenheiten des eigenen Wirkungsbereiches sind einer Volksabstimmung zu unterziehen, wenn
  dies der Gemeinderat gleichzeitig mit der Fassung des Gemeinderatsbeschlusses beschließt.“
* § 138: „Die Verordnung über die Durchführung der Volksabstimmung und eine Information über den Zweck und die Wirkung der Volksabstimmung sind
  während der letzten vier Wochen vor dem Tag der Volksabstimmung in der Gemeinde zur öffentlichen Einsichtnahme aufzulegen.“
* § 139 Abs 1: „Der Tag der Volksabstimmung muß ein Sonntag oder ein gesetzlicher Feiertag innerhalb von drei Monaten nach Kundmachung der
  Verordnung (§ 137) sein.“
* § 141 Abs 1: „Zur Teilnahme an der Volksabstimmung ist berechtigt, wer am Tag der Volksabstimmung für die Wahl zum Gemeinderat
  stimmberechtigt ist.“
* § 142 Abs 2: „Das Verzeichnis der Stimmberechtigten ist spätestens am 21. Tag nach Kundmachung der Verordnung gemäß § 137 fünf Tage zur
  öffentlichen Einsichtnahme aufzulegen.“
* § 145 Abs 2: „Finden sich in einem Stimmkuvert mehrere Stimmzettel für dieselbe Volksabstimmung, gelten sie als ein gültiger Stimmzettel,
  wenn a) auf allen Stimmzetteln die gestellte Frage eindeutig gleich beantwortet wurde oder b) neben einem gültig ausgefüllten Stimmzettel
  die übrigen Stimmzettel nicht gültig ausgefüllt sind.“
* § 152 Abs 2: „Der Einspruch kann von mindestens 20 der zur angefochtenen Volksabstimmung Stimmberechtigten erhoben werden.“
* § 153 Abs 3: „Stellt der Gemeinderat eine Rechtswidrigkeit des Verfahrens fest, hat er das Abstimmungs- und Ermittlungsverfahren insoweit
  aufzuheben, als die Rechtswidrigkeit auf das Ergebnis von Einfluß sein konnte, und auszusprechen, welche Teile des Verfahrens zu wiederholen
  sind.“
* § 154: „Das Ergebnis der Volksabstimmung ist einem entsprechenden Beschluß des Gemeinderates gleichzuhalten.“

## Geltungsbeginn

Nach dem RIS gelten §§ 130, 137, 141, 143, 152 seit 14. Oktober 2005 (§ 195 Abs 5), § 142 seit 5. September 2014, §§ 138, 139, 145, 153, 154
seit 1. Jänner 1987 (§ 194). Am 14. Oktober 2005 laufende Verfahren sind nach dem früheren Recht zu Ende zu führen (§ 193a). Nach der Fassung davor
(`LST40021630`) konnten auch 25 v.H. der Stimmberechtigten oder der Gemeinderat binnen drei Monaten nach der Beschlussfassung eine
Volksabstimmung verlangen (nicht modelliert). Die mit `…Ab`
bezeichneten Funktionen nehmen als `stichtag` den Tag der Einleitung und geben davor `none`.

Bis 31. August 2025 gab es daneben den Abschnitt ‚Initiative mit nachfolgender Volksabstimmung‘ (§§ 124 bis 129, außer Kraft nach
§ 195 Abs 12). Sein Text ist nicht gelesen und nicht modelliert. Ohne gleichzeitigen Beschluss gibt `abstimmungFindetStattAb` deshalb
für einen `stichtag` vor dem 1. September 2025 `none`. § 195 Abs 12 (gelesen am 29. Dezember 2026) enthält dazu keine
Übergangsbestimmung; was mit Initiativen nach §§ 124 bis 129 geschieht, die am 1. September 2025 anhängig waren, ist nicht gerechnet.

## Lesarten

* **§ 145 Abs 2:** Mehrere Zettel zählen als einer, wenn alle gleich beantwortet sind (lit a) oder genau ein Zettel gültig ist und alle anderen
  ungültig sind (lit b). Widersprechen sich gültige Zettel, ist die Stimme ungültig. Sind mehrere Zettel gleich gültig ausgefüllt und
  daneben ein ungültiger, passt weder lit a noch lit b dem Wortlaut nach: `offen`.
* **Vier Wochen Auflage (§ 138):** Die Auflage beginnt spätestens am 28. Tag vor dem Tag der Abstimmung. Die Vorlaufzeit wird rückwärts
  gerechnet und nicht verschoben, auch wenn der 28. Tag davor ein Samstag, Sonntag oder Feiertag ist.
* **„Spätestens am 21. Tag“ (§ 142 Abs 2):** Die fünf Tage der Auflage beginnen spätestens am 21. Tag (wie § 67 Abs 2, `auflageRechtzeitig`).
* **Gleichstand (§ 130 Abs 1):** weder angenommen noch abgelehnt; ob der Beschluss gilt, ist `offen`.

## Rechtsprechung

VwGH 22. 2. 1995, 93/01/1002 (zwei Rechtssätze, zu § 130 und zu § 133 Abs 3), ergangen zur früheren Fassung vor dem 14. Oktober 2005;
nicht gelesen. Weitere Rechtssätze zu §§ 130 bis 154 führte die Abfrage vom 28. Dezember 2026 nicht.

## Befunde

* **Nur der Gemeinderat:** Nach der heutigen Fassung kommt eine Volksabstimmung in der Gemeinde nur zustande, wenn der Gemeinderat sie
  gleichzeitig mit dem Beschluss beschließt (seit 1. September 2025; vorher gab es die §§ 124 bis 129). Ein Verlangen der Bürger kennt
  § 130 nicht.

## Wortlautfragen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 141 Abs 1 stellt auf das Stimmrecht am Tag der Abstimmung ab, § 142 Abs 1 erfasst im Verzeichnis die am Tag der Anordnung
  Stimmberechtigten. Wer dazwischen stimmberechtigt wird, ist nach § 141 berechtigt und steht nicht im Verzeichnis (`teilnahmeGemeinde`
  antwortet `offen`).

## Nicht modelliert

* § 132 (Bekanntmachung der abstimmungspflichtigen Beschlüsse), § 137 Abs 1 (unverzügliche Anordnung) und Abs 3, § 140, § 142 Abs 3
  (Verweise auf die Gemeindewahlordnungen), § 143 Abs 1 lit a und c und Abs 2, § 144, § 145 Abs 1 (eindeutiger Zettel: `gueltig`) und Abs 3,
  §§ 147 bis 151 (Wahlhandlung, Ermittlung, Niederschrift, Verlautbarung), § 153 Abs 1 und 2, §§ 124 bis 129 in der Fassung bis 31. August 2025. Bei § 138 prüft das Modell nur den Beginn der Auflage
  und die Lokale am Tag, nicht, ob die Unterlagen bis zum Tag durchgehend auflagen.
* Rechtsfolgen ohne Rechnung, nicht modelliert: § 189 (kein Widerspruchsrecht nach Art 21 DSGVO), § 191 (Rechtsmittelbelehrung), § 192
  (keine Verwaltungsabgaben).
* @nicht-modelliert 20000542/p137/abs1: unverzügliche Anordnung durch Verordnung, ohne Frist in Zahlen.
* @nicht-modelliert 20000542/p137/abs3: Verlautbarung der Verordnung.
* @nicht-modelliert 20000542/p141/abs2: eine Stimme je Person, ohne Rechenregel im Modell (Stimmzahlen sind Eingaben).
* @nicht-modelliert 20000542/p142/abs3: Verweis auf die Gemeindewahlordnungen.
* @nicht-modelliert 20000542/p145/abs1: eindeutiger amtlicher Stimmzettel: dieselbe Regel wie § 70 Abs 1 (`gueltig`).
* @nicht-modelliert 20000542/p145/abs3: Beilagen und Zusätze bleiben ohne Wirkung.
* @nicht-modelliert 20000542/p153/abs2: Richtigstellung eines Ermittlungsfehlers, ohne eigene Rechenregel.
* @nicht-modelliert 20000542/p153/abs1: Zuständigkeit des Gemeinderates und Begründungspflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130, 137 bis 142, 145, 152 bis 154 Stmk VolksrechteG (Volksabstimmung in der Gemeinde) | `zettel_widerspruch_ungueltig`, `beschluss_gilt_grenze`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zustandekommen (§ 130) -/

/-- § 130 Abs 2 und 3: nur ein Beschluss im eigenen Wirkungsbereich, nur wenn der Gemeinderat die Abstimmung gleichzeitig beschließt, nicht
    über Personalfragen, Wahlen und Entscheidungen über bestimmte Personen.
    @key 20000542/p130/abs2
    @key 20000542/p130/abs3 -/
def abstimmungFindetStatt (gleichzeitigBeschlossen : Bool) (eigenerWirkungsbereich personenOderWahl : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gleichzeitigBeschlossen) (initiativeGegenstandZulaessig eigenerWirkungsbereich personenOderWahl)

/-- Ohne gleichzeitigen Beschluss des Gemeinderates gibt es nach § 130 keine Volksabstimmung (entfaltet die Definition). -/
theorem ohne_gemeinderatsbeschluss_keine_abstimmung (e p : Wertung) : abstimmungFindetStatt false e p = .nein := by
  cases e <;> cases p <;> rfl

/-- § 130 Abs 1 Satz 2 und § 154: Ob der Beschluss des Gemeinderates gilt: angenommen ja, abgelehnt nein, bei Gleichstand offen.
    @key 20000542/p130/abs1/satz2
    @key 20000542/p154 -/
def beschlussGilt (ja nein : Nat) : Wertung := kundzumachen ja nein

/-- Eine Stimme mehr entscheidet; bei Gleichstand offen. -/
theorem beschluss_gilt_grenze : beschlussGilt 101 100 = .ja ∧ beschlussGilt 100 101 = .nein ∧ beschlussGilt 100 100 = .offen ∧
    beschlussGilt 1 0 = .ja := by decide

/-! ## Verordnung, Auflage, Tag (§§ 137 bis 139) -/

/-- § 137 Abs 2: die Verordnung enthält die Frage, den vollen Wortlaut des Beschlusses und den Tag der Abstimmung.
    @key 20000542/p137/abs2 -/
def verordnungVollstaendig (frage wortlaut tag : Bool) : Bool := frage && wortlaut && tag

/-- § 138 (ebenso § 160): Auflage während der letzten vier Wochen vor dem Tag. `true`, wenn die Auflage spätestens am 28. Tag davor
    beginnt (ihr Ende prüft die Funktion nicht).
    @key 20000542/p138/t1/satz1
    @key 20000542/p160 -/
def auflageVorTagRechtzeitig (beginn tag : Datum) : Bool := decide (beginn.toTag + 28 ≤ tag.toTag)

/-- § 138 (ebenso § 160): am Tag selbst müssen Verordnung und Information in jedem Lokal aufliegen.
    @key 20000542/p138/t1/satz2 -/
def lokaleErfuellt (lokale lokaleMitUnterlagen : Nat) : Option Bool :=
  if lokale = 0 ∨ lokale < lokaleMitUnterlagen then none else some (lokale == lokaleMitUnterlagen)

/-- § 139 Abs 1 und 2: Sonntag oder Feiertag innerhalb von drei Monaten nach der Kundmachung der Verordnung, kein Wahltag; gleiche Regel wie
    § 63.
    @key 20000542/p139 -/
def abstimmungstagGemeinde (kundmachung tag : Datum) (feiertag wahltag : Wertung) : Wertung :=
  abstimmungstagStmk kundmachung tag feiertag wahltag

/-- Am 28. Tag vor dem 4. April 2027 (7. März) ist die Auflage noch rechtzeitig, am 27. nicht mehr; ein Lokal von drei ohne Unterlagen
    genügt nicht; die Verordnung ohne Tag ist unvollständig. -/
theorem auflage_vor_tag_grenze :
    auflageVorTagRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 4, 4⟩ = true ∧ auflageVorTagRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 4⟩ = false ∧
    lokaleErfuellt 3 2 = some false ∧ lokaleErfuellt 3 3 = some true ∧ lokaleErfuellt 3 4 = none ∧ lokaleErfuellt 0 0 = none ∧
    verordnungVollstaendig true true false = false ∧ verordnungVollstaendig true true true = true := by decide +kernel

example : abstimmungstagGemeinde ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .nein = .ja ∧
    abstimmungstagGemeinde ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .ja = .nein := by decide +kernel

/-! ## Stimmrecht und Verzeichnis (§§ 141, 142) -/

/-- § 141 Abs 1 und § 142 Abs 1 (ebenso §§ 163, 164): berechtigt ist, wer am Tag stimmberechtigt ist; wer zwar berechtigt, aber nicht im
    Verzeichnis (Stand: Tag der Anordnung) erfasst ist, `offen` (Wortlautfrage).
    @key 20000542/p141/abs1
    @key 20000542/p142/abs1/satz1 -/
def teilnahmeGemeinde (stimmberechtigtAmTag imVerzeichnis : Wertung) : Wertung :=
  Wertung.und stimmberechtigtAmTag (Wertung.oder imVerzeichnis .offen)

/-- Wer am Tag nicht stimmberechtigt ist, darf auch dann nicht abstimmen, wenn er im Verzeichnis steht; wer beides ist, darf. -/
theorem teilnahme_gemeinde_grenze :
    teilnahmeGemeinde .nein .ja = .nein ∧ teilnahmeGemeinde .ja .ja = .ja ∧ teilnahmeGemeinde .ja .nein = .offen := by decide

/-- § 142 Abs 2 (ebenso § 164 Abs 2): Die Auflage des Verzeichnisses beginnt spätestens am 21. Tag nach der Kundmachung und dauert fünf Tage.
    @key 20000542/p142/abs2 -/
def verzeichnisAuflage (kundmachung beginn : Datum) (tage : Nat) : Wertung :=
  Wertung.und (auflageRechtzeitig kundmachung beginn) (Wertung.ofBool (decide (5 ≤ tage)))

/-- Am 25. Jänner 2027 (21. Tag) begonnen und fünf Tage lang: ja; vier Tage oder ein Tag später: nein. -/
theorem verzeichnis_auflage_grenze :
    verzeichnisAuflage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 5 = .ja ∧ verzeichnisAuflage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 4 = .nein ∧
    verzeichnisAuflage ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 5 = .nein := by decide +kernel

/-! ## Gültigkeit mehrerer Zettel (§ 145 Abs 2, ebenso § 167 Abs 2) -/

/-- Ergebnis für ein Kuvert. -/
inductive Kuvert (α : Type) where
  | gueltig (antwort : α)
  | ungueltig
  | offen
  deriving DecidableEq, Repr

/-- § 145 Abs 2 (ebenso § 167 Abs 2): die Zettel eines Kuverts, jeder mit seiner Antwort (`none` = nicht gültig ausgefüllt).
    @key 20000542/p145/abs2 -/
def kuvert {α : Type} [BEq α] (zettel : List (Option α)) : Kuvert α :=
  match zettel.filterMap id with
  | [] => .ungueltig
  | a :: rest =>
    if rest.all (· == a) then
      if rest.isEmpty || zettel.all Option.isSome then .gueltig a else .offen
    else .ungueltig

/-- Zum Beispiel: Widersprechen sich zwei gültige Zettel, ist das Kuvert ungültig, auch neben einem ungültigen Zettel. -/
theorem zettel_widerspruch_ungueltig :
    kuvert [some true, some false] = .ungueltig ∧ kuvert [some true, some false, none] = .ungueltig ∧
    kuvert [some true, some true] = .gueltig true ∧ kuvert [some false, none, none] = .gueltig false ∧
    kuvert [some true, some true, none] = .offen ∧ kuvert ([none, none] : List (Option Bool)) = .ungueltig ∧
    kuvert ([] : List (Option Bool)) = .ungueltig := by decide

/-- Ein einzelner gültiger Zettel zählt, neben beliebig vielen ungültigen. -/
theorem kuvert_ein_gueltiger (a : Bool) (n : Nat) : kuvert (some a :: List.replicate n none) = .gueltig a := by
  have h : (List.replicate n (none : Option Bool)).filterMap id = [] := by
    induction n with
    | zero => rfl
    | succ n ih => simp [List.replicate_succ]
  simp [kuvert, h]

example : kuvert (some true :: List.replicate 3 none) = .gueltig true := kuvert_ein_gueltiger true 3

/-! ## Einspruch (§§ 152, 153) -/

/-- § 152: Einspruch binnen vier Wochen nach der Verlautbarung des Ergebnisses, von mindestens 20 Stimmberechtigten.
    @key 20000542/p152 -/
def abstimmungEinspruchZulaessig (stimmberechtigte : Nat) (verlautbarung einspruch : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (20 ≤ stimmberechtigte))) (binnen verlautbarung 28 einspruch)

/-- § 153 Abs 3 (ebenso § 175 Abs 3): aufzuheben ist nur, soweit die Rechtswidrigkeit auf das Ergebnis Einfluss haben konnte.
    @key 20000542/p153/abs3 -/
def verfahrenAufzuheben (rechtswidrig einflussMoeglich : Wertung) : Wertung := Wertung.und rechtswidrig einflussMoeglich

/-- Einspruch am 28. Tag mit 20 Personen ja, am 29. Tag oder mit 19 nein; ohne möglichen Einfluss keine Aufhebung. -/
theorem einspruch_abstimmung_grenze :
    abstimmungEinspruchZulaessig 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ abstimmungEinspruchZulaessig 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    abstimmungEinspruchZulaessig 19 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧ verfahrenAufzuheben .ja .nein = .nein ∧
    verfahrenAufzuheben .ja .ja = .ja := by decide +kernel

/-! ## Fassungsgrenze -/

/-- § 130 Abs 2 für ein am `stichtag` eingeleitetes Verfahren; vor dem 14. Oktober 2005 gibt das Modell keine Antwort (§ 193a). Ohne
    gleichzeitigen Beschluss auch vor dem 1. September 2025 keine Antwort, weil bis dahin die §§ 124 bis 129 galten. -/
def abstimmungFindetStattAb (stichtag : Datum) (gleichzeitig : Bool) (eigenerWirkungsbereich personenOderWahl : Wertung) :
    Option Wertung :=
  if !gleichzeitig && Datum.lt stichtag ⟨2025, 9, 1⟩ then none
  else mitFassung ⟨2005, 10, 14⟩ stichtag (abstimmungFindetStatt gleichzeitig eigenerWirkungsbereich personenOderWahl)

/-- § 152 in der Fassung seit 14. Oktober 2005. -/
def abstimmungEinspruchZulaessigAb (stichtag : Datum) (stimmberechtigte : Nat) (verlautbarung einspruch : Datum) : Option Wertung :=
  mitFassung ⟨2005, 10, 14⟩ stichtag (abstimmungEinspruchZulaessig stimmberechtigte verlautbarung einspruch)

theorem abstimmung_fassung_grenze :
    abstimmungFindetStattAb ⟨2005, 10, 13⟩ true .ja .nein = none ∧ abstimmungFindetStattAb ⟨2005, 10, 14⟩ true .ja .nein = some .ja ∧
    abstimmungFindetStattAb ⟨2025, 8, 31⟩ false .ja .nein = none ∧ abstimmungFindetStattAb ⟨2025, 9, 1⟩ false .ja .nein = some .nein ∧
    abstimmungEinspruchZulaessigAb ⟨2005, 10, 13⟩ 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = none := by decide +kernel

end AustrianLawLean.StmkVolksrechteG
