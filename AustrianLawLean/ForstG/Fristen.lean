import AustrianLawLean.ForstG.Waldbrandkosten
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Forstgesetz 1975: Bannwaldentschädigung, Anzeige und Verjährung bei Luftverunreinigungen (§§ 31, 53 Abs 5, 55)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 31 (`NOR40152122`), seit 21. Juni 2013 (davor `NOR40029322`, seit 1. Juni 2002, mit denselben Abs 1 bis 6, 8 und 11), § 53 (`NOR12132183`), seit 1. Jänner 1988, § 55 (`NOR12132185`), § 57 (`NOR12132187`), seit 1. Jänner 1976.

## Geltungsbeginn

§ 31 gilt in seinen hier gerechneten Absätzen seit 1. Juni 2002; für Entschädigungsbescheide, die früher rechtskräftig wurden, geben
die Fristfunktionen `none` (die Fassung von 1975 ist nicht gelesen). § 55 gilt seit 1. Jänner 1976. Im Frühjahr 2020 waren Verjährungs-, Klage- und Antragsfristen vom 22. März bis 30. April gehemmt
(§ 2 1. COVID-19-JuBG, `Grundlagen.HemmungFruehjahr2020`); das rechnet das Modell für § 31 Abs 8 und § 55. Die Frist des § 53 Abs 5 ist
eine Anzeigefrist gegenüber dem Anlageninhaber, keine Klage- oder Antragsfrist, und wird nicht gehemmt (**Lesart**).

Zitate:
* **§ 31 Abs 1 ForstG:** „Der Waldeigentümer hat, sofern ihm aus der Bannlegung vermögensrechtliche Nachteile erwachsen, Anspruch auf
  Entschädigung.“
* **§ 31 Abs 2 ForstG:** „Die Entschädigung entfällt insoweit, als der Waldeigentümer nach anderen Bestimmungen dieses Bundesgesetzes oder
  nach sonstigen gesetzlichen Vorschriften oder aus einem Privatrechtstitel zur Durchführung oder Duldung von Maßnahmen verpflichtet ist.“
* **§ 31 Abs 3 ForstG:** „so ist auf dessen Verlangen statt auf Entschädigung auf die gänzliche Ablösung des Waldes durch den Begünstigten
  zu erkennen.“
* **§ 31 Abs 4 ForstG:** „Der Gesamtbetrag der Entschädigung oder die erste Rente ist binnen zwei Monaten ab Rechtskraft des
  Entschädigungsbescheides auszuzahlen.“
* **§ 31 Abs 6 ForstG:** „gereicht jedoch die Bannlegung mehreren Begünstigten zum Vorteil, so ist die Entschädigung von diesen im
  Verhältnis des erlangten Vorteiles oder abgewendeten Nachteiles zu tragen.“
* **§ 31 Abs 8 ForstG:** „Innerhalb eines Jahres nach Eintritt der Rechtskraft des Entschädigungsbescheides kann jede der Parteien die
  Festlegung der Entschädigung bei dem nach der örtlichen Lage des Bannwaldes zuständigen Bezirksgericht beantragen.“ „Wurde die
  Entschädigung in Form einer Rente zuerkannt, kann jede der Parteien die Neufestsetzung durch das Bezirksgericht jederzeit beantragen.“
* **§ 53 Abs 5 ForstG:** „Der Geschädigte verliert den Ersatzanspruch, wenn er nicht innerhalb von drei Monaten, nachdem er von dem Schaden
  und der Person des Ersatzpflichtigen Kenntnis erlangt hat, diesem die forstschädliche Luftverunreinigung anzeigt.“ „Der Verlust tritt
  nicht ein, wenn die Anzeige infolge eines vom Geschädigten nicht zu vertretenden Umstandes unterblieben ist oder der Inhaber der Anlage
  innerhalb der bezeichneten Frist auf andere Weise von dem Schaden Kenntnis erlangt hat.“
* **§ 55 Abs 1 ForstG:** „Die in diesem Abschnitt festgesetzten Ersatzansprüche verjähren in drei Jahren von dem Zeitpunkt an, in dem der
  Ersatzberechtigte von dem Schaden und von der Person des Ersatzpflichtigen Kenntnis erlangt hat, ohne Rücksicht auf diese Kenntnis in 30
  Jahren nach Feststellung der Luftverunreinigung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 auf der RIS-Webseite nach der Norm: VwGH zu § 31 ForstG 24 Treffer (die 15 neuesten Rechtssätze gelesen;
keiner zu den Fristen), OGH 0; zu § 55 weder beim VwGH noch beim OGH ein Treffer; zu § 53 Abs 5 und § 57 Abs 3 nicht abgefragt.

* **VwGH 2011/10/0047** (23. 1. 2013, `ECLI:AT:VWGH:2013:2011100047.X02`): Der Verweis des § 31 Abs 4 auf das EisbEG gibt im Verfahren
  über die Entschädigung wegen einer Bannlegung keinen Ersatz von Vertretungs- und Beratungskosten (nicht modelliert).
* **VwGH 94/10/0069** (6. 5. 1996, `ECLI:AT:VWGH:1996:1994100069.X07`): § 31 Abs 2 stellt auf den Zustand des Waldes in dem Zeitpunkt
  ab, in dem die Erforderlichkeit der Maßnahme zu beurteilen ist; die Eingabe `verpflichtetNachAnderem` meint diesen Zeitpunkt.

## Lesarten

* Alle Fristen sind zivilrechtliche Fristen mit einer Handlung: Ein Ende am Samstag, Sonntag oder Feiertag rückt auf den nächsten
  Werktag (§ 903 ABGB, Art 5 EuFrÜb; `Grundlagen.Fristende.Regel.zivilrecht`); beim Karfreitag offen.
* § 55 Abs 2 verweist für die übrigen Fragen auf das ABGB; Hemmung und Unterbrechung nach §§ 1494 bis 1497 ABGB sind die Eingabe
  `gehemmtOderUnterbrochen`, gerechnet wird davon nur die Hemmung 2020.
* Ansprüche nach dem ABGB bleiben neben diesem Unterabschnitt bestehen (§ 56 Abs 1) und sind nicht modelliert.
* Sind die Kenntnis oder die Feststellung der Verunreinigung noch nicht eingetreten, läuft die betreffende Frist nicht.

## Nicht modelliert

Die Höhe der Entschädigung (§ 31 Abs 4 Satz 1, §§ 4 bis 9 EisbEG), Abs 5, 7, 7a, 9 bis 11; die Haftungsvoraussetzungen des § 53 Abs 1 bis
4, die Verursachungsvermutung (§ 54), das Verhältnis zum ABGB (§ 56) und die Zuständigkeit (§ 57). Für Bergbauanlagen gelten die §§ 53
bis 56 nicht (§ 57 Abs 3); das Modell verlangt dafür die Eingabe `bergbauanlage`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 53 Abs 5 und 55 ForstG (Fristen der Bannwaldentschädigung, Anzeige und Verjährung bei Luftverunreinigungen) | `verjaehrt_nach_dreissig`, `dreissig_mit_hemmung_2020`, `anzeige_frist_verloren`

namespace AustrianLawLean.ForstG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Fristende einer zivilrechtlichen Frist mit einer Handlung (`Regel.zivilrecht`, Art 5 EuFrÜb: Samstag, Sonntag und Feiertag rücken
    auf den nächsten Werktag). Fristenden vor 2000 rechnet der Kalender nicht: innerhalb eines Monats danach `offen`. -/
def rechtzeitig (rechnerisch tag : Datum) : Wertung :=
  if Datum.le tag rechnerisch then .ja
  else if Datum.le (Datum.plusMonate rechnerisch 1) tag then .nein
  else if rechnerisch.jahr < 2000 then .offen
  else (Regel.zivilrecht.ende (argKalender .offen) rechnerisch.toTag).rechtzeitig tag.toTag

/-- § 31 Abs 4, 6 und 8 mit denselben Fristen: erster Tag. -/
def inKraft : Datum := ⟨2002, 6, 1⟩

/-! @nicht-modelliert 10010371/p31/abs5: Entschädigung der Nutzungsberechtigten nach denselben Grundsätzen. -/

/-! @nicht-modelliert 10010371/p31/abs7: Festsetzung durch Bescheid der Behörde auf Antrag. -/

/-! @nicht-modelliert 10010371/p31/abs7a: Neufestsetzung nach einem Auftrag nach § 28 Abs 4. -/

/-! @nicht-modelliert 10010371/p31/abs9: Zurückziehung des Antrags nur mit Zustimmung des Gegners. -/

/-! @nicht-modelliert 10010371/p31/abs10: Verfahrensrecht nach § 24 Abs 1 EisbEG. -/

/-! @nicht-modelliert 10010371/p31/abs11: Festsetzung der Kosten im Streitfall. -/

/-! @nicht-modelliert 10010371/p53/abs1: Haftungsvoraussetzungen; das Modell setzt einen Anspruch voraus. -/

/-! @nicht-modelliert 10010371/p53/abs2: Anteilige Haftung mehrerer Anlagen. -/

/-! @nicht-modelliert 10010371/p53/abs3: Mitverschulden nach § 1304 ABGB. -/

/-! @nicht-modelliert 10010371/p53/abs4: Haftungsausschluss bei unabwendbarem Ereignis. -/

/-! @nicht-modelliert 10010371/p55/abs2: Verweis auf das ABGB; Hemmung und Unterbrechung sind nicht eingerechnet. -/

/-! @nicht-modelliert 10010371/p57/abs1: Ordentlicher Rechtsweg. -/

/-! @nicht-modelliert 10010371/p57/abs2: Gerichtsstand. -/

/-! @nicht-modelliert 10010371/p31/abs4/satz1: Die Höhe der Entschädigung richtet sich nach den §§ 4 bis 9 Abs 1 des
    Eisenbahnteignungsgesetzes 1954 dem Sinne nach; das ist eine Bewertung im Einzelfall. -/

/-! ## Die Entschädigung für die Bannlegung (§ 31) -/

/-- § 31 Abs 1 und 2: Besteht Anspruch? Nachteile aus der Bannlegung und keine anderweitige Verpflichtung zur Maßnahme.
    `verpflichtetNachAnderem = ja` heißt: Die Verpflichtung deckt die Maßnahme ganz. Deckt sie nur einen Teil, entfällt die
    Entschädigung nur insoweit (nicht gerechnet; Eingabe `offen`).
    @key 10010371/p31/abs1
    @key 10010371/p31/abs2 -/
def anspruch (nachteil verpflichtetNachAnderem : Wertung) : Wertung :=
  Wertung.und nachteil (Wertung.nicht verpflichtetNachAnderem)

/-- § 31 Abs 3: Ist statt der Entschädigung die gänzliche Ablösung zuzusprechen? Nur auf Verlangen des Waldeigentümers, wenn die Bannlegung
    bleibend ist und eine ordnungsgemäße Nutzung dauernd ausgeschlossen erscheint.
    @key 10010371/p31/abs3 -/
def abloesung (verlangt bleibend nutzungDauerndAusgeschlossen : Wertung) : Wertung :=
  Wertung.und verlangt (Wertung.und bleibend nutzungDauerndAusgeschlossen)

/-- § 31 Abs 6: Anteil eines Begünstigten an der Entschädigung nach dem Verhältnis seines Vorteils (Cent). `none`, wenn sich der Anteil
    nicht in ganzen Cent ausgeht (keine Rundungsregel) oder kein Vorteil bewertet ist. `summeVorteile` zählt auch den Vorteil des
    Waldeigentümers selbst mit (Abs 6 Satz 2).
    @key 10010371/p31/abs6 -/
def anteil (entschaedigungCent vorteil summeVorteile : Nat) : Option Nat :=
  if summeVorteile = 0 ∨ summeVorteile < vorteil then none
  else if (entschaedigungCent * vorteil) % summeVorteile = 0 then some (entschaedigungCent * vorteil / summeVorteile) else none

/-- § 31 Abs 4 Satz 2: Ist die Auszahlung am Tag `zahlung` rechtzeitig (Gesamtbetrag oder erste Rente)? `none` vor dem 1. Juni 2002.
    Vorausgesetzt ist, dass der Bescheid gilt: Ein Antrag an das Bezirksgericht setzt ihn außer Kraft (Abs 8 Satz 2), dann gibt es
    diese Zahlungsfrist nicht.
    @key 10010371/p31/abs4/satz2
    @nicht-modelliert 10010371/p31/abs4/satz3: Vorauszahlung auf Verlangen, ohne Höhe und Frist
    @nicht-modelliert 10010371/p31/abs8/satz2: Außerkrafttreten des Bescheids durch den Antrag, als Annahme bei der Auszahlung -/
def auszahlungRechtzeitig (rechtskraft zahlung : Datum) : Option Wertung :=
  if Datum.lt rechtskraft inKraft then none else some (rechtzeitig (Datum.plusMonate rechtskraft 2) zahlung)

/-- § 31 Abs 8 Satz 1: Ist der Antrag an das Bezirksgericht am Tag `antrag` rechtzeitig? Ein Jahr ab Rechtskraft, im Frühjahr 2020 gehemmt.
    `none` vor dem 1. Juni 2002.
    @key 10010371/p31/abs8/satz1 -/
def antragGerichtRechtzeitig (rechtskraft antrag : Datum) : Option Wertung :=
  if Datum.lt rechtskraft inKraft then none
  else some (HemmungFruehjahr2020.beideEnden
    (HemmungFruehjahr2020.endenMonate (argKalender) rechtskraft (fun d => Datum.plusJahre d 1))
    (fun e => rechtzeitig e antrag))

/-- § 31 Abs 8 Satz 3: Neufestsetzung durch das Gericht: bei einer Rente jederzeit, sonst nur im Jahr nach Satz 1.
    @key 10010371/p31/abs8/satz3 -/
def neufestsetzungRente (rente : Bool) (rechtskraft antrag : Datum) : Option Wertung :=
  if rente then (if Datum.lt rechtskraft inKraft then none else some .ja) else antragGerichtRechtzeitig rechtskraft antrag

/-! ## Anzeige und Verjährung bei forstschädlichen Luftverunreinigungen (§§ 53 Abs 5 und 55) -/

/-- Die Tatsachen zur Anzeige nach § 53 Abs 5. -/
structure Anzeige where
  /-- Tag, an dem der Geschädigte Schaden und Ersatzpflichtigen kannte. -/
  kenntnis : Datum
  /-- Tag der Anzeige beim Anlageninhaber, falls erfolgt. -/
  anzeige : Option Datum
  /-- Unterblieb die Anzeige ohne Verschulden des Geschädigten? -/
  ohneVerschulden : Wertung := .offen
  /-- Hat der Anlageninhaber in der Frist auf andere Weise vom Schaden erfahren? -/
  anderweitigeKenntnis : Wertung := .offen

/-- § 53 Abs 5: Ist der Ersatzanspruch am Tag `heute` noch erhalten? Ja bei rechtzeitiger Anzeige, ja solange die drei Monate ohne Anzeige
    noch laufen, und ja, wenn eine der Ausnahmen gilt.
    @key 10010371/p53/abs5 -/
def anspruchErhalten (a : Anzeige) (heute : Datum) : Wertung :=
  let fristEnde := Datum.plusMonate a.kenntnis 3
  let gewahrt := match a.anzeige with
    | some t => rechtzeitig fristEnde t
    | none => rechtzeitig fristEnde heute
  Wertung.oder gewahrt (Wertung.oder a.ohneVerschulden a.anderweitigeKenntnis)

/-- § 55 Abs 1: Ist die Klage am Tag `klage` noch nicht verjährt (`ja`)? Drei Jahre ab Kenntnis und jedenfalls 30 Jahre ab Feststellung der
    Luftverunreinigung; `none` eines Datums heißt „noch nicht eingetreten“. `gehemmtOderUnterbrochen`: Liegt eine weitere Hemmung oder
    Unterbrechung nach dem ABGB vor (§ 55 Abs 2)? Wäre die Klage sonst verjährt und ist das nicht ausgeschlossen, ist offen.
    @key 10010371/p55/abs1 -/
def unverjaehrt (kenntnis feststellung : Option Datum) (klage : Datum) (gehemmtOderUnterbrochen : Wertung := .offen) : Wertung :=
  let drei := match kenntnis with
    | some k => HemmungFruehjahr2020.beideEnden
        (HemmungFruehjahr2020.endenMonate (argKalender) k (fun d => Datum.plusJahre d 3))
        (fun e => rechtzeitig e klage)
    | none => Wertung.ja
  let dreissig := match feststellung with
    | some f => HemmungFruehjahr2020.beideEnden
        (HemmungFruehjahr2020.endenMonate (argKalender) f (fun d => Datum.plusJahre d 30))
        (fun e => rechtzeitig e klage)
    | none => Wertung.ja
  match Wertung.und drei dreissig, gehemmtOderUnterbrochen with
  | .ja, _ => .ja
  | x, .nein => x
  | _, _ => .offen

/-- §§ 53 Abs 5, 55, 57 Abs 3 zusammen: Steht dem Anspruch nach diesem Unterabschnitt am Tag der Klage weder die unterlassene Anzeige noch
    die Verjährung entgegen? Die Haftungsvoraussetzungen (§ 53 Abs 1 bis 4) sind nicht geprüft. Für Bergbauanlagen gelten die §§ 53 bis
    56 nicht (`none`).
    @key 10010371/p57/abs3 -/
def nichtVerlorenUndUnverjaehrt (bergbauanlage : Bool) (a : Anzeige) (feststellung : Option Datum) (klage : Datum)
    (gehemmtOderUnterbrochen : Wertung := .offen) : Option Wertung :=
  if bergbauanlage then none
  else some (Wertung.und (anspruchErhalten a klage) (unverjaehrt (some a.kenntnis) feststellung klage gehemmtOderUnterbrochen))

/-! ## Sätze -/

/-- Deckt eine andere Verpflichtung die Maßnahme ganz, gibt es keine Entschädigung, auch bei Nachteilen. -/
theorem verpflichtet_keine_entschaedigung (n : Wertung) : anspruch n .ja = .nein := by cases n <;> rfl

/-- Ohne Verlangen des Waldeigentümers wird nie abgelöst. -/
theorem ohne_verlangen_keine_abloesung (b n : Wertung) : abloesung .nein b n = .nein := by cases b <;> cases n <;> rfl

/-- Ein Anteil geht nie über die Entschädigung hinaus. -/
theorem anteil_le (e v s c : Nat) (h : anteil e v s = some c) : c ≤ e := by
  unfold anteil at h
  split at h
  · cases h
  · rename_i hn
    split at h
    · cases h
      have hv : v ≤ s := by omega
      have hs : 0 < s := by omega
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm e v]; exact Nat.mul_le_mul_right e hv)
    · cases h

/-- Ohne Kenntnis und ohne Feststellung läuft keine der beiden Fristen. -/
theorem unverjaehrt_ohne_beginn (klage : Datum) : unverjaehrt none none klage = .ja := rfl

/-- Die 30 Jahre ab Feststellung gelten auch, wenn der Schaden erst spät bekannt wird: Ein Anspruch aus einer am 3. Jänner 2022
    festgestellten Verunreinigung ist bis 3. Jänner 2052 unverjährt und ab dem 4. Jänner 2052 verjährt. -/
theorem verjaehrt_nach_dreissig :
    unverjaehrt (some ⟨2050, 1, 10⟩) (some ⟨2022, 1, 3⟩) ⟨2052, 1, 3⟩ .nein = .ja ∧
      unverjaehrt (some ⟨2050, 1, 10⟩) (some ⟨2022, 1, 3⟩) ⟨2052, 1, 4⟩ .nein = .nein := by decide +kernel

/-- Läuft die 30-Jahres-Frist über das Frühjahr 2020, verlängert die Hemmung von 40 Tagen sie: aus dem 2. Jänner 2030 wird der
    11. Februar 2030. -/
theorem dreissig_mit_hemmung_2020 :
    unverjaehrt (some ⟨2029, 1, 10⟩) (some ⟨2000, 1, 2⟩) ⟨2030, 2, 11⟩ .nein = .ja ∧
      unverjaehrt (some ⟨2029, 1, 10⟩) (some ⟨2000, 1, 2⟩) ⟨2030, 2, 12⟩ .nein = .nein := by decide +kernel

/-- Beispiel: Anzeige einen Tag nach Ablauf der drei Monate, ohne Ausnahme. -/
def beispielSpaet : Anzeige :=
  { kenntnis := ⟨2026, 3, 10⟩, anzeige := some ⟨2026, 6, 11⟩, ohneVerschulden := .nein, anderweitigeKenntnis := .nein }

/-- Beispiel: Anzeige am letzten Tag der drei Monate. -/
def beispielRechtzeitig : Anzeige :=
  { kenntnis := ⟨2026, 3, 10⟩, anzeige := some ⟨2026, 6, 10⟩, ohneVerschulden := .nein, anderweitigeKenntnis := .nein }

/-- Ohne Anzeige in drei Monaten und ohne Ausnahme ist der Anspruch verloren, auch wenn er noch nicht verjährt wäre. -/
theorem anzeige_frist_verloren :
    nichtVerlorenUndUnverjaehrt false beispielSpaet none ⟨2027, 1, 4⟩ .nein = some .nein ∧
      nichtVerlorenUndUnverjaehrt false beispielRechtzeitig none ⟨2027, 1, 4⟩ .nein = some .ja := by decide +kernel

/-- Hat der Inhaber der Anlage anderweitig in der Frist vom Schaden erfahren, schadet das Unterbleiben der Anzeige nicht. -/
theorem anderweitige_kenntnis_erhaelt (a : Anzeige) (heute : Datum) (h : a.anderweitigeKenntnis = .ja) :
    anspruchErhalten a heute = .ja := by
  unfold anspruchErhalten
  simp only [h]
  have : ∀ w : Wertung, Wertung.oder w .ja = .ja := by intro w; cases w <;> rfl
  simp only [this]

/-- Zwei Monate ab Rechtskraft für die Auszahlung, ein Jahr für das Bezirksgericht. -/
example : auszahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = some .ja ∧
    auszahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 12⟩ = some .nein := by decide +kernel
example : antragGerichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    antragGerichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = some .nein := by decide +kernel
/-- Rechtskraft am 1. Oktober 2019: Die Hemmung vom 22. März bis 30. April verlängert das Jahr. -/
example : antragGerichtRechtzeitig ⟨2019, 10, 1⟩ ⟨2020, 11, 10⟩ = some .ja ∧
    antragGerichtRechtzeitig ⟨2019, 10, 1⟩ ⟨2020, 11, 11⟩ = some .nein := by decide +kernel
example : antragGerichtRechtzeitig ⟨2002, 5, 31⟩ ⟨2002, 7, 1⟩ = none := by decide +kernel
example : neufestsetzungRente true ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    neufestsetzungRente false ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ = some .nein := by decide +kernel
example : anteil 100000 1 4 = some 25000 ∧ anteil 100 1 3 = none := by decide
example : anspruch .ja .nein = .ja ∧ abloesung .ja .ja .ja = .ja := by decide
example : nichtVerlorenUndUnverjaehrt true beispielSpaet none ⟨2027, 1, 4⟩ = none := rfl

end AustrianLawLean.ForstG.Fristen
