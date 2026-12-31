import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Akademische Grade: Verleihung, Führung und Widerruf (§§ 87 bis 89 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 87
(`NOR40269922`), § 87a (`NOR40237384`), § 88 (`NOR40261577`), § 89 (`NOR40261578`). Vergleichsfassung § 89 am
1. Jänner 2024 (`NOR40232377`, historisch). Zum Begriff des Fehlverhaltens: § 2a HS-QSG (`NOR40261627`), gelesen am
31. Dezember 2026.

Zitate:
* **§ 87 Abs 1 UG (Auszug):** „[…] den festgelegten akademischen Grad durch einen schriftlichen Bescheid unverzüglich,
  jedoch spätestens einen Monat nach der Erfüllung aller Voraussetzungen von Amts wegen zu verleihen.“
* **§ 88 Abs 2 UG:** „„Mag.“, „Dr.“ und „Dipl.-Ing.“ („DI“) sind im Falle der Führung dem Namen voranzustellen, die
  übrigen akademischen Grade sind dem Namen nachzustellen.“
* **§ 89 Abs 1 UG (Auszug):** „[…] aufzuheben und einzuziehen, wenn sich nachträglich ergibt, dass der akademische
  Grad oder die akademische Bezeichnung insbesondere“ (lit a, b) „durch schwerwiegendes wissenschaftliches oder
  künstlerisches Fehlverhalten im Sinne des § 2a Abs. 3 Z 2 bis 5 HS-QSG“ (lit c) „erschlichen worden ist.“
* **§ 89 Abs 2 UG:** „Die Aufhebung und Einziehung des Verleihungsbescheides aufgrund eines Plagiats in einer
  Bachelor-, Diplom- oder Masterarbeit ist nur im Zeitraum von zehn Jahren ab dem Zeitpunkt der Beurteilung der
  Bachelor-, Diplom- oder Masterarbeit zulässig.“
* **§ 2a Abs 3 Z 3 HS-QSG:** „sich bei der Verfassung einer schriftlichen Arbeit oder Ablegung einer Prüfung oder bei
  der Erstellung einer künstlerischen Arbeit unerlaubterweise einer anderen Person bedient oder eine von einer dritten
  Person erstellte Auftragsarbeit in Anspruch nimmt (Ghostwriting);“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die studienrechtlichen Bestimmungen in der Fassung BGBl. I Nr. 93/2021 gelten ab dem Studienjahr 2022/23 (§ 143 Abs 76).
§ 89 Abs 1 und 2 in der heutigen Fassung traten mit Ablauf des Tages der Kundmachung von BGBl. I Nr. 50/2024 in Kraft
(§ 143 Abs 95 Z 1), das RIS führt sie ab 1. Mai 2024. Vorher nannte § 89 gefälschte Zeugnisse und das Vortäuschen von
Leistungen und keine Zeitgrenze. Zur Aufhebung vor dem 1. Mai 2024 antwortet das Modell `offen`. § 116a (Strafen bei
Plagiat und Ghostwriting) ist nicht Teil dieses Moduls.

## Rechtsprechung

VwGH, Rechtssatz (31. Dezember 2026), zur Fassung vor BGBl. I Nr. 50/2024:
* RS 2008/10/0088 (11. 12. 2009): »Ein "Erschleichen" der Beurteilung einer Arbeit ist anzunehmen, wenn in
  Täuschungsabsicht wesentliche Teile der Arbeit ohne entsprechende Hinweise abgeschrieben wurden«; wesentlich, wenn
  der Verfasser damit rechnen musste, dass die Arbeit bei entsprechenden Hinweisen nicht positiv oder schlechter
  beurteilt worden wäre.
* RS 2007/10/0145 (26. 9. 2011): Nichtigerklärung und Aufhebung sind keine Strafen, sondern stellen den Zustand vor der
  Erschleichung wieder her.

BVwG zur heutigen Fassung:
* BVwG 25. März 2025, W227 2280011-1 (ECLI:AT:BVWG:2025:W227.2280011.1.00) und W128 2280076-1
  (ECLI:AT:BVWG:2025:W128.2280076.1.00): Die Sach- und Rechtslage im Entscheidungszeitpunkt ist anzuwenden, also auch auf früher
  verfasste Arbeiten die derzeit gültige Fassung; gegen die Zehnjahresfrist des § 89 Abs 2 sah das Gericht keine
  verfassungsrechtlichen Bedenken. So rechnet `widerruf` mit dem Tag der Aufhebung.

Das Modell übernimmt diese Schwelle nicht als Regel: Ob ein Grad durch ein Plagiat erschlichen wurde, bleibt Wertung.

## Spannungen

* **§ 73 neben § 89.** **Art:** Ergänzung. **Wortlaut:** § 73 Abs 1 Z 2 verpflichtet, eine erschlichene Beurteilung für
  nichtig zu erklären, und nennt keine Zeitgrenze; § 89 Abs 2 begrenzt nur die Aufhebung des Verleihungsbescheids wegen
  eines Plagiats. **Rechtsprechung:** BVwG W227 2280011-1 und W128 2280076-1 (25. 3. 2025) sprechen beides getrennt aus,
  beide zu Dissertationen, für die die Grenze nicht gilt. Eine Satzung (zitiert in BVwG W224 2319494-1) sieht nach der
  Nichtigerklärung den Widerruf vor; das Gesetz sagt das nicht. **Modell:** `widerruf` rechnet nur § 89; was die
  nichtige Beurteilung für einen Titel bedeutet, dessen Aufhebung nach zehn Jahren unzulässig ist, bleibt offen.

## Befunde

* **Zehnjahresgrenze nur beim Plagiat (`zehnjahresgrenze_nur_plagiat`, `dissertation_ohne_grenze`):** Die Grenze gilt
  für ein Plagiat in einer Bachelor-, Diplom- oder Masterarbeit, nicht für Ghostwriting und nicht für Dissertationen.
* **Aufzählung nicht abschließend (`andere_erschleichung_offen`):** „insbesondere“ lässt andere Arten des Erschleichens
  offen.

## Annahmen

* Ob gefälschte Zeugnisse oder Urkunden vorliegen, ob ein Fehlverhalten nach § 2a Abs 3 Z 2 bis 5 HS-QSG vorliegt und
  schwerwiegend ist und ob der Grad dadurch erschlichen wurde, sind Wertungen; die Eingaben fassen das zusammen.
* Ein Fachzusatz (etwa „Dr. med. univ.“) und der geschlechtsspezifische Zusatz nach § 88 Abs 1 ändern die Stellung
  nicht. Wie ein Grad mit der Beisetzung „(FH)“ steht, sagt § 6 Abs 2 FHG nicht (dort nur: ohne den Zusatz darf er nicht
  geführt werden); das Modell macht dazu keine eigene Aussage.

## Nicht modelliert

* @nicht-modelliert 20007384/p2a/abs1: Umschreibung der Integrität, keine Rechtsfolge für einen Fall.
* @nicht-modelliert 20007384/p2a/abs2: Gute wissenschaftliche Praxis; § 89 verweist nur auf Abs 3 Z 2 bis 5.
* @nicht-modelliert 20007384/p2a/abs3/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 20007384/p2a/abs3/z1: Behinderung anderer, von § 89 Abs 1 nicht erfasst.
* @nicht-modelliert 20007384/p2a/abs3/z2: Unerlaubte Hilfsmittel; ob ein Verhalten darunter fällt, ist Wertung der Eingabe.
* @nicht-modelliert 20007384/p2a/abs3/z3: Ghostwriting; ob ein Verhalten darunter fällt, ist Wertung der Eingabe.
* @nicht-modelliert 20007384/p2a/abs3/z4: Plagiat; ob ein Verhalten darunter fällt, ist Wertung der Eingabe.
* @nicht-modelliert 20007384/p2a/abs3/z5: Erfundene oder gefälschte Daten; ob ein Verhalten darunter fällt, ist Wertung der Eingabe.
* @nicht-modelliert 20007384/p2a/abs4: Regelungsauftrag an die Satzung und eigener Bescheid.
* @nicht-modelliert 20002128/p87/abs1a/satz2: Vorgabe für das Curriculum.
* @nicht-modelliert 20002128/p87/abs1a/satz3: Ermächtigung für das Curriculum.
* @nicht-modelliert 20002128/p87/abs1a/satz4: Ermächtigung für das Curriculum.
* @nicht-modelliert 20002128/p87/abs3/satz1: Englische Übersetzung als Anlage, Formvorschrift.
* @nicht-modelliert 20002128/p87/abs5a: Abweichung vom Mindestumfang bei Programmen mit drei Partnern, reines Ermessen.
* @nicht-modelliert 20002128/p87/abs6: Zuständige Stelle bei gemeinsam eingerichteten Studien, Organisation.
* @nicht-modelliert 20002128/p87/abs7/satz2: Ermächtigung zur Verordnung.
* @nicht-modelliert 20002128/p87a/abs3: Übersetzungen der Urkunde, Formvorschrift.
* @nicht-modelliert 20002128/p89/abs1/s2: Schlusswort zur Aufzählung bei Erweiterungsstudien, in `widerruf` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87 bis 89 UG | `zehnjahresgrenze_nur_plagiat`, `dissertation_ohne_grenze`, `andere_erschleichung_offen`, `mag_dr_di_voran`

namespace AustrianLawLean.UG.Grade

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Verleihung (§§ 87, 87a) -/

/-- Art des abgeschlossenen Studiums. -/
inductive Studienart where
  | bachelor
  | diplom
  | master
  | doktorat
  | erweiterung
  deriving DecidableEq, Repr

/-- § 87 Abs 1: Alle Voraussetzungen der Verleihung sind erfüllt: alle vorgeschriebenen Prüfungen positiv und bei
    Diplom, Master und Doktorat die positiv beurteilte Arbeit abgeliefert. Erweiterungsstudien führen zu keinem Grad.
    * @key 20002128/p87/abs1 -/
def voraussetzungenErfuellt (art : Studienart) (allePruefungenPositiv arbeitAbgeliefert : Bool) : Bool :=
  match art with
  | .erweiterung => false
  | .bachelor => allePruefungenPositiv
  | .diplom | .master | .doktorat => allePruefungenPositiv && arbeitAbgeliefert

/-- § 87 Abs 1, Abs 2 Satz 1 und § 87a Abs 2: Die Höchstfrist von einem Monat nach Erfüllung aller Voraussetzungen ist
    gewahrt. `ja` bis zum Monatstag, an einem freien Ende danach `offen`, dann `nein`.
    * @key 20002128/p87/abs1
    * @key 20002128/p87/abs2/satz1
    * @key 20002128/p87a/abs2 -/
def verleihungsfrist (erfuellt bescheid : Datum) : Wertung :=
  if Datum.lt bescheid erfuellt then .offen
  else rechtzeitigMitOderOhneVerschiebung (erfuellt.plusMonate 1) bescheid

/-- § 87 Abs 1a Satz 1: Im kombinierten Master- und Doktoratsstudium wird der Mastergrad nach den Leistungen für den
    Zwischenabschluss, der Doktorgrad nach allen Prüfungen und der Dissertation verliehen.
    * @key 20002128/p87/abs1a/satz1 -/
def kombinierteGrade (zwischenabschluss alleDoktoratspruefungen dissertationAbgeliefert : Bool) : Bool × Bool :=
  (zwischenabschluss, alleDoktoratspruefungen && dissertationAbgeliefert)

/-- Außerordentliche Studien mit akademischem Grad (§ 87 Abs 2 Z 1 bis 5). -/
inductive Lehrgang where
  | bachelor
  | master
  | businessAdministration
  | executiveBusinessAdministration
  | recht
  deriving DecidableEq, Repr

/-- § 87 Abs 2 Satz 2: Die Kurzformen, die für die Studienart vorgesehen sind. MBA, EMBA und LL.M. dürfen nur verliehen
    werden, wenn Zugang, Umfang und Anforderungen mit ausländischen Studien nachweislich vergleichbar sind
    (`vergleichbar`); steht das nicht fest, ist keine Liste bestimmt.
    * @key 20002128/p87/abs2/satz2
    * @key 20002128/p87/abs2/z1
    * @key 20002128/p87/abs2/z2
    * @key 20002128/p87/abs2/z3
    * @key 20002128/p87/abs2/z4
    * @key 20002128/p87/abs2/z5 -/
def zulaessigeKurzformen (l : Lehrgang) (vergleichbar : Wertung) : Option (List String) :=
  match l with
  | .bachelor => some ["BA (CE)", "BSc (CE)", "BEng (CE)", "BPr"]
  | .master => some ["MA (CE)", "MSc (CE)", "MEng (CE)", "MPr"]
  | .businessAdministration => if vergleichbar = .ja then some ["MBA"] else none
  | .executiveBusinessAdministration => if vergleichbar = .ja then some ["EMBA"] else none
  | .recht => if vergleichbar = .ja then some ["LL.M."] else none

/-- § 87a Abs 1: Eine akademische Bezeichnung „Akademische …“ darf festgelegt werden, wenn der Lehrgang mindestens
    60 ECTS umfasst. Ab 60 bleibt es eine Befugnis (`offen`), darunter ist sie ausgeschlossen.
    * @key 20002128/p87a/abs1 -/
def akademischeBezeichnung (ects : Nat) : Wertung := if ects < 60 then .nein else .offen

/-- Angaben des Verleihungsbescheids (§ 87 Abs 3). -/
inductive Bescheidangabe where
  | name
  | geburtsdatumUndStaatsangehoerigkeit
  | studium
  | grad
  deriving DecidableEq, Repr

/-- § 87 Abs 3 Satz 2.
    * @key 20002128/p87/abs3/satz2
    * @key 20002128/p87/abs3/z1
    * @key 20002128/p87/abs3/z2
    * @key 20002128/p87/abs3/z3
    * @key 20002128/p87/abs3/z4 -/
def bescheidAngaben : List Bescheidangabe := [.name, .geburtsdatumUndStaatsangehoerigkeit, .studium, .grad]

/-- § 87 Abs 3a: neuer Verleihungsbescheid auf Antrag nach einer mit Personenstandsurkunde nachgewiesenen
    Geschlechtsänderung. Ohne diesen Nachweis sagt Abs 3a nichts.
    * @key 20002128/p87/abs3a -/
def neuerBescheid (antrag nachweisDurchUrkunde : Bool) : Wertung :=
  if antrag && nachweisDurchUrkunde then .ja else .offen

/-- § 87 Abs 4: Werden die Voraussetzungen für einen Grad desselben Wortlauts ein weiteres Mal erbracht, wird er auch
    ein weiteres Mal verliehen. Ergebnis: die Zahl der Verleihungen nach dieser Prüfung.
    * @key 20002128/p87/abs4 -/
def verleihungen (bisher : Nat) (erneutErbracht : Bool) : Nat := if erneutErbracht then bisher + 1 else bisher

/-- § 87 Abs 5: Mindestumfang, den ein gemeinsames Studienprogramm an der österreichischen Partnerinstitution erbringen
    muss, damit ein gemeinsamer oder doppelter Grad zulässig ist: bis 120 ECTS Studienumfang 30, darüber 60.
    * @key 20002128/p87/abs5/satz1 -/
def mindestAnteilAT (studienumfang : Nat) : Nat := if studienumfang ≤ 120 then 30 else 60

/-- § 87 Abs 5 Z 1 und 2: gemeinsamer Grad oder Grad im Double-Degree-Programm zulässig (nicht geschuldet). Unter dem
    Mindestanteil ausgeschlossen (außer nach Abs 5a, `drei Partner` mit ausländischer Beteiligung: dann `offen`).
    * @key 20002128/p87/abs5/z1
    * @key 20002128/p87/abs5/z2 -/
def gemeinsamerGradZulaessig (studienumfang anteilAT : Nat) (dreiPartnerMitAusland : Bool) : Wertung :=
  if mindestAnteilAT studienumfang ≤ anteilAT then .ja else if dreiPartnerMitAusland then .offen else .nein

/-- § 87 Abs 7 Satz 1: Dem Verleihungsbescheid ist ein Anhang (Diploma Supplement) anzuschließen.
    * @key 20002128/p87/abs7/satz1 -/
def anhang (bescheid : Bool) : List String := if bescheid then ["Diploma Supplement"] else []

/-! ## Führung (§ 88) -/

/-- § 88 Abs 1 Satz 1: Recht zur Führung eines Grades, den eine anerkannte inländische oder ausländische postsekundäre
    Einrichtung verliehen hat. Ist die Einrichtung nicht anerkannt, sagt § 88 nichts Positives (`offen`).
    * @key 20002128/p88/abs1/satz1 -/
def darfFuehren (einrichtungAnerkannt : Bool) : Wertung := if einrichtungAnerkannt then .ja else .offen

/-- § 88 Abs 1 Satz 2: Von mehreren Graden aus einem Double-Degree-Programm (§ 87 Abs 5 Z 2) darf nur einer geführt
    werden.
    * @key 20002128/p88/abs1/satz2 -/
def fuehrbareGrade (ausDoubleDegree : Bool) (verliehen : Nat) : Nat := if ausDoubleDegree then min verliehen 1 else verliehen

/-- Herkunft der Einrichtung für die Eintragung in Urkunden. -/
inductive Sitz where
  | inland
  | euOderEwr
  | drittstaat
  deriving DecidableEq, Repr

/-- § 88 Abs 1a Satz 1 und 2: Recht, den Grad abgekürzt in öffentliche Urkunden eintragen zu lassen: inländische oder
    anerkannte Einrichtung einer (auch ehemaligen) Vertragspartei des EU-Beitrittsvertrages oder des EWR. Für andere
    Staaten gibt § 88 Abs 1a kein Recht.
    * @key 20002128/p88/abs1a/satz1
    * @key 20002128/p88/abs1a/satz2 -/
def eintragungVerlangbar (sitz : Sitz) (anerkannt : Bool) : Bool :=
  match sitz with
  | .inland => true
  | .euOderEwr => anerkannt
  | .drittstaat => false

/-- Grundform eines Grades für die Stellung beim Namen; Fachzusatz und geschlechtsspezifischer Zusatz („a“, „in“, „x“)
    ändern sie nicht. -/
inductive Grundform where
  | mag
  | dr
  /-- „Dipl.-Ing.“ oder „DI“. -/
  | dipIng
  /-- Alle übrigen akademischen Grade, etwa BSc, MSc oder PhD. -/
  | andere
  deriving DecidableEq, Repr

/-- § 88 Abs 2: Steht der Grad vor dem Namen? „Mag.“, „Dr.“ und „Dipl.-Ing.“ („DI“) ja, die übrigen nach dem Namen.
    Zur Beisetzung „(FH)“ siehe Annahmen.
    * @key 20002128/p88/abs2 -/
def vorDemNamen : Grundform → Bool
  | .mag | .dr | .dipIng => true
  | .andere => false

/-! ## Widerruf (§ 89) -/

/-- Gründe, mit denen ein Grad erschlichen worden sein kann. -/
structure Erschleichung where
  /-- lit a: gefälschte Zeugnisse. -/
  zeugnisseGefaelscht : Wertung
  /-- lit b: gefälschte Urkunden. -/
  urkundenGefaelscht : Wertung
  /-- lit c: unerlaubte Hilfsmittel, Ghostwriting oder erfundene Daten (§ 2a Abs 3 Z 2, 3 und 5 HS-QSG), schwerwiegend. -/
  anderesFehlverhalten : Wertung
  /-- lit c: Plagiat (§ 2a Abs 3 Z 4 HS-QSG), schwerwiegend. -/
  plagiat : Wertung
  deriving DecidableEq, Repr

/-- Wo das Plagiat liegt. -/
inductive Plagiatsort where
  | bachelorDiplomOderMasterarbeit
  | dissertationOderAnderes
  deriving DecidableEq, Repr

/-- Folge eines Widerrufsverfahrens. -/
inductive Widerruf where
  /-- Der Bescheid ist aufzuheben und einzuziehen (bei Erweiterungsstudien das Zeugnis für nichtig zu erklären). -/
  | aufzuheben
  /-- § 89 Abs 2: nach zehn Jahren wegen Plagiats nicht mehr zulässig. -/
  | unzulaessig
  /-- Die Aufzählung ist nicht abschließend oder ein Merkmal ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Beginn der heutigen Fassung des § 89. -/
def fassung89 : Datum := ⟨2024, 5, 1⟩

/-- § 89 Abs 2: Ob wegen Plagiats in einer Bachelor-, Diplom- oder Masterarbeit am Tag `aufhebung` noch aufgehoben werden
    darf: innerhalb von zehn Jahren ab der Beurteilung der Arbeit. Am Ende auf einem freien Tag `offen`.
    * @key 20002128/p89/abs2 -/
def innerhalbZehnJahren (beurteilung aufhebung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (beurteilung.plusJahre 10) aufhebung

/-- § 89 Abs 1 und 2: Widerruf eines inländischen Grades oder einer akademischen Bezeichnung (auch eines
    Abschlusszeugnisses eines Erweiterungsstudiums). `beurteilung` ist der Tag der Beurteilung der Arbeit, `tag` der Tag
    der Aufhebung; `erweiterung`: Erweiterungsstudium, für das Abs 2 (Verleihungsbescheid) nichts sagt. Innerhalb von zehn
    Jahren ist auch dessen Zeugnis für nichtig zu erklären; danach bleibt es offen.
    * @key 20002128/p89/abs1/satz1
    * @key 20002128/p89/abs1/lita
    * @key 20002128/p89/abs1/litb
    * @key 20002128/p89/abs1/litc
    * @key 20002128/p89/abs1/s1/satz1
    * @key 20002128/p89/abs1/s1/satz2 -/
def widerruf (e : Erschleichung) (ort : Plagiatsort) (erweiterung : Bool) (beurteilung tag : Datum) : Widerruf :=
  if Datum.lt tag fassung89 then .offen
  else if Wertung.oder (Wertung.oder e.zeugnisseGefaelscht e.urkundenGefaelscht) e.anderesFehlverhalten = .ja then
    .aufzuheben
  else if e.plagiat = .ja then
    match ort with
    | .dissertationOderAnderes => .aufzuheben
    | .bachelorDiplomOderMasterarbeit =>
        match innerhalbZehnJahren beurteilung tag with
          | .ja => .aufzuheben
          | .nein =>
              if erweiterung then .offen
              else if Wertung.oder (Wertung.oder e.zeugnisseGefaelscht e.urkundenGefaelscht) e.anderesFehlverhalten = .nein
                then .unzulaessig else .offen
          | .offen => .offen
  else .offen

/-! ## Sätze und Beispiele -/

/-- Keine der Fälschungen und kein anderes Fehlverhalten, aber Plagiat. -/
def nurPlagiat : Erschleichung := ⟨.nein, .nein, .nein, .ja⟩

/-- Befund: Die Zehnjahresgrenze trifft das Plagiat in der Arbeit; Ghostwriting bleibt auch danach ein Grund. -/
theorem zehnjahresgrenze_nur_plagiat :
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2035, 6, 5⟩ = .unzulaessig ∧
    widerruf { nurPlagiat with anderesFehlverhalten := .ja } .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2045, 6, 1⟩ =
      .aufzuheben := by
  decide +kernel

/-- Befund: Für die Dissertation gibt es keine Zeitgrenze. -/
theorem dissertation_ohne_grenze :
    widerruf nurPlagiat .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2060, 6, 1⟩ = .aufzuheben := by
  decide +kernel

/-- Befund: Liegt keiner der genannten Gründe vor, bleibt es `offen`, weil die Aufzählung nicht abschließend ist. -/
theorem andere_erschleichung_offen :
    widerruf ⟨.nein, .nein, .nein, .nein⟩ .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2027, 6, 1⟩ = .offen := by
  decide

/-- Befund: „Mag.“, „Dr.“ und „DI“ stehen voran, die übrigen Grade nach dem Namen. -/
theorem mag_dr_di_voran :
    vorDemNamen .mag = true ∧ vorDemNamen .dr = true ∧ vorDemNamen .dipIng = true ∧ vorDemNamen .andere = false := by
  decide

/-- Beispiele zum Widerruf: Grenztag (2. 6. 2035 ist ein Samstag), Übergang, offene Merkmale, Erweiterungsstudium. -/
example :
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2035, 6, 1⟩ = .aufzuheben ∧
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2035, 6, 2⟩ = .aufzuheben ∧
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2035, 6, 3⟩ = .offen ∧
    widerruf ⟨.ja, .nein, .nein, .nein⟩ .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2027, 1, 1⟩ = .aufzuheben ∧
    widerruf ⟨.nein, .ja, .nein, .nein⟩ .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2027, 1, 1⟩ = .aufzuheben ∧
    widerruf ⟨.ja, .nein, .nein, .nein⟩ .dissertationOderAnderes false ⟨2015, 6, 2⟩ ⟨2024, 4, 30⟩ = .offen ∧
    widerruf ⟨.ja, .nein, .nein, .nein⟩ .dissertationOderAnderes false ⟨2015, 6, 2⟩ ⟨2024, 5, 1⟩ = .aufzuheben ∧
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit true ⟨2025, 6, 2⟩ ⟨2027, 1, 1⟩ = .aufzuheben ∧
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit true ⟨2025, 6, 2⟩ ⟨2035, 6, 1⟩ = .aufzuheben ∧
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit true ⟨2025, 6, 2⟩ ⟨2035, 6, 3⟩ = .offen ∧
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit true ⟨2025, 6, 2⟩ ⟨2040, 1, 1⟩ = .offen ∧
    widerruf { nurPlagiat with zeugnisseGefaelscht := .offen } .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩
      ⟨2045, 1, 1⟩ = .offen ∧
    widerruf { nurPlagiat with plagiat := .offen } .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2027, 1, 1⟩ = .offen := by
  decide +kernel

/-- Beispiele zu den Voraussetzungen der Verleihung. -/
example :
    voraussetzungenErfuellt .bachelor true false = true ∧ voraussetzungenErfuellt .bachelor false true = false ∧
    voraussetzungenErfuellt .master true false = false ∧ voraussetzungenErfuellt .master true true = true ∧
    voraussetzungenErfuellt .diplom true true = true ∧ voraussetzungenErfuellt .doktorat true false = false ∧
    voraussetzungenErfuellt .erweiterung true true = false ∧
    kombinierteGrade true false false = (true, false) ∧ kombinierteGrade false true true = (false, true) ∧
    kombinierteGrade true true false = (true, false) := by
  decide

/-- Beispiele zur Verleihungsfrist (Monat, Wochenende). -/
example :
    verleihungsfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = .ja ∧ verleihungsfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = .nein ∧
    verleihungsfrist ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen ∧ verleihungsfrist ⟨2027, 1, 30⟩ ⟨2027, 2, 28⟩ = .ja ∧
    verleihungsfrist ⟨2027, 1, 30⟩ ⟨2027, 3, 1⟩ = .offen := by
  decide +kernel

/-- Beispiele zu Lehrgangsgraden, Bezeichnungen und Bescheiden. -/
example :
    zulaessigeKurzformen .bachelor .nein = some ["BA (CE)", "BSc (CE)", "BEng (CE)", "BPr"] ∧
    zulaessigeKurzformen .master .nein = some ["MA (CE)", "MSc (CE)", "MEng (CE)", "MPr"] ∧
    zulaessigeKurzformen .businessAdministration .ja = some ["MBA"] ∧ zulaessigeKurzformen .businessAdministration .offen = none ∧
    zulaessigeKurzformen .executiveBusinessAdministration .ja = some ["EMBA"] ∧
    zulaessigeKurzformen .executiveBusinessAdministration .nein = none ∧ zulaessigeKurzformen .recht .ja = some ["LL.M."] ∧
    zulaessigeKurzformen .recht .nein = none ∧ akademischeBezeichnung 59 = .nein ∧ akademischeBezeichnung 60 = .offen ∧
    bescheidAngaben = [.name, .geburtsdatumUndStaatsangehoerigkeit, .studium, .grad] ∧
    neuerBescheid true true = .ja ∧ neuerBescheid false true = .offen ∧ neuerBescheid true false = .offen ∧
    verleihungen 0 true = 1 ∧ verleihungen 1 true = 2 ∧ verleihungen 1 false = 1 ∧ anhang true = ["Diploma Supplement"] ∧ anhang false = [] := by
  decide

/-- Beispiele zu gemeinsamen Programmen und zur Führung. -/
example :
    gemeinsamerGradZulaessig 120 30 false = .ja ∧ gemeinsamerGradZulaessig 120 29 false = .nein ∧
    gemeinsamerGradZulaessig 121 59 false = .nein ∧ gemeinsamerGradZulaessig 121 60 false = .ja ∧
    gemeinsamerGradZulaessig 180 30 true = .offen ∧ darfFuehren true = .ja ∧ darfFuehren false = .offen ∧
    fuehrbareGrade true 2 = 1 ∧ fuehrbareGrade false 2 = 2 ∧ fuehrbareGrade true 0 = 0 ∧
    eintragungVerlangbar .inland false = true ∧ eintragungVerlangbar .euOderEwr true = true ∧
    eintragungVerlangbar .euOderEwr false = false ∧ eintragungVerlangbar .drittstaat true = false := by
  decide

/-- Randbeispiel: Bescheid am Tag der Erfüllung. -/
example : verleihungsfrist ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja := by
  decide +kernel

end AustrianLawLean.UG.Grade
