import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Vertretung18
import AustrianLawLean.GmbHG.Geschaeftsfuehrer15

/-!
# Aktiengesellschaft: Wer kann die AG binden? (§§ 71 bis 74, 76, 85 AktG)

Das Modul prüft, ob eine Erklärung die Aktiengesellschaft bindet (Gesamt- und Einzelvertretung, gemischte Vertretung mit Prokurist, Empfang von
Erklärungen), wie gezeichnet wird, was beim Wechsel im Vorstand anzumelden ist, was die Eintragung Dritten gegenüber bewirkt, warum eine innere
Beschränkung nach außen nicht wirkt und wann das Gericht einen Notvorstand bestellt. Gleiche Bauart wie bei der GmbH (`GmbHG.Vertretung18`,
`GmbHG.Geschaeftsfuehrer15`), Unterschiede stehen unten. Jede Funktion bekommt den Tag, für den sie antworten soll, und antwortet nur ab dem Beginn
der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 71 (`NOR40109205`), § 72 (`NOR40109206`), § 73 (`NOR40109207`), § 74 (`NOR40109208`), § 76 (`NOR40109210`), § 85 (`NOR40109219`).

Zitate:
* **§ 71 AktG:**
  * § 71 Abs 1: „Die Aktiengesellschaft wird durch den Vorstand gerichtlich und außergerichtlich vertreten.“
  * § 71 Abs 2 Satz 1: „Besteht der Vorstand aus mehreren Personen, so sind, wenn die Satzung nichts anderes bestimmt, sämtliche Vorstandsmitglieder nur gemeinschaftlich zur Abgabe von Willenserklärungen und zur Zeichnung für die Gesellschaft befugt.“
  * § 71 Abs 2 Satz 2: „Der Vorstand kann einzelne Vorstandsmitglieder zur Vornahme bestimmter Geschäfte oder bestimmter Arten von Geschäften ermächtigen.“
  * § 71 Abs 2 Satz 3: „Ist eine Willenserklärung der Gesellschaft gegenüber abzugeben, so genügt die Abgabe gegenüber einem Vorstandsmitglied.“
  * § 71 Abs 3 Satz 1: „Die Satzung kann, wenn der Vorstand aus mehreren Personen besteht, auch bestimmen daß einzelne von diesen allein oder in Gemeinschaft mit einem Prokuristen zur Vertretung der Gesellschaft befugt sind; es muß aber in jedem Fall die Möglichkeit bestehen, daß die Gesellschaft vom Vorstand auch ohne die Mitwirkung eines Prokuristen vertreten werden kann.“
  * § 71 Abs 3 Satz 2: „Gleiches kann der Aufsichtsrat bestimmen, wenn die Satzung ihn hiezu ermächtigt hat. Abs. 2 Satz 2 und 3 gilt in diesem Fällen sinngemäß.“
* **§ 72 AktG:**
  * § 72: „Der Vorstand hat in der Weise zu zeichnen, daß die Zeichnenden zu der Firma der Gesellschaft oder zu der Benennung des Vorstands ihre Namensunterschrift hinzufügen.“
* **§ 73 AktG:**
  * § 73 Abs 1: „Jede Änderung des Vorstands oder der Vertretungsbefugnis eines Vorstandsmitglieds hat der Vorstand zur Eintragung in das Firmenbuch anzumelden.“
  * § 73 Abs 2: „Der Anmeldung sind die Urkunden über die Änderung oder Anordnung in Urschrift oder öffentlich beglaubigter Abschrift für das Gericht des Sitzes der Gesellschaft beizufügen.“
  * § 73 Abs 3: „Die neuen Vorstandsmitglieder haben ihre Unterschrift zur Aufbewahrung beim Gericht zu zeichnen.“
  * § 73 Abs 4: „Ist eine Person als Vorstandsmitglied eingetragen oder bekanntgemacht, so kann ein Mangel ihrer Bestellung einem Dritten nur entgegengehalten werden, wenn der Mangel diesem bekannt war.“
* **§ 74 AktG:**
  * § 74 Abs 1: „Der Vorstand ist der Gesellschaft gegenüber verpflichtet, die Beschränkungen einzuhalten, die die Satzung oder der Aufsichtsrat für den Umfang seiner Vertretungsbefugnis festgesetzt hat oder die sich aus einem Beschluß der Hauptversammlung nach § 103 ergeben.“
  * § 74 Abs 2: „Dritten gegenüber ist eine Beschränkung der Vertretungsbefugnis des Vorstands unwirksam.“
* **§ 76 AktG:**
  * § 76 Abs 1: „Soweit die zur Vertretung der Gesellschaft erforderlichen Vorstandsmitglieder fehlen, hat sie in dringenden Fällen das Gericht auf Antrag eines Beteiligten für die Zeit bis zur Behebung des Mangels zu bestellen.“
  * § 76 Abs 2: „Der Beschluss über die Bestellung des Vorstandsmitglieds ist mit dessen Zustimmung sowie, sofern im Beschluss nichts anderes angeordnet ist, mit Zustellung an das Vorstandsmitglied wirksam.“
* **§ 85 AktG:**
  * § 85: „Die Vorschriften für die Vorstandsmitglieder gelten auch für ihre Stellvertreter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze je ‚AktG §N‘: § 71 21 Treffer (10 gezeigt), §§ 72, 73, 76 und 85 keine, § 74 drei. Suche nach
Entscheidungstexten zu ‚§ 74 Abs 2 AktG‘ elf Treffer, zu Missbrauch der Vertretungsmacht des Vorstands 31.

* **OGH RS0052927** (`ECLI:AT:OGH0002:1995:RS0052927`), zu §§ 71 AktG, 18 GmbHG: »Soll die Gesamtvertretung in der Weise ausgeübt werden, dass die Gesamtgeschäftsführer dem Geschäftspartner gegenüber eine gemeinsame Erklärung abgeben, kommt es darauf an, dass sich ihre Erklärung als Gesamtakt aller Kollektivberechtigten darstellt.«
  Im Modell: ‚mitwirkende‘ Mitglieder sind solche, deren Erklärung sich als Gesamtakt darstellt (Annahme 1); wie das geschieht (gemeinsame Zeichnung, gemeinsame Anwesenheit), prüft das Modul nicht.
* **OGH RS0049503** (4Ob145/83, `ECLI:AT:OGH0002:1983:RS0049503`), zu § 71 Abs 3 AktG: »Die Befugnisse, die dem Prokuristen im Rahmen der Ausübung der gemischten Gesamtvertretung zukommen, richten sich vielmehr nach dem Umfang der Vertretungsmacht der gesetzlichen Vertreter (Geschäftsführer, Vorstand, Gesellschafter) der betreffenden juristischen Person (Personengesamtheit).«
  Im Modell: die gemischte Vertretung wird ohne Einschränkung auf den Umfang der Prokura gerechnet.
* **OGH RS0019708** (7Ob46/75, `ECLI:AT:OGH0002:1975:RS0019708`), zu § 74 Abs 2 AktG: »Weder eine Überschreitung der Vertretungsbefugnis noch ein Vertretungsmißbrauch durch den Vorstand kann grundsätzlich seitens der Aktiengesellschaft einem Dritten gegenüber geltend gemacht werden, es sei denn, daß der Dritte darum wußte oder hätte wissen müssen.«
  Im Modell: `wirkungGegenDritte74`, die Stufe ‚bei Nachfrage erfahrbar‘. Der Satz ist von 1975 und zur damaligen Fassung.
* **OGH 6Ob35/19v** (25. April 2019; Entscheidungstext) betraf eine Privatstiftung, behandelt aber ausdrücklich die Vertretungsmacht der Organe von AG und GmbH (§ 74 Abs 2 AktG, § 20 Abs 2 GmbHG) und nennt auch 7Ob46/75.
  `ECLI:AT:OGH0002:2019:0060OB00035.19V.0425.000`: »Zusammenfassend ist ein Vertrag daher schwebend unwirksam, wenn der Vertreter bei dessen Abschluss seine im Innenverhältnis bestehenden Pflichten– wenn auch ohne Schädigungsvorsatz – überschritten hat und dem anderen Teil dieser Umstand bekannt war oder sich geradezu aufdrängen musste.«
  Eine Pflicht zur Nachfrage sieht die Entscheidung nicht vor. Im Modell: `wirkungGegenDritte74`, die Stufe ‚gewusst oder geradezu aufgedrängt‘; ‚schwebend‘ heißt, dass die Gesellschaft den Vertrag noch genehmigen kann.
* **OGH RS0049353** (6Ob31/85, `ECLI:AT:OGH0002:1985:RS0049353`), zu §§ 74 Abs 2 AktG, 15a, 20 GmbHG: »Allerdings erlangt diese Beschränkung mit Rücksicht auf die Bestimmung des § 20 Abs 2 GmbHG (ähnlich § 74 Abs 2 AktG und § 82 Abs 1 dAktG) nur im Innenverhältnis, nicht aber Dritten gegenüber Wirksamkeit.«
  Im Modell: auch eine Beschränkung des gerichtlich bestellten Vorstands wirkt nach außen nur nach `wirkungGegenDritte74`.

## Spannungen

### Vertretungsbeschränkung: Muss der Dritte den Missbrauch bei Nachfrage erkennen können?

**Art:** Gerichte

**Wortlaut:** § 74 Abs 2 AktG: „Dritten gegenüber ist eine Beschränkung der Vertretungsbefugnis des Vorstands unwirksam.“ (`NOR40109208`)

**Rechtsprechung:** OGH RS0019708 (7Ob46/75, 1975): »Weder eine Überschreitung der Vertretungsbefugnis noch ein Vertretungsmißbrauch durch den Vorstand kann grundsätzlich seitens der Aktiengesellschaft einem Dritten gegenüber geltend gemacht werden, es sei denn, daß der Dritte darum wußte oder hätte wissen müssen.«
Dagegen die jüngere Formel in OGH 6Ob35/19v (2019): schwebend unwirksam nur, wenn dem anderen Teil der Umstand bekannt war oder sich geradezu aufdrängen musste.

**Modell:** `beschraenkungGegenDritte74` gibt den Wortlaut. `wirkungGegenDritte74` gibt bei Kenntnis oder Aufdrängen `schwebendUnwirksam`, bei Gutgläubigkeit `bindet` und dort, wo der Dritte es nur durch Nachfragen erfahren hätte, `offen`; der Unterschied steht in `wirkung74_stufen`.

## Befunde

* **Ein Vorstand allein bindet nicht automatisch (`vertretung71_beispiele`):** Ohne eine andere Regel in der Satzung müssen alle Vorstandsmitglieder zusammenwirken. Die Satzung oder, wenn sie ihn dazu ermächtigt, der Aufsichtsrat kann Einzelvertretung oder Vertretung zu zweit oder mit Prokurist vorsehen.
* **Ohne Prokuristen geht es immer (`ohne_prokurist_immer`):** Alle Vorstandsmitglieder zusammen können die AG auch dann binden, wenn die Satzung die Vertretung mit Prokurist vorsieht. Bei der GmbH sagt § 18 das so nicht (`unterschied_prokurist_gmbh`).
* **Empfang genügt bei einem (`passiv71_beispiele`):** Wer der AG etwas erklären will, braucht nur ein Vorstandsmitglied zu erreichen.
* **Innen gebunden, außen wirksam (`wirkung74_stufen`):** Darf der Vorstand etwas laut Satzung oder Aufsichtsrat nicht, muss er sich daran halten; der Vertrag mit einem Dritten gilt trotzdem. Wusste der Dritte davon oder drängte es sich geradezu auf, ist er schwebend unwirksam (die AG kann noch genehmigen).
* **Mangelhafte Bestellung (`mangel73_beispiele`):** Steht jemand als Vorstand im Firmenbuch, kann die AG einen Fehler bei der Bestellung dem Dritten nur entgegenhalten, wenn er den Fehler kannte; bloßes Kennenmüssen reicht nicht.
* **Notvorstand (`notvorstand76_beispiele`):** Fehlen Vorstandsmitglieder, die zur Vertretung nötig sind, bestellt das Gericht in dringenden Fällen auf Antrag eine Person; wirksam wird die Bestellung erst mit Zustimmung und Zustellung.

**Annahmen:** (1) Als mitwirkend zählt, wessen Erklärung sich nach RS0052927 als Gesamtakt darstellt. (2) Die Stellvertreter zählen wie Vorstandsmitglieder (§ 85), auch in der Zahl der Vorstandsmitglieder.
(3) Bei Einzelvertretung durch die Satzung gibt der Fall an, ob unter den Handelnden ein berechtigtes Mitglied ist.
(4) Wie beim GmbHG (`GmbHG.Vertretung18.wirkungGegenDritte20`, 6Ob35/19v und 9ObA32/20a) genügt das Wissen oder geradezu Aufdrängen; `wirkung74_wie_gmbh20` zeigt, dass beide Module bei Wissen, Aufdrängen und völliger Gutgläubigkeit gleich antworten. Verschieden ist der Fall, dass der Dritte nichts weiß und sich ihm nichts aufdrängen musste, er es aber bei Nachfrage hätte erfahren können: bei der AG `offen`, bei der GmbH bindet der Vertrag, weil `wirkungGegenDritte20` dafür keine Eingabe hat (`wirkung74_nachfrage_nur_ag`). Grund: 6Ob35/19v verneint eine Erkundigungsobliegenheit in einem Fall zur Privatstiftung, nennt 7Ob46/75 nur als Gegenmeinung (‚hingegen‘) und gibt den Rechtssatz nicht ausdrücklich auf; RS0019708 (7Ob46/75, 1975, ‚hätte wissen müssen‘) steht zu § 74 Abs 2 AktG weiter in Geltung.

## Nicht modelliert

* Vertretung durch Prokura oder Vollmacht außerhalb des Vorstands, Vertretung der AG durch den Aufsichtsrat (§ 97), Passivvertretung außerhalb des Vorstands.
* Die Wirkung des Eintrags im Firmenbuch nach dem UGB (Publizität) über § 73 Abs 4 hinaus.
* Frühere Fassungen vor 1. August 2009 (Ergebnis `none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 72, 73, 74, 76, 85 AktG, OGH RS0052927, RS0049503, RS0019708, RS0049353, 6Ob35/19v | `ohne_prokurist_immer`, `vertretung71_beispiele`, `mangel73_beispiele`

namespace AustrianLawLean.AktG.VorstandVertretung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.GmbHG.Vertretung18 (Vertretungsregel18 Vertretungsakt18 wirksamVertreten18)
open AustrianLawLean.GmbHG.Geschaeftsfuehrer15 (bestellungsbeschlussWirksam15a)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Beginn der gelesenen Fassungen der §§ 71 bis 74, 76 und 85. -/
def beginn71 : Datum := ⟨2009, 8, 1⟩

/-! ## Vertretung (§§ 71, 85) -/

/-- Wer an einer Erklärung mitwirkt. -/
inductive Person71 where
  /-- Ein Vorstandsmitglied. -/
  | vorstandsmitglied
  /-- Ein Stellvertreter eines Vorstandsmitglieds (§ 85). -/
  | stellvertreter
  /-- Ein Prokurist, `zurMitzeichnung`: zur Mitzeichnung der Firma berechtigt. -/
  | prokurist (zurMitzeichnung : Bool)
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 85:** Die Vorschriften für Vorstandsmitglieder gelten auch für ihre Stellvertreter: Er zählt wie ein Vorstandsmitglied.
    * @key p85/t1 -/
def alsVorstand85 : Person71 → Bool
  | .vorstandsmitglied => true
  | .stellvertreter => true
  | .prokurist _ => false
  | .anderer => false

/-- Die Art, in der die Satzung oder der Aufsichtsrat die Vertretung abweichend regelt. -/
inductive Art71 where
  /-- Ein bestimmtes Mitglied vertritt allein. -/
  | einzeln
  /-- `k` Mitglieder vertreten gemeinsam. -/
  | gemeinsam (k : Nat)
  /-- Ein Mitglied gemeinsam mit einem Prokuristen. -/
  | mitProkurist
  deriving DecidableEq, Repr

/-- Die Vertretungsregel. -/
inductive Regel71 where
  /-- Die Satzung bestimmt nichts anderes: Gesamtvertretung aller. -/
  | gesetzlich
  /-- Die Satzung regelt die Vertretung anders (Abs 2 Satz 1, Abs 3 Satz 1). -/
  | satzung (art : Art71)
  /-- Der Aufsichtsrat regelt sie, `satzungErmaechtigt`: die Satzung hat ihn dazu ermächtigt (Abs 3 Satz 2). -/
  | aufsichtsrat (art : Art71) (satzungErmaechtigt : Bool)
  deriving DecidableEq, Repr

/-- Ein Vertretungsakt. -/
structure Akt71 where
  /-- Zahl der Vorstandsmitglieder samt Stellvertretern. -/
  anzahlVorstand : Nat
  /-- Die Mitwirkenden. -/
  handelnde : List Person71
  /-- Unter den Mitwirkenden ist ein nach der Regel allein berechtigtes Mitglied. -/
  berechtigterDabei : Bool
  deriving DecidableEq, Repr

/-- Zahl der mitwirkenden Vorstandsmitglieder und Stellvertreter. -/
def mitwirkende71 (a : Akt71) : Nat := a.handelnde.countP alsVorstand85

/-- Die wirksame Abweichung: Eine Regel des Aufsichtsrats ohne Ermächtigung der Satzung gibt es nicht. -/
def abweichung71 : Regel71 → Option Art71
  | .gesetzlich => none
  | .satzung a => some a
  | .aufsichtsrat a ermaechtigt => if ermaechtigt then some a else none

/-- Die Regel als Regel des § 18 GmbHG: Einzelvertretung nur, wenn ein berechtigtes Mitglied dabei ist, sonst bleibt es bei der Gesamtvertretung. -/
def alsRegel18 (r : Regel71) (berechtigterDabei : Bool) : Vertretungsregel18 :=
  match abweichung71 r with
  | none => .gesetzlich
  | some .einzeln => if berechtigterDabei then .einzeln else .gesetzlich
  | some (.gemeinsam k) => .gemeinsam k
  | some .mitProkurist => .mitProkurist

/-- Der Akt als Akt des § 18 GmbHG. -/
def alsAkt18 (a : Akt71) : Vertretungsakt18 :=
  { anzahlGeschaeftsfuehrer := a.anzahlVorstand
    mitwirkendeGeschaeftsfuehrer := mitwirkende71 a
    prokuristWirktMit := a.handelnde.any (fun p => match p with | .prokurist _ => true | _ => false)
    prokuristZurMitzeichnungBerechtigt := a.handelnde.contains (.prokurist true) }

/-- Sind alle Vorstandsmitglieder dabei (mindestens eines)? -/
def alleDabei71 (a : Akt71) : Bool := decide (0 < a.anzahlVorstand ∧ mitwirkende71 a = a.anzahlVorstand)

/-- **§ 71 Abs 1, Abs 2 Satz 1 und Abs 3:** Bindet der Akt die Aktiengesellschaft? Der Vorstand vertritt sie; ohne andere Regel nur alle gemeinsam.
    Satzung oder ermächtigter Aufsichtsrat können anderes bestimmen. Alle Mitglieder gemeinsam können immer vertreten, auch ohne Prokuristen
    (Abs 3 Satz 1). Mehr Mitwirkende als Mitglieder sind eine unmögliche Eingabe (`none`).
    * @key p71/abs1
    * @key p71/abs2/satz1
    * @key p71/abs3/satz1
    * @key p71/abs3/satz2 -/
def wirksamVertreten71 (tag : Datum) (r : Regel71) (a : Akt71) : Option Ausgang :=
  if a.anzahlVorstand < mitwirkende71 a then none
  else (giltAb beginn71 tag ()).bind (fun _ =>
    if alleDabei71 a then some .besteht else wirksamVertreten18 (alsRegel18 r a.berechtigterDabei) (alsAkt18 a))

/-- **§ 71 Abs 2 Satz 2 (und Abs 3 Satz 2):** Der Vorstand kann einzelne Mitglieder zu bestimmten Geschäften oder Arten ermächtigen. Wo die Regel
    ausschließt, mindestens ein Mitglied handelt und die Ermächtigung feststeht, besteht die Vertretung; ob sie vorliegt, kann offen sein.
    * @key p71/abs2/satz2 -/
def wirksamMitErmaechtigung71 (tag : Datum) (r : Regel71) (a : Akt71) (ermaechtigtFuerDiesesGeschaeft : Wertung) : Option Ausgang :=
  match wirksamVertreten71 tag r a with
  | some .ausgeschlossen =>
    if 0 < mitwirkende71 a then
      some (match ermaechtigtFuerDiesesGeschaeft with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)
    else some .ausgeschlossen
  | x => x

/-- **§ 71 Abs 2 Satz 3:** Für eine Erklärung gegenüber der Gesellschaft genügt die Abgabe an ein Vorstandsmitglied.
    * @key p71/abs2/satz3 -/
def passivvertretung71 (tag : Datum) (empfaenger : Person71) : Option Ausgang :=
  giltAb beginn71 tag (folgeWenn (Wertung.ofBool (alsVorstand85 empfaenger)))

/-! ## Zeichnung (§ 72) -/

/-- **§ 72:** Gezeichnet wird, indem die Zeichnenden der Firma oder der Benennung des Vorstands ihre Unterschrift hinzufügen. Eine Folge der
    Abweichung nennt der Text nicht; die Form ist deshalb keine Bedingung von `wirksamVertreten71`.
    * @key p72/t1 -/
def zeichnungFormgerecht72 (firmaDabei benennungDesVorstandsDabei unterschrieben : Bool) : Bool :=
  (firmaDabei || benennungDesVorstandsDabei) && unterschrieben

/-! ## Änderungen im Vorstand (§ 73) -/

/-- Was einer Anmeldung fehlen kann. -/
inductive Mangel73 where
  /-- Die Änderung wurde nicht zur Eintragung angemeldet (Abs 1). -/
  | nichtAngemeldet
  /-- Die Urkunden in Urschrift oder beglaubigter Abschrift fehlen (Abs 2). -/
  | urkundenFehlen
  /-- Neue Mitglieder haben ihre Unterschrift nicht zur Aufbewahrung beim Gericht gezeichnet (Abs 3). -/
  | unterschriftFehlt
  deriving DecidableEq, Repr

/-- Ein Wechsel im Vorstand oder in der Vertretungsbefugnis. -/
structure Aenderung73 where
  /-- Vorstand oder Vertretungsbefugnis eines Mitglieds hat sich geändert. -/
  aenderung : Bool
  /-- Angemeldet. -/
  angemeldet : Bool
  /-- Urkunden in Urschrift oder öffentlich beglaubigter Abschrift beigefügt. -/
  urkundenBeigefuegt : Bool
  /-- Es sind neue Mitglieder dazugekommen. -/
  neueMitglieder : Bool
  /-- Die neuen Mitglieder haben ihre Unterschrift gezeichnet. -/
  unterschriftenGezeichnet : Bool
  deriving DecidableEq, Repr

/-- **§ 73 Abs 1 bis 3:** Was fehlt? Ohne Änderung nichts.
    * @key p73/abs1
    * @key p73/abs2
    * @key p73/abs3 -/
def maengelAnmeldung73 (tag : Datum) (a : Aenderung73) : Option (List Mangel73) :=
  giltAb beginn71 tag
    (if !a.aenderung then []
     else
      (if a.angemeldet then [] else [.nichtAngemeldet])
      ++ (if a.urkundenBeigefuegt then [] else [.urkundenFehlen])
      ++ (if a.neueMitglieder && !a.unterschriftenGezeichnet then [.unterschriftFehlt] else []))

/-- **§ 73 Abs 4:** Kann ein Mangel der Bestellung dem Dritten entgegengehalten werden? Nur für eingetragene oder bekanntgemachte Personen regelt der
    Absatz: nur wenn der Dritte den Mangel kannte; Kennenmüssen genügt nach dem Wortlaut nicht.
    * @key p73/abs4 -/
def mangelEinwendbar73 (tag : Datum) (eingetragenOderBekanntgemacht : Bool) (drittemBekannt : Wertung) : Option Ausgang :=
  giltAb beginn71 tag
    (if !eingetragenOderBekanntgemacht then .nichtGeregelt
     else match drittemBekannt with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-! ## Beschränkungen (§ 74) -/

/-- Woher eine Beschränkung der Vertretungsbefugnis stammt. -/
inductive Quelle74 where
  /-- Satzung. -/
  | satzung
  /-- Aufsichtsrat. -/
  | aufsichtsrat
  /-- Beschluss der Hauptversammlung nach § 103. -/
  | hauptversammlung103
  /-- Andere Quelle. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 74 Abs 1:** Ist der Vorstand der Gesellschaft gegenüber verpflichtet, die Beschränkung einzuhalten? Für die genannten Quellen ja.
    * @key p74/abs1 -/
def innenGebunden74 (tag : Datum) (q : Quelle74) : Option Ausgang :=
  giltAb beginn71 tag (folgeWenn (Wertung.ofBool (q != .andere)))

/-- **§ 74 Abs 2 nach dem Wortlaut:** Gegen Dritte ist eine Beschränkung unwirksam: die Gesellschaft kann sich nicht darauf berufen.
    * @key p74/abs2 -/
def beschraenkungGegenDritte74 (tag : Datum) : Option Ausgang := giltAb beginn71 tag .ausgeschlossen

/-- Wirkung einer überschrittenen inneren Beschränkung gegenüber dem Dritten. -/
inductive Aussenwirkung74 where
  /-- Die Beschränkung wirkt nicht: Der Vertrag bindet die Gesellschaft. -/
  | bindet
  /-- Der Vertrag ist schwebend unwirksam: Die Gesellschaft kann ihn noch genehmigen. -/
  | schwebendUnwirksam
  /-- Die Rechtsprechung lässt es offen oder eine Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- `Aussenwirkung74` als flacher Ergebnistyp mit dem Offen-Ausgang `Aussenwirkung74.offen`. -/
instance : Verfeinerbar Aussenwirkung74 := Verfeinerbar.flach Aussenwirkung74.offen

/-- **§ 74 Abs 2 mit der Rechtsprechung (Modulkopf):** Drei Stufen. Wusste der Dritte um die Überschreitung oder musste sie sich ihm
    geradezu aufdrängen (`bekanntOderAufgedraengt`), ist der Vertrag schwebend unwirksam. Hätte er es nur durch Nachfragen erfahren können
    (`beiNachfrageErfahrbar`), ist es `offen` (die ältere und die jüngere Formel gehen auseinander). Ist er gutgläubig, bindet der Vertrag. Unbekanntes bleibt `offen`.
    * @key p74/abs2 -/
def wirkungGegenDritte74 (tag : Datum) (bekanntOderAufgedraengt beiNachfrageErfahrbar : Wertung) : Option Aussenwirkung74 :=
  giltAb beginn71 tag
    (match bekanntOderAufgedraengt with
     | .ja => .schwebendUnwirksam
     | .offen => .offen
     | .nein => if beiNachfrageErfahrbar = .nein then .bindet else .offen)

/-- **§ 74 Abs 2 AktG und § 20 Abs 2 GmbHG (6Ob35/19v, 9ObA32/20a):** Weiß der Dritte um die Überschreitung oder musste sie sich ihm aufdrängen, wirkt die Beschränkung in beiden Gesellschaften: bei der AG schwebend
    unwirksam, bei der GmbH `besteht`. Ist er ohne jedes Wissen und gibt es kein Zusammenwirken, bindet der Vertrag in beiden. -/
theorem wirkung74_wie_gmbh20 :
    wirkungGegenDritte74 ⟨2027, 1, 1⟩ .ja .nein = some .schwebendUnwirksam ∧
    GmbHG.Vertretung18.wirkungGegenDritte20 .zustimmungEinesOrgans .nein .ja = .besteht ∧
    wirkungGegenDritte74 ⟨2027, 1, 1⟩ .nein .nein = some .bindet ∧
    GmbHG.Vertretung18.wirkungGegenDritte20 .zustimmungEinesOrgans .nein .nein = .ausgeschlossen := by decide

/-- **Unterschied zur GmbH (§ 74 Abs 2 AktG, § 20 Abs 2 GmbHG):** Weiß der Dritte nichts und musste sich ihm nichts aufdrängen, hätte er die Überschreitung aber bei Nachfrage erfahren, ist die Wirkung bei der AG `offen`
    (die Entscheidung 6Ob35/19v gegen den Rechtssatz RS0019708 zu 7Ob46/75). Das GmbH-Modul fragt danach nicht; dort bindet der Vertrag. -/
theorem wirkung74_nachfrage_nur_ag :
    wirkungGegenDritte74 ⟨2027, 1, 1⟩ .nein .ja = some .offen ∧
    GmbHG.Vertretung18.wirkungGegenDritte20 .zustimmungEinesOrgans .nein .nein = .ausgeschlossen := by decide

/-! ## Notvorstand (§ 76) -/

/-- **§ 76 Abs 1:** Fehlen die zur Vertretung erforderlichen Vorstandsmitglieder, hat das Gericht in dringenden Fällen auf Antrag eines Beteiligten zu
    bestellen. Sonst folgt aus § 76 nichts.
    * @key p76/abs1 -/
def notbestellung76 (tag : Datum) (erforderlicheFehlen antragEinesBeteiligten : Bool) (dringend : Wertung) : Option Ausgang :=
  giltAb beginn71 tag (folgeWenn (Wertung.und (Wertung.ofBool (erforderlicheFehlen && antragEinesBeteiligten)) dringend))

/-- **§ 76 Abs 1:** Das Gericht bestellt nur für die Zeit bis zur Behebung des Mangels: Solange er nicht behoben ist, besteht das Amt des
    Notvorstands (`besteht`); mit der Behebung endet es (`ausgeschlossen`).
    * @key p76/abs1 -/
def amtNotvorstand76 (tag : Datum) (mangelBehoben : Wertung) : Option Ausgang :=
  giltAb beginn71 tag (match mangelBehoben with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen)

/-- **§ 76 Abs 2:** Wirksam mit Zustimmung und, wenn der Beschluss nichts anderes anordnet, mit Zustellung. Wortgleich mit § 15a Abs 3 GmbHG
    (`bestellungsbeschlussWirksam15a`).
    * @key p76/abs2 -/
def bestellungWirksam76 (tag : Datum) (zustimmung : Wertung) (zugestellt anderesAngeordnet : Bool) : Option Ausgang :=
  giltAb beginn71 tag (bestellungsbeschlussWirksam15a zustimmung zugestellt anderesAngeordnet)

/-! ## Sätze und Beispiele -/

private def heute : Datum := ⟨2026, 12, 24⟩
private def zweiVorstaende (hs : List Person71) (berechtigt : Bool) : Akt71 := ⟨2, hs, berechtigt⟩

/-- Wirken alle Mitglieder mit, ist die AG ohne Rücksicht auf die Regel vertreten, auch ohne Prokuristen. -/
theorem ohne_prokurist_immer (r : Regel71) (a : Akt71) (tag : Datum) (h : alleDabei71 a = true) (hd : Datum.lt tag beginn71 = false) :
    wirksamVertreten71 tag r a = some .besteht := by
  have hm : mitwirkende71 a = a.anzahlVorstand := by
    simp [alleDabei71] at h
    exact h.2
  simp [wirksamVertreten71, hm, giltAb, hd, h]

/-- Unterschied zur GmbH: Alle Geschäftsführer ohne Prokuristen sind unter der Regel mit Prokurist dort ‚nicht geregelt‘, hier besteht die Vertretung. -/
theorem unterschied_prokurist_gmbh :
    wirksamVertreten18 .mitProkurist ⟨2, 2, false, false⟩ = some .nichtGeregelt ∧
    wirksamVertreten71 heute (.satzung .mitProkurist) (zweiVorstaende [.vorstandsmitglied, .vorstandsmitglied] false) = some .besteht := by decide

/-- Vertretung: einer allein nicht, beide ja, Einzelvertretung nur für den Berechtigten, Aufsichtsrat nur mit Ermächtigung, Prokurist nur mit
    Mitzeichnung, Stellvertreter zählt. -/
theorem vertretung71_beispiele :
    wirksamVertreten71 heute .gesetzlich (zweiVorstaende [.vorstandsmitglied] false) = some .ausgeschlossen ∧
    wirksamVertreten71 heute .gesetzlich (zweiVorstaende [.vorstandsmitglied, .stellvertreter] false) = some .besteht ∧
    wirksamVertreten71 heute (.satzung .einzeln) (zweiVorstaende [.vorstandsmitglied] true) = some .besteht ∧
    wirksamVertreten71 heute (.satzung .einzeln) (zweiVorstaende [.vorstandsmitglied] false) = some .ausgeschlossen ∧
    wirksamVertreten71 heute (.aufsichtsrat .einzeln true) (zweiVorstaende [.vorstandsmitglied] true) = some .besteht ∧
    wirksamVertreten71 heute (.aufsichtsrat .einzeln false) (zweiVorstaende [.vorstandsmitglied] true) = some .ausgeschlossen ∧
    wirksamVertreten71 heute (.satzung .mitProkurist) (zweiVorstaende [.vorstandsmitglied, .prokurist true] false) = some .besteht ∧
    wirksamVertreten71 heute (.satzung .mitProkurist) (zweiVorstaende [.vorstandsmitglied, .prokurist false] false) = some .ausgeschlossen ∧
    wirksamVertreten71 heute (.satzung (.gemeinsam 2)) ⟨3, [.vorstandsmitglied, .vorstandsmitglied], false⟩ = some .besteht ∧
    wirksamVertreten71 heute (.satzung (.gemeinsam 2)) ⟨3, [.vorstandsmitglied, .anderer], false⟩ = some .ausgeschlossen ∧
    wirksamVertreten71 heute .gesetzlich ⟨1, [.vorstandsmitglied, .vorstandsmitglied], false⟩ = none ∧
    wirksamVertreten71 ⟨2009, 7, 31⟩ .gesetzlich (zweiVorstaende [.vorstandsmitglied] false) = none ∧
    wirksamMitErmaechtigung71 heute .gesetzlich (zweiVorstaende [.vorstandsmitglied] false) .ja = some .besteht ∧
    wirksamMitErmaechtigung71 heute .gesetzlich (zweiVorstaende [.vorstandsmitglied] false) .nein = some .ausgeschlossen ∧
    wirksamMitErmaechtigung71 heute .gesetzlich (zweiVorstaende [.vorstandsmitglied] false) .offen = some .offen ∧
    wirksamMitErmaechtigung71 heute .gesetzlich (zweiVorstaende [.anderer] false) .ja = some .ausgeschlossen := by decide

/-- Empfang genügt bei einem Mitglied oder Stellvertreter. -/
theorem passiv71_beispiele :
    passivvertretung71 heute .vorstandsmitglied = some .besteht ∧
    passivvertretung71 heute .stellvertreter = some .besteht ∧
    passivvertretung71 heute (.prokurist true) = some .nichtGeregelt ∧
    zeichnungFormgerecht72 false true true = true ∧
    zeichnungFormgerecht72 true false false = false ∧
    zeichnungFormgerecht72 false false true = false := by decide

/-- Anmeldung: was fehlt, und was Dritten entgegengehalten werden kann. -/
theorem mangel73_beispiele :
    maengelAnmeldung73 heute ⟨true, false, false, true, false⟩ = some [.nichtAngemeldet, .urkundenFehlen, .unterschriftFehlt] ∧
    maengelAnmeldung73 heute ⟨true, true, true, false, false⟩ = some [] ∧
    maengelAnmeldung73 heute ⟨true, true, false, true, true⟩ = some [.urkundenFehlen] ∧
    maengelAnmeldung73 heute ⟨false, false, false, true, false⟩ = some [] ∧
    mangelEinwendbar73 heute true .ja = some .besteht ∧
    mangelEinwendbar73 heute true .nein = some .ausgeschlossen ∧
    mangelEinwendbar73 heute true .offen = some .offen ∧
    mangelEinwendbar73 heute false .ja = some .nichtGeregelt ∧
    maengelAnmeldung73 ⟨2009, 7, 31⟩ ⟨true, false, false, false, false⟩ = none := by decide

/-- Innen gebunden, außen nach dem Wortlaut nie. -/
theorem beschraenkung74_beispiele :
    innenGebunden74 heute .satzung = some .besteht ∧
    innenGebunden74 heute .aufsichtsrat = some .besteht ∧
    innenGebunden74 heute .hauptversammlung103 = some .besteht ∧
    innenGebunden74 heute .andere = some .nichtGeregelt ∧
    beschraenkungGegenDritte74 heute = some .ausgeschlossen ∧
    beschraenkungGegenDritte74 ⟨2009, 7, 31⟩ = none := by decide

/-- Die drei Stufen: gewusst oder aufgedrängt schwebend unwirksam; nur durch Nachfrage erfahrbar offen; gutgläubig bindet der Vertrag. -/
theorem wirkung74_stufen :
    wirkungGegenDritte74 heute .ja .nein = some .schwebendUnwirksam ∧
    wirkungGegenDritte74 heute .ja .ja = some .schwebendUnwirksam ∧
    wirkungGegenDritte74 heute .nein .ja = some .offen ∧
    wirkungGegenDritte74 heute .nein .offen = some .offen ∧
    wirkungGegenDritte74 heute .offen .nein = some .offen ∧
    wirkungGegenDritte74 heute .nein .nein = some .bindet := by decide

/-- Eine offene Kenntnisfrage wird durch eine Antwort nur entschieden, nie umgestoßen. -/
theorem wirkung74_monoton (tag : Datum) : Monoton (fun p : Wertung × Wertung => wirkungGegenDritte74 tag p.1 p.2 |>.getD .offen) := by
  intro a a' h
  obtain ⟨a1, a2⟩ := a
  obtain ⟨b1, b2⟩ := a'
  obtain ⟨h1, h2⟩ := h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at h1 h2
  simp only [wirkungGegenDritte74, giltAb]
  split
  · exact Or.inl rfl
  · cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> simp_all [Verfeinerbar.Verfeinert]

/-- Der Notvorstand bleibt nur bis zur Behebung des Mangels. -/
theorem amtNotvorstand76_beispiele :
    amtNotvorstand76 heute .nein = some .besteht ∧
    amtNotvorstand76 heute .ja = some .ausgeschlossen ∧
    amtNotvorstand76 heute .offen = some .offen ∧
    (amtNotvorstand76 ⟨2009, 7, 31⟩ .nein).isNone ∧
    (amtNotvorstand76 ⟨2009, 8, 1⟩ .nein).isSome := by decide

/-- Notvorstand nur bei Fehlen, Antrag und Dringlichkeit; wirksam erst mit Zustimmung und Zustellung. -/
theorem notvorstand76_beispiele :
    notbestellung76 heute true true .ja = some .besteht ∧
    notbestellung76 heute false true .ja = some .nichtGeregelt ∧
    notbestellung76 heute true false .ja = some .nichtGeregelt ∧
    notbestellung76 heute true true .offen = some .offen ∧
    bestellungWirksam76 heute .ja true false = some .besteht ∧
    bestellungWirksam76 heute .nein true false = some .ausgeschlossen ∧
    bestellungWirksam76 heute .ja false false = some .nichtGeregelt := by decide

/-! ## Grenztage und Grenzfälle -/

/-- Die §§ 71 bis 85 dieses Moduls antworten ab dem 1. August 2009, nicht davor. -/
theorem grenztage71_bis_85 :
    (wirksamVertreten71 ⟨2009, 7, 31⟩ .gesetzlich (zweiVorstaende [.vorstandsmitglied] false)).isNone ∧
    (wirksamVertreten71 ⟨2009, 8, 1⟩ .gesetzlich (zweiVorstaende [.vorstandsmitglied] false)).isSome ∧
    (mangelEinwendbar73 ⟨2009, 7, 31⟩ true .ja).isNone ∧
    (mangelEinwendbar73 ⟨2009, 8, 1⟩ true .ja).isSome ∧
    (wirkungGegenDritte74 ⟨2009, 7, 31⟩ .nein .nein).isNone ∧
    (wirkungGegenDritte74 ⟨2009, 8, 1⟩ .nein .nein).isSome := by decide

/-- Ohne Vorstandsmitglieder sind nicht „alle“ dabei; ein Prokurist allein wird nicht als solcher gezählt. -/
theorem vorstand71_ohne_mitglieder :
    alleDabei71 ⟨0, [], false⟩ = false ∧
    alleDabei71 ⟨1, [.vorstandsmitglied], false⟩ = true ∧
    (alsAkt18 ⟨2, [.vorstandsmitglied], false⟩).prokuristWirktMit = false := by decide

end AustrianLawLean.AktG.VorstandVertretung
