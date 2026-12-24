import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.IO.Anfechtungsgruende

/-!
# Anfechtung wegen Kenntnis der Zahlungsunfähigkeit (§§ 31, 33, 35, 36, 36a, 36b IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 31 (`NOR40236903`), § 33 (`NOR40236905`), § 35 (`NOR40236907`), § 36 (`NOR40236908`), § 36a (`NOR40237001`), § 36b (`NOR40237002`).

* **§ 31 Abs 1:** Anfechtbar sind „nach Eintritt der Zahlungsunfähigkeit oder nach dem Antrage auf Eröffnung“ vorgenommene Handlungen: Zahlung oder Sicherheit für einen Gläubiger und Geschäfte, die für die Gläubiger „unmittelbar nachteilig“ sind, wenn dem anderen die Zahlungsunfähigkeit oder der Antrag „bekannt war oder bekannt sein musste“ (Z 2); sonst nachteilige Rechtsgeschäfte nur, wenn dazu „der Eintritt eines Nachteils für die Insolvenzmasse objektiv vorhersehbar war“ (Z 3), „insbesondere dann“, „wenn ein Sanierungskonzept offensichtlich untauglich war“. Nahe Angehörige müssen ihre Unkenntnis beweisen (Z 1). **Abs 2:** nicht, wenn das „früher als sechs Monate vor der Eröffnung“ geschah.
* **§ 33:** „Wechselzahlungen des Schuldners“ kann der Verwalter nicht zurückfordern, wenn der Empfänger sie annehmen musste, um seine Rechte gegen andere aus dem Wechsel nicht zu verlieren; er kann sich aber an den „letzten Rückgriffsverpflichteten“ halten. „Scheckzahlungen“ ebenso.
* **§ 35:** Ein Exekutionstitel oder eine Exekution hindert die Anfechtung nicht; wird die Handlung für unwirksam erklärt, „so erlischt den Insolvenzgläubigern gegenüber auch die Wirksamkeit des Exekutionstitels“.
* **§ 36:** Auch „Unterlassungen des Schuldners“ sind Rechtshandlungen, „durch die er ein Recht verliert oder durch die gegen ihn vermögensrechtliche Ansprüche begründet, erhalten oder gesichert werden“, auch „die Unterlassung der Antretung einer Erbschaft“.
* **§§ 36a und 36b:** Geld für ein Restrukturierungsverfahren und Zahlungen darin sind geschützt, wenn das Gericht sie genehmigt oder den Plan bestätigt hat und „dem Anfechtungsgegner die Zahlungsunfähigkeit nicht bekannt war“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 31 10/221, § 33 0/6, § 35 0/5, § 36 0/6, §§ 36a und 36b keine; VwGH: § 31 0/16; VfGH: § 31 2/0; je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0126559** (zu § 66 KO, zuletzt 2026): Zahlungsunfähig ist, wer »mehr als 5 % aller fälligen Schulden nicht begleichen kann«.
* **OGH RS0126561** (zur KO): Eine bloße Zahlungsstockung dauert in der Regel höchstens drei Monate.
* **OGH RS0064788** (zur KO, zuletzt 2026): Auch »die verschuldete Unkenntnis der Überschuldung« reicht; dazu § 67 Abs 2.
* **OGH RS0064726** (zur KO, zuletzt 2022): »"Zug-um-Zug-Geschäfte" sind nicht nach § 31 Abs 1 Z 2 KO anfechtbar«.
* **OGH RS0111466** (zur KO): Zug-um-Zug-Geschäfte sind auch nicht als Zahlung an nahe Angehörige (§ 31 Abs 1 Z 1) anfechtbar.
* **OGH RS0111461** und **RS0117945** (zur KO, 17 Ob 5/24w zur IO): Bei einem laufenden Kontokredit geht die Anfechtung nur bis zu dem Betrag, um den der Schuldenstand bei der Eröffnung unter dem Höchststand in der kritischen Zeit liegt.
* **OGH RS0112654** (zur KO, zuletzt 2022): Eine Zahlung auf Grund eines gepfändeten Anspruchs kann nach § 31 Abs 1 Z 2 anfechtbar sein, auch wenn § 30 Abs 1 Z 1 ausscheidet.
* **VfGH G 257/2023** (zu § 31 Abs 1 Z 2 IO): Antrag auf Aufhebung abgelehnt; die Regelung überschreitet den »rechtspolitischen Gestaltungsspielraum nicht«.
* **OGH RS0113858** (zur KO, 4 Ob 123/00t): § 33 Abs 2 soll verhindern, dass jemand »in Kenntnis der Krise das Risiko der Insolvenz des Wechselschuldners auf einen anderen ablädt«.
* **OGH RS0113857** (zur KO, 4 Ob 123/00t): Es zählt die Kenntnis beim Weitergeben des Wechsels.
* **OGH RS0050276** (zur KO): Der Verwalter hat die Wahl, ob er den Anspruch, »den Erwerb des Exekutionstitels« oder die Exekutionshandlung anficht.
* **OGH RS0083044** (zur KO, 1995): Dass der Schuldner keinen Insolvenzantrag stellt, »kann unter die Bestimmung des § 36 KO« nicht fallen.
* **OGH RS0113244** (zur KO, 2000) sagt dagegen: »Ein weiterer möglicher Anfechtungstatbestand könnte in einer unterlassenen Antragstellung auf Konkurseröffnung liegen«.
* **OGH RS0050284** (zur KO): »Eine Unterlassung wird so lange begangen, als man die unterlassene Handlung vornehmen könnte.«

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 31: Für die Vorhersehbarkeit ist der ‚Zeitpunkt des Geschäftsabschlusses maßgebend‘. Es soll verhindert werden, ‚dass ein ex ante tauglich erscheinendes Sanierungskonzept später ex post anders beurteilt wird‘. Die Untauglichkeit ‚muss auf der Hand liegen‘.

## Befunde

* **Eine ganz normale Zahlung kann zurückgefordert werden** (`io_krisenzahlung_faelle`), wenn der Empfänger wusste oder wissen musste, dass der Schuldner zahlungsunfähig ist. Barkäufe Zug um Zug sind davon nicht erfasst.
* **Schutz bei Restrukturierungen nur mit Gericht** (`io_restrukturierung_schutz`): Es schadet nur tatsächliche Kenntnis der Zahlungsunfähigkeit, nicht schon Fahrlässigkeit.

## Auslegung

* **„nach“ der Zahlungsunfähigkeit oder dem Antrag:** Am selben Tag ist die Reihenfolge offen.
* **Zahlung oder Sicherheit bei nahen Angehörigen und nachteilige Geschäfte:** Ist offen, ob jemand naher Angehöriger ist, zählt nur ein Ergebnis, das in beiden Fällen gleich ist.
* **Vierzehn Tage vor dem Antrag** (§ 36b Abs 1 zweiter Halbsatz): Ob auch dafür eine Genehmigung nötig ist, sagt der Text nicht klar. Mit Genehmigung geschützt, ohne `offen`.
* **Unterlassener Insolvenzantrag:** Der Wortlaut des § 36 und RS0113244 sprechen dafür, RS0083044 dagegen; `EO.Rechtshandlung438` stellt beide Sichten zur Wahl.

## Zeitlicher Bereich

* § 31 Abs 1 Z 3 gilt für Verfahren ab 1. Juli 2010 (§ 273). §§ 36a und 36b gibt es seit 17. Juli 2021.

## Nicht modelliert

* Wann jemand zahlungsunfähig oder überschuldet ist: `IO.Insolvenzgruende`. Wann der Empfänger das erkennen musste, ist Eingabe.
* § 18 der Restrukturierungsordnung (was das Gericht genehmigt); die Restrukturierungsordnung ist ein eigenes Gesetz.
* Wechselrecht (Protest, Rückgriff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 33, 35, 36, 36a, 36b IO (Anfechtung bei Kenntnis der Zahlungsunfähigkeit, Wechsel, Exekution, Unterlassung, Restrukturierung), OGH RS0126559, RS0064726, RS0083044 | `io_krise_sechs_monate`, `io_krisenzahlung_faelle`, `io_vorhersehbar_faelle`, `io_kontokredit_betrag`, `io_wechselzahlung_faelle`, `io_exekution_hindert_nicht`, `io_unterlassung_faelle`, `io_restrukturierung_schutz`, `io_restrukturierung_zahlungen`

namespace AustrianLawLean.IO.AnfechtungKrise

open AustrianLawLean.EO.Rechtshandlung438 (Kenntnis439 Rechtshandlung438 rechtshandlung438)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.IO.Anfechtungsgruende (Eintritt einesVon inLetztenMonaten)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)

/-! ## Kenntnis der Zahlungsunfähigkeit (§ 31) -/

/-- § 31 Abs 1 Satz 1 und Abs 2: Liegt die Handlung nach der Zahlungsunfähigkeit oder dem Antrag und in den letzten sechs Monaten vor der Eröffnung? Am selben Tag wie Zahlungsunfähigkeit oder Antrag `offen`.
    * @key p31/abs1/satz1
    * @key p31/abs2 -/
def nachKriseneintritt (bekanntmachung handlung : Datum) (zahlungsunfaehig : Eintritt) (antrag : Option Datum) : Wertung :=
  (einesVon zahlungsunfaehig antrag fun d => if Datum.lt d handlung then .ja else if d = handlung then .offen else .nein).und (inLetztenMonaten bekanntmachung handlung 6)

/-- Zahlungsunfähig am 1. April 2026, Antrag am 20. Oktober, Eröffnung am 12. November: Es zählen Handlungen ab 13. Mai; der 12. Mai ist offen. -/
theorem io_krise_sechs_monate :
    let k := nachKriseneintritt ⟨2026, 11, 12⟩
    k ⟨2026, 5, 13⟩ (.am ⟨2026, 4, 1⟩) (some ⟨2026, 10, 20⟩) = .ja ∧ k ⟨2026, 5, 12⟩ (.am ⟨2026, 4, 1⟩) (some ⟨2026, 10, 20⟩) = .offen ∧ k ⟨2026, 5, 11⟩ (.am ⟨2026, 4, 1⟩) (some ⟨2026, 10, 20⟩) = .nein ∧
    k ⟨2026, 8, 1⟩ (.am ⟨2026, 8, 1⟩) none = .offen ∧ k ⟨2026, 8, 1⟩ (.am ⟨2026, 8, 2⟩) none = .nein ∧ k ⟨2026, 10, 21⟩ .nicht (some ⟨2026, 10, 20⟩) = .ja ∧ k ⟨2026, 8, 1⟩ .offen (some ⟨2026, 10, 20⟩) = .offen := by
  decide

/-- Was geschehen ist. -/
inductive Vorgang where
  /-- Ein Insolvenzgläubiger bekam eine Zahlung oder Sicherheit; nicht Leistung Zug um Zug (RS0064726, RS0111466). -/
  | deckung
  /-- Der Schuldner schloss ein Geschäft, das für die Gläubiger unmittelbar nachteilig ist, etwa ein Verkauf unter Wert. -/
  | unmittelbarNachteilig
  /-- Ein Geschäft, das erst durch seine Folgen nachteilig ist, etwa ein Kredit, der die Eröffnung hinausschiebt. -/
  | mittelbarNachteilig
  /-- Nichts davon. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Z 1: Naher Angehöriger. Er muss beweisen, dass er von Zahlungsunfähigkeit und Antrag weder wusste noch wissen musste, bei einem mittelbar nachteiligen Geschäft auch, dass der Nachteil nicht vorhersehbar war.
    * @key p31/abs1/z1 -/
def krisenhandlungAngehoeriger (v : Vorgang) (kenntnis : Kenntnis439) (vorhersehbar : Wertung) : Bool :=
  match v with
  | .deckung | .unmittelbarNachteilig => !kenntnis.unkenntnisBewiesen
  | .mittelbarNachteilig => !(kenntnis.unkenntnisBewiesen && vorhersehbar = .nein)
  | .anderes => false

/-- § 31 Abs 1 Z 2 und 3: Andere Personen. Kenntnis oder Kennenmüssen muss feststehen, bei einem mittelbar nachteiligen Geschäft auch die Vorhersehbarkeit.
    * @key p31/abs1/z2
    * @key p31/abs1/z3/satz1 -/
def krisenhandlungAnderer (v : Vorgang) (kenntnis : Kenntnis439) (vorhersehbar : Wertung) : Wertung :=
  match v with
  | .deckung | .unmittelbarNachteilig => kenntnis.mussteW
  | .mittelbarNachteilig => kenntnis.mussteW.und vorhersehbar
  | .anderes => .nein

/-- § 31: Liegt ein Grund vor? `zeit` ist `nachKriseneintritt`, `kenntnis` betrifft Zahlungsunfähigkeit oder Antrag, in den Fällen des § 67 auch die Überschuldung. -/
def krisenhandlung (zeit angehoeriger : Wertung) (v : Vorgang) (kenntnis : Kenntnis439) (vorhersehbar : Wertung) : Wertung :=
  let a := ofBool (krisenhandlungAngehoeriger v kenntnis vorhersehbar)
  let b := krisenhandlungAnderer v kenntnis vorhersehbar
  zeit.und (match angehoeriger with | .ja => a | .nein => b | .offen => if a = b then a else .offen)

/-- Zahlung an einen Lieferanten, an die Schwester, Kredit einer Bank. -/
theorem io_krisenzahlung_faelle :
    let k := krisenhandlung .ja
    k .nein .deckung .mussteBekanntSein .nein = .ja ∧ k .nein .deckung .weder .nein = .nein ∧ k .nein .deckung .offen .nein = .offen ∧ k .ja .deckung .offen .nein = .ja ∧ k .ja .deckung .weder .ja = .nein ∧ krisenhandlung .nein .ja .deckung .bekannt .ja = .nein ∧
    k .nein .unmittelbarNachteilig .bekannt .nein = .ja ∧ k .ja .unmittelbarNachteilig .weder .ja = .nein ∧
    k .nein .mittelbarNachteilig .bekannt .nein = .nein ∧ k .nein .mittelbarNachteilig .bekannt .ja = .ja ∧ k .nein .mittelbarNachteilig .weder .ja = .nein ∧ k .ja .mittelbarNachteilig .weder .ja = .ja ∧ k .ja .mittelbarNachteilig .bekannt .nein = .ja ∧ k .ja .mittelbarNachteilig .weder .nein = .nein ∧
    k .ja .anderes .bekannt .ja = .nein ∧ k .nein .anderes .bekannt .ja = .nein ∧ k .offen .deckung .bekannt .nein = .ja ∧ k .offen .deckung .offen .nein = .offen := by
  decide

/-- § 31 Abs 1 Z 3 Satz 2: War der Nachteil bei Abschluss objektiv vorhersehbar? „Insbesondere“, wenn das Sanierungskonzept offensichtlich untauglich war; sonst nach den Umständen.
    * @key p31/abs1/z3/satz2 -/
def nachteilVorhersehbar (konzeptOffensichtlichUntauglich sonstVorhersehbar : Wertung) : Wertung := konzeptOffensichtlichUntauglich.oder sonstVorhersehbar

/-- Ein taugliches Konzept allein beantwortet die Frage nicht. -/
theorem io_vorhersehbar_faelle : nachteilVorhersehbar .ja .offen = .ja ∧ nachteilVorhersehbar .nein .offen = .offen ∧ nachteilVorhersehbar .nein .ja = .ja ∧ nachteilVorhersehbar .nein .nein = .nein := by
  decide

/-- RS0111461, RS0117945: Bis zu welchem Betrag Rückzahlungen auf einen laufenden Kontokredit anfechtbar sind: Höchststand der Schuld in der kritischen Zeit weniger Stand bei der Eröffnung, in Cent. -/
def kontokreditAnfechtbar (hoechststand standBeiEroeffnung : Nat) : Nat := hoechststand - standBeiEroeffnung

/-- Höchststand 80.000 Euro, bei der Eröffnung 65.000 Euro. -/
theorem io_kontokredit_betrag : kontokreditAnfechtbar 8000000 6500000 = 1500000 ∧ kontokreditAnfechtbar 6500000 6500000 = 0 := by
  decide

/-! ## Wechsel und Scheck (§ 33) -/

/-- Auf welchen Grund die Rückforderung einer Wechsel- oder Scheckzahlung gestützt wird. -/
inductive Grund where
  /-- § 30 Abs 1 Z 1: Zahlung, die der Gläubiger nicht zu beanspruchen hatte. -/
  | inkongruent
  /-- § 30 Abs 1 Z 2 oder 3: Begünstigungsabsicht. -/
  | beguenstigungsabsicht
  /-- § 31 Abs 1: Kenntnis der Zahlungsunfähigkeit. -/
  | zahlungsunfaehigkeit
  /-- §§ 28 oder 29. -/
  | benachteiligungOderSchenkung
  deriving DecidableEq, Repr

/-- § 33 Abs 1 und 3: Ist die Rückforderung gesperrt? Nur, wenn der Empfänger sonst seinen Anspruch gegen andere Wechselschuldner verloren hätte, und nur für die genannten Gründe.
    * @key p33/abs1
    * @key p33/abs3 -/
def wechselzahlungGesperrt (annahmepflicht : Wertung) : Grund → Ausgang
  | .beguenstigungsabsicht | .zahlungsunfaehigkeit => ausschlussWenn annahmepflicht
  | _ => .nichtGeregelt

/-- § 33 Abs 2: Kann der Verwalter die Wechselsumme vom letzten Rückgriffsverpflichteten verlangen, oder vom Dritten, für dessen Rechnung dieser den Wechsel begeben hat? Es zählt die Kenntnis beim Weitergeben (RS0113857). `gesperrt`: Die Rückforderung vom Empfänger scheitert an Abs 1.
    * @key p33/abs2
    * @key p33/abs3 -/
def ersatzVomRueckgriffsverpflichteten (gesperrt : Bool) (kenntnisBeiBegebung : Kenntnis439) : Ausgang :=
  if gesperrt then folgeWenn kenntnisBeiBegebung.mussteW else .nichtGeregelt

/-- Die Bank musste die Zahlung annehmen; der Aussteller wusste bei der Weitergabe von der Krise. -/
theorem io_wechselzahlung_faelle :
    wechselzahlungGesperrt .ja .zahlungsunfaehigkeit = .ausgeschlossen ∧ wechselzahlungGesperrt .ja .beguenstigungsabsicht = .ausgeschlossen ∧ wechselzahlungGesperrt .nein .zahlungsunfaehigkeit = .nichtGeregelt ∧ wechselzahlungGesperrt .ja .inkongruent = .nichtGeregelt ∧ wechselzahlungGesperrt .ja .benachteiligungOderSchenkung = .nichtGeregelt ∧
    ersatzVomRueckgriffsverpflichteten true .mussteBekanntSein = .besteht ∧ ersatzVomRueckgriffsverpflichteten true .weder = .nichtGeregelt ∧ ersatzVomRueckgriffsverpflichteten false .bekannt = .nichtGeregelt := by
  decide

/-! ## Exekution und Unterlassung (§§ 35, 36) -/

/-- § 35 Satz 1: Bleibt die Anfechtung möglich, wenn der Gläubiger schon einen Exekutionstitel hat oder die Zahlung durch Exekution bekam? Sie bleibt, was sie sonst wäre.
    * @key p35/t1/satz1 -/
def trotzExekution (sonst : Ausgang) (_titelOderExekution : Bool) : Ausgang := sonst

/-- § 35 Satz 2: Gilt der Exekutionstitel gegenüber den Insolvenzgläubigern noch? Gegenüber anderen sagt die Bestimmung nichts.
    * @key p35/t1/satz2 -/
def titelWirksam (handlungFuerUnwirksamErklaert gegenueberInsolvenzglaeubigern : Bool) : Ausgang :=
  if handlungFuerUnwirksamErklaert && gegenueberInsolvenzglaeubigern then .ausgeschlossen else .nichtGeregelt

/-- Ein gepfändetes Konto schützt nicht vor der Anfechtung. -/
theorem io_exekution_hindert_nicht :
    trotzExekution .besteht true = .besteht ∧ trotzExekution .nichtGeregelt true = .nichtGeregelt ∧ titelWirksam true true = .ausgeschlossen ∧ titelWirksam true false = .nichtGeregelt ∧ titelWirksam false true = .nichtGeregelt := by
  decide

/-- § 36: Ist das eine Rechtshandlung? Rechnet mit `EO.Rechtshandlung438`, das § 36 schon für die Anfechtung außerhalb der Insolvenz abbildet. Zum unterlassenen Insolvenzantrag nach Wortlaut oder RS0083044.
    * @key p36/t1/satz1
    * @key p36/t1/satz2 -/
def istRechtshandlung (s : Sicht5b) (h : Rechtshandlung438) : Ausgang := rechtshandlung438 s h

/-- § 36 mit RS0050284: Tag, auf den es bei den Fristen ankommt: der letzte, an dem die Handlung noch möglich war, höchstens der Tag der Bekanntmachung. -/
def tagDerUnterlassung (bekanntmachung : Datum) (letzteMoeglichkeit : Datum) : Datum := if Datum.le letzteMoeglichkeit bekanntmachung then letzteMoeglichkeit else bekanntmachung

/-- Kein Einspruch gegen einen Zahlungsbefehl, Erbschaft nicht angetreten, kein Insolvenzantrag. -/
theorem io_unterlassung_faelle :
    istRechtshandlung .wortlaut (.unterlassung .nein .ja) = .besteht ∧ istRechtshandlung .wortlaut (.unterlassung .ja .nein) = .besteht ∧ istRechtshandlung .wortlaut (.unterlassung .nein .nein) = .nichtGeregelt ∧ istRechtshandlung .wortlaut .erbschaftNichtAngetreten = .besteht ∧
    istRechtshandlung .wortlaut (.antragAufInsolvenzUnterlassen .ja) = .besteht ∧ istRechtshandlung .rechtsprechung (.antragAufInsolvenzUnterlassen .ja) = .ausgeschlossen ∧
    tagDerUnterlassung ⟨2026, 11, 12⟩ ⟨2026, 9, 1⟩ = ⟨2026, 9, 1⟩ ∧ tagDerUnterlassung ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ = ⟨2026, 11, 12⟩ := by
  decide

/-! ## Restrukturierung (§§ 36a, 36b) -/

/-- Geld, das für eine Restrukturierung gegeben wurde. -/
inductive Finanzierung where
  /-- Neue Finanzierung zur Umsetzung des Restrukturierungsplans; ob sie im Plan enthalten ist und das Gericht ihn bestätigt hat (Abs 2 und 3). -/
  | neu (imBestaetigtenPlan : Bool)
  /-- Zwischenfinanzierung; ob das Gericht sie genehmigt hat (Abs 2). -/
  | zwischen (genehmigt : Bool)
  /-- Anderes Geld. -/
  | andere
  deriving DecidableEq, Repr

/-- § 36a: Ist sie vor der Anfechtung nach § 31 Abs 1 Z 3 geschützt? Nur vor dieser. `bekannt`: Der Geldgeber wusste von der Zahlungsunfähigkeit; dass er davon wissen musste, schadet nicht.
    * @key p36a/abs1
    * @key p36a/abs2
    * @key p36a/abs3 -/
def finanzierungGeschuetzt (bekannt : Wertung) : Finanzierung → Ausgang
  | .neu true | .zwischen true => folgeWenn bekannt.nicht
  | _ => .nichtGeregelt

/-- Mit und ohne Gericht, mit und ohne Kenntnis. -/
theorem io_restrukturierung_schutz :
    finanzierungGeschuetzt .nein (.neu true) = .besteht ∧ finanzierungGeschuetzt .nein (.zwischen true) = .besteht ∧ finanzierungGeschuetzt .ja (.neu true) = .nichtGeregelt ∧ finanzierungGeschuetzt .offen (.zwischen true) = .offen ∧ finanzierungGeschuetzt .nein (.neu false) = .nichtGeregelt ∧ finanzierungGeschuetzt .nein (.zwischen false) = .nichtGeregelt ∧ finanzierungGeschuetzt .nein .andere = .nichtGeregelt := by
  decide

/-- Wann und wie eine Zahlung nach § 18 Abs 3 der Restrukturierungsordnung geleistet wurde. -/
inductive Zahlungslage where
  /-- Während des Restrukturierungsverfahrens; ob das Gericht sie genehmigt hat (Abs 1). -/
  | imVerfahren (genehmigt : Bool)
  /-- Vor dem Antrag auf Einleitung: Tag des Antrags, ob es Kosten des Plans oder der Beratung sind (Z 1 oder 2) und ob das Gericht sie genehmigt hat (Abs 1 zweiter Halbsatz). -/
  | vorAntrag (antrag : Datum) (planOderBeratung genehmigt : Bool)
  /-- Nach Bestätigung des Plans: Tag der Rechtskraft; ob sie angemessen und unmittelbar notwendig ist und dem Plan entspricht (Abs 2). -/
  | nachBestaetigung (rechtskraft : Datum) (angemessenUndNotwendig nachPlan : Wertung)
  deriving DecidableEq, Repr

/-- § 36b: Ist die Zahlung vor jeder Anfechtung nach § 31 geschützt?
    * @key p36b/abs1
    * @key p36b/abs2 -/
def zahlungGeschuetzt (bekannt : Wertung) (tag : Datum) : Zahlungslage → Ausgang
  | .imVerfahren g => if g then folgeWenn bekannt.nicht else .nichtGeregelt
  | .vorAntrag a z g =>
    if z && Datum.le tag a && decide (a.toTag ≤ tag.toTag + 14) then folgeWenn (bekannt.nicht.und (if g then .ja else .offen)) else .nichtGeregelt
  | .nachBestaetigung r n p =>
    folgeWenn (bekannt.nicht.und ((ofBool (Datum.le r tag)).und ((inFrist argKalender (r.plusMonate 3) tag).und (n.und p))))

/-- Beratungshonorar 14 und 15 Tage vor dem Antrag vom 15. Mai 2026; Zahlung nach dem Plan bis drei Monate nach der Rechtskraft am 1. September. -/
theorem io_restrukturierung_zahlungen :
    let z := zahlungGeschuetzt .nein
    z ⟨2026, 6, 1⟩ (.imVerfahren true) = .besteht ∧ z ⟨2026, 6, 1⟩ (.imVerfahren false) = .nichtGeregelt ∧ zahlungGeschuetzt .ja ⟨2026, 6, 1⟩ (.imVerfahren true) = .nichtGeregelt ∧
    z ⟨2026, 5, 1⟩ (.vorAntrag ⟨2026, 5, 15⟩ true true) = .besteht ∧ z ⟨2026, 5, 15⟩ (.vorAntrag ⟨2026, 5, 15⟩ true true) = .besteht ∧ z ⟨2026, 9, 1⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .ja .ja) = .besteht ∧ z ⟨2026, 5, 1⟩ (.vorAntrag ⟨2026, 5, 15⟩ true false) = .offen ∧ z ⟨2026, 4, 30⟩ (.vorAntrag ⟨2026, 5, 15⟩ true true) = .nichtGeregelt ∧ z ⟨2026, 5, 1⟩ (.vorAntrag ⟨2026, 5, 15⟩ false true) = .nichtGeregelt ∧ z ⟨2026, 5, 16⟩ (.vorAntrag ⟨2026, 5, 15⟩ true true) = .nichtGeregelt ∧ zahlungGeschuetzt .ja ⟨2026, 5, 1⟩ (.vorAntrag ⟨2026, 5, 15⟩ true true) = .nichtGeregelt ∧
    z ⟨2026, 12, 1⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .ja .ja) = .besteht ∧ z ⟨2026, 12, 2⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .ja .ja) = .nichtGeregelt ∧ z ⟨2026, 8, 31⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .ja .ja) = .nichtGeregelt ∧ z ⟨2026, 10, 1⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .nein .ja) = .nichtGeregelt ∧ z ⟨2026, 10, 1⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .ja .nein) = .nichtGeregelt ∧ zahlungGeschuetzt .ja ⟨2026, 10, 1⟩ (.nachBestaetigung ⟨2026, 9, 1⟩ .ja .ja) = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.IO.AnfechtungKrise
