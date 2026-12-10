import AustrianLawLean.IFG.Pflicht

/-!
# Umweltinformationen und informationspflichtige Stellen (§§ 1, 2, 3 UIG; Vergleich mit §§ 1, 13 IFG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 1 (`NOR40062552`), § 2 (`NOR40062553`),
§ 3 (`NOR40062554`); B-VG Art 22a (`NOR40260260`), IFG § 1 (`NOR40260535`), § 13 (`NOR40260547`).

Zitate:
* **§ 1 UIG:** „Ziel dieses Bundesgesetzes ist die Information der Öffentlichkeit über die Umwelt,
  insbesondere durch 1. Gewährleistung des Rechts auf Zugang zu den bei den informationspflichtigen
  Stellen vorhandenen oder für diese bereitgehaltenen Umweltinformationen; 2. Förderung der
  systematischen und umfassenden Verfügbarkeit und Verbreitung von Umweltinformationen. Zu diesem
  Zweck werden, nach Maßgabe vorhandener Mittel, bevorzugt elektronische Kommunikationsmittel
  eingesetzt.“
* **§ 2 UIG:** „Umweltinformationen sind sämtliche Informationen in schriftlicher, visueller,
  akustischer, elektronischer oder sonstiger materieller Form über 1. den Zustand von
  Umweltbestandteilen wie Luft und Atmosphäre, Wasser, Boden, Land, Landschaft und natürliche
  Lebensräume einschließlich Berggebiete, Feuchtgebiete, Küsten und Meeresgebiete, die Artenvielfalt
  und ihre Bestandteile, einschließlich genetisch veränderter Organismen, sowie die Wechselwirkungen
  zwischen diesen Bestandteilen; 2. Faktoren wie Stoffe, Energie, Lärm und Strahlung oder Abfall
  einschließlich radioaktiven Abfalls, Emissionen, Ableitungen oder sonstiges Freisetzen von Stoffen
  oder Organismen in die Umwelt, die sich auf die in Z 1 genannten Umweltbestandteile auswirken oder
  wahrscheinlich auswirken; 3. Maßnahmen (einschließlich Verwaltungsmaßnahmen), wie zB Politiken,
  Gesetze, Pläne und Programme, Verwaltungsakte, Umweltvereinbarungen und Tätigkeiten, die sich auf
  die in den Z 1 und 2 genannten Umweltbestandteile und -faktoren auswirken oder wahrscheinlich
  auswirken, sowie Maßnahmen oder Tätigkeiten zu deren Schutz; 4. Berichte über die Umsetzung des
  Umweltrechts; 5. Kosten/Nutzen-Analysen und sonstige wirtschaftliche Analysen und Annahmen, die im
  Rahmen der in Z 3 genannten Maßnahmen und Tätigkeiten verwendet werden; 6. den Zustand der
  menschlichen Gesundheit und Sicherheit einschließlich – soweit diesbezüglich von Bedeutung –
  Kontamination der Lebensmittelkette, Bedingungen für menschliches Leben sowie Kulturstätten und
  Bauwerke in dem Maße, in dem sie vom Zustand der in Z 1 genannten Umweltbestandteile oder – durch
  diese Bestandteile – von den in den Z 2 und 3 aufgeführten Faktoren, Maßnahmen oder Tätigkeiten
  betroffen sind oder sein können.“
* **§ 3 Abs 1 UIG:** „Informationspflichtige Stellen im Sinne dieses Bundesgesetzes sind – soweit sich
  die Umweltinformationen auf Angelegenheiten beziehen, die in Gesetzgebung Bundessache sind – 1.
  Verwaltungsbehörden und unter deren sachlicher Aufsicht stehende sonstige Organe der Verwaltung,
  die durch Gesetz oder innerstaatlich unmittelbar wirksamen internationalen Rechtsakt übertragene
  Aufgaben der öffentlichen Verwaltung wahrnehmen, sowie diesen zur Verfügung stehende gesetzlich
  eingerichtete Beratungsorgane; 2. Organe von Gebietskörperschaften, soweit sie Aufgaben der
  Privatwirtschaftsverwaltung des Bundes besorgen; 3. juristische Personen öffentlichen Rechts,
  sofern sie durch Gesetz übertragene Aufgaben der öffentlichen Verwaltung einschließlich bestimmter
  Pflichten, Tätigkeiten oder Dienstleistungen im Zusammenhang mit der Umwelt ausüben; 4. natürliche
  oder juristische Personen privaten Rechts, die unter der Kontrolle einer der in Z 1, Z 2 oder Z 3
  genannten Stellen im Zusammenhang mit der Umwelt öffentliche Aufgaben ausüben oder öffentliche
  Dienstleistungen erbringen.“
* **§ 3 Abs 2 UIG:** „Kontrolle im Sinne des Abs. 1 Z 4 liegt vor, wenn 1. die natürliche oder
  juristische Person bei Ausübung öffentlicher Aufgaben oder bei Erbringung öffentlicher
  Dienstleistungen der Aufsicht der in Abs. 1 Z 1, Z 2 oder Z 3 genannten Stellen unterliegt oder
  2. eine oder mehrere der in Abs. 1 Z 1, Z 2 oder Z 3 genannten Stellen aufgrund von Eigentum,
  finanzieller Beteiligung oder der für die juristische Person einschlägigen Vorschriften unmittelbar
  oder mittelbar einen beherrschenden Einfluss ausüben kann.“
* **§ 3 Abs 3 UIG:** „Die Ausübung eines beherrschenden Einflusses wird vermutet, wenn eine der in
  Abs. 1 Z 1 bis 3 genannten Stellen unmittelbar oder mittelbar 1. die Mehrheit des gezeichneten
  Kapitals besitzt oder 2. über die Mehrheit der mit den Anteilen verbundenen Stimmrechte verfügt
  oder 3. mehr als die Hälfte der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans
  bestellen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §3" --gericht Vwgh` (vier Treffer, alle gelesen) sowie `ris.py judikatur "UIG §8" --gericht Vwgh`
und `"UIG §6" --gericht Vwgh`.
* **VwGH Ra 2022/07/0216** (ECLI:AT:VWGH:2023:RA2022070216.L01), Rechtssatz: Nach § 3 Abs 1 UIG sind
  organisatorisch sowohl bundes- als auch landesgesetzlich eingerichtete Behörden und staatliche
  Stellen informationspflichtig, funktionell jedoch nur, soweit sich die angefragten
  Umweltinformationen auf Angelegenheiten in Gesetzgebungskompetenz des Bundes beziehen
  (`landesorgan_mit_bundeskompetenz_pflichtig`, `ohne_bundeskompetenz_nicht_uig`). Der zweite Rechtssatz
  (ECLI:AT:VWGH:2023:RA2022070216.L02) wendet das auf Auskunftsbegehren nach dem BiozidG 2000 an
  (Kompetenzgrundlage Art 10 Abs 1 Z 8 bzw. Z 12 B-VG): Das Verwaltungsgericht ging zu Unrecht davon aus,
  dass sie nur nach dem Krnt. ISG 2005 und nicht „(auch)“ nach dem UIG 1993 zu beurteilen sind. Was bei
  fehlender Bundeskompetenz gilt, sagen beide Rechtssätze nicht; nach dem Wortlaut des § 3 Abs 1 gilt das
  Bundes-UIG dann nicht, welches Landesrecht stattdessen anzuwenden ist, ist nicht modelliert.
* **VwGH Ra 2019/07/0021** (ECLI:AT:VWGH:2019:RA2019070021.L01), Rechtssatz: Unter „Politiken“ (§ 2 Z 3
  UIG) werden Absichtserklärungen mit langfristigen Zielvorgaben verstanden, aber auch legistische
  Vorhaben. Dass auch Stellungnahmen von Ministerien dazu unter die RL 2003/4/EG fallen, leitet der
  Rechtssatz aus der Rechtsprechung des EuGH ab (14. 2. 2012, Flachglas Torgau, C-204/09): Die Entscheidung
  setze voraus, dass Stellungnahmen im Gesetzgebungsverfahren „(zumindest abstrakt)“ Umweltinformationen sein
  können. Das Modell kennt dafür nur die Kategorie `z3Massnahmen` (`politiken_z3_erfasst`), keine
  eigene Art „Stellungnahme“.
* **VwGH Ro 2017/07/0026** (ECLI:AT:VWGH:2018:RO2017070026.J15), Rechtssatz: § 3 Abs 1 Z 1 UIG geht bei
  den Verwaltungsbehörden und den sonstigen Organen der Verwaltung von einem funktionellen Organbegriff
  aus, der an die Betrauung mit einer Aufgabe der Bundesverwaltung anknüpft; erfasst sind auch ausgegliederte
  Rechtsträger oder Private, denen Hoheitsgewalt übertragen ist (Beliehene), und in Dienst genommene
  Private. Das Modell nimmt Z 1 als Parameter (`behoerdeOderAufsichtsorgan`).
* **VwGH 99/04/0042** (ECLI:AT:VWGH:1999:1999040042.X02), Rechtssatz, zu § 2 UIG 1993 vor der Novelle
  BGBl. I Nr. 6/2005 (die RL 2003/4/EG umsetzt, vgl. VwGH 2006/07/0083, ECLI:AT:VWGH:2008:2006070083.X01):
  Die Angaben, ob eine Tätigkeit gewerbsmäßig im Sinn des § 1 Abs 2 GewO 1994 ist und ob für die Anlage eine
  Betriebsanlagengenehmigung nach §§ 74 f GewO 1994 erteilt wurde, sind für sich keine Umweltdaten; ob dem
  Bescheid Informationen zu entnehmen sind, die es sind, hängt von seinem Inhalt ab (konkrete Vorkehrungen
  zum Schutz des Grundwassers oder vor Lärm). Das Modell verallgemeinert das zu bloß abstrakten
  Rechtsfragen (`bloss_formale_rechtsfrage_keine_umweltinfo`); das ist eine Lesart (Analogie), nicht der
  Wortlaut des Rechtssatzes. Ob der Rechtssatz unter dem heutigen § 2 (Z 3: auch Verwaltungsakte und
  Tätigkeiten) im selben Umfang gilt, ist nicht entschieden.

## Befunde

* **Börsennotierte unter UIG pflichtig, unter IFG ausgenommen (`boersennotiert_unter_uig_trotz_ifg_ausnahme`):**
  Nach § 13 Abs 3 IFG sind börsennotierte Gesellschaften und abhängige Unternehmungen vom IFG stets
  ausgenommen (`IFG.Pflicht.boersennotiert_nie_informationspflichtig`). § 3 Abs 1 Z 4 UIG kennt im
  Wortlaut keine Börsenausnahme: Übt ein privates Unternehmen unter Kontrolle einer Stelle nach Z 1 bis 3
  öffentliche Aufgaben oder Dienstleistungen im Zusammenhang mit der Umwelt aus (Bundessache), ist es
  nach UIG informationspflichtig. Eine Entscheidung zur Börsennotierung im UIG fand sich im RIS nicht
  (Abfrage `UIG §3`, VwGH).
* **50 % gegen über 50 % Kapitalanteil (`fuenfzig_prozent_ifg_vs_uig`):** Die Rechnungshof-Schwelle
  des Art 22a Abs 3 Z 1 B-VG und § 14 Abs 1 Z 1 IFG greift schon bei mindestens 50 vH Beteiligung; die
  Eigentumsvermutung des § 3 Abs 3 Z 1 UIG verlangt die „Mehrheit“ (ab 51 vH bei ganzen Prozentpunkten).
  Bei genau 50 vH greift also die Vermutung nicht; dass dann keine Kontrolle vorliegt, folgt daraus nicht:
  Aufsicht, Stimmrechts- oder Organmehrheit oder sonstiger beherrschender Einfluss (§ 3 Abs 2) bleiben möglich
  (`kapitalmehrheit_grenze`). Beide Schwellen prüfen verschiedene Dinge: das IFG die Beteiligung an einer
  Unternehmung unter Rechnungshofkontrolle, das UIG die Vermutung eines beherrschenden Einflusses.
* **Organisatorisch Landesbehörde, funktionell UIG (`landesorgan_mit_bundeskompetenz_pflichtig`):**
  Auch ein landesgesetzlich eingerichtetes Organ fällt unter § 3 Abs 1 UIG, sobald die begehrte
  Umweltinformation eine Angelegenheit der Bundesgesetzgebung betrifft (VwGH Ra 2022/07/0216).

**Sätze, die nur eine Definition entfalten:** `ohne_bundeskompetenz_nicht_uig`,
`landesorgan_mit_bundeskompetenz_pflichtig`, `bloss_formale_rechtsfrage_keine_umweltinfo` und
`politiken_z3_erfasst` zeigen, dass `istUmweltinformation` und `informationspflichtig` so gebaut sind, wie
Wortlaut und Rechtssätze es vorgeben (Felder wie `landesorgan` oder `boersennotiertOderAbhaengig` haben
absichtlich keine Wirkung); sie beweisen keine neue Folgerung. Der Vergleich mit dem IFG
(`boersennotiert_unter_uig_trotz_ifg_ausnahme`, `fuenfzig_prozent_ifg_vs_uig`) stützt sich auf die
IFG-Seite (`IFG.Pflicht.Privat.informationspflichtig`) und ist dort nicht trivial.

**Annahmen:** (1) Kapital- und Stimmrechtsanteile sind in ganzen Prozentpunkten (`Nat`), die Mehrheit
des Abs 3 Z 1 bis 3 bedeutet streng mehr als 50 % bzw. streng mehr als die Hälfte der Organmitglieder.
(2) Ob eine Angelegenheit in Gesetzgebung Bundessache fällt (Art 10 ff B-VG), ob eine Umweltaufgabe
vorliegt und ob die Vermutung des § 3 Abs 3 widerlegt ist, sind Parameter. (3) Der Anteil oder die
Mehrheit liegt bei einer Stelle nach Abs 1 Z 1 bis 3 (Einleitungssatz des Abs 3); das Modell fragt nicht, bei
welcher. (4) `informationspflichtig = false` heißt: nach den Parametern nicht nachgewiesen, nicht: sicher
nicht pflichtig: Kontrolle nach Abs 2 Z 2 kann auch ohne die Vermutung vorliegen
(`sonstBeherrschenderEinfluss`).

## Nicht modelliert

* Die neun Landes-Umweltinformationsgesetze bzw. Auskunftsgesetze für Angelegenheiten der
  Landesgesetzgebung (§ 3 Abs 1 Einleitungssatz), die genaue Abgrenzung nach Art 10 bis 15 B-VG.
* Wann genau eine Aufgabe „im Zusammenhang mit der Umwelt“ eine „öffentliche Aufgabe“ oder
  „öffentliche Dienstleistung“ darstellt (EuGH-Rechtsprechung zu Art 2 Z 2 Umweltinformations-RL).
* Der funktionelle Organbegriff des § 3 Abs 1 Z 1 (Beliehene, in Dienst genommene Private; VwGH Ro 2017/07/0026).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Begriff

open AustrianLawLean.IFG.Pflicht

/-- Die sechs Kategorien von Umweltinformationen nach § 2 Z 1 bis 6 UIG. -/
inductive UmweltinfoKategorie where
  /-- § 2 Z 1: Zustand von Umweltbestandteilen (Luft, Wasser, Boden, Landschaft, Artenvielfalt usw.). -/
  | z1Umweltbestandteile
  /-- § 2 Z 2: Faktoren (Stoffe, Energie, Lärm, Strahlung, Abfall, Emissionen, Ableitungen). -/
  | z2Faktoren
  /-- § 2 Z 3: Maßnahmen (Politiken, Gesetze, Pläne, Programme, Verwaltungsakte, Tätigkeiten). -/
  | z3Massnahmen
  /-- § 2 Z 4: Berichte über die Umsetzung des Umweltrechts. -/
  | z4Umsetzungsberichte
  /-- § 2 Z 5: Kosten/Nutzen-Analysen und sonstige wirtschaftliche Analysen und Annahmen zu Z 3. -/
  | z5KostenNutzen
  /-- § 2 Z 6: Zustand der menschlichen Gesundheit/Sicherheit, Kulturstätten, Bauwerke (umweltbedingt). -/
  | z6GesundheitKultur
  deriving DecidableEq, Repr

/-- Merkmale einer angefragten Aufzeichnung für die Einordnung nach § 2 UIG. -/
structure Gegenstand where
  /-- § 2 Eingangssatz: Information in schriftlicher, visueller, akustischer, elektronischer oder
      sonstiger materieller Form vorhanden. -/
  materielleForm : Bool := true
  /-- § 2 Z 1 bis 6: Einschlägige Umweltkategorie (`none`, wenn kein Umweltbezug nach Z 1 bis 6). -/
  kategorie : Option UmweltinfoKategorie
  /-- Lesart nach VwGH 99/04/0042 (zu § 2 vor der Novelle 2005): Nur eine abstrakte rechtliche
      Qualifikation ohne konkreten Umweltinhalt (der Rechtssatz nennt die Gewerbsmäßigkeit und das Vorliegen
      einer Betriebsanlagengenehmigung, ohne Frage nach Umweltauflagen); die Verallgemeinerung ist Analogie. -/
  blossAbstrakteRechtsfrage : Bool := false
  /-- § 3 Abs 1 Eingangssatz, VwGH Ra 2022/07/0216: Angelegenheit der Bundesgesetzgebung. -/
  bundeskompetenz : Bool := true
  deriving DecidableEq, Repr

/-- § 2 UIG mit VwGH 99/04/0042: Handelt es sich um eine Umweltinformation im Sinn des UIG? -/
def istUmweltinformation (g : Gegenstand) : Bool :=
  g.materielleForm && g.kategorie.isSome && !g.blossAbstrakteRechtsfrage

/-- Lesart nach VwGH 99/04/0042 (Definitionssatz, entfaltet `istUmweltinformation`): Wer das Feld
    `blossAbstrakteRechtsfrage` setzt, behauptet, dass es nur um die Gewerbsmäßigkeit oder das bloße Vorliegen
    einer Bewilligung ohne Umweltinhalt geht; dann ist es keine Umweltinformation. -/
theorem bloss_formale_rechtsfrage_keine_umweltinfo (g : Gegenstand)
    (h : g.blossAbstrakteRechtsfrage = true) :
    istUmweltinformation g = false := by
  simp [istUmweltinformation, h]

/-- Definitionssatz zu § 2 Z 3 UIG, VwGH Ra 2019/07/0021: Eine in materieller Form vorliegende Information der
    Kategorie `z3Massnahmen` (dazu zählen nach dem Rechtssatz Politiken und legistische Vorhaben) ist eine
    Umweltinformation. Ob der Gegenstand die Auswirkung auf Umweltbestandteile hat, die Z 3 verlangt, ist
    mit der Wahl der Kategorie vorausgesetzt (Parameter). -/
theorem politiken_z3_erfasst :
    istUmweltinformation { materielleForm := true, kategorie := some .z3Massnahmen,
                           blossAbstrakteRechtsfrage := false, bundeskompetenz := true } = true := by
  decide

/-- Eine natürliche oder juristische Person des Privatrechts (§ 3 Abs 1 Z 4, Abs 2, Abs 3 UIG). -/
structure PrivatStelle where
  /-- § 3 Abs 1 Z 4: Übt im Zusammenhang mit der Umwelt öffentliche Aufgaben aus oder erbringt
      öffentliche Dienstleistungen. -/
  umweltOeffentlicheAufgabe : Bool
  /-- § 3 Abs 2 Z 1: Unterliegt dabei der Aufsicht einer Stelle nach Z 1 bis 3. -/
  unterAufsicht : Bool := false
  /-- § 3 Abs 3 Z 1: Unmittelbarer oder mittelbarer Anteil am gezeichneten Kapital in ganzen Prozent. -/
  kapitalAnteilVH : Nat := 0
  /-- § 3 Abs 3 Z 2: Unmittelbarer oder mittelbarer Anteil an den Stimmrechten in ganzen Prozent. -/
  stimmrechtAnteilVH : Nat := 0
  /-- § 3 Abs 3 Z 3: Von öffentlichen Stellen bestellbare Organmitglieder. -/
  bestellbareOrganmitglieder : Nat := 0
  /-- § 3 Abs 3 Z 3: Gesamtzahl der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans. -/
  organmitgliederGesamt : Nat := 0
  /-- § 3 Abs 3: Widerlegung der gesetzlichen Vermutung beherrschenden Einflusses trotz Mehrheit. -/
  vermutungWiderlegt : Bool := false
  /-- § 3 Abs 2 Z 2: Anderweitig gegebener beherrschender Einfluss (Eigentum, Beteiligung,
      Vorschriften). -/
  sonstBeherrschenderEinfluss : Bool := false
  /-- Zum Vergleich mit § 13 Abs 3 IFG: Börsennotierte Gesellschaft oder von einer solchen beherrscht.
      Das UIG kennt diese Ausnahme nicht. -/
  boersennotiertOderAbhaengig : Bool := false
  deriving DecidableEq, Repr

/-- § 3 Abs 3 UIG: Vermutung der Ausübung eines beherrschenden Einflusses (Mehrheit = streng über 50 %
    bzw. streng mehr als die Hälfte der Organmitglieder). -/
def beherrschenderEinflussVermutet (p : PrivatStelle) : Bool :=
  decide (50 < p.kapitalAnteilVH) ||
  decide (50 < p.stimmrechtAnteilVH) ||
  (decide (0 < p.organmitgliederGesamt) &&
    decide (p.organmitgliederGesamt < 2 * p.bestellbareOrganmitglieder))

/-- § 3 Abs 2 UIG: Kontrolle im Sinn des § 3 Abs 1 Z 4 UIG (Aufsicht oder beherrschender Einfluss,
    vermutet nach Abs 3 sofern nicht widerlegt). -/
def kontrolle (p : PrivatStelle) : Bool :=
  p.unterAufsicht ||
  p.sonstBeherrschenderEinfluss ||
  (beherrschenderEinflussVermutet p && !p.vermutungWiderlegt)

/-- Organisatorisch erfasste Stellen nach § 3 Abs 1 Z 1 bis 4 UIG. -/
inductive Stelle where
  /-- § 3 Abs 1 Z 1: Verwaltungsbehörden (des Bundes oder eines Landes) und unter deren sachlicher
      Aufsicht stehende Verwaltungsorgane samt gesetzlich eingerichteten Beratungsorganen. -/
  | behoerdeOderAufsichtsorgan (landesorgan : Bool)
  /-- § 3 Abs 1 Z 2: Organe von Gebietskörperschaften bei Aufgaben der Privatwirtschaftsverwaltung des
      Bundes. -/
  | privatwirtschaftBund
  /-- § 3 Abs 1 Z 3: Juristische Personen öffentlichen Rechts (Übertragung durch Gesetz, umweltbezogene
      Aufgaben/Dienstleistungen). -/
  | juristischePersonOeffentlich (umweltAufgabeUebertragen : Bool)
  /-- § 3 Abs 1 Z 4: Natürliche oder juristische Person privaten Rechts unter Kontrolle. -/
  | privat (p : PrivatStelle)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 UIG: Ist die Stelle hinsichtlich dieses Gegenstands nach dem UIG informationspflichtig?
    Verlangt stets `bundeskompetenz = true` (VwGH Ra 2022/07/0216). -/
def informationspflichtig (s : Stelle) (bundeskompetenz : Bool) : Bool :=
  if !bundeskompetenz then false
  else match s with
    | .behoerdeOderAufsichtsorgan _ => true
    | .privatwirtschaftBund => true
    | .juristischePersonOeffentlich b => b
    | .privat p => p.umweltOeffentlicheAufgabe && kontrolle p

/-- § 3 Abs 3 Z 1 UIG: Grenze für die Kapitalmehrheit liegt bei streng über 50 vH (anders als die
    50-vH-Schwelle in Art 22a Abs 3 Z 1 B-VG / § 14 Abs 1 Z 1 IFG): 50 vH vermutet keinen
    beherrschenden Einfluss, 51 vH vermutet ihn. -/
theorem kapitalmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := true }
    beherrschenderEinflussVermutet { basis with kapitalAnteilVH := 50 } = false ∧
    beherrschenderEinflussVermutet { basis with kapitalAnteilVH := 51 } = true := by
  decide

/-- § 3 Abs 3 Z 3 UIG: Grenze bei sechs Organmitgliedern: 3 Bestellungsrechte sind die Hälfte (keine
    Mehrheit), 4 von 6 begründen die Vermutung („mehr als die Hälfte“). -/
theorem organmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := true, organmitgliederGesamt := 6 }
    beherrschenderEinflussVermutet { basis with bestellbareOrganmitglieder := 3 } = false ∧
    beherrschenderEinflussVermutet { basis with bestellbareOrganmitglieder := 4 } = true := by
  decide

/-- Definitionssatz zu § 3 Abs 1 Einleitungssatz UIG: Fehlt die Bundesgesetzgebungskompetenz, ist das
    Bundes-UIG nicht anwendbar (keine Informationspflicht nach § 3 Abs 1 UIG). VwGH Ra 2022/07/0216 bestätigt
    den Anknüpfungspunkt; was bei fehlender Bundeskompetenz gilt, sagt der Rechtssatz nicht. -/
theorem ohne_bundeskompetenz_nicht_uig (s : Stelle) :
    informationspflichtig s false = false := by
  simp [informationspflichtig]

/-- Befund (VwGH Ra 2022/07/0216 L01): Auch ein organisatorisch landesgesetzliches Verwaltungsorgan ist
    nach § 3 Abs 1 Z 1 UIG informationspflichtig, sobald die Information Bundessache betrifft. Im Modell hat das
    Feld `landesorgan` keine Wirkung; das ist die Aussage des Rechtssatzes (der Satz entfaltet
    `informationspflichtig`). -/
theorem landesorgan_mit_bundeskompetenz_pflichtig :
    informationspflichtig (.behoerdeOderAufsichtsorgan true) true = true ∧
    informationspflichtig (.behoerdeOderAufsichtsorgan true) false = false := by
  decide

/-- Befund (§ 3 Abs 1 Z 4 UIG vs. § 13 Abs 3 IFG): Ein börsennotiertes Energie- oder Verkehrsunternehmen
    unter mehrheitlicher öffentlicher Kapitalbeteiligung (60 vH) mit Umwelt-Dienstleistung in
    Bundessache ist nach § 13 Abs 3 IFG ausgenommen, nach § 3 Abs 1 Z 4 UIG jedoch
    informationspflichtig, sofern die Kontrolle nach § 3 Abs 2 und 3 besteht (hier die Vermutung bei
    Kapitalmehrheit, nicht widerlegt). Auf der UIG-Seite wirkt nur, dass `boersennotiertOderAbhaengig`
    dort keine Rolle spielt (der Wortlaut kennt keine Börsenausnahme); die IFG-Seite folgt aus § 13 Abs 3
    IFG. -/
theorem boersennotiert_unter_uig_trotz_ifg_ausnahme :
    let uigPrivat : PrivatStelle :=
      { umweltOeffentlicheAufgabe := true, kapitalAnteilVH := 60, boersennotiertOderAbhaengig := true }
    let ifgPrivat : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
        beteiligungVH := 60, boersennotiertOderAbhaengig := true }
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgPrivat = false ∧
    informationspflichtig (.privat uigPrivat) true = true := by
  decide

/-- Befund (Art 22a Abs 3 Z 1 B-VG vs. § 3 Abs 3 Z 1 UIG): Bei genau 50 vH Beteiligung unter
    Rechnungshofkontrolle greift das IFG bereits über die 50-vH-Regel; im UIG reicht ein bloßer
    50-vH-Kapitalanteil für die gesetzliche Vermutung des § 3 Abs 3 Z 1 noch nicht (erst ab 51 vH). `false`
    heißt hier: Die Vermutung greift nicht und die Parameter nennen keinen anderen Grund; Aufsicht, Stimmrechts-
    oder Organmehrheit oder sonstiger beherrschender Einfluss nach Abs 2 Z 2 bleiben möglich. -/
theorem fuenfzig_prozent_ifg_vs_uig :
    let ifg50 : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 50 }
    let uig50 : PrivatStelle :=
      { umweltOeffentlicheAufgabe := true, kapitalAnteilVH := 50 }
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifg50 = true ∧
    informationspflichtig (.privat uig50) true = false := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang von `informationspflichtig` und jede Variante von `Stelle` wird
    erreicht. -/
example :
    informationspflichtig (.behoerdeOderAufsichtsorgan false) true = true ∧
    informationspflichtig .privatwirtschaftBund true = true ∧
    informationspflichtig (.juristischePersonOeffentlich true) true = true ∧
    informationspflichtig (.juristischePersonOeffentlich false) true = false ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := false, unterAufsicht := true }) true = false ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := true, unterAufsicht := true }) true = true := by
  decide

end AustrianLawLean.UIG.Begriff
