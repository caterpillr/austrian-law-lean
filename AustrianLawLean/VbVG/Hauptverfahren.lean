import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.VbVG.Geltung

/-!
# Hauptverfahren, Abwesenheit, Widerruf, Verständigung (§§ 21 bis 26 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 21
(`NOR40095485`), § 22 (`NOR40095486`), § 23 (`NOR40095489`), § 24 (`NOR40071355`), § 25 (`NOR40095492`), § 26 (`NOR40095495`).

Für § 21 und § 26 sind die Fassungen vor 2008 gelesen (historisch `NOR40071352`, `NOR40071357`): § 21 Abs 2 und 3 inhaltlich gleich
(‚Anklage‘ statt ‚Anklageschrift‘); nach § 26 Abs 2 konnte schon damals das Gericht ersuchen, die Staatsanwaltschaft nur bei
beabsichtigtem Rücktritt nach § 19 Abs 1 Z 2 (Abs 3).

Für § 23 und § 25 ist auch die Stammfassung gelesen (historisch `NOR40071354`, `NOR40071356`): Voraussetzungen und Grenzen gleich.

Zitate:
* **§ 21 VbVG:**
  * § 21 Abs 1 Satz 1 VbVG: „Das Hauptverfahren wird durch den Antrag auf Verhängung einer Verbandsgeldbuße eingeleitet, auf den im Verfahren vor dem Landesgericht als Geschworenen- oder Schöffengericht die Bestimmungen über die Anklageschrift, im Verfahren vor dem Landesgericht als Einzelrichter oder dem Bezirksgericht jedoch die Bestimmungen über den Strafantrag anzuwenden sind.“
  * § 21 Abs 1 Satz 2 VbVG: „In jedem Fall ist jedoch der Sachverhalt zusammenzufassen und zu beurteilen, aus dem sich die Verantwortlichkeit des Verbandes (§ 3) ergibt.“
  * § 21 Abs 2 VbVG: „Der Antrag auf Verhängung einer Verbandsgeldbuße ist mit der Anklageschrift oder dem Strafantrag gegen natürliche Personen zu verbinden, wenn die Verfahren gemeinsam geführt werden können (§ 15 Abs. 1).“
  * § 21 Abs 3 Satz 1 VbVG: „Kann das Verfahren gegen den belangten Verband nicht gemeinsam mit jenem gegen die natürliche Person geführt werden, so hat der Ankläger einen selbstständigen Antrag auf Verhängung einer Verbandsgeldbuße zu stellen.“
  * § 21 Abs 3 Satz 2 VbVG: „Über einen solchen Antrag hat das Gericht in einem selbstständigen Verfahren nach öffentlicher mündlicher Verhandlung durch Urteil zu entscheiden.“
* **§ 22 VbVG:**
  * § 22 Abs 1 VbVG: „Wird die Hauptverhandlung gegen den belangten Verband und eine natürliche Person gemeinsam geführt (§ 15 Abs. 1), so hat das Gericht im Anschluss an das Beweisverfahren, das für beide Verfahren gemeinsam durchgeführt wird, zunächst nur die Schlussvorträge betreffend die natürliche Person zuzulassen und dann das Urteil über die natürliche Person zu verkünden.“
  * § 22 Abs 2 Satz 1 VbVG: „Im Fall eines Schuldspruches sind in fortgesetzter Hauptverhandlung Schlussvorträge zu den Voraussetzungen einer Verantwortlichkeit des Verbandes sowie den für die Bemessung einer Geldbuße und die Festsetzung anderer Sanktionen maßgeblichen Umständen zu halten.“
  * § 22 Abs 2 Satz 2 VbVG: „Danach verkündet das Gericht das Urteil über den Verband.“
  * § 22 Abs 3 Satz 1 VbVG: „Im Fall des Freispruchs muss der Ankläger binnen drei Tagen bei Verlust des Verfolgungsrechts erklären, ob in einem selbstständigen Verfahren über die Verhängung einer Verbandsgeldbuße entschieden werden soll.“
  * § 22 Abs 3 Satz 2 VbVG: „Stellt der Ankläger diesen Antrag, so hat das Gericht nach Abs. 2 vorzugehen.“
  * § 22 Abs 4 VbVG: „Das Urteil über den Verband hat im Fall einer Verurteilung bei sonstiger Nichtigkeit auszusprechen, für welche Straftat der Verband auf Grund welcher Umstände für verantwortlich befunden wird; im Übrigen ist § 260 Abs. 1 Z 3 bis 5 StPO anzuwenden.“
  * § 22 Abs 5 VbVG: „Die Urteilsausfertigung muss die in § 270 Abs. 2 StPO sowie in Abs. 4 angeführten Inhalte haben.“
* **§ 23 VbVG:**
  * § 23 Satz 1 VbVG: „Ist der belangte Verband in der Hauptverhandlung nicht vertreten, so kann das Gericht die Hauptverhandlung durchführen, die Beweise aufnehmen und das Urteil fällen, jedoch bei sonstiger Nichtigkeit nur dann, wenn die Ladung zur Hauptverhandlung wirksam zugestellt wurde und in der Ladung diese Rechtsfolgen angedroht wurden.“
  * § 23 Satz 2 VbVG: „Das Urteil ist in diesem Fall dem Verband in seiner schriftlichen Ausfertigung zuzustellen.“
* **§ 24 VbVG:**
  * § 24 VbVG: „Gegen Urteile, die über einen Verband ergangen sind, stehen – auch im Falle des selbstständigen Verfahrens – die in der StPO gegen Urteile vorgesehenen Rechtsmittel und Rechtsbehelfe offen.“
* **§ 25 VbVG:**
  * § 25 VbVG: „Für einen Widerruf der bedingten Nachsicht nach § 9 Abs. 1 ist § 494a StPO mit der Maßgabe anzuwenden, dass das Bezirksgericht als erkennendes Gericht nur zuständig ist, wenn die Buße oder deren Teil 55 Tagessätze nicht übersteigt; der Einzelrichter beim Landesgericht nur, wenn die Buße oder deren Teil 100 Tagessätze nicht übersteigt.“
* **§ 26 VbVG:**
  * § 26 Abs 1 VbVG: „Die Staatsanwaltschaft hat die für den betroffenen Tätigkeitsbereich eines Verbandes zuständige Verwaltungs- oder Aufsichtsbehörde von einem Ermittlungsverfahren gegen einen Verband und dessen Beendigung durch Einstellung oder Rücktritt von der Verfolgung zu verständigen (§§ 194 und 208 Abs. 4 StPO); im Übrigen hat das Gericht die Behörde über die Beendigung des Strafverfahrens zu verständigen und eine Ausfertigung des Beschlusses, mit dem das Verfahren eingestellt wird, oder des Urteils zu übermitteln.“
  * § 26 Abs 2 Satz 1 VbVG: „Die Staatsanwaltschaft oder das Gericht kann die Behörde (Abs. 1) ersuchen, an der Überwachung der Einhaltung einer Weisung oder einer Maßnahme nach § 19 Abs. 1 Z 2 mitzuwirken.“
  * § 26 Abs 2 Satz 2 VbVG: „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 112/2007)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Rechtssätze zur Norm: § 21 3 Treffer, § 22 12, § 23 0, § 24 6, § 25 0, § 26 0.
* OGH **RS0133396** (`ECLI:AT:OGH0002:2020:RS0133396`, 13Ns94/20g; 11Ns92/23b; 2023-11-29): »Wird der Antrag auf Verhängung einer Verbandsgeldbuße – gesetzmäßig (vgl § 21 Abs 2 VbVG) – gemeinsam mit der Anklage gegen eine natürliche Person (wegen jener Straftat, für die der Verband verantwortlich sein soll) eingebracht, richtet sich die Zuständigkeit für das Verbandsverfahren nach jener (§§ 36, 37 StPO) für das Verfahren gegen die natürliche Person (§ 15 Abs 1 erster Satz VbVG).«
* OGH **RS0133645** (`ECLI:AT:OGH0002:2021:RS0133645`, 13Os3/21x (13Os4/21v); 13Os122/22y (13Os123/22w); 15Os67/22z (15Os68/22x); 13Os40/26w; 2026-07-22): »Ist das im gemeinsam geführten Hauptverfahren (§§ 15 Abs 1, 22 Abs 1 VbVG) ergangene Urteil über die natürliche Person (§ 22 Abs 1 VbVG) ein Freispruch, wird die Verbundenheit der Verfahren gerade dadurch gelöst (§ 22 Abs 3 VbVG).«
* OGH **RS0133646** (`ECLI:AT:OGH0002:2021:RS0133646`, 13Os3/21x (13Os4/21v); 13Os9/21d; 13Os122/22y (13Os123/22w); 13Os40/26w; 2026-07-22): »Sind Gegenstand des verbundenen Hauptverfahrens (§§ 15 Abs 1, 22 Abs 1 VbVG) mehrere Taten, die ein Angeklagter begangen haben und für die der belangte Verband verantwortlich sein soll, kann das Urteil nach § 22 Abs 1 VbVG teils Schuldspruch, teils Freispruch sein. Dann hat das Urteil nach § 22 Abs 2 VbVG über die Verantwortlichkeit des belangten Verbands allein für die vom Schuldspruch umfasste(n) Tat(en) abzusprechen. In Bezug auf den Vorwurf der Verbandsverantwortlichkeit für die vom Freispruch umfasste(n) Tat(en) hingegen kommt nur noch ein selbstständiges Verfahren nach § 22 Abs 3 VbVG in Betracht.«
  (`vbvgNachUrteil` rechnet je Tat.)
* OGH **RS0143783** (`ECLI:AT:OGH0002:2026:RS0143783`, 13Os40/26w; 2026-07-22): »Beantragt der Ankläger nicht fristgerecht gemäß § 22 Abs 3 VbVG, treten die Rechtsfolgen (sogenannter) Verschweigung ein, sodass eine urteilsförmige Abweisung des Antrags auf Verhängung einer Verbandsgeldbuße (gegebenenfalls in einem "selbstständigen" Verfahren) - oder auch nur eine beschlussförmige Einstellung des Verbandsverfahrens - nicht geboten ist.«
* OGH **RS0133675** (`ECLI:AT:OGH0002:2021:RS0133675`, 13Os128/20b; 13Os9/21d; 13Os24/21k; 13Os128/23g; 13Os10/25g; 13Os131/25a; 13Os10/26h; 2026-07-22): »Bei Kompatibilität des (angefochtenen) Verbandsurteils mit dem rechtskräftigen Schuldspruch des präsumtiven Entscheidungsträgers oder Mitarbeiters (§ 2 VbVG), also der natürlichen Person, bedeutet die Bindungswirkung dieses Schuldspruchs (RIS-Justiz RS0112232) eine Einschränkung der Anfechtungslegitimation (und der amtswegigen Überprüfbarkeit) in Bezug auf das Verbandsurteil dahin, dass die Begehung der (konkreten) mit Strafe bedrohten Handlung(en) durch die natürliche Person nicht mehr Gegenstand der Anfechtung (und der amtswegigen Prüfung) des Ausspruchs über die Verbandsverantwortlichkeit ist.«
* OGH **RS0133674** (`ECLI:AT:OGH0002:2021:RS0133674`, 13Os128/20b; 13Os9/21d; 13Os24/21k; 11Os136/21s; 13Os45/22z; 13Os128/23g; 11Os94/25w; 13Os131/25a; 13Os10/26h; 2026-07-22): »Die Feststellungswirkung eines Schuldspruchs einer natürlichen Person erstreckt sich dann auf einen Verband, wenn dieser im Verfahren gegen die natürliche Person Parteistellung gem § 15 Abs 1 zweiter Satz VbVG, somit die Möglichkeit hatte, zu den Vorwürfen, für die er verantwortlich erklärt werden könnte, Stellung zu nehmen und das Urteil über seinen Entscheidungsträger oder Mitarbeiter – im Umfang des betreffenden Schuldspruchs – auf gleiche Weise wie dieser zu bekämpfen, und der Schuldspruch sowohl gegenüber dem Verband als auch gegenüber allen weiteren Anfechtungsberechtigten in Rechtskraft erwachsen ist.«
* OGH **RS0135271** (`ECLI:AT:OGH0002:2024:RS0135271`, 13Os76/24m; 14Os72/24f; 2025-05-13): »Wird der Entscheidungsträger (§ 2 Abs 1 VbVG) von der wider ihn erhobenen Anklage freigesprochen und - entgegen § 22 Abs 1 (bis 3) VbVG - zugleich der Antrag auf Verhängung einer Verbandsgeldbuße (§ 21 VbVG) über den betreffenden Verband (§ 1 VbVG) abgewiesen, so ist - anders als bei Freispruch des Entscheidungsträgers in einem Urteil und nachfolgender Fällung eines Verbandsurteils (in einem "selbständigen" Verfahren) gemäß § 22 Abs 3 VbVG - bloß ein einziges Urteil entstanden.«
* OGH **RS0135512** (`ECLI:AT:OGH0002:2025:RS0135512`, 12Os67/25g; 2025-09-17): »Einem faktischen Geschäftsführer kommt keine Außenvertretungsbefugnis für den Verband zu; er kann demnach auch keine wirksamen Prozesserklärungen für den Verband abgeben.«
* **OGH 13Os40/26w** (22. Juli 2026) und **OGH 15Os67/22z** (29. Juni 2023) zur unterbliebenen Erklärung: siehe Spannungen.
* OGH **RS0143782** (`ECLI:AT:OGH0002:2026:RS0143782`, 13Os40/26w; 2026-07-22): »Bei Verneinung der strafrechtlichen Verbandsverantwortlichkeit lautet das Urteil nicht auf Freispruch, sondern auf Abweisung des Antrags auf Verhängung einer Verbandsgeldbuße.«
  (Form des Urteils über den Verband; das Modell rechnet den Ablauf, nicht den Ausspruch.)
* OGH **RS0130506** (`ECLI:AT:OGH0002:2015:RS0130506`, 13Os1/15v, 13Os139/15p; 2015-12-18): »Der Insolvenzverwalter des belangten Verbands ist zur Ergreifung der Nichtigkeitsbeschwerde und der Berufung nicht legitimiert.«
  (Zu § 24; die Rechtsmittelbefugnis ist nicht berechnet.)
* OGH **RS0134214** (`ECLI:AT:OGH0002:2022:RS0134214`, 13Os45/22z u. a.; 2026-07-22): Die Subsumtion im Verbandsurteil unterstellt den haftungsbegründenden Sachverhalt unter § 3 VbVG und sagt, welche mit Strafe bedrohte Handlung die Anknüpfungstat begründet.
  (Zu § 22 Abs 4; `vbvgNichtigNachAbs4` prüft nur, ob Straftat und Umstände genannt sind.)
* OGH **RS0133814** (`ECLI:AT:OGH0002:2021:RS0133814`, 13Os9/21d; 2021-09-29): »Unter dem Aspekt der Verbandsverantwortlichkeit ist nicht von Bedeutung, welche (individuell bestimmte) natürliche Person, sondern, dass ein Entscheidungsträger (§ 3 Abs 2 VbVG) oder Mitarbeiter (§ 3 Abs 3 VbVG) des belangten Verbandes die Anknüpfungstat (§ 3 Abs 1 VbVG) begangen hat.«
  (Zu § 22 Abs 4 und § 3: keine Namensnennung als Voraussetzung.)
* OGH **RS0131120** (`ECLI:AT:OGH0002:2015:RS0131120`, 13Os139/15p u. a.; 2026-01-07): Ist ein Schuldspruch über den Entscheidungsträger oder Mitarbeiter nicht auch gegenüber dem Verband rechtskräftig, ist die Anknüpfungstat im Verfahren über das Verbandsurteil von Amts wegen zu prüfen (§ 290 StPO).
  (Rechtsmittelprüfung, nicht berechnet.)
* OGH **RS0130765** (`ECLI:AT:OGH0002:2016:RS0130765`, 13Os42/16z u. a.; 2025-10-07): Die Urteile gegen die natürliche Person und den Verband sind auch bei gemeinsamer Verfahrensführung getrennt auszufertigen.
  (Zu § 22 Abs 1 und 2; die Ausfertigung ist nicht berechnet.)
* OGH **RS0131921** (`ECLI:AT:OGH0002:2017:RS0131921`, 13Os109/17d, 12Os67/25g; 2025-09-17): »§ 270 Abs 4 StPO (Ausfertigung des Urteils in gekürzter Form) ist im Verbandsverantwortlichkeitsverfahren anwendbar.«
  (Zu § 22 Abs 5 und § 14 Abs 1: ein Beispiel für eine geltende allgemeine Vorschrift.)
* OGH **RS0134461** (`ECLI:AT:OGH0002:2023:RS0134461`, 13Os111/22f; 2023-06-28): Tragen die Feststellungen den Ausspruch nur für einen Teil der Anknüpfungstaten nicht, ist er insoweit materiell nichtig (§ 281 Abs 1 Z 9 oder 10 StPO iVm § 24 VbVG).
  (Rechtsmittel, nicht berechnet.)

## Befunde

* **Befund:** Wird von mehreren Angeklagten wegen derselben Tat auch nur einer schuldig gesprochen, geht das Verfahren gegen die Firma ohne
  weitere Erklärung der Anklage weiter; nur bei Freispruch aller muss die Anklage erklären (`vbvgNachUrteil_je_tat`).
* **Befund:** Nach Freisprüchen hat die Anklage nur drei Tage Zeit; fällt der letzte Tag auf ein Wochenende, zählt der nächste Werktag
  (`vbvgErklaerungsfrist_wochenende`).

## Spannungen

### Folge der unterbliebenen Erklärung des Anklägers
**Art:** Gerichte

**Wortlaut:** § 22 Abs 3 Satz 1 VbVG: „Im Fall des Freispruchs muss der Ankläger binnen drei Tagen bei Verlust des Verfolgungsrechts erklären, ob in einem selbstständigen Verfahren über die Verhängung einer Verbandsgeldbuße entschieden werden soll.“ (`NOR40095486`)

**Rechtsprechung:** OGH RS0143783 (13Os40/26w, 22. Juli 2026): »Beantragt der Ankläger nicht fristgerecht gemäß § 22 Abs 3 VbVG, treten die Rechtsfolgen (sogenannter) Verschweigung ein, sodass eine urteilsförmige Abweisung des Antrags auf Verhängung einer Verbandsgeldbuße (gegebenenfalls in einem "selbstständigen" Verfahren) - oder auch nur eine beschlussförmige Einstellung des Verbandsverfahrens - nicht geboten ist.«
Dagegen OGH 15Os67/22z (29. Juni 2023) Rz 112: »Gibt der Ankläger binnen dieser Frist die Erklärung nicht ab, ist der Antrag auf Verhängung einer Verbandsgeldbuße abzuweisen und das Verfahren einzustellen«.
Die Stelle ist beiläufig: In diesem Fall lag nach Rz 113 ein Antrag der Staatsanwaltschaft vor. **Materialien:** ErläutRV 994 BlgNR 22. GP S 37 f: ‚kommt dies einer Zurückziehung der Anklage gleich, und das Gericht wird auch den Verband freizusprechen haben‘.

**Modell:** `vbvgErklaerungRechtzeitig` rechnet nur den Verlust des Verfolgungsrechts, nicht die Form der Folge; dafür gibt es keinen Satz, der die Lesarten trennt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Widerruf nach § 9 Abs 2 und 4 (§ 25).** § 25 nennt nur den Widerruf nach § 9 Abs 1; die Zuständigkeitsgrenzen für andere Widerrufe
  regelt er nicht.

**Annahmen:** Die Dreitagesfrist wird nach § 84 StPO gerechnet (über § 14 Abs 1; `StPO.Fristberechnung84`), der Kalender ist Eingabe.

## Nicht modelliert

Die Rechtsmittel selbst (§ 24 verweist auf die StPO); die Inhalte der Urteilsausfertigung (§ 22 Abs 5, § 270 Abs 2 StPO); die Verurteilung
und die Feststellungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21–26 VbVG (Antrag, Hauptverhandlung, Abwesenheit, Widerruf, Verständigung) | `vbvgErklaerungsfrist_wochenende`

namespace AustrianLawLean.VbVG.Hauptverfahren

open Grundlagen Grundlagen.Wertung Geltung

/-- Das Gericht, vor dem verhandelt wird. -/
inductive Gericht where
  | landesgerichtGeschworeneOderSchoeffen
  | landesgerichtEinzelrichter
  | bezirksgericht
  deriving DecidableEq, Repr

/-- Die Form, nach deren Bestimmungen der Antrag auf Geldbuße behandelt wird. -/
inductive Antragsform where
  | anklageschrift
  | strafantrag
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Satz 1. @key 20004425/p21/abs1/satz1 -/
def vbvgAntragsform : Gericht → Antragsform
  | .landesgerichtGeschworeneOderSchoeffen => .anklageschrift
  | .landesgerichtEinzelrichter | .bezirksgericht => .strafantrag

/-- Wie der Antrag zu stellen ist. -/
inductive Antragsweg where
  | mitAnklageVerbinden
  | selbststaendig
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 2 und Abs 3 Satz 1 (inhaltlich seit 2006 gleich): `gemeinsamFuehrbar`: die Verfahren können nach § 15 Abs 1 gemeinsam
    geführt werden (Wertung). `none`: vor 2006.
    @key 20004425/p21/abs2, 20004425/p21/abs3/satz1 -/
def vbvgAntragsweg (tag : Datum) (gemeinsamFuehrbar : Wertung) : Option Antragsweg :=
  if !gilt .stamm tag then none
  else some (match gemeinsamFuehrbar with
    | .ja => .mitAnklageVerbinden
    | .nein => .selbststaendig
    | .offen => .offen)

/-- Was nach dem Urteil über die natürliche Person im gemeinsam geführten Hauptverfahren folgt. -/
inductive Fortgang where
  /-- Schlussvorträge zum Verband, danach Urteil über den Verband (Abs 2). -/
  | verbandsteil
  /-- Der Ankläger muss binnen drei Tagen erklären (Abs 3 Satz 1). -/
  | erklaerungAnklaeger
  deriving DecidableEq, Repr

/-- Der Ausspruch über eine angeklagte Person zu einer Tat. -/
inductive Ausspruch where
  | schuldspruch
  | freispruch
  deriving DecidableEq, Repr

/-- § 22 Abs 2 und 3, je Tat: die Aussprüche über alle angeklagten natürlichen Personen zu derselben Tat. Ein Schuldspruch, auch nur
    einer Person, führt zum Verbandsteil (Abs 2); nur Freisprüche (ErläutRV 994 BlgNR 22. GP: ‚Freisprüchen (aller) natürlichen
    Personen‘) verlangen die Erklärung des Anklägers (Abs 3). Mehrere Taten werden einzeln gerechnet (RS0133646). `none`: kein Ausspruch.
    @key 20004425/p22/abs2/satz1, 20004425/p22/abs2/satz2 -/
def vbvgNachUrteil (aussprueche : List Ausspruch) : Option Fortgang :=
  if aussprueche.isEmpty then none
  else if aussprueche.contains .schuldspruch then some .verbandsteil
  else some .erklaerungAnklaeger

/-- § 22 Abs 3 Satz 1: Ist die Erklärung des Anklägers rechtzeitig (drei Tage ab dem Freispruch, § 84 StPO)? Bei `false` ist das
    Verfolgungsrecht verloren.
    @key 20004425/p22/abs3/satz1 -/
def vbvgErklaerungRechtzeitig (k : Fristende.Fristkalender) (freispruch erklaerung : Nat) : Bool :=
  StPO.Fristberechnung84.tagesfristRechtzeitig k freispruch 3 erklaerung

/-- § 22 Abs 3 Satz 2: Stellt der Ankläger rechtzeitig den Antrag, hat das Gericht nach Abs 2 vorzugehen.
    @key 20004425/p22/abs3/satz2 -/
def vbvgSelbststaendigNachFreispruch (k : Fristende.Fristkalender) (freispruch erklaerung : Nat) (antragGestellt : Bool) : Bool :=
  antragGestellt && vbvgErklaerungRechtzeitig k freispruch erklaerung

/-- § 22 Abs 4: Ist die Verurteilung des Verbandes nichtig, weil Straftat oder Umstände nicht ausgesprochen sind?
    @key 20004425/p22/abs4 -/
def vbvgNichtigNachAbs4 (verurteilung straftatGenannt umstaendeGenannt : Bool) : Bool :=
  verurteilung && !(straftatGenannt && umstaendeGenannt)

/-- Die Hauptverhandlung ohne Vertretung des Verbandes. -/
inductive Abwesenheit where
  /-- Der Verband ist vertreten: § 23 ist nicht betroffen. -/
  | nichtBetroffen
  /-- Durchführen, Beweise aufnehmen, Urteil fällen darf das Gericht; die Ausfertigung ist zuzustellen. -/
  | zulaessigMitZustellung
  /-- Wird so verhandelt, ist das Urteil nichtig. -/
  | beiDurchfuehrungNichtig
  deriving DecidableEq, Repr

/-- § 23: `ladungWirksam`: Ladung wirksam zugestellt; `folgenAngedroht`: darin die Rechtsfolgen angedroht. `none`: vor 2006.
    @key 20004425/p23/t1/satz1, 20004425/p23/t1/satz2 -/
def vbvgAbwesenheit (tag : Datum) (vertreten ladungWirksam folgenAngedroht : Bool) : Option Abwesenheit :=
  if !gilt .stamm tag then none
  else some (if vertreten then .nichtBetroffen
    else if ladungWirksam && folgenAngedroht then .zulaessigMitZustellung else .beiDurchfuehrungNichtig)

/-- Auf welche Bestimmung sich der Widerruf stützt. -/
inductive Widerrufsgrund where
  | p9abs1
  | p9abs2
  | p9abs4
  deriving DecidableEq, Repr

/-- § 25: Ist das Gericht nach § 25 zuständig, den Widerruf nach § 9 Abs 1 bei einer Buße (oder deren Teil) von so vielen Tagessätzen
    auszusprechen? `none`: § 25 regelt den Fall nicht (anderer Widerrufsgrund oder anderes Gericht). Die Grenzen gelten auch für die
    Stammfassung.
    @key 20004425/p25/t1 -/
def vbvgWiderrufZustaendig (grund : Widerrufsgrund) (gericht : Gericht) (tagessaetze : Nat) : Option Bool :=
  match grund, gericht with
  | .p9abs1, .bezirksgericht => some (decide (tagessaetze ≤ 55))
  | .p9abs1, .landesgerichtEinzelrichter => some (decide (tagessaetze ≤ 100))
  | _, _ => none

/-- Anlass der Verständigung der Verwaltungs- oder Aufsichtsbehörde. -/
inductive Anlass where
  | ermittlungsverfahren
  | einstellungDurchStaatsanwaltschaft
  | ruecktrittVonVerfolgung
  | sonstigeBeendigung
  deriving DecidableEq, Repr

/-- Wer zu verständigen hat. -/
inductive Stelle where
  | staatsanwaltschaft
  | gericht
  deriving DecidableEq, Repr

/-- § 26 Abs 1 (seit 2008): Wer verständigt die Behörde? Bei sonstiger Beendigung das Gericht, mit Ausfertigung von Beschluss
    oder Urteil. `none`: vor 2008 (andere Fassung).
    @key 20004425/p26/abs1 -/
def vbvgVerstaendigungspflicht (tag : Datum) (anlass : Anlass) : Option Stelle :=
  if !gilt .bgbl112_2007 tag then none
  else some (match anlass with
    | .ermittlungsverfahren | .einstellungDurchStaatsanwaltschaft | .ruecktrittVonVerfolgung => .staatsanwaltschaft
    | .sonstigeBeendigung => .gericht)

/-- Worum die Behörde bei der Überwachung ersucht werden soll. -/
inductive Ueberwachungsgegenstand where
  | weisung
  | massnahmeParagraph19
  | anderes
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Satz 1 (seit 2006): Darf diese Stelle die Behörde um Mitwirkung an der Überwachung ersuchen? `behoerdeZustaendig`: die
    Verwaltungs- oder Aufsichtsbehörde nach Abs 1 (für den betroffenen Tätigkeitsbereich zuständig). Seit 2008 Staatsanwaltschaft oder
    Gericht; davor das Gericht, die Staatsanwaltschaft nur, wenn sie nach § 19 Abs 1 Z 2 zurücktreten will (Abs 3 alt, `ruecktrittBeabsichtigt`),
    für die Maßnahme. `some false`: nicht nach diesem Satz. `none`: vor 2006 oder von der alten Fassung nicht geregelt.
    @key 20004425/p26/abs2/satz1 -/
def vbvgUeberwachungsersuchen (tag : Datum) (wer : Stelle) (behoerdeZustaendig : Bool) (gegenstand : Ueberwachungsgegenstand)
    (ruecktrittBeabsichtigt : Bool) : Option Bool :=
  let gedeckt := behoerdeZustaendig && decide (gegenstand ≠ .anderes)
  if !gilt .stamm tag then none
  else if gilt .bgbl112_2007 tag then some gedeckt
  else match wer with
    | .gericht => some gedeckt
    | .staatsanwaltschaft =>
      if ruecktrittBeabsichtigt && decide (gegenstand = .massnahmeParagraph19) then some behoerdeZustaendig else none

/- @nicht-modelliert 20004425/p21/abs1/satz2: Inhalt des Antrags (Sachverhalt zusammenfassen und beurteilen), ohne eigene Rechenregel. -/
/- @nicht-modelliert 20004425/p21/abs3/satz2: Entscheidung durch Urteil nach öffentlicher mündlicher Verhandlung; Verfahrensablauf ohne eigene Regel. -/
/- @nicht-modelliert 20004425/p22/abs1: Reihenfolge der Schlussvorträge und erstes Urteil im gemeinsam geführten Hauptverfahren; Ablauf ohne eigene Regel. -/
/- @nicht-modelliert 20004425/p22/abs5: Inhalt der Urteilsausfertigung, Verweisung auf § 270 Abs 2 StPO. -/
/- @nicht-modelliert 20004425/p24/t1: Verweisung auf die Rechtsmittel der StPO, auch im selbstständigen Verfahren. -/
/- @nicht-modelliert 20004425/p26/abs2/satz2: Bloße Anmerkung im RIS (Aufhebung eines Absatzes). -/

/-- **Satz (§ 21):** Vor dem Schöffen- oder Geschworenengericht Anklageschrift, sonst Strafantrag; gemeinsam Führbares wird verbunden,
    schon seit 2006. -/
theorem vbvgAntrag_faelle :
    vbvgAntragsform .landesgerichtGeschworeneOderSchoeffen = .anklageschrift ∧ vbvgAntragsform .bezirksgericht = .strafantrag ∧
    vbvgAntragsweg ⟨2024, 1, 1⟩ .ja = some .mitAnklageVerbinden ∧ vbvgAntragsweg ⟨2024, 1, 1⟩ .nein = some .selbststaendig ∧
    vbvgAntragsweg ⟨2007, 12, 31⟩ .ja = some .mitAnklageVerbinden ∧ vbvgAntragsweg ⟨2005, 12, 31⟩ .ja = none := by
  decide

/-- **Satz (§ 22 Abs 2, 3):** Je Tat: ein Schuldspruch genügt, nur Freisprüche verlangen die Erklärung; teils Schuld-, teils Freispruch
    in verschiedenen Taten führt zu beidem. -/
theorem vbvgNachUrteil_je_tat :
    vbvgNachUrteil [.schuldspruch] = some .verbandsteil ∧ vbvgNachUrteil [.freispruch] = some .erklaerungAnklaeger ∧
    vbvgNachUrteil [.freispruch, .schuldspruch] = some .verbandsteil ∧ vbvgNachUrteil [.freispruch, .freispruch] = some .erklaerungAnklaeger ∧
    vbvgNachUrteil [] = none ∧
    [[.schuldspruch], [.freispruch]].map vbvgNachUrteil = [some .verbandsteil, some .erklaerungAnklaeger] := by
  decide

/-- **Satz (§ 22 Abs 4):** Nichtig nur bei Verurteilung, der Straftat oder Umstände fehlen. -/
theorem vbvgNichtig_faelle :
    vbvgNichtigNachAbs4 true true false = true ∧ vbvgNichtigNachAbs4 true false true = true ∧
    vbvgNichtigNachAbs4 true true true = false ∧ vbvgNichtigNachAbs4 false false false = false := by
  decide

/-- **Satz (§ 22 Abs 3, § 84 StPO):** Freispruch am Donnerstag, 3. Dezember 2026: Die drei Tage enden am Sonntag und verschieben sich
    auf Montag, den 7. Dezember; der 8. ist zu spät. -/
theorem vbvgErklaerungsfrist_wochenende :
    let d := AVG.Fristen.tagNr 2026 12 3
    vbvgErklaerungRechtzeitig Fristende.kalender2026 d (d + 4) = true ∧
    vbvgErklaerungRechtzeitig Fristende.kalender2026 d (d + 5) = false ∧
    vbvgSelbststaendigNachFreispruch Fristende.kalender2026 d (d + 4) true = true ∧
    vbvgSelbststaendigNachFreispruch Fristende.kalender2026 d (d + 4) false = false ∧
    vbvgSelbststaendigNachFreispruch Fristende.kalender2026 d (d + 5) true = false := by
  decide

/-- **Satz (§ 22 Abs 3):** Freispruch am Montag, 14. Dezember 2026: der dritte Tag ist Donnerstag; am Freitag ist es zu spät. -/
theorem vbvgErklaerungsfrist_werktag :
    let d := AVG.Fristen.tagNr 2026 12 14
    vbvgErklaerungRechtzeitig Fristende.kalender2026 d (d + 3) = true ∧
    vbvgErklaerungRechtzeitig Fristende.kalender2026 d (d + 4) = false := by
  decide

/-- **Satz (§§ 23, 25):** Nichtigkeit ohne beide Voraussetzungen; die Grenzen 55 und 100 Tagessätze gehören noch dazu. -/
theorem vbvgAbwesenheit_widerruf_faelle :
    vbvgAbwesenheit ⟨2024, 1, 1⟩ false true true = some .zulaessigMitZustellung ∧
    vbvgAbwesenheit ⟨2024, 1, 1⟩ false true false = some .beiDurchfuehrungNichtig ∧
    vbvgAbwesenheit ⟨2024, 1, 1⟩ false false true = some .beiDurchfuehrungNichtig ∧
    vbvgAbwesenheit ⟨2024, 1, 1⟩ true false false = some .nichtBetroffen ∧ vbvgAbwesenheit ⟨2005, 1, 1⟩ false true true = none ∧
    vbvgWiderrufZustaendig .p9abs1 .bezirksgericht 55 = some true ∧ vbvgWiderrufZustaendig .p9abs1 .bezirksgericht 56 = some false ∧
    vbvgWiderrufZustaendig .p9abs1 .landesgerichtEinzelrichter 100 = some true ∧
    vbvgWiderrufZustaendig .p9abs1 .landesgerichtEinzelrichter 101 = some false ∧
    vbvgWiderrufZustaendig .p9abs2 .bezirksgericht 10 = none ∧
    vbvgWiderrufZustaendig .p9abs1 .landesgerichtGeschworeneOderSchoeffen 200 = none := by
  decide

/-- **Satz (§ 26):** Die Staatsanwaltschaft verständigt über Verfahren und Einstellung oder Rücktritt, sonst das Gericht. -/
theorem vbvgVerstaendigung_faelle :
    vbvgVerstaendigungspflicht ⟨2024, 1, 1⟩ .ermittlungsverfahren = some .staatsanwaltschaft ∧
    vbvgVerstaendigungspflicht ⟨2024, 1, 1⟩ .sonstigeBeendigung = some .gericht ∧
    vbvgVerstaendigungspflicht ⟨2007, 12, 31⟩ .sonstigeBeendigung = none ∧
    vbvgUeberwachungsersuchen ⟨2024, 1, 1⟩ .staatsanwaltschaft true .weisung false = some true ∧
    vbvgUeberwachungsersuchen ⟨2024, 1, 1⟩ .gericht true .massnahmeParagraph19 false = some true ∧
    vbvgUeberwachungsersuchen ⟨2024, 1, 1⟩ .gericht false .weisung false = some false ∧
    vbvgUeberwachungsersuchen ⟨2024, 1, 1⟩ .gericht true .anderes false = some false ∧
    vbvgUeberwachungsersuchen ⟨2007, 12, 31⟩ .gericht true .weisung false = some true ∧
    vbvgUeberwachungsersuchen ⟨2007, 12, 31⟩ .staatsanwaltschaft true .massnahmeParagraph19 true = some true ∧
    vbvgUeberwachungsersuchen ⟨2007, 12, 31⟩ .staatsanwaltschaft true .massnahmeParagraph19 false = none ∧
    vbvgUeberwachungsersuchen ⟨2007, 12, 31⟩ .staatsanwaltschaft true .weisung true = none ∧
    vbvgUeberwachungsersuchen ⟨2007, 12, 31⟩ .staatsanwaltschaft false .massnahmeParagraph19 true = some false ∧
    vbvgUeberwachungsersuchen ⟨2005, 12, 31⟩ .gericht true .weisung false = none := by
  decide

end AustrianLawLean.VbVG.Hauptverfahren
