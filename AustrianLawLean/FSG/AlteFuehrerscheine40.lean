import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Gueltigkeit17a

/-!
# Alte Führerscheine und erworbene Rechte (§§ 40, 41a FSG)

Was gilt für den rosa Führerschein, den Mopedausweis und alte Berechtigungen? Bis wann ist umzuschreiben, welche Rechte bleiben, und was geht bei einer Wiedererteilung verloren?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 40 (`NOR40172260`), § 41a (`NOR40185002`) FSG, Gesetzesnummer `10012723`. Das Gesetz trat am 1. November 1997 in Kraft (§ 43 Abs 1). Die Funktionen geben die gelesene Fassung wieder.

§ 40 Abs 1 FSG (Auszug): „Lenkerberechtigungen, die auf Grund der vor dem Inkrafttreten dieses Bundesgesetzes in Geltung gewesenen Bestimmungen erteilt worden sind und die hierüber ausgestellten Bestätigungen (Führerscheine) bleiben, sofern nichts anderes
bestimmt ist, unberührt. […] Eine Lenkberechtigung für die Unterklasse C1, die vor dem 31. März 2001 erteilt wurde und nicht ab der Vollendung des 21. Lebensjahres zur Klasse C wird, gilt als bis zum 31. März 2011, hat der Betreffende in der Zwischenzeit das 60.
Lebensjahr vollendet, bis zum 31. März 2006 befristet.“

§ 40 Abs 2 FSG (Auszug): „Führerscheine, die vor Inkrafttreten dieses Bundesgesetzes in Österreich ausgestellt wurden, können auf Antrag gegen Führerscheine nach diesem Bundesgesetz im gleichen Berechtigungsumfang umgetauscht werden. Dabei ist 1. für die Gruppe
AL eine Lenkberechtigung für die Klasse A, 2. für die Gruppe DL eine Lenkberechtigung für die Klasse D zu erteilen.“

§ 40 Abs 3 und 4 FSG (Auszug): „Bei einem Umtausch einer Lenkerberechtigung für die Gruppe AK ist in der Rubrik für die Klasse A1 der Zahlencode „79 (≤ 50 ccm)“ einzutragen.“ „Führerscheine, die vor Inkrafttreten dieses Bundesgesetzes ausgestellt wurden, dürfen
weder ergänzt noch verlängert werden, sondern sind anläßlich einer Ergänzung oder Verlängerung gegen Führerscheine nach diesem Bundesgesetz umzutauschen. Im Falle des Abhandenkommens eines solchen Führerscheines ist ein Führerschein gemäß § 15 auszustellen.“

§ 40 Abs 5 FSG: „Besitzer einer Lenkerberechtigung für die Gruppe C haben sich innerhalb von 36 Monaten nach Vollendung des 45. Lebensjahres einer ärztlichen Untersuchung gemäß § 17a Abs. 2 zu unterziehen. Besitzer einer Lenkerberechtigung für die Gruppe C, die
bei Inkrafttreten dieses Bundesgesetzes das 45. Lebensjahr bereits überschritten haben, müssen sich innerhalb von 36 Monaten nach Inkrafttreten dieses Bundesgesetzes dieser ärztlichen Untersuchung unterziehen. Lenkerberechtigungen für die Gruppe D gelten
längstens bis zum 1. November 2002.“

§ 41a Abs 1, 3, 6 und 7 FSG (Auszug): „Eine Lenkberechtigung für die Vorstufe A, die vor dem 19. Jänner 2013 erteilt wurde, gilt nach dem 19. Jänner 2013 als Lenkberechtigung für die Klasse A2.“ „Folgende Berechtigungen bleiben auch nach dem 19. Jänner 2013
bestehen: 1. Lenken von allen dreirädrigen Kraftfahrzeugen mit der Klasse B vor Vollendung des 21. Lebensjahres, 2. Lenken von Leichtmotorrädern mit einer Lenkberechtigung für die Klasse A2, 3. Ziehen von Anhängern mit einer höchstzulässigen Gesamtmasse von
mehr als 3500 kg mit der Klasse BE. Im Fall einer Wiedererteilung der Lenkberechtigung gehen die vor dem 19. Jänner 2013 bestehenden Berechtigungen, die nach diesen Datum nicht mehr existieren, verloren. Ebenso ist die Wiedererteilung einer erloschenen Klasse A
gemäß § 18a Abs. 3 nur dann möglich, wenn der Bewerber das 24. Lebensjahr vollendet hat.“ „Ein Mopedausweis gilt innerhalb Österreichs als Führerschein und der Führerscheinbesitzer als Besitzer einer Lenkberechtigung für die Klasse AM im jeweiligen
Berechtigungsumfang.“ „Ein Verbot zum Lenken von Motorfahrrädern und vierrädrigen Leichtkraftfahrzeugen, das mit 19. Jänner 2013 aufrecht ist, gilt bis zu seinem Ablauf als Entzug der Lenkberechtigung.“

§ 41a Abs 15 FSG (Auszug): „Personen, die vor dem 19. Jänner 2013 berechtigt waren, Fahrzeuge der Klasse D1 oder D – sofern keine Fahrgäste befördert werden – mit einer Lenkberechtigung für die Klasse C […] oder Gruppe C 1. in den Fällen von Überprüfungs- oder
Begutachtungsfahrten zur Feststellung des technischen Zustandes des Fahrzeuges oder 2. zum Entfernen eines Busses aus der Gefahrenzone zu lenken, dürfen diese Berechtigung auch nach dem 1. Oktober 2016 weiterhin ausüben. Dies gilt auch, wenn die
Lenkberechtigung für die Klasse C gemäß § 17a Abs. 2 verlängert wird. Im Fall der Wiedererteilung der Lenkberechtigung geht diese Berechtigung hingegen verloren.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verwandte Bestimmungen

Die Umschreibung bis 19. Jänner 2033 und die Befristung neuer Führerscheine rechnet `FSG/Gueltigkeit17a`; § 41a Abs 9 und 14 über die Fahrprüfer stehen in `FSG/Fahrpruefer34`.

## Rechtsprechung

* **VwGH 27. 5. 1999, 99/11/0017** (`ECLI:AT:VWGH:1999:1999110017.X01`): »Aus § 40 Abs 1 FSG 1997 folgt, dass die nach den Bestimmungen des KFG und der KDV erteilten Lenkerberechtigungen unberührt bleiben, dh sie bleiben bestehen, selbst wenn der Besitzer
  der Lenkerberechtigung die Voraussetzungen für die Erteilung der Lenkberechtigung nach dem FSG 1997 und den aufgrund dieses Gesetzes erlassenen Verordnungen nicht erfüllen würde.«
* **VwGH 9. 11. 2016, Ra 2016/11/0117** (`ECLI:AT:VWGH:2016:RA2016110117.L02`): Nach Ablauf der Entziehungsdauer ist das abgenommene Führerscheindokument auszufolgen; ein Umtausch von Amts wegen nach § 40 kam dort nicht in Betracht.
* **VwGH 15. 9. 2009, 2007/11/0044** (`ECLI:AT:VWGH:2009:2007110044.X02`), zur früheren Fassung des § 40 Abs 5: »Nach dem Wortlaut des § 40 Abs. 5 dritter Satz FSG 1997 gilt die Lenkerberechtigung der Gruppe C nach Ablauf der im zweiten Satz genannten Frist
  von 36 Monaten nach Inkrafttreten des FSG 1997 als Lenkberechtigung für die Unterklasse C1.« Diesen Satz enthält die gelesene Fassung nicht mehr; das Modell bildet die Folge nicht ab.

Abgefragt am 27. 12. 2026: VwGH zu „FSG 1997 §40“ (6 Treffer), „FSG 1997 §41a“ (0); OGH laut Paketvorbereitung je 0.

## Befunde

**Befund:** Die alten Rechte aus der Zeit vor 2013 (dreirädrige Fahrzeuge mit B vor 21, Leichtmotorräder mit A2, schwere Anhänger mit BE) gehen bei einer Wiedererteilung der Lenkberechtigung verloren (`fsg_alt_rechte`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 40 Abs 1 vierter Satz sagt nicht, welche Zeit mit ‚in der Zwischenzeit‘ gemeint ist. Die Befristungen sind abgelaufen; das Modell lässt die Vollendung des 60. Lebensjahres als Eingabe.
* § 41a Abs 6 sagt ‚innerhalb Österreichs‘; ob der Mopedausweis im Ausland gilt, sagt er nicht. Das Modell antwortet dort `offen`.

## Annahmen

Welche Berechtigung vor dem Stichtag bestand, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10012723/p40/abs1/satz2: Anwendung der Klassenbestimmungen auf die alten Gruppen, Auslegungsregel ohne eigene Rechnung.
* @nicht-modelliert 10012723/p40/abs1/satz5: Verlängerung der alten C1-Befristung, die 2011 ausgelaufen ist.
* @nicht-modelliert 10012723/p40/abs1/satz6: Gruppen G und F vor dem 1. Oktober 2002, Berechtigungsumfang nach der alten Fassung des § 2.
* @nicht-modelliert 10012723/p40/abs1/satz7: Umdeutung einer alten Bedingung in eine Auflage.
* @nicht-modelliert 10012723/p40/abs2/z2/satz3: Eintragung alter Beschränkungen in den neuen Führerschein, Aufgabe der Behörde.
* @nicht-modelliert 10012723/p40/abs3/satz2: Übergang für die Ausbildung in Gruppe AK 1997, ausgelaufen.
* @nicht-modelliert 10012723/p40/abs5a: Mopedausweis für Leichtkraftfahrzeuge, Antrag nur bis 1. Juli 2002.
* @nicht-modelliert 10012723/p40/abs6: Berechtigungsumfang bei Führerscheinen nach der Kraftfahrverordnung 1947, verweist auf § 133 KFG 1967.
* @nicht-modelliert 10012723/p40/abs7/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p40/abs7/satz2: Anmerkung über die Aufhebung des Abs 8.
* @nicht-modelliert 10012723/p41a/abs2/satz2: Eintragung der Befristung und der Klasse AM bei der Umschreibung.
* @nicht-modelliert 10012723/p41a/abs3/satz2: Eintragung des Zahlencodes, Aufgabe der Behörde.
* @nicht-modelliert 10012723/p41a/abs10/satz1: Anhängige Mopedausweis-Verfahren 2013, abgeschlossen.
* @nicht-modelliert 10012723/p41a/abs10/satz2: Folge dieser Verfahren, abgeschlossen.
* @nicht-modelliert 10012723/p41a/abs10/satz3: Registereintragung alter Mopedausweise.
* @nicht-modelliert 10012723/p41a/abs11/satz2: Verweist auf die Voraussetzungen des § 15 Abs 2.
* @nicht-modelliert 10012723/p41a/abs12/satz1: Anhängige Verfahren 2015, Übergang.
* @nicht-modelliert 10012723/p41a/abs12/satz2: Einstellung anhängiger Entziehungsverfahren 2015, Übergang.
* @nicht-modelliert 10012723/p41a/abs15/s1/satz2: Die Verlängerung der Klasse C ändert nichts an der Ausnahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41a FSG (alte Führerscheine) | `fsg_alt_umtausch`, `fsg_alt_umtauschen`, `fsg_alt_gruppen`, `fsg_alt_c`, `fsg_alt_rechte`, `fsg_alt_klassen`, `fsg_alt_moped`, `fsg_alt_bus`, `fsg_alt_stichtage`

set_option autoImplicit false

namespace AustrianLawLean.FSG.AlteFuehrerscheine40

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- Die alten Gruppen, soweit § 40 sie anders behandelt. -/
inductive AlteGruppe where
  | al
  | dl
  | ak
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 3: Welche Klasse gibt der Umtausch für die Gruppe? AL wird A, DL wird D, bei AK steht in der Klasse A1 der Code 79.

* @key 10012723/p40/abs2/satz1
* @key 10012723/p40/abs2/satz2
* @key 10012723/p40/abs2/z1
* @key 10012723/p40/abs2/z2/satz1
* @key 10012723/p40/abs3/satz1 -/
def klasseBeimUmtausch : AlteGruppe → Klasse
  | .al => .A
  | .dl => .D
  | .ak => .A1

/-- § 40 Abs 2 zweiter Satz: Vorstufe A aus Gruppe AL: auf Antrag die Klasse A.

* @key 10012723/p40/abs2/z2/satz2 -/
def klasseAAufAntrag (vorstufeAAusAL antrag : Bool) : Wertung := if vorstufeAAusAL && antrag then .ja else .nein

/-- § 40 Abs 1 erster und dritter Satz: Bleibt die alte Berechtigung unberührt, gilt nach einem Umtausch die neue? Ohne eigene Bestimmung unberührt.

* @key 10012723/p40/abs1/satz1
* @key 10012723/p40/abs1/satz3 -/
def geltendeBerechtigung (umgetauscht etwasAnderesBestimmt : Bool) : Wertung :=
  if umgetauscht then .ja else if etwasAnderesBestimmt then .offen else .ja

/-- Was mit einem Führerschein von vor 1997 zu tun ist. -/
inductive Ereignis where
  | ergaenzung
  | verlaengerung
  | verlust
  deriving DecidableEq, Repr

/-- Die Folge nach § 40 Abs 4. -/
inductive Folge where
  | umtauschen
  /-- Duplikat nach § 15. -/
  | ausstellenNachParagraf15
  deriving DecidableEq, Repr

/-- § 40 Abs 4: keine Ergänzung oder Verlängerung des alten Führerscheins, sondern Umtausch; bei Verlust ein neuer nach § 15.

* @key 10012723/p40/abs4/satz1
* @key 10012723/p40/abs4/satz2 -/
def alterFuehrerscheinFolge : Ereignis → Folge
  | .ergaenzung => .umtauschen
  | .verlaengerung => .umtauschen
  | .verlust => .ausstellenNachParagraf15

/-- § 40 Abs 1 vierter Satz: Bis wann war eine vor dem 31. März 2001 erteilte C1-Berechtigung befristet, die nicht mit 21 zur Klasse C wird? `none`: Der Satz greift nicht.

* @key 10012723/p40/abs1/satz4 -/
def c1Befristung (erteilt : Datum) (wirdZuC vollendet60Zwischenzeit : Bool) : Option Datum :=
  if !(erteilt.lt ⟨2001, 3, 31⟩) || wirdZuC then none
  else if vollendet60Zwischenzeit then some ⟨2006, 3, 31⟩ else some ⟨2011, 3, 31⟩

/-- § 40 Abs 5 erster und zweiter Satz: Bis wann musste sich ein Besitzer der Gruppe C ärztlich untersuchen lassen? 36 Monate nach dem 45. Geburtstag, wer bei Inkrafttreten schon 45 war, 36 Monate nach dem 1. November 1997.

* @key 10012723/p40/abs5/satz1
* @key 10012723/p40/abs5/satz2 -/
def gruppeCUntersuchungBis (geboren : Datum) : Datum :=
  if Datum.le (geboren.plusMonate 540) ⟨1997, 11, 1⟩ then ⟨2000, 11, 1⟩ else geboren.plusMonate 576

/-- § 40 Abs 5 dritter Satz: Gilt die Lenkerberechtigung der Gruppe D an diesem Tag noch? Längstens bis 1. November 2002.

Der Satz nennt nur eine Höchstgrenze („längstens“): danach nein, davor `offen`.

* @key 10012723/p40/abs5/satz3 -/
def gruppeDGilt (tag : Datum) : Wertung := if Datum.le tag ⟨2002, 11, 1⟩ then .offen else .nein

/-- § 41a Abs 1: Die vor dem 19. Jänner 2013 erteilte Vorstufe A gilt als Klasse A2.

* @key 10012723/p41a/abs1 -/
def klasseVorstufeA (erteilt : Datum) : Option Klasse := if erteilt.lt ⟨2013, 1, 19⟩ then some .A2 else none

/-- § 41a Abs 2: Bis wann ist der alte Führerschein oder Mopedausweis umzuschreiben? Für vor dem 19. Jänner 2013 Ausgestelltes bis 19. Jänner 2033.

* @key 10012723/p41a/abs2/satz1
* @key 10012723/p41a/abs2/satz3 -/
def umschreibenBis (ausgestellt : Datum) : Option Datum := Gueltigkeit17a.umtauschBis ausgestellt

/-- § 41a Abs 3: Bleibt das alte Recht bestehen, das es seit 2013 nicht mehr gibt? Bei einer vor dem 19. Jänner 2013 erteilten Berechtigung ja, außer sie wird wiedererteilt.

* @key 10012723/p41a/abs3/satz1
* @key 10012723/p41a/abs3/satz3
* @key 10012723/p41a/abs3/z1
* @key 10012723/p41a/abs3/z2
* @key 10012723/p41a/abs3/z3
* @key 10012723/p41a/abs3/s1/satz1 -/
def altesRechtBesteht (erteilt : Datum) (wiedererteilt : Bool) : Bool := erteilt.lt ⟨2013, 1, 19⟩ && !wiedererteilt

/-- § 41a Abs 3 letzter Satz: Ist die Wiedererteilung einer erloschenen Klasse A möglich? Vor 24 nein; ab 24 entscheiden die übrigen Voraussetzungen.

* @key 10012723/p41a/abs3/s1/satz2 -/
def klasseAWiedererteilbar (alter : Nat) : Wertung := if alter < 24 then .nein else .offen

/-- § 41a Abs 4: Welche Klasse ist bei der Neuausstellung mit demselben Erteilungsdatum einzutragen?

* @key 10012723/p41a/abs4 -/
def miteinzutragen : Klasse → List Klasse
  | .A => [.A1]
  | .A2 => [.A1]
  | .D => [.D1]
  | .DE => [.D1E]
  | _ => []

/-- § 41a Abs 5: Ist für diese alte Klasse A keine praktische Prüfung oder Schulung nötig? Das Gesetz befreit nur; sonst gilt § 18a.

* @key 10012723/p41a/abs5 -/
def keinePruefungFuerA (erteilt : Datum) (aufGrundVorstufe ausuebbarErstNach2013 : Bool) : Wertung :=
  if erteilt.lt ⟨2013, 1, 19⟩ && aufGrundVorstufe && ausuebbarErstNach2013 then .ja else .offen

/-- § 41a Abs 6: Gilt der Mopedausweis als Führerschein der Klasse AM? Innerhalb Österreichs ja; für das Ausland sagt der Absatz nichts.

* @key 10012723/p41a/abs6 -/
def mopedausweisAlsAM (inOesterreich : Bool) : Wertung := if inOesterreich then .ja else .offen

/-- § 41a Abs 7: Gilt ein am 19. Jänner 2013 aufrechtes Mopedverbot am `tag` als Entzug?

* @key 10012723/p41a/abs7 -/
def mopedverbotGiltAlsEntzug (aufrechtAm19Jaenner2013 : Bool) (ablauf tag : Datum) : Bool :=
  aufrechtAm19Jaenner2013 && Datum.le ⟨2013, 1, 19⟩ tag && Datum.le tag ablauf

/-- § 41a Abs 8: Gilt für die zweite Ausbildungsphase das alte Recht? Bei vor 2013 erteilter Vorstufe A oder A.

* @key 10012723/p41a/abs8 -/
def zweitePhaseAltesRecht (erteilt : Datum) (vorstufeAOderA : Bool) : Bool := vorstufeAOderA && erteilt.lt ⟨2013, 1, 19⟩

/-- § 41a Abs 11 erster Satz: Darf die alte Berechtigung für Invalidenkraftfahrzeuge unter den alten Bedingungen weiter ausgeübt werden?

* @key 10012723/p41a/abs11/satz1 -/
def invalidenKfzAlt (berechtigtVor2013 unterAltenBedingungen : Bool) : Bool := berechtigtVor2013 && unterAltenBedingungen

/-- § 41a Abs 13: Ist § 6 Abs 1 Z 4a anzuwenden? Nur bei Erwerb der Klasse A nach dem 1. Jänner 2016.

* @key 10012723/p41a/abs13 -/
def p6Z4aAnwendbar (erworbenA : Datum) : Bool := Datum.lt ⟨2016, 1, 1⟩ erworbenA

/-- § 41a Abs 15: Darf mit Klasse oder Gruppe C ein Bus ohne Fahrgäste nach dieser Ausnahme gelenkt werden? Nur, wer vor 2013 berechtigt war und heute noch die Klasse oder Gruppe C hat, bei Prüf- oder Begutachtungsfahrt oder Entfernen aus der Gefahrenzone, und nicht nach einer Wiedererteilung.

* @key 10012723/p41a/abs15/satz1
* @key 10012723/p41a/abs15/z1
* @key 10012723/p41a/abs15/z2
* @key 10012723/p41a/abs15/s1/satz1
* @key 10012723/p41a/abs15/s1/satz3 -/
def busAusnahmeKlasseC (berechtigtVor2013 klasseCBesteht pruefOderBegutachtungsfahrt ausGefahrenzone fahrgaeste wiedererteilt : Bool) : Bool :=
  berechtigtVor2013 && klasseCBesteht && (pruefOderBegutachtungsfahrt || ausGefahrenzone) && !fahrgaeste && !wiedererteilt

/-- Umschreiben: bis 19. Jänner 2033 für Dokumente vor dem 19. Jänner 2013. -/
theorem fsg_alt_umtausch :
    umschreibenBis ⟨1990, 5, 1⟩ = some ⟨2033, 1, 19⟩ ∧ umschreibenBis ⟨2013, 1, 18⟩ = some ⟨2033, 1, 19⟩ ∧ umschreibenBis ⟨2013, 1, 19⟩ = none := by decide

/-- Ergänzung oder Verlängerung heißt Umtausch, Verlust einen neuen Führerschein; die alte Berechtigung bleibt. -/
theorem fsg_alt_umtauschen :
    alterFuehrerscheinFolge .ergaenzung = .umtauschen ∧ alterFuehrerscheinFolge .verlaengerung = .umtauschen ∧
    alterFuehrerscheinFolge .verlust = .ausstellenNachParagraf15 ∧ geltendeBerechtigung false false = .ja ∧
    geltendeBerechtigung false true = .offen ∧ geltendeBerechtigung true true = .ja := by decide

/-- Die Gruppen und der Antrag aus der Vorstufe. -/
theorem fsg_alt_gruppen :
    klasseBeimUmtausch .al = .A ∧ klasseBeimUmtausch .dl = .D ∧ klasseBeimUmtausch .ak = .A1 ∧
    klasseAAufAntrag true true = .ja ∧ klasseAAufAntrag true false = .nein ∧
    c1Befristung ⟨2001, 3, 30⟩ false false = some ⟨2011, 3, 31⟩ ∧ c1Befristung ⟨2001, 3, 31⟩ false false = none ∧
    c1Befristung ⟨1990, 1, 1⟩ false true = some ⟨2006, 3, 31⟩ ∧ c1Befristung ⟨1990, 1, 1⟩ true true = none := by decide

/-- Gruppe C: wer am 1. November 1997 schon 45 war, bis 1. November 2000; sonst 36 Monate nach dem 45. Geburtstag. Gruppe D gilt längstens bis 1. November 2002. -/
theorem fsg_alt_c :
    gruppeCUntersuchungBis ⟨1952, 11, 1⟩ = ⟨2000, 11, 1⟩ ∧ gruppeCUntersuchungBis ⟨1952, 11, 2⟩ = ⟨2000, 11, 2⟩ ∧
    gruppeCUntersuchungBis ⟨1960, 6, 15⟩ = ⟨2008, 6, 15⟩ ∧ gruppeDGilt ⟨2002, 11, 1⟩ = .offen ∧ gruppeDGilt ⟨2002, 11, 2⟩ = .nein := by
  decide +kernel

/-- Alte Rechte: nur für Berechtigungen vor 2013 und nur ohne Wiedererteilung; Klasse A erst wieder ab 24. -/
theorem fsg_alt_rechte :
    altesRechtBesteht ⟨2013, 1, 18⟩ false = true ∧ altesRechtBesteht ⟨2013, 1, 19⟩ false = false ∧ altesRechtBesteht ⟨2000, 1, 1⟩ true = false ∧
    klasseAWiedererteilbar 23 = .nein ∧ klasseAWiedererteilbar 24 = .offen := by decide

/-- Vorstufe A, mitzutragende Klassen, Befreiung von der Prüfung und die weiteren Übergänge. -/
theorem fsg_alt_klassen :
    klasseVorstufeA ⟨2012, 1, 1⟩ = some .A2 ∧ klasseVorstufeA ⟨2013, 1, 19⟩ = none ∧ miteinzutragen .A = [.A1] ∧ miteinzutragen .DE = [.D1E] ∧
    miteinzutragen .A2 = [.A1] ∧ miteinzutragen .D = [.D1] ∧ miteinzutragen .B = [] ∧
    keinePruefungFuerA ⟨2012, 1, 1⟩ true true = .ja ∧ keinePruefungFuerA ⟨2012, 1, 1⟩ false true = .offen ∧
    zweitePhaseAltesRecht ⟨2012, 1, 1⟩ true = true ∧ zweitePhaseAltesRecht ⟨2013, 1, 19⟩ true = false ∧
    p6Z4aAnwendbar ⟨2016, 1, 2⟩ = true ∧ p6Z4aAnwendbar ⟨2016, 1, 1⟩ = false := by decide

/-- Mopedausweis und Mopedverbot; Invalidenkraftfahrzeuge. -/
theorem fsg_alt_moped :
    mopedausweisAlsAM true = .ja ∧ mopedausweisAlsAM false = .offen ∧
    mopedverbotGiltAlsEntzug true ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = true ∧ mopedverbotGiltAlsEntzug true ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = false ∧
    mopedverbotGiltAlsEntzug false ⟨2014, 1, 1⟩ ⟨2013, 6, 1⟩ = false ∧ invalidenKfzAlt true true = true ∧ invalidenKfzAlt true false = false := by
  decide

/-- Bus mit Klasse C: nur die zwei Fahrten, ohne Fahrgäste und nicht nach Wiedererteilung. -/
theorem fsg_alt_bus :
    busAusnahmeKlasseC true true true false false false = true ∧ busAusnahmeKlasseC true true false true false false = true ∧
    busAusnahmeKlasseC true true false false false false = false ∧ busAusnahmeKlasseC true true true false true false = false ∧
    busAusnahmeKlasseC true true true false false true = false ∧ busAusnahmeKlasseC false true true false false false = false ∧
    busAusnahmeKlasseC true false true false false false = false := by decide

/-- Die Stichtage: am Tag selbst gilt die neue Regel. -/
theorem fsg_alt_stichtage :
    gruppeCUntersuchungBis ⟨1952, 10, 31⟩ = ⟨2000, 11, 1⟩ ∧ gruppeCUntersuchungBis ⟨1952, 10, 15⟩ = ⟨2000, 11, 1⟩ ∧
    klasseVorstufeA ⟨2013, 1, 18⟩ = some .A2 ∧ keinePruefungFuerA ⟨2013, 1, 18⟩ true true = .ja ∧ keinePruefungFuerA ⟨2013, 1, 19⟩ true true = .offen ∧
    mopedverbotGiltAlsEntzug true ⟨2014, 1, 1⟩ ⟨2013, 1, 19⟩ = true ∧ mopedverbotGiltAlsEntzug true ⟨2014, 1, 1⟩ ⟨2013, 1, 18⟩ = false ∧
    zweitePhaseAltesRecht ⟨2013, 1, 18⟩ true = true := by decide +kernel

end AustrianLawLean.FSG.AlteFuehrerscheine40
