import AustrianLawLean.GenG.Nachschuss

/-!
# Ein Verein wird zur Genossenschaft (§§ 90 bis 92, 94 und 95 GenG, § 30a VerG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Genossenschaftsgesetz (Gesetzesnummer `10001680`): § 90 (`NOR40263653`), § 91 (`NOR12019954`), § 91a (`NOR40263655`), § 92 (`NOR12019955`), § 94 (`NOR12019957`),
§ 94a (`NOR40263654`), § 95 (`NOR12019958`). Vereinsgesetz 2002: § 30a (`NOR40263711`).

* **Seit 2025** kann jeder Verein eine Genossenschaft werden, ohne sich aufzulösen und neu zu gründen. Er wechselt nur die Rechtsform.
* **Die Mitgliederversammlung** beschließt es, mit mindestens so vielen Stimmen wie für eine Auflösung des Vereins.
* **Jedes Mitglied** bekommt Geschäftsanteile. Sie dürfen nicht mehr wert sein, als der Verein hat und als die Mitglieder in Einmalzahlungen eingelegt haben. Mitgliedsbeiträge zählen nicht.
* **Der Rest** des Vereinsvermögens bleibt gebunden und kommt nie an die Mitglieder.
* **Wer nicht zugestimmt hat,** kann sechs Monate lang austreten. Er gilt dann als vom ersten Tag an ausgeschieden.

Zum Vergleich mit früher dient § 93 (`NOR12019956`), der mit 31. Dezember 1991 außer Kraft trat (§ 94a).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 90 bis 95 (Justiz, VwGH, VfGH): kein Rechtssatz zu diesen Regeln.

**Materialien** (2622 BlgNR XXVII. GP, Ausschussbericht zu BGBl. I Nr. 133/2024):

* Der Rechtsträger bleibt erhalten; die »bisherigen Rechtsbeziehungen bleiben demgemäß bestehen«.
* Mitgliedsbeiträge zählen nicht zu den Einlagen.
* In der Satzung sind die Klauseln der Z 2 und 3 »auch später im Genossenschaftsvertrag nicht änderbar«.
* Austreten kann, wer »der Umwandlung nicht aktiv zugestimmt« hat. Rechtzeitig Austretende sollen so die Chance haben, dass für sie kein Nachschuss nach §§ 76 und 78 entsteht.

## Befunde

* **Ein Verein ohne Einlagen kann keine Anteile verteilen** (`geng_verein_anteile`): Haben die Mitglieder nur Beiträge gezahlt, müssen sie vor der Umwandlung etwas einzahlen, auch wenn der Verein reich ist.
* **Wer nur wegbleibt, behält sein Austrittsrecht** (`geng_verein_austritt`): Es zählt, wer nicht zugestimmt hat, nicht nur, wer dagegen war.
* **Ein toter Verweis** (`geng_verweis_93`): § 94 spricht noch von den „im §. 93 bezeichneten Geschäften“. § 93 gibt es seit Ende 1991 nicht mehr.

## Auslegung

* **§ 91a Abs 3 Satz 1:** ‚auf diese entfallend‘ und ‚von diesen geleistet‘ kann die Mitglieder zusammen oder jedes für sich meinen. Der Ausschussbericht rechnet zusammen (»insgesamt«). Ist die Grenze zusammen gewahrt, hat aber ein Mitglied weniger eingelegt, als sein Anteil wert ist, bleibt das Ergebnis `offen`.
* **§ 91a Abs 4:** ‚unabdingbar‘ steht im Gesetz vor allen drei Klauseln, der Ausschussbericht nennt nur Z 2 und 3 unabänderlich. Das Modell folgt dem Gesetz. In Z 2 steht „Vermögen der Gesellschaft“; gemeint ist die Genossenschaft.
* **§ 91a Abs 7:** Ein Austritt, der schon vor der Eintragung erklärt wird, ist `offen`: Die Frist läuft „ab Eintragung“.
* **§ 30a Abs 2 VerG:** Der Monat läuft ab dem Beschluss, nicht ab der Eintragung.

## Zeitlicher Bereich

Die Regeln zur Umwandlung gelten seit 1. Jänner 2025. `weg`, `mitgliedschaftEndet`, `austrittErlaubt` und `klageRechtzeitig` geben davor kein Ergebnis. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p90/t1: Verhältnis zum Vereinsgesetz von 1852.
* @nicht-modelliert p91/abs1: Vereine, die vor Juli 1873 gegründet wurden.
* @nicht-modelliert p91/abs2: Statutenänderungen dieser Vereine.
* @nicht-modelliert p95/abs1: Staatsaufsicht nach Regeln für genehmigungspflichtige Vereine, die es nicht mehr gibt.
* @nicht-modelliert p95/abs2: Vollziehung.
* Ob eine Aufnahme in den Revisionsverband oder eine Befreiung zusteht (§§ 24 bis 26 GenRevG), die Umwandlung eines Revisionsverbands (§ 19a GenRevG), die Steuern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91a, 92, 94 und 94a GenG, § 30a VerG (Umwandlung eines Vereins in eine Genossenschaft seit 2025: Mehrheit, Obergrenze der Geschäftsanteile, gebundene Rücklage, zwingende Klauseln, Unterlagen für das Firmenbuch, Austritt binnen sechs Monaten, Klage binnen eines Monats; Bewilligungen) | `geng_verein_weg`, `geng_verein_beschluss`, `geng_verein_anteile`, `geng_verein_ruecklage`, `geng_verein_klauseln`, `geng_verein_eintragung`, `geng_verein_austritt`, `geng_verein_klage`, `geng_verweis_93`

namespace AustrianLawLean.GenG.VereinWirdGenossenschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Aenderung (erlaubtWenn)
open AustrianLawLean.GenG.Rechnungswesen (seit)
open AustrianLawLean.GenG.Nachschuss (reformAb)

/-! ## Der Beschluss (§ 91a Abs 1 und 2) -/

/-- Nach welchem Gesetz ein Verein zur Genossenschaft wird. -/
inductive Weg where
  | genossenschaftsgesetz
  /-- § 19a GenRevG, für anerkannte Revisionsverbände. -/
  | revisionsgesetz
  deriving DecidableEq, Repr

/-- **§ 91a Abs 1 GenG, § 30a Abs 1 VerG:** Wie kann ein Verein am Tag `tag` zur Genossenschaft werden? Vor 2025 kein Ergebnis.
    * @key p91a/abs1
    * @key 20001917/p30a/abs1/satz1
    * @key 20001917/p30a/abs1/satz2 -/
def weg (tag : KalenderTag) (anerkannterRevisionsverband : Bool) : Option Weg := seit reformAb tag (if anerkannterRevisionsverband then .revisionsgesetz else .genossenschaftsgesetz)

/-- **§ 91a Abs 2 Satz 1 und 2:** Reichen die Ja-Stimmen in der Mitgliederversammlung? `noetigAufloesung`: wie viele es nach den Statuten für die Auflösung des Vereins bräuchte. `noetigUmwandlung`: wie viele die Statuten für die Umwandlung verlangen, falls sie dazu etwas sagen.
    Es zählt die höhere Zahl. Sagen die Statuten nichts über die Auflösung (0): kein Ergebnis.
    * @key p91a/abs2/satz1
    * @key p91a/abs2/satz2 -/
def mehrheitErreicht (jaStimmen noetigAufloesung : Nat) (noetigUmwandlung : Option Nat) : Option Ausgang :=
  if noetigAufloesung = 0 then none else some (erlaubtWenn (ofBool (decide (noetigAufloesung ≤ jaStimmen) && decide (noetigUmwandlung.getD noetigAufloesung ≤ jaStimmen))))

/-- Was im Beschluss stehen muss. -/
inductive Inhalt where
  | firma
  /-- Die Änderungen der Statuten, die für eine Genossenschaft nötig sind. -/
  | statutenaenderungen
  deriving DecidableEq, Repr

/-- **§ 91a Abs 2 Satz 3:** Was fehlt im Beschluss noch?
    Nach dem Ausschussbericht gehört auch die Höhe neuer Einmalzahlungen hinein. Im Gesetz steht das nicht, deshalb fehlt es in dieser Liste.
    * @key p91a/abs2/satz3 -/
def fehltImBeschluss (vorhanden : List Inhalt) : List Inhalt := [Inhalt.firma, .statutenaenderungen].filter fun i => !vorhanden.contains i

/-! ## Anteile und Rücklage (§ 91a Abs 3) -/

/-- **§ 91a Abs 3 Satz 1:** Darf jedes Mitglied Geschäftsanteile im Wert von `anteil` bekommen? `eigenkapital`: das Eigenkapital des Vereins. `einlagen`: was jedes Mitglied in Einmalzahlungen eingelegt hat. Alle Beträge in Cent. Ohne Mitglieder kein Ergebnis.
    * @key p91a/abs3/satz1 -/
def anteilErlaubt (eigenkapital : Nat) (einlagen : List Nat) (anteil : Nat) : Option Ausgang :=
  if einlagen.isEmpty then none
  else if eigenkapital < einlagen.length * anteil || einlagen.sum < einlagen.length * anteil then some .ausgeschlossen
  else some (if einlagen.all fun e => decide (anteil ≤ e) then .besteht else .offen)

/-- **§ 91a Abs 3 Satz 2:** Wie viel muss in die gebundene Rücklage (Cent)?
    * @key p91a/abs3/satz2 -/
def ruecklage (eigenkapital : Nat) (einlagen : List Nat) : Nat := eigenkapital - einlagen.sum

/-- **§ 91a Abs 3 Satz 2:** Wie viel davon darf aufgelöst werden (Cent)? Nur so viel, wie nötig ist, damit die Bilanz keinen Verlust zeigt.
    * @key p91a/abs3/satz2 -/
def aufloesbar (ruecklage sonstigerBilanzverlust : Nat) : Nat := min ruecklage sonstigerBilanzverlust

/-! ## Zwingende Klauseln (§ 91a Abs 4) -/

/-- Eine Klausel, die im Genossenschaftsvertrag stehen muss. -/
inductive Klausel where
  /-- Das Vermögen eines gemeinnützigen, mildtätigen oder kirchlichen Vereins bleibt für seinen Zweck gebunden. -/
  | zweckbindung
  /-- Wer ausscheidet, bekommt nichts von den Reserven und vom übrigen Vermögen. -/
  | keinAnteilAnReserven
  /-- Bei der Auflösung geht der Überschuss an den Zweck oder an verwandte Zwecke, sonst an die Sozialhilfe. -/
  | ueberschussFuerDenZweck
  deriving DecidableEq, Repr

/-- **§ 91a Abs 4:** Welche Klauseln fehlen im Vertrag? `beguenstigt`: Der Verein war nach §§ 34 ff der Bundesabgabenordnung steuerlich begünstigt.
    * @key p91a/abs4/satz1
    * @key p91a/abs4/z1
    * @key p91a/abs4/z2
    * @key p91a/abs4/z3 -/
def fehlendeKlauseln (beguenstigt : Bool) (vorhanden : List Klausel) : List Klausel :=
  ((if beguenstigt then [Klausel.zweckbindung] else []) ++ [Klausel.keinAnteilAnReserven, .ueberschussFuerDenZweck]).filter fun k => !vorhanden.contains k

/-- **§ 91a Abs 4 Z 2 mit § 79 Abs 2:** Bekommt ein ausgeschiedenes Mitglied etwas von den Reserven, wenn der Vertrag es vorsieht? Bei einer Genossenschaft, die aus einem Verein entstanden ist, nie.
    * @key p91a/abs4/z2 -/
def anteilAnReserven (warVerein imVertragVorgesehen : Bool) : Ausgang := if warVerein then .ausgeschlossen else Errichtung.anteilAnReserven imVertragVorgesehen

/-! ## Eintragung (§ 91a Abs 5 und 6) -/

/-- Was der Anmeldung beiliegen muss. -/
inductive Unterlage where
  /-- Ein Revisionsverband sichert die Aufnahme zu, oder das Gericht hat von der Verbandspflicht befreit. -/
  | verbandszusageOderBefreiung
  /-- Die Bestätigung, dass Anteile und Rücklage dem Gesetz entsprechen. -/
  | bestaetigung
  deriving DecidableEq, Repr

/-- **§ 91a Abs 5 Satz 2:** Was fehlt der Anmeldung noch?
    * @key p91a/abs5/satz2 -/
def fehlendeUnterlagen (vorhanden : List Unterlage) : List Unterlage := [Unterlage.verbandszusageOderBefreiung, .bestaetigung].filter fun u => !vorhanden.contains u

/-- Wer die Bestätigung ausstellen will. -/
inductive Aussteller where
  | abschlusspruefer
  | rechnungspruefer
  /-- Ein Revisor, der nach den Regeln der Genossenschaftsrevision bestellt ist. -/
  | revisor
  | andere
  deriving DecidableEq, Repr

/-- **§ 91a Abs 5 Satz 2:** Genügt eine Bestätigung von dieser Person?
    * @key p91a/abs5/satz2 -/
def bestaetigungGenuegt : Aussteller → Ausgang
  | .abschlusspruefer | .rechnungspruefer | .revisor => .besteht
  | .andere => .ausgeschlossen

/-- **§ 91a Abs 5 Satz 1 und Abs 6, § 30a Abs 3 VerG:** Ist der Verein am Tag `tag` schon Genossenschaft? Es zählt nur das Firmenbuch, nicht das Vereinsregister. Mit demselben Tag gilt der Verein als freiwillig aufgelöst.
    * @key p91a/abs5/satz1
    * @key p91a/abs6/satz2
    * @key p91a/abs6/satz3
    * @key 20001917/p30a/abs3/satz1
    * @key 20001917/p30a/abs3/satz3
    * @key 20001917/p30a/abs3/satz4 -/
def istGenossenschaft (eintragung : Option KalenderTag) (_imVereinsregister : Bool) (tag : KalenderTag) : Bool :=
  match eintragung with
  | none => false
  | some e => Datum.le e.1 tag.1

/-- Wer von der Eintragung erfahren muss. -/
inductive Empfaenger where
  | vereinsbehoerde
  | mitglieder
  deriving DecidableEq, Repr

/-- Wer sie verständigt. -/
inductive Absender where
  | gericht
  | vorstand
  deriving DecidableEq, Repr

/-- **§ 91a Abs 6 Satz 1 und Abs 7 Satz 1, § 30a Abs 3 Satz 2 VerG:** Wer muss diese Stelle von der Eintragung verständigen?
    * @key p91a/abs6/satz1
    * @key p91a/abs7/satz1
    * @key 20001917/p30a/abs3/satz2 -/
def verstaendigt : Empfaenger → Absender
  | .vereinsbehoerde => .gericht
  | .mitglieder => .vorstand

/-! ## Austritt und Klage (§ 91a Abs 7, § 30a Abs 2 VerG) -/

/-- **§ 91a Abs 7 Satz 2:** Kann das Vereinsmitglied am Tag `erklaerung` wegen der Umwandlung austreten? Sechs Monate ab der Eintragung, wenn es nicht zugestimmt hat. Danach bleibt der gewöhnliche Austritt (`Nachschuss.austrittZum`). Vor 2025 kein Ergebnis.
    * @key p91a/abs7/satz2 -/
def austrittErlaubt (eintragung erklaerung : KalenderTag) (zugestimmt : Bool) : Option Ausgang :=
  seit reformAb eintragung (
    if zugestimmt then .nichtGeregelt
    else if Datum.lt erklaerung.1 eintragung.1 then .offen
    else folgeWenn (UGB.RechnungslegungFristen.rechtzeitigBis (eintragung.1.plusMonate 6) erklaerung.1))

/-- **§ 91a Abs 7 Satz 3:** Mit welchem Tag endet die Mitgliedschaft nach diesem Austritt? Rückwirkend mit der Eintragung. `none`: Der Austritt ist nicht sicher wirksam.
    * @key p91a/abs7/satz3 -/
def mitgliedschaftEndet (eintragung erklaerung : KalenderTag) (zugestimmt : Bool) : Option Datum :=
  if austrittErlaubt eintragung erklaerung zugestimmt = some .besteht then some eintragung.1 else none

/-- **§ 30a Abs 2 VerG:** Ist die Klage gegen den Umwandlungsbeschluss rechtzeitig? Ein Monat ab dem Beschluss. Vor 2025 oder vor dem Beschluss kein Ergebnis.
    * @key 20001917/p30a/abs2 -/
def klageRechtzeitig (beschluss klage : KalenderTag) : Option Wertung :=
  if Datum.lt klage.1 beschluss.1 then none
  else seit reformAb beschluss (ABGB.VerjaehrungKlage.inKlagefrist (argKalender .offen) beschluss.1 (beschluss.1.plusMonate 1) klage.1)

/-! ## Bewilligungen (§§ 92, 94, 94a) -/

/-- **§ 92:** Braucht die Genossenschaft eine staatliche Bewilligung, wenn ihr Geschäft sonst eine braucht? Die Rechtsform ändert daran nichts.
    * @key p92/t1 -/
def bewilligungNoetig (geschaeftBewilligungspflichtig : Wertung) : Ausgang := folgeWenn geschaeftBewilligungspflichtig

/-- **§ 94 mit § 94a:** Gibt es am Tag `tag` den § 93, auf den § 94 verweist?
    * @key p94/t1
    * @key p94a/t1 -/
def verweis93Vorhanden (tag : KalenderTag) : Bool := Datum.le tag.1 ⟨1991, 12, 31⟩

/-! ## Beispiele -/

/-- **§ 91a Abs 1, § 30a Abs 1 VerG:** Jeder Verein kann es seit 1. Jänner 2025. Ein Revisionsverband geht einen eigenen Weg. -/
theorem geng_verein_weg :
    weg (kt 2025 1 1) false = some .genossenschaftsgesetz ∧ weg (kt 2025 1 1) true = some .revisionsgesetz ∧ weg (kt 2024 12 31) false = none := by
  decide

/-- **§ 91a Abs 2:** Bräuchte die Auflösung 40 Stimmen, braucht auch die Umwandlung 40. Verlangen die Statuten dafür 50, gelten 50; verlangen sie nur 30, bleibt es bei 40. -/
theorem geng_verein_beschluss :
    mehrheitErreicht 40 40 none = some .besteht ∧ mehrheitErreicht 39 40 none = some .ausgeschlossen ∧ mehrheitErreicht 49 40 (some 50) = some .ausgeschlossen ∧ mehrheitErreicht 50 40 (some 50) = some .besteht ∧
    mehrheitErreicht 39 40 (some 30) = some .ausgeschlossen ∧ mehrheitErreicht 40 40 (some 30) = some .besteht ∧ mehrheitErreicht 40 0 none = none ∧ mehrheitErreicht 1 1 none = some .besteht ∧
    fehltImBeschluss [] = [.firma, .statutenaenderungen] ∧ fehltImBeschluss [.firma] = [.statutenaenderungen] ∧ fehltImBeschluss [.statutenaenderungen, .firma] = [] := by
  decide

/-- **§ 91a Abs 3 Satz 1:** Drei Mitglieder haben je 100 Euro eingelegt, der Verein hat 1.000 Euro. Anteile zu 100 Euro sind erlaubt, zu 100,01 Euro nicht. Hat der Verein nur noch 240 Euro, sind höchstens 80 Euro erlaubt. Ohne Einlagen geht nichts. -/
theorem geng_verein_anteile :
    anteilErlaubt 100000 [10000, 10000, 10000] 10000 = some .besteht ∧ anteilErlaubt 100000 [10000, 10000, 10000] 10001 = some .ausgeschlossen ∧
    anteilErlaubt 24000 [10000, 10000, 10000] 8000 = some .besteht ∧ anteilErlaubt 24000 [10000, 10000, 10000] 8001 = some .ausgeschlossen ∧
    anteilErlaubt 100000 [20000, 10000, 0] 10000 = some .offen ∧ anteilErlaubt 100000 [0, 0, 0] 1 = some .ausgeschlossen ∧ anteilErlaubt 100000 [] 1 = none := by
  decide

/-- **§ 91a Abs 3 Satz 2:** Hat der Verein 1.000 Euro und haben die Mitglieder 300 Euro eingelegt, sind 700 Euro gebunden. Bei 200 Euro Verlust dürfen 200 Euro davon verwendet werden. -/
theorem geng_verein_ruecklage :
    ruecklage 100000 [10000, 10000, 10000] = 70000 ∧ ruecklage 24000 [10000, 10000, 10000] = 0 ∧ aufloesbar 70000 20000 = 20000 ∧ aufloesbar 70000 90000 = 70000 ∧ aufloesbar 70000 0 = 0 := by
  decide

/-- **§ 91a Abs 4:** Zwei Klauseln braucht jeder Vertrag, eine dritte nur, wenn der Verein steuerlich begünstigt war. Aus den Reserven bekommt ein ausgeschiedenes Mitglied hier auch dann nichts, wenn der Vertrag es verspricht. -/
theorem geng_verein_klauseln :
    fehlendeKlauseln false [] = [.keinAnteilAnReserven, .ueberschussFuerDenZweck] ∧ fehlendeKlauseln true [] = [.zweckbindung, .keinAnteilAnReserven, .ueberschussFuerDenZweck] ∧
    fehlendeKlauseln true [.keinAnteilAnReserven, .ueberschussFuerDenZweck] = [.zweckbindung] ∧ fehlendeKlauseln false [.keinAnteilAnReserven, .ueberschussFuerDenZweck] = [] ∧
    anteilAnReserven true true = .ausgeschlossen ∧ anteilAnReserven false true = .besteht ∧ anteilAnReserven false false = .ausgeschlossen := by
  decide

/-- **§ 91a Abs 5 und 6:** Ab dem Tag der Eintragung im Firmenbuch ist der Verein Genossenschaft, auch wenn das Vereinsregister noch nichts davon zeigt. -/
theorem geng_verein_eintragung :
    istGenossenschaft (some (kt 2026 3 2)) false (kt 2026 3 2) = true ∧ istGenossenschaft (some (kt 2026 3 2)) true (kt 2026 3 1) = false ∧ istGenossenschaft none true (kt 2026 3 2) = false ∧
    fehlendeUnterlagen [] = [.verbandszusageOderBefreiung, .bestaetigung] ∧ fehlendeUnterlagen [.bestaetigung] = [.verbandszusageOderBefreiung] ∧ fehlendeUnterlagen [.bestaetigung, .verbandszusageOderBefreiung] = [] ∧
    bestaetigungGenuegt .rechnungspruefer = .besteht ∧ bestaetigungGenuegt .abschlusspruefer = .besteht ∧ bestaetigungGenuegt .revisor = .besteht ∧ bestaetigungGenuegt .andere = .ausgeschlossen ∧
    verstaendigt .vereinsbehoerde = .gericht ∧ verstaendigt .mitglieder = .vorstand := by
  decide

/-- **§ 91a Abs 7:** Eingetragen ist die Genossenschaft am 2. März 2026. Wer nicht zugestimmt hat, kann bis 2. September 2026 austreten und gilt dann seit 2. März als ausgeschieden. -/
theorem geng_verein_austritt :
    austrittErlaubt (kt 2026 3 2) (kt 2026 9 2) false = some .besteht ∧ austrittErlaubt (kt 2026 3 2) (kt 2026 9 3) false = some .nichtGeregelt ∧ austrittErlaubt (kt 2026 3 2) (kt 2026 3 2) false = some .besteht ∧
    austrittErlaubt (kt 2026 3 2) (kt 2026 3 1) false = some .offen ∧ austrittErlaubt (kt 2026 3 2) (kt 2026 9 2) true = some .nichtGeregelt ∧ austrittErlaubt (kt 2024 12 31) (kt 2025 3 2) false = none ∧
    mitgliedschaftEndet (kt 2026 3 2) (kt 2026 9 2) false = some ⟨2026, 3, 2⟩ ∧ mitgliedschaftEndet (kt 2026 3 2) (kt 2026 9 3) false = none ∧ mitgliedschaftEndet (kt 2026 3 2) (kt 2026 3 1) false = none := by
  decide +kernel

/-- **§ 30a Abs 2 VerG:** Gegen einen Beschluss vom 2. März 2026 kann bis 2. April 2026 geklagt werden. Bei einem Beschluss vom 3. März endet der Monat am Karfreitag; danach ist das Ergebnis bis Dienstag nach Ostern `offen`. -/
theorem geng_verein_klage :
    klageRechtzeitig (kt 2026 3 2) (kt 2026 4 2) = some .ja ∧ klageRechtzeitig (kt 2026 3 2) (kt 2026 4 3) = some .nein ∧ klageRechtzeitig (kt 2026 3 2) (kt 2026 3 1) = none ∧ klageRechtzeitig (kt 2026 3 2) (kt 2026 3 2) = some .ja ∧
    klageRechtzeitig (kt 2026 3 3) (kt 2026 4 7) = some .offen ∧ klageRechtzeitig (kt 2026 3 3) (kt 2026 4 8) = some .nein ∧ klageRechtzeitig (kt 2024 12 31) (kt 2025 1 2) = none := by
  decide +kernel

/-- **§§ 92, 94 und 94a:** Eine Genossenschaft braucht dieselben Bewilligungen wie jedes andere Unternehmen. Der § 93, auf den § 94 noch verweist, ist seit 1992 weg. -/
theorem geng_verweis_93 :
    bewilligungNoetig .ja = .besteht ∧ bewilligungNoetig .nein = .nichtGeregelt ∧ bewilligungNoetig .offen = .offen ∧ verweis93Vorhanden (kt 1991 12 31) = true ∧ verweis93Vorhanden (kt 1992 1 1) = false := by
  decide

end AustrianLawLean.GenG.VereinWirdGenossenschaft
