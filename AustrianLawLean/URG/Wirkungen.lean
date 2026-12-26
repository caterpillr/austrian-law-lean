import AustrianLawLean.IO.AnfechtungKrise
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Wirkungen des Reorganisationsverfahrens: Anfechtung, Verträge, Eigenkapitalersatz (§§ 18 bis 21 URG)

Fassung: RIS, Unternehmensreorganisationsgesetz (Gesetzesnummer `10003479`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 18 (`NOR40119979`), § 19 (`NOR12039446`), § 20 (`NOR40119980`), § 21 (`NOR40045394`).

Wird die Firma später doch insolvent, kann der Insolvenzverwalter viele Zahlungen und Geschäfte aus der Zeit davor anfechten (§§ 27 bis 43 IO). Das URG ändert daran einiges:

* **Wer während des Verfahrens hilft, ist geschützt.** Kredite zur Überbrückung mit Zustimmung des Prüfers und Maßnahmen aus dem genehmigten Plan sind nur anfechtbar, wenn der Helfer Bescheid wusste und der Prüfer nicht.
* **In den ersten 30 Tagen** geht es auch ohne Zustimmung des Prüfers, der Schutz ist dann aber schwächer.
* **Scheitert das Verfahren,** zählt seine Dauer bei den Anfechtungsfristen nicht mit.
* **Verträge laufen weiter.** Klauseln, nach denen der Vertrag oder Kredit wegen der Einleitung endet, sind unzulässig.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 31 URG (Justiz, VwGH, VfGH): keine zu §§ 18 bis 21. Wie die §§ 27 bis 43 IO zu verstehen sind, steht in `IO.Anfechtungsgruende` und `IO.AnfechtungKrise`.

**Materialien** (734 BlgNR XX. GP, Erläuterungen zu §§ 18 bis 21; Bericht des Justizausschusses, 813 BlgNR XX. GP): Handlungen vor der Einleitung bekommen die ganze Dauer des Verfahrens dazu, Handlungen während des Verfahrens nur den Rest. Rücktritt und Terminsverlust wegen Verzugs bleiben erlaubt. Der Unternehmer darf Überbrückungskredite auch ohne Zustimmung des Prüfers aufnehmen, sie sind dann nur nicht geschützt (so der Bericht des Justizausschusses; für den Bedarf der ersten 30 Tage gibt § 20 Abs 3 aber einen schwächeren Schutz). ‚Für‘ die ersten 30 Tage meint den Bedarf dieser Tage, nicht jeden Kredit, der in ihnen aufgenommen wird.

## Spannungen

### Der Schutz vor Anfechtung hängt nach den Erläuterungen auch vom Ausgang des Verfahrens ab

**Art:** Materialien

**Wortlaut:** § 20 Abs 2 und 3 (`NOR40119980`) schützen Überbrückungsmaßnahmen, ohne nach dem Ausgang des Verfahrens oder nach einer Mitteilung über die Insolvenz zu fragen.

**Materialien:** 734 BlgNR XX. GP zu § 13: ‚Der in § 20 statuierte Anfechtungsschutz kommt nur im Falle des § 12 Abs. 1 zum Tragen.‘ Das hieße: nur, wenn das Gericht das Verfahren aufhebt. Zu § 10: ‚Wurde den Vertragspartnern von Überbrückungsmaßnahmen vom Eintritt der Insolvenz ordnungsgemäß berichtet, so kommt der in § 20 statuierte Anfechtungsschutz nicht mehr zum Tragen.‘ Die Erläuterungen zu § 18 passen schlecht zum ersten Satz: Die Fristen werden verlängert, wenn das Verfahren eingestellt wurde, und das soll gerade beim Schutz nach § 20 Abs 3 Nachteile für die Gläubiger verhindern.

**Modell:** `schutz` nimmt die Sicht als Eingabe; `urg_schutz_sicht` zeigt die Fälle, in denen sich die beiden unterscheiden. Eine Entscheidung dazu fand sich nicht.

## Befunde

* **Ein Kredit am fünften Tag ist nicht automatisch geschützt** (`urg_erste_dreissig_tage`): Es kommt darauf an, wofür das Geld gebraucht wird.
* **Fahrlässigkeit schadet dem Helfer nicht, Wissen schon** (`urg_schutz`).
* **Geschenke sind nicht geschützt** (`urg_schutz_grenzen`): § 20 Abs 2 nennt nur §§ 28, 30 und 31 IO, nicht § 29.
* **Handlungen während des Verfahrens bleiben anfechtbar, wenn es in der Frist gescheitert ist** (`urg_frist_waehrend_verfahren`), wie lange es auch gedauert hat.
* **Der Gesellschafter muss auf den Plan warten** (`urg_eigenkapitalersatz`): Nur Maßnahmen aus dem Plan sind vom Eigenkapitalersatz frei, sein Überbrückungskredit nicht.

## Auslegung

* **§ 18:** Zu verlängern sind die Fristen, die vom Tag der Eröffnung zurückgerechnet werden (§§ 28 bis 31 IO). Die Klagefrist nach § 43 Abs 2 IO ist nicht gemeint, weil das Verfahren „während der Anfechtungsfrist“ eingestellt worden sein muss. Die Dauer rechnet das Modell in Tagen von der Zustellung der Einleitung an den Unternehmer bis zur Einstellung. Nach einer Aufhebung verlängert sich nichts.
* **§ 18, Insolvenz vor der Einstellung:** Läuft das Reorganisationsverfahren bei der Eröffnung noch oder wird es erst danach eingestellt, passt der Wortlaut nicht („während der Anfechtungsfrist eingestellt“). Der Zweck passt schon: Nach den Erläuterungen soll niemand die Insolvenz hinausschieben, bis die Fristen abgelaufen sind. Kommt es darauf an, sagt das Modell `offen`.
* **§ 19:** „zugezählt“ heißt ausbezahlt. Darf die Bank die Auszahlung eines erst zugesagten Kredits verweigern, regelt § 19 nicht. Knüpft die Klausel schon an den Antrag an, sagt das Modell `offen`: Der Wortlaut nennt nur die Einleitung, die Klausel könnte sie aber umgehen.
* **§ 20 Abs 1:** Die 30 Tage nach der Aufhebung sind eine Frist für eine Handlung; ihr Ende rückt an freien Tagen auf den nächsten Werktag (`MaterielleFrist.inFrist`).
* **§ 20 Abs 2:** Dass der Gegner Bescheid wusste, muss feststehen, auch bei nahen Angehörigen. Nach der IO müssten sie beweisen, dass sie nichts wussten.
* **§ 20 Abs 3:** Musste der Gegner die Zahlungsunfähigkeit kennen, wird er behandelt, als hätte er sie weder gekannt noch kennen müssen. Ist nicht geklärt, was er wusste, und kommt es darauf an, sagt das Modell `offen`.

## Zeitlicher Bereich

Verfahren, die vor dem 1. Juli 2010 eröffnet wurden, und die Krisenanfechtung von Handlungen vor diesem Tag sind `offen`, wie in `IO.Anfechtungsgruende`. § 21 heißt seit 1. Jänner 2004 so, davor stand „Regeln“ statt „Bestimmungen“ (`NOR12039458`). Die neue Fassung gilt für Reorganisationsverfahren, die nach dem 31. Dezember 2003 eingeleitet werden (Art. VI Abs 7 BGBl. I Nr. 92/2003, `NOR40045691`). Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* Die Gründe der Anfechtung selbst (`IO.Anfechtungsgruende`, `IO.AnfechtungKrise`) und wann ein Kredit Eigenkapital ersetzt (`EKEG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 21 URG (Reorganisationsverfahren: längere Anfechtungsfristen, unzulässige Klauseln, Schutz von Überbrückungs- und Reorganisationsmaßnahmen, Eigenkapitalersatz) | `urg_anfechtungsfrist`, `urg_frist_waehrend_verfahren`, `urg_frist_laeuft_noch`, `urg_klauseln`, `urg_reorganisationsmassnahme`, `urg_schutzstufe`, `urg_schutz_sicht`, `urg_erste_dreissig_tage`, `urg_schutz`, `urg_schutz_grenzen`, `urg_kennenmuessen`, `urg_eigenkapitalersatz`

namespace AustrianLawLean.URG.Wirkungen

open AustrianLawLean.EO.Rechtshandlung438 (Kenntnis439)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Anfechtungsgruende (inLetztenMonaten)
open AustrianLawLean.IO.AnfechtungKrise (Vorgang krisenhandlung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Längere Anfechtungsfristen (§ 18) -/

/-- Der Tag, mit dem man rechnet, wenn die Dauer des Verfahrens nicht zählt: Eine Handlung vor der Einleitung rückt um die ganze Dauer nach vorne, eine während des Verfahrens bis zu dessen Ende. -/
def ohneVerfahrensdauer (einleitung einstellung handlung : Datum) : Datum :=
  if Datum.lt handlung einleitung then handlung.plusTage (einstellung.toTag - einleitung.toTag)
  else if Datum.lt handlung einstellung then einstellung else handlung

/-- **§ 18 mit §§ 28 bis 31 IO:** Liegt die Handlung in den letzten `monate` Monaten vor der Eröffnung des Insolvenzverfahrens, wenn davor ein Reorganisationsverfahren eingestellt wurde? Verlängert wird nur, wenn die Einstellung selbst noch in der Frist liegt. `einstellung = none`: Das Verfahren läuft bei der Eröffnung noch; dann, und wenn es erst danach eingestellt wird, ist es `offen`, soweit es darauf ankommt. Ergebnis `none`: Einstellung vor der Einleitung.
    * @key p18/t1 -/
def inVerlaengerterFrist (bekanntmachung : Datum) (monate : Nat) (einleitung : Datum) (einstellung : Option Datum) (handlung : Datum) : Option Wertung :=
  let kurz := inLetztenMonaten bekanntmachung handlung monate
  let lang := fun ende => inLetztenMonaten bekanntmachung (ohneVerfahrensdauer einleitung ende handlung) monate
  let laeuftNoch := if kurz = lang bekanntmachung then kurz else .offen
  match einstellung with
  | none => some laeuftNoch
  | some e =>
    if Datum.lt e einleitung then none
    else if Datum.lt bekanntmachung e then some laeuftNoch
    else some (match inLetztenMonaten bekanntmachung e monate with
      | .ja => lang e
      | .nein => kurz
      | .offen => if kurz = lang e then kurz else .offen)

/-! ## Unzulässige Klauseln (§ 19) -/

/-- Was nach der Klausel geschehen soll. -/
inductive Folge where
  /-- Die andere Seite darf zurücktreten, oder der Vertrag ist aufgelöst. -/
  | vertragsende
  /-- Ein ausbezahlter Kredit wird sofort fällig. -/
  | kreditFaellig
  /-- Ein zugesagter Kredit wird nicht ausbezahlt. -/
  | keineAuszahlung
  deriving DecidableEq, Repr

/-- Wann die Klausel greifen soll. -/
inductive Anlass where
  /-- Bei der Einleitung des Reorganisationsverfahrens. -/
  | einleitung
  /-- Schon beim Antrag darauf. -/
  | antrag
  /-- Aus einem anderen Grund, etwa bei Zahlungsverzug. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 19:** Ist die Klausel zulässig? `nichtGeregelt`: § 19 verbietet sie nicht.
    * @key p19/t1 -/
def klausel : Folge → Anlass → Ausgang
  | .keineAuszahlung, _ | _, .anderer => .nichtGeregelt
  | _, .einleitung => .ausgeschlossen
  | _, .antrag => .offen

/-! ## Geschützte Maßnahmen (§ 20) -/

/-- **§ 20 Abs 1:** Ist es eine Reorganisationsmaßnahme? Sie steht im Plan, auf Grund dessen das Verfahren aufgehoben worden ist, und fällt in das Verfahren oder in die 30 Tage nach der Aufhebung oder in die Zeit, in der noch ein Prüfer bestellt ist (`prueferNochBestellt`). `aufhebung = none`: Es wurde nicht aufgehoben.
    * @key p20/abs1 -/
def reorganisationsmassnahme (imPlan prueferNochBestellt : Bool) (einleitung : Datum) (aufhebung : Option Datum) (handlung : Datum) : Wertung :=
  match aufhebung with
  | none => .nein
  | some a => (Wertung.ofBool (imPlan && Datum.le einleitung handlung)).und ((inFrist (argKalender .offen) (a.plusTage 30) handlung).oder (Wertung.ofBool prueferNochBestellt))

/-- **§ 20 Abs 1:** Ist es eine Überbrückungsmaßnahme? Sie fällt in das Verfahren und hält den gewöhnlichen Betrieb aufrecht. `ende`: Tag der Aufhebung oder Einstellung, `none`: Es läuft noch.
    * @key p20/abs1 -/
def ueberbrueckungsmassnahme (gewoehnlicherBetrieb : Wertung) (einleitung : Datum) (ende : Option Datum) (handlung : Datum) : Wertung :=
  (Wertung.ofBool (Datum.le einleitung handlung && ende.all fun e => Datum.le handlung e)).und gewoehnlicherBetrieb

/-- Wie weit der Helfer geschützt ist. -/
inductive Schutz where
  /-- Abs 2: Nur wer Bescheid wusste, muss mit der Anfechtung rechnen, und nur wegen Umständen, die der Prüfer nicht kannte. -/
  | stark
  /-- Abs 3: Es schadet nur nicht, dass man die Zahlungsunfähigkeit hätte kennen müssen. -/
  | schwach
  /-- Kein besonderer Schutz, es gilt die IO. -/
  | keiner
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Welcher Ansicht man zu § 20 folgt (siehe ‚Spannungen‘). -/
inductive Sicht where
  /-- Nur der Text des § 20. -/
  | wortlaut
  /-- Die Erläuterungen zu §§ 10 und 13. -/
  | materialien
  deriving DecidableEq, Repr

/-- Was die Erläuterungen für den Schutz zusätzlich verlangen. -/
structure Verlauf where
  /-- Das Gericht hat das Verfahren aufgehoben (§ 12). `nein`: eingestellt, `offen`: Es läuft noch. -/
  aufgehoben : Wertung
  /-- Der Prüfer hatte dem Partner schon mitgeteilt, dass der Unternehmer insolvent ist (§ 10 Abs 2). -/
  insolvenzMitgeteilt : Bool
  deriving DecidableEq, Repr

/-- **§ 20 Abs 2 Satz 1, Abs 3 Satz 1:** Welchen Schutz hat die Maßnahme nach dem Wortlaut? `ersteDreissigTage`: Sie deckt den Bedarf der ersten 30 Tage nach der Einleitung.
    * @key p20/abs2/satz1
    * @key p20/abs3/satz1 -/
def schutzNachWortlaut (reorganisation ueberbrueckung : Wertung) (prueferStimmteZu : Bool) (ersteDreissigTage : Wertung) : Schutz :=
  match reorganisation.oder (ueberbrueckung.und (Wertung.ofBool prueferStimmteZu)) with
  | .ja => .stark
  | .offen => .offen
  | .nein => match ueberbrueckung.und ersteDreissigTage with
    | .ja => .schwach
    | .offen => .offen
    | .nein => .keiner

/-- **§ 20 Abs 2 und 3:** Welchen Schutz hat die Maßnahme? Nach den Erläuterungen fällt er weg, wenn das Verfahren nicht aufgehoben wurde oder der Partner von der Insolvenz wusste, weil der Prüfer sie ihm mitgeteilt hatte.
    * @key p20/abs2/satz1
    * @key p20/abs3/satz1 -/
def schutz (s : Sicht) (v : Verlauf) (reorganisation ueberbrueckung : Wertung) (prueferStimmteZu : Bool) (ersteDreissigTage : Wertung) : Schutz :=
  let nachWortlaut := schutzNachWortlaut reorganisation ueberbrueckung prueferStimmteZu ersteDreissigTage
  match s with
  | .wortlaut => nachWortlaut
  | .materialien =>
    if v.insolvenzMitgeteilt then .keiner
    else match v.aufgehoben with
      | .ja => nachWortlaut
      | .nein => .keiner
      | .offen => if nachWortlaut = .keiner then .keiner else .offen

/-- **§ 20 Abs 2 Satz 3, Abs 3 Satz 2:** Welchen Schutz hat eine Rückzahlung oder Sicherheit für die Forderung aus der Maßnahme? Denselben, aber nur solange ein Prüfer bestellt war.
    * @key p20/abs2/satz3
    * @key p20/abs3/satz2 -/
def schutzDerRueckzahlung (massnahme : Schutz) (prueferBestellt : Bool) : Schutz := if prueferBestellt then massnahme else .keiner

/-- Die Gründe der Anfechtung nach der IO. -/
inductive Grund where
  /-- § 28: Benachteiligung. -/
  | benachteiligung
  /-- § 29: Geschenke. -/
  | schenkung
  /-- § 30: Begünstigung. -/
  | beguenstigung
  /-- § 31: Kenntnis der Zahlungsunfähigkeit. -/
  | krise
  deriving DecidableEq, Repr

/-- **§ 20 Abs 2:** Kann bei starkem Schutz angefochten werden? `nachIO`: Der Grund liegt nach der IO vor. Dazu muss der Prüfer die Umstände nicht gekannt haben, und der Gegner muss Bescheid gewusst haben: bei § 28 über Nachteil und Absicht, bei § 30 über Begünstigung und Absicht, bei § 31 über die Zahlungsunfähigkeit. § 29 IO bleibt, wie er ist.
    * @key p20/abs2/satz1
    * @key p20/abs2/satz2 -/
def trotzStarkemSchutz (g : Grund) (nachIO prueferKannteUmstaende : Wertung) (gegner : Kenntnis439) : Wertung :=
  match g with
  | .schenkung => nachIO
  | .benachteiligung | .beguenstigung | .krise => nachIO.und (prueferKannteUmstaende.nicht.und gegner.bekanntW)

/-- **§ 20 Abs 3 mit § 31 IO:** Kann bei schwachem Schutz nach § 31 IO angefochten werden? Wie `IO.AnfechtungKrise.krisenhandlung`, aber dass der Gegner die Zahlungsunfähigkeit hätte kennen müssen, schadet ihm nicht. Für die anderen Gründe ändert Abs 3 nichts.
    * @key p20/abs3/satz1 -/
def kriseTrotzSchwachemSchutz (zeit angehoeriger : Wertung) (v : Vorgang) (gegner : Kenntnis439) (vorhersehbar : Wertung) : Wertung :=
  let f := fun k => krisenhandlung zeit angehoeriger v k vorhersehbar
  match gegner with
  | .bekannt => f .bekannt
  | .mussteBekanntSein | .weder => f .weder
  | .offen => if f .bekannt = f .weder then f .weder else .offen

/-! ## Eigenkapitalersatz (§ 21) -/

/-- **§ 21:** Ersetzt der Kredit eines Gesellschafters Eigenkapital? `nachEKEG`: Ergebnis nach dem EKEG (`EKEG.Gesellschafter.ersetztEigenkapital`). Ist der Kredit eine Reorganisationsmaßnahme, nein.
    * @key p21/t1 -/
def ersetztEigenkapital (nachEKEG reorganisation : Wertung) : Wertung := nachEKEG.und reorganisation.nicht

/-! ## Beispiele und Sätze -/

/-- **§ 18:** Eröffnung am 12. November 2026, das Reorganisationsverfahren lief vom 1. März bis 30. Mai 2026, also 90 Tage. Eine Zahlung vom 2. März oder 12. Februar läge nicht mehr in den letzten sechs Monaten, zählt nun aber doch. Vor dem 11. Februar ist es auch so zu lange her. War das Verfahren schon im April zu Ende, bleibt es bei den sechs Monaten. -/
theorem urg_anfechtungsfrist :
    let e : Datum := ⟨2026, 11, 12⟩
    let f := inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩ (some ⟨2026, 5, 30⟩)
    inLetztenMonaten e ⟨2026, 2, 12⟩ 6 = .nein ∧ f ⟨2026, 2, 12⟩ = some .ja ∧ f ⟨2026, 2, 11⟩ = some .offen ∧ f ⟨2026, 2, 10⟩ = some .nein ∧ f ⟨2026, 3, 1⟩ = some .ja ∧ f ⟨2026, 5, 29⟩ = some .ja ∧ f ⟨2026, 6, 15⟩ = some .ja ∧
    f ⟨2026, 11, 13⟩ = some .nein ∧ inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩ (some ⟨2026, 4, 30⟩) ⟨2026, 4, 1⟩ = some .nein ∧ inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩ (some ⟨2026, 5, 12⟩) ⟨2026, 4, 1⟩ = some .offen ∧ inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩ (some ⟨2026, 5, 12⟩) ⟨2026, 6, 1⟩ = some .ja ∧
    inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ = some .ja ∧ inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩ (some ⟨2026, 2, 1⟩) ⟨2026, 6, 1⟩ = none := by
  decide +kernel

/-- **§ 18:** Eröffnung am 12. November 2026, das Reorganisationsverfahren lief seit 1. März noch. Eine Zahlung vom Februar oder April ist `offen`, eine vom Juni liegt ohnehin in den sechs Monaten, eine vom Jänner 2025 ist auch mit der Verlängerung zu alt. Dasselbe gilt, wenn das Verfahren erst nach der Eröffnung eingestellt wurde. -/
theorem urg_frist_laeuft_noch :
    let e : Datum := ⟨2026, 11, 12⟩
    let f := inVerlaengerterFrist e 6 ⟨2026, 3, 1⟩
    f none ⟨2026, 2, 12⟩ = some .offen ∧ f none ⟨2026, 4, 1⟩ = some .offen ∧ f none ⟨2026, 6, 15⟩ = some .ja ∧ f none ⟨2025, 1, 10⟩ = some .nein ∧ f none ⟨2026, 11, 13⟩ = some .nein ∧
    f (some ⟨2026, 11, 20⟩) ⟨2026, 4, 1⟩ = some .offen ∧ f (some ⟨2026, 11, 12⟩) ⟨2026, 4, 1⟩ = some .ja ∧ f (some ⟨2026, 11, 20⟩) ⟨2026, 6, 15⟩ = some .ja := by
  decide +kernel

/-- **§ 18:** Wurde das Verfahren in der Frist eingestellt, liegt jede Handlung während des Verfahrens in der verlängerten Frist, wie lange es auch gedauert hat. -/
theorem urg_frist_waehrend_verfahren (e l s h : Datum) (m : Nat) (hs : inLetztenMonaten e s m = .ja) (h0 : Datum.lt e s = false) (h1 : Datum.lt s l = false) (h2 : Datum.lt h l = false) (h3 : Datum.lt h s = true) :
    inVerlaengerterFrist e m l (some s) h = some .ja := by
  simp [inVerlaengerterFrist, ohneVerfahrensdauer, hs, h0, h1, h2, h3]

/-- **§ 19:** Die Bank darf den Kredit nicht wegen der Einleitung fällig stellen, wohl aber bei Verzug, wenn das vereinbart ist. -/
theorem urg_klauseln :
    klausel .kreditFaellig .einleitung = .ausgeschlossen ∧ klausel .vertragsende .einleitung = .ausgeschlossen ∧ klausel .kreditFaellig .anderer = .nichtGeregelt ∧ klausel .vertragsende .antrag = .offen ∧ klausel .keineAuszahlung .einleitung = .nichtGeregelt := by
  decide

/-- **§ 20 Abs 1:** Aufhebung am 1. Juni 2026: Maßnahmen aus dem Plan zählen bis 1. Juli, später nur, solange ein Prüfer bestellt ist. Endet die Frist am Karfreitag, ist es bis zum nächsten Werktag `offen`. Ohne Aufhebung gibt es keine Reorganisationsmaßnahme. -/
theorem urg_reorganisationsmassnahme :
    let r := fun p b h => reorganisationsmassnahme p b ⟨2026, 3, 2⟩ (some ⟨2026, 6, 1⟩) h
    r true false ⟨2026, 7, 1⟩ = .ja ∧ r true false ⟨2026, 7, 2⟩ = .nein ∧ r true true ⟨2026, 9, 1⟩ = .ja ∧ r false true ⟨2026, 6, 15⟩ = .nein ∧ r true false ⟨2026, 3, 2⟩ = .ja ∧ r true true ⟨2026, 3, 1⟩ = .nein ∧
    reorganisationsmassnahme true false ⟨2027, 1, 4⟩ (some ⟨2027, 2, 24⟩) ⟨2027, 3, 30⟩ = .offen ∧ reorganisationsmassnahme true false ⟨2027, 1, 4⟩ (some ⟨2027, 2, 24⟩) ⟨2027, 3, 31⟩ = .nein ∧
    reorganisationsmassnahme true true ⟨2026, 3, 2⟩ none ⟨2026, 4, 1⟩ = .nein ∧ ueberbrueckungsmassnahme .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = .ja ∧ ueberbrueckungsmassnahme .ja ⟨2026, 3, 2⟩ none ⟨2026, 4, 1⟩ = .ja ∧ ueberbrueckungsmassnahme .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 1⟩ = .nein ∧
    ueberbrueckungsmassnahme .ja ⟨2026, 3, 2⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .ja ∧ ueberbrueckungsmassnahme .ja ⟨2026, 3, 2⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 2⟩ = .nein ∧ ueberbrueckungsmassnahme .nein ⟨2026, 3, 2⟩ none ⟨2026, 4, 1⟩ = .nein := by
  decide +kernel

/-- **§ 20 nach dem Wortlaut:** Stark geschützt sind Maßnahmen aus dem Plan und Überbrückungen, denen der Prüfer zugestimmt hat. Rückzahlungen teilen den Schutz nur, solange ein Prüfer bestellt war. -/
theorem urg_schutzstufe :
    let schutz := schutzNachWortlaut
    schutz .ja .nein false .nein = .stark ∧ schutz .nein .ja true .nein = .stark ∧ schutz .nein .ja false .ja = .schwach ∧ schutz .nein .ja false .nein = .keiner ∧ schutz .nein .nein true .ja = .keiner ∧ schutz .offen .nein false .nein = .offen ∧ schutz .nein .ja false .offen = .offen ∧
    (∀ s, schutzDerRueckzahlung s true = s) ∧ schutzDerRueckzahlung .stark false = .keiner := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, fun _ => rfl, by decide⟩

/-- **§ 20, zwei Sichten:** Die Bank gab mit Zustimmung des Prüfers einen Überbrückungskredit, dann stellte das Gericht das Verfahren ein. Nach dem Wortlaut ist sie stark geschützt, nach den Erläuterungen gar nicht. Ebenso, wenn der Prüfer ihr die Insolvenz schon mitgeteilt hatte. Wurde das Verfahren aufgehoben, sagen beide dasselbe. -/
theorem urg_schutz_sicht :
    let kredit := fun s v => schutz s v .nein .ja true .nein
    kredit .wortlaut ⟨.nein, false⟩ = .stark ∧ kredit .materialien ⟨.nein, false⟩ = .keiner ∧ kredit .wortlaut ⟨.ja, true⟩ = .stark ∧ kredit .materialien ⟨.ja, true⟩ = .keiner ∧ kredit .materialien ⟨.offen, false⟩ = .offen ∧
    schutz .materialien ⟨.offen, false⟩ .nein .ja false .nein = .keiner ∧ (∀ r u p t, schutz .materialien ⟨.ja, false⟩ r u p t = schutz .wortlaut ⟨.ja, false⟩ r u p t) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, fun _ _ _ _ => rfl⟩

/-- **§ 20 Abs 3:** Am fünften Tag nimmt die Firma ohne den Prüfer einen Kredit auf. Braucht sie ihn für die ersten 30 Tage, ist er schwach geschützt. Ist er für eine Maschine im Herbst, gar nicht. -/
theorem urg_erste_dreissig_tage :
    let ue := ueberbrueckungsmassnahme .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 7⟩
    schutzNachWortlaut .nein ue false .ja = .schwach ∧ schutzNachWortlaut .nein ue false .nein = .keiner ∧ schutzNachWortlaut .nein ue true .nein = .stark := by
  decide

/-- **§ 20 Abs 2:** Der Verwalter könnte nach § 31 IO anfechten. Bei starkem Schutz gelingt es nur, wenn die Bank Bescheid wusste und der Prüfer nicht. -/
theorem urg_schutz :
    let t := trotzStarkemSchutz .krise .ja
    t .nein .bekannt = .ja ∧ t .nein .mussteBekanntSein = .nein ∧ t .nein .weder = .nein ∧ t .ja .bekannt = .nein ∧ t .nein .offen = .offen ∧ t .offen .bekannt = .offen ∧ trotzStarkemSchutz .krise .nein .nein .bekannt = .nein := by
  decide

/-- **§ 20 Abs 2:** Der Schutz gilt für §§ 28, 30 und 31 IO. Geschenke bleiben nach § 29 IO anfechtbar, auch wenn niemand etwas wusste. -/
theorem urg_schutz_grenzen :
    trotzStarkemSchutz .schenkung .ja .ja .weder = .ja ∧ trotzStarkemSchutz .schenkung .nein .nein .bekannt = .nein ∧ trotzStarkemSchutz .benachteiligung .ja .nein .mussteBekanntSein = .nein ∧ trotzStarkemSchutz .beguenstigung .ja .nein .weder = .nein ∧
    trotzStarkemSchutz .benachteiligung .ja .nein .bekannt = .ja ∧ trotzStarkemSchutz .beguenstigung .ja .nein .bekannt = .ja := by
  decide

/-- **§ 20 Abs 3:** Eine Lieferantin bekam Geld und hätte die Zahlungsunfähigkeit bemerken müssen. Nach der IO ist das anfechtbar, mit schwachem Schutz nicht. Wusste sie es, hilft er ihr nicht. -/
theorem urg_kennenmuessen :
    let k := kriseTrotzSchwachemSchutz .ja
    krisenhandlung .ja .nein .deckung .mussteBekanntSein .nein = .ja ∧ k .nein .deckung .mussteBekanntSein .nein = .nein ∧ k .nein .deckung .bekannt .nein = .ja ∧ k .nein .deckung .weder .nein = .nein ∧ k .nein .deckung .offen .nein = .offen ∧
    k .ja .deckung .mussteBekanntSein .nein = .nein ∧ k .ja .deckung .offen .nein = .offen ∧ k .ja .mittelbarNachteilig .mussteBekanntSein .ja = .ja ∧ k .nein .anderes .offen .ja = .nein ∧ kriseTrotzSchwachemSchutz .nein .nein .deckung .bekannt .nein = .nein ∧ k .ja .mittelbarNachteilig .offen .ja = .ja := by
  decide

/-- **§ 21:** Leiht eine Gesellschafterin nach dem Plan Geld, ersetzt es kein Eigenkapital. Ihr Überbrückungskredit ist nicht ausgenommen: Ob er gesperrt ist, sagt das EKEG. -/
theorem urg_eigenkapitalersatz :
    ersetztEigenkapital .ja .ja = .nein ∧ ersetztEigenkapital .ja .nein = .ja ∧ ersetztEigenkapital .nein .nein = .nein ∧ ersetztEigenkapital .ja .offen = .offen ∧
    ersetztEigenkapital .ja (reorganisationsmassnahme false true ⟨2026, 3, 2⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 3, 7⟩) = .ja := by
  decide

end AustrianLawLean.URG.Wirkungen
