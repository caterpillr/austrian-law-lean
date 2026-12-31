import AustrianLawLean.ASVG.Verfahrensarten354
import AustrianLawLean.ASVG.Leistungsantrag361
import AustrianLawLean.ASVG.Bescheid367
import AustrianLawLean.ASVG.Verwaltungsverfahren410

/-!
# GSVG: Verfahren, Feststellungsbescheid und Versicherungszuordnung (§§ 194 bis 194b)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 194 (`NOR40167796`),
§ 194a (`NOR12116072`), § 194b (`NOR40196052`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Ergänzend gelesen: ASVG §§ 361, 362, 366 und 367 in der Fassung am 31. Dezember 2013 (`NOR40125028`, `NOR40125029`,
`NOR12093915`, `NOR40125030`), die nach § 194 Z 2 weitergelten, samt den geltenden Fassungen zum Vergleich.

Für Verfahren nach dem GSVG gilt der Siebente Teil des ASVG, aber mit Abweichungen: Die §§ 361, 362 Abs 1, 2 und 4, 366 und
367 gelten in der Fassung von Ende 2013, die Kammern sind zur Hilfe verpflichtet, ein Senat beim Bundesverwaltungsgericht
kann nicht beantragt werden.

Personenkreis: nach dem GSVG Versicherte und Anspruchswerber; die Regeln gelten für jeden Jahrgang. Daten: `bescheidFrist194z4`
und `vorfrageStand` sind für die geltende Fassung gerechnet.

Zitate:
* **§ 194 Z 2 GSVG:** „die §§ 361, 362 Abs. 1, 2 und 4, 366 und 367 ASVG weiterhin in der am 31. Dezember 2013 geltenden
  Fassung anzuwenden sind“
* **§ 194 Z 4 GSVG:** „innerhalb von sechs Monaten ab Antragstellung, spätestens jedoch sechs Monate nach Rechtskraft des
  maßgeblichen Einkommensteuerbescheides, zu erlassen ist“
* **§ 194 Z 5 GSVG:** „§ 414 Abs. 2 und 3 ASVG nicht anzuwenden ist.“
* **§ 194a GSVG:** „binnen einem Monat ab Zustellung des Antrages des Versicherungsträgers zu entscheiden“
* **§ 194b GSVG:** „die §§ 412a bis 412e ASVG sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §194` 6 Treffer, `GSVG §194a` 0, `GSVG §194b` 0. Die Treffer zu § 194
betreffen Rechtsmittel und Rehabilitation allgemein (RS0060177, Postlauf bei falscher Adresse; RS0113671, RS0113173,
RS0113672, RS0113670, Rehabilitation vor Pension; RS0003883, Überweisung und Pfändung) und sind keine Aussage zu den
Abweichungen; nicht gerechnet. VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 194 Z 2 nennt § 362 Abs 4 in der Fassung von Ende 2013; diese Fassung hat nur die Absätze 1 bis 3. Die Ausnahmen des
  geltenden § 362 Abs 4 (Rehabilitationsgeld, Arbeitsmarktservice) sind nicht gerechnet.
* § 362 Abs 3 ASVG steht nicht in der Aufzählung der Z 2 und gilt daher in der geltenden Fassung (zwölf Monate nach
  Klagsrückziehung). Gegenlesart: Z 2 meint den ganzen § 362 in der alten Fassung (neun Monate).
* § 362 Abs 2 spricht von der ‚geminderten Arbeitsfähigkeit‘; das Modell wendet ihn sinngemäß auf die Erwerbsunfähigkeit an.
  Gegenlesart: Für die Erwerbsunfähigkeit gibt es keine Sperre.
* § 194 Z 4 nennt zwei Fristen (ab Antrag; spätestens ab Rechtskraft des Bescheides). Liegt nur eine hinter dem Stichtag,
  ist offen, ob die Frist abgelaufen ist.
* § 194a verbietet, § 4 Abs 4 ASVG als Vorfrage zu beurteilen; § 194b verweist zugleich auf die §§ 412a bis 412e ASVG. Wie
  sich beides zueinander verhält, sagt der Text nicht.

## Befunde

* **Kein Senatsantrag für Selbständige (`gsvg_kein_senat`).** Anders als nach dem ASVG.
* **Die Sperre nach abgelehnter Pension kennt die neuen Ausnahmen nicht (`gsvg_sperre_ohne_ausnahmen`).**

## Annahmen und Lesarten

* Die Fristen enden nach § 33 Abs 2 AVG (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember rücken vor), wie in
  `ASVG.Entscheidungsfristen368` angenommen.
* § 194 Z 2 lit b ersetzt nur Kostenarten und Berechtigte; die Voraussetzung des § 361 Abs 2 (Tod vor dem Antrag) bleibt.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py (`-j 1`). 63 gültige Mutanten, alle getötet. Die importierten Regeln tragen keine eigenen Mutanten.

## Nicht modelliert

@nicht-modelliert p194/z5/satz2: Anmerkung über eine aufgehobene Ziffer, kein Normtext
@nicht-modelliert p194/t1/satz1: Verweis auf den Siebenten Teil des ASVG; die Regeln stehen in den ASVG-Modulen, hier sind nur die Abweichungen gerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 194 bis 194b GSVG, §§ 361, 362, 367 ASVG (Fassung 2013), § 414 ASVG | `gsvg_kein_senat`, `gsvg_sperre_ohne_ausnahmen`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## § 194 Z 1: Mitwirkung der Kammern -/

/-- § 194 Z 1: Muss die Kammer mitwirken? Die Kammern, die als gesetzliche berufliche Vertretungen der nach §§ 2 und 3
    Versicherten in Betracht kommen, sind zur Rechts- und Verwaltungshilfe verpflichtet, müssen unaufgefordert alle erforderlichen
    Mitteilungen über ihre Mitglieder machen und Beginn und Ende jeder Mitgliedschaft unverzüglich bekanntgeben; für andere Stellen
    sagt die Ziffer nichts.
    @key p194/z1/satz1
    @key p194/z1/satz2 -/
def kammerMussMitwirken (vertritt2oder3Versicherte : Bool) : Wertung := if vertritt2oder3Versicherte then ja else offen

/-! ## § 194 Z 2: die Fassung von Ende 2013 -/

/-- Worauf sich der Antrag richtet. -/
inductive PensionsAntrag where
  /-- Pension aus den Versicherungsfällen der Erwerbsunfähigkeit. -/
  | erwerbsunfaehigkeitspension
  /-- Feststellung der Erwerbsunfähigkeit nach § 133a. -/
  | feststellung133a
  | alterspension
  | hinterbliebenenpension
  deriving DecidableEq, Repr

/-- § 194 Z 2 lit a: Gilt der Antrag vorrangig als Antrag auf Leistungen der Rehabilitation? Ja für den Antrag auf
    Erwerbsunfähigkeitspension und auf Feststellung der Erwerbsunfähigkeit; die übrigen erfasst die Regel nicht.
    @key p194/z2/lita -/
def giltVorrangigAlsRehaAntrag : PensionsAntrag → Bool
  | .erwerbsunfaehigkeitspension | .feststellung133a => true
  | .alterspension | .hinterbliebenenpension => false

/-- § 194 Z 2 lit b mit § 361 Abs 2 ASVG (Fassung 2013): Dürfen die nach § 77 Bezugsberechtigten die Kostenersätze nach § 85
    Abs 2 lit b und c und die Pflegekostenzuschüsse nach § 98a beantragen, wenn der Anspruchsberechtigte vor der Antragstellung
    verstorben ist?
    @key p194/z2/litb -/
def kostenersatzAntragNach77 (verstorbenVorAntrag bezugsberechtigtNach77 : Bool) : Bool :=
  verstorbenVorAntrag && bezugsberechtigtNach77

/-- § 194 Z 2: Ist der neue Antrag nach § 362 ASVG zurückzuweisen? Abs 1 und 2 in der Fassung von Ende 2013 (kein § 362 Abs 4,
    also keine Ausnahmen für Bezieher von Rehabilitationsgeld und keine wegen des AMS), Abs 3 in der geltenden Fassung. Die
    Feststellung nach § 255a, dass keine Invalidität vorliegt, kennt die alte Fassung nicht: offen.
    @key p194/z2/satz1 -/
def neuantragZurueckzuweisen (f : ASVG.Leistungsantrag361.Fruehere) (ab antrag : Datum) (aenderung : Wertung) (erleichtert : Bool) :
    Wertung :=
  match f with
  | .feststellungKeineInvaliditaet => offen
  | _ => ASVG.Leistungsantrag361.zurueckweisen f ab antrag aenderung erleichtert ASVG.Leistungsantrag361.keine

/-- Worüber ein Bescheid zu erlassen sein kann: die Sachen des § 367 ASVG und die berufliche Rehabilitation der Pensionsversicherung
    in der alten Fassung. -/
inductive Antragsache where
  | asvg (s : ASVG.Bescheid367.Sache)
  | berufsRehaPv
  deriving DecidableEq, Repr

/-- § 367 Abs 1 ASVG in der Fassung von Ende 2013: Ist ein Bescheid zu erlassen? Die berufliche Rehabilitation folgt wie das
    Übergangsgeld den Ziffern 1 und 2. Die Vorabgenehmigung grenzüberschreitender Gesundheitsversorgung (Ziffer 3) und die
    medizinische Rehabilitation der Pensionsversicherung kennt die alte Fassung so nicht: die Ziffer 3 wirkt nicht, die medizinische
    Rehabilitation bleibt offen.
    @key p194/z2/satz1 -/
def bescheidNoetig (s : Antragsache) (v : ASVG.Bescheid367.Verlauf) : Wertung :=
  match s with
  | .berufsRehaPv => ASVG.Bescheid367.bescheid .uebergangsgeldPv v
  | .asvg (.medizinischeRehaPv _) => offen
  | .asvg (.krankenversicherung _) => ASVG.Bescheid367.bescheid (.krankenversicherung false) v
  | .asvg s => ASVG.Bescheid367.bescheid s v

/-! ## § 194 Z 3: Feststellung als Leistungssache -/

/-- § 194 Z 3: Ist die Feststellung der Versicherungs- und Schwerarbeitszeiten (§ 117a) oder der Erwerbsunfähigkeit (§ 133a) eine Leistungssache im Sinne des § 354 ASVG (Sozialrechtssache nach § 65 Z 4 ASGG)? Ja, wenn
    sie außerhalb des Leistungsfeststellungsverfahrens und auf Antrag des Versicherten erfolgt; sonst sagt die Ziffer nichts.
    @key p194/z3 -/
def leistungssacheZ3 (ausserhalbLeistungsfeststellung aufAntrag : Bool) : Wertung :=
  if ausserhalbLeistungsfeststellung && aufAntrag then ja else offen

/-! ## § 194 Z 4: Frist für den Bescheid über die Pflichtversicherung nach § 2 Abs 1 Z 4 -/

/-- § 194 Z 4: Ist die Frist für den Bescheid nach § 410 Abs 1 Z 7 ASVG am Tag `heute` überschritten? Nur für Pflichtversicherte
    nach § 2 Abs 1 Z 4; sonst `offen`. Beide Fristen des Textes (sechs Monate ab Antrag, sechs Monate ab Rechtskraft des
    Einkommensteuerbescheides) zusammen abgelaufen: ja; keine abgelaufen: nein; nur eine: offen. Ist der Bescheid noch nicht
    rechtskräftig, ist vor Ablauf der ersten Frist nichts versäumt, danach offen.
    @key p194/z4 -/
def bescheidFristUeberschritten (pflichtversichertNachZ4 : Bool) (antrag : Datum) (estRechtskraft : Option Datum) (heute : Datum) :
    Wertung :=
  if !pflichtversichertNachZ4 then offen else
  let nachAntrag := (fristendeAvg33 (antrag.plusMonate 6)).lt heute
  match estRechtskraft with
  | none => if nachAntrag then offen else nein
  | some rk =>
    let nachRechtskraft := (fristendeAvg33 (rk.plusMonate 6)).lt heute
    if nachAntrag && nachRechtskraft then ja else
    if !nachAntrag && !nachRechtskraft then nein else offen

/-! ## § 194 Z 5: kein Senatsantrag -/

/-- § 194 Z 5: Kann nach § 414 Abs 2 ASVG ein Senat beim Bundesverwaltungsgericht beantragt werden? § 414 Abs 2 und 3 ASVG sind
    nicht anzuwenden.
    @key p194/z5/satz1 -/
def senatsantragMoeglich : Wertung := nein

/-! ## § 194a: Feststellungsbescheid über die Voraussetzungen des § 2 Abs 1 Z 4 -/

/-- § 194a Satz 1: Muss der Versicherungsträger in Verwaltungssachen mit Bescheid feststellen, ob die Voraussetzungen des § 2 Abs 1
    Z 4 erster Satz vorliegen? Auf Antrag ja; ohne Antrag sagt der Satz nichts.
    @key p194a/t1/satz1 -/
def feststellungsbescheidPflicht (antrag : Bool) : Wertung := if antrag then ja else offen

/-- Stand der Vorfrage, ob eine Pflichtversicherung nach § 4 Abs 4 ASVG besteht. -/
inductive Vorfrage where
  /-- Die Sache hängt nicht von § 4 Abs 4 ASVG ab. -/
  | keine
  /-- Der Versicherungsträger beantragt das Verfahren beim Krankenversicherungsträger und setzt sein Verfahren aus. -/
  | aussetzen
  /-- Der Krankenversicherungsträger hat rechtzeitig entschieden; das eigene Verfahren bleibt bis zur Rechtskraft dieser
      Entscheidung ausgesetzt (Satz 3). -/
  | kasseHatEntschieden
  /-- Die Frist ist ohne Entscheidung abgelaufen: Der Versicherungsträger entscheidet die Vorfrage selbst. -/
  | versicherungstraegerEntscheidet
  /-- Der Krankenversicherungsträger hat nach Ablauf der Frist entschieden; der Text sagt nichts dazu. -/
  | offen
  deriving DecidableEq, Repr

/-- § 194a Satz 2 bis 4: Was geschieht mit der Vorfrage am Tag `heute`? `zustellung`: Zustellung des Antrags an den
    Krankenversicherungsträger; die Frist von einem Monat endet nach § 33 Abs 2 AVG.
    @key p194a/t1/satz2
    @key p194a/t1/satz3
    @key p194a/t1/satz4 -/
def vorfrageStand (betrifft4Abs4 : Bool) (zustellung : Datum) (kasseEntschiedenAm : Option Datum) (heute : Datum) : Vorfrage :=
  if !betrifft4Abs4 then .keine else
  let ende := fristendeAvg33 (zustellung.plusMonate 1)
  match kasseEntschiedenAm with
  | some k => if k.le ende then .kasseHatEntschieden else .offen
  | none => if ende.lt heute then .versicherungstraegerEntscheidet else .aussetzen

/-- § 194a Satz 5: Bindet die Entscheidung des Versicherungsträgers über die Vorfrage den Krankenversicherungsträger? Solange dieser
    nicht selbst einen Bescheid erlässt; hat der Versicherungsträger noch nicht über die Vorfrage entschieden, sagt der Satz nichts.
    @key p194a/t1/satz5 -/
def vorfrageBindet (versicherungstraegerHatEntschieden kasseHatEigenenBescheid : Bool) : Wertung :=
  if !versicherungstraegerHatEntschieden then offen else ofBool (!kasseHatEigenenBescheid)

/-! ## § 194b: Versicherungszuordnung -/

/-- § 194b Satz 2: Muss der Versicherungsträger die Pflichtversicherung nach dem GSVG mit Bescheid feststellen, wenn
    Krankenversicherungsträger und Versicherungsträger sie bejahen (§ 412c Abs 1 Z 2 ASVG)? Sonst sagt der Satz nichts.
    @key p194b/t1/satz2 -/
def bescheidDerSvsNoetig (kasseBejahtGsvg svsBejahtGsvg : Bool) : Wertung :=
  if kasseBejahtGsvg && svsBejahtGsvg then ja else offen

/-- § 194b Satz 1: Sind die Träger nach § 412c ASVG sinngemäß an die Beurteilung gebunden?
    @key p194b/t1/satz1 -/
def gebunden194b (e : ASVG.Verwaltungsverfahren410.Ergebnis) (sachverhaltGeaendert : Bool) : Bool :=
  ASVG.Verwaltungsverfahren410.gebunden e sachverhaltGeaendert

/-! ## Sätze -/

/-- Selbständige können keinen Senat beantragen; nach dem ASVG geht das auf Antrag. -/
theorem gsvg_kein_senat :
    senatsantragMoeglich = nein ∧ ASVG.Verwaltungsverfahren410.senat true true = true := by decide

/-- Die Ausnahmen des geltenden § 362 Abs 4 (hier: Feststellung des AMS) helfen Selbständigen nicht: Nach dem ASVG wäre der neue
    Antrag nicht zurückzuweisen. -/
theorem gsvg_sperre_ohne_ausnahmen :
    neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ nein false = ja ∧
    ASVG.Leistungsantrag361.zurueckweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ nein false ⟨false, false, false, true⟩ =
      nein := by decide +kernel

/-- Die Sperre von 18 Monaten nach Rechtskraft, beidseitig; mit bescheinigter Änderung nicht; Klagsrückziehung zwölf Monate. -/
theorem gsvg_sperre_grenzen :
    neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 9, 9⟩ nein false = ja ∧
    neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 9, 11⟩ nein false = nein ∧
    neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ ja false = nein ∧
    neuantragZurueckzuweisen .klageZurueckgezogen ⟨2025, 3, 10⟩ ⟨2026, 1, 15⟩ nein false = ja ∧
    neuantragZurueckzuweisen .klageZurueckgezogen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ nein false = nein ∧
    neuantragZurueckzuweisen .feststellungKeineInvaliditaet ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ nein false = offen := by decide +kernel

/-- Wann ein Bescheid zu erlassen ist: berufliche Rehabilitation nur bei Ablehnung mit Verlangen oder Verfügung; grenzüberschreitende
    Versorgung nicht von selbst; Pensionsleistung jedenfalls. -/
theorem gsvg_bescheid_faelle :
    bescheidNoetig .berufsRehaPv ⟨false, true, true⟩ = ja ∧ bescheidNoetig .berufsRehaPv ⟨false, true, false⟩ = nein ∧
    bescheidNoetig (.asvg (.krankenversicherung true)) ⟨false, false, false⟩ = nein ∧
    ASVG.Bescheid367.bescheid (.krankenversicherung true) ⟨false, false, false⟩ = ja ∧
    bescheidNoetig (.asvg (.medizinischeRehaPv true)) ⟨false, true, true⟩ = offen ∧
    bescheidNoetig (.asvg .pension) ⟨false, false, false⟩ = ja := by decide

/-- Kammern und Anträge nach dem Tod des Berechtigten. -/
theorem gsvg_kammern_und_antrag :
    kammerMussMitwirken true = ja ∧ kammerMussMitwirken false = offen ∧
    giltVorrangigAlsRehaAntrag .erwerbsunfaehigkeitspension = true ∧ giltVorrangigAlsRehaAntrag .feststellung133a = true ∧
    giltVorrangigAlsRehaAntrag .alterspension = false ∧ giltVorrangigAlsRehaAntrag .hinterbliebenenpension = false ∧
    kostenersatzAntragNach77 true true = true ∧ kostenersatzAntragNach77 false true = false ∧
    kostenersatzAntragNach77 true false = false ∧
    leistungssacheZ3 true true = ja ∧ leistungssacheZ3 false true = offen ∧ leistungssacheZ3 true false = offen := by decide

/-- § 194 Z 4: Antrag am 10. März 2026, Bescheid rechtskräftig am 1. Februar 2026 oder später. -/
theorem gsvg_frist_194_z4 :
    bescheidFristUeberschritten true ⟨2026, 3, 10⟩ none ⟨2026, 9, 10⟩ = nein ∧
    bescheidFristUeberschritten true ⟨2026, 3, 10⟩ none ⟨2026, 9, 11⟩ = offen ∧
    bescheidFristUeberschritten true ⟨2026, 3, 10⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 9, 10⟩ = nein ∧
    bescheidFristUeberschritten true ⟨2026, 3, 10⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 9, 11⟩ = ja ∧
    bescheidFristUeberschritten true ⟨2026, 3, 10⟩ (some ⟨2026, 5, 4⟩) ⟨2026, 9, 11⟩ = offen ∧
    bescheidFristUeberschritten true ⟨2026, 3, 10⟩ (some ⟨2026, 1, 8⟩) ⟨2026, 7, 9⟩ = offen ∧
    bescheidFristUeberschritten false ⟨2026, 3, 10⟩ none ⟨2027, 1, 1⟩ = offen := by decide +kernel

/-- § 194a: ein Monat ab Zustellung, beidseitig; Fristende am Sonntag rückt auf Montag. -/
theorem gsvg_vorfrage_beispiele :
    feststellungsbescheidPflicht true = ja ∧ feststellungsbescheidPflicht false = offen ∧
    vorfrageStand false ⟨2026, 3, 10⟩ none ⟨2027, 1, 1⟩ = .keine ∧
    vorfrageStand true ⟨2026, 3, 10⟩ none ⟨2026, 4, 10⟩ = .aussetzen ∧
    vorfrageStand true ⟨2026, 3, 10⟩ none ⟨2026, 4, 11⟩ = .versicherungstraegerEntscheidet ∧
    vorfrageStand true ⟨2026, 3, 10⟩ (some ⟨2026, 4, 10⟩) ⟨2026, 6, 1⟩ = .kasseHatEntschieden ∧
    vorfrageStand true ⟨2026, 3, 10⟩ (some ⟨2026, 4, 11⟩) ⟨2026, 6, 1⟩ = .offen ∧
    vorfrageStand true ⟨2026, 4, 3⟩ none ⟨2026, 5, 4⟩ = .aussetzen ∧
    vorfrageStand true ⟨2026, 4, 3⟩ none ⟨2026, 5, 5⟩ = .versicherungstraegerEntscheidet ∧
    vorfrageBindet true false = ja ∧ vorfrageBindet true true = nein ∧ vorfrageBindet false false = offen := by decide +kernel

/-- § 194b: Der Bescheid ist auch bei Einigkeit über das GSVG zu erlassen; nach dem ASVG braucht es dann keinen Bescheid der Kasse. -/
theorem gsvg_zuordnung_beispiele :
    bescheidDerSvsNoetig true true = ja ∧ bescheidDerSvsNoetig true false = offen ∧ bescheidDerSvsNoetig false true = offen ∧
    ASVG.Verwaltungsverfahren410.bescheidDerKasseNoetig .einigTraeger = false ∧
    gebunden194b .einigTraeger false = true ∧ gebunden194b .einigTraeger true = false := by decide

end AustrianLawLean.GSVG.Verfahren
