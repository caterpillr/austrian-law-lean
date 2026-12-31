import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: wer Ortsdurchfahrten, Winterdienst und Sonderstraßen zahlt (§§ 28 bis 33 und 36)

Fassung: RIS, Landesrecht Steiermark, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068.
Geltende Dokumente, alle seit 5. 7. 2008: § 28 `LST40000935`, § 29 `LST40000936`, § 30 `LST40000937`, § 31 `LST40000938`,
§ 32 `LST40000939`, § 33 `LST40000940`, § 36 `LST40000943`.
Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 28 Abs 1 Satz 2:** „Die Gemeinde hat für die Mehrkosten aufzukommen, die infolge Anwendung einer besonderen Ausführung der Straße und der Nebenanlagen (Gehsteige, Übergänge, Kanalisierung u. dgl.) sowie infolge von Maßnahmen der Reinigung und Freihaltung von Straßenstaub entstehen, und zwar dann, wenn dies in den besonderen Bedürfnissen der Ortsbewohner seinen Grund hat und im unverbauten Gebiet entbehrlich wäre.“
* **§ 28 Abs 2 Satz 2:** „Die Straßenverwaltung kann, sei es auch nur für einzelne Gemeinden, den Zeitraum, für den der jährliche Kostenbetrag festgesetzt wird, bis auf fünf Jahre erweitern.“
* **§ 28 Abs 4 Satz 1:** „Einwendungen gegen die Ermittlung des Kostenbeitrages durch die Straßenverwaltung sind binnen vier Wochen einzubringen.“
* **§ 29:** „Die zur Aufrechterhaltung des Verkehrs unbedingt notwendige Schneeräumung, die Kennzeichnung des Straßenrandes mittels Schneezeichen und das erforderliche Aufstreuen von Sand obliegt der zuständigen Straßenverwaltung.“
* **§ 30 Abs 1:** „Die Kosten der Neuanlage, der Verlegung, des Umbaues, der Verbreiterung und sonstiger Verbesserungen von Landesstraßen sowie der Neuherstellungen von Straßenbauwerken trägt das Land.“
* **§ 31 Abs 2:** „Die Kosten der Instandsetzung hat die Gemeinde auch dann zu tragen, wenn die erforderlichen Arbeiten nicht durch eigene Organe der Gemeinde durchgeführt werden.“
* **§ 32 Abs 2:** „Die Kosten der Erhaltung trägt das Land allein.“
* **§ 33 Abs 2 Satz 1 und 2:** „Zu den Kosten der Herstellung neuer Eisenbahn-Zufahrtstraßen oder der Umwandlung einer bestehenden Straße in eine Eisenbahn-Zufahrtstraße hat die Bahnunternehmung ein Drittel und das Land zwei Drittel beizutragen. Falls jedoch die Eisenbahn-Zufahrtstraße lediglich einer Gemeinde oder mehreren Gemeinden zugute kommt, haben zu diesen Herstellungs- oder Umwandlungskosten die Bahnunternehmung, das Land und die Gemeinde (die Gemeinden) je ein Drittel beizutragen.“
* **§ 36 Abs 2:** „Zu den Kosten der Erhaltung trägt ein Drittel die Bahnunternehmung bei. In jenen Fällen, wo derzeit der Beitrag der Bahnunternehmung bereits rechtskräftig festgesetzt ist, bleibt dieser aufrecht.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die modellierten Bestimmungen gelten in dieser Fassung seit 5. 7. 2008 (LGBl. Nr. 60/2008). `einwendungRechtzeitig` nimmt den Tag des
Fristbeginns und sagt `none` davor. Frühere Fassungen nennt der Fußtext des RIS
(LGBl. Nr. 195/1969); ihr Wortlaut ist nicht gelesen.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 28 Abs 1 Satz 2:** Beide Bedingungen (‚in den besonderen Bedürfnissen der Ortsbewohner seinen Grund‘ **und** ‚im unverbauten Gebiet
  entbehrlich‘) müssen vorliegen.
* **§ 28 Abs 1 Satz 1:** Der Betrag, den die Straßenverwaltung bestreitet, ist das Kleinere aus den Kosten der Strecke in der
  Ortschaft und dem Betrag für eine gleich lange anstoßende Strecke im Freien; beide Beträge sind Eingaben. Wer den Rest trägt, sagt Satz 1
  nicht (die Gemeinde nur die Mehrkosten nach Satz 2).
* **Verschiebung der vier Wochen:** Die Einwendung geht an die Straßenverwaltung, die Landesregierung entscheidet; das ist eine
  Verwaltungssache. Die Beispiele nehmen deshalb § 33 Abs 2 AVG (auch Karfreitag und 24. Dezember frei) an (**Lesart**; das Gesetz sagt
  dazu nichts). Die Regel ist Eingabe `r`; mit der zivilrechtlichen wäre der 24. Dezember kein freier Tag.
* **§ 28 Abs 4:** Womit die vier Wochen beginnen, sagt das Gesetz nicht (etwa Kundmachung oder Zustellung der Kostenberechnung). Der Beginn ist
  Eingabe; das Ende wird mit der Regel des Aufrufers verschoben.
* **§ 33 Abs 2:** Die Anteile sind Drittel; wie auf Cent gerundet wird, sagt das Gesetz nicht, daher rechnet das Modell in Dritteln.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). VwGH zu ‚LStVwG Stmk 1964‘ §§ 28, 33, 36: 0 Treffer; die übrigen Paragraphen des Moduls wurden nicht einzeln abgefragt. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000068/p28@LST40000935/abs3: Übertragung der Erhaltung an die Gemeinde (‚kann‘) gegen Widerruf; die Vergütung im Einheitsausmaß hat keinen Satz im Gesetz
* @nicht-modelliert 20000068/p30@LST40000937/abs2: Beteiligung der Gemeinden nur durch Vereinbarung
* @nicht-modelliert 20000068/p31@LST40000938/abs3: Übernahme durch das Land bei besonderer Bedeutung (‚kann‘)
* @nicht-modelliert 20000068/p31@LST40000938/abs1: Bedingung der Einbeziehung (‚grundsätzlich‘), mit Ausnahmen ohne Maß
* @nicht-modelliert 20000068/p33@LST40000940/abs2/satz4-5: Aufteilung zwischen mehreren Gemeinden durch Entscheidung der Landesregierung; Anmerkung zur Fassung
* @nicht-modelliert 20000068/p28@LST40000935/abs2/satz1: jährliche Festsetzung des Kostenbetrags nach dem Aufwand, ohne Maß
* @nicht-modelliert 20000068/p28@LST40000935/abs4/satz2-3: Entscheidung über Einwendungen durch die Landesregierung; Anmerkung zur Fassung
* @nicht-modelliert 20000068/p32@LST40000939/abs1: Zuständigkeit für die Erhaltung der Landesstraßen
* @nicht-modelliert 20000068/p32@LST40000939/abs3: Instandhaltung durch eigene Organe oder Übertragung an Gemeinden gegen Vergütung; vergütet wird nur, wenn
  sich die Landesregierung von der ordnungsmäßigen Instandhaltung überzeugt hat (nicht gerechnet)
* @nicht-modelliert 20000068/p33@LST40000940/abs1: Beschluss der Landesregierung über Herstellung, Umwandlung und Auflassung nach örtlicher Verhandlung
* @nicht-modelliert 20000068/p36@LST40000943/abs1: Besorgung der Erhaltung durch das Land, Zuständigkeit
* § 34 (Art der Bauausführung entscheidet die Landesregierung); Vorschüsse (§ 35), Zufahrtstraßen und Konkurrenzstraßen (§§ 37 und 38)
  stehen in `AustrianLawLean.StmkStrG.Traeger`.
-/

-- Modultabelle: §§ 28 bis 33, 36 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Ortsdurchfahrten, Winterdienst, Kostentragung, Eisenbahn-Zufahrt) | `mehrkosten_braucht_beides`, `drittel_summe`

namespace AustrianLawLean.StmkStrG.Kosten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-! ## § 28: Durchzugsstrecken in Ortschaften -/

/-- **§ 28 Abs 1 Satz 2**: Muss die Gemeinde für die Mehrkosten einer besonderen Ausführung oder der Reinigung aufkommen? Nur wenn sie in den
    besonderen Bedürfnissen der Ortsbewohner begründet **und** im unverbauten Gebiet entbehrlich wären. Vorausgesetzt ist eine Strecke einer
    Landes- oder Konkurrenzstraße in einer geschlossenen Ortschaft (Abs 1 Satz 1).
    @key 20000068/p28@LST40000935/abs1/satz2 -/
def gemeindeTraegtMehrkosten (beduerfnisseDerOrtsbewohner imUnverbautenEntbehrlich : Wertung) : Wertung :=
  Wertung.und beduerfnisseDerOrtsbewohner imUnverbautenEntbehrlich

/-- **Eine Bedingung allein genügt nie.** -/
theorem mehrkosten_braucht_beides (a b : Wertung) : gemeindeTraegtMehrkosten a b = ja ↔ a = ja ∧ b = ja := by
  cases a <;> cases b <;> decide

example : gemeindeTraegtMehrkosten ja ja = ja ∧ gemeindeTraegtMehrkosten ja nein = nein ∧ gemeindeTraegtMehrkosten nein offen = nein
    ∧ gemeindeTraegtMehrkosten offen ja = offen := by decide
example : gemeindeTraegtMehrkosten ja ja = ja := (mehrkosten_braucht_beides ja ja).2 ⟨rfl, rfl⟩

/-- **§ 28 Abs 1 Satz 1**: Höchstbetrag in Cent, den die Straßenverwaltung für eine Strecke in einer geschlossenen Ortschaft bestreitet: die
    Kosten dieser Strecke, höchstens aber der Betrag, der auf eine gleich lange anstoßende Strecke im Freien entfällt.
    @key 20000068/p28@LST40000935/abs1/satz1 -/
def verwaltungBestreitetCent (kostenOrtschaftCent freilandGleicherLaengeCent : Nat) : Nat :=
  min kostenOrtschaftCent freilandGleicherLaengeCent

/-- **Die Straßenverwaltung zahlt nie mehr als den Freilandbetrag und nie mehr als die Kosten.** -/
theorem verwaltung_gedeckelt (k f : Nat) : verwaltungBestreitetCent k f ≤ f ∧ verwaltungBestreitetCent k f ≤ k :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

example : verwaltungBestreitetCent 500000 300000 = 300000 ∧ verwaltungBestreitetCent 200000 300000 = 200000 := by decide
example : verwaltungBestreitetCent 1 2 ≤ 2 := (verwaltung_gedeckelt 1 2).1

/-- **§ 28 Abs 2 Satz 2**: Ist der Festsetzungszeitraum von `jahre` Jahren zulässig? Ein Jahr ist die Regel; die Straßenverwaltung kann bis auf
    fünf erweitern.
    @key 20000068/p28@LST40000935/abs2/satz2 -/
def festsetzungsZeitraumZulaessig (jahre : Nat) : Bool := decide (1 ≤ jahre) && decide (jahre ≤ 5)

/-- Beginn der modellierten Fassung. -/
def geltung : Datum := ⟨2008, 7, 5⟩

/-- Die vier Wochen des § 28 Abs 4 in Tagen. -/
def einwendungTage : Nat := 28

/-- Ende der vier Wochen: frühestens rechnerisch, spätestens nach der Regel `r` verschoben. -/
def einwendungEnde (r : Regel) (k : Fristkalender) (beginn : Datum) : Ende :=
  Ende.aus (beginn.toTag + einwendungTage) (max (beginn.toTag + einwendungTage) (r.ende k (beginn.toTag + einwendungTage)).spaet)

/-- **§ 28 Abs 4 Satz 1**: Ist eine Einwendung am Tag `eingebracht` rechtzeitig? `none` für einen Fristbeginn vor dem 5. 7. 2008.
    @key 20000068/p28@LST40000935/abs4/satz1 -/
def einwendungRechtzeitig (r : Regel) (k : Fristkalender) (beginn eingebracht : Datum) : Option Wertung :=
  if beginn.lt geltung then none
  else some ((einwendungEnde r k beginn).rechtzeitig eingebracht.toTag)

/-- Befund: Endet die Frist rechnerisch am 24. Dezember (Beginn 26. November 2026), macht es einen Unterschied, welche Regel gilt: nach § 33
    Abs 2 AVG ist eine Einwendung am 28. Dezember `offen` (nur durch die Verschiebung rechtzeitig), nach der zivilrechtlichen Regel zu spät. -/
theorem einwendung_24_dezember :
    einwendungRechtzeitig Regel.avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = some offen ∧
    einwendungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = some nein ∧
    einwendungRechtzeitig Regel.avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 11, 26⟩ ⟨2026, 12, 29⟩ = some nein := by
  decide +kernel

example : einwendungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some ja
    ∧ einwendungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some nein
    ∧ einwendungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2008, 7, 4⟩ ⟨2008, 7, 5⟩ = none
    ∧ einwendungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 7⟩ ⟨2026, 4, 4⟩ = some ja
    ∧ einwendungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 7⟩ ⟨2026, 4, 8⟩ = some nein
    ∧ festsetzungsZeitraumZulaessig 1 = true ∧ festsetzungsZeitraumZulaessig 5 = true ∧ festsetzungsZeitraumZulaessig 6 = false
    ∧ festsetzungsZeitraumZulaessig 0 = false := by decide +kernel

/-! ## §§ 29 bis 32: wer zahlt und räumt -/

/-- Wer eine Aufgabe trägt. -/
inductive Traeger where
  /-- Das Land. -/
  | land
  /-- Die Gemeinde. -/
  | gemeinde
  /-- Die zuständige Straßenverwaltung. -/
  | strassenverwaltung
  deriving DecidableEq, Repr

/-- Die Aufgaben. -/
inductive Aufgabe where
  /-- Notwendige Schneeräumung, Schneezeichen und Sandstreuen (§ 29). -/
  | winterdienst
  /-- Neuanlage, Verlegung, Umbau, Verbreiterung, Verbesserung und neue Bauwerke an Landesstraßen (§ 30 Abs 1). -/
  | landesstrasseBau
  /-- Erhaltung der Landesstraßen (§ 32 Abs 2). -/
  | landesstrasseErhaltung
  /-- Instandsetzung einer Gemeindestraße vor der Übernahme ins Landesstraßennetz (§ 31 Abs 2). -/
  | uebernahmeInstandsetzung
  deriving DecidableEq, Repr

/-- **§§ 29, 30 Abs 1, 31 Abs 2 und 32 Abs 2**: Wer die Aufgabe im Grundsatz trägt. Bei Bau und Erhaltung bestreitet die Straßenverwaltung in
    Ortschaften nur bis zum Freilandbetrag (§ 28 Abs 1 Satz 1, `verwaltungBestreitetCent`); dort bleiben auch § 28 Abs 1 Satz 2
    (`gemeindeTraegtMehrkosten`) und beim Bau eine vereinbarte Beteiligung (§ 30 Abs 2) unberührt; § 31 Abs 3 lässt das Land Kosten nach Abs 2
    und § 28 übernehmen.
    @key 20000068/p29@LST40000936
    @key 20000068/p30@LST40000937/abs1
    @key 20000068/p31@LST40000938/abs2
    @key 20000068/p32@LST40000939/abs2 -/
def traeger : Aufgabe → Traeger
  | .winterdienst => .strassenverwaltung
  | .landesstrasseBau | .landesstrasseErhaltung => .land
  | .uebernahmeInstandsetzung => .gemeinde

example : traeger .winterdienst = .strassenverwaltung ∧ traeger .landesstrasseBau = .land ∧ traeger .landesstrasseErhaltung = .land
    ∧ traeger .uebernahmeInstandsetzung = .gemeinde := by decide

/-! ## §§ 33 und 36: Eisenbahn-Zufahrtstraßen -/

/-- Anteile in Dritteln: Bahnunternehmung, Land, Gemeinde(n). -/
structure Drittel where
  /-- Drittel der Bahnunternehmung. -/
  bahn : Nat
  /-- Drittel des Landes. -/
  land : Nat
  /-- Drittel der Gemeinde oder Gemeinden. -/
  gemeinde : Nat
  deriving DecidableEq, Repr

/-- **§ 33 Abs 2**: die Herstellungs- oder Umwandlungskosten. `nurGemeinden` (Wertung) gilt, wenn die Straße nur einer oder mehreren Gemeinden
    zugute kommt oder der Bahnhof nur ihnen dienen soll (Satz 2 und 3 des Abs); offen ergibt `none`.
    @key 20000068/p33@LST40000940/abs2/satz1
    @key 20000068/p33@LST40000940/abs2/satz2
    @key 20000068/p33@LST40000940/abs2/satz3 -/
def herstellung (nurGemeinden : Wertung) : Option Drittel :=
  match nurGemeinden with
  | .ja => some ⟨1, 1, 1⟩
  | .nein => some ⟨1, 2, 0⟩
  | .offen => none

/-- **§ 36 Abs 2**: Der Anteil der Bahnunternehmung an der Erhaltung in Dritteln; ein bereits rechtskräftig festgesetzter Beitrag bleibt
    aufrecht, dann `none`. Abs 2 Satz 2 betrifft Beiträge, die bei Erlassung des Gesetzes bereits
    rechtskräftig festgesetzt waren (‚derzeit‘).
    @key 20000068/p36@LST40000943/abs2 -/
def erhaltungBahnDrittel (frueherRechtskraeftig : Bool) : Option Nat := if frueherRechtskraeftig then none else some 1

/-- **Die Anteile an der Herstellung ergeben immer das Ganze, und die Bahn trägt stets ein Drittel.** -/
theorem drittel_summe (n : Wertung) (d : Drittel) (h : herstellung n = some d) : d.bahn + d.land + d.gemeinde = 3 ∧ d.bahn = 1 := by
  cases n <;> simp [herstellung] at h <;> subst h <;> decide

example : herstellung ja = some ⟨1, 1, 1⟩ ∧ herstellung nein = some ⟨1, 2, 0⟩ ∧ herstellung offen = none
    ∧ erhaltungBahnDrittel false = some 1 ∧ erhaltungBahnDrittel true = none := by decide
example : 1 = 1 := (drittel_summe nein ⟨1, 2, 0⟩ rfl).2

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2008, 7, 5⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_stmk_kosten {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 28 Abs 1 Satz 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def gemeindeTraegtMehrkostenAm (stichtag : Datum) (beduerfnisseDerOrtsbewohner imUnverbautenEntbehrlich : Wertung) : Option (Wertung) := amStichtag stichtag (gemeindeTraegtMehrkosten beduerfnisseDerOrtsbewohner imUnverbautenEntbehrlich)

/-- **§§ 29 bis 32**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def traegerAm (stichtag : Datum) (a : Aufgabe) : Option (Traeger) := amStichtag stichtag (traeger a)

/-- **§ 33 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def herstellungAm (stichtag : Datum) (nurGemeinden : Wertung) : Option (Drittel) := (amStichtag stichtag (herstellung nurGemeinden)).join

/-- **§ 36 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def erhaltungBahnDrittelAm (stichtag : Datum) (frueherRechtskraeftig : Bool) : Option (Option Nat) := amStichtag stichtag (erhaltungBahnDrittel frueherRechtskraeftig)

example : gemeindeTraegtMehrkostenAm ⟨2008, 7, 4⟩ .ja .ja = none ∧ gemeindeTraegtMehrkostenAm ⟨2008, 7, 5⟩ .ja .ja = some (Wertung.ja) := by decide
example : traegerAm ⟨2008, 7, 4⟩ .winterdienst = none ∧ traegerAm ⟨2008, 7, 5⟩ .winterdienst = some (Traeger.strassenverwaltung) := by decide
example : herstellungAm ⟨2008, 7, 4⟩ .nein = none ∧ herstellungAm ⟨2008, 7, 5⟩ .nein = some (⟨1, 2, 0⟩) := by decide
example : erhaltungBahnDrittelAm ⟨2008, 7, 4⟩ false = none ∧ erhaltungBahnDrittelAm ⟨2008, 7, 5⟩ false = some (some 1) := by decide

end AustrianLawLean.StmkStrG.Kosten
