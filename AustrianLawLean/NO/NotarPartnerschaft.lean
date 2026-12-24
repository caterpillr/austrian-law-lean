import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notar-Partnerschaften (§§ 22 bis 24 NO)

Bildung, Genehmigung, Widerruf, Firma und Kanzleisitz der Notar-Partnerschaft. Die §§ 25 bis 29 (Erfordernisse der Gesellschafter) stehen in `NO/PartnerschaftErfordernisse.lean`.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 22 (`NOR40072130`), § 23 (`NOR40263735`), § 24 (`NOR40263736`); aus § 25 ist nur Z 2 zitiert (siehe unten).

Zitate:
* **§ 22 NO** (`NOR40072130`):
  * § 22 Abs 1: „Notare können zum Zweck der Ausübung ihres Berufs mit einem oder mehreren anderen Notaren sowie mit Notariatskandidaten, die alle Erfordernisse zur Erlangung einer Notarstelle erfüllen, unter den Voraussetzungen der §§ 24, 25 offene Gesellschaften und Kommanditgesellschaften (Notar-Partnerschaften) bilden.“
  * § 22 Abs 2 Satz 1: „Die Bildung einer Notar-Partnerschaft bedarf der Genehmigung durch die Notariatskammer, in deren Sprengel die Partnerschaft ihren Kanzleisitz hat.“
  * § 22 Abs 2 Satz 2: „Über den Antrag auf Genehmigung ist mit Bescheid zu entscheiden.“
  * § 22 Abs 2 Satz 3: „Die Genehmigung ist zu erteilen, wenn der Gesellschaftsvertrag nicht gesetzlichen Bestimmungen oder Standespflichten widerspricht.“
* **§ 23 NO** (`NOR40263735`):
  * § 23 Abs 1 Satz 1: „Der Antrag auf Genehmigung der Bildung einer Notar-Partnerschaft ist unter Verwendung eines von der Österreichischen Notariatskammer aufzulegenden Formblatts und Vorlage des Gesellschaftsvertrags an die zuständige Notariatskammer zu richten.“
  * § 23 Abs 1 Satz 2: „Der Antrag hat zu enthalten:“
  * § 23 Abs 1 Z 1: „die Art der Gesellschaft und deren Firma;“
  * § 23 Abs 1 Z 2: „Namen, Geburtsdaten, Anschriften und Amtsstelle der zur Vertretung und Geschäftsführung berechtigten Gesellschafter sowie Namen, Geburtsdaten und Anschriften der übrigen Gesellschafter, bei Kommanditisten auch die Höhe der Vermögenseinlage;“
  * § 23 Abs 1 Z 3: „den Kanzleisitz der Gesellschaft;“
  * § 23 Abs 1 Z 3a: „bei nicht in Kanzleigemeinschaft stehenden Notaren die Erklärung des betreffenden Notars oder der betreffenden Notare, dass an jener oder jenen Amtssitzen, bei der oder denen sich nicht der Kanzleisitz der Notar-Partnerschaft befindet, ein regulärer Kanzleibetrieb geführt wird;“
  * § 23 Abs 1 Z 4: „alle weiteren Angaben, aus denen hervorgeht, daß bei allen Gesellschaftern die Erfordernisse des § 25 erfüllt sind;“
  * § 23 Abs 1 Z 5: „die Erklärung aller Gesellschafter, daß sie in Kenntnis ihrer disziplinären Verantwortung die Richtigkeit der Angaben im Antrag bestätigen.“
  * § 23 Abs 2 Satz 1: „Jede Änderung der nach Abs. 1 im Antrag anzuführenden Umstände ist unverzüglich unter Verwendung des Antragsformblatts mit einer entsprechenden Erklärung nach Abs. 1 Z 5 der Notariatskammer mitzuteilen und bedarf, soweit sie nicht unmittelbar auf Grund des Gesetzes oder des Gesellschaftsvertrags eintritt, ebenfalls einer Genehmigung.“
  * § 23 Abs 2 Satz 2: „§ 22 Abs. 2 gilt sinngemäß.“
  * § 23 Abs 3 Satz 1: „Liegen die Erfordernisse für eine Notar-Partnerschaft nicht oder nicht mehr vor, so hat die Notariatskammer die Genehmigung zu widerrufen und dies dem Firmenbuchgericht mitzuteilen.“
  * § 23 Abs 3 Satz 2: „Die Notariatskammer kann der Notar-Partnerschaft eine sechs Monate nicht übersteigende Frist einräumen, für einen dem Gesetz entsprechenden Zustand zu sorgen.“
* **§ 24 NO** (`NOR40263736`):
  * § 24 Abs 1 Satz 1: „Die Firma einer Notar-Partnerschaft hat mit der Bezeichnung „Öffentlicher Notar“ („Öffentliche Notare“) zu beginnen, die Namen aller an der Gesellschaft beteiligten Notare anzuführen und am Schluß die Bezeichnung „Partnerschaft“ zu enthalten.“
  * § 24 Abs 1 Satz 2: „Sind an der Partnerschaft Notariatskandidaten als persönlich haftende Gesellschafter beteiligt, so ist statt der Bezeichnung „Partnerschaft“ die Bezeichnung „und (&) Partner“ zu verwenden.“
  * § 24 Abs 1 Satz 3: „Ist an der Partnerschaft zumindest ein Notariatskandidat als Kommanditist beteiligt, so hat die Bezeichnung „und (&) Partner, Kommandit-Partnerschaft“ zu lauten.“
  * § 24 Abs 1 Satz 4: „Die Namen der der Gesellschaft angehörenden Notariatskandidaten dürfen in die Firma nicht aufgenommen werden.“
  * § 24 Abs 1 Satz 5: „Die Namen aus der Gesellschaft ausgeschiedener Notare dürfen in der Firma nicht mehr angeführt werden.“
  * § 24 Abs 1 Satz 6: „Erlischt das Amt eines Notars, so ist die Firma spätestens mit Beendigung seiner Substitution zu ändern.“
  * § 24 Abs 2 Satz 1: „Die Notar-Partnerschaft darf nur einen Kanzleisitz haben.“
  * § 24 Abs 2 Satz 2: „Im Fall einer Notar-Partnerschaft zwischen nicht in Kanzleigemeinschaft stehenden Notaren gilt § 18 mit der Maßgabe, dass jeder der Notar-Partnerschaft angehörende Notar einen regulären Kanzleibetrieb an seinem Amtssitz zu gewährleisten hat.“
* **§ 25 NO** (`NOR40263737`, nur Z 2; der ganze Paragraph in `NO/PartnerschaftErfordernisse.lean`):
  * § 25 Z 2: „Ist an der Partnerschaft nur ein Notar beteiligt, so muß zumindest ein der Partnerschaft angehörender Notariatskandidat zum Dauersubstituten des Notars bestellt sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz unter ‚NO §22‘, ‚§23‘ und ‚§24‘: 0 Treffer. Nicht abgefragt: VwGH, VfGH.

## Spannungen

**Wortlautfragen:**
* § 22 Abs 1 nennt ‚mit einem oder mehreren anderen Notaren sowie mit Notariatskandidaten‘; den Fall eines einzigen Notars regelt erst § 25 Z 2: möglich, wenn ein Kandidat der Partnerschaft zum Dauersubstituten bestellt ist (`partnerschaftMoeglich22`).
* § 24 Abs 1 Satz 2 und 3 regeln persönlich haftende und kommanditierende Kandidaten; sind beide beteiligt, gilt der speziellere Satz 3 (Lesart).

## Befunde

* **Ein Notar allein:** Mit Kandidaten geht es, wenn einer von ihnen als sein Dauervertreter (Dauersubstitut) bestellt ist (`no_partner_beispiele`).
* **Firma:** Kandidaten ändern den Schluss der Firma, ihre Namen dürfen nicht hinein (`no_firma_beispiele`).

## Annahmen

* Ob der Gesellschaftsvertrag gesetzlichen Bestimmungen oder Standespflichten widerspricht, ist eine Wertung.
* Namen sind Nummern; ‚alle Erfordernisse zur Erlangung einer Notarstelle‘ ist Eingabe (§ 6, `NO/Ernennung.lean`).

## Nicht modelliert

* @nicht-modelliert p22/abs2/satz2: Entscheidung mit Bescheid; Form.
* @nicht-modelliert p23/abs2/satz2: Verweis auf die sinngemäße Geltung des § 22 Abs 2.
* Die §§ 25 bis 29 (Erfordernisse der Gesellschafter, Verantwortung, Gesellschaftsvertrag): `NO/PartnerschaftErfordernisse.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 24 NO (Notar-Partnerschaft, Antrag, Firma, Sitz) | `no_partner_beispiele`, `no_antrag_beispiele`, `no_firma_beispiele`, `no_partner_grenzen`

namespace AustrianLawLean.NO.NotarPartnerschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 22: Bildung und Genehmigung -/

/-- Die Rechtsform. -/
inductive Rechtsform22 where
  | og
  | kg
  | andere
  deriving DecidableEq, Repr

/-- Wer an der Gesellschaft beteiligt sein soll. -/
structure Beteiligte22 where
  notare : Nat
  /-- Kandidaten, die alle Erfordernisse zur Erlangung einer Notarstelle erfüllen. -/
  qualifizierteKandidaten : Nat
  /-- Sonstige (etwa Kandidaten ohne diese Erfordernisse). -/
  sonstige : Nat
  deriving DecidableEq, Repr

/-- **§ 22 Abs 1:** Kann aus diesen Beteiligten in dieser Rechtsform eine Notar-Partnerschaft gebildet werden? Von den §§ 24, 25 ist nur § 25 Z 2 geprüft: Ist nur ein Notar beteiligt, muss
    zumindest ein der Partnerschaft angehörender Kandidat zu seinem Dauersubstituten bestellt sein (`dauersubstitutBestellt`; `.offen`, wenn unbekannt).
    * @key p22/abs1 -/
def partnerschaftMoeglich22 (stichtag : Datum) (b : Beteiligte22) (dauersubstitutBestellt : Wertung) (r : Rechtsform22) : Option Ausgang :=
  if Datum.lt stichtag ⟨2007, 1, 1⟩ then none else some <|
    if r = .andere || b.notare = 0 || 0 < b.sonstige then .ausgeschlossen
    else if 2 ≤ b.notare then .besteht
    else if b.qualifizierteKandidaten = 0 then .ausgeschlossen
    else match dauersubstitutBestellt with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen

/-- **§ 22 Abs 2 Satz 1 und 3:** Die Genehmigung durch die Kammer des Kanzleisitzes ist zu erteilen, wenn der Vertrag weder gesetzlichen Bestimmungen noch Standespflichten widerspricht.
    * @key p22/abs2/satz1
    * @key p22/abs2/satz3 -/
def genehmigungZuErteilen22 (widersprichtGesetz widersprichtStandespflichten : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht widersprichtGesetz) (Wertung.nicht widersprichtStandespflichten)

theorem no_partner_beispiele :
    partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨2, 0, 0⟩ .offen .og = some .besteht ∧ partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨2, 1, 0⟩ .nein .kg = some .besteht ∧
    partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨1, 2, 0⟩ .ja .og = some .besteht ∧ partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨1, 2, 0⟩ .nein .og = some .ausgeschlossen ∧
    partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨1, 2, 0⟩ .offen .og = some .offen ∧ partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨1, 0, 0⟩ .ja .og = some .ausgeschlossen ∧
    partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨0, 3, 0⟩ .ja .og = some .ausgeschlossen ∧ partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨2, 0, 1⟩ .offen .og = some .ausgeschlossen ∧
    partnerschaftMoeglich22 ⟨2026, 12, 24⟩ ⟨2, 0, 0⟩ .offen .andere = some .ausgeschlossen ∧ partnerschaftMoeglich22 ⟨2006, 12, 31⟩ ⟨2, 0, 0⟩ .offen .og = none ∧
    genehmigungZuErteilen22 .nein .nein = .ja ∧ genehmigungZuErteilen22 .ja .nein = .nein ∧ genehmigungZuErteilen22 .nein .offen = .offen := by decide

/-! ## § 23: Antrag, Änderungen, Widerruf -/

/-- Der Inhalt des Antrags. -/
inductive Antragsangabe23 where
  | formblattUndGesellschaftsvertrag
  | artUndFirma
  | gesellschafterDaten
  | kommanditistenEinlage
  | kanzleisitz
  | erklaerungKanzleibetrieb
  | erfordernisseParagraf25
  | richtigkeitserklaerung
  deriving DecidableEq, Repr

/-- **§ 23 Abs 1:** Die Angaben: die Einlage nur bei Kommanditisten, die Erklärung zum regulären Kanzleibetrieb nur bei nicht in Kanzleigemeinschaft stehenden Notaren.
    * @key p23/abs1/satz1
    * @key p23/abs1/satz2
    * @key p23/abs1/z1
    * @key p23/abs1/z2
    * @key p23/abs1/z3
    * @key p23/abs1/z3a
    * @key p23/abs1/z4
    * @key p23/abs1/z5 -/
def antragsinhalt23 (kommanditisten ohneKanzleigemeinschaft : Bool) : List Antragsangabe23 :=
  [.formblattUndGesellschaftsvertrag, .artUndFirma, .gesellschafterDaten] ++ (if kommanditisten then [.kommanditistenEinlage] else []) ++
    [.kanzleisitz] ++ (if ohneKanzleigemeinschaft then [.erklaerungKanzleibetrieb] else []) ++ [.erfordernisseParagraf25, .richtigkeitserklaerung]

/-- **§ 23 Abs 2 Satz 1:** Jede Änderung ist mitzuteilen; eine Genehmigung braucht sie, soweit sie nicht unmittelbar auf Grund des Gesetzes oder des Gesellschaftsvertrags eintritt.
    * @key p23/abs2/satz1 -/
def aenderungGenehmigungNoetig23 (unmittelbarKraftGesetz unmittelbarKraftVertrag : Bool) : Bool := !(unmittelbarKraftGesetz || unmittelbarKraftVertrag)

/-- **§ 23 Abs 3 Satz 1:** Widerruf der Genehmigung und Mitteilung an das Firmenbuchgericht, wenn die Erfordernisse nicht oder nicht mehr vorliegen.
    * @key p23/abs3/satz1 -/
def widerrufZuErklaeren23 (erfordernisseLiegenVor : Bool) : Bool := !erfordernisseLiegenVor

/-- **§ 23 Abs 3 Satz 2:** Eine Frist zur Herstellung des gesetzmäßigen Zustands (‚kann‘) darf sechs Monate nicht übersteigen.
    * @key p23/abs3/satz2 -/
def abhilfefristZulaessig23 (monate : Nat) : Bool := monate ≤ 6

theorem no_antrag_beispiele :
    Antragsangabe23.kommanditistenEinlage ∈ antragsinhalt23 true false ∧ Antragsangabe23.kommanditistenEinlage ∉ antragsinhalt23 false true ∧
    Antragsangabe23.erklaerungKanzleibetrieb ∈ antragsinhalt23 false true ∧ Antragsangabe23.erklaerungKanzleibetrieb ∉ antragsinhalt23 true false ∧
    antragsinhalt23 false false = [.formblattUndGesellschaftsvertrag, .artUndFirma, .gesellschafterDaten, .kanzleisitz, .erfordernisseParagraf25, .richtigkeitserklaerung] ∧
    aenderungGenehmigungNoetig23 false false = true ∧ aenderungGenehmigungNoetig23 true false = false ∧ aenderungGenehmigungNoetig23 false true = false ∧
    widerrufZuErklaeren23 true = false ∧ widerrufZuErklaeren23 false = true ∧ abhilfefristZulaessig23 6 = true ∧ abhilfefristZulaessig23 7 = false := by decide

/-! ## § 24: Firma und Kanzleisitz -/

/-- Der Schluss der Firma. -/
inductive Firmenschluss24 where
  | partnerschaft
  | undPartner
  | undPartnerKommandit
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 Satz 1 bis 3:** Der Schluss nach den beteiligten Kandidaten.
    * @key p24/abs1/satz2
    * @key p24/abs1/satz3 -/
def firmenschluss24 (kandidatPersoenlichHaftend kandidatKommanditist : Bool) : Firmenschluss24 :=
  if kandidatKommanditist then .undPartnerKommandit else if kandidatPersoenlichHaftend then .undPartner else .partnerschaft

/-- Eine Firma, zerlegt. -/
structure Firma24 where
  /-- Beginnt mit ‚Öffentlicher Notar‘ (bei mehreren: ‚Öffentliche Notare‘). -/
  beginntMitBezeichnung : Bool
  namen : List Nat
  schluss : Firmenschluss24
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 Satz 1, 4 und 5:** Ist die Firma zulässig: Bezeichnung am Anfang, die Namen aller beteiligten Notare, keine Namen von Kandidaten oder ausgeschiedenen Notaren, richtiger Schluss.
    * @key p24/abs1/satz1
    * @key p24/abs1/satz4
    * @key p24/abs1/satz5 -/
def firmaZulaessig24 (f : Firma24) (notare : List Nat) (kandidatPersoenlichHaftend kandidatKommanditist : Bool) : Bool :=
  f.beginntMitBezeichnung && notare.all (fun n => f.namen.contains n) && f.namen.all (fun n => notare.contains n) &&
    f.schluss = firmenschluss24 kandidatPersoenlichHaftend kandidatKommanditist

/-- **§ 24 Abs 1 Satz 6:** Nach dem Erlöschen eines Notaramtes ist die Firma spätestens mit Beendigung der Substitution zu ändern.
    * @key p24/abs1/satz6 -/
def firmaRechtzeitigGeaendert24 (substitutionsEnde geaendertAm : Datum) : Bool := Datum.le geaendertAm substitutionsEnde

/-- **§ 24 Abs 2 Satz 1:** Nur ein Kanzleisitz.
    * @key p24/abs2/satz1 -/
def sitzZulaessig24 (kanzleisitze : Nat) : Bool := kanzleisitze == 1

/-- **§ 24 Abs 2 Satz 2:** Bei Notaren ohne Kanzleigemeinschaft gilt § 18 so, dass jeder an seinem Amtssitz einen regulären Kanzleibetrieb zu gewährleisten hat.
    * @key p24/abs2/satz2 -/
def kanzleibetriebGewaehrleistet24 (ohneKanzleigemeinschaft : Bool) (amtssitzeMitBetrieb amtssitze : Nat) : Option Bool :=
  if ohneKanzleigemeinschaft then some (amtssitze ≤ amtssitzeMitBetrieb) else none

theorem no_firma_beispiele :
    firmaZulaessig24 ⟨true, [1, 2], .partnerschaft⟩ [1, 2] false false = true ∧ firmaZulaessig24 ⟨true, [1], .partnerschaft⟩ [1, 2] false false = false ∧
    firmaZulaessig24 ⟨true, [1, 2, 3], .partnerschaft⟩ [1, 2] false false = false ∧ firmaZulaessig24 ⟨false, [1, 2], .partnerschaft⟩ [1, 2] false false = false ∧
    firmaZulaessig24 ⟨true, [1, 2], .undPartner⟩ [1, 2] true false = true ∧ firmaZulaessig24 ⟨true, [1, 2], .partnerschaft⟩ [1, 2] true false = false ∧
    firmenschluss24 false true = .undPartnerKommandit ∧ firmenschluss24 true true = .undPartnerKommandit ∧
    firmaRechtzeitigGeaendert24 ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ firmaRechtzeitigGeaendert24 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = false ∧
    sitzZulaessig24 1 = true ∧ sitzZulaessig24 2 = false ∧
    kanzleibetriebGewaehrleistet24 true 2 2 = some true ∧ kanzleibetriebGewaehrleistet24 true 1 2 = some false ∧ kanzleibetriebGewaehrleistet24 false 0 2 = none := by decide

/-- Ein Notar mit einem Kandidaten: ohne Angabe zum Dauersubstituten offen; die Fassung ab 1. Jänner 2007. -/
theorem no_partner_grenzen :
    partnerschaftMoeglich22 ⟨2007, 1, 1⟩ ⟨1, 1, 0⟩ .offen .og = some .offen ∧ partnerschaftMoeglich22 ⟨2007, 1, 1⟩ ⟨1, 1, 0⟩ .ja .kg = some .besteht := by decide

end AustrianLawLean.NO.NotarPartnerschaft
