import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Integrationsgesetz: Wer bekommt Deutsch- und Wertekurse, wer ist zur Mitwirkung verpflichtet (§§ 3 bis 6, 16a, 16c Abs 2, 28 Abs 1 IntG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Integrationsgesetz (IntG, BGBl. I Nr. 68/2017,
Gesetzesnummer 20009891): § 3 (`NOR40244535`), § 4 (`NOR40244536`), § 5 (`NOR40244537`), § 6 (`NOR40214329`),
§ 16a (`NOR40244544`), § 16c (`NOR40214351`), § 27 (`NOR40214346`), § 28 (`NOR40214347`). Alle Zitate im RIS gelesen.
§ 16c und § 27 Abs 7 sind unten nur sinngemäß wiedergegeben.

**Zeitliche Grenze:** Das Modell rechnet die §§ 4, 5, 6 und 16a nur für Stichtage ab dem 11. Juni 2022 (Inkrafttreten der
geltenden Fassungen der §§ 4, 5 und 16a); früher ist das Ergebnis `offen` (`fassungGilt`). Die Integrationserklärung
(`erklaerungspflichtParagraph6`) hat keinen Stichtag.

Zitate:
* **§ 3 IntG:** „Dieses Bundesgesetz regelt in den Bereichen Sprachförderung und Orientierung die Integration folgender
  rechtmäßig in Österreich aufhältiger Personen, die nicht über die österreichische Staatsbürgerschaft verfügen:
  1. Asylberechtigte gemäß § 2 Abs. 1 Z 15 Asylgesetz 2005 (AsylG 2005), […] 2. subsidiär Schutzberechtigte gemäß § 2 Abs. 1
  Z 16 AsylG 2005, 3. Drittstaatsangehörige gemäß § 2 Abs. 1 Z 6 Niederlassungs- und Aufenthaltsgesetz (NAG), […] die
  rechtmäßig niedergelassen sind (§ 2 Abs. 2 NAG), 4. Drittstaatsangehörige, die aufgrund einer Verordnung gemäß § 62 Abs. 1
  AsylG 2005 über ein vorübergehendes Aufenthaltsrecht für Vertriebene verfügen.“
* **§ 4 Abs 1 IntG:** „Die Bundesministerin, die für die Angelegenheiten der Integration zuständig ist, hat für Personen
  nach § 3 Z 1, 2 und 4 ab dem vollendeten 15. Lebensjahr Deutschkurse, die – wenn erforderlich – die Alphabetisierung in
  lateinischer Schrift und das Erreichen eines Sprachniveaus zumindest von B1 nach dem Gemeinsamen Europäischen
  Referenzrahmen für Sprachen ermöglichen, zur Verfügung zu stellen.“
* **§ 5 Abs 1 und 1a IntG:** „(1) Die Bundesministerin, die für die Angelegenheiten der Integration zuständig ist, hat für
  Asylberechtigte und subsidiär Schutzberechtigte (§ 3 Z 1 und 2) ab dem vollendeten 15. Lebensjahr Werte- und
  Orientierungskurse zur Verfügung zu stellen. […] (1a) Werte- und Orientierungskurse gemäß Abs. 1 sind ungeachtet des § 28
  Abs. 1 auch Asylberechtigten und subsidiär Schutzberechtigten, die Leistungen im Rahmen des Sozialhilfe-Grundsatzgesetzes
  beziehen, die an die Bereitschaft zum Einsatz der eigenen Arbeitskraft geknüpft sind, zur Verfügung zu stellen.“
* **§ 6 Abs 1 Satz 1 IntG:** „Asyl- und subsidiär Schutzberechtigte (§ 3 Z 1 und 2) haben sich im Rahmen einer
  verpflichtenden Integrationserklärung zur Einhaltung der grundlegenden Werte der Rechts- und Gesellschaftsordnung zu
  verpflichten und unterliegen der Pflicht zur vollständigen Teilnahme, Mitwirkung und zum Abschluss der angebotenen und
  zumutbaren Kursmaßnahmen gemäß den §§ 4 und 5.“
* **§ 16a Abs 1 IntG:** „Die Bundesministerin, die für die Angelegenheiten der Integration zuständig ist, hat für
  Drittstaatsangehörige (§ 3 Z 3), die Leistungen im Rahmen des Sozialhilfe-Grundsatzgesetzes beziehen, die an die Bereitschaft
  der eigenen Arbeitskraft geknüpft sind, Werte- und Orientierungskurse zur Verfügung zu stellen.“
* **§ 28 Abs 1 IntG:** „Auf Personen, denen der Status des Asylberechtigten gemäß § 3 AsylG 2005 oder subsidiär
  Schutzberechtigten gemäß § 8 AsylG 2005 vor dem 1. Jänner 2015 zuerkannt wurde, sind die §§ 4, 5 und 6 dieses Bundesgesetzes
  nicht anzuwenden.“
* **§ 16c Abs 1 und 2 IntG** (sinngemäß): Abs 1 nennt Asylberechtigte, subsidiär Schutzberechtigte und Drittstaatsangehörige
  (§ 3 Z 1 bis 3), die Sozialhilfe für Lebensunterhalt und Wohnbedarf in Anspruch nehmen; auf sie ist § 28 Abs 1 nach Abs 2 nicht
  anzuwenden. In Kraft seit 1. Juni 2019 (§ 27 Abs 7); das Modell gilt für spätere Stichtage und prüft das Datum nicht (Annahme).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 beim VwGH (`ris.py judikatur "IntG §4"`, `"IntG §5"`, `"IntG §6"` mit `--text`, dazu `"IntG §9"` und `"IntG §10"`; alle Rechtssätze im RIS
gelesen). Die Abfragen zu §§ 4, 5 und 6 liefern dieselben zwei Rechtssätze (Stammrechtssatz **VwGH Ra 2022/10/0012**, 24. 1. 2023,
und gleichlautend **Ra 2025/10/0147**, 18. 3. 2026, `ECLI:AT:VWGH:2026:RA2025100147.L01`); sie betreffen § 16c Abs 1 IntG:

* `ECLI:AT:VWGH:2023:RA2022100012.L01`: »§ 16c Abs. 1 IntG 2017 führt hinsichtlich der dort genannten Personengruppen während des aufrechten Bezugs von Leistungen der Sozialhilfe, die an die Bereitschaft zum Einsatz der eigenen Arbeitskraft geknüpft sind, eine Pflicht ‚zur vollständigen Teilnahme, zur gehörigen Mitwirkung und zum Abschluss eines Werte- und Orientierungskurses gemäß § 5 bzw. § 16a‘ IntG 2017 an, ohne - wie etwa § 6 Abs. 1 IntG 2017 - auf eine gleichlautende Verpflichtung in Ansehung der in § 4 IntG 2017 geregelten Deutschkurse Bezug zu nehmen.«
* `ECLI:AT:VWGH:2023:RA2022100012.L01`: »Eine Frist zur Absolvierung dieser Prüfung sieht diese Bestimmung nicht vor.«

Die Pflichten nach § 16c Abs 1 enthält das Modell nicht (siehe ‚Nicht modelliert‘), wohl aber Abs 2 (`anwendbar4bis6`); der Rechtssatz stützt hier nur die Abgrenzung, dass § 6 Abs 1 die Teilnahmepflicht auch für die Deutschkurse nach § 4
anordnet (`mitwirkungspflichtParagraph6`). Zu §§ 3 und 28 IntG wurde nicht eigens abgefragt (Stand der Suche: § 28 offen). Zu §§ 9 und 10 siehe `IntG.Vereinbarung`.

## Befunde

* **Drei Gruppen, drei verschiedene Angebote:** Für Vertriebene (§ 3 Z 4) nennt § 4 Deutschkurse, nicht aber § 5 die Werte- und
  Orientierungskurse oder § 6 eine Pflicht (`vertriebene_nur_deutschkurs`). Niedergelassene Drittstaatsangehörige (§ 3 Z 3) nennt § 4 nicht,
  ihre Kurse stehen in der Integrationsvereinbarung (§§ 7 ff.); Werte- und Orientierungskurse sieht § 16a für sie nur beim Bezug von
  Sozialhilfe mit Arbeitsbereitschaft vor (`drittstaat_wertekurs_nur_mit_sozialhilfe`). Ein `nein` heißt überall nur: nach der genannten
  Bestimmung nicht; ob Kurse sonst angeboten werden, sagt sie nicht.
* **Alter 15:** Im Beispiel am Tag vor dem 15. Geburtstag noch nicht, am Geburtstag ja (`alter_grenze_beidseitig`, Lesart zur Vollendung);
  mit späterem Stichtag geht es nicht verloren (`alter_bleibt`).
* **Nur die geltende Fassung:** Für Stichtage vor dem 11. Juni 2022 ist das Ergebnis `offen` (`vor_fassung_offen`).
* **Altfälle:** Wer vor dem 1. Jänner 2015 Asyl oder subsidiären Schutz bekam und keine Sozialhilfe bezieht, fällt nach
  § 28 Abs 1 nicht unter §§ 4 bis 6 (`altfall_ohne_deutschkurs_und_pflicht`). Beim Bezug von Sozialhilfe ist § 28 Abs 1
  nach § 16c Abs 2 nicht anzuwenden (`altfall_mit_sozialhilfe`).
* **Ohne Statusdatum offen:** Fehlt bei einer Person der Gruppen 1 und 2 das Datum der Zuerkennung, ist die Anwendbarkeit der
  §§ 4 bis 6 offen, nicht „ja“ (`ohne_statusdatum_offen`); ein feststehendes „nein“ (zu jung, falsche Gruppe) schlägt das Offene
  (`zu_jung_trotz_offen_nein`).
* **Die Mitwirkungspflicht hängt an der Zumutbarkeit, die Erklärung nicht:** Die Pflicht zur Teilnahme gilt nur für „zumutbare“
  Kursmaßnahmen (Wertung des Aufrufers); auch bei Unzumutbarkeit bleibt die Integrationserklärung abzugeben
  (`mitwirkung_zumutbarkeit_offen`, `mitwirkung_setzt_erklaerung_voraus`; dass die Erklärung nicht von der
  Zumutbarkeit abhängt, zeigt schon die Signatur von `erklaerungspflichtParagraph6`).

## Spannungen

Keine eigene festgestellt (nur Wortlaut ohne Rechtssatz).

## Nicht modelliert

* Die Kurse selbst (Inhalt, Curricula, Alphabetisierung, Sprachniveaus, § 4 Abs 2, § 5 Abs 3 und 4, § 16 Abs 3 und 6), die
  Kostenfreiheit und die Abwicklung durch den Österreichischen Integrationsfonds.
* § 28 Abs 7: Für Personen mit Mindestsicherung oder Grundversorgung werden Deutschkurse nach § 4 Abs 1 nur bis zum Niveau A1 zur Verfügung
  gestellt; das Modell beantwortet nur, ob Deutschkurse zur Verfügung zu stellen sind, nicht bis zu welchem Niveau.
* Ob aus der Pflicht der Bundesministerin, Kurse „zur Verfügung zu stellen“, ein Anspruch der Person folgt.
* § 16c Abs 1 IntG (Pflichten der Personen nach § 3 Z 1 bis 3 bei Bezug von Sozialhilfe mit Arbeitsbereitschaft, B1-Integrationsprüfung; VwGH Ra 2022/10/0012, Ra 2025/10/0147).
* Die Anrechnung der Kurse als Maßnahme nach § 12 Abs 5 AlVG (§ 4 Abs 3, § 5 Abs 2, § 16a Abs 2) und die Sanktion bei
  Arbeitslosenversicherungsleistungen (§ 6 Abs 2 mit § 10 AlVG).
* Ob jemand „Asylberechtigter“, „subsidiär Schutzberechtigte“, „rechtmäßig niedergelassen“ oder Vertriebener im Sinn des
  § 3 ist (Tatsache, vom Aufrufer als `Gruppe` eingegeben); Gleichwertigkeit landesrechtlicher Integrationserklärungen
  (§ 6 Abs 1 Satz 3 und 4); Unterzeichnung beim Integrationszentrum.
* Zeitpunkt, wann jemand Asylberechtigter oder subsidiär Schutzberechtigter wurde, wird nicht aus dem AsylG berechnet,
  sondern als `statusZuerkannt` eingegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 6, 16a, 16c Abs 2, 28 Abs 1 Integrationsgesetz | `vertriebene_nur_deutschkurs`, `drittstaat_wertekurs_nur_mit_sozialhilfe`, `alter_grenze_beidseitig`, `alter_bleibt`, `altfall_ohne_deutschkurs_und_pflicht`, `altfall_mit_sozialhilfe`, `ohne_statusdatum_offen`, `mitwirkung_setzt_erklaerung_voraus`

namespace AustrianLawLean.IntG.Zielgruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)

/-- Die Personengruppen des § 3 Z 1 bis 4 IntG (rechtmäßig aufhältige Personen ohne österreichische Staatsbürgerschaft). -/
inductive Gruppe where
  /-- § 3 Z 1: Asylberechtigte. -/
  | asylberechtigt
  /-- § 3 Z 2: subsidiär Schutzberechtigte. -/
  | subsidiaerSchutzberechtigt
  /-- § 3 Z 3: rechtmäßig niedergelassene Drittstaatsangehörige. -/
  | niedergelassenerDrittstaatsangehoeriger
  /-- § 3 Z 4: Vertriebene mit Aufenthaltsrecht nach einer Verordnung gemäß § 62 Abs 1 AsylG 2005. -/
  | vertriebener
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Deutschkurse gibt es für „Personen nach § 3 Z 1, 2 und 4“, also nicht für die niedergelassenen
    Drittstaatsangehörigen (Z 3). -/
def Gruppe.deutschkursNachParagraph4 : Gruppe → Bool
  | .niedergelassenerDrittstaatsangehoeriger => false
  | _ => true

/-- § 5 Abs 1 und § 6 Abs 1: Werte- und Orientierungskurse nach § 5 und die Mitwirkungspflicht gibt es nur für
    „Asylberechtigte und subsidiär Schutzberechtigte (§ 3 Z 1 und 2)“. -/
def Gruppe.asylOderSubsidiaer : Gruppe → Bool
  | .asylberechtigt => true
  | .subsidiaerSchutzberechtigt => true
  | _ => false

/-- Die Mindestaltersgrenze der §§ 4 und 5: „ab dem vollendeten 15. Lebensjahr“. -/
def kursAlterJahre : Nat := 15

/-- § 4 Abs 1, § 5 Abs 1: Hat die Person am `stichtag` das 15. Lebensjahr vollendet? Lesart: nach der
    zivilrechtlichen Regel (§ 902 Abs 2, § 903 ABGB), also mit Beginn des 15. Geburtstags (`Datum.vollendetAmAnfang`). -/
def kursAlter (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag kursAlterJahre

/-- Gilt am `stichtag` die Fassung, die das Modell rechnet? Die §§ 4, 5 und 16a gelten in dieser Fassung seit dem
    11. Juni 2022; für frühere Stichtage sagt das Modell `offen`. -/
def fassungGilt (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2022, 6, 11⟩

/-- § 28 Abs 1: Ist der Status vor dem 1. Jänner 2015 zuerkannt worden? -/
def statusVor2015 (zuerkannt : Datum) : Bool :=
  Datum.lt zuerkannt ⟨2015, 1, 1⟩

/-- Eine Person im Anwendungsbereich des Gesetzes (Tatsachen). -/
structure Person where
  /-- Die Gruppe nach § 3. -/
  gruppe : Gruppe
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Zuerkennung des Status als Asylberechtigter oder subsidiär Schutzberechtigter (§ 28 Abs 1);
      `none`, wenn nicht bekannt oder nicht einschlägig. -/
  statusZuerkannt : Option Datum
  /-- Bezieht Leistungen nach dem Sozialhilfe-Grundsatzgesetz, die an die Bereitschaft zum Einsatz der eigenen
      Arbeitskraft geknüpft sind (§ 5 Abs 1a, § 16a Abs 1). -/
  sozialhilfeMitArbeitsbereitschaft : Bool
  /-- Bezieht Leistungen der Sozialhilfe zur Unterstützung des allgemeinen Lebensunterhalts und zur Befriedigung des
      Wohnbedarfs, mit oder ohne Knüpfung an die Arbeitsbereitschaft (§ 16c Abs 1). -/
  sozialhilfe : Bool

/-- § 16c Abs 1: Gehört die Person zu den Beziehern von Sozialhilfe? Ein Bezug mit Arbeitsbereitschaft ist auch ein Bezug. -/
def Person.beziehtSozialhilfe (p : Person) : Bool := p.sozialhilfe || p.sozialhilfeMitArbeitsbereitschaft

/-- § 28 Abs 1: Sind die §§ 4, 5 und 6 auf die Person anwendbar? Für Asylberechtigte und subsidiär Schutzberechtigte
    hängt das vom Tag der Zuerkennung ab (vor dem 1. 1. 2015: nein); ist er nicht bekannt, bleibt es `offen`. Für die
    anderen Gruppen nimmt § 28 Abs 1 nichts aus (`ja`). Auf Bezieher von Sozialhilfe ist § 28 Abs 1 nach § 16c Abs 2
    nicht anzuwenden (`ja`). Die Fassungsgeschichte vor § 16c ist nicht modelliert. -/
def anwendbar4bis6 (p : Person) : Wertung :=
  if p.gruppe.asylOderSubsidiaer && !p.beziehtSozialhilfe then
    match p.statusZuerkannt with
    | some d => ofBool (!statusVor2015 d)
    | none => .offen
  else .ja

/-- § 4 Abs 1: Ist der Person am `stichtag` nach § 4 Abs 1 ein Deutschkurs zur Verfügung zu stellen? Gruppe (Z 1, 2, 4), Alter und
    Anwendbarkeit (§ 28 Abs 1) müssen zusammentreffen; ein feststehendes „nein“ schlägt ein offenes Datum. -/
def deutschkursParagraph4 (p : Person) (stichtag : Datum) : Wertung :=
  if fassungGilt stichtag then
    und (ofBool (p.gruppe.deutschkursNachParagraph4 && kursAlter p.geburt stichtag)) (anwendbar4bis6 p)
  else .offen

/-- § 5 Abs 1 und 1a: Ist der Person am `stichtag` nach § 5 oder § 16a ein Werte- und Orientierungskurs zur Verfügung zu stellen? Für Z 1 und 2
    ab 15 Jahren, wenn § 28 Abs 1 nicht ausnimmt (Abs 1) oder wenn sie Sozialhilfe mit Arbeitsbereitschaft bezieht
    (Abs 1a, „ungeachtet des § 28 Abs. 1“). Für Z 3 gilt § 16a Abs 1 (nur mit Sozialhilfe, der Wortlaut nennt
    kein Mindestalter), für Z 4 gibt es keine solche Regel. -/
def wertekursParagraph5und16a (p : Person) (stichtag : Datum) : Wertung :=
  if fassungGilt stichtag then
    match p.gruppe with
    | .niedergelassenerDrittstaatsangehoeriger => ofBool p.sozialhilfeMitArbeitsbereitschaft
    | .vertriebener => .nein
    | _ =>
      und (ofBool (kursAlter p.geburt stichtag))
        (oder (anwendbar4bis6 p) (ofBool p.sozialhilfeMitArbeitsbereitschaft))
  else .offen

/-- § 6 Abs 1 Satz 1 (zweiter Teil): Ist die Person zur vollständigen Teilnahme, Mitwirkung und zum Abschluss der
    Kursmaßnahmen verpflichtet? Gilt nur für Z 1 und 2, nur wenn § 28 Abs 1 nicht ausnimmt und nur für „angebotenen und
    zumutbaren“ Kursmaßnahmen: Die Zumutbarkeit ist eine Wertung des Aufrufers (`zumutbar`). Angeboten werden die Kurse der
    §§ 4 und 5 erst ab 15 (`kursAlter` am `stichtag`); dass ein Kurs tatsächlich angeboten wird, ist Annahme. -/
def mitwirkungspflichtParagraph6 (p : Person) (stichtag : Datum) (zumutbar : Wertung) : Wertung :=
  if fassungGilt stichtag then
    und (ofBool (p.gruppe.asylOderSubsidiaer && kursAlter p.geburt stichtag)) (und (anwendbar4bis6 p) zumutbar)
  else .offen

/-- § 6 Abs 1 Satz 1 (erster Teil): Muss die Person die verpflichtende Integrationserklärung abgeben? Gilt für Z 1 und
    2, wenn § 28 Abs 1 nicht ausnimmt; die Zumutbarkeit der Kurse spielt hier keine Rolle. -/
def erklaerungspflichtParagraph6 (p : Person) : Wertung :=
  und (ofBool p.gruppe.asylOderSubsidiaer) (anwendbar4bis6 p)

/-! ## Sätze -/

/-- Beispielperson: Asylberechtigte, geboren am 1. 6. 1990, Status zuerkannt am 10. 3. 2016, ohne Sozialhilfe. -/
def beispielAsyl : Person :=
  { gruppe := .asylberechtigt, geburt := ⟨1990, 6, 1⟩, statusZuerkannt := some ⟨2016, 3, 10⟩,
    sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false }

/-- Beispielperson: Vertriebener, geboren am 1. 6. 1990. -/
def beispielVertriebener : Person :=
  { gruppe := .vertriebener, geburt := ⟨1990, 6, 1⟩, statusZuerkannt := none,
    sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false }

/-- Beispielperson: niedergelassener Drittstaatsangehöriger, geboren am 1. 6. 1990, mit Sozialhilfe und Arbeitsbereitschaft. -/
def beispielDrittstaat : Person :=
  { gruppe := .niedergelassenerDrittstaatsangehoeriger, geburt := ⟨1990, 6, 1⟩, statusZuerkannt := none,
    sozialhilfeMitArbeitsbereitschaft := true, sozialhilfe := true }

/-- Beispielperson: Asylberechtigter mit Status vom 31. 12. 2014 (Altfall), geboren am 1. 6. 1990. -/
def beispielAltfall : Person :=
  { gruppe := .asylberechtigt, geburt := ⟨1990, 6, 1⟩, statusZuerkannt := some ⟨2014, 12, 31⟩,
    sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false }

/-- Beispielperson: subsidiär Schutzberechtigte, geboren am 1. 6. 1990, Status zuerkannt am 10. 3. 2016. -/
def beispielSubsidiaer : Person :=
  { beispielAsyl with gruppe := .subsidiaerSchutzberechtigt }

/-- **Satz (Vertriebene, § 4, § 5, § 6):** Für jede Person der Gruppe Vertriebene ergibt sich weder ein Werte- und
    Orientierungskurs nach § 5 noch eine Mitwirkungs- oder Erklärungspflicht, einerlei, wie die übrigen Tatsachen liegen;
    der Deutschkurs (§ 4 Abs 1) steht ihr ab 15 zu. -/
theorem vertriebene_nur_deutschkurs (p : Person) (h : p.gruppe = .vertriebener) (st : Datum) (hf : fassungGilt st = true)
    (z : Wertung) :
    wertekursParagraph5und16a p st = .nein ∧ mitwirkungspflichtParagraph6 p st z = .nein ∧ erklaerungspflichtParagraph6 p = .nein ∧
      (kursAlter p.geburt st = true → deutschkursParagraph4 p st = .ja) := by
  obtain ⟨g, gb, sz, sh, sb⟩ := p
  simp only at h
  subst h
  refine ⟨by simp [wertekursParagraph5und16a, hf], by simp [mitwirkungspflichtParagraph6, hf, Gruppe.asylOderSubsidiaer, ofBool, und],
    rfl, fun hk => ?_⟩
  simp [deutschkursParagraph4, hf, Gruppe.deutschkursNachParagraph4, hk, anwendbar4bis6, Gruppe.asylOderSubsidiaer, ofBool, und]

/-- **Satz (Drittstaatsangehörige, § 4 und § 16a):** Für niedergelassene Drittstaatsangehörige ergibt sich kein
    Deutschkurs nach § 4 und keine Pflicht nach § 6 (weder Mitwirkung noch Erklärung); den Werte- und Orientierungskurs (§ 16a Abs 1) gibt es genau dann,
    wenn sie Sozialhilfe mit Arbeitsbereitschaft beziehen. -/
theorem drittstaat_wertekurs_nur_mit_sozialhilfe (p : Person) (h : p.gruppe = .niedergelassenerDrittstaatsangehoeriger)
    (st : Datum) (hf : fassungGilt st = true) (z : Wertung) :
    deutschkursParagraph4 p st = .nein ∧ mitwirkungspflichtParagraph6 p st z = .nein ∧ erklaerungspflichtParagraph6 p = .nein ∧
      (wertekursParagraph5und16a p st = .ja ↔ p.sozialhilfeMitArbeitsbereitschaft = true) := by
  obtain ⟨g, gb, sz, sh, sb⟩ := p
  simp only at h
  subst h
  refine ⟨?_, by simp [mitwirkungspflichtParagraph6, hf, Gruppe.asylOderSubsidiaer, ofBool, und], rfl, ?_⟩
  · simp [deutschkursParagraph4, hf, Gruppe.deutschkursNachParagraph4, ofBool, und]
  · cases sh <;> simp [wertekursParagraph5und16a, hf, ofBool]

/-- Hilfssatz: Die kalendarische Ordnung `Datum.le` ist transitiv. -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) :
    Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- **Satz (Alter bleibt, §§ 4, 5):** Wer das 15. Lebensjahr an einem Stichtag vollendet hat, hat es an jedem späteren
    Stichtag auch. Die Altersvoraussetzung geht durch Zeitablauf nicht verloren. -/
theorem alter_bleibt (geb s1 s2 : Datum) (h : Datum.le s1 s2 = true) (h1 : kursAlter geb s1 = true) :
    kursAlter geb s2 = true := by
  unfold kursAlter Datum.vollendetAmAnfang at *
  exact le_trans' _ _ _ h1 h

/-- **Satz (Alter 15 beidseitig, § 4 Abs 1):** Ein Asylberechtigter, geboren am 1. 6. 2011, Status zuerkannt 2016: am
    31. 5. 2026, einen Tag vor dem 15. Geburtstag, noch nicht; am 1. 6. 2026 ja. -/
theorem alter_grenze_beidseitig :
    kursAlter ⟨2011, 6, 1⟩ ⟨2026, 5, 31⟩ = false ∧ kursAlter ⟨2011, 6, 1⟩ ⟨2026, 6, 1⟩ = true ∧
    deutschkursParagraph4 { beispielAsyl with geburt := ⟨2011, 6, 1⟩ } ⟨2026, 5, 31⟩ = .nein ∧
    deutschkursParagraph4 { beispielAsyl with geburt := ⟨2011, 6, 1⟩ } ⟨2026, 6, 1⟩ = .ja := by
  decide

/-- **Satz (Stichtage vor der gerechneten Fassung):** Vor dem 11. Juni 2022 sagt das Modell zum Deutschkurs `offen`,
    nie `ja`; am 11. Juni 2022 rechnet es. -/
theorem vor_fassung_offen :
    deutschkursParagraph4 beispielAsyl ⟨2022, 6, 10⟩ = .offen ∧ deutschkursParagraph4 beispielAsyl ⟨2022, 6, 11⟩ = .ja := by
  decide

/-- **Satz (Altfälle, § 28 Abs 1):** Beispielperson mit Status vom 31. 12. 2014, die keine Sozialhilfe bezieht: kein
    Deutschkurs, kein Werte- und Orientierungskurs, keine Mitwirkungspflicht und keine Erklärung (mit Sozialhilfe:
    `altfall_mit_sozialhilfe`). Mit Status vom 1. 1. 2015 (erster Tag der Anwendbarkeit) gelten Deutschkurs, Wertekurs, Mitwirkungspflicht (bei zumutbaren Kursen) und Erklärungspflicht. -/
theorem altfall_ohne_deutschkurs_und_pflicht :
    deutschkursParagraph4 beispielAltfall ⟨2026, 12, 13⟩ = .nein ∧ mitwirkungspflichtParagraph6 beispielAltfall ⟨2026, 12, 13⟩ .ja = .nein ∧
    erklaerungspflichtParagraph6 beispielAltfall = .nein ∧ wertekursParagraph5und16a beispielAltfall ⟨2026, 12, 13⟩ = .nein ∧
    deutschkursParagraph4 { beispielAltfall with statusZuerkannt := some ⟨2015, 1, 1⟩ } ⟨2026, 12, 13⟩ = .ja ∧
    wertekursParagraph5und16a { beispielAltfall with statusZuerkannt := some ⟨2015, 1, 1⟩ } ⟨2026, 12, 13⟩ = .ja ∧
    mitwirkungspflichtParagraph6 { beispielAltfall with statusZuerkannt := some ⟨2015, 1, 1⟩ } ⟨2026, 12, 13⟩ .ja = .ja ∧
    erklaerungspflichtParagraph6 { beispielAltfall with statusZuerkannt := some ⟨2015, 1, 1⟩ } = .ja := by
  decide

/-- **Satz (Altfall mit Sozialhilfe, § 16c Abs 2, § 5 Abs 1a):** Bezieht derselbe Altfall Sozialhilfe, ist § 28 Abs 1 auf
    ihn nicht anzuwenden: Deutschkurs, Wertekurs, Mitwirkungspflicht (bei zumutbaren Kursen) und Erklärungspflicht sind `ja`,
    auch wenn die Sozialhilfe nicht an die Arbeitsbereitschaft geknüpft ist. -/
theorem altfall_mit_sozialhilfe :
    wertekursParagraph5und16a { beispielAltfall with sozialhilfe := true } ⟨2026, 12, 13⟩ = .ja ∧
    deutschkursParagraph4 { beispielAltfall with sozialhilfe := true } ⟨2026, 12, 13⟩ = .ja ∧
    mitwirkungspflichtParagraph6 { beispielAltfall with sozialhilfe := true } ⟨2026, 12, 13⟩ .ja = .ja ∧
    erklaerungspflichtParagraph6 { beispielAltfall with sozialhilfe := true } = .ja := by
  decide

/-- **Satz (Statusdatum unbekannt):** Für Asylberechtigte ohne bekanntes Datum der Zuerkennung ist die Anwendbarkeit der
    §§ 4 bis 6 offen; Deutschkurs, Wertekurs und Erklärungspflicht sind dann (bei Alter 15) offen, nie `ja`. -/
theorem ohne_statusdatum_offen :
    anwendbar4bis6 { beispielAsyl with statusZuerkannt := none } = .offen ∧
    deutschkursParagraph4 { beispielAsyl with statusZuerkannt := none } ⟨2026, 12, 13⟩ = .offen ∧
    wertekursParagraph5und16a { beispielAsyl with statusZuerkannt := none } ⟨2026, 12, 13⟩ = .offen ∧
    erklaerungspflichtParagraph6 { beispielAsyl with statusZuerkannt := none } = .offen := by
  decide

/-- **Satz (feststehend schlägt offen):** Ist die Person noch keine 15 (feststehendes „nein“), ist der Deutschkurs `nein`,
    auch wenn das Statusdatum fehlt. -/
theorem zu_jung_trotz_offen_nein :
    deutschkursParagraph4 { beispielAsyl with statusZuerkannt := none, geburt := ⟨2011, 6, 1⟩ } ⟨2026, 5, 31⟩ = .nein := by
  decide

/-- **Satz (Pflicht nur mit Erklärung):** Wer zur Mitwirkung verpflichtet ist (`ja`), muss auch die Integrationserklärung
    abgeben (`ja`), für jede Person und jede Wertung der Zumutbarkeit. -/
theorem mitwirkung_setzt_erklaerung_voraus (p : Person) (st : Datum) (z : Wertung) (h : mitwirkungspflichtParagraph6 p st z = .ja) :
    erklaerungspflichtParagraph6 p = .ja := by
  unfold mitwirkungspflichtParagraph6 erklaerungspflichtParagraph6 at *
  split at h
  case isFalse => simp at h
  cases a : p.gruppe.asylOderSubsidiaer <;> cases c : kursAlter p.geburt st <;> cases b : anwendbar4bis6 p <;> cases z <;>
    simp_all [und, ofBool]

/-- **Satz (Zumutbarkeit, § 6 Abs 1):** Für Asylberechtigte und subsidiär Schutzberechtigte ab 15, auf die § 28 Abs 1 nichts
    ausnimmt, hängt die Mitwirkungspflicht allein an der Zumutbarkeit der Kurse: zumutbar `ja`, unzumutbar `nein`; ist die
    Zumutbarkeit nicht entschieden, ist die Pflicht `offen`, nie `ja` und nie `nein`. -/
theorem mitwirkung_zumutbarkeit_offen (p : Person) (st : Datum) (hf : fassungGilt st = true)
    (h : p.gruppe.asylOderSubsidiaer = true) (halt : kursAlter p.geburt st = true) (hanw : anwendbar4bis6 p = .ja) :
    mitwirkungspflichtParagraph6 p st .offen = .offen ∧ mitwirkungspflichtParagraph6 p st .nein = .nein ∧ mitwirkungspflichtParagraph6 p st .ja = .ja := by
  unfold mitwirkungspflichtParagraph6
  simp [hf, h, halt, hanw, ofBool, und]

/-- **Nicht-Leerheit:** Jede Gruppe hat in den Beispielen einen Anspruch, nämlich Deutschkurs (Asylberechtigte, Vertriebener),
    Wertekurs (Asylberechtigte, Drittstaatsangehöriger mit Sozialhilfe), Mitwirkungspflicht (Asylberechtigte). -/
theorem beispiele_je_gruppe :
    deutschkursParagraph4 beispielAsyl ⟨2026, 12, 13⟩ = .ja ∧ deutschkursParagraph4 beispielVertriebener ⟨2026, 12, 13⟩ = .ja ∧
    wertekursParagraph5und16a beispielAsyl ⟨2026, 12, 13⟩ = .ja ∧ wertekursParagraph5und16a beispielDrittstaat ⟨2026, 12, 13⟩ = .ja ∧
    wertekursParagraph5und16a beispielVertriebener ⟨2026, 12, 13⟩ = .nein ∧
    mitwirkungspflichtParagraph6 beispielAsyl ⟨2026, 12, 13⟩ .ja = .ja ∧ erklaerungspflichtParagraph6 beispielAsyl = .ja ∧
    deutschkursParagraph4 beispielSubsidiaer ⟨2026, 12, 13⟩ = .ja ∧ wertekursParagraph5und16a beispielSubsidiaer ⟨2026, 12, 13⟩ = .ja ∧
    mitwirkungspflichtParagraph6 beispielSubsidiaer ⟨2026, 12, 13⟩ .ja = .ja := by
  decide

end AustrianLawLean.IntG.Zielgruppen
