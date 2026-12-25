import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130
import AustrianLawLean.AUeG.Begriff

/-!
# Gewerbeordnung: Überlassung von Arbeitskräften (§ 135 GewO 1994)

Wann Mitarbeiter an andere Betriebe zu verleihen ein eigenes Gewerbe ist, wer es bekommt, und wann die Behörde es wieder entzieht.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 135 (`NOR40150264`) seit 1. Jänner 2014. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 135 GewO 1994:**
  * § 135 Abs 1: „Einer Gewerbeberechtigung bedarf die Zurverfügungstellung von Arbeitskräften zur Arbeitsleistung an Dritte (Überlassung von Arbeitskräften; § 94 Z 72).“
  * § 135 Abs 2 Satz 1: „Kein reglementiertes Gewerbe gemäß § 94 Z 72 ist“
  * § 135 Abs 2 Z 1: „die vorübergehende Überlassung von Arbeitskräften an Beschäftiger, welche die gleiche Erwerbstätigkeit wie der Überlasser ausüben, unter der Voraussetzung, dass der Charakter des Betriebes des Überlassers gewahrt bleibt, bis zur Höchstdauer von sechs Monaten im Kalenderjahr, wobei auch die Zeiten nacheinander folgender Überlassungen verschiedener Arbeitskräfte zusammenzuzählen sind;“
  * § 135 Abs 2 Z 2 Satz 1: „die Überlassung von Arbeitskräften durch Erzeuger, Verkäufer oder Vermieter von technischen Anlagen oder Maschinen, wenn“
  * § 135 Abs 2 Z 2 lit a: „zur Inbetriebnahme, Wartung oder Reparatur von technischen Anlagen oder Maschinen oder“
  * § 135 Abs 2 Z 2 lit b: „zur Einschulung von Arbeitnehmern des Beschäftigers die überlassenen Arbeitskräfte als Fachkräfte erforderlich sind und der Wert der Sachleistung überwiegt;“
  * § 135 Abs 2 Z 3 Satz 1: „die Überlassung von Arbeitskräften innerhalb einer Arbeitsgemeinschaft oder bei der betrieblichen Zusammenarbeit“
  * § 135 Abs 2 Z 3 lit a: „zur Erfüllung gemeinsam übernommener Aufträge oder“
  * § 135 Abs 2 Z 3 lit b: „zum Zwecke des Erfahrungsaustausches, der Forschung und Entwicklung, der Ausbildung, der Betriebsberatung oder der Überwachung oder“
  * § 135 Abs 2 Z 3 lit c: „in Form einer Kanzlei- oder Praxisgemeinschaft;“
  * § 135 Abs 2 Z 4: „die Überlassung von Arbeitskräften zwischen Konzernunternehmen innerhalb eines Konzerns im Sinne des § 15 des Aktiengesetzes 1965, BGBl. Nr. 98 und des § 115 des Gesetzes über Gesellschaften mit beschränkter Haftung, RGBl. Nr. 58/1906, sofern die Überlassung nicht zum Betriebszweck des überlassenden Unternehmens gehört;“
  * § 135 Abs 2 Z 5: „die Überlassung von Arbeitskräften bei der Entwicklungshilfe nach dem Entwicklungshilfegesetz, BGBl. Nr. 474/1974.“
  * § 135 Abs 3 Satz 1: „Für die Erteilung der Gewerbeberechtigung ist erforderlich“
  * § 135 Abs 3 Z 1: „bei natürlichen Personen die Staatsangehörigkeit einer EWR-Vertragspartei und ihr Wohnsitz in einem EWR-Vertragsstaat,“
  * § 135 Abs 3 Z 2 Satz 1: „bei juristischen Personen und eingetragenen Personengesellschaften“
  * § 135 Abs 3 Z 2 lit a: „ihr Sitz oder ihre Hauptniederlassung in einem EWR-Vertragsstaat und“
  * § 135 Abs 3 Z 2 lit b: „wenn die Überlassung von Arbeitskräften im Verhältnis zu den anderen wirtschaftlichen Betätigungen des betreffenden Rechtsträgers keine nur untergeordnete Bedeutung hat, die Staatsangehörigkeit einer EWR-Vertragspartei der Mitglieder der zur gesetzlichen Vertretung berufenen Organe oder der geschäftsführungs- und vertretungsbefugten Gesellschafter und deren Wohnsitz in einem EWR-Vertragsstaat.“
  * § 135 Abs 4 Satz 1: „Die für die Gewerbeausübung erforderliche Zuverlässigkeit ist insbesondere dann nicht gegeben, wenn das Verhalten des Gewerbeinhabers die Annahme rechtfertigt, dass das Gewerbe in einer den Schutz und die Rechte der Arbeitskräfte nicht gewährleistenden Art ausgeübt wird; dies ist insbesondere dann der Fall, wenn der Gewerbeinhaber“
  * § 135 Abs 4 Z 1: „gegen die Vorschriften des Arbeitskräfteüberlassungsgesetzes verstoßen hat oder“
  * § 135 Abs 4 Z 2: „Verpflichtungen eines Arbeitgebers, die sich aus dem Arbeitsrecht einschließlich des Arbeitnehmerschutzes oder des Sozialversicherungsrechtes ergeben, erheblich verletzt hat.“
  * § 135 Abs 5: „Die Gewerbeberechtigung für das Gewerbe der Überlassung von Arbeitskräften ist von der Behörde (§ 361 Abs. 1) zu entziehen, wenn die im Abs. 3 bezeichneten Voraussetzungen nicht mehr zur Gänze erfüllt werden oder die für die Gewerbeausübung erforderliche Zuverlässigkeit (Abs. 4) nicht mehr gegeben ist.“
  * § 135 Abs 6 Satz 1: „Die zuständige Landeskammer der gewerblichen Wirtschaft und die zuständige Kammer für Arbeiter und Angestellte sind berechtigt, die Entziehung der Gewerbeberechtigung für das Gewerbe der Überlassung von Arbeitskräften zu beantragen.“
  * § 135 Abs 6 Satz 2: „Vor der Erlassung eines Bescheides über einen solchen Antrag hat die Behörde die im ersten Satz genannten Stellen aufzufordern, innerhalb einer Frist von sechs Wochen Gutachten über das Vorliegen der Voraussetzungen für die Entziehung der Gewerbeberechtigung abzugeben; dies gilt nicht für jene Stelle, die den Antrag auf Entziehung der Gewerbeberechtigung gestellt hat.“
  * § 135 Abs 6 Satz 3: „Gegen einen Bescheid auf Grund eines solchen Antrages steht jeder der im ersten Satz genannten Stellen jeweils dann das Recht der Beschwerde zu, wenn die Entscheidung ihrem Antrag oder ihrem fristgerecht abgegebenen Gutachten widerspricht oder wenn sie nicht gehört worden ist.“
  * § 135 Abs 7: „Die Abs. 5 und 6 gelten sinngemäß für Verfahren betreffend den Widerruf nach § 91 Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 135‘ 10 Treffer, mit den Suchworten ‚Überlassung Werkvertrag‘ 0; VwGH ‚AÜG § 4‘ 209 (10 gelesen).

* **VwGH Ro 2021/04/0019** (7. Februar 2022, Volltext gelesen, § 135 Abs 6): ECLI:AT:VWGH:2022:RO2021040019.J02 »§ 135 Abs. 6 GewO 1994 sieht nur das Recht der Beschwerde gegen einen Bescheid ausdrücklich vor. Der Kammer für Arbeiter und Angestellte für Wien ist somit keine Revisionslegitimation gemäß Art. 133 Abs. 8 B-VG eingeräumt.«
* **VwGH Ra 2017/09/0005** (24. Juni 2021, Rechtssatz zu grenzüberschreitenden Fällen): ECLI:AT:VWGH:2021:RA2017090005.L04 »es einer Gesamtbeurteilung aller für die Abgrenzung zwischen Werkvertrag und Arbeitskräfteüberlassung maßgebenden Umstände bedarf«. Deshalb ist der grenzüberschreitende Fall `offen`.
* **OGH RS0129695** (wie in `AUeG/Begriff`): für den Inlandsfall genügt ein Merkmal des § 4 Abs 2 AÜG.

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 135 Abs 2 Z 5 nennt die Überlassung von Arbeitskräften bei der Entwicklungshilfe nach dem Entwicklungshilfegesetz. Dieses Gesetz ist seit dem EZA-Gesetz (BGBl. I Nr. 49/2002) außer Kraft. Der Verweis geht ins Leere; die Fehlerseite beschreibt das.

## Befunde

* **Wer Mitarbeiter über mehr als sechs Monate im Jahr an Betriebe derselben Branche verleiht, braucht das Gewerbe (`hoechstdauer_135`).** Bei mehreren Zeiträumen, die keine ganzen Kalendermonate sind, ist zwischen 180 und 186 Tagen offen, ob die Grenze eingehalten ist.
* **Die Kammer für Arbeiter und Angestellte darf gegen Bescheide Beschwerde erheben, aber nicht vor den Verwaltungsgerichtshof weiterziehen (`kammern`).**
* **Ob ein Werkvertrag in Wahrheit Überlassung ist, entscheidet bei grenzüberschreitenden Fällen die Gesamtbetrachtung.**

## Annahmen

* Die Bedingungen der Z 2 (‚erforderlich‘ und ‚Wert der Sachleistung überwiegt‘) gelten nach dem Satzbau für lit a und lit b.
* Die Sechs-Monats-Grenze wird bei einem Zeitraum und bei ganzen Kalendermonaten genau nach Monaten gerechnet. Sonst zählen Tage: Sechs Kalendermonate haben zwischen 179 und 186 Tage.

## Nicht modelliert

Keine Stelle dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 135 GewO | `sommerverleih`, `hoechstdauer_135`, `weitere_ausnahmen`, `staatsangehoerigkeit_135`, `zuverlaessigkeit_und_entzug`, `kammern`

namespace AustrianLawLean.GewO.Arbeitskraefte135

open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AUeG.Begriff (Einsatz Werkvertrag beurteilung istUeberlassung)
open AustrianLawLean.GewO.Sicherheitspersonal130 (Berechtigung ausW)

/-- Beginn der gelesenen Fassung des § 135. -/
def fassung135 : Datum := ⟨2014, 1, 1⟩

/-! ## Abs 1: Begriff -/

/-- **§ 135 Abs 1:** Wer Arbeitskräfte Dritten zur Arbeitsleistung zur Verfügung stellt, braucht die Gewerbeberechtigung (§ 94 Z 72), außer Abs 2 sagt etwas anderes. Der Begriff
    der Überlassung ist der des `AUeG/Begriff` (§ 3 AÜG). Ohne Überlassung folgt aus diesem Satz nichts.
    * @key 10007517/p135/abs1 -/
def ueberlassungBrauchtGewerbe (tag : Datum) (e : AUeG.Begriff.Einsatz) : Option Berechtigung :=
  seit fassung135 tag (if AUeG.Begriff.istUeberlassung e then .brauchtGewerbe else .ausDieserStelleNicht)

/-- **§ 135 Abs 1 mit § 4 AÜG:** Arbeit im Betrieb des Werkbestellers auf Grund eines ‚Werkvertrags‘. Trifft eines der Merkmale des § 4 Abs 2 AÜG zu, ist es im Inland Überlassung
    (OGH RS0129695). Bei grenzüberschreitenden Sachverhalten verlangt der VwGH eine Gesamtbeurteilung (Ra 2017/09/0005): dann `offen`. Trifft keines zu, ist es kein Freispruch
    (§ 4 Abs 1 AÜG, wahrer wirtschaftlicher Gehalt): `offen`.
    * @key 10007517/p135/abs1 -/
def werkvertragIstUeberlassung (tag : Datum) (w : AUeG.Begriff.Werkvertrag) (grenzueberschreitend : Bool) : Option Wertung :=
  seit fassung135 tag (
    if grenzueberschreitend then .offen
    else match AUeG.Begriff.beurteilung w with
      | .ueberlassung _ => .ja
      | .keinIndiz => .offen)

/-! ## Abs 2: kein reglementiertes Gewerbe -/

/-- Ein Überlassungszeitraum (erster und letzter Tag). -/
structure Zeitraum where
  von : Datum
  bis : Datum
  deriving DecidableEq, Repr

/-- Die Tage eines Zeitraums im Kalenderjahr `jahr`. -/
def tageImJahr (jahr : Nat) (z : Zeitraum) : Nat :=
  let a := max z.von.toTag (Datum.mk jahr 1 1).toTag
  let b := min z.bis.toTag (Datum.mk jahr 12 31).toTag
  if a ≤ b then b - a + 1 else 0

/-- Ob sich zwei Zeiträume überschneiden. -/
def ueberschneidet (z w : Zeitraum) : Bool := Datum.le z.von w.bis && Datum.le w.von z.bis

def paarweiseUeberschneidet : List Zeitraum → Bool
  | [] => false
  | z :: rest => rest.any (ueberschneidet z) || paarweiseUeberschneidet rest

/-- Der Zeitraum, soweit er im Kalenderjahr `jahr` liegt; `none`, wenn kein Tag darin liegt. -/
def imJahrBeschnitten (jahr : Nat) (z : Zeitraum) : Option Zeitraum :=
  let a : Datum := if Datum.lt z.von ⟨jahr, 1, 1⟩ then ⟨jahr, 1, 1⟩ else z.von
  let b : Datum := if Datum.lt ⟨jahr, 12, 31⟩ z.bis then ⟨jahr, 12, 31⟩ else z.bis
  if Datum.lt b a then none else some ⟨a, b⟩

/-- Besteht der Zeitraum aus ganzen Kalendermonaten? -/
def ganzeMonate (z : Zeitraum) : Bool := z.von.tag == 1 && (z.bis.plusTage 1).tag == 1

/-- Anzahl der Kalendermonate eines im Jahr beschnittenen Zeitraums aus ganzen Monaten. -/
def monate (z : Zeitraum) : Nat := z.bis.monat - z.von.monat + 1

/-- **§ 135 Abs 2 Z 1, Höchstdauer:** Bleiben die Zeiten im Kalenderjahr bei höchstens sechs Monaten (nacheinander folgende Überlassungen verschiedener Kräfte werden zusammengezählt)?
    Zeiten außerhalb des Jahres zählen nicht. Ein einzelner Zeitraum wird nach Monaten gerechnet: höchstens bis zum Tag vor dem sechsten Monatstag. Mehrere Zeiträume aus ganzen
    Kalendermonaten ohne Überschneidung werden nach Monaten gezählt. Sonst zählen Tage: Sechs Kalendermonate haben 179 bis 186 Tage, also bis 179 Tage sicher `ja` (auch bei
    Überschneidung), über 186 Tage ohne Überschneidung sicher `nein`, dazwischen und bei Überschneidung `offen`.
    * @key 10007517/p135/abs2/z1 -/
def hoechstdauerGewahrt (jahr : Nat) (zeitraeume : List Zeitraum) : Wertung :=
  match zeitraeume.filterMap (imJahrBeschnitten jahr) with
  | [] => .ja
  | [z] => .ofBool (Datum.lt z.bis (z.von.plusMonate 6))
  | zs =>
    if zs.all ganzeMonate && !paarweiseUeberschneidet zs then .ofBool (decide ((zs.map monate).sum ≤ 6))
    else
      let summe := (zs.map (tageImJahr jahr)).sum
      if summe ≤ 179 then .ja else if 186 < summe && !paarweiseUeberschneidet zs then .nein else .offen

/-- Die Umstände der Überlassung zwischen Betrieben mit gleicher Erwerbstätigkeit. -/
structure GleicheTaetigkeit where
  gleicheErwerbstaetigkeit : Wertung
  voruebergehend : Wertung
  charakterDesBetriebsGewahrt : Wertung
  jahr : Nat
  zeitraeume : List Zeitraum
  deriving DecidableEq, Repr

/-- **§ 135 Abs 2 Z 1:** vorübergehend, an Beschäftiger mit gleicher Erwerbstätigkeit, Charakter des Betriebes gewahrt, höchstens sechs Monate im Kalenderjahr. `ja`: die Ausnahme greift.
    * @key 10007517/p135/abs2/z1 -/
def ausnahmeZ1 (g : GleicheTaetigkeit) : Wertung :=
  Wertung.und g.gleicheErwerbstaetigkeit (Wertung.und g.voruebergehend (Wertung.und g.charakterDesBetriebsGewahrt (hoechstdauerGewahrt g.jahr g.zeitraeume)))

/-- Der Zweck einer Überlassung durch Hersteller, Händler oder Vermieter von Maschinen. -/
inductive Maschinenzweck where
  | inbetriebnahmeWartungReparatur
  | einschulung
  | andere
  deriving DecidableEq, Repr

/-- **§ 135 Abs 2 Z 2:** Überlassung durch Erzeuger, Verkäufer oder Vermieter technischer Anlagen. Lit a hat für sich kein Prädikat; ‚die überlassenen Arbeitskräfte als Fachkräfte
    erforderlich sind und der Wert der Sachleistung überwiegt‘ gehört darum nach dem Satzbau zu lit a und lit b.
    * @key 10007517/p135/abs2/z2/satz1
    * @key 10007517/p135/abs2/z2/lita
    * @key 10007517/p135/abs2/z2/litb -/
def ausnahmeZ2 (erzeugerVerkaeuferVermieter : Bool) (z : Maschinenzweck) (fachkraefteErforderlich sachleistungUeberwiegt : Wertung) : Wertung :=
  if !erzeugerVerkaeuferVermieter || decide (z = .andere) then .nein
  else Wertung.und fachkraefteErforderlich sachleistungUeberwiegt

/-- Die Zusammenarbeit nach Z 3. -/
inductive Zusammenarbeit where
  | arbeitsgemeinschaft
  | betrieblicheZusammenarbeit
  | keine
  deriving DecidableEq, Repr

/-- Der Zweck oder die Form der Zusammenarbeit. -/
inductive Zusammenarbeitszweck where
  | gemeinsameAuftraege
  | erfahrungsaustauschForschungAusbildungBeratungUeberwachung
  | kanzleiOderPraxisgemeinschaft
  | andere
  deriving DecidableEq, Repr

/-- **§ 135 Abs 2 Z 3:** innerhalb einer Arbeitsgemeinschaft oder bei betrieblicher Zusammenarbeit zu den Zwecken der lit a bis c.
    * @key 10007517/p135/abs2/z3/satz1
    * @key 10007517/p135/abs2/z3/lita
    * @key 10007517/p135/abs2/z3/litb
    * @key 10007517/p135/abs2/z3/litc -/
def ausnahmeZ3 (a : Zusammenarbeit) (z : Zusammenarbeitszweck) : Bool := decide (a ≠ .keine) && decide (z ≠ .andere)

/-- **§ 135 Abs 2 Z 4:** zwischen Konzernunternehmen (§ 15 AktG, § 115 GmbHG), sofern die Überlassung nicht zum Betriebszweck des Überlassers gehört.
    * @key 10007517/p135/abs2/z4 -/
def ausnahmeZ4 (konzern betriebszweckUeberlassung : Wertung) : Wertung :=
  Wertung.und konzern (Wertung.nicht betriebszweckUeberlassung)

/-- **§ 135 Abs 2 Z 5:** Entwicklungshilfe nach dem Entwicklungshilfegesetz, BGBl. Nr. 474/1974. Dieses Gesetz ist außer Kraft (§ 27 Abs 1 EZA-G, BGBl. I Nr. 49/2002); für Entwicklungs-
    zusammenarbeit nach dem heutigen Gesetz bleibt darum offen, ob die Ausnahme greift, sonst greift sie nicht.
    * @key 10007517/p135/abs2/z5 -/
def ausnahmeZ5 (entwicklungszusammenarbeit : Bool) : Wertung := if entwicklungszusammenarbeit then .offen else .nein

/-- Die vorgebrachten Ausnahmen. `none` je Feld: nicht behauptet. -/
structure Ausnahmen135 where
  z1 : Option GleicheTaetigkeit
  z2 : Option (Bool × Maschinenzweck × Wertung × Wertung)
  z3 : Option (Zusammenarbeit × Zusammenarbeitszweck)
  z4 : Option (Wertung × Wertung)
  z5 : Bool
  deriving DecidableEq, Repr

/-- **§ 135 Abs 2:** Greift eine der Ausnahmen Z 1 bis 5? -/
def ausnahmeGreift (a : Ausnahmen135) : Wertung :=
  Wertung.oder (match a.z1 with | some g => ausnahmeZ1 g | none => .nein)
    (Wertung.oder (match a.z2 with | some (h, z, f, s) => ausnahmeZ2 h z f s | none => .nein)
      (Wertung.oder (match a.z3 with | some (x, z) => .ofBool (ausnahmeZ3 x z) | none => .nein)
        (Wertung.oder (match a.z4 with | some (k, b) => ausnahmeZ4 k b | none => .nein) (ausnahmeZ5 a.z5))))

/-- **§ 135 Abs 1 und 2:** Braucht die Überlassung das reglementierte Gewerbe? Greift eine Ausnahme, ist es kein reglementiertes Gewerbe (ob sonst eine Berechtigung nötig ist, sagt Abs 2 nicht).
    * @key 10007517/p135/abs2/satz1 -/
def arbeitskraefteUeberlassung (tag : Datum) (e : AUeG.Begriff.Einsatz) (a : Ausnahmen135) : Option Berechtigung :=
  seit fassung135 tag (
    if !AUeG.Begriff.istUeberlassung e then .ausDieserStelleNicht
    else match ausnahmeGreift a with
      | .ja => .keinReglementiertes
      | .nein => .brauchtGewerbe
      | .offen => .offen)

/-! ## Abs 3: Staatsangehörigkeit und Wohnsitz -/

/-- Die Staatsangehörigkeit oder der aufenthaltsrechtliche Stand. -/
inductive Herkunft135 where
  | ewr
  | schweiz
  | drittstaatDaueraufenthalt
  | drittstaat
  deriving DecidableEq, Repr

/-- Wo jemand wohnt oder seinen Sitz hat. -/
inductive Wohnort135 where
  | ewr
  | schweiz
  | drittstaat
  deriving DecidableEq, Repr

/-- Ein Mensch, auf den Abs 3 sieht. -/
structure Mensch135 where
  herkunft : Herkunft135
  wohnsitz : Wohnort135
  deriving DecidableEq, Repr

/-- Die Voraussetzung für einen Menschen: EWR-Staatsangehörigkeit und EWR-Wohnsitz. Für die Schweiz und Drittstaatsangehörige mit Daueraufenthalt ist offen, ob Unionsrecht oder
    § 14 (Paket 1) sie gleichstellt. -/
def mensch135 (m : Mensch135) : Wertung :=
  match m.herkunft, m.wohnsitz with
  | .ewr, .ewr => .ja
  | .drittstaat, _ => .nein
  | _, .drittstaat => .nein
  | _, _ => .offen

/-- Der Antragsteller. -/
inductive Antragsteller135 where
  | natuerlichePerson (m : Mensch135)
  /-- Juristische Person oder eingetragene Personengesellschaft. -/
  | rechtstraeger (sitz : Wohnort135) (ueberlassungNichtNurUntergeordnet : Wertung) (organe : List Mensch135)
  deriving DecidableEq, Repr

/-- Alle Wertungen verbunden (leere Liste: nichts zu beanstanden). -/
def alle (l : List Wertung) : Wertung := l.foldr Wertung.und .ja

/-- **§ 135 Abs 3:** Die Voraussetzungen der Gewerbeberechtigung. Bei Gesellschaften: Sitz oder Hauptniederlassung im EWR; die Staatsangehörigkeit und der Wohnsitz der
    Organmitglieder oder Gesellschafter nur, wenn die Überlassung nicht nur untergeordnete Bedeutung hat.
    * @key 10007517/p135/abs3/satz1
    * @key 10007517/p135/abs3/z1
    * @key 10007517/p135/abs3/z2/satz1
    * @key 10007517/p135/abs3/z2/lita
    * @key 10007517/p135/abs3/z2/litb -/
def voraussetzungen135 (tag : Datum) (a : Antragsteller135) : Option Wertung :=
  seit fassung135 tag (
    match a with
    | .natuerlichePerson m => mensch135 m
    | .rechtstraeger sitz nichtUntergeordnet organe =>
      let sitzOk : Wertung := match sitz with | .ewr => .ja | .schweiz => .offen | .drittstaat => .nein
      Wertung.und sitzOk (Wertung.oder (Wertung.nicht nichtUntergeordnet) (alle (organe.map mensch135))))

/-! ## Abs 4 bis 7: Zuverlässigkeit und Entziehung -/

/-- Die Zuverlässigkeit nach Abs 4. -/
inductive Zuverlaessigkeit135 where
  | nichtGegeben
  /-- Nicht nach diesem Absatz; die übrigen Gründe (§ 87, Paket 4) bleiben. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 135 Abs 4:** Nicht zuverlässig ist, wer die Annahme rechtfertigt, das Gewerbe werde ohne Schutz der Arbeitskräfte ausgeübt, insbesondere bei Verstoß gegen das AÜG oder
    erheblicher Verletzung der Arbeitgeberpflichten. Weil es ‚insbesondere‘ heißt, bleibt es sonst offen.
    * @key 10007517/p135/abs4/satz1
    * @key 10007517/p135/abs4/z1
    * @key 10007517/p135/abs4/z2 -/
def zuverlaessigkeit135 (tag : Datum) (annahmeSchutzNichtGewaehrleistet : Wertung) (verstossGegenAUeG : Bool) (arbeitgeberpflichtenErheblichVerletzt : Wertung) :
    Option Zuverlaessigkeit135 :=
  seit fassung135 tag (
    match Wertung.oder annahmeSchutzNichtGewaehrleistet (Wertung.oder (.ofBool verstossGegenAUeG) arbeitgeberpflichtenErheblichVerletzt) with
    | .ja => .nichtGegeben
    | _ => .offen)

/-- **§ 135 Abs 5 und 7:** Zu entziehen (oder, nach Abs 7 sinngemäß, die Bestellung des Geschäftsführers nach § 91 Abs 1 zu widerrufen), wenn die Voraussetzungen des Abs 3 nicht mehr zur Gänze erfüllt sind oder die Zuverlässigkeit nicht mehr gegeben ist.
    * @key 10007517/p135/abs5
    * @key 10007517/p135/abs7 -/
def entziehungPflicht (tag : Datum) (abs3Erfuellt : Wertung) (zuverlaessigkeit : Zuverlaessigkeit135) : Option Wertung :=
  seit fassung135 tag (
    match zuverlaessigkeit with
    | .nichtGegeben => .ja
    | .offen => if abs3Erfuellt = .nein then .ja else .offen)

/-- Die Kammern mit Antragsrecht. -/
inductive Kammer135 where
  | wirtschaftskammerLand
  | arbeiterkammer
  | andere
  deriving DecidableEq, Repr

/-- **§ 135 Abs 6 Satz 1 und Abs 7:** Antragsrecht auf Entziehung.
    * @key 10007517/p135/abs6/satz1 -/
def antragsrecht (tag : Datum) (k : Kammer135) : Option Bool :=
  seit fassung135 tag (decide (k ≠ .andere))

/-- **§ 135 Abs 6 Satz 2:** Vor dem Bescheid über einen Antrag sind die Kammern zur Stellungnahme binnen sechs Wochen aufzufordern, nicht aber die antragstellende.
    * @key 10007517/p135/abs6/satz2 -/
def gutachtenEinzuholen (tag : Datum) (k antragsteller : Kammer135) : Option Bool :=
  seit fassung135 tag (decide (k ≠ .andere) && decide (antragsteller ≠ .andere) && decide (k ≠ antragsteller))

/-- **§ 135 Abs 6 Satz 2:** Ist das Gutachten fristgerecht? Sechs Wochen ab der Aufforderung; eine Frist im Verwaltungsverfahren, ein freier letzter Tag verschiebt sie (§ 33 Abs 2 AVG).
    * @key 10007517/p135/abs6/satz2 -/
def gutachtenFristgerecht (tag aufforderung abgabe : Datum) : Option Bool :=
  seit fassung135 tag (Datum.le abgabe (fristendeAvg33 (aufforderung.plusTage 42)))

/-- **§ 135 Abs 6 Satz 3:** Beschwerderecht einer Kammer gegen den Bescheid auf Grund eines Antrags einer der beiden Kammern: wenn er ihrem Antrag oder ihrem fristgerechten
    Gutachten widerspricht oder sie nicht gehört wurde. Für andere Stellen und für Bescheide ohne solchen Antrag regelt der Satz nichts.
    * @key 10007517/p135/abs6/satz3 -/
def beschwerderecht (tag : Datum) (k : Kammer135) (bescheidAufAntrag widersprichtEigenemAntrag widersprichtFristgerechtemGutachten nichtGehoert : Bool) : Option (Aussage Bool) :=
  seit fassung135 tag (
    if !bescheidAufAntrag || decide (k = .andere) then .nichtGeregelt
    else .gilt (widersprichtEigenemAntrag || widersprichtFristgerechtemGutachten || nichtGehoert))

/-- Ob auch eine Revision an den VwGH offensteht. Für die Arbeiterkammer verneint VwGH Ro 2021/04/0019; zur Wirtschaftskammer liegt nichts Gelesenes vor. -/
def revisionsrecht (tag : Datum) (k : Kammer135) : Option Wertung :=
  seit fassung135 tag (match k with | .arbeiterkammer => .nein | .wirtschaftskammerLand => .offen | .andere => .offen)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

def arbeiter : AUeG.Begriff.Einsatz := ⟨{ arbeitsverhaeltnis := true }, true, true⟩

def keine : Ausnahmen135 := ⟨none, none, none, none, false⟩

/-- Zwei Sommermonate an eine Partnerfirma derselben Branche, Charakter gewahrt: kein reglementiertes Gewerbe; bei mehr als sechs Monaten schon. -/
theorem sommerverleih :
    arbeitskraefteUeberlassung tag0 arbeiter keine = some .brauchtGewerbe ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z1 := some ⟨.ja, .ja, .ja, 2027, [⟨⟨2027, 7, 1⟩, ⟨2027, 8, 31⟩⟩]⟩ } = some .keinReglementiertes ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z1 := some ⟨.ja, .ja, .ja, 2027, [⟨⟨2027, 1, 1⟩, ⟨2027, 6, 30⟩⟩]⟩ } = some .keinReglementiertes ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z1 := some ⟨.ja, .ja, .ja, 2027, [⟨⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩⟩]⟩ } = some .brauchtGewerbe ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z1 := some ⟨.nein, .ja, .ja, 2027, []⟩ } = some .brauchtGewerbe ∧
    ueberlassungBrauchtGewerbe tag0 { arbeiter with anDrittenZurVerfuegung := false } = some .ausDieserStelleNicht := by decide +kernel

/-- Ganze Monate genau; sonst 179 Tage gewahrt, 187 überschritten, dazwischen offen; nur die Tage des Kalenderjahres zählen. -/
theorem hoechstdauer_135 :
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 6, 30⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 7, 2⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 7, 4⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 6, 28⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 6, 29⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 7, 5⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 7, 6⟩⟩] = .nein ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 4, 30⟩⟩, ⟨⟨2027, 2, 1⟩, ⟨2027, 6, 30⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2026, 1, 1⟩, ⟨2027, 3, 31⟩⟩] = .ja ∧ hoechstdauerGewahrt 2027 [⟨⟨2028, 1, 1⟩, ⟨2028, 12, 31⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [] = .ja := by decide +kernel

theorem weitere_ausnahmen :
    ausnahmeZ2 true .inbetriebnahmeWartungReparatur .ja .ja = .ja ∧ ausnahmeZ2 true .inbetriebnahmeWartungReparatur .ja .nein = .nein ∧
    ausnahmeZ2 true .einschulung .ja .ja = .ja ∧ ausnahmeZ2 false .einschulung .ja .ja = .nein ∧ ausnahmeZ2 true .andere .ja .ja = .nein ∧
    ausnahmeZ3 .arbeitsgemeinschaft .gemeinsameAuftraege = true ∧
    ausnahmeZ3 .betrieblicheZusammenarbeit .erfahrungsaustauschForschungAusbildungBeratungUeberwachung = true ∧
    ausnahmeZ3 .betrieblicheZusammenarbeit .kanzleiOderPraxisgemeinschaft = true ∧ ausnahmeZ3 .keine .gemeinsameAuftraege = false ∧
    ausnahmeZ3 .arbeitsgemeinschaft .andere = false ∧ ausnahmeZ4 .ja .nein = .ja ∧ ausnahmeZ4 .ja .ja = .nein ∧ ausnahmeZ4 .nein .nein = .nein ∧
    ausnahmeZ5 true = .offen ∧ ausnahmeZ5 false = .nein ∧
    werkvertragIstUeberlassung tag0 ⟨false, true, false, true⟩ false = some .ja ∧
    werkvertragIstUeberlassung tag0 ⟨false, true, false, true⟩ true = some .offen ∧
    werkvertragIstUeberlassung tag0 ⟨true, true, false, true⟩ false = some .offen := by decide

theorem staatsangehoerigkeit_135 :
    voraussetzungen135 tag0 (.natuerlichePerson ⟨.ewr, .ewr⟩) = some .ja ∧ voraussetzungen135 tag0 (.natuerlichePerson ⟨.drittstaat, .ewr⟩) = some .nein ∧
    voraussetzungen135 tag0 (.natuerlichePerson ⟨.ewr, .drittstaat⟩) = some .nein ∧ voraussetzungen135 tag0 (.natuerlichePerson ⟨.schweiz, .schweiz⟩) = some .offen ∧
    voraussetzungen135 tag0 (.natuerlichePerson ⟨.drittstaatDaueraufenthalt, .ewr⟩) = some .offen ∧
    voraussetzungen135 tag0 (.rechtstraeger .ewr .ja [⟨.ewr, .ewr⟩, ⟨.drittstaat, .ewr⟩]) = some .nein ∧
    voraussetzungen135 tag0 (.rechtstraeger .ewr .nein [⟨.drittstaat, .ewr⟩]) = some .ja ∧
    voraussetzungen135 tag0 (.rechtstraeger .drittstaat .nein []) = some .nein ∧
    voraussetzungen135 tag0 (.rechtstraeger .schweiz .nein []) = some .offen := by decide

theorem zuverlaessigkeit_und_entzug :
    zuverlaessigkeit135 tag0 .nein true .nein = some .nichtGegeben ∧ zuverlaessigkeit135 tag0 .nein false .ja = some .nichtGegeben ∧
    zuverlaessigkeit135 tag0 .ja false .nein = some .nichtGegeben ∧ zuverlaessigkeit135 tag0 .nein false .nein = some .offen ∧
    entziehungPflicht tag0 .nein .offen = some .ja ∧ entziehungPflicht tag0 .ja .nichtGegeben = some .ja ∧
    entziehungPflicht tag0 .ja .offen = some .offen := by decide

/-- Aufforderung am 1. März 2027: sechs Wochen später ist Montag, 12. April; am 13. April zu spät. -/
theorem kammern :
    antragsrecht tag0 .arbeiterkammer = some true ∧ antragsrecht tag0 .andere = some false ∧
    gutachtenEinzuholen tag0 .arbeiterkammer .wirtschaftskammerLand = some true ∧
    gutachtenEinzuholen tag0 .wirtschaftskammerLand .wirtschaftskammerLand = some false ∧
    gutachtenFristgerecht tag0 ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some true ∧ gutachtenFristgerecht tag0 ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some false ∧
    beschwerderecht tag0 .arbeiterkammer true false true false = some (.gilt true) ∧ beschwerderecht tag0 .arbeiterkammer true false false false = some (.gilt false) ∧
    beschwerderecht tag0 .arbeiterkammer true true false false = some (.gilt true) ∧
    beschwerderecht tag0 .wirtschaftskammerLand true false false true = some (.gilt true) ∧
    beschwerderecht tag0 .andere true true true true = some .nichtGeregelt ∧ beschwerderecht tag0 .arbeiterkammer false true true true = some .nichtGeregelt ∧
    revisionsrecht tag0 .arbeiterkammer = some .nein ∧ revisionsrecht tag0 .wirtschaftskammerLand = some .offen := by decide +kernel

theorem fassungsgrenzen_135 :
    antragsrecht ⟨2013, 12, 31⟩ .arbeiterkammer = none ∧ (antragsrecht ⟨2014, 1, 1⟩ .arbeiterkammer).isSome = true := by decide

/-- Grenzwerte um 181 bis 185 Tage, Jahreswechsel, ein Tag, gemeinsamer Tag. -/
theorem hoechstdauer_raender :
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 7, 1⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 7, 3⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 15⟩, ⟨2027, 7, 14⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 6, 16⟩, ⟨2027, 12, 15⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2026, 10, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 10, 2⟩, ⟨2028, 3, 1⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2026, 10, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 10, 1⟩, ⟨2028, 3, 1⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2027, 8, 1⟩, ⟨2027, 8, 1⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2028, 1, 1⟩, ⟨2028, 2, 1⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 4, 10⟩⟩, ⟨⟨2027, 4, 10⟩, ⟨2027, 7, 19⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 4, 10⟩, ⟨2027, 7, 19⟩⟩, ⟨⟨2027, 1, 1⟩, ⟨2027, 4, 10⟩⟩] = .offen := by decide +kernel

/-- Sechs ganze Monate mit 186 oder 179 Tagen sind gewahrt, sieben nicht; zwei Tage mehr als 179 sind offen; ein Zeitraum ohne Tag im Jahr ändert nichts. -/
theorem ganze_monate_135 :
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 1, 31⟩⟩, ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 5, 1⟩, ⟨2027, 5, 31⟩⟩, ⟨⟨2027, 7, 1⟩, ⟨2027, 7, 31⟩⟩,
      ⟨⟨2027, 8, 1⟩, ⟨2027, 8, 31⟩⟩, ⟨⟨2027, 10, 1⟩, ⟨2027, 10, 31⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 2, 28⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 4, 30⟩⟩, ⟨⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2027, 9, 1⟩, ⟨2027, 9, 30⟩⟩,
      ⟨⟨2027, 11, 1⟩, ⟨2027, 11, 30⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 2, 28⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 4, 30⟩⟩, ⟨⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2027, 9, 1⟩, ⟨2027, 9, 30⟩⟩,
      ⟨⟨2027, 11, 1⟩, ⟨2027, 11, 30⟩⟩, ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 2⟩⟩] = .offen ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 4, 30⟩⟩, ⟨⟨2027, 6, 1⟩, ⟨2027, 8, 31⟩⟩] = .nein ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩⟩, ⟨⟨2028, 1, 1⟩, ⟨2028, 2, 1⟩⟩] = .nein ∧
    hoechstdauerGewahrt 2027 [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 3, 1⟩, ⟨2027, 6, 30⟩⟩] = .offen := by decide +kernel

/-- Ein einzelner Zeitraum zählt nur innerhalb des Kalenderjahres. -/
theorem zeitraum_ueber_die_jahresgrenze :
    hoechstdauerGewahrt 2027 [⟨⟨2027, 7, 2⟩, ⟨2028, 3, 1⟩⟩] = .ja ∧
    hoechstdauerGewahrt 2027 [⟨⟨2026, 12, 31⟩, ⟨2027, 7, 1⟩⟩] = .nein := by decide +kernel

/-- Jede Ausnahme greift für sich allein. -/
theorem jede_ausnahme_allein :
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z2 := some (true, .einschulung, .ja, .ja) } = some .keinReglementiertes ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z3 := some (.arbeitsgemeinschaft, .gemeinsameAuftraege) } = some .keinReglementiertes ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z4 := some (.ja, .nein) } = some .keinReglementiertes ∧
    arbeitskraefteUeberlassung tag0 arbeiter { keine with z5 := true } = some .offen ∧
    voraussetzungen135 tag0 (.rechtstraeger .ewr .ja [⟨.ewr, .ewr⟩]) = some .ja ∧
    gutachtenFristgerecht tag0 ⟨2027, 3, 2⟩ ⟨2027, 4, 13⟩ = some true ∧
    revisionsrecht tag0 .andere = some .offen := by decide +kernel

end AustrianLawLean.GewO.Arbeitskraefte135
