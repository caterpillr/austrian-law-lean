import AustrianLawLean.AerzteG.Kammerumlage
import AustrianLawLean.AerzteG.Erloeschen

/-!
# Ärztegesetz 1998: Wohlfahrtsfonds: Beiträge, Befreiung, Überweisung, Rückersatz, Verwaltung (§§ 96a, 108 bis 116a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 108 (`NOR40072012`), § 108a (`NOR40072000`), § 109 (`NOR40250637`), § 110 (`NOR40072014`), § 110a (`NOR40072015`), § 111 (`NOR40022938`), § 112 (`NOR40080336`), § 113 (`NOR40150149`), § 114 (`NOR40150150`),
§ 115 (`NOR40072019`), § 116 (`NOR40150151`), § 116a (`NOR40072021`).

Zitate:
* **§ 109 Abs 1 ÄrzteG** (Auszug): „in deren Bereich sie zuerst den ärztlichen oder zahnärztlichen Beruf aufgenommen haben, solange diese Tätigkeit aufrecht ist.“
* **§ 109 Abs 3 ÄrzteG:** „Die Höhe der Beiträge zum Wohlfahrtsfonds darf 18 vH der jährlichen Einnahmen aus ärztlicher und/oder zahnärztlicher Tätigkeit einschließlich der Umsatzanteile an Gruppenpraxen nicht übersteigen.“
* **§ 112 Abs 1 ÄrzteG** (Auszug): „Übt der Antragsteller eine ärztliche oder zahnärztliche Tätigkeit im Sinne des § 45 Abs. 2 dieses Bundesgesetzes oder § 23 Z 1 Zahnärztegesetz aus, bleibt jedenfalls die Beitragspflicht zur Grundleistung bestehen.“

## Rechtsprechung

RIS-Abfrage am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §109"` und weitere, Rechtssätze mit Text): Treffer (Justiz/VwGH/VfGH): § 108 –/5/0 (alle zum ÄrzteG 1984, anderer Inhalt), § 108a –/3/2, § 109 1/118/7, § 110 –/1/0, § 110a 0/1/0, § 111 0/27/0, § 112 1/50/2, § 113 –/17/0, § 114 –/0/0, § 115 0/0/0, § 116 –/0/2, § 116a –/0/0 (–: Justiz ohne Treffer). Bei großen Trefferzahlen wurden nur die 20 jüngsten gelesen.

* RS0127637 (OGH, 2Ob192/11s, 2012-01-19): »Das Verhältnis zwischen den Kammerangehörigen und der Landesärztekammer, der sie angehören, in Bezug auf den Wohlfahrtsfonds und die Pflicht zur Beitragsleistung ist öffentlich-rechtlicher Natur.«
* VwGH Ra 2024/11/0022 (2025-03-25): Ermäßigung und Nachlass setzen die Mitgliedschaft voraus, dürfen vor der Festsetzung beantragt werden; Ersparnisse oder anderes Einkommen können entgegenstehen (`ermaessigung`).
* VwGH Ra 2017/11/0061 (2017-07-31), 2013/11/0156, 2012/11/0214: Das Dienstverhältnis muss rechtlich (de iure) unkündbar sein; auch ein Anspruch nach dem ASVG genügt dann (`befreiungAbs1`).
* VwGH Ra 2017/11/0048 (2018-06-15): Gleichwertigkeit nach § 112 Abs 2 im Sinn des § 5 GSVG, kein Vergleich der konkreten Beträge (`Versorgung`).
* VwGH Ro 2014/11/0103 (2015-12-14, zu einer Satzung): Die Grenze des § 109 Abs 3 betrifft laufende Jahresbeiträge, nicht die Nachzahlung.
* VwGH 2012/11/0082 (2015-04-27): Beiträge schreibt der Verwaltungsausschuss mit Bescheid vor; Dritte dürfen ihn unterstützen, aber nicht an seiner Stelle beschließen oder genehmigen. Ohne Genehmigung liegt kein Bescheid vor (§ 113 Abs 1).
* VwGH 2009/11/0167 (2012-04-24): Der Beschwerdeausschuss entscheidet nur über Beschwerden, nicht in erster Instanz (damalige Fassung des § 113 Abs 4; der heutige Text kennt keinen Beschwerdeausschuss mehr).
* VwGH 2010/11/0152 (2013-04-26, Satzung Steiermark): Rückstände werden von Leistungen nicht von selbst abgezogen; es braucht eine Aufrechnungserklärung, die die Gegenforderung bezeichnet (`abzug`).
* VwGH Ro 2014/11/0057 (2015-12-14): Befreiung nur zu Teilen ist zulässig.

* **VfGH E3591/2025** (2026-09-29, `ECLI:AT:VFGH:2026:E3591.2025`): Ablehnung der Behandlung einer Beschwerde gegen Pensionssicherungsbeiträge nach § 109 Abs 8, keine Sachentscheidung; siehe
  `Praxisfaelle.PensionssicherungsbeitragAerzte`.

## Spannungen

### Rückersatz während der Ausbildung

**Art:** Wortlaut. **Wortlaut:** § 115 Abs 2 hebt den „Überweisungsbetrag“ auf mindestens 90 vH an, Abs 3 spricht vom „Rückersatz von Beiträgen nach Abs. 1 oder 2“; ob der Rückersatz nach einer Streichung während der Ausbildung mehr als 50 vH beträgt, sagt das Gesetz nicht.
**Modell:** `rueckersatzMindestens` gibt die sichere Untergrenze von 50 vH aus.

## Annahmen

* Eine Unterbrechung „für weniger als sechs Monate“ wird in vollen Monaten und Tagen eingegeben: sechs volle Monate sind nicht weniger.
* Die drei Jahre des § 115 Abs 1 enden am dritten Jahrestag; an diesem Tag ist der Rückersatz noch nicht fällig.
* Die Satzung und die Beitragsordnung sind Eingaben.

## Nicht modelliert

* `@nicht-modelliert 10011138/p108/abs2: Beiziehung externer Berater, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p108a/abs1: Einhebung der Wohlfahrtsfondsbeiträge ohne weitere Voraussetzung`
* `@nicht-modelliert 10011138/p108a/abs2: Zufluss weiterer Mittel`
* `@nicht-modelliert 10011138/p108a/abs3: Finanzierungsverfahren, Wahl der Satzung`
* `@nicht-modelliert 10011138/p109/abs2/s1/satz1: Festsetzung betragsmäßig oder in Relation, Beitragsordnung`
* `@nicht-modelliert 10011138/p109/abs2/s1/satz2: Gruppenpraxisanteil, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p109/abs2/s1/satz3: Verweis auf die Beitragsordnung`
* `@nicht-modelliert 10011138/p109/abs2/z1-3: Bemessungskriterien, Gestaltungsauftrag`
* `@nicht-modelliert 10011138/p109/abs2/satz1: Bedachtnahme`
* `@nicht-modelliert 10011138/p109/abs2/s1/satz4-5: Beitragsordnung, Mahnspesen bei Verspätung`
* `@nicht-modelliert 10011138/p109/abs5/satz2-5: Inhalt der Beitragsordnung, Datenübermittlung und Weitergabeverbot`
* `@nicht-modelliert 10011138/p109/abs7/satz2-3: Daten vom Dienstgeber, Weitergabeverbot`
* `@nicht-modelliert 10011138/p110/abs2: Beiträge der außerordentlichen Fondsmitglieder in der Beitragsordnung`
* `@nicht-modelliert 10011138/p112/abs4/satz1-3: Berechnung des Nachzahlungsbetrags nach der Satzung`
* `@nicht-modelliert 10011138/p112/abs6/satz1-2: Verwendung nicht rückerstatteter Beiträge, Beitragsordnung und sinngemäße Überweisung`
* `@nicht-modelliert 10011138/p113/abs1/satz1: getrennte Verwaltung durch den Verwaltungsausschuss`
* `@nicht-modelliert 10011138/p113/abs1/satz2: Betrauung eines Dritten, Satzung`
* `@nicht-modelliert 10011138/p113/abs2/satz1-3: Zusammensetzung des Verwaltungsausschusses`
* `@nicht-modelliert 10011138/p113/abs2/z1-2: Bestellung und Wahl der weiteren Mitglieder`
* `@nicht-modelliert 10011138/p113/abs2/s1/satz1-2: Nachnominierung`
* `@nicht-modelliert 10011138/p113/abs3/satz6: Führung der Geschäfte durch den Vorsitzenden`
* `@nicht-modelliert 10011138/p113/abs4/satz2: redaktionelle Anmerkung (Abs 5 bis 7 aufgehoben)`
* `@nicht-modelliert 10011138/p113/abs3/satz8: sinngemäße Anwendung des § 83 Abs 10`
* `@nicht-modelliert 10011138/p116/t1/satz1-2: Auftrag an Satzung und Beitragsordnung`
* `@nicht-modelliert 10011138/p116a/t1: Auskunftspflicht gegenüber der Zahnärztekammer`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96a, 108 bis 116a ÄrzteG (Fondsbeiträge, Höchstsatz, Befreiung, Überweisung, Rückersatz) | `aerzteg_beitrag_hoechstens_18_prozent`, `aerzteg_erste_kammer_bleibt`, `aerzteg_ueberweisung_70_und_90`, `aerzteg_grundleistung_bleibt_bei_taetigkeit`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.WohlfahrtsfondsBeitraege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AerzteG.Kammerumlage (zinssatzZulaessig abzugZulaessig)

/-! ## Meldedaten (§ 96a) -/

/-- @key 10011138/p96a/t1/satz2
    § 96a: Der Höchstbeitrag darf vorgeschrieben werden, wenn die Daten trotz nachweislicher Aufforderung nach einer angemessenen Nachfrist nicht oder unvollständig übermittelt werden, nur bis zur Nachreichung. -/
def hoechstbeitragZulaessig (nachweislichAufgefordert : Bool) (angemesseneNachfristAbgelaufen datenVollstaendig nachgereicht : Bool) : Bool :=
  nachweislichAufgefordert && angemesseneNachfristAbgelaufen && !datenVollstaendig && !nachgereicht

/-- @key 10011138/p96a/t1/satz1
    § 96a: Satzung und Beitragsordnung legen fest, welche Daten unverzüglich zu melden sind; was sie nicht nennen, ist offen. -/
def meldepflichtig (inSatzungOderBeitragsordnung : Option Bool) : Wertung :=
  match inSatzungOderBeitragsordnung with
  | some b => .ofBool b
  | none => .offen

/-! ## Veranlagung und Höhe (§§ 108, 108a, 109) -/

/-- Maßstab der Veranlagung. -/
inductive Veranlagungsmassstab where
  /-- Richtlinien der Satzung. -/
  | satzung
  /-- Grundsätze des § 25 PKG (ohne § 203), sinngemäß. -/
  | pkg25
  deriving DecidableEq, Repr

/-- @key 10011138/p108/abs1/satz1, 10011138/p108/abs1/satz2
    § 108 Abs 1: Satzungsrichtlinien; ohne sie gelten die Grundsätze des § 25 PKG sinngemäß. -/
def veranlagung (satzungHatRichtlinien : Bool) : Veranlagungsmassstab := if satzungHatRichtlinien then .satzung else .pkg25

/-- @key 10011138/p109/abs1a/satz1, 10011138/p109/abs1a/satz2
    § 109 Abs 1a: Tätigkeiten sind die nach §§ 45 bis 47 (und §§ 27 bis 29 ZÄG), auf Grund derer eingetragen wurde; Nebentätigkeiten nach § 29 Abs 1 Z 6 (und §§ 11 Abs 2 Z 18, 14 Abs 1 Z 8 ZÄG) zählen nicht. -/
def taetigkeitImSinnDesFonds (nachPar45bis47 eingetragenDeshalb nebentaetigkeit : Bool) : Bool :=
  nachPar45bis47 && eingetragenDeshalb && !nebentaetigkeit

/-- Die erste Aufnahme des Berufs. -/
structure Berufsweg where
  /-- Kammer der ersten Aufnahme (1 bis 9); `none`, wenn gleichzeitig in mehreren begonnen. -/
  erste : Option Nat
  /-- Die gewählte Kammer bei gleichzeitigem Beginn. -/
  gewaehlt : Option Nat
  /-- Die Tätigkeit dort ist noch aufrecht. -/
  ersteAufrecht : Bool
  /-- Die Tätigkeit dort ist endgültig beendet (Verlegung, Streichung), nicht bloß unterbrochen. -/
  endgueltigBeendet : Bool
  /-- Unterbrechung dort in vollen Monaten (0, wenn keine). -/
  unterbrechungMonate : Nat
  /-- Die Tätigkeit anderswo beruht auf dienstrechtlichen Vorschriften (§ 68 Abs 4). -/
  dienstrechtlicheAbwesenheit : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p109/abs1/satz1, 10011138/p109/abs1/satz2, 10011138/p109/abs1/satz3, 10011138/p109/abs1/satz4
    § 109 Abs 1: Beiträge an den Fonds der Kammer, in deren Bereich zuerst begonnen wurde, solange die Tätigkeit dort aufrecht ist; Unterbrechung unter sechs Monaten und dienstrechtliche Abwesenheit zählen als ununterbrochen; bei gleichzeitigem Beginn Wahl. Ist die Tätigkeit dort endgültig beendet oder sechs Monate unterbrochen, gilt diese Zuständigkeit nicht mehr (`none`); nach einer Verlegung ist die neue Kammer zuständig (§ 115 Abs 1). -/
def fondsKammer (b : Berufsweg) : Option Nat :=
  if b.ersteAufrecht || (!b.endgueltigBeendet && (b.unterbrechungMonate < 6 || b.dienstrechtlicheAbwesenheit)) then
    (match b.erste with
      | some k => some k
      | none => b.gewaehlt)
  else none

/-- Höchstbeitrag 18 vH der jährlichen Einnahmen (Cent, abgerundet). -/
def beitragHoechstens (einnahmen : Nat) : Nat := einnahmen * 18 / 100

/-- @key 10011138/p109/abs3, 10011138/p109/abs4
    § 109 Abs 3 und 4: höchstens 18 vH; wer freiwillig höhere Leistungen erwirbt (Satzung), kann mehr zahlen. -/
def beitragZulaessig (beitrag einnahmen : Nat) (freiwilligHoeherNachSatzung : Option Bool) : Wertung :=
  if beitrag ≤ beitragHoechstens einnahmen then .ja
  else match freiwilligHoeherNachSatzung with
    | some b => .ofBool b
    | none => .offen

/-- @key 10011138/p109/abs6/satz1, 10011138/p109/abs6/satz2
    § 109 Abs 6: Bei Dienstverhältnissen ist Bemessungsgrundlage jedenfalls der monatliche Bruttogrundgehalt ohne Zulagen und Zuschläge nach § 68 und sonstige Bezüge nach § 67 EStG. -/
def grundgehalt (brutto zulagen68 sonstige67 : Nat) : Option Nat :=
  if zulagen68 + sonstige67 ≤ brutto then some (brutto - zulagen68 - sonstige67) else none

/-- Wer den Beitrag einbehält. -/
inductive Abzugsstelle where
  /-- Der Dienstgeber. -/
  | dienstgeber
  /-- Sozialversicherungsträger oder Krankenfürsorgeeinrichtung. -/
  | versicherung
  /-- Niemand; der Arzt zahlt selbst. -/
  | keine
  deriving DecidableEq, Repr

/-- @key 10011138/p109/abs5/satz1, 10011138/p109/abs7/satz1
    § 109 Abs 5 und 7: Bei Dienstverhältnissen (Beiträge nach Abs 6) behält der Dienstgeber ein und führt bis zum 15. Tag nach dem Kalendermonat ab; bei Vertragsärzten der Träger, nur wenn die Beitragsordnung es vorsieht. -/
def abzugsstellen (imDienstverhaeltnis vertragsarzt beitragsordnungSieht : Bool) : List Abzugsstelle :=
  let l := (if imDienstverhaeltnis then [Abzugsstelle.dienstgeber] else []) ++
    (if vertragsarzt && beitragsordnungSieht then [Abzugsstelle.versicherung] else [])
  if l.isEmpty then [.keine] else l

/-- Dienstgeber: bis zum 15. Tag nach Ablauf des Kalendermonats. -/
def dienstgeberAbfuhrRechtzeitig (jahr monat : Nat) (abgefuehrt : Datum) : Wertung :=
  AustrianLawLean.AerzteG.Kammerumlage.abfuhrDienstgeberRechtzeitig jahr monat abgefuehrt

/-! ## Pensionssicherungsbeitrag und Todesfallbeiträge (§ 109 Abs 8 und 9) -/

/-- Die Voraussetzungen des Pensionssicherungsbeitrags. -/
structure Sicherung where
  /-- Die Satzung sieht ihn vor. -/
  satzungSieht : Bool
  /-- Die versicherungsmathematische Deckung fehlt. -/
  unterdeckung : Bool
  /-- Zwei voneinander unabhängige Gutachten von Aktuaren. -/
  gutachtenAktuare : Nat
  /-- Beitrag für die Gruppe in den letzten fünf Jahren vor dem Beschluss abgesenkt. -/
  inFuenfJahrenAbgesenkt : Bool
  /-- Prozentsatz der Kammerangehörigen zur Deckung ohne Pensionswirkung, in Zehntelprozent. -/
  anteilAktiver : Nat
  deriving DecidableEq, Repr

/-- @key 10011138/p109/abs8/satz1, 10011138/p109/abs8/satz2, 10011138/p109/abs8/satz3, 10011138/p109/abs8/satz4
    § 109 Abs 8: Höchstsatz in Zehntelprozent: der Anteil der Aktiven, höchstens 20 vH; 0, wenn eine Voraussetzung fehlt oder der Beitrag in den letzten fünf Jahren abgesenkt wurde. -/
def sicherungsbeitragHoechstsatz (s : Sicherung) : Nat :=
  if s.satzungSieht && s.unterdeckung && 2 ≤ s.gutachtenAktuare && !s.inFuenfJahrenAbgesenkt then min s.anteilAktiver 200 else 0

/-- Nur bis zur Deckung. -/
def sicherungsbeitragNochZulaessig (deckungErreicht : Bool) : Bool := !deckungErreicht

/-- @key 10011138/p109/abs9
    § 109 Abs 9: Sieht die Satzung Todesfallleistungen für Versorgungsbezieher vor, kann sie Beiträge verlangen, höchstens in Höhe derer für ordentliche Angehörige. -/
def todesfallbeitragHoechstens (satzungSiehtLeistungFuerBezieher satzungVerpflichtet : Bool) (ordentlicherBeitrag : Nat) : Nat :=
  if satzungSiehtLeistungFuerBezieher && satzungVerpflichtet then ordentlicherBeitrag else 0

/-! ## Außerordentliche Fondsmitglieder, Rückstände, Ermäßigung (§§ 110 bis 111) -/

/-- @key 10011138/p110/abs1
    § 110 Abs 1: Personen nach § 68 Abs 5 (und § 10 Abs 2 ZÄKG) kann der Verwaltungsausschuss auf Antrag als außerordentliche Fondsmitglieder aufnehmen. -/
def fondsaufnahmeMoeglich (ausserordentlichEintragbarOderZahnaerzte antrag : Bool) : Wertung :=
  if ausserordentlichEintragbarOderZahnaerzte && antrag then .offen else .nein

/-- @key 10011138/p110a/abs1/satz1
    § 110a Abs 1: Rückständige Fondsbeiträge können nach dem Verwaltungsvollstreckungsgesetz eingebracht werden. -/
def vvgEinbringbar (rueckstand : Bool) : Wertung := AustrianLawLean.AerzteG.Kammerumlage.vvgEinbringbar rueckstand

/-- @key 10011138/p110a/abs1/satz2
    § 110a Abs 1: Verzugszinsen bis 8 vH im Jahr, wenn die Beitragsordnung sie vorsieht (wie bei der Umlage). -/
def zinsenZulaessig (ordnungSiehtZinsen : Bool) (satz : Nat) : Bool := zinssatzZulaessig ordnungSiehtZinsen satz

/-- @key 10011138/p110a/abs2
    § 110a Abs 2: Fällige Beiträge können von Leistungen abgezogen werden, wenn die Beitragsordnung es bestimmt. -/
def abzug (ordnungSieht faellig : Bool) : Bool := abzugZulaessig ordnungSieht faellig

/-- @key 10011138/p111/t1
    § 111: Ermäßigung oder in Härtefällen Nachlass auf Antrag, wenn die Satzung es vorsieht, nach Billigkeit. Auch für den Pensionssicherungsbeitrag. -/
def ermaessigung (satzungSieht : Option Bool) (antrag : Bool) (umstaende : Wertung) : Wertung :=
  match satzungSieht with
  | some false => .nein
  | none => if !antrag then .nein else .offen
  | some true => if !antrag then .nein else umstaende.und .offen

/-! ## Befreiung (§ 112) -/

/-- Wofür die Beitragspflicht bestehen bleibt. -/
structure Restpflicht where
  /-- Grundleistung. -/
  grundleistung : Wertung
  /-- Ergänzungsleistungen (nur bei Tätigkeit nach § 45 Abs 2). -/
  ergaenzung : Wertung
  /-- Todesfallbeihilfe und Unterstützungsleistungen. -/
  todesfallUndUnterstuetzung : Wertung
  deriving DecidableEq, Repr

/-- @key 10011138/p112/abs1/satz1, 10011138/p112/abs1/satz2, 10011138/p112/abs1/satz3, 10011138/p112/abs1/satz4
    § 112 Abs 1: Befreiung auf Antrag bei gleichwertigem Anspruch aus einem rechtlich unkündbaren öffentlichen Dienstverhältnis (faktische Unkündbarkeit genügt nicht, VwGH 2012/11/0214; auch ein Anspruch nach dem ASVG daraus zählt, VwGH Ra 2017/11/0061). Wer eine Tätigkeit nach § 45 Abs 2 (§ 23 Z 1 ZÄG) ausübt, zahlt jedenfalls zur Grundleistung; ob auch zu Ergänzungsleistungen, Todesfallbeihilfe und Unterstützung, sagt die Satzung. Ohne solche Tätigkeit kann die Satzung nur die Beiträge zu Todesfallbeihilfe und Unterstützung belassen. `oeffentlicheKoerperschaft`: Dienstgeber ist eine Gebietskörperschaft oder andere öffentlich-rechtliche Körperschaft. `none`, wenn keine Befreiung. -/
def befreiungAbs1 (antrag oeffentlicheKoerperschaft deIureUnkuendbar nachweisGleichwertig freiberuflichTaetig : Bool) (satzungBehaeltZusatz : Option Bool) : Option Restpflicht :=
  if !(antrag && oeffentlicheKoerperschaft && deIureUnkuendbar && nachweisGleichwertig) then none
  else
    let z : Wertung := match satzungBehaeltZusatz with
      | some b => .ofBool b
      | none => .offen
    some ⟨.ofBool freiberuflichTaetig, if freiberuflichTaetig then z else .nein, z⟩

/-- Der Grund der Befreiung nach Abs 2. -/
inductive Versorgung where
  /-- Gleichwertig aus dem Fonds einer anderen Ärztekammer. -/
  | andererFondsGleichwertig
  /-- Zumindest annähernd gleichwertig aus einem berufsständischen Versorgungswerk im EWR. -/
  | ewrWerkAnnaehernd
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- @key 10011138/p112/abs2/satz1, 10011138/p112/abs2/satz2
    § 112 Abs 2: Auf Antrag gänzliche Befreiung; rückwirkend längstens bis 1. Jänner 2005. -/
def befreiungAbs2 (antrag : Bool) (v : Versorgung) : Bool := antrag && v != .keiner

/-- Ob eine Befreiung ab diesem Tag noch rückwirkend zulässig ist. -/
def rueckwirkungZulaessig (ab : Datum) : Bool := Datum.le ⟨2005, 1, 1⟩ ab

/-- @key 10011138/p112/abs3/satz1, 10011138/p112/abs3/satz2
    § 112 Abs 3: Wer erst nach Vollendung des 35. Lebensjahres beitragspflichtig wird, muss nachzahlen, wenn die Satzung das vorsieht; nicht für Zeiten, in denen er in einem EWR-Staat oder der Schweiz in der Sozialversicherung versichert war. -/
def nachzahlungspflichtig (nach35Beitragspflichtig : Bool) (satzungSieht : Option Bool) (imAuslandVersichert : Bool) : Wertung :=
  if !nach35Beitragspflichtig || imAuslandVersichert then .nein
  else match satzungSieht with
    | some b => .ofBool b
    | none => .offen

/-- @key 10011138/p112/abs5
    § 112 Abs 5: Bei Befreiung sind Leistungen entsprechend dem Ausmaß der Befreiung ganz oder teilweise ausgeschlossen: bei gänzlicher Befreiung ganz, sonst kommt es auf das Ausmaß an (offen). -/
def leistungAusgeschlossenBei (befreit zurGaenze : Bool) : Wertung :=
  if !befreit then .nein else if zurGaenze then .ja else .offen

/-! ## Verwaltungsausschuss und Überprüfung (§§ 113, 114) -/

/-- @key 10011138/p113/abs3/satz1, 10011138/p113/abs3/satz2, 10011138/p113/abs3/satz3, 10011138/p113/abs3/satz4, 10011138/p113/abs3/satz5
    § 113 Abs 3: Vorsitz und Stellvertretung mit absoluter Mehrheit, sonst engere Wahl der zwei Stärksten, Los bei Gleichstand. Die engere Wahl rechnet `Kammerorgane.engereWahl`. -/
def vorsitzGewaehlt (gueltig ja : Nat) : Bool := ja ≤ gueltig && gueltig < 2 * ja

/-- @key 10011138/p113/abs3/satz7, 10011138/p113/abs4/satz1
    § 113 Abs 3 und 4: beschlussfähig mit der Hälfte, Beschlüsse mit einfacher Mehrheit der gültigen Stimmen. -/
def ausschussBeschluss (mitglieder anwesend ja nein : Nat) : Bool := mitglieder ≤ 2 * anwesend && anwesend ≤ mitglieder && nein < ja

/-- @key 10011138/p114/abs1/satz1, 10011138/p114/abs1/satz2, 10011138/p114/abs1/z1, 10011138/p114/abs1/z2, 10011138/p114/abs1/s1, 10011138/p114/abs2
    § 114: Überprüfung mindestens einmal jährlich durch drei Rechnungsprüfer (einer von der Zahnärztekammer, zwei von der Vollversammlung) mit Stellvertretern; sie dürfen nicht im Verwaltungsausschuss sein. -/
def pruefungGesetzmaessig (pruefungenImJahr vonZahnaerztekammer vonVollversammlung stellvertreter : Nat) (einerImAusschuss : Bool) : Bool :=
  1 ≤ pruefungenImJahr && vonZahnaerztekammer == 1 && vonVollversammlung == 2 && stellvertreter == 3 && !einerImAusschuss

/-! ## Überweisung und Rückersatz (§ 115) -/

/-- Die Beiträge ohne die für bestimmte Zwecke (Bestattung, Hinterbliebene, Krankheit) vorgesehenen Teile. -/
def massgeblich (beitraege zweckgebunden : Nat) : Nat := beitraege - zweckgebunden

/-- @key 10011138/p115/abs1/satz1, 10011138/p115/abs1/satz2, 10011138/p115/abs2/satz1, 10011138/p115/abs2/satz2, 10011138/p115/abs2/satz3
    § 115 Abs 1 und 2: Bei dauernder Verlegung mindestens 70 vH (nach der Ausbildung mindestens 90 vH) an die neue Kammer; während der Ausbildung nichts. Ergebnis: Mindestbetrag in Cent. -/
def ueberweisungMindestens (dauernd inAusbildung ueberweisungNachAusbildung : Bool) (beitraege zweckgebunden : Nat) : Nat :=
  if !dauernd || inAusbildung then 0
  else massgeblich beitraege zweckgebunden * (if ueberweisungNachAusbildung then 90 else 70) / 100

/-- @key 10011138/p115/abs1/satz3, 10011138/p115/abs3
    § 115 Abs 1 und 3: Bei Streichung Rückersatz mindestens 50 vH, nur mit schriftlicher Bestätigung, in keinem EWR-Staat und nicht in der Schweiz in der Sozialversicherung zu sein. -/
def rueckersatzMindestens (gestrichen keineAuslandsversicherungBestaetigt : Bool) (beitraege zweckgebunden : Nat) : Nat :=
  if !gestrichen || !keineAuslandsversicherungBestaetigt then 0 else massgeblich beitraege zweckgebunden * 50 / 100

/-- § 115 Abs 1: Bei Streichung wegen Einstellung (§ 59 Abs 1 Z 3) oder Verzicht (Z 6) erst nach drei Jahren, sofern keine neue Eintragung und kein Leistungsanspruch; bei anderer Streichung sofort. Eine Untersagung bis drei Monate führt zu keiner Streichung und zu keinem Rückersatz. -/
def rueckersatzFaellig (grund : AustrianLawLean.AerzteG.Erloeschen.Grund) (ereignis heute : Datum) (neuEingetragen leistungsanspruch : Bool) : Bool :=
  match grund with
  | .einstellung | .verzicht => !neuEingetragen && !leistungsanspruch && Datum.lt (Datum.plusJahre ereignis 3) heute
  | g => AustrianLawLean.AerzteG.Erloeschen.verfahren g != .keineStreichung

/-! ## Sätze und Beispiele -/

/-- Mehr als 18 vH der Einnahmen dürfen es nicht sein, außer freiwillig nach der Satzung. -/
theorem aerzteg_beitrag_hoechstens_18_prozent :
    beitragZulaessig 1800 10000 (some false) = .ja ∧ beitragZulaessig 1801 10000 (some false) = .nein ∧
    beitragZulaessig 1801 10000 (some true) = .ja ∧ beitragZulaessig 1801 10000 none = .offen := by decide

def weg : Berufsweg := { erste := some 2, gewaehlt := none, ersteAufrecht := true, endgueltigBeendet := false, unterbrechungMonate := 0, dienstrechtlicheAbwesenheit := false }

/-- Die Kammer der ersten Aufnahme bleibt, auch bei kurzer Unterbrechung. -/
theorem aerzteg_erste_kammer_bleibt :
    fondsKammer weg = some 2 ∧ fondsKammer { weg with ersteAufrecht := false, unterbrechungMonate := 5 } = some 2 ∧
    fondsKammer { weg with ersteAufrecht := false, unterbrechungMonate := 6 } = none ∧
    fondsKammer { weg with ersteAufrecht := false, endgueltigBeendet := true, unterbrechungMonate := 1 } = none ∧
    fondsKammer { weg with ersteAufrecht := false, unterbrechungMonate := 12, dienstrechtlicheAbwesenheit := true } = some 2 ∧
    fondsKammer { weg with erste := none, gewaehlt := some 5 } = some 5 ∧ fondsKammer { weg with erste := none } = none := by decide

/-- Wechsel 70 vH, nach der Ausbildung 90 vH, während der Ausbildung nichts. -/
theorem aerzteg_ueberweisung_70_und_90 :
    ueberweisungMindestens true false false 100000 10000 = 63000 ∧ ueberweisungMindestens true false true 100000 10000 = 81000 ∧
    ueberweisungMindestens true true false 100000 10000 = 0 ∧ ueberweisungMindestens false false false 100000 10000 = 0 := by decide

/-- Wer weiter freiberuflich tätig ist, kann sich von der Grundleistung nicht befreien. -/
theorem aerzteg_grundleistung_bleibt_bei_taetigkeit :
    (befreiungAbs1 true true true true true (some false)).map (·.grundleistung) = some .ja ∧
    (befreiungAbs1 true true true true false (some false)).map (·.grundleistung) = some .nein ∧
    befreiungAbs1 false true true true true (some false) = none ∧ befreiungAbs1 true true false true true (some false) = none ∧
    befreiungAbs1 true true true false true (some false) = none := by decide

example : hoechstbeitragZulaessig true true false false = true ∧ hoechstbeitragZulaessig false true false false = false ∧
    hoechstbeitragZulaessig true false false false = false ∧ hoechstbeitragZulaessig true true true false = false ∧
    hoechstbeitragZulaessig true true false true = false := by decide
example : meldepflichtig (some true) = .ja ∧ meldepflichtig (some false) = .nein ∧ meldepflichtig none = .offen ∧
    veranlagung true = .satzung ∧ veranlagung false = .pkg25 := by decide
example : taetigkeitImSinnDesFonds true true false = true ∧ taetigkeitImSinnDesFonds true true true = false ∧
    taetigkeitImSinnDesFonds false true false = false ∧ taetigkeitImSinnDesFonds true false false = false := by decide
example : beitragHoechstens 10000 = 1800 ∧ grundgehalt 5000 1000 500 = some 3500 ∧ grundgehalt 1000 600 600 = none := by decide
example : abzugsstellen true false false = [.dienstgeber] ∧ abzugsstellen false true true = [.versicherung] ∧
    abzugsstellen false true false = [.keine] ∧ abzugsstellen false false true = [.keine] ∧
    abzugsstellen true true true = [.dienstgeber, .versicherung] := by decide
example : dienstgeberAbfuhrRechtzeitig 2027 1 ⟨2027, 2, 15⟩ = .ja ∧ dienstgeberAbfuhrRechtzeitig 2027 1 ⟨2027, 2, 16⟩ = .nein := by decide +kernel
def sich : Sicherung := ⟨true, true, 2, false, 150⟩
example : sicherungsbeitragHoechstsatz sich = 150 ∧ sicherungsbeitragHoechstsatz { sich with anteilAktiver := 250 } = 200 ∧
    sicherungsbeitragHoechstsatz { sich with gutachtenAktuare := 1 } = 0 ∧ sicherungsbeitragHoechstsatz { sich with satzungSieht := false } = 0 ∧
    sicherungsbeitragHoechstsatz { sich with unterdeckung := false } = 0 ∧ sicherungsbeitragHoechstsatz { sich with inFuenfJahrenAbgesenkt := true } = 0 ∧
    sicherungsbeitragNochZulaessig false = true ∧ sicherungsbeitragNochZulaessig true = false := by decide
example : todesfallbeitragHoechstens true true 100 = 100 ∧ todesfallbeitragHoechstens false true 100 = 0 ∧ todesfallbeitragHoechstens true false 100 = 0 := by decide
example : fondsaufnahmeMoeglich true true = .offen ∧ fondsaufnahmeMoeglich false true = .nein ∧ fondsaufnahmeMoeglich true false = .nein := by decide
example : vvgEinbringbar true = .ja ∧ vvgEinbringbar false = .nein ∧ zinsenZulaessig true 800 = true ∧ zinsenZulaessig true 801 = false ∧
    zinsenZulaessig false 1 = false ∧ abzug true true = true ∧ abzug false true = false := by decide
example : ermaessigung (some true) true .ja = .offen ∧ ermaessigung (some true) true .nein = .nein ∧ ermaessigung (some true) false .ja = .nein ∧
    ermaessigung (some false) true .ja = .nein ∧ ermaessigung none true .ja = .offen ∧ ermaessigung none false .ja = .nein := by decide
example : befreiungAbs1 true true true true true (some true) = some ⟨.ja, .ja, .ja⟩ ∧ befreiungAbs1 true true true true true none = some ⟨.ja, .offen, .offen⟩ ∧
    befreiungAbs1 true true true true false (some true) = some ⟨.nein, .nein, .ja⟩ := by decide
example : befreiungAbs1 true false true true true (some false) = none := by decide
example : befreiungAbs2 true .andererFondsGleichwertig = true ∧ befreiungAbs2 true .ewrWerkAnnaehernd = true ∧ befreiungAbs2 true .keiner = false ∧
    befreiungAbs2 false .andererFondsGleichwertig = false := by decide
example : rueckwirkungZulaessig ⟨2005, 1, 1⟩ = true ∧ rueckwirkungZulaessig ⟨2004, 12, 31⟩ = false := by decide
example : nachzahlungspflichtig true (some true) false = .ja ∧ nachzahlungspflichtig true (some false) false = .nein ∧
    nachzahlungspflichtig true none false = .offen ∧ nachzahlungspflichtig false (some true) false = .nein ∧
    nachzahlungspflichtig true (some true) true = .nein ∧ leistungAusgeschlossenBei true false = .offen ∧ leistungAusgeschlossenBei true true = .ja ∧
    leistungAusgeschlossenBei false true = .nein := by decide
example : vorsitzGewaehlt 5 3 = true ∧ vorsitzGewaehlt 6 3 = false ∧ vorsitzGewaehlt 5 6 = false := by decide
example : ausschussBeschluss 6 3 2 1 = true ∧ ausschussBeschluss 6 2 2 0 = false ∧ ausschussBeschluss 6 7 2 0 = false ∧ ausschussBeschluss 6 4 2 2 = false := by decide
example : pruefungGesetzmaessig 1 1 2 3 false = true ∧ pruefungGesetzmaessig 0 1 2 3 false = false ∧ pruefungGesetzmaessig 1 0 2 3 false = false ∧
    pruefungGesetzmaessig 1 1 3 3 false = false ∧ pruefungGesetzmaessig 1 1 2 2 false = false ∧ pruefungGesetzmaessig 1 1 2 3 true = false := by decide
example : massgeblich 100 10 = 90 ∧ rueckersatzMindestens true true 100000 10000 = 45000 ∧ rueckersatzMindestens false true 100000 10000 = 0 ∧
    rueckersatzMindestens true false 100000 10000 = 0 := by decide
example : rueckersatzFaellig .verzicht ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ false false = false ∧
    rueckersatzFaellig .verzicht ⟨2027, 1, 1⟩ ⟨2030, 1, 2⟩ false false = true ∧
    rueckersatzFaellig .einstellung ⟨2027, 1, 1⟩ ⟨2030, 1, 2⟩ true false = false ∧
    rueckersatzFaellig .einstellung ⟨2027, 1, 1⟩ ⟨2030, 1, 2⟩ false true = false ∧
    rueckersatzFaellig .streichung ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ false false = true ∧
    rueckersatzFaellig (.befristeteUntersagung ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩) ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ false false = false := by decide +kernel

-- Grenzfälle
example : grundgehalt 100 60 40 = some 0 ∧ vorsitzGewaehlt 5 5 = true ∧ ausschussBeschluss 6 6 2 1 = true := by decide

end AustrianLawLean.AerzteG.WohlfahrtsfondsBeitraege
