import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Aufsichtspflicht (§ 23)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 28. 12. 2026, CC BY 4.0. Dokumentnummer: § 23 LST40025100.

§ 23 Abs 3: „Bei Veranstaltungen außerhalb der Liegenschaft ist eine Aufsichtsperson für je zwei Kinder im Alter von 0 bis zum
vollendeten 3. Lebensjahr, für je sechs Kinder vom vollendeten 3. Lebensjahr bis zum Schuleintritt und für je zehn Kinder ab
dem Schuleintritt sowie für höchstens zwei Kinder mit besonderen Erziehungsansprüchen vorzusehen. Abweichend von dieser
Bestimmung genügen für Kindergärten zwei Aufsichtspersonen aus dem Stand des Kinderbetreuungspersonals je Gruppe, wenn es sich
um regelmäßig wiederkehrende Veranstaltungen im Nahbereich der Kindergartenliegenschaft handelt und keine Gefährdung der
Kinder, insbesondere durch örtliche Verkehrsverhältnisse, zu erwarten ist.“

§ 23 Abs 4: „Die Aufsichtspflicht des Personals beginnt mit der Übernahme der Kinder in der Kinderbildungs- und
-betreuungseinrichtung, sie endet mit dem Ende der täglichen Öffnungszeit, bei Kindern im Alter bis zum Schuleintritt mit der
Übergabe der Kinder an die Begleitpersonen.“

§ 23 Abs 6: „Die neben dem Kinderbetreuungspersonal zusätzlich erforderlichen Aufsichtspersonen haben eigenberechtigte und
volljährige Personen zu sein.“

## Geltungsbeginn

§ 23 gilt seit dem 14. September 2020 (§ 69 Abs 1), seither nach § 69a nicht geändert. Vorher galt das Gesetz LGBl. Nr. 22/2000
(§ 70 Abs 1); dafür antworten die Funktionen mit Stichtag `none`; `zaehlt` prüft nur Alter und Eigenberechtigung.

## Lesarten

* **Gemischte Gruppen.** Der Text nennt Schlüssel je Altersstufe und sagt nicht, wie sie zusammengerechnet werden. Das Modell
  rechnet zwei Grenzen: jede Stufe für sich aufgerundet (`noetigOben`) und die Bruchteile zusammengezählt, dann aufgerundet
  (`noetigUnten`). Weniger als die untere Zahl ist zu wenig, mindestens die obere reicht, dazwischen `offen`.
* **Kinder mit besonderen Erziehungsansprüchen** zählen in ihrer eigenen Gruppe (höchstens zwei je Aufsichtsperson) und nicht
  zusätzlich in der Altersstufe.

## Rechtsprechung

Abgefragt am 28. 12. 2026: Norm ‚StKBBG‘ (LVwG Steiermark: nur 41.25-5860/2022 zu § 37; VwGH 0) und Entscheidungstexte ‚Kinderbildungs-
und -betreuungsgesetz Steiermark‘ (0). Keine Entscheidung zu § 23.

## Befunde

* Sieben Kindergartenkinder brauchen nach beiden Rechenweisen zwei Aufsichtspersonen; drei Kinder unter drei Jahren und ein
  Kindergartenkind brauchen je nach Rechenweise zwei oder drei.

## Nicht modelliert

* § 23 Abs 1 und 2 (auf wen die Aufsicht übergeht) und Abs 5 (Aufenthalt außerhalb der Öffnungszeit mit gesonderter
  Beaufsichtigung).
* Die Qualifikation der Aufsichtspersonen aus dem Personal (§§ 16, 17) und die Haftung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 StKBBG 2019 (Steiermark): Aufsichtsschlüssel 2, 6, 10 bei Ausflügen, Ausnahme für Kindergärten, Beginn und Ende der Aufsicht | `stmk_aufsicht_grenzen`, `noetigUnten_le_noetigOben`

namespace AustrianLawLean.StmkKBBG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Kinder auf einem Ausflug nach den Stufen des § 23 Abs 3. -/
structure Kinder where
  /-- Bis zum vollendeten 3. Lebensjahr, ohne besondere Erziehungsansprüche. -/
  unterDrei : Nat
  /-- Vom vollendeten 3. Lebensjahr bis zum Schuleintritt, ohne besondere Erziehungsansprüche. -/
  kindergartenalter : Nat
  /-- Ab dem Schuleintritt, ohne besondere Erziehungsansprüche. -/
  schulkinder : Nat
  /-- Mit besonderen Erziehungsansprüchen. -/
  besondere : Nat
  deriving DecidableEq, Repr

/-- Zählt eine Person als Aufsichtsperson (§ 23 Abs 6)? Das Kinderbetreuungspersonal zählt, jede zusätzliche Person nur, wenn sie
eigenberechtigt und volljährig (ab dem 18. Geburtstag) ist.
@key 20001503/p23/abs6 -/
def zaehlt (stichtag geburt : Datum) (personal eigenberechtigt : Bool) : Bool :=
  personal || (eigenberechtigt && Datum.le (Datum.plusJahre geburt 18) stichtag)

/-- § 23 Abs 3, obere Rechnung: jede Stufe für sich aufgerundet. -/
def noetigOben (k : Kinder) : Nat :=
  (k.unterDrei + 1) / 2 + (k.kindergartenalter + 5) / 6 + (k.schulkinder + 9) / 10 + (k.besondere + 1) / 2

/-- § 23 Abs 3, untere Rechnung: die Bruchteile (je Dreißigstel) zusammengezählt, dann aufgerundet. -/
def noetigUnten (k : Kinder) : Nat :=
  (15 * k.unterDrei + 5 * k.kindergartenalter + 3 * k.schulkinder + 15 * k.besondere + 29) / 30

/-- Die untere Rechnung verlangt nie mehr als die obere. -/
theorem noetigUnten_le_noetigOben (k : Kinder) : noetigUnten k ≤ noetigOben k := by
  unfold noetigUnten noetigOben
  omega

/-- Ergebnis der Prüfung eines Ausflugs. -/
inductive Befund where
  | reicht
  | zuWenig
  | offen
  deriving DecidableEq, Repr

/-- Die Lage eines Kindergartens für die Ausnahme des § 23 Abs 3 Satz 2. -/
structure Kindergartenlage where
  /-- Die Veranstaltung betrifft einen Kindergarten. -/
  kindergarten : Bool
  /-- Gruppen auf dem Ausflug. -/
  gruppen : Nat
  /-- Aufsichtspersonen aus dem Kinderbetreuungspersonal. -/
  personal : Nat
  /-- Regelmäßig wiederkehrende Veranstaltung. -/
  regelmaessig : Bool
  /-- Im Nahbereich der Kindergartenliegenschaft. -/
  nahbereich : Bool
  /-- Keine Gefährdung der Kinder zu erwarten. -/
  keineGefaehrdung : Wertung
  deriving DecidableEq, Repr

/-- Die Ausnahme greift: zwei Personen aus dem Kinderbetreuungspersonal je Gruppe.
@key 20001503/p23/abs3/satz2 -/
def ausnahme (l : Kindergartenlage) : Wertung :=
  if l.kindergarten && l.regelmaessig && l.nahbereich && decide (2 * l.gruppen ≤ l.personal) && decide (0 < l.gruppen) then
    l.keineGefaehrdung
  else .nein

/-- § 23 Abs 3: Reichen `personen` zählbare Aufsichtspersonen? `none` vor dem 14. September 2020. Die Ausnahme für
Kindergärten kann die Schlüssel ersetzen. Nennt die Kindergartenlage mehr Betreuungspersonen, als `personen` insgesamt
zählt, ist die Eingabe widersprüchlich (`none`).
@key 20001503/p23/abs3/satz1 -/
def aufsichtReicht (stichtag : Datum) (k : Kinder) (personen : Nat) (l : Kindergartenlage) : Option Befund :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ || (l.kindergarten && decide (personen < l.personal)) then none
  else if noetigOben k ≤ personen ∨ ausnahme l = .ja then some .reicht
  else if personen < noetigUnten k ∧ ausnahme l = .nein then some .zuWenig
  else some .offen

/-- § 23 Abs 4: Besteht die Aufsichtspflicht des Personals? Sie beginnt mit der Übernahme und endet mit dem Ende der
Öffnungszeit, bei Kindern bis zum Schuleintritt mit der Übergabe an die Begleitpersonen. `none` vor dem 14. September 2020.
@key 20001503/p23/abs4 -/
def aufsichtBesteht (stichtag : Datum) (bisSchuleintritt uebernommen uebergeben nachOeffnungsende : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none
  else some (uebernommen && (if bisSchuleintritt then !uebergeben else !nachOeffnungsende))

/-! ## Beispiele -/

/-- Ein Stichtag nach Inkrafttreten.
@nicht-modelliert 20001503/p23/abs1: Wem die Aufsicht während der Öffnungszeit obliegt, ist eine Zuweisung ohne Rechenregel.
@nicht-modelliert 20001503/p23/abs2: Die verantwortlichen Personen bei Veranstaltungen ergeben sich aus Dienstobliegenheit und Zustimmung.
@nicht-modelliert 20001503/p23/abs5: Die gesonderte Beaufsichtigung außerhalb der Öffnungszeit hat keinen Schlüssel. -/
def beispielStichtag : Datum := ⟨2027, 3, 1⟩

/-- Kein Kindergarten: die Ausnahme greift nicht. -/
def musterOhneAusnahme : Kindergartenlage :=
  { kindergarten := false, gruppen := 1, personal := 2, regelmaessig := false, nahbereich := false, keineGefaehrdung := .offen }

/-- Spaziergang eines Kindergartens in die Nachbarschaft. -/
def musterSpaziergang (gefaehrdung : Wertung) : Kindergartenlage :=
  { kindergarten := true, gruppen := 1, personal := 2, regelmaessig := true, nahbereich := true, keineGefaehrdung := gefaehrdung }

/-! ## Sätze -/

/-- Grenzen: sieben Kindergartenkinder brauchen zwei Personen, sechs eine; drei Kinder unter drei und ein Kindergartenkind sind
bei zwei Personen offen; zehn Schulkinder brauchen eine Person, elf zwei; vor dem 14. 9. 2020 keine Antwort. -/
theorem stmk_aufsicht_grenzen :
    aufsichtReicht beispielStichtag ⟨0, 6, 0, 0⟩ 1 musterOhneAusnahme = some .reicht ∧
    aufsichtReicht beispielStichtag ⟨0, 7, 0, 0⟩ 1 musterOhneAusnahme = some .zuWenig ∧
    aufsichtReicht beispielStichtag ⟨0, 7, 0, 0⟩ 2 musterOhneAusnahme = some .reicht ∧
    aufsichtReicht beispielStichtag ⟨0, 0, 10, 0⟩ 1 musterOhneAusnahme = some .reicht ∧
    aufsichtReicht beispielStichtag ⟨0, 0, 11, 0⟩ 1 musterOhneAusnahme = some .zuWenig ∧
    aufsichtReicht beispielStichtag ⟨3, 1, 0, 0⟩ 2 musterOhneAusnahme = some .offen ∧
    aufsichtReicht beispielStichtag ⟨3, 1, 0, 0⟩ 3 musterOhneAusnahme = some .reicht ∧
    aufsichtReicht beispielStichtag ⟨3, 1, 0, 0⟩ 1 musterOhneAusnahme = some .zuWenig ∧
    aufsichtReicht beispielStichtag ⟨0, 0, 0, 3⟩ 1 musterOhneAusnahme = some .zuWenig ∧
    aufsichtReicht ⟨2020, 9, 13⟩ ⟨0, 1, 0, 0⟩ 5 musterOhneAusnahme = none ∧
    aufsichtReicht ⟨2020, 9, 14⟩ ⟨0, 1, 0, 0⟩ 1 musterOhneAusnahme = some .reicht := by
  decide

/-- Die Ausnahme für Kindergärten: 20 Kinder mit zwei Betreuungspersonen reichen nur, wenn keine Gefährdung zu erwarten ist. -/
theorem stmk_aufsicht_kindergartenausnahme :
    aufsichtReicht beispielStichtag ⟨0, 20, 0, 0⟩ 2 (musterSpaziergang .ja) = some .reicht ∧
    aufsichtReicht beispielStichtag ⟨0, 20, 0, 0⟩ 2 (musterSpaziergang .nein) = some .zuWenig ∧
    aufsichtReicht beispielStichtag ⟨0, 20, 0, 0⟩ 2 (musterSpaziergang .offen) = some .offen ∧
    aufsichtReicht beispielStichtag ⟨0, 20, 0, 0⟩ 1 { musterSpaziergang .ja with personal := 1 } = some .zuWenig ∧
    aufsichtReicht beispielStichtag ⟨0, 20, 0, 0⟩ 1 (musterSpaziergang .ja) = none ∧
    ausnahme { musterSpaziergang .ja with regelmaessig := false } = .nein ∧
    ausnahme { musterSpaziergang .ja with nahbereich := false } = .nein ∧
    ausnahme { musterSpaziergang .ja with kindergarten := false } = .nein ∧
    ausnahme { musterSpaziergang .ja with gruppen := 2 } = .nein := by
  decide

/-- Für alle Kinderzahlen außerhalb eines Kindergartens: Mit so vielen zählbaren Personen, wie die obere Rechnung verlangt, reicht die Aufsicht ab dem
14. September 2020. -/
theorem genug_reicht (stichtag : Datum) (h : Datum.lt stichtag ⟨2020, 9, 14⟩ = false) (k : Kinder) (p : Nat)
    (l : Kindergartenlage) (hl : l.kindergarten = false) (hp : noetigOben k ≤ p) :
    aufsichtReicht stichtag k p l = some .reicht := by
  simp [aufsichtReicht, h, hl, hp]

example : aufsichtReicht beispielStichtag ⟨2, 6, 10, 2⟩ 4 musterOhneAusnahme = some .reicht :=
  genug_reicht _ (by decide) _ _ _ rfl (by decide)

/-- Wer zählt: eine eigenberechtigte Mutter zählt ab dem 18. Geburtstag, am Tag davor nicht, die Kinderbetreuerin immer. -/
theorem stmk_aufsicht_wer_zaehlt :
    zaehlt ⟨2027, 3, 1⟩ ⟨2009, 3, 1⟩ false true = true ∧ zaehlt ⟨2027, 2, 28⟩ ⟨2009, 3, 1⟩ false true = false ∧
    zaehlt ⟨2027, 3, 1⟩ ⟨1980, 1, 1⟩ false false = false ∧ zaehlt ⟨2027, 3, 1⟩ ⟨2012, 1, 1⟩ true false = true := by
  decide

/-- Ende der Aufsicht: nach Öffnungsende bleibt sie beim noch nicht übergebenen Kindergartenkind, nicht beim Schulkind; vor der
Übernahme besteht sie nicht. -/
theorem stmk_aufsicht_ende :
    aufsichtBesteht beispielStichtag true true false true = some true ∧
    aufsichtBesteht beispielStichtag false true false true = some false ∧
    aufsichtBesteht beispielStichtag true true true false = some false ∧
    aufsichtBesteht beispielStichtag false true true false = some true ∧
    aufsichtBesteht beispielStichtag true false false false = some false ∧
    aufsichtBesteht ⟨2020, 9, 13⟩ true true false false = none := by
  decide

end AustrianLawLean.StmkKBBG.Aufsicht
