import AustrianLawLean.IO.InsolvenzAnerkennung

/-!
# Insolvenz von Banken und Versicherungen mit Bezug zum Ausland (§§ 243 bis 251 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 243 (`NOR40236996`), § 244 (`NOR40168779`), § 245 (`NOR40118543`), § 246 (`NOR40168780`), § 247 (`NOR40166917`), § 248 (`NOR40118545`), § 249 (`NOR40118546`), § 250 (`NOR40041894`), § 251 (`NOR40194058`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: örtliche Zuständigkeit (§ 63) in `IO.Insolvenzgericht`, Edikt und Zustellung (§§ 74, 75) in `IO.Bekanntmachung`, Anerkennung (§ 240) und Eintragung (§ 242) in `IO.InsolvenzAnerkennung`.

Kreditinstitute sind Banken. EWR heißt Europäischer Wirtschaftsraum: die EU mit Norwegen, Island und Liechtenstein.

* **§ 243:** Die Regeln gelten für Banken und Versicherungen aus dem EWR, für andere nur mit einer Zweigstelle oder Zweigniederlassung „in zumindest einem EWR-Staat“.
* **§ 244:** Österreichische Gerichte eröffnen das Verfahren über Institute aus dem EWR „nur dann“, wenn sie „in Österreich zugelassen sind“, über andere nur bei einer Zweigstelle „in Österreich“.
* **§ 245:** Laufen über dasselbe Institut Verfahren in mehreren Staaten, stimmen sich Gerichte und Verwalter ab.
* **§ 246:** Die Finanzmarktaufsicht (FMA) bekommt das Edikt und verständigt die Behörden der anderen Staaten. Bekannte Gläubiger im übrigen EWR bekommen es einzeln, mit einer Belehrung.
* **§ 247:** Der Verwalter macht das Edikt im Amtsblatt der EU bekannt, bei Banken auch in Zeitungen.
* **§ 248:** Er kann die Eintragung in Register anderer Staaten verlangen.
* **§ 249:** Gläubiger aus dem übrigen EWR dürfen in ihrer Sprache anmelden.
* **§§ 250, 251:** Die Eröffnung in einem anderen EWR-Staat gilt in Österreich ohne weitere Prüfung und wird auf Antrag eingetragen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz, VwGH, VfGH), IO/KO: §§ 243 bis 251 je 0. Die Suche in den Entscheidungstexten brachte nichts zur Sache.

**Materialien** (Auslegungshilfe): ErläutRV 33 BlgNR XXII. GP: Für eine Bank von außerhalb des EWR mit einer Zweigstelle im EWR genügt bloßes Vermögen in Österreich nicht. Hat sie im EWR gar keine Zweigstelle, bleibt es bei § 63; dann genügt auch Vermögen. Bekannte Gläubiger sind auch dann einzeln zu verständigen, wenn es sehr viele sind.

## Befunde

* **Die Filiale einer deutschen Bank geht nicht in Wien in Konkurs** (`io_bank_gericht`): Zuständig ist der Staat, der sie zugelassen hat.
* **Weniger Bezug, mehr Zuständigkeit** (`io_bank_gericht`): Eine Schweizer Bank mit Filiale nur in Deutschland kann in Österreich nicht insolvent werden, auch wenn sie hier ein Haus hat. Ohne jede Filiale im EWR ginge es nach § 63.
* **Anerkennung ohne Wenn und Aber** (`io_bank_anerkennung`): Auch ein österreichisches Verfahren oder ein Widerspruch zu Grundwertungen ist hier kein Hindernis, anders als bei § 240.
* **Eine Übersetzung kann nur bei Banken verlangt werden** (`io_bank_anmeldung`), nicht bei Versicherungen.

## Auslegung

* **Institute von außerhalb des EWR ohne Zweigstelle im EWR:** §§ 244 bis 251 gelten für sie nicht (§ 243 Abs 2). Das Modell antwortet `nichtGeregelt`; dann gelten die allgemeinen Regeln.
* **§ 245 nur für Institute von außerhalb:** § 243 Abs 1 nennt § 245 nicht, weil es bei Instituten aus dem EWR nur ein Verfahren gibt.
* **Anmeldung in einer anderen Sprache ohne die deutsche Überschrift:** § 249 verlangt sie, nennt aber keine Folge. Das Modell antwortet `offen`.

## Zeitlicher Bereich

* Die Regeln gelten für Verfahren über Versicherungen, die nach dem 18. April 2003, und über Banken, die nach dem 4. Mai 2004 eröffnet wurden (Art VI BGBl I 36/2003, `NOR40041896`).
* § 243 Abs 1 umfasste von 2015 bis 16. Juli 2021 auch Wertpapierfirmen (in Kraft getreten nach § 283 Abs 1, `NOR40237003`); das rechnet das Modell nicht. § 251 gilt so, wenn das ausländische Verfahren nach dem 25. Juni 2017 eröffnet wurde (§ 278 Abs 9, `NOR40194075`).

## Nicht modelliert

* Wann ein Institut zugelassen ist, Abwicklung und Geschäftsaufsicht nach anderen Gesetzen, Einlagensicherung, Inhalt der Belehrung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 243 bis 251 IO (Insolvenz von Kreditinstituten und Versicherungsunternehmen im EWR: Zuständigkeit, Verständigung, Bekanntmachung, Anmeldung, Anerkennung) | `io_bank_gericht`, `io_bank_abstimmung`, `io_bank_behoerden`, `io_bank_zustellung`, `io_bank_bekanntmachung`, `io_bank_anmeldung`, `io_bank_anerkennung`, `io_bank_eintragung`

namespace AustrianLawLean.IO.InsolvenzBanken

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.IO.InsolvenzAnerkennung (Verfahren schweiz)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zuständigkeit und Abstimmung (§§ 243 bis 245) -/

/-- Um welches Institut es geht. -/
inductive Branche where
  /-- Eine Bank. -/
  | bank
  /-- Eine Versicherung. -/
  | versicherung
  deriving DecidableEq, Repr

/-- Woher das Institut kommt. -/
inductive Herkunft where
  /-- In Österreich zugelassen. -/
  | oesterreich
  /-- In einem anderen EWR-Staat zugelassen. -/
  | andererEwrStaat
  /-- Sitz außerhalb des EWR. `filialeOesterreich`, `filialeAnderswo`: Es hat eine Zweigstelle oder Zweigniederlassung in Österreich, in einem anderen EWR-Staat. -/
  | ausserhalb (filialeOesterreich filialeAnderswo : Bool)
  deriving DecidableEq, Repr

/-- § 243: Gelten die besonderen Regeln?
    * @key p243/abs1
    * @key p243/abs2 -/
def Herkunft.erfasst : Herkunft → Bool
  | .oesterreich | .andererEwrStaat => true
  | .ausserhalb o a => o || a

/-- § 244: Kann ein österreichisches Gericht das Insolvenzverfahren eröffnen? `nichtGeregelt`: Es gilt § 63.
    * @key p244/abs1
    * @key p244/abs2 -/
def Herkunft.gerichtInOesterreich (h : Herkunft) : Ausgang :=
  if !h.erfasst then .nichtGeregelt else match h with
    | .oesterreich | .ausserhalb true _ => .besteht
    | .andererEwrStaat | .ausserhalb false _ => .ausgeschlossen

/-- Österreichische Bank: ja. Wiener Filiale einer deutschen Bank: nein. Wiener Filiale einer Schweizer Bank: ja. Hat die Schweizer Bank nur eine Filiale in Berlin, nein; hat sie im EWR gar keine, gelten die allgemeinen Regeln. -/
theorem io_bank_gericht :
    Herkunft.oesterreich.gerichtInOesterreich = .besteht ∧ Herkunft.andererEwrStaat.gerichtInOesterreich = .ausgeschlossen ∧ (Herkunft.ausserhalb true false).gerichtInOesterreich = .besteht ∧ (Herkunft.ausserhalb true true).gerichtInOesterreich = .besteht ∧ (Herkunft.ausserhalb false true).gerichtInOesterreich = .ausgeschlossen ∧ (Herkunft.ausserhalb false false).gerichtInOesterreich = .nichtGeregelt := by
  decide

/-- § 245: Müssen sich das österreichische Gericht und der Verwalter mit den Stellen im anderen EWR-Staat abstimmen? `verfahrenOesterreich`, `verfahrenAnderswo`: Dort ist ein Verfahren eröffnet.
    * @key p245/t1 -/
def Herkunft.abstimmen (h : Herkunft) (verfahrenOesterreich verfahrenAnderswo : Bool) : Ausgang :=
  if h = .ausserhalb true true && verfahrenOesterreich && verfahrenAnderswo then .besteht else .nichtGeregelt

/-- Eine Schweizer Bank mit Filialen in Wien und Berlin, über die in beiden Staaten ein Verfahren läuft. -/
theorem io_bank_abstimmung :
    (Herkunft.ausserhalb true true).abstimmen true true = .besteht ∧ (Herkunft.ausserhalb true true).abstimmen true false = .nichtGeregelt ∧ (Herkunft.ausserhalb true true).abstimmen false true = .nichtGeregelt ∧ (Herkunft.ausserhalb true false).abstimmen true true = .nichtGeregelt ∧ Herkunft.oesterreich.abstimmen true true = .nichtGeregelt := by
  decide

/-! ## Verständigung und Bekanntmachung (§§ 246, 247) -/

/-- Was das Institut in einem anderen EWR-Staat tut. -/
inductive Taetigkeit where
  /-- Es hat dort eine Zweigstelle. -/
  | zweigstelle
  /-- Es erbringt dort nur Dienstleistungen, etwa über das Internet. -/
  | dienstleistung
  /-- Nichts. -/
  | keine
  deriving DecidableEq, Repr

/-- § 246 Abs 1: Muss die FMA die Behörde dieses anderen EWR-Staates von der Eröffnung in Österreich verständigen? `ausserhalb`: Das Institut hat seinen Sitz außerhalb des EWR.
    * @key p246/abs1/satz2
    * @key p246/abs1/satz3
    * @nicht-modelliert p246/abs1/satz1: Zustellung des Edikts an die FMA. -/
def behoerdeVerstaendigen (b : Branche) (ausserhalb : Bool) (t : Taetigkeit) : Bool := match b, t with
  | .versicherung, _ => true
  | .bank, .zweigstelle => true
  | .bank, .dienstleistung => !ausserhalb
  | .bank, .keine => false

/-- Bei einer Versicherung erfahren es alle Staaten, bei einer Bank nur jene, in denen sie tätig ist. -/
theorem io_bank_behoerden :
    ([Taetigkeit.zweigstelle, .dienstleistung, .keine].map (behoerdeVerstaendigen .bank false)) = [true, true, false] ∧ ([Taetigkeit.zweigstelle, .dienstleistung, .keine].map (behoerdeVerstaendigen .bank true)) = [true, false, false] ∧ ([Taetigkeit.zweigstelle, .dienstleistung, .keine].map (behoerdeVerstaendigen .versicherung false)) = [true, true, true] := by
  decide

/-- Wo ein Gläubiger wohnt oder seinen Sitz hat. -/
inductive Wohnort where
  /-- In Österreich. -/
  | oesterreich
  /-- In einem anderen EWR-Staat. -/
  | andererEwrStaat
  /-- Außerhalb des EWR. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- § 246 Abs 2 Satz 1: Ist das Edikt diesem Gläubiger nach § 246 einzeln zuzustellen? Das gilt auch, wenn es so viele sind, dass sonst die Bekanntmachung genügt (§ 257 Abs 3). `bekannt`: Er ist dem Gericht bekannt.
    * @key p246/abs2/satz1
    * @nicht-modelliert p246/abs2/satz3: Angabe, ob gesicherte Gläubiger anmelden müssen.
    * @nicht-modelliert p246/abs2/satz4: Hinweis auf die Insolvenzdatei. -/
def einzelnZustellen (w : Wohnort) (bekannt : Bool) : Ausgang := if w = .andererEwrStaat && bekannt then .besteht else .nichtGeregelt

/-- In welcher Sprache die Belehrung sein muss. -/
inductive Belehrung where
  /-- Die Überschrift „Aufforderung zur Anmeldung einer Forderung. Fristen beachten!“ in allen Amtssprachen des EWR. -/
  | nurUeberschriftInAllenSprachen
  /-- Die ganze Belehrung in der Sprache des Staates, in dem der Gläubiger lebt, mit Angaben zu den Versicherungsverträgen. -/
  | inSeinerSprache
  deriving DecidableEq, Repr

/-- § 246 Abs 2 und 3: Welche Belehrung liegt bei? `versicherungsforderung`: Der Gläubiger hat eine Forderung aus einer Versicherung.
    * @key p246/abs2/satz2
    * @key p246/abs3/satz1
    * @nicht-modelliert p246/abs3/satz2: Ende der Versicherungsverträge und Rechte des Versicherten. -/
def belehrung (versicherungsforderung : Bool) : Belehrung := if versicherungsforderung then .inSeinerSprache else .nurUeberschriftInAllenSprachen

/-- Eine Sparerin in München bekommt das Edikt mit der Post, ein Sparer in Graz oder Zürich nicht nach dieser Regel. Ein Versicherter in Italien wird auf Italienisch belehrt. -/
theorem io_bank_zustellung :
    einzelnZustellen .andererEwrStaat true = .besteht ∧ einzelnZustellen .andererEwrStaat false = .nichtGeregelt ∧ einzelnZustellen .oesterreich true = .nichtGeregelt ∧ einzelnZustellen .ausserhalb true = .nichtGeregelt ∧ belehrung true = .inSeinerSprache ∧ belehrung false = .nurUeberschriftInAllenSprachen := by
  decide

/-- § 247: In wie vielen Zeitungen dieses anderen Staates muss der Verwalter das Edikt mindestens bekannt machen, neben dem Amtsblatt der EU?
    * @key p247/t1/satz1
    * @key p247/t1/satz2
    * @nicht-modelliert p247/t1/satz3: Bei Versicherungen der Hinweis, dass österreichisches Recht gilt.
    * @nicht-modelliert p248/t1: Der Verwalter kann die Eintragung in Register der anderen EWR-Staaten verlangen. -/
def zeitungen (b : Branche) (ausserhalb : Bool) (t : Taetigkeit) : Nat := if b = .bank && !ausserhalb && t ≠ .keine then 2 else 0

/-- Zwei überregionale Zeitungen in jedem Staat, in dem die Bank tätig ist, aber nicht bei Banken von außerhalb des EWR und nicht bei Versicherungen. -/
theorem io_bank_bekanntmachung :
    zeitungen .bank false .zweigstelle = 2 ∧ zeitungen .bank false .dienstleistung = 2 ∧ zeitungen .bank false .keine = 0 ∧ zeitungen .bank true .zweigstelle = 0 ∧ zeitungen .versicherung false .zweigstelle = 0 := by
  decide

/-! ## Anmeldung in einer anderen Sprache (§ 249) -/

/-- § 249: Kann ein Gläubiger in der Amtssprache seines Wohnsitzstaates anmelden? `ueberschrift`: Die Anmeldung trägt die deutsche Überschrift „Anmeldung einer Forderung“. `uebersetzungFehlt`: Eine Übersetzung wurde verlangt, und er hat keine vorgelegt.
    * @key p249/t1/satz1
    * @key p249/t1/satz2
    * @key p249/t1/satz3 -/
def fremdspracheGenuegt (b : Branche) (w : Wohnort) (ueberschrift uebersetzungFehlt : Bool) : Ausgang :=
  if w ≠ .andererEwrStaat then .nichtGeregelt
  else if !ueberschrift || (b = .bank && uebersetzungFehlt) then .offen
  else .besteht

/-- Eine Sparerin aus Rom meldet auf Italienisch an. Verlangt der Verwalter bei der Bank eine Übersetzung, sollte sie eine schicken; bei einer Versicherung kann er das nicht verlangen. Für einen Kunden aus der Türkei gilt § 249 nicht. -/
theorem io_bank_anmeldung :
    fremdspracheGenuegt .bank .andererEwrStaat true false = .besteht ∧ fremdspracheGenuegt .bank .andererEwrStaat true true = .offen ∧ fremdspracheGenuegt .versicherung .andererEwrStaat true true = .besteht ∧ fremdspracheGenuegt .versicherung .andererEwrStaat false false = .offen ∧ fremdspracheGenuegt .bank .ausserhalb true false = .nichtGeregelt ∧ fremdspracheGenuegt .bank .oesterreich true false = .nichtGeregelt := by
  decide

/-! ## Verfahren aus dem EWR in Österreich (§§ 250, 251) -/

/-- § 250: Gilt die Eröffnung der Liquidation einer Bank oder Versicherung in einem anderen EWR-Staat an diesem Tag in Österreich? `wirksam`: Tag, an dem die Entscheidung dort wirksam wurde.
    * @key p250/t1/satz1
    * @key p250/t1/satz2 -/
def gilt (wirksam tag : Datum) : Bool := Datum.le wirksam tag

/-- Sie gilt ab demselben Tag wie im anderen Staat. Ein Verfahren aus der Schweiz verliert dagegen seine Wirkung, wenn in Österreich eines eröffnet ist. -/
theorem io_bank_anerkennung : gilt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ gilt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = false ∧ ({ schweiz with verfahrenInOesterreich := true } : Verfahren).anerkannt = .nein := by
  decide

/-- Wer die Eintragung in Österreich verlangt. -/
inductive Antragsteller where
  /-- Der Verwalter oder Liquidator. -/
  | verwalter
  /-- Eine Behörde oder ein Gericht des Staates, in dem eröffnet wurde. -/
  | behoerde
  /-- Jemand anderer, etwa ein Gläubiger. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 251: Wird die Eröffnung in Insolvenzdatei, Grundbuch und Firmenbuch eingetragen?
    * @key p251/t1/satz1
    * @nicht-modelliert p251/t1/satz2: Sinngemäße Anwendung des § 242. -/
def Antragsteller.eintragen : Antragsteller → Ausgang
  | .verwalter | .behoerde => .besteht
  | .anderer => .nichtGeregelt

/-- Ein Gläubiger kann das nach § 251 nicht verlangen. -/
theorem io_bank_eintragung : Antragsteller.verwalter.eintragen = .besteht ∧ Antragsteller.behoerde.eintragen = .besteht ∧ Antragsteller.anderer.eintragen = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.InsolvenzBanken
