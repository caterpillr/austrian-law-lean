import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Ausflugsverkehr der Führer und Schulen (§§ 21 und 34)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026), § 21 `LVB40011833` (ab 13. Mai 2016),
§ 34 `LVB40039731` (ab 1. März 2020).

## Geltungsbeginn

Die Funktionen antworten vor dem Beginn der verwendeten Fassung mit `none` (§ 21: 13. Mai 2016; § 34: 1. März 2020).

## Wortlaut

* **§ 21 Abs 1 Einleitung:** „Bergführer, Canyoning-Führer bzw. Sportkletterlehrer aus anderen Bundesländern oder ausländischen Staaten
  dürfen im Rahmen gelegentlicher Ausflüge vorübergehend in Vorarlberg tätig sein, wenn sie“
* **§ 21 Abs 1 lit c:** „in einem Mitgliedstaat der Europäischen Union, in dem der Beruf oder die Ausbildung nicht reglementiert ist,
  rechtmäßig niedergelassen sind, mindestens ein Jahr während der vorhergehenden zehn Jahre dort tätig waren und ihre Qualifikation
  keinen wesentlichen Unterschied im Sinne des Abs. 4 aufweist.“
* **§ 21 Abs 4 Satz 1:** „Die erstmalige Aufnahme der Tätigkeit als Bergführer, als Canyoning-Führer bzw. als Sportkletterlehrer nach
  Abs. 1 lit. b oder c ist dem Bergführerverband im Vorhinein anzuzeigen.“
* **§ 21 Abs 5 Satz 1:** „Die Anzeige nach Abs. 4 ist alle zwei Jahre zu erneuern, wenn beabsichtigt wird, die Tätigkeit nicht nur
  innerhalb von zwei Jahren ab Einlangen der ersten Anzeige auszuüben.“
* **§ 21 Abs 10:** „Für Bergführeranwärter, Canyoning-Führeranwärter und Sportkletterlehreranwärter, die im Rahmen gelegentlicher
  Ausflüge vorübergehend in Vorarlberg tätig werden wollen, gelten die Abs. 1 bis 7 und 9 sinngemäß.“
* **§ 34 Abs 1:** „Schulen für Bergsteigen, Canyoning, Sportklettern oder Wandern aus anderen Bundesländern oder ausländischen Staaten
  dürfen im Rahmen gelegentlicher Ausflüge vorübergehend in Vorarlberg tätig sein, wenn die Lehrkräfte als Bergführer, als
  Canyoning-Führer bzw. als Sportkletterlehrer nach § 21 oder als Wanderführer nach § 23 Abs. 4 berechtigt sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* lit a, b und c des § 21 Abs 1 sind Alternativen (Schlusswort „oder“ vor lit c): Eine der drei genügt.
* Die Anzeige nach Abs 4 ist nach dem Wortlaut nur für lit b und c vorgesehen. Wer nach lit a fachlich befähigt ist, braucht keine
  Anzeige; wer zugleich lit a und b oder c erfüllt, kann sich auf lit a stützen (**Lesart**).
* „im Vorhinein“: Anzeige spätestens am Tag vor der ersten Tätigkeit; am selben Tag `offen`.
* § 21 Abs 5: Maßgeblich ist die zuletzt eingelangte Anzeige; nach dem zweiten Jahrestag ohne Erneuerung darf nach lit b oder c nicht
  weiter tätig sein, wer sie braucht (**Lesart**).
* Der „wesentliche Unterschied“ ist der nicht durch Berufspraxis oder Eignungsprüfung ausgeglichene (Abs 4).
* „gelegentlicher Ausflüge vorübergehend“ ist eine Wertung.
* Ob nach der Anzeige schon vor Ablauf der Monatsfrist für einen Bescheid der Landesregierung (§ 21 Abs 4) tätig sein darf, sagt der
  Wortlaut nicht ausdrücklich; das Modell verlangt keinen Bescheid (**Lesart**).

## Befunde

* **Anzeigepflicht nur für Unionsqualifikationen:** Ein nach §§ 5 bis 7 (mit §§ 10 und 11) befähigter Führer aus einem anderen
  Bundesland braucht nach § 21 Abs 4 keine Anzeige (`lit_a_ohne_anzeige`).
* **Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt):** § 34 Abs 1 nennt Führer nach § 21, nicht ausdrücklich
  Anwärter; § 34 Abs 2 erlaubt Anwärter und Gehilfen nur unter Leitung und Aufsicht.

## Nicht modelliert

* § 21 Abs 4 Sätze 6 und 7 (Eignungsprüfung binnen eines Monats), Abs 9 (Europäischer Berufsausweis).
* § 21 Abs 3 Satz 2 (internationaler Ausweis, nur bei Verordnung), Abs 6 (Verordnungsermächtigung), Abs 7 (Ausweisen; die
  Übertretung steht in `VbgBergfG.Strafen`), Abs 8 (Berufsbezeichnung).
* § 34 Abs 3 (Ausweisen) und Abs 4 (Anzeigepflicht nur bei Verordnung, die nicht gelesen ist).
* Die Verfolgung von Übertretungen (§ 46) steht in `VbgBergfG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 21, 34 Vbg. Bergführergesetz | `ausflug_praxis_grenze`, `anzeige_erneuern_grenze`

namespace AustrianLawLean.VbgBergfG.Ausflugsverkehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2016 geltungsbeginn2020)

/-- Worauf sich die Befähigung nach § 21 Abs 1 stützt. -/
inductive Grundlage where
  /-- lit a: fachlich befähigt nach Abs 3. -/
  | befaehigt (befaehigt : Wertung)
  /-- lit b: niedergelassen in einem Staat mit Reglementierung. -/
  | reglementiert (niedergelassen : Bool) (wesentlicherUnterschied : Wertung)
  /-- lit c: niedergelassen ohne Reglementierung, mit Praxis in Monaten innerhalb der letzten zehn Jahre. -/
  | nichtReglementiert (niedergelassen : Bool) (praxisMonate : Nat) (wesentlicherUnterschied : Wertung)
  deriving DecidableEq

/-- Die Merkmale der Grundlage nach § 21 Abs 1 (ohne die Anzeige). -/
def befaehigung : Grundlage → Wertung
  | .befaehigt w => w
  | .reglementiert n u => if n then u.nicht else .nein
  | .nichtReglementiert n m u => if n && decide (12 ≤ m) then u.nicht else .nein

/-- Braucht die Grundlage die Anzeige nach § 21 Abs 4? Nur lit b und c. -/
def anzeigepflichtig : Grundlage → Bool
  | .befaehigt _ => false
  | _ => true

/-- § 21 Abs 1, 2 und 4: Darf die Person (Führer oder nach Abs 10 Anwärter) am Tag `tag` im Ausflugsverkehr tätig sein?
    `angezeigt`: Tag des Einlangens der zuletzt erstatteten Anzeige. `gelegentlich`: gelegentlicher, vorübergehender Ausflug. -/
def fuehrerDarf (tag : Datum) (g : Grundlage) (gelegentlich : Wertung) (angezeigt : Option Datum) : Option Wertung :=
  ab geltungsbeginn2016 tag <|
    let meldung : Wertung :=
      if !anzeigepflichtig g then .ja
      else match angezeigt with
        | none => .nein
        | some a =>
          if Datum.lt (a.plusJahre 2) tag then .nein
          else if Datum.lt a tag then .ja else if a = tag then .offen else .nein
    ((befaehigung g).und gelegentlich).und meldung

/-- § 21 Abs 1 lit c: ein Jahr Praxis in zehn Jahren, beide Seiten. -/
theorem ausflug_praxis_grenze :
    fuehrerDarf ⟨2026, 7, 2⟩ (.nichtReglementiert true 12 .nein) .ja (some ⟨2026, 7, 1⟩) = some .ja ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.nichtReglementiert true 11 .nein) .ja (some ⟨2026, 7, 1⟩) = some .nein ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .ja) .ja (some ⟨2026, 7, 1⟩) = some .nein ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert false .nein) .ja (some ⟨2026, 7, 1⟩) = some .nein ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .offen) .ja (some ⟨2026, 7, 1⟩) = some .offen ∧
    fuehrerDarf ⟨2016, 5, 12⟩ (.befaehigt .ja) .ja none = none := by decide

/-- § 21 Abs 4 Satz 1: Anzeige im Vorhinein, beide Seiten und keine Anzeige. -/
theorem anzeige_im_vorhinein :
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .nein) .ja (some ⟨2026, 7, 1⟩) = some .ja ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .nein) .ja (some ⟨2026, 7, 2⟩) = some .offen ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .nein) .ja (some ⟨2026, 7, 3⟩) = some .nein ∧
    fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .nein) .ja none = some .nein := by decide

/-- § 21 Abs 1 lit a: Die Anzeige spielt keine Rolle (entfaltet nur die Definition). -/
theorem lit_a_ohne_anzeige (tag : Datum) (w g : Wertung) (a b : Option Datum) :
    fuehrerDarf tag (.befaehigt w) g a = fuehrerDarf tag (.befaehigt w) g b := by
  simp [fuehrerDarf, anzeigepflichtig]

example : fuehrerDarf ⟨2026, 7, 2⟩ (.befaehigt .ja) .ja none = some .ja := by decide

/-- § 21 Abs 5: Muss die Anzeige am Tag `tag` erneuert worden sein? `none` vor dem Einlangen. -/
def anzeigeErneuernNoetig (einlangen tag : Datum) : Option Bool :=
  if Datum.lt tag einlangen then none else
  ab geltungsbeginn2016 tag (Datum.lt (einlangen.plusJahre 2) tag)

/-- § 21 Abs 5: Zwei Jahre ab dem Einlangen; der zweite Jahrestag liegt noch innerhalb (**Lesart**). Ohne Erneuerung darf nach lit b
    nicht weiter tätig sein. -/
theorem anzeige_erneuern_grenze :
    anzeigeErneuernNoetig ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = some false ∧
    anzeigeErneuernNoetig ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = some true ∧
    anzeigeErneuernNoetig ⟨2024, 3, 1⟩ ⟨2024, 2, 1⟩ = none ∧
    fuehrerDarf ⟨2026, 3, 1⟩ (.reglementiert true .nein) .ja (some ⟨2024, 3, 1⟩) = some .ja ∧
    fuehrerDarf ⟨2026, 3, 2⟩ (.reglementiert true .nein) .ja (some ⟨2024, 3, 1⟩) = some .nein := by decide +kernel

/-- § 21 Abs 4: Hat die Landesregierung den wesentlichen Unterschied fristgerecht (ein Monat ab Einlangen der vollständigen Anzeige)
    beim Bergführerverband mit Bescheid festgestellt? -/
def bescheidRechtzeitig (einlangen bescheid : Datum) : Option Wertung :=
  if Datum.lt bescheid einlangen then none else
  ab geltungsbeginn2016 einlangen
    (Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 1) bescheid)

/-- Ein Monat, beide Seiten; ein Ende am Sonntag (2. August 2026) ergibt am Montag `offen`. -/
theorem bescheid_frist :
    bescheidRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 4, 9⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 4, 10⟩ = some .nein ∧
    bescheidRechtzeitig ⟨2026, 7, 2⟩ ⟨2026, 8, 2⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2026, 7, 2⟩ ⟨2026, 8, 3⟩ = some .offen ∧
    bescheidRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 8⟩ = none ∧
    bescheidRechtzeitig ⟨2016, 5, 1⟩ ⟨2016, 5, 20⟩ = none := by decide +kernel

/-- § 34 Abs 1: Eine auswärtige Schule darf tätig sein, wenn die Lehrkräfte nach § 21 oder § 23 Abs 4 berechtigt sind.
    `lehrkraefte`: Antwort je eingesetzter Lehrkraft. Eine leere Liste ist kein Fall (`none`). -/
def schuleDarf (tag : Datum) (lehrkraefte : List Wertung) (gelegentlich : Wertung) : Option Wertung :=
  if lehrkraefte.isEmpty then none else
  ab geltungsbeginn2020 tag <| (lehrkraefte.foldl Wertung.und .ja).und gelegentlich

/-- Eine unberechtigte Lehrkraft genügt für ein Nein. -/
theorem schule_ausflug_faelle :
    schuleDarf ⟨2026, 7, 2⟩ [.ja, .ja] .ja = some .ja ∧
    schuleDarf ⟨2026, 7, 2⟩ [.ja, .nein] .ja = some .nein ∧
    schuleDarf ⟨2026, 7, 2⟩ [.ja, .offen] .ja = some .offen ∧
    schuleDarf ⟨2026, 7, 2⟩ [.ja] .nein = some .nein ∧
    schuleDarf ⟨2026, 7, 2⟩ [] .ja = none ∧
    schuleDarf ⟨2020, 2, 29⟩ [.ja] .ja = none := by decide

/-- § 34 Abs 2: Anwärter und Gehilfen nach § 29 Abs 4 nur unter Leitung und Aufsicht eines Bergführers, Canyoning-Führers oder
    Sportkletterlehrers, entsprechend ihrem Ausbildungsniveau. -/
def gehilfeDarfAusflug (tag : Datum) (anwaerterOderGehilfe unterAufsicht niveauPasst : Bool) : Option Bool :=
  ab geltungsbeginn2020 tag (anwaerterOderGehilfe && unterAufsicht && niveauPasst)

/-- Alle drei Voraussetzungen. -/
theorem gehilfe_ausflug_faelle :
    gehilfeDarfAusflug ⟨2026, 7, 2⟩ true true true = some true ∧
    gehilfeDarfAusflug ⟨2026, 7, 2⟩ false true true = some false ∧
    gehilfeDarfAusflug ⟨2026, 7, 2⟩ true false true = some false ∧
    gehilfeDarfAusflug ⟨2026, 7, 2⟩ true true false = some false := by decide

end AustrianLawLean.VbgBergfG.Ausflugsverkehr
