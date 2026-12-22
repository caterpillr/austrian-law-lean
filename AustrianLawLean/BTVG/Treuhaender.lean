import AustrianLawLean.BTVG.Sicherung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauträgervertrag: Treuhänder, Feststellung des Baufortschritts, Haftpflicht der Sachverständigen (§§ 12 und 13 BTVG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 12 (`NOR40154426`) ab 1. 9. 2013, § 13 (`NOR40097194`) ab 1. 7. 2008.

Gerechnet wird das Recht für Bauträgerverträge, die nach dem 30. Juni 2008 abgeschlossen werden (`BTVG.Uebergang.regime`); die Änderungen
an § 12 durch BGBl. I Nr. 58/2010 und Nr. 159/2013 betreffen die Bezeichnungen (Insolvenzverfahren statt Konkurs- oder
Ausgleichsverfahren; Rechtsanwalts-Gesellschaft statt Rechtsanwalts-Partnerschaft) und haben keine eigene Übergangsregel (§ 18 Abs 7
und 8).

Zitate:
* **§ 12 Abs 1 Satz 1 BTVG:** „Der Bauträger ist verpflichtet, spätestens bei der Unterfertigung des Bauträgervertrags einen Treuhänder zu bestellen, dessen Tätigkeit erst mit dem Ende der Sicherungspflicht des Bauträgers (§ 7 Abs. 5) dem jeweiligen Erwerber gegenüber endet.“
* **§ 12 Abs 1 Satz 2 BTVG:** „Auf die Bestellung des Treuhänders kann nur verzichtet werden, wenn für alle allfälligen Rückforderungsansprüche des Erwerbers eine schuldrechtliche Sicherung (§ 8) bestellt wird.“
* **§ 12 Abs 2 BTVG:** „Als Treuhänder kann nur ein Rechtsanwalt (eine Rechtsanwalts-Gesellschaft) oder ein Notar bestellt werden.“
* **§ 12 Abs 3 Satz 1 BTVG:** „Der Treuhänder hat außer den Verpflichtungen aus diesem Bundesgesetz, aus anderen Vorschriften oder aus Vertrag insbesondere die Pflicht,“
* **§ 12 Abs 3 Z 1 Satz 1 BTVG:** „den Erwerber über die Natur des Vertrags und die wesentlichen Vertragspunkte in rechtlicher Hinsicht zu belehren, insbesondere“
* **§ 12 Abs 3 Z 1 lit a BTVG:** „über die nach dem Vertrag zur Verfügung stehenden Möglichkeiten der Sicherung (§ 7) einschließlich der jeweiligen Rechtsfolgen für den Fall der Eröffnung eines Insolvenzverfahrens über das Vermögen des Bauträgers sowie“
* **§ 12 Abs 3 Z 1 lit b BTVG:** „über den Haftrücklass (§ 4 Abs. 4) und seine Rechtsfolgen, und“
* **§ 12 Abs 3 Z 2 BTVG:** „die Erfüllung der Sicherungspflicht des Bauträgers nach diesem Bundesgesetz zu überwachen und“
* **§ 12 Abs 3 Z 3 BTVG:** „dem Erwerber über die von ihm entgegengenommenen Zahlungen entweder laufend, mindestens aber jährlich nach Abschluß des Kalenderjahrs spätestens zum 31. Jänner des Folgejahrs Rechnung zu legen und“
* **§ 12 Abs 3 Z 4 BTVG:** „dafür zu sorgen, dass der Erwerber Zahlungen nur auf Konten entrichtet, über die der Treuhänder verfügungsberechtigt ist und die durch die Abwicklung über ein Kreditinstitut nach § 109a Abs. 5 Notariatsordnung bzw. in einer Treuhandeinrichtung der jeweiligen Rechtsanwaltskammer abgesichert sind.“
* **§ 12 Abs 4 BTVG:** „Bei der grundbücherlichen Sicherstellung (§ 9) hat der Treuhänder die vertraglichen und grundbuchsrechtlichen Voraussetzungen, insbesondere das Vorhandensein von Freistellungsverpflichtungen der Hypothekargläubiger (§ 9 Abs. 3), zu prüfen und den Erwerber bei der Einhaltung des Ratenplans durch Überwachung des Baufortschritts zu unterstützen.“
* **§ 12 Abs 5 BTVG:** „Bei der pfandrechtlichen Sicherung (§ 11) hat der Treuhänder die vertraglichen, die grundbuchsrechtlichen und die wertmäßigen Voraussetzungen für die Deckung allfälliger Rückforderungsansprüche zu prüfen.“
* **§ 12 Abs 6 BTVG:** „Im Fall einer längerfristigen Verhinderung des Treuhänders hat das Bezirksgericht, in dessen Sprengel die Liegenschaft liegt, im Verfahren außer Streitsachen auf Antrag des Bauträgers oder eines Erwerbers einen anderen Treuhänder zu bestellen, sofern weder im Bauträgervertrag für diesen Fall Vorsorge getroffen worden ist noch sich die Beteiligten in angemessener Frist einigen.“
* **§ 13 Abs 1 Satz 1 BTVG:** „Der Abschluß eines Bauabschnitts (§ 10 Abs. 2) ist nach dem Fertigstellungsgrad der Hauptanlage zu beurteilen.“
* **§ 13 Abs 1 Satz 2 BTVG:** „Bei mehreren selbständigen Bauwerken ist der Fertigstellungsgrad desjenigen Bauwerks maßgeblich, auf das sich der Anspruch des Erwerbers bezieht.“
* **§ 13 Abs 2 Satz 1 BTVG:** „Zur Feststellung des Abschlusses des jeweiligen Bauabschnitts kann der Treuhänder einen für den Hochbau zuständigen Ziviltechniker, einen allgemein beeideten und gerichtlich zertifizierten Sachverständigen für das Bauwesen oder eine im Rahmen der Förderung des Vorhabens tätige inländische Gebietskörperschaft beiziehen.“
* **§ 13 Abs 2 Satz 2 BTVG:** „Diese haften dem Erwerber unmittelbar; sie gelten nicht als Erfüllungsgehilfen des Treuhänders.“
* **§ 13 Abs 3 Satz 1 BTVG:** „Zur Feststellung der ausreichenden Deckung eines vom Bauträger gemäß § 11 angebotenen Pfandrechts sowie zur Feststellung des Wertes der zu bebauenden Liegenschaft im Sinn des § 10 Abs. 3 kann der Treuhänder einen allgemein beeideten und gerichtlich zertifizierten Sachverständigen für das Immobilienwesen beiziehen.“
* **§ 13 Abs 3 Satz 2 BTVG:** „Dieser haftet dem Erwerber unmittelbar; er gilt nicht als Erfüllungsgehilfe des Treuhänders.“
* **§ 13 Abs 4 BTVG:** „Ziviltechniker und Sachverständige haben zur Deckung der gegen sie aus den in den Abs. 2 und 3 genannten Tätigkeiten entstehenden Schadenersatzansprüche eine Haftpflichtversicherung über eine Mindestversicherungssumme von 400 000 Euro für jeden Versicherungsfall bei einem zum Geschäftsbetrieb in Österreich berechtigten Versicherer abzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH (`Justiz`) zu `BTVG §12` (3 Treffer) und `§13` (1 Treffer), 22. 12. 2026. VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum
Suchwort ‚BTVG‘; Entscheidungstexte: VfGH 0, VwGH 9 (eine mit BTVG-Normen, Ra 2018/04/0175 zu § 2; die übrigen nicht gelesen).

* **OGH RS0134306** (8 Ob 174/22d, ECLI:AT:OGH0002:2023:RS0134306): »liegt nur vor, wenn der Treuhänder etwa wegen einer Erkrankung, eines
  Unglücksfalls oder des Entzugs seiner Berufsberechtigung an der Ausübung seiner Tätigkeit für längere Zeit gehindert ist.« Zu § 12 Abs 6;
  die Verhinderung bleibt Wertung (`ersatzTreuhaender`), die Beispiele des Rechtssatzes sind keine abschließende Liste.
* **OGH RS0132313** (6 Ob 173/18m, ECLI:AT:OGH0002:2018:RS0132313): »Der Treuhänder hat nicht nur die Überwachung der Erfüllung der
  Lastenfreistellungs­verpflichtung des Bauträgers gemäß § 9 Abs 3 BTVG, sondern auch die Prüfung und Überwachung sicherzustellen, ob die
  Sicherung, die vom Bauträger angeboten wird, tatsächlich „tauglich“ ist und bleibt.« Dazu (Sammelanderkonto statt Anderkonten je
  Erwerber: die Sicherung liegt nicht vor) siehe `kontoGenuegt`.
* **OGH RS0119104** (8 Ob 42/04s, ECLI:AT:OGH0002:2004:RS0119104, zu einer früheren Fassung): zur Kausalität unterlassener Belehrung
  (`BTVG.Sicherung`); nicht modelliert.
* **OGH RS0119703** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119703): »Wesentlich ist nur, ob die Zahlungen inhaltlich den gesetzlichen Vorgaben
  entsprechen.« Unter § 13 verzeichnet, zu § 10; in `BTVG.Ratenplan` verwertet.

## Befunde

* **Ein Treuhänder ist nur verzichtbar, wenn alle Rückforderungsansprüche schuldrechtlich gesichert sind** (`treuhaender_pflicht`).
* **Die jährliche Rechnungslegung endet spätestens am 31. Jänner des Folgejahrs;** fällt er auf einen Sonntag, rückt das Ende auf den Montag
  (`rechnung_31_jaenner_sonntag`: 31. Jänner 2027 ist ein Sonntag).

## Lesarten

* **§ 12 Abs 3 Z 3:** „spätestens zum 31. Jänner“ ist als Frist gerechnet, vor deren Ablauf zu handeln ist (Art 5 Fristenübereinkommen,
  `Grundlagen.Fristende`).
* **§ 13 Abs 4:** „Ziviltechniker und Sachverständige“ haben eine Haftpflichtversicherung; die Gebietskörperschaft nach Abs 2 ist nicht
  genannt, also nicht geregelt.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `pruefgegenstaende`: 11 gültige Mutanten, alle getötet.

## Nicht modelliert

* Was die Belehrung im Einzelnen enthalten muss und ob die Voraussetzungen erfüllt sind (Abs 3 Z 1, Abs 4, Abs 5: nur die Prüfgegenstände
  sind geführt), § 109a Notariatsordnung, die Zuständigkeit des Bezirksgerichts nach dem Liegenschaftssprengel im Verfahren außer Streitsachen
  als Verfahrensablauf.
* Die Höhe der Haftung der Prüfer und Sachverständigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13 BTVG, OGH RS0132313, RS0134306 | `treuhaender_pflicht`, `rechnung_31_jaenner_sonntag`, `versicherung_400000`

namespace AustrianLawLean.BTVG.Treuhaender

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open BTVG.Ratenplan (Abschnitt)

/-! ## Bestellung (§ 12 Abs 1, 2 und 6) -/

/-- § 12 Abs 1 Satz 2: Auf den Treuhänder kann „nur“ verzichtet werden, wenn für alle Rückforderungsansprüche eine schuldrechtliche
    Sicherung (§ 8) bestellt wird; dann darf verzichtet werden, sonst muss bestellt werden. -/
inductive Bestellung where
  | erforderlich
  | verzichtbar
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Ist ein Treuhänder zu bestellen? `alleSchuldrechtlichGesichert`: für alle allfälligen Rückforderungsansprüche besteht eine
    Sicherung nach § 8.
    @key p12/abs1/satz2 -/
def treuhaenderBestellung (alleSchuldrechtlichGesichert : Bool) : Bestellung :=
  if alleSchuldrechtlichGesichert then .verzichtbar else .erforderlich

/-- § 12 Abs 1: nur bei lückenloser Sicherung nach § 8 verzichtbar. -/
theorem treuhaender_pflicht :
    treuhaenderBestellung false = .erforderlich ∧ treuhaenderBestellung true = .verzichtbar := by decide

/-- § 12 Abs 1 Satz 1: „spätestens bei der Unterfertigung“ (Tage als fortlaufende Nummern) und die Tätigkeit dauert bis zum Ende der
    Sicherungspflicht (§ 7 Abs 5): `ja`, wenn rechtzeitig bestellt.
    @key p12/abs1/satz1 -/
def bestelltRechtzeitig (bestellungTag unterfertigungTag : Nat) : Bool := decide (bestellungTag ≤ unterfertigungTag)

/-- § 12 Abs 1 Satz 1: am Tag der Unterfertigung noch rechtzeitig, einen Tag später nicht. -/
theorem bestellung_grenze : bestelltRechtzeitig 10 10 = true ∧ bestelltRechtzeitig 11 10 = false := by decide

/-- § 12 Abs 1 Satz 1: Endet die Tätigkeit des Treuhänders für diesen Erwerber? Erst mit dem Ende der Sicherungspflicht. -/
def taetigkeitBeendet (fertigUebergeben rechtsstellungGesichert : Bool) : Bool :=
  BTVG.Sicherung.sicherungspflichtBeendet fertigUebergeben rechtsstellungGesichert

/-- § 12 Abs 1: ohne gesicherte Rechtsstellung dauert die Tätigkeit fort. -/
theorem taetigkeit_ende : taetigkeitBeendet true true = true ∧ taetigkeitBeendet true false = false := by decide

/-- Wer als Treuhänder in Betracht kommt. -/
inductive Beruf where
  | rechtsanwalt
  | rechtsanwaltsGesellschaft
  | notar
  | anderer
  deriving DecidableEq, Repr

/-- § 12 Abs 2: „nur“ Rechtsanwalt (Rechtsanwalts-Gesellschaft) oder Notar.
    @key p12/abs2 -/
def alsTreuhaenderZulaessig : Beruf → Bool
  | .anderer => false
  | _ => true

/-- § 12 Abs 2: nur die genannten Berufe. -/
theorem treuhaender_berufe :
    alsTreuhaenderZulaessig .rechtsanwalt = true ∧ alsTreuhaenderZulaessig .rechtsanwaltsGesellschaft = true ∧
    alsTreuhaenderZulaessig .notar = true ∧ alsTreuhaenderZulaessig .anderer = false := by decide

/-- § 12 Abs 6: Ersatzbestellung durch das Bezirksgericht. -/
structure Verhinderung where
  /-- „längerfristig verhindert“ (Wertung, RS0134306). -/
  laengerfristig : Wertung
  /-- Der Bauträgervertrag hat für den Fall Vorsorge getroffen. -/
  vorsorgeImVertrag : Bool
  /-- Die Beteiligten einigen sich in angemessener Frist (Wertung). -/
  einigungInAngemessenerFrist : Wertung
  /-- Antrag des Bauträgers oder eines Erwerbers liegt vor. -/
  antrag : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 6: Das Gericht hat auf Antrag einen anderen Treuhänder zu bestellen, wenn die Verhinderung längerfristig ist, der Vertrag
    nicht vorsorgt und die Beteiligten sich nicht einigen.
    @key p12/abs6 -/
def ersatzTreuhaender (v : Verhinderung) : Wertung :=
  if v.vorsorgeImVertrag || !v.antrag then .nein else v.laengerfristig.und v.einigungInAngemessenerFrist.nicht

/-- Verhindert, keine Vorsorge, keine Einigung, Antrag. -/
def musterVerhinderung : Verhinderung :=
  { laengerfristig := .ja, vorsorgeImVertrag := false, einigungInAngemessenerFrist := .nein, antrag := true }

/-- § 12 Abs 6: jede Voraussetzung zählt; eine feststehende Vorsorge schlägt die offene Verhinderung. -/
theorem ersatz_ausgaenge :
    ersatzTreuhaender musterVerhinderung = .ja ∧
    ersatzTreuhaender { musterVerhinderung with vorsorgeImVertrag := true, laengerfristig := .offen } = .nein ∧
    ersatzTreuhaender { musterVerhinderung with antrag := false } = .nein ∧
    ersatzTreuhaender { musterVerhinderung with einigungInAngemessenerFrist := .ja } = .nein ∧
    ersatzTreuhaender { musterVerhinderung with laengerfristig := .offen } = .offen ∧
    ersatzTreuhaender { musterVerhinderung with laengerfristig := .nein } = .nein := by decide

/-! ## Pflichten (§ 12 Abs 3 bis 5) -/

/-- § 12 Abs 3 Z 1 bis 4: die Pflichten, „außer“ den Verpflichtungen aus Gesetz, Vorschriften und Vertrag. -/
inductive Pflicht where
  /-- Z 1: Belehrung über Vertrag, Sicherungsmöglichkeiten (lit a, samt Insolvenzfolgen) und Haftrücklass (lit b). -/
  | belehrung
  /-- Z 2: Überwachung der Sicherungspflicht. -/
  | ueberwachung
  /-- Z 3: Rechnungslegung. -/
  | rechnungslegung
  /-- Z 4: Zahlungen nur auf Konten, über die der Treuhänder verfügt und die abgesichert sind. -/
  | konten
  deriving DecidableEq, Repr

/-- § 12 Abs 3: die vier Pflichten.
    @key p12/abs3/satz1
    @key p12/abs3/z1
    @key p12/abs3/z2 -/
def pflichten : List Pflicht := [.belehrung, .ueberwachung, .rechnungslegung, .konten]

/-- § 12 Abs 3: Festhalten der Liste (kein Rechtssatz): keine Pflicht doppelt, jede Pflicht genannt. -/
theorem pflichten_vollstaendig : pflichten.length = 4 ∧ pflichten.Nodup ∧ ∀ p : Pflicht, p ∈ pflichten := by
  refine ⟨rfl, by decide, fun p => by cases p <;> decide⟩

/-- § 12 Abs 3 Z 3: Rechnung „entweder laufend, mindestens aber jährlich nach Abschluß des Kalenderjahrs spätestens zum 31. Jänner des
    Folgejahrs“. `laufend`: laufend gelegt; gelegtTag: Tag der jährlichen Abrechnung (`Datum`), `jahr`: das abgelaufene Kalenderjahr;
    ‚w‘: Wertung zur Notifikation des Karfreitags. Das Ende rückt nach Art 5 des Fristenübereinkommens.
    @key p12/abs3/z3 -/
def rechnungRechtzeitig (w : Wertung) (laufend : Bool) (jahr : Nat) (gelegtAm : Datum) : Wertung :=
  if laufend then .ja else
  (Grundlagen.Fristende.Regel.zivilrecht.ende (Grundlagen.Fristende.argKalender w) (Datum.toTag ⟨jahr + 1, 1, 31⟩)).rechtzeitig
    gelegtAm.toTag

/-- § 12 Abs 3 Z 3: Der 31. Jänner 2027 ist ein Sonntag, die Abrechnung für 2026 am Montag, 1. Februar 2027, noch rechtzeitig, am 2. Februar
    nicht; für 2025 (31. Jänner 2026, Samstag) bis Montag, 2. Februar 2026; laufend abgerechnet ist immer gewahrt. -/
theorem rechnung_31_jaenner_sonntag :
    rechnungRechtzeitig .offen false 2026 ⟨2027, 2, 1⟩ = .ja ∧ rechnungRechtzeitig .offen false 2026 ⟨2027, 2, 2⟩ = .nein ∧
    rechnungRechtzeitig .offen false 2025 ⟨2026, 2, 2⟩ = .ja ∧ rechnungRechtzeitig .offen false 2025 ⟨2026, 2, 3⟩ = .nein ∧
    rechnungRechtzeitig .offen true 2026 ⟨2027, 6, 1⟩ = .ja := by decide

/-- § 12 Abs 3 Z 3: Für 2027 ist der 31. Jänner 2028 ein Montag; an ihm noch rechtzeitig, am Tag danach nicht. -/
theorem rechnung_31_jaenner_werktag :
    rechnungRechtzeitig .offen false 2027 ⟨2028, 1, 31⟩ = .ja ∧ rechnungRechtzeitig .offen false 2027 ⟨2028, 2, 1⟩ = .nein := by decide

/-- § 12 Abs 3 Z 4 mit RS0132313: Ein Konto genügt, wenn der Treuhänder darüber verfügungsberechtigt ist und die Abwicklung über ein
    Kreditinstitut nach § 109a Abs 5 NO bzw. die Treuhandeinrichtung der Rechtsanwaltskammer abgesichert ist; ein Sammelanderkonto
    anstatt getrennter Anderkonten je Erwerber genügt nach RS0132313 nicht.
    @key p12/abs3/z4 -/
def kontoGenuegt (treuhaenderVerfuegt abgesichert getrenntJeErwerber : Bool) : Bool :=
  treuhaenderVerfuegt && abgesichert && getrenntJeErwerber

/-- **Rechtsprechungssatz (OGH RS0132313, ECLI:AT:OGH0002:2018:RS0132313):** Ein Sammelanderkonto genügt nicht, auch wenn die übrigen
    Voraussetzungen erfüllt sind. -/
theorem sammelanderkonto_genuegt_nicht :
    kontoGenuegt true true false = false ∧ kontoGenuegt true true true = true ∧ kontoGenuegt false true true = false ∧
    kontoGenuegt true false true = false := by decide

/-- § 12 Abs 4 und 5: die Prüfgegenstände je Sicherungsart. -/
inductive Pruefgegenstand where
  | vertragliche
  | grundbuchsrechtliche
  /-- Freistellungsverpflichtungen der Hypothekargläubiger (§ 9 Abs 3). -/
  | freistellungen
  /-- Unterstützung beim Ratenplan durch Überwachung des Baufortschritts. -/
  | baufortschritt
  /-- Wertmäßige Voraussetzungen für die Deckung der Rückforderungsansprüche (§ 11). -/
  | wertmaessige
  deriving DecidableEq, Repr

/-- § 12 Abs 4 (grundbücherlich) und Abs 5 (pfandrechtlich); bei der schuldrechtlichen Sicherung nennt § 12 keine Prüfung.
    @key p12/abs4
    @key p12/abs5 -/
def pruefgegenstaende : BTVG.Sicherung.Art → List Pruefgegenstand
  | .grundbuecherlich => [.vertragliche, .grundbuchsrechtliche, .freistellungen, .baufortschritt]
  | .pfandrechtlich => [.vertragliche, .grundbuchsrechtliche, .wertmaessige]
  | .schuldrechtlich => []

/-- § 12 Abs 4 und 5: die Wertprüfung nur beim Pfandrecht, die Freistellungen und der Baufortschritt nur beim Grundbuch. -/
theorem pruefung_je_art :
    (.wertmaessige ∈ pruefgegenstaende .pfandrechtlich) ∧ (.wertmaessige ∉ pruefgegenstaende .grundbuecherlich) ∧
    (.baufortschritt ∈ pruefgegenstaende .grundbuecherlich) ∧ pruefgegenstaende .schuldrechtlich = [] := by decide

/-- § 12 Abs 4 und 5: Festhalten der Liste (kein Rechtssatz): die Prüfgegenstände beim Grundbuch und beim Pfandrecht. -/
theorem pruefgegenstaende_vollstaendig :
    pruefgegenstaende .grundbuecherlich = [.vertragliche, .grundbuchsrechtliche, .freistellungen, .baufortschritt] ∧
    pruefgegenstaende .pfandrechtlich = [.vertragliche, .grundbuchsrechtliche, .wertmaessige] := by decide

/-! ## Baufortschritt und Sachverständige (§ 13) -/

/-- § 13 Abs 1: Der Abschluss eines Bauabschnitts richtet sich nach dem Fertigstellungsgrad der Hauptanlage; bei mehreren selbständigen
    Bauwerken nach dem Bauwerk, auf das sich der Anspruch bezieht. `bauwerkDesAnspruchs = none`: nur ein Bauwerk.
    @key p13/abs1/satz1
    @key p13/abs1/satz2 -/
def massgeblicherAbschnitt (hauptanlage : Option Abschnitt) (bauwerkDesAnspruchs : Option (Option Abschnitt)) : Option Abschnitt :=
  match bauwerkDesAnspruchs with
  | some b => b
  | none => hauptanlage

/-- § 13 Abs 1 Satz 2: Bei mehreren Bauwerken zählt das eigene, auch wenn die übrigen weiter sind. -/
theorem massgebliches_bauwerk :
    massgeblicherAbschnitt (some .fassadeFenster) none = some .fassadeFenster ∧
    massgeblicherAbschnitt (some .fassadeFenster) (some (some .rohbauDach)) = some .rohbauDach ∧
    massgeblicherAbschnitt (some .fassadeFenster) (some none) = none := by decide

/-- § 13 Abs 2 und 3: wen der Treuhänder beiziehen kann. -/
inductive Person where
  /-- Ein ‚für den Hochbau zuständiger Ziviltechniker‘. -/
  | ziviltechnikerHochbau
  /-- Ein ‚allgemein beeideter und gerichtlich zertifizierter Sachverständiger für das Bauwesen‘. -/
  | sachverstaendigerBauwesen
  /-- „im Rahmen der Förderung des Vorhabens tätige inländische Gebietskörperschaft“. -/
  | foerderndeGebietskoerperschaft
  /-- Sachverständiger für das Immobilienwesen. -/
  | sachverstaendigerImmobilien
  deriving DecidableEq, Repr

/-- Wofür beigezogen wird. -/
inductive Zweck where
  /-- Abs 2: Feststellung des Bauabschnitts. -/
  | bauabschnitt
  /-- Abs 3: Deckung eines Pfandrechts nach § 11 oder Wert der Liegenschaft (§ 10 Abs 3). -/
  | wertOderPfanddeckung
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 1 und Abs 3 Satz 1: Darf der Treuhänder diese Person zu diesem Zweck beiziehen?
    @key p13/abs2/satz1
    @key p13/abs3/satz1 -/
def beiziehbar : Zweck → Person → Bool
  | .bauabschnitt, .ziviltechnikerHochbau => true
  | .bauabschnitt, .sachverstaendigerBauwesen => true
  | .bauabschnitt, .foerderndeGebietskoerperschaft => true
  | .wertOderPfanddeckung, .sachverstaendigerImmobilien => true
  | _, _ => false

/-- § 13 Abs 2 und 3: für den Wert nur der Immobiliensachverständige, für den Bauabschnitt nicht er. -/
theorem beiziehung_ausgaenge :
    beiziehbar .bauabschnitt .sachverstaendigerImmobilien = false ∧ beiziehbar .wertOderPfanddeckung .ziviltechnikerHochbau = false ∧
    beiziehbar .bauabschnitt .foerderndeGebietskoerperschaft = true ∧
    beiziehbar .wertOderPfanddeckung .sachverstaendigerImmobilien = true := by decide

/-- § 13 Abs 2: Für den Bauabschnitt taugen der Ziviltechniker und der Sachverständige für das Bauwesen. -/
theorem beiziehung_bauwesen :
    beiziehbar .bauabschnitt .ziviltechnikerHochbau = true ∧ beiziehbar .bauabschnitt .sachverstaendigerBauwesen = true := by decide

/-- § 13 Abs 2 Satz 2 und Abs 3 Satz 2: Die Beigezogenen „haften dem Erwerber unmittelbar“ und gelten „nicht als Erfüllungsgehilfen“ des
    Treuhänders; ohne Beiziehung zu diesem Zweck sagt der Satz nichts.
    @key p13/abs2/satz2
    @key p13/abs3/satz2 -/
def haftetUnmittelbar (z : Zweck) (p : Person) : Option Bool := if beiziehbar z p then some true else none

/-- § 13 Abs 2 und 3: unmittelbare Haftung genau für die nach dem Zweck Beigezogenen. -/
theorem haftung_unmittelbar :
    haftetUnmittelbar .bauabschnitt .ziviltechnikerHochbau = some true ∧
    haftetUnmittelbar .wertOderPfanddeckung .ziviltechnikerHochbau = none := by decide

/-- § 13 Abs 4: „Mindestversicherungssumme von 400 000 Euro für jeden Versicherungsfall“ für Ziviltechniker und Sachverständige (Fassung ab
    1. 7. 2008); für die Gebietskörperschaft ist nichts geregelt (`none`).
    @key p13/abs4 -/
def versicherungReicht (p : Person) (summeCent : Nat) : Option Bool :=
  match p with
  | .foerderndeGebietskoerperschaft => none
  | _ => some (decide (40000000 ≤ summeCent))

/-- § 13 Abs 4: 400 000 € reichen, ein Cent weniger nicht; die Gebietskörperschaft ist nicht erfasst. -/
theorem versicherung_400000 :
    versicherungReicht .ziviltechnikerHochbau 40000000 = some true ∧ versicherungReicht .sachverstaendigerBauwesen 39999999 = some false ∧
    versicherungReicht .sachverstaendigerImmobilien 40000000 = some true ∧
    versicherungReicht .foerderndeGebietskoerperschaft 0 = none := by decide

end AustrianLawLean.BTVG.Treuhaender
