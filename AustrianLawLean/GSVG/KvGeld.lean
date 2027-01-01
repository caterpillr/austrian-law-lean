import AustrianLawLean.ASVG.RezeptgebuehrAufwertung
import AustrianLawLean.GSVG.KvAnspruch
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# GSVG: Mutterschaft, Reisekosten, Service-Entgelt, Unterstützungsleistung und Krankengeld (§§ 102 bis 107)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 102 (`NOR40264398`),
§ 102a (`NOR40241507`), § 102b (`NOR40241508`), § 102c (`NOR40283220`), § 102d (`NOR40210905`), § 103 (`NOR12098585`), § 104 (`NOR40080787`),
§ 104a (`NOR40211377`), § 104b (`NOR40146871`), § 105 (`NOR40146866`), § 106 (`NOR40190636`), § 107 (`NOR40146868`). § 102c gilt seit 1. Jänner 2027.

**BGBl. I Nr. 147/2026** (§ 430 GSVG) ändert *§§ 76 Abs 1, 82 Abs 7, 102 Abs 5, 102a Abs 3 und 5* und fügt *§ 102c* ein. Die
Änderungen treten am 1. Jänner 2027 in Kraft; §§ 76 Abs 1, 102a Abs 3, 102a Abs 5 dritter und vierter Satz und 102c gelten für
Versicherungsfälle der Mutterschaft ab 1. Mai 2027, §§ 82 Abs 7 und 102 Abs 5 ab 1. August 2027. § 102a Abs 5 erster und zweiter
Satz (Betrag) gelten ab 1. Jänner 2027. *§ 104a* in der Fassung ab 1. Juli 2027 sieht keine rückwirkende Zahlung ab dem vierten
Tag mehr vor: Die Befristung der Regel nach BGBl. I Nr. 151/2017 (§ 370 GSVG) endet nach der Verordnung BGBl. II Nr. 242/2022
mit 30. Juni 2027. Die Fassungen ab 2027 sind hier nur wiedergegeben, soweit sie gerechnet sind.

Zitate:
* **§ 102a Abs 1 GSVG:** „für die Dauer der letzten acht Wochen vor der Entbindung, für den Entbindungstag selbst und für die
  ersten acht Wochen nach der Entbindung Betriebshilfe oder Wochengeld“.
* **§ 102a Abs 3 Satz 2 GSVG:** „an mindestens vier Tagen oder im Ausmaß von 20 Stunden in einer Woche“.
* **§ 104a Abs 1 GSVG:** „ab dem 43. Tag der Arbeitsunfähigkeit rückwirkend vom 4. Tag der Arbeitsunfähigkeit an“.
* **§ 106 Abs 1 GSVG:** „gebührt vom vierten Tag der Arbeitsunfähigkeit an ein tägliches Krankengeld“.
* **§ 106 Abs 6 GSVG:** „darf 80 % der vorläufigen Beitragsgrundlage (§ 25a), geteilt durch 30, nicht überschreiten“.
* **§ 103 Abs 5 GSVG:** „Bergungskosten und die Kosten der Beförderung bis ins Tal sind bei Unfällen in Ausübung von Sport und
  Touristik nicht zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Satzung und Werte

SVS-Satzung 2027 (AVSV Nr. 83/2026) und 2024 (AVSV Nr. 81/2023 mit Änderungen): § 33 Abs 1 (Unterstützungsleistung bei
entschuldbar verspäteter Meldung auch rückwirkend), Abs 2 (Ruhen für vier Wochen), § 34 Abs 1 (Höchstdauer 26 Wochen), Abs 2
(Krankengeld ‚60 Prozent der jeweiligen vorläufigen Beitragsgrundlage‘, geteilt durch 30), Abs 3 (§ 33 sinngemäß). Werte 2027:
BGBl. II Nr. 386/2026 (Wochengeld 74,63 €, Unterstützungsleistung 41,40 €); 2026: BGBl. II Nr. 263/2025 (72,18 €, 40,04 €).

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH): `GSVG § 102a`, `§ 104a`, `§ 106` je 0 Treffer in den Rechtssätzen (Entscheidungstexte nicht
durchsucht). Justiz (die Gerichte für Leistungssachen), VfGH, BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zum Übergang des § 104a:** Beginnt eine Arbeitsunfähigkeit vor dem 1. Juli 2027 und fällt der 43. Tag erst danach, ist
offen, ob rückwirkend ab dem vierten Tag gezahlt wird; eine Übergangsregel wurde nicht gefunden. Für die alte Regel spricht, dass
§ 370 Abs 2 GSVG beim Inkrafttreten auf den Eintritt der Arbeitsunfähigkeit abstellt, für die neue der Wortlaut ab 1. Juli 2027.

**Lesart zur Höchstdauer (§ 104a Abs 2 Z 2, § 106 Abs 3):** Die 20 Wochen der Unterstützungsleistung zählen die bezahlten Tage;
beim Krankengeld zählen die ersten drei Tage ausdrücklich mit, bezahlt werden daher höchstens 179 von 182 Tagen.

**Lesart zu § 104a Abs 3:** „nach Ablauf von vier Wochen … innerhalb von zwei Wochen“ heißt Fristende sechs Wochen ab der
Feststellung.

## Befunde

* **Wochengeld oder Betriebshilfe acht Wochen vor und nach der Geburt, zwölf nach Früh-, Mehrlings- und Kaiserschnittgeburten
  (`mutterschaft_zeitraum`).**
* **Unterstützungsleistung bei langer Krankheit: ab dem 43. Tag, vor dem 1. Juli 2027 rückwirkend ab dem 4.
  (`unterstuetzung_tage`).**
* **Krankengeld nur mit Zusatzversicherung: ab dem 4. Tag, 60 Prozent der Beitragsgrundlage, höchstens 26 Wochen
  (`gsvg_krankengeld_beispiele`).**
* **Bergung nach Sportunfällen wird nicht ersetzt (`gsvg_reisekosten_beispiele`).**

**Annahmen:** (1) Tage sind Kalendertage; der erste Tag der Arbeitsunfähigkeit ist Tag 1. (2) Geldbeträge in Cent, Bruchteile
abgerundet. (3) Fristenden an freien Tagen sind offen (`Grundlagen.MaterielleFrist.inFristVerschiebungOffen`).

## Nicht modelliert

@nicht-modelliert p102c/abs4: Anweisung mit der letzten monatlichen Auszahlung des Wochengelds; Folge ist, dass der Zuschuss nicht gesondert früher kommt
@nicht-modelliert p102/abs1: Begriffsbestimmung des Versicherungsfalls der Mutterschaft (Zeitraum Schwangerschaft, Entbindung, Folgen)
@nicht-modelliert p102/abs2: Ärztlicher Beistand und Hebammenbeistand als Pflichtleistung in sinngemäßer Anwendung des § 91; dass dafür kein Kostenanteil anfällt, rechnet GSVG.KvAnspruch.befreit (lit a)
@nicht-modelliert p102/abs3: Heilmittel und Heilbehelfe sinngemäß nach §§ 92 und 93
@nicht-modelliert p102a/abs2/satz1: Betriebshilfe nach Maßgabe verfügbarer Personen; die Leistungsart hängt von der Verfügbarkeit beim Träger ab
@nicht-modelliert p102a/abs2/satz2: Umfang der Arbeit des Betriebshelfers auf unaufschiebbare Betriebsarbeit; kein Anspruchsbetrag
@nicht-modelliert p102a/abs1/satz2: Berechnung der Achtwochenfrist auf Grund eines ärztlichen Zeugnisses; die Daten sind Eingaben
@nicht-modelliert p102a/abs5/satz5: Auszahlung eines Teilbetrags nur mit Bestätigung des Einsatzes einer Hilfe; Verfahrensvoraussetzung der Auszahlung neben Abs 3
@nicht-modelliert p102d/t1: Beitrag des Familienlastenausgleichsfonds (70 Prozent) zu den Aufwendungen nach § 102a; Finanzierung, ändert keinen Anspruch
@nicht-modelliert p103/abs1: Grundsatz, dass Reise- und Transportkosten zu übernehmen sind; die Voraussetzungen rechnen die Funktionen zu Abs 2 bis 5
@nicht-modelliert p103/abs2/s1/satz2: Maßstab für die Höhe (billigstes öffentliches Verkehrsmittel), Höhe in der Satzung, nicht berechnet
@nicht-modelliert p103/abs2/s1/satz3: Satzung kann Fahrtkosten für eine Begleitperson bei Kindern und Gebrechlichen vorsehen
@nicht-modelliert p103/abs6/satz1: Ermächtigung zu freiwilligen Leistungen im Zusammenhang mit Sonderkrankenanstalten
@nicht-modelliert p103/abs6/satz2: Ermächtigung zu freiwilligen Fahrtkosten bei Gesundenuntersuchungen
@nicht-modelliert p104/t1/satz2: Bindung der Satzung an die finanzielle Leistungsfähigkeit
@nicht-modelliert p104/t1/satz3: Zuständigkeit für die Einhebung
@nicht-modelliert p104a/abs6/satz1: Datenübermittlung des Dachverbands an die SVS
@nicht-modelliert p104a/abs6/satz2: Anmerkung des RIS zu den Kundmachungen
@nicht-modelliert p106/abs6/satz2: Vorgabe an die Satzung, das Beitragsaufkommen nicht zu übersteigen
@nicht-modelliert p106/abs6/satz3: Anmerkung des RIS zu früheren Kundmachungen
@nicht-modelliert p102a/abs6/satz2: Anmerkung des RIS
@nicht-modelliert p102a/abs8/satz2: Anmerkung des RIS zu den Kundmachungen

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Siehe Bericht.
-/

-- Modultabelle: §§ 102 bis 107 GSVG, SVS-Satzung §§ 33 und 34 | `mutterschaft_zeitraum`, `unterstuetzung_tage`, `gsvg_krankengeld_beispiele`, `gsvg_reisekosten_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvGeld

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-- `n` Tage vor `d`. -/
def tageDavor (d : Datum) (n : Nat) : Datum := Datum.ofTag (d.toTag - n)

/-- Derselbe Tag drei Monate davor (auf das Monatsende gekürzt). -/
def dreiMonateDavor (d : Datum) : Datum :=
  let m := d.jahr * 12 + (d.monat - 1) - 3
  ⟨m / 12, m % 12 + 1, Nat.min d.tag (Datum.tageImMonat (m / 12) (m % 12 + 1))⟩

/-! ## § 102: Versicherungsfall der Mutterschaft -/

/-- § 102 Abs 1a: Hebammenbeistand auch bei einer Fehlgeburt nach Vollendung der 18. Schwangerschaftswoche (`wochen` sind
    vollendete Wochen).
    @key p102/abs1a -/
def hebammeNachFehlgeburt (wochen : Nat) : Bool := decide (18 ≤ wochen)

/-- § 102 Abs 4: Für die Entbindung Pflege in einer Krankenanstalt für längstens zehn Tage.
    @key p102/abs4 -/
def entbindungstage (tage : Nat) : Nat := Nat.min tage 10

/-- § 102 Abs 5 Satz 1 und 2 (Fassung bis zu Versicherungsfällen vor dem 1. August 2027): Betriebshilfe oder Wochengeld für
    weibliche Personen, die auf Grund einer Erwerbstätigkeit nach dem GSVG in der Krankenversicherung pflichtversichert sind;
    Wochengeld auch nach einer frühestens ab Eintritt des Versicherungsfalls wirksamen Ruhendmeldung oder Unterbrechung mit der
    Vorversicherung (§ 82 Abs 7).
    @key p102/abs5/satz1
    @key p102/abs5/satz2 -/
def wochengeldBerechtigt (weiblich pflichtversichertAusErwerb ruhendMeldungAbMutterschaft vorversicherung : Wertung) : Wertung :=
  und weiblich (oder pflichtversichertAusErwerb (und ruhendMeldungAbMutterschaft vorversicherung))

/-- § 102 Abs 5 Satz 3: Eine Unterbrechung der Pflichtversicherung im Zeitraum des § 102a Abs 1 zählt für das
    Kinderbetreuungsgeld als Erwerbstätigkeit, wenn in den sechs Kalendermonaten (ab 1. August 2027: 182 Kalendertagen) davor
    tatsächlich eine Erwerbstätigkeit ausgeübt und keine Leistung aus der Arbeitslosenversicherung bezogen wurde.
    @key p102/abs5/satz3 -/
def unterbrechungZaehltFuerKbgg (erwerbstaetigDavor alvLeistungBezogen : Wertung) : Wertung :=
  und erwerbstaetigDavor (nicht alvLeistungBezogen)

/-! ## § 102a: Betriebshilfe und Wochengeld -/

/-- § 102a Abs 1 Satz 1, 3 und 4: Anspruchstage. Beginn acht Wochen vor der voraussichtlichen Entbindung (bei früherer oder
    späterer Geburt verkürzt oder verlängert sich die Zeit davor; kommt das Kind noch vor diesem Beginn, ab der Geburt), Ende
    acht Wochen nach der Geburt, nach Früh-, Mehrlings- und Kaiserschnittgeburten zwölf, jedenfalls bis zum Ende eines fiktiven Beschäftigungsverbots nach dem Mutterschutzrecht.
    @key p102a/abs1/satz1
    @key p102a/abs1/satz3
    @key p102a/abs1/satz4 -/
def zeitraum (erwartet geburt : Datum) (fruehMehrlingKaiserschnitt : Bool) (verbotEnde : Option Datum) : Datum × Datum :=
  let ende := geburt.plusTage (if fruehMehrlingKaiserschnitt then 84 else 56)
  let ende := match verbotEnde with
    | some v => if ende.lt v then v else ende
    | none => ende
  let beginn := tageDavor erwartet 56
  (if geburt.lt beginn then geburt else beginn, ende)

/-- § 102a Abs 1 Satz 5: Länger vor der Frist, solange nach fach- oder amtsärztlichem Zeugnis bei Fortdauer der Tätigkeit Leben
    oder Gesundheit von Mutter oder Kind gefährdet wäre.
    @key p102a/abs1/satz5 -/
def vorzeitig (gefaehrdungBezeugt : Wertung) : Wertung := gefaehrdungBezeugt

/-- § 102a Abs 3 Satz 2: Die Hilfe ist ständig, wenn sie an mindestens vier Tagen oder 20 Stunden in einer Woche (lit a), oder
    im Durchschnitt je Teilzeitraum (ab Fällen ab 1. Mai 2027: je Monat) so viel, verrichtet wird (lit b); `tage` und `stunden`
    sind der jeweilige Wochenwert.
    @key p102a/abs3/satz2
    @key p102a/abs3/lita
    @key p102a/abs3/litb
    @key p102a/abs3/s1 -/
def staendig (tage stunden : Nat) : Bool := decide (4 ≤ tage) || decide (20 ≤ stunden)

/-- § 102a Abs 3 Satz 1 und Abs 4: Wochengeld statt der Betriebshilfe, wenn der Träger keine Arbeitskraft beistellt und eine
    Hilfe (betriebsfremd, sonst nicht betriebsfremd) ständig eingesetzt ist. Die Hilfe entfällt, wenn sie wegen der Lage des
    Betriebs nicht herangezogen werden kann (Z 1), die Gewerbeberechtigung sie nicht zulässt (Z 2) oder die Versicherte durch
    Ruhen oder Unterbrechung ausgenommen ist (Z 3).
    @key p102a/abs3/satz1
    @key p102a/abs4/satz1
    @key p102a/abs4/z1
    @key p102a/abs4/z2
    @key p102a/abs4/z3 -/
def taeglichesWochengeld (arbeitskraftBeigestellt geeigneteHilfeEingesetzt : Wertung) (tage stunden : Nat)
    (lageHindert berechtigungHindert ausgenommenDurchRuhen : Wertung) : Wertung :=
  und (nicht arbeitskraftBeigestellt)
    (oder (oder lageHindert (oder berechtigungHindert ausgenommenDurchRuhen))
      (und geeigneteHilfeEingesetzt (ofBool (staendig tage stunden))))

/-- § 102a Abs 5 Satz 1 und 2: Tägliches Wochengeld in Cent: 2026 72,18 €, ab 2027 jährlich angepasst (2027 74,63 €); `none`
    für andere Jahre.
    @key p102a/abs5/satz1
    @key p102a/abs5/satz2 -/
def wochengeldTag : Nat → Option Nat
  | 2026 => some 7218
  | 2027 => some 7463
  | _ => none

/-- Wie das Wochengeld ausgezahlt wird. -/
inductive Auszahlung where
  /-- In bis zu drei Teilbeträgen (auf Antrag in Abständen von mindestens vier Wochen). -/
  | teilbetraege
  /-- Monatlich im Nachhinein (BGBl. I Nr. 147/2026). -/
  | monatlich
  deriving DecidableEq, Repr

/-- § 102a Abs 5 Satz 3 und 4: Bis Fällen der Mutterschaft vor dem 1. Mai 2027 Teilbeträge, ab dann monatlich.
    @key p102a/abs5/satz3
    @key p102a/abs5/satz4 -/
def auszahlung (mutterschaftsfall : Datum) : Auszahlung :=
  if mutterschaftsfall.lt ⟨2027, 5, 1⟩ then .teilbetraege else .monatlich

/-- § 102a Abs 6 Satz 1: Die Schwangerschaft ist spätestens am Beginn des dritten Monats vor der voraussichtlichen Entbindung zu
    melden. Ob das Ende an einem freien Tag rückt, ist offen.
    @key p102a/abs6/satz1 -/
def schwangerschaftGemeldet (erwartet meldung : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (dreiMonateDavor erwartet) meldung

/-- Wer die Leistung nach dem Tod bekommt. -/
inductive Empfaenger where
  | woechnerin
  /-- Wer für den Unterhalt des Kindes sorgt. -/
  | unterhaltssorge
  /-- Niemand mehr: die Dauer nach Abs 1 ist abgelaufen. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 102a Abs 8 Satz 1: Stirbt die Wöchnerin bei der Entbindung oder während eines Anspruchs, geht die Leistung bis zum Ablauf
    der Dauer an den, der für den Unterhalt des Kindes sorgt.
    @key p102a/abs8/satz1 -/
def empfaenger (gestorben : Bool) (tag leistungsEnde : Datum) : Empfaenger :=
  if leistungsEnde.lt tag then .keiner else if gestorben then .unterhaltssorge else .woechnerin

/-- § 102b Abs 1 und 2: Bei Zusammentreffen gebührt nur das Wochengeld oder die Betriebshilfe; diese Zeit zählt nicht auf die
    Höchstdauer der Unterstützungsleistung. Ergebnis: noch gebührende Unterstützungstage.
    @key p102b/abs1
    @key p102b/abs2 -/
def unterstuetzungNebenWochengeld (unterstuetzungstage wochengeldtage : Nat) : Nat := unterstuetzungstage - wochengeldtage

/-! ## *§ 102c* GSVG: Betriebszuschuss (BGBl. I Nr. 147/2026) -/

/-- Der Zuschuss nach *§ 102c* (Fälle ab 1. Mai 2027): 550 € für Bezieherinnen von Wochengeld, die mindestens in den letzten 40
    Wochen vor der voraussichtlichen Entbindung und während des ganzen Wochengeldbezugs durchgehend nach GSVG oder FSVG
    kranken- und pensionsversichert sind, ohne rückwirkende Unterbrechung oder Beendigung; ab 2028 angepasst (dann `none`).
    @key 10008422/p102c/abs1
    @key 10008422/p102c/abs2
    @key 10008422/p102c/abs3/satz1
    @key 10008422/p102c/abs3/satz2 -/
def betriebszuschuss (mutterschaftsfall : Datum) (bezugsjahr : Nat) (wochengeldBezogen durchgehendVersichert
    rueckwirkendUnterbrochen : Wertung) : Option Nat :=
  if mutterschaftsfall.lt ⟨2027, 5, 1⟩ then some 0
  else match alle [wochengeldBezogen, durchgehendVersichert, nicht rueckwirkendUnterbrochen] with
    | .nein => some 0
    | .ja => if bezugsjahr = 2027 then some 55000 else none
    | .offen => none

/-- Grenztage der Mutterschaft: acht Wochen vor und nach der Geburt (zwölf nach Kaiserschnitt), bei späterer Geburt länger. -/
theorem mutterschaft_zeitraum :
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 6, 26⟩ false none = (⟨2026, 5, 1⟩, ⟨2026, 8, 21⟩) ∧
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 6, 26⟩ true none = (⟨2026, 5, 1⟩, ⟨2026, 9, 18⟩) ∧
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 4, 20⟩ true none = (⟨2026, 4, 20⟩, ⟨2026, 7, 13⟩) ∧
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 5, 1⟩ true none = (⟨2026, 5, 1⟩, ⟨2026, 7, 24⟩) ∧
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 7, 6⟩ false none = (⟨2026, 5, 1⟩, ⟨2026, 8, 31⟩) ∧
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 6, 26⟩ false (some ⟨2026, 9, 1⟩) = (⟨2026, 5, 1⟩, ⟨2026, 9, 1⟩) ∧
    zeitraum ⟨2026, 6, 26⟩ ⟨2026, 6, 26⟩ false (some ⟨2026, 8, 1⟩) = (⟨2026, 5, 1⟩, ⟨2026, 8, 21⟩) ∧
    vorzeitig ja = ja ∧ vorzeitig nein = nein ∧
    hebammeNachFehlgeburt 18 = true ∧ hebammeNachFehlgeburt 17 = false ∧ entbindungstage 14 = 10 ∧ entbindungstage 4 = 4 := by
  decide +kernel

theorem gsvg_wochengeld_beispiele :
    wochengeldBerechtigt ja ja nein nein = ja ∧ wochengeldBerechtigt ja nein ja ja = ja ∧
    wochengeldBerechtigt ja nein ja nein = nein ∧ wochengeldBerechtigt ja nein nein ja = nein ∧
    wochengeldBerechtigt nein ja nein nein = nein ∧ unterbrechungZaehltFuerKbgg ja nein = ja ∧
    unterbrechungZaehltFuerKbgg ja ja = nein ∧ unterbrechungZaehltFuerKbgg nein nein = nein ∧
    staendig 4 0 = true ∧ staendig 3 19 = false ∧ staendig 0 20 = true ∧
    taeglichesWochengeld nein ja 4 0 nein nein nein = ja ∧ taeglichesWochengeld nein ja 3 19 nein nein nein = nein ∧
    taeglichesWochengeld nein nein 4 0 nein nein nein = nein ∧ taeglichesWochengeld ja ja 4 0 nein nein nein = nein ∧
    taeglichesWochengeld nein nein 0 0 ja nein nein = ja ∧ taeglichesWochengeld nein nein 0 0 nein ja nein = ja ∧
    taeglichesWochengeld nein nein 0 0 nein nein ja = ja ∧ wochengeldTag 2026 = some 7218 ∧ wochengeldTag 2027 = some 7463 ∧
    wochengeldTag 2028 = none ∧ auszahlung ⟨2027, 4, 30⟩ = .teilbetraege ∧ auszahlung ⟨2027, 5, 1⟩ = .monatlich := by
  decide

theorem wochengeld_fristen_und_tod :
    schwangerschaftGemeldet ⟨2026, 8, 20⟩ ⟨2026, 5, 20⟩ = ja ∧ schwangerschaftGemeldet ⟨2026, 8, 20⟩ ⟨2026, 5, 21⟩ = nein ∧
    schwangerschaftGemeldet ⟨2027, 1, 5⟩ ⟨2026, 10, 5⟩ = ja ∧ empfaenger true ⟨2026, 8, 1⟩ ⟨2026, 8, 1⟩ = .unterhaltssorge ∧
    empfaenger false ⟨2026, 8, 1⟩ ⟨2026, 8, 1⟩ = .woechnerin ∧ empfaenger true ⟨2026, 8, 2⟩ ⟨2026, 8, 1⟩ = .keiner ∧
    dreiMonateDavor ⟨2026, 5, 31⟩ = ⟨2026, 2, 28⟩ ∧ unterstuetzungNebenWochengeld 100 30 = 70 ∧
    unterstuetzungNebenWochengeld 20 30 = 0 := by decide +kernel

theorem betriebszuschuss_beispiele :
    betriebszuschuss ⟨2027, 4, 30⟩ 2027 ja ja nein = some 0 ∧ betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja ja nein = some 55000 ∧
    betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja ja ja = some 0 ∧ betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja nein nein = some 0 ∧
    betriebszuschuss ⟨2027, 5, 1⟩ 2027 nein ja nein = some 0 ∧ betriebszuschuss ⟨2027, 5, 1⟩ 2028 ja ja nein = none ∧
    betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja offen nein = none := by decide +kernel

/-- Grenztage der Dreimonatsrückrechnung im Schaltjahr. -/
theorem drei_monate_schaltjahr :
    dreiMonateDavor ⟨2032, 5, 31⟩ = ⟨2032, 2, 29⟩ ∧ dreiMonateDavor ⟨2036, 5, 31⟩ = ⟨2036, 2, 29⟩ ∧
    dreiMonateDavor ⟨2027, 1, 5⟩ = ⟨2026, 10, 5⟩ := by decide +kernel

/-! ## § 103: Reise(Fahrt)- und Transportkosten -/

/-- § 103 Abs 2: Fahrtkosten zur nächsten Behandlungsstelle oder zur Anpassung von Hilfsmitteln können nach der Satzung ersetzt
    werden, wenn sie notwendig sind, sich nicht aus öffentlichen Verkehrsmitteln im Stadtgebiet ergeben, die Entfernung mehr als
    5 km beträgt und die Behandlung nachgewiesen wird. `ja` heißt: ein Ersatz ist zulässig.
    @key p103/abs2/satz1
    @key p103/abs2/z1
    @key p103/abs2/z2
    @key p103/abs2/s1/satz1
    @key p103/abs2/s1/satz4 -/
def fahrtkostenZulaessig (notwendig nurStadtverkehr behandlungNachgewiesen : Wertung) (meter : Nat) : Wertung :=
  alle [notwendig, nicht nurStadtverkehr, behandlungNachgewiesen, ofBool (decide (5000 < meter))]

/-- § 103 Abs 3: Gehunfähig Erkrankten können zu besonderen Untersuchungen und Behandlungen über ärztlichen Antrag Fahrtkosten
    zur nächstgelegenen geeigneten Stelle ersetzt werden.
    @key p103/abs3 -/
def gehunfaehigTransportZulaessig (gehunfaehig notwendig aerztlicherAntrag : Wertung) : Wertung :=
  alle [gehunfaehig, notwendig, aerztlicherAntrag]

/-- § 103 Abs 4 Satz 1 und 2: Erfordert bei Anstaltspflege der Zustand oder die Entfernung die Beförderung, sind die Kosten zur
    nächstgelegenen geeigneten Krankenanstalt zu übernehmen, ebenso der Transport von der Unfallstelle zur Wohnung.
    @key p103/abs4/satz1
    @key p103/abs4/satz2 -/
def transportZuUebernehmen (anstaltspflege zustandOderEntfernungErfordert vonUnfallstelleZurWohnung : Wertung) : Wertung :=
  oder (und anstaltspflege zustandOderEntfernungErfordert) vonUnfallstelleZurWohnung

/-- § 103 Abs 5: Bergung und Transport ins Tal nach einem Unfall in Ausübung von Sport und Touristik werden nicht ersetzt.
    @key p103/abs5 -/
def bergungErsetzt (unfallBeiSportOderTouristik : Wertung) : Wertung :=
  if unfallBeiSportOderTouristik = .ja then .nein else .offen

theorem gsvg_reisekosten_beispiele :
    fahrtkostenZulaessig ja nein ja 5001 = ja ∧ fahrtkostenZulaessig ja nein ja 5000 = nein ∧
    fahrtkostenZulaessig ja ja ja 9000 = nein ∧ fahrtkostenZulaessig ja nein nein 9000 = nein ∧
    fahrtkostenZulaessig nein nein ja 9000 = nein ∧ gehunfaehigTransportZulaessig ja ja ja = ja ∧
    gehunfaehigTransportZulaessig ja ja nein = nein ∧ transportZuUebernehmen ja ja nein = ja ∧
    transportZuUebernehmen ja nein nein = nein ∧ transportZuUebernehmen nein nein ja = ja ∧ bergungErsetzt ja = nein ∧
    bergungErsetzt nein = offen ∧ bergungErsetzt offen = offen := by decide

theorem reisekosten_gehunfaehig :
    gehunfaehigTransportZulaessig nein ja ja = nein ∧ gehunfaehigTransportZulaessig ja nein ja = nein := by decide

/-! ## § 104: Service-Entgelt -/

/-- § 104 Satz 1: § 31c ASVG gilt mit der Maßgabe, dass die Satzung festlegt, von wem das Service-Entgelt einzuheben ist; die
    Höhe (Cent) kommt aus dem ASVG. `none`, wenn die Person nach der Satzung nicht erfasst ist oder das Jahr fehlt.
    @key p104/t1/satz1 -/
def serviceEntgelt (nachSatzungEinzuheben : Bool) (jahr : Nat) : Option Nat :=
  if nachSatzungEinzuheben then ASVG.RezeptgebuehrAufwertung.serviceEntgeltCent jahr else none

theorem serviceEntgelt_beispiele :
    serviceEntgelt true 2026 = some 2685 ∧ serviceEntgelt true 2027 = some 2810 ∧ serviceEntgelt false 2027 = none := by decide

/-! ## §§ 104a und 104b: Unterstützungsleistung bei lang andauernder Krankheit -/

/-- § 104a Abs 1 und Abs 2 Z 1: Anspruch haben Versicherte nach § 2 Abs 1, § 3 Abs 1 Z 2, § 14a oder § 14b, wenn sie infolge
    Krankheit ihre Erwerbstätigkeit nicht oder nur unter Gefahr der Verschlechterung ausüben können, der Betrieb von ihrer
    persönlichen Arbeit abhängt und regelmäßig weniger als 25 Dienstnehmer beschäftigt werden.
    @key p104a/abs1/satz1
    @key p104a/abs2/satz1
    @key p104a/abs2/z1 -/
def unterstuetzungsberechtigt (versichertNachAbs1 arbeitsunfaehig betriebHaengtVonArbeitAb : Wertung) (dienstnehmer : Nat) :
    Wertung :=
  alle [versichertNachAbs1, arbeitsunfaehig, betriebHaengtVonArbeitAb, ofBool (decide (dienstnehmer < 25))]

/-- § 104a Abs 1 und 2 Z 2: Zahl der bezahlten Tage bei einer Arbeitsunfähigkeit ab `beginn` mit `dauer` Kalendertagen:
    nichts unter 43 Tagen; sonst bis 30. Juni 2027 ab dem 4. Tag, danach ab dem 43.; höchstens 20 Wochen (140 Tage). `none`,
    wenn der Beginn vor dem 1. Juli 2027 liegt und der 43. Tag danach.
    @key p104a/abs2/z2 -/
def unterstuetzungsTage (beginn : Datum) (dauer : Nat) : Option Nat :=
  if dauer < 43 then some 0
  else if (beginn.plusTage 42).lt ⟨2027, 7, 1⟩ then some (Nat.min (dauer - 3) 140)
  else if beginn.lt ⟨2027, 7, 1⟩ then none
  else some (Nat.min (dauer - 42) 140)

/-- § 104a Abs 1 Satz 2: Der tägliche Betrag in Cent: 2026 40,04 €, 2027 41,40 €.
    @key p104a/abs1/satz2 -/
def unterstuetzungTag : Nat → Option Nat
  | 2026 => some 4004
  | 2027 => some 4140
  | _ => none

/-- § 104a Abs 3 Satz 1: Meldung des Beginns der Arbeitsunfähigkeit innerhalb von zwei Wochen nach Ablauf von vier Wochen ab
    Feststellung.
    @key p104a/abs3/satz1 -/
def meldungRechtzeitig (feststellung meldung : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (feststellung.plusTage 42) meldung

/-- § 104a Abs 3 Satz 2: Bei verspäteter Meldung zählt der auf das Einlangen folgende Tag als erster Tag der Arbeitsunfähigkeit;
    sonst der tatsächliche Beginn. Ist die Rechtzeitigkeit offen, ist es der Beginn auch.
    @key p104a/abs3/satz2 -/
def ersterTag (beginn feststellung einlangen : Datum) : Option Datum :=
  match meldungRechtzeitig feststellung einlangen with
  | .ja => some beginn
  | .nein => some einlangen.folgetag
  | .offen => none

/-- § 104a Abs 3 Satz 3 und 4: Bestätigung des Fortbestands alle vierzehn Tage, Vorlage binnen einer Woche ab der Bestätigung;
    wer nach § 106 Abs 2 meldet, braucht keine zweite Meldung.
    @key p104a/abs3/satz3
    @key p104a/abs3/satz4 -/
def fortbestandVorgelegt (bestaetigung vorlage : Datum) (nach106Gemeldet : Bool) : Wertung :=
  if nach106Gemeldet then .ja
  else inFristVerschiebungOffen (argKalender .offen) (bestaetigung.plusTage 7) vorlage

/-- § 104a Abs 3 Satz 5: Das Ende der Arbeitsunfähigkeit ist unverzüglich mitzuteilen; wie viele Tage das lässt, ist eine
    Wertung.
    @key p104a/abs3/satz5 -/
def endeGemeldet (unverzueglich : Wertung) : Wertung := und unverzueglich offen

/-- § 104a Abs 4: Arbeitsunfähig aus derselben Krankheit innerhalb von 26 Wochen nach dem Bezug und vor Ablauf der Höchstdauer
    ist Fortsetzung: Die Tage zählen zusammen. Ergebnis: noch verbleibende Tage.
    @key p104a/abs4 -/
def restTage (dieselbeKrankheit : Bool) (tageSeitBezugsende schonBezogen : Nat) : Nat :=
  if dieselbeKrankheit && decide (tageSeitBezugsende ≤ 182) then 140 - schonBezogen else 140

/-- § 104a Abs 5: Nach ausgeschöpften 20 Wochen entsteht für dieselbe Krankheit erst wieder ein Anspruch, wenn dazwischen
    mindestens 26 Wochen Krankenversicherung liegen.
    @key p104a/abs5 -/
def neuerAnspruch (dieselbeKrankheit ausgeschoepft : Bool) (wochenVersichert : Nat) : Bool :=
  !(dieselbeKrankheit && ausgeschoepft) || decide (26 ≤ wochenVersichert)

/-- § 104b Abs 1, 2 und 3 mit Satzung § 33: Ruht die Unterstützungsleistung? Ja, solange die Meldepflicht nach § 104a Abs 3
    dritter Satz (Bestätigung alle vierzehn Tage) verletzt ist, außer persönliche Verhältnisse rechtfertigen die verspätete
    Meldung (Satzung § 33 Abs 1: dann auch rückwirkend); ja auch für vier Wochen bei unbegründet versäumter Ladung oder
    wiederholten Verstößen nach schriftlichem Hinweis (Satzung § 33 Abs 2).
    @key p104b/abs1
    @key p104b/abs2
    @key p104b/abs3/satz1
    @key p104b/abs3/z1
    @key p104b/abs3/z2
    @key p104b/abs3/s1 -/
def ruht (fortbestandFehlt entschuldbar ladungUnbegruendetVersaeumt wiederholtVerstossen schriftlichHingewiesen : Wertung) :
    Wertung :=
  oder (und fortbestandFehlt (nicht entschuldbar))
    (und (oder ladungUnbegruendetVersaeumt wiederholtVerstossen) schriftlichHingewiesen)

/-- § 104b Abs 4: Zeiten des Ruhens zählen auf die Höchstdauer.
    @key p104b/abs4 -/
def restNachRuhen (bezogeneTage ruhendeTage : Nat) : Nat := 140 - (bezogeneTage + ruhendeTage)

theorem unterstuetzung_tage :
    unterstuetzungsberechtigt ja ja ja 24 = ja ∧ unterstuetzungsberechtigt ja ja ja 25 = nein ∧
    unterstuetzungsberechtigt ja ja nein 1 = nein ∧ unterstuetzungsberechtigt nein ja ja 1 = nein ∧
    unterstuetzungsTage ⟨2026, 3, 1⟩ 42 = some 0 ∧ unterstuetzungsTage ⟨2026, 3, 1⟩ 43 = some 40 ∧
    unterstuetzungsTage ⟨2026, 3, 1⟩ 400 = some 140 ∧ unterstuetzungsTage ⟨2027, 5, 19⟩ 43 = some 40 ∧
    unterstuetzungsTage ⟨2027, 5, 20⟩ 43 = none ∧ unterstuetzungsTage ⟨2027, 6, 30⟩ 43 = none ∧
    unterstuetzungsTage ⟨2027, 7, 1⟩ 43 = some 1 ∧ unterstuetzungsTage ⟨2027, 7, 1⟩ 400 = some 140 ∧
    unterstuetzungTag 2026 = some 4004 ∧ unterstuetzungTag 2027 = some 4140 ∧ unterstuetzungTag 2028 = none := by decide +kernel

theorem unterstuetzung_meldung :
    meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = ja ∧ meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 15⟩ = nein ∧
    ersterTag ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = some ⟨2026, 3, 1⟩ ∧
    ersterTag ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ ⟨2026, 4, 15⟩ = some ⟨2026, 4, 16⟩ ∧
    ersterTag ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ ⟨2026, 4, 13⟩ = none ∧
    fortbestandVorgelegt ⟨2026, 3, 10⟩ ⟨2026, 3, 17⟩ false = ja ∧ fortbestandVorgelegt ⟨2026, 3, 10⟩ ⟨2026, 3, 18⟩ false = nein ∧
    fortbestandVorgelegt ⟨2026, 3, 10⟩ ⟨2026, 5, 1⟩ true = ja ∧ endeGemeldet ja = offen ∧ endeGemeldet nein = nein := by
  decide +kernel

theorem unterstuetzung_dauer_und_ruhen :
    restTage true 182 100 = 40 ∧ restTage true 183 100 = 140 ∧ restTage false 1 100 = 140 ∧ restTage true 0 150 = 0 ∧
    neuerAnspruch true true 25 = false ∧ neuerAnspruch true true 26 = true ∧ neuerAnspruch false true 0 = true ∧
    neuerAnspruch true false 0 = true ∧ ruht ja nein nein nein nein = ja ∧ ruht ja ja nein nein nein = nein ∧
    ruht nein nein ja nein ja = ja ∧ ruht nein nein ja nein nein = nein ∧ ruht nein nein nein ja ja = ja ∧
    ruht nein nein nein nein ja = nein ∧ restNachRuhen 100 30 = 10 ∧ restNachRuhen 100 50 = 0 := by decide

/-! ## §§ 105 bis 107: Krankengeld bei Bestand einer Zusatzversicherung -/

/-- § 105 Abs 1 und 2 Satz 1, 2 und 4: Krankengeld nur mit Zusatzversicherung; der Anspruch entsteht nach sechs Monaten ab
    ihrem Beginn, bei einem Arbeitsunfall nach dem Antrag sofort; er endet mit der Zusatzversicherung. `ende` ist der letzte Tag
    der Zusatzversicherung.
    @key p105/abs1
    @key p105/abs2/satz1
    @key p105/abs2/satz2
    @key p105/abs2/satz4 -/
def krankengeldBerechtigt (beginn : Datum) (ende : Option Datum) (arbeitsunfallNachAntrag : Bool) (tag : Datum) : Bool :=
  decide (beginn.le tag) && (match ende with | some e => decide (tag.le e) | none => true) &&
    (arbeitsunfallNachAntrag || decide ((beginn.plusMonate 6).le tag))

/-- § 105 Abs 2 Satz 3: Eine Unterbrechung der Zusatzversicherung wegen einer Ausnahme von der Pflichtversicherung unter zwölf
    Monaten bleibt außer Betracht.
    @key p105/abs2/satz3 -/
def unterbrechungUnschaedlich (ausnahmeGrund : Bool) (monate : Nat) : Bool := ausnahmeGrund && decide (monate < 12)

/-- § 106 Abs 3 Satz 1 und 2, Abs 5 mit Satzung § 34 Abs 1: Bezahlte Tage je Krankheit: vom vierten Tag an, höchstens 26 Wochen
    (die ersten drei Tage zählen mit). Eine Verlängerung auf 52 Wochen durch die Satzung ist nach § 34 nicht vorgesehen.
    @key p106/abs1
    @key p106/abs3/satz1
    @key p106/abs3/satz2
    @key p106/abs5 -/
def krankengeldTage (dauer : Nat) : Nat := Nat.min dauer 182 - 3

/-- § 106 Abs 6 Satz 1 mit Satzung § 34 Abs 2: Tägliches Krankengeld in Cent: 60 Prozent der vorläufigen monatlichen
    Beitragsgrundlage, geteilt durch 30 (höchstens zulässig wären 80).
    @key p106/abs6/satz1 -/
def krankengeldTag (vorlaeufigeBglCent : Nat) : Nat := vorlaeufigeBglCent * 60 / 100 / 30

/-- § 106 Abs 2 Satz 1: Der Beginn der Arbeitsunfähigkeit ist innerhalb einer Woche ab Feststellung zu melden.
    @key p106/abs2/satz1 -/
def krankMeldungRechtzeitig (feststellung meldung : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (feststellung.plusTage 7) meldung

/-- § 106 Abs 2 Satz 2 und 3: Der Fortbestand ist alle vierzehn Tage zu bestätigen und binnen einer Woche vorzulegen; das Ende
    ist unverzüglich mitzuteilen.
    @key p106/abs2/satz2
    @key p106/abs2/satz3 -/
def krankFortbestandVorgelegt (bestaetigung vorlage : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (bestaetigung.plusTage 7) vorlage

/-- § 106 Abs 3 Satz 3: Wieder arbeitsunfähig aus derselben Krankheit innerhalb von 26 Wochen nach dem Bezug und vor Ablauf der
    Höchstdauer: die Tage zählen zusammen. Ergebnis: verbleibende Tage der Höchstdauer (182 samt Wartetagen).
    @key p106/abs3/satz3 -/
def krankengeldRest (dieselbeKrankheit : Bool) (tageSeitBezugsende schonAngerechnet : Nat) : Nat :=
  if dieselbeKrankheit && decide (tageSeitBezugsende ≤ 182) then 182 - schonAngerechnet else 182

/-- § 106 Abs 4: Wer 26 Wochen Krankengeld für dieselbe Krankheit bezogen hat, bekommt dafür erst nach 26 Wochen ab der
    Aussteuerung wieder einen Anspruch.
    @key p106/abs4 -/
def krankengeldWieder (dieselbeKrankheit : Bool) (aussteuerung tag : Datum) : Bool :=
  !dieselbeKrankheit || decide ((aussteuerung.plusTage 182).le tag)

/-- § 107 Abs 1 bis 3 mit Satzung § 34 Abs 3 und § 33: Krankengeld ruht wie die Unterstützungsleistung; Zeiten zählen auf die
    Höchstdauer (Abs 4).
    @key p107/abs1
    @key p107/abs2
    @key p107/abs3/satz1
    @key p107/abs3/z1
    @key p107/abs3/z2
    @key p107/abs3/s1 -/
def krankengeldRuht (meldepflichtVerletzt entschuldbar ladungUnbegruendetVersaeumt wiederholtVerstossen
    schriftlichHingewiesen : Wertung) : Wertung :=
  ruht meldepflichtVerletzt entschuldbar ladungUnbegruendetVersaeumt wiederholtVerstossen schriftlichHingewiesen

/-- § 107 Abs 4: Zeiten des Ruhens zählen auf die Höchstdauer.
    @key p107/abs4 -/
def krankengeldRestNachRuhen (bezogeneTage ruhendeTage : Nat) : Nat := 182 - (bezogeneTage + ruhendeTage)

theorem gsvg_krankengeld_beispiele :
    krankengeldBerechtigt ⟨2026, 1, 1⟩ none false ⟨2026, 7, 1⟩ = true ∧
    krankengeldBerechtigt ⟨2026, 1, 1⟩ none false ⟨2026, 6, 30⟩ = false ∧
    krankengeldBerechtigt ⟨2026, 1, 1⟩ none true ⟨2026, 2, 1⟩ = true ∧
    krankengeldBerechtigt ⟨2026, 1, 1⟩ none true ⟨2025, 12, 31⟩ = false ∧
    krankengeldBerechtigt ⟨2026, 1, 1⟩ (some ⟨2026, 9, 30⟩) false ⟨2026, 9, 30⟩ = true ∧
    krankengeldBerechtigt ⟨2026, 1, 1⟩ (some ⟨2026, 9, 30⟩) false ⟨2026, 10, 1⟩ = false ∧
    unterbrechungUnschaedlich true 11 = true ∧ unterbrechungUnschaedlich true 12 = false ∧
    unterbrechungUnschaedlich false 1 = false ∧ krankengeldTage 3 = 0 ∧ krankengeldTage 4 = 1 ∧ krankengeldTage 182 = 179 ∧
    krankengeldTage 300 = 179 ∧ krankengeldTag 300000 = 6000 ∧ krankengeldTag 0 = 0 := by decide +kernel

theorem krankengeld_meldung_und_dauer :
    krankMeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = ja ∧ krankMeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = nein ∧
    krankFortbestandVorgelegt ⟨2026, 3, 10⟩ ⟨2026, 3, 17⟩ = ja ∧ krankFortbestandVorgelegt ⟨2026, 3, 10⟩ ⟨2026, 3, 18⟩ = nein ∧
    krankengeldRest true 182 100 = 82 ∧ krankengeldRest true 183 100 = 182 ∧ krankengeldRest false 0 100 = 182 ∧
    krankengeldWieder true ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = true ∧ krankengeldWieder true ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = false ∧
    krankengeldWieder false ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = true ∧ krankengeldRuht ja nein nein nein nein = ja ∧
    krankengeldRuht nein nein nein nein nein = nein ∧ krankengeldRestNachRuhen 100 50 = 32 := by decide +kernel

theorem krankengeld_ruhen_verstoesse : krankengeldRuht nein nein nein ja ja = ja ∧ krankengeldRuht nein nein ja nein ja = ja := by
  decide

end AustrianLawLean.GSVG.KvGeld
