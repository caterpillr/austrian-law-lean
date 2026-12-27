import AustrianLawLean.StPO.EinspruchRechtsverletzung
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Beschwerde gegen die Polizei: Wohin und bis wann? (§§ 87, 88, 90, 91 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 87 (`NOR40071714`) in Kraft ab 31. Dezember 2005, § 88 (`NOR40154257`) und § 91 (`NOR40154260`) in Kraft ab 1. Jänner 2014,
§ 90 (`NOR40202149`) in Kraft ab 25. Mai 2018.

* **Recht:** Jeder kann verlangen, dass die Polizei ihm gegenüber nur tut, was das Gesetz erlaubt.
* **Wohin:** Gegen Zwang und Befehle, aber auch gegen anderes Verhalten der Polizei, beschwert man sich beim Landesverwaltungsgericht. Geht es darum, dass sie Daten rechtswidrig verarbeitet, ist die Datenschutzbehörde zuständig.
* **Anders bei einer Anordnung der Staatsanwaltschaft,** etwa einem Haftbefehl: Gegen die gerichtliche Bewilligung hat man nur 14 Tage für eine Beschwerde. Gibt es keine Bewilligung, ist binnen sechs Wochen Einspruch möglich. Beides bringt man bei der Staatsanwaltschaft ein.
* **Bis wann:** Beim Gericht sechs Wochen ab dem Tag, an dem man von der Rechtsverletzung erfährt. War man durch den Zwang an der Beschwerde gehindert, etwa in Haft, ab dem Ende der Behinderung. Bei der Datenschutzbehörde hat man ein Jahr ab Kenntnis, längstens drei Jahre ab dem Vorfall (§ 24 Abs 4 DSG, siehe `DSG.Grundrecht`).
* **In Haft** kann man die Beschwerde auch bei der Behörde abgeben, die einen festhält, wenn sich die Haft auf das Sicherheitspolizeigesetz stützt. Sie muss sie sofort weiterleiten.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 87, 88, 90 und 91 SPG. Beim VfGH gab es zu §§ 87 und 91 keine Treffer.

* **VfGH E3119/2025** (`ECLI:AT:VFGH:2026:E3119.2025`), Heldenplatz: Wird das Verlassen eines Platzes »gezielt, über längere Zeit und in jede Richtung unmöglich gemacht«, ist das Befehls- und Zwangsgewalt, auch wenn ein schwer auffindbarer Nebenausgang offen bleibt.
* **VwGH Ra 2026/03/0018** (`ECLI:AT:VWGH:2026:RA2026030018.L01`): Zwangsgewalt liegt »nur dann vor, wenn physischer Zwang ausgeübt wird oder die unmittelbare Ausübung physischen Zwanges bei Nichtbefolgung eines Befehls droht«.
* **VwGH 2007/21/0321** (Dokumentnummer `JWR_2007210321_20110519X01`): »Beschimpfungen können tauglicher Beschwerdegegenstand eines Verfahrens nach § 88 Abs. 2 SPG 1991 sein«. Man muss nicht angeben, welches Recht verletzt ist.
* **VwGH Ra 2015/01/0037** (Dokumentnummer `JWR_2015010037_20160706L01`): Es »besteht kein Anspruch, daß sicherheitspolizeiliche Maßnahmen ANDEREN GEGENÜBER nur rechtmäßig stattzufinden haben«.
* **VfGH G10/2022** (`ECLI:AT:VFGH:2022:G10.2022`): Sechs Wochen auch für die Beschwerde gegen anderes Verhalten sind verfassungsgemäß, obwohl das allgemeine Verfahrensgesetz nur vier vorsieht.
* **VwGH Ra 2017/01/0160** (Dokumentnummer `JWR_2017010160_20170919L02`): § 90 geht § 88 Abs 2 vor, »schon dann, wenn in Rede steht, ob überhaupt eine (behauptete) Datenverwendung« vorliegt.
* **VfGH B489/2012** (`ECLI:AT:VFGH:2013:B489.2012`): Gegen eine verdeckte Ermittlerin entscheidet das Gericht. Daran »ändert auch der Umstand nichts, dass durch derartige Eingriffe im Ergebnis auch Daten ermittelt werden«.
* **OGH 15 Os 152/12k** (Dokumentnummer `JJR_20121212_OGH0002_0150OS00152_12K0000_001`): Zwangsakte der Kriminalpolizei ohne Anordnung gehören nach § 88 vor das Verwaltungsgericht. Handelt die Polizei auf Anordnung der Staatsanwaltschaft, ist »ein Einspruch gemäß § 106 StPO zulässig«, nicht die Beschwerde nach § 88.
* **VwGH Ro 2024/01/0008** (`ECLI:AT:VWGH:2025:RO2024010008.J08`): Das Gericht prüft nach der Rechtslage »im Zeitpunkt der Setzung des Verwaltungsaktes«.

## Befunde

* **Auch ohne Zwang kann man zum Gericht** (`spg_beschwerde_wohin`): Beschimpft einen ein Polizist, geht die Beschwerde nach § 88 Abs 2.
* **Nur für sich selbst** (`spg_beschwerde_eigenes_recht`): Wer bloß zusieht, wie die Polizei mit anderen umgeht, hat keine eigene Beschwerde.
* **Sechs statt vier Wochen** (`spg_beschwerde_frist`): Für anderes Verhalten der Polizei ist die Frist länger als sonst im Verwaltungsrecht.
* **Haft verschiebt den Beginn** (`spg_beschwerde_frist`): Solange man gehindert ist, läuft die Frist nicht.
* **Achtung bei Haftbefehlen** (`spg_beschwerde_fristen_je_weg`): Die Frist gegen die gerichtliche Bewilligung ist mit 14 Tagen viel kürzer als die sechs Wochen beim Landesverwaltungsgericht.
* **Bei Daten zwei Wege** (`spg_beschwerde_wohin`): Hat die Polizei sie mit Zwang ermittelt, prüft das Gericht, ob sie das durfte.

## Auslegung

* **Festnahme auf Anordnung:** Sie braucht immer eine gerichtliche Bewilligung (§ 171 Abs 1 StPO). Gegen die Bewilligung geht die Beschwerde (§ 171 Abs 4 Z 2 lit b, §§ 87, 88 StPO). Ein Einspruch gegen Anordnung oder Durchführung ist mit ihr zu verbinden (§ 106 Abs 2 StPO).
* **Festnahme durch die Kriminalpolizei ohne Anordnung:** Ob daneben auch der Einspruch offensteht, beurteilen Rechtssätze des OGH verschieden (RS0128498, RS0125168); siehe `StPO.EinspruchRechtsverletzung`.
* **Straßenverkehr und andere Gesetze:** § 88 gilt für die Sicherheitsverwaltung. Gegen Zwang in anderen Verwaltungssachen gibt es die Beschwerde nach Art 130 Abs 1 Z 2 B-VG mit derselben Frist von sechs Wochen (§ 7 Abs 4 VwGVG).
* **Unhöflichkeit:** Verletzt der Polizist nur eine Richtlinie für das Einschreiten, gibt es die Aufsichtsbeschwerde (`SPG.Richtlinienbeschwerde`).
* **Letzter Tag:** Fällt er auf Samstag, Sonntag, Feiertag, Karfreitag oder den 24. Dezember, endet die Frist am nächsten Werktag (§ 33 Abs 2 AVG).
* **Post:** Es genügt, die Beschwerde am letzten Tag aufzugeben. Die Tage bei der Post zählen nicht mit (§ 33 Abs 3 AVG).
* **Revision des Ministers:** Er kann Entscheidungen auch zum Nachteil des Betroffenen bekämpfen.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder: §§ 88 und 91 seit 1. Jänner 2014, § 90 seit 25. Mai 2018. Die Fristen sind mit den Feiertagen der Jahre des Kalenders `AVG.Fristen.kalender2026` gerechnet. Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p88/abs4/satz4: Anmerkung des RIS zum aufgehobenen Abs 5.
* @nicht-modelliert p91/abs1/satz2, p91/abs2/satz2: Beginn der Fristen für den Bundesminister.
* Inhalt der Beschwerde (§ 9 VwGVG), Kosten (§ 35 VwGVG) und das Verfahren der Datenschutzbehörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87, 88, 90, 91 SPG, VfGH E3119/2025, G10/2022, B489/2012, VwGH Ra 2026/03/0018, 2007/21/0321, Ra 2015/01/0037, Ra 2017/01/0160, Ro 2024/01/0008, OGH 15 Os 152/12k | `spg_beschwerde_eigenes_recht`, `spg_beschwerde_wohin`, `spg_beschwerde_fristen_je_weg`, `spg_beschwerde_einbringen`, `spg_beschwerde_frist`, `spg_minister_revision`

namespace AustrianLawLean.SPG.Beschwerde

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open AVG.Fristen (Tag tagNr Kalender kalender2026 fristEndeWochen)
open VwGVG.Beschwerde (Behinderung fristbeginn)
open Grundlagen.Fristende (Fristkalender argKalender)

/-- § 87: Ist das Recht dieses Menschen verletzt? `ihmGegenueber`: Die Maßnahme greift unmittelbar in seine Rechte ein. `gesetzmaessig`: Das SPG sieht sie in diesem Fall und in dieser Art vor.
    * @key p87/t1 -/
def rechtVerletzt (ihmGegenueber gesetzmaessig : Wertung) : Wertung := und ihmGegenueber (nicht gesetzmaessig)

/-- Wogegen man sich wehrt. Alles betrifft die Sicherheitsverwaltung, außer beim letzten Fall. -/
inductive Gegenstand where
  /-- Zwang oder ein Befehl, dem sofort Zwang folgen würde. -/
  | zwang
  /-- Anderes Verhalten ohne Bescheid, etwa eine Beschimpfung. -/
  | anderesVerhalten
  | bescheid
  /-- Verarbeiten personenbezogener Daten gegen das Datenschutzgesetz. `ermitteltMitZwang`: Es geht darum, ob die Polizei sie mit Zwang ermitteln durfte. -/
  | daten (ermitteltMitZwang : Bool)
  /-- Die Polizei handelt auf Anordnung der Staatsanwaltschaft und überschreitet sie nicht offenkundig. `gerichtlichBewilligt`: Ein Gericht hat die Anordnung bewilligt, wie es bei jeder angeordneten Festnahme nötig ist. -/
  | anordnungStaatsanwaltschaft (gerichtlichBewilligt : Bool)
  deriving DecidableEq, Repr

inductive Rechtsweg where
  /-- Beschwerde an das Landesverwaltungsgericht nach § 88 Abs 1 oder 2. -/
  | landesverwaltungsgericht
  | datenschutzbehoerde
  /-- Bescheidbeschwerde nach den allgemeinen Regeln (Frist vier Wochen). -/
  | bescheidbeschwerde
  /-- Beschwerde gegen die gerichtliche Bewilligung, binnen 14 Tagen bei der Staatsanwaltschaft einzubringen (§§ 87, 88 StPO). -/
  | beschwerdeGegenBewilligung
  /-- Einspruch wegen Rechtsverletzung, binnen sechs Wochen bei der Staatsanwaltschaft einzubringen (§ 106 StPO). -/
  | einspruch
  deriving DecidableEq, Repr

/-- § 88 Abs 1 und 2, § 90: Wohin wendet man sich?
    * @key p88/abs1
    * @key p88/abs2
    * @key p90/t1/satz1
    * @key p90/t1/satz2 -/
def Gegenstand.rechtsweg : Gegenstand → Rechtsweg
  | .zwang | .anderesVerhalten => .landesverwaltungsgericht
  | .bescheid => .bescheidbeschwerde
  | .daten mitZwang => if mitZwang then .landesverwaltungsgericht else .datenschutzbehoerde
  | .anordnungStaatsanwaltschaft bewilligt => if bewilligt then .beschwerdeGegenBewilligung else .einspruch

/-- Letzter Tag für diesen Rechtsweg, wenn die Frist am Tag `beginn` zu laufen beginnt (Kenntnis, Zustellung oder Ende der Behinderung) und die Kalender `kv` und `ks` dieselben Feiertage kennen. `none`: Für die Datenschutzbehörde gilt § 24 Abs 4 DSG (`DSG.Grundrecht.beschwerdeRechtzeitig`). -/
def Rechtsweg.letzterTag (kv : Kalender) (ks : Fristkalender) (beginn : Tag) : Rechtsweg → Option Tag
  | .landesverwaltungsgericht => some (VwGVG.Beschwerde.beschwerdefristEnde kv .zwangsgewalt beginn)
  | .bescheidbeschwerde => some (VwGVG.Beschwerde.beschwerdefristEnde kv .bescheid beginn)
  | .beschwerdeGegenBewilligung => some (StPO.Beschluesse.beschwerdefristEnde ks beginn)
  | .einspruch => some (StPO.EinspruchRechtsverletzung.einspruchsfristEnde ks beginn)
  | .datenschutzbehoerde => none

/-- Wo man die Beschwerde nach § 88 abgeben kann. -/
inductive Einbringungsstelle where
  | landesverwaltungsgericht
  /-- Die Sicherheitsbehörde, die einen festhält. Sie muss die Beschwerde sofort weiterleiten. -/
  | anhaltendeBehoerde
  deriving DecidableEq, Repr

/-- § 88 Abs 3 und Abs 4 Satz 3: Wo kann man sie einbringen? `gegenFreiheitsentzug`: Sie richtet sich gegen einen Freiheitsentzug nach dem SPG.
    * @key p88/abs3
    * @key p88/abs4/satz3 -/
def einbringen (gegenFreiheitsentzug nochAngehalten : Bool) : List Einbringungsstelle :=
  .landesverwaltungsgericht :: if gegenFreiheitsentzug && nochAngehalten then [.anhaltendeBehoerde] else []

/-- § 88 Abs 4 Satz 1 und 2: Letzter Tag der Frist von sechs Wochen. `none`: Sie läuft noch nicht, weil man nichts weiß oder noch gehindert ist.
    Dieselbe Frist gilt für Zwang und für anderes Verhalten.
    * @key p88/abs4/satz1
    * @key p88/abs4/satz2 -/
def fristende (k : Kalender) (kenntnis : Option Tag) (behinderung : Behinderung) : Option Tag := (fristbeginn (.z3 kenntnis behinderung)).map (fristEndeWochen k · 6)

/-- Ist die Beschwerde rechtzeitig? `eingebracht`: Tag, an dem sie beim Gericht einlangt oder zur Post gegeben wird (§ 33 Abs 3 AVG). Läuft die Frist noch nicht, ist sie jedenfalls nicht verspätet. -/
def rechtzeitig (k : Kalender) (kenntnis : Option Tag) (behinderung : Behinderung) (eingebracht : Tag) : Bool := match fristende k kenntnis behinderung with
  | some e => decide (eingebracht ≤ e)
  | none => true

/-- Entscheidungen, gegen die die Spitze der Polizei vorgehen will. -/
inductive Entscheidung where
  /-- Verwaltungsgericht über eine Beschwerde nach den §§ 88, 89 oder 90. -/
  | gerichtUeberBeschwerde
  /-- Datenschutzbehörde über eine Beschwerde nach § 90; ein Verfahren beim Bundesverwaltungsgericht läuft. -/
  | datenschutzbehoerde
  /-- Bescheid über Überwachungsgebühren (§ 5b). -/
  | gebuehrenbescheid
  /-- Landesverwaltungsgericht über einen solchen Bescheid. -/
  | gerichtUeberGebuehren
  | andere
  deriving DecidableEq, Repr

inductive Mittel where
  /-- Revision an den Verwaltungsgerichtshof. -/
  | revision
  /-- Eintritt in das Verfahren anstelle der Behörde. -/
  | eintritt
  | beschwerde
  deriving DecidableEq, Repr

/-- § 91: Was kann der Bundesminister für Inneres tun? In Gebührensachen steht das Recht dem obersten Organ zu, das die Polizei führt; das ist er (VwGH 2008/05/0028).
    * @key p91/abs1/satz1
    * @key p91/abs1a
    * @key p91/abs2/satz1 -/
def Entscheidung.mittelDesMinisters : Entscheidung → Option Mittel
  | .gerichtUeberBeschwerde | .gerichtUeberGebuehren => some .revision
  | .datenschutzbehoerde => some .eintritt
  | .gebuehrenbescheid => some .beschwerde
  | .andere => none

/-- Befund: Verletzt ist nur, wen eine gesetzwidrige Maßnahme selbst trifft. -/
theorem spg_beschwerde_eigenes_recht :
    rechtVerletzt ja nein = ja ∧ rechtVerletzt nein nein = nein ∧ rechtVerletzt ja ja = nein ∧ rechtVerletzt ja offen = offen := by
  decide

/-- Befund: Zwang und anderes Verhalten gehen zum Landesverwaltungsgericht, Datenverarbeitung zur Datenschutzbehörde, außer die Daten wurden mit Zwang ermittelt. -/
theorem spg_beschwerde_wohin :
    Gegenstand.zwang.rechtsweg = .landesverwaltungsgericht ∧ Gegenstand.anderesVerhalten.rechtsweg = .landesverwaltungsgericht ∧ Gegenstand.bescheid.rechtsweg = .bescheidbeschwerde ∧
    (Gegenstand.daten false).rechtsweg = .datenschutzbehoerde ∧ (Gegenstand.daten true).rechtsweg = .landesverwaltungsgericht ∧
    (Gegenstand.anordnungStaatsanwaltschaft true).rechtsweg = .beschwerdeGegenBewilligung ∧ (Gegenstand.anordnungStaatsanwaltschaft false).rechtsweg = .einspruch := by
  decide

/-- Befund: Wer am Freitag, 4. Dezember 2026 davon erfährt, hat gegen eine gerichtliche Bewilligung nur bis 18. Dezember Zeit, für den Einspruch und für die Beschwerde beim Landesverwaltungsgericht bis 15. Jänner 2027, gegen einen Bescheid bis 4. Jänner. -/
theorem spg_beschwerde_fristen_je_weg :
    let ende := Rechtsweg.letzterTag kalender2026 argKalender (tagNr 2026 12 4)
    ende .beschwerdeGegenBewilligung = some (tagNr 2026 12 18) ∧ ende .einspruch = some (tagNr 2027 1 15) ∧ ende .landesverwaltungsgericht = some (tagNr 2027 1 15) ∧
    ende .bescheidbeschwerde = some (tagNr 2027 1 4) ∧ ende .datenschutzbehoerde = none := by
  decide +kernel

/-- Wer noch angehalten wird, kann die Beschwerde gegen die Festnahme auch der Behörde geben. -/
theorem spg_beschwerde_einbringen :
    einbringen true true = [.landesverwaltungsgericht, .anhaltendeBehoerde] ∧ einbringen true false = [.landesverwaltungsgericht] ∧ einbringen false true = [.landesverwaltungsgericht] := by
  decide

/-- Befund: Vorfall und Kenntnis am Freitag, 4. Dezember 2026: Die Beschwerde muss bis Freitag, 15. Jänner 2027 eingebracht sein. Kommt man erst am 7. Dezember frei, läuft sie bis 18. Jänner. Für anderes Verhalten wären es nach den allgemeinen Regeln nur vier Wochen. -/
theorem spg_beschwerde_frist :
    let t := tagNr 2026 12 4
    fristende kalender2026 (some t) .keine = some (tagNr 2027 1 15) ∧ rechtzeitig kalender2026 (some t) .keine (tagNr 2027 1 15) = true ∧ rechtzeitig kalender2026 (some t) .keine (tagNr 2027 1 16) = false ∧
    fristende kalender2026 (some t) (.weggefallen (tagNr 2026 12 7)) = some (tagNr 2027 1 18) ∧ fristende kalender2026 (some t) .besteht = none ∧ rechtzeitig kalender2026 (some t) .besteht (tagNr 2027 3 1) = true ∧
    fristende kalender2026 none .keine = none ∧ VwGVG.Beschwerde.beschwerdefristWochen .verhalten = 4 := by
  decide +kernel

/-- Der Innenminister kann Entscheidungen der Verwaltungsgerichte beim Verwaltungsgerichtshof bekämpfen, bei der Datenschutzbehörde in das weitere Verfahren eintreten. -/
theorem spg_minister_revision :
    Entscheidung.gerichtUeberBeschwerde.mittelDesMinisters = some .revision ∧ Entscheidung.datenschutzbehoerde.mittelDesMinisters = some .eintritt ∧ Entscheidung.gebuehrenbescheid.mittelDesMinisters = some .beschwerde ∧
    Entscheidung.gerichtUeberGebuehren.mittelDesMinisters = some .revision ∧ Entscheidung.andere.mittelDesMinisters = none := by
  decide

end AustrianLawLean.SPG.Beschwerde
