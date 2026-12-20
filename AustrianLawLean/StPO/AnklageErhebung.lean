import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Die Anklage und die Anklageschrift (§§ 210, 211 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 210 (`NOR40092952`), § 211 (`NOR40050670`).

Das Modul rechnet, **wann die Staatsanwaltschaft Anklage einzubringen hat und in welcher Form** (§ 210 Abs 1: Anklageschrift beim Landesgericht als Geschworenen- oder Schöffengericht, Strafantrag beim Landesgericht als Einzelrichter und beim Bezirksgericht), **wie sich mit der Anklage die Rollen ändern** (Abs 2: das Hauptverfahren beginnt, das Gericht leitet, die Staatsanwaltschaft wird Beteiligte), **wer danach Zwangsmittel anordnet und wer durchführt** (Abs 3 Satz 1 und 2), **was aus Einstellungsanträgen wird** (Abs 3 Satz 3, zum Antrag siehe `StPO.AntragEinstellung`), **wer außerhalb der Hauptverhandlung entscheidet** (Abs 4, § 32 Abs 3) und **was die Anklageschrift enthalten muss** (§ 211). Brücken führen zu `StPO.SachlicheZustaendigkeit` (zuständiges Hauptverfahrensgericht) und `StPO.Verfahrensstellen`.

Zitate:
* **§ 210 StPO:**
  * § 210 Abs 1: „Wenn auf Grund ausreichend geklärten Sachverhalts eine Verurteilung nahe liegt und kein Grund für die Einstellung des Verfahrens oder den Rücktritt von Verfolgung vorliegt, hat die Staatsanwaltschaft bei dem für das Hauptverfahren zuständigen Gericht Anklage einzubringen; beim Landesgericht als Geschworenen- oder Schöffengericht mit Anklageschrift, beim Landesgericht als Einzelrichter und beim Bezirksgericht mit Strafantrag.“
  * § 210 Abs 2 Satz 1: „Durch das Einbringen der Anklage beginnt das Hauptverfahren, dessen Leitung dem Gericht obliegt.“
  * § 210 Abs 2 Satz 2: „Die Staatsanwaltschaft wird zur Beteiligten des Verfahrens.“
  * § 210 Abs 3 Satz 1: „Die Festnahme des Angeklagten ist auf Antrag der Staatsanwaltschaft vom Gericht anzuordnen, auch andere Zwangsmittel und Beweisaufnahmen, die im Ermittlungsverfahren einer Anordnung oder Genehmigung der Staatsanwaltschaft bedürfen, sind nach Einbringen der Anklage durch das Gericht anzuordnen oder zu bewilligen.“
  * § 210 Abs 3 Satz 2: „Die Durchführung obliegt weiterhin der Kriminalpolizei; Berichte und Verständigungen hat sie an das Gericht zu richten.“
  * § 210 Abs 3 Satz 3: „Anträge auf Einstellung des Verfahrens (§ 108) sind nach dem Einbringen der Anklage nicht mehr zulässig, bereits eingebrachte werden gegenstandslos.“
  * § 210 Abs 4: „Außerhalb der Hauptverhandlung bestimmt sich die Zuständigkeit des Landesgerichts als Geschworenen- oder Schöffengericht nach § 32 Abs. 3.“
* **§ 211 StPO:**
  * § 211 Abs 1 Satz 1: „Die Anklageschrift hat anzuführen:“
  * § 211 Abs 1 Z 1: „den Namen des Angeklagten sowie weitere Angaben zur Person,“
  * § 211 Abs 1 Z 2: „Zeit, Ort und die näheren Umstände der Begehung der dem Angeklagten zur Last gelegten Tat und die gesetzliche Bezeichnung der durch sie verwirklichten strafbaren Handlung,“
  * § 211 Abs 1 Z 3: „die übrigen anzuwendenden Strafgesetze.“
  * § 211 Abs 2 Satz 1: „In der Anklageschrift hat die Staatsanwaltschaft ihre Anträge für das Hauptverfahren zu stellen und dabei insbesondere auch die Beweise anzuführen, die im Hauptverfahren aufgenommen werden sollen; die Zuständigkeit des angerufenen Gerichts ist erforderlichenfalls zu begründen.“
  * § 211 Abs 2 Satz 2: „Schließlich ist der Sachverhalt nach den Ergebnissen des Ermittlungsverfahrens zusammenzufassen und zu beurteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 210: 13 Treffer, 10 gelesen; § 211: 10 Treffer, alle gelesen. Nicht abgefragt: die übrigen drei Treffer zu § 210 sowie VwGH und VfGH.

* **OGH RS0126851** (`ECLI:AT:OGH0002:2011:RS0126851`, 11Os48/11k; 2011-05-19; zu § 210): »Die Staatsanwaltschaft leitet das Ermittlungsverfahren und ist demgemäß ab der Berichterstattung der Kriminalpolizei nach § 113 Abs 2 StPO in diesem Abschnitt des Strafprozesses ua für die Verwahrung sichergestellter Gegenstände verantwortlich. Durch die Einbringung der Anklage verliert sie diese verfahrensführende Rolle an das Gericht und wird zur bloßen Beteiligten.«
  Gerechnet in `verfahrensfuehrung` und `rolleDerStaatsanwaltschaft`: bestätigt den Wortlaut des Abs 2 und ergänzt, dass die Staatsanwaltschaft im Ermittlungsverfahren das Verfahren leitet.
* **OGH RS0126852** (`ECLI:AT:OGH0002:2011:RS0126852`, 11Os48/11k; 2017-08-30; zu § 210): »Für die Anordnung der Ausfolgung (bloß) sichergestellter Gegenstände ist im Ermittlungsverfahren die Staatsanwaltschaft, im Hauptverfahren jedoch das Gericht zuständig.«
  Gerechnet in `ausfolgungZustaendig`.
* **OLG Linz RL0000204** (`ECLI:AT:OLG0459:2019:RL0000204`, 9Bs167/19a; 2019-09-18; zu § 210): »Wenngleich das Strafverfahren erst während des Rechtsmittelverfahrens eingestellt wurde, ist der bis zur Einstellung des Strafverfahrens infolge Beschwerde rechtskräftig noch nicht erledigte Antrag auf Einstellung einer inhaltlichen Entscheidung nicht mehr zugänglich. Die Einstellung des Ermittlungsverfahrens durch die Staatsanwaltschaft während eines anhängigen Rechtsmittelverfahrens auf Grund einer Beschwerde gegen einen die Einstellung des Ermittlungsverfahrens abweisenden Beschluss bewirkt, dass die Beschwerde - sowie der Antrag - gegenstandslos wird.«
  Gerechnet in `wirkungAufEinstellungsantrag` (Anlass: Einstellung durch die Staatsanwaltschaft).
* **OGH RS0131447** (`ECLI:AT:OGH0002:2017:RS0131447`, 15Os13/17a; 2021-07-27; zu § 211): »Bei der ‑ anhand des Anklagetenors und der Anklagebegründung vorzunehmenden ‑ Beurteilung der Frage, welchen Sachverhalt der Ankläger anklagen, also dem Gericht zur tatsächlichen Klärung und rechtlichen Beurteilung anheim stellen wollte, schlagen Zweifel an der Erkennbarkeit des Prozessgegenstands zu Lasten des Anklägers aus.«
  Gerechnet in `sachverhaltAngeklagt`.
* **OGH RS0132892** (`ECLI:AT:OGH0002:2019:RS0132892`, 11Os124/19y; 2019-11-05; zu § 211 Abs 2): »Die Staatsanwaltschaft ist nach § 211 Abs 2 StPO (anders als das Urteilsgericht – §§ 258 Abs 2, 270 Abs 2 Z 5 StPO) nicht verpflichtet, sich im Rahmen der Anklagebegründung mit jedem der eigenen Würdigung der Ermittlungsergebnisse entgegenstehenden Umstand auseinanderzusetzen.«
  Gerechnet in `auseinandersetzungMitEntgegenstehendem`.

Gelesen und nicht übernommen:
* RS0131616 (OGH, zu § 210): Es betrifft die Parteiöffentlichkeit der Durchsuchung (Anwesenheitsrecht nach § 121 Abs 2) und gehört zu § 121; zu § 210 sagt es über die Rolle der Staatsanwaltschaft im Hauptverfahren nichts über RS0126851 Hinausgehendes.
* RS0113613 (OGH, zu § 210): Es betrifft die Vertretungsbefugnis ausländischer Verteidiger im Anklageeinspruch und die Grenze der Aufhebung nach § 281 Abs 3; es setzt das damalige Rechtsmittelgericht (Gerichtshof zweiter Instanz) voraus und betrifft damit die Gliederung vor dem Oberlandesgericht als Einspruchsgericht; nicht gerechnet.
* RS0097830, RS0097874, RS0108340 (OGH, zu § 210): Sie betreffen die Versetzung in den Anklagestand, den Untersuchungsrichter und die damalige Zuständigkeit für die Haftentscheidung im Zwischenverfahren und gehören zur früheren Gliederung (Untersuchungsrichter, Anklagestand); die Rechtssätze passen nicht zu den geltenden Absätzen des § 210 und werden nicht gerechnet.
* RS0074632 (OGH, zu § 210): Es betrifft den damaligen § 210 Abs 1 (Gerichtshof erster Instanz ordnet die Hauptverhandlung sofort an) und die Angemessenheit der Haftdauer; früherer Wortlaut, nicht gerechnet.
* RS0097869 (OGH, zu § 210 und § 211): ‚Kein weiterer Rechtszug gegen Entscheidungen des Gerichtshofs zweiter Instanz nach den §§ 210 bis 214 und 218 StPO zufolge § 219‘: Rechtssatz zur früheren Gliederung (Gerichtshof zweiter Instanz, § 219); die geltende Regel steht im Modul zum Einspruch gegen die Anklageschrift.
* RS0097879, RS0097847, RS0097881 (OGH, zu § 211): Einspruchsentscheidungen des Gerichtshofs zweiter Instanz nach den früheren §§ 211 bis 214; sie gehören zur früheren Gliederung und werden im Modul zum Einspruch gegen die Anklageschrift gelesen und eingeordnet.
* RS0116267 (OGH, zu § 211): Es betrifft Rechtsgutachten und die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes, nicht den Inhalt der Anklageschrift.
* RS0076369, RS0087304 (OGH, zu § 211): Sie betreffen die endgültige Abgabenfestsetzung im gerichtlichen Finanzstrafverfahren (FinStrG) und nicht den Inhalt der Anklageschrift.
* RS0096402 (OGH, zu § 211 Abs 2 alt): Es betrifft die Frist des damaligen § 211 Abs 2 für Privatankläger und Subsidiarankläger (1952) und gehört zur früheren Gliederung.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Verurteilung nahe liegt‘ in § 210 Abs 1:** Die Wertung, ob eine Verurteilung nahe liegt, und ob ein Grund für die Einstellung oder den Rücktritt vorliegt, ist Eingabe. Dass die Staatsanwaltschaft ohne die Voraussetzungen keine Anklage einbringen darf, sagt der Text nicht; das Modell rechnet die Pflicht nur bei Vorliegen aller Voraussetzungen (hinreichend), sonst nicht geregelt.
* **‚Erforderlichenfalls‘ in § 211 Abs 2 Satz 1:** Ob die Zuständigkeit des angerufenen Gerichts begründet werden muss, ist Eingabe (zustaendigkeitBegruendungErforderlich); ein fehlender Bestandteil ist damit nur bei erforderlicher Begründung ein Mangel.
* **‚Anklageschrift‘ und ‚Strafantrag‘:** § 211 beschreibt den Inhalt der Anklageschrift; den Inhalt des Strafantrags regelt § 211 nicht (nicht geregelt).
* **‚Berichte und Verständigungen‘ (§ 210 Abs 3 Satz 2):** Das Modell rechnet die Adressatin (Gericht) erst nach Einbringen der Anklage; davor sagt Satz 2 nichts.

## Befunde

* **Anklage und Form (`anklage_beispiele_stpo210`):** Anklage nur bei allen vier Voraussetzungen und beim zuständigen Gericht; Anklageschrift beim Kollegialgericht, Strafantrag beim Einzelrichter und beim Bezirksgericht.
* **Rollen und Maßnahmen (`anklage_wirkung_beispiele`):** Das Gericht leitet das Hauptverfahren, die Staatsanwaltschaft ist Beteiligte; Festnahme und Zwangsmittel ordnet das Gericht an, die Kriminalpolizei führt durch und berichtet an das Gericht; Einstellungsanträge sind nicht mehr zulässig oder gegenstandslos.
* **Anklageschrift (`anklageschrift_beispiele`, `anklage_rechtsprechung_beispiele`):** Pflichtbestandteile; Zweifel am Prozessgegenstand gehen zu Lasten der Staatsanwaltschaft; sie muss sich nicht mit jedem entgegenstehenden Umstand auseinandersetzen.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 66 Mutanten, 51 gültig, 49 getötet, 2 überlebt, 15 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.und` (gleichwertig). `pflichtbestandteil` hat keinen gültigen Mutanten (Aufzählung). Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: Inhalt und Form des Strafantrags (§ 211 betrifft nur die Anklageschrift), die inhaltliche Beurteilung des Sachverhalts, der Umfang der ‚weiteren Angaben zur Person‘ und die Zuständigkeit im Übrigen (siehe `StPO.SachlicheZustaendigkeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 210, 211 StPO, OGH RS0126851, RS0126852, RS0131447, RS0132892, OLG Linz RL0000204 | `anklage_beispiele_stpo210`, `anklage_wirkung_beispiele`, `anklageschrift_beispiele`, `anklage_rechtsprechung_beispiele`

namespace AustrianLawLean.StPO.AnklageErhebung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Anklagetat Hauptverfahrensgericht zustaendigkeit muster)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 210 Abs 1: Anklage und Form -/

/-- Die Form der Anklage (§ 210 Abs 1): Anklageschrift oder Strafantrag. -/
inductive Anklageform where
  | anklageschrift
  | strafantrag
  deriving DecidableEq, Repr

/-- § 210 Abs 1, Form: beim Landesgericht als Geschworenen- oder Schöffengericht mit Anklageschrift, beim Landesgericht als Einzelrichter und beim Bezirksgericht mit Strafantrag.
    * @key p210/abs1 -/
def anklageform : Hauptverfahrensgericht → Anklageform
  | .geschworenengericht | .schoeffengericht => .anklageschrift
  | .landesgerichtEinzelrichter | .bezirksgericht => .strafantrag

/-- Verbindet die Zuständigkeit eines Gerichts (Ausgang von `StPO.SachlicheZustaendigkeit.zustaendigkeit`) mit einer Pflicht, die nur gegenüber dem zuständigen Gericht gilt: bei zuständigem Gericht die Pflicht, bei offener Zuständigkeit offen (wenn die Pflicht etwas regelt), sonst nicht geregelt. -/
def beimZustaendigen (zust pflicht : Ausgang) : Ausgang :=
  match zust with
  | .besteht => pflicht
  | .offen => if pflicht = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- § 210 Abs 1, Pflicht: Wenn auf Grund ausreichend geklärten Sachverhalts eine Verurteilung nahe liegt und kein Grund für die Einstellung des Verfahrens oder den Rücktritt von der Verfolgung vorliegt, hat die Staatsanwaltschaft bei dem für das Hauptverfahren zuständigen Gericht Anklage einzubringen (Pflicht, hinreichende Bedingungen; Brücke zu `StPO.SachlicheZustaendigkeit.zustaendigkeit`: nur beim zuständigen Gericht).
    * @key p210/abs1 -/
def anklageEinzubringen (g : Hauptverfahrensgericht) (t : Anklagetat)
    (sachverhaltAusreichendGeklaert verurteilungNaheliegend grundFuerEinstellung grundFuerRuecktritt : Wertung) : Ausgang :=
  beimZustaendigen (zustaendigkeit g t)
    (vonWertungHinreichend (Wertung.und (Wertung.und sachverhaltAusreichendGeklaert verurteilungNaheliegend)
      (Wertung.und (Wertung.nicht grundFuerEinstellung) (Wertung.nicht grundFuerRuecktritt))))

/-! ## § 210 Abs 2: Rollen nach der Anklage -/

/-- § 210 Abs 2 Satz 1: Durch das Einbringen der Anklage beginnt das Hauptverfahren (`besteht`; ohne Anklage nicht geregelt).
    * @key p210/abs2/satz1 -/
def hauptverfahrenBeginnt (anklageEingebracht : Bool) : Ausgang :=
  if anklageEingebracht then .besteht else .nichtGeregelt

/-- § 210 Abs 2 Satz 1 und RS0126851: Die Leitung des Hauptverfahrens obliegt dem Gericht; im Ermittlungsverfahren leitet die Staatsanwaltschaft das Verfahren (RS0126851); für das Rechtsmittelverfahren sagt § 210 nichts (`none`).
    * @key p210/abs2/satz1 -/
def verfahrensfuehrung : Verfahrensabschnitt → Option Stelle
  | .ermittlungsverfahren => some .staatsanwaltschaft
  | .hauptverfahren => some .gericht
  | .rechtsmittelverfahren => none

/-- Die Rolle der Staatsanwaltschaft im Verfahren. -/
inductive Rolle where
  | verfahrensleiterin
  | beteiligte
  deriving DecidableEq, Repr

/-- § 210 Abs 2 Satz 2 und RS0126851: Die Staatsanwaltschaft wird zur Beteiligten des Verfahrens, sie verliert mit der Einbringung der Anklage die verfahrensführende Rolle an das Gericht (im Ermittlungsverfahren ist sie Verfahrensleiterin; für das Rechtsmittelverfahren sagt § 210 nichts: `none`).
    * @key p210/abs2/satz2 -/
def rolleDerStaatsanwaltschaft : Verfahrensabschnitt → Option Rolle
  | .ermittlungsverfahren => some .verfahrensleiterin
  | .hauptverfahren => some .beteiligte
  | .rechtsmittelverfahren => none

/-! ## § 210 Abs 3: Zwangsmittel, Durchführung, Einstellungsanträge -/

/-- Die Art der Maßnahme nach Abs 3 Satz 1: die Festnahme des Angeklagten, andere Zwangsmittel und Beweisaufnahmen. -/
inductive Massnahme where
  | festnahmeDesAngeklagten
  | andereZwangsmittelOderBeweisaufnahme
  deriving DecidableEq, Repr

/-- § 210 Abs 3 Satz 1: Nach dem Einbringen der Anklage ist die Festnahme des Angeklagten auf Antrag der Staatsanwaltschaft vom Gericht anzuordnen, auch andere Zwangsmittel und Beweisaufnahmen, die im Ermittlungsverfahren einer Anordnung oder Genehmigung der Staatsanwaltschaft bedürfen, sind durch das Gericht anzuordnen oder zu bewilligen (Pflicht des Gerichts, `besteht`; ohne Antrag der Staatsanwaltschaft bei der Festnahme und ohne Genehmigungsbedürftigkeit im Ermittlungsverfahren bei den anderen Maßnahmen nicht geregelt).
    * @key p210/abs3/satz1 -/
def gerichtOrdnetAn (anklageEingebracht : Bool) (m : Massnahme) (antragDerStaatsanwaltschaft bedarfImErmittlungsverfahrenAnordnungOderGenehmigung : Bool) : Ausgang :=
  if !anklageEingebracht then .nichtGeregelt
  else
    match m with
    | .festnahmeDesAngeklagten => if antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt
    | .andereZwangsmittelOderBeweisaufnahme => if bedarfImErmittlungsverfahrenAnordnungOderGenehmigung then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0126852): Für die Anordnung der Ausfolgung bloß sichergestellter Gegenstände ist im Ermittlungsverfahren die Staatsanwaltschaft, im Hauptverfahren das Gericht zuständig; für das Rechtsmittelverfahren sagt der Rechtssatz nichts (`none`).
    * Rechtsprechung zu § 210. -/
def ausfolgungZustaendig : Verfahrensabschnitt → Option Stelle
  | .ermittlungsverfahren => some .staatsanwaltschaft
  | .hauptverfahren => some .gericht
  | .rechtsmittelverfahren => none

/-- Die Aufgaben nach Abs 3 Satz 2: Durchführung der Anordnungen, Berichte und Verständigungen. -/
inductive Aufgabe where
  | durchfuehrung
  | berichteUndVerstaendigungen
  deriving DecidableEq, Repr

/-- § 210 Abs 3 Satz 2: Nach dem Einbringen der Anklage obliegt die Durchführung weiterhin der Kriminalpolizei; Berichte und Verständigungen hat sie an das Gericht zu richten (vor der Anklage sagt Satz 2 nichts: `none`; die Stelle, die Berichte entgegennimmt, ist das Gericht, nicht die Staatsanwaltschaft).
    * @key p210/abs3/satz2 -/
def zustaendigNachAnklage (anklageEingebracht : Bool) : Aufgabe → Option Stelle
  | .durchfuehrung => if anklageEingebracht then some .kriminalpolizei else none
  | .berichteUndVerstaendigungen => if anklageEingebracht then some .gericht else none

/-- Der Anlass für die Wirkung auf einen Antrag auf Einstellung (§ 108): das Einbringen der Anklage (§ 210 Abs 3 Satz 3) oder die Einstellung des Ermittlungsverfahrens durch die Staatsanwaltschaft während eines Rechtsmittelverfahrens (RL0000204). -/
inductive Anlass where
  | anklageEingebracht
  | einstellungDurchStaatsanwaltschaft
  deriving DecidableEq, Repr

/-- Ob ein Antrag auf Einstellung (§ 108) noch nicht eingebracht oder bereits eingebracht (auch mit Beschwerde anhängig) ist. -/
inductive Antragslage where
  | nochNichtEingebracht
  | bereitsEingebracht
  deriving DecidableEq, Repr

/-- Die Wirkung auf den Einstellungsantrag: nicht mehr zulässig, oder gegenstandslos geworden. -/
inductive Wirkung where
  | unzulaessig
  | gegenstandslos
  deriving DecidableEq, Repr

/-- § 210 Abs 3 Satz 3 und RL0000204: Anträge auf Einstellung des Verfahrens (§ 108) sind nach dem Einbringen der Anklage nicht mehr zulässig, bereits eingebrachte werden gegenstandslos; ebenso macht die Einstellung des Ermittlungsverfahrens durch die Staatsanwaltschaft während eines anhängigen Rechtsmittelverfahrens die Beschwerde und den Antrag gegenstandslos (OLG Linz). Für andere Fälle (`none`) sagt die Regel nichts. Der Antrag selbst steht in `StPO.AntragEinstellung`.
    * @key p210/abs3/satz3 -/
def wirkungAufEinstellungsantrag (a : Anlass) (l : Antragslage) : Option Wirkung :=
  match a, l with
  | .anklageEingebracht, .nochNichtEingebracht => some .unzulaessig
  | .anklageEingebracht, .bereitsEingebracht => some .gegenstandslos
  | .einstellungDurchStaatsanwaltschaft, .bereitsEingebracht => some .gegenstandslos
  | .einstellungDurchStaatsanwaltschaft, .nochNichtEingebracht => none

/-! ## § 210 Abs 4: Entscheidung außerhalb der Hauptverhandlung -/

/-- § 210 Abs 4 mit § 32 Abs 3: Außerhalb der Hauptverhandlung bestimmt sich die Zuständigkeit des Landesgerichts als Geschworenen- oder Schöffengericht nach § 32 Abs 3: soweit nichts anderes bestimmt wird, entscheidet der Vorsitzende allein (`besteht`; bei abweichender Bestimmung nicht geregelt; in der Hauptverhandlung oder bei anderen Gerichten nicht geregelt).
    * @key p210/abs4 -/
def vorsitzenderEntscheidetAllein (inHauptverhandlung : Bool) (g : Hauptverfahrensgericht) (nichtsAnderesBestimmt : Wertung) : Ausgang :=
  match g with
  | .geschworenengericht | .schoeffengericht => if inHauptverhandlung then .nichtGeregelt else vonWertungHinreichend nichtsAnderesBestimmt
  | .landesgerichtEinzelrichter | .bezirksgericht => .nichtGeregelt

/-! ## § 211: Inhalt der Anklageschrift -/

/-- Die Bestandteile der Anklageschrift (§ 211 Abs 1 und 2). -/
inductive Bestandteil where
  /-- Der Name des Angeklagten sowie weitere Angaben zur Person (Abs 1 Z 1). -/
  | angabenZurPerson
  /-- Zeit, Ort und nähere Umstände der Tat und die gesetzliche Bezeichnung der strafbaren Handlung (Abs 1 Z 2). -/
  | tatUndBezeichnung
  /-- Die übrigen anzuwendenden Strafgesetze (Abs 1 Z 3). -/
  | uebrigeStrafgesetze
  /-- Die Anträge der Staatsanwaltschaft für das Hauptverfahren (Abs 2 Satz 1). -/
  | antraegeFuerHauptverfahren
  /-- Die Beweise, die im Hauptverfahren aufgenommen werden sollen (Abs 2 Satz 1). -/
  | beweise
  /-- Die Begründung der Zuständigkeit des angerufenen Gerichts, erforderlichenfalls (Abs 2 Satz 1). -/
  | zustaendigkeitBegruendung
  /-- Die Zusammenfassung des Sachverhalts nach den Ergebnissen des Ermittlungsverfahrens (Abs 2 Satz 2). -/
  | sachverhaltZusammenfassung
  /-- Die Beurteilung des Sachverhalts (Abs 2 Satz 2). -/
  | sachverhaltBeurteilung
  deriving DecidableEq, Repr

/-- Welche Bestandteile eine Anklageschrift tatsächlich enthält. -/
structure Anklageschrift where
  enthaelt : Bestandteil → Bool

/-- § 211 Abs 1 und 2: Die Anklageschrift hat die Angaben zur Person, die Tat mit gesetzlicher Bezeichnung, die übrigen Strafgesetze, die Anträge und die Beweise anzuführen und den Sachverhalt zusammenzufassen und zu beurteilen (Pflicht, `besteht`); die Zuständigkeit ist erforderlichenfalls zu begründen (hinreichend: nur wenn erforderlich, sonst nicht geregelt).
    * @key p211/abs1/satz1
    * @key p211/abs1/z1
    * @key p211/abs1/z2
    * @key p211/abs1/z3
    * @key p211/abs2/satz1
    * @key p211/abs2/satz2 -/
def pflichtbestandteil (zustaendigkeitBegruendungErforderlich : Wertung) : Bestandteil → Ausgang
  | .zustaendigkeitBegruendung => vonWertungHinreichend zustaendigkeitBegruendungErforderlich
  | _ => .besteht

/-- Die Bestandteile, die der Anklageschrift fehlen, obwohl sie Pflicht sind (`besteht`); ist die Pflicht offen (Begründung der Zuständigkeit), erscheint der Bestandteil nicht in der Liste. -/
def fehlendeBestandteile (a : Anklageschrift) (zustaendigkeitBegruendungErforderlich : Wertung) : List Bestandteil :=
  [Bestandteil.angabenZurPerson, .tatUndBezeichnung, .uebrigeStrafgesetze, .antraegeFuerHauptverfahren, .beweise, .zustaendigkeitBegruendung,
    .sachverhaltZusammenfassung, .sachverhaltBeurteilung].filter
    (fun b => pflichtbestandteil zustaendigkeitBegruendungErforderlich b = .besteht && !a.enthaelt b)

/-- Rechtsprechung (RS0131447): Bei der anhand des Anklagetenors und der Anklagebegründung vorzunehmenden Beurteilung, welchen Sachverhalt der Ankläger anklagen wollte, schlagen Zweifel an der Erkennbarkeit des Prozessgegenstands zu Lasten des Anklägers aus: Bestehen Zweifel, gilt der Sachverhalt nicht als angeklagt (`nein`); sonst die Wertung der Erkennbarkeit.
    * Rechtsprechung zu § 211. -/
def sachverhaltAngeklagt (erkennbarAusTenorUndBegruendung : Wertung) (zweifelAnDerErkennbarkeit : Bool) : Wertung :=
  if zweifelAnDerErkennbarkeit then .nein else erkennbarAusTenorUndBegruendung

/-- Rechtsprechung (RS0132892): Die Staatsanwaltschaft ist nach § 211 Abs 2 nicht verpflichtet, sich in der Anklagebegründung mit jedem der eigenen Würdigung der Ermittlungsergebnisse entgegenstehenden Umstand auseinanderzusetzen (`ausgeschlossen`); das Urteilsgericht ist es, wie der Rechtssatz im Vergleich nennt (§§ 258 Abs 2, 270 Abs 2 Z 5; `besteht`); für andere Stellen sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 211. -/
def auseinandersetzungMitEntgegenstehendem (s : Stelle) (urteilsgericht : Bool) : Ausgang :=
  match s with
  | .staatsanwaltschaft => .ausgeschlossen
  | .gericht => if urteilsgericht then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 210 Abs 1 (Form und Pflicht zur Anklage). -/
theorem anklage_beispiele_stpo210 :
    anklageform .geschworenengericht = .anklageschrift ∧ anklageform .schoeffengericht = .anklageschrift ∧
    anklageform .landesgerichtEinzelrichter = .strafantrag ∧ anklageform .bezirksgericht = .strafantrag ∧
    anklageEinzubringen .geschworenengericht (muster .lebenslang) .ja .ja .nein .nein = .besteht ∧
    anklageEinzubringen .schoeffengericht (muster .lebenslang) .ja .ja .nein .nein = .nichtGeregelt ∧
    anklageEinzubringen .geschworenengericht (muster .lebenslang) .ja .ja .ja .nein = .nichtGeregelt ∧
    anklageEinzubringen .geschworenengericht (muster .lebenslang) .ja .ja .nein .ja = .nichtGeregelt ∧
    anklageEinzubringen .geschworenengericht (muster .lebenslang) .nein .ja .nein .nein = .nichtGeregelt ∧
    anklageEinzubringen .geschworenengericht (muster .lebenslang) .ja .offen .nein .nein = .offen ∧
    beimZustaendigen .offen .besteht = .offen ∧ beimZustaendigen .offen .nichtGeregelt = .nichtGeregelt ∧
    beimZustaendigen .ausgeschlossen .besteht = .nichtGeregelt := by
  decide

/-- Beispiele zu § 210 Abs 2 bis 4 (Rollen, Anordnung, Durchführung, Einstellungsanträge, Entscheidung außerhalb der Hauptverhandlung). -/
theorem anklage_wirkung_beispiele :
    hauptverfahrenBeginnt true = .besteht ∧ hauptverfahrenBeginnt false = .nichtGeregelt ∧
    verfahrensfuehrung .ermittlungsverfahren = some .staatsanwaltschaft ∧ verfahrensfuehrung .hauptverfahren = some .gericht ∧
    verfahrensfuehrung .rechtsmittelverfahren = none ∧
    rolleDerStaatsanwaltschaft .ermittlungsverfahren = some .verfahrensleiterin ∧ rolleDerStaatsanwaltschaft .hauptverfahren = some .beteiligte ∧
    rolleDerStaatsanwaltschaft .rechtsmittelverfahren = none ∧
    gerichtOrdnetAn true .festnahmeDesAngeklagten true false = .besteht ∧ gerichtOrdnetAn true .festnahmeDesAngeklagten false true = .nichtGeregelt ∧
    gerichtOrdnetAn true .andereZwangsmittelOderBeweisaufnahme false true = .besteht ∧
    gerichtOrdnetAn true .andereZwangsmittelOderBeweisaufnahme true false = .nichtGeregelt ∧
    gerichtOrdnetAn false .festnahmeDesAngeklagten true true = .nichtGeregelt ∧
    ausfolgungZustaendig .ermittlungsverfahren = some .staatsanwaltschaft ∧ ausfolgungZustaendig .hauptverfahren = some .gericht ∧
    ausfolgungZustaendig .rechtsmittelverfahren = none ∧
    zustaendigNachAnklage true .durchfuehrung = some .kriminalpolizei ∧ zustaendigNachAnklage true .berichteUndVerstaendigungen = some .gericht ∧
    zustaendigNachAnklage false .berichteUndVerstaendigungen = none ∧ zustaendigNachAnklage false .durchfuehrung = none ∧
    wirkungAufEinstellungsantrag .anklageEingebracht .nochNichtEingebracht = some .unzulaessig ∧
    wirkungAufEinstellungsantrag .anklageEingebracht .bereitsEingebracht = some .gegenstandslos ∧
    wirkungAufEinstellungsantrag .einstellungDurchStaatsanwaltschaft .bereitsEingebracht = some .gegenstandslos ∧
    wirkungAufEinstellungsantrag .einstellungDurchStaatsanwaltschaft .nochNichtEingebracht = none ∧
    vorsitzenderEntscheidetAllein false .schoeffengericht .ja = .besteht ∧ vorsitzenderEntscheidetAllein false .geschworenengericht .nein = .nichtGeregelt ∧
    vorsitzenderEntscheidetAllein true .schoeffengericht .ja = .nichtGeregelt ∧ vorsitzenderEntscheidetAllein false .bezirksgericht .ja = .nichtGeregelt ∧
    vorsitzenderEntscheidetAllein false .schoeffengericht .offen = .offen := by
  decide

/-- Beispiele zu § 211 (Pflichtbestandteile). -/
theorem anklageschrift_beispiele :
    pflichtbestandteil .nein .angabenZurPerson = .besteht ∧ pflichtbestandteil .nein .beweise = .besteht ∧
    pflichtbestandteil .nein .zustaendigkeitBegruendung = .nichtGeregelt ∧ pflichtbestandteil .ja .zustaendigkeitBegruendung = .besteht ∧
    pflichtbestandteil .offen .zustaendigkeitBegruendung = .offen ∧
    fehlendeBestandteile ⟨fun _ => true⟩ .ja = [] ∧
    fehlendeBestandteile ⟨fun b => b != .beweise⟩ .nein = [.beweise] ∧
    fehlendeBestandteile ⟨fun b => b != .zustaendigkeitBegruendung⟩ .ja = [.zustaendigkeitBegruendung] ∧
    fehlendeBestandteile ⟨fun b => b != .zustaendigkeitBegruendung⟩ .nein = [] ∧
    fehlendeBestandteile ⟨fun b => b != .zustaendigkeitBegruendung⟩ .offen = [] ∧
    fehlendeBestandteile ⟨fun _ => false⟩ .nein = [.angabenZurPerson, .tatUndBezeichnung, .uebrigeStrafgesetze, .antraegeFuerHauptverfahren, .beweise,
      .sachverhaltZusammenfassung, .sachverhaltBeurteilung] := by
  decide

/-- Beispiele zu den Rechtssätzen zu § 211. -/
theorem anklage_rechtsprechung_beispiele :
    sachverhaltAngeklagt .ja false = .ja ∧ sachverhaltAngeklagt .ja true = .nein ∧ sachverhaltAngeklagt .offen false = .offen ∧
    sachverhaltAngeklagt .offen true = .nein ∧
    auseinandersetzungMitEntgegenstehendem .staatsanwaltschaft false = .ausgeschlossen ∧
    auseinandersetzungMitEntgegenstehendem .gericht true = .besteht ∧ auseinandersetzungMitEntgegenstehendem .gericht false = .nichtGeregelt ∧
    auseinandersetzungMitEntgegenstehendem .kriminalpolizei false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AnklageErhebung
