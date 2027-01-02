import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Leistungen des Wohlfahrtsfonds: Alter, Invalidität, Kinder, Hinterbliebene, Krankheit (§§ 96 bis 107)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 96 (`NOR40072003`), § 96a (`NOR40072004`), § 97 (`NOR40072005`), § 98 (`NOR40114424`), § 99 (`NOR40072007`), § 100 (`NOR40072008`), § 101 (`NOR40114425`), § 102 (`NOR40114426`),
§ 103 (`NOR40022930`), § 104 (`NOR40114427`), § 105 (`NOR12142743`), § 106 (`NOR40114428`), § 107 (`NOR40114429`).

**Gesetz und Satzung:** Was nur die Satzung bestimmt, ist ein eigener Eingang; ist er unbekannt, ist das Ergebnis offen. Pflichtleistungen (§ 98 Abs 1) und Kannleistungen (§ 98 Abs 1a) bleiben getrennt.

Zitate:
* **§ 99 Abs 1 ÄrzteG** (Auszug): „Die Altersversorgung wird mit Vollendung des 65. Lebensjahres gewährt“.
* **§ 101 Abs 3 ÄrzteG** (Auszug): „bei Verehelichung oder bei Begründung einer eingetragenen Partnerschaft.“
* **§ 102 Abs 7 ÄrzteG** (Auszug): „beträgt 60 vH der Alters- oder Invaliditätsversorgung, die dem Verstorbenen im Zeitpunkt seines Ablebens gebührt hat oder gebührt hätte.“

## Rechtsprechung

RIS-Abfrage am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §N"`, Rechtssätze mit Text). Treffer (Justiz/VwGH/VfGH): § 96 –/2/3, § 97 –/3/3, § 104 –/10/5, § 105 –/3/0, § 107 –/2/0 (je VwGH/VfGH, Justiz ohne Treffer), § 98 1/10/7, § 99 0/4/1, § 100 0/17/6, § 101 3/4/2, § 102 1/10/3, § 103 0/6/1, § 106 0/12/0.

* VfGH V62/2014 (2014-12-02): Die Satzung darf die Invaliditätsversorgung nicht davon abhängig machen, dass alle Vorschreibungen gedeckt sind (`satzungsvoraussetzungenErfuellt`).
* VwGH 2009/11/0233 (2011-05-24): Keine Berufsunfähigkeit, solange der Arzt ärztlich in anderer Weise tätig sein kann; Feststellung durch Sachverständige (`invaliditaetsversorgung`, Eingang `unfaehig`).
* VfGH V67/2024 (2025-03-11): Kinderunterstützung und Waisenversorgung bis 27 dürfen nicht an den Bezug der Familienbeihilfe gebunden werden (`kinderAnspruch`).
* VwGH Ra 2019/11/0021 (2019-03-13): Eine Lebensgemeinschaft begründet keine Witwenversorgung (`witwenversorgungAnspruch`).
* VwGH Ro 2019/11/0008 (2020-07-15) und Ra 2017/11/0146: Die Unterhaltspflicht muss beim Tod bestehen und der Höhe nach bestimmbar sein (`frueherEheAnspruch`).
* VwGH 2011/11/0185 (2013-11-21, zu einer Satzung): Der Anspruch der früheren Ehefrau hängt nicht von der Meldung einer Wiederverehelichung oder Zusatzbeiträgen ab; keine Verjährung vorgesehen.
* VwGH 2003/11/0063 (2007-09-27, Satzung Tirol) und Ra 2017/11/0015 (2017-04-27, Satzung Niederösterreich): Die Satzung darf für den Antrag auf Krankenunterstützung eine Verfallsfrist setzen (in Tirol sechs Monate); wer sie versäumt, verliert den Anspruch. Im Modell Teil von `satzungErfuellt` (`krankenunterstuetzung`).
* VwGH Ro 2015/11/0017 (2016-05-25, Satzung Niederösterreich): Krankenunterstützung wird zeitraumbezogen, nach Tagen beurteilt.
* VwGH 2001/11/0369 (2002-05-28): Angehörige haben keinen eigenen Anspruch auf Ersatz von Krankenhauskosten; er steht dem Mitglied zu (`kostenbeitragHoechstens`).
* VwGH 2003/11/0295 (2005-03-17, Satzung Wien): Auch Wahlkinder sind Waisen (`waisenversorgung`).
* VwGH Ro 2014/11/0091 (2014-12-16): Ob es Bestattungsbeihilfe und Hinterbliebenenunterstützung gibt, entscheidet seit 1. Jänner 2006 die Satzung (`todesfallLeistung`).
* VfGH G158/04 (2005-03-03): § 102 Abs 8 aufgehoben.
* VfGH V211/2022 (2023-12-01): §§ 102 und 116 bestimmen die Satzungsermächtigung hinreichend.

* RS0132866 (OGH, 4Ob163/19b, 2019; 10ObS149/20i, 2020): »Für die Frage, ob es sich bei einer Streitigkeit über eine Versorgungsleistung nach dem ÄrzteG um eine Verwaltungssache oder eine gerichtliche Rechtssache handelt, ist § 65 ASGG analog anzuwenden.«
* RS0130502 (OGH, 3Ob100/15z, 2015, zu § 101 Abs 1 idF BGBl 2001/110): »Eine dem Kind gewährte Kinderunterstützung gemäß § 101 Abs 1 ÄrzteG idF BGBl 2001/110 ist Eigeneinkommen des Kindes.« (Unterhaltsfolge, keine Anspruchsvoraussetzung)
* RS0112964 (OGH, 1Ob76/99d und 2Ob220/04y): betrifft die Unterhaltsbemessung, nicht den Anspruch.

## Spannungen

### Vorübergehende Berufsunfähigkeit doppelt

**Art:** Wortlaut. **Wortlaut:** § 100 Abs 2 Satz 2 und Abs 3 Satz 1 sind wortgleich; der VfGH hält das für ein Redaktionsversehen (V62/2014).
**Modell:** `invaliditaetsversorgung` rechnet die Grenze von drei Monaten einmal; die Wiederholung ändert nichts.

### Eingetragene Partner bei Zahl der Zahlungen und Abfindung

**Art:** Wortlaut. **Wortlaut:** § 98 Abs 3 Satz 2 und Abs 5 Satz 4 nennen „Abs. 1 Z 1 bis 3, 4 lit. a und b“, nicht die Versorgung des hinterbliebenen eingetragenen Partners in lit. c.
**Modell:** `zahlungenZulaessig` und `abfindungMoeglich` behandeln `Leistung.witwen` einschließlich der eingetragenen Partner gleich; für lit. c allein ist das eine Auslegung.

### Ausbildung und Waisen

**Art:** Wortlaut. **Wortlaut:** § 101 Abs 2 Z 1 nennt Schul- oder Berufsausbildung, Z 2 „Berufs- oder Schulausbildung“; § 103 Abs 1 übernimmt die Voraussetzungen des § 101 Abs 1 bis 3 für Waisen.
**Modell:** `kinderAnspruch` gilt für beide.

## Annahmen

* Ein Lebensjahr ist mit Beginn des Geburtstags vollendet (§ 902 Abs 2, § 903 ABGB).
* Drei Jahre Ehedauer sind mit dem Ablauf des Tages vor dem dritten Jahrestag erreicht; Tod genau an diesem Vortag ist offen.
* Drei Monate Berufsunfähigkeit sind vom Beginn bis zum Vortag des Monatstags drei Monate später.
* Ansprüche und Anwartschaften, die beim Außerkrafttreten des Ärztegesetzes 1984 bestanden, bleiben unberührt (§ 212); sie richten sich nicht nach diesem Modul.
* Der Betrag nach § 5 FLAG (eigene Einkünfte) ist eine Eingabe in Cent.
* Anteile in Hundertsätzen werden bei Mindestbeträgen aufgerundet.

## Nicht modelliert

* `@nicht-modelliert 10011138/p102/abs7/satz3: redaktionelle Anmerkung (Abs 8 aufgehoben durch VfGH)`

* `@nicht-modelliert 10011138/p96/abs1/satz1: Sondervermögen, Organisation`
* `@nicht-modelliert 10011138/p96/abs1/satz2: Zuständigkeit der Erweiterten Vollversammlung`
* `@nicht-modelliert 10011138/p96/abs3: Leistungsanspruch nach Maßgabe der folgenden Bestimmungen`
* `@nicht-modelliert 10011138/p97/abs2: Verwaltungskosten`
* `@nicht-modelliert 10011138/p98/abs2/satz2: Ergänzungsleistungen, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p98/abs2/satz3: Zusatzleistung für Kinder und Hinterbliebene, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p98/abs5/satz1: versicherungsmathematischer Auftrag an die Satzung`
* `@nicht-modelliert 10011138/p98/abs5/satz2: Berücksichtigung der Beiträge, Auftrag an die Satzung`
* `@nicht-modelliert 10011138/p98/abs5/satz3: zulässige Abweichungen, Auftrag an die Satzung`
* `@nicht-modelliert 10011138/p98/abs4/satz1: Anpassung an die geleisteten Beiträge, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p98/abs4/satz2: gilt auch für die Grundleistung, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p98/abs6: Höchstmaß beim Zusammentreffen, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p98/abs6a: zusätzliche einmalige Leistungen, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p98/abs7: Wertsicherung, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p100/abs1/satz3: Befugnis des Verwaltungsausschusses zur vertrauensärztlichen Untersuchung`
* `@nicht-modelliert 10011138/p101/abs4: Höhe der Kinderunterstützung, Satzung`
* `@nicht-modelliert 10011138/p102/abs5/satz6: Überschreitung der Höchstgrenze, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p102/abs5/satz7: Anteile und Kürzung, Satzung`
* `@nicht-modelliert 10011138/p104/abs2: Ausmaß in der Satzung`
* `@nicht-modelliert 10011138/p106/abs4/satz1: Vereinbarungen mit privaten Versicherern, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p106/abs4/satz2: Gruppenkrankenversicherung, Zulässigkeit nach § 5 GSVG`
* `@nicht-modelliert 10011138/p106/abs7: Kostenersatz, Satzungsermächtigung`
* `@nicht-modelliert 10011138/p107/abs1: Ausbildungsleistungen nach Richtlinien, Kann-Bestimmung mit Ermessen`
* `@nicht-modelliert 10011138/p107/abs2/satz1: Notstandsleistung, Kann-Bestimmung mit Ermessen`
* `@nicht-modelliert 10011138/p107/abs2/satz2: gleiches für Versorgungsbezieher, Kann-Bestimmung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96 bis 107 ÄrzteG (Wohlfahrtsfonds: Alter, Invalidität, Kinder, Witwen, Waisen, Krankheit), OGH RS0132866, RS0130502 | `aerzteg_witwe_nach_65_unter_drei_jahren_ohne_ausnahme`, `aerzteg_kind_bis_18_ueber_27_nicht_in_ausbildung`, `aerzteg_invaliditaet_erst_ab_drei_monaten`, `aerzteg_witwenversorgung_60_bis_75`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.WohlfahrtsfondsLeistungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang geburtstag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Begriffe und Anspruchspersonen (§§ 96 bis 98) -/

/-- Mitgliedschaften einer Person. -/
structure Zugehoerigkeit where
  /-- Kammerangehöriger der Ärztekammer. -/
  aerztekammer : Bool
  /-- Der Landeszahnärztekammer zugeordnetes Mitglied der Österreichischen Zahnärztekammer. -/
  zahnaerztekammer : Bool
  /-- Angehöriger des Dentistenberufs. -/
  dentist : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p96/abs2
    § 96 Abs 2: „Kammerangehörige“ sind in diesem Abschnitt auch Zahnärztinnen und Zahnärzte der Zahnärztekammer, nicht aber Dentisten. -/
def kammerangehoerigImFonds (z : Zugehoerigkeit) : Bool := z.aerztekammer || (z.zahnaerztekammer && !z.dentist)

/-- @key 10011138/p96/abs4/satz1, 10011138/p96/abs4/satz2
    § 96 Abs 4: Ersatzansprüche aus demselben Anlass gehen auf die Kammer über, soweit sie leisten muss; nicht solche nach dem Sozialversicherungsrecht und nicht Schmerzengeld. Beträge in Cent. -/
def uebergehend (ersatzanspruch leistung : Nat) (sozialversicherungsrechtlich schmerzengeld : Bool) : Nat :=
  if sozialversicherungsrechtlich || schmerzengeld then 0 else min ersatzanspruch leistung

/-- Die Anspruchspersonen des § 97 Abs 1. -/
inductive Person97 where
  /-- Anspruchsberechtigter Kammerangehöriger (Alter, Berufsunfähigkeit). -/
  | angehoeriger
  /-- Kind eines Alters- oder Invaliditätsversorgten. -/
  | kindEinesBeziehers
  /-- Hinterbliebener eines verstorbenen Anspruchsberechtigten. -/
  | hinterbliebener
  /-- Ehemaliger Angehöriger oder dessen Hinterbliebener. -/
  | ehemaliger (beitraegeUeberwiesenOderRueckerstattet : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p97/abs1/satz1, 10011138/p97/abs1/z1, 10011138/p97/abs1/z2, 10011138/p97/abs1/z3, 10011138/p97/abs1/z4
    § 97 Abs 1: Leistungen auch an ehemalige Angehörige, soweit die Beiträge weder überwiesen noch rückerstattet wurden. -/
def leistungAnPerson : Person97 → Bool
  | .ehemaliger weg => !weg
  | _ => true

/-- Die Versorgungsleistungen des § 98. -/
inductive Leistung where
  /-- Altersversorgung. -/
  | alter
  /-- Invaliditätsversorgung. -/
  | invaliditaet
  /-- Kinderunterstützung. -/
  | kinder
  /-- Witwen- und Witwerversorgung, auch für eingetragene Partner. -/
  | witwen
  /-- Waisenversorgung. -/
  | waisen
  /-- Bestattungsbeihilfe. -/
  | bestattungsbeihilfe
  /-- Hinterbliebenenunterstützung. -/
  | hinterbliebenenunterstuetzung
  deriving DecidableEq, Repr

/-- @key 10011138/p98/abs1/satz1, 10011138/p98/abs1/z1, 10011138/p98/abs1/z2, 10011138/p98/abs1/z3, 10011138/p98/abs1/z4/satz1, 10011138/p98/abs1/z4/lita, 10011138/p98/abs1/z4/litb, 10011138/p98/abs1/z4/litc, 10011138/p98/abs1a/satz1, 10011138/p98/abs1a/z1, 10011138/p98/abs1a/z2
    § 98 Abs 1 und 1a: Pflichtleistungen („sind zu gewähren“) und Kannleistungen. -/
def pflichtleistung : Leistung → Bool
  | .bestattungsbeihilfe | .hinterbliebenenunterstuetzung => false
  | _ => true

/-- @key 10011138/p98/abs2/satz1
    § 98 Abs 2: Alters- und Invaliditätsversorgung bestehen aus Grundleistung und Zusatzleistung. -/
def hatGrundUndZusatz : Leistung → Bool
  | .alter | .invaliditaet => true
  | _ => false

/-- Gesetzliche Grundleistung monatlich in Cent. -/
def grundleistungBetrag : Nat := 71655

/-- @key 10011138/p98/abs3/satz1, 10011138/p98/abs4/satz3
    § 98 Abs 3 und 4: 716,55 Euro monatlich im Alter oder bei Berufsunfähigkeit; die Satzung kann herabsetzen, aber nur, wenn die dafür bestimmten Beiträge für den Aufbau nach dem Anwartschafts- oder Kapitaldeckungsverfahren verwendet werden. `satzung` `none`: unbekannt; `some 0`: keine Herabsetzung. -/
def grundleistung (satzung : Option Nat) (beitraegeFuerAufbau : Bool) : Option Nat :=
  match satzung with
  | none => none
  | some h =>
    if h = 0 then some grundleistungBetrag
    else if beitraegeFuerAufbau && h ≤ grundleistungBetrag then some (grundleistungBetrag - h)
    else none

/-- @key 10011138/p98/abs3/satz2
    § 98 Abs 3: Die Leistungen Alter, Invalidität, Kinder, Witwen und Waisen können bis zu vierzehnmal jährlich gewährt werden. -/
def zahlungenZulaessig (l : Leistung) (proJahr : Nat) : Bool :=
  (match l with
    | .bestattungsbeihilfe | .hinterbliebenenunterstuetzung => false
    | _ => true) && proJahr ≤ 14

/-- @key 10011138/p98/abs5/satz4
    § 98 Abs 5: Liegt eine Leistung (Alter, Invalidität, Kinder, Witwen, Waisen) unter einem Zehntel der Grundleistung, kann die Satzung eine einmalige Kapitalabfindung vorsehen. -/
def abfindungMoeglich (betrag : Nat) (satzungSieht : Option Bool) : Wertung :=
  if grundleistungBetrag ≤ 10 * betrag then .nein
  else match satzungSieht with
    | some b => .ofBool b
    | none => .offen

/-! ## Alter (§ 99) -/

/-- @key 10011138/p99/abs1/satz1, 10011138/p99/abs1/satz2, 10011138/p99/abs2
    § 99: Altersversorgung ab Vollendung des 65. Lebensjahres; die Satzung kann die Einstellung der ärztlichen Tätigkeit verlangen und ein anderes Anfallsalter vorsehen. Beides `none`, wenn unbekannt. Gilt für die Zusatzleistung sinngemäß. -/
def altersversorgung (geburt stichtag : Datum) (anfallsalter : Option Nat) (einstellungVerlangt : Option Bool) (eingestellt : Bool) : Wertung :=
  match anfallsalter, einstellungVerlangt with
  | some a, some v =>
    if !vollendetAmAnfang geburt stichtag a then .nein
    else if v && !eingestellt then .nein
    else .ja
  | _, _ => .offen

/-! ## Invalidität (§ 100) -/

/-- @key 10011138/p100/abs1/satz1, 10011138/p100/abs1/satz2, 10011138/p100/abs2/satz1, 10011138/p100/abs2/satz2, 10011138/p100/abs3/satz1
    § 100: Unfähigkeit zum ärztlichen oder zahnärztlichen Beruf (jede ärztliche Tätigkeit, nicht nur die bisherige, VwGH 2009/11/0233) infolge körperlicher oder geistiger Gebrechen, dauernd oder vorübergehend. Vorübergehend liegt sie vor, wenn sie in absehbarer Zeit behebbar ist; unter drei Monaten nie. Ab welchem Zeitraum die vorübergehende Versorgung gebührt, kann die Satzung festlegen (`satzungMonate`, `none` unbekannt, `some 0` keine Wartezeit). Ist die Dauer nicht absehbar (`voraussichtlichesEnde` `none`), ist die vorübergehende Versorgung offen. -/
def invaliditaetsversorgung (gebrechen : Bool) (unfaehig behebbarInAbsehbarerZeit : Wertung)
    (beginn : Datum) (voraussichtlichesEnde : Option Datum) (satzungMonate : Option Nat) : Wertung :=
  if !gebrechen then .nein
  else
    let dauernd := behebbarInAbsehbarerZeit.nicht
    let weniger := match voraussichtlichesEnde with
      | some e => Datum.lt e (Datum.vortag (Datum.plusMonate beginn 3))
      | none => false
    let vor : Wertung :=
      if weniger then .nein else
        match satzungMonate, voraussichtlichesEnde with
        | some 0, some _ => .ja
        | some n, some e => .ofBool (!Datum.lt e (Datum.vortag (Datum.plusMonate beginn n)))
        | _, _ => .offen
    -- Ist auch die vorübergehende Versorgung sicher, kommt es auf die Dauerhaftigkeit nicht an.
    unfaehig.und (if vor = .ja then .ja else dauernd.oder (behebbarInAbsehbarerZeit.und vor))

/-- @key 10011138/p100/abs3/satz2
    § 100 Abs 3: Die näheren Voraussetzungen regelt die Satzung. Zusätzliche Anspruchsvoraussetzungen wie die Bezahlung aller Vorschreibungen darf sie nicht vorsehen (VfGH V62/2014): Scheitert es nur daran, ist die Voraussetzung unbeachtlich. -/
def satzungsvoraussetzungenErfuellt (erfuellt : Option Bool) (fehltNurBeitragsdeckung : Bool) : Wertung :=
  if fehltNurBeitragsdeckung then .ja
  else match erfuellt with
    | some b => .ofBool b
    | none => .offen

/-! ## Kinder und Waisen (§§ 101, 103) -/

/-- Ein Kind, für das Leistungen in Frage stehen. -/
structure Kind where
  /-- Geburtstag. -/
  geburt : Datum
  /-- In Schul- oder Berufsausbildung. -/
  inAusbildung : Bool
  /-- Wegen körperlicher oder psychischer Krankheit erwerbsunfähig. -/
  erwerbsunfaehig : Wertung
  /-- Dieser Zustand besteht seit der Volljährigkeit oder im unmittelbaren Anschluss an die Ausbildung. -/
  durchgehendSeitVolljaehrigOderAusbildung : Bool
  /-- Eigene Einkünfte nach § 2 Abs 3 EStG ohne steuerfreie und Lehrlingsentschädigung, in Cent. -/
  eigeneEinkuenfte : Nat
  /-- Betrag des § 5 FLAG in Cent. -/
  flagBetrag : Nat
  /-- Verehelicht oder in eingetragener Partnerschaft. -/
  verheiratetOderVerpartnert : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p101/abs1, 10011138/p101/abs2/satz1, 10011138/p101/abs2/z1, 10011138/p101/abs2/z2, 10011138/p101/abs3/satz1, 10011138/p101/abs3/z1, 10011138/p101/abs3/z2, 10011138/p103/abs1
    § 101 Abs 1 bis 3 (für Waisen über § 103 Abs 1): bis zur Volljährigkeit; darüber hinaus bis zum 27. Geburtstag in Ausbildung oder bei Erwerbsunfähigkeit; kein Anspruch bei Verehelichung oder, für Volljährige, eigenen Einkünften über der Grenze. Die Satzung darf nicht zusätzlich den Bezug der Familienbeihilfe verlangen (VfGH V67/2024). -/
def kinderAnspruch (k : Kind) (stichtag : Datum) : Wertung :=
  if k.verheiratetOderVerpartnert then .nein
  else if !vollendetAmAnfang k.geburt stichtag 18 then .ja
  else if k.flagBetrag < k.eigeneEinkuenfte then .nein
  else if k.inAusbildung && !vollendetAmAnfang k.geburt stichtag 27 then .ja
  else if k.durchgehendSeitVolljaehrigOderAusbildung then k.erwerbsunfaehig
  else .nein

/-- § 101 Abs 1: Kinderunterstützung nur für Kinder eines Versorgungsbeziehers. -/
def kinderunterstuetzung (elternteilBezieht : Bool) (k : Kind) (stichtag : Datum) : Wertung :=
  if elternteilBezieht then kinderAnspruch k stichtag else .nein

/-- @key 10011138/p103/abs2/satz1, 10011138/p103/abs2/z1, 10011138/p103/abs2/z2, 10011138/p103/abs2/s1
    § 103 Abs 2: mindestens 10 vH (Halbwaise) oder 20 vH (Vollwaise) der Versorgung des Verstorbenen; Beträge in Cent. -/
def waisenMindestbetrag (vollwaise : Bool) (versorgung : Nat) : Nat :=
  (versorgung * (if vollwaise then 20 else 10) + 99) / 100

/-- Waisenversorgung: Anspruch nach § 101 Abs 1 bis 3, nur wenn ein Elternteil verstorben ist. -/
def waisenversorgung (elternteilVerstorben : Bool) (k : Kind) (stichtag : Datum) : Wertung :=
  if elternteilVerstorben then kinderAnspruch k stichtag else .nein

/-! ## Witwen, Witwer, eingetragene Partner (§ 102) -/

/-- Die Ehe oder Partnerschaft zum Todeszeitpunkt. -/
structure Ehe where
  /-- Geburtstag des Verstorbenen. -/
  geburtVerstorbener : Datum
  /-- Tag der Eheschließung oder Begründung. -/
  schliessung : Datum
  /-- Todestag. -/
  tod : Datum
  /-- Tod durch Unfall oder Berufskrankheit. -/
  todDurchUnfallOderBerufskrankheit : Bool
  /-- Aus der Ehe ist oder geht ein Kind hervor, oder durch sie wurde eines legitimiert. -/
  kindAusDerEhe : Bool
  /-- Ein Kind des Verstorbenen mit Waisenanspruch gehörte beim Tod dem Haushalt an. -/
  waisenkindImHaushalt : Bool
  deriving DecidableEq, Repr

/-- Dauer unter drei Jahren? `offen` am Vortag des dritten Jahrestags. -/
def unterDreiJahren (schliessung tod : Datum) : Wertung :=
  let j := Datum.plusJahre schliessung 3
  if !Datum.lt tod j then .nein
  else if tod = Datum.vortag j then .offen
  else .ja

/-- @key 10011138/p102/abs2/satz1, 10011138/p102/abs2/satz2, 10011138/p102/abs2/z1, 10011138/p102/abs2/z2, 10011138/p102/abs2/z3
    § 102 Abs 2: Ausschluss, wenn nach dem 65. Lebensjahr geheiratet wurde und die Ehe unter drei Jahre dauerte, außer Unfall oder Berufskrankheit, Kind oder Waisenkind im Haushalt. -/
def ausschluss (e : Ehe) : Wertung :=
  if !vollendetAmAnfang e.geburtVerstorbener e.schliessung 65 then .nein
  else if e.todDurchUnfallOderBerufskrankheit || e.kindAusDerEhe || e.waisenkindImHaushalt then .nein
  else unterDreiJahren e.schliessung e.tod

/-- @key 10011138/p102/abs1, 10011138/p102/abs6
    § 102 Abs 1 und 6: Bei aufrechter Ehe oder Partnerschaft im Todeszeitpunkt (eine Lebensgemeinschaft genügt nicht, VwGH Ra 2019/11/0021), wenn kein Ausschluss greift; neue Ehe oder Partnerschaft lässt den Anspruch erlöschen. -/
def witwenversorgungAnspruch (aufrechtBeimTod neueBindung : Bool) (e : Ehe) : Wertung :=
  if !aufrechtBeimTod || neueBindung then .nein else (ausschluss e).nicht

/-- Auf welchem Titel der Unterhalt beruht (§ 102 Abs 3). -/
inductive Unterhaltstitel where
  /-- Gerichtliches Urteil. -/
  | urteil
  /-- Gerichtlicher Vergleich. -/
  | vergleich
  /-- Vertrag aus Anlass der Auflösung oder Nichtigerklärung. -/
  | vertragBeiAufloesung
  /-- Keiner davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- @key 10011138/p102/abs3/satz1, 10011138/p102/abs3/satz2
    § 102 Abs 3: Dem früheren Ehegatten oder Partner auf Antrag, wenn beim Tod Unterhalt aus einem der Titel zu leisten war und kein Ausschluss greift; befristeter Unterhalt: längstens bis zum Fristende; neue Ehe oder Partnerschaft (Abs 6) beendet den Anspruch. Für die drei Jahre nach Abs 2 zählt die Dauer der Ehe bis zu ihrer Auflösung (`aufloesung`), nicht bis zum Tod. Die Höhe muss aus dem Titel bestimmt oder ohne weiteres Verfahren bestimmbar sein (VwGH Ro 2019/11/0008). -/
def frueherEheAnspruch (antrag neueBindung : Bool) (titel : Unterhaltstitel) (hoeheBestimmbar : Bool) (unterhaltBis : Option Datum) (e : Ehe) (aufloesung stichtag : Datum) : Wertung :=
  if !antrag || neueBindung || titel == .keiner || !hoeheBestimmbar then .nein
  else if (unterhaltBis.map (fun b => Datum.lt b stichtag)).getD false then .nein
  else (ausschluss { e with tod := if Datum.lt aufloesung e.tod then aufloesung else e.tod }).nicht

/-- Die drei Bedingungen, unter denen der Deckel für den früheren Ehegatten entfällt. -/
structure Scheidung where
  /-- Urteil mit Ausspruch nach § 61 Abs 3 EheG. -/
  ausspruch61 : Bool
  /-- Ehedauer mindestens 15 Jahre. -/
  mindestens15Jahre : Bool
  /-- Bei Rechtskraft das 40. Lebensjahr vollendet. -/
  vierzigBeiRechtskraft : Bool
  /-- Seit Rechtskraft erwerbsunfähig. -/
  erwerbsunfaehigSeitRechtskraft : Bool
  /-- Gemeinsames Kind (oder Wahlkind) im Haushalt mit Waisenanspruch, oder nachgeboren. -/
  kindMitWaisenanspruch : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p102/abs3/z1, 10011138/p102/abs3/z2, 10011138/p102/abs3/z3, 10011138/p102/abs4/satz1, 10011138/p102/abs4/z1, 10011138/p102/abs4/z2
    § 102 Abs 3 und 4: Ausnahme vom Deckel: Ausspruch nach § 61 Abs 3 EheG, 15 Jahre Ehe und 40 Jahre Alter; die Altersvoraussetzung entfällt bei Erwerbsunfähigkeit oder Kind. -/
def deckelEntfaellt (s : Scheidung) : Bool :=
  s.ausspruch61 && s.mindestens15Jahre && (s.vierzigBeiRechtskraft || s.erwerbsunfaehigSeitRechtskraft || s.kindMitWaisenanspruch)

/-- @key 10011138/p102/abs3/satz3, 10011138/p102/abs3/satz4
    § 102 Abs 3: Die Versorgung übersteigt den Unterhaltsanspruch nicht; beim früheren eingetragenen Partner immer, beim früheren Ehegatten außer im Ausnahmefall. -/
def frueherVersorgung (berechnet unterhalt : Nat) (istPartner : Bool) (s : Scheidung) : Nat :=
  if !istPartner && deckelEntfaellt s then berechnet else min berechnet unterhalt

/-- @key 10011138/p102/abs5/satz1, 10011138/p102/abs5/satz2, 10011138/p102/abs5/satz3, 10011138/p102/abs5/satz4
    § 102 Abs 5: Witwe und Frühere zusammen höchstens der Anspruch des Verstorbenen; die Früheren werden im gleichen Verhältnis gekürzt. Ohne Witwe rechnet man den Anteil, als gäbe es eine (`witwenAnteil`). -/
def gekuerzteFruehere (anspruchVerstorbener witwenAnteil : Nat) (fruehere : List Nat) : List Nat :=
  let rest := anspruchVerstorbener - witwenAnteil
  if fruehere.sum ≤ rest then fruehere else fruehere.map (fun a => a * rest / fruehere.sum)

/-- @key 10011138/p102/abs5/satz5
    § 102 Abs 5 Satz 5: Die Satzung kann den Witwenbetrag nach Abs 7 als Höchstgrenze für den Anteil der Früheren bestimmen. -/
def hoechstgrenzeFruehere (satzungBestimmtAbs7 : Option Bool) (anspruchVerstorbener witwenBetrag : Nat) : Option Nat :=
  satzungBestimmtAbs7.map (fun b => if b then witwenBetrag else anspruchVerstorbener)

/-- @key 10011138/p102/abs7/satz1, 10011138/p102/abs7/satz2
    § 102 Abs 7: 60 vH; je nach Sicherstellung kann die Satzung bis 75 vH erhöhen. Ergebnis in Cent (abgerundet); `satz` `none`: unbekannt. -/
def witwenversorgung (versorgung : Nat) (satz : Option Nat) : Option Nat :=
  match satz with
  | some s => if 60 ≤ s && s ≤ 75 then some (versorgung * s / 100) else none
  | none => none

/-- Die gesetzliche Spanne der Witwenversorgung. -/
def witwenSpanne (versorgung : Nat) : Nat × Nat := (versorgung * 60 / 100, versorgung * 75 / 100)

/-! ## Bestattungsbeihilfe und Hinterbliebenenunterstützung (§ 104) -/

/-- Wer in welchem Rang Anspruch hat. -/
inductive Zahlungsempfaenger where
  /-- Die namhaft gemachte Person. -/
  | namhaftGemacht
  /-- Witwe, Witwer oder eingetragener Partner. -/
  | partner
  /-- Die Waisen. -/
  | waisen
  /-- Sonstige gesetzliche Erben. -/
  | erben
  /-- Wer die Bestattungskosten getragen hat (Ersatz bis zur Höhe der Beihilfe, auf Antrag). -/
  | kostentraeger
  /-- Niemand. -/
  | niemand
  deriving DecidableEq, Repr

/-- @key 10011138/p104/abs3/satz1, 10011138/p104/abs3/z1, 10011138/p104/abs3/z2, 10011138/p104/abs3/z3, 10011138/p104/abs5
    § 104 Abs 3 und 5: Sieht die Satzung die Leistung nicht vor, bekommt sie niemand. Namhaftmachung (schriftlich, eigenhändig, beim Fonds hinterlegt) geht vor; sonst Partner, Waisen, Erben. Fehlen alle und trägt ein anderer die Kosten, ersetzt ihm die Beihilfe sie auf Antrag. -/
def bestattungsEmpfaenger (vorgesehen erklaerungHinterlegt partnerVorhanden waisenVorhanden erbenVorhanden andererTraegtKosten antrag : Bool) : Zahlungsempfaenger :=
  if !vorgesehen then .niemand
  else if erklaerungHinterlegt then .namhaftGemacht
  else if partnerVorhanden then .partner
  else if waisenVorhanden then .waisen
  else if erbenVorhanden then .erben
  else if andererTraegtKosten && antrag then .kostentraeger
  else .niemand

/-- § 104 Abs 5: Ersatz höchstens in Höhe der vorgesehenen Beihilfe. -/
def kostenersatz (nachgewieseneKosten beihilfe : Nat) : Nat := min nachgewieseneKosten beihilfe

/-- @key 10011138/p104/abs4
    § 104 Abs 4: Mehrere Waisen oder Erben bekommen die Leistung zur ungeteilten Hand. -/
def zurUngeteiltenHand (empfaenger : Zahlungsempfaenger) (anzahl : Nat) : Bool :=
  (empfaenger == .waisen || empfaenger == .erben) && 2 ≤ anzahl

/-- @key 10011138/p104/abs1/satz1, 10011138/p104/abs1/z1, 10011138/p104/abs1/z2, 10011138/p104/abs1/s1
    § 104 Abs 1: Die Satzung kann Bestattungsbeihilfe und Hinterbliebenenunterstützung vorsehen; ohne Satzungsregel keine. -/
def todesfallLeistung (satzungSieht : Option Bool) : Wertung :=
  match satzungSieht with
  | some b => .ofBool b
  | none => .offen

/-! ## Krankheit (§§ 105, 106) -/

/-- @key 10011138/p105/t1, 10011138/p106/abs1, 10011138/p106/abs2
    §§ 105 und 106 Abs 1, 2 und 5: Krankenunterstützung wird gewährt, wenn Krankheit oder Unfall unfähig zur Berufsausübung machen; bei nicht angestellten Ärztinnen steht das Beschäftigungsverbot nach dem Mutterschutzgesetz gleich (Dauer: `mutterschutzGleichgestellteWochen`). Die Anspruchsvoraussetzungen regelt die Satzung: `satzungErfuellt` `none`, wenn unbekannt. -/
def krankenunterstuetzung (krankheitOderUnfall unfaehig beschaeftigungsverbot angestellt : Bool) (satzungErfuellt : Option Bool) : Wertung :=
  if !((krankheitOderUnfall && unfaehig) || (beschaeftigungsverbot && !angestellt)) then .nein
  else match satzungErfuellt with
    | some b => .ofBool b
    | none => .offen

/-- @key 10011138/p106/abs3
    § 106 Abs 3: Berechnet wird für die in der Satzung festgesetzte Dauer, höchstens 52 Wochen. -/
def krankengeldWochen (krankheitWochen : Nat) (satzungWochen : Option Nat) : Option Nat :=
  satzungWochen.map (fun s => min krankheitWochen (min s 52))

/-- @key 10011138/p106/abs5
    § 106 Abs 5: Für nicht angestellte Ärztinnen steht das Beschäftigungsverbot nach §§ 3 und 5 MSchG bis 20 Wochen der Berufsunfähigkeit gleich. -/
def mutterschutzGleichgestellteWochen (angestellt : Bool) (verbotWochen : Nat) : Nat :=
  if angestellt then 0 else min verbotWochen 20

/-- @key 10011138/p106/abs6
    § 106 Abs 6: Bei Spitalsbehandlung von Ehegatten, Partner oder Kind Kostenbeitrag bis zur Höhe der Krankenunterstützung, wenn die Satzung ihn vorsieht. -/
def kostenbeitragHoechstens (spitalsbehandlungAngehoeriger : Bool) (satzungSieht : Option Bool) (krankenunterstuetzungBetrag : Nat) : Option Nat :=
  satzungSieht.map (fun s => if spitalsbehandlungAngehoeriger && s then krankenunterstuetzungBetrag else 0)

/-! ## Sätze und Beispiele -/

def eheNach65 : Ehe :=
  { geburtVerstorbener := ⟨1955, 3, 10⟩, schliessung := ⟨2025, 5, 1⟩, tod := ⟨2026, 5, 1⟩, todDurchUnfallOderBerufskrankheit := false,
    kindAusDerEhe := false, waisenkindImHaushalt := false }

/-- Wer nach dem 65. Geburtstag heiratet und innerhalb von drei Jahren stirbt, hinterlässt ohne Ausnahme keine Witwenversorgung. -/
theorem aerzteg_witwe_nach_65_unter_drei_jahren_ohne_ausnahme :
    ausschluss eheNach65 = .ja ∧ witwenversorgungAnspruch true false eheNach65 = .nein ∧
    ausschluss { eheNach65 with kindAusDerEhe := true } = .nein ∧
    ausschluss { eheNach65 with todDurchUnfallOderBerufskrankheit := true } = .nein ∧
    ausschluss { eheNach65 with waisenkindImHaushalt := true } = .nein ∧
    ausschluss { eheNach65 with schliessung := ⟨2020, 3, 9⟩ } = .nein := by decide +kernel

def kind : Kind :=
  { geburt := ⟨2000, 6, 15⟩, inAusbildung := true, erwerbsunfaehig := .nein, durchgehendSeitVolljaehrigOderAusbildung := false,
    eigeneEinkuenfte := 0, flagBetrag := 1000000, verheiratetOderVerpartnert := false }

/-- Bis 18 immer (ohne Ehe), danach nur mit Ausbildung unter 27 oder Erwerbsunfähigkeit. -/
theorem aerzteg_kind_bis_18_ueber_27_nicht_in_ausbildung :
    kinderAnspruch kind ⟨2027, 6, 14⟩ = .ja ∧ kinderAnspruch kind ⟨2027, 6, 15⟩ = .nein ∧
    kinderAnspruch { kind with inAusbildung := false } ⟨2018, 6, 14⟩ = .ja ∧
    kinderAnspruch { kind with inAusbildung := false } ⟨2018, 6, 15⟩ = .nein ∧
    kinderAnspruch { kind with inAusbildung := false, erwerbsunfaehig := .ja, durchgehendSeitVolljaehrigOderAusbildung := true } ⟨2027, 7, 1⟩ = .ja := by
  decide +kernel

/-- Vorübergehende Berufsunfähigkeit unter drei Monaten ist kein Leistungsfall, eine dauernde schon. -/
theorem aerzteg_invaliditaet_erst_ab_drei_monaten :
    invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ (some ⟨2027, 3, 30⟩) (some 0) = .nein ∧
    invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ (some ⟨2027, 3, 31⟩) (some 0) = .ja ∧
    invaliditaetsversorgung true .ja .nein ⟨2027, 1, 1⟩ none none = .ja := by decide +kernel

/-- Die Witwenversorgung liegt zwischen 60 und 75 vH der Versorgung des Verstorbenen. -/
theorem aerzteg_witwenversorgung_60_bis_75 :
    witwenversorgung 100000 (some 60) = some 60000 ∧ witwenversorgung 100000 (some 75) = some 75000 ∧
    witwenversorgung 100000 (some 59) = none ∧ witwenversorgung 100000 (some 76) = none ∧ witwenSpanne 100000 = (60000, 75000) := by decide

example : kammerangehoerigImFonds ⟨true, false, false⟩ = true ∧ kammerangehoerigImFonds ⟨false, true, false⟩ = true ∧
    kammerangehoerigImFonds ⟨false, true, true⟩ = false ∧ kammerangehoerigImFonds ⟨false, false, false⟩ = false := by decide
example : uebergehend 1000 500 false false = 500 ∧ uebergehend 300 500 false false = 300 ∧ uebergehend 1000 500 true false = 0 ∧
    uebergehend 1000 500 false true = 0 := by decide
example : leistungAnPerson .angehoeriger = true ∧ leistungAnPerson .kindEinesBeziehers = true ∧ leistungAnPerson .hinterbliebener = true ∧
    leistungAnPerson (.ehemaliger false) = true ∧ leistungAnPerson (.ehemaliger true) = false := by decide
example : pflichtleistung .alter = true ∧ pflichtleistung .invaliditaet = true ∧ pflichtleistung .kinder = true ∧ pflichtleistung .witwen = true ∧
    pflichtleistung .waisen = true ∧ pflichtleistung .bestattungsbeihilfe = false ∧ pflichtleistung .hinterbliebenenunterstuetzung = false ∧
    hatGrundUndZusatz .alter = true ∧ hatGrundUndZusatz .invaliditaet = true ∧ hatGrundUndZusatz .witwen = false := by decide
example : grundleistung (some 0) false = some 71655 ∧ grundleistung (some 1655) true = some 70000 ∧ grundleistung (some 1655) false = none ∧
    grundleistung (some 71656) true = none ∧ grundleistung (some 71655) true = some 0 ∧ grundleistung none true = none := by decide
example : zahlungenZulaessig .alter 14 = true ∧ zahlungenZulaessig .alter 15 = false ∧ zahlungenZulaessig .bestattungsbeihilfe 1 = false := by decide
example : abfindungMoeglich 7165 (some true) = .ja ∧ abfindungMoeglich 7166 (some true) = .nein ∧ abfindungMoeglich 100 (some false) = .nein ∧
    abfindungMoeglich 100 none = .offen := by decide
example : altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 19⟩ (some 65) (some false) false = .nein ∧
    altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ (some 65) (some false) false = .ja ∧
    altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ (some 65) (some true) false = .nein ∧
    altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ (some 65) (some true) true = .ja ∧
    altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ none (some false) false = .offen ∧
    altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ (some 65) none false = .offen := by decide +kernel
example : invaliditaetsversorgung false .ja .nein ⟨2027, 1, 1⟩ none (some 0) = .nein ∧
    invaliditaetsversorgung true .nein .nein ⟨2027, 1, 1⟩ none (some 0) = .nein ∧
    invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ none (some 0) = .offen ∧
    invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ (some ⟨2027, 6, 30⟩) (some 6) = .ja ∧
    invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ (some ⟨2027, 6, 29⟩) (some 6) = .nein ∧
    invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ (some ⟨2027, 6, 30⟩) none = .offen ∧
    invaliditaetsversorgung true .ja .offen ⟨2027, 1, 1⟩ (some ⟨2027, 6, 30⟩) (some 0) = .ja ∧
    invaliditaetsversorgung true .ja .offen ⟨2027, 1, 1⟩ (some ⟨2027, 6, 30⟩) none = .offen := by decide +kernel
example : satzungsvoraussetzungenErfuellt (some true) false = .ja ∧ satzungsvoraussetzungenErfuellt (some false) false = .nein ∧
    satzungsvoraussetzungenErfuellt none false = .offen ∧ satzungsvoraussetzungenErfuellt (some false) true = .ja := by decide
example : kinderAnspruch { kind with verheiratetOderVerpartnert := true } ⟨2010, 1, 1⟩ = .nein ∧
    kinderAnspruch { kind with eigeneEinkuenfte := 1000001 } ⟨2025, 1, 1⟩ = .nein ∧
    kinderAnspruch { kind with eigeneEinkuenfte := 1000000 } ⟨2025, 1, 1⟩ = .ja ∧
    kinderAnspruch { kind with eigeneEinkuenfte := 1000001 } ⟨2010, 1, 1⟩ = .ja ∧
    kinderAnspruch { kind with inAusbildung := false, erwerbsunfaehig := .offen, durchgehendSeitVolljaehrigOderAusbildung := true } ⟨2027, 7, 1⟩ = .offen ∧
    kinderAnspruch { kind with inAusbildung := false, erwerbsunfaehig := .ja } ⟨2027, 7, 1⟩ = .nein := by decide +kernel
example : kinderunterstuetzung true kind ⟨2025, 1, 1⟩ = .ja ∧ kinderunterstuetzung false kind ⟨2025, 1, 1⟩ = .nein ∧
    waisenversorgung true kind ⟨2025, 1, 1⟩ = .ja ∧ waisenversorgung false kind ⟨2025, 1, 1⟩ = .nein := by decide +kernel
example : waisenMindestbetrag false 100000 = 10000 ∧ waisenMindestbetrag true 100000 = 20000 ∧ waisenMindestbetrag false 101 = 11 := by decide
example : unterDreiJahren ⟨2025, 5, 1⟩ ⟨2028, 4, 29⟩ = .ja ∧ unterDreiJahren ⟨2025, 5, 1⟩ ⟨2028, 4, 30⟩ = .offen ∧
    unterDreiJahren ⟨2025, 5, 1⟩ ⟨2028, 5, 1⟩ = .nein := by decide +kernel
example : ausschluss { eheNach65 with schliessung := ⟨2020, 3, 9⟩, tod := ⟨2021, 1, 1⟩ } = .nein ∧
    ausschluss { eheNach65 with schliessung := ⟨2020, 3, 10⟩, tod := ⟨2021, 1, 1⟩ } = .ja ∧
    witwenversorgungAnspruch false false eheNach65 = .nein ∧ witwenversorgungAnspruch true false { eheNach65 with kindAusDerEhe := true } = .ja ∧
    witwenversorgungAnspruch true true { eheNach65 with kindAusDerEhe := true } = .nein := by decide +kernel
def alteEhe : Ehe := { eheNach65 with schliessung := ⟨1990, 1, 1⟩ }
example : frueherEheAnspruch true false .urteil true none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧ frueherEheAnspruch false false .urteil true none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    frueherEheAnspruch true true .urteil true none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧ frueherEheAnspruch true false .urteil false none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    frueherEheAnspruch true false .vergleich true none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧ frueherEheAnspruch true false .vertragBeiAufloesung true none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    frueherEheAnspruch true false .keiner true none alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    frueherEheAnspruch true false .urteil true (some ⟨2027, 1, 1⟩) alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    frueherEheAnspruch true false .urteil true (some ⟨2026, 12, 31⟩) alteEhe ⟨2010, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    frueherEheAnspruch true false .urteil true none eheNach65 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
-- Ehe mit 70 geschlossen, nach zwei Jahren geschieden, Tod fünf Jahre später: Die Ehe hat keine drei Jahre bestanden.
def kurzeSpaeteEhe : Ehe := { eheNach65 with schliessung := ⟨2025, 5, 1⟩, tod := ⟨2032, 5, 1⟩ }
example : frueherEheAnspruch true false .urteil true none kurzeSpaeteEhe ⟨2027, 5, 1⟩ ⟨2032, 6, 1⟩ = .nein ∧
    frueherEheAnspruch true false .urteil true none kurzeSpaeteEhe ⟨2028, 5, 1⟩ ⟨2032, 6, 1⟩ = .ja ∧
    frueherEheAnspruch true false .urteil true none { kurzeSpaeteEhe with kindAusDerEhe := true } ⟨2027, 5, 1⟩ ⟨2032, 6, 1⟩ = .ja := by decide +kernel
def scheidung : Scheidung := ⟨true, true, true, false, false⟩
example : deckelEntfaellt scheidung = true ∧ deckelEntfaellt { scheidung with ausspruch61 := false } = false ∧
    deckelEntfaellt { scheidung with mindestens15Jahre := false } = false ∧
    deckelEntfaellt { scheidung with vierzigBeiRechtskraft := false } = false ∧
    deckelEntfaellt { scheidung with vierzigBeiRechtskraft := false, erwerbsunfaehigSeitRechtskraft := true } = true ∧
    deckelEntfaellt { scheidung with vierzigBeiRechtskraft := false, kindMitWaisenanspruch := true } = true := by decide
example : frueherVersorgung 1000 400 false scheidung = 1000 ∧ frueherVersorgung 1000 400 true scheidung = 400 ∧
    frueherVersorgung 1000 400 false { scheidung with ausspruch61 := false } = 400 ∧ frueherVersorgung 300 400 true scheidung = 300 := by decide
example : gekuerzteFruehere 1000 600 [200, 200] = [200, 200] ∧ gekuerzteFruehere 1000 600 [600, 200] = [300, 100] ∧
    gekuerzteFruehere 1000 1200 [200] = [0] := by decide
example : hoechstgrenzeFruehere (some true) 1000 600 = some 600 ∧ hoechstgrenzeFruehere (some false) 1000 600 = some 1000 ∧
    hoechstgrenzeFruehere none 1000 600 = none ∧ witwenversorgung 100000 none = none := by decide
example : bestattungsEmpfaenger true true true true true true true = .namhaftGemacht ∧ bestattungsEmpfaenger true false true true true false false = .partner ∧
    bestattungsEmpfaenger true false false true true false false = .waisen ∧ bestattungsEmpfaenger true false false false true false false = .erben ∧
    bestattungsEmpfaenger true false false false false true true = .kostentraeger ∧ bestattungsEmpfaenger true false false false false true false = .niemand ∧
    bestattungsEmpfaenger true false false false false false true = .niemand ∧ bestattungsEmpfaenger false true true true true true true = .niemand := by decide
example : kostenersatz 5000 3000 = 3000 ∧ kostenersatz 2000 3000 = 2000 ∧ zurUngeteiltenHand .waisen 2 = true ∧ zurUngeteiltenHand .erben 3 = true ∧
    zurUngeteiltenHand .waisen 1 = false ∧ zurUngeteiltenHand .partner 2 = false := by decide
example : todesfallLeistung (some true) = .ja ∧ todesfallLeistung (some false) = .nein ∧ todesfallLeistung none = .offen := by decide
example : krankenunterstuetzung true true false true (some true) = .ja ∧ krankenunterstuetzung true false false false (some true) = .nein ∧
    krankenunterstuetzung false true false false (some true) = .nein ∧ krankenunterstuetzung false false true false (some true) = .ja ∧
    krankenunterstuetzung false false true true (some true) = .nein ∧ krankenunterstuetzung true true false false none = .offen ∧
    krankenunterstuetzung true true false false (some false) = .nein := by decide
example : krankengeldWochen 60 (some 80) = some 52 ∧ krankengeldWochen 60 (some 26) = some 26 ∧ krankengeldWochen 10 (some 26) = some 10 ∧
    krankengeldWochen 10 none = none := by decide
example : mutterschutzGleichgestellteWochen false 16 = 16 ∧ mutterschutzGleichgestellteWochen false 28 = 20 ∧ mutterschutzGleichgestellteWochen true 16 = 0 := by decide
example : kostenbeitragHoechstens true (some true) 500 = some 500 ∧ kostenbeitragHoechstens false (some true) 500 = some 0 ∧
    kostenbeitragHoechstens true (some false) 500 = some 0 ∧ kostenbeitragHoechstens true none 500 = none := by decide

-- Grenzfälle
example : invaliditaetsversorgung true .ja .ja ⟨2027, 1, 1⟩ none (some 6) = .offen := by decide +kernel
example : ausschluss { eheNach65 with schliessung := ⟨2020, 5, 1⟩ } = .nein := by decide +kernel

end AustrianLawLean.AerzteG.WohlfahrtsfondsLeistungen
