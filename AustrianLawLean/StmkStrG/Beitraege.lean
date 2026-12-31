import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: Beiträge von Unternehmen (§§ 18 bis 20 und 23)

Fassung: RIS, Landesrecht Steiermark, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068.
Geltende Dokumente: § 18 `LST40000924`, § 19 `LST40000925`, § 20 `LST40000926` (alle seit 5. 7. 2008), § 23 `LST40015416` (seit 1. 1. 2014).
Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 18 Abs 1 Satz 1:** „so hat die Unternehmung die Mehrkosten der Straßenverwaltung spätestens bei Freigabe der Straße für den öffentlichen Verkehr zu vergüten.“
* **§ 18 Abs 1 Satz 2:** „In gleicher Weise belasten auch die Mehrkosten für die Erhaltung solcher in kostspieligerer Weise ausgeführten Straßen die Unternehmung, insolange und insoweit die Straße der Unternehmung zum Vorteile dient.“
* **§ 19 Abs 1:** „Wird eine Gemeindestraße oder ein öffentlicher Interessentenweg durch eine Unternehmung mit eigenen oder gedungenen Fahrzeugen dauernd oder vorübergehend in größerem Maße in Anspruch genommen und abgenützt, so kann die Unternehmung zu den Kosten der Straßenerhaltung (Wiederinstandsetzung) zu einer angemessenen Beitragsleistung herangezogen werden. Dies gilt auch, falls eine Unternehmung durch ihren Bestand oder Betrieb eine außergewöhnlich starke Benützung der Straße durch Dritte veranlaßt.“
* **§ 19 Abs 2:** „Abs. 1 findet gegenüber solchen Parteien keine Anwendung, die mit Rücksicht auf die Straßenbenützung in eine Erhaltungskonkurrenz einbezogen worden sind, insolange ihre Straßenbenützung dem Konkurrenzbeitrag entspricht.“ „Eisenbahnunternehmungen können zu einem Beitrage nur herangezogen werden, wenn eine Straße durch Verfrachtungen für einen Bahnbau besonders stark benützt wird.“ „Die Fahrzeuge der Militärverwaltung sind von der Beitragsleistung überhaupt ausgenommen.“ „Ebenso sind von der Beitragsleistung Unternehmungen ausgenommen, die den linienmäßigen Autobusverkehr zum Gegenstand haben.“
* **§ 20 Abs 3 Satz 2:** „Wird einer solchen Aufforderung binnen einer angemessenen Frist nicht entsprochen, so kann nach vorheriger Androhung der in Frage kommende Fahrzeugverkehr von der Gemeinde untersagt werden.“
* **§ 23 Abs 3:** „entscheidet, soweit es sich um Landesstraßen, Eisenbahn-Zufahrt- und Konkurrenzstraßen handelt, die Landesregierung, hinsichtlich aller übrigen Straßen die Bezirksverwaltungsbehörde.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§§ 18 bis 20 gelten in dieser Fassung seit 5. 7. 2008 (LGBl. Nr. 60/2008), § 23 seit 1. 1. 2014. Die Vorfassung des § 23 (`LST40000929`, gelesen zum 1. 6. 2013) gab in Abs 3 dieselbe Zuständigkeit und dazu
eine Berufung an die Landesregierung; über andere frühere Fassungen sagt das Modell nichts.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 19 Abs 2 Satz 1:** Wer in die Erhaltungskonkurrenz einbezogen ist, ist nur befreit, solange seine Benützung dem Konkurrenzbeitrag
  entspricht; benützt er mehr, gilt wieder Abs 1. Ob sie entspricht, ist eine Wertung.
* **§ 19 Abs 1:** ‚kann‘ gibt eine Befugnis, keine Pflicht: das Ergebnis `heranziehbar` sagt nicht, dass ein Beitrag zu leisten ist.
* **Militärfahrzeuge:** befreit sind die Fahrzeuge, nicht eine Unternehmung; der Aufrufer sagt, ob die Benützung mit Fahrzeugen der
  Militärverwaltung geschieht.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). VwGH zu ‚LStVwG Stmk 1964‘ §§ 19, 20: 0 Treffer; §§ 18 und 23: je 1, nämlich VwGH 1980-03-14, 2555/79 (kein Anliegerbeitrag ohne besonderen Rechtstitel, wenn ein Interessentenweg öffentliche Gemeindestraße wird). Er betrifft die Umwandlung einer Straße, die das Modul nicht regelt. Wortsuche ‚Landes-Straßenverwaltungsgesetz Steiermark Erhaltungsbeitrag Unternehmung‘ (VwGH, Justiz): 0.

## Nicht modelliert

* @nicht-modelliert 20000068/p20@LST40000926/abs3/satz1: Pflicht, auf Verlangen bereits vor der endgültigen Vorschreibung Sicherheit oder Vorschuss zu leisten; nur die Folge (Satz 2) ist gerechnet
* @nicht-modelliert 20000068/p18@LST40000924/abs2: Abschlagszahlungen und Sicherstellung auf Verlangen, ohne Maß
* @nicht-modelliert 20000068/p19@LST40000925/abs3: Ersatz schuldhaft verursachter Schäden nach allgemeinem Schadenersatzrecht
* @nicht-modelliert 20000068/p23@LST40015416/abs2: Fortbestand alter Verpflichtungen bei Umreihung, außer bei abweichender Anordnung oder Vereinbarung
* @nicht-modelliert 20000068/p20@LST40000926/abs1: gütliche Vereinbarung, sonst Entscheidung der Gemeinde; Verfahrensgang ohne Frist
* @nicht-modelliert 20000068/p20@LST40000926/abs5: Verordnungsermächtigung für Bemessung und Höhe
* @nicht-modelliert 20000068/p20@LST40000926/abs4: Bemessung nach Menge oder Gewicht (‚kann‘), ohne Satz
* @nicht-modelliert 20000068/p23@LST40015416/abs1: besondere Rechtstitel bleiben unberührt, ohne eigene Rechtsfolge zum Rechnen
* @nicht-modelliert 20000068/p23@LST40015416/abs4: neuerliche Entscheidung auf Antrag bei geänderten Verhältnissen
* Die Höhe jedes Beitrags: ‚angemessen‘, durch Verordnung.
* @nicht-modelliert 20000068/p20@LST40000926/abs2: Auskunftspflicht der Unternehmung; bei Verletzung zählen die amtlichen Feststellungen
-/

-- Modultabelle: §§ 18 bis 20, 23 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Mehrkosten, Erhaltungsbeitrag, Ausnahmen, Fahrverbot) | `militaer_und_linienbus_frei`, `verkehrsverbot_nur_nach_androhung`

namespace AustrianLawLean.StmkStrG.Beitraege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 19: Erhaltungsbeiträge -/

/-- Die Art der Straße. -/
inductive Strasse where
  /-- Gemeindestraße oder öffentlicher Interessentenweg. -/
  | gemeindeOderInteressentenweg
  /-- Jede andere Straße. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer die Straße benützt. -/
inductive Benuetzer where
  /-- Eine gewöhnliche Unternehmung. -/
  | unternehmung
  /-- Eine Eisenbahnunternehmung; `bahnbau`: die besonders starke Benützung durch Verfrachtungen für einen Bahnbau (Wertung). -/
  | eisenbahn (bahnbau : Wertung)
  /-- Eine Unternehmung mit linienmäßigem Autobusverkehr. -/
  | linienbus
  /-- Fahrzeuge der Militärverwaltung. -/
  | militaer
  deriving DecidableEq, Repr

/-- Die Lage der Benützung. -/
structure Lage where
  /-- Die Art der Straße. -/
  strasse : Strasse
  /-- Wer benützt. -/
  wer : Benuetzer
  /-- Mit eigenen oder gedungenen Fahrzeugen in größerem Maß in Anspruch genommen und abgenützt (Abs 1 Satz 1). -/
  groessereAbnuetzung : Wertung
  /-- Durch Bestand oder Betrieb veranlasst eine außergewöhnlich starke Benützung durch Dritte (Abs 1 Satz 2). -/
  starkeDrittbenuetzung : Wertung
  /-- In die Erhaltungskonkurrenz einbezogen und die Benützung entspricht dem Konkurrenzbeitrag (Abs 2 Satz 1). -/
  konkurrenzDeckt : Wertung

/-- Ob ein Beitrag verlangt werden kann. -/
inductive Heranziehung where
  /-- Die Unternehmung kann zu einem angemessenen Beitrag herangezogen werden. -/
  | heranziehbar
  /-- Nach § 19 nicht heranziehbar. -/
  | nicht
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ist die Gruppe des Benützers ausgenommen (§ 19 Abs 2 Sätze 2 bis 4)? -/
def ausgenommen : Benuetzer → Wertung
  | .unternehmung => nein
  | .eisenbahn bahnbau => Wertung.nicht bahnbau
  | .linienbus | .militaer => ja

/-- **§ 19 Abs 1 und 2**: Kann die Unternehmung zu einem Erhaltungsbeitrag herangezogen werden?
    @key 20000068/p19@LST40000925/abs1
    @key 20000068/p19@LST40000925/abs2 -/
def heranziehung (l : Lage) : Heranziehung :=
  if l.strasse = .andere then .nicht
  else
    match Wertung.und (Wertung.nicht (ausgenommen l.wer))
        (Wertung.und (Wertung.oder l.groessereAbnuetzung l.starkeDrittbenuetzung) (Wertung.nicht l.konkurrenzDeckt)) with
    | .ja => .heranziehbar
    | .nein => .nicht
    | .offen => .offen

/-- **Militärfahrzeuge und Linienbusunternehmungen werden nie herangezogen**, wie stark sie die Straße auch benützen. -/
theorem militaer_und_linienbus_frei (l : Lage) (h : l.wer = .militaer ∨ l.wer = .linienbus) : heranziehung l = .nicht := by
  rcases h with h | h <;> simp [heranziehung, ausgenommen, h, Wertung.nicht, Wertung.und]

/-- Eine gewöhnliche Unternehmung auf der Gemeindestraße (Beispiel). -/
def beispiel : Lage :=
  { strasse := .gemeindeOderInteressentenweg, wer := .unternehmung, groessereAbnuetzung := ja, starkeDrittbenuetzung := nein,
    konkurrenzDeckt := nein }

example : heranziehung beispiel = .heranziehbar
    ∧ heranziehung { beispiel with strasse := .andere } = .nicht
    ∧ heranziehung { beispiel with groessereAbnuetzung := nein, starkeDrittbenuetzung := ja } = .heranziehbar
    ∧ heranziehung { beispiel with groessereAbnuetzung := nein } = .nicht
    ∧ heranziehung { beispiel with groessereAbnuetzung := offen } = .offen
    ∧ heranziehung { beispiel with konkurrenzDeckt := ja } = .nicht
    ∧ heranziehung { beispiel with konkurrenzDeckt := offen } = .offen
    ∧ heranziehung { beispiel with wer := .eisenbahn nein } = .nicht
    ∧ heranziehung { beispiel with wer := .eisenbahn offen } = .offen
    ∧ heranziehung { beispiel with wer := .eisenbahn ja } = .heranziehbar := by decide
example : heranziehung { beispiel with wer := .militaer } = .nicht := militaer_und_linienbus_frei _ (.inl rfl)

/-! ## § 18: Mehrkosten beim Neubau -/

/-- **§ 18 Abs 1**: die Mehrkosten in Cent, die eine Unternehmung zu vergüten hat, wenn die Straße im Einvernehmen mit ihr und zu ihrem Vorteil
    kostspieliger ausgeführt wird, als der allgemeine Verkehr verlangt. `none`, wenn das offen ist oder die Zahlen nicht möglich sind
    (kostspieliger, aber nicht teurer).
    @key 20000068/p18@LST40000924/abs1/satz1 -/
def mehrkostenNeubauCent (einvernehmen : Bool) (zuVorteil kostspieliger : Wertung) (kostenCent notwendigCent : Nat) : Option Nat :=
  match Wertung.und (Wertung.ofBool einvernehmen) (Wertung.und zuVorteil kostspieliger) with
  | .ja => if kostenCent ≤ notwendigCent then none else some (kostenCent - notwendigCent)
  | .nein => some 0
  | .offen => none

/-- **§ 18 Abs 1 Satz 2**: Belasten die Mehrkosten der Erhaltung die Unternehmung noch? Nur für eine nach Satz 1 kostspieliger ausgeführte Straße
    (Einvernehmen, Vorteil) und insolange die Straße ihr zum Vorteil dient. Den Umfang (‚insoweit‘) rechnet das Modell nicht.
    @key 20000068/p18@LST40000924/abs1/satz2 -/
def erhaltungsMehrkostenNochGeschuldet (einvernehmen : Bool) (zuVorteil kostspieliger dientNochZumVorteil : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einvernehmen) (Wertung.und zuVorteil (Wertung.und kostspieliger dientNochZumVorteil))

/-- **§ 18 Abs 1 Satz 1**: Ist die Vergütung am Tag `gezahlt` rechtzeitig? Spätestens bei der Freigabe der Straße; `gezahlt` und `freigabe`
    sind Tage als laufende Nummern.
    @key 20000068/p18@LST40000924/abs1/satz1 -/
def verguetungRechtzeitig (gezahlt freigabe : Nat) : Bool := decide (gezahlt ≤ freigabe)

example : mehrkostenNeubauCent true ja ja 900000 700000 = some 200000 ∧ mehrkostenNeubauCent false ja ja 900000 700000 = some 0
    ∧ mehrkostenNeubauCent true offen ja 900000 700000 = none ∧ mehrkostenNeubauCent true offen nein 900000 700000 = some 0
    ∧ verguetungRechtzeitig 10 10 = true ∧ verguetungRechtzeitig 11 10 = false
    ∧ mehrkostenNeubauCent true ja ja 700000 700000 = none
    ∧ erhaltungsMehrkostenNochGeschuldet true ja ja ja = ja ∧ erhaltungsMehrkostenNochGeschuldet true ja ja nein = nein
    ∧ erhaltungsMehrkostenNochGeschuldet false ja ja ja = nein ∧ erhaltungsMehrkostenNochGeschuldet true ja offen ja = offen := by decide

/-! ## § 20 Abs 3 und § 23 Abs 3 -/

/-- **§ 20 Abs 3 Satz 2**: Darf die Gemeinde den Fahrzeugverkehr untersagen? Nur wenn die verlangte Sicherheit oder der Vorschuss nicht binnen
    angemessener Frist geleistet wurde **und** die Untersagung vorher angedroht war. `nichtGeleistet` sagt, ob die angemessene Frist ohne
    Leistung verstrichen ist.
    @key 20000068/p20@LST40000926/abs3/satz2 -/
def verkehrsverbotZulaessig (nichtGeleistet : Wertung) (angedroht : Bool) : Wertung :=
  Wertung.und nichtGeleistet (Wertung.ofBool angedroht)

/-- **Ohne vorherige Androhung ist ein Verbot nie zulässig.** -/
theorem verkehrsverbot_nur_nach_androhung (n : Wertung) : verkehrsverbotZulaessig n false = nein := by
  cases n <;> decide

/-- Die Behörde nach § 23 Abs 3. -/
inductive Behoerde where
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Die Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- **§ 23 Abs 3**: Wer über Verpflichtungen nach Abs 1 und 2 und die Mehrkosten nach § 18 entscheidet. `privatrechtstitelVorGericht`: die
    Verpflichtung beruht auf einem privaten Rechtstitel und ist vor den ordentlichen Gerichten auszutragen; dann `none`. Der Vorbehalt gilt nur für
    Abs 1 und 2, nicht für die Mehrkosten nach § 18 (`mehrkostenNach18`).
    @key 20000068/p23@LST40015416/abs3 -/
def entscheidetUeberVerpflichtung (stichtag : Datum) (mehrkostenNach18 landesEisenbahnZufahrtOderKonkurrenz privatrechtstitelVorGericht : Bool) : Option Behoerde :=
  if stichtag.lt ⟨2014, 1, 1⟩ || (!mehrkostenNach18 && privatrechtstitelVorGericht) then none
  else some (if landesEisenbahnZufahrtOderKonkurrenz then .landesregierung else .bezirksverwaltungsbehoerde)

example : verkehrsverbotZulaessig ja true = ja ∧ verkehrsverbotZulaessig ja false = nein ∧ verkehrsverbotZulaessig offen true = offen
    ∧ entscheidetUeberVerpflichtung ⟨2026, 1, 1⟩ false true false = some .landesregierung
    ∧ entscheidetUeberVerpflichtung ⟨2026, 1, 1⟩ false false false = some .bezirksverwaltungsbehoerde
    ∧ entscheidetUeberVerpflichtung ⟨2026, 1, 1⟩ false true true = none
    ∧ entscheidetUeberVerpflichtung ⟨2026, 1, 1⟩ true true true = some .landesregierung := by decide
example : verkehrsverbotZulaessig ja false = nein := verkehrsverbot_nur_nach_androhung ja

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2008, 7, 5⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_stmk_beitraege {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 19 Abs 1 und 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def heranziehungAm (stichtag : Datum) (l : Lage) : Option (Heranziehung) := amStichtag stichtag (heranziehung l)

/-- **§ 18 Abs 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def mehrkostenNeubauAm (stichtag : Datum) (einvernehmen : Bool) (zuVorteil kostspieliger : Wertung) (kostenCent notwendigCent : Nat) : Option (Option Nat) := amStichtag stichtag (mehrkostenNeubauCent einvernehmen zuVorteil kostspieliger kostenCent notwendigCent)

/-- **§ 20 Abs 3**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def verkehrsverbotZulaessigAm (stichtag : Datum) (nichtGeleistet : Wertung) (angedroht : Bool) : Option (Wertung) := amStichtag stichtag (verkehrsverbotZulaessig nichtGeleistet angedroht)

example : heranziehungAm ⟨2008, 7, 4⟩ beispiel = none ∧ heranziehungAm ⟨2008, 7, 5⟩ beispiel = some (Heranziehung.heranziehbar) := by decide
example : mehrkostenNeubauAm ⟨2008, 7, 4⟩ true .ja .ja 9 7 = none ∧ mehrkostenNeubauAm ⟨2008, 7, 5⟩ true .ja .ja 9 7 = some (some 2) := by decide
example : verkehrsverbotZulaessigAm ⟨2008, 7, 4⟩ .ja true = none ∧ verkehrsverbotZulaessigAm ⟨2008, 7, 5⟩ .ja true = some (Wertung.ja) := by decide

end AustrianLawLean.StmkStrG.Beitraege
