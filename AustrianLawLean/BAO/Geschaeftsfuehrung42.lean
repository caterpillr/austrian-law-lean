import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinnützigkeit: tatsächliche Geschäftsführung, Zeitpunkt und Gewerbebetrieb (§§ 42 bis 44a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 42 (`NOR40258386`, seit 1. Jänner 2024, bis 31. Dezember 2023
`NOR12043813`), § 43 (`NOR40258387`), § 44 (`NOR40258388`, bis 31. Dezember 2023 `NOR40047389`), § 44a (`NOR40104629`),
Gesetzesnummer `10003940`. Die Neufassung trat nach § 323 Abs 80 mit 1. Jänner 2024 in Kraft.

Zitate:
* **§ 42 Abs 1:** „Die tatsächliche Geschäftsführung einer Körperschaft muß auf ausschließliche und unmittelbare Erfüllung des gemeinnützigen,
  mildtätigen oder kirchlichen Zweckes eingestellt sein und den Bestimmungen entsprechen, die die Satzung aufstellt.“
* **§ 42 Abs 2 Satz 1:** „Die tatsächliche Geschäftsführung entspricht jedenfalls dann nicht Abs. 1, wenn im zu beurteilenden
  Veranlagungszeitraum (§ 43) Handlungen der Geschäftsführung gesetzt wurden, auf Grund derer über die Körperschaft wegen einer gerichtlich
  strafbaren Handlung oder eines vorsätzlich begangenen Finanzvergehens im Sinne des Finanzstrafgesetzes (FinStrG), BGBl. Nr. 129/1958,
  ausgenommen Finanzordnungswidrigkeiten, rechtskräftig eine Verbandsgeldbuße im Sinne des Verbandsverantwortlichkeitsgesetzes (VbVG),
  BGBl. I Nr. 151/2005, verhängt worden ist.“
* **§ 42 Abs 2 Schlussteil Satz 1:** „Ist im Zeitpunkt der Beurteilung der tatsächlichen Geschäftsführung durch die Abgabenbehörde noch keine
  rechtskräftige Entscheidung durch das zuständige Gericht oder die zuständige Verwaltungsbehörde ergangen, ist bis zum Ergehen dieser
  Entscheidung davon auszugehen, dass keine Bestrafung erfolgen wird, und § 200 sinngemäß anzuwenden.“
* **§ 43 Abs 1:** „Die Satzung (§ 41) und die tatsächliche Geschäftsführung (§ 42) müssen, um die Voraussetzung für eine abgabenrechtliche
  Begünstigung zu schaffen, den Erfordernissen dieses Bundesgesetzes bei der Körperschaftsteuer während des ganzen Veranlagungszeitraumes, bei
  den übrigen Abgaben im Zeitpunkt der Entstehung der Abgabenschuld entsprechen.“
* **§ 43 Abs 2 Satz 1:** „Werden die Regelungen über die Vermögensbindung in der Satzung nachträglich so geändert, dass sie den Anforderungen
  des § 39 Abs. 1 Z 5 nicht mehr entsprechen und kommt die Körperschaft auch der Aufforderung zur Änderung der Satzung nach § 41 Abs. 4 nicht
  nach, gelten diese Regelungen seit der Gründung, höchstens jedoch seit sieben Jahren als nicht ausreichend.“
* **§ 44 Abs 1:** „Einer Körperschaft, die einen Gewerbebetrieb oder einen land- und forstwirtschaftlichen Betrieb unterhält, kommt eine
  Begünstigung auf abgabenrechtlichem Gebiet wegen Betätigung für gemeinnützige, mildtätige oder kirchliche Zwecke nicht zu.“
* **§ 44 Abs 2 Satz 1:** „Das für die Erhebung der Umsatzsteuer zuständige Finanzamt kann auf Antrag des Abgabepflichtigen von der
  Geltendmachung einer Abgabepflicht in den Fällen des Abs. 1 ganz oder teilweise absehen, wenn andernfalls die Erreichung des von der
  Körperschaft verfolgten gemeinnützigen, mildtätigen oder kirchlichen Zweckes vereitelt oder wesentlich gefährdet wäre und eine
  Ausnahmegenehmigung erteilen.“
* **§ 44a:** „Für Landes- und Gemeindeabgaben gilt Folgendes: Für Bescheide gemäß § 44 Abs. 2 sind die Abgabenbehörden zuständig, denen die Erhebung der betroffenen Abgaben obliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §42"` und `"BAO §44"` abgefragt, je die ersten zehn gelesen.

* **VwGH 93/13/0203** (`ECLI:AT:VWGH:1994:1993130203.X02`): »Die Erfüllung gemeinnütziger Zwecke iSd § 34 Abs 1 BAO muß sowohl in der Satzung der
  Vereinigung vorgesehen, als auch tatsächlich gegeben sein.« Zu § 42 Abs 1: beide Merkmale zusammen.
* **VwGH 98/14/0006** (`ECLI:AT:VWGH:2001:1998140006.X03`): »Auf der Grundlage des § 44 Abs 2 BAO erteilte Bescheide sprechen nicht darüber ab,
  ob eine Körperschaft alle Voraussetzungen der §§ 34 ff BAO erfüllt oder ob ein bestimmter Betrieb etwa als Gewerbebetrieb oder als
  wirtschaftlicher Geschäftsbetrieb im Sinne des § 45 Abs 3 BAO zu qualifizieren ist.«
* **VwGH 2001/14/0037** (`ECLI:AT:VWGH:2005:2001140037.X04`): »Eine allfällige fiktive Ausnahmebewilligung im Sinne des § 45a BAO bedarf keines
  Ausspruches in Bescheidform.« Betrifft § 45a (anderes Modul).

Nicht abgefragt: VfGH und Justiz (null Rechtssätze unter „BAO §42“, „§43“, „§44“, „§44a“).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 43 Abs 2 sagt nicht, von welchem Tag die sieben Jahre zurückzurechnen sind. Das Modell verlangt den Bezugstag als Eingabe.
* § 42 Abs 2 und § 43 Abs 2 gibt es erst seit 1. Jänner 2024; für frühere Zeiträume rechnet das Modell sie nicht. Die Sätze zu künftigen und
  vergangenen Zeiträumen in § 44 Abs 2 gibt es ebenfalls erst seit 1. Jänner 2024.

## Befunde

* **Befund:** Vor einer rechtskräftigen Strafentscheidung wird die Begünstigung nicht versagt, sondern nur vorläufig entschieden
  (`bao_strafverfahren_offen_vorlaeufig`).
* **Befund:** Auch wenn ihre Voraussetzungen vorliegen, steht die Ausnahmegenehmigung im Ermessen der Behörde (`bao_ausnahme_beispiele`).

**Annahmen:** ‚Eingestellt sein‘ und ‚schwerwiegend‘ sind Wertungen; ein Veranlagungszeitraum ist ein Kalenderjahr.

## Nicht modelliert

* Die Verweise auf § 200 (vorläufige Bescheide), §§ 295a und 41 Abs 4 (nur als Merkmal), die Bedingungen und Auflagen einer Bewilligung.

## Stellen

@nicht-modelliert p43/abs2/satz2: Rückwirkendes Ereignis nach § 295a: verfahrensrechtliche Folge in einer anderen Bestimmung.
@nicht-modelliert p44a: Zuständigkeit ohne eigenes Tatbestandsmerkmal: Zuständig ist, wer die Abgabe erhebt (Verweis auf Landes- und Gemeinderecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 44a BAO, VwGH 93/13/0203, 98/14/0006 | `bao_strafverfahren_offen_vorlaeufig`, `bao_sanktion_beispiele`, `bao_ausnahme_beispiele`

namespace AustrianLawLean.BAO.Geschaeftsfuehrung42

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geschäftsführung (§ 42) -/

/-- Der Stand eines Straf- oder Verwaltungsstrafverfahrens. -/
inductive Verfahrensstand where
  /-- Rechtskräftig verhängt bzw. verurteilt. -/
  | rechtskraeftig
  /-- Noch keine rechtskräftige Entscheidung. -/
  | offen
  /-- Kein Verfahren oder keine Bestrafung. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Art der Sanktion nach § 42 Abs 2. -/
inductive Sanktionsart where
  /-- Verbandsgeldbuße gegen die Körperschaft (Satz 1). -/
  | verbandsgeldbusse
  /-- Gerichtliche Verurteilung von Entscheidungsträgern oder Mitarbeitern, für die die Körperschaft nach § 3 VbVG verantwortlich ist (Z 1). -/
  | verurteilung
  /-- Strafe für nicht gerichtliche vorsätzliche Finanzvergehen solcher Personen (Z 2). -/
  | finanzstrafe
  deriving DecidableEq, Repr

/-- Die Handlung, auf die sich eine Sanktion stützt. -/
structure Sanktion where
  /-- Art. -/
  art : Sanktionsart
  /-- Handlung im zu beurteilenden Veranlagungszeitraum gesetzt. -/
  imZeitraum : Bool
  /-- Gerichtlich strafbar oder vorsätzliches Finanzvergehen, keine Finanzordnungswidrigkeit. -/
  qualifiziert : Bool
  /-- Bei Personen: Die Körperschaft ist nach § 3 VbVG verantwortlich (bei der Verbandsgeldbuße ohne Bedeutung). -/
  verantwortlich : Bool
  /-- Stand des Verfahrens. -/
  stand : Verfahrensstand
  deriving DecidableEq, Repr

/-- § 42 Abs 2 Satz 1 und 2 mit Z 1 und 2: Passt die Handlung in den Tatbestand?
    @key p42/abs2/satz1, p42/abs2/satz2, p42/abs2/z1, p42/abs2/z2 -/
def einschlaegig (s : Sanktion) : Bool :=
  s.imZeitraum && s.qualifiziert && (match s.art with | .verbandsgeldbusse => true | _ => s.verantwortlich)

/-- Ergebnis für die tatsächliche Geschäftsführung. -/
inductive Ergebnis where
  /-- Entspricht nicht (Abs 1 oder Abs 2). -/
  | entsprichtNicht
  /-- Entspricht; `vorlaeufig`: nur vorläufig, § 200 sinngemäß. -/
  | entspricht (vorlaeufig : Bool)
  /-- Offen. -/
  | offen (vorlaeufig : Bool)
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Ausrichtung auf den Zweck (Wertung) und Einhaltung der Satzung.
    @key p42/abs1 -/
def abs1 (eingestellt satzungsgemaess : Wertung) : Wertung := Wertung.und eingestellt satzungsgemaess

/-- § 42 Abs 2: Gilt ab dem Veranlagungszeitraum 2024. Ist die Begünstigung schon aus anderem Grund zu versagen, gilt die
    Vermutung für ein offenes Strafverfahren nicht (Schlussteil Satz 2): dann `.offen false`, nicht „entspricht“.
    @key p42/abs2/s1/satz1, p42/abs2/s1/satz2 -/
def geschaeftsfuehrung (jahr : Nat) (eingestellt satzungsgemaess : Wertung) (s : Option Sanktion)
    (ausAnderemGrundZuVersagen : Bool) : Ergebnis :=
  let relevant : Option Sanktion := s.filter (fun x => decide (2024 ≤ jahr) && einschlaegig x)
  let vorl : Bool := !ausAnderemGrundZuVersagen && relevant.any (fun x => decide (x.stand = .offen))
  if relevant.any (fun x => decide (x.stand = .rechtskraeftig)) then .entsprichtNicht
  else match abs1 eingestellt satzungsgemaess with
    | .nein => .entsprichtNicht
    | a =>
      if ausAnderemGrundZuVersagen && relevant.any (fun x => decide (x.stand = .offen)) then .offen false
      else match a with
        | .ja => .entspricht vorl
        | _ => .offen vorl

/-- Beispiel: Verbandsgeldbuße für eine Handlung im Zeitraum, mit dem gegebenen Stand. -/
def musterSanktion (stand : Verfahrensstand) : Sanktion := ⟨.verbandsgeldbusse, true, true, false, stand⟩

theorem bao_strafverfahren_offen_vorlaeufig :
    geschaeftsfuehrung 2025 .ja .ja (some (musterSanktion .offen)) false = .entspricht true ∧
    geschaeftsfuehrung 2025 .ja .ja (some (musterSanktion .offen)) true = .offen false ∧
    geschaeftsfuehrung 2025 .nein .ja (some (musterSanktion .offen)) true = .entsprichtNicht ∧
    geschaeftsfuehrung 2025 .offen .ja (some (musterSanktion .offen)) false = .offen true := by decide

theorem bao_sanktion_beispiele :
    geschaeftsfuehrung 2025 .ja .ja (some (musterSanktion .rechtskraeftig)) false = .entsprichtNicht ∧
    geschaeftsfuehrung 2024 .ja .ja (some (musterSanktion .rechtskraeftig)) false = .entsprichtNicht ∧
    geschaeftsfuehrung 2023 .ja .ja (some (musterSanktion .rechtskraeftig)) false = .entspricht false ∧
    geschaeftsfuehrung 2025 .ja .ja none false = .entspricht false ∧
    geschaeftsfuehrung 2025 .ja .ja (some (musterSanktion .keine)) false = .entspricht false ∧
    geschaeftsfuehrung 2025 .ja .nein none false = .entsprichtNicht ∧
    geschaeftsfuehrung 2025 .nein .ja none false = .entsprichtNicht ∧
    geschaeftsfuehrung 2025 .offen .ja none false = .offen false ∧
    einschlaegig ⟨.verurteilung, true, true, true, .rechtskraeftig⟩ = true ∧
    einschlaegig ⟨.verurteilung, true, true, false, .rechtskraeftig⟩ = false ∧
    einschlaegig ⟨.finanzstrafe, true, true, true, .rechtskraeftig⟩ = true ∧
    einschlaegig ⟨.finanzstrafe, false, true, true, .rechtskraeftig⟩ = false ∧
    einschlaegig ⟨.verbandsgeldbusse, true, false, true, .rechtskraeftig⟩ = false := by decide

/-! ## Zeitpunkt (§ 43) -/

/-- § 43 Abs 1: Bei der Körperschaftsteuer zählt der ganze Veranlagungszeitraum, bei den übrigen Abgaben der Zeitpunkt der
    Entstehung der Abgabenschuld.
    @key p43/abs1 -/
def zeitpunktErfuellt (koerperschaftsteuer ganzerZeitraum beiEntstehung : Bool) : Bool :=
  if koerperschaftsteuer then ganzerZeitraum else beiEntstehung

theorem bao_zeitpunkt :
    zeitpunktErfuellt true true false = true ∧ zeitpunktErfuellt true false true = false ∧
    zeitpunktErfuellt false false true = true ∧ zeitpunktErfuellt false true false = false := by decide

/-- Ab wann die Vermögensbindungsregeln als nicht ausreichend gelten. -/
inductive Unzureichend where
  /-- Die Folge tritt nicht ein. -/
  | keineFolge
  /-- Seit diesem Tag. -/
  | seit (d : Datum)
  /-- Bezugstag vor dem 1. Jänner 2024: § 43 Abs 2 in dieser Fassung gilt nicht (§ 323 Abs 80). -/
  | nichtNachDieserFassung
  deriving DecidableEq, Repr

/-- § 43 Abs 2 Satz 1 und Abs 3: Ab welchem Tag gelten die Vermögensbindungsregeln als nicht ausreichend? `bezug`: der Tag, von dem
    die sieben Jahre zurückgerechnet werden (im Text nicht bestimmt); `verletzt`: die Satzung wurde so geändert, dass sie § 39 Abs 1
    Z 5 nicht mehr entspricht, und die Aufforderung nach § 41 Abs 4 wurde nicht befolgt, oder die Geschäftsführung hat die Regeln
    schwerwiegend verletzt.
    @key p43/abs2/satz1, p43/abs3 -/
def unzureichendSeit (gruendung bezug : Datum) (verletzt : Bool) : Unzureichend :=
  if Datum.lt bezug ⟨2024, 1, 1⟩ then .nichtNachDieserFassung
  else if !verletzt then .keineFolge
  else
    let siebenJahre : Datum := ⟨bezug.jahr - 7, bezug.monat, bezug.tag⟩
    .seit (if Datum.le siebenJahre gruendung then gruendung else siebenJahre)

/-- § 43 Abs 3: Eine Verletzung in der tatsächlichen Geschäftsführung zählt, wenn sie schwerwiegend ist (Wertung). -/
def verletzung (satzungGeaendertOhneNachbesserung : Bool) (schwerwiegendInGeschaeftsfuehrung : Wertung) : Wertung :=
  Wertung.oder (if satzungGeaendertOhneNachbesserung then .ja else .nein) schwerwiegendInGeschaeftsfuehrung

theorem bao_sieben_jahre :
    unzureichendSeit ⟨2000, 1, 1⟩ ⟨2026, 6, 30⟩ true = .seit ⟨2019, 6, 30⟩ ∧
    unzureichendSeit ⟨2023, 1, 1⟩ ⟨2026, 6, 30⟩ true = .seit ⟨2023, 1, 1⟩ ∧
    unzureichendSeit ⟨2019, 6, 30⟩ ⟨2026, 6, 30⟩ true = .seit ⟨2019, 6, 30⟩ ∧
    unzureichendSeit ⟨2000, 1, 1⟩ ⟨2026, 6, 30⟩ false = .keineFolge ∧
    unzureichendSeit ⟨2000, 1, 1⟩ ⟨2024, 1, 1⟩ true = .seit ⟨2017, 1, 1⟩ ∧
    unzureichendSeit ⟨2000, 1, 1⟩ ⟨2023, 12, 31⟩ true = .nichtNachDieserFassung ∧
    verletzung true .nein = .ja ∧ verletzung false .ja = .ja ∧ verletzung false .nein = .nein ∧ verletzung false .offen = .offen := by
  decide

/-! ## Gewerbebetrieb und Ausnahmegenehmigung (§§ 44, 44a) -/

/-- § 44 Abs 1: Schließt ein Gewerbebetrieb oder land- und forstwirtschaftlicher Betrieb (außerhalb der §§ 45, 45a) die
    Begünstigung aus? `false` heißt nur: § 44 Abs 1 hindert nicht; die übrigen Voraussetzungen sind damit nicht geprüft.
    @key p44/abs1 -/
def ausschlussNach44Abs1 (betriebVorhanden : Bool) : Bool := betriebVorhanden

/-- Ergebnis eines Antrags auf Ausnahmegenehmigung. -/
inductive Ausnahme where
  /-- Die Behörde kann absehen (Ermessen). -/
  | imErmessen
  /-- Der Zweck wäre ohne Absehen weder vereitelt noch wesentlich gefährdet. -/
  | nichtErforderlich
  /-- Kein Antrag, kein Betrieb. -/
  | ausgeschlossen
  /-- Der Zeitraum liegt vor der Antragstellung und ist schon rechtskräftig veranlagt. -/
  | zeitraumVorbei
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Kann die Behörde von der Geltendmachung absehen? `tag`: Tag der Entscheidung. Zeiträume ab der Antragstellung und
    vergangene, noch nicht rechtskräftig veranlagte (Satz 2, seit 1. Jänner 2024). `none`: vor dem 1. Jänner 2024 für einen
    vergangenen Zeitraum; die damalige Fassung sagt dazu nichts.
    @key p44/abs2/satz1, p44/abs2/satz2 -/
def ausnahme (tag : Datum) (antrag betriebVorhanden : Bool) (gefaehrdet : Wertung)
    (vergangenerZeitraum rechtskraeftigVeranlagt : Bool) : Option Ausnahme :=
  if !antrag || !betriebVorhanden then some .ausgeschlossen
  else if vergangenerZeitraum && Datum.lt tag ⟨2024, 1, 1⟩ then none
  else if vergangenerZeitraum && rechtskraeftigVeranlagt then some .zeitraumVorbei
  else some (match gefaehrdet with
    | .ja => .imErmessen
    | .nein => .nichtErforderlich
    | .offen => .offen)

theorem bao_ausnahme_beispiele :
    ausnahme ⟨2026, 3, 1⟩ true true .ja false false = some .imErmessen ∧
    ausnahme ⟨2026, 3, 1⟩ true true .nein false false = some .nichtErforderlich ∧
    ausnahme ⟨2026, 3, 1⟩ true true .offen false false = some .offen ∧
    ausnahme ⟨2026, 3, 1⟩ false true .ja false false = some .ausgeschlossen ∧
    ausnahme ⟨2026, 3, 1⟩ true false .ja false false = some .ausgeschlossen ∧
    ausnahme ⟨2026, 3, 1⟩ true true .ja true true = some .zeitraumVorbei ∧
    ausnahme ⟨2026, 3, 1⟩ true true .ja true false = some .imErmessen ∧
    ausnahme ⟨2026, 3, 1⟩ true true .ja false true = some .imErmessen ∧
    ausnahme ⟨2024, 1, 1⟩ true true .ja true false = some .imErmessen ∧
    ausnahme ⟨2023, 12, 31⟩ true true .ja true false = none ∧
    ausnahme ⟨2023, 12, 31⟩ true true .ja false false = some .imErmessen ∧
    ausschlussNach44Abs1 true = true ∧ ausschlussNach44Abs1 false = false := by decide

end AustrianLawLean.BAO.Geschaeftsfuehrung42
