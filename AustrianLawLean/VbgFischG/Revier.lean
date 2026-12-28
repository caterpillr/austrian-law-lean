import AustrianLawLean.ABGB.GesbRAufloesung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Fischereigesetz: Reviere, Pacht, Verwalter, Hochgebirgsseen und Beitrag

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 6 (`LVB40007502`), § 8 (`LVB40007503`), § 9 (`LVB40007504`),
§ 10 (`LVB40007505`), § 18 (`LVB40007512`), § 25 (`LVB40007526`), § 26 (`LVB40021288`), § 31 (`LVB40021292`); 
Gesetzesnummer `20000571`, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 6 Abs 1 bis 3:** „Ein Eigenrevier ist festzulegen, wenn Fischgewässer, in denen das Fischereirecht einer oder mehreren Personen
  ungeteilt zusteht, die Voraussetzungen des § 5 Abs. 2 erfüllen.“ Sonst: „sind Gemeinschaftsreviere zu bilden.“ Erfüllt das Gewässer
  die Voraussetzungen nicht, ist es „nach fischereiwirtschaftlicher Zweckmäßigkeit einem benachbarten Fischereirevier zuzuweisen.“
* **§ 8 Abs 3:** „Das Fischereirevier darf nur als Ganzes verpachtet werden. Die Pachtdauer hat zehn Jahre zu betragen. Pachtverträge
  bedürfen der Schriftform.“
* **§ 8 Abs 4:** „Der Fischereiberechtigte ist verpflichtet, den Pachtvertrag mindestens einen Monat vor Beginn der Pachtzeit der
  Behörde vorzulegen. Der Pachtvertrag wird mit dem vereinbarten Zeitpunkt rechtswirksam, wenn ihn die Behörde nicht innerhalb eines
  Monats beanstandet oder die Gründe für die Beanstandung innerhalb einer angemessen festzusetzenden Frist behoben werden.“
* **§ 9 Abs 1:** „Der Bewirtschafter des Fischereireviers hat für das Fischereirevier einen Fischereiverwalter zu bestellen. Dies gilt
  nicht für a) selbst bewirtschaftete Eigenreviere, in welchen das Fischereirecht nur einer Person, die pachtfähig (§ 8 Abs. 2) ist,
  zukommt, und b) für verpachtete Fischereireviere, die nur an eine natürliche oder eine juristische Person verpachtet worden sind.“
* **§ 10 Abs 1 und 2:** „Das Pachtverhältnis erlischt, wenn a) der Pächter stirbt, b) der Pächter die Pachtfähigkeit (§ 8 Abs. 2)
  verliert oder c) der Pachtvertrag einvernehmlich oder aus einem wichtigen Grund aufgelöst wird.“ „Scheidet ein Mitpächter aus dem
  Pachtverhältnis aus, so treten die übrigen Mitpächter in seine Rechte und Pflichten ein.“
* **§ 18 Abs 1:** „Hochgebirgsseen sind stehende Gewässer mit einer Wasserfläche von mehr als 200 m² oberhalb einer Seehöhe von
  1800 m.“
* **§ 25 Abs 3:** „Ergibt die Berechnung des Beitrages nach Abs. 1 oder 2 einen Betrag von weniger als 50 Euro, so beträgt der
  Beitrag 50 Euro.“
* **§ 26:** „Der Beitragsschuldner hat jährlich bis spätestens 15. Juni den Beitrag zu bemessen und an die Landesregierung zu
  entrichten.“

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2001 in Kraft (§ 32 Abs 1). Nach § 31 Abs 5 blieben die damals laufenden Pachtverträge unberührt; für
„die Neuverpachtung, für die Verlängerung, die Änderung, die Ergänzung, die Auflösung und das Erlöschen von Pachtverträgen“ gilt das
Gesetz. § 25 gilt in der gelesenen Fassung seit 1. Jänner 2014, § 26 seit 1. Jänner 2017. Für frühere Tage antworten die Funktionen
mit `none`.

## Lesarten

* **Pachtdauer:** „zehn Jahre“ ist als 120 Monate gelesen; kürzer und länger sind gleichermaßen nicht entsprechend.
* **Juristische Person:** „deren vertretungsbefugte Organe“ den Ausweis besitzen und geeignet sind, ist als **alle** Organe gelesen;
  ohne Organ ist die Frage offen.
* **Vorlage einen Monat vor Beginn:** Der letzte Tag ist der Beginn minus ein Monat (`GesbR.minusMonate`, Klemmregel) oder, vom
  Ablauf des Vortags gerechnet, der Tag davor; dazwischen ist es offen. Fällt ein so gerechneter Tag auf einen nach § 33 Abs 2 AVG
  freien Tag, reicht die offene Spanne bis zum vorangehenden Werktag (`Fristfunktion.rueckwaertsBehoerde`).
* **COVID-19:** Die Fristenunterbrechung des Jahres 2020 ist nicht gerechnet. Berührt eine Frist die Zeit vom 22. März bis
  30. April 2020, antworten die Fristfunktionen mit `none` (bei rückwärts gerechneten Fristen: wenn ihr letzter Tag darin liegt).
* **Beanstandung innerhalb eines Monats:** Die Frist der Behörde beginnt mit der Vorlage und endet nach § 32 Abs 2, § 33 Abs 2 AVG.
  Solange sie läuft (am Stichtag), ist offen, ob der Vertrag wirksam wird.
* **Behebung:** Ist beanstandet und nicht behoben, ist es offen, solange die gesetzte Frist läuft oder keine gesetzt ist; nach ihrem Ablauf
  wird der Vertrag nicht wirksam. Die Frist endet nach § 33 Abs 2 AVG am nächsten Werktag.
* **Verspätete Vorlage:** § 8 Abs 4 sagt nicht, was eine Vorlage weniger als einen Monat vor Beginn bewirkt; dann ist die Wirksamkeit offen,
  außer eine nicht behobene Beanstandung steht ohnehin entgegen.
* **Tod eines Mitpächters:** Sind weitere Mitpächter da, ist sein Tod als „Ausscheiden“ nach Abs 2 gelesen, sodass das Pachtverhältnis
  nicht erlischt; ebenso der Verlust der Pachtfähigkeit.
* **Beitragstermin:** Fällt der 15. Juni auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, endet die Frist am
  nächsten Werktag (§ 108 Abs 3 BAO, `Regel.bao108`).

## Rechtsprechung

Abfragen am 25. Dezember 2026 (VwGH und Justiz, Suchworte ‚Eigenrevier‘, ‚Fischereirevier‘, ‚Pachtrevier‘, ‚Fischereiaufseher‘):
zu den hier abgebildeten Bestimmungen dieses Gesetzes nichts gefunden, was eine Lesart entscheidet. VwGH 14. 11. 1963, 1476/63
(`ECLI:AT:VWGH:1963:1963001476.X01`), betrifft die Versteigerung nach § 15 Abs 1 des früheren Gesetzes und wird nicht übertragen.

## Befunde

* **Zehn Jahre, nicht mindestens (`vertrag_neun_und_elf_jahre`):** Ein Pachtvertrag über neun oder elf Jahre entspricht § 8 Abs 3
  nicht.
* **Kein Verwalter nötig (`verwalter_nicht_noetig`):** Ein selbst bewirtschaftetes Eigenrevier braucht keinen Fischereiverwalter, wenn
  das Recht einer pachtfähigen Person allein zukommt; kommt es zweien zu, braucht es ihn (`verwalter_zwei_berechtigte`).
* **Beitrag nie unter 50 Euro (`beitrag_mindestens`):** bei jedem Pachtzins.

## Nicht modelliert

* @nicht-modelliert 20000571/p6/abs4: Vergütung an den Berechtigten des zugewiesenen Gewässers; „angemessen“ ohne Höhe.
* @nicht-modelliert 20000571/p8/abs1: Pflicht zur Verpachtung bei fehlender Selbstbewirtschaftung; sie steht als Strafe in `Aufsicht`.
* @nicht-modelliert 20000571/p8/abs3/satz4: Nicht im Pachtvertrag enthaltene Vereinbarungen gelten als nicht abgeschlossen.
* @nicht-modelliert 20000571/p8/abs5: Zwangsverpachtung durch Versteigerung und Aufteilung des Erlöses.
* @nicht-modelliert 20000571/p9/abs3: Abberufung des Verwalters.
* @nicht-modelliert 20000571/p9/abs4: Verantwortung des Verwalters und des Bewirtschafters.
* @nicht-modelliert 20000571/p9/abs5: Anzeige von Bestellung und Abberufung; keine Frist außer „unverzüglich“.
* @nicht-modelliert 20000571/p10/abs3: Verständigung der Behörde; keine Frist außer „unverzüglich“.
* @nicht-modelliert 20000571/p18/abs3: Ausnahmebewilligung; Eingabe `ausnahme`.
* @nicht-modelliert 20000571/p31/abs1: hier nicht; siehe `VbgFischG.Verfahren.ueberleitung`.
* @nicht-modelliert 20000571/p31/abs2: hier nicht; siehe `VbgFischG.Verfahren.ueberleitung`.
* @nicht-modelliert 20000571/p31/abs3: hier nicht; siehe `VbgFischG.Verfahren.ueberleitung`.
* @nicht-modelliert 20000571/p31/abs4: Änderungen wegen vor 2001 weggefallener Voraussetzungen.
* @nicht-modelliert 20000571/p31/abs6: Übergang der Mittel der Fischereirevierausschüsse.
* Die fachliche Eignung zur Bewirtschaftung nach § 8 Abs 2 (Verordnung der Landesregierung): Eingabe als Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 8, 9, 10, 18, 25 und 26 Vbg. Fischereigesetz: Revierarten, Pacht, Fischereiverwalter, Hochgebirgsseen, Beitrag | `vertrag_neun_und_elf_jahre`, `beitrag_mindestens`, `wirksam_ohne_beanstandung`

namespace AustrianLawLean.VbgFischG.Revier

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.ABGB.GesbRAufloesung (minusMonate)

/-- Beginn des Gesetzes (§ 32 Abs 1). -/
def inKraft : Datum := ⟨2001, 1, 1⟩

/-! ## Revierarten (§ 6) -/

/-- Was § 6 für ein Fischgewässer anordnet. -/
inductive Revierart where
  | eigenrevier
  | gemeinschaftsrevier
  | zuweisung
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 3. `ungeteilt`: das Fischereirecht steht einer oder mehreren Personen ungeteilt zu; `erfuellt`: die
Voraussetzungen des § 5 Abs 2 (Wertung). `none`: offen.

@key p6/abs1
@key p6/abs2
@key p6/abs3 -/
def revierart (ungeteilt : Bool) (erfuellt : Wertung) : Option Revierart :=
  match erfuellt with
  | ja => some (if ungeteilt then .eigenrevier else .gemeinschaftsrevier)
  | nein => some .zuweisung
  | offen => none

example : revierart true ja = some .eigenrevier ∧ revierart false ja = some .gemeinschaftsrevier ∧
    revierart true nein = some .zuweisung ∧ revierart true offen = none := by decide

/-! ## Pacht (§ 8) -/

/-- Eine Person, die die Fischereiverwaltung oder die Pacht übernehmen soll: Ausweis (§ 14) und fachliche Eignung. -/
structure Organ where
  ausweis : Bool
  geeignet : Wertung
  deriving DecidableEq, Repr

/-- Ausweis und Eignung einer Person. -/
def Organ.befaehigt (o : Organ) : Wertung := und (ofBool o.ausweis) o.geeignet

/-- Die Pächterin oder der Pächter nach § 8 Abs 2: eine natürliche Person oder eine juristische mit ihren Organen. -/
inductive Paechter where
  | natuerlich (person : Organ)
  | juristisch (organe : List Organ)
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Pachtfähigkeit. Bei der juristischen Person alle Organe (Lesart); ohne Organ offen.

@key p8/abs2 -/
def pachtfaehig (stichtag : Datum) : Paechter → Option Wertung
  | p =>
    if Datum.lt stichtag inKraft then none else some <|
      match p with
      | .natuerlich o => o.befaehigt
      | .juristisch [] => offen
      | .juristisch (o :: os) => os.foldl (fun w x => und w x.befaehigt) o.befaehigt

example : pachtfaehig ⟨2026, 1, 1⟩ (.natuerlich ⟨true, ja⟩) = some ja ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.natuerlich ⟨false, ja⟩) = some nein ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.juristisch [⟨true, ja⟩, ⟨false, ja⟩]) = some nein ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.juristisch [⟨true, ja⟩, ⟨true, offen⟩]) = some offen ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.juristisch []) = some offen ∧
    pachtfaehig ⟨2000, 12, 31⟩ (.natuerlich ⟨true, ja⟩) = none := by decide

/-- § 8 Abs 3 Satz 1 bis 3: Ein am `abschluss` geschlossener Pachtvertrag über `dauerMonate` Monate genügt Umfang, Dauer und Form,
wenn er das ganze Revier betrifft, zehn Jahre dauert und schriftlich ist. Die Pachtfähigkeit (Abs 2) prüft `pachtfaehig`. Verträge von vor 2001 blieben unberührt (§ 31 Abs 5): `none`.

@key p8/abs3/satz1-3
@key p31/abs5 -/
def vertragFormEntspricht (abschluss : Datum) (ganzesRevier schriftlich : Bool) (dauerMonate : Nat) : Option Bool :=
  if Datum.lt abschluss inKraft then none else some (ganzesRevier && schriftlich && dauerMonate == 120)

/-- Neun und elf Jahre entsprechen nicht, zehn schon. -/
theorem vertrag_neun_und_elf_jahre :
    vertragFormEntspricht ⟨2026, 3, 1⟩ true true 108 = some false ∧ vertragFormEntspricht ⟨2026, 3, 1⟩ true true 120 = some true ∧
    vertragFormEntspricht ⟨2026, 3, 1⟩ true true 132 = some false := by decide

example : vertragFormEntspricht ⟨2026, 3, 1⟩ false true 120 = some false ∧ vertragFormEntspricht ⟨2026, 3, 1⟩ true false 120 = some false ∧
    vertragFormEntspricht ⟨2000, 12, 31⟩ true true 60 = none ∧ vertragFormEntspricht ⟨2001, 1, 1⟩ true true 120 = some true := by decide

/-- § 8 Abs 4 Satz 1: Ist der Vertrag rechtzeitig vorgelegt (mindestens einen Monat vor Beginn der Pachtzeit)? Auf einem freien
letzten Tag offen.

@key p8/abs4/satz1 -/
def vorlageRechtzeitig (k : Fristkalender) (vorlage beginn : Datum) : Option Wertung :=
  if Datum.lt vorlage inKraft || Datum.lt beginn inKraft
      || GrundverkehrFrist.beruehrt2020 (minusMonate beginn 1) (minusMonate beginn 1) then none else
    let t := Datum.toTag (minusMonate beginn 1)
    some ((Ende.aus (Fristfunktion.rueckwaertsBehoerde.ende k (t - 1)).frueh
      (Fristfunktion.rueckwaertsBehoerde.ende k t).spaet).rechtzeitig (Datum.toTag vorlage))

/-- Beginn am 1. Jänner 2027: bis 30. November 2026 sicher rechtzeitig, am 1. Dezember offen. Bei Beginn am 1. Februar 2027 fällt
der letzte Tag (1. Jänner) auf einen Feiertag. -/
example : vorlageRechtzeitig kalender2026 ⟨2026, 11, 30⟩ ⟨2027, 1, 1⟩ = some ja ∧
    vorlageRechtzeitig kalender2026 ⟨2026, 12, 1⟩ ⟨2027, 1, 1⟩ = some offen ∧
    vorlageRechtzeitig kalender2026 ⟨2026, 12, 2⟩ ⟨2027, 1, 1⟩ = some nein ∧
    vorlageRechtzeitig kalender2026 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = some offen ∧
    vorlageRechtzeitig kalender2026 ⟨2020, 3, 2⟩ ⟨2020, 5, 1⟩ = none := by decide +kernel

/-- § 8 Abs 4 Satz 2: Wird der am `vorlage` vorgelegte Vertrag mit dem vereinbarten Zeitpunkt wirksam, soweit am `stichtag` bekannt?
`beginn` ist der Beginn der Pachtzeit, `beanstandet` der Tag der Beanstandung (`none`: keine), `behebenBis` der letzte Tag der gesetzten
Behebungsfrist (`none`: keine gesetzt), `behoben` sagt, ob die Gründe in der Frist behoben wurden. Eine Beanstandung nach Ablauf des Monats
zählt nicht. Die Frist der Behörde und die Behebungsfrist enden nach § 33 Abs 2 AVG am nächsten Werktag. `none`: eine Vorlage nach dem
Stichtag oder eine Beanstandung vor der Vorlage oder nach dem Stichtag, außerdem vor 2001 und im Frühjahr 2020. Nach Satz 3 gilt das auch
für Änderungen rechtswirksamer Pachtverträge; `beginn` ist dann der Zeitpunkt, ab dem die Änderung gelten soll.

@key p8/abs4/satz2
@key p8/abs4/satz3 -/
def vertragWirksam (k : Fristkalender) (stichtag vorlage beginn : Datum) (beanstandet behebenBis : Option Datum) (behoben : Bool) :
    Option Wertung :=
  if Datum.lt vorlage inKraft || Datum.lt stichtag vorlage
      || beanstandet.any (fun b => Datum.lt b vorlage || Datum.lt stichtag b)
      || GrundverkehrFrist.beruehrt2020 vorlage (Datum.plusMonate vorlage 1) then none else
    (vorlageRechtzeitig k vorlage beginn).map fun rechtzeitig =>
      let monatsende := Regel.avg33.ende k (Datum.toTag (Datum.plusMonate vorlage 1))
      let wirksam : Wertung :=
        if beanstandet.any (fun b => decide (Datum.toTag b ≤ monatsende.spaet)) then
          if behoben then ja
          else if behebenBis.any (fun f => decide (Datum.toTag (fristendeAvg33 f) < Datum.toTag stichtag)) then nein
          else offen
        else if Datum.toTag stichtag ≤ monatsende.spaet then offen
        else ja
      match rechtzeitig, wirksam with
      | _, nein => nein
      | ja, w => w
      | _, _ => offen

/-- Vertrag ab 1. Februar 2027, vorgelegt am Montag, 2. November 2026 (Monat bis 2. Dezember): Am 2. Dezember läuft der Monat noch (offen),
am 3. Dezember ist er ohne Beanstandung wirksam. -/
theorem wirksam_ohne_beanstandung :
    vertragWirksam kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ none none false = some offen ∧
    vertragWirksam kalender2026 ⟨2026, 12, 3⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ none none false = some ja := by decide +kernel

/-- Beanstandet am Tag des Monatsendes: Behoben wirkt der Vertrag; solange die Frist (bis 4. Jänner 2027) läuft, ist offen, danach nicht.
Eine Beanstandung einen Tag nach dem Monat zählt nicht. Ohne gesetzte Frist bleibt es offen. -/
example : vertragWirksam kalender2026 ⟨2026, 12, 20⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 12, 2⟩) (some ⟨2027, 1, 4⟩) true = some ja ∧
    vertragWirksam kalender2026 ⟨2027, 1, 4⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 12, 2⟩) (some ⟨2027, 1, 4⟩) false = some offen ∧
    vertragWirksam kalender2026 ⟨2027, 1, 5⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 12, 2⟩) (some ⟨2027, 1, 4⟩) false = some nein ∧
    vertragWirksam kalender2026 ⟨2027, 1, 5⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 12, 2⟩) none false = some offen ∧
    vertragWirksam kalender2026 ⟨2026, 12, 20⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 12, 3⟩) (some ⟨2027, 1, 4⟩) false = some ja := by
  decide +kernel

/-- Verspätete Vorlage (weniger als ein Monat vor Beginn) ist offen, eine nicht behobene Beanstandung wirkt trotzdem. Eine Vorlage nach dem
Stichtag, eine Beanstandung vor der Vorlage oder nach dem Stichtag und das Frühjahr 2020 geben keine Antwort. -/
example : vertragWirksam kalender2026 ⟨2027, 2, 1⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 15⟩ none none false = some offen ∧
    vertragWirksam kalender2026 ⟨2027, 2, 1⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 15⟩ (some ⟨2026, 11, 10⟩) (some ⟨2026, 12, 1⟩) false = some nein ∧
    vertragWirksam kalender2026 ⟨2026, 11, 1⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ none none false = none ∧
    vertragWirksam kalender2026 ⟨2026, 12, 20⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 11, 1⟩) none false = none ∧
    vertragWirksam kalender2026 ⟨2026, 12, 20⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 12, 21⟩) none false = none ∧
    vertragWirksam kalender2026 ⟨2020, 6, 1⟩ ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩ (some ⟨2020, 4, 20⟩) none false = none := by decide +kernel

/-- Stichtag, Vorlage und Beanstandung dürfen auf denselben Tag fallen; die Vorlage am 1. Jänner 2001 wird noch beantwortet. -/
example : vertragWirksam kalender2026 ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 11, 2⟩) none false = some offen ∧
    vertragWirksam argKalender ⟨2001, 5, 2⟩ ⟨2001, 1, 1⟩ ⟨2001, 6, 1⟩ none none false = some ja := by decide +kernel

/-! ## Fischereiverwalter (§ 9) -/

/-- Wie das Revier bewirtschaftet wird. -/
inductive Bewirtschaftung where
  /-- Selbst bewirtschaftetes Eigenrevier: Zahl der Fischereiberechtigten und ob die einzige pachtfähig ist. -/
  | selbstEigenrevier (berechtigte : Nat) (pachtfaehig : Wertung)
  /-- Selbst bewirtschaftetes Gemeinschaftsrevier. -/
  | selbstAndere
  /-- Verpachtet an `paechter` Personen. -/
  | verpachtet (paechter : Nat)
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Ist ein Fischereiverwalter zu bestellen? Ein selbst bewirtschaftetes Eigenrevier ohne Berechtigte oder eine
Verpachtung an niemanden ist keine mögliche Eingabe (`none`).

@key p9/abs1 -/
def verwalterPflicht (stichtag : Datum) (b : Bewirtschaftung) : Option Wertung :=
  if Datum.lt stichtag inKraft then none else
    match b with
    | .selbstEigenrevier 0 _ => none
    | .selbstEigenrevier 1 p => some (nicht p)
    | .selbstEigenrevier _ _ => some ja
    | .selbstAndere => some ja
    | .verpachtet 0 => none
    | .verpachtet 1 => some nein
    | .verpachtet _ => some ja

theorem verwalter_nicht_noetig : verwalterPflicht ⟨2026, 1, 1⟩ (.selbstEigenrevier 1 ja) = some nein := by decide

theorem verwalter_zwei_berechtigte : verwalterPflicht ⟨2026, 1, 1⟩ (.selbstEigenrevier 2 ja) = some ja := by decide

example : verwalterPflicht ⟨2026, 1, 1⟩ (.selbstEigenrevier 1 nein) = some ja ∧
    verwalterPflicht ⟨2026, 1, 1⟩ .selbstAndere = some ja ∧
    verwalterPflicht ⟨2026, 1, 1⟩ (.verpachtet 1) = some nein ∧ verwalterPflicht ⟨2026, 1, 1⟩ (.verpachtet 2) = some ja ∧
    verwalterPflicht ⟨2026, 1, 1⟩ (.verpachtet 0) = none ∧
    verwalterPflicht ⟨2000, 12, 31⟩ (.verpachtet 2) = none := by decide

/-- § 9 Abs 2: Als Verwalter darf nur eine natürliche Person bestellt werden, die pachtfähig ist.

@key p9/abs2 -/
def alsVerwalterBestellbar (stichtag : Datum) : Paechter → Option Wertung
  | .juristisch _ => if Datum.lt stichtag inKraft then none else some nein
  | p => pachtfaehig stichtag p

example : alsVerwalterBestellbar ⟨2026, 1, 1⟩ (.juristisch [⟨true, ja⟩]) = some nein ∧
    alsVerwalterBestellbar ⟨2026, 1, 1⟩ (.natuerlich ⟨true, ja⟩) = some ja := by decide

/-! ## Erlöschen der Pacht (§ 10) -/

/-- Was im Pachtverhältnis geschieht. -/
inductive Ereignis where
  | tod
  | verlustDerPachtfaehigkeit
  /-- Auflösung: einvernehmlich oder aus wichtigem Grund (`wichtigerGrund`). -/
  | aufloesung (einvernehmlich : Bool) (wichtigerGrund : Wertung)
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 2: Erlischt das Pachtverhältnis? `mitpaechter` ist die Zahl der übrigen Mitpächter (Lesart: Tod oder Verlust der
Pachtfähigkeit eines von mehreren ist sein Ausscheiden). Die Auflösung beendet das ganze Verhältnis.

@key p10/abs1
@key p10/abs2 -/
def pachtErlischt (stichtag : Datum) (e : Ereignis) (mitpaechter : Nat) : Option Wertung :=
  if Datum.lt stichtag inKraft then none else some <|
    match e with
    | .tod => ofBool (mitpaechter == 0)
    | .verlustDerPachtfaehigkeit => ofBool (mitpaechter == 0)
    | .aufloesung ein grund => oder (ofBool ein) grund

example : pachtErlischt ⟨2026, 1, 1⟩ .tod 0 = some ja ∧ pachtErlischt ⟨2026, 1, 1⟩ .tod 1 = some nein ∧
    pachtErlischt ⟨2026, 1, 1⟩ .verlustDerPachtfaehigkeit 0 = some ja ∧
    pachtErlischt ⟨2026, 1, 1⟩ .verlustDerPachtfaehigkeit 2 = some nein ∧
    pachtErlischt ⟨2026, 1, 1⟩ (.aufloesung true nein) 3 = some ja ∧
    pachtErlischt ⟨2026, 1, 1⟩ (.aufloesung false offen) 0 = some offen ∧
    pachtErlischt ⟨2000, 6, 1⟩ .tod 0 = none := by decide

/-! ## Hochgebirgsseen (§ 18) -/

/-- § 18 Abs 1: stehendes Gewässer mit mehr als 200 m² Wasserfläche oberhalb von 1800 m Seehöhe.

@key p18/abs1 -/
def istHochgebirgssee (stehend : Bool) (flaecheQm seehoeheM : Nat) : Bool :=
  stehend && decide (200 < flaecheQm) && decide (1800 < seehoeheM)

example : istHochgebirgssee true 201 1801 = true ∧ istHochgebirgssee true 200 1801 = false ∧
    istHochgebirgssee true 201 1800 = false ∧ istHochgebirgssee false 201 1801 = false := by decide

/-- § 18 Abs 2: die 22 Seen, in denen die Fischerei erlaubt ist. -/
def erlaubteSeen : List String :=
  ["Alpsee", "Brüllender See", "Formarinsee", "Gretscher See", "Hochalpsee", "Kessisee", "Kopsstausee", "Langer See", "Lünersee",
   "Oberer Alpguessee", "Pfannsee", "Scheidsee", "Schwarzsee", "Silvrettastausee", "Spullersee", "Sünser See", "Tilisunasee",
   "Tobelsee", "Unterer Alpguessee", "Vallülasee", "Zeinissee", "Zürsersee"]

/-- Die Liste hat keine Doppel (ausgewiesen: Prüfung der Abschrift). -/
theorem erlaubteSeen_nodup : erlaubteSeen.Nodup ∧ erlaubteSeen.length = 22 := by decide

/-- § 18 Abs 2 und 3: Lässt § 18 die Fischerei in diesem Gewässer zu? Ist es kein Hochgebirgssee, verbietet § 18 nichts (`some true`
sagt nur das); sonst nur in den genannten Seen oder mit Ausnahmebewilligung.

@key p18/abs2 -/
def fischereiNachAbschnitt18 (stichtag : Datum) (stehend : Bool) (flaecheQm seehoeheM : Nat) (name : String) (ausnahme : Bool) :
    Option Bool :=
  if Datum.lt stichtag inKraft then none else
    some (!istHochgebirgssee stehend flaecheQm seehoeheM || erlaubteSeen.contains name || ausnahme)

example : fischereiNachAbschnitt18 ⟨2026, 1, 1⟩ true 5000 2000 "Lünersee" false = some true ∧
    fischereiNachAbschnitt18 ⟨2026, 1, 1⟩ true 5000 2000 "Tümpel" false = some false ∧
    fischereiNachAbschnitt18 ⟨2026, 1, 1⟩ true 5000 2000 "Tümpel" true = some true ∧
    fischereiNachAbschnitt18 ⟨2026, 1, 1⟩ true 150 2000 "Tümpel" false = some true := by decide +kernel

/-! ## Beitrag (§§ 25, 26) -/

/-- § 25: Beitrag in **Zehntelcent** (so bleiben zehn vom Hundert ohne Rundung ganzzahlig). `zins` ist der vereinbarte Jahrespachtzins
in Cent (`none`: nicht verpachtet), `erzielbar` der bei Verpachtung erzielbare in Cent, `wesentlichDarunter`, ob der vereinbarte
wesentlich darunter liegt. `none`: vor 2014 oder offen, wenn die Antwort von der Wertung abhängt.

@key p25/abs1
@key p25/abs2
@key p25/abs3 -/
def beitragZehntelCent (stichtag : Datum) (zins : Option Nat) (erzielbar : Nat) (wesentlichDarunter : Wertung) : Option Nat :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none else
    match zins with
    | none => some (max erzielbar 50000)
    | some z =>
      match wesentlichDarunter with
      | ja => some (max erzielbar 50000)
      | nein => some (max z 50000)
      | offen => if max z 50000 = max erzielbar 50000 then some (max z 50000) else none

/-- Der Beitrag ist nie unter 50 Euro (50 000 Zehntelcent). -/
theorem beitrag_mindestens (d : Datum) (z : Option Nat) (e : Nat) (w : Wertung) (b : Nat)
    (h : beitragZehntelCent d z e w = some b) : 50000 ≤ b := by
  unfold beitragZehntelCent at h
  split at h
  · simp at h
  · split at h
    · simp at h; omega
    · split at h
      · simp at h; omega
      · simp at h; omega
      · split at h
        · simp at h; omega
        · simp at h

/-- 1 000 € Pachtzins: 100 € Beitrag; 300 € Pachtzins: Mindestbeitrag 50 €; 600 € Zins weit unter erzielbaren 2 000 €: 200 €. -/
example : beitragZehntelCent ⟨2026, 6, 1⟩ (some 100000) 100000 nein = some 100000 ∧
    beitragZehntelCent ⟨2026, 6, 1⟩ (some 30000) 30000 nein = some 50000 ∧
    beitragZehntelCent ⟨2026, 6, 1⟩ (some 60000) 200000 ja = some 200000 ∧
    beitragZehntelCent ⟨2026, 6, 1⟩ (some 60000) 200000 offen = none ∧
    beitragZehntelCent ⟨2026, 6, 1⟩ (some 30000) 40000 offen = some 50000 ∧
    beitragZehntelCent ⟨2026, 6, 1⟩ none 200000 nein = some 200000 ∧
    beitragZehntelCent ⟨2013, 12, 31⟩ none 200000 nein = none := by decide

example : ∀ b, beitragZehntelCent ⟨2026, 6, 1⟩ (some 30000) 30000 nein = some b → 50000 ≤ b :=
  fun b h => beitrag_mindestens _ _ _ _ b h

/-- § 26: letzter Tag für Bemessung und Entrichtung im Jahr `jahr` (ab 2017).

@key p26 -/
def beitragFaellig (k : Fristkalender) (jahr : Nat) : Option Ende :=
  if jahr < 2017 then none else some (Regel.bao108.ende k (Datum.toTag ⟨jahr, 6, 15⟩))

/-- 2026 ist der 15. Juni ein Montag; 2030 ein Samstag, die Frist endet am Montag, 17. Juni. -/
example : beitragFaellig (argKalender) 2026 = some (.am (Datum.toTag ⟨2026, 6, 15⟩)) ∧
    beitragFaellig (argKalender) 2030 = some (.am (Datum.toTag ⟨2030, 6, 17⟩)) ∧
    beitragFaellig (argKalender) 2016 = none := by decide +kernel

end AustrianLawLean.VbgFischG.Revier
