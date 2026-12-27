import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen

/-!
# Gratis-Schulbücher (§§ 31 bis 31h FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 31 (`NOR40124764`), § 31a (`NOR40124765`), § 31b (`NOR40124766`), § 31c (`NOR40217818`), § 31d (`NOR40217819`), § 31e (`NOR40217820`), § 31f (`NOR12095414`), § 31g (`NOR40124770`), § 31h (`NOR40019312`).

* **Wer:** ordentliche Schülerinnen und Schüler an Pflichtschulen, mittleren und höheren Schulen in Österreich, auch bei häuslichem Unterricht. Familienbeihilfe ist nicht nötig.
* **Was:** die Bücher, die die Schule für den Unterricht bestimmt, bis zu einem Höchstbetrag je Schülerin oder Schüler.
* **Verloren oder kaputt?** Dann gibt es keinen Ersatz.
* **Wem gehören sie?** Den Schülerinnen und Schülern. Zurückgeben für die Wiederverwendung ist freiwillig.
* **Zu Unrecht erhalten?** Dann sind sie zurückzugeben oder zu bezahlen.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §31`: 1 Treffer, `§31a`: 0, `§31c`: 3, `§31d`: 1, `§31e`: 0) und des VfGH (`FamilienlastenausgleichsG §31`: 0).

* **VwGH Ro 2016/10/0016, 9. 8. 2016** (`ECLI:AT:VWGH:2016:RO2016100016.J06`): Die Schulbücher gehören den Schülern und sind »gerade nicht Teil der Ausstattung einer Schule und somit auch nicht "Lehrmittel"«.

## Zweifel

* **Haftung der Eltern, wenn das Buch weg ist (§ 31d Abs 4):** Nach Satz 2 haften sie „Für die Rückgabe“. Ob das auch für den Anschaffungswert gilt, der an die Stelle des Buches tritt, sagt der Text nicht. Das Modell gibt dafür `offen`.

## Nicht modelliert

* @nicht-modelliert 10008220/p31c/abs1/satz2: Die Schulerhalter müssen die Bücher ausgeben.

* @nicht-modelliert 10008220/p31/abs2: Welche Schularten Pflichtschulen, mittlere und höhere Schulen sind; Eingabe `Schule.erfassteSchulart`.
* @nicht-modelliert 10008220/p31a/abs4: Die Höchstbeträge selbst stehen in einer Verordnung; Eingabe `limitCent`.
* @nicht-modelliert 10008220/p31b: Verträge mit Verlagen und Bestellung der Bücher.
* @nicht-modelliert 10008220/p31c/abs1/satz1: Lieferung an die Schulerhalter.
* @nicht-modelliert 10008220/p31c/abs2: Verrechnung nicht mehr bestellbarer Bücher.
* @nicht-modelliert 10008220/p31c/abs3: Aufzeichnungen und Auskünfte der Schule.
* @nicht-modelliert 10008220/p31c/abs4: Bei Streit entscheidet das Finanzamt Österreich; nur im Text genannt.
* @nicht-modelliert 10008220/p31d/abs2/satz2: Richtlinien des Schulforums oder Schulgemeinschaftsausschusses.
* @nicht-modelliert 10008220/p31d/abs3/satz2: Diese Richtlinien als Aufzeichnungen.
* @nicht-modelliert 10008220/p31d/abs4/satz4: Zuständigkeit des Finanzamts.
* @nicht-modelliert 10008220/p31d/abs4/satz5: Beschwerde an das Bundesfinanzgericht.
* @nicht-modelliert 10008220/p31d/abs4/satz6: Verweis auf die Bundesabgabenordnung.
* @nicht-modelliert 10008220/p31d/abs4/satz7: Anmerkung des RIS zur Novelle, kein Gesetzestext.
* @nicht-modelliert 10008220/p31d/abs4/satz8: Anmerkung des RIS zur Novelle, kein Gesetzestext.
* @nicht-modelliert 10008220/p31d/abs4/satz9: Anmerkung des RIS zur Novelle, kein Gesetzestext.
* @nicht-modelliert 10008220/p31e/t1/satz1: Haftung der Schulerhalter für die gemeldete Schülerzahl.
* @nicht-modelliert 10008220/p31e/t1/satz3: Zuständigkeit des Finanzamts.
* @nicht-modelliert 10008220/p31e/t1/satz5: Beschwerde an das Bundesfinanzgericht.
* @nicht-modelliert 10008220/p31e/t1/satz6: Verweis auf die Bundesabgabenordnung.
* @nicht-modelliert 10008220/p31h/t1/satz2: Auch der Versuch ist strafbar; nur hier genannt.
* @nicht-modelliert 10008220/p31f: Befreiung von Stempelgebühren.
* @nicht-modelliert 10008220/p31g: Verwaltungskosten des Fonds.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 31 bis 31h FLAG 1967: Gratis-Schulbücher, kein Ersatz bei Verlust, Rückgabe | `schulbuch_anspruch`, `schulbuch_kein_ersatz`

namespace AustrianLawLean.FLAG.Schulbuecher

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Wer Schulbücher bekommt (§ 31) -/

/-- Träger und Rang der Schule. -/
inductive Rang where
  | oeffentlich
  /-- Privatschule mit Öffentlichkeitsrecht. -/
  | oeffentlichkeitsrecht
  /-- Privatschule, die das Öffentlichkeitsrecht erstmals beantragt hat (Abs 3 lit a). -/
  | erstmalsBeantragt
  /-- Im letzten Schuljahr verliehen und nicht entzogen, für heuer wieder beantragt (Abs 3 lit b). -/
  | wiederBeantragt
  /-- Nach § 12 Schulpflichtgesetz als geeignet anerkannt (Abs 4). -/
  | geeignetAnerkannt
  /-- Privatschule mit bewilligter gesetzlicher Schulartbezeichnung (Abs 4). -/
  | schulartbezeichnungBewilligt
  | sonstigePrivatschule
  deriving DecidableEq, Repr

/-- § 31 Abs 1, 3 und 4: Zählt der Rang der Schule?
    * @key 10008220/p31/abs3/satz1
    * @key 10008220/p31/abs3/lita
    * @key 10008220/p31/abs3/litb
    * @key 10008220/p31/abs3/s1
    * @key 10008220/p31/abs4 -/
def Rang.zaehlt : Rang → Bool
  | .sonstigePrivatschule => false
  | .oeffentlich | .oeffentlichkeitsrecht | .erstmalsBeantragt | .wiederBeantragt | .geeignetAnerkannt | .schulartbezeichnungBewilligt => true

/-- Wie das Kind geführt wird. -/
inductive Schueler where
  | ordentlich
  /-- Außerordentlich wegen mangelnder Kenntnis der Unterrichtssprache. -/
  | wegenSprache
  /-- Außerordentlich wegen einer Einstufungs- oder Aufnahmsprüfung. -/
  | wegenPruefung
  /-- Fachliche Berufsschule zum Lehrberuf, außerordentlich nur, weil keine Berufsschulpflicht besteht. -/
  | berufsschuleOhnePflicht
  | sonstAusserordentlich
  deriving DecidableEq, Repr

/-- § 31 Abs 1, 5 und 6: Gilt das Kind als ordentlicher Schüler?
    * @key 10008220/p31/abs5
    * @key 10008220/p31/abs6 -/
def Schueler.giltAlsOrdentlich : Schueler → Bool
  | .sonstAusserordentlich => false
  | .ordentlich | .wegenSprache | .wegenPruefung | .berufsschuleOhnePflicht => true

/-- Wie das Kind lernt. -/
inductive Unterricht where
  /-- `erfassteSchulart`: Pflichtschule, mittlere oder höhere Schule nach § 31 Abs 2. -/
  | schule (rang : Rang) (erfassteSchulart inland : Bool) (schueler : Schueler)
  /-- Häuslicher oder gleichwertiger Unterricht nach § 11 Schulpflichtgesetz, mit dem die Schulpflicht erfüllt wird. -/
  | haeuslich (inland : Bool)
  deriving DecidableEq, Repr

/-- § 31 Abs 1: Stehen Gratis-Schulbücher zu?
    * @key 10008220/p31/abs1 -/
def Unterricht.schulbuecherGratis : Unterricht → Bool
  | .schule rang erfasst inland schueler => rang.zaehlt && erfasst && inland && schueler.giltAlsOrdentlich
  | .haeuslich inland => inland

/-! ### Welche Bücher (§ 31a) -/

/-- Ein Buch oder anderes Unterrichtsmittel. -/
inductive Mittel where
  /-- Für diese oder eine andere Schulform oder Schulstufe für geeignet erklärt; im zweiten Fall von den Lehrern geprüft. -/
  | geeignetErklaert
  | religionsunterricht
  /-- Unterrichtsmittel eigener Wahl. Beträge in Cent je Schüler: Höchstbetrag der Schulform und was die Schule samt diesem Mittel für eigene Wahl ausgibt. -/
  | eigeneWahl (limitCent ausgabenCent : Nat)
  | anderes
  deriving DecidableEq, Repr

/-- § 31a Abs 1 Z 2: Darf die Schule so viel für Mittel eigener Wahl ausgeben? Höchstens 15 Prozent des Höchstbetrags je Schüler.
    * @key 10008220/p31a/abs1/z2 -/
def eigeneWahlImRahmen (limitCent ausgabenCent : Nat) : Bool := decide (100 * ausgabenCent ≤ 15 * limitCent)

/-- § 31a Abs 1 Z 1 und 2: Kommt das Mittel überhaupt als notwendiges Schulbuch in Frage?
    * @key 10008220/p31a/abs1/z1/satz1
    * @key 10008220/p31a/abs1/z1/lita
    * @key 10008220/p31a/abs1/z1/litb
    * @key 10008220/p31a/abs1/z1/litc -/
def Mittel.erfasst : Mittel → Bool
  | .geeignetErklaert | .religionsunterricht => true
  | .eigeneWahl limit ausgaben => eigeneWahlImRahmen limit ausgaben
  | .anderes => false

/-- Was mit einem schon ausgegebenen Buch passiert ist. -/
inductive Verbleib where
  /-- Der Schüler hat es noch, etwa weil es für mehrere Schulstufen bestimmt ist. -/
  | vorhanden
  | verloren | unbrauchbar
  deriving DecidableEq, Repr

/-- § 31a Abs 1 bis 3: Bekommt der Schüler dieses Buch gratis? `bestimmt`: Die Schule hat es für den Unterricht bestimmt. `bisher`: was mit demselben Buch passiert ist, wenn er es schon bekommen hat. Es gibt jedes Buch nur einmal und keinen Ersatz.
    * @key 10008220/p31a/abs1/satz1
    * @key 10008220/p31a/abs1/s1
    * @key 10008220/p31a/abs2
    * @key 10008220/p31a/abs3 -/
def notwendig (m : Mittel) (bestimmt : Bool) (bisher : Option Verbleib) : Bool := m.erfasst && bestimmt && bisher.isNone

/-! ### Eigentum und Rückgabe (§§ 31c, 31d) -/

/-- Wem das Buch gehört. -/
inductive Eigentum where
  | schueler
  /-- Nicht mehr dem Schüler. Wem es dann gehört, sagt § 31d nicht. -/
  | nichtMehrSchueler
  deriving DecidableEq, Repr

/-- § 31d Abs 1 bis 3: Wem gehört das ausgegebene Buch?
    * @key 10008220/p31d/abs1
    * @key 10008220/p31d/abs2/satz1
    * @key 10008220/p31d/abs3/satz1 -/
def eigentum (freiwilligUeberlassen : Bool) : Eigentum := if freiwilligUeberlassen then .nichtMehrSchueler else .schueler

/-- § 31d Abs 2 Satz 3: Letzter Tag, um der Schule zu sagen, welche Bücher man zurückgibt.
    * @key 10008220/p31d/abs2/satz3 -/
def mitteilungBis (kalenderjahr : Nat) : Datum := ⟨kalenderjahr, 12, 31⟩

/-- Folge für ein einzelnes Buch. -/
inductive Folge where
  | behalten | zurueckgeben | anschaffungswertErsetzen
  deriving DecidableEq, Repr

/-- § 31d Abs 4: Was gilt für dieses Buch?
    * @key 10008220/p31d/abs4/satz1
    * @key 10008220/p31d/abs4/satz3 -/
def rueckgabe (zuUnrecht nochVorhanden : Bool) : Folge :=
  if zuUnrecht then (if nochVorhanden then .zurueckgeben else .anschaffungswertErsetzen) else .behalten

/-- § 31d Abs 4 Satz 2: Haftet der Erziehungsberechtigte? Einen Erziehungsberechtigten gibt es nur bei Minderjährigen.
    * @key 10008220/p31d/abs4/satz2 -/
def erziehungsberechtigterHaftet (minderjaehrig : Bool) : Folge → Wertung
  | .behalten => nein
  | .zurueckgeben => ofBool minderjaehrig
  | .anschaffungswertErsetzen => und (ofBool minderjaehrig) offen

/-! ### Schulerhalter und Strafe (§§ 31e, 31h) -/

/-- § 31e Satz 2: Muss der Schulerhalter ein angeschafftes Buch ersetzen?
    * @key 10008220/p31e/t1/satz2 -/
def schulerhalterErsetzt (ausgegeben zuUnrechtAusgegeben zurueckAnUnternehmen : Bool) : Bool :=
  if ausgegeben then zuUnrechtAusgegeben else !zurueckAnUnternehmen

/-- § 31e Satz 4: Darf auf diesen Ersatz verzichtet werden? Höchstens drei Prozent des Schulbuchbudgets der Schule und höchstens 100 Euro. Beträge in Cent je Schuljahr.
    * @key 10008220/p31e/t1/satz4 -/
def verzichtMoeglich (budgetCent ersatzCent : Nat) : Bool := decide (100 * ersatzCent ≤ 3 * budgetCent) && decide (ersatzCent ≤ 10000)

/-- Wie vorwerfbar es war. -/
inductive Verschulden where
  | leichtFahrlaessig | grobFahrlaessig | vorsatz
  deriving DecidableEq, Repr

/-- § 31h: Ist der Missbrauch oder das Fälschen eines Schulbuchbelegs strafbar? Bis zu 360 Euro.
    * @key 10008220/p31h/t1/satz1 -/
def belegMissbrauchStrafbar (v : Verschulden) (strengerStrafbar : Wertung) : Wertung :=
  und (ofBool (v != .leichtFahrlaessig)) (nicht strengerStrafbar)

/-- § 31h Satz 3: Ist die Verfolgung verjährt, wenn die Behörde erst an diesem Tag damit beginnt? Die Frist dauert zwei Jahre. `tatEnde`: Tag, an dem das strafbare Verhalten aufhörte (§ 31 VStG). Am letzten Tag ist die Verfolgung noch rechtzeitig.
    * @key 10008220/p31h/t1/satz3 -/
def verfolgungVerjaehrt (k : AVG.Fristen.Kalender) (tatEnde ersteVerfolgung : Datum) : Bool :=
  decide (AVG.Fristen.fristEndeMonate k tatEnde 24 < ersteVerfolgung.toTag)

/-! ### Sätze -/

/-- Gratis-Schulbücher gibt es an erfassten Schulen im Inland und bei häuslichem Unterricht. -/
theorem schulbuch_anspruch :
    (Unterricht.schule .oeffentlich true true .ordentlich).schulbuecherGratis = true ∧ (Unterricht.schule .oeffentlich false true .ordentlich).schulbuecherGratis = false ∧
    (Unterricht.schule .oeffentlich true false .ordentlich).schulbuecherGratis = false ∧ (Unterricht.haeuslich true).schulbuecherGratis = true ∧ (Unterricht.haeuslich false).schulbuecherGratis = false := by
  decide

/-- Befund: Eine Privatschule zählt schon, wenn sie das Öffentlichkeitsrecht erstmals beantragt hat. -/
theorem schulbuch_privatschule :
    [Rang.oeffentlich, .oeffentlichkeitsrecht, .erstmalsBeantragt, .wiederBeantragt, .geeignetAnerkannt, .schulartbezeichnungBewilligt, .sonstigePrivatschule].map
      (fun r => (Unterricht.schule r true true .ordentlich).schulbuecherGratis) = [true, true, true, true, true, true, false] := by
  decide

/-- Wer wegen fehlender Deutschkenntnisse außerordentlich geführt wird, bekommt die Bücher auch. -/
theorem schulbuch_ausserordentlich :
    [Schueler.ordentlich, .wegenSprache, .wegenPruefung, .berufsschuleOhnePflicht, .sonstAusserordentlich].map
      (fun s => (Unterricht.schule .oeffentlich true true s).schulbuecherGratis) = [true, true, true, true, false] := by
  decide

/-- Gratis ist nur, was die Schule bestimmt hat, und jedes Buch nur einmal. -/
theorem schulbuch_notwendig :
    [Mittel.geeignetErklaert, .religionsunterricht, .eigeneWahl 10000 1500, .eigeneWahl 10000 1501, .anderes].map (notwendig · true none) = [true, true, true, false, false] ∧
    notwendig .geeignetErklaert false none = false ∧ notwendig .geeignetErklaert true (some .vorhanden) = false := by
  decide

/-- Befund: Für ein verlorenes oder unbrauchbares Buch gibt es keinen Ersatz. -/
theorem schulbuch_kein_ersatz (m : Mittel) (bestimmt : Bool) (v : Verbleib) : notwendig m bestimmt (some v) = false := by simp [notwendig]

/-- Die Bücher gehören den Schülern, bis sie sie freiwillig zurückgeben. Zu Unrecht erhaltene sind zurückzugeben oder zu bezahlen. -/
theorem schulbuch_eigentum :
    eigentum false = .schueler ∧ eigentum true = .nichtMehrSchueler ∧ rueckgabe false true = .behalten ∧ rueckgabe false false = .behalten ∧ rueckgabe true true = .zurueckgeben ∧
    rueckgabe true false = .anschaffungswertErsetzen ∧ mitteilungBis 2027 = ⟨2027, 12, 31⟩ := by
  decide

/-- Eltern haften für die Rückgabe, wenn das Kind minderjährig ist. Ob sie auch für den Wert eines verlorenen Buches haften, ist offen. -/
theorem schulbuch_haftung :
    erziehungsberechtigterHaftet true (rueckgabe true true) = ja ∧ erziehungsberechtigterHaftet false (rueckgabe true true) = nein ∧ erziehungsberechtigterHaftet true (rueckgabe false true) = nein ∧
    erziehungsberechtigterHaftet true (rueckgabe true false) = offen ∧ erziehungsberechtigterHaftet false (rueckgabe true false) = nein := by
  decide

/-- Der Schulerhalter ersetzt falsch ausgegebene und liegen gebliebene Bücher. Auf kleine Beträge kann verzichtet werden. -/
theorem schulbuch_schulerhalter :
    schulerhalterErsetzt true false false = false ∧ schulerhalterErsetzt true true false = true ∧ schulerhalterErsetzt false false false = true ∧ schulerhalterErsetzt false false true = false ∧
    verzichtMoeglich 200000 6000 = true ∧ verzichtMoeglich 200000 6001 = false ∧ verzichtMoeglich 1000000 10000 = true ∧ verzichtMoeglich 1000000 10001 = false := by
  decide

/-- Strafbar sind grobe Fahrlässigkeit und Vorsatz, verjährt nach zwei Jahren. Fällt der letzte Tag auf einen Samstag, zählt der Montag. -/
theorem schulbuch_strafe :
    belegMissbrauchStrafbar .vorsatz .nein = .ja ∧ belegMissbrauchStrafbar .grobFahrlaessig .nein = .ja ∧ belegMissbrauchStrafbar .leichtFahrlaessig .nein = .nein ∧ belegMissbrauchStrafbar .vorsatz .ja = .nein ∧
    verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 5⟩ ⟨2026, 3, 5⟩ = false ∧ verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 5⟩ ⟨2026, 3, 6⟩ = true ∧
    verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = false ∧ verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 7⟩ ⟨2026, 3, 10⟩ = true := by
  decide +kernel

end AustrianLawLean.FLAG.Schulbuecher
