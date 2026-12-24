import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbVG.Geltung
import AustrianLawLean.StPO.OertlicheZustaendigkeit

/-!
# Verfahren gegen Verbände (§§ 13 bis 17 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 13
(`NOR40095471`), § 14 (`NOR40095472`), § 15 (`NOR40095476`), § 16 (`NOR40095479`), § 17 (`NOR40095480`).

Für die Zeit vor dem 1. Jänner 2008 sind die Stammfassungen gelesen (historisch `NOR40071345` zu § 14, `NOR40071348` zu § 17).

Zitate:
* **§ 13 VbVG:**
  * § 13 Abs 1 Satz 1 VbVG: „Sobald sich auf Grund bestimmter Tatsachen der Verdacht ergibt, dass ein Verband für eine von Amts wegen zu verfolgende Straftat verantwortlich sein könnte (§ 3), hat die Staatsanwaltschaft Ermittlungen zur Feststellung dieser Verantwortlichkeit einzuleiten oder einen Antrag auf Verhängung einer Verbandsgeldbuße bei Gericht einzubringen.“
  * § 13 Abs 1 Satz 2 VbVG: „Der Verband hat im Verfahren die Rechte des Beschuldigten (belangter Verband).“
  * § 13 Abs 2 VbVG: „Ist eine Straftat nur auf Verlangen des Opfers zu verfolgen, so ist § 71 der Strafprozessordnung 1975 (StPO), BGBl. Nr. 631/1975, anzuwenden.“
* **§ 14 VbVG:**
  * § 14 Abs 1 VbVG: „Für Verfahren auf Grund dieses Bundesgesetzes gelten die allgemeinen Vorschriften über das Strafverfahren, soweit sie nicht ausschließlich auf natürliche Personen anwendbar sind und sich aus den folgenden Bestimmungen nichts anderes ergibt.“
  * § 14 Abs 2 Satz 1 VbVG: „Verfahren gegen Verbände gelten im Sinne der Bestimmungen des Gerichtsorganisationsgesetzes, des Staatsanwaltschaftsgesetzes und der Geschäftsordnung für die Gerichte I. und II.“
  * § 14 Abs 2 Satz 2 VbVG: „Instanz als Strafsachen.“
  * § 14 Abs 3 VbVG: „Die Begriffe „strafbare Handlung“, „Vergehen“ und „Verbrechen“ in den in Abs. 1 und 2 genannten Bestimmungen sind als Bezugnahme auf Straftaten zu verstehen, für die der Verband verantwortlich sein könnte (§ 3); die Begriffe „Beschuldigter“ und „Angeklagter“ als Bezugnahme auf den belangten Verband (§ 13); der Begriff „Strafe“ als Bezugnahme auf die Verbandsgeldbuße.“
* **§ 15 VbVG:**
  * § 15 Abs 1 Satz 1 VbVG: „Die Zuständigkeit der Staatsanwaltschaft oder des Gerichts für die der Straftat verdächtige natürliche Person begründet auch die Zuständigkeit für das Verfahren gegen den belangten Verband, wobei die Ermittlungsverfahren von derselben Staatsanwaltschaft und die Hauptverfahren vom selben Gericht gemeinsam zu führen sind (§§ 26, 37 StPO).“
  * § 15 Abs 1 Satz 2 VbVG: „Dem Verband kommen auch im Verfahren gegen die natürliche Person die Rechte des Beschuldigten zu.“
  * § 15 Abs 2 Satz 1 VbVG: „Unter den Voraussetzungen des § 27 StPO ist auch eine getrennte Führung der Verfahren zulässig.“
  * § 15 Abs 2 Satz 2 VbVG: „Ist dies der Fall, sind die §§ 25 Abs. 2 und 36 Abs. 3 StPO mit der Maßgabe anzuwenden, dass sich die Zuständigkeit nach dem Sitz des belangten Verbandes, besteht ein solcher im Inland nicht, nach dem Ort des Betriebes oder der Niederlassung richtet.“
  * § 15 Abs 2 Satz 3 VbVG: „Kann auf diese Weise eine inländische Zuständigkeit nicht begründet werden, so ist für das Ermittlungsverfahren die Staatsanwaltschaft Wien und für das Hauptverfahren das Landesgericht für Strafsachen Wien oder das Bezirksgericht Innere Stadt Wien zuständig.“
* **§ 16 VbVG:**
  * § 16 Abs 1 VbVG: „Die Verständigung darüber, dass ein Ermittlungsverfahren geführt wird (§ 50 StPO), der Antrag auf Verhängung einer Geldbuße, die Ladung zur Hauptverhandlung in erster Instanz, das Abwesenheitsurteil sowie Verständigungen und Mitteilungen nach den §§ 200 Abs. 4, 201 Abs. 1 und 4 sowie 203 Abs. 1 und 3 StPO sind dem belangten Verband selbst zu eigenen Handen eines Mitglieds des zur Vertretung nach außen berufenen Organs zuzustellen.“
  * § 16 Abs 2 Satz 1 VbVG: „Stehen sämtliche Mitglieder des zur Vertretung nach außen befugten Organs selbst im Verdacht, die Straftat begangen zu haben, so hat das Gericht dem belangten Verband von Amts wegen einen Verteidiger beizugeben.“
  * § 16 Abs 2 Satz 2 VbVG: „Dieser hat auch die nach der Art des Verbandes erforderlichen Schritte zur Bewirkung einer ordnungsgemäßen Vertretung des Verbandes zu setzen, wie die Verständigung oder Einberufung von geeigneten Organen, Eigentümern oder Mitgliedern.“
  * § 16 Abs 2 Satz 3 VbVG: „Die Bestellung endet mit dem Einschreiten eines Vertreters oder eines gewählten Verteidigers.“
  * § 16 Abs 3 VbVG: „Wurde einem belangten Verband wirksam zugestellt, so gilt im Anwendungsbereich von § 10 auch die Bekanntgabe an den Rechtsnachfolger als erfolgt.“
* **§ 17 VbVG:**
  * § 17 Abs 1 Satz 1 VbVG: „Die Entscheidungsträger des Verbandes sowie jene Mitarbeiter, die im Verdacht stehen, die Straftat begangen zu haben, oder wegen der Straftat bereits verurteilt sind, sind als Beschuldigte zu laden und zu vernehmen.“
  * § 17 Abs 1 Satz 2 VbVG: „§ 455 Abs. 2 und 3 StPO ist anzuwenden.“
  * § 17 Abs 2 Satz 1 VbVG: „Dem Entscheidungsträger oder Mitarbeiter ist vor Beginn der Vernehmung mitzuteilen, welche Straftat dem Verband zur Last gelegt wird.“
  * § 17 Abs 2 Satz 2 VbVG: „Sodann ist er darüber zu belehren, dass er berechtigt sei, sich zur Sache zu äußern oder nicht auszusagen und sich zuvor mit einem Verteidiger zu beraten.“
  * § 17 Abs 2 Satz 3 VbVG: „Er ist auch darauf aufmerksam zu machen, dass seine Aussage seiner Verteidigung und jener des belangten Verbandes dienen, aber auch als Beweis gegen ihn und gegen den Verband Verwendung finden könne.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Rechtssätze zur Norm: § 13 0 Treffer, § 14 5, § 15 10, § 16 1, § 17 0.
* OGH **RS0133395** (`ECLI:AT:OGH0002:2020:RS0133395`, 13Ns94/20g u. a.; 2026-07-22): »Das – grundsätzliche (vgl § 15 Abs 2 erster Satz VbVG) – Gebot, „die Hauptverfahren“ „gemeinsam zu führen“ (§ 15 Abs 1 erster Satz VbVG), besteht dann, wenn der Antrag auf Verhängung einer Verbandsgeldbuße gemäß § 21 Abs 2 VbVG mit der Anklage einer natürlichen Person wegen jener Straftat verbunden ist, für die der Verband verantwortlich (§ 3 VbVG) sein soll.«
  (Trägt `vbvgFuehrung`: im Hauptverfahren setzt die gemeinsame Führung den verbundenen Antrag voraus.)
* OGH **RS0133393** (`ECLI:AT:OGH0002:2020:RS0133393`, 13Ns94/20g, 11Ns92/23b; 2023-11-29): »In gemäß § 15 Abs 1 erster Satz VbVG gemeinsam geführten Verfahren kommt das Recht, Einspruch gegen die Anklageschrift zu erheben, nach §§ 15 Abs 1 zweiter Satz, 14 Abs 1 VbVG iVm §§ 212, 213 Abs 2 erster Satz StPO auch dem belangten Verband zu.«
  (Parteirecht nach § 15 Abs 1 Satz 2; die einzelnen Rechte sind nicht berechnet.)
* OGH **RS0133815** (`ECLI:AT:OGH0002:2021:RS0133815`, 13Os9/21d; 13Ns47/22y; 13Ns23/24x; 2024-05-22): »Zulässige Trennung gemeinsam geführter Hauptverfahren erfolgt 1. soweit Konnexität im Sinn des § 37 StPO besteht analog § 27 StPO und 2. soweit Konnexität im Sinn des § 15 Abs 1 VbVG besteht gemäß § 15 Abs 2 erster Satz VbVG.«
* OGH **RS0133157** (`ECLI:AT:OGH0002:2020:RS0133157`, 15Os92/19x (15Os17/20v, 15Os18/20s, 15Os19/20p); 13Ns94/20g; 2020-12-09): »Die Anordnung des § 21 Abs 2 VbVG und die entsprechenden Zuständigkeitsnormen des § 15 VbVG greifen nur, wenn Anklage gegen eine natürliche Person und ein entsprechender Antrag gegen einen Verband tatsächlich eingebracht werden. Eine zwingende Verbindung des Antrags auf Verhängung einer Verbandsgeldbuße mit einer Anklage gegen eine natürliche Person findet weder im Wortlaut noch im Gesetzeszweck eine Grundlage.«
  (`vbvgFuehrung` setzt voraus, dass gegen beide ein Verfahren geführt wird; im Hauptverfahren erst mit beiden Einbringungen.)
* OGH **RS0131631** (`ECLI:AT:OGH0002:2017:RS0131631`, 13Os64/17m; 2017-09-06): »In das Recht des belangten Verbandes, über seine Vertretung im Verbandsverantwortlichkeits‑ verfahren selbst zu entscheiden, darf das Gericht nicht eingreifen. Im Fall des Einschreitens eines Wahlverteidigers besteht bei bewusst eingegangener Interessenkollision auch keine Pflicht des Gerichts, für den belangten Verband eine andere Vertretung zu bewirken.«
  (Die Freiheit der Vertretungswahl ist nicht berechnet; § 16 Abs 2 greift nur beim Verdacht gegen sämtliche Organmitglieder.)
* **OGH 12Os67/25g** (17. September 2025): Eine faktische Entscheidungsträgerin oder ein faktischer Entscheidungsträger ist nach § 17
  als Beschuldigte zu laden und zu vernehmen; der Verband handelt durch seine zur Vertretung nach außen berufenen Personen.

## Befunde

* **Befund:** Wird gegen eine Firma allein verhandelt, kommt es zuerst darauf an, wo die Tat begangen wurde, nicht wo die Firma ihren Sitz
  hat; der Sitz zählt erst, wenn kein Tat- oder Erfolgsort im Inland feststeht (`vbvgTatort_vor_sitz`).
* **Befund:** Stehen Firma und Verdächtiger gemeinsam vor derselben Stelle, bestimmt sich die Zuständigkeit nur nach der verdächtigen Person
  (`vbvgZustaendigkeit_gemeinsam_wie_person`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verdacht in § 17 Abs 1.** „Die Entscheidungsträger des Verbandes sowie jene Mitarbeiter, die im Verdacht stehen, …“: Grammatisch
  bezieht sich der Relativsatz auf die Mitarbeiter. Die Erläuterungen (RV 994 BlgNR 22. GP) nennen als Beschuldigte sämtliche
  Entscheidungsträger und die verdächtigen oder verurteilten Mitarbeiter. `vbvgAlsBeschuldigter` folgt dem.
* **§ 16 Abs 1 nennt § 201 Abs 1 und § 203 Abs 1 StPO.** § 201 Abs 1 regelt den Rücktritt selbst und nennt keine Mitteilung; § 203 Abs 1
  erwähnt eine Verständigung über den vorläufigen Rücktritt. Die Aufzählung wird wie geschrieben übernommen.
* **§ 15 Abs 2 Satz 3 gegen § 25 Abs 3 StPO.** Ergibt sich aus Tat-, Erfolgsort, Sitz und Betrieb keine Zuständigkeit, nennt Satz 3 die
  Staatsanwaltschaft Wien; § 25 Abs 3 StPO lässt die zuerst unterrichtete Staatsanwaltschaft vorläufig führen. Ob Satz 3 auch diese
  Zwischenlösung verdrängt, sagt der Wortlaut nicht; `vbvgZustaendigkeit` gibt dann `offen`.

**Annahmen:** Die Wertungen (Verdacht auf Grund bestimmter Tatsachen, Voraussetzungen des § 27 StPO) sind Eingaben. Bei § 12 Abs 1 und
§ 14 Abs 1 entscheidet die Wertung, ob eine Vorschrift ausschließlich auf natürliche Personen anwendbar ist. Beim getrennt geführten
Verfahren tritt der Sitz, sonst der Betrieb oder die Niederlassung, an die Stelle von Wohnsitz oder Aufenthalt (Erläuterungen RV 994
BlgNR 22. GP S 32: eine Änderung ist ‚nur insofern erforderlich‘, als daran angeknüpft wird); ein Betretungsort eines Verbandes kommt
nicht in Betracht. Sonderzuständigkeiten (§ 36 Abs 3 letzter Satz StPO) sind nicht berechnet; ebenso nicht § 37 StPO bei mehreren
natürlichen Personen (`StPO.OertlicheZustaendigkeit.fuehrendeGerichte`).

## Nicht modelliert

Der Inhalt der StPO-Vorschriften, auf die verwiesen wird (§ 71, §§ 26, 27, 37, 455 StPO); Rechte des Beschuldigten im
Einzelnen; die Einordnung als Strafsache für GOG, StAG und Geschäftsordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13–17 VbVG (Einleitung, Zuständigkeit, Zustellung, Vernehmung) | `vbvgZustaendigkeit_kette`

namespace AustrianLawLean.VbVG.Verfahren

open Grundlagen Grundlagen.Wertung Geltung StPO.ZustaendigkeitStaatsanwaltschaft StPO.OertlicheZustaendigkeit

/-- § 13 Abs 1 Satz 1: Muss die Staatsanwaltschaft ermitteln oder einen Antrag auf Geldbuße einbringen? `verdacht`: auf Grund
    bestimmter Tatsachen ergibt sich der Verdacht der Verantwortlichkeit (Wertung); `vonAmtsWegen`: die Straftat ist von Amts wegen
    zu verfolgen. `nein`: keine Pflicht nach diesem Satz.
    @key 20004425/p13/abs1/satz1 -/
def vbvgVerfolgungspflicht (verdacht : Wertung) (vonAmtsWegen : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool vonAmtsWegen) verdacht

/-- **Stichtagsfunktion** zu § 13 Abs 2 (seit 1. Jänner 2008): Der Satz verweist nur auf § 71 StPO und nennt außer dem Antragsdelikt keine
    Voraussetzung. `false`: kein solches Delikt. `none`: vor 2008 (andere Fassung). -/
def vbvgPrivatanklage (tag : Datum) (nurAufVerlangen : Bool) : Option Bool :=
  if gilt .bgbl112_2007 tag then some nurAufVerlangen else none

/-- Die Begriffe der allgemeinen Vorschriften, die § 14 Abs 3 ersetzt. -/
inductive Begriff where
  | strafbareHandlung
  | vergehen
  | verbrechen
  | beschuldigter
  | angeklagter
  | verdaechtiger
  | strafe
  | anderer
  deriving DecidableEq, Repr

/-- Wofür der Begriff steht. -/
inductive Ersatzbegriff where
  | straftatDesVerbandes
  | belangterVerband
  | verbandsgeldbusse
  deriving DecidableEq, Repr

/-- § 14 Abs 3: Ersetzung der Begriffe am Tag. Vor 2008 war auch „Verdächtiger“ genannt. `none`: keine Ersetzung oder vor 2006.
    @key 20004425/p14/abs3 -/
def vbvgBegriff (tag : Datum) : Begriff → Option Ersatzbegriff
  | .strafbareHandlung | .vergehen | .verbrechen => if gilt .stamm tag then some .straftatDesVerbandes else none
  | .beschuldigter | .angeklagter => if gilt .stamm tag then some .belangterVerband else none
  | .verdaechtiger => if gilt .stamm tag && !gilt .bgbl112_2007 tag then some .belangterVerband else none
  | .strafe => if gilt .stamm tag then some .verbandsgeldbusse else none
  | .anderer => none

/-- § 14 Abs 1: Gilt eine allgemeine Verfahrensvorschrift im Verbandsverfahren? `abweichend`: die §§ 15 ff bestimmen anderes;
    `nurNatuerlich`: ausschließlich auf natürliche Personen anwendbar (Wertung).
    @key 20004425/p14/abs1 -/
def vbvgVerfahrensvorschriftGilt (abweichend : Bool) (nurNatuerlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!abweichend)) (Wertung.nicht nurNatuerlich)

/-- Stufe des Verfahrens. -/
inductive Stufe where
  | ermittlung
  | haupt
  deriving DecidableEq, Repr

/-- Wie die Verfahren gegen Verband und natürliche Person zu führen sind. -/
inductive Fuehrung where
  | gemeinsam
  | getrenntZulaessig
  | nichtNachParagraph15
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und Abs 2 Satz 1 (seit 2008): `beideAnhaengig`: gegen die natürliche Person und den Verband wird je ein Verfahren
    geführt (im Hauptverfahren: Anklage und Antrag eingebracht, RS0133157); `voraussetzungenP27`: die Voraussetzungen des § 27 StPO liegen vor. Getrennte Führung ist dann
    zulässig, nicht vorgeschrieben.
    @key 20004425/p15/abs1/satz1, 20004425/p15/abs2/satz1 -/
def vbvgFuehrung (tag : Datum) (beideAnhaengig : Bool) (voraussetzungenP27 : Wertung) : Option Fuehrung :=
  if !gilt .bgbl112_2007 tag then none
  else some (if !beideAnhaengig then .nichtNachParagraph15
    else match voraussetzungenP27 with
      | .ja => .getrenntZulaessig
      | .nein => .gemeinsam
      | .offen => .offen)

/-- Die Zuständigkeit für das Verfahren gegen den Verband bei getrennter Führung. Die Zahl ist der Sprengel. -/
inductive Zustaendigkeit where
  | tatort (sprengel : Nat)
  | erfolgsort (sprengel : Nat)
  | sitz (sprengel : Nat)
  | betriebOderNiederlassung (sprengel : Nat)
  /-- Staatsanwaltschaft Wien (Ermittlung). -/
  | staWien
  /-- Landesgericht für Strafsachen Wien oder Bezirksgericht Innere Stadt Wien (Hauptverfahren). -/
  | gerichtWien
  /-- Vorläufige Führung nach § 25 Abs 3 StPO oder Staatsanwaltschaft Wien. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Verband an der Stelle von Wohnsitz oder Aufenthalt: Sitz im Inland, sonst Betrieb oder Niederlassung; ein Betretungsort
    kommt bei ihm nicht in Betracht. -/
def vbvgVerbandsAnknuepfung (ausfuehrungsort erfolgsort sitz betriebOderNiederlassung : Ort) : Anknuepfung :=
  { ausfuehrungsort := ausfuehrungsort, erfolgsort := erfolgsort,
    wohnsitzOderAufenthalt := match sitz with
      | .imSprengel s => .imSprengel s
      | _ => betriebOderNiederlassung,
    betretungsort := .nichtFeststellbar }

/-- Der Anknüpfungsgrund der StPO, übersetzt für den Verband. -/
def vbvgNachGrund (sitz : Ort) (sprengel : Nat) : Grund → Zustaendigkeit
  | .ausfuehrungsort => .tatort sprengel
  | .erfolgsort => .erfolgsort sprengel
  | .wohnsitzOderAufenthalt => match sitz with
    | .imSprengel _ => .sitz sprengel
    | _ => .betriebOderNiederlassung sprengel
  | .betretungsort | .zuvorkommen | .generalprokuratur => .offen

/-- § 15 Abs 2 Satz 2 und 3 (seit 2008), bei getrennter Führung: §§ 25 und 36 Abs 3 StPO, wobei Sitz, sonst Betrieb oder
    Niederlassung, an die Stelle von Wohnsitz oder Aufenthalt tritt. Tat- und Erfolgsort gehen also vor. Ergibt sich keine inländische
    Zuständigkeit, ist es Wien. Im Ermittlungsverfahren bleibt neben Wien die vorläufige Führung nach § 25 Abs 3 StPO
    (`offen`, siehe Spannungen). `erfolgsdelikt`: der Erfolgsort zählt im Hauptverfahren nur dann (`StPO` RS0127317). `none`: vor 2008.
    @key 20004425/p15/abs2/satz2, 20004425/p15/abs2/satz3 -/
def vbvgZustaendigkeit (tag : Datum) (stufe : Stufe) (erfolgsdelikt : Bool) (ausfuehrungsort erfolgsort sitz betriebOderNiederlassung : Ort)
    (inlaendischeGerichtsbarkeit : Bool) (zuerstKenntnis : Option Nat) : Option Zustaendigkeit :=
  if !gilt .bgbl112_2007 tag then none
  else
    let a := vbvgVerbandsAnknuepfung ausfuehrungsort erfolgsort sitz betriebOderNiederlassung
    some (match stufe with
      | .ermittlung =>
        let z := ermittlungszustaendigkeit a inlaendischeGerichtsbarkeit zuerstKenntnis
        match z.staatsanwaltschaft, z.grund with
        | some s, g => vbvgNachGrund sitz s g
        | none, _ => .staWien
      | .haupt =>
        let o := ortHauptverfahren erfolgsdelikt a 0
        match o.grund with
        | some g => vbvgNachGrund sitz o.gericht g
        | none => .gerichtWien)

/-- § 15 Abs 1 Satz 1 (seit 2008), RS0133396: Werden die Verfahren gemeinsam geführt, begründet die Zuständigkeit für die natürliche
    Person auch die für den Verband. Gerechnet nach §§ 25 und 36 Abs 3 StPO mit den Orten der Person. `some none`: Ermittlungsverfahren,
    die Generalprokuratur bestimmt die Staatsanwaltschaft. `none`: vor 2008.
    @key 20004425/p15/abs1/satz1 -/
def vbvgZustaendigkeitGemeinsam (tag : Datum) (stufe : Stufe) (erfolgsdelikt : Bool) (person : Anknuepfung)
    (inlaendischeGerichtsbarkeit : Bool) (zuerstKenntnis : Option Nat) (sitzAnklagendeStaatsanwaltschaft : Nat) : Option (Option Nat) :=
  if !gilt .bgbl112_2007 tag then none
  else some (match stufe with
    | .ermittlung => (ermittlungszustaendigkeit person inlaendischeGerichtsbarkeit zuerstKenntnis).staatsanwaltschaft
    | .haupt => some (ortHauptverfahren erfolgsdelikt person sitzAnklagendeStaatsanwaltschaft).gericht)

/-- Die Schriftstücke, die § 16 Abs 1 nennt, und andere. -/
inductive Schriftstueck where
  /-- Verständigung, dass ein Ermittlungsverfahren geführt wird (§ 50 StPO); vor 2008: von der Einleitung des Verfahrens. -/
  | verstaendigungErmittlung
  | antragGeldbusse
  | ladungHauptverhandlungErsteInstanz
  | abwesenheitsurteil
  /-- Verständigungen und Mitteilungen nach §§ 200 Abs 4, 201 Abs 1 und 4, 203 Abs 1 und 3 StPO (seit 2008). -/
  | diversionsmitteilung
  | anderes
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Ist das Schriftstück dem Verband zu eigenen Händen eines Mitglieds des zur Vertretung nach außen berufenen Organs
    zuzustellen? `nein`: nicht nach Abs 1. `none`: vor 2006.
    @key 20004425/p16/abs1 -/
def vbvgEigeneHaendeOrgan (tag : Datum) : Schriftstueck → Option Bool
  | .anderes => if gilt .stamm tag then some false else none
  | .diversionsmitteilung => if gilt .stamm tag then some (gilt .bgbl112_2007 tag) else none
  | _ => if gilt .stamm tag then some true else none

/-- § 16 Abs 2 Satz 1: Hat das Gericht dem Verband von Amts wegen einen Verteidiger beizugeben? `verdacht`: je Mitglied des zur
    Vertretung nach außen befugten Organs, ob es selbst im Verdacht steht (Wertung). Bei leerer Liste (kein Organ) offen.
    @key 20004425/p16/abs2/satz1 -/
def vbvgAmtsverteidiger : List Wertung → Wertung
  | [] => .offen
  | w :: ws => ws.foldl Wertung.und w

/-- § 16 Abs 2 Satz 3: Die Bestellung endet mit dem Einschreiten eines Vertreters oder eines gewählten Verteidigers.
    @key 20004425/p16/abs2/satz3 -/
def vbvgBestellungEndet (vertreterSchreitetEin wahlverteidigerSchreitetEin : Bool) : Bool :=
  vertreterSchreitetEin || wahlverteidigerSchreitetEin

/-- § 16 Abs 3: Gilt die Bekanntgabe an den Rechtsnachfolger als erfolgt? `wirksamZugestellt`: dem Verband wirksam zugestellt;
    `nachfolge`: Anwendungsbereich des § 10 (`Rechtsnachfolge.vbvgTrifftNachfolger`).
    @key 20004425/p16/abs3 -/
def vbvgBekanntgabeAnNachfolger (wirksamZugestellt : Bool) (nachfolge : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool wirksamZugestellt) nachfolge

/-- Die Person, die vernommen werden soll. -/
inductive Person where
  | entscheidungstraeger
  | mitarbeiter (verdaechtig : Wertung) (verurteilt : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Satz 1: Ist die Person als Beschuldigte zu laden und zu vernehmen? Entscheidungsträger immer, Mitarbeiter bei
    Verdacht oder Verurteilung wegen der Straftat, andere nicht nach diesem Satz.
    @key 20004425/p17/abs1/satz1 -/
def vbvgAlsBeschuldigter : Person → Wertung
  | .entscheidungstraeger => .ja
  | .mitarbeiter verdaechtig verurteilt => Wertung.oder (Wertung.ofBool verurteilt) verdaechtig
  | .sonstige => .nein

/-- Die Mitteilungen und Belehrungen vor und bei der Vernehmung (Abs 2). -/
inductive Belehrung where
  /-- vor Beginn: welche Straftat dem Verband zur Last gelegt wird -/
  | tatvorwurf
  /-- sich äußern oder nicht aussagen dürfen -/
  | schweigerecht
  /-- sich zuvor mit einem Verteidiger beraten dürfen -/
  | verteidiger
  /-- Aussage kann auch als Beweis gegen ihn und den Verband dienen -/
  | verwendung
  deriving DecidableEq, Repr

/-- § 17 Abs 2: Was noch fehlt. @key 20004425/p17/abs2/satz1, 20004425/p17/abs2/satz2, 20004425/p17/abs2/satz3 -/
def vbvgFehlendeBelehrungen (erteilt : List Belehrung) : List Belehrung :=
  [.tatvorwurf, .schweigerecht, .verteidiger, .verwendung].filter (fun b => !erteilt.contains b)

/- @nicht-modelliert 20004425/p13/abs2: Reine Verweisung auf § 71 StPO ohne weitere Voraussetzung; `vbvgPrivatanklage` rechnet nur den Stichtag. -/
/- @nicht-modelliert 20004425/p13/abs1/satz2: Stellt den Verband einem Beschuldigten gleich; die einzelnen Rechte stehen in der StPO. -/
/- @nicht-modelliert 20004425/p14/abs2/satz1: Einordnung als Strafsachen für Gerichtsorganisation, ohne eigene Regel. -/
/- @nicht-modelliert 20004425/p14/abs2/satz2: Fortsetzung desselben Satzes (I. und II. Instanz), ohne eigene Regel. -/
/- @nicht-modelliert 20004425/p15/abs1/satz2: Parteirechte im Verfahren gegen die natürliche Person, ohne eigene Rechenregel. -/
/- @nicht-modelliert 20004425/p16/abs2/satz2: Aufgaben des Amtsverteidigers (Vertretung herbeiführen), ohne Rechenregel. -/
/- @nicht-modelliert 20004425/p17/abs1/satz2: Verweisung auf § 455 Abs 2 und 3 StPO (Vertretung durch einen Machthaber). -/

/-- **Satz (§ 13):** Pflicht nur bei Amtsdelikt und Verdacht; Privatanklage erst seit 2008. -/
theorem vbvgEinleitung_faelle :
    vbvgVerfolgungspflicht .ja true = .ja ∧ vbvgVerfolgungspflicht .ja false = .nein ∧ vbvgVerfolgungspflicht .offen true = .offen ∧
    vbvgPrivatanklage ⟨2008, 1, 1⟩ true = some true ∧ vbvgPrivatanklage ⟨2007, 12, 31⟩ true = none ∧
    vbvgPrivatanklage ⟨2008, 1, 1⟩ false = some false := by
  decide

/-- **Satz (§ 14):** „Verdächtiger“ nur bis 2007; die übrigen Ersetzungen seit 2006. -/
theorem vbvgBegriffe_stichtage :
    vbvgBegriff ⟨2007, 12, 31⟩ .verdaechtiger = some .belangterVerband ∧ vbvgBegriff ⟨2008, 1, 1⟩ .verdaechtiger = none ∧
    vbvgBegriff ⟨2026, 1, 1⟩ .strafe = some .verbandsgeldbusse ∧ vbvgBegriff ⟨2005, 12, 31⟩ .strafe = none ∧
    vbvgBegriff ⟨2026, 1, 1⟩ .angeklagter = some .belangterVerband ∧ vbvgBegriff ⟨2026, 1, 1⟩ .anderer = none ∧
    vbvgBegriff ⟨2026, 1, 1⟩ .strafbareHandlung = some .straftatDesVerbandes ∧
    vbvgBegriff ⟨2026, 1, 1⟩ .vergehen = some .straftatDesVerbandes ∧ vbvgBegriff ⟨2026, 1, 1⟩ .verbrechen = some .straftatDesVerbandes ∧
    vbvgVerfahrensvorschriftGilt false .nein = .ja ∧ vbvgVerfahrensvorschriftGilt false .ja = .nein := by
  decide

/-- **Satz (§ 15):** Die Kette Tatort, Erfolgsort, Sitz, Betrieb oder Niederlassung, Wien; getrennte Führung nur bei § 27 StPO; gemeinsam
    geführt folgt die Zuständigkeit der natürlichen Person. -/
theorem vbvgZustaendigkeit_kette :
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .haupt true (.imSprengel 1) (.imSprengel 2) (.imSprengel 3) (.imSprengel 4) true none = some (.tatort 1) ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .haupt true .imAusland (.imSprengel 2) (.imSprengel 3) (.imSprengel 4) true none = some (.erfolgsort 2) ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .haupt false .imAusland (.imSprengel 2) (.imSprengel 3) (.imSprengel 4) true none = some (.sitz 3) ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .ermittlung false .imAusland (.imSprengel 2) (.imSprengel 3) (.imSprengel 4) true none = some (.erfolgsort 2) ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .haupt true .imAusland .imAusland .imAusland (.imSprengel 4) true none = some (.betriebOderNiederlassung 4) ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .ermittlung true .nichtFeststellbar .nichtFeststellbar (.imSprengel 3) .nichtFeststellbar true (some 7) = some (.sitz 3) ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .ermittlung true .imAusland .imAusland .imAusland .nichtFeststellbar true none = some .staWien ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .ermittlung true .imAusland .imAusland .imAusland .nichtFeststellbar true (some 7) = some .offen ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .ermittlung true .imAusland .imAusland .imAusland .nichtFeststellbar false (some 7) = some .staWien ∧
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ .haupt true .imAusland .imAusland .imAusland .nichtFeststellbar true (some 7) = some .gerichtWien ∧
    vbvgZustaendigkeit ⟨2007, 12, 31⟩ .haupt true (.imSprengel 1) .imAusland .imAusland .imAusland true none = none := by
  decide

/-- **Satz (§ 15 Abs 1):** Gemeinsam geführt: Die Zuständigkeit ist die nach den Orten der natürlichen Person, hier Tatort bzw. Wohnsitz,
    und ohne jeden Ort bestimmt im Ermittlungsverfahren die Generalprokuratur. -/
theorem vbvgZustaendigkeit_gemeinsam_wie_person :
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .ermittlung true ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true none 9 = some (some 1) ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .haupt true ⟨.imAusland, .imAusland, .imSprengel 3, .imSprengel 4⟩ true none 9 = some (some 3) ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .ermittlung true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ true none 9 = some none ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .haupt true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ true none 9 = some (some 9) ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .ermittlung true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ true (some 7) 9 = some (some 7) ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .ermittlung true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ false (some 7) 9 = some none ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .haupt true ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true none 9 = some (some 2) ∧
    vbvgZustaendigkeitGemeinsam ⟨2024, 1, 1⟩ .haupt false ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true none 9 = some (some 3) ∧
    vbvgZustaendigkeitGemeinsam ⟨2007, 12, 31⟩ .haupt true ⟨.imSprengel 1, .imAusland, .imAusland, .imAusland⟩ true none 9 = none := by
  decide

/-- **Satz (§ 15 Abs 2 Satz 2):** Steht ein Tatort im Inland fest, ist er maßgebend, gleich wo Sitz und Betrieb liegen. -/
theorem vbvgTatort_vor_sitz (stufe : Stufe) (e : Bool) (s : Nat) (erfolg sitz betrieb : Ort) (g : Bool) (z : Option Nat) :
    vbvgZustaendigkeit ⟨2024, 1, 1⟩ stufe e (.imSprengel s) erfolg sitz betrieb g z = some (.tatort s) := by
  have h : gilt .bgbl112_2007 ⟨2024, 1, 1⟩ = true := by decide
  cases stufe <;> cases e <;>
    simp [vbvgZustaendigkeit, h, vbvgVerbandsAnknuepfung, ermittlungszustaendigkeit, ortNachAbs1, ortHauptverfahren, anknuepfungDerTat, vbvgNachGrund]

/-- **Satz (§ 15 Abs 2 Satz 1):** Getrennte Führung ist nur zulässig, nicht vorgeschrieben. -/
theorem vbvgFuehrung_faelle :
    vbvgFuehrung ⟨2024, 1, 1⟩ true .nein = some .gemeinsam ∧ vbvgFuehrung ⟨2024, 1, 1⟩ true .ja = some .getrenntZulaessig ∧
    vbvgFuehrung ⟨2024, 1, 1⟩ false .nein = some .nichtNachParagraph15 ∧ vbvgFuehrung ⟨2024, 1, 1⟩ true .offen = some .offen := by
  decide

/-- **Satz (§ 16):** Eigene Hände für die genannten Schriftstücke, die Diversionsmitteilungen erst seit 2008; Amtsverteidiger nur, wenn
    alle Organmitglieder verdächtig sind. -/
theorem vbvgZustellung_faelle :
    vbvgEigeneHaendeOrgan ⟨2024, 1, 1⟩ .antragGeldbusse = some true ∧ vbvgEigeneHaendeOrgan ⟨2024, 1, 1⟩ .anderes = some false ∧
    vbvgEigeneHaendeOrgan ⟨2007, 12, 31⟩ .diversionsmitteilung = some false ∧
    vbvgEigeneHaendeOrgan ⟨2008, 1, 1⟩ .diversionsmitteilung = some true ∧ vbvgEigeneHaendeOrgan ⟨2005, 1, 1⟩ .antragGeldbusse = none ∧
    vbvgEigeneHaendeOrgan ⟨2005, 1, 1⟩ .anderes = none ∧ vbvgEigeneHaendeOrgan ⟨2005, 1, 1⟩ .diversionsmitteilung = none ∧
    vbvgAmtsverteidiger [.ja, .ja] = .ja ∧ vbvgAmtsverteidiger [.ja, .nein] = .nein ∧ vbvgAmtsverteidiger [.offen, .nein] = .nein ∧
    vbvgAmtsverteidiger [.ja, .offen] = .offen ∧ vbvgAmtsverteidiger [] = .offen ∧
    vbvgBestellungEndet false true = true ∧ vbvgBestellungEndet false false = false ∧
    vbvgBekanntgabeAnNachfolger true .ja = .ja ∧ vbvgBekanntgabeAnNachfolger false .ja = .nein := by
  decide

/-- **Satz (§ 17):** Entscheidungsträger immer, Mitarbeiter nur bei Verdacht oder Verurteilung; ohne Belehrung fehlt alles. -/
theorem vbvgVernehmung_faelle :
    vbvgAlsBeschuldigter .entscheidungstraeger = .ja ∧ vbvgAlsBeschuldigter (.mitarbeiter .nein false) = .nein ∧
    vbvgAlsBeschuldigter (.mitarbeiter .nein true) = .ja ∧ vbvgAlsBeschuldigter (.mitarbeiter .offen false) = .offen ∧
    vbvgAlsBeschuldigter .sonstige = .nein ∧
    vbvgFehlendeBelehrungen [] = [.tatvorwurf, .schweigerecht, .verteidiger, .verwendung] ∧
    vbvgFehlendeBelehrungen [.tatvorwurf, .schweigerecht, .verteidiger] = [.verwendung] := by
  decide

end AustrianLawLean.VbVG.Verfahren
