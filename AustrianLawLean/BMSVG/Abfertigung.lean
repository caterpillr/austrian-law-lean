import AustrianLawLean.Grundlagen.MaterielleFrist
/-!
# Abfertigung neu: Beitrag, Anspruch und Verfügung (§§ 6, 14, 17, 46 BMSVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Betriebliches Mitarbeiter- und
Selbständigenvorsorgegesetz (BMSVG) § 6 (`NOR40268888`), § 14 (`NOR40270655`), § 17
(`NOR40168637`), § 46 (`NOR40094128`).

Zitate:
* **§ 6 Abs 1 BMSVG:** „Der Arbeitgeber hat für den Arbeitnehmer ab dem Beginn des
  Arbeitsverhältnisses einen laufenden Beitrag in Höhe von 1,53 vH des monatlichen Entgelts sowie
  allfälliger Sonderzahlungen an den für den Arbeitnehmer zuständigen Träger der Krankenversicherung
  nach Maßgabe des § 58 Abs. 1 bis 6 des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr.
  189/1955, zur Weiterleitung an die BV-Kasse zu überweisen, sofern das Arbeitsverhältnis länger als
  einen Monat dauert. Der erste Monat ist jedenfalls beitragsfrei. Wird innerhalb eines Zeitraumes von
  zwölf Monaten ab dem Ende eines Arbeitsverhältnisses mit dem selben Arbeitgeber erneut ein
  Arbeitsverhältnis geschlossen, setzt die Beitragspflicht mit dem ersten Tag dieses
  Arbeitsverhältnisses ein.“
* **§ 14 Abs 1 BMSVG:** „Der Anwartschaftsberechtigte hat bei Beendigung des Arbeitsverhältnisses
  gegen die BV-Kasse Anspruch auf eine Abfertigung.“
* **§ 14 Abs 2 Satz 1 BMSVG:** „Der Anspruch auf eine Verfügung nach § 17 Abs. 1 über die Abfertigung
  besteht nicht bei Beendigung des Arbeitsverhältnisses 1. durch Kündigung durch den
  Anwartschaftsberechtigten, ausgenommen bei Kündigung während einer Teilzeitbeschäftigung nach dem
  MSchG oder dem Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989, 2. durch verschuldete Entlassung, 3.
  durch unberechtigten vorzeitigen Austritt, oder 4. sofern noch keine drei Einzahlungsjahre (36
  Beitragsmonate) seit der ersten Beitragszahlung gemäß § 6 oder § 7 nach der erstmaligen Aufnahme der
  Erwerbstätigkeit im Rahmen eines Arbeitsverhältnisses oder der letztmaligen Verfügung (ausgenommen
  Verfügungen nach § 17 Abs. 1 Z 2 oder Z 3 oder Abs. 2a) über eine Abfertigung vergangen sind.“
* **§ 14 Abs 3 BMSVG:** „Die Verfügung über diese Abfertigung (Abs. 2) kann vom
  Anwartschaftsberechtigten erst bei Anspruch auf Verfügung über eine Abfertigung bei Beendigung
  eines oder mehrerer darauf folgender Arbeitsverhältnisse verlangt werden.“
* **§ 14 Abs 4 BMSVG:** „Die Verfügung über die Abfertigung kann, sofern der Arbeitnehmer in keinem
  Arbeitsverhältnis steht, jedenfalls verlangt werden 1. ab der Inanspruchnahme einer Eigenpension aus
  der gesetzlichen Pensionsversicherung oder gleichartigen Rechtsvorschriften der Mitgliedstaaten des
  Europäischen Wirtschaftsraumes (Zeitpunkt der Zustellung des rechtskräftigen Bescheides), oder 2.
  nach Vollendung des Anfallsalters für die vorzeitige Alterspension aus der gesetzlichen
  Pensionsversicherung oder nach Vollendung des Anfallsalters für die Korridorpension nach § 4 Abs. 2
  des Allgemeinen Pensionsgesetzes – APG, BGBl. I Nr. 142/2004, wenn dieses Anfallsalter zum
  Zeitpunkt der Beendigung des Arbeitsverhältnisses niedriger ist als das Anfallsalter für die
  vorzeitige Alterspension aus der gesetzlichen Pensionsversicherung oder gleichartigen
  Rechtsvorschriften der Mitgliedstaaten des Europäischen Wirtschaftsraumes oder 3. wenn für den
  Arbeitnehmer seit mindestens fünf Jahren keine Beiträge nach diesem Bundesgesetz oder gleichartigen
  österreichischen Rechtsvorschriften zu leisten sind.“
* **§ 14 Abs 5 Satz 1 und 2 BMSVG:** „Bei Beendigung des Arbeitsverhältnisses durch den Tod des
  Anwartschaftsberechtigten gebührt die Abfertigung unabhängig vom Vorliegen der Voraussetzungen nach
  Abs. 2 dem Ehegatten oder dem eingetragenen Partner sowie den Kindern (Wahl-, Pflege- und
  Stiefkinder) des Anwartschaftsberechtigten zu gleichen Teilen, sofern für diese Kinder zum
  Zeitpunkt des Todes des Anwartschaftsberechtigten Familienbeihilfe gemäß § 2 des
  Familienlastenausgleichsgesetzes (FLAG), BGBl. Nr. 376/1967 bezogen wird. Die anspruchsberechtigten
  Personen können nur die Auszahlung der Abfertigung verlangen.“
* **§ 14 Abs 4a BMSVG:** „Besteht bei Beendigung eines Arbeitsverhältnisses, das nach Inanspruchnahme
  einer Eigenpension aus einer gesetzlichen Pensionsversicherung oder gleichartigen Rechtsvorschriften
  der Mitgliedstaaten des Europäischen Wirtschaftsraumes begründet wurde, Anspruch auf eine
  Abfertigung, kann nur noch eine Verfügung nach § 17 Abs. 1 Z 1 oder 4 über die Abfertigung verlangt
  werden, ohne dass die in Abs. 2 festgelegten Voraussetzungen für die Verfügung über die Abfertigung
  vorliegen müssen. Gleiches gilt bei Beendigung eines geringfügigen Beschäftigungsverhältnisses gemäß
  § 5 Abs. 2 ASVG nach der Inanspruchnahme einer Eigenpension aus einer gesetzlichen
  Pensionsversicherung oder gleichartigen Rechtsvorschriften der Mitgliedstaaten des Europäischen
  Wirtschaftsraumes, das vor diesem Zeitpunkt begründet wurde.“
* **§ 17 Abs 1 BMSVG:** „Nach Beendigung des Arbeitsverhältnisses kann der Anwartschaftsberechtigte,
  ausgenommen in den in § 14 Abs. 2 genannten Fällen, 1. die Auszahlung der gesamten Abfertigung als
  Kapitalbetrag verlangen; 2. die Weiterveranlagung der gesamten Abfertigung bis zum Vorliegen der
  Voraussetzungen des Abs. 3 weiterhin in der BV-Kasse verlangen; 3. die Übertragung der gesamten
  Abfertigung in die BV-Kasse des neuen Arbeitgebers oder in eine für die Selbständigenvorsorge
  ausgewählte BV-Kasse verlangen; 4. die Überweisung der gesamten Abfertigung a) an ein
  Versicherungsunternehmen, bei dem der Arbeitnehmer bereits Versicherter im Rahmen einer
  betrieblichen Kollektivversicherung […] oder b) an eine Pensionskasse oder an eine Einrichtung im
  Sinne des § 5 Z 4 des Pensionskassengesetzes (PKG) […] verlangen.“
* **§ 17 Abs 2 Satz 1 BMSVG:** „Gibt der Anwartschaftsberechtigte die Erklärung über die Verwendung
  des Abfertigungsbetrages nicht binnen sechs Monaten nach Beendigung des Arbeitsverhältnisses oder
  nach den sich aus § 14 Abs. 4 Z 2 oder 3 ergebenden Zeitpunkten ab, ist der Abfertigungsbetrag
  weiter zu veranlagen.“
* **§ 17 Abs 2a Satz 1 BMSVG:** „Der Anwartschaftsberechtigte kann, auch wenn die Voraussetzungen des
  § 14 Abs. 2 für eine Verfügung über die Abfertigung nicht vorliegen, sowie nach einer Verfügung im
  Sinne des Abs. 1 Z 2 (abweichend von Abs. 2) eine Verfügung über die gesamte Abfertigung in der
  jeweiligen BV-Kasse im Sinne des Abs. 1 Z 3 verlangen, wenn die Abfertigungsanwartschaft seit der
  Beendigung des Arbeitsverhältnisses mindestens drei Jahre beitragsfrei gestellt ist.“
* **§ 46 Abs 1 Satz 1 BMSVG:** „Dieses Bundesgesetz tritt mit 1. Juli 2002 in Kraft und ist auf
  Arbeitsverhältnisse anzuwenden, deren vertraglich vereinbarter Beginn nach dem 31. Dezember 2002
  liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Review 6. 12. 2026): OGH zu „§ 14 BMSVG“, 0 Treffer. Zu § 6 Abs 1 (abgefragt am 27.
Dezember 2026): OGH **RS0130779** (`ECLI:AT:OGH0002:2016:RS0130779`, 9ObA30/16a; 2016-05-25): Bei
erneutem Arbeitsverhältnis beim selben Arbeitgeber binnen zwölf Monaten setzt die Beitragspflicht
bereits mit dem ersten Tag des Nachfolgearbeitsverhältnisses ein, »und zwar unabhängig von der Dauer
des ersten Arbeitsverhältnisses und jener des Nachfolgearbeitsverhältnisses«. Darum gilt beim
Wiedereintritt die Grenze „länger als einen Monat“ nicht. Sonst setzt das Modell nur den Wortlaut
um.

## Befunde

* **Selbstkündigung gibt keine Auszahlung (`selbstkuendigung_keine_verfuegung`):** Kündigt die
  Arbeitnehmerin selbst, hat sie (außer bei Teilzeit nach MSchG oder VKG) keinen Anspruch auf eine
  Verfügung nach § 17: Die Abfertigung bleibt veranlagt. Der Anspruch gegen die BV-Kasse (Abs 1) ist
  nicht weg, nur die Verfügung. Es gibt Ausnahmen nach § 14 Abs 4 (Pension, Anfallsalter, fünf Jahre
  ohne Beitrag), § 14 Abs 4a (Job nach der Pension) und § 17 Abs 2a (drei Jahre beitragsfrei, dann
  Übertragung).
* **36 Beitragsmonate (`unter_36_monaten_keine_verfuegung`):** Wer noch keine drei Einzahlungsjahre
  hat, kann auch nach Kündigung durch den Arbeitgeber nicht verfügen. Bei einer Beendigung durch
  den Tod gilt das nicht (Abs 5).
* **Erster Monat frei, Beitrag monoton (`erster_monat_beitragsfrei`, `beitrag_monoton`):** Der erste
  Monat ist beitragsfrei, außer bei Wiedereintritt binnen zwölf Monaten; der Beitrag wächst nie mit
  sinkendem Entgelt.
* **Wiedereintritt auch kurz (`wiedereintritt_auch_kurz`):** Beim Wiedereintritt wird auch ein
  Arbeitsverhältnis bis zu einem Monat beitragspflichtig (RS0130779).
* **Job nach der Pension (`nach_pension_nur_auszahlung_oder_ueberweisung`):** Wurde er nach Beginn
  der Eigenpension begründet oder war er geringfügig, vorher begründet, und endet danach, kann nur
  die Auszahlung oder die Überweisung verlangt werden, dafür ohne die Voraussetzungen des Abs 2.
* **Alt oder neu (`system_nach_beginn`):** Maßgeblich ist der vertraglich vereinbarte Beginn: ab 1.
  Jänner 2003 gilt das BMSVG (Abfertigung neu), davor die Abfertigung alt (§ 23 AngG, Modul
  `AngG.AbfertigungAlt`). Ausnahmen für spätere Verhältnisse (§ 46 Abs 3 und 4) stehen in
  `BMSVG.AlteAbfertigung46`.

**Annahmen:** Beträge in Cent, der Beitrag wird ganzzahlig abgerundet (Rundungsregeln der
Sozialversicherung nicht modelliert). Die Zahl der Beitragsmonate ist ein Parameter, ebenso ob die
Tatbestände von Abs 4 und Abs 4a vorliegen (ob eine Beschäftigung geringfügig war, sagt die
Eingabe). „Binnen sechs Monaten“ wird aus Daten gerechnet: bis zum Tag, der dem
Fristbeginn sechs Monate später entspricht, ein freier letzter Tag rückt ihn (materielle Frist, `inFrist`).

## Nicht modelliert

* Selbständigenvorsorge (§ 6a ff, § 40 ff). Beiträge ohne Entgelt (§ 7, § 6 Abs 1a bis 4) stehen in
  `BMSVG.BesondereBeitraege7`; Fälligkeit, § 14 Abs 5, 8, 9 und § 17 Abs 2 Satz 2, Abs 3 in
  `BMSVG.AuszahlungFaellig15`. `ergebnis` unterscheidet beim Tod nicht zwischen Angehörigen und
  Verlassenschaft (§ 14 Abs 5 Satz 6, dort).
* Wie die 36 Beitragsmonate gezählt werden (§ 14 Abs 2 Z 4 Satz 1 bis 4): Die Zahl ist hier ein
  Parameter (`Lage.beitragsmonate`). Zusammenrechnung, noch aufrechte Arbeitsverhältnisse, Zeiten
  nach der Beendigung und die Verfügungen, die die Zählung nicht neu beginnen, stehen in
  `BMSVG.AuszahlungFaellig15`.
* Die Höhe der Abfertigung (Veranlagungserträge, Kosten der BV-Kasse), der Übertritt aus der
  Abfertigung alt (§ 47) und die Einbeziehung durch Verordnung (§ 46 Abs 1 Satz 2). § 46 Abs 2 bis 4
  steht in `BMSVG.AlteAbfertigung46`.
* Die Aufteilung der Abfertigung beim Tod (§ 14 Abs 5): siehe `BMSVG.AuszahlungFaellig15`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 14, 17, 46 BMSVG | `selbstkuendigung_keine_verfuegung`, `unter_36_monaten_keine_verfuegung`, `beitrag_monoton`, `system_nach_beginn`, `nach_pension_nur_auszahlung_oder_ueberweisung`

namespace AustrianLawLean.BMSVG.Abfertigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Welches Abfertigungssystem für ein Arbeitsverhältnis gilt. -/
inductive System where
  | abfertigungAlt
  | abfertigungNeu
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 1: Das BMSVG gilt für Arbeitsverhältnisse, deren vertraglich vereinbarter
    Beginn nach dem 31. Dezember 2002 liegt, also ab dem Jahr 2003. Sonst gilt die Abfertigung alt.
    (Die Ausnahmen des § 46 Abs 3 und 4 rechnet `BMSVG.AlteAbfertigung46`, den Übertritt nach § 47
    `BMSVG.Uebertritt47`; die Einbeziehung durch Verordnung ist nicht modelliert.) -/
def systemFuer (vereinbarterBeginnJahr : Nat) : System :=
  if 2003 ≤ vereinbarterBeginnJahr then .abfertigungNeu else .abfertigungAlt

/-- § 6 Abs 1: Ist für diesen Monat des Arbeitsverhältnisses (ab 1) ein Beitrag zu zahlen? Bei
    Wiedereintritt beim selben Arbeitgeber binnen zwölf Monaten ab dem ersten Tag, unabhängig von
    der Dauer beider Arbeitsverhältnisse (RS0130779). Sonst nur, wenn das Arbeitsverhältnis länger
    als einen Monat dauert, und der erste Monat ist beitragsfrei. -/
def beitragspflichtig (monat : Nat) (laenger1Monat wiedereintritt12Monate : Bool) : Bool :=
  wiedereintritt12Monate || (laenger1Monat && decide (2 ≤ monat))

/-- § 6 Abs 1: Beitrag von 1,53 vH des monatlichen Entgelts samt Sonderzahlungen (Cent), ganzzahlig
    abgerundet. -/
def laufenderBeitrag (entgeltInklSonderzahlungen : Nat) : Nat :=
  entgeltInklSonderzahlungen * 153 / 10000

/-- Beitrag für einen Monat des Arbeitsverhältnisses (§ 6 Abs 1). -/
def beitragFuerMonat (monat : Nat) (laenger1Monat wiedereintritt12Monate : Bool)
    (entgeltInklSonderzahlungen : Nat) : Nat :=
  if beitragspflichtig monat laenger1Monat wiedereintritt12Monate then
    laufenderBeitrag entgeltInklSonderzahlungen
  else 0

/-- Art der Beendigung des Arbeitsverhältnisses (§ 14 Abs 2 und 5). -/
inductive Beendigung where
  | kuendigungDurchArbeitgeber
  | kuendigungDurchArbeitnehmer
  | kuendigungDurchArbeitnehmerTeilzeitMSchGVKG
  | entlassungVerschuldet
  | entlassungUnverschuldet
  | austrittBerechtigt
  | austrittUnberechtigt
  | einvernehmlich
  | zeitablauf
  | tod
  deriving DecidableEq, Repr

/-- § 14 Abs 4a: Fällt das beendete Arbeitsverhältnis darunter? `nachPensionBegruendet` (Satz 1):
    nach Inanspruchnahme einer Eigenpension begründet. `geringfuegigVorPensionBegruendet` (Satz 2):
    geringfügig (§ 5 Abs 2 ASVG), vor der Eigenpension begründet und danach beendet. -/
inductive Pensionsfall where
  | keiner
  | nachPensionBegruendet
  | geringfuegigVorPensionBegruendet
  deriving DecidableEq, Repr

/-- Die Lage bei Beendigung. `pensionsfall`: § 14 Abs 4a, ohne Voreinstellung. `beitragsmonate`: Beitragsmonate seit der ersten Beitragszahlung oder
    der letzten Verfügung (§ 14 Abs 2 Z 4). `inArbeitsverhaeltnis`: Der Arbeitnehmer steht in einem
    neuen Arbeitsverhältnis (§ 14 Abs 4 Einleitung). `eigenpension`, `anfallsalter`,
    `fuenfJahreOhneBeitraege`: Z 1, 2, 3 von § 14 Abs 4. `dreiJahreBeitragsfrei`: § 17 Abs 2a. -/
structure Lage where
  beendigung : Beendigung
  beitragsmonate : Nat
  pensionsfall : Pensionsfall
  inArbeitsverhaeltnis : Bool := false
  eigenpension : Bool := false
  anfallsalter : Bool := false
  fuenfJahreOhneBeitraege : Bool := false
  dreiJahreBeitragsfrei : Bool := false
  deriving DecidableEq, Repr

/-- § 14 Abs 2 Z 1 bis 4: Kein Anspruch auf eine Verfügung nach § 17 bei Kündigung durch den
    Arbeitnehmer (außer Teilzeit nach MSchG oder VKG), verschuldeter Entlassung, unberechtigtem
    Austritt oder weniger als 36 Beitragsmonaten. -/
def ausschluss (l : Lage) : Bool :=
  decide (l.beendigung = .kuendigungDurchArbeitnehmer) || decide (l.beendigung = .entlassungVerschuldet)
    || decide (l.beendigung = .austrittUnberechtigt) || decide (l.beitragsmonate < 36)

/-- § 14 Abs 4: Wer in keinem Arbeitsverhältnis steht, kann bei Eigenpension, Anfallsalter oder
    fünf Jahren ohne Beitrag jedenfalls verfügen. -/
def ausnahmeAbs4 (l : Lage) : Bool :=
  !l.inArbeitsverhaeltnis && (l.eigenpension || l.anfallsalter || l.fuenfJahreOhneBeitraege)

/-- Ergebnis der Prüfung. `nurWeiterveranlagung` heißt: kein Anspruch auf Verfügung nach § 17 Abs 1
    (die Abfertigung bleibt bei der BV-Kasse veranlagt, § 14 Abs 3).
    `nurAuszahlungOderUeberweisung`: § 14 Abs 4a. `anAngehoerige`: Todesfall (§ 14 Abs 5) ohne
    die Voraussetzungen von Abs 2; wer das Geld bekommt und ob es in die Verlassenschaft fällt,
    sagt das Ergebnis nicht. -/
inductive Ergebnis where
  | verfuegungMoeglich
  | nurAuszahlungOderUeberweisung
  | nurWeiterveranlagung
  | anAngehoerige
  deriving DecidableEq, Repr

/-- § 14 Abs 2 bis 5: Ergebnis bei Beendigung. Tod: Angehörige (Abs 5, ohne die Voraussetzungen von
    Abs 2). Fällt das Arbeitsverhältnis unter Abs 4a: nur Auszahlung oder Überweisung, ohne die
    Voraussetzungen von Abs 2 (darum vor dem Ausschluss gelesen). Sonst Verfügung, wenn kein
    Ausschlussgrund besteht oder Abs 4 greift. -/
def ergebnis (l : Lage) : Ergebnis :=
  if l.beendigung = .tod then .anAngehoerige
  else if l.pensionsfall ≠ .keiner then .nurAuszahlungOderUeberweisung
  else if ausschluss l && !ausnahmeAbs4 l then .nurWeiterveranlagung
  else .verfuegungMoeglich

/-- Die vier Verfügungen des § 17 Abs 1. -/
inductive Verfuegung where
  | auszahlung
  | weiterveranlagung
  | uebertragung
  | ueberweisungAnVersicherungOderPensionskasse
  deriving DecidableEq, Repr

/-- Welche Verfügungen die Arbeitnehmerin verlangen kann: bei möglicher Verfügung alle vier
    (§ 17 Abs 1); bei Ausschluss nur die Übertragung nach drei Jahren Beitragsfreiheit (§ 17
    Abs 2a); im Fall des § 14 Abs 4a nur Auszahlung (Z 1) oder Überweisung (Z 4); bei Tod nur die
    Auszahlung an die Angehörigen (§ 14 Abs 5 Satz 2). -/
def moeglicheVerfuegungen (l : Lage) : List Verfuegung :=
  match ergebnis l with
  | .verfuegungMoeglich =>
    [.auszahlung, .weiterveranlagung, .uebertragung, .ueberweisungAnVersicherungOderPensionskasse]
  | .nurAuszahlungOderUeberweisung => [.auszahlung, .ueberweisungAnVersicherungOderPensionskasse]
  | .nurWeiterveranlagung => if l.dreiJahreBeitragsfrei then [.uebertragung] else []
  | .anAngehoerige => [.auszahlung]

/-- § 17 Abs 2 Satz 1: Wird die Erklärung „nicht binnen sechs Monaten nach Beendigung des Arbeitsverhältnisses oder nach den sich aus § 14 Abs. 4 Z 2
    oder 3 ergebenden Zeitpunkten“ abgegeben, ist weiter zu veranlagen. `beginn` ist der maßgebende dieser Zeitpunkte, `erklaertAm` der Tag der Erklärung
    (`none`: noch keine), `heute` der Tag der Prüfung. Das Ende rückt an freien Tagen (materielle Frist, `inFrist`); das Verfahren vor dem
    Arbeitsgericht nach Satz 2 rechnet `BMSVG.AuszahlungFaellig15.erklaerungRechtzeitig`. -/
def weiterveranlagtWeilFristVersaeumt (k : Fristkalender) (beginn heute : Datum) (erklaertAm : Option Datum) : Wertung :=
  Wertung.nicht (inFrist k (beginn.plusMonate 6) (erklaertAm.getD heute))

/-- Beispiele für jeden Ausgang von `systemFuer`, `beitragspflichtig` und `ergebnis`. -/
example :
    systemFuer 2002 = .abfertigungAlt ∧ systemFuer 2003 = .abfertigungNeu ∧
    beitragspflichtig 1 true false = false ∧ beitragspflichtig 2 true false = true ∧
    beitragspflichtig 1 true true = true ∧ beitragspflichtig 5 false false = false ∧
    laufenderBeitrag 300000 = 4590 ∧ beitragFuerMonat 1 true false 300000 = 0 ∧
    beitragFuerMonat 2 true false 300000 = 4590 ∧
    beitragFuerMonat 1 false true 300000 = 4590 ∧ beitragspflichtig 1 false true = true ∧
    ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 3,
               pensionsfall := .nachPensionBegruendet } = .nurAuszahlungOderUeberweisung ∧
    moeglicheVerfuegungen { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 72,
                            pensionsfall := .geringfuegigVorPensionBegruendet }
      = [.auszahlung, .ueberweisungAnVersicherungOderPensionskasse] ∧
    ergebnis { beendigung := .tod, beitragsmonate := 3, pensionsfall := .nachPensionBegruendet } = .anAngehoerige ∧
    ergebnis { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 72, pensionsfall := .keiner }
      = .verfuegungMoeglich ∧
    ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 72, pensionsfall := .keiner }
      = .nurWeiterveranlagung ∧
    ergebnis { beendigung := .tod, beitragsmonate := 2, pensionsfall := .keiner } = .anAngehoerige ∧
    ergebnis { beendigung := .kuendigungDurchArbeitnehmerTeilzeitMSchGVKG, beitragsmonate := 40, pensionsfall := .keiner }
      = .verfuegungMoeglich ∧
    ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 72, pensionsfall := .keiner,
               eigenpension := true } = .verfuegungMoeglich ∧
    ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 72, pensionsfall := .keiner,
               eigenpension := true, inArbeitsverhaeltnis := true } = .nurWeiterveranlagung ∧
    moeglicheVerfuegungen { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 72, pensionsfall := .keiner } = [] ∧
    moeglicheVerfuegungen { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 72, pensionsfall := .keiner,
                            dreiJahreBeitragsfrei := true } = [.uebertragung] ∧
    (moeglicheVerfuegungen { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 72, pensionsfall := .keiner }).length = 4 ∧
    weiterveranlagtWeilFristVersaeumt argKalender ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ none = .nein ∧
    weiterveranlagtWeilFristVersaeumt argKalender ⟨2027, 3, 10⟩ ⟨2027, 9, 11⟩ none = .ja ∧
    weiterveranlagtWeilFristVersaeumt argKalender ⟨2027, 3, 10⟩ ⟨2027, 9, 14⟩ none = .ja ∧
    weiterveranlagtWeilFristVersaeumt argKalender ⟨2027, 3, 10⟩ ⟨2027, 12, 1⟩ (some ⟨2027, 9, 10⟩) = .nein := by
  decide

/-- Befund: Vor 2003 gilt die Abfertigung alt, ab 2003 die Abfertigung neu. -/
theorem system_nach_beginn (j : Nat) :
    systemFuer j = .abfertigungNeu ↔ 2003 ≤ j := by
  unfold systemFuer
  split <;> simp_all

/-- Befund: Kündigt die Arbeitnehmerin selbst, hat sie keinen Anspruch auf eine Verfügung nach
    § 17, solange weder § 14 Abs 4 noch Abs 4a greift. Die Abfertigung bleibt veranlagt. -/
theorem selbstkuendigung_keine_verfuegung (l : Lage)
    (h : l.beendigung = .kuendigungDurchArbeitnehmer) (hp : l.pensionsfall = .keiner)
    (h4 : ausnahmeAbs4 l = false) : ergebnis l = .nurWeiterveranlagung := by
  simp [ergebnis, ausschluss, h, hp, h4]

/-- Befund: Mit weniger als 36 Beitragsmonaten gibt es außer bei Tod und den Ausnahmen nach § 14
    Abs 4 und 4a nie eine Verfügung. -/
theorem unter_36_monaten_keine_verfuegung (l : Lage) (h : l.beitragsmonate < 36)
    (ht : l.beendigung ≠ .tod) (hp : l.pensionsfall = .keiner) (h4 : ausnahmeAbs4 l = false) :
    ergebnis l = .nurWeiterveranlagung := by
  simp [ergebnis, ausschluss, ht, hp, h4, h]

/-- Befund: Beim Tod der Arbeitnehmerin zählen die Voraussetzungen von § 14 Abs 2 nicht; es kann nur
    die Auszahlung an die Angehörigen verlangt werden. -/
theorem tod_nur_auszahlung (l : Lage) (h : l.beendigung = .tod) :
    moeglicheVerfuegungen l = [.auszahlung] := by
  simp [moeglicheVerfuegungen, ergebnis, h]

/-- Befund: Im Fall des § 14 Abs 4a kann, auch nach Selbstkündigung oder mit weniger als 36
    Beitragsmonaten, genau die Auszahlung oder die Überweisung verlangt werden. -/
theorem nach_pension_nur_auszahlung_oder_ueberweisung (l : Lage) (ht : l.beendigung ≠ .tod)
    (hp : l.pensionsfall ≠ .keiner) :
    moeglicheVerfuegungen l = [.auszahlung, .ueberweisungAnVersicherungOderPensionskasse] := by
  simp [moeglicheVerfuegungen, ergebnis, ht, hp]

/-- Befund: Beim Wiedereintritt binnen zwölf Monaten wird ab dem ersten Tag gezahlt, auch wenn das
    neue Arbeitsverhältnis nicht länger als einen Monat dauert (RS0130779). -/
theorem wiedereintritt_auch_kurz (m : Nat) (l : Bool) : beitragspflichtig m l true = true := by
  simp [beitragspflichtig]

/-- Befund: Der erste Monat ist beitragsfrei, außer bei Wiedereintritt binnen zwölf Monaten. -/
theorem erster_monat_beitragsfrei (l : Bool) (e : Nat) :
    beitragFuerMonat 1 l false e = 0 := by
  simp [beitragFuerMonat, beitragspflichtig]

/-- Befund: Der Beitrag wächst nie mit sinkendem Entgelt. -/
theorem beitrag_monoton (m : Nat) (l w : Bool) (a b : Nat) (h : a ≤ b) :
    beitragFuerMonat m l w a ≤ beitragFuerMonat m l w b := by
  unfold beitragFuerMonat laufenderBeitrag
  split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 153 h)
  · exact Nat.le_refl 0

/-- Die vier Verfügungen des § 17 Abs 1 in voller Liste. -/
example :
    moeglicheVerfuegungen { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 36,
                            pensionsfall := .keiner }
      = [.auszahlung, .weiterveranlagung, .uebertragung, .ueberweisungAnVersicherungOderPensionskasse] := by
  decide

end AustrianLawLean.BMSVG.Abfertigung
