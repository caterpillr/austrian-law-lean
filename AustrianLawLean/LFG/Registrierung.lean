import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LFG.Betrieb

/-!
# Luftfahrtgesetz: Registrierung von Drohnenbetreibern (§ 24j Abs 3 bis 6 und 8 LFG), beide Fassungen

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0, und die bereits kundgemachte Fassung ab 31. März 2027. Luftfahrtgesetz (LFG,
Gesetzesnummer 10011306): § 24j in der geltenden Fassung (`NOR40280183`, gilt bis 30. März 2027), § 24j in der Fassung ab 31. März 2027
(`NOR40280187`, abgefragt mit `--datum 2027-04-01`), § 173 Abs 49 (`NOR40280181`: Inkrafttreten). Die Fassung ab 31. März 2027 unterscheidet sich
von der geltenden nur in Abs 8 (ein zweiter Satz über die Sicherheitsbehörden); Abs 3 bis 7 und 9 und 10 sind gleich.

**Rahmen.** Die Registrierung der Betreiber selbst steht in Art 14 der Durchführungsverordnung (EU) 2019/947 (Betreiber unbemannter
Luftfahrzeugsysteme, Registrierungsnummer, Registrierungsbestätigung). Sie ist nicht im RIS-Bundesrecht und hier nicht modelliert; das LFG ergänzt
nur die Zuständigkeit (Austro Control GmbH, § 24j Abs 1), die Gültigkeitsdauer, die Angabe der Versicherungspolizze und die Auskünfte. Wer
registriert sein muss, ist ein Parameter (siehe `LFG.Versicherung.Drohnenart`).

Zitate:
* **§ 24j Abs 3 Satz 3 LFG:** „Bei der Registrierung gemäß Art. 14 der Durchführungsverordnung (EU) 2019/947 ist die Nummer der
  Versicherungspolizze einzugeben.“
* **§ 24j Abs 4 LFG:** „Der Betreiber oder der verantwortliche Pilot haben den Versicherungsnachweis über die aufrechte Versicherung sowie die
  Registrierungsbestätigung bei jedem Betrieb eines unbemannten Luftfahrzeuges mitzuführen und jederzeit auf Verlangen den Aufsichtsorganen
  vorzulegen.“
* **§ 24j Abs 5 LFG:** „Die Registrierung gemäß Art. 14 der Durchführungsverordnung (EU) 2019/947 ist für die Dauer von drei Jahren gültig.“
* **§ 24j Abs 6 Satz 1 LFG:** „Der Betreiber im Sinne der in Abs. 1 genannten unionsrechtlichen Regelungen muss ein Mindestalter von 18
  Jahren haben.“
* **§ 24j Abs 8 Satz 1 LFG (beide Fassungen):** „Die Registrierungsbehörde hat auf Verlangen von Organen des Bundes, der Länder und der
  Gemeinden sowie der auf Grund einer Übertragung gemäß § 140b zuständigen Behörde zur Durchführung deren gesetzlicher Aufgaben Auskünfte über
  den Inhalt des Registrierungssystems gemäß Art. 14 der Durchführungsverordnung (EU) 2019/947 zu erteilen.“
* **§ 24j Abs 8 Satz 2 LFG (Fassung ab 31. März 2027, `NOR40280187`):** „Die Registrierungsbehörde hat den Sicherheitsbehörden zur Erfüllung ihrer
  Aufgaben für sicherheits-, kriminal- oder grenzpolizeiliche Zwecke die im Registrierungssystem und in den mit dem Betrieb von unbemannten
  Luftfahrzeugen im Zusammenhang stehenden Systemen eingetragenen Daten im Wege der automationsunterstützten Datenübermittlung zur Verfügung zu
  stellen.“
* **§ 173 Abs 49 LFG (Auszug):** „§ 24j Abs. 8 in der Fassung des BGBl. I Nr. 80/2026 tritt mit 31. März 2027 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LFG §24j" --gericht Vwgh` und `--gericht Justiz`: 0 Treffer. Keine Rechtsprechung zur Registrierung oder zur
Gültigkeitsdauer gefunden.

## Annahmen (Lesart)

* **Gültigkeitsdauer.** § 24j Abs 5 sagt nur „für die Dauer von drei Jahren gültig“. Das Modell nimmt als letzten Gültigkeitstag den dritten
  Jahrestag des Registrierungstags (`registrierungEnde`; fehlt der Tag, etwa der 29. Februar, der 28. Februar). Das ist die Rechenregel des § 902
  Abs 2 ABGB für nach Jahren bestimmte Fristen, hier auf die Gültigkeitsdauer übertragen; **Lesart**, keine Rechtsprechung. Eine Verschiebung bei
  Sonntag oder Feiertag gibt es für eine Gültigkeitsdauer nicht (§ 903 ABGB betrifft Erklärungen und Leistungen); das Modell verschiebt nichts.
* **Mitführpflicht.** Abs 4 nennt beide Papiere „bei jedem Betrieb“. Das Modell verlangt nur, was die Drohne überhaupt hat: Wer nicht
  versicherungspflichtig oder nicht registrierungspflichtig ist, hat das Papier nicht (**Lesart**, kein Wortlaut).

## Befunde

* `ende_gleicher_monat`: Die Registrierung gilt bis zum gleich benannten Tag im selben Monat drei Jahre später; nur der Tag kann sich ändern
  (29. Februar wird 28. Februar).
* `neue_fassung_erweitert`: Die Fassung ab 31. März 2027 verpflichtet die Registrierungsbehörde zu allem, was sie schon heute muss, und zusätzlich
  zur automatisierten Übermittlung an die Sicherheitsbehörden (`nur_neue_fassung_sicherheitsbehoerden`).
* `fassung_am_stichtag`: Am Stichtag 9. Dezember 2026 und noch am 30. März 2027 gilt die geltende Fassung; ab 31. März 2027 die neue.
* `nur_mit_polizze_und_alter`: Die Registrierung ist nur möglich, wenn der Betreiber 18 Jahre alt ist und die Polizzennummer angibt.

## Nicht modelliert

* Die Registrierung nach Art 14 der Durchführungsverordnung (EU) 2019/947 selbst (Betreibernummer, Registrierungsdaten), Gebühren,
  Datenschutz im Registrierungssystem, die Fassung des § 24j Abs 8 vor 2026, was die „Aufsichtsorgane“ von den Papieren verlangen dürfen und
  Rechtsfolgen eines Verstoßes (siehe `LFG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFG.Registrierung

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 24j Abs 5: Gültigkeitsdauer -/

/-- § 24j Abs 5 LFG: letzter Gültigkeitstag der Registrierung: der dritte Jahrestag des Registrierungstags (§ 902 Abs 2 ABGB, Lesart). -/
def registrierungEnde (registriert : Datum) : Datum := Datum.plusJahre registriert 3

/-- § 24j Abs 5 LFG: Die Registrierung ist ab dem Registrierungstag bis einschließlich zu ihrem Endtag gültig. -/
def registrierungGueltig (registriert heute : Datum) : Bool :=
  Datum.le registriert heute && Datum.le heute (registrierungEnde registriert)

/-- Befund: Die Dreijahresfrist endet im selben Monat und drei Jahre später (nur der Tag kann sich ändern). -/
theorem ende_gleicher_monat (r : Datum) (h1 : 1 ≤ r.monat) (h2 : r.monat ≤ 12) :
    (registrierungEnde r).jahr = r.jahr + 3 ∧ (registrierungEnde r).monat = r.monat := by
  unfold registrierungEnde Datum.plusJahre Datum.plusMonate
  constructor <;> simp <;> omega

/-- Beispiele: Registrierung am 15. März 2025: gültig bis einschließlich 15. März 2028, am 16. März 2028 nicht mehr, vor dem Registrierungstag
    nicht. Registrierung am 29. Februar 2028: Ende am 28. Februar 2031 (kein 29. Februar 2031). -/
theorem registrierung_beispiele :
    registrierungEnde ⟨2025, 3, 15⟩ = ⟨2028, 3, 15⟩ ∧
    registrierungGueltig ⟨2025, 3, 15⟩ ⟨2026, 12, 9⟩ = true ∧
    registrierungGueltig ⟨2025, 3, 15⟩ ⟨2028, 3, 15⟩ = true ∧
    registrierungGueltig ⟨2025, 3, 15⟩ ⟨2028, 3, 16⟩ = false ∧
    registrierungGueltig ⟨2025, 3, 15⟩ ⟨2025, 3, 14⟩ = false ∧
    registrierungEnde ⟨2028, 2, 29⟩ = ⟨2031, 2, 28⟩ := by
  decide

/-! ## § 24j Abs 3 Satz 3 und Abs 6: Angaben bei der Registrierung -/

/-- Ergebnis der Prüfung der LFG-Voraussetzungen für die Registrierung. -/
inductive Voraussetzung where
  /-- Alter und Polizzennummer sind in Ordnung. -/
  | erfuellt
  /-- Der Betreiber ist nicht 18 Jahre alt (Abs 6). -/
  | betreiberZuJung
  /-- Die Nummer der Versicherungspolizze fehlt (Abs 3 Satz 3). -/
  | polizzennummerFehlt
  /-- Beides fehlt. -/
  | beidesFehlt
  deriving DecidableEq, Repr

/-- § 24j Abs 3 Satz 3 und Abs 6 Satz 1 LFG: Der Betreiber muss mindestens 18 Jahre alt sein, und bei der Registrierung ist die Nummer der
    Versicherungspolizze einzugeben. -/
def voraussetzung (alterInJahren : Nat) (polizzennummerAngegeben : Bool) : Voraussetzung :=
  match Betrieb.betreiberAlterOk alterInJahren, polizzennummerAngegeben with
  | true, true => .erfuellt
  | false, true => .betreiberZuJung
  | true, false => .polizzennummerFehlt
  | false, false => .beidesFehlt

/-- Befund: Die Voraussetzungen sind genau dann erfüllt, wenn der Betreiber 18 Jahre alt ist und die Polizzennummer angegeben wird. -/
theorem nur_mit_polizze_und_alter (alter : Nat) (p : Bool) :
    voraussetzung alter p = .erfuellt ↔ 18 ≤ alter ∧ p = true := by
  unfold voraussetzung Betrieb.betreiberAlterOk Betrieb.betreiberMindestalter
  cases p <;> by_cases h : 18 ≤ alter <;> simp [h]

/-! ## § 24j Abs 4: Mitführpflicht -/

/-- Die beiden Papiere des Abs 4. -/
inductive Nachweis where
  /-- Versicherungsnachweis über die aufrechte Versicherung. -/
  | versicherungsnachweis
  /-- Registrierungsbestätigung. -/
  | registrierungsbestaetigung
  deriving DecidableEq, Repr

/-- § 24j Abs 4 LFG: Welche Papiere fehlen bei einem Betrieb? (Lesart: verlangt wird nur, was die Drohne nach den Pflichten überhaupt hat.) -/
def fehlendeNachweise (versicherungspflichtig registrierungspflichtig versNachweisDabei bestaetigungDabei : Bool) : List Nachweis :=
  (if versicherungspflichtig && !versNachweisDabei then [Nachweis.versicherungsnachweis] else []) ++
  (if registrierungspflichtig && !bestaetigungDabei then [Nachweis.registrierungsbestaetigung] else [])

/-- Beispiele: Beide Papiere vorhanden oder nicht geschuldet: nichts fehlt; fehlt die Bestätigung, wird sie genannt; fehlen beide, beide. -/
theorem nachweise_beispiele :
    fehlendeNachweise true true true true = [] ∧ fehlendeNachweise false false false false = [] ∧
    fehlendeNachweise true true true false = [.registrierungsbestaetigung] ∧
    fehlendeNachweise true true false true = [.versicherungsnachweis] ∧
    fehlendeNachweise true true false false = [.versicherungsnachweis, .registrierungsbestaetigung] := by
  decide

/-! ## § 24j Abs 8: Auskünfte, beide Fassungen -/

/-- Die zwei Fassungen des § 24j Abs 8. -/
inductive Fassung where
  /-- Die geltende Fassung (`NOR40280183`), bis 30. März 2027. -/
  | bis30Maerz2027
  /-- Die kundgemachte Fassung ab 31. März 2027 (`NOR40280187`). -/
  | ab31Maerz2027
  deriving DecidableEq, Repr

/-- § 173 Abs 49 LFG: § 24j Abs 8 in der Fassung BGBl. I Nr. 80/2026 tritt mit 31. März 2027 in Kraft. -/
def inkrafttreten : Datum := ⟨2027, 3, 31⟩

/-- Welche Fassung gilt an einem Tag? -/
def fassungAm (tag : Datum) : Fassung :=
  if Datum.lt tag inkrafttreten then .bis30Maerz2027 else .ab31Maerz2027

/-- Wer bekommt von der Registrierungsbehörde Daten? -/
inductive Empfaenger where
  /-- Organe des Bundes, der Länder und der Gemeinden, auf Verlangen, für ihre gesetzlichen Aufgaben (Satz 1). -/
  | organeBundLandGemeinde
  /-- Die nach § 140b zuständige Behörde, auf Verlangen (Satz 1). -/
  | uebertragenBehoerde
  /-- Die Sicherheitsbehörden, durch automationsunterstützte Datenübermittlung für sicherheits-, kriminal- oder grenzpolizeiliche Zwecke (Satz 2). -/
  | sicherheitsbehoerden
  deriving DecidableEq, Repr

/-- § 24j Abs 8 LFG: Empfänger, denen die Registrierungsbehörde Daten geben muss, nach Fassung. -/
def empfaenger : Fassung → List Empfaenger
  | .bis30Maerz2027 => [.organeBundLandGemeinde, .uebertragenBehoerde]
  | .ab31Maerz2027 => [.organeBundLandGemeinde, .uebertragenBehoerde, .sicherheitsbehoerden]

/-- Befund: Die neue Fassung verpflichtet zu allem, was die geltende verlangt, und zusätzlich zur Übermittlung an die Sicherheitsbehörden. -/
theorem neue_fassung_erweitert (e : Empfaenger) :
    e ∈ empfaenger .bis30Maerz2027 → e ∈ empfaenger .ab31Maerz2027 := by
  cases e <;> simp [empfaenger]

/-- Befund: Die Sicherheitsbehörden sind nur in der Fassung ab 31. März 2027 Empfänger. -/
theorem nur_neue_fassung_sicherheitsbehoerden :
    Empfaenger.sicherheitsbehoerden ∉ empfaenger .bis30Maerz2027 ∧ Empfaenger.sicherheitsbehoerden ∈ empfaenger .ab31Maerz2027 := by
  decide

/-- Befund: Am Stichtag 9. Dezember 2026 und noch am 30. März 2027 gilt die geltende Fassung, ab 31. März 2027 die neue. Die Fassungen werden nicht
    gemischt: ein Tag hat genau eine Fassung. -/
theorem fassung_am_stichtag :
    fassungAm ⟨2026, 12, 9⟩ = .bis30Maerz2027 ∧ fassungAm ⟨2027, 3, 30⟩ = .bis30Maerz2027 ∧
    fassungAm ⟨2027, 3, 31⟩ = .ab31Maerz2027 ∧ fassungAm ⟨2027, 4, 1⟩ = .ab31Maerz2027 := by
  decide

/-- Beispiele zu Abs 6 und 3: jeder Ausgang von `voraussetzung` kommt vor. -/
theorem voraussetzung_beispiele :
    voraussetzung 34 true = .erfuellt ∧ voraussetzung 17 true = .betreiberZuJung ∧
    voraussetzung 34 false = .polizzennummerFehlt ∧ voraussetzung 17 false = .beidesFehlt := by
  decide

end AustrianLawLean.LFG.Registrierung
