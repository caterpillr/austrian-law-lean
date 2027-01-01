import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Herabsetzung der Wochendienstzeit, Pflege-, Wiedereingliederungs- und Teilpensionsteilzeit (§§ 50a bis 50g BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 50a (`NOR40042881`), § 50b (`NOR40250342`), § 50c (`NOR40274168`), § 50d (`NOR40159591`), § 50e (`NOR40250343`),
§ 50f (`NOR40211983`), § 50g (`NOR40274170`).
Die Voraussetzungen der Pflegeteilzeit stehen in § 75c BDG (anderes Paket, hier Eingabe).

Geltung: Text, wie er am 1. Jänner 2027 gilt (§ 50c und § 50g seit 1. Jänner 2026). Personenkreis: Beamtinnen und Beamte des Bundes;
für Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter gilt diese Regel nicht.
Ausnahme von § 50c Abs 3 für den Exekutivdienst mit Nebenbeschäftigung (§ 145e): `BDG.ExekutivMilitaer`, nicht hier gerechnet.

Zitate:
* **§ 50a Abs 2 BDG:** „Das Ausmaß der Herabsetzung ist so festzulegen, daß die verbleibende regelmäßige Wochendienstzeit ein
  ganzzahliges Stundenausmaß umfaßt. Das Ausmaß darf nicht weniger als 20 und nicht mehr als 39 Stunden betragen.“
* **§ 50b Abs 4 BDG:** „Der Beamte hat den Antrag auf Herabsetzung der regelmäßigen Wochendienstzeit spätestens zwei Monate vor dem
  gewollten Wirksamkeitsbeginn zu stellen.“
* **§ 50f Abs 4 BDG:** „Während einer Wiedereingliederungsteilzeit ist die Anordnung von Mehrdienstleistungen unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (VwGH, Rechtssätze): `ris.py judikatur "BDG 1979 §50b" --gericht Vwgh` (15 Treffer, die ersten zehn nach Norm gesehen, Text
nicht gelesen). Zu den übrigen Paragrafen wurde nicht abgefragt.

## Spannungen

### § 50e Abs 1 BDG: Pflege unter gänzlicher Beanspruchung und Teilzeit
**Art:** Wortlaut
**Wortlaut:** § 50e verweist auf die Voraussetzungen nach § 75c Abs 1 Z 2, und diese verlangen ‚gänzliche Beanspruchung der
Arbeitskraft‘ durch die Pflege; wer in Pflegeteilzeit arbeitet, ist nicht gänzlich beansprucht. **Rechtsprechung:** nicht
abgefragt. **Modell:** verlangt die Pflegesituation als Feststellung des Aufrufers, ohne über die Beanspruchung zu entscheiden.

## Befunde

* **Mindestens 20 Stunden:** Die Herabsetzung auf Antrag oder zur Kinderbetreuung lässt 20 bis 39 ganze Stunden; darunter geht es zur
  Kinderbetreuung nur während des Anspruchs auf Kinderbetreuungsgeld (`bdg_unter_halbe_zeit_nur_mit_kbg`).
* **Wiedereingliederung ohne Mehrdienst:** Während der Wiedereingliederungsteilzeit ist Mehrdienst ausnahmslos unzulässig
  (`bdg_wiedereingliederung_nie_mehrdienst`).

## Annahmen

* Die Vollendung des achten Lebensjahres wird mit Ablauf des Tags vor dem achten Geburtstag angenommen (vgl. `Grundlagen.Lebensalter`).
* „Spätestens zwei Monate vor“ dem Wirksamkeitsbeginn: Antragstag höchstens gleich dem Beginn minus zwei Monate
  (rechnerisch: Antragstag plus zwei Monate nicht nach dem Beginn). Die Folge eines verspäteten Antrags sagt der Text nicht.
* Dauer in Monaten; „für die Dauer eines Jahres oder eines Vielfachen eines Jahres“ heißt ein positives Vielfaches von zwölf.
* Die wichtigen dienstlichen Interessen und die Verwendbarkeit auf einem Arbeitsplatz sind Wertungen.

## Nicht modelliert

* Die Anspruchsvoraussetzungen der §§ 15b, 15c und 236d (Eingabe; gerechnet in `BDG.Ruhestand` für § 15b und § 15c).
* Besoldung und Pension der Teilzeit.

@nicht-modelliert p50e/abs1/satz2: Form der Ablehnung (schriftliche Begründung) ohne eigene Rechnung
@nicht-modelliert p50f/abs5: die Zweckmäßigkeit ist eine Wertung im Einzelfall; ihr Wegfall ist die einzige Voraussetzung der vorzeitigen Rückkehr
@nicht-modelliert p50g/abs2/satz2: die Ruhestandsversetzung während der Herabsetzung folgt den bei ihrem Beginn möglichen Arten und Voraussetzungen (§§ 14 ff, anderes Paket)
@nicht-modelliert p50g/abs2/satz3: die Ruhestandsversetzung während der Herabsetzung folgt den bei ihrem Beginn möglichen Arten und Voraussetzungen (§§ 14 ff, anderes Paket)
@nicht-modelliert p50g/abs2/satz4: die Versetzung bei Dienstunfähigkeit bleibt nach § 14 möglich (anderes Paket)
@nicht-modelliert p50g/abs4/satz1: mit dem Beginn enden andere Herabsetzungen und eine Änderung des Ausmaßes ist ausgeschlossen; keine Rechnung
@nicht-modelliert p50g/abs4/satz2: mit dem Beginn enden andere Herabsetzungen und eine Änderung des Ausmaßes ist ausgeschlossen; keine Rechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50a bis 50g BDG (Herabsetzung, Kinderbetreuung, Pflege, Wiedereingliederung, Teilpension) | `bdg_unter_halbe_zeit_nur_mit_kbg`, `bdg_wiedereingliederung_nie_mehrdienst`, `bdg_pflegeteilzeit_hoechstens_drei_monate`

namespace AustrianLawLean.BDG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis eines Antrags auf Herabsetzung. -/
inductive Antragsfolge where
  /-- Anspruch: die Herabsetzung ist zu gewähren. -/
  | anspruch
  /-- Möglich („kann“); ob gewährt wird, ist Ermessen. -/
  | moeglich
  /-- Nach dieser Bestimmung nicht zulässig. -/
  | ausgeschlossen
  /-- Der Text entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 50a Abs 4: Gründe, aus denen nicht herabgesetzt werden darf. -/
structure Verbote where
  /-- Z 1: Arbeitsplatz an einer im Ausland gelegenen Dienststelle des Bundes. -/
  auslandsdienststelle : Bool
  /-- Z 2: Entsendung nach § 1 KSE-BVG oder deren unmittelbare Vorbereitung. -/
  kseEntsendung : Bool
  /-- Z 3 (übrige Fälle): aus wichtigen dienstlichen Gründen auf keinem zumindest entsprechenden Arbeitsplatz verwendbar. -/
  nichtVerwendbar : Bool

/-- Greift ein Verbot nach § 50a Abs 4? @key p50a/abs4/satz1 @key p50a/abs4/z1 @key p50a/abs4/z2 @key p50a/abs4/z3 -/
def verboten (v : Verbote) : Bool := v.auslandsdienststelle || v.kseEntsendung || v.nichtVerwendbar

/-- Kein Verbot. -/
def keinVerbot : Verbote := { auslandsdienststelle := false, kseEntsendung := false, nichtVerwendbar := false }

/-- Ein Maß ist zulässig, wenn die verbleibende Wochendienstzeit in ganzen Stunden 20 bis 39 beträgt (§ 50a Abs 2).
    @key p50a/abs2/satz1 @key p50a/abs2/satz2 -/
def massZulaessig (stunden : Nat) : Bool := decide (20 ≤ stunden) && decide (stunden ≤ 39)

/-- Dauer: ein Jahr oder ein Vielfaches davon (Monate). @key p50a/abs3/satz1 -/
def dauerVielfachesJahr (monate : Nat) : Bool := decide (0 < monate) && decide (monate % 12 = 0)

/-- § 50a Abs 1 bis 4: Antrag auf Herabsetzung ohne besonderen Grund. `interessenEntgegen`: der Verwendung im verlangten Ausmaß
    stehen wichtige dienstliche Interessen entgegen.
    @key p50a/abs1 -/
def herabsetzungAufAntrag (antrag : Bool) (interessenEntgegen : Wertung) (stunden monate : Nat) (v : Verbote) : Antragsfolge :=
  if !antrag || verboten v || !massZulaessig stunden || !dauerVielfachesJahr monate then .ausgeschlossen
  else match interessenEntgegen with
    | .ja => .ausgeschlossen
    | .nein => .moeglich
    | .offen => .offen

/-- § 50a Abs 3 Satz 2 und 3: Über zehn Jahre insgesamt (auch aus früheren Dienstverhältnissen) bleibt das zuletzt gewährte Maß dauernd wirksam.
    @key p50a/abs3/satz2 @key p50a/abs3/satz3 -/
def dauerhaftWirksam (monateInsgesamt : Nat) : Bool := decide (120 < monateInsgesamt)

example : herabsetzungAufAntrag true .nein 20 12 keinVerbot = .moeglich ∧ herabsetzungAufAntrag true .nein 19 12 keinVerbot = .ausgeschlossen ∧
    herabsetzungAufAntrag true .nein 39 24 keinVerbot = .moeglich ∧ herabsetzungAufAntrag true .nein 40 24 keinVerbot = .ausgeschlossen ∧
    herabsetzungAufAntrag true .nein 30 18 keinVerbot = .ausgeschlossen ∧ herabsetzungAufAntrag true .nein 30 0 keinVerbot = .ausgeschlossen ∧
    herabsetzungAufAntrag false .nein 30 12 keinVerbot = .ausgeschlossen ∧ herabsetzungAufAntrag true .ja 30 12 keinVerbot = .ausgeschlossen ∧
    herabsetzungAufAntrag true .offen 30 12 keinVerbot = .offen ∧
    herabsetzungAufAntrag true .nein 30 12 { keinVerbot with auslandsdienststelle := true } = .ausgeschlossen ∧
    herabsetzungAufAntrag true .nein 30 12 { keinVerbot with kseEntsendung := true } = .ausgeschlossen ∧
    herabsetzungAufAntrag true .nein 30 12 { keinVerbot with nichtVerwendbar := true } = .ausgeschlossen ∧
    dauerhaftWirksam 120 = false ∧ dauerhaftWirksam 121 = true := by
  decide

/-! ## Kinderbetreuung (§ 50b)

@nicht-modelliert p50b/abs1/s1/satz2: Verweis auf § 50a Abs 2 und 4 (Maß und Verbote), gerechnet in `kinderherabsetzung`
-/

/-- Art des Kindes (§ 50b Abs 1). -/
inductive Kindart where
  /-- Eigenes Kind (Z 1). -/
  | eigen
  /-- Wahl- oder Pflegekind (Z 2). -/
  | wahlOderPflege
  /-- Sonstiges Kind, für dessen Unterhalt der Beamte und (oder) der Ehegatte überwiegend aufkommen (Z 3; eingetragene Partner sinngemäß, § 1a). -/
  | sonstigesMitUnterhalt
  /-- Sonstiges Kind ohne überwiegenden Unterhalt: nicht erfasst. -/
  | sonstigesOhneUnterhalt
  deriving DecidableEq, Repr

/-- Angaben zum Antrag auf Herabsetzung zur Kinderbetreuung. -/
structure Kinderantrag where
  /-- Art des Kindes. -/
  kind : Kindart
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Das Kind gehört dem Haushalt an (bei behinderten Kindern: lebt im gemeinsamen Haushalt; Heilbehandlung außerhalb unterbricht nicht). -/
  imHaushalt : Bool
  /-- Der Beamte will das Kind überwiegend selbst betreuen. -/
  willSelbstBetreuen : Bool
  /-- Behindertes Kind mit erhöhter Familienbeihilfe zur Pflege oder Betreuung (Abs 6). -/
  behindertErhoehteBeihilfe : Bool
  /-- Anspruch auf Kinderbetreuungsgeld während der beantragten Dauer (Abs 5). -/
  kbgAnspruch : Bool
  /-- Beantragte Wochendienstzeit in Stunden. -/
  stunden : Nat
  /-- Antragstag. -/
  antrag : Datum
  /-- Gewollter Wirksamkeitsbeginn. -/
  beginn : Datum
  /-- Beantragt für ein Jahr, ein Vielfaches davon oder bis zur Vollendung des achten Lebensjahres (Abs 2 Satz 1). -/
  dauerNachAbs2 : Bool

/-- Der letzte Tag vor dem achten Geburtstag (Vollendung des achten Lebensjahres). @key p50b/abs2/satz1 @key p50b/abs2/satz2 -/
def endeAchtesLebensjahr (geburt : Datum) : Datum := (Datum.geburtstag geburt 8).vortag

/-- § 50b Abs 4: Antrag spätestens zwei Monate vor dem gewollten Beginn. @key p50b/abs4 -/
def antragRechtzeitig (antrag beginn : Datum) : Bool := (antrag.plusMonate 2).le beginn

/-- § 50b: Anspruch auf Herabsetzung zur Betreuung eines Kindes. Behindertes Kind mit erhöhter Familienbeihilfe: auch über das achte
    Lebensjahr hinaus, Abs 2 und 3 treten zurück (hier: gemeinsamer Haushalt). Unter 20 Stunden nur mit Anspruch auf
    Kinderbetreuungsgeld (Abs 5), dann für die beantragte Dauer. Sonst ist eine andere Dauer als nach Abs 2 nicht vorgesehen; wieweit Abs 6 beim
    behinderten Kind auch davon abweicht, ist offen. Ein verspäteter Antrag lässt die Folge offen.
    @key p50b/abs1/satz1 @key p50b/abs1/z1 @key p50b/abs1/z2 @key p50b/abs1/z3 @key p50b/abs1/s1/satz1 @key p50b/abs3/satz1
    @key p50b/abs3/z1 @key p50b/abs3/z2 @key p50b/abs5 @key p50b/abs6/satz1 @key p50b/abs6/satz2 -/
def kinderherabsetzung (k : Kinderantrag) (v : Verbote) : Antragsfolge :=
  if verboten v || k.kind = .sonstigesOhneUnterhalt then .ausgeschlossen
  else if !k.imHaushalt then .ausgeschlossen
  else if !k.behindertErhoehteBeihilfe && (!k.willSelbstBetreuen || !k.beginn.le (endeAchtesLebensjahr k.geburt)) then .ausgeschlossen
  else if !(massZulaessig k.stunden || (k.kbgAnspruch && decide (k.stunden < 20))) then .ausgeschlossen
  else if !k.dauerNachAbs2 && !(k.kbgAnspruch && decide (k.stunden < 20)) then (if k.behindertErhoehteBeihilfe then .offen else .ausgeschlossen)
  else if !antragRechtzeitig k.antrag k.beginn then .offen
  else .anspruch

/-- Muster: eigenes Kind, geboren am 10. März 2022, Beginn 1. März 2027, Antrag am 1. Jänner 2027, 20 Stunden. -/
def kinderMuster : Kinderantrag :=
  { kind := .eigen, geburt := ⟨2022, 3, 10⟩, imHaushalt := true, willSelbstBetreuen := true, behindertErhoehteBeihilfe := false,
    kbgAnspruch := false, stunden := 20, antrag := ⟨2027, 1, 1⟩, beginn := ⟨2027, 3, 1⟩, dauerNachAbs2 := true }

/-- Befund: Unter 20 Stunden geht es nur während des Anspruchs auf Kinderbetreuungsgeld. -/
theorem bdg_unter_halbe_zeit_nur_mit_kbg : kinderherabsetzung { kinderMuster with stunden := 19 } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with stunden := 19, kbgAnspruch := true } keinVerbot = .anspruch := by
  decide +kernel

example : endeAchtesLebensjahr ⟨2022, 3, 10⟩ = ⟨2030, 3, 9⟩ ∧ antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    antragRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ = false := by
  decide +kernel

example : kinderherabsetzung kinderMuster keinVerbot = .anspruch ∧
    kinderherabsetzung { kinderMuster with kind := .sonstigesMitUnterhalt } keinVerbot = .anspruch ∧
    kinderherabsetzung { kinderMuster with kind := .wahlOderPflege } keinVerbot = .anspruch ∧
    kinderherabsetzung { kinderMuster with kind := .sonstigesOhneUnterhalt } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with imHaushalt := false } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with willSelbstBetreuen := false } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with antrag := ⟨2027, 1, 2⟩ } keinVerbot = .offen ∧
    kinderherabsetzung { kinderMuster with beginn := ⟨2030, 3, 9⟩ } keinVerbot = .anspruch ∧
    kinderherabsetzung { kinderMuster with beginn := ⟨2030, 3, 10⟩ } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with beginn := ⟨2032, 3, 10⟩, behindertErhoehteBeihilfe := true, willSelbstBetreuen := false }
      keinVerbot = .anspruch ∧
    kinderherabsetzung { kinderMuster with beginn := ⟨2032, 3, 10⟩, behindertErhoehteBeihilfe := true, imHaushalt := false }
      keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with stunden := 40 } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with dauerNachAbs2 := false } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with dauerNachAbs2 := false, kbgAnspruch := true } keinVerbot = .ausgeschlossen ∧
    kinderherabsetzung { kinderMuster with dauerNachAbs2 := false, kbgAnspruch := true, stunden := 19 } keinVerbot = .anspruch ∧
    kinderherabsetzung { kinderMuster with dauerNachAbs2 := false, behindertErhoehteBeihilfe := true } keinVerbot = .offen ∧
    kinderherabsetzung kinderMuster { keinVerbot with nichtVerwendbar := true } = .ausgeschlossen := by
  decide +kernel

/-! ## Während der Herabsetzung (§§ 50c, 50d)

@nicht-modelliert p50c/abs1: Rücksichtnahme bei der Einteilung auf die persönlichen Verhältnisse, soweit wichtige Interessen nicht entgegenstehen; ohne Zahl oder Rechtsfolge
-/

/-- Grundlage der Herabsetzung. -/
inductive Grundlage where
  /-- § 50a. -/
  | p50a
  /-- § 50b. -/
  | p50b
  /-- § 50e (Pflegeteilzeit). -/
  | p50e
  /-- § 50f (Wiedereingliederung). -/
  | p50f
  /-- § 50g (Teilpension). -/
  | p50g
  deriving DecidableEq, Repr

/-- § 50c Abs 3 und § 50f Abs 4: Darf über die herabgesetzte Dienstzeit hinaus Dienst angeordnet werden? Bei §§ 50a, 50b, 50e, 50g nur zur
    unverzüglich notwendigen Schadensvermeidung und wenn kein Bediensteter mit voller Dienstzeit verfügbar ist; bei § 50f nie. Der Fall des
    Abs 2 (Aufrunden auf ganze Stunden) ist davon ausgenommen.
    @key p50c/abs3 @key p50f/abs4 -/
def mehrdienstZulaessig (g : Grundlage) (unverzueglichNotwendig vollzeitkraftVerfuegbar : Bool) : Bool :=
  match g with
  | .p50f => false
  | _ => unverzueglichNotwendig && !vollzeitkraftVerfuegbar

/-- Befund: Während der Wiedereingliederungsteilzeit gibt es keinen Mehrdienst. -/
theorem bdg_wiedereingliederung_nie_mehrdienst (a b : Bool) : mehrdienstZulaessig .p50f a b = false := rfl

/-- § 50c Abs 2: Lässt sich ein ganzzahliges Maß nicht einhalten, ist so weit zu überschreiten, dass es nicht unterschritten wird (Minuten).
    @key p50c/abs2 -/
def aufgerundetesMass (planMinuten sollMinuten : Nat) : Nat := max planMinuten sollMinuten

example : mehrdienstZulaessig .p50a true false = true ∧ mehrdienstZulaessig .p50b true true = false ∧
    mehrdienstZulaessig .p50g false false = false ∧ mehrdienstZulaessig .p50e true false = true ∧
    aufgerundetesMass 1190 1200 = 1200 ∧ aufgerundetesMass 1210 1200 = 1210 := by
  decide

/-- § 50d Abs 1: Änderung oder vorzeitige Beendigung auf Antrag, nur bei §§ 50a oder 50b und ohne entgegenstehende wichtige Interessen.
    @key p50d/abs1 -/
def aenderungAufAntrag (g : Grundlage) (antrag : Bool) (interessenEntgegen : Wertung) : Antragsfolge :=
  if !antrag || !(g = .p50a || g = .p50b) then .ausgeschlossen
  else match interessenEntgegen with
    | .ja => .ausgeschlossen
    | .nein => .moeglich
    | .offen => .offen

/-- § 50d Abs 2: Bei Teilzeit nach MSchG oder VKG ist die Herabsetzung nach §§ 50a, 50b oder 50e vorzeitig zu beenden.
    @key p50d/abs2 -/
def zwingendZuBeenden (g : Grundlage) (teilzeitMschgVkg : Bool) : Bool :=
  teilzeitMschgVkg && (g = .p50a || g = .p50b || g = .p50e)

/-- § 50d Abs 3: Die dadurch nicht verbrauchte Zeit bleibt für eine neue Herabsetzung nach § 50a erhalten; Bruchteile eines Jahres nur
    ungeteilt. Ergebnis: die Monate, die als Rest erhalten bleiben.
    @key p50d/abs3/satz1 @key p50d/abs3/satz2 -/
def erhalteneMonate (vorgesehen tatsaechlich : Nat) : Nat := vorgesehen - tatsaechlich

example : aenderungAufAntrag .p50a true .nein = .moeglich ∧ aenderungAufAntrag .p50b true .ja = .ausgeschlossen ∧
    aenderungAufAntrag .p50a true .offen = .offen ∧ aenderungAufAntrag .p50e true .nein = .ausgeschlossen ∧
    aenderungAufAntrag .p50a false .nein = .ausgeschlossen ∧ zwingendZuBeenden .p50a true = true ∧ zwingendZuBeenden .p50e true = true ∧
    zwingendZuBeenden .p50f true = false ∧ zwingendZuBeenden .p50a false = false ∧ erhalteneMonate 24 17 = 7 := by
  decide

/-! ## Pflegeteilzeit (§ 50e)

@nicht-modelliert p50e/abs1/satz3: Verweis auf § 50c (oben gerechnet)
-/

/-- Angaben zur Pflegeteilzeit. -/
structure Pflege where
  /-- Antrag gestellt. -/
  antrag : Bool
  /-- Die Person ist eine Angehörige nach § 78d Abs 1. -/
  angehoerig : Bool
  /-- Die Person ist demenziell erkrankt oder minderjährig (§ 75c Abs 1 Z 3). -/
  demenziellOderMinderjaehrig : Bool
  /-- Pflegegeldstufe nach § 5 BPGG. -/
  pflegegeldstufe : Nat
  /-- Die Pflegesituation nach § 75c Abs 1 Z 2 oder 3 liegt vor (Widmung, häusliche Umgebung bei Z 2). -/
  pflegesituation : Wertung
  /-- Dauer in Monaten. -/
  monate : Nat
  /-- Wochendienstzeit in Stunden. -/
  stunden : Nat
  /-- Wichtige dienstliche Interessen stehen entgegen. -/
  interessenEntgegen : Wertung
  /-- Für diese Person gab es schon eine Pflegeteilzeit. -/
  schonGewaehrt : Bool
  /-- Anstieg des Pflegebedarfs seit der letzten Gewährung um mindestens eine Stufe. -/
  stufeErhoeht : Bool
  /-- Schon einmal neuerlich gewährt. -/
  neuerlichSchonGewaehrt : Bool

/-- Erforderliche Pflegegeldstufe: 1 bei demenziell Erkrankten oder Minderjährigen, sonst 3. -/
def mindeststufe (demenziellOderMinderjaehrig : Bool) : Nat := if demenziellOderMinderjaehrig then 1 else 3

/-- § 50e Abs 1 und 2: Pflegeteilzeit: ein bis drei Monate, mindestens ein Viertel (10 Stunden), weniger als 40 Stunden, pro Person
    einmal und bei höherem Pflegebedarf einmal neuerlich.
    @key p50e/abs1/satz1 @key p50e/abs2/satz1 @key p50e/abs2/satz2 -/
def pflegeteilzeit (p : Pflege) : Antragsfolge :=
  if !p.antrag || !p.angehoerig || p.pflegegeldstufe < mindeststufe p.demenziellOderMinderjaehrig then .ausgeschlossen
  else if p.monate < 1 || 3 < p.monate || p.stunden < 10 || 40 ≤ p.stunden then .ausgeschlossen
  else if p.schonGewaehrt && (p.neuerlichSchonGewaehrt || !p.stufeErhoeht) then .ausgeschlossen
  else match (p.pflegesituation.und p.interessenEntgegen.nicht) with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Muster: Angehörige Person, Stufe 3, drei Monate, 10 Stunden. -/
def pflegeMuster : Pflege :=
  { antrag := true, angehoerig := true, demenziellOderMinderjaehrig := false, pflegegeldstufe := 3, pflegesituation := .ja, monate := 3,
    stunden := 10, interessenEntgegen := .nein, schonGewaehrt := false, stufeErhoeht := false, neuerlichSchonGewaehrt := false }

/-- Befund: Höchstens drei Monate. -/
theorem bdg_pflegeteilzeit_hoechstens_drei_monate (p : Pflege) (h : 3 < p.monate) : pflegeteilzeit p = .ausgeschlossen := by
  simp [pflegeteilzeit, h]

example : pflegeteilzeit pflegeMuster = .moeglich ∧ pflegeteilzeit { pflegeMuster with antrag := false } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with angehoerig := false } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with pflegegeldstufe := 2 } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with pflegegeldstufe := 1, demenziellOderMinderjaehrig := true } = .moeglich ∧
    pflegeteilzeit { pflegeMuster with pflegegeldstufe := 0, demenziellOderMinderjaehrig := true } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with monate := 4 } = .ausgeschlossen ∧ pflegeteilzeit { pflegeMuster with monate := 0 } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with stunden := 9 } = .ausgeschlossen ∧ pflegeteilzeit { pflegeMuster with stunden := 40 } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with stunden := 39 } = .moeglich ∧
    pflegeteilzeit { pflegeMuster with schonGewaehrt := true } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with schonGewaehrt := true, stufeErhoeht := true } = .moeglich ∧
    pflegeteilzeit { pflegeMuster with schonGewaehrt := true, stufeErhoeht := true, neuerlichSchonGewaehrt := true } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with pflegesituation := .nein } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with interessenEntgegen := .ja } = .ausgeschlossen ∧
    pflegeteilzeit { pflegeMuster with interessenEntgegen := .offen } = .offen := by
  decide

/-- § 50e Abs 3: Anlass für die vorzeitige Rückkehr (auf Antrag, Ermessen). -/
inductive Rueckkehranlass where
  /-- Z 1: Aufnahme in stationäre Pflege oder ähnliche Einrichtungen. -/
  | stationaer
  /-- Z 2: nicht nur vorübergehende Übernahme durch eine andere Betreuungsperson. -/
  | andereBetreuung
  /-- Z 3: Tod der oder des nahen Angehörigen. -/
  | tod
  /-- Anderer Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 50e Abs 3: Kann die Dienstbehörde auf Antrag die Rückkehr verfügen?
    @key p50e/abs3/satz1 @key p50e/abs3/z1 @key p50e/abs3/z2 @key p50e/abs3/z3 @key p50e/abs3/s1 -/
def rueckkehrVerfuegbar (antrag : Bool) (a : Rueckkehranlass) : Bool := antrag && a != .sonstiger

example : rueckkehrVerfuegbar true .stationaer = true ∧ rueckkehrVerfuegbar true .andereBetreuung = true ∧ rueckkehrVerfuegbar true .tod = true ∧
    rueckkehrVerfuegbar true .sonstiger = false ∧ rueckkehrVerfuegbar false .tod = false := by
  decide

/-! ## Wiedereingliederungsteilzeit (§ 50f) -/

/-- Angaben zur Wiedereingliederungsteilzeit. -/
structure Wiedereingliederung where
  /-- Antrag gestellt. -/
  antrag : Bool
  /-- Ununterbrochene Dienstverhinderung wegen Unfall oder Krankheit in Tagen. -/
  verhinderungTage : Nat
  /-- Beantragte Dauer in Monaten. -/
  monate : Nat
  /-- Ende der Dienstverhinderung. -/
  endeVerhinderung : Datum
  /-- Tag des Antritts. -/
  antritt : Datum
  /-- Ärztliche Untersuchung nach § 52 Abs 2 Satz 1 und 2 vor dem Beginn hat stattgefunden. -/
  untersucht : Bool
  /-- Wichtige dienstliche Interessen stehen entgegen. -/
  interessenEntgegen : Wertung

/-- § 50f Abs 1 und 2: Wiedereingliederungsteilzeit auf die Hälfte der Vollbeschäftigung (20 Stunden): mindestens sechs Wochen
    Verhinderung, ein bis sechs Monate, Antritt spätestens einen Monat nach Ende der Verhinderung, ärztliche Untersuchung vor Beginn.
    @key p50f/abs1/satz1 @key p50f/abs1/satz2 @key p50f/abs2 -/
def wiedereingliederung (w : Wiedereingliederung) : Antragsfolge :=
  if !w.antrag || w.verhinderungTage < 42 || w.monate < 1 || 6 < w.monate || !w.antritt.le (w.endeVerhinderung.plusMonate 1)
      || !w.untersucht then .ausgeschlossen
  else match w.interessenEntgegen with
    | .ja => .ausgeschlossen
    | .nein => .moeglich
    | .offen => .offen

/-- Wochendienstzeit während der Wiedereingliederungsteilzeit in Stunden. -/
def wiedereingliederungStunden : Nat := 20

/-- Muster: 42 Tage Verhinderung bis 28. Februar 2027, Antritt 28. März 2027. -/
def wiedereingliederungMuster : Wiedereingliederung :=
  { antrag := true, verhinderungTage := 42, monate := 6, endeVerhinderung := ⟨2027, 2, 28⟩, antritt := ⟨2027, 3, 28⟩, untersucht := true,
    interessenEntgegen := .nein }

example : wiedereingliederung wiedereingliederungMuster = .moeglich ∧
    wiedereingliederung { wiedereingliederungMuster with antrag := false } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with verhinderungTage := 41 } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with monate := 7 } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with monate := 0 } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with antritt := ⟨2027, 3, 29⟩ } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with untersucht := false } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with interessenEntgegen := .ja } = .ausgeschlossen ∧
    wiedereingliederung { wiedereingliederungMuster with interessenEntgegen := .offen } = .offen ∧
    wiedereingliederungStunden = 20 := by
  decide +kernel

/-- § 50f Abs 3: Einmalige Verlängerung um ein bis drei Monate nach einer weiteren ärztlichen Untersuchung.
    @key p50f/abs3 -/
def verlaengerungZulaessig (schonVerlaengert untersucht : Bool) (monate : Nat) : Bool :=
  !schonVerlaengert && untersucht && decide (1 ≤ monate) && decide (monate ≤ 3)

example : verlaengerungZulaessig false true 3 = true ∧ verlaengerungZulaessig false true 4 = false ∧ verlaengerungZulaessig false true 0 = false ∧
    verlaengerungZulaessig true true 2 = false ∧ verlaengerungZulaessig false false 2 = false := by
  decide

/-! ## Herabsetzung für die Teilpension (§ 50g) -/

/-- § 50g Abs 1: 25, 50 oder 75 Prozent der Vollbeschäftigung, wenn die Voraussetzungen für §§ 15b, 15c oder 236d erfüllt sind und ein
    dienstliches Interesse besteht.
    @key p50g/abs1/satz1 @key p50g/abs1/z1 @key p50g/abs1/z2 -/
def teilpensionsherabsetzung (antrag : Bool) (prozent : Nat) (anspruchRuhestand : Bool) (dienstlichesInteresse : Wertung) : Antragsfolge :=
  if !antrag || !(prozent = 25 || prozent = 50 || prozent = 75) || !anspruchRuhestand then .ausgeschlossen
  else match dienstlichesInteresse with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Wochenstunden bei `prozent` von 40 Stunden. -/
def teilpensionStunden (prozent : Nat) : Nat := 40 * prozent / 100

/-- § 50g Abs 2 Satz 1: Frühester Beginn: sechs Monate nach Ablauf des Monats der Antragstellung, also der Monatserste sieben Monate
    nach dem Antragsmonat.
    @key p50g/abs2/satz1 -/
def fruehesterBeginn (antrag : Datum) : Datum := Datum.plusMonate ⟨antrag.jahr, antrag.monat, 1⟩ 7

/-- § 50g Abs 3 Satz 1: Spätestens zwei Monate nach dem der Antragstellung folgenden Monatsersten ist eine Nichtgewährung mitzuteilen.
    @key p50g/abs3/satz1 -/
def mitteilungNichtgewaehrungBis (antrag : Datum) : Datum := Datum.plusMonate ⟨antrag.jahr, antrag.monat, 1⟩ 3

/-- § 50g Abs 3 Satz 2 und 3: Erklärt die Person binnen eines Monats ab Zugang der Mitteilung, gilt der Antrag als Erklärung nach §§ 15b,
    15c oder 236d; der Ruhestand beginnt mit Ablauf des sechsten Monats, der der Abgabe des Antrags folgt. Das Ende der Monatsfrist wird nach
    § 33 Abs 2 AVG verschoben (§ 1 Abs 1 DVG, wie bei `Verwendung.einwendungsfristEnde`; Lesart).
    @key p50g/abs3/satz2 @key p50g/abs3/satz3 -/
def ruhestandDurchErklaerung (antrag zugang erklaerung : Datum) : Option Datum :=
  if erklaerung.le (Fristende.fristendeAvg33 (zugang.plusMonate 1)) then
    let m := Datum.plusMonate ⟨antrag.jahr, antrag.monat, 1⟩ 6
    some ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩
  else none

/-- Beispiele: Antrag am 15. Jänner 2027: frühester Beginn 1. August 2027, Mitteilung bis 1. April 2027, Ruhestand durch Erklärung mit Ablauf
    des 31. Juli 2027. -/
example : teilpensionsherabsetzung true 50 true .ja = .moeglich ∧ teilpensionsherabsetzung true 60 true .ja = .ausgeschlossen ∧
    teilpensionsherabsetzung true 25 false .ja = .ausgeschlossen ∧ teilpensionsherabsetzung true 75 true .nein = .ausgeschlossen ∧
    teilpensionsherabsetzung true 75 true .offen = .offen ∧ teilpensionsherabsetzung false 50 true .ja = .ausgeschlossen ∧
    teilpensionStunden 25 = 10 ∧ teilpensionStunden 50 = 20 ∧ teilpensionStunden 75 = 30 ∧
    fruehesterBeginn ⟨2027, 1, 15⟩ = ⟨2027, 8, 1⟩ ∧ mitteilungNichtgewaehrungBis ⟨2027, 1, 15⟩ = ⟨2027, 4, 1⟩ ∧
    ruhestandDurchErklaerung ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some ⟨2027, 7, 31⟩ ∧
    ruhestandDurchErklaerung ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = none ∧
    -- Ende am Samstag, 3. April 2027, verschoben auf Montag, 5. April
    ruhestandDurchErklaerung ⟨2027, 1, 15⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 5⟩ = some ⟨2027, 7, 31⟩ ∧
    ruhestandDurchErklaerung ⟨2027, 1, 15⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 6⟩ = none := by
  decide +kernel

/-- Muster- und Randwerte. -/
example : kinderMuster.kind = .eigen ∧ kinderMuster.stunden = 20 ∧ kinderMuster.antrag = ⟨2027, 1, 1⟩ ∧ pflegeMuster.pflegegeldstufe = 3 ∧
    pflegeMuster.stunden = 10 ∧ wiedereingliederungMuster.verhinderungTage = 42 ∧ wiedereingliederungMuster.monate = 6 ∧
    wiedereingliederungMuster.endeVerhinderung = ⟨2027, 2, 28⟩ ∧ wiedereingliederungMuster.antritt = ⟨2027, 3, 28⟩ ∧
    zwingendZuBeenden .p50b true = true ∧ pflegeteilzeit { pflegeMuster with monate := 1 } = .moeglich ∧
    wiedereingliederung { wiedereingliederungMuster with monate := 1 } = .moeglich ∧ verlaengerungZulaessig false true 1 = true ∧
    teilpensionsherabsetzung true 25 true .ja = .moeglich ∧ pflegeMuster.monate = 3 ∧ teilpensionStunden 100 = 40 := by
  decide +kernel

/-- Ein Antrag am Monatsersten: Der Ruhestand beginnt mit Ablauf des sechsten folgenden Monats, auch am Monatsende. -/
example : ruhestandDurchErklaerung ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 7, 31⟩ := by
  decide +kernel

end AustrianLawLean.BDG.Teilzeit
