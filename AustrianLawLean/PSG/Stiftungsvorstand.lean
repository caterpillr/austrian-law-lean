import AustrianLawLean.PSG.Privatstiftung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Stiftungsvorstand: Wer hineindarf, wer unterschreibt und was er kostet (§§ 15 bis 17 und 19 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 15 (`NOR40124537`), § 16 (`NOR12037022`), § 17 (`NOR12037023`), § 19 (`NOR12037025`), dazu § 9 Abs 2 Z 11 (`NOR12037015`).

* **Mindestens drei Personen,** zwei davon müssen in der EU oder im EWR leben.
* **Begünstigte dürfen nicht hinein,** auch ihre nahen Angehörigen nicht und niemand, der in ihrem Auftrag im Vorstand sitzt. Der Stifter darf, wenn er weder begünstigt noch naher Angehöriger oder Beauftragter eines Begünstigten ist.
* **Unterschreiben müssen alle gemeinsam,** wenn die Stiftungserklärung nichts anderes sagt.
* **Geschäfte mit sich selbst:** Will ein Mitglied mit der Privatstiftung einen Vertrag schließen, müssen alle anderen und das Gericht zustimmen, solange es keinen Aufsichtsrat gibt.
* **Bezahlung:** Regelt die Stiftungserklärung sie nicht, bestimmt das Gericht die Höhe.

Zum Vergleich mit früher dienen die Fassungen des § 15 `NOR12037021`, `NOR40022048`, `NOR40070517` und `NOR40108893`. Dass eingetragene Partner Ehegatten gleichstehen, folgt aus § 43 Abs 1 Z 14 EPG (`NOR40233249`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 15 bis 19 (Justiz). 6 Ob 42/13i und 6 Ob 14/24p sind in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0128888** (6 Ob 42/13i): Beauftragt ist auch, wen der begünstigte Stifter als Organ bestellt hat, damit es seine Interessen wahrt. Die Entscheidung betrifft § 14 Abs 4; hier ist es eine Wertung.
* **OGH RS0126677:** Der Vorstand ist »grundsätzlich für zumindest drei Jahre zu bestellen«. Umgesetzt in `bestelldauerUnbedenklich`.
* **OGH RS0132490:** Drei Mitglieder verlangt das Gesetz »nicht aber zur Vertretung der Privatstiftung nach außen«. Genügen nach der Stiftungsurkunde zwei, können die zwei Übrigen weiter handeln.
* **OGH RS0131522 und RS0131523:** § 17 Abs 5 gilt auch für eine Gesellschaft, die einem Mitglied allein gehört und die es allein führt. Erst müssen die anderen Mitglieder zustimmen, dann das Gericht.
* **OGH 6 Ob 135/12i:** Er gilt nicht für Verträge einer Tochter-GmbH mit Angehörigen eines Mitglieds.
* **OGH 6 Ob 35/18t und RS0131960:** Für die Vergütung und eine Haftpflichtversicherung des Vorstands gilt § 19, nicht § 17 Abs 5.
* **OGH RS0128828:** Vor der Entscheidung des Gerichts besteht »kein Anspruch auf die Auszahlung einer Vergütung«.
* **OGH RS0128829:** Auch ehemalige Mitglieder dürfen den Antrag stellen.
* **OGH RS0112927:** Gibt die Stiftungserklärung einen konkreten Rahmen vor, entscheidet das Gericht nicht.
* **OGH RS0132609:** Jedes Mitglied kann eine Sitzung über grundlegende Angelegenheiten verlangen. Umgesetzt in `kannSitzungVerlangen`.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 15 bis 17, ErläutRV 981 BlgNR XXIV. GP zu Art. 28.

## Befunde

* **Der Cousin darf, der Neffe nicht** (`psg_vorstand_angehoerige`): Die Grenze ist der dritte Grad in der Seitenlinie.
* **Lebensgefährten waren zuerst nur halb erfasst** (`psg_vorstand_lebensgefaehrte`): Vom 1. Jänner bis 30. Dezember 2010 war die Lebensgefährtin einer Person ausgeschlossen, die an einer begünstigten Gesellschaft beteiligt war, nicht aber die des Begünstigten selbst. Die Erläuterungen nennen das ein ‚Redaktionsversehen‘.
* **Wer beide Genehmigungen in der falschen Reihenfolge holt, hat keine** (`psg_geschaeft_mit_mitglied`).
* **Zwei von drei Mitgliedern können einberufen, eines kann in wichtigen Fällen eine Sitzung verlangen** (`psg_einberufung`).

## Auslegung

* **§ 15 Abs 3:** Ob jemand „im Sinn des § 244 Abs. 2 UGB beteiligt“ ist, ist eine Eingabe (siehe `UGB.KonzernabschlussPflicht.beherrschung`).
* **§ 15 Abs 3a:** Die Regel gilt seit 31. Dezember 2010. Für die Zeit davor bleibt offen, ob Beauftragte ausgeschlossen waren.
* **§ 15 Abs 5:** Die Musterzeichnung ist hier nur bei neuen Mitgliedern verlangt.
* **§ 17 Abs 2 Satz 2:** Gerechnet ist, was nach Abzug der Schulden übrig bleibt. Eine Leistung kann Gläubiger auch sonst schädigen, etwa wenn danach das Geld auf dem Konto fehlt; das ist eine Wertung.
* **§ 9 Abs 2 Z 11, Mindeststand:** Gerechnet ist, dass er zusätzlich zu den Schulden übrig bleiben muss. Eine Stiftungserklärung kann ihn auch anders messen, etwa am Vermögen vor Abzug der Schulden; dann darf mehr ausgeschüttet werden.
* **§ 17 Abs 4:** Ob ein einzelnes Mitglied die Sitzung über Grundlegendes selbst einberufen darf oder nur verlangen kann, dass sie einberufen wird, ist nach RS0132609 offen.
* **§ 17 Abs 3:** Fehlt ein vorgeschriebenes Mitglied und müssen alle gemeinsam handeln, ist offen, ob die Übrigen genügen.

## Zeitlicher Bereich

Das Gesetz gilt seit 1. September 1993. § 15 ist für jede Fassung seither gerechnet. Bis Ende 2001 mussten zwei Mitglieder im Inland leben. §§ 16, 17 und 19 sind unverändert.

## Nicht modelliert

* @nicht-modelliert p17/abs1/satz1: Aufgaben des Vorstands (verwalten, vertreten, Stiftungszweck erfüllen); keine Bedingung.
* @nicht-modelliert p17/abs1/satz2: Er muss die Stiftungserklärung einhalten; die Folge einer Verletzung steht in §§ 27 und 29 PSG.
* @nicht-modelliert p17/abs2/satz1: Sorgfalt eines gewissenhaften Geschäftsleiters; die Haftung steht in § 29 PSG.
* Das Verfahren der gerichtlichen Genehmigung (§ 40 PSG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 17 und 19 PSG, § 43 Abs 1 Z 14 EPG, OGH RS0126677, RS0132490, RS0131522, RS0131523, RS0128828, RS0128829, RS0112927 (Zusammensetzung und Ausschluss, Bestellung, Vertretung, Sitzungen, Geschäfte mit Mitgliedern, Vergütung) | `psg_vorstand_angehoerige`, `psg_vorstand_lebensgefaehrte`, `psg_vorstand_aufenthalt`, `psg_vorstand_beauftragte`, `psg_vorstand_bestellung`, `psg_zuwendung_grenze`, `psg_vertretung`, `psg_einberufung`, `psg_geschaeft_mit_mitglied`, `psg_verguetung_vorstand`

namespace AustrianLawLean.PSG.Stiftungsvorstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Wer nicht hineindarf (§ 15 Abs 2 bis 3a) -/

/-- Wie jemand zu einer anderen Person steht. -/
inductive Naehe where
  /-- Es ist dieselbe Person. -/
  | selbst
  | ehegatte
  | eingetragenerPartner
  | lebensgefaehrte
  /-- Eltern, Kinder, Großeltern, Enkel und so weiter. -/
  | geradeLinie
  /-- Seitenlinie; Geschwister sind im zweiten, Neffen und Tanten im dritten, Cousins im vierten Grad verwandt. -/
  | seitenlinie (grad : Nat)
  | keine
  deriving DecidableEq, Repr

/-- Zu wem die Nähe besteht. -/
inductive Bezug where
  /-- Zu einem Begünstigten (§ 15 Abs 2). -/
  | begunstigter
  /-- Zu einer natürlichen Person, die an einem begünstigten Unternehmen beteiligt ist (§ 15 Abs 3). -/
  | beteiligter
  deriving DecidableEq, Repr

/-- Ab wann Lebensgefährten erfasst sind: nach Abs 3 seit 1. Jänner 2010, nach Abs 2 seit 31. Dezember 2010. -/
def Bezug.lebensgefaehrteAb : Bezug → Datum
  | .begunstigter => ⟨2010, 12, 31⟩
  | .beteiligter => ⟨2010, 1, 1⟩

/-- **§ 15 Abs 2 und 3 mit § 43 Abs 1 Z 14 EPG:** Schließt diese Nähe am Tag `tag` aus? Eingetragene Partner stehen seit 1. Jänner 2010 Ehegatten gleich.
    * @key p15/abs2
    * @key p15/abs3 -/
def Naehe.schliesstAus (n : Naehe) (b : Bezug) (tag : KalenderTag) : Bool :=
  match n with
  | .selbst | .ehegatte | .geradeLinie => true
  | .eingetragenerPartner => Datum.le ⟨2010, 1, 1⟩ tag.1
  | .lebensgefaehrte => Datum.le b.lebensgefaehrteAb tag.1
  | .seitenlinie grad => decide (grad ≤ 3)
  | .keine => false

/-- Wo jemand seinen gewöhnlichen Aufenthalt hat. -/
inductive Aufenthalt where
  | inland
  /-- In einem anderen Staat der EU oder des EWR. -/
  | euEwr
  | andererStaat
  deriving DecidableEq, Repr

/-- Eine Person, die Mitglied des Stiftungsvorstands sein soll. -/
structure Person where
  aufenthalt : Aufenthalt
  juristischePerson : Bool
  zuBegunstigtem : Naehe
  /-- Nähe zu jemandem, der im Sinn des § 244 Abs 2 UGB an einem begünstigten Unternehmen beteiligt ist. -/
  zuBeteiligtem : Naehe
  /-- Hat ihn ein Begünstigter oder eine andere ausgeschlossene Person beauftragt, ihre Interessen im Vorstand wahrzunehmen? -/
  beauftragt : Wertung
  deriving DecidableEq, Repr

/-- **§ 15 Abs 2 bis 3a:** Ist die Person am Tag `tag` vom Vorstand ausgeschlossen?
    * @key p15/abs2
    * @key p15/abs3
    * @key p15/abs3a -/
def Person.ausgeschlossen (p : Person) (tag : KalenderTag) : Wertung :=
  oder (ofBool (p.juristischePerson || p.zuBegunstigtem.schliesstAus .begunstigter tag || p.zuBeteiligtem.schliesstAus .beteiligter tag))
    (if Datum.le ⟨2010, 12, 31⟩ tag.1 then p.beauftragt else if p.beauftragt = .nein then .nein else .offen)

/-- **§ 15 Abs 1:** Zählt der Aufenthalt? Bis Ende 2001 nur im Inland, seither in der EU und im EWR.
    * @key p15/abs1 -/
def Aufenthalt.zaehlt (a : Aufenthalt) (tag : KalenderTag) : Bool :=
  match a with
  | .inland => true
  | .euEwr => Datum.le ⟨2002, 1, 1⟩ tag.1
  | .andererStaat => false

/-- Die Person als Mitglied im Sinn von `PSG.Privatstiftung`; `offenHeisst`: wie eine offene Wertung zählt. -/
def Person.alsMitglied (p : Person) (tag : KalenderTag) (offenHeisst : Bool) : Privatstiftung.Mitglied :=
  ⟨p.aufenthalt.zaehlt tag, p.ausgeschlossen tag = .ja || (p.ausgeschlossen tag = .offen && offenHeisst), p.juristischePerson⟩

/-- **§ 15 Abs 1 bis 3a:** Ist der Vorstand richtig zusammengesetzt? Drei Mitglieder, zwei mit passendem Aufenthalt, keines ausgeschlossen
    (`Privatstiftung.vorstandOk`). Vor dem 1. September 1993 `none`.
    * @key p15/abs1 -/
def richtigZusammengesetzt (tag : KalenderTag) (ps : List Person) : Option Wertung :=
  if Datum.lt tag.1 ⟨1993, 9, 1⟩ then none
  else if Privatstiftung.vorstandOk (ps.map (·.alsMitglied tag true)) then some .ja
  else if Privatstiftung.vorstandOk (ps.map (·.alsMitglied tag false)) then some .offen
  else some .nein

/-! ## Bestellung und Anmeldung (§ 15 Abs 4 und 5) -/

/-- Wer den Vorstand bestellt. Die Bestellung durch das Gericht steht in `PSG.Organe`. -/
inductive Besteller where
  | stifter
  | stiftungskurator
  /-- Ein anderes Organ oder eine andere Person, auch der Vorstand selbst (Kooptierung, OGH RS0128959). -/
  | andereStelle
  deriving DecidableEq, Repr

/-- **§ 15 Abs 4:** Kann er den Vorstand bestellen? Den ersten nur der Stifter oder der Stiftungskurator. Später kommt es auf die Stiftungserklärung an
    (§ 9 Abs 2 Z 1); den Kurator nennt § 15 Abs 4 dafür nicht. Fehlt ein Mitglied, bestellt es das Gericht (§ 27 Abs 1).
    * @key p15/abs4 -/
def Besteller.kannBestellen (b : Besteller) (ersterVorstand stiftungserklaerungSiehtEsVor : Bool) : Ausgang :=
  match b, ersterVorstand with
  | .andereStelle, true => .ausgeschlossen
  | _, true => .besteht
  | .stiftungskurator, false => .nichtGeregelt
  | _, false => if stiftungserklaerungSiehtEsVor then .besteht else .nichtGeregelt

/-- **OGH RS0126677:** Ist die Dauer der Bestellung unbedenklich? Ab drei Jahren und ohne Befristung ja. Darunter ist es offen, weil der OGH nur von einem
    Grundsatz spricht. -/
def bestelldauerUnbedenklich : Option Nat → Wertung
  | none => .ja
  | some monate => if 36 ≤ monate then .ja else .offen

/-- Was sich am Vorstand ändert. -/
inductive Aenderung where
  | neuesMitglied
  | ausscheiden
  | andereVertretungsbefugnis
  deriving DecidableEq, Repr

/-- Was der Anmeldung beiliegen muss. -/
inductive Beilage where
  /-- Nachweis der Bestellung oder Änderung in öffentlich beglaubigter Form. -/
  | nachweis
  /-- Öffentlich beglaubigte Musterzeichnung. -/
  | musterzeichnung
  deriving DecidableEq, Repr

/-- **§ 15 Abs 5:** Jede dieser Änderungen ist ohne Verzug anzumelden, mit diesen Beilagen.
    * @key p15/abs5/satz1
    * @key p15/abs5/satz2
    * @key p15/abs5/satz3 -/
def beilagen : Aenderung → List Beilage
  | .neuesMitglied => [.nachweis, .musterzeichnung]
  | .ausscheiden | .andereVertretungsbefugnis => [.nachweis]

/-! ## Zuwendungen und Gläubiger (§ 17 Abs 2 Satz 2) -/

/-- **§ 17 Abs 2 Satz 2, § 9 Abs 2 Z 11:** Wie viel kann die Privatstiftung an Begünstigte ausschütten, ohne dass Schulden oder der Mindeststand ungedeckt
    bleiben (Cent)? Lesart: Der Mindeststand der Stiftungserklärung (sonst 0) muss zusätzlich zu den Schulden übrig bleiben.
    * @key p17/abs2/satz2
    * @key p9/abs2/z11 -/
def hoechsteZuwendung (vermoegen schulden mindeststand : Nat) : Nat := vermoegen - schulden - mindeststand

/-- **§ 17 Abs 2 Satz 2:** Steht der Schutz der Gläubiger und des Mindeststands dieser Auszahlung nicht entgegen? Über dem Höchstbetrag schon. Sonst kommt es darauf
    an, ob die Leistung Gläubiger auf andere Weise schädigt. Ob sie dem Stiftungszweck und der Stiftungserklärung entspricht, ist hier nicht geprüft.
    * @key p17/abs2/satz2 -/
def glaeubigerschutzGewahrt (betrag vermoegen schulden mindeststand : Nat) (schaedigtGlaeubigerSonst : Wertung) : Wertung :=
  und (ofBool (decide (betrag ≤ hoechsteZuwendung vermoegen schulden mindeststand))) (nicht schaedigtGlaeubigerSonst)

/-! ## Vertretung (§ 16, § 17 Abs 3) -/

/-- **§ 16:** Ist richtig gezeichnet? Name der Privatstiftung und Unterschrift. Zur gleichen Regel der GmbH sagt der OGH, sie sei »nur eine
    Ordnungsvorschrift« (RS0014561). Überträgt man das auf § 16, macht ein Fehler das Geschäft nicht unwirksam; das ist eine Analogie.
    * @key p16/t1 -/
def richtigGezeichnet (nameDerPrivatstiftung unterschrift : Bool) : Bool := nameDerPrivatstiftung && unterschrift

/-- Wer nach der Stiftungserklärung gemeinsam vertritt. -/
inductive Vertretungsregel where
  /-- Die Stiftungserklärung sagt nichts: alle gemeinsam. -/
  | alleGemeinsam
  /-- So viele Mitglieder genügen. -/
  | genuegen (anzahl : Nat)
  deriving DecidableEq, Repr

/-- **§ 17 Abs 3 Satz 1 und 2 mit OGH RS0132490:** Ist die Privatstiftung wirksam vertreten? `vorgeschrieben`: so viele Mitglieder muss der Vorstand haben;
    `imAmt`: so viele hat er; `handelnd`: so viele haben unterschrieben; `ermaechtigt`: Der Vorstand hat die Handelnden für dieses Geschäft ermächtigt.
    * @key p17/abs3/satz1
    * @key p17/abs3/satz2 -/
def vertreten (regel : Vertretungsregel) (vorgeschrieben imAmt handelnd : Nat) (ermaechtigt : Bool) : Option Ausgang :=
  if imAmt < handelnd then none
  else if handelnd = 0 then some .ausgeschlossen
  else if ermaechtigt then some .besteht
  else match regel with
    | .genuegen n => some (if n ≤ handelnd then .besteht else .ausgeschlossen)
    | .alleGemeinsam => some (if handelnd < imAmt then .ausgeschlossen else if imAmt < vorgeschrieben then .offen else .besteht)

/-- **§ 17 Abs 3 Satz 3:** Ist eine Erklärung an die Privatstiftung zugegangen? Ein Mitglied genügt immer.
    * @key p17/abs3/satz3 -/
def zugegangen (mitgliederDieSieErhaltenHaben : Nat) : Bool := decide (1 ≤ mitgliederDieSieErhaltenHaben)

/-! ## Sitzungen (§ 17 Abs 4) -/

/-- Wer eine Sitzung einberuft. -/
inductive Einberufender where
  | vorsitzender
  | stellvertreter
  | mitglieder (anzahl : Nat)
  deriving DecidableEq, Repr

/-- **§ 17 Abs 4 mit OGH RS0132609:** Kann er die Sitzung einberufen? Vorsitz, Stellvertretung oder zwei Drittel der Mitglieder, in angemessener Frist. Ob
    weniger Mitglieder bei grundlegenden Angelegenheiten selbst einberufen dürfen, ist offen (siehe `kannSitzungVerlangen`).
    * @key p17/abs4 -/
def Einberufender.kannEinberufen (e : Einberufender) (mitglieder : Nat) (angemesseneFrist grundlegend : Wertung) : Option Ausgang :=
  let befugt : Option Wertung := match e with
    | .vorsitzender | .stellvertreter => some .ja
    | .mitglieder n => if n = 0 ∨ mitglieder < n then none else some (if 2 * mitglieder ≤ 3 * n then .ja else if grundlegend = .nein then .nein else .offen)
  befugt.map fun b => folgeWenn (und b angemesseneFrist)

/-- **OGH RS0132609:** Kann ein einzelnes Mitglied eine Sitzung verlangen? Ja, um grundlegende Angelegenheiten zu besprechen und zu entscheiden. -/
def kannSitzungVerlangen (grundlegend : Wertung) : Ausgang := folgeWenn grundlegend

/-! ## Geschäfte mit einem Mitglied (§ 17 Abs 5) -/

/-- Mit wem die Privatstiftung ein Geschäft schließt. -/
inductive Partner where
  /-- Mit einem Mitglied des Vorstands. -/
  | mitglied
  /-- Mit einer Gesellschaft, deren einziger Gesellschafter und Geschäftsführer ein Mitglied ist (OGH RS0131522). -/
  | gesellschaftNurDesMitglieds
  /-- Mit jemand anderem; `kommtGleich`: Wirtschaftlich ist es, als schlösse man mit dem Mitglied ab (OGH 6 Ob 35/18t). -/
  | andere (kommtGleich : Wertung)
  /-- Nicht die Privatstiftung schließt ab, sondern ihre Tochter-GmbH mit einem Angehörigen eines Mitglieds (OGH 6 Ob 135/12i). -/
  | tochterMitAngehoerigem
  deriving DecidableEq, Repr

/-- **§ 17 Abs 5:** Brauchen die anderen Mitglieder und das Gericht zuzustimmen? Nicht, wenn es einen Aufsichtsrat gibt (dann gilt § 25 Abs 3) oder wenn es um die
    Bezahlung für das Amt geht (§ 19).
    * @key p17/abs5 -/
def Partner.genehmigungNoetig (p : Partner) (hatAufsichtsrat bezahlungFuerDasAmt : Bool) : Wertung :=
  if hatAufsichtsrat || bezahlungFuerDasAmt then .nein
  else match p with
    | .mitglied | .gesellschaftNurDesMitglieds => .ja
    | .andere w => w
    | .tochterMitAngehoerigem => .nein

/-- **§ 17 Abs 5 mit OGH RS0131523:** Ist das Geschäft genehmigt? `uebrige`: die anderen Mitglieder; `zugestimmtVorGericht`: so viele haben zugestimmt, bevor das
    Gericht entschied. Ist eine Genehmigung nicht nötig, regelt Abs 5 nichts.
    * @key p17/abs5 -/
def Partner.genehmigt (p : Partner) (hatAufsichtsrat bezahlungFuerDasAmt : Bool) (uebrige zugestimmtVorGericht : Nat) (gerichtGenehmigt : Bool) :
    Option Ausgang :=
  if uebrige < zugestimmtVorGericht then none
  else some (match p.genehmigungNoetig hatAufsichtsrat bezahlungFuerDasAmt with
    | .nein => .nichtGeregelt
    | .ja => if zugestimmtVorGericht = uebrige && gerichtGenehmigt then .besteht else .ausgeschlossen
    | .offen => if zugestimmtVorGericht = uebrige && gerichtGenehmigt then .besteht else .offen)

/-! ## Vergütung (§ 19) -/

/-- Was die Stiftungserklärung zur Vergütung sagt. -/
inductive Verguetungsregel where
  | keine
  /-- Das Amt ist unbezahlt. -/
  | unentgeltlich
  /-- Der Betrag ergibt sich aus der Stiftungserklärung (Cent). -/
  | konkret (betrag : Nat)
  /-- Eine Stelle legt den Betrag fest; `none`: Sie hat es noch nicht getan. -/
  | durchStelle (festgelegt : Option Nat)
  deriving DecidableEq, Repr

/-- **§ 19 Abs 1 und 2 mit OGH RS0128828:** Welchen Betrag kann das Mitglied verlangen (Cent)? `none`: Es steht noch keiner fest, also gibt es noch nichts zu
    zahlen.
    * @key p19/abs1
    * @key p19/abs2 -/
def Verguetungsregel.betrag (r : Verguetungsregel) (vomGericht : Option Nat) : Option Nat :=
  match r with
  | .keine => vomGericht
  | .unentgeltlich => some 0
  | .konkret b => some b
  | .durchStelle b => b

/-- Wer beim Gericht den Antrag stellt, eine Vergütung festzusetzen. -/
inductive Antragsteller where
  | stiftungsorgan
  | organmitglied
  /-- Ein früheres Mitglied für seine eigene Zeit im Amt. -/
  | ehemaligesMitglied
  | andere
  deriving DecidableEq, Repr

/-- **§ 19 Abs 2 mit OGH RS0128829 und RS0112927:** Kann er den Antrag stellen? Regelt die Stiftungserklärung die Höhe, entscheidet das Gericht nicht.
    * @key p19/abs2 -/
def Antragsteller.kannBeantragen (a : Antragsteller) (r : Verguetungsregel) : Ausgang :=
  if r ≠ .keine then .ausgeschlossen
  else match a with
    | .andere => .ausgeschlossen
    | _ => .besteht

/-! ## Sätze und Beispiele -/

private def heute : KalenderTag := kt 2026 3 2

/-- Eine Person ohne Nähe zu Begünstigten, die im Inland lebt. -/
def unabhaengig : Person := ⟨.inland, false, .keine, .keine, .nein⟩

/-- **§ 15 Abs 2 und 3:** Kind, Neffe und Ehefrau eines Begünstigten dürfen nicht in den Vorstand, sein Cousin schon. Eine GmbH nie. Eingetragene Partner stehen
    Ehegatten gleich. -/
theorem psg_vorstand_angehoerige :
    { unabhaengig with zuBegunstigtem := .geradeLinie }.ausgeschlossen heute = .ja ∧
    { unabhaengig with zuBegunstigtem := .seitenlinie 3 }.ausgeschlossen heute = .ja ∧
    { unabhaengig with zuBegunstigtem := .seitenlinie 4 }.ausgeschlossen heute = .nein ∧
    { unabhaengig with zuBegunstigtem := .ehegatte }.ausgeschlossen heute = .ja ∧
    { unabhaengig with zuBegunstigtem := .selbst }.ausgeschlossen heute = .ja ∧
    { unabhaengig with zuBeteiligtem := .selbst }.ausgeschlossen heute = .ja ∧
    { unabhaengig with zuBeteiligtem := .seitenlinie 4 }.ausgeschlossen heute = .nein ∧
    { unabhaengig with juristischePerson := true }.ausgeschlossen heute = .ja ∧
    { unabhaengig with zuBegunstigtem := .eingetragenerPartner }.ausgeschlossen (kt 2010 1 1) = .ja ∧
    { unabhaengig with zuBegunstigtem := .eingetragenerPartner }.ausgeschlossen (kt 2009 12 31) = .nein ∧
    unabhaengig.ausgeschlossen heute = .nein := by
  decide

/-- **§ 15 Abs 2 und 3, frühere Fassungen:** Im Jahr 2010 war die Lebensgefährtin eines Beteiligten schon ausgeschlossen, die eines Begünstigten erst am letzten Tag
    des Jahres. -/
theorem psg_vorstand_lebensgefaehrte :
    { unabhaengig with zuBeteiligtem := .lebensgefaehrte }.ausgeschlossen (kt 2009 12 31) = .nein ∧
    { unabhaengig with zuBeteiligtem := .lebensgefaehrte }.ausgeschlossen (kt 2010 1 1) = .ja ∧
    { unabhaengig with zuBegunstigtem := .lebensgefaehrte }.ausgeschlossen (kt 2010 12 30) = .nein ∧
    { unabhaengig with zuBegunstigtem := .lebensgefaehrte }.ausgeschlossen (kt 2010 12 31) = .ja := by
  decide

/-- **§ 15 Abs 1:** Drei Mitglieder, davon zwei in der EU oder im EWR. Bis Ende 2001 zählte nur das Inland. -/
theorem psg_vorstand_aufenthalt :
    let eu : Person := { unabhaengig with aufenthalt := .euEwr }
    let fern : Person := { unabhaengig with aufenthalt := .andererStaat }
    richtigZusammengesetzt heute [eu, eu, fern] = some .ja ∧ richtigZusammengesetzt heute [eu, fern, fern] = some .nein ∧
    richtigZusammengesetzt heute [eu, eu] = some .nein ∧ richtigZusammengesetzt (kt 2002 1 1) [eu, eu, unabhaengig] = some .ja ∧
    richtigZusammengesetzt (kt 2001 12 31) [eu, eu, unabhaengig] = some .nein ∧
    richtigZusammengesetzt (kt 1993 9 1) [unabhaengig, unabhaengig, fern] = some .ja ∧
    richtigZusammengesetzt (kt 1993 8 31) [unabhaengig, unabhaengig, unabhaengig] = none := by
  decide

/-- **§ 15 Abs 3a:** Wer im Auftrag eines Begünstigten im Vorstand sitzt, ist seit 31. Dezember 2010 ausgeschlossen. Ist der Auftrag unklar, ist auch der Vorstand
    unklar besetzt, aber nur, wenn sonst alles stimmt. -/
theorem psg_vorstand_beauftragte :
    { unabhaengig with beauftragt := .ja }.ausgeschlossen (kt 2010 12 31) = .ja ∧
    { unabhaengig with beauftragt := .ja }.ausgeschlossen (kt 2010 12 30) = .offen ∧
    unabhaengig.ausgeschlossen (kt 2010 12 30) = .nein ∧
    richtigZusammengesetzt heute [unabhaengig, unabhaengig, { unabhaengig with beauftragt := .ja }] = some .nein ∧
    richtigZusammengesetzt heute [unabhaengig, unabhaengig, { unabhaengig with beauftragt := .offen }] = some .offen ∧
    richtigZusammengesetzt heute [unabhaengig, { unabhaengig with beauftragt := .offen }] = some .nein := by
  decide

/-- **§ 15 Abs 4 und 5, OGH RS0126677:** Den ersten Vorstand bestellt der Stifter oder der Kurator, ein Beirat erst die späteren, und nur, wenn es die
    Stiftungserklärung vorsieht. -/
theorem psg_vorstand_bestellung :
    Besteller.stifter.kannBestellen true false = .besteht ∧ Besteller.stiftungskurator.kannBestellen true false = .besteht ∧
    Besteller.andereStelle.kannBestellen true true = .ausgeschlossen ∧ Besteller.andereStelle.kannBestellen false true = .besteht ∧
    Besteller.stifter.kannBestellen false true = .besteht ∧ Besteller.stifter.kannBestellen false false = .nichtGeregelt ∧
    Besteller.stiftungskurator.kannBestellen false true = .nichtGeregelt ∧
    bestelldauerUnbedenklich (some 36) = .ja ∧ bestelldauerUnbedenklich (some 35) = .offen ∧ bestelldauerUnbedenklich none = .ja ∧
    beilagen .neuesMitglied = [.nachweis, .musterzeichnung] ∧ beilagen .ausscheiden = [.nachweis] ∧ beilagen .andereVertretungsbefugnis = [.nachweis] := by
  decide

/-- **§ 17 Abs 2 Satz 2:** Bei 500 000 Euro Vermögen, 200 000 Euro Schulden und 100 000 Euro Mindeststand sind höchstens 200 000 Euro möglich. Bei mehr Schulden als
    Vermögen nichts. -/
theorem psg_zuwendung_grenze :
    hoechsteZuwendung 50000000 20000000 10000000 = 20000000 ∧ glaeubigerschutzGewahrt 20000000 50000000 20000000 10000000 .nein = .ja ∧
    glaeubigerschutzGewahrt 20000001 50000000 20000000 10000000 .nein = .nein ∧ glaeubigerschutzGewahrt 20000000 50000000 20000000 10000000 .ja = .nein ∧
    glaeubigerschutzGewahrt 20000000 50000000 20000000 10000000 .offen = .offen ∧ glaeubigerschutzGewahrt 1 10000000 20000000 0 .nein = .nein := by
  decide

/-- **§ 16, § 17 Abs 3, OGH RS0132490:** Ohne Regel müssen alle drei unterschreiben. Genügen zwei, können sie auch handeln, wenn der dritte Platz leer ist. Eine
    Ermächtigung reicht für einen allein. -/
theorem psg_vertretung :
    vertreten .alleGemeinsam 3 3 3 false = some .besteht ∧ vertreten .alleGemeinsam 3 3 2 false = some .ausgeschlossen ∧
    vertreten .alleGemeinsam 3 2 2 false = some .offen ∧ vertreten (.genuegen 2) 3 2 2 false = some .besteht ∧
    vertreten (.genuegen 2) 3 3 1 false = some .ausgeschlossen ∧ vertreten .alleGemeinsam 3 3 1 true = some .besteht ∧
    vertreten .alleGemeinsam 3 3 0 true = some .ausgeschlossen ∧ vertreten .alleGemeinsam 3 2 3 false = none ∧
    zugegangen 1 = true ∧ zugegangen 0 = false ∧
    richtigGezeichnet true true = true ∧ richtigGezeichnet false true = false ∧ richtigGezeichnet true false = false := by
  decide

/-- **§ 17 Abs 4, OGH RS0132609:** Zwei von drei Mitgliedern reichen, zwei von vier nicht. Bei Grundlegendem kann auch einer allein eine Sitzung
    verlangen; ob er sie selbst einberufen darf, ist offen. -/
theorem psg_einberufung :
    (Einberufender.mitglieder 2).kannEinberufen 3 .ja .nein = some .besteht ∧ (Einberufender.mitglieder 2).kannEinberufen 4 .ja .nein = some .nichtGeregelt ∧
    (Einberufender.mitglieder 3).kannEinberufen 4 .ja .nein = some .besteht ∧ (Einberufender.mitglieder 1).kannEinberufen 3 .ja .ja = some .offen ∧
    (Einberufender.mitglieder 1).kannEinberufen 3 .ja .nein = some .nichtGeregelt ∧ (Einberufender.mitglieder 1).kannEinberufen 3 .nein .ja = some .nichtGeregelt ∧
    kannSitzungVerlangen .ja = .besteht ∧ kannSitzungVerlangen .nein = .nichtGeregelt ∧ kannSitzungVerlangen .offen = .offen ∧
    Einberufender.stellvertreter.kannEinberufen 3 .ja .nein = some .besteht ∧ Einberufender.vorsitzender.kannEinberufen 3 .nein .nein = some .nichtGeregelt ∧
    Einberufender.vorsitzender.kannEinberufen 3 .offen .nein = some .offen ∧ (Einberufender.mitglieder 4).kannEinberufen 3 .ja .nein = none ∧
    (Einberufender.mitglieder 0).kannEinberufen 3 .ja .ja = none ∧ (Einberufender.mitglieder 3).kannEinberufen 3 .ja .nein = some .besteht := by
  decide

/-- **§ 17 Abs 5:** Ein Mitglied will der Privatstiftung ein Haus verkaufen: Die beiden anderen müssen zustimmen und danach das Gericht. Hat das Gericht vor der
    zweiten Zustimmung entschieden, reicht es nicht. Für die Bezahlung des Amts gilt das nicht. -/
theorem psg_geschaeft_mit_mitglied :
    Partner.mitglied.genehmigt false false 2 2 true = some .besteht ∧ Partner.mitglied.genehmigt false false 2 1 true = some .ausgeschlossen ∧
    Partner.mitglied.genehmigt false false 2 2 false = some .ausgeschlossen ∧ Partner.mitglied.genehmigt true false 2 0 false = some .nichtGeregelt ∧
    Partner.mitglied.genehmigt false true 2 0 false = some .nichtGeregelt ∧ Partner.gesellschaftNurDesMitglieds.genehmigt false false 2 2 false = some .ausgeschlossen ∧
    (Partner.andere .offen).genehmigt false false 2 0 false = some .offen ∧ (Partner.andere .offen).genehmigt false false 2 2 true = some .besteht ∧
    (Partner.andere .offen).genehmigt false false 2 1 true = some .offen ∧ (Partner.andere .offen).genehmigt false false 2 2 false = some .offen ∧
    (Partner.andere .nein).genehmigt false false 2 0 false = some .nichtGeregelt ∧ Partner.tochterMitAngehoerigem.genehmigt false false 2 0 false = some .nichtGeregelt ∧
    Partner.mitglied.genehmigt false false 2 3 true = none := by
  decide

/-- **§ 19:** Ohne Regel gibt es Geld erst, wenn das Gericht den Betrag bestimmt hat. Nennt die Stiftungserklärung einen Betrag, gilt er, und das Gericht entscheidet
    nicht. -/
theorem psg_verguetung_vorstand :
    Verguetungsregel.keine.betrag none = none ∧ Verguetungsregel.keine.betrag (some 1200000) = some 1200000 ∧
    (Verguetungsregel.konkret 900000).betrag (some 1200000) = some 900000 ∧ Verguetungsregel.unentgeltlich.betrag none = some 0 ∧
    (Verguetungsregel.durchStelle none).betrag (some 1200000) = none ∧ (Verguetungsregel.durchStelle (some 5)).betrag none = some 5 ∧
    Antragsteller.organmitglied.kannBeantragen .keine = .besteht ∧ Antragsteller.stiftungsorgan.kannBeantragen .keine = .besteht ∧
    Antragsteller.ehemaligesMitglied.kannBeantragen .keine = .besteht ∧ Antragsteller.andere.kannBeantragen .keine = .ausgeschlossen ∧
    Antragsteller.organmitglied.kannBeantragen (.konkret 900000) = .ausgeschlossen := by
  decide

end AustrianLawLean.PSG.Stiftungsvorstand
