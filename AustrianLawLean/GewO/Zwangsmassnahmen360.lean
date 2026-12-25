import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Wann die Behörde einen Betrieb schließen oder Maschinen stilllegen darf (§ 360 GewO 1994)

Bei Verdacht, dass jemand ohne die nötige Gewerbeberechtigung oder Anlagengenehmigung arbeitet, fordert die Behörde zuerst auf, den rechtmäßigen Zustand herzustellen (‚Verfahrensanordnung‘), und erst wenn
das nicht geschieht, verfügt sie mit Bescheid Maßnahmen. In dringenden Fällen darf oder muss sie sofort handeln, muss aber binnen eines Monats einen schriftlichen Bescheid nachholen. Solche Maßnahmen gelten
höchstens ein Jahr. § 360 Abs 4 gilt auch für gefährliche Tätigkeiten und unzumutbare Belästigungen.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 360 (`NOR40273281`), seit 24. Dezember 2025 (BGBl. I Nr. 89/2025; § 382 Abs 120 nennt § 360 Abs 4). Für den Verweis im Gastgarten wird § 76a (`NOR40263413`) zitiert. Die
Vorfassung (`NOR40150298`) wurde verglichen: Neu ist allein der letzte Satz des Abs 4 (IPPC-Anlagen und Umwelt); der Ausschluss der Anlage-3-Anlagen in Abs 1a stand schon vorher dort. Vor dem 24. Dezember 2025
gibt das Modul keine Antwort.

Zitate:
* **§ 360 GewO 1994:**
  * § 360 Abs 1 Satz 1: „Besteht der Verdacht einer Übertretung gemäß § 366 Abs. 1 Z 1, 2 oder 3, so hat die Behörde unabhängig von der Einleitung eines Strafverfahrens den Gewerbeausübenden bzw. den Anlageninhaber mit Verfahrensanordnung zur Herstellung des der Rechtsordnung entsprechenden Zustandes innerhalb einer angemessenen, von der Behörde zu bestimmenden Frist aufzufordern; eine solche Aufforderung hat auch dann zu ergehen, wenn der Verdacht einer Übertretung gemäß § 367 Z 25 besteht und nicht bereits ein einschlägiges Verfahren gemäß § 79c oder § 82 Abs. 3 anhängig ist.“
  * § 360 Abs 1 Satz 2: „Kommt der Gewerbeausübende bzw. der Anlageninhaber dieser Aufforderung innerhalb der gesetzten Frist nicht nach, so hat die Behörde mit Bescheid die zur Herstellung des der Rechtsordnung entsprechenden Zustandes jeweils notwendigen Maßnahmen, wie die Stillegung von Maschinen oder die Schließung von Teilen des Betriebes oder die Schließung des gesamten Betriebes zu verfügen.“
  * § 360 Abs 1a Satz 1: „In den Fällen des Verdachts einer Übertretung gemäß § 366 Abs. 1 Z 2 oder Z 3 oder § 367 Z 25 hat ein Bescheid gemäß Abs. 1 nicht zu ergehen, wenn und solange im konkreten Einzelfall“
  * § 360 Abs 1a Z 1: „für die Behörde keine Bedenken vom Standpunkt des Schutzes der im § 74 Abs. 2 umschriebenen Interessen oder der Vermeidung von Belastungen der Umwelt (§ 69a) hervorkommen, und“
  * § 360 Abs 1a Z 2: „innerhalb einer von der Behörde gleichzeitig mit der Verfahrensanordnung gemäß Abs. 1 bestimmten, angemessenen und nicht erstreckbaren Frist ein diesem Bundesgesetz entsprechendes Ansuchen (§ 353) um die erforderliche Genehmigung eingebracht und sodann auf Grund dieses Ansuchens ein entsprechender Genehmigungsbescheid erlassen wird.“
  * § 360 Abs 1a Schlussteil: „Abs. 1a gilt nicht für in der Anlage 3 zu diesem Bundesgesetz angeführte Betriebsanlagen.“
  * § 360 Abs 2 Satz 1: „Wenn bei einer Tätigkeit offenkundig der Verdacht einer Übertretung gemäß § 366 Abs. 1 Z 4, 5 oder 6 gegeben ist und wenn mit Grund anzunehmen ist, daß die solchermaßen gesetzwidrige Gewerbeausübung fortgesetzt wird, darf die Behörde auch ohne vorausgegangenes Verfahren und vor Erlassung eines Bescheides die zur Unterbindung dieser Gewerbeausübung notwendigen Maßnahmen, insbesondere auch die Beschlagnahme von Waren, Werkzeugen, Maschinen, Geräten und Transportmitteln, an Ort und Stelle treffen; hierüber ist jedoch binnen eines Monats ein schriftlicher Bescheid zu erlassen, widrigenfalls die getroffene Maßnahme als aufgehoben gilt.“
  * § 360 Abs 2 Satz 2: „Der Bescheid gilt auch dann als erlassen, wenn er gemäß § 19 des Zustellgesetzes, BGBl. Nr. 200/1982, wegen Unzustellbarkeit an die Behörde zurückgestellt worden ist.“
  * § 360 Abs 3 Satz 1: „Ist eine Übertretung gemäß § 366 Abs. 1 Z 1 offenkundig, so hat die Behörde ohne vorausgegangenes Verfahren und vor Erlassung eines Bescheides den gesamten der Rechtsordnung nicht entsprechenden Betrieb an Ort und Stelle zu schließen; eine solche Betriebsschließung liegt auch dann vor, wenn eine Gewerbeausübung unterbunden wird, die keine Betriebsstätte aufweist; hierüber ist jedoch binnen eines Monats ein schriftlicher Bescheid zu erlassen, widrigenfalls die getroffene Maßnahme als aufgehoben gilt.“
  * § 360 Abs 3 Satz 2: „Der Bescheid gilt auch dann als erlassen, wenn er gemäß § 19 des Zustellgesetzes, BGBl. Nr. 200/1982, wegen Unzustellbarkeit an die Behörde zurückgestellt worden ist.“
  * § 360 Abs 4 Satz 1: „Um die durch eine diesem Bundesgesetz unterliegende Tätigkeit oder durch Nichtbeachtung von Anforderungen an Maschinen, Geräte und Ausrüstungen (§ 71) verursachte Gefahr für das Leben oder die Gesundheit von Menschen oder für das Eigentum abzuwehren oder um die durch eine nicht genehmigte Betriebsanlage verursachte unzumutbare Belästigung der Nachbarn abzustellen, hat die Behörde, entsprechend dem Ausmaß der Gefährdung oder Belästigung, mit Bescheid die gänzliche oder teilweise Schließung des Betriebes, die Stillegung von Maschinen, Geräten oder Ausrüstungen oder deren Nichtverwendung oder sonstige die Anlage betreffende Sicherheitsmaßnahmen oder Vorkehrungen zu verfügen.“
  * § 360 Abs 4 Satz 2: „Hat die Behörde Grund zur Annahme, daß zur Gefahrenabwehr Sofortmaßnahmen an Ort und Stelle erforderlich sind, so darf sie nach Verständigung des Betriebsinhabers, seines Stellvertreters oder des Eigentümers der Anlage oder, wenn eine Verständigung dieser Person nicht möglich ist, einer Person, die tatsächlich die Betriebsführung wahrnimmt, solche Maßnahmen auch ohne vorausgegangenes Verfahren und vor Erlassung eines Bescheides an Ort und Stelle treffen; hierüber ist jedoch binnen eines Monats ein schriftlicher Bescheid zu erlassen, widrigenfalls die getroffene Maßnahme als aufgehoben gilt.“
  * § 360 Abs 4 Satz 3: „Der Bescheid gilt auch dann als erlassen, wenn er gemäß § 19 des Zustellgesetzes wegen Unzustellbarkeit an die Behörde zurückgestellt worden ist.“
  * § 360 Abs 4 Satz 4: „Maßnahmen im Sinne dieses Absatzes sind bei IPPC-Anlagen auch zur Abwehr einer unmittelbaren erheblichen Gefährdung der Umwelt zu ergreifen.“
  * § 360 Abs 5 Satz 1: „Die Bescheide gemäß Abs. 1 zweiter Satz, 2, 3 oder 4 sind sofort vollstreckbar; wenn sie nicht kürzer befristet sind, treten sie mit Ablauf eines Jahres, vom Beginn der Vollstreckbarkeit an gerechnet, außer Wirksamkeit.“
  * § 360 Abs 5 Satz 2: „Durch einen Wechsel in der Person des Inhabers der von den einstweiligen Zwangs- und Sicherheitsmaßnahmen betroffenen Anlagen, Anlagenteile oder Gegenstände wird die Wirksamkeit dieser Bescheide nicht berührt.“
  * § 360 Abs 6: „Liegen die Voraussetzungen für die Erlassung eines Bescheides gemäß Abs. 1 zweiter Satz, 2, 3 oder 4 nicht mehr vor und ist zu erwarten, daß in Hinkunft jene gewerberechtlichen Vorschriften, deren Nichteinhaltung für die Maßnahmen nach Abs. 1 zweiter Satz, 2, 3 oder 4 bestimmend war, von der Person eingehalten werden, die die gewerbliche Tätigkeit ausüben oder die Betriebsanlage betreiben will, so hat die Behörde auf Antrag dieser Person die mit Bescheid gemäß Abs. 1 zweiter Satz, 2, 3 oder 4 getroffenen Maßnahmen ehestens zu widerrufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH zu § 360 (102 Treffer, sieben gelesen), VfGH zu § 360 (1 Treffer, nicht gelesen). Entscheidungstexte nicht durchsucht.

* **Offenkundig** (VwGH Ra 2025/07/0294, ECLI:AT:VWGH:2026:RA2025070294.L01, zu § 62 Abs 2a AWG 2002 mit Bezug auf § 360 Abs 3): eine Übertretung ist offenkundig, »wenn bei Bedachtnahme auf den der Behörde offenliegenden Sachverhalt daran keine Zweifel bestehen«.
* **Vorläufiger Zweck** (VwGH 2006/04/0033, ECLI:AT:VWGH:2006:2006040033.X01): Maßnahmen nach § 360 Abs 1 haben »den Zweck, Gefahren oder Belästigungen kurzfristig und vorübergehend zu beseitigen«.
* **Wiederholung** (VwGH 2008/04/0085, ECLI:AT:VWGH:2008:2008040085.X01): Frühere gleichartige Maßnahmen machen »die neuerliche Erlassung einer derartigen Maßnahme nicht unzulässig«.
* **Nicht genehmigte Änderung** (VwGH Ra 2024/04/0009, ECLI:AT:VWGH:2025:RA2024040009.L06): Bei Verdacht einer nicht genehmigten Änderung »ist nach § 360 GewO 1994 (und nicht nach § 79 GewO 1994) vorzugehen«; ob Konsenswidrigkeit vorliegt, ist Rechtsfrage (ECLI:AT:VWGH:2025:RA2024040009.L03).

## Spannungen

### Der Gastgarten-Verweis auf den letzten Satz des Abs 4 trifft seit Ende 2025 einen anderen Satz

**Art:** Erweiterung

**Wortlaut:** § 76a Abs 5 Satz 3 lautet: „§ 360 Abs. 4 letzter Satz und Abs. 5 sind sinngemäß anzuwenden.“ Als § 76a diese Fassung bekam (23. Juli 2024), war der letzte Satz von § 360 Abs 4 der Satz über die Zustellung nach § 19 ZustG;
seit 24. Dezember 2025 ist es der Satz über IPPC-Anlagen und Umwelt.

**Modell:** `bescheidErlassen` rechnet den Zustellungssatz für die Schließung nach § 360; ob er für den Gastgarten noch gilt, entscheidet dieses Modul nicht. Die Regeln über Vollstreckbarkeit und Dauer (Abs 5) sind unberührt
(`gastgarten_schliessung_wie_abs5`).

**Wortlautfragen:**
* § 360 Abs 4 nennt ‚nicht genehmigte‘ Betriebsanlagen nur bei der unzumutbaren Belästigung; die Gefahr für Leben, Gesundheit und Eigentum wird auch bei genehmigten Anlagen abgewehrt.
* § 360 Abs 1a Z 2 verlangt, dass ein Ansuchen eingebracht ‚und sodann‘ ein Genehmigungsbescheid erlassen wird; der Satz sagt nicht, was während des laufenden Verfahrens gilt. Das Modell liest ‚solange‘ so, dass ein
  fristgerecht eingebrachtes, noch nicht erledigtes Ansuchen den Maßnahmenbescheid ausschließt.

## Befunde

* **Die Behörde darf nicht sofort schließen, wenn nur der Verdacht der Z 2 oder 3 besteht: zuerst die Aufforderung (`erst_auffordern_dann_bescheid`).**
* **Ohne Anlagengenehmigung kann man sich retten, wenn die Behörde keine Bedenken hat und in der gesetzten Frist angesucht wird; nicht bei Anlagen der Anlage 3 (`legalisierung_grenzen`).**
* **Ein offenkundiger Fall ohne Gewerbeberechtigung verpflichtet zur Schließung an Ort und Stelle (`sofortmassnahmen`).**
* **Ohne schriftlichen Bescheid binnen eines Monats gilt die Maßnahme als aufgehoben (`bescheid_binnen_monat`).**
* **Die Maßnahme endet spätestens ein Jahr nach der Vollstreckbarkeit; ein Inhaberwechsel ändert nichts (`dauer_ein_jahr`).**

## Annahmen

* Die angemessene Frist der Aufforderung setzt die Behörde; sie ist Eingabe. Ob sie ‚befolgt‘ wurde, ist eine Tatsache.
* Das Monatsende wird nach § 32 Abs 2 AVG gezählt; fällt es auf einen freien Tag, ist offen, ob die Frist der Behörde bis zum nächsten Werktag läuft.
* Der Tag der Zustellung nach § 19 ZustG ist der Tag der Rückstellung an die Behörde.
* Am Jahrestag ist die Maßnahme noch wirksam (‚mit Ablauf eines Jahres‘).

## Nicht modelliert

Was eine ‚Maßnahme‘ genau sein muss (Schließung, Stilllegung, Beschlagnahme), bestimmt die Behörde; § 362 und die Strafen (§§ 366 ff) stehen woanders.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 360 GewO 1994 | `erst_auffordern_dann_bescheid`, `legalisierung_grenzen`, `sofortmassnahmen`, `bescheid_binnen_monat`, `dauer_ein_jahr`

namespace AustrianLawLean.GewO.Zwangsmassnahmen360

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 360. -/
def fassung360 : Datum := ⟨2025, 12, 24⟩

/-- Die Übertretungen, an die § 360 anknüpft (§ 366 Abs 1 Z 1 bis 6, § 367 Z 25). -/
inductive Uebertretung where
  | ohneBerechtigung366Z1
  | ohneGenehmigungAnlage366Z2
  | aenderungOhneGenehmigung366Z3
  | z4_366
  | z5_366
  | z6_366
  | auflagen367Z25
  | andere
  deriving DecidableEq, Repr

/-! ## § 360 Abs 1 und 1a -/

/-- Was § 360 Abs 1 Satz 1 verlangt. -/
inductive Aufforderung where
  /-- Mit Verfahrensanordnung zur Herstellung des rechtmäßigen Zustandes auffordern. -/
  | erforderlich
  /-- Bei § 367 Z 25, wenn schon ein Verfahren nach § 79c oder § 82 Abs 3 anhängig ist, oder bei anderen Übertretungen: aus Abs 1 folgt keine Aufforderung. -/
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- **§ 360 Abs 1 Satz 1:** Aufzufordern ist bei Verdacht nach § 366 Abs 1 Z 1, 2 oder 3 (unabhängig vom Strafverfahren) und bei § 367 Z 25, wenn nicht schon ein Verfahren nach § 79c oder § 82 Abs 3 anhängig ist.
    * @key 10007517/p360/abs1/satz1 -/
def aufforderung (tag : Datum) (u : Uebertretung) (verdacht : Wertung) (verfahren79cOder82Abs3 : Bool) : Option Aufforderung :=
  seit fassung360 tag (
    match u, verdacht with
    | _, .nein => .nichtNachAbs1
    | .andere, _ | .z4_366, _ | .z5_366, _ | .z6_366, _ => .nichtNachAbs1
    | .auflagen367Z25, v => if verfahren79cOder82Abs3 then .nichtNachAbs1 else if v == .ja then .erforderlich else .offen
    | _, .ja => .erforderlich
    | _, .offen => .offen)

/-- Der Stand des Genehmigungsansuchens nach § 360 Abs 1a Z 2. -/
inductive Ansuchen where
  /-- Noch nichts eingebracht; `fristLaeuft`: die gesetzte Frist läuft noch. -/
  | keines (fristLaeuft : Bool)
  /-- Fristgerecht eingebracht, noch nicht erledigt. -/
  | fristgerechtAnhaengig
  /-- Fristgerecht eingebracht und genehmigt. -/
  | genehmigt
  /-- Verspätet, unvollständig (nicht diesem Gesetz entsprechend) oder abgewiesen. -/
  | gescheitert
  deriving DecidableEq, Repr

/-- Was § 360 Abs 1a für den Maßnahmenbescheid ergibt. -/
inductive Legalisierung where
  /-- Ein Bescheid nach Abs 1 hat nicht zu ergehen. -/
  | bescheidUnterbleibt
  /-- Abs 1a steht dem Bescheid nicht entgegen (nicht anwendbar oder Voraussetzung gescheitert). -/
  | hindertNicht
  /-- Die Frist zum Ansuchen läuft noch oder eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 360 Abs 1a:** Bei Verdacht nach § 366 Abs 1 Z 2 oder 3 oder § 367 Z 25 ergeht kein Bescheid, wenn und solange die Behörde keine Bedenken hat (Z 1) und fristgerecht angesucht und genehmigt wird (Z 2). Nicht für
    Anlagen der Anlage 3, nicht beim Verdacht nach Z 1.
    * @key 10007517/p360/abs1a/satz1
    * @key 10007517/p360/abs1a/z1
    * @key 10007517/p360/abs1a/z2
    * @key 10007517/p360/abs1a/s1 -/
def legalisierung (tag : Datum) (u : Uebertretung) (anlage3 : Bool) (bedenken : Wertung) (a : Ansuchen) : Option Legalisierung :=
  seit fassung360 tag (
    match u with
    | .ohneGenehmigungAnlage366Z2 | .aenderungOhneGenehmigung366Z3 | .auflagen367Z25 =>
      if anlage3 then .hindertNicht
      else match a, bedenken with
        | .gescheitert, _ | .keines false, _ => .hindertNicht
        | _, .ja => .hindertNicht
        | .keines true, _ => .offen
        | _, .nein => .bescheidUnterbleibt
        | _, .offen => .offen
    | _ => .hindertNicht)

/-- Der Stand nach der Aufforderung. -/
inductive Folge where
  /-- Die Frist läuft noch oder die Aufforderung wurde befolgt. -/
  | keinBescheid
  /-- Maßnahmen mit Bescheid zu verfügen (Stilllegung, Teil- oder Gesamtschließung). -/
  | bescheidZuErlassen
  | offen
  deriving DecidableEq, Repr

/-- **§ 360 Abs 1 Satz 2:** Wird der Aufforderung nicht in der gesetzten Frist nachgekommen, verfügt die Behörde die notwendigen Maßnahmen, soweit Abs 1a nicht entgegensteht.
    * @key 10007517/p360/abs1/satz2 -/
def bescheidNachAufforderung (tag : Datum) (aufgefordert : Bool) (befolgtInFrist : Bool) (fristEnde heute : Datum) (l : Legalisierung) : Option (Aussage Folge) :=
  seit fassung360 tag (
    if !aufgefordert then .nichtGeregelt
    else .gilt (
      if befolgtInFrist || Datum.le heute fristEnde then .keinBescheid
      else match l with
        | .bescheidUnterbleibt => .keinBescheid
        | .hindertNicht => .bescheidZuErlassen
        | .offen => .offen))

/-! ## § 360 Abs 2 bis 4: sofortiges Einschreiten -/

/-- Was die Behörde ohne Verfahren darf oder muss. -/
inductive Sofort where
  /-- Abs 3: sie muss den gesamten nicht rechtmäßigen Betrieb an Ort und Stelle schließen. -/
  | schliessungPflicht
  /-- Abs 2 oder 4: sie darf Maßnahmen an Ort und Stelle treffen. -/
  | darf
  /-- Aus diesen Sätzen folgt keine Sofortmaßnahme. -/
  | nichtNachDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- **§ 360 Abs 2 Satz 1:** Bei offenkundigem Verdacht nach § 366 Abs 1 Z 4, 5 oder 6 und wenn mit Grund anzunehmen ist, dass er fortgesetzt wird, darf die Behörde die Maßnahmen an Ort und Stelle treffen, auch Beschlagnahme.
    * @key 10007517/p360/abs2/satz1 -/
def sofortAbs2 (tag : Datum) (u : Uebertretung) (offenkundig fortsetzungAnzunehmen : Wertung) : Option Sofort :=
  seit fassung360 tag (
    match u with
    | .z4_366 | .z5_366 | .z6_366 =>
      match Wertung.und offenkundig fortsetzungAnzunehmen with
      | .ja => .darf
      | .nein => .nichtNachDiesemSatz
      | .offen => .offen
    | _ => .nichtNachDiesemSatz)

/-- **§ 360 Abs 3 Satz 1:** Ist eine Übertretung nach § 366 Abs 1 Z 1 (ohne Gewerbeberechtigung) offenkundig, muss die Behörde schließen, auch wenn keine Betriebsstätte besteht.
    * @key 10007517/p360/abs3/satz1 -/
def sofortAbs3 (tag : Datum) (u : Uebertretung) (offenkundig : Wertung) : Option Sofort :=
  seit fassung360 tag (
    match u, offenkundig with
    | .ohneBerechtigung366Z1, .ja => .schliessungPflicht
    | .ohneBerechtigung366Z1, .offen => .offen
    | _, _ => .nichtNachDiesemSatz)

/-- Die Lage nach § 360 Abs 4. -/
structure Lage4 where
  /-- Gefahr für Leben oder Gesundheit von Menschen oder für das Eigentum durch eine der GewO unterliegende Tätigkeit oder durch Nichtbeachtung von Maschinenanforderungen (§ 71). -/
  gefahr : Wertung
  /-- Die Anlage ist genehmigt. -/
  anlageGenehmigt : Bool
  /-- Unzumutbare Belästigung der Nachbarn durch die Anlage. -/
  belaestigung : Wertung
  /-- IPPC-Anlage. -/
  ippc : Bool
  /-- Unmittelbare erhebliche Gefährdung der Umwelt. -/
  umweltgefahr : Wertung

/-- Die Gefahr, die Abs 4 abwehren soll (Satz 1; bei IPPC-Anlagen auch die Umwelt, Satz 4). -/
def abzuwehren (l : Lage4) : Wertung :=
  Wertung.oder l.gefahr (Wertung.und (Wertung.ofBool l.ippc) l.umweltgefahr)

/-- **§ 360 Abs 4 Satz 1 und 4:** Besteht die Pflicht, mit Bescheid Schließung, Stilllegung oder Sicherheitsmaßnahmen zu verfügen? Gefahr durch Tätigkeit oder Maschinen, oder unzumutbare Belästigung durch eine nicht
    genehmigte Anlage, oder bei IPPC-Anlagen erhebliche Umweltgefahr.
    * @key 10007517/p360/abs4/satz1
    * @key 10007517/p360/abs4/satz4 -/
def bescheidPflichtAbs4 (tag : Datum) (l : Lage4) : Option Wertung :=
  seit fassung360 tag (Wertung.oder (abzuwehren l) (Wertung.und (Wertung.ofBool (!l.anlageGenehmigt)) l.belaestigung))

/-- Wen die Behörde vor einer Sofortmaßnahme verständigt hat. -/
inductive Verstaendigt where
  /-- Betriebsinhaber, Stellvertreter oder Eigentümer der Anlage. -/
  | inhaberStellvertreterEigentuemer
  /-- Diese sind nicht erreichbar: eine Person, die tatsächlich die Betriebsführung wahrnimmt. -/
  | tatsaechlicherBetriebsfuehrer (andereNichtErreichbar : Bool)
  | niemand
  deriving DecidableEq, Repr

/-- Reicht die Verständigung? -/
def Verstaendigt.genuegt : Verstaendigt → Bool
  | .inhaberStellvertreterEigentuemer => true
  | .tatsaechlicherBetriebsfuehrer n => n
  | .niemand => false

/-- **§ 360 Abs 4 Satz 2:** Sofortmaßnahmen an Ort und Stelle zur Gefahrenabwehr (nicht wegen bloßer Belästigung), wenn Grund zur Annahme besteht, dass sie erforderlich sind, und nach Verständigung.
    * @key 10007517/p360/abs4/satz2 -/
def sofortAbs4 (tag : Datum) (l : Lage4) (sofortErforderlich : Wertung) (v : Verstaendigt) : Option Sofort :=
  seit fassung360 tag (
    match Wertung.und (abzuwehren l) sofortErforderlich with
    | .ja => if v.genuegt then .darf else .nichtNachDiesemSatz
    | .nein => .nichtNachDiesemSatz
    | .offen => .offen)

/-! ## Der schriftliche Bescheid binnen eines Monats -/

/-- Ein schriftlicher Bescheid. -/
inductive Zustellung where
  /-- Zugestellt bzw. erlassen an diesem Tag. -/
  | erlassen (am : Datum)
  /-- Wegen Unzustellbarkeit nach § 19 ZustG an die Behörde zurückgestellt an diesem Tag. -/
  | zurueckgestellt19 (am : Datum)
  | keiner
  deriving DecidableEq, Repr

/-- **§ 360 Abs 2 Satz 2, Abs 3 Satz 2 und Abs 4 Satz 3:** Der Tag, an dem der Bescheid als erlassen gilt.
    * @key 10007517/p360/abs2/satz2
    * @key 10007517/p360/abs3/satz2
    * @key 10007517/p360/abs4/satz3 -/
def bescheidErlassen : Zustellung → Option Datum
  | .erlassen d => some d
  | .zurueckgestellt19 d => some d
  | .keiner => none

/-- Was mit der Maßnahme ist, die an Ort und Stelle getroffen wurde. -/
inductive MassnahmeStand where
  | aufrecht
  /-- Sie gilt als aufgehoben. -/
  | aufgehoben
  /-- Der Monat läuft noch, ein Bescheid fehlt. -/
  | monatLaeuft
  | offen
  deriving DecidableEq, Repr

/-- Ist die Frist am Tag `d` eingehalten? Ein Monat ab der Maßnahme, an freien Tagen offen. -/
def monatEingehalten (massnahme d : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate massnahme 1) d

/-- **§ 360 Abs 2 Satz 1, Abs 3 Satz 1 und Abs 4 Satz 2 (widrigenfalls):** Ergeht binnen eines Monats kein schriftlicher Bescheid, gilt die Maßnahme als aufgehoben. -/
def stand (tag : Datum) (massnahme : Datum) (z : Zustellung) (heute : Datum) : Option MassnahmeStand :=
  seit fassung360 tag (
    match bescheidErlassen z with
    | some d =>
      match monatEingehalten massnahme d with
      | .ja => .aufrecht
      | .nein => .aufgehoben
      | .offen => .offen
    | none =>
      match monatEingehalten massnahme heute with
      | .ja => .monatLaeuft
      | .nein => .aufgehoben
      | .offen => .offen)

/-! ## § 360 Abs 5 und 6 -/

/-- Die Bescheide, für die Abs 5 gilt: Abs 1 Satz 2, Abs 2, 3 oder 4, und (sinngemäß, § 76a Abs 5 Satz 3) die Schließung eines Gastgartens. -/
inductive MassnahmenBescheid where
  | abs1Satz2
  | abs2
  | abs3
  | abs4
  | gastgartenSchliessung76a
  deriving DecidableEq, Repr

/-- **§ 360 Abs 5 Satz 1:** Die Bescheide dieser Absätze sind sofort vollstreckbar; `none` steht für einen anderen Bescheid (etwa die bloße Verfahrensanordnung), zu dem der Satz nichts sagt.
    * @key 10007517/p360/abs5/satz1 -/
def sofortVollstreckbar (tag : Datum) (b : Option MassnahmenBescheid) : Option (Aussage Bool) :=
  seit fassung360 tag (match b with
    | some _ => .gilt true
    | none => .nichtGeregelt)

/-- Die letzte Wirkung: das Jahr ab Beginn der Vollstreckbarkeit, oder das kürzere Ende einer Befristung. -/
def letzterWirksamerTag (vollstreckbarAb : Datum) (befristetBis : Option Datum) : Datum :=
  let jahr := Datum.plusJahre vollstreckbarAb 1
  match befristetBis with
  | some b => if Datum.lt b jahr then b else jahr
  | none => jahr

/-- **§ 360 Abs 5:** Wirkt der Bescheid am Tag `heute`? Höchstens ein Jahr ab Vollstreckbarkeit; ein Wechsel des Inhabers berührt die Wirksamkeit nicht; deshalb ist er keine Eingabe.
    * @key 10007517/p360/abs5/satz2 -/
def wirksam (tag : Datum) (vollstreckbarAb : Datum) (befristetBis : Option Datum) (heute : Datum) : Option Bool :=
  seit fassung360 tag (Datum.le vollstreckbarAb heute && Datum.le heute (letzterWirksamerTag vollstreckbarAb befristetBis))

/-- **§ 360 Abs 6:** Auf Antrag zu widerrufen, wenn die Voraussetzungen nicht mehr vorliegen und zu erwarten ist, dass die bisher verletzten Vorschriften künftig eingehalten werden.
    * @key 10007517/p360/abs6 -/
def widerruf (tag : Datum) (antragDesBetroffenen : Bool) (voraussetzungenNochVorhanden kuenftigeEinhaltungZuErwarten : Wertung) : Option (Aussage Wertung) :=
  seit fassung360 tag (
    if !antragDesBetroffenen then .nichtGeregelt
    else .gilt (Wertung.und (Wertung.nicht voraussetzungenNochVorhanden) kuenftigeEinhaltungZuErwarten))

/-! ## Sätze -/

/-- **§ 360 Abs 1:** Zuerst die Aufforderung, dann der Bescheid; bei § 367 Z 25 nicht, solange ein Verfahren nach § 79c oder § 82 Abs 3 läuft. -/
theorem erst_auffordern_dann_bescheid :
    let t := fassung360
    aufforderung t .ohneBerechtigung366Z1 .ja true = some .erforderlich ∧
    aufforderung t .ohneGenehmigungAnlage366Z2 .ja false = some .erforderlich ∧
    aufforderung t .aenderungOhneGenehmigung366Z3 .offen false = some .offen ∧
    aufforderung t .auflagen367Z25 .ja false = some .erforderlich ∧
    aufforderung t .auflagen367Z25 .ja true = some .nichtNachAbs1 ∧
    aufforderung t .auflagen367Z25 .offen false = some .offen ∧
    aufforderung t .z4_366 .ja false = some .nichtNachAbs1 ∧ aufforderung t .andere .ja false = some .nichtNachAbs1 ∧
    aufforderung t .ohneBerechtigung366Z1 .nein false = some .nichtNachAbs1 ∧
    aufforderung ⟨2025, 12, 23⟩ .ohneBerechtigung366Z1 .ja false = none ∧
    bescheidNachAufforderung t true false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ .hindertNicht = some (.gilt .keinBescheid) ∧
    bescheidNachAufforderung t true false ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .hindertNicht = some (.gilt .bescheidZuErlassen) ∧
    bescheidNachAufforderung t true true ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .hindertNicht = some (.gilt .keinBescheid) ∧
    bescheidNachAufforderung t true false ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .bescheidUnterbleibt = some (.gilt .keinBescheid) ∧
    bescheidNachAufforderung t true false ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .offen = some (.gilt .offen) ∧
    bescheidNachAufforderung t false false ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .hindertNicht = some .nichtGeregelt ∧
    bescheidNachAufforderung ⟨2025, 12, 23⟩ true false ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .hindertNicht = none := by decide

/-- **§ 360 Abs 1a:** Beide Bedingungen (Z 1 und Z 2); nicht für Anlage 3, nicht beim Verdacht ohne Gewerbeberechtigung. -/
theorem legalisierung_grenzen :
    let t := fassung360
    let u := Uebertretung.ohneGenehmigungAnlage366Z2
    legalisierung t u false .nein .fristgerechtAnhaengig = some .bescheidUnterbleibt ∧
    legalisierung t u false .nein .genehmigt = some .bescheidUnterbleibt ∧
    legalisierung t .aenderungOhneGenehmigung366Z3 false .nein .genehmigt = some .bescheidUnterbleibt ∧
    legalisierung t .auflagen367Z25 false .nein .genehmigt = some .bescheidUnterbleibt ∧
    legalisierung t .ohneBerechtigung366Z1 false .nein .genehmigt = some .hindertNicht ∧
    legalisierung t u true .nein .genehmigt = some .hindertNicht ∧
    legalisierung t u false .ja .genehmigt = some .hindertNicht ∧
    legalisierung t u false .offen .genehmigt = some .offen ∧
    legalisierung t u false .nein (.keines true) = some .offen ∧
    legalisierung t u false .ja (.keines true) = some .hindertNicht ∧
    legalisierung t u false .nein (.keines false) = some .hindertNicht ∧
    legalisierung t u false .nein .gescheitert = some .hindertNicht ∧
    legalisierung ⟨2025, 12, 23⟩ u false .nein .genehmigt = none := by decide

/-- **§ 360 Abs 2 bis 4:** Wann die Behörde darf und wann sie muss. -/
theorem sofortmassnahmen :
    let t := fassung360
    sofortAbs2 t .z4_366 .ja .ja = some .darf ∧ sofortAbs2 t .z5_366 .ja .ja = some .darf ∧ sofortAbs2 t .z6_366 .ja .ja = some .darf ∧
    sofortAbs2 t .z4_366 .ja .nein = some .nichtNachDiesemSatz ∧ sofortAbs2 t .z4_366 .nein .ja = some .nichtNachDiesemSatz ∧
    sofortAbs2 t .z4_366 .offen .ja = some .offen ∧ sofortAbs2 t .ohneBerechtigung366Z1 .ja .ja = some .nichtNachDiesemSatz ∧
    sofortAbs3 t .ohneBerechtigung366Z1 .ja = some .schliessungPflicht ∧ sofortAbs3 t .ohneBerechtigung366Z1 .offen = some .offen ∧
    sofortAbs3 t .ohneBerechtigung366Z1 .nein = some .nichtNachDiesemSatz ∧ sofortAbs3 t .ohneGenehmigungAnlage366Z2 .ja = some .nichtNachDiesemSatz ∧
    sofortAbs2 ⟨2025, 12, 23⟩ .z4_366 .ja .ja = none ∧ sofortAbs3 ⟨2025, 12, 23⟩ .ohneBerechtigung366Z1 .ja = none := by decide

/-- Eine Lage ohne Gefahr, genehmigte Anlage. -/
def musterLage : Lage4 := { gefahr := .nein, anlageGenehmigt := true, belaestigung := .nein, ippc := false, umweltgefahr := .nein }

/-- **§ 360 Abs 4:** Gefahr verpflichtet immer, die Belästigung nur bei nicht genehmigter Anlage, die Umwelt nur bei IPPC. -/
theorem abs4_gefahr_und_belaestigung :
    let t := fassung360
    bescheidPflichtAbs4 t musterLage = some .nein ∧
    bescheidPflichtAbs4 t { musterLage with gefahr := .ja } = some .ja ∧
    bescheidPflichtAbs4 t { musterLage with belaestigung := .ja } = some .nein ∧
    bescheidPflichtAbs4 t { musterLage with belaestigung := .ja, anlageGenehmigt := false } = some .ja ∧
    bescheidPflichtAbs4 t { musterLage with umweltgefahr := .ja } = some .nein ∧
    bescheidPflichtAbs4 t { musterLage with umweltgefahr := .ja, ippc := true } = some .ja ∧
    bescheidPflichtAbs4 t { musterLage with gefahr := .offen } = some .offen ∧
    bescheidPflichtAbs4 ⟨2025, 12, 23⟩ musterLage = none := by decide

/-- **§ 360 Abs 4 Satz 2:** Sofortmaßnahmen nur bei Gefahr, nach Verständigung; die tatsächliche Betriebsführung nur, wenn die anderen nicht erreichbar sind. -/
theorem sofort_abs4_nach_verstaendigung :
    let t := fassung360
    let l := { musterLage with gefahr := .ja }
    sofortAbs4 t l .ja .inhaberStellvertreterEigentuemer = some .darf ∧
    sofortAbs4 t l .ja (.tatsaechlicherBetriebsfuehrer true) = some .darf ∧
    sofortAbs4 t l .ja (.tatsaechlicherBetriebsfuehrer false) = some .nichtNachDiesemSatz ∧
    sofortAbs4 t l .ja .niemand = some .nichtNachDiesemSatz ∧
    sofortAbs4 t l .nein .inhaberStellvertreterEigentuemer = some .nichtNachDiesemSatz ∧
    sofortAbs4 t { musterLage with belaestigung := .ja, anlageGenehmigt := false } .ja .inhaberStellvertreterEigentuemer = some .nichtNachDiesemSatz ∧
    sofortAbs4 t l .offen .inhaberStellvertreterEigentuemer = some .offen ∧
    sofortAbs4 ⟨2025, 12, 23⟩ l .ja .niemand = none := by decide

/-- Maßnahme am Montag, 1. März 2027: der Monat endet am Donnerstag, 1. April. Am 2. April ist es zu spät. Bei Maßnahme am 2. April 2027 endet er am Sonntag, 2. Mai: bis Montag offen. -/
theorem bescheid_binnen_monat :
    let t := fassung360
    let m : Datum := ⟨2027, 3, 1⟩
    stand t m (.erlassen ⟨2027, 4, 1⟩) m = some .aufrecht ∧
    stand t m (.erlassen ⟨2027, 4, 2⟩) m = some .aufgehoben ∧
    stand t m (.zurueckgestellt19 ⟨2027, 4, 1⟩) m = some .aufrecht ∧
    stand t m .keiner ⟨2027, 4, 1⟩ = some .monatLaeuft ∧ stand t m .keiner ⟨2027, 4, 2⟩ = some .aufgehoben ∧
    stand t ⟨2027, 4, 2⟩ (.erlassen ⟨2027, 5, 3⟩) t = some .offen ∧
    stand t ⟨2027, 4, 2⟩ .keiner ⟨2027, 5, 3⟩ = some .offen ∧
    stand ⟨2025, 12, 23⟩ m .keiner m = none ∧
    bescheidErlassen .keiner = none := by decide

/-- Abs 5: ein Jahr ab Vollstreckbarkeit, kürzere Befristung geht vor, Inhaberwechsel unerheblich. -/
theorem dauer_ein_jahr :
    let t := fassung360
    let v : Datum := ⟨2027, 3, 1⟩
    sofortVollstreckbar t (some .abs1Satz2) = some (.gilt true) ∧ sofortVollstreckbar t none = some .nichtGeregelt ∧ sofortVollstreckbar ⟨2025, 12, 23⟩ (some .abs2) = none ∧
    wirksam t v none ⟨2028, 3, 1⟩ = some true ∧ wirksam t v none ⟨2028, 3, 2⟩ = some false ∧
    wirksam t v none v = some true ∧ wirksam t v none ⟨2027, 2, 28⟩ = some false ∧
    wirksam t v (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = some true ∧ wirksam t v (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = some false ∧
    letzterWirksamerTag v (some ⟨2029, 1, 1⟩) = ⟨2028, 3, 1⟩ ∧ wirksam ⟨2025, 12, 23⟩ v none v = none := by decide

/-- Die Schließung eines Gastgartens (§ 76a Abs 5 Satz 3) ist ebenso sofort vollstreckbar. -/
theorem gastgarten_schliessung_wie_abs5 :
    sofortVollstreckbar fassung360 (some .gastgartenSchliessung76a) = some (.gilt true) ∧ sofortVollstreckbar fassung360 (some .abs4) = some (.gilt true) := by decide

/-- Abs 6: nur auf Antrag, beide Voraussetzungen. -/
theorem widerruf_nur_auf_antrag :
    let t := fassung360
    widerruf t true .nein .ja = some (.gilt .ja) ∧ widerruf t true .ja .ja = some (.gilt .nein) ∧
    widerruf t true .nein .nein = some (.gilt .nein) ∧ widerruf t true .offen .ja = some (.gilt .offen) ∧
    widerruf t false .nein .ja = some .nichtGeregelt ∧ widerruf ⟨2025, 12, 23⟩ true .nein .ja = none := by decide

set_option maxRecDepth 20000 in
/-- § 360 ab 24. Dezember 2025. -/
theorem beginn_360 :
    (sofortAbs3 ⟨2025, 12, 24⟩ .andere .ja).isSome = true ∧ (sofortAbs3 ⟨2025, 12, 23⟩ .andere .ja).isSome = false ∧
    (sofortAbs2 ⟨2025, 12, 24⟩ .andere .ja .ja).isSome = true ∧ (sofortAbs2 ⟨2025, 12, 23⟩ .andere .ja .ja).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Zwangsmassnahmen360
