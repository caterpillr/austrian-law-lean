import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.BegruendungVerkuendung
import AustrianLawLean.WGG.AnerkennungAufbau

/-!
# Antrag, Zuständigkeit, Verfahren und Anerkennung (§§ 31 bis 34 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 31 (`NOR12148601`), § 32 (`NOR12148602`), § 33 (`NOR40216892`), § 34 (`NOR40080691`). Das RIS führt die Bestimmungen als Art. 1 § N.

Zitate:
* **§ 31 WGG:**
  * § 31 Satz 1: „Der Antrag auf Anerkennung einer Bauvereinigung als gemeinnützig ist beim Amt der Landesregierung einzubringen.“
  * § 31 Satz 2: „Dem Antrag sind die zur Beurteilung des Antrages erforderlichen Unterlagen, wie insbesondere der Auszug aus dem Firmenbuch, die beglaubigte Abschrift des Genossenschaftsvertrages (Gesellschaftsvertrag, Satzung) sowie die zur Beurteilung der wirtschaftlichen Verhältnisse erforderlichen Unterlagen anzuschließen.“
* **§ 32 WGG:**
  * § 32: „Örtlich zuständig ist jene Landesregierung, in deren Bereich die Bauvereinigung ihren Sitz hat.“
* **§ 33 WGG:**
  * § 33 Abs 1: „Bescheide nach den Bestimmungen dieses Bundesgesetzes haben schriftlich zu ergehen.“
  * § 33 Abs 2 Satz 1: „Partei ist die Bauvereinigung und im Verfahren gemäß den §§ 7 Abs. 4, 10a Abs. 1, 10b, 29 Abs. 3, 30, 34 und 35, 36 und 36b die Finanzbehörde, in deren Bereich die Bauvereinigung ihren Sitz hat.“
  * § 33 Abs 2 Satz 2: „In Verfahren gemäß den §§ 7 Abs. 4 und 10b ist dem Revisionsverband (§ 5), dem die Bauvereinigung angehört, Gelegenheit zur Äußerung zu geben.“
  * § 33 Abs 2 Satz 3: „In Verfahren gemäß den §§ 10a, 29 Abs. 3, 30, 34 bis 36 und 36b ist der Revisionsverband Partei.“
  * § 33 Abs 2 Satz 4: „Er hat das Recht verfahrensleitende Anträge zu stellen sowie Rechtsmittel zu ergreifen, einschließlich der Erhebung von Beschwerden an das Verwaltungsgericht sowie Revisionen, Fristsetzungsanträge oder Beschwerden an Gerichtshöfe des öffentlichen Rechts.“
  * § 33 Abs 2 Satz 5: „Der Revisionsverband ist zur Durchführung seiner Interessenvertretungsaufgabe insbesondere berufen, Stellungnahmen zu Gesetzesentwürfen und Gesetzesvorhaben zu erstatten.“
  * § 33 Abs 3 Satz 1: „Die Bauvereinigung ist verpflichtet, zur Beschleunigung der Entscheidung in jeder Weise beizutragen, insbesondere alle erforderlichen Unterlagen fristgerecht vorzulegen.“
  * § 33 Abs 3 Satz 2: „Soweit durch die nicht fristgerechte Vorlage das Verfahren schuldhaft verzögert wird, sind die daraus erwachsenden Kosten der Bauvereinigung aufzuerlegen.“
* **§ 34 WGG:**
  * § 34 Abs 1: „Eine Bauvereinigung ist auf ihren Antrag von der Landesregierung nach Anhörung der Finanzbehörde mit Bescheid als gemeinnützig anzuerkennen, wenn die Erfüllung der in diesem Bundesgesetz angeführten Voraussetzungen rechtlich und tatsächlich, insbesondere durch eine Verankerung im Genossenschaftsvertrag (Gesellschaftsvertrag, Satzung) gewährleistet ist.“
  * § 34 Abs 2: „Waren die Voraussetzungen für die Anerkennung bereits im Zeitpunkt der Antragstellung vorhanden, ist die Anerkennung mit Rücksicht auf diesen Zeitpunkt auszusprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, mit Text): „WGG §31“ (1 Treffer), „WGG §32“ (0), „WGG §33“ (1), „WGG §34“ (0). 0 Treffer heißt nur, dass im RIS
unter dieser Norm nichts verzeichnet ist. VwGH und VfGH nicht abgefragt.

Nicht übernommen:
* OGH **RS0125908** (unter „WGG §31“ und „WGG §33“ verzeichnet): Er handelt von § 2 Abs 2 und § 22 Abs 2 Z 4 WGG (Verfahren zur Überprüfung der
  Entgelte); zu den §§ 31 und 33 enthält sein Wortlaut nichts.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 33 Abs 2 Satz 1 nennt die Finanzbehörde für „34 und 35, 36 und 36b“, Satz 3 den Revisionsverband für „34 bis 36 und 36b“: Ob die Spanne den
  § 35a mit erfasst, ist eine Lesart; das Modell führt sie als Eingabe (`revisionsverband35a_lesart`). Für die Finanzbehörde sagt Satz 1 zu § 35a
  nichts.
* § 33 Abs 2 Satz 2 und 3: In den Verfahren nach § 7 Abs 4 und § 10b hat der Revisionsverband Gelegenheit zur Äußerung; dass er dort nicht Partei
  wäre, sagt der Text nicht ausdrücklich.
* § 31 sagt nicht, was bei Einbringung an anderer Stelle geschieht (allgemeines Verfahrensrecht, hier nicht geprüft).

## Befunde

* **Anerkennung (`anerkennung34_grenzen`, `anerkennung34_folgt_1`):** nur auf Antrag, nach Anhörung der Finanzbehörde, mit den Rechtsformen und
  dem Inlandssitz des § 1 Abs 1; „insbesondere durch eine Verankerung im Genossenschaftsvertrag“ ist ein Beispiel, keine Voraussetzung.
* **Kosten der Verzögerung (`kosten33_grenzen`):** nur „soweit“ durch die nicht fristgerechte Vorlage schuldhaft verzögert wurde.

**Annahmen:** Gewährleistung, Verzögerung und Verschulden sind Wertungen. Die Finanzbehörde, der Revisionsverband und die Bauvereinigung, die ein Satz
nennt, sind Eingaben (ob es die genannte ist). Die Frist nach § 33 Abs 3 ist von der Behörde gesetzt (Eingabe) und läuft nach § 33 Abs 2 AVG
(Verschiebung an freien Tagen); das AVG als Rahmen ist eine Annahme. `vorgelegt` ist der nach § 33 Abs 3 AVG maßgebliche Tag (die Tage des Postlaufs werden nicht gerechnet, sondern sind vor der Eingabe zu berücksichtigen). Die Bescheidform richtet sich nach § 62 Abs 1 AVG mit § 33 Abs 1 WGG.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 78 Mutanten, 66 gültig, 63 getötet, 3 überlebt, 12 ungültig. Alle Überlebenden sind gleichwertig: Vertauschungen der Argumente des Vergleichs in `antragRichtigEingebracht31` und der Operanden von `Wertung.und` in `mitwirkungErfuellt33` und `kostenTatbestand33`.

## Nicht modelliert

* Die Wirkung einer Einbringung bei einer anderen Stelle und der Inhalt der Anhörung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31–34 WGG | `antrag31_faelle`, `partei33_tabelle`, `revisionsverband35a_lesart`, `kosten33_grenzen`, `anerkennung34_grenzen`, `rueckwirkung34_faelle`

namespace AustrianLawLean.WGG.AnerkennungVerfahren

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.AVG.BegruendungVerkuendung (Form formZulaessig)
open AustrianLawLean.WGG.AnerkennungAufbau (Rechtsform anerkennung1)

/-! ## §§ 31 und 32: Antrag und örtliche Zuständigkeit -/

/-- § 32: Örtlich zuständig ist die Landesregierung, in deren Bereich die Bauvereinigung ihren Sitz hat.

    @key p32/t1 -/
def zustaendig32 (landesregierung sitz : Bundesland) : Bool := landesregierung == sitz

/-- Wo ein Antrag eingebracht wird. -/
inductive Stelle31 where
  | amtDerLandesregierung (land : Bundesland)
  | sonstigeStelle
  deriving DecidableEq, Repr

/-- § 31 Satz 1 mit § 32: Ist der Antrag beim Amt der (zuständigen) Landesregierung eingebracht, wie es der Satz verlangt? Über die Folge eines
    anderen Wegs sagt der Satz nichts.

    @key p31/t1/satz1 -/
def antragRichtigEingebracht31 (s : Stelle31) (sitz : Bundesland) : Bool :=
  match s with
  | .amtDerLandesregierung l => zustaendig32 l sitz
  | .sonstigeStelle => false

/-- § 31 Satz 2: die ausdrücklich genannten Unterlagen („wie insbesondere“). -/
inductive Unterlage31 where
  | firmenbuchauszug
  | beglaubigteAbschriftVertrag
  | wirtschaftlicheVerhaeltnisse
  deriving DecidableEq, Repr

/-- Die genannten Unterlagen. -/
def unterlagen31 : List Unterlage31 := [.firmenbuchauszug, .beglaubigteAbschriftVertrag, .wirtschaftlicheVerhaeltnisse]

/-- § 31 Satz 2: die genannten Unterlagen, die fehlen. -/
def fehlendeUnterlagen31 (vorhanden : List Unterlage31) : List Unterlage31 := unterlagen31.filter (fun u => !vorhanden.contains u)

/-- § 31 Satz 2: Sind dem Antrag die erforderlichen Unterlagen angeschlossen? Die genannten sind erforderlich; ob noch weitere erforderlich waren und
    beiliegen, ist eine Wertung.

    @key p31/t1/satz2 -/
def beilagenVollstaendig31 (vorhanden : List Unterlage31) (weitereErforderlicheBeigelegt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (fehlendeUnterlagen31 vorhanden).isEmpty) weitereErforderlicheBeigelegt

/-! ## § 33 Abs 1: Form -/

/-- § 33 Abs 1 mit § 62 Abs 1 AVG (`AVG.BegruendungVerkuendung.formZulaessig`): Bescheide ergehen schriftlich.

    @key p33/abs1 -/
def bescheidFormGewahrt33 (f : Form) : Bool := formZulaessig (some .schriftlich) f

/-- Ein Akt, für den der Text einen Bescheid verlangt: ohne Bescheid oder mit nur mündlichem Bescheid ist die Form nicht gewahrt; mit
    schriftlichem ist über die übrigen Voraussetzungen noch nichts gesagt. -/
def nurMitBescheid33 : Option Form → Wertung
  | none => .nein
  | some f => if bescheidFormGewahrt33 f then .offen else .nein

/-! ## § 33 Abs 2: Parteien, Äußerung, Rechte des Revisionsverbandes -/

/-- Verfahren nach dem WGG, nach den in § 33 Abs 2 genannten Bestimmungen. `p10aSonst`: ein Verfahren nach § 10a außerhalb des Abs 1. -/
inductive Verfahren33 where
  | p7Abs4 | p10aAbs1 | p10aSonst | p10b | p29Abs3 | p30 | p34 | p35 | p35a | p36 | p36b | sonstiges
  deriving DecidableEq, Repr

/-- Wer in einem Verfahren auftritt. -/
inductive Stelle33 where
  | bauvereinigung | finanzbehoerde | revisionsverband
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 1: die für die Finanzbehörde genannten Verfahren (ohne § 35a). -/
def finanzbehoerdeGenannt33 : Verfahren33 → Bool
  | .p7Abs4 | .p10aAbs1 | .p10b | .p29Abs3 | .p30 | .p34 | .p35 | .p36 | .p36b => true
  | _ => false

/-- § 33 Abs 2 Satz 3: Parteistellung des Revisionsverbandes („§§ 10a, 29 Abs. 3, 30, 34 bis 36 und 36b“). Ob die Spanne „34 bis 36“ den § 35a
    erfasst, ist eine Lesart (Eingabe). -/
def revisionsverbandPartei33 (v : Verfahren33) (spanneErfasst35a : Wertung) : Wertung :=
  match v with
  | .p10aAbs1 | .p10aSonst | .p29Abs3 | .p30 | .p34 | .p35 | .p36 | .p36b => .ja
  | .p35a => if spanneErfasst35a = .ja then .ja else .offen
  | _ => .offen

/-- § 33 Abs 2 Satz 1 und 3: Ist die Stelle Partei? `dieGenannte`: Es ist die betroffene Bauvereinigung, die Finanzbehörde ihres Sitzes bzw. der
    Revisionsverband, dem sie angehört. Wo die Sätze nichts sagen, ist das Ergebnis offen.

    @key p33/abs2/satz1 p33/abs2/satz3 -/
def partei33 (s : Stelle33) (v : Verfahren33) (dieGenannte : Bool) (spanneErfasst35a : Wertung := .offen) : Wertung :=
  if !dieGenannte then .offen
  else match s with
    | .bauvereinigung => .ja
    | .finanzbehoerde => if finanzbehoerdeGenannt33 v then .ja else .offen
    | .revisionsverband => revisionsverbandPartei33 v spanneErfasst35a

/-- § 33 Abs 2 Satz 2: Gelegenheit zur Äußerung des Revisionsverbandes, dem die Bauvereinigung angehört, in Verfahren nach § 7 Abs 4 und § 10b.

    @key p33/abs2/satz2 -/
def gelegenheitZurAeusserung33 (v : Verfahren33) (angehoert : Bool) : Wertung :=
  if angehoert && (v == .p7Abs4 || v == .p10b) then .ja else .offen

/-- Die in § 33 Abs 2 Satz 4 genannten Befugnisse. -/
inductive Befugnis33 where
  | verfahrensleitendeAntraege | rechtsmittel | beschwerdeVerwaltungsgericht | revision | fristsetzungsantrag | beschwerdeHoechstgericht
  | andere
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 4: Als Partei (Satz 3) hat der Revisionsverband diese Befugnisse; zu anderen und außerhalb der Parteistellung sagt der Satz
    nichts.

    @key p33/abs2/satz4 -/
def verbandBefugt33 (v : Verfahren33) (angehoert : Bool) (spanneErfasst35a : Wertung) (b : Befugnis33) : Wertung :=
  if b = .andere then .offen else partei33 .revisionsverband v angehoert spanneErfasst35a

/-- Wozu § 33 Abs 2 Satz 5 den Revisionsverband beruft. -/
inductive Stellungnahme33 where
  | gesetzesentwurf | gesetzesvorhaben | andereAufgabe
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 5: „insbesondere“ Stellungnahmen zu Gesetzesentwürfen und Gesetzesvorhaben; andere Aufgaben sind damit nicht ausgeschlossen.

    @key p33/abs2/satz5 -/
def stellungnahmeBerufen33 : Stellungnahme33 → Wertung
  | .gesetzesentwurf | .gesetzesvorhaben => .ja
  | .andereAufgabe => .offen

/-! ## § 33 Abs 3: Mitwirkung und Kosten -/

/-- Ist die Vorlage fristgerecht? Die Frist läuft bis zum rechnerischen Ende `fristende`, an freien Tagen verschoben (§ 33 Abs 2 AVG). Ist noch
    nichts vorgelegt und läuft die Frist am `stichtag`, ist die Frage offen, nach ihrem Ende verneint. -/
def fristgerecht33 (k : Fristkalender) (fristende : Datum) (vorgelegt : Option Datum) (stichtag : Datum) : Wertung :=
  let ende := Regel.avg33.ende k (Datum.toTag fristende)
  match vorgelegt with
  | some d => ende.rechtzeitig (Datum.toTag d)
  | none => if ende.spaet < Datum.toTag stichtag then .nein else .offen

/-- § 33 Abs 3 Satz 1: in jeder Weise zur Beschleunigung beitragen, „insbesondere“ fristgerecht vorlegen; der übrige Beitrag ist eine Wertung.

    @key p33/abs3/satz1 -/
def mitwirkungErfuellt33 (k : Fristkalender) (fristende : Datum) (vorgelegt : Option Datum) (stichtag : Datum)
    (sonstigerBeitrag : Wertung) : Wertung :=
  Wertung.und (fristgerecht33 k fristende vorgelegt stichtag) sonstigerBeitrag

/-- Der Sachverhalt zu § 33 Abs 3 Satz 2. -/
structure Vorlage33 where
  fristende : Datum
  vorgelegt : Option Datum
  verfahrenVerzoegert : Wertung := .offen
  schuldhaft : Wertung := .offen
  kostenGesamtCent : Nat
  kostenAusVerzoegerungCent : Nat

/-- § 33 Abs 3 Satz 2: nicht fristgerecht vorgelegt, dadurch das Verfahren verzögert, und schuldhaft. -/
def kostenTatbestand33 (k : Fristkalender) (x : Vorlage33) (stichtag : Datum) : Wertung :=
  Wertung.und (Wertung.nicht (fristgerecht33 k x.fristende x.vorgelegt stichtag)) (Wertung.und x.verfahrenVerzoegert x.schuldhaft)

/-- § 33 Abs 3 Satz 2: aufzuerlegende Kosten in Cent, „soweit“ sie aus der Verzögerung erwachsen (höchstens die Gesamtkosten); `none`: offen.

    @key p33/abs3/satz2 -/
def kostenAufzuerlegen33 (k : Fristkalender) (x : Vorlage33) (stichtag : Datum) : Option Nat :=
  match kostenTatbestand33 k x stichtag with
  | .ja => some (min x.kostenAusVerzoegerungCent x.kostenGesamtCent)
  | .nein => some 0
  | .offen => none

/-! ## § 34: Anerkennung -/

/-- Folge des § 34 Abs 1. -/
inductive Anerkennung34 where
  | anzuerkennen
  | erstNachAnhoerung
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Der Antrag auf Anerkennung. -/
structure Antrag34 where
  beantragt : Bool
  finanzbehoerdeAngehoert : Bool
  form : Rechtsform
  sitzInland : Bool
  rechtlichGewaehrleistet : Wertung := .offen
  tatsaechlichGewaehrleistet : Wertung := .offen

/-- § 34 Abs 1: auf Antrag, nach Anhörung der Finanzbehörde, mit Bescheid anzuerkennen, wenn die Voraussetzungen rechtlich und tatsächlich
    gewährleistet sind; Rechtsform und Sitz nach § 1 Abs 1 (`AnerkennungAufbau.anerkennung1`). Die Verankerung im Vertrag ist ein Beispiel
    („insbesondere“) und keine eigene Voraussetzung. Der Satz ist eine hinreichende Bedingung.

    @key p34/abs1 -/
def anerkennung34 (a : Antrag34) : Anerkennung34 :=
  if !a.beantragt then .nichtGeregelt
  else match anerkennung1 a.form a.sitzInland (Wertung.und a.rechtlichGewaehrleistet a.tatsaechlichGewaehrleistet) with
    | .anzuerkennen => if a.finanzbehoerdeAngehoert then .anzuerkennen else .erstNachAnhoerung
    | .nichtGeregelt => .nichtGeregelt
    | .offen => .offen

/-- Der Zeitpunkt, auf den die Anerkennung bezogen wird. -/
inductive Rueckwirkung34 where
  | abAntragstag (tag : Datum)
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Waren die Voraussetzungen schon bei der Antragstellung vorhanden, ist die Anerkennung auf diesen Zeitpunkt auszusprechen; sonst sagt
    der Absatz nichts. Fehlt nur die Anhörung nach Abs 1, ist offen, worauf die spätere Anerkennung bezogen wird.

    @key p34/abs2 -/
def rueckwirkung34 (a : Antrag34) (vorhandenBeiAntrag : Wertung) (antragstag : Datum) : Rueckwirkung34 :=
  match anerkennung34 a with
  | .anzuerkennen =>
    match vorhandenBeiAntrag with
    | .ja => .abAntragstag antragstag
    | .nein => .nichtGeregelt
    | .offen => .offen
  | .erstNachAnhoerung | .offen => .offen
  | .nichtGeregelt => .nichtGeregelt

/-! ## Sätze -/

/-- Ein vollständiger Antrag zum Testen. -/
def musterAntrag34 : Antrag34 := ⟨true, true, .genossenschaft, true, .ja, .ja⟩

/-- Antrag: nur beim Amt der Landesregierung des Sitzes; jede genannte Unterlage fehlt einzeln. -/
theorem antrag31_faelle :
    antragRichtigEingebracht31 (.amtDerLandesregierung .wien) .wien = true ∧
    antragRichtigEingebracht31 (.amtDerLandesregierung .tirol) .wien = false ∧ antragRichtigEingebracht31 .sonstigeStelle .wien = false ∧
    zustaendig32 .salzburg .salzburg = true ∧ zustaendig32 .salzburg .tirol = false ∧
    beilagenVollstaendig31 unterlagen31 .ja = .ja ∧ beilagenVollstaendig31 unterlagen31 .offen = .offen ∧
    beilagenVollstaendig31 unterlagen31 .nein = .nein ∧
    beilagenVollstaendig31 [.beglaubigteAbschriftVertrag, .wirtschaftlicheVerhaeltnisse] .ja = .nein ∧
    beilagenVollstaendig31 [.firmenbuchauszug, .wirtschaftlicheVerhaeltnisse] .ja = .nein ∧
    beilagenVollstaendig31 [.firmenbuchauszug, .beglaubigteAbschriftVertrag] .ja = .nein ∧
    fehlendeUnterlagen31 [.firmenbuchauszug] = [.beglaubigteAbschriftVertrag, .wirtschaftlicheVerhaeltnisse] := by decide

/-- Schriftform: die mündliche Form genügt nie; ohne Bescheid nicht. -/
theorem form33_faelle :
    bescheidFormGewahrt33 .schriftlich = true ∧ bescheidFormGewahrt33 .muendlich = false ∧ nurMitBescheid33 none = .nein ∧
    nurMitBescheid33 (some .muendlich) = .nein ∧ nurMitBescheid33 (some .schriftlich) = .offen := by decide

/-- Parteien je Verfahren: Bauvereinigung immer, Finanzbehörde und Revisionsverband in den genannten. -/
theorem partei33_tabelle :
    (∀ v, partei33 .bauvereinigung v true = .ja) ∧
    ([.p7Abs4, .p10aAbs1, .p10aSonst, .p10b, .p29Abs3, .p30, .p34, .p35, .p35a, .p36, .p36b, .sonstiges].map
      (fun v => partei33 .finanzbehoerde v true)) =
      [.ja, .ja, .offen, .ja, .ja, .ja, .ja, .ja, .offen, .ja, .ja, .offen] ∧
    ([.p7Abs4, .p10aAbs1, .p10aSonst, .p10b, .p29Abs3, .p30, .p34, .p35, .p36, .p36b, .sonstiges].map
      (fun v => partei33 .revisionsverband v true)) =
      [.offen, .ja, .ja, .offen, .ja, .ja, .ja, .ja, .ja, .ja, .offen] ∧
    partei33 .bauvereinigung .p34 false = .offen ∧ partei33 .finanzbehoerde .p34 false = .offen ∧
    partei33 .revisionsverband .p34 false = .offen := by
  refine ⟨fun v => by cases v <;> decide, ?_⟩
  decide

/-- § 35a: Die Parteistellung des Revisionsverbandes hängt an der Lesart der Spanne „34 bis 36“; die Finanzbehörde ist nicht genannt. -/
theorem revisionsverband35a_lesart :
    partei33 .revisionsverband .p35a true .ja = .ja ∧ partei33 .revisionsverband .p35a true .nein = .offen ∧
    partei33 .revisionsverband .p35a true = .offen ∧ partei33 .finanzbehoerde .p35a true .ja = .offen := by decide

/-- Äußerung nur in § 7 Abs 4 und § 10b, nur für den Verband, dem die Bauvereinigung angehört; Befugnisse nur als Partei; Stellungnahmen. -/
theorem verband33_rechte :
    gelegenheitZurAeusserung33 .p7Abs4 true = .ja ∧ gelegenheitZurAeusserung33 .p10b true = .ja ∧
    gelegenheitZurAeusserung33 .p10aAbs1 true = .offen ∧ gelegenheitZurAeusserung33 .p7Abs4 false = .offen ∧
    verbandBefugt33 .p30 true .offen .rechtsmittel = .ja ∧ verbandBefugt33 .p30 true .offen .andere = .offen ∧
    verbandBefugt33 .p30 false .offen .rechtsmittel = .offen ∧ verbandBefugt33 .p7Abs4 true .offen .rechtsmittel = .offen ∧
    verbandBefugt33 .p35a true .ja .revision = .ja ∧ stellungnahmeBerufen33 .gesetzesentwurf = .ja ∧
    stellungnahmeBerufen33 .gesetzesvorhaben = .ja ∧ stellungnahmeBerufen33 .andereAufgabe = .offen := by decide

/-- Fristende am Karsamstag 2026 (4. April): verschoben auf den 7. April; ohne Vorlage offen, solange die Frist läuft. -/
theorem frist33_grenzen :
    fristgerecht33 (argKalender .offen) ⟨2026, 4, 4⟩ (some ⟨2026, 4, 7⟩) ⟨2026, 5, 1⟩ = .ja ∧
    fristgerecht33 (argKalender .offen) ⟨2026, 4, 4⟩ (some ⟨2026, 4, 8⟩) ⟨2026, 5, 1⟩ = .nein ∧
    fristgerecht33 (argKalender .offen) ⟨2026, 4, 4⟩ none ⟨2026, 4, 7⟩ = .offen ∧
    fristgerecht33 (argKalender .offen) ⟨2026, 4, 4⟩ none ⟨2026, 4, 8⟩ = .nein ∧
    mitwirkungErfuellt33 (argKalender .offen) ⟨2026, 4, 4⟩ (some ⟨2026, 4, 7⟩) ⟨2026, 5, 1⟩ .ja = .ja ∧
    mitwirkungErfuellt33 (argKalender .offen) ⟨2026, 4, 4⟩ (some ⟨2026, 4, 7⟩) ⟨2026, 5, 1⟩ .nein = .nein ∧
    mitwirkungErfuellt33 (argKalender .offen) ⟨2026, 4, 4⟩ (some ⟨2026, 4, 8⟩) ⟨2026, 5, 1⟩ .ja = .nein := by decide +kernel

/-- Die Kosten: nur der aus der Verzögerung erwachsene Teil, nur bei allen drei Merkmalen; offen bleibt offen. -/
theorem kosten33_grenzen :
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, some ⟨2026, 4, 8⟩, .ja, .ja, 1000, 300⟩ ⟨2026, 5, 1⟩ = some 300 ∧
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, some ⟨2026, 4, 8⟩, .ja, .ja, 200, 300⟩ ⟨2026, 5, 1⟩ = some 200 ∧
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, some ⟨2026, 4, 7⟩, .ja, .ja, 1000, 300⟩ ⟨2026, 5, 1⟩ = some 0 ∧
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, some ⟨2026, 4, 8⟩, .nein, .ja, 1000, 300⟩ ⟨2026, 5, 1⟩ = some 0 ∧
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, some ⟨2026, 4, 8⟩, .ja, .nein, 1000, 300⟩ ⟨2026, 5, 1⟩ = some 0 ∧
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, some ⟨2026, 4, 8⟩, .ja, .offen, 1000, 300⟩ ⟨2026, 5, 1⟩ = none ∧
    kostenAufzuerlegen33 (argKalender .offen) ⟨⟨2026, 4, 4⟩, none, .ja, .ja, 1000, 300⟩ ⟨2026, 4, 7⟩ = none := by decide +kernel

/-- Anerkennung: Antrag, Anhörung, Rechtsform, Sitz und beide Gewährleistungen je einzeln. -/
theorem anerkennung34_grenzen :
    anerkennung34 musterAntrag34 = .anzuerkennen ∧ anerkennung34 { musterAntrag34 with beantragt := false } = .nichtGeregelt ∧
    anerkennung34 { musterAntrag34 with finanzbehoerdeAngehoert := false } = .erstNachAnhoerung ∧
    anerkennung34 { musterAntrag34 with form := .sonstige } = .nichtGeregelt ∧
    anerkennung34 { musterAntrag34 with sitzInland := false } = .nichtGeregelt ∧
    anerkennung34 { musterAntrag34 with rechtlichGewaehrleistet := .nein } = .nichtGeregelt ∧
    anerkennung34 { musterAntrag34 with tatsaechlichGewaehrleistet := .nein } = .nichtGeregelt ∧
    anerkennung34 { musterAntrag34 with tatsaechlichGewaehrleistet := .offen } = .offen := by decide

/-- Wer nach § 34 anzuerkennen ist, erfüllt auch die Voraussetzungen des § 1 Abs 1. -/
theorem anerkennung34_folgt_1 (a : Antrag34) (h : anerkennung34 a = .anzuerkennen) :
    anerkennung1 a.form a.sitzInland (Wertung.und a.rechtlichGewaehrleistet a.tatsaechlichGewaehrleistet) = .anzuerkennen := by
  unfold anerkennung34 at h
  split at h
  · cases h
  · split at h <;> simp_all

/-- Rückwirkung nur, wenn die Voraussetzungen schon bei der Antragstellung vorhanden waren und anzuerkennen ist. -/
theorem rueckwirkung34_faelle :
    rueckwirkung34 musterAntrag34 .ja ⟨2026, 1, 2⟩ = .abAntragstag ⟨2026, 1, 2⟩ ∧
    rueckwirkung34 musterAntrag34 .nein ⟨2026, 1, 2⟩ = .nichtGeregelt ∧ rueckwirkung34 musterAntrag34 .offen ⟨2026, 1, 2⟩ = .offen ∧
    rueckwirkung34 { musterAntrag34 with beantragt := false } .ja ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
    rueckwirkung34 { musterAntrag34 with finanzbehoerdeAngehoert := false } .ja ⟨2026, 1, 2⟩ = .offen ∧
    rueckwirkung34 { musterAntrag34 with form := .sonstige } .ja ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
    rueckwirkung34 { musterAntrag34 with rechtlichGewaehrleistet := .offen } .ja ⟨2026, 1, 2⟩ = .offen := by decide

end AustrianLawLean.WGG.AnerkennungVerfahren
