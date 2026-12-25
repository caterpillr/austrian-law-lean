import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130
import AustrianLawLean.GewO.Vermoegensberatung136
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Kreditvermittlung (§§ 136e bis 136g GewO 1994)

Wann jemand einen Kredit vermittelt, was ‚unabhängiger Kreditmakler‘ heißt, und was für die Tätigkeit in anderen Staaten gilt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 136e (`NOR40177515`), § 136f (`NOR40177516`) und § 136g (`NOR40177517`) seit 29. März 2016. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 136e GewO 1994:**
  * § 136e Abs 1 Satz 1: „Kreditvermittlung ist die Vermittlung von Krediten im Sinne des § 136a Abs. 1 Z 2 lit. b sowie im Sinne des § 117 Abs. 2 Z 5.“
  * § 136e Abs 1 Satz 2: „Kein Kreditvermittler ist, wer lediglich Verbraucher direkt oder indirekt mit einem Kreditgeber oder Kreditvermittler in Kontakt bringt.“
  * § 136e Abs 2 Satz 1: „Kreditvermittlung übt aus, wer“
  * § 136e Abs 2 Z 1: „Kreditverträge vorstellt oder anbietet oder“
  * § 136e Abs 2 Z 2: „bei anderen als den unter Z 1 genannten Vorarbeiten oder anderen vorvertraglichen administrativen Tätigkeiten zum Abschluss von Kreditverträgen behilflich ist oder“
  * § 136e Abs 2 Z 3: „für den Kreditgeber Kreditverträge abschließt oder“
  * § 136e Abs 2 Z 4: „bei sonstigen Kreditierungen für den Kreditgeber handelt.“
  * § 136e Abs 2 Schlussteil Satz 1: „Bei der Anmeldung eines Gewerbes, das zur Ausübung von Tätigkeiten der Kreditvermittlung berechtigt, ist zusätzlich zu den Belegen gemäß § 339 Abs. 3 bekannt zu geben, ob der Gewerbetreibende die Tätigkeit als ungebundener oder gebundener Kreditvermittler (Abs. 3) ausübt.“
  * § 136e Abs 2 Schlussteil Satz 2: „Mit der Ausübung von Tätigkeiten der Kreditvermittlung darf der Anmelder der in Abs. 1 genannten Gewerbe erst ab der Eintragung in das Versicherungs- und Kreditvermittlerregister beginnen.“
  * § 136e Abs 3 Satz 1: „Ein gebundener Kreditvermittler ist, wer im Namen und unter der unbeschränkten und vorbehaltlosen Verantwortung“
  * § 136e Abs 3 Z 1: „nur eines Kreditgebers oder“
  * § 136e Abs 3 Z 2: „nur einer Gruppe von Kreditgebern, die zum Zweck der Erstellung eines konsolidierten Abschlusses im Sinne der Richtlinie 2013/34/EU über den Jahresabschluss, den konsolidierten Abschluss und damit verbundene Berichte von Unternehmen bestimmter Rechtsformen und zur Änderung der Richtlinie 2006/43/EG des Europäischen Parlaments und des Rates und zur Aufhebung der Richtlinien 78/660/EWG und 83/349/EWG des Rates, ABl. Nr. L 182 vom 29.06.2013 S. 19, zuletzt geändert durch die Richtlinie 2014/102/EU, ABl. Nr. L 334 vom 21.11.2014 S. 86, zu konsolidieren sind, oder“
  * § 136e Abs 3 Z 3: „nur einer Zahl von Kreditgebern oder Gruppen, die auf dem Markt keine Mehrheit darstellen, handelt.“
  * § 136e Abs 3 Schlussteil: „Alle anderen Kreditvermittler sind ungebundene Kreditvermittler.“
  * § 136e Abs 4: „Ein ungebundener Kreditvermittler darf sich im Geschäftsverkehr als … unabhängiger Kreditmakler … bezeichnen, wenn er keinerlei Vergütung von einem oder mehreren Kreditgebern erhält oder die Zahl der vom ungebundenen Kreditvermittler einbezogenen Kreditgeber auf dem Markt eine Mehrheit darstellt.“
* **§ 136f GewO 1994:**
  * § 136f Abs 1: „Jeder in Österreich niedergelassene Kreditvermittler, der erstmalig in einem oder mehreren Mitgliedstaaten der EU oder Vertragsstaaten des EWR im Rahmen des freien Dienstleistungsverkehrs oder im Rahmen der Errichtung eines Standortes tätig werden will, hat dies der Behörde mitzuteilen.“
  * § 136f Abs 2 Satz 1: „Innerhalb eines Monats nach der Mitteilung hat die Behörde den zuständigen Behörden der Aufnahmemitgliedstaaten die Absicht des Kreditvermittlers mitzuteilen.“
  * § 136f Abs 2 Satz 2: „In ihrer Mitteilung hat die Behörde die zuständigen Behörden der betreffenden Aufnahmemitgliedstaaten über die Kreditgeber, an die der Kreditvermittler gebunden ist, und darüber, ob die Kreditgeber unbeschränkt und vorbehaltlos für das Handeln des Kreditvermittlers haften, zu informieren.“
  * § 136f Abs 2 Satz 3: „Hinsichtlich Form und Inhalt der Mitteilungen sind die von der Europäischen Bankenaufsichtsbehörde (EBA) gegebenen Leitlinien zu berücksichtigen.“
  * § 136f Abs 3 Satz 1: „Die Behörde hat gleichzeitig mit der Mitteilung gemäß Abs. 2 den Kreditvermittler darüber zu verständigen, dass die Mitteilung erfolgt ist.“
  * § 136f Abs 3 Satz 2: „Zu diesem Zweck hat der Kreditvermittler der Behörde entsprechende Kontaktdaten bekannt zu geben.“
  * § 136f Abs 3 Satz 3: „Der Kreditvermittler darf seine Tätigkeit einen Monat nach dem Zeitpunkt aufnehmen, zu dem er von der Behörde von der Mitteilung verständigt worden ist.“
* **§ 136g GewO 1994:**
  * § 136g Abs 1 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat von anderen Mitgliedstaaten der EU oder Vertragsstaaten des EWR erhaltene Mitteilungen über Kreditvermittler aus einem anderen Mitgliedstaat der EU oder Vertragsstaat des EWR unverzüglich in das GISA (Versicherungs- und Kreditvermittlerregister) einzutragen.“
  * § 136g Abs 1 Satz 2: „Bei der Eintragung sind Tätigkeiten auf Grund der Niederlassungsfreiheit und auf Grund der Dienstleistungsfreiheit entsprechend zu kennzeichnen.“
  * § 136g Abs 2: „Bevor der Kreditvermittler seine Tätigkeit aufnimmt oder innerhalb von zwei Monaten nach Eingang der Mitteilung gemäß Abs. 1 hat der Bundesminister für Wissenschaft, Forschung und Wirtschaft dem Kreditvermittler erforderlichenfalls die Bedingungen mitzuteilen, die in Bereichen, die nicht durch das Unionsrecht harmonisiert sind, für die Ausübung dieser Tätigkeiten gelten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 136e bis 136g ist keine Rechtsprechung abgefragt.

## Befunde

* **Wer nur den Kontakt herstellt, vermittelt keinen Kredit (`kreditvermittlung_begriff`).**
* **‚Unabhängiger Kreditmakler‘ darf sich nur nennen, wer vom Kreditgeber nichts bekommt oder die Mehrheit des Marktes vergleicht (`gebunden_oder_ungebunden`).**
* **Im Ausland darf er erst einen Monat nach der Verständigung der Behörden mit den Daten beginnen (`ausland_kredit`).**

## Nicht modelliert

* @nicht-modelliert 10007517/p136f/abs2/satz3: Leitlinien der Europäischen Bankenaufsichtsbehörde.
* @nicht-modelliert 10007517/p136g/abs1/satz1: Registerführung des Ministers.
* @nicht-modelliert 10007517/p136g/abs1/satz2: Registerführung des Ministers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136e, 136f und 136g GewO | `kreditvermittlung_begriff`, `anmeldung_kreditvermittler`, `gebunden_oder_ungebunden`, `ausland_kredit`, `bedingungen_auslaender`, `grenztage_kredit`

namespace AustrianLawLean.GewO.Kreditvermittlung136e

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GewO.Sicherheitspersonal130 (Berechtigung ausW)
open AustrianLawLean.GewO.Vermoegensberatung136

/-- Beginn der gelesenen Fassung der §§ 136e bis 136g. -/
def fassung136e : Datum := ⟨2016, 3, 29⟩

/-- Was jemand im Zusammenhang mit einem Kredit tut. -/
inductive Kredithandlung where
  | vorstellenOderAnbieten
  /-- Z 2: andere Vorarbeiten oder vorvertragliche administrative Tätigkeiten zum Abschluss eines Kreditvertrags. -/
  | vorarbeiten
  | abschliessenFuerKreditgeber
  /-- Z 4: bei sonstigen Kreditierungen für den Kreditgeber handeln. -/
  | sonstigeKreditierungFuerKreditgeber
  /-- Nur den Verbraucher direkt oder indirekt mit einem Kreditgeber oder Kreditvermittler in Kontakt bringen. -/
  | nurKontaktHerstellen (mitVerbraucher : Bool)
  | andere
  deriving DecidableEq, Repr

/-- **§ 136e Abs 1 und 2 Z 1 bis 4:** Ist es Kreditvermittlung (im Sinne des § 136a Abs 1 Z 2 lit b und des § 117 Abs 2 Z 5)? Wer lediglich Verbraucher in Kontakt bringt, ist
    keiner. Bei anderen als Verbrauchern sagt der Satz nichts.
    * @key 10007517/p136e/abs1/satz1
    * @key 10007517/p136e/abs1/satz2
    * @key 10007517/p136e/abs2/satz1
    * @key 10007517/p136e/abs2/z1
    * @key 10007517/p136e/abs2/z2
    * @key 10007517/p136e/abs2/z3
    * @key 10007517/p136e/abs2/z4 -/
def istKreditvermittlung (tag : Datum) (h : Kredithandlung) : Option Wertung :=
  seit fassung136e tag (
    match h with
    | .vorstellenOderAnbieten | .vorarbeiten | .abschliessenFuerKreditgeber | .sonstigeKreditierungFuerKreditgeber => .ja
    | .nurKontaktHerstellen v => if v then .nein else .offen
    | .andere => .offen)

/-- Die Wahl, die bei der Anmeldung bekannt zu geben ist. -/
inductive Bindung136 where
  | gebunden
  | ungebunden
  deriving DecidableEq, Repr

/-- **§ 136e Schlussteil Satz 1:** Bei der Anmeldung sind die Belege nach § 339 Abs 3 beizulegen und bekannt zu geben, ob man gebunden oder ungebunden tätig ist.
    * @key 10007517/p136e/abs2/s1/satz1 -/
def anmeldungKreditvermittler (tag : Datum) (belege339 : Bool) (bekanntgabe : Option Bindung136) : Option Bool :=
  seit fassung136e tag (belege339 && bekanntgabe.isSome)

/-- **§ 136e Schlussteil Satz 2:** Beginn erst ab der Eintragung in das Versicherungs- und Kreditvermittlerregister.
    * @key 10007517/p136e/abs2/s1/satz2 -/
def beginnKreditvermittler (tag : Datum) (eintragung : Option Datum) : Option Bool :=
  seit fassung136e tag (abEintragung tag eintragung)

/-- Für wen ein Vermittler handelt. -/
inductive Kreditgeberzahl where
  | einKreditgeber
  | eineGruppe
  /-- Mehrere Kreditgeber oder Gruppen, die zusammen auf dem Markt keine Mehrheit darstellen. -/
  | mehrereOhneMehrheit
  | mitMehrheit
  deriving DecidableEq, Repr

/-- **§ 136e Abs 3:** Gebunden ist, wer im Namen und unter der unbeschränkten und vorbehaltlosen Verantwortung nur eines Kreditgebers, nur einer Konzerngruppe oder nur einer Zahl
    ohne Marktmehrheit handelt; ‚alle anderen‘ sind ungebunden.
    * @key 10007517/p136e/abs3/satz1
    * @key 10007517/p136e/abs3/z1
    * @key 10007517/p136e/abs3/z2
    * @key 10007517/p136e/abs3/z3
    * @key 10007517/p136e/abs3/s1 -/
def bindung (tag : Datum) (unbeschraenkteVerantwortung : Bool) (z : Kreditgeberzahl) : Option Bindung136 :=
  seit fassung136e tag (
    if unbeschraenkteVerantwortung && decide (z ≠ .mitMehrheit) then .gebunden else .ungebunden)

/-- **§ 136e Abs 4:** Ein ungebundener Vermittler darf sich ‚unabhängiger Kreditmakler‘ nennen, wenn er keine Vergütung von Kreditgebern erhält oder die einbezogenen Kreditgeber eine
    Marktmehrheit darstellen. Für gebundene gibt der Satz kein Recht.
    * @key 10007517/p136e/abs4 -/
def unabhaengigerKreditmakler (tag : Datum) (b : Bindung136) (keineVerguetungVonKreditgebern mehrheitDerKreditgeber : Wertung) : Option Berechtigung :=
  seit fassung136e tag (
    match b with
    | .gebunden => .ausDieserStelleNicht
    | .ungebunden => ausW (Wertung.oder keineVerguetungVonKreditgebern mehrheitDerKreditgeber))

/-- **§ 136f Abs 1:** Ein in Österreich niedergelassener Kreditvermittler teilt der Behörde mit, wenn er erstmals in einem anderen EU- oder EWR-Staat tätig werden will.
    * @key 10007517/p136f/abs1 -/
def mitteilungspflichtAusland (tag : Datum) (niedergelassenInOesterreich erstmalsImAusland : Bool) : Option Bool :=
  seit fassung136e tag (niedergelassenInOesterreich && erstmalsImAusland)

/-- **§ 136f Abs 2 Satz 1:** Die Behörde teilt den Aufnahmestaaten die Absicht innerhalb eines Monats nach der Mitteilung mit. Ein freier letzter Tag: offen.
    * @key 10007517/p136f/abs2/satz1 -/
def behoerdeInnerhalbMonat (tag mitteilung weiterleitung : Datum) : Option Wertung :=
  seit fassung136e tag (rechtzeitigMitOderOhneVerschiebung (mitteilung.plusMonate 1) weiterleitung)

/-- **§ 136f Abs 2 Satz 2:** Die Mitteilung nennt die Kreditgeber, an die der Vermittler gebunden ist, und ob sie unbeschränkt und vorbehaltlos haften.
    * @key 10007517/p136f/abs2/satz2 -/
def mitteilungsinhaltVollstaendig (tag : Datum) (kreditgeberGenannt haftungAngegeben : Bool) : Option Bool :=
  seit fassung136e tag (kreditgeberGenannt && haftungAngegeben)

/-- **§ 136f Abs 3:** Die Behörde verständigt den Vermittler; dieser darf seine Tätigkeit erst einen Monat nach dem Tag der Verständigung aufnehmen. Vor Ablauf `nein`, am Tag des
    Ablaufs selbst `offen`, danach `ja`. Ohne Verständigung nie.
    * @key 10007517/p136f/abs3/satz1
    * @key 10007517/p136f/abs3/satz2
    * @key 10007517/p136f/abs3/satz3 -/
def auslandBeginn (tag : Datum) (verstaendigung : Option Datum) : Option Wertung :=
  seit fassung136e tag (
    match verstaendigung with
    | none => .nein
    | some v =>
      let ende := v.plusMonate 1
      if Datum.lt ende tag then .ja else if Datum.lt tag ende then .nein else .offen)

/-- **§ 136g Abs 2:** Bedingungen in nicht harmonisierten Bereichen teilt der Bundesminister dem Vermittler aus dem Ausland ‚erforderlichenfalls‘ mit, ‚bevor … er seine Tätigkeit
    aufnimmt oder innerhalb von zwei Monaten nach Eingang‘. `ja`, wenn beides erfüllt ist, `nein`, wenn keines, sonst `offen` (ob das ‚oder‘ eine Wahl oder das frühere Ereignis
    meint). Ohne Erforderlichkeit ist nichts mitzuteilen.
    * @key 10007517/p136g/abs2 -/
def bedingungenRechtzeitig (tag eingang mitgeteilt : Datum) (aufnahme : Option Datum) (erforderlich : Wertung) : Option Wertung :=
  seit fassung136e tag (
    let vorher : Bool := match aufnahme with | some a => Datum.lt mitgeteilt a | none => true
    let frist := rechtzeitigMitOderOhneVerschiebung (eingang.plusMonate 2) mitgeteilt
    let w : Wertung :=
      if vorher && decide (frist = .ja) then .ja
      else if !vorher && decide (frist = .nein) then .nein else .offen
    Wertung.oder (Wertung.nicht erforderlich) w)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem kreditvermittlung_begriff :
    istKreditvermittlung tag0 .vorstellenOderAnbieten = some .ja ∧ istKreditvermittlung tag0 .vorarbeiten = some .ja ∧
    istKreditvermittlung tag0 .abschliessenFuerKreditgeber = some .ja ∧ istKreditvermittlung tag0 .sonstigeKreditierungFuerKreditgeber = some .ja ∧
    istKreditvermittlung tag0 (.nurKontaktHerstellen true) = some .nein ∧ istKreditvermittlung tag0 (.nurKontaktHerstellen false) = some .offen ∧
    istKreditvermittlung tag0 .andere = some .offen := by decide

theorem anmeldung_kreditvermittler :
    anmeldungKreditvermittler tag0 true (some .gebunden) = some true ∧ anmeldungKreditvermittler tag0 true none = some false ∧
    anmeldungKreditvermittler tag0 false (some .gebunden) = some false ∧
    beginnKreditvermittler tag0 none = some false ∧ beginnKreditvermittler tag0 (some ⟨2026, 1, 1⟩) = some true := by decide

theorem gebunden_oder_ungebunden :
    bindung tag0 true .einKreditgeber = some .gebunden ∧ bindung tag0 true .eineGruppe = some .gebunden ∧
    bindung tag0 true .mehrereOhneMehrheit = some .gebunden ∧ bindung tag0 true .mitMehrheit = some .ungebunden ∧
    bindung tag0 false .einKreditgeber = some .ungebunden ∧
    unabhaengigerKreditmakler tag0 .ungebunden .ja .nein = some .nebenrecht ∧ unabhaengigerKreditmakler tag0 .ungebunden .nein .ja = some .nebenrecht ∧
    unabhaengigerKreditmakler tag0 .ungebunden .nein .nein = some .ausDieserStelleNicht ∧
    unabhaengigerKreditmakler tag0 .ungebunden .offen .nein = some .offen ∧
    unabhaengigerKreditmakler tag0 .gebunden .ja .ja = some .ausDieserStelleNicht := by decide

/-- Verständigung am 10. Jänner 2027: ab 11. Februar darf begonnen werden, am 10. Februar ist es offen, davor nicht. -/
theorem ausland_kredit :
    mitteilungspflichtAusland tag0 true true = some true ∧ mitteilungspflichtAusland tag0 false true = some false ∧
    mitteilungspflichtAusland tag0 true false = some false ∧
    behoerdeInnerhalbMonat tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = some .ja ∧ behoerdeInnerhalbMonat tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = some .nein ∧
    mitteilungsinhaltVollstaendig tag0 true false = some false ∧ mitteilungsinhaltVollstaendig tag0 true true = some true ∧
    auslandBeginn ⟨2027, 2, 9⟩ (some ⟨2027, 1, 10⟩) = some .nein ∧ auslandBeginn ⟨2027, 2, 10⟩ (some ⟨2027, 1, 10⟩) = some .offen ∧
    auslandBeginn ⟨2027, 2, 11⟩ (some ⟨2027, 1, 10⟩) = some .ja ∧ auslandBeginn tag0 none = some .nein := by decide +kernel

theorem bedingungen_auslaender :
    bedingungenRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) .ja = some .ja ∧
    bedingungenRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 3, 8⟩ (some ⟨2027, 3, 1⟩) .ja = some .nein ∧
    bedingungenRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 3, 8⟩ none .ja = some .offen ∧
    bedingungenRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 3, 8⟩ (some ⟨2027, 3, 1⟩) .nein = some .ja := by decide +kernel

theorem fassungsgrenzen_136e_g :
    istKreditvermittlung ⟨2016, 3, 28⟩ .andere = none ∧ (istKreditvermittlung ⟨2016, 3, 29⟩ .andere).isSome = true := by decide

/-- Jede Funktion antwortet ab dem Beginn ihrer Fassung und am Tag davor nicht. -/
theorem grenztage_kredit :
    (anmeldungKreditvermittler ⟨2016, 3, 28⟩ true none).isNone = true ∧ (anmeldungKreditvermittler ⟨2016, 3, 29⟩ true none).isSome = true ∧
    (beginnKreditvermittler ⟨2016, 3, 28⟩ none).isNone = true ∧ (beginnKreditvermittler ⟨2016, 3, 29⟩ none).isSome = true ∧
    (bindung ⟨2016, 3, 28⟩ true .mitMehrheit).isNone = true ∧ (bindung ⟨2016, 3, 29⟩ true .mitMehrheit).isSome = true ∧
    (unabhaengigerKreditmakler ⟨2016, 3, 28⟩ .gebunden .ja .ja).isNone = true ∧ (unabhaengigerKreditmakler ⟨2016, 3, 29⟩ .gebunden .ja .ja).isSome = true ∧
    (mitteilungspflichtAusland ⟨2016, 3, 28⟩ true true).isNone = true ∧ (mitteilungspflichtAusland ⟨2016, 3, 29⟩ true true).isSome = true ∧
    (behoerdeInnerhalbMonat ⟨2016, 3, 28⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩).isNone = true ∧ (behoerdeInnerhalbMonat ⟨2016, 3, 29⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩).isSome = true ∧
    (mitteilungsinhaltVollstaendig ⟨2016, 3, 28⟩ true true).isNone = true ∧ (mitteilungsinhaltVollstaendig ⟨2016, 3, 29⟩ true true).isSome = true ∧
    (auslandBeginn ⟨2016, 3, 28⟩ none).isNone = true ∧ (auslandBeginn ⟨2016, 3, 29⟩ none).isSome = true ∧
    (bedingungenRechtzeitig ⟨2016, 3, 28⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ none .ja).isNone = true ∧ (bedingungenRechtzeitig ⟨2016, 3, 29⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ none .ja).isSome = true := by decide +kernel

/-- Zwei Monate ab Eingang und der Tag der Aufnahme selbst. -/
theorem bedingungen_raender :
    bedingungenRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 20⟩ none .ja = some .ja ∧
    bedingungenRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) .ja = some .offen := by decide +kernel

end AustrianLawLean.GewO.Kreditvermittlung136e
