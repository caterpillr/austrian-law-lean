import AustrianLawLean.BMSVG.KassenAuswahl9

/-!
# Zuweisung einer Vorsorgekasse, wenn der Arbeitgeber nicht wählt (§ 27a BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 27a (`NOR40210214`).

Zitate:
* **§ 27a BMSVG:**
  * § 27a Abs 1 Satz 1: „Das Zuweisungsverfahren ist hinsichtlich jener Arbeitgeber unverzüglich einzuleiten, die binnen der Frist nach § 10 Abs. 1 oder gleichartigen österreichischen Rechtsvorschriften noch keinen Beitrittsvertrag mit einer BV-Kasse abgeschlossen haben oder für die noch kein Verfahren nach § 97 Abs. 2 ArbVG, § 9 Abs. 2 oder gleichartigen österreichischen Rechtsvorschriften bei der Schlichtungsstelle eingeleitet worden ist.“
  * § 27a Abs 1 Satz 2: „Der zuständige Träger der Krankenversicherung hat den Arbeitgeber schriftlich oder auf elektronischem Weg nach Maßgabe der vorhandenen technischen Möglichkeiten zur Auswahl einer BV-Kasse binnen drei Monaten nach der Zusendung des Schreibens beim Arbeitgeber unter gleichzeitigem Hinweis aufzufordern, dass im Fall der Nichtauswahl einer BV-Kasse binnen dieser Frist der Arbeitgeber einer BV-Kasse zugewiesen wird.“
  * § 27a Abs 2 Satz 1: „Wird binnen drei Monaten nach Zusendung des Schreibens nach Abs. 1 durch den Arbeitgeber ein Beitrittsvertrag mit der BV-Kasse abgeschlossen, endet das Zuweisungsverfahren.“
  * § 27a Abs 2 Satz 2: „Wird binnen dieser Frist bei der Schlichtungsstelle ein Antrag über die Auswahl der BV-Kasse eingebracht, wird der Ablauf dieser Frist gehemmt.“
  * § 27a Abs 2 Satz 3: „Der Arbeitgeber hat die Einleitung eines Verfahrens bei der Schlichtungsstelle dem Dachverband unverzüglich zu melden.“
  * § 27a Abs 3: „Hat der Arbeitgeber binnen der Frist nach Abs. 1 noch keinen Beitrittsvertrag mit einer BV-Kasse abgeschlossen, hat der Dachverband eine Zuweisung des Arbeitgebers zu einer BV-Kasse nach dem Zuweisungsmodus nach Abs. 4 und 5 vorzunehmen.“
  * § 27a Abs 4 Satz 1: „Am Zuweisungsverfahren haben alle konzessionierten BV-Kassen (§ 18 Abs. 1) teilzunehmen, es sei denn, seitens der Wirtschaftskammer Österreich werden dem Dachverband jährlich bis spätestens 30. November (Meldezeitpunkt) für das darauf folgende Jahr die am Zuweisungsverfahren teilnehmenden BV-Kassen bekannt gegeben, wobei die Anzahl der für die Teilnahme am Zuweisungsverfahren bekannt gegebenen BV-Kassen mindestens mehr als die Hälfte der konzessionierten BV-Kassen betragen muss.“
  * § 27a Abs 4 Satz 2: „Die BV-Kassen können ihre Teilnahme am Zuweisungsverfahren schriftlich bei der Wirtschaftskammer Österreich jährlich bis spätestens 15. November beantragen, wobei die fristgerecht beantragte Teilnahme von der Wirtschaftskammer Österreich nicht abgelehnt werden darf.“
  * § 27a Abs 4 Satz 3: „Der Antrag auf Teilnahme gilt unwiderruflich für das darauf folgende Jahr.“
  * § 27a Abs 4 Satz 4: „Der Wegfall der Konzession einer BV-Kasse ist hinsichtlich des Erfordernisses der Anzahl der teilnehmenden BV-Kassen nach dem zweiten Satz unbeachtlich.“
  * § 27a Abs 5 Satz 1: „Die Zuweisung der einzelnen Arbeitgeber hat nach dem folgenden Zuweisungsmodus entsprechend den zum Bilanzstichtag des vorangegangenen Geschäftsjahres bestehenden Marktanteilen der am Zuweisungsverfahren teilnehmenden BV-Kassen zu erfolgen, die nach der vom Dachverband festgestellten Anzahl der einer BV-Kasse zugeordneten Dienstgeberkontonummern zu bemessen sind: Der Dachverband hat eine Reihung aller zuzuweisenden Arbeitgeber nach dem Tag des jeweiligen Beginns des Arbeitsverhältnisses jenes Arbeitnehmers, für den der Arbeitgeber erstmalig Beiträge nach den §§ 6 oder 7 zu leisten hat, zu erstellen.“
  * § 27a Abs 5 Satz 2: „Innerhalb der Gruppe der Arbeitgeber mit demselben Datum des Beginns des Arbeitsverhältnisses ist zusätzlich eine Reihung nach den Dienstgeberkontonummern der Arbeitgeber vorzunehmen.“
  * § 27a Abs 5 Satz 3: „Die Zuweisung dieser Arbeitgeber zu den am Zuweisungsverfahren teilnehmenden BV-Kassen hat laufend nach der Reihung der Arbeitgeber auf die alphabetisch gereihten BV-Kassen prozentuell nach deren Marktanteilen in fiktiven Schritten zu jeweils 100 Arbeitgebern zu erfolgen.“
  * § 27a Abs 5 Satz 4: „Der Dachverband hat die BV-Kasse über die Zuweisung des Arbeitgebers zu informieren.“
  * § 27a Abs 6 Satz 1: „Dem Arbeitgeber ist im Fall der Zuweisung das Anbot der BV-Kasse zu einem Beitrittsvertrag nach § 11 oder gleichartigen österreichischen Rechtsvorschriften zu übermitteln.“
  * § 27a Abs 6 Satz 2: „Der Beitrittsvertrag kommt mit dem Zugang des Anbots der BV-Kasse beim Arbeitgeber zu Stande.“
  * § 27a Abs 6 Satz 3: „Das Anbot der BV-Kasse hat zu den gleichen Bedingungen wie für ihre sonst üblicherweise abgeschlossenen Beitrittsverträge mit anderen Arbeitgebern, insbesondere zu den gleichen Verwaltungskosten gemäß § 29 Abs. 2 Z 5, zu erfolgen.“
  * § 27a Abs 8 Satz 1: „Für den Beitrittsvertrag nach Abs. 6 gelten § 12 Abs. 2 oder gleichartige österreichische Rechtsvorschriften mit der Maßgabe, dass die Frist für die Kündigung des Beitrittsvertrags drei Monate beträgt.“
  * § 27a Abs 8 Satz 2: „Dies gilt nur für die Kündigung des Beitrittsvertrags zum nächsten oder übernächsten Bilanzstichtag nach dem zu Stande kommen des Beitrittsvertrags.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln

* § 73 Abs 4: § 27a in der Fassung BGBl. I Nr. 36/2005 ab 1. Juli 2005. Vorher sagt das Modell nichts.
* § 73 Abs 29: § 27a Abs 7 (Feststellung der Identität des zugewiesenen Arbeitgebers, `NOR40094111`)
  ist mit Ablauf des 31. Dezember 2016 außer Kraft getreten.
* § 73 Abs 33: Abs 2 bis 5 nennen ab 1. Jänner 2020 den Dachverband statt des Hauptverbandes.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Rechtssätze: `BMSVG §27a` 0 Treffer;
Entscheidungstexte `Vorsorgekasse Zuweisung Arbeitgeber` 1 Treffer (OLG Linz 11Rs102/24k, zum
IESG, nicht zur Zuweisung). VwGH: `BMSVG §27a` 0 Treffer. VfGH: Normsuche `BMSVG` 0 Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Abs 1 Satz 1 leitet das Verfahren ein für Arbeitgeber ohne Vertrag binnen der Frist „oder“ für die
  noch kein Verfahren vor der Schlichtungsstelle eingeleitet ist. Wörtlich genommen träfe die zweite
  Alternative auch Arbeitgeber, deren Frist noch läuft. Das Modell liest mit § 10 Abs 1 und Abs 3
  Satz 3: die Frist ist jedenfalls abgelaufen und es gibt keinen Vertrag (`einleiten`). Nur bei einem
  erst nach Fristende eingebrachten Antrag gehen die Lesarten auseinander (`offen`).
* Die drei Monate laufen „nach der Zusendung des Schreibens beim Arbeitgeber“: ab Absendung oder ab
  Zugang? Das Modell rechnet beides und gibt `offen`, wenn die Antworten abweichen.
* Abs 4 Satz 4 verweist auf das Erfordernis „der Anzahl der teilnehmenden BV-Kassen nach dem zweiten
  Satz“; die Mindestzahl steht in Satz 1 (Satz 2 regelt den Antrag). So schon in BGBl. I Nr. 36/2005.
* § 10 Abs 3 verweist weiterhin auf § 27a Abs 6 und 7, obwohl Abs 7 seit 2017 aufgehoben ist.

## Befunde

* **Ohne Unterschrift (`bmsvg_zuweisung_ab_zugang`):** Der Vertrag kommt mit dem Zugang des
  Anbots zustande.
* **Die neue Kasse kann man anfangs schneller wieder kündigen (`bmsvg_zuweisung_kuendigung`):** drei
  statt sechs Monate, aber nur zum nächsten oder übernächsten Bilanzstichtag.
* **Mehr als die Hälfte heißt mehr als die Hälfte (`bmsvg_mehr_als_haelfte`).**
* **Läuft die Schlichtung noch, gibt es keine Zuweisung (`bmsvg_laufende_schlichtung_hemmt`):** Die
  Frist ist gehemmt, solange das Verfahren läuft.

**Annahmen:** Der Bilanzstichtag ist der 31. Dezember (§ 40 Abs 1). Fristen für Erklärungen
(Vertragsabschluss, Meldungen der Kassen) rücken am freien Tag (`inFrist`); die Rückwärtsfrist der
Kündigung rückt nicht (wie in `BMSVG.KassenAuswahl9`). Das Ende der Sechsmonatsfrist und die Hemmung
kommen aus `BMSVG.KassenAuswahl9`. Ein laufendes Verfahren vor der Schlichtungsstelle lässt das
Ergebnis nach dem ungehemmten Ende offen. Für freie Dienstverhältnisse gilt § 10 Abs 2 nicht (§ 1 Abs 1a
Z 2); `fristEnde` rechnet nur für Arbeitsverhältnisse.

## Nicht modelliert

* @nicht-modelliert p27a/abs1/satz2: Form und Inhalt der Aufforderung durch den
  Krankenversicherungsträger (die Frist steht in `aufforderungRechtzeitig`).
* @nicht-modelliert p27a/abs2/satz3: Meldung des Schlichtungsverfahrens an den Dachverband, ohne genannte Folge.
* @nicht-modelliert p27a/abs4/satz4: Der Wegfall einer Konzession ändert die Mindestzahl nicht; das Modell
  rechnet mit der Zahl bei der Meldung.
* @nicht-modelliert p27a/abs5/satz4: Information der Kasse über die Zuweisung.
* @nicht-modelliert p27a/abs6/satz4: Nur ein Vermerk des RIS, dass Abs 7 aufgehoben ist; keine Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27a BMSVG | `bmsvg_zuweisung_ab_zugang`, `bmsvg_zuweisung_kuendigung`, `bmsvg_mehr_als_haelfte`, `bmsvg_aufforderung_lesarten`, `bmsvg_laufende_schlichtung_hemmt`, `bmsvg_unmoegliche_tage_offen`

namespace AustrianLawLean.BMSVG.KassenZuweisung27a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.BMSVG.KassenAuswahl9 (beitrittsfristEnde ablaufNachHemmung beendigungWirksam)

/-- Ab diesem Tag gilt § 27a (§ 73 Abs 4). -/
def geltungAb : Datum := ⟨2005, 7, 1⟩

/-- Stand eines Verfahrens vor der Schlichtungsstelle. -/
inductive Schlichtung where
  | keines
  | laeuft (antrag : Datum)
  | beendet (antrag ende : Datum)
  deriving DecidableEq, Repr

/-- Ob die Tage zum Tag `heute` passen. -/
def tageMoeglich (heute : Datum) (vertrag : Option Datum) (s : Schlichtung) : Bool :=
  (match vertrag with
    | some v => Datum.le v heute
    | none => true) &&
  (match s with
    | .keines => true
    | .laeuft antrag => Datum.le antrag heute
    | .beendet antrag fertig => Datum.le antrag fertig && Datum.le fertig heute)

/-- § 27a Abs 1 und § 10: Ist das Verfahren einzuleiten? Ja, wenn die (um die Hemmung verlängerte)
    Sechsmonatsfrist ohne Vertrag abgelaufen ist und kein Verfahren läuft. `vertrag`: Tag des
    Beitrittsvertrags. Ein Antrag nach Fristende hemmt nicht; die Lesarten des „oder“ gehen dann
    auseinander (`offen`). Vor dem 1. Juli 2005 und bei unmöglichen Eingaben (Vertrag oder Antrag nach
    `heute`, Ende des Verfahrens vor dem Antrag oder nach `heute`): `offen`.
    @key p27a/abs1/satz1 -/
def einleiten (k : Fristkalender) (beginn heute : Datum) (vertrag : Option Datum) (s : Schlichtung) : Wertung :=
  if heute.lt geltungAb || !tageMoeglich heute vertrag s then .offen else
  let ende := beitrittsfristEnde beginn
  match s with
  | .keines => Wertung.nicht (inFrist k ende (vertrag.getD heute))
  | .laeuft antrag =>
    if Datum.le antrag ende then .nein
    else match vertrag with
      | some v => Wertung.nicht (inFrist k ende v)
      | none => .offen
  | .beendet antrag fertig => Wertung.nicht (inFrist k (ablaufNachHemmung ende antrag fertig) (vertrag.getD heute))

/-- Die drei Monate ab dem Tag `start`, bei einem Antrag an die Schlichtungsstelle innerhalb der
    Frist um die Verfahrensdauer verlängert (§ 27a Abs 2 Satz 2). -/
def aufforderungsFristEnde (start : Datum) (verfahren : Option (Datum × Datum)) : Datum :=
  let ende := start.plusMonate 3
  match verfahren with
  | none => ende
  | some (antrag, fertig) => ablaufNachHemmung ende antrag fertig

/-- Ob der Vertrag am Tag `abschluss` rechtzeitig kommt, wenn die drei Monate am Tag `start`
    begonnen haben. Läuft das Verfahren vor der Schlichtungsstelle noch (Antrag innerhalb der Frist),
    ist der Ablauf gehemmt: nach dem ungehemmten Ende `offen`. -/
def inAufforderungsfrist (k : Fristkalender) (start abschluss : Datum) : Schlichtung → Wertung
  | .keines => inFrist k (aufforderungsFristEnde start none) abschluss
  | .laeuft antrag =>
    let w := inFrist k (aufforderungsFristEnde start none) abschluss
    if Datum.le antrag (aufforderungsFristEnde start none) && w != .ja then .offen else w
  | .beendet antrag fertig => inFrist k (aufforderungsFristEnde start (some (antrag, fertig))) abschluss

/-- § 27a Abs 1 Satz 2 und Abs 2 Satz 1 und 2: Kommt der Vertrag „binnen drei Monaten nach Zusendung“
    zustande? Beide Lesarten (ab Absendung, ab Zugang); verschieden: `offen`. `verfahren`: Stand des
    Verfahrens vor der Schlichtungsstelle. `none`: Zugang vor Absendung oder vor dem 1. Juli 2005.
    @key p27a/abs2/satz1
    @key p27a/abs2/satz2 -/
def aufforderungRechtzeitig (k : Fristkalender) (abgesendet zugegangen : Datum)
    (verfahren : Schlichtung) (abschluss : Datum) : Option Wertung :=
  if zugegangen.lt abgesendet || abgesendet.lt geltungAb then none else
  let a := inAufforderungsfrist k abgesendet abschluss verfahren
  let z := inAufforderungsfrist k zugegangen abschluss verfahren
  some (if a = z then a else .offen)

/-- § 27a Abs 3: Ohne Vertrag binnen der Frist ist zuzuweisen.
    @key p27a/abs3 -/
def zuzuweisen (rechtzeitigerVertrag : Wertung) : Wertung := Wertung.nicht rechtzeitigerVertrag

/-- § 27a Abs 4 Satz 1: Werden Kassen bekannt gegeben, müssen es mehr als die Hälfte der
    konzessionierten sein. `none`: mehr bekannt gegeben als konzessioniert (unmögliche Eingabe).
    @key p27a/abs4/satz1 -/
def teilnehmerzahlReicht (bekanntgegeben konzessioniert : Nat) : Option Bool :=
  if konzessioniert < bekanntgegeben then none else some (decide (konzessioniert < 2 * bekanntgegeben))

/-- § 27a Abs 4 Satz 1: Die Wirtschaftskammer meldet bis 30. November die teilnehmenden Kassen.
    @key p27a/abs4/satz1 -/
def meldungRechtzeitig (k : Fristkalender) (jahr : Nat) (gemeldet : Datum) : Wertung :=
  inFrist k ⟨jahr, 11, 30⟩ gemeldet

/-- § 27a Abs 4 Satz 2 und 3: Ein bis 15. November beantragter Beitritt darf nicht abgelehnt werden
    und gilt unwiderruflich für das Folgejahr. Zu späteren Anträgen sagt der Satz nichts (`offen`).
    @key p27a/abs4/satz2
    @key p27a/abs4/satz3 -/
def antragNichtAblehnbar (k : Fristkalender) (jahr : Nat) (beantragt : Datum) : Wertung :=
  if inFrist k ⟨jahr, 11, 15⟩ beantragt = .ja then .ja else .offen

/-- § 27a Abs 5 Satz 1 und 2: Reihung nach dem Beginn des Arbeitsverhältnisses, bei gleichem Tag nach
    der Dienstgeberkontonummer. `true`: `a` kommt vor `b`.
    @key p27a/abs5/satz1
    @key p27a/abs5/satz2 -/
def reihtVor (a b : Datum × Nat) : Bool :=
  Datum.lt a.1 b.1 || (a.1 == b.1 && decide (a.2 < b.2))

/-- Welche Kasse (Stelle in alphabetischer Reihenfolge, ab 0) den Platz `rest` von 0 bis 99 eines
    Schritts bekommt. -/
def kasseImSchritt : List Nat → Nat → Nat → Option Nat
  | [], _, _ => none
  | a :: rest, platz, i => if platz < a then some i else kasseImSchritt rest (platz - a) (i + 1)

/-- § 27a Abs 5 Satz 3: Zuweisung in Schritten zu 100 nach den Marktanteilen in ganzen Prozent, die
    alphabetisch gereihten Kassen; `position` ist der Platz in der Reihung (ab 0). `none`, wenn die
    Anteile nicht 100 ergeben (Rundung der Anteile regelt das Gesetz nicht). Die Marktanteile sind
    die zum Bilanzstichtag des Vorjahres.
    @key p27a/abs5/satz1
    @key p27a/abs5/satz3 -/
def zugewieseneKasse (anteileProzent : List Nat) (position : Nat) : Option Nat :=
  if anteileProzent.sum = 100 then kasseImSchritt anteileProzent (position % 100) 0 else none

/-- § 27a Abs 6 Satz 1 und 2: Der Vertrag kommt mit dem ZUGANG des Anbots beim Arbeitgeber zustande,
    ohne Unterschrift. Ohne Zugang keiner.
    @key p27a/abs6/satz1
    @key p27a/abs6/satz2 -/
def vertragBesteht (zugang : Option Datum) (tag : Datum) : Wertung :=
  match zugang with
  | some z => Wertung.ofBool (Datum.le z tag)
  | none => .nein

/-- § 27a Abs 6 Satz 3: Das Anbot zu den sonst üblichen Bedingungen, insbesondere gleichen
    Verwaltungskosten (Basispunkte).
    @key p27a/abs6/satz3 -/
def anbotKostenZulaessig (anbotBp ueblichBp : Nat) : Wertung := Wertung.ofBool (anbotBp == ueblichBp)

/-- Der nächste Bilanzstichtag (31. Dezember) nach dem Tag `d`. -/
def naechsterStichtag (d : Datum) : Nat :=
  if d.monat = 12 ∧ d.tag = 31 then d.jahr + 1 else d.jahr

/-- § 27a Abs 8: Kündigung des zugewiesenen Vertrags zum Ende eines Jahres: zum nächsten oder
    übernächsten Bilanzstichtag nach dem Zustandekommen mit drei Monaten Abstand; später gilt § 12
    Abs 2 (sechs Monate). `erklaert`: Zugang der Kündigung.
    @key p27a/abs8/satz1
    @key p27a/abs8/satz2 -/
def kuendigungWirksam (uebertragungGesichert alleGemeinsam : Bool) (zustande erklaert stichtag : Datum) :
    Wertung :=
  let n := naechsterStichtag zustande
  if stichtag.monat = 12 ∧ stichtag.tag = 31 ∧ (stichtag.jahr = n ∨ stichtag.jahr = n + 1) then
    Wertung.ofBool (uebertragungGesichert && alleGemeinsam && Datum.le (erklaert.plusMonate 3) stichtag)
  else beendigungWirksam .kuendigung uebertragungGesichert alleGemeinsam
    (decide (stichtag.monat = 12 ∧ stichtag.tag = 31)) erklaert stichtag

/-! ## Sätze und Beispiele -/

/-- Mit dem Zugang besteht der Vertrag, ohne weitere Voraussetzung. -/
theorem bmsvg_zuweisung_ab_zugang (z t : Datum) :
    vertragBesteht (some z) t = .ja ↔ Datum.le z t = true := by
  cases h : Datum.le z t <;> simp [vertragBesteht, h, Wertung.ofBool]

/-- Vertrag zugestellt 2026: Zum 31. Dezember 2026 und 2027 genügen drei Monate, zum 31. Dezember
    2028 braucht es sechs. -/
theorem bmsvg_zuweisung_kuendigung :
    kuendigungWirksam true true ⟨2026, 3, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧
    kuendigungWirksam true true ⟨2026, 3, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungWirksam true true ⟨2026, 3, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = .ja ∧
    kuendigungWirksam true true ⟨2026, 3, 1⟩ ⟨2028, 9, 30⟩ ⟨2028, 12, 31⟩ = .nein ∧
    kuendigungWirksam true true ⟨2026, 3, 1⟩ ⟨2028, 6, 30⟩ ⟨2028, 12, 31⟩ = .ja ∧
    kuendigungWirksam true true ⟨2026, 12, 31⟩ ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = .ja ∧
    kuendigungWirksam true true ⟨2026, 12, 31⟩ ⟨2028, 9, 30⟩ ⟨2028, 12, 31⟩ = .ja ∧
    kuendigungWirksam false true ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungWirksam true false ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungWirksam true true ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ = .nein := by decide +kernel

/-- Bei sechs Kassen reichen drei nicht, vier schon. -/
theorem bmsvg_mehr_als_haelfte :
    teilnehmerzahlReicht 3 6 = some false ∧ teilnehmerzahlReicht 4 6 = some true ∧
    teilnehmerzahlReicht 3 5 = some true ∧ teilnehmerzahlReicht 7 6 = none ∧
    teilnehmerzahlReicht 6 6 = some true ∧ teilnehmerzahlReicht 0 0 = some false := by decide

/-- Schreiben am 1. März abgeschickt, am 3. März angekommen: Ein Vertrag am 1. Juni ist rechtzeitig,
    am 2. Juni offen, am 8. Juni verspätet. -/
theorem bmsvg_aufforderung_lesarten :
    aufforderungRechtzeitig argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ .keines ⟨2026, 6, 1⟩ = some .ja ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ .keines ⟨2026, 6, 2⟩ = some .offen ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ .keines ⟨2026, 6, 8⟩ = some .nein ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 3⟩ ⟨2026, 3, 1⟩ .keines ⟨2026, 6, 1⟩ = none ∧
    aufforderungRechtzeitig argKalender ⟨2005, 6, 30⟩ ⟨2005, 7, 2⟩ .keines ⟨2005, 8, 1⟩ = none := by
  decide +kernel

example :
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none .keines = .ja ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none .keines = .nein ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 7, 1⟩) .keines = .nein ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.laeuft ⟨2026, 7, 1⟩) = .nein ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.laeuft ⟨2026, 7, 15⟩) = .nein ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.laeuft ⟨2026, 7, 16⟩) = .offen ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 7, 1⟩) (.laeuft ⟨2026, 7, 16⟩) = .nein ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ none (.beendet ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩) = .ja ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 10⟩ none (.beendet ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩) = .nein ∧
    einleiten argKalender ⟨2004, 1, 15⟩ ⟨2005, 6, 30⟩ none .keines = .offen := by decide +kernel

example :
    aufforderungsFristEnde ⟨2026, 3, 1⟩ none = ⟨2026, 6, 1⟩ ∧
    aufforderungsFristEnde ⟨2026, 3, 1⟩ (some (⟨2026, 5, 1⟩, ⟨2026, 7, 1⟩)) = ⟨2026, 8, 2⟩ ∧
    aufforderungsFristEnde ⟨2026, 3, 1⟩ (some (⟨2026, 6, 2⟩, ⟨2026, 7, 1⟩)) = ⟨2026, 6, 1⟩ ∧
    zuzuweisen .ja = .nein ∧ zuzuweisen .nein = .ja ∧ zuzuweisen .offen = .offen ∧
    meldungRechtzeitig argKalender 2026 ⟨2026, 11, 30⟩ = .ja ∧
    meldungRechtzeitig argKalender 2026 ⟨2026, 12, 1⟩ = .nein ∧
    antragNichtAblehnbar argKalender 2026 ⟨2026, 11, 16⟩ = .ja ∧
    antragNichtAblehnbar argKalender 2026 ⟨2026, 11, 17⟩ = .offen := by decide +kernel

example :
    reihtVor (⟨2026, 1, 1⟩, 5) (⟨2026, 1, 2⟩, 1) = true ∧ reihtVor (⟨2026, 1, 2⟩, 1) (⟨2026, 1, 1⟩, 5) = false ∧
    reihtVor (⟨2026, 1, 1⟩, 4) (⟨2026, 1, 1⟩, 5) = true ∧ reihtVor (⟨2026, 1, 1⟩, 5) (⟨2026, 1, 1⟩, 5) = false ∧
    zugewieseneKasse [30, 50, 20] 0 = some 0 ∧ zugewieseneKasse [30, 50, 20] 29 = some 0 ∧
    zugewieseneKasse [30, 50, 20] 30 = some 1 ∧ zugewieseneKasse [30, 50, 20] 79 = some 1 ∧
    zugewieseneKasse [30, 50, 20] 80 = some 2 ∧ zugewieseneKasse [30, 50, 20] 99 = some 2 ∧
    zugewieseneKasse [30, 50, 20] 100 = some 0 ∧ zugewieseneKasse [30, 50] 0 = none ∧
    zugewieseneKasse [] 0 = none := by decide

example :
    vertragBesteht (some ⟨2026, 3, 3⟩) ⟨2026, 3, 3⟩ = .ja ∧
    vertragBesteht (some ⟨2026, 3, 3⟩) ⟨2026, 3, 2⟩ = .nein ∧ vertragBesteht none ⟨2026, 3, 2⟩ = .nein ∧
    anbotKostenZulaessig 150 150 = .ja ∧ anbotKostenZulaessig 160 150 = .nein ∧
    naechsterStichtag ⟨2026, 3, 1⟩ = 2026 ∧ naechsterStichtag ⟨2026, 12, 31⟩ = 2027 ∧
    naechsterStichtag ⟨2026, 12, 30⟩ = 2026 := by decide

/-- Ein laufendes Verfahren hemmt: Nach drei Monaten bleibt es `offen`, und daraus folgt keine
    Zuweisung; am Fristende selbst ist der Vertrag rechtzeitig. Ein Antrag nach Fristende hemmt nicht. -/
theorem bmsvg_laufende_schlichtung_hemmt :
    aufforderungRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (.laeuft ⟨2026, 5, 4⟩) ⟨2026, 9, 1⟩ =
      some .offen ∧
    (aufforderungRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (.laeuft ⟨2026, 5, 4⟩) ⟨2026, 9, 1⟩).map
      zuzuweisen = some .offen ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (.laeuft ⟨2026, 5, 4⟩) ⟨2026, 6, 2⟩ =
      some .ja ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (.laeuft ⟨2026, 7, 1⟩) ⟨2026, 9, 1⟩ =
      some .nein ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩
      (.beendet ⟨2026, 5, 4⟩ ⟨2026, 6, 4⟩) ⟨2026, 7, 2⟩ = some .ja := by decide +kernel

/-- Unmögliche Tage werden nicht entschieden, mögliche schon. -/
theorem bmsvg_unmoegliche_tage_offen :
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 8, 2⟩) .keines = .offen ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) .keines = .ja ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.laeuft ⟨2026, 8, 2⟩) = .offen ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.beendet ⟨2026, 8, 2⟩ ⟨2026, 8, 3⟩) = .offen ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.beendet ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩) = .offen ∧
    einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none (.beendet ⟨2026, 7, 1⟩ ⟨2026, 8, 2⟩) = .offen := by
  decide +kernel

/-- Gleiche Tage sind möglich: Antrag heute, Ende am Tag des Antrags, Ende heute; ein Antrag am
    letzten Tag der drei Monate hemmt noch. -/
example :
    tageMoeglich ⟨2026, 8, 1⟩ none (.laeuft ⟨2026, 8, 1⟩) = true ∧
    tageMoeglich ⟨2026, 8, 1⟩ none (.beendet ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩) = true ∧
    tageMoeglich ⟨2026, 8, 1⟩ none (.beendet ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩) = true ∧
    aufforderungRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (.laeuft ⟨2026, 6, 2⟩) ⟨2026, 9, 1⟩ =
      some .offen := by decide +kernel

/-- Die Grenzen der Meldetage (2027, 2028 ohne Verschiebung) und der Beginn am 1. Juli 2005. -/
example :
    meldungRechtzeitig argKalender 2027 ⟨2027, 11, 30⟩ = .ja ∧
    meldungRechtzeitig argKalender 2027 ⟨2027, 12, 1⟩ = .nein ∧
    antragNichtAblehnbar argKalender 2028 ⟨2028, 11, 15⟩ = .ja ∧
    antragNichtAblehnbar argKalender 2028 ⟨2028, 11, 16⟩ = .offen ∧
    einleiten argKalender ⟨2004, 1, 15⟩ ⟨2005, 7, 1⟩ none .keines = .ja ∧
    aufforderungRechtzeitig argKalender ⟨2005, 7, 1⟩ ⟨2005, 7, 1⟩ .keines ⟨2005, 8, 1⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.BMSVG.KassenZuweisung27a
