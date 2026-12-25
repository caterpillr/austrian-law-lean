import AustrianLawLean.Grundlagen.Wertung

/-!
# Privatstiftung: Errichtung, Stifter, Begünstigte, Vorstand und Widerruf (PSG §§ 1, 3, 4, 5, 7, 9, 15, 33, 34)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Privatstiftungsgesetz (Gesetzesnummer `10003154`,
47 Bestimmungen). § 1 (`NOR40070515`), § 3 (`NOR12037009`), § 4 (`NOR40022047`), § 5
(`NOR40217654`), § 7 (`NOR12037013`), § 9 (`NOR12037015`), § 10 (`NOR12037016`), § 15
(`NOR40124537`), § 33 (`NOR12037039`), § 34 (`NOR12037040`), § 35 (`NOR40119948`).

Zitate:
* **§ 1 Abs 1 PSG:** „Die Privatstiftung im Sinn dieses Bundesgesetzes ist ein Rechtsträger, dem vom
  Stifter ein Vermögen gewidmet ist, um durch dessen Nutzung, Verwaltung und Verwertung der Erfüllung
  eines erlaubten, vom Stifter bestimmten Zwecks zu dienen; sie genießt Rechtspersönlichkeit und muß
  ihren Sitz im Inland haben.“
* **§ 1 Abs 2 PSG:** „Eine Privatstiftung darf nicht 1. eine gewerbsmäßige Tätigkeit, die über eine
  bloße Nebentätigkeit hinausgeht, ausüben; 2. die Geschäftsführung einer Handelsgesellschaft
  übernehmen; 3. unbeschränkt haftender Gesellschafter einer eingetragenen Personengesellschaft
  sein.“
* **§ 3 PSG:** „Stifter einer Privatstiftung können eine oder mehrere natürliche oder juristische
  Personen sein. Eine Privatstiftung von Todes wegen kann nur einen Stifter haben.“ (Abs 1) „Hat
  eine Privatstiftung mehrere Stifter, so können die dem Stifter zustehenden oder vorbehaltenen Rechte
  nur von allen Stiftern gemeinsam ausgeübt werden, es sei denn, die Stiftungsurkunde sieht etwas
  anderes vor.“ (Abs 2) „Rechte des Stifters, die Privatstiftung zu gestalten, gehen nicht auf die
  Rechtsnachfolger über.“ (Abs 3) „Wer einer Privatstiftung nach ihrer Entstehung Vermögen widmet
  (Zustiftung), erlangt dadurch nicht die Stellung eines Stifters.“ (Abs 4)
* **§ 4 PSG:** „Der Privatstiftung muß ein Vermögen im Wert von mindestens 70 000 Euro gewidmet
  werden.“
* **§ 5 PSG:** „Begünstigter ist der in der Stiftungserklärung als solcher Bezeichnete. Ist der
  Begünstigte in der Stiftungserklärung nicht bezeichnet, so ist Begünstigter, wer von der vom Stifter
  dazu berufenen Stelle (§ 9 Abs. 1 Z 3), sonst vom Stiftungsvorstand als solcher festgestellt worden
  ist.“
* **§ 7 Abs 1 PSG:** „Die Privatstiftung wird durch eine Stiftungserklärung errichtet; sie entsteht
  mit der Eintragung in das Firmenbuch.“
* **§ 9 Abs 1 PSG:** „Die Stiftungserklärung hat jedenfalls zu enthalten: 1. die Widmung des
  Vermögens; 2. den Stiftungszweck; 3. die Bezeichnung des Begünstigten oder die Angabe einer Stelle,
  die den Begünstigten festzustellen hat; dies gilt nicht, soweit der Stiftungszweck auf Begünstigung
  der Allgemeinheit gerichtet ist; 4. den Namen und den Sitz der Privatstiftung; 5. den Namen sowie die
  für Zustellungen maßgebliche Anschrift des Stifters, bei natürlichen Personen das Geburtsdatum, bei
  Rechtsträgern, die im Firmenbuch eingetragen sind, die Firmenbuchnummer; 6. die Angabe, ob die
  Privatstiftung auf bestimmte oder unbestimmte Zeit errichtet wird.“
* **§ 9 Abs 2 Z 8 PSG:** „Die Stiftungserklärung kann darüber hinaus insbesondere enthalten: […] 8.
  den Vorbehalt des Widerrufs der Privatstiftung (§ 34);“
* **§ 10 Abs 1 PSG:** „Die Stiftungserklärung ist zu beurkunden (Stiftungsurkunde,
  Stiftungszusatzurkunde).“
* **§ 15 Abs 1 und 2 PSG:** „Der Stiftungsvorstand muss aus wenigstens drei Mitgliedern bestehen; zwei
  Mitglieder müssen ihren gewöhnlichen Aufenthalt in einem Mitgliedstaat der Europäischen Union oder
  in einem Vertragsstaat des Abkommens über die Schaffung eines Europäischen Wirtschaftsraumes,
  BGBl. Nr. 909/1993, haben.“ und „Ein Begünstigter, dessen Ehegatte, dessen Lebensgefährte sowie
  Personen, die mit dem Begünstigten in gerader Linie oder bis zum dritten Grad der Seitenlinie
  verwandt sind, sowie juristische Personen können nicht Mitglieder des Stiftungsvorstands sein.“
* **§ 33 Abs 1 Satz 1 und Abs 2 Satz 1 PSG:** „Vor dem Entstehen einer Privatstiftung kann die
  Stiftungserklärung vom Stifter widerrufen oder abgeändert werden; wenn einer von mehreren Stiftern
  weggefallen ist, kann die Stiftungserklärung nicht widerrufen und nur unter Wahrung des
  Stiftungszwecks geändert werden.“ und „Nach dem Entstehen einer Privatstiftung kann die
  Stiftungserklärung vom Stifter nur geändert werden, wenn er sich Änderungen vorbehalten hat.“
* **§ 34 PSG:** „Eine Privatstiftung kann vom Stifter nur dann widerrufen werden, wenn er sich den
  Widerruf in der Stiftungserklärung vorbehalten hat. Einem Stifter, der eine juristische Person ist,
  kann ein Widerruf nicht vorbehalten werden.“
* **§ 35 Abs 2 Z 1 PSG:** „Der Stiftungsvorstand hat einen einstimmigen Auflösungsbeschluß zu fassen,
  sobald 1. ihm ein zulässiger Widerruf des Stifters zugegangen ist;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **StiftR 2009 Rz 20** (BMF-Findok, Fassung 1 ab 16. 11. 2009, GZ BMF-010200/0011-VI/6/2009; Abschnitt 2.1, Kapitelfassung ab 16. 11. 2009; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/stiftr-2009/rz-20`; Quelle: Bundesministerium für Finanzen, Findok): „Privatstiftungen sind als inländische eigentümerlose juristische Personen des privaten Rechts Körperschaftsteuersubjekte und Zurechnungssubjekte für die von ihnen erzielten Einkünfte (Trennungsprinzip)“. Verhältnis zum modellierten Gesetz (§ 1 Abs 1 PSG, `NOR40070515`): **deckt** den Inlandssitz und die Rechtspersönlichkeit der Privatstiftung sowie ihre Trennung vom Stifter (siehe RS0115134 unten). „Eigentümerlos“ ist ein Begriff der Richtlinie, der im Wortlaut des § 1 PSG nicht steht. Die steuerliche Folge (Körperschaftsteuersubjekt nach § 1 Abs 2 Z 1 KStG 1988, „Inländische juristische Personen des privaten Rechts“, `NOR40254333`) **ergänzt** das Gesetz; die Besteuerung ist im Modul nicht modelliert (siehe „Nicht modelliert“): insoweit **offen**.

## Rechtsprechung

Abfragen: `ris.py judikatur "PSG §34" --gericht Justiz` (7 Treffer) und `"PSG §5"` (4 Treffer).
* **RS0115134** (OGH, ECLI:AT:OGH0002:2001:RS0115134): »Vor Errichtung der Privatstiftung ist der Stifter bei der Gestaltung der Stiftungserklärung weitgehend frei. Nach Entstehen der Privatstiftung als Rechtsträger ist diese vom Stifter allerdings vollständig getrennt. Er ist nicht Mitglied der Stiftung oder Eigentümer des Stiftungsvermögens. Durch die Errichtung der Stiftung hat der Stifter den Zugriff auf das Vermögen verloren.« und »Einflussmöglichkeiten können sich nur aus
  der Stiftungserklärung und aus dem Recht zur Änderung der Stiftungserklärung oder zum Widerruf der
  Stiftung ergeben.« Das trägt `widerruf_nur_mit_vorbehalt`.
* **RS0118046** (OGH, ECLI:AT:OGH0002:2003:RS0118046): Das vorbehaltene Widerrufsrecht ist »kein
  höchstpersönliches Recht, sondern eine vermögensrechtliche Angelegenheit im Sinne des § 273 ABGB«;
  der Widerruf kann vom Sachwalter erklärt werden und wird mit der gerichtlichen Genehmigung
  wirksam. Nicht modelliert.
* **RS0119643** (OGH, ECLI:AT:OGH0002:2004:RS0119643): »Personen, deren Begünstigtenstellung
  aufschiebend bedingt oder (für die Zukunft) befristet ist, sind noch nicht Begünstigte im Sinn des
  § 5 PSG und haben keinen Auskunftsanspruch.« Das Modell setzt das in `aktuellBegunstigt` um.

* **RS0125390** (OGH, ECLI:AT:OGH0002:2009:RS0125390): »Bei Stiftermehrheit führt der Wegfall eines Stifters bei Fehlen einer
  abweichenden Regelung in der Stiftungsurkunde zum Erlöschen des Widerrufsrechts.« Umgesetzt in `widerrufZulaessig`.

## Befunde

* **Widerruf nur bei Vorbehalt (`widerruf_nur_mit_vorbehalt`):** Nach dem Entstehen der Privatstiftung
  (Eintragung im Firmenbuch) kann der Stifter sie nur widerrufen, wenn er sich den Widerruf in der
  Stiftungserklärung vorbehalten hat; ist der Stifter eine juristische Person, auch dann nicht
  (`juristische_person_nie_widerruf`). Vor dem Entstehen ist der Widerruf frei, solange nicht einer von
  mehreren Stiftern weggefallen ist (`vor_entstehen_widerruf_frei`).
* **Mindestens 70 000 Euro (`mindestvermoegen_grenze`):** 69 999,99 Euro genügen nicht, 70 000 Euro
  genügen.
* **Stifter sind nur die Erstwidmenden (`nur_stifter_hat_stifterrechte`):** Zustifter und
  Rechtsnachfolger des Stifters haben keine Stifterrechte; bei einer Privatstiftung von Todes wegen
  ist nur ein Stifter möglich (`stifterzahl_von_todes_wegen`).
* **Vorstand ohne Begünstigte (`begunstigter_nie_im_vorstand`):** Ist ein Mitglied Begünstigter oder
  dessen Angehöriger, ist der Vorstand nie in Ordnung. Beispiele (`vorstand_beispiele`): mit nur zwei
  Mitgliedern, mit nur einem Mitglied aus der EU oder dem EWR oder mit einer juristischen Person im
  Vorstand fehlt es ebenfalls.
* **Stelle geht vor Vorstand, aber nicht um jeden Preis (`feststellung_vorrang`,
  `feststellung_stelle_untaetig`):** Die Bezeichnung in der Erklärung geht beiden vor, dann kommt die berufene Stelle. Wird sie nicht
  tätig oder entscheidet sie ganz offensichtlich gegen den Stiftungszweck, stellt der Vorstand fest. So lesen es die Erläuterungen
  (1132 BlgNR XVIII. GP, zu § 5): ‚Wird die Stelle nicht tätig, so hat der Stiftungsvorstand den Begünstigten festzustellen.‘
  Die Erläuterungen gehen dabei davon aus, dass die Stelle kein Stiftungsorgan ist und der Vorstand keine Kontrollrechte über sie hat.
  Gibt ihm die Stiftungserklärung solche Rechte, kommt es auf sie an; das rechnet das Modell nicht.
  Rechtsprechung dazu wurde nicht gefunden (Volltextsuche am 25. Dezember 2026).
* **Stirbt einer von mehreren Stiftern, endet das Widerrufsrecht (`widerruf_nach_wegfall_eines_stifters`),** wenn die
  Stiftungsurkunde nichts anderes sagt (OGH RS0125390).

**Annahmen:** Beträge in Cent. `Lage.entstanden` ist Eingabe (siehe `PSG.Entstehung`). Ob die Stifter nach der Stiftungsurkunde auch anders als gemeinsam handeln können, ist Eingabe
(`ausuebungOk`).

## Nicht modelliert

* @nicht-modelliert p1/abs1: Begriff der Privatstiftung; keine eigene Voraussetzung, die sich rechnen lässt.
* @nicht-modelliert p5/t1/satz3: Mitteilung des Begünstigten ans Finanzamt; sie ändert nichts daran, wer begünstigt ist.
* @nicht-modelliert p33/abs1/satz2: Änderung vor dem Entstehen durch den Vorstand; Änderungen kommen mit dem zweiten Paket zum PSG.
* @nicht-modelliert p33/abs2: Änderung nach dem Entstehen, wie zu Abs 1 Satz 2.
* @nicht-modelliert p33/abs3: Eintragung der Änderung, wie zu Abs 1 Satz 2.
* @nicht-modelliert p35/abs1: Auflösung; kommt mit dem zweiten Paket zum PSG.
* @nicht-modelliert p35/abs2: Auflösung; kommt mit dem zweiten Paket zum PSG.
* @nicht-modelliert p35/abs3: Auflösung; kommt mit dem zweiten Paket zum PSG.
* @nicht-modelliert p35/abs4: Auflösung; kommt mit dem zweiten Paket zum PSG.
* @nicht-modelliert p35/abs5: Auflösung; kommt mit dem zweiten Paket zum PSG.
* @nicht-modelliert p35/abs6: Auflösung; kommt mit dem zweiten Paket zum PSG.
* § 15 Abs 3 und 3a PSG (Beteiligte an einem juristischen Begünstigten, Beauftragte): hier eine Eingabe über
  `Mitglied.begunstigterOderAngehoeriger`; `PSG.Stiftungsvorstand` rechnet sie aus, auch für frühere Fassungen.
* Zuwendungen, Letztbegünstigte, Änderungsrechte (§ 33 Abs 2 Satz 1 nur
  zitiert), Auflösung außerhalb des Widerrufs (§ 35), Gläubigerzugriff (OGH RS0120752). Die Entstehung, die Organe und den Inhalt
  der Stiftungsurkunde behandeln `PSG.Entstehung`, `PSG.Stiftungsvorstand`, `PSG.Stiftungspruefer`, `PSG.Aufsichtsrat`, `PSG.Organe`
  und `PSG.Stiftungserklaerung`.
* Die Besteuerung der Privatstiftung (Zwischenbesteuerung nach § 13 Abs 3 KStG, 27,5 Prozent ab
  2026 nach § 22 Abs 2 KStG, Kapitalertragsteuer auf Zuwendungen) und das Stiftungseingangssteueräquivalent
  (siehe `PSG.Grunderwerb`).
* Ob eine Tätigkeit „gewerbsmäßig“ ist und über eine „bloße Nebentätigkeit“ hinausgeht (Einzelfall,
  `verstossGegenVerbote` nimmt das Ergebnis als Eingabe), Abs 3 Satz 2 des § 35 (Auflösung durch das
  Gericht nach Unterlassungsanordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 5, 7, 9, 10, 15, 33, 34 PSG, OGH RS0115134, RS0118046, RS0119643, RS0125390 | `widerruf_nur_mit_vorbehalt`, `juristische_person_nie_widerruf`, `mindestvermoegen_grenze`, `begunstigter_nie_im_vorstand`

namespace AustrianLawLean.PSG.Privatstiftung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Stiftungserklärung (§§ 4, 9, 10) -/

/-- § 4: das Mindestvermögen, 70 000 Euro in Cent. -/
def mindestvermoegen : Nat := 7000000

/-- Was an einer Stiftungserklärung fehlt. -/
inductive Pflichtinhalt where
  /-- § 9 Abs 1 Z 1: Widmung des Vermögens. -/
  | widmung
  /-- § 4: Wert des gewidmeten Vermögens unter 70 000 Euro. -/
  | mindestvermoegen
  /-- § 9 Abs 1 Z 2: Stiftungszweck. -/
  | zweck
  /-- § 9 Abs 1 Z 3: Begünstigter oder Stelle, die ihn feststellt. -/
  | begunstigter
  /-- § 9 Abs 1 Z 4: Name und Sitz. -/
  | nameSitz
  /-- § 9 Abs 1 Z 5: Angaben zum Stifter. -/
  | stifter
  /-- § 9 Abs 1 Z 6: bestimmte oder unbestimmte Zeit. -/
  | dauer
  /-- § 10 Abs 1: Beurkundung. -/
  | beurkundung
  deriving DecidableEq, Repr

/-- Eine Stiftungserklärung in dem Stand, in dem sie geprüft wird. -/
structure Erklaerung where
  /-- Wert des gewidmeten Vermögens in Cent; `none`: keine Widmung. -/
  widmung : Option Nat
  /-- § 9 Abs 1 Z 2: Zweck bestimmt. -/
  zweck : Bool
  /-- § 9 Abs 1 Z 3 letzter Halbsatz: Der Zweck ist auf Begünstigung der Allgemeinheit gerichtet. -/
  zweckAllgemeinheit : Bool
  /-- § 9 Abs 1 Z 3: Begünstigter bezeichnet oder Stelle angegeben. -/
  begunstigterOderStelle : Bool
  /-- § 9 Abs 1 Z 4: Name und Sitz angegeben. -/
  nameUndSitz : Bool
  /-- § 9 Abs 1 Z 5: Name, Anschrift, Geburtsdatum bzw. Firmenbuchnummer des Stifters. -/
  stifterAngaben : Bool
  /-- § 9 Abs 1 Z 6: Angabe, ob auf bestimmte oder unbestimmte Zeit. -/
  dauer : Bool
  /-- § 10 Abs 1: Stiftungsurkunde errichtet. -/
  beurkundet : Bool
  deriving DecidableEq, Repr

/-- Fehlende Pflichtinhalte nach §§ 4, 9 Abs 1 und 10 Abs 1 (Reihenfolge wie im Gesetz).
    * @key p9/abs1/satz1
    * @key p9/abs1/z1
    * @key p9/abs1/z2
    * @key p9/abs1/z3
    * @key p9/abs1/z4
    * @key p9/abs1/z5
    * @key p9/abs1/z6
    * @key p10/abs1 -/
def fehlt (e : Erklaerung) : List Pflichtinhalt :=
  (match e.widmung with
    | none => [.widmung]
    | some w => if w < mindestvermoegen then [.mindestvermoegen] else []) ++
  (if e.zweck then [] else [.zweck]) ++
  (if e.begunstigterOderStelle || e.zweckAllgemeinheit then [] else [.begunstigter]) ++
  (if e.nameUndSitz then [] else [.nameSitz]) ++
  (if e.stifterAngaben then [] else [.stifter]) ++
  (if e.dauer then [] else [.dauer]) ++
  (if e.beurkundet then [] else [.beurkundung])

/-- Die Stiftungserklärung enthält alles, was §§ 4, 9 Abs 1 und 10 Abs 1 verlangen. -/
def vollstaendig (e : Erklaerung) : Bool := (fehlt e).isEmpty

/-! ## Stifter (§ 3) -/

/-- Wer ist wer bei der Privatstiftung. -/
inductive Rolle where
  /-- Stifter (Erstwidmender). -/
  | stifter
  /-- § 3 Abs 4: Zustifter, der nach der Entstehung Vermögen widmet. -/
  | zustifter
  /-- § 3 Abs 3: Rechtsnachfolger des Stifters. -/
  | rechtsnachfolgerDesStifters
  /-- Begünstigter. -/
  | begunstigter
  deriving DecidableEq, Repr

/-- § 3 Abs 3 und 4: Stifterrechte (Gestaltungsrechte) hat nur der Stifter.
    * @key p3/abs3
    * @key p3/abs4 -/
def hatStifterrechte : Rolle → Bool
  | .stifter => true
  | _ => false

/-- § 3 Abs 1: Mindestens ein Stifter; bei einer Privatstiftung von Todes wegen genau einer.
    * @key p3/abs1/satz1
    * @key p3/abs1/satz2 -/
def stifterzahlOk (vonTodesWegen : Bool) (n : Nat) : Bool :=
  decide (1 ≤ n) && (!vonTodesWegen || decide (n = 1))

/-- § 3 Abs 2: Mehrere Stifter üben ihre Rechte nur gemeinsam aus, es sei denn, die
    Stiftungsurkunde sieht etwas anderes vor (`urkundeLiberaler`, Eingabe: sie lässt die
    Ausübung durch die zustimmenden Stifter zu). `n` Stifter, davon `z` zustimmend. -/
def ausuebungOk (n z : Nat) (urkundeLiberaler : Bool) : Bool :=
  decide (z = n) || (urkundeLiberaler && decide (1 ≤ z))

/-! ## Widerruf (§ 33 Abs 1, § 34) -/

/-- Die Lage, in der ein Stifter widerrufen will. -/
structure Lage where
  /-- § 7 Abs 1: Die Privatstiftung ist entstanden (im Firmenbuch eingetragen). -/
  entstanden : Bool
  /-- § 9 Abs 2 Z 8: Der Stifter hat sich den Widerruf in der Stiftungserklärung vorbehalten. -/
  vorbehalten : Bool
  /-- Der Stifter ist eine juristische Person (§ 34 Satz 2). -/
  stifterJuristischePerson : Bool
  /-- § 33 Abs 1, OGH RS0125390: Einer von mehreren Stiftern ist weggefallen. -/
  mehrereStifterEinerWeggefallen : Bool
  /-- OGH RS0125390: Die Stiftungsurkunde sieht vor, dass die übrigen Stifter auch dann noch widerrufen können. -/
  urkundeErlaubtWiderrufDerUebrigen : Bool
  /-- § 3 Abs 2: Die Stifter üben das Recht in der erforderlichen Weise aus. -/
  ausuebungOk : Bool
  deriving DecidableEq, Repr

/-- § 33 Abs 1 und § 34: Ist der Widerruf der Stiftung durch den Stifter zulässig? Nach dem
    Entstehen nur bei Vorbehalt, und nie bei einem Stifter, der eine juristische Person ist. Ist einer von
    mehreren Stiftern weggefallen, erlischt das Widerrufsrecht: vor dem Entstehen immer, danach, wenn die
    Stiftungsurkunde nichts anderes regelt (OGH RS0125390). In allen Fällen muss das
    Recht in der Weise des § 3 Abs 2 ausgeübt werden.
    * @key p33/abs1/satz1
    * @key p34/t1/satz1
    * @key p34/t1/satz2 -/
def widerrufZulaessig (l : Lage) : Bool :=
  l.ausuebungOk &&
    (if l.entstanden then l.vorbehalten && !l.stifterJuristischePerson &&
        (!l.mehrereStifterEinerWeggefallen || l.urkundeErlaubtWiderrufDerUebrigen)
     else !l.mehrereStifterEinerWeggefallen)

/-! ## Begünstigte (§ 5) -/

/-- Was die Stelle getan hat, die den Begünstigten feststellen soll (§ 5 Satz 2, § 9 Abs 1 Z 3). -/
inductive Stelle5 where
  /-- Der Stifter hat keine Stelle berufen. -/
  | keineBerufen
  /-- Die Stelle ist berufen und kann noch entscheiden. -/
  | nochNichtEntschieden
  /-- Die Stelle wird nicht tätig. -/
  | bleibtUntaetig
  /-- Die Stelle hat entschieden; `zweckwidrig`: Die Entscheidung ist mit dem Stiftungszweck ganz offensichtlich unvereinbar. -/
  | hatFestgestellt (zweckwidrig : Wertung)
  deriving DecidableEq, Repr

/-- Wer den Begünstigten festgestellt hat. -/
inductive Feststellung where
  /-- § 5 Satz 1: in der Stiftungserklärung als solcher bezeichnet. -/
  | inErklaerungBezeichnet
  /-- § 5 Satz 2: von der vom Stifter dazu berufenen Stelle festgestellt. -/
  | durchBerufeneStelle
  /-- § 5 Satz 2 „sonst“: vom Stiftungsvorstand festgestellt. -/
  | durchVorstand
  /-- Weder bezeichnet noch festgestellt. -/
  | nochNichtFestgestellt
  /-- Es hängt davon ab, ob die Entscheidung der Stelle zählt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5 Satz 2 „sonst“: Darf der Stiftungsvorstand den Begünstigten feststellen? Ja, wenn keine Stelle berufen ist. Nach den
    Erläuterungen auch dann, wenn die Stelle nicht tätig wird oder ihre Entscheidung ganz offensichtlich nicht zum Zweck passt.
    Gerechnet ist der Normalfall, dass die Stiftungserklärung dem Vorstand keine Kontrolle über die Stelle gibt.
    * @key p5/t1/satz2 -/
def Stelle5.vorstandAnDerReihe : Stelle5 → Wertung
  | .keineBerufen | .bleibtUntaetig => .ja
  | .nochNichtEntschieden => .nein
  | .hatFestgestellt w => w

/-- § 5: Die Bezeichnung in der Erklärung geht vor. Sonst entscheidet die berufene Stelle, und der Vorstand, wenn er nach
    `Stelle5.vorstandAnDerReihe` zuständig ist.
    * @key p5/t1/satz1
    * @key p5/t1/satz2 -/
def feststellung (bezeichnet : Bool) (stelle : Stelle5) (vorstandHatFestgestellt : Bool) : Feststellung :=
  if bezeichnet then .inErklaerungBezeichnet
  else match stelle, stelle.vorstandAnDerReihe with
    | .hatFestgestellt _, .nein => .durchBerufeneStelle
    | .hatFestgestellt _, .offen => .offen
    | _, .ja => if vorstandHatFestgestellt then .durchVorstand else .nochNichtFestgestellt
    | _, _ => .nochNichtFestgestellt

/-- Rechtsprechung (OGH RS0119643): Wer nur aufschiebend bedingt oder für die Zukunft befristet
    begünstigt ist, ist noch nicht Begünstigter im Sinn des § 5. -/
def aktuellBegunstigt (f : Feststellung) (aufschiebendBedingtOderBefristet : Bool) : Wertung :=
  if aufschiebendBedingtOderBefristet then .nein
  else match f with
    | .nochNichtFestgestellt => .nein
    | .offen => .offen
    | _ => .ja

/-! ## Stiftungsvorstand (§ 15) und Verbote (§ 1 Abs 2) -/

/-- Ein Mitglied des Stiftungsvorstands. -/
structure Mitglied where
  /-- § 15 Abs 1: gewöhnlicher Aufenthalt in der EU oder im EWR. -/
  euEwr : Bool
  /-- § 15 Abs 2: Begünstigter, Ehegatte, Lebensgefährte oder Verwandter in gerader Linie oder
      bis zum dritten Grad der Seitenlinie eines Begünstigten. Die Fälle des Abs 3 (Beteiligte an einem
      juristischen Begünstigten) und Abs 3a (Beauftragte) ordnet der Aufrufer selbst ein: Dann ist
      auch hier `true` einzugeben. -/
  begunstigterOderAngehoeriger : Bool
  /-- § 15 Abs 2: juristische Person. -/
  juristischePerson : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 2 (und, soweit vom Aufrufer eingeordnet, Abs 3 und 3a): ausgeschlossen. -/
def Mitglied.ausgeschlossen (m : Mitglied) : Bool := m.begunstigterOderAngehoeriger || m.juristischePerson

/-- § 15 Abs 1 und 2: wenigstens drei Mitglieder, davon wenigstens zwei mit gewöhnlichem Aufenthalt
    in der EU oder im EWR, und kein ausgeschlossenes Mitglied. -/
def vorstandOk (ms : List Mitglied) : Bool :=
  decide (3 ≤ ms.length) && decide (2 ≤ (ms.filter (·.euEwr)).length) &&
    ms.all (fun m => !m.ausgeschlossen)

/-- § 1 Abs 2: Verstößt die Privatstiftung gegen eines der drei Verbote? Die Einordnung als
    ‚gewerbsmäßig und mehr als eine bloße Nebentätigkeit‘ ist Eingabe.
    * @key p1/abs2/satz1
    * @key p1/abs2/z1
    * @key p1/abs2/z2
    * @key p1/abs2/z3 -/
def verstossGegenVerbote (gewerbsmaessigUeberNebentaetigkeit geschaeftsfuehrungHandelsgesellschaft
    unbeschraenktHaftenderGesellschafter : Bool) : Bool :=
  gewerbsmaessigUeberNebentaetigkeit || geschaeftsfuehrungHandelsgesellschaft ||
    unbeschraenktHaftenderGesellschafter

/-! ## Sätze und Beispiele -/

/-- Befund (§ 34, RS0115134): Nach dem Entstehen kann der Stifter nur widerrufen, wenn er sich den
    Widerruf vorbehalten hat, und das auch dann, wenn die Stifter richtig gemeinsam handeln. -/
theorem widerruf_nur_mit_vorbehalt (l : Lage) (he : l.entstanden = true) (hv : l.vorbehalten = false) :
    widerrufZulaessig l = false := by
  simp [widerrufZulaessig, he, hv]

/-- Befund (§ 34 Satz 2): Ein Stifter, der eine juristische Person ist, kann nach dem Entstehen nie
    widerrufen, auch nicht bei einem (unwirksamen) Vorbehalt. -/
theorem juristische_person_nie_widerruf (l : Lage) (he : l.entstanden = true)
    (hj : l.stifterJuristischePerson = true) : widerrufZulaessig l = false := by
  simp [widerrufZulaessig, he, hj]

/-- Befund (§ 33 Abs 1): Vor dem Entstehen ist der Widerruf frei, wenn kein Stifter weggefallen ist
    und die Stifter richtig handeln, mit oder ohne Vorbehalt. -/
theorem vor_entstehen_widerruf_frei (l : Lage) (he : l.entstanden = false)
    (hw : l.mehrereStifterEinerWeggefallen = false) (ha : l.ausuebungOk = true) :
    widerrufZulaessig l = true := by
  simp [widerrufZulaessig, he, hw, ha]

/-- Nicht-Leerheit und beide Ausgänge des Widerrufs: Eltern als natürliche Personen mit Vorbehalt:
    zulässig; ohne Vorbehalt: nicht; eine GmbH als Stifterin: nie; vor der Eintragung ohne
    Vorbehalt: zulässig; vor der Eintragung nach Wegfall eines von mehreren Stiftern: nicht. -/
theorem widerruf_beispiele :
    widerrufZulaessig ⟨true, true, false, false, false, true⟩ = true ∧
    widerrufZulaessig ⟨true, false, false, false, false, true⟩ = false ∧
    widerrufZulaessig ⟨true, true, true, false, false, true⟩ = false ∧
    widerrufZulaessig ⟨false, false, false, false, false, true⟩ = true ∧
    widerrufZulaessig ⟨false, false, false, true, false, true⟩ = false ∧
    widerrufZulaessig ⟨true, true, false, false, false, false⟩ = false := by
  decide

/-- Befund (OGH RS0125390): Stirbt einer von mehreren Stiftern, können die anderen die entstandene Stiftung nur
    widerrufen, wenn die Stiftungsurkunde das vorsieht. Vor dem Entstehen hilft auch die Urkunde nicht (§ 33 Abs 1). -/
theorem widerruf_nach_wegfall_eines_stifters :
    widerrufZulaessig ⟨true, true, false, true, false, true⟩ = false ∧
    widerrufZulaessig ⟨true, true, false, true, true, true⟩ = true ∧
    widerrufZulaessig ⟨false, true, false, true, true, true⟩ = false := by
  decide

/-- Befund (§ 4): Mindestvermögen. 69 999,99 Euro: es fehlt das Mindestvermögen; 70 000 Euro genügen;
    ohne Widmung fehlt die Widmung. -/
theorem mindestvermoegen_grenze :
    let e : Erklaerung := ⟨some 7000000, true, false, true, true, true, true, true⟩
    vollstaendig e = true ∧ fehlt { e with widmung := some 6999999 } = [.mindestvermoegen] ∧
    fehlt { e with widmung := none } = [.widmung] := by
  decide

/-- Nicht-Leerheit der Vollständigkeitsprüfung und Allgemeinheit: Eine Stiftung zugunsten der
    Allgemeinheit braucht keinen Begünstigten; sonst fehlt er. Ohne Beurkundung, Dauer und
    Stifterangaben meldet die Prüfung genau diese Mängel. -/
theorem erklaerung_beispiele :
    let e : Erklaerung := ⟨some 7000000, true, false, false, true, true, true, true⟩
    fehlt e = [.begunstigter] ∧ fehlt { e with zweckAllgemeinheit := true } = [] ∧
    fehlt { e with begunstigterOderStelle := true, stifterAngaben := false, dauer := false,
                   beurkundet := false } = [.stifter, .dauer, .beurkundung] ∧
    fehlt { e with zweck := false } = [.zweck, .begunstigter] ∧ fehlt { e with nameUndSitz := false } = [.begunstigter, .nameSitz] := by
  decide

/-- Befund (§ 3): Nur der Stifter hat Stifterrechte; Zustifter, Rechtsnachfolger und Begünstigte
    nicht. -/
theorem nur_stifter_hat_stifterrechte (r : Rolle) : hatStifterrechte r = true ↔ r = .stifter := by
  cases r <;> decide

/-- Befund (§ 3 Abs 1): Eine Privatstiftung von Todes wegen hat genau einen Stifter; unter
    Lebenden sind mehrere möglich; null Stifter nie. -/
theorem stifterzahl_von_todes_wegen :
    stifterzahlOk true 1 = true ∧ stifterzahlOk true 2 = false ∧ stifterzahlOk false 2 = true ∧
    stifterzahlOk false 0 = false := by
  decide

/-- Befund (§ 3 Abs 2): Zwei Eltern als Stifter: Einer allein kann nicht ausüben, beide gemeinsam
    schon; sieht die Urkunde Einzelausübung vor (Eingabe), genügt einer. -/
theorem gemeinsame_ausuebung :
    ausuebungOk 2 1 false = false ∧ ausuebungOk 2 2 false = true ∧ ausuebungOk 2 1 true = true ∧
    ausuebungOk 2 0 true = false := by
  decide

/-- Befund (§ 5): Die Bezeichnung in der Erklärung geht immer vor. Solange die Stelle noch entscheiden kann oder richtig entschieden
    hat, stellt nie der Vorstand fest. -/
theorem feststellung_vorrang (st : Stelle5) (v : Bool) :
    feststellung true st v = .inErklaerungBezeichnet ∧
    (st.vorstandAnDerReihe = .nein → feststellung false st v ≠ .durchVorstand) := by
  cases v <;> rcases st with _ | _ | _ | w <;> (try cases w) <;> decide

/-- Befund (§ 5 Satz 2, Erläuterungen): Bleibt die berufene Stelle untätig oder entscheidet sie ganz offensichtlich gegen den Zweck,
    stellt der Vorstand fest. Ob eine Entscheidung so krass ist, kann offen sein. -/
theorem feststellung_stelle_untaetig :
    feststellung false .bleibtUntaetig true = .durchVorstand ∧
    feststellung false .bleibtUntaetig false = .nochNichtFestgestellt ∧
    feststellung false (.hatFestgestellt .ja) true = .durchVorstand ∧
    feststellung false (.hatFestgestellt .ja) false = .nochNichtFestgestellt ∧
    feststellung false (.hatFestgestellt .nein) true = .durchBerufeneStelle ∧
    feststellung false (.hatFestgestellt .offen) true = .offen ∧
    feststellung false .nochNichtEntschieden true = .nochNichtFestgestellt ∧ Stelle5.nochNichtEntschieden.vorstandAnDerReihe = .nein ∧
    feststellung false .keineBerufen true = .durchVorstand := by
  decide

/-- Befund (RS0119643): Ein aufschiebend bedingt Berufener ist noch kein Begünstigter. -/
theorem aktuell_beguenstigt_beispiele :
    aktuellBegunstigt .inErklaerungBezeichnet false = .ja ∧
    aktuellBegunstigt .durchVorstand false = .ja ∧
    aktuellBegunstigt .inErklaerungBezeichnet true = .nein ∧
    aktuellBegunstigt .nochNichtFestgestellt false = .nein ∧
    aktuellBegunstigt .offen false = .offen ∧
    aktuellBegunstigt .offen true = .nein := by
  decide

/-- Befund (§ 15 Abs 2): Ist ein Mitglied Begünstigter oder dessen Angehöriger, ist der Vorstand nie in
    Ordnung, wie die übrigen Mitglieder auch beschaffen sind. -/
theorem begunstigter_nie_im_vorstand (m : Mitglied) (h : m.begunstigterOderAngehoeriger = true)
    (ms : List Mitglied) (hm : m ∈ ms) : vorstandOk ms = false := by
  have hx : m.ausgeschlossen = true := by simp [Mitglied.ausgeschlossen, h]
  simp only [vorstandOk, Bool.and_eq_false_iff]
  right
  rw [Bool.eq_false_iff]
  intro hall
  have := List.all_eq_true.mp hall m hm
  simp [hx] at this

/-- Nicht-Leerheit des Vorstands: Drei unabhängige Mitglieder, zwei davon in der EU oder im EWR: in
    Ordnung. Nur zwei Mitglieder, nur ein Mitglied aus der EU oder dem EWR, ein Begünstigter im Vorstand
    oder eine juristische Person: nicht. -/
theorem vorstand_beispiele :
    let frei : Mitglied := ⟨true, false, false⟩
    vorstandOk [frei, frei, ⟨false, false, false⟩] = true ∧
    vorstandOk [frei, frei] = false ∧
    vorstandOk [frei, ⟨false, false, false⟩, ⟨false, false, false⟩] = false ∧
    vorstandOk [frei, frei, ⟨true, true, false⟩] = false ∧
    vorstandOk [frei, frei, ⟨true, false, true⟩] = false := by
  decide

/-- Beispiele zu § 1 Abs 2: Ohne Verstoß `false`; jedes Verbot für sich ergibt `true`. -/
example : verstossGegenVerbote false false false = false ∧ verstossGegenVerbote true false false = true ∧
    verstossGegenVerbote false true false = true ∧ verstossGegenVerbote false false true = true := by
  decide

end AustrianLawLean.PSG.Privatstiftung
