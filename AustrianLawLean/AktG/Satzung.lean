import AustrianLawLean.AktG.Stimmrecht

/-!
# Aktiengesellschaft: die Satzung, Sacheinlagen, Errichtung und Gründungsbericht (§§ 16 bis 24 AktG)

Die **Satzung** ist der Gesellschaftsvertrag der Aktiengesellschaft. Eine **Sacheinlage** ist eine Einlage, die nicht in Geld geleistet wird (etwa ein
Grundstück); eine **Sachübernahme** heißt, dass die Gesellschaft einen Gegenstand übernimmt und dafür bezahlt.

Das Modul erfasst die Form der Satzung und die Angaben bei der Aktienübernahme (§ 16), den Mindestinhalt (§ 17), das Blatt für Veröffentlichungen
(§ 18), Sondervorteile und Gründungsaufwand (§ 19), Sacheinlagen und Sachübernahmen (§ 20), die Errichtung (§ 21), die nachträgliche Übernahme (§ 22),
die ersten Organe (§ 23) und den Gründungsbericht (§ 24). Die Form der Satzung ist wie bei der GmbH gebaut und ruft `GmbHG.Gesellschaftsvertrag4`
auf. Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem 1. August 2009 ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 16 (`NOR40109148`), § 17 (`NOR40109149`), § 18 (`NOR40109150`), § 19 (`NOR40109151`), § 20 (`NOR40109152`), § 21 (`NOR40109153`), § 22 (`NOR40109154`), § 23 (`NOR40109155`), § 24 (`NOR40109156`).

Zitate:
* **§ 16 AktG:**
  * § 16 Abs 1 Satz 1: „Die Satzung muß in Form eines Notariatsakts festgestellt werden.“
  * § 16 Abs 1 Satz 2: „Bevollmächtigte bedürfen einer öffentlich beglaubigten Vollmacht.“
  * § 16 Abs 2: „In der Urkunde sind die Namen der Gründer, bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl, der Ausgabebetrag und, wenn mehrere Gattungen bestehen, die Gattung der Aktien anzugeben, die jeder Beteiligte übernimmt.“
* **§ 17 AktG:**
  * § 17 Satz 1: „Die Satzung muß bestimmen:“
  * § 17 Z 1: „die Firma und den Sitz der Gesellschaft;“
  * § 17 Z 2: „den Gegenstand des Unternehmens;“
  * § 17 Z 3: „die Höhe des Grundkapitals, weiters ob Inhaber- oder Namensaktien ausgegeben werden;“
  * § 17 Z 4: „ob das Grundkapital in Nennbetragsaktien oder Stückaktien zerlegt ist, bei Nennbetragsaktien die Nennbeträge der einzelnen Aktien, bei Stückaktien deren Zahl und, wenn mehrere Gattungen bestehen, die Gattung der einzelnen Aktien;“
  * § 17 Z 5: „die Art der Zusammensetzung des Vorstands (Zahl der Vorstandsmitglieder);“
  * § 17 Z 6: „die Form der Veröffentlichungen der Gesellschaft.“
* **§ 18 AktG:**
  * § 18 Satz 1: „Bestimmt das Gesetz oder die Satzung, daß eine Veröffentlichung der Gesellschaft zu erfolgen hat, so ist sie in der „Wiener Zeitung“ einzurücken.“
  * § 18 Satz 2: „Daneben kann die Satzung auch andere Blätter oder elektronische Informationsmedien als Bekanntmachungsblätter bezeichnen.“
* **§ 19 AktG:**
  * § 19 Abs 1: „Jeder einem einzelnen Aktionär oder einem Dritten eingeräumte besondere Vorteil muß in der Satzung unter Bezeichnung des Berechtigten festgesetzt werden.“
  * § 19 Abs 2: „Von dieser Festsetzung gesondert ist in der Satzung der Gesamtaufwand festzusetzen, der zu Lasten der Gesellschaft an Aktionäre oder an andere Personen als Entschädigung oder als Belohnung für die Gründung oder ihre Vorbereitung gewährt wird.“
  * § 19 Abs 3 Satz 1: „Ohne diese Festsetzung sind solche Abkommen und die Rechtshandlungen zu ihrer Ausführung der Gesellschaft gegenüber unwirksam.“
  * § 19 Abs 3 Satz 2: „Nach Eintragung der Gesellschaft in das Firmenbuch kann die Unwirksamkeit nicht durch Satzungsänderung geheilt werden.“
* **§ 20 AktG:**
  * § 20 Abs 1: „Sollen Aktionäre Einlagen machen, die nicht durch Einzahlung des Ausgabebetrags der Aktien zu leisten sind (Sacheinlagen), oder soll die Gesellschaft vorhandene oder herzustellende Anlagen oder sonstige Vermögensgegenstände übernehmen (Sachübernahmen), so müssen in der Satzung festgesetzt werden der Gegenstand der Sacheinlage oder der Sachübernahme, die Person, von der die Gesellschaft den Gegenstand erwirbt, und bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl der bei der Sacheinlage zu gewährenden Aktien oder die bei der Sachübernahme zu gewährende Vergütung.“
  * § 20 Abs 2 Satz 1: „Sacheinlagen oder Sachübernahmen können nur Vermögensgegenstände sein, deren wirtschaftlicher Wert feststellbar ist.“
  * § 20 Abs 2 Satz 2: „Verpflichtungen zu Dienstleistungen können nicht Sacheinlagen oder Sachübernahmen sein.“
  * § 20 Abs 3 Satz 1: „Ohne eine Festsetzung gemäß Abs. 1 sind Vereinbarungen über Sacheinlagen und Sachübernahmen und die Rechtshandlungen zu ihrer Ausführung der Gesellschaft gegenüber unwirksam.“
  * § 20 Abs 3 Satz 2: „Ist die Gesellschaft eingetragen, so wird die Gültigkeit der Satzung durch diese Unwirksamkeit nicht berührt.“
  * § 20 Abs 3 Satz 3: „Bei unwirksamer Vereinbarung einer Sacheinlage bleibt der Aktionär verpflichtet, den Ausgabebetrag der Aktie einzuzahlen.“
  * § 20 Abs 3 Satz 4: „Nach Eintragung der Gesellschaft in das Firmenbuch kann die Unwirksamkeit nicht durch Satzungsänderung geheilt werden.“
* **§ 21 AktG:**
  * § 21: „Mit der Übernahme aller Aktien durch die Gründer ist die Gesellschaft errichtet.“
* **§ 22 AktG:**
  * § 22 Satz 1: „Übernehmen die Gründer Aktien, die sie bei der Feststellung der Satzung noch nicht übernommen haben, so bedarf es notarieller Beurkundung.“
  * § 22 Satz 2: „In der Urkunde sind bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl, der Ausgabebetrag und, wenn mehrere Gattungen bestehen, die Gattung der von jedem Beteiligten übernommenen Aktien anzugeben.“
* **§ 23 AktG:**
  * § 23 Abs 1 Satz 1: „Die Gründer haben den ersten Aufsichtsrat der Gesellschaft und die Abschlußprüfer für den ersten Jahresabschluß zu bestellen.“
  * § 23 Abs 1 Satz 2: „Die Bestellung bedarf notarieller Beurkundung.“
  * § 23 Abs 2: „Der Aufsichtsrat bestellt den ersten Vorstand.“
* **§ 24 AktG:**
  * § 24 Abs 1: „Die Gründer haben einen schriftlichen Bericht über den Hergang der Gründung zu erstatten (Gründungsbericht).“
  * § 24 Abs 2 Satz 1: „Im Gründungsbericht sind die wesentlichen Umstände darzulegen, von denen die Angemessenheit der für eingelegte oder übernommene Gegenstände gewährten Leistungen abhängt.“
  * § 24 Abs 2 Satz 2: „Dabei sind anzugeben die vorausgegangenen Rechtsgeschäfte, die auf den Erwerb durch die Gesellschaft hingezielt haben, ferner die Anschaffungs- und Herstellungskosten aus den letzten beiden Jahren und im Fall des Übergangs eines Unternehmens auf die Gesellschaft der Betriebsertrag aus den letzten beiden Geschäftsjahren.“
  * § 24 Abs 3: „Im Gründungsbericht ist ferner anzugeben, ob und in welchem Umfang bei der Gründung für Rechnung eines Mitglieds des Vorstands oder des Aufsichtsrats Aktien übernommen sind und ob und in welcher Weise ein Mitglied des Vorstands oder des Aufsichtsrats sich einen besonderen Vorteil oder für die Gründung oder ihre Vorbereitung eine Entschädigung oder Belohnung ausbedungen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Außerdem (sinngemäß, nicht wörtlich): Nach dem WZEVI-Gesetz (BGBl. I Nr. 46/2023, §§ 6 Abs 1 und 12 Abs 2) sind durch Bundesrecht angeordnete
Veröffentlichungen in der Wiener Zeitung seit 1. Juli 2023 auf der Elektronischen Verlautbarungs- und Informationsplattform des Bundes (EVI) vorzunehmen.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: ‚AktG §17‘ sieben Treffer, ‚AktG §18‘ zwei, ‚AktG §19‘ keine, ‚AktG §20‘ fünf, ‚AktG §21‘ zwei,
§§ 16, 22 bis 24 keine; Suche ‚verdeckte Sacheinlage‘ mit Aktiengesellschaft zwei Rechtssätze und fünf Entscheidungstexte.

* **OGH RS0054821** (6Ob4/95, `ECLI:AT:OGH0002:1995:RS0054821`), zu § 18 AktG: »Durch die Bestimmung des § 65 Abs 1 BWG wurde dem § 18 AktG nicht derogiert.«
  Die Entscheidung stammt aus der Zeit der Wiener Zeitung.
* **OGH RS0114152** (6Ob167/00b, 6Ob28/13f, `ECLI:AT:OGH0002:2000:RS0114152`): »Satzungsbestimmungen, die von zwingenden Vorschriften des Aktiengesetzes abweichen, sind wirkungslos.«
  Nicht gerechnet: Welche Vorschrift zwingend ist, sagt der jeweilige Paragraph.
* **OGH RS0118302** (1Ob253/03t, `ECLI:AT:OGH0002:2003:RS0118302`), zu § 20 Abs 2: »Was als "wirtschaftlicher Wert feststellbar ist", ist eine reine Tatfrage.«
  Deshalb ist der feststellbare wirtschaftliche Wert eine Wertung (`sacheinlageTauglich20`).
* **OGH 6Ob132/00f** (Entscheidungstext, zur GmbH): Die Bareinlagepflicht bleibt bei einer verdeckten Sacheinlage bestehen. Die Aussage ist zur GmbH ergangen; für die AG steht die Folge
  bei unwirksamer Sacheinlagevereinbarung in § 20 Abs 3 Satz 3.

## Befunde

* **Notariatsakt und beglaubigte Vollmacht (`satzung_form`, `vollmacht_weniger_als_gmbh`):** Anders als bei der GmbH verlangt das AktG für den Bevollmächtigten eine öffentlich beglaubigte Vollmacht, aber keine besondere für dieses Geschäft.
* **Was fehlt in der Satzung (`mindestinhalt_leer`):** § 17 zählt auf, was drin stehen muss. Welche Folge ein Fehlen hat, sagt § 17 nicht (die Prüfung steht bei der Eintragung, § 31).
* **Veröffentlichung heute in EVI (`pflichtorgan_wechsel`):** Der Gesetzestext nennt noch die Wiener Zeitung; seit 1. Juli 2023 ist es die EVI. Zusätzliche Blätter darf die Satzung bestimmen, sie ersetzen das Pflichtorgan nicht.
* **Ohne Festsetzung unwirksam (`sondervorteil_ohne_festsetzung`, `gruendungsaufwand_festsetzung`, `sacheinlage_ohne_festsetzung`):** Sondervorteile, Gründungsaufwand, Sacheinlagen und Sachübernahmen müssen in der Satzung stehen; sonst sind die Abkommen gegenüber der Gesellschaft unwirksam. Beim Gründungsaufwand über dem festgesetzten Betrag ist offen, was mit dem Mehrbetrag geschieht. Nach der Eintragung heilt keine Satzungsänderung (`keine_heilung`).
* **Dienste sind nie eine Sacheinlage (`dienstleistung_keine_sacheinlage`):** Wer eine unwirksame Sacheinlage vereinbart hat, muss den Ausgabebetrag in Geld zahlen.

**Annahmen:** (1) Beträge in Cent. (2) § 18 ordnet das Blatt selbst bundesgesetzlich an, auch für Veröffentlichungen, die die Satzung vorsieht; deshalb gilt auch für diese das WZEVI-Gesetz.

## Spannungen

**Wortlautfragen:** § 19 Abs 3 Satz 1 nennt nur das Fehlen „dieser Festsetzung“. Liegt der Gründungsaufwand über dem festgesetzten Gesamtbetrag, kann man sagen, für den Mehrbetrag fehle eine Festsetzung (dann unwirksam), oder die Festsetzung als solche liege vor (dann trifft Satz 1 nicht). Näher liegt die erste Lesart; `aufwandFolge19` gibt `offen`, weil der Wortlaut den Teilbetrag nicht nennt und dazu keine Entscheidung gefunden wurde.

## Nicht modelliert

* Die frühen Fassungen dieser Paragraphen (vor 1. August 2009).
* Die Rechtsfolge fehlender Angaben: Fehlen in der Satzung Firma, Höhe des Grundkapitals oder Gegenstand des Unternehmens, kann auf Nichtigerklärung geklagt werden (§ 216 Abs 1 Z 1, binnen einem Jahr ab Eintragung nach Abs 3); diese Klage ist nicht modelliert. Sonst prüft das Gericht bei der Eintragung (§ 31).
* Die verdeckte Sacheinlage (Umgehung durch Bareinlage und Rückkauf): nach dem Gesetzeswortlaut nicht eigens geregelt.
* @nicht-modelliert p18/t1/satz2: Bloße Erlaubnis, weitere Bekanntmachungsblätter zu bestimmen; sie ändern das Pflichtorgan nach Satz 1 nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 18, 19, 20, 21, 22, 23, 24 AktG, OGH RS0054821, RS0114152, RS0118302 | `satzung_form`, `keine_heilung`, `dienstleistung_keine_sacheinlage`, `gruendungsaufwand_festsetzung`

namespace AustrianLawLean.AktG.Satzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)
open AustrianLawLean.AktG.Grundzuege (Aktienart)
open AustrianLawLean.GmbHG.Gesellschaftsvertrag4 (Form4 formErfordernis4 vollmacht4)

/-- Seit diesem Tag ersetzt die EVI die Wiener Zeitung als Pflichtblatt (WZEVI-Gesetz). -/
def beginnEvi : Datum := ⟨2023, 7, 1⟩

/-! ## Form (§ 16) -/

/-- **§ 16 Abs 1 Satz 1:** Die Satzung muss in Form eines Notariatsakts festgestellt werden. Rechnung wie beim GmbH-Gesellschaftsvertrag
    (`formErfordernis4`).
    * @key p16/abs1/satz1 -/
def satzungForm16 (tag : Datum) (f : Form4) : Option Ausgang :=
  seit fassung2009 tag (formErfordernis4 .wortlaut .gesellschaftsvertrag f)

/-- **§ 16 Abs 1 Satz 2:** Bevollmächtigte brauchen eine öffentlich beglaubigte Vollmacht. Anders als § 4 Abs 3 GmbHG verlangt der Satz keine
    besondere Vollmacht für dieses Geschäft.
    * @key p16/abs1/satz2 -/
def vollmacht16 (tag : Datum) (handeltDurchBevollmaechtigten oeffentlichBeglaubigt : Bool) : Option Ausgang :=
  seit fassung2009 tag (if handeltDurchBevollmaechtigten then notwendigeBedingung (Wertung.ofBool oeffentlichBeglaubigt) else .nichtGeregelt)

/-- Die Angaben, die eine Übernahmeurkunde (§ 16 Abs 2, § 22) für einen Beteiligten enthält. -/
structure Uebernahme where
  /-- Name des Gründers. -/
  name : Bool
  /-- Nennbetrag (Nennbetragsaktien) oder Zahl (Stückaktien). -/
  nennbetragOderZahl : Bool
  /-- Ausgabebetrag. -/
  ausgabebetrag : Bool
  /-- Gattung. -/
  gattung : Bool
  deriving DecidableEq, Repr

/-- Eine fehlende Angabe der Übernahmeurkunde. -/
inductive AngabeUebernahme where
  /-- Name. -/
  | name
  /-- Nennbetrag bzw. Zahl (nach der Aktienart). -/
  | nennbetrag
  /-- Zahl der Stückaktien. -/
  | zahl
  /-- Ausgabebetrag. -/
  | ausgabebetrag
  /-- Gattung. -/
  | gattung
  deriving DecidableEq, Repr

/-- Die gemeinsame Liste: `mitNamen` nach § 16 Abs 2, ohne nach § 22 Satz 2. -/
def fehlend (mitNamen : Bool) (art : Aktienart) (mehrereGattungen : Bool) (u : Uebernahme) : List AngabeUebernahme :=
  (if mitNamen && !u.name then [.name] else []) ++
  (if u.nennbetragOderZahl then [] else [match art with | .nennbetrag => .nennbetrag | .stueck => .zahl]) ++
  (if u.ausgabebetrag then [] else [.ausgabebetrag]) ++ (if mehrereGattungen && !u.gattung then [.gattung] else [])

/-- **§ 16 Abs 2:** Was in der Urkunde je Beteiligtem fehlt: Name, Nennbetrag oder Stückzahl, Ausgabebetrag, bei mehreren Gattungen die Gattung.
    * @key p16/abs2 -/
def fehlendeAngaben16 (tag : Datum) (art : Aktienart) (mehrereGattungen : Bool) (u : Uebernahme) : Option (List AngabeUebernahme) :=
  seit fassung2009 tag (fehlend true art mehrereGattungen u)

/-! ## Mindestinhalt (§ 17) und Veröffentlichungen (§ 18) -/

/-- Was die Satzung enthält (§ 17). -/
structure Satzung17 where
  /-- Firma (Z 1). -/
  firma : Bool
  /-- Sitz (Z 1). -/
  sitz : Bool
  /-- Gegenstand des Unternehmens (Z 2). -/
  gegenstand : Bool
  /-- Höhe des Grundkapitals (Z 3). -/
  grundkapital : Bool
  /-- Ob Inhaber- oder Namensaktien ausgegeben werden (Z 3). -/
  inhaberOderNamen : Bool
  /-- Ob Nennbetrags- oder Stückaktien (Z 4). -/
  nennbetragOderStueck : Bool
  /-- Nennbeträge der einzelnen Aktien bzw. Zahl der Stückaktien (Z 4). -/
  nennbetraegeOderZahl : Bool
  /-- Gattung der einzelnen Aktien (Z 4). -/
  gattungen : Bool
  /-- Zahl der Vorstandsmitglieder (Z 5). -/
  vorstandszahl : Bool
  /-- Form der Veröffentlichungen (Z 6). -/
  veroeffentlichungsform : Bool
  deriving DecidableEq, Repr

/-- Ein fehlender Punkt des § 17. -/
inductive Punkt17 where
  /-- Z 1 Firma. -/
  | firma
  /-- Z 1 Sitz. -/
  | sitz
  /-- Z 2 Gegenstand. -/
  | gegenstand
  /-- Z 3 Höhe des Grundkapitals. -/
  | grundkapital
  /-- Z 3 Inhaber- oder Namensaktien. -/
  | inhaberOderNamen
  /-- Z 4 Zerlegung. -/
  | zerlegung
  /-- Z 4 Nennbeträge. -/
  | nennbetraege
  /-- Z 4 Zahl der Stückaktien. -/
  | zahlDerAktien
  /-- Z 4 Gattungen. -/
  | gattungen
  /-- Z 5 Vorstandszahl. -/
  | vorstandszahl
  /-- Z 6 Veröffentlichungsform. -/
  | veroeffentlichungsform
  deriving DecidableEq, Repr

/-- **§ 17:** Die Liste der fehlenden Punkte. Welche Rechtsfolge ein Fehlen hat, sagt § 17 nicht.
    * @key p17/t1/satz1
    * @key p17/z1
    * @key p17/z2
    * @key p17/z3
    * @key p17/z4
    * @key p17/z5
    * @key p17/z6 -/
def fehlendeSatzungspunkte17 (tag : Datum) (art : Aktienart) (mehrereGattungen : Bool) (s : Satzung17) : Option (List Punkt17) :=
  seit fassung2009 tag
    ((if s.firma then [] else [.firma]) ++ (if s.sitz then [] else [.sitz]) ++ (if s.gegenstand then [] else [.gegenstand]) ++
    (if s.grundkapital then [] else [.grundkapital]) ++ (if s.inhaberOderNamen then [] else [.inhaberOderNamen]) ++
    (if s.nennbetragOderStueck then [] else [.zerlegung]) ++
    (if s.nennbetraegeOderZahl then [] else [match art with | .nennbetrag => .nennbetraege | .stueck => .zahlDerAktien]) ++
    (if mehrereGattungen && !s.gattungen then [.gattungen] else []) ++ (if s.vorstandszahl then [] else [.vorstandszahl]) ++
    (if s.veroeffentlichungsform then [] else [.veroeffentlichungsform]))

/-- Das Pflichtblatt. -/
inductive Medium18 where
  /-- Wiener Zeitung (bis 30. Juni 2023). -/
  | wienerZeitung
  /-- Elektronische Verlautbarungs- und Informationsplattform des Bundes. -/
  | evi
  deriving DecidableEq, Repr

/-- **§ 18 Satz 1:** Wo muss veröffentlicht werden, wenn Gesetz oder Satzung eine Veröffentlichung anordnen? Ohne Anordnung sagt § 18 nichts
    (Ergebnis `some none`); vor dem 1. August 2009 `none`.
    * @key p18/t1/satz1 -/
def pflichtmedium18 (tag : Datum) (veroeffentlichungAngeordnet : Bool) : Option (Option Medium18) :=
  seit fassung2009 tag (if veroeffentlichungAngeordnet then some (if Datum.lt tag beginnEvi then .wienerZeitung else .evi) else none)

/-! ## Sondervorteile und Gründungsaufwand (§ 19) -/

/-- **§ 19 Abs 1 und 3 Satz 1:** Ein besonderer Vorteil für einen Aktionär oder Dritten muss in der Satzung unter Bezeichnung des Berechtigten
    festgesetzt werden; sonst sind die Abkommen und Ausführungshandlungen der Gesellschaft gegenüber unwirksam (`besteht`: unwirksam).
    * @key p19/abs1
    * @key p19/abs3/satz1 -/
def sondervorteilUnwirksam19 (tag : Datum) (festgesetzt berechtigterBezeichnet : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (!(festgesetzt && berechtigterBezeichnet))))

/-- Der Gründungsaufwand, nach der Festsetzung geteilt. -/
structure AufwandFolge19 where
  /-- Vom festgesetzten Gesamtbetrag gedeckter Teil (Cent); ihn trifft Abs 3 Satz 1 nicht. -/
  festgesetzterTeil : Nat
  /-- Nicht gedeckter Teil (Cent). -/
  mehrbetrag : Nat
  /-- Sind die Abkommen über den `mehrbetrag` der Gesellschaft gegenüber unwirksam? (`besteht`: unwirksam). -/
  unwirksam : Ausgang
  deriving DecidableEq, Repr

/-- **§ 19 Abs 2 und 3 Satz 1:** Der Gründungsaufwand (Entschädigung oder Belohnung für Gründung oder Vorbereitung zu Lasten der Gesellschaft) ist
    gesondert als Gesamtbetrag festzusetzen. Ohne Festsetzung sind die Abkommen unwirksam; über der Festsetzung ist die Folge für den Mehrbetrag offen.
    * @key p19/abs2
    * @key p19/abs3/satz1 -/
def aufwandFolge19 (tag : Datum) (festgesetzterGesamtbetrag : Option Nat) (aufwand : Nat) : Option AufwandFolge19 :=
  seit fassung2009 tag (
    let gedeckt := min aufwand (festgesetzterGesamtbetrag.getD 0)
    let mehr := aufwand - gedeckt
    ⟨gedeckt, mehr, if mehr = 0 then .nichtGeregelt else if festgesetzterGesamtbetrag.isNone then .besteht else .offen⟩)

/-- **§ 19 Abs 3 Satz 2 und § 20 Abs 3 Satz 4:** Nach der Eintragung kann die Unwirksamkeit nicht durch Satzungsänderung geheilt werden. Eine
    gemeinsame Regel für beide Sätze.
    * @key p19/abs3/satz2
    * @key p20/abs3/satz4 -/
def heilungDurchSatzungsaenderung (tag : Datum) (eingetragen : Bool) : Option Ausgang :=
  seit fassung2009 tag (if eingetragen then .ausgeschlossen else .nichtGeregelt)

/-! ## Sacheinlagen und Sachübernahmen (§ 20) -/

/-- Sacheinlage oder Sachübernahme. -/
inductive Art20 where
  /-- Einlage, die nicht in Geld geleistet wird. -/
  | sacheinlage
  /-- Übernahme von Anlagen oder Vermögensgegenständen gegen Vergütung. -/
  | sachuebernahme
  deriving DecidableEq, Repr

/-- Was die Satzung zur Sacheinlage oder Sachübernahme festsetzt. -/
structure Festsetzung20 where
  /-- Gegenstand. -/
  gegenstand : Bool
  /-- Person, von der die Gesellschaft erwirbt. -/
  veraeusserer : Bool
  /-- Nennbetrag bzw. Stückzahl der gewährten Aktien. -/
  aktien : Bool
  /-- Vergütung. -/
  verguetung : Bool
  deriving DecidableEq, Repr

/-- Eine fehlende Angabe nach § 20 Abs 1. -/
inductive Angabe20 where
  /-- Gegenstand. -/
  | gegenstand
  /-- Veräußerer. -/
  | veraeusserer
  /-- Aktien (Sacheinlage). -/
  | aktien
  /-- Vergütung (Sachübernahme). -/
  | verguetung
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1:** Was fehlt in der Satzung: Gegenstand, Person und je nach Art die Aktien oder die Vergütung.
    * @key p20/abs1 -/
def fehlendeFestsetzung20 (tag : Datum) (art : Art20) (f : Festsetzung20) : Option (List Angabe20) :=
  seit fassung2009 tag
    ((if f.gegenstand then [] else [.gegenstand]) ++ (if f.veraeusserer then [] else [.veraeusserer]) ++
    (match art with
      | .sacheinlage => if f.aktien then [] else [.aktien]
      | .sachuebernahme => if f.verguetung then [] else [.verguetung]))

/-- **§ 20 Abs 2:** Tauglich ist nur ein Vermögensgegenstand mit feststellbarem wirtschaftlichem Wert; Verpflichtungen zu Dienstleistungen nie.
    * @key p20/abs2/satz1
    * @key p20/abs2/satz2 -/
def sacheinlageTauglich20 (tag : Datum) (dienstleistungsverpflichtung : Bool) (wirtschaftlicherWertFeststellbar : Wertung) : Option Ausgang :=
  seit fassung2009 tag (if dienstleistungsverpflichtung then .ausgeschlossen else notwendigeBedingung wirtschaftlicherWertFeststellbar)

/-- **§ 20 Abs 3 Satz 1:** Ohne Festsetzung sind Vereinbarungen und Ausführungshandlungen der Gesellschaft gegenüber unwirksam (`besteht`: unwirksam).
    * @key p20/abs3/satz1 -/
def sacheinlageUnwirksam20 (tag : Datum) (festgesetzt : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (!festgesetzt)))

/-- **§ 20 Abs 3 Satz 2:** Ist die Gesellschaft eingetragen, bleibt die Satzung trotz der Unwirksamkeit gültig (`besteht`: gültig bleibt).
    * @key p20/abs3/satz2 -/
def satzungBleibtGueltig20 (tag : Datum) (eingetragen : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool eingetragen))

/-- **§ 20 Abs 3 Satz 3:** Bei unwirksamer Vereinbarung einer Sacheinlage (ohne Festsetzung, Satz 1) bleibt der Aktionär verpflichtet, den
    Ausgabebetrag einzuzahlen. Bei einer Sachübernahme ordnet der Satz das nicht an.
    * @key p20/abs3/satz3 -/
def bareinzahlungBleibt20 (tag : Datum) (art : Art20) (festgesetzt : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (decide (art = .sacheinlage) && !festgesetzt)))

/-! ## Errichtung (§§ 21, 22), erste Organe (§ 23), Gründungsbericht (§ 24) -/

/-- **§ 21:** Mit der Übernahme aller Aktien durch die Gründer ist die Gesellschaft errichtet. Keine Aktien oder mehr übernommen als vorhanden: `none`.
    * @key p21/t1 -/
def errichtet21 (tag : Datum) (aktienGesamt vonGruendernUebernommen : Nat) : Option Ausgang :=
  if aktienGesamt = 0 ∨ aktienGesamt < vonGruendernUebernommen then none
  else seit fassung2009 tag (folgeWenn (Wertung.ofBool (decide (vonGruendernUebernommen = aktienGesamt))))

/-- **§ 22 Satz 1:** Übernehmen die Gründer Aktien, die sie bei der Feststellung der Satzung noch nicht übernommen haben, braucht es notarielle
    Beurkundung (`ausgeschlossen`: ohne Beurkundung). Für andere Übernehmer und für bei der Feststellung übernommene Aktien sagt der Satz nichts.
    * @key p22/t1/satz1 -/
def beurkundungErfuellt22 (tag : Datum) (gruender beiFeststellungNochNichtUebernommen notariellBeurkundet : Bool) : Option Ausgang :=
  seit fassung2009 tag (if gruender && beiFeststellungNochNichtUebernommen then notwendigeBedingung (Wertung.ofBool notariellBeurkundet)
    else .nichtGeregelt)

/-- **§ 22 Satz 2:** Was in dieser Urkunde je Beteiligtem fehlt (ohne die Namen, die der Satz nicht verlangt).
    * @key p22/t1/satz2 -/
def fehlendeAngaben22 (tag : Datum) (art : Aktienart) (mehrereGattungen : Bool) (u : Uebernahme) : Option (List AngabeUebernahme) :=
  seit fassung2009 tag (fehlend false art mehrereGattungen u)

/-- Wen oder was man bei der Gründung bestellt. -/
inductive Bestellt23 where
  /-- Der erste Aufsichtsrat. -/
  | aufsichtsrat
  /-- Die Abschlussprüfer für den ersten Jahresabschluss. -/
  | abschlusspruefer
  /-- Der erste Vorstand. -/
  | vorstand
  deriving DecidableEq, Repr

/-- Wer bestellt. -/
inductive Besteller23 where
  /-- Die Gründer. -/
  | gruender
  /-- Der Aufsichtsrat. -/
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- **§ 23 Abs 1 Satz 1 und Abs 2:** Die Gründer bestellen den ersten Aufsichtsrat und die ersten Abschlussprüfer, der Aufsichtsrat den ersten
    Vorstand.
    * @key p23/abs1/satz1
    * @key p23/abs2 -/
def besteller23 (tag : Datum) (b : Bestellt23) : Option Besteller23 :=
  seit fassung2009 tag (match b with
    | .aufsichtsrat | .abschlusspruefer => .gruender
    | .vorstand => .aufsichtsrat)

/-- **§ 23 Abs 1 Satz 2:** Die Bestellung durch die Gründer bedarf notarieller Beurkundung; für den ersten Vorstand sagt Abs 2 das nicht.
    * @key p23/abs1/satz2 -/
def beurkundungDerBestellung23 (tag : Datum) (b : Bestellt23) : Option Ausgang :=
  seit fassung2009 tag (match b with
    | .aufsichtsrat | .abschlusspruefer => .besteht
    | .vorstand => .nichtGeregelt)

/-- Was der Gründungsbericht enthält (§ 24). -/
structure Bericht24 where
  /-- Schriftlich. -/
  schriftlich : Bool
  /-- Wesentliche Umstände für die Angemessenheit der Leistungen. -/
  wesentlicheUmstaende : Bool
  /-- Vorausgegangene Rechtsgeschäfte, die auf den Erwerb hingezielt haben. -/
  vorausgegangeneGeschaefte : Bool
  /-- Anschaffungs- und Herstellungskosten der letzten zwei Jahre. -/
  kostenZweiJahre : Bool
  /-- Betriebsertrag der letzten zwei Geschäftsjahre. -/
  ertragZweiJahre : Bool
  /-- Angaben nach Abs 3 (Aktien und Vorteile für Vorstand und Aufsichtsrat, auch ‚keine‘). -/
  abs3 : Bool
  deriving DecidableEq, Repr

/-- Ein fehlender Punkt des Gründungsberichts. -/
inductive Punkt24 where
  /-- Schriftform. -/
  | schriftlich
  /-- Wesentliche Umstände. -/
  | wesentlicheUmstaende
  /-- Vorausgegangene Rechtsgeschäfte. -/
  | vorausgegangeneGeschaefte
  /-- Kosten der letzten zwei Jahre. -/
  | kosten
  /-- Betriebsertrag. -/
  | ertrag
  /-- Angaben nach Abs 3. -/
  | abs3
  deriving DecidableEq, Repr

/-- **§ 24:** Die fehlenden Punkte. `gegenstaendeEingelegtOderUebernommen`: Gibt es Sacheinlagen oder Sachübernahmen (nur dann betreffen Abs 2 Satz 1
    und 2 sie)? `unternehmenGehtUeber`: Geht ein Unternehmen auf die Gesellschaft über (dann auch der Betriebsertrag)?
    * @key p24/abs1
    * @key p24/abs2/satz1
    * @key p24/abs2/satz2
    * @key p24/abs3 -/
def fehlendeBerichtspunkte24 (tag : Datum) (gegenstaendeEingelegtOderUebernommen unternehmenGehtUeber : Bool) (b : Bericht24) :
    Option (List Punkt24) :=
  seit fassung2009 tag
    ((if b.schriftlich then [] else [.schriftlich]) ++
    (if gegenstaendeEingelegtOderUebernommen && !b.wesentlicheUmstaende then [.wesentlicheUmstaende] else []) ++
    (if gegenstaendeEingelegtOderUebernommen && !b.vorausgegangeneGeschaefte then [.vorausgegangeneGeschaefte] else []) ++
    (if gegenstaendeEingelegtOderUebernommen && !b.kostenZweiJahre then [.kosten] else []) ++
    (if unternehmenGehtUeber && !b.ertragZweiJahre then [.ertrag] else []) ++ (if b.abs3 then [] else [.abs3]))

/-! ## Sätze -/

/-- § 16 Abs 1: Notariatsakt, auch elektronisch; eine andere Form genügt nicht. -/
theorem satzung_form :
    satzungForm16 ⟨2026, 12, 24⟩ .andereForm = some .ausgeschlossen ∧ satzungForm16 ⟨2026, 12, 24⟩ .notariatsakt = some .nichtGeregelt ∧
    satzungForm16 ⟨2026, 12, 24⟩ .elektronischerNotariatsakt = some .nichtGeregelt ∧ satzungForm16 ⟨2009, 7, 31⟩ .notariatsakt = none := by
  decide

/-- Eine beglaubigte Vollmacht ohne besondere Bezeichnung: bei der GmbH ausgeschlossen, bei der AG nicht. -/
theorem vollmacht_weniger_als_gmbh :
    vollmacht4 true .nein true = .ausgeschlossen ∧ vollmacht16 ⟨2026, 12, 24⟩ true true = some .nichtGeregelt ∧
    vollmacht16 ⟨2026, 12, 24⟩ true false = some .ausgeschlossen ∧ vollmacht16 ⟨2026, 12, 24⟩ false false = some .nichtGeregelt := by decide

/-- § 16 Abs 2 und § 22: gleiche Liste, § 22 ohne Namen. -/
theorem angaben_uebernahme :
    fehlendeAngaben16 ⟨2026, 12, 24⟩ .stueck true ⟨false, false, false, false⟩ = some [.name, .zahl, .ausgabebetrag, .gattung] ∧
    fehlendeAngaben22 ⟨2026, 12, 24⟩ .nennbetrag false ⟨false, false, true, false⟩ = some [.nennbetrag] := by decide

/-- § 17: Eine leere Satzung fehlt in allen Punkten, eine vollständige in keinem. -/
theorem mindestinhalt_leer :
    fehlendeSatzungspunkte17 ⟨2026, 12, 24⟩ .nennbetrag true ⟨false, false, false, false, false, false, false, false, false, false⟩
      = some [.firma, .sitz, .gegenstand, .grundkapital, .inhaberOderNamen, .zerlegung, .nennbetraege, .gattungen, .vorstandszahl,
        .veroeffentlichungsform] ∧
    fehlendeSatzungspunkte17 ⟨2026, 12, 24⟩ .stueck false ⟨true, true, true, true, true, true, false, false, true, true⟩ = some [.zahlDerAktien] ∧
    fehlendeSatzungspunkte17 ⟨2026, 12, 24⟩ .stueck true ⟨true, true, true, true, true, true, true, true, true, true⟩ = some [] := by decide

/-- § 18: Wiener Zeitung bis 30. Juni 2023, seither EVI; ohne Anordnung nichts. -/
theorem pflichtorgan_wechsel :
    pflichtmedium18 ⟨2023, 6, 30⟩ true = some (some .wienerZeitung) ∧ pflichtmedium18 ⟨2023, 7, 1⟩ true = some (some .evi) ∧
    pflichtmedium18 ⟨2026, 12, 24⟩ false = some none ∧ pflichtmedium18 ⟨2009, 7, 31⟩ true = none := by decide

/-- § 19: Ohne Festsetzung oder ohne Bezeichnung des Berechtigten unwirksam. -/
theorem sondervorteil_ohne_festsetzung :
    sondervorteilUnwirksam19 ⟨2026, 12, 24⟩ false true = some .besteht ∧ sondervorteilUnwirksam19 ⟨2026, 12, 24⟩ true false = some .besteht ∧
    sondervorteilUnwirksam19 ⟨2026, 12, 24⟩ true true = some .nichtGeregelt := by decide

/-- § 19 Abs 2 und 3: Ohne Festsetzung unwirksam, bis zum festgesetzten Betrag nicht, der Mehrbetrag offen; ohne Aufwand nichts. -/
theorem gruendungsaufwand_festsetzung :
    aufwandFolge19 ⟨2026, 12, 24⟩ none 1 = some ⟨0, 1, .besteht⟩ ∧
    aufwandFolge19 ⟨2026, 12, 24⟩ none 0 = some ⟨0, 0, .nichtGeregelt⟩ ∧
    aufwandFolge19 ⟨2026, 12, 24⟩ (some 100) 100 = some ⟨100, 0, .nichtGeregelt⟩ ∧
    aufwandFolge19 ⟨2026, 12, 24⟩ (some 100) 101 = some ⟨100, 1, .offen⟩ ∧
    aufwandFolge19 ⟨2026, 12, 24⟩ (some 100) 30 = some ⟨30, 0, .nichtGeregelt⟩ ∧
    aufwandFolge19 ⟨2009, 7, 31⟩ (some 100) 30 = none := by decide

/-- § 19 Abs 3 Satz 2, § 20 Abs 3 Satz 4: Nach der Eintragung keine Heilung. -/
theorem keine_heilung :
    heilungDurchSatzungsaenderung ⟨2026, 12, 24⟩ true = some .ausgeschlossen ∧
    heilungDurchSatzungsaenderung ⟨2026, 12, 24⟩ false = some .nichtGeregelt := by decide

/-- § 20 Abs 2 Satz 2: Dienste nie, selbst wenn ihr Wert feststellbar wäre. -/
theorem dienstleistung_keine_sacheinlage (w : Wertung) : sacheinlageTauglich20 ⟨2026, 12, 24⟩ true w = some .ausgeschlossen := by
  cases w <;> decide

/-- § 20: Festsetzungspflicht, Unwirksamkeit und die Bareinzahlung. -/
theorem sacheinlage_ohne_festsetzung :
    fehlendeFestsetzung20 ⟨2026, 12, 24⟩ .sacheinlage ⟨true, true, false, true⟩ = some [.aktien] ∧
    fehlendeFestsetzung20 ⟨2026, 12, 24⟩ .sachuebernahme ⟨false, false, true, false⟩ = some [.gegenstand, .veraeusserer, .verguetung] ∧
    sacheinlageUnwirksam20 ⟨2026, 12, 24⟩ false = some .besteht ∧ sacheinlageUnwirksam20 ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧
    bareinzahlungBleibt20 ⟨2026, 12, 24⟩ .sacheinlage false = some .besteht ∧ bareinzahlungBleibt20 ⟨2026, 12, 24⟩ .sacheinlage true = some .nichtGeregelt ∧
    bareinzahlungBleibt20 ⟨2026, 12, 24⟩ .sachuebernahme false = some .nichtGeregelt ∧
    satzungBleibtGueltig20 ⟨2026, 12, 24⟩ true = some .besteht ∧ satzungBleibtGueltig20 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    sacheinlageTauglich20 ⟨2026, 12, 24⟩ false .nein = some .ausgeschlossen ∧
    sacheinlageTauglich20 ⟨2026, 12, 24⟩ false .offen = some .offen ∧
    sacheinlageTauglich20 ⟨2026, 12, 24⟩ false .ja = some .nichtGeregelt := by decide

/-- § 21 bis § 23: Errichtung, Beurkundung, wer bestellt. -/
theorem errichtung_und_organe :
    errichtet21 ⟨2026, 12, 24⟩ 100 100 = some .besteht ∧ errichtet21 ⟨2026, 12, 24⟩ 100 99 = some .nichtGeregelt ∧
    errichtet21 ⟨2026, 12, 24⟩ 0 0 = none ∧ errichtet21 ⟨2026, 12, 24⟩ 100 101 = none ∧
    beurkundungErfuellt22 ⟨2026, 12, 24⟩ true true false = some .ausgeschlossen ∧ beurkundungErfuellt22 ⟨2026, 12, 24⟩ true true true = some .nichtGeregelt ∧
    beurkundungErfuellt22 ⟨2026, 12, 24⟩ false true false = some .nichtGeregelt ∧ beurkundungErfuellt22 ⟨2026, 12, 24⟩ true false false = some .nichtGeregelt ∧
    besteller23 ⟨2026, 12, 24⟩ .vorstand = some .aufsichtsrat ∧ besteller23 ⟨2026, 12, 24⟩ .abschlusspruefer = some .gruender ∧
    beurkundungDerBestellung23 ⟨2026, 12, 24⟩ .aufsichtsrat = some .besteht ∧
    beurkundungDerBestellung23 ⟨2026, 12, 24⟩ .vorstand = some .nichtGeregelt := by decide

/-- § 24: Abs 2 nur bei Sacheinlagen und Sachübernahmen, Abs 3 immer. -/
theorem gruendungsbericht_punkte :
    fehlendeBerichtspunkte24 ⟨2026, 12, 24⟩ false false ⟨true, false, false, false, false, true⟩ = some [] ∧
    fehlendeBerichtspunkte24 ⟨2026, 12, 24⟩ true false ⟨true, false, false, false, false, true⟩
      = some [.wesentlicheUmstaende, .vorausgegangeneGeschaefte, .kosten] ∧
    fehlendeBerichtspunkte24 ⟨2026, 12, 24⟩ true true ⟨false, true, true, true, false, false⟩ = some [.schriftlich, .ertrag, .abs3] := by decide

end AustrianLawLean.AktG.Satzung
