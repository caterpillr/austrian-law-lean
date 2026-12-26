import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.HGG.Familienunterhalt
import AustrianLawLean.HGG.Gesundheit

/-!
# Heeresgebühren: Verfahren, Meldepflicht, Vorsorgebeitrag, Strafe und Aufschubpräsenzdienst (§§ 33, 34, 49b, 50, 51, 52 HGG 2001)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 33 (`NOR40155505`), § 34 (`NOR40218288`), § 49b (`NOR40235227`), § 50 (`NOR40155511`), § 51
(`NOR40218294`), § 52 (`NOR40235228`). Zum Vergleich gelesen: die Fassung mit Stichtag 1. Jänner 2010 der §§ 33, 34, 50 und
52.

## Geltungsbeginn

Jede Funktion bekommt einen Stichtag und sagt für frühere Tage als den abgebildeten Wortlaut `none`. § 33 Abs 2 und § 34 Abs 1 haben
in der Fassung zum 1. 1. 2010 denselben Regelungsinhalt; § 33 Abs 3 (Beschwerde statt Berufung) und § 51 Abs 5 gelten seit
1. 1. 2014 (§ 60 Abs 2p), § 50 ebenso (die Fassung 2010 erfasste auch Pflichten aus § 47, der mit Ende 2013 außer Kraft trat), § 49b und § 52 (mit dem Einsatzmonatsgeld)
seit 1. 8. 2021 (Abs 2v).

Zitate:
* **§ 33 Abs 2 (Satz 2):** „Erlangt die Verwaltungsbehörde diese Kenntnis später als drei Monate nach Antritt des
  Wehrdienstes durch den Anspruchsberechtigten, so beginnt ein Anspruch auf Familienunterhalt oder Partnerunterhalt erst mit
  dem der Kenntnisnahme nachfolgenden Monatsersten.“
* **§ 34 Abs 1 (Satz 1, Auszug):** „jede Änderung der für die Bemessung dieser Leistungen maßgebenden Umstände ehestmöglich,
  spätestens jedoch binnen zwei Wochen nach Kenntnis der die Änderung begründenden Tatsachen dem Heerespersonalamt
  mitzuteilen.“
* **§ 49b (Satz 1, Auszug):** „durch den Bund in Höhe von 1,53 vH der Summe aus Monatsgeld, Einsatzmonatsgeld,
  Dienstgradzulage, Anerkennungsprämie, Monatsprämie, Ausbildungsprämie, Journaldienstvergütung und Auslandsübungszulage.“
* **§ 50 (Auszug):** „mit Geldstrafe bis zu 700 Euro zu bestrafen.“
* **§ 51 Abs 5 (Satz 1, Auszug):** „hat das Bundesverwaltungsgericht auf Antrag des Beschwerdeführers die aufschiebende
  Wirkung mit Beschluss zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung der
  berührten öffentlichen Interessen und dem Interesse der Partei mit dem Vollzug des angefochtenen Bescheides ein
  unverhältnismäßiger Nachteil verbunden wäre.“
* **§ 52 (Satz 2):** „Im Falle eines Aufschubpräsenzdienstes, der im Anschluss an den Grundwehrdienst geleistet wird, gebührt
  während der Heranziehung zu einem Einsatz nach § 2 Abs. 1 lit. a bis c WG 2001 oder während der unmittelbaren Vorbereitung
  eines solchen Einsatzes neben der Grundvergütung nach § 5 Abs. 1 Z 1 das Einsatzmonatsgeld nach § 3 Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Keine: Die Abfrage der Rechtssätze von OGH und VwGH zu ‚HGG 2001 §33, §34, §49b, §50, §52‘ am 25. 12. 2026 ergab keinen
  Treffer. Zu § 51 liefert die VwGH-Abfrage drei Rechtssätze zu zwei Geschäftszahlen (Ro 2020/11/0023, 2001/11/0227), keiner zu
  Abs 5; Entscheidungstexte nicht durchsucht.

## Lesarten

0. § 33 Abs 2 Satz 2 wird nur auf Voraussetzungen angewendet, die schon beim Antritt vorliegen. Was bei erst während des
   Wehrdienstes entstandenen Voraussetzungen ohne Antrag gilt, ist offen: Der Wortlaut des § 33 Abs 2 unterscheidet nicht,
   § 24 Abs 3 regelt die Kenntnisnahme nur für zuerkannte Ansprüche (Abs 2).
1. § 33 Abs 2 Satz 2: „Später als drei Monate“ ist ein Tag nach dem Ende der Dreimonatsfrist (wie beim Antrag,
   `AustrianLawLean.HGG.Familienunterhalt.spaeterAlsDreiMonate`); eine Verschiebung auf den nächsten Werktag nimmt das Modell
   nicht an, weil keine Handlung an der Frist hängt. Für eine frühere Kenntnis sagt der Satz nichts (`none`).
2. § 34 Abs 1: Die zwei Wochen enden rechnerisch 14 Tage nach der Kenntnis; ein Ende am Samstag, Sonntag oder Feiertag rückt
   auf den nächsten Werktag (§ 33 Abs 2 AVG, Art 5 EuFrÜb; `offen` nur, wo beide auseinandergehen). „Ehestmöglich“
   verlangt schon früher zu melden; wann das verletzt ist, ist Wertung.
3. § 49b: Der Beitrag wird wie andere Beträge des Gesetzes kaufmännisch auf ganze Cent gerundet (§ 54 Abs 3).
4. **COVID-19, § 34 Abs 1:** § 2 Abs 1 des Verwaltungsrechtlichen COVID-19-Begleitgesetzes (`NOR40222503`) nennt Antrags-,
   Entscheidungs- und Verjährungsfristen, keine Mitteilungspflichten; § 1 Abs 1 unterbricht Fristen in anhängigen Verfahren bis
   30. April 2020. Ob das für die zwei Wochen gilt, ist nicht entschieden: Berührt die Frist den 22. März bis 30. April 2020 und wäre
   die Mitteilung sonst verspätet, ist sie bis zwei Wochen nach dem 1. Mai 2020 `offen`.

## Befunde

* § 33 Abs 2 ordnet die amtswegige Einleitung nur für Familienunterhalt und Partnerunterhalt an; zur Einleitung für die
  Wohnkostenbeihilfe sagt er nichts (`amtswegig`). Einen zuerkannten Anspruch hat die Behörde aber auch bei
  der Wohnkostenbeihilfe von Amts wegen abzuändern (§ 24 Abs 2).

## Nicht modelliert

* § 33 Abs 1 ist nur als Liste der Stellen geführt.
* @nicht-modelliert 20001214/p33/abs3/satz1: Aufgliederung der Geldleistung nach Personen.
* @nicht-modelliert 20001214/p49b/t1/satz2: Weg der Beiträge über die Versicherungsanstalt.
* @nicht-modelliert 20001214/p33/abs4: Bescheinigungspflicht des Arbeitgebers, nur als Tatbestand `Pflichtverletzung.bestaetigung`.
* @nicht-modelliert 20001214/p34/abs2: Auskünfte der Sozialversicherungsträger an das Heerespersonalamt.
* @nicht-modelliert 20001214/p51/abs1: Zuständigkeit des Heerespersonalamts.
* @nicht-modelliert 20001214/p51/abs2: Verarbeitung personenbezogener Daten.
* @nicht-modelliert 20001214/p51/abs3: Eintritt des Bundesministers in das Verfahren vor dem Bundesverwaltungsgericht.
* @nicht-modelliert 20001214/p51/abs4: Revisionsrecht des Bundesministers.
* @nicht-modelliert 20001214/p51/abs5/satz2: neue Entscheidung über die aufschiebende Wirkung bei wesentlicher Änderung (auf Antrag).
* §§ 57 und 58 (Abgabenfreiheit der Schriften und Amtshandlungen; Minderjährigkeit beschränkt die Handlungsfähigkeit nicht).
* Das Verwaltungsstrafverfahren (VStG: Verschulden, Verjährung nach § 31, Bemessung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34, 49b, 50, 51 Abs 5, 52 HGG 2001 | `hgg_mitteilung_grenzen`, `vorsorgebeitrag_monoton`

namespace AustrianLawLean.HGG.Pflichten

open Grundlagen Grundlagen.Datum Grundlagen.Wertung Grundlagen.Fristende
open Grundlagen.Wertung.Wertung (ja nein offen)
open GehG.Bezuege (rundeKaufm folgemonatserster)
open HGG.Familienunterhalt (spaeterAlsDreiMonate)

def seit2010 : Datum := ⟨2010, 1, 1⟩
def seit2014 : Datum := ⟨2014, 1, 1⟩
def seit2021 : Datum := ⟨2021, 8, 1⟩

def ab (beginn stichtag : Datum) {α : Type} (w : α) : Option α := if le beginn stichtag then some w else none

/-! ## § 33: Antrag, amtswegiges Verfahren, aufschiebende Wirkung -/

/-- Die Leistungen des 2. Abschnitts, die § 33 nennt. -/
inductive Leistungsart where
  | familienunterhalt
  | partnerunterhalt
  | wohnkostenbeihilfe
  deriving DecidableEq, Repr

/-- § 33 Abs 2 (Satz 1): Hat die Behörde von sich aus Kenntnis erlangt, hat sie das Verfahren einzuleiten, bei Familien- und
    Partnerunterhalt. Zur Wohnkostenbeihilfe sagt der Satz nichts (`none`).
    @key 20001214/p33/abs2/satz1 -/
def amtswegig (stichtag : Datum) : Leistungsart → Option Bool
  | .familienunterhalt => ab seit2010 stichtag true
  | .partnerunterhalt => ab seit2010 stichtag true
  | .wohnkostenbeihilfe => none

/-- Ausgewiesen (entfaltet `amtswegig`). -/
theorem wohnkosten_ohne_aussage (s : Datum) : amtswegig s .wohnkostenbeihilfe = none := rfl

/-- § 33 Abs 2 (Satz 2): Frühester Beginn des Anspruchs, wenn die Behörde erst später als drei Monate nach Antritt Kenntnis
    erlangt: der auf die Kenntnisnahme folgende Monatserste (Lesart 1). Nur Familien- und Partnerunterhalt. Annahme: Die
    Voraussetzungen lagen schon beim Antritt vor (Lesart 0).
    @key 20001214/p33/abs2/satz2 -/
def beginnVonAmtsWegen (antritt kenntnis : Datum) : Leistungsart → Option Datum
  | .wohnkostenbeihilfe => none
  | _ => if le seit2010 antritt && spaeterAlsDreiMonate antritt kenntnis then some (folgemonatserster kenntnis) else none

/-- Ausgewiesen (entfaltet `beginnVonAmtsWegen`). -/
theorem verspaetete_kenntnis_monatserster (antritt kenntnis : Datum) (h : spaeterAlsDreiMonate antritt kenntnis = true)
    (hs : le seit2010 antritt = true) :
    beginnVonAmtsWegen antritt kenntnis .familienunterhalt = some (folgemonatserster kenntnis) := by
  simp [beginnVonAmtsWegen, h, hs]

/-- Antritt am 7. 9. 2026: Kenntnis bis 7. 12. 2026 sagt der Satz nichts; am 8. 12. 2026 beginnt der Anspruch mit dem
    1. 1. 2027. -/
example : beginnVonAmtsWegen ⟨2026, 9, 7⟩ ⟨2026, 12, 7⟩ .familienunterhalt = none ∧
    beginnVonAmtsWegen ⟨2026, 9, 7⟩ ⟨2026, 12, 8⟩ .partnerunterhalt = some ⟨2027, 1, 1⟩ ∧
    beginnVonAmtsWegen ⟨2026, 9, 7⟩ ⟨2026, 12, 8⟩ .wohnkostenbeihilfe = none ∧
    amtswegig ⟨2026, 9, 7⟩ .familienunterhalt = some true ∧ amtswegig ⟨2009, 12, 31⟩ .partnerunterhalt = none := by
  decide +kernel

/-- § 33 Abs 1: wo der Antrag eingebracht werden kann.
    @key 20001214/p33/abs1 -/
def einbringungsstellen (angetreten : Bool) : List String :=
  if angetreten then ["Heerespersonalamt", "militärische Dienststelle des Anspruchsberechtigten"] else ["Heerespersonalamt"]

example : einbringungsstellen false = ["Heerespersonalamt"] ∧ (einbringungsstellen true).length = 2 := by decide

/-- § 33 Abs 3 (Satz 2 und 3) und § 51 Abs 5: Hat die Beschwerde gegen die Höhe aufschiebende Wirkung? Nicht von selbst;
    das Bundesverwaltungsgericht erkennt sie auf Antrag zu, wenn keine zwingenden öffentlichen Interessen entgegenstehen und
    der Vollzug nach Abwägung einen unverhältnismäßigen Nachteil brächte.
    @key 20001214/p33/abs3/satz2
    @key 20001214/p33/abs3/satz3
    @key 20001214/p51/abs5/satz1 -/
def aufschiebendeWirkung (stichtag : Datum) (antrag : Bool) (zwingendeOeffentliche unverhaeltnismaessig : Wertung) :
    Option Wertung :=
  ab seit2014 stichtag (if antrag then zwingendeOeffentliche.nicht.und unverhaeltnismaessig else nein)

/-- Ohne Antrag gibt es keine aufschiebende Wirkung, auch wenn die Nachteile feststehen. -/
theorem ohne_antrag_keine_wirkung (s : Datum) (h : le seit2014 s = true) (o u : Wertung) :
    aufschiebendeWirkung s false o u = some nein := by
  simp [aufschiebendeWirkung, ab, h]

example : aufschiebendeWirkung ⟨2026, 7, 1⟩ true nein ja = some ja ∧ aufschiebendeWirkung ⟨2026, 7, 1⟩ true ja ja = some nein ∧
    aufschiebendeWirkung ⟨2026, 7, 1⟩ true nein nein = some nein ∧ aufschiebendeWirkung ⟨2013, 12, 31⟩ true nein ja = none := by
  decide

/-! ## § 34: Mitteilungspflicht -/

/-- § 34 Abs 1 (Satz 1): Liegt die Mitteilung am Tag `mitteilung` innerhalb der Höchstfrist von zwei Wochen nach Kenntnis
    (Lesart 2)? Ob sie auch „ehestmöglich“ war, prüft die Funktion nicht. Im Frühjahr 2020 `offen` (Lesart 4). `none` vor 2010 und bei
    einer Mitteilung vor der Kenntnis.
    @key 20001214/p34/abs1/satz1 -/
def mitteilungInHoechstfrist (kenntnis mitteilung : Datum) : Option Wertung :=
  if le seit2010 kenntnis && le kenntnis mitteilung then
    let r := plusTage kenntnis 14
    some (GrundverkehrFrist.offenBis ((endeAvgOderArt5 r).rechtzeitig mitteilung.toTag) (GrundverkehrFrist.beruehrt2020 kenntnis r)
      (endeAvgOderArt5 (plusTage GrundverkehrFrist.covidNeubeginn 14)) mitteilung)
  else none

/-- Kenntnis am Dienstag, 1. 6. 2027: rechnerisches Ende Dienstag, 15. 6. 2027 (rechtzeitig), am 16. 6. verspätet. Kenntnis am
    Samstag, 5. 6. 2027: Ende Samstag, 19. 6., Montag, 21. 6. rechtzeitig, Dienstag verspätet. -/
theorem hgg_mitteilung_grenzen :
    mitteilungInHoechstfrist ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = some ja ∧
    mitteilungInHoechstfrist ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ = some nein ∧
    mitteilungInHoechstfrist ⟨2027, 6, 5⟩ ⟨2027, 6, 19⟩ = some ja ∧
    mitteilungInHoechstfrist ⟨2027, 6, 5⟩ ⟨2027, 6, 21⟩ = some ja ∧
    mitteilungInHoechstfrist ⟨2027, 6, 5⟩ ⟨2027, 6, 22⟩ = some nein ∧
    mitteilungInHoechstfrist ⟨2009, 12, 1⟩ ⟨2009, 12, 2⟩ = none := by decide +kernel

/-- **COVID-19:** Kenntnis am 15. März 2020: bis 15. Mai offen, danach nein; Kenntnis am 2. März 2020: nicht berührt. Eine Mitteilung vor
    der Kenntnis ist unmöglich. -/
example : mitteilungInHoechstfrist ⟨2020, 3, 15⟩ ⟨2020, 4, 15⟩ = some offen ∧
    mitteilungInHoechstfrist ⟨2020, 3, 15⟩ ⟨2020, 5, 15⟩ = some offen ∧ mitteilungInHoechstfrist ⟨2020, 3, 15⟩ ⟨2020, 5, 16⟩ = some nein ∧
    mitteilungInHoechstfrist ⟨2020, 3, 2⟩ ⟨2020, 3, 18⟩ = some nein ∧ mitteilungInHoechstfrist ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = none ∧
    mitteilungInHoechstfrist ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = some ja := by decide +kernel

/-- § 34 Abs 1 (Satz 2 und 3): nach Antritt auch bei der militärischen Dienststelle, die das Heerespersonalamt unverzüglich
    zu informieren hat.
    @key 20001214/p34/abs1/satz2
    @key 20001214/p34/abs1/satz3 -/
def mitteilungsstellen (angetreten : Bool) : List String := einbringungsstellen angetreten

/-! ## § 49b: Betriebliche Vorsorge -/

/-- Die Beträge eines Monats (Cent), aus denen § 49b den Beitrag bemisst. -/
structure Vorsorgebasis where
  monatsgeld : Nat
  einsatzmonatsgeld : Nat
  dienstgradzulage : Nat
  anerkennungspraemie : Nat
  monatspraemie : Nat
  ausbildungspraemie : Nat
  journaldienstverguetung : Nat
  auslandsuebungszulage : Nat
  deriving DecidableEq, Repr

def Vorsorgebasis.summe (b : Vorsorgebasis) : Nat :=
  b.monatsgeld + b.einsatzmonatsgeld + b.dienstgradzulage + b.anerkennungspraemie + b.monatspraemie + b.ausbildungspraemie +
    b.journaldienstverguetung + b.auslandsuebungszulage

/-- § 49b (Satz 1): Beitrag des Bundes (Cent) an die BV-Kasse: 1,53 vH der Summe, nur im Ausbildungsdienst ab dem 13. Monat.
    `ausbildungsdienstSeit` ist auch bei einem anschließenden Aufschubpräsenzdienst der Beginn des Ausbildungsdienstes
    (§ 52), sonst `none` für andere Wehrdienste. `none` auch für einen Stichtag vor Dienstbeginn.
    @key 20001214/p49b/t1/satz1 -/
def vorsorgebeitrag (stichtag : Datum) (ausbildungsdienstSeit : Option Datum) (b : Vorsorgebasis) : Option Nat :=
  if Gesundheit.vorDienstbeginn stichtag ausbildungsdienstSeit then none
  else ab seit2021 stichtag (match ausbildungsdienstSeit with
    | none => 0
    | some a => if le (Gesundheit.dreizehnterMonat a) stichtag then rundeKaufm (153 * b.summe) 10000 else 0)

/-- § 49b (Satz 3): Besteht noch ein aufrechtes Dienstverhältnis aus der Zeit davor, fließen die Beiträge an die BV-Kasse des
    letzten Arbeitgebers, sonst an die für den Bund zuständige.
    @key 20001214/p49b/t1/satz3 -/
def bvKasse (stichtag : Datum) (aufrechtesDienstverhaeltnis : Bool) : Option String :=
  ab seit2021 stichtag (if aufrechtesDienstverhaeltnis then "BV-Kasse des letzten Arbeitgebers" else "BV-Kasse des Bundes")

theorem vorsorgebeitrag_monoton (s : Datum) (a : Option Datum) (x y : Vorsorgebasis) (h : x.summe ≤ y.summe) (n m : Nat)
    (hx : vorsorgebeitrag s a x = some n) (hy : vorsorgebeitrag s a y = some m) : n ≤ m := by
  unfold vorsorgebeitrag at hx hy
  split at hx
  · cases hx
  rename_i hv
  rw [ite_eq_right hv] at hy
  unfold ab at hx hy
  split at hx
  · rename_i hs
    rw [ite_eq_left hs] at hy
    cases hx; cases hy
    cases a with
    | none => exact Nat.le_refl _
    | some a =>
      simp only
      split
      · exact HGG.Familienunterhalt.rundeKaufm_mono _ _ _ (Nat.mul_le_mul_left _ h)
      · exact Nat.le_refl _
  · cases hx

/-- Muster: 1 000 Euro Basis ab dem 13. Monat: 15,30 Euro Beitrag; am letzten Tag des zwölften Monats noch nichts. -/
example : vorsorgebeitrag ⟨2027, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 1530 ∧
    vorsorgebeitrag ⟨2027, 3, 1⟩ (some ⟨2026, 3, 2⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 0 ∧
    vorsorgebeitrag ⟨2027, 3, 2⟩ none ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 0 ∧
    vorsorgebeitrag ⟨2029, 2, 28⟩ (some ⟨2028, 2, 29⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 0 ∧
    vorsorgebeitrag ⟨2029, 3, 1⟩ (some ⟨2028, 2, 29⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 1530 ∧
    vorsorgebeitrag ⟨2021, 7, 31⟩ (some ⟨2020, 3, 2⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = none ∧
    vorsorgebeitrag ⟨2026, 3, 1⟩ (some ⟨2026, 3, 2⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = none ∧
    bvKasse ⟨2026, 7, 1⟩ true = some "BV-Kasse des letzten Arbeitgebers" := by decide +kernel

/-! ## § 50: Strafbestimmung -/

/-- Die Verhaltensweisen, die § 50 erfasst. -/
inductive Pflichtverletzung where
  /-- Pflicht des § 33 Abs 4 (Bestätigungen des Arbeitgebers) verletzt. -/
  | bestaetigung
  /-- Mitteilungspflicht des § 34 Abs 1 erster Satz verletzt. -/
  | mitteilung
  /-- Pflicht des § 43 Abs 5 verletzt. -/
  | antragsunterlagen
  /-- Unwahre oder unvollständige Angaben in den Fällen der §§ 33, 34 Abs 1 oder 43. -/
  | unwahreAngaben
  | keine
  deriving DecidableEq, Repr

/-- § 50: Höchststrafe (Cent) einer Verwaltungsübertretung. `some 0`, wenn keine Pflicht verletzt ist oder die Tat gerichtlich
    strafbar ist (dann ist es keine Verwaltungsübertretung nach § 50); `none`, wenn das offen ist oder der Stichtag vor dem
    1. 1. 2014 liegt.
    @key 20001214/p50/t1 -/
def hoechststrafe (stichtag : Datum) (v : Pflichtverletzung) (gerichtlichStrafbar : Wertung) : Option Nat :=
  if le seit2014 stichtag then
    match v, gerichtlichStrafbar with
    | .keine, _ => some 0
    | _, .nein => some 70000
    | _, .ja => some 0
    | _, .offen => none
  else none

example : hoechststrafe ⟨2026, 7, 1⟩ .mitteilung nein = some 70000 ∧ hoechststrafe ⟨2026, 7, 1⟩ .unwahreAngaben ja = some 0 ∧
    hoechststrafe ⟨2026, 7, 1⟩ .bestaetigung offen = none ∧ hoechststrafe ⟨2026, 7, 1⟩ .keine nein = some 0 ∧
    hoechststrafe ⟨2013, 12, 31⟩ .mitteilung nein = none := by decide

/-! ## § 52: Aufschubpräsenzdienst -/

/-- § 52 (Satz 2): Gebührt neben der Grundvergütung das Einsatzmonatsgeld? Nur im Aufschubpräsenzdienst im Anschluss an den
    Grundwehrdienst während eines Einsatzes oder seiner unmittelbaren Vorbereitung. `none` vor dem 1. 8. 2021.
    @nicht-modelliert 20001214/p52/t1/satz1: Verweis auf die Ansprüche des aufgeschobenen Wehrdienstes; die Funktionen dieses Gesetzes
    nehmen dafür dessen Angaben entgegen (etwa den Beginn des Ausbildungsdienstes).
    @key 20001214/p52/t1/satz2 -/
def aufschubEinsatzgeld (stichtag : Datum) (nachGrundwehrdienst einsatzOderVorbereitung : Bool) : Option Bool :=
  ab seit2021 stichtag (nachGrundwehrdienst && einsatzOderVorbereitung)

/-- Ohne Einsatz oder ohne vorangegangenen Grundwehrdienst gibt es das Einsatzmonatsgeld nach § 52 nicht. -/
theorem aufschub_einsatzgeld (s : Datum) (h : le seit2021 s = true) (g e : Bool) :
    aufschubEinsatzgeld s g e = some (g && e) := by
  simp [aufschubEinsatzgeld, ab, h]

example : aufschubEinsatzgeld ⟨2026, 7, 1⟩ true true = some true ∧ aufschubEinsatzgeld ⟨2026, 7, 1⟩ false true = some false ∧
    aufschubEinsatzgeld ⟨2026, 7, 1⟩ true false = some false ∧ aufschubEinsatzgeld ⟨2021, 7, 31⟩ true true = none := by decide

/-- Erster Tag der Geltung des § 34. -/
example : mitteilungInHoechstfrist ⟨2010, 1, 1⟩ ⟨2010, 1, 2⟩ = some ja := by decide +kernel

/-- 100 000 Euro Basis: 1 530 Euro Beitrag. -/
example : vorsorgebeitrag ⟨2027, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨10000000, 0, 0, 0, 0, 0, 0, 0⟩ = some 153000 := by decide +kernel

end AustrianLawLean.HGG.Pflichten
