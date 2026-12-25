import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aktiengesellschaft: Nichtigkeit der Gesellschaft (§§ 216 bis 218 AktG)

Eine eingetragene Gesellschaft kann wegen schwerer Gründungsfehler für **nichtig** erklärt werden: nur aus den genannten Gründen, nur binnen eines Jahres nach der Eintragung und, wenn der
Fehler behebbar ist, erst nach einer Aufforderung, ihn zu beheben. Nach der Eintragung der Nichtigkeit wird die Gesellschaft abgewickelt; ihre Geschäfte bleiben wirksam.
Jede Funktion bekommt den Tag oder das Datum, für das sie antworten soll; vor dem Beginn der gelesenen Fassung ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 216 (`NOR40109358`), seit 1. August 2009, § 217 (`NOR12038720`), seit 1. Juli 1996, § 218 (`NOR40109360`), seit 1. August 2009.
Die Vorfassungen (§ 216 vom 1. Juli 1996 bis 31. Juli 2009, § 217 vom 1. Jänner 1966 bis 30. Juni 1996, § 218 vom 1. Jänner 1991 bis 31. Juli 2009) werden nicht gerechnet.

Zitate:
* **§ 216 AktG:**
  * § 216 Abs 1 Satz 1 AktG: „Jeder Aktionär und jedes Mitglied des Vorstands und des Aufsichtsrats kann darauf klagen, daß die Gesellschaft für nichtig erklärt werde, wenn“
  * § 216 Abs 1 Z 1 AktG: „die Satzung keine Bestimmungen über die Firma der Gesellschaft, die Höhe des Grundkapitals oder den Gegenstand des Unternehmens enthält,“
  * § 216 Abs 1 Z 2 Satz 1 AktG: „der in der Satzung umschriebene oder tatsächlich verfolgte Gegenstand des Unternehmens rechtswidrig oder sittenwidrig ist.“
  * § 216 Abs 1 Z 2 Satz 2 AktG: „Auf andere Gründe kann die Klage nicht gestützt werden.“
  * § 216 Abs 2 AktG: „Ist der Mangel nach § 217 heilbar, so kann die Klage erst erhoben werden, nachdem ein Klageberechtigter die Gesellschaft aufgefordert hat, den Mangel zu beseitigen, und sie binnen drei Monaten dieser Aufforderung nicht nachgekommen ist.“
  * § 216 Abs 3 Satz 1 AktG: „Die Klage kann nur binnen einem Jahr nach Eintragung der Gesellschaft erhoben werden.“
  * § 216 Abs 3 Satz 2 AktG: „Eine Löschung der Gesellschaft von Amts wegen aus einem Grund, aus dem nach Abs. 1 und 2 die Klage auf Nichtigkeit erhoben werden könnte, oder aus dem Grund des Mangels eines Vermögens wird durch den Zeitablauf nicht ausgeschlossen.“
  * § 216 Abs 4 Satz 1 AktG: „Für die Klage gelten § 197 Abs. 1, Abs. 2 Satz 2 und 3, Abs. 3 bis 6, § 198 Abs. 1 Satz 1, Abs. 2, § 201 Abs. 2 sinngemäß; der Vorstand hat eine Abschrift der Klage und des rechtskräftigen Urteils zum Firmenbuch einzureichen.“
  * § 216 Abs 4 Satz 2 AktG: „Die Nichtigkeit der Gesellschaft auf Grund rechtskräftigen Urteils ist einzutragen.“
* **§ 217 AktG:**
  * § 217 AktG: „Ein Mangel, der die Bestimmungen über die Firma der Gesellschaft oder den Gegenstand des Unternehmens betrifft, kann unter Beachtung der Vorschriften über Satzungsänderungen geheilt werden.“
* **§ 218 AktG:**
  * § 218 Abs 1 AktG: „Ist die Nichtigkeit einer Gesellschaft auf Grund rechtskräftigen Urteils oder einer Entscheidung des Registergerichts in das Firmenbuch eingetragen, so findet die Abwicklung nach den Vorschriften über die Abwicklung bei Auflösung statt.“
  * § 218 Abs 2 AktG: „Die Wirksamkeit der im Namen der Gesellschaft vorgenommenen Rechtsgeschäfte wird durch die Nichtigkeit nicht berührt.“
  * § 218 Abs 3 AktG: „Die Gesellschafter haben die bedungenen Einlagen zu leisten, soweit es zur Erfüllung der eingegangenen Verbindlichkeiten nötig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze: ‚AktG §216‘ drei Treffer (alle gelesen), ‚AktG §217‘ keine, ‚AktG §218‘ einer (gelesen). Die Entscheidungstexte wurden zu §§ 216 bis 218 nicht durchsucht.

* **OGH RS0130661** (6Ob207/15g, `ECLI:AT:OGH0002:2016:RS0130661`): »Die Nichtigkeitsgründe, aus denen eine Aktiengesellschaft oder eine Gesellschaft mit beschränkter Haftung amtswegig beendet werden kann, sind in § 10 Abs 3 FBG iVm § 216 AktG abschließend geregelt. Die unterbliebene Wahrnehmung von Formmängeln im Eintragungsverfahren wird durch die rechtskräftige Eintragung im Firmenbuch geheilt.«
  Deshalb kennt `klagegrund216` nur die genannten Gründe.
* **OGH RS0049474** (5Ob151/58, `ECLI:AT:OGH0002:1958:RS0049474`, früheres Recht): »Wenn die Voraussetzungen der §§ 216 ff AktG nicht vorliegen, die Eintragung der Aktiengesellschaft aber von Anfang unzulässig war, hat das Registergericht nach §§ 142, 143 FGG - nicht nach § 144 FGG - einzuschreiten.«
  Altes Verfahrensrecht; nicht gerechnet.
* **OGH RS0107697** (3Ob4/97b, `ECLI:AT:OGH0002:1997:RS0107697`) steht unter § 216 Abs 4 und § 197 Abs 4: »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.«
  Sicherheitsleistung nach § 197 Abs 4: nicht gerechnet.
* **OGH RS0087477** (5Ob10/59, `ECLI:AT:OGH0002:1959:RS0087477`, früheres Recht), zu § 218: »Die Frage, ob die Eintragung einer entgegen der Vorschrift des § 215 AktG fortgesetzten Aktiengesellschaft nichtig ist, wird vom Gesetz nicht klar gelöst.«
  Nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Heilbarkeit beim Gegenstand (§ 217):** Geheilt werden kann ein Mangel, der ‚die Bestimmungen über‘ Firma oder Gegenstand betrifft. Ein rechtswidriger Gegenstand, der in der Satzung umschrieben ist, betrifft die Bestimmungen; ob auch ein nur tatsächlich verfolgter rechtswidriger Gegenstand so heilbar ist, sagt der Text nicht: `offen`.
* **Drei Monate nach dem Jahr (§ 216 Abs 2 und 3):** Endet die Frist zur Abhilfe erst nach dem Jahr, ist die Klage nach dem Jahr `offen`; bis dahin ist sie ausgeschlossen, weil die Aufforderung noch läuft.
* **Ende der Offenheit (§ 216 Abs 3):** Für die späte Aufforderung nennt der Text kein Ende, bis zu dem die Klage nach dem Jahr noch möglich wäre. Als Lesart bleibt sie ohne zeitliche Grenze `offen`.
* **Freier letzter Tag (§ 216 Abs 3):** Die Jahresfrist wird wie andere Klagefristen verschoben (Art 5 EuFrÜb, ebenso die drei Monate der Abhilfe als Handlung der Gesellschaft).

## Befunde

* **Nur die genannten Gründe tragen die Klage (`klagegrund216_beispiele`).**
* **Behebbar sind nur Fehler bei Firma und Gegenstand, nicht das fehlende Grundkapital (`heilbar217_beispiele`).**
* **Vor der Klage muss man bei behebbaren Fehlern auffordern und drei Monate warten; die Klage ist nur ein Jahr lang möglich (`klage216_beispiele`).** Kommt die Aufforderung zu spät, um die drei Monate noch im Jahr abzuwarten, ist eine spätere Klage `offen`.
* **Ein vor der Klage behobener Mangel zählt nur, wenn er überhaupt heilbar ist (`klage216_randfaelle`):** Fehlt das Grundkapital, hilft eine spätere Änderung nicht.
* **Der Ablauf des Jahres verhindert keine Löschung von Amts wegen (`amtsloeschung216_beispiele`).**
* **Die Rechtsgeschäfte bleiben wirksam; Einlagen nur, soweit man sie für die Schulden braucht (`folgen218_beispiele`).**

**Annahmen:** (1) Kodierung: `besteht` = Klage, Folge oder Pflicht besteht, `ausgeschlossen` = sie ist ausgeschlossen, `nichtGeregelt` = der Text sagt nichts, `offen` = Wertung oder Lesart fehlt. (2) Ein vor der Klage behobener heilbarer Mangel (§ 217) trägt die Klage nicht mehr; bei nicht heilbarem Mangel ändert eine Behebung nichts, bei offener Heilbarkeit ist die Klage dann höchstens `offen`. (3) Gerechnet wird nur die Klage; die Gründe für das Gericht selbst (§ 10 FBG) sind nicht modelliert.

## Nicht modelliert

* Die Klage selbst (Zuständigkeit, Sicherheit, Streitwert: §§ 197, 198, 201 AktG in Paket 6) und die Löschung nach § 10 FBG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 216, 217, 218 AktG, OGH RS0130661 | `klage216_beispiele`, `heilbar217_beispiele`, `amtsloeschung216_beispiele`, `folgen218_beispiele`

namespace AustrianLawLean.AktG.Nichtigkeit216

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)

/-- Erster Tag der gelesenen Fassungen der §§ 216 und 218. -/
def ab216 : Datum := ⟨2009, 8, 1⟩

/-- Erster Tag der gelesenen Fassung des § 217. -/
def ab217 : Datum := ⟨1996, 7, 1⟩

/-! ## Gründe (§ 216 Abs 1) -/

/-- Die Gründe des § 216 Abs 1. -/
inductive Grund216 where
  /-- Die Satzung enthält keine Bestimmung über die Firma. -/
  | firmaFehlt
  /-- Die Satzung enthält keine Bestimmung über die Höhe des Grundkapitals. -/
  | grundkapitalFehlt
  /-- Die Satzung enthält keine Bestimmung über den Gegenstand. -/
  | gegenstandFehlt
  /-- Der in der Satzung umschriebene Gegenstand ist rechts- oder sittenwidrig. -/
  | gegenstandSatzung
  /-- Der tatsächlich verfolgte Gegenstand ist rechts- oder sittenwidrig. -/
  | gegenstandTatsaechlich
  deriving DecidableEq, Repr

/-- Der Sachverhalt: die Satzung und das tatsächliche Verhalten. -/
structure Lage216 where
  firmaFehlt : Bool
  grundkapitalFehlt : Bool
  gegenstandFehlt : Bool
  /-- Der umschriebene Gegenstand ist rechts- oder sittenwidrig (Wertung). -/
  satzungsgegenstandVerwerflich : Wertung
  /-- Der tatsächlich verfolgte Gegenstand ist rechts- oder sittenwidrig (Wertung). -/
  taetigkeitVerwerflich : Wertung
  deriving DecidableEq, Repr

/-- **§ 216 Abs 1 Z 1 und 2:** Liegt dieser Grund vor?
    * @key 10002070/p216/abs1/z1
    * @key 10002070/p216/abs1/z2/satz1 -/
def liegtVor216 (g : Grund216) (l : Lage216) : Wertung :=
  match g with
  | .firmaFehlt => Wertung.ofBool l.firmaFehlt
  | .grundkapitalFehlt => Wertung.ofBool l.grundkapitalFehlt
  | .gegenstandFehlt => Wertung.ofBool l.gegenstandFehlt
  | .gegenstandSatzung => l.satzungsgegenstandVerwerflich
  | .gegenstandTatsaechlich => l.taetigkeitVerwerflich

/-- **§ 216 Abs 1 Z 1, Z 2 Satz 1 und 2:** Liegt irgendein Klagegrund vor? Nur die fünf genannten zählen (‚Auf andere Gründe kann die Klage nicht gestützt werden‘).
    * @key 10002070/p216/abs1/z1
    * @key 10002070/p216/abs1/z2/satz1
    * @key 10002070/p216/abs1/z2/satz2 -/
def klagegrund216 (tag : Datum) (l : Lage216) : Option Wertung :=
  giltAb ab216 tag (Wertung.oder (liegtVor216 .firmaFehlt l) (Wertung.oder (liegtVor216 .grundkapitalFehlt l)
    (Wertung.oder (liegtVor216 .gegenstandFehlt l) (Wertung.oder (liegtVor216 .gegenstandSatzung l) (liegtVor216 .gegenstandTatsaechlich l)))))

/-- Wer klagt. -/
inductive Person216 where
  | aktionaer
  | vorstandsmitglied
  | aufsichtsratsmitglied
  | andere
  deriving DecidableEq, Repr

/-- **§ 216 Abs 1 Satz 1:** Ist die Person klagebefugt? Aktionärinnen, Aktionäre und Mitglieder von Vorstand und Aufsichtsrat; über andere sagt der Satz nichts.
    * @key 10002070/p216/abs1/satz1 -/
def klaegerBefugt216 (tag : Datum) (p : Person216) : Option Ausgang :=
  giltAb ab216 tag (folgeWenn (Wertung.ofBool (p != .andere)))

/-! ## Heilung (§ 217) -/

/-- **§ 217:** Ist der Mangel heilbar, also ein Mangel, der die Bestimmungen über die Firma oder den Gegenstand betrifft? Grundkapital: nein. Nur tatsächlich verfolgter verbotener
    Gegenstand: offen (Wortlautfrage).
    * @key 10002070/p217/t1 -/
def heilbar217 (tag : Datum) (g : Grund216) : Option Wertung :=
  giltAb ab217 tag (match g with
    | .firmaFehlt | .gegenstandFehlt | .gegenstandSatzung => .ja
    | .grundkapitalFehlt => .nein
    | .gegenstandTatsaechlich => .offen)

/-- **§ 217:** Ist der Mangel geheilt? Ein heilbarer Mangel ‚kann unter Beachtung der Vorschriften über Satzungsänderungen geheilt werden‘: die Änderung muss die Vorschriften einhalten (Wertung).
    * @key 10002070/p217/t1 -/
def geheilt217 (tag : Datum) (g : Grund216) (satzungsaenderungOrdnungsgemaess : Wertung) : Option Wertung :=
  (heilbar217 tag g).map fun h => Wertung.und h satzungsaenderungOrdnungsgemaess

/-! ## Klage (§ 216 Abs 2 und 3) -/

/-- **§ 216 Abs 2:** Ende der drei Monate, in denen die Gesellschaft der Aufforderung nachkommen kann. -/
def abhilfeEnde216 (k : Fristkalender) (aufforderung : KalenderTag) : Ende :=
  Regel.zivilrecht.ende k (Datum.plusMonate aufforderung.val 3).toTag

/-- **§ 216 Abs 3 Satz 1:** Ende der Jahresfrist nach der Eintragung. -/
def klagefristEnde216 (k : Fristkalender) (eintragung : KalenderTag) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k eintragung.val (fun d => Datum.plusJahre d 1)

/-- Ist die Abhilfefrist am Tag `tag` verstrichen, ohne dass es auf die Erfüllung ankommt? `ja` nach dem spätesten Ende, `nein` bis zum frühesten, dazwischen offen; ohne Aufforderung `nein`. -/
def abhilfeVerstrichen216 (k : Fristkalender) (aufforderung : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  match aufforderung with
  | none => .nein
  | some a => Wertung.nicht ((abhilfeEnde216 k a).rechtzeitig tag.val.toTag)

/-- Endet die Abhilfefrist erst nach dem Jahr, obwohl die Aufforderung im Jahr kam? Dann ist die spätere Klage offen. -/
def abhilfeUeberJahr216 (k : Fristkalender) (eintragung : KalenderTag) (aufforderung : Option KalenderTag) : Bool :=
  match aufforderung with
  | none => false
  | some a => decide (a.val.toTag ≤ (klagefristEnde216 k eintragung).spaet ∧ (klagefristEnde216 k eintragung).frueh ≤ (abhilfeEnde216 k a).frueh)

/-- **§ 216 Abs 2 und 3:** Kann am Tag `klage` aus diesem Grund auf Nichtigerklärung geklagt werden? `liegtVor`: der Grund liegt vor (Wertung). Ein bis dahin behobener Mangel trägt die Klage nicht.
    Bei heilbarem Mangel ist die Aufforderung mit verstrichenen drei Monaten nötig. Nach dem Jahr ausgeschlossen, außer die Aufforderung kam im Jahr und die drei Monate enden erst danach: `offen`.
    Klage vor der Eintragung: `none`.
    Eine Behebung bis zur Klage zählt nur beim heilbaren Mangel; bei offener Heilbarkeit ist das Ergebnis dann höchstens `offen`.
    * @key 10002070/p216/abs2
    * @key 10002070/p216/abs3/satz1 -/
def klage216 (k : Fristkalender) (g : Grund216) (liegtVor : Wertung) (eintragung : KalenderTag) (aufforderung beseitigt : Option KalenderTag) (klage : KalenderTag) : Option Ausgang :=
  if klage.val.toTag < eintragung.val.toTag then none
  else (heilbar217 klage.val g).bind fun h => giltAb ab216 klage.val (
    let behoben : Bool := match beseitigt with | some b => decide (b.val.toTag ≤ klage.val.toTag) | none => false
    let req : Wertung := match h with
      | .nein => .ja
      | .ja => abhilfeVerstrichen216 k aufforderung klage
      | .offen => Wertung.oder (abhilfeVerstrichen216 k aufforderung klage) .offen
    let frist := (klagefristEnde216 k eintragung).rechtzeitig klage.val.toTag
    let erg := Wertung.und liegtVor req
    let ohneBehebung : Ausgang := match Wertung.und erg frist with
      | .ja => .besteht
      | .offen => .offen
      | .nein => if erg != .nein && h != .nein && abhilfeUeberJahr216 k eintragung aufforderung then .offen else .ausgeschlossen
    match behoben, h with
    | true, .ja => .ausgeschlossen
    | true, .offen => if ohneBehebung = .ausgeschlossen then .ausgeschlossen else .offen
    | _, _ => ohneBehebung)

/-- **§ 216 Abs 3 Satz 2:** Ist die Löschung von Amts wegen aus einem Klagegrund oder wegen Vermögenslosigkeit durch den Zeitablauf ausgeschlossen? `besteht`, wenn sie trotz des Ablaufs
    möglich bleibt, weil einer der Gründe vorliegt; ohne Grund sagt der Satz nichts.
    * @key 10002070/p216/abs3/satz2 -/
def amtsloeschungTrotzAblauf216 (tag : Datum) (klagegrund vermoegenslos : Wertung) : Option Ausgang :=
  giltAb ab216 tag (folgeWenn (Wertung.oder klagegrund vermoegenslos))

/-! ## Verweis und Eintragung (§ 216 Abs 4) -/

/-- Die Vorschriften der §§ 197, 198 und 201, die für die Klage in Betracht kommen. -/
inductive Vorschrift216 where
  | p197abs1 | p197abs2satz1 | p197abs2satz2 | p197abs2satz3 | p197abs3 | p197abs4 | p197abs5 | p197abs6
  | p198abs1satz1 | p198abs1satz2 | p198abs1satz3 | p198abs1satz4 | p198abs2 | p201abs1 | p201abs2
  deriving DecidableEq, Repr

/-- **§ 216 Abs 4 Satz 1:** Gilt die Vorschrift sinngemäß? Die aufgezählten ja; die anderen nennt der Satz nicht (etwa die Monatsfrist des § 197 Abs 2 Satz 1: hier gilt das Jahr des Abs 3).
    * @key 10002070/p216/abs4/satz1 -/
def verweis216 (tag : Datum) (v : Vorschrift216) : Option Ausgang :=
  giltAb ab216 tag (match v with
    | .p197abs1 | .p197abs2satz2 | .p197abs2satz3 | .p197abs3 | .p197abs4 | .p197abs5 | .p197abs6 | .p198abs1satz1 | .p198abs2 | .p201abs2 => .besteht
    | .p197abs2satz1 | .p198abs1satz2 | .p198abs1satz3 | .p198abs1satz4 | .p201abs1 => .nichtGeregelt)

/-- Was der Vorstand beim Firmenbuch einreicht. -/
inductive Schriftstueck216 where
  | klageAbschrift
  | urteilAbschrift
  deriving DecidableEq, Repr

/-- **§ 216 Abs 4 Satz 1 (letzter Halbsatz):** Abschrift der Klage, nach der Rechtskraft auch des Urteils.
    * @key 10002070/p216/abs4/satz1 -/
def einreichung216 (tag : Datum) (klageErhoben urteilRechtskraeftig : Bool) : Option (List Schriftstueck216) :=
  giltAb ab216 tag ((if klageErhoben then [.klageAbschrift] else []) ++ (if urteilRechtskraeftig then [.urteilAbschrift] else []))

/-- **§ 216 Abs 4 Satz 2:** Ist die Nichtigkeit einzutragen? Aufgrund eines rechtskräftigen Urteils ja.
    * @key 10002070/p216/abs4/satz2 -/
def eintragung216 (tag : Datum) (rechtskraeftigesUrteil : Bool) : Option Ausgang :=
  giltAb ab216 tag (folgeWenn (Wertung.ofBool rechtskraeftigesUrteil))

/-! ## Wirkung (§ 218) -/

/-- Worauf die Eintragung der Nichtigkeit beruht. -/
inductive Grundlage218 where
  | rechtskraeftigesUrteil
  | registergericht
  | andere
  deriving DecidableEq, Repr

/-- **§ 218 Abs 1:** Findet die Abwicklung nach den Vorschriften für die Auflösung statt? Bei eingetragener Nichtigkeit auf Grund Urteils oder einer Entscheidung des Registergerichts.
    * @key 10002070/p218/abs1 -/
def abwicklung218 (tag : Datum) (g : Grundlage218) (eingetragen : Bool) : Option Ausgang :=
  giltAb ab216 tag (folgeWenn (Wertung.ofBool (eingetragen && g != .andere)))

/-- **§ 218 Abs 2:** Berührt die Nichtigkeit die Wirksamkeit der im Namen der Gesellschaft vorgenommenen Rechtsgeschäfte? Bei Nichtigkeit `ausgeschlossen`.
    * @key 10002070/p218/abs2 -/
def nichtigkeitBeruehrt218 (tag : Datum) (nichtig : Bool) : Option Ausgang :=
  giltAb ab216 tag (if nichtig then .ausgeschlossen else .nichtGeregelt)

/-- **§ 218 Abs 3:** Wie viel haben die Gesellschafter einer nichtigen Gesellschaft von den ausstehenden bedungenen Einlagen noch zu leisten? Nur ‚soweit es zur Erfüllung der eingegangenen
    Verbindlichkeiten nötig ist‘: höchstens der nötige Betrag (Cent).
    * @key 10002070/p218/abs3 -/
def einlagenZuLeisten218 (tag : Datum) (ausstehend noetig : Nat) : Option Nat :=
  giltAb ab216 tag (min ausstehend noetig)

/-! ## Sätze -/

/-- **§ 216 Abs 1:** Ohne einen der genannten Gründe keine Klage; jeder genannte Grund genügt. Andere Mängel kommen in `Lage216` nicht vor. -/
theorem klagegrund216_beispiele :
    klagegrund216 ⟨2026, 12, 24⟩ ⟨false, false, false, .nein, .nein⟩ = some .nein ∧
    klagegrund216 ⟨2026, 12, 24⟩ ⟨true, false, false, .nein, .nein⟩ = some .ja ∧
    klagegrund216 ⟨2026, 12, 24⟩ ⟨false, true, false, .nein, .nein⟩ = some .ja ∧
    klagegrund216 ⟨2026, 12, 24⟩ ⟨false, false, true, .nein, .nein⟩ = some .ja ∧
    klagegrund216 ⟨2026, 12, 24⟩ ⟨false, false, false, .ja, .nein⟩ = some .ja ∧
    klagegrund216 ⟨2026, 12, 24⟩ ⟨false, false, false, .nein, .ja⟩ = some .ja ∧
    klagegrund216 ⟨2026, 12, 24⟩ ⟨false, false, false, .nein, .offen⟩ = some .offen ∧
    klagegrund216 ⟨2009, 7, 31⟩ ⟨true, false, false, .nein, .nein⟩ = none ∧
    klaegerBefugt216 ⟨2026, 12, 24⟩ .aktionaer = some .besteht ∧ klaegerBefugt216 ⟨2026, 12, 24⟩ .vorstandsmitglied = some .besteht ∧
    klaegerBefugt216 ⟨2026, 12, 24⟩ .aufsichtsratsmitglied = some .besteht ∧ klaegerBefugt216 ⟨2026, 12, 24⟩ .andere = some .nichtGeregelt := by decide

/-- **§ 217:** Firma und Gegenstand in der Satzung sind heilbar, das Grundkapital nicht, die bloße Tätigkeit offen; die Heilung braucht die Form der Satzungsänderung. -/
theorem heilbar217_beispiele :
    heilbar217 ⟨2026, 12, 24⟩ .firmaFehlt = some .ja ∧ heilbar217 ⟨2026, 12, 24⟩ .gegenstandFehlt = some .ja ∧
    heilbar217 ⟨2026, 12, 24⟩ .gegenstandSatzung = some .ja ∧ heilbar217 ⟨2026, 12, 24⟩ .grundkapitalFehlt = some .nein ∧
    heilbar217 ⟨2026, 12, 24⟩ .gegenstandTatsaechlich = some .offen ∧ heilbar217 ⟨1996, 6, 30⟩ .firmaFehlt = none ∧
    geheilt217 ⟨2026, 12, 24⟩ .firmaFehlt .ja = some .ja ∧ geheilt217 ⟨2026, 12, 24⟩ .firmaFehlt .nein = some .nein ∧
    geheilt217 ⟨2026, 12, 24⟩ .grundkapitalFehlt .ja = some .nein := by decide

/-- **§ 216 Abs 2 und 3:** Eintragung am 10. Februar 2026 (Jahresende: 10. Februar 2027, Mittwoch). Fehlendes Grundkapital: Klage ohne Aufforderung bis zum Jahrestag. Fehlende Firma: Aufforderung am
    1. März 2026, drei Monate bis 1. Juni 2026 (Montag); am 1. Juni noch nicht, ab 2. Juni ja; nach Behebung nicht. Aufforderung im Dezember 2026: die drei Monate enden nach dem Jahr, die spätere Klage ist offen. -/
theorem klage216_beispiele :
    klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) none none (kt 2027 2 10) = some .besteht ∧
    klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) none none (kt 2027 2 11) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) none none (kt 2026 6 2) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2026 3 1)) none (kt 2026 6 1) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2026 3 1)) none (kt 2026 6 2) = some .besteht ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2026 3 1)) (some (kt 2026 6 2)) (kt 2026 6 2) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2026 12 1)) none (kt 2027 2 1) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2026 12 1)) none (kt 2027 3 3) = some .offen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2027 2 15)) none (kt 2027 6 1) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .nein (kt 2026 2 10) (some (kt 2026 3 1)) none (kt 2026 6 2) = some .ausgeschlossen ∧
    klage216 argKalender .gegenstandTatsaechlich .ja (kt 2026 2 10) none none (kt 2026 6 2) = some .offen ∧
    klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) none none (kt 2026 2 9) = none := by decide +kernel

/-- **§ 216 Abs 3 Satz 2:** Der Ablauf des Jahres nimmt dem Gericht die Löschung nicht. -/
theorem amtsloeschung216_beispiele :
    amtsloeschungTrotzAblauf216 ⟨2026, 12, 24⟩ .ja .nein = some .besteht ∧ amtsloeschungTrotzAblauf216 ⟨2026, 12, 24⟩ .nein .ja = some .besteht ∧
    amtsloeschungTrotzAblauf216 ⟨2026, 12, 24⟩ .nein .nein = some .nichtGeregelt ∧ amtsloeschungTrotzAblauf216 ⟨2026, 12, 24⟩ .nein .offen = some .offen := by decide

/-- **§ 216 Abs 4:** Die Monatsfrist des § 197 Abs 2 Satz 1 ist nicht verwiesen; Klage und Urteil werden eingereicht, die Nichtigkeit eingetragen. -/
theorem verweis216_beispiele :
    verweis216 ⟨2026, 12, 24⟩ .p197abs2satz1 = some .nichtGeregelt ∧ verweis216 ⟨2026, 12, 24⟩ .p197abs2satz2 = some .besteht ∧
    verweis216 ⟨2026, 12, 24⟩ .p198abs1satz1 = some .besteht ∧ verweis216 ⟨2026, 12, 24⟩ .p198abs1satz2 = some .nichtGeregelt ∧
    verweis216 ⟨2026, 12, 24⟩ .p201abs1 = some .nichtGeregelt ∧ verweis216 ⟨2026, 12, 24⟩ .p201abs2 = some .besteht ∧
    einreichung216 ⟨2026, 12, 24⟩ true false = some [.klageAbschrift] ∧ einreichung216 ⟨2026, 12, 24⟩ true true = some [.klageAbschrift, .urteilAbschrift] ∧
    eintragung216 ⟨2026, 12, 24⟩ true = some .besteht ∧ eintragung216 ⟨2026, 12, 24⟩ false = some .nichtGeregelt := by decide

/-- **§ 218:** Nach der Eintragung Abwicklung; die Geschäfte bleiben wirksam; Einlagen höchstens, soweit nötig. -/
theorem folgen218_beispiele :
    abwicklung218 ⟨2026, 12, 24⟩ .rechtskraeftigesUrteil true = some .besteht ∧ abwicklung218 ⟨2026, 12, 24⟩ .registergericht true = some .besteht ∧
    abwicklung218 ⟨2026, 12, 24⟩ .registergericht false = some .nichtGeregelt ∧ abwicklung218 ⟨2026, 12, 24⟩ .andere true = some .nichtGeregelt ∧
    nichtigkeitBeruehrt218 ⟨2026, 12, 24⟩ true = some .ausgeschlossen ∧ nichtigkeitBeruehrt218 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    einlagenZuLeisten218 ⟨2026, 12, 24⟩ 5000 3000 = some 3000 ∧ einlagenZuLeisten218 ⟨2026, 12, 24⟩ 2000 3000 = some 2000 ∧
    einlagenZuLeisten218 ⟨2009, 7, 31⟩ 5000 3000 = none := by decide

/-- **Fassungsgrenzen (§§ 216 bis 218):** Am Tag vor dem Beginn der Fassung keine Antwort, am ersten Tag eine. -/
theorem fassung216_grenzen :
    klaegerBefugt216 ⟨2009, 7, 31⟩ .aktionaer = none ∧ klaegerBefugt216 ⟨2009, 8, 1⟩ .aktionaer = some .besteht ∧
    klagegrund216 ⟨2009, 8, 1⟩ ⟨true, false, false, .nein, .nein⟩ = some .ja ∧
    heilbar217 ⟨1996, 7, 1⟩ .firmaFehlt = some .ja ∧ geheilt217 ⟨1996, 6, 30⟩ .firmaFehlt .ja = none ∧
    amtsloeschungTrotzAblauf216 ⟨2009, 7, 31⟩ .ja .ja = none ∧ amtsloeschungTrotzAblauf216 ⟨2009, 8, 1⟩ .ja .ja = some .besteht ∧
    verweis216 ⟨2009, 7, 31⟩ .p197abs1 = none ∧ verweis216 ⟨2009, 8, 1⟩ .p197abs1 = some .besteht ∧
    verweis216 ⟨2026, 12, 25⟩ .p197abs4 = some .besteht ∧ verweis216 ⟨2026, 12, 25⟩ .p198abs1satz4 = some .nichtGeregelt ∧
    einreichung216 ⟨2009, 7, 31⟩ true true = none ∧ einreichung216 ⟨2009, 8, 1⟩ true true = some [.klageAbschrift, .urteilAbschrift] ∧
    eintragung216 ⟨2009, 7, 31⟩ true = none ∧ eintragung216 ⟨2009, 8, 1⟩ true = some .besteht ∧
    abwicklung218 ⟨2009, 7, 31⟩ .registergericht true = none ∧ abwicklung218 ⟨2009, 8, 1⟩ .registergericht true = some .besteht ∧
    nichtigkeitBeruehrt218 ⟨2009, 7, 31⟩ true = none ∧ nichtigkeitBeruehrt218 ⟨2009, 8, 1⟩ true = some .ausgeschlossen ∧
    einlagenZuLeisten218 ⟨2009, 7, 31⟩ 5 3 = none ∧ einlagenZuLeisten218 ⟨2009, 8, 1⟩ 5 3 = some 3 ∧
    klage216 argKalender .grundkapitalFehlt .ja (kt 2009 1 1) none none (kt 2009 7 31) = none ∧
    klage216 argKalender .grundkapitalFehlt .ja (kt 2009 1 1) none none (kt 2009 8 1) = some .besteht := by decide +kernel

/-- **§ 216 Abs 2 und 3, Randfälle:** Klage am Tag der Eintragung möglich; endet die Abhilfefrist am oder nach dem letzten Tag des Jahres, ist die spätere Klage offen; fehlt die Aufforderung bei
    strittiger Heilbarkeit, ist sie nach dem Jahr ausgeschlossen, ebenso bei fehlendem Grundkapital trotz später Aufforderung. -/
theorem klage216_randfaelle :
    klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) none (some (kt 2026 3 1)) (kt 2026 6 2) = some .besteht ∧
    klage216 argKalender .gegenstandTatsaechlich .ja (kt 2026 2 10) (some (kt 2026 3 1)) (some (kt 2026 6 2)) (kt 2026 6 2) = some .offen ∧
    klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) none none (kt 2026 2 10) = some .besteht ∧
    klage216 argKalender .gegenstandTatsaechlich .ja (kt 2026 2 10) none none (kt 2027 3 3) = some .ausgeschlossen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2026 11 10)) none (kt 2027 6 1) = some .offen ∧
    klage216 argKalender .firmaFehlt .ja (kt 2026 2 10) (some (kt 2027 2 10)) none (kt 2027 6 1) = some .offen ∧
    klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) (some (kt 2026 12 1)) none (kt 2027 3 3) = some .ausgeschlossen := by decide +kernel

/-- Frühjahr 2020: Eintragung am 25. März 2019, das Jahr endet am 25. März 2020, 40 Tage später ist Samstag, 2. Mai, also 4. Mai. -/
example :
    klagefristEnde216 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨⟨2019, 3, 25⟩, by decide⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) := by decide +kernel

end AustrianLawLean.AktG.Nichtigkeit216
