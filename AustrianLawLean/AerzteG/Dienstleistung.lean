import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ärztegesetz 1998: Vorübergehende Dienstleistung (§ 37)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 37 (`NOR40243888`). Die Bestimmung setzt Art 5 bis 9 der Richtlinie 2005/36/EG um; die Richtlinie wurde hier nicht
gelesen.

Zitate:
* **§ 37 Abs 1** (Auszug): Die Dienstleistung liegt vor, „wenn die ärztliche Tätigkeit vorübergehend und gelegentlich
  erfolgt“; das ist im Einzelfall nach Dauer, Häufigkeit, Wiederkehr und Kontinuität zu beurteilen.
* **§ 37 Abs 3** (Auszug): „Vor der erstmaligen Erbringung einer Dienstleistung, die einen vorübergehenden Aufenthalt in
  Österreich erfordert“ ist schriftlich Meldung zu erstatten.
* **§ 37 Abs 4:** „Die Meldung gemäß Abs. 3 ist einmal jährlich, gerechnet ab dem Datum des Eingangs der Meldung bei
  der Österreichischen Ärztekammer, zu erneuern, wenn der Dienstleistungserbringer weiter beabsichtigt, während des
  betreffenden Jahres Dienstleistungen in Österreich zu erbringen.“
* **§ 37 Abs 8** (Auszug): Die Dienstleistung darf in Fällen des Abs. 5 „nach positiver Entscheidung der
  Österreichischen Ärztekammer oder, wenn keine Entscheidung erfolgt, nach Ablauf der in den Abs. 6 und 7 angeführten
  Fristen“, sonst „nach Meldung und Eingang der vollständigen und mangelfreien Unterlagen gemäß Abs. 3 aufgenommen
  werden.“

## Rechtsprechung

OGH (Rechtssätze): „ÄrzteG §37“ nur ein Treffer zur Klagebefugnis der Ärztekammer, nicht einschlägig. VwGH:
„ÄrzteG 1998 §37“ 0 Treffer.

## Spannungen

### Wann der Feststellungsbescheid zu erlassen ist

**Art:** Wortlaut. **Wortlaut:** § 37 Abs 10 Satz 3: „Wenn der Dienstleistungserbringer die Tätigkeit nicht auf das
Ausmaß einer Dienstleistungserbringung gemäß Abs. 1 reduziert und zugleich die Eintragung in die Ärzteliste gemäß § 27
beantragt“. Das „nicht“ kann nur das Reduzieren verneinen oder beides zusammen; nach Satz 2 soll sich gerade eintragen
lassen, wer im selben Ausmaß weiterarbeiten will. **Modell:** Wer reduziert hat, bekommt den Bescheid nicht; wer nicht
reduziert, bei dem ist es offen, ob mit oder ohne Antrag (`feststellungsbescheidUnzulaessig`).

## Annahmen

* „Vorübergehend und gelegentlich“ ist Wertung.
* Die Fristen „innerhalb eines Monats“ und „zwei Monate“ enden mit dem Tag gleicher Zahl; auf freien Tagen ist der
  Folgewerktag offen.
* Zur jährlichen Erneuerung: Die Erneuerung ist bis zum Tag ein Jahr nach dem Eingang rechtzeitig.

## Nicht modelliert

Die Auskünfte im Binnenmarkt-Informationssystem und die Organisation der Eignungsprüfung.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p37/abs2/satz3: Anzeige an die Behörde des Herkunftsstaates bei Verstößen`
* `@nicht-modelliert 10011138/p37/abs3/s1/satz2: Auskunftsmöglichkeit der Ärztekammer beim Niederlassungsstaat`
* `@nicht-modelliert 10011138/p37/abs4/satz2: Neuvorlage der Urkunden bei wesentlicher Änderung; was wesentlich ist, entscheidet der Einzelfall`
* `@nicht-modelliert 10011138/p37/abs6/s1/satz2: Unterrichtung über Gründe und Zeitplan bei Schwierigkeiten`
* `@nicht-modelliert 10011138/p37/abs7/satz2: Untersagung mit Bescheid nach nicht bestandener Eignungsprüfung`
* `@nicht-modelliert 10011138/p37/abs9/satz1: Eintragung mit Hinweis in die Ärzteliste`
* `@nicht-modelliert 10011138/p37/abs9/satz2: Löschung bei Wegfall einer Voraussetzung`
* `@nicht-modelliert 10011138/p37/abs9/satz3-4: keine Kammerzugehörigkeit, § 27 nicht anzuwenden`
* `@nicht-modelliert 10011138/p37/abs10/satz1: Vorlage von Unterlagen zur Beurteilung des Umfangs auf Anforderung`
* `@nicht-modelliert 10011138/p37/abs10a: Auskunftsmöglichkeiten der Ärztekammer im Binnenmarkt-Informationssystem`
* `@nicht-modelliert 10011138/p37/abs11: Organisation und Entgelt der Eignungsprüfung`
-/

-- Modultabelle: § 37 ÄrzteG (vorübergehende Dienstleistung: Meldung, Erneuerung, Nachprüfung, Beginn) | `aerzteg_dienstleistung_erst_nach_meldung`, `aerzteg_dienstleistung_jaehrlich_erneuern`, `aerzteg_keine_entscheidung_beginn_nach_fristablauf`

namespace AustrianLawLean.AerzteG.Dienstleistung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p37/abs1/satz1, 10011138/p37/abs1/satz2
    § 37 Abs 1: Staatsangehörige aus EU, EWR oder der Schweiz, die den Beruf in einem anderen dieser Staaten rechtmäßig
    ausüben, dürfen vom ausländischen Berufssitz aus vorübergehend und gelegentlich (Wertung) tätig werden. Fehlt eine
    der Voraussetzungen, hilft § 37 nicht. -/
def dienstleistungMoeglich (ewrOderSchweiz rechtmaessigImAnderenStaat : Bool) (voruebergehendGelegentlich : Wertung) :
    Wertung :=
  (Wertung.ofBool (ewrOderSchweiz && rechtmaessigImAnderenStaat)).und voruebergehendGelegentlich

/-- @key 10011138/p37/abs2/satz1, 10011138/p37/abs2/satz2
    § 37 Abs 2: Berufspflichten und Disziplinarrecht gelten, und die nötigen Sprachkenntnisse müssen vorhanden sein. -/
def dienstleisterPflichtgemaess (berufspflichtenEingehalten sprachkenntnisse : Bool) : Bool :=
  berufspflichtenEingehalten && sprachkenntnisse

/-- Die Urkunden zur Meldung (§ 37 Abs 3 Z 1 bis 5). -/
structure Meldeurkunden where
  /-- Z 1: Nachweis der Staatsangehörigkeit. -/
  staatsangehoerigkeit : Bool
  /-- Z 2: Bescheinigung der Niederlassung, keine Untersagung, keine Vorstrafen. -/
  niederlassungsbescheinigung : Bool
  /-- Z 3: Qualifikationsnachweis. -/
  qualifikation : Bool
  /-- Z 4: Berufshaftpflichtversicherung nach § 52d. -/
  haftpflicht : Bool
  /-- Z 5: Erklärung über die Deutschkenntnisse. -/
  deutschErklaerung : Bool
  /-- Original oder beglaubigte Abschrift. -/
  originalOderBeglaubigt : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p37/abs3/z1-5, 10011138/p37/abs3/s1/satz1
    § 37 Abs 3: Die Meldung ist mit allen fünf Urkunden, im Original oder beglaubigt, vollständig. -/
def meldungVollstaendig (u : Meldeurkunden) : Bool :=
  u.staatsangehoerigkeit && u.niederlassungsbescheinigung && u.qualifikation && u.haftpflicht && u.deutschErklaerung &&
    u.originalOderBeglaubigt

/-- @key 10011138/p37/abs3/satz1
    § 37 Abs 3: Vor der erstmaligen Dienstleistung mit vorübergehendem Aufenthalt ist zu melden; ohne Aufenthalt in
    Österreich sagt die Stelle nichts (offen). `.nein` heißt nur: keine Erstmeldung; die jährliche Erneuerung nach Abs 4
    rechnet `erneuerungRechtzeitig`. -/
def meldepflichtVorBeginn (erstmalig aufenthaltErforderlich : Bool) : Wertung :=
  if aufenthaltErforderlich then Wertung.ofBool erstmalig else .offen

/-- @key 10011138/p37/abs4/satz1
    § 37 Abs 4: Wer weiter Dienstleistungen erbringen will, erneuert die Meldung jährlich ab Eingang. -/
def erneuerungRechtzeitig (eingang erneuerung : Datum) : Wertung :=
  if Datum.lt erneuerung eingang then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre eingang 1) erneuerung

/-- @key 10011138/p37/abs5/satz1, 10011138/p37/abs5/z1, 10011138/p37/abs5/z2
    § 37 Abs 5: Vor Aufnahme ist die Qualifikation nachzuprüfen, wenn das zum Schutz der Gesundheit erforderlich ist
    (Wertung) und keine Qualifikation nach § 5 oder § 5a Abs 1a nachgewiesen wird. -/
def nachpruefungErforderlich (gesundheitsschutzErfordert : Wertung) (qualifikation5oder5a : Bool) : Wertung :=
  gesundheitsschutzErfordert.und (Wertung.ofBool (!qualifikation5oder5a))

/-- @key 10011138/p37/abs6/satz1, 10011138/p37/abs6/z1-2, 10011138/p37/abs6/s1/satz1
    § 37 Abs 6: Die Ärztekammer unterrichtet innerhalb eines Monats nach vollständiger Meldung über den Verzicht auf
    die Nachprüfung oder über deren Ergebnis. -/
def unterrichtungRechtzeitig (vollstaendig unterrichtet : Datum) : Wertung :=
  if Datum.lt unterrichtet vollstaendig then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vollstaendig 1) unterrichtet

/-- @key 10011138/p37/abs6/s1/satz3
    § 37 Abs 6: Die Nachprüfung ist spätestens zwei Monate nach Vorlage der vollständigen Unterlagen zu entscheiden. -/
def nachpruefungRechtzeitig (vollstaendig entschieden : Datum) : Wertung :=
  if Datum.lt entschieden vollstaendig then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vollstaendig 2) entschieden

/-- @key 10011138/p37/abs7/satz1
    § 37 Abs 7: Wesentlicher Unterschied mit Gesundheitsgefährdung: Innerhalb eines Monats ab Zustellung ist eine
    Eignungsprüfung zu ermöglichen. Letzter Tag. -/
def eignungspruefungBis (zustellung : Datum) (wesentlicherUnterschied gesundheitsgefaehrdung : Bool) :
    Option Datum :=
  if wesentlicherUnterschied && gesundheitsgefaehrdung then some (Datum.plusMonate zustellung 1) else none

/-- Der Stand des Nachprüfungsverfahrens für den Beginn (§ 37 Abs 8 Z 1). -/
inductive Nachpruefung where
  /-- Keine Nachprüfung (Abs 5 trifft nicht zu). -/
  | keine
  /-- Positive Entscheidung. -/
  | positiv
  /-- Negative Entscheidung; eine bestandene Eignungsprüfung (Abs 7) ist danach eine positive. -/
  | negativ
  /-- Keine Entscheidung; `fristenAbgelaufen`: die Fristen der Abs 6 und 7 sind abgelaufen. -/
  | ohneEntscheidung (fristenAbgelaufen : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p37/abs8/z1, 10011138/p37/abs8/z2, 10011138/p37/abs8/s1, 10011138/p37/abs8/satz1
    § 37 Abs 8: Ab wann darf begonnen werden? Im Fall des Abs 5 nach positiver Entscheidung oder ohne Entscheidung nach
    Ablauf der Fristen; sonst nach Meldung und Eingang vollständiger Unterlagen. Die Meldung braucht es immer (Abs 3);
    ohne sie laufen auch die Fristen der Abs 6 und 7 nicht. -/
def aufnahmeErlaubt (n : Nachpruefung) (meldungMitUnterlagenEingegangen : Bool) : Wertung :=
  match n with
  | .keine => Wertung.ofBool meldungMitUnterlagenEingegangen
  | .positiv => Wertung.ofBool meldungMitUnterlagenEingegangen
  | .negativ => .nein
  | .ohneEntscheidung f => Wertung.ofBool (f && meldungMitUnterlagenEingegangen)

/-- @key 10011138/p37/abs10/satz2, 10011138/p37/abs10/satz3
    § 37 Abs 10: Stellt die Ärztekammer mit Bescheid fest, dass die weitere Tätigkeit unter den gegebenen Bedingungen
    nicht zulässig ist? Nicht, wenn die Tätigkeit vorübergehend und gelegentlich ist oder darauf reduziert wurde; sonst
    offen (siehe Spannungen). Wer im selben Ausmaß weiterarbeiten will, braucht die Eintragung nach § 27. -/
def feststellungsbescheidUnzulaessig (voruebergehendGelegentlich reduziert : Bool) : Wertung :=
  if voruebergehendGelegentlich || reduziert then .nein else .offen

/-! ## Befunde -/

/-- Ohne Nachprüfung darf erst nach Meldung und vollständigen Unterlagen begonnen werden. -/
theorem aerzteg_dienstleistung_erst_nach_meldung :
    aufnahmeErlaubt .keine false = .nein ∧ aufnahmeErlaubt .keine true = .ja := by
  decide

/-- Die Meldung ist jährlich ab Eingang zu erneuern: Eingang 2. März 2027, Erneuerung bis 2. März 2028. -/
theorem aerzteg_dienstleistung_jaehrlich_erneuern :
    erneuerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ = .ja ∧ erneuerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ = .nein ∧
    erneuerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ erneuerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen := by
  decide +kernel

/-- Entscheidet die Kammer nicht, darf nach Ablauf der Fristen begonnen werden, vorher nicht; ohne Meldung nie. -/
theorem aerzteg_keine_entscheidung_beginn_nach_fristablauf :
    aufnahmeErlaubt (.ohneEntscheidung true) true = .ja ∧ aufnahmeErlaubt (.ohneEntscheidung false) true = .nein ∧
    aufnahmeErlaubt (.ohneEntscheidung true) false = .nein ∧ aufnahmeErlaubt .negativ true = .nein ∧
    aufnahmeErlaubt .positiv true = .ja ∧ aufnahmeErlaubt .positiv false = .nein := by
  decide

example :
    dienstleistungMoeglich true true .ja = .ja ∧ dienstleistungMoeglich false true .ja = .nein ∧
    dienstleistungMoeglich true false .ja = .nein ∧ dienstleistungMoeglich true true .offen = .offen ∧
    dienstleisterPflichtgemaess true true = true ∧ dienstleisterPflichtgemaess false true = false ∧
    dienstleisterPflichtgemaess true false = false ∧
    meldungVollstaendig ⟨true, true, true, true, true, true⟩ = true ∧
    meldungVollstaendig ⟨false, true, true, true, true, true⟩ = false ∧
    meldungVollstaendig ⟨true, false, true, true, true, true⟩ = false ∧
    meldungVollstaendig ⟨true, true, false, true, true, true⟩ = false ∧
    meldungVollstaendig ⟨true, true, true, false, true, true⟩ = false ∧
    meldungVollstaendig ⟨true, true, true, true, false, true⟩ = false ∧
    meldungVollstaendig ⟨true, true, true, true, true, false⟩ = false ∧
    meldepflichtVorBeginn true true = .ja ∧ meldepflichtVorBeginn false true = .nein ∧
    meldepflichtVorBeginn true false = .offen ∧
    nachpruefungErforderlich .ja false = .ja ∧ nachpruefungErforderlich .ja true = .nein ∧
    nachpruefungErforderlich .nein false = .nein ∧ nachpruefungErforderlich .offen false = .offen ∧
    feststellungsbescheidUnzulaessig false false = .offen ∧ feststellungsbescheidUnzulaessig true false = .nein ∧
    feststellungsbescheidUnzulaessig false true = .nein := by
  decide

/-- Beispiele (§ 37 Abs 6 und 7): vollständig am 2. März 2027: Unterrichtung bis 2. April, Entscheidung der Nachprüfung
    bis 2. Mai (Sonntag, Folgetag offen). -/
example :
    unterrichtungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 2⟩ = .ja ∧ unterrichtungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 3⟩ = .nein ∧
    unterrichtungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    nachpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 5, 2⟩ = .ja ∧ nachpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 5, 3⟩ = .offen ∧
    nachpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 5, 4⟩ = .nein ∧ nachpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    eignungspruefungBis ⟨2027, 3, 2⟩ true true = some ⟨2027, 4, 2⟩ ∧ eignungspruefungBis ⟨2027, 3, 2⟩ true false = none ∧
    eignungspruefungBis ⟨2027, 3, 2⟩ false true = none := by
  decide +kernel

/-- Am Tag der vollständigen Meldung selbst ist Unterrichtung oder Entscheidung rechtzeitig. -/
example :
    unterrichtungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ nachpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja := by
  decide +kernel

end AustrianLawLean.AerzteG.Dienstleistung
