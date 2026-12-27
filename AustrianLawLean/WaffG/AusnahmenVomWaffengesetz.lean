import AustrianLawLean.WaffG.GewehreKategorieC

/-!
# Wann gilt das Waffengesetz nicht oder nur zum Teil? (§§ 44a, 45, 46, 47 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 44a (`NOR40271931`), § 45 (`NOR40271945`), § 47 (`NOR40271946`) in Kraft ab 28. April 2026. § 46 (`NOR40211507`) in Kraft ab 1. Jänner 2019.

* **Luftdruckgewehre unter 6 mm,** Vorderlader mit einem Schuss und Schusswaffen von vor 1871 darf man ab 18 ohne Papier haben und muss sie nicht registrieren. Führen darf man sie nur wie ein Gewehr der Kategorie C.
* **Theater und Film:** Das Waffengesetz gilt nicht, bei Schusswaffen aber nur, wenn sie nicht mehr scharf schießen können.
* **Dienstwaffen:** Für die zugeteilte Dienstwaffe gilt das Waffengesetz nicht, für private Waffen schon.
* **Waffenhändler und Büchsenmacher** brauchen für die Waffen ihres Geschäfts kein Papier.
* **Jüngere:** Sportschützen bekommen die Waffenbesitzkarte für eine Pistole ab 21, bestimmte Soldaten ab 18.

Aus § 47 rechnet `WaffG.GewehreKategorieC` Abs 4b, 4c Satz 2 und 4e, `WaffG.PruefungUndUrkunden` Abs 4 und 4a.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 44a, 45, 46 und 47 WaffG.

* **VwGH 2006/03/0070** (Dokumentnummer `JWR_2006030070_20060630X04`): Jemand schoss mit einem Druckluftgewehr verbotenerweise Tauben in der Stadt. Auch das ist ein Missbrauch von Waffen und zählt bei der Verlässlichkeit.
* **VwGH Ro 2019/03/0017** (`ECLI:AT:VWGH:2019:RO2019030017.J01`): Die Ausnahme für das Waffengewerbe gilt »nur am jeweiligen Standort bzw. in der jeweiligen Betriebsstätte«.
* **VwGH Ro 2019/03/0017** (`ECLI:AT:VWGH:2019:RO2019030017.J03`): In der Wohnung eines Beschäftigten gilt sie nicht für »die Erzeugung, Bearbeitung und Verwahrung von Waffen«.
* **VwGH Ra 2025/03/0036** (`ECLI:AT:VWGH:2025:RA2025030036.L01`): Fahrten vom oder zum Betrieb, etwa zum Beschussamt, sind ohne Waffenbesitzkarte erlaubt, »nicht auch für allfällige Privatwaffen«. Die Waffe muss im geschlossenen Behältnis und ungeladen sein.
* **VwGH Ra 2023/03/0002** (`ECLI:AT:VWGH:2023:RA2023030002.L02`): Ein Waffenverbot steht »dem Führen von solchen Dienstwaffen nicht entgegen«. Das steht nur nebenbei in einem Beschluss, der einer Soldatin die aufschiebende Wirkung verweigert.
* **LVwG Niederösterreich LVwG-AV-1391/001-2025** (`ECLI:AT:LVWGNI:2026:LVwG.AV.1391.001.2025`): § 47 Abs 4b »normiert die Altersgrenze von 18 Jahren nicht auch für die Ausstellung von Waffenpässen«.

## Befunde

* **Luftdruckgewehr offen durch den Ort tragen?** Nein, ohne Waffenpass oder Jagdkarte nur für den Schießsport ungeladen auf dem Weg zur genehmigten Schießstätte oder beim Ausrücken einer traditionellen Schützenvereinigung (`waffg_luftdruckgewehr`). Im geschlossenen Koffer ist es kein Führen (`WaffG.BesitzUndFuehren`).
* **Unter 18 und bei einem Waffenverbot** ist auch das Luftdruckgewehr verboten (`waffg_luftdruckgewehr`).
* **Vier Wochen warten auch beim Luftdruckgewehr?** Der Wortlaut des § 45 nennt § 41f (`waffg_minderwirksam_regeln`), siehe „Auslegung“.
* **Genau 6 mm** ist nicht mehr minderwirksam (`waffg_minderwirksam`).
* **Die private Pistole eines Polizisten** fällt voll unter das Waffengesetz (`waffg_dienstwaffe`).
* **Soldat mit 18:** Eine Waffenbesitzkarte ist möglich, beim Waffenpass gilt das niedrigere Alter nicht (`waffg_b_mindestalter`).

## Auslegung

* **Wartefrist für minderwirksame Waffen:** § 45 zählt § 41f unter den anwendbaren Bestimmungen auf. Danach wartet vier Wochen, wer noch keine Schusswaffe dieser Kategorie im Register hat. Ein Waffenpass oder ein schon registriertes Gewehr der Kategorie befreit also auch hier. Luftdruckgewehre unter 6 mm werden selbst nicht registriert (§ 33 steht nicht in § 45). Wer nur solche hat, müsste nach dem Wortlaut bei jedem Kauf warten. Die Materialien sagen dazu nichts, eine Entscheidung wurde nicht gefunden. Das Modell folgt dem Wortlaut.
* **Führen:** § 45 verweist auf § 34 „im Hinblick auf das Führen von Schusswaffen der Kategorie C“. Es gelten also dieselben Ausnahmen für den Weg zur Schießstätte und das Ausrücken. Der Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP) sagt das für Prangerstutzen ausdrücklich.
* **Bühne und Film:** Nach der Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) gilt die Ausnahme auch für Proben. Unbrauchbar ist eine Schusswaffe nur, wenn die Rückkehr in den alten Zustand ‚nicht oder nur mehr mit unverhältnismäßigem Aufwand möglich ist‘.
* **Verbotene Waffen beim Händler:** Nach derselben Vorlage bleiben die Bestimmungen über verbotene Waffen auch für das Waffengewerbe aufrecht. Der VwGH (Ro 2019/03/0017) sieht dagegen auch von Ausnahmebewilligungen nach § 17 Abs 3 ab. Das Modell folgt dem Wortlaut und dem VwGH.
* **Einfuhr durch den Händler:** § 47 Abs 2 nennt Erwerb und Einfuhr ohne einen Ort. Das Modell bindet nur Besitz und Verwahrung an die Betriebsstätte, wie der VwGH. Nach der Vorlage 1996 bleiben auch die Regeln über die Einfuhr ‚in jedem Fall auch für diese Personen aufrecht‘. Im Gesetz steht das nur für § 37, also für das Verbringen in der EU.
* **Lehre:** § 47 Abs 4d gilt nach dem Ausschussbericht für ‚Personen jeglichen Alters‘.
* **Verdächtiger Kauf:** Nach der Regierungsvorlage 2018 (ErläutRV 379 BlgNR XXVI. GP) ist auch zu melden, wenn der Verkauf am Ende nicht zustande kommt.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Prangerstutzen stehen erst seit diesem Tag in § 45. Wer damals unter 18 war oder ein Waffenverbot hatte, musste sie binnen sechs Monaten weitergeben (§ 58 Abs 37).

## Nicht modelliert

* Welche Waffen eine Verordnung nach § 45 Z 5 nennt.
* Die Verordnung nach § 47 Abs 5 für ausländische Polizisten.
* Welche Gewerbeberechtigung ein Betrieb braucht (Gewerbeordnung).
* Strafen (§§ 50, 51); siehe `WaffG.Strafen`. Für minderwirksame Waffen gelten sie nur zum Teil.

@nicht-modelliert p47/abs3/satz3: Verfahren bei der Botschaft
@nicht-modelliert p47/abs4b/s1/satz2: Nachweis gegenüber der Behörde
@nicht-modelliert p47/abs4e/satz2: Verantwortung der Vereinigung für die Verwahrung
@nicht-modelliert p47/abs4e/satz3: Verweis auf die Registrierung
@nicht-modelliert p47/abs5: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44a, 45, 46, 47 WaffG, VwGH 2006/03/0070, Ro 2019/03/0017, Ra 2025/03/0036, Ra 2023/03/0002, LVwG Niederösterreich AV-1391/001-2025 | `waffg_minderwirksam`, `waffg_minderwirksam_regeln`, `waffg_luftdruckgewehr`, `waffg_buehne_und_post`, `waffg_dienstwaffe`, `waffg_waffengewerbe`, `waffg_verdaechtiger_kauf`, `waffg_b_mindestalter`, `waffg_bewerber`, `waffg_lehre`

namespace AustrianLawLean.WaffG.AusnahmenVomWaffengesetz

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Besitzverbot (Mensch erwachsen)
open GewehreKategorieC (Anlass Gruppe)

/-! ### Luftdruckgewehre, alte Gewehre und andere schwache Waffen (§ 45) -/

/-- Bauart einer Schusswaffe. -/
inductive Bauart where
  /-- Zündung mit Lunte, Rad oder Steinschloss. -/
  | luntenRadOderSteinschloss
  | perkussion (einschuessig : Bool)
  /-- Antrieb mit Druckluft oder CO2. `kaliberHundertstelMm`: 450 heißt 4,5 mm. -/
  | druckluftOderCo2 (kaliberHundertstelMm : Nat)
  | zimmerstutzen
  | prangerstutzen
  /-- Von einer Verordnung des Innenministers als minderwirksam bezeichnet. -/
  | inVerordnung
  /-- Alles andere, etwa eine gewöhnliche Pistole. -/
  | gewoehnlich
  deriving DecidableEq, Repr

/-- § 45: Gilt die Schusswaffe als minderwirksam? Vor 1871 erzeugt genügt bei jeder Bauart.
    * @key p45/z1
    * @key p45/z2
    * @key p45/z3
    * @key p45/z4
    * @key p45/z4a
    * @key p45/z5 -/
def Bauart.minderwirksam (b : Bauart) (baujahr : Nat) : Bool :=
  decide (baujahr < 1871) || match b with
  | .luntenRadOderSteinschloss | .zimmerstutzen | .prangerstutzen | .inVerordnung => true
  | .perkussion einschuessig => einschuessig
  | .druckluftOderCo2 kaliber => kaliber < 600
  | .gewoehnlich => false

/-- Regeln des Waffengesetzes, auf die es im Alltag ankommt. -/
inductive Regel where
  /-- Kein Besitz unter 18, für bestimmte Drittstaatsangehörige und bei einem Waffenverbot (§§ 11, 11a, 12, 13). -/
  | besitzverbote
  /-- Waffenpass, Waffenbesitzkarte oder Jagdkarte, um die Waffe zu kaufen und zu besitzen (§§ 20, 34 Abs 1). -/
  | papierZumBesitz
  /-- Privater Verkauf nur über einen Händler (§§ 28, 34 Abs 4). -/
  | haendlerBeimVerkauf
  | registrierung
  /-- Führen nur mit Papier oder zu bestimmten Anlässen (§ 34 Abs 2). -/
  | regelnZumFuehren
  /-- Vier Wochen Wartefrist beim ersten Erwerb (§ 41f). -/
  | wartefrist
  /-- Reisen, Einfuhr und Verbringen (§§ 36 bis 40). -/
  | grenze
  /-- Meldung ab 20 Schusswaffen (§ 16). -/
  | meldungAbZwanzig
  /-- Verlust und Diebstahl melden (§ 41g). -/
  | verlustMelden
  /-- Gefundene und geerbte Waffen melden (§§ 42, 43). -/
  | fundUndErbschaft
  deriving DecidableEq, Repr

/-- § 45 Schlussteil: Gilt die Regel auch für minderwirksame Schusswaffen?
    * @key p45/t1/satz1
    * @key p45/s1/satz1 -/
def Regel.giltFuerMinderwirksame : Regel → Bool
  | .besitzverbote | .regelnZumFuehren | .wartefrist | .grenze => true
  | .papierZumBesitz | .haendlerBeimVerkauf | .registrierung | .meldungAbZwanzig | .verlustMelden | .fundUndErbschaft => false

/-- Darf er eine minderwirksame Schusswaffe haben? Ein Papier braucht er nicht, die Verbote gelten. -/
def darfMinderwirksameHaben (m : Mensch) : Wertung := nicht (m.verboten .minderwirksam)

/-- § 45 mit § 34 Abs 2: Darf er sie führen, also zum Beispiel ungesichert durch den Ort tragen? -/
def darfMinderwirksameFuehren (m : Mensch) (papiere : List GewehreKategorieC.Papier) (anlass : Anlass) : Wertung :=
  und (darfMinderwirksameHaben m) (ofBool (papiere.any GewehreKategorieC.Papier.fuehren || anlass.erlaubt))

/-! ### Bühne, Film, Post und Spedition (§ 46) -/

/-- Wofür jemand die Waffe benützt oder bei sich hat. -/
inductive Zweck where
  /-- Bühne oder Film, auch die Arbeit dafür, etwa Proben. `schussUnmoeglich`: Die Schusswaffe kann keinen scharfen Schuss mehr abgeben. -/
  | szene (schusswaffe schussUnmoeglich : Bool)
  /-- Beförderung oder Aufbewahrung durch öffentliche Einrichtungen wie die Post. -/
  | oeffentlicheBefoerderung
  /-- Beförderung oder Aufbewahrung durch ein Unternehmen. `befugt`: nach dem Gewerberecht dazu berechtigt. `bestaetigungNoetig`, `bestaetigung`: ausländische Berechtigung und Bestätigung nach § 47 Abs 3. -/
  | spedition (befugt : Bool) (bestaetigungNoetig bestaetigung : Bool)
  | sonst
  deriving DecidableEq, Repr

/-- § 46, § 47 Abs 3: Gilt das Waffengesetz dafür nicht?
    * @key p46/t1/satz1
    * @key p46/z1
    * @key p46/z2/satz1
    * @key p46/z2/lita
    * @key p46/z2/litb -/
def Zweck.ausgenommen : Zweck → Bool
  | .szene schusswaffe unmoeglich => !schusswaffe || unmoeglich
  | .oeffentlicheBefoerderung => true
  | .spedition befugt noetig bestaetigung => befugt && (!noetig || bestaetigung)
  | .sonst => false

/-! ### Dienstwaffen (§ 47 Abs 1) -/

/-- Wem die Waffe dient. -/
inductive Dienst where
  /-- Bund, Land oder Gemeinde selbst. -/
  | gebietskoerperschaft
  /-- Dienstwaffe, die ihm seine vorgesetzte Behörde zugeteilt hat. `oesterreichisch`: Es ist eine österreichische Behörde. -/
  | dienstwaffe (oesterreichisch : Bool)
  /-- Gegenstand seiner Amtstätigkeit, etwa eine sichergestellte Waffe. -/
  | amtsgegenstand
  /-- Er darf sie nach einer völkerrechtlichen Vereinbarung oder einem anderen Gesetz im Inland besitzen. -/
  | anderesGesetz
  /-- Private Waffe, auch die eines Polizisten. -/
  | privat
  deriving DecidableEq, Repr

/-- § 47 Abs 1: Gilt das Waffengesetz für diese Waffe nicht?
    * @key p47/abs1/z1
    * @key p47/abs1/z2/lita
    * @key p47/abs1/z2/litb
    * @key p47/abs1/z2/litc -/
def Dienst.ausgenommen : Dienst → Bool
  | .gebietskoerperschaft | .amtsgegenstand | .anderesGesetz => true
  | .dienstwaffe oesterreichisch => oesterreichisch
  | .privat => false

/-! ### Waffengewerbe (§ 47 Abs 2 und 3, § 44a) -/

/-- Was im Betrieb mit der Waffe geschieht. -/
inductive Vorgang where
  /-- Erwerb oder Einfuhr (§ 47 Abs 2). -/
  | erwerbOderEinfuhr
  /-- Besitz oder Verwahrung (§ 47 Abs 2). -/
  | besitzOderVerwahrung
  /-- Beförderung zum Betrieb oder von dort, ungeladen im geschlossenen Behältnis. -/
  | befoerderung
  | fuehren
  | ueberlassen
  /-- Verbringen in einen anderen EU-Staat (§ 37). -/
  | verbringen
  deriving DecidableEq, Repr

/-- Tätigkeit eines Waffenhändlers, Büchsenmachers oder ihrer Beschäftigten. -/
structure ImGewerbe where
  /-- Gewerberechtlich befugt, oder bei einem Befugten beschäftigt. -/
  befugt : Bool
  /-- Die Waffe gehört zum Geschäft und ist keine private. -/
  geschaeftsgegenstand : Bool
  /-- Der Vorgang findet in der Betriebsstätte statt. Darauf kommt es nur bei Besitz und Verwahrung an (siehe „Auslegung“). -/
  imBetrieb : Bool
  vorgang : Vorgang
  /-- Bei ausländischer Berechtigung: bis wann die Bestätigung der Botschaft gilt (§ 47 Abs 3). `none`: Er hat eine österreichische Berechtigung. -/
  auslaendisch : Option (Option Datum)
  deriving DecidableEq, Repr

/-- § 47 Abs 3: Fehlt bei ausländischer Berechtigung die gültige Bestätigung nicht?
    * @key p47/abs3/satz1 -/
def bestaetigungGenuegt (heute : Datum) : Option (Option Datum) → Bool
  | none => true
  | some none => false
  | some (some bis) => Datum.le heute bis

/-- § 47 Abs 2: Gilt das Waffengesetz dafür nicht? Führen, Überlassen und Verbringen nennt die Ausnahme nicht.
    * @key p47/abs2/satz1
    * @key p47/abs2/satz2 -/
def ImGewerbe.ausgenommen (g : ImGewerbe) (heute : Datum) : Bool :=
  g.befugt && g.geschaeftsgegenstand && bestaetigungGenuegt heute g.auslaendisch && match g.vorgang with
  | .besitzOderVerwahrung => g.imBetrieb
  | .erwerbOderEinfuhr | .befoerderung => true
  | .fuehren | .ueberlassen | .verbringen => false

/-- § 47 Abs 3 Satz 2: Darf die Bestätigung so lange gelten? Höchstens ein Jahr.
    * @key p47/abs3/satz2 -/
def bestaetigungsdauerErlaubt (ausgestellt bis : Datum) : Bool := Datum.le bis (ausgestellt.plusMonate 12)

/-- § 44a: Muss der Händler den Kauf der Polizei melden? `munition`: Es geht um Munition; andere Waren nennt das Gesetz nicht. `dringenderVerdacht`: Sie könnte für eine Straftat verwendet werden.
    * @key p44a -/
def verdaechtigMelden (munition : Bool) (dringenderVerdacht : Wertung) : Wertung := und (ofBool munition) dringenderVerdacht

/-! ### Mindestalter und Ausbildung (§ 47 Abs 4b bis 4d) -/

/-- § 21 Abs 1 mit § 47 Abs 4b und 4c: Ab welchem Alter gibt es die Waffenbesitzkarte für eine Pistole (Kategorie B)? Für Jagd und Beruf hat § 21 eigene Regeln, siehe `WaffG.Dokumente`.
    * @key p47/abs4c/satz1 -/
def besitzkarteBAb : Gruppe → Nat
  | .allgemein => 25
  | .militaer => 18
  | .sportschuetze => 21

/-- Wer nach einem Todesfall oder einem Fund eine Waffenbesitzkarte beantragt. -/
structure Bewerber where
  alter : Nat
  ewr : Bool
  /-- Verlässlich (§ 8) und ohne Waffenverbot. -/
  verlaesslich : Bool
  /-- Das psychologische Gutachten ist gut oder gar nicht nötig, siehe `PruefungUndUrkunden.Antrag.gutachtenNoetig`. -/
  gutachten : Bool
  /-- Tatsachen sprechen für einen verfassungsgefährdenden Angriff. Das zählt nur für Kategorie B (§ 21 Abs 1). -/
  gefaehrdung : Wertung
  gruppe : Gruppe
  /-- Gültige Jagdkarte. -/
  jagdkarte : Bool
  /-- Nachgewiesen: Er braucht die Waffe für die Jagd (§ 21 Abs 1a). -/
  fuerJagd : Wertung
  /-- Nachgewiesen: Er braucht die Waffe für den Beruf (§ 21 Abs 1). Bei Kategorie C zählen auch Schießsport, Jagd und die Schützenvereinigung (§ 35 Abs 1). -/
  fuerBeruf : Wertung
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 1a mit § 47 Abs 4b und 4c: Waffenbesitzkarte für Kategorie B. `grund`: Es gibt eine Rechtfertigung. Hat er das niedrigere Alter seiner Gruppe erreicht, zählt er wie jemand mit 25. -/
def Bewerber.karteB (b : Bewerber) (grund : Bool) : Dokumente.Entscheidung :=
  if !b.gutachten then .versagt
  else Dokumente.waffenbesitzkarte { alter := if besitzkarteBAb b.gruppe ≤ b.alter then max 25 b.alter else b.alter, ewr := b.ewr, verlaesslich := b.verlaesslich, verfassungsgefaehrdung := b.gefaehrdung, jagdkarte := b.jagdkarte, sonstigeRechtfertigung := grund, berufErforderlich := b.fuerBeruf, jagdErforderlich := b.fuerJagd }

/-- § 35 Abs 1 mit § 47 Abs 4b und 4c: Waffenbesitzkarte für Kategorie C. -/
def Bewerber.karteC (b : Bewerber) (grund : Bool) : Dokumente.Entscheidung :=
  if !b.gutachten then .versagt else GewehreKategorieC.besitzkarteC b.gruppe b.alter b.verlaesslich grund b.fuerBeruf

/-- Papiere, für die es ein Mindestalter gibt. -/
inductive Dokument where
  | waffenbesitzkarte
  | waffenpass
  deriving DecidableEq, Repr

/-- § 47 Abs 4b und 4c: Gilt das niedrigere Alter auch dafür? Die Bestimmungen nennen nur Erwerb und Besitz, nicht den Waffenpass. -/
def Dokument.niedrigeresAlter : Dokument → Bool
  | .waffenbesitzkarte => true
  | .waffenpass => false

/-- § 47 Abs 4d: Darf ein Lehrling oder jemand in Ausbildung die Schusswaffe ohne Papier verwenden, auch unter 18?
    * @key p47/abs4d -/
def ausbildungFrei (anerkannteAusbildung dafuerNoetig unterAufsicht : Bool) : Bool := anerkannteAusbildung && dafuerNoetig && unterAufsicht

/-! ### Sätze -/

/-- Befund: Luftdruckgewehre unter 6 mm, Vorderlader mit einem Schuss und Waffen von vor 1871 sind minderwirksam. -/
theorem waffg_minderwirksam :
    (Bauart.druckluftOderCo2 450).minderwirksam 2020 = true ∧ (Bauart.druckluftOderCo2 599).minderwirksam 2020 = true ∧ (Bauart.druckluftOderCo2 600).minderwirksam 2020 = false ∧
    (Bauart.perkussion true).minderwirksam 2020 = true ∧ (Bauart.perkussion false).minderwirksam 2020 = false ∧ (Bauart.perkussion false).minderwirksam 1870 = true ∧ Bauart.gewoehnlich.minderwirksam 1870 = true ∧ Bauart.gewoehnlich.minderwirksam 1871 = false ∧
    Bauart.luntenRadOderSteinschloss.minderwirksam 2020 = true ∧ Bauart.zimmerstutzen.minderwirksam 1950 = true ∧ Bauart.prangerstutzen.minderwirksam 2020 = true ∧ Bauart.inVerordnung.minderwirksam 2020 = true := by
  decide

/-- Befund: Für ein Luftdruckgewehr unter 6 mm braucht man weder ein Papier noch eine Registrierung. Die Verbote, die Regeln zum Führen und nach dem Wortlaut auch die Wartefrist gelten trotzdem. -/
theorem waffg_minderwirksam_regeln :
    Regel.papierZumBesitz.giltFuerMinderwirksame = false ∧ Regel.registrierung.giltFuerMinderwirksame = false ∧ Regel.haendlerBeimVerkauf.giltFuerMinderwirksame = false ∧ Regel.meldungAbZwanzig.giltFuerMinderwirksame = false ∧
    Regel.verlustMelden.giltFuerMinderwirksame = false ∧ Regel.fundUndErbschaft.giltFuerMinderwirksame = false ∧ Regel.besitzverbote.giltFuerMinderwirksame = true ∧ Regel.regelnZumFuehren.giltFuerMinderwirksame = true ∧
    Regel.wartefrist.giltFuerMinderwirksame = true ∧ Regel.grenze.giltFuerMinderwirksame = true := by
  decide

/-- Befund: Ein Luftdruckgewehr darf man ab 18 ohne Papier haben, aber ohne Waffenpass oder Jagdkarte nicht führen. -/
theorem waffg_luftdruckgewehr :
    darfMinderwirksameHaben erwachsen = ja ∧ darfMinderwirksameHaben { erwachsen with alter := 17 } = nein ∧ darfMinderwirksameHaben { erwachsen with alter := 16, ausnahme := some .sport } = ja ∧ darfMinderwirksameHaben { erwachsen with waffenverbot := true } = nein ∧
    darfMinderwirksameFuehren erwachsen [] .sonst = nein ∧ darfMinderwirksameFuehren erwachsen [.waffenbesitzkarte true] .sonst = nein ∧ darfMinderwirksameFuehren erwachsen [.waffenpass false] .sonst = ja ∧ darfMinderwirksameFuehren erwachsen [.jagdkarte true] .sonst = ja ∧
    darfMinderwirksameFuehren erwachsen [] (.wegZurSchiessstaette false) = ja ∧ darfMinderwirksameFuehren erwachsen [] (.wegZurSchiessstaette true) = nein ∧ darfMinderwirksameFuehren erwachsen [] (.ausruecken true) = ja ∧
    darfMinderwirksameFuehren { erwachsen with waffenverbot := true } [.waffenpass true] .sonst = nein := by
  decide

/-- Befund: Auf der Bühne und beim Film gilt das Waffengesetz nicht, bei Schusswaffen aber nur, wenn sie keinen scharfen Schuss mehr abgeben können. -/
theorem waffg_buehne_und_post :
    (Zweck.szene false false).ausgenommen = true ∧ (Zweck.szene true true).ausgenommen = true ∧ (Zweck.szene true false).ausgenommen = false ∧ Zweck.oeffentlicheBefoerderung.ausgenommen = true ∧
    (Zweck.spedition true false false).ausgenommen = true ∧ (Zweck.spedition false false false).ausgenommen = false ∧ (Zweck.spedition true true false).ausgenommen = false ∧ (Zweck.spedition true true true).ausgenommen = true ∧ Zweck.sonst.ausgenommen = false := by
  decide

/-- Befund: Für die Dienstpistole gilt das Waffengesetz nicht, für die private Pistole eines Polizisten schon. -/
theorem waffg_dienstwaffe :
    (Dienst.dienstwaffe true).ausgenommen = true ∧ Dienst.privat.ausgenommen = false ∧ (Dienst.dienstwaffe false).ausgenommen = false ∧ Dienst.gebietskoerperschaft.ausgenommen = true ∧ Dienst.amtsgegenstand.ausgenommen = true ∧ Dienst.anderesGesetz.ausgenommen = true := by
  decide

/-- Eine Büchsenmacherin mit österreichischer Gewerbeberechtigung verwahrt Waffen für den Verkauf im Geschäft. -/
def imGeschaeft : ImGewerbe := { befugt := true, geschaeftsgegenstand := true, imBetrieb := true, vorgang := .besitzOderVerwahrung, auslaendisch := none }

/-- Befund: Waffenhändler und ihre Beschäftigten brauchen für Waffen im Geschäft kein Papier, auch nicht für die Fahrt zum Beschussamt. Für private Waffen, daheim und zum Führen schon. -/
theorem waffg_waffengewerbe :
    imGeschaeft.ausgenommen ⟨2027, 3, 1⟩ = true ∧ { imGeschaeft with geschaeftsgegenstand := false }.ausgenommen ⟨2027, 3, 1⟩ = false ∧ { imGeschaeft with imBetrieb := false }.ausgenommen ⟨2027, 3, 1⟩ = false ∧ { imGeschaeft with befugt := false }.ausgenommen ⟨2027, 3, 1⟩ = false ∧
    { imGeschaeft with vorgang := .erwerbOderEinfuhr, imBetrieb := false }.ausgenommen ⟨2027, 3, 1⟩ = true ∧ { imGeschaeft with vorgang := .befoerderung, imBetrieb := false }.ausgenommen ⟨2027, 3, 1⟩ = true ∧ { imGeschaeft with vorgang := .fuehren }.ausgenommen ⟨2027, 3, 1⟩ = false ∧ { imGeschaeft with vorgang := .ueberlassen }.ausgenommen ⟨2027, 3, 1⟩ = false ∧ { imGeschaeft with vorgang := .verbringen }.ausgenommen ⟨2027, 3, 1⟩ = false ∧
    { imGeschaeft with auslaendisch := some none }.ausgenommen ⟨2027, 3, 1⟩ = false ∧ { imGeschaeft with auslaendisch := some (some ⟨2027, 3, 1⟩) }.ausgenommen ⟨2027, 3, 1⟩ = true ∧ { imGeschaeft with auslaendisch := some (some ⟨2027, 2, 28⟩) }.ausgenommen ⟨2027, 3, 1⟩ = false ∧
    bestaetigungsdauerErlaubt ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧ bestaetigungsdauerErlaubt ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = false := by
  decide +kernel

/-- § 44a: Zu melden ist nur ein dringender Verdacht beim Kauf von Munition. -/
theorem waffg_verdaechtiger_kauf :
    verdaechtigMelden true ja = ja ∧ verdaechtigMelden true nein = nein ∧ verdaechtigMelden true offen = offen ∧ verdaechtigMelden false ja = nein := by
  decide

/-- Befund: Sportschützen bekommen die Waffenbesitzkarte für eine Pistole ab 21, bestimmte Soldaten ab 18, andere in der Regel ab 25. Beim Waffenpass hilft das nicht. -/
theorem waffg_b_mindestalter :
    besitzkarteBAb .allgemein = 25 ∧ besitzkarteBAb .sportschuetze = 21 ∧ besitzkarteBAb .militaer = 18 ∧ Dokument.waffenbesitzkarte.niedrigeresAlter = true ∧ Dokument.waffenpass.niedrigeresAlter = false := by
  decide

/-- Eine verlässliche Österreicherin von 25 mit gutem Gutachten, ohne Jagdkarte. -/
def bewerberin : Bewerber := { alter := 25, ewr := true, verlaesslich := true, gutachten := true, gefaehrdung := nein, gruppe := .allgemein, jagdkarte := false, fuerJagd := nein, fuerBeruf := nein }

/-- Befund: Die Waffenbesitzkarte für eine Pistole gibt es für Sportschützen ab 21, für bestimmte Soldaten ab 18 und mit der Jagdkarte ab 21, wenn man die Pistole für die Jagd braucht. Ohne nötiges Gutachten gibt es keine. -/
theorem waffg_bewerber :
    { bewerberin with alter := 25 }.karteB true = .anspruch ∧ bewerberin.karteB false = .versagt ∧ { bewerberin with alter := 24 }.karteB true = .versagt ∧ { bewerberin with gutachten := false }.karteB true = .versagt ∧ { bewerberin with verlaesslich := false }.karteB true = .versagt ∧ { bewerberin with ewr := false }.karteB true = .ermessen ∧ { bewerberin with gefaehrdung := offen }.karteB true = .offen ∧
    { bewerberin with alter := 21, gruppe := .sportschuetze }.karteB true = .anspruch ∧ { bewerberin with alter := 20, gruppe := .sportschuetze }.karteB true = .versagt ∧ { bewerberin with alter := 18, gruppe := .militaer }.karteB true = .anspruch ∧ { bewerberin with alter := 17, gruppe := .militaer }.karteB true = .versagt ∧
    { bewerberin with alter := 21, jagdkarte := true, fuerJagd := ja }.karteB true = .anspruch ∧ { bewerberin with alter := 20, jagdkarte := true, fuerJagd := ja }.karteB true = .versagt ∧ { bewerberin with alter := 22, jagdkarte := true }.karteB true = .versagt ∧ { bewerberin with alter := 22, jagdkarte := true, fuerJagd := offen }.karteB true = .offen ∧ { bewerberin with alter := 18, fuerBeruf := ja }.karteB true = .ermessen ∧
    { bewerberin with alter := 21 }.karteC true = .anspruch ∧ { bewerberin with alter := 20 }.karteC true = .versagt ∧ { bewerberin with alter := 21 }.karteC false = .versagt ∧ { bewerberin with alter := 18, gruppe := .sportschuetze }.karteC true = .anspruch ∧ { bewerberin with alter := 18, fuerBeruf := ja }.karteC true = .ermessen ∧ { bewerberin with gutachten := false }.karteC true = .versagt ∧ { bewerberin with verlaesslich := false }.karteC true = .versagt := by
  decide

/-- Befund: In der Lehre darf man mit Schusswaffen arbeiten, wenn es für die Ausbildung nötig ist und eine befugte Lehrperson dabei ist. -/
theorem waffg_lehre :
    ausbildungFrei true true true = true ∧ ausbildungFrei true true false = false ∧ ausbildungFrei true false true = false ∧ ausbildungFrei false true true = false := by
  decide

end AustrianLawLean.WaffG.AusnahmenVomWaffengesetz
