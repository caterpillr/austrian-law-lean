import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Aktiengesellschaft: Veröffentlichung der Eintragung, Eröffnungsbilanz, Einpersonen-Gesellschaft (§§ 33, 35 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Aktiengesetz (Gesetzesnummer `10002070`): § 33 (`NOR40130131`) (ab 1. August 2011), § 35 (`NOR40109167`) (ab 1. August 2009). Die Vorfassungen (§ 33 `NOR40109165`, § 35 `NOR40052990`) sind gelesen; vor den genannten Tagen gibt jede Funktion keine Antwort.

Zitate:
* **§ 33 AktG:**
  * § 33 Abs 1 Satz 1: „In die Veröffentlichung der Eintragung, für die im übrigen die allgemeinen unternehmensrechtlichen Vorschriften gelten, sind auch aufzunehmen:“
  * § 33 Abs 1 Z 1: „die sonstigen in § 10 Abs. 4, § 17 Z 1 und Z 3 bis 6, § 18 zweiter Satz, §§ 19 und 20 vorgesehenen Festsetzungen;“
  * § 33 Abs 1 Z 2: „der Ausgabebetrag der Aktien;“
  * § 33 Abs 1 Z 3: „der Name und das Geburtsdatum der Gründer und die Angabe, ob sie die sämtlichen Aktien übernommen haben.“
  * § 33 Abs 2: „Zugleich ist zu veröffentlichen, daß die mit der Anmeldung eingereichten Schriftstücke, namentlich die Prüfungsberichte der Mitglieder des Vorstands und des Aufsichtsrats sowie der Gründungsprüfer, beim Gericht eingesehen werden können.“
  * § 33 Abs 3 Satz 1: „Liegt eine Gründung mit Sacheinlagen oder Sachübernahmen (§ 20) vor, so hat der Vorstand unverzüglich nach der Eintragung der Gesellschaft die Eröffnungsbilanz, für die im übrigen die allgemeinen unternehmensrechtlichen Vorschriften gelten, auf den Tag der Errichtung der Gesellschaft (§ 21) aufzustellen, nach ihrer Bestätigung durch die Prüfer (§ 25 Abs. 2 bis 5) dem Aufsichtsrat vorzulegen und innerhalb von drei Monaten nach der Eintragung der Gesellschaft gemäß § 18 zu veröffentlichen.“
  * § 33 Abs 3 Satz 2: „Die Veröffentlichung ist zum Firmenbuch einzureichen.“
  * § 33 Abs 3 Satz 3: „Wird ein Unternehmen (Betrieb) auf Grund einer auf einen höchstens neun Monate vor der Errichtung der Gesellschaft liegenden Stichtag aufgestellten Bilanz als Sacheinlage eingebracht, so kann die Eröffnungsbilanz auf diesen Stichtag aufgestellt werden.“
  * § 33 Abs 3 Satz 4: „Für die zu veröffentlichende Eröffungsbilanz gelten im übrigen die Vorschriften für den Jahresabschluß sinngemäß.“
* **§ 35 AktG:**
  * § 35 Abs 1: „Ist an der Feststellung der Satzung nur eine Person beteiligt, so sind mit der Anmeldung der Gesellschaft zur Eintragung in das Firmenbuch auch der Umstand, dass alle Aktien an der Aktiengesellschaft einem Aktionär gehören, sein Name sowie gegebenenfalls sein Geburtsdatum bzw. seine Firmenbuchnummer anzumelden.“
  * § 35 Abs 2 Satz 1: „Erwirbt nach Eintragung der Gesellschaft ein Aktionär alle Aktien, die nicht der Gesellschaft selbst gehören, so hat er diesen Umstand sowie die weiteren Angaben nach Abs. 1 dem Vorstand der Gesellschaft mitzuteilen.“
  * § 35 Abs 2 Satz 2: „Der Vorstand hat diese Angaben unverzüglich zur Eintragung im Firmenbuch anzumelden.“
  * § 35 Abs 3 Satz 1: „Erwirbt eine weitere Person Aktien an einer Gesellschaft, die als Einpersonen-Gesellschaft im Firmenbuch eingetragen ist, so haben der bisherige Alleinaktionär oder seine Rechtsnachfolger hievon den Vorstand zu unterrichten.“
  * § 35 Abs 3 Satz 2: „Der Vorstand hat die Löschung der Eintragung der Eigenschaft als Einpersonen-Gesellschaft unverzüglich beim Gericht anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: § 33 (0 Treffer), § 35 (2 Treffer, beide zum AktG 1965 und zur Zweigniederlassung, nicht zur Einpersonen-Gesellschaft; nicht zitiert). VwGH und VfGH: nicht abgefragt. Entscheidungstexte zu diesen Paragraphen: nicht gesondert durchsucht.

## Befunde

* **Eröffnungsbilanz nur bei Sachgründung (`eroeffnungsbilanz_nur_mit_sacheinlagen_ag33`):** Bei einer reinen Bargründung verlangt § 33 Abs 3 keine eigene Eröffnungsbilanz.
* **Stichtag (`stichtag_neun_monate_ag33`):** Die Eröffnungsbilanz steht auf den Tag der Errichtung. Nur wenn ein Unternehmen als Sacheinlage kommt, darf sie auf dessen Stichtag stehen, wenn dieser höchstens neun Monate vor der Errichtung liegt.
* **Ein Aktionär (`einpersonen_beide_richtungen_ag35`):** Gehören nach der Eintragung alle Aktien, die nicht die Gesellschaft selbst hält, einem Aktionär, meldet er es dem Vorstand. Kommt ein weiterer dazu, unterrichtet er den Vorstand und dieser lässt den Vermerk löschen.

**Annahmen:** (1) Der Vorstand erfüllt die Aufgaben selbst. (2) Ob der Vorstand unverzüglich gehandelt hat, ist eine Wertung. (3) Die Frist von drei Monaten läuft ab der Eintragung; ein freies Ende rückt nach Art 5 EuFrÜb (Voreinstellung des Zivilrechts).

## Nicht modelliert

* Der Inhalt der Eröffnungsbilanz (Vorschriften über den Jahresabschluss) und die Prüfung durch die Gründungsprüfer im Einzelnen (§ 25 Abs 2 bis 5).
* Was das Gericht sonst veröffentlicht (allgemeine unternehmensrechtliche Vorschriften).
* @nicht-modelliert p33/abs3/satz4: Verweis auf die Vorschriften für den Jahresabschluss.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 35 AktG | `eroeffnungsbilanz_nur_mit_sacheinlagen_ag33`, `stichtag_neun_monate_ag33`, `einpersonen_beide_richtungen_ag35`

namespace AustrianLawLean.AktG.Eintragungsfolgen33

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Erster Tag, für den § 33 in der gelesenen Fassung gerechnet wird. -/
def ab33 : Datum := ⟨2011, 8, 1⟩
/-- Erster Tag, für den § 35 in der gelesenen Fassung gerechnet wird. -/
def ab35 : Datum := ⟨2009, 8, 1⟩

/-- Ein Wert, den es nur ab dem Tag `ab` gibt. -/
private def gelesen {α : Type} (ab tag : Datum) (x : α) : Option α := if Datum.lt tag ab then none else some x

/-! ## Veröffentlichung der Eintragung (§ 33 Abs 1 und 2) -/

/-- Die Angaben, die zusätzlich zu den allgemeinen Angaben in die Veröffentlichung gehören. -/
inductive Angabe33 where
  /-- Die Festsetzungen nach § 10 Abs 4, § 17 Z 1 und Z 3 bis 6, § 18 zweiter Satz, §§ 19 und 20 (Abs 1 Z 1). -/
  | festsetzungen
  /-- Der Ausgabebetrag der Aktien (Z 2). -/
  | ausgabebetrag
  /-- Name und Geburtsdatum der Gründer und ob sie sämtliche Aktien übernommen haben (Z 3). -/
  | gruender
  /-- Der Hinweis, dass die eingereichten Schriftstücke beim Gericht eingesehen werden können (Abs 2). -/
  | einsichtsHinweis
  deriving DecidableEq, Repr

/-- Alle Angaben, die § 33 Abs 1 und 2 verlangen. -/
def pflichtangaben33 : List Angabe33 := [.festsetzungen, .ausgabebetrag, .gruender, .einsichtsHinweis]

/-- **§ 33 Abs 1 und 2:** Welche Pflichtangaben fehlen der Veröffentlichung der Eintragung?
    @key 10002070/p33/abs1/satz1
    @key 10002070/p33/abs1/z1
    @key 10002070/p33/abs1/z2
    @key 10002070/p33/abs1/z3
    @key 10002070/p33/abs2 -/
def fehlendeAngaben33 (tag : Datum) (vorhanden : List Angabe33) : Option (List Angabe33) :=
  gelesen ab33 tag (pflichtangaben33.filter (fun a => !vorhanden.contains a))

/-! ## Eröffnungsbilanz (§ 33 Abs 3) -/

/-- **§ 33 Abs 3 Satz 1:** Muss der Vorstand eine Eröffnungsbilanz aufstellen? Ja, wenn mit Sacheinlagen oder
    Sachübernahmen (§ 20) gegründet wurde, sonst verlangt die Bestimmung keine. -/
def eroeffnungsbilanzPflicht33 (tag : Datum) (sacheinlagenOderUebernahmen : Bool) : Option Ausgang :=
  gelesen ab33 tag (if sacheinlagenOderUebernahmen then .besteht else .nichtGeregelt)

/-- **§ 33 Abs 3 Satz 1 und 3:** Darf die Eröffnungsbilanz auf den Tag `stichtag` aufgestellt werden? Auf den Tag der
    Errichtung immer. Wird ein Unternehmen auf Grund einer Bilanz als Sacheinlage eingebracht, auch auf deren Stichtag
    `bilanzstichtag`, wenn er höchstens neun Monate vor der Errichtung liegt. Ein Stichtag nach der Errichtung: keine
    Antwort.
    @key 10002070/p33/abs3/satz1
    @key 10002070/p33/abs3/satz3 -/
def stichtagZulaessig33 (tag errichtung stichtag : Datum) (bilanzstichtag : Option Datum) : Option Ausgang :=
  if Datum.lt errichtung stichtag then none
  else gelesen ab33 tag
    (if stichtag = errichtung then .besteht
     else match bilanzstichtag with
       | none => .ausgeschlossen
       | some b =>
         if stichtag = b ∧ Datum.le errichtung (Datum.plusMonate b 9) then .besteht else .ausgeschlossen)

/-- Die Schritte nach der Aufstellung (§ 33 Abs 3 Satz 1 und 2). -/
inductive Schritt33 where
  | aufgestellt
  | vonPrueferBestaetigt
  | aufsichtsratVorgelegt
  | veroeffentlicht
  | zumFirmenbuchEingereicht
  deriving DecidableEq, Repr

/-- **§ 33 Abs 3 Satz 1 und 2:** Welche Schritte fehlen? Aufstellung, Bestätigung der Prüfer, Vorlage an den
    Aufsichtsrat, Veröffentlichung, Einreichung zum Firmenbuch. Ohne Sachgründung fehlt nichts.
    @key 10002070/p33/abs3/satz2 -/
def offeneSchritte33 (tag : Datum) (sacheinlagenOderUebernahmen : Bool) (erledigt : List Schritt33) :
    Option (List Schritt33) :=
  gelesen ab33 tag
    (if sacheinlagenOderUebernahmen then
      ([.aufgestellt, .vonPrueferBestaetigt, .aufsichtsratVorgelegt, .veroeffentlicht, .zumFirmenbuchEingereicht] :
        List Schritt33).filter (fun s => !erledigt.contains s)
     else [])

/-- **§ 33 Abs 3 Satz 1:** Ist die Eröffnungsbilanz rechtzeitig veröffentlicht (binnen drei Monaten nach der Eintragung)?
    Ein freies Fristende rückt nach der Regel des Zivilrechts. Eine Veröffentlichung vor der Eintragung: keine Antwort.
    * Ergänzt `offeneSchritte33` um die Zeit. -/
def bilanzRechtzeitig33 (k : Fristkalender) (tag eintragung veroeffentlicht : Datum) : Option Wertung :=
  if Datum.lt veroeffentlicht eintragung then none
  else gelesen ab33 tag ((Regel.zivilrecht.ende k (Datum.plusMonate eintragung 3).toTag).rechtzeitig veroeffentlicht.toTag)

/-! ## Einpersonen-Gesellschaft (§ 35) -/

/-- Die Angaben des § 35 Abs 1: dass alle Aktien einem gehören, sein Name, gegebenenfalls Geburtsdatum oder
    Firmenbuchnummer. -/
inductive Angabe35 where
  | alleinaktionaerUmstand
  | name
  | geburtsdatumOderFirmenbuchnummer
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1:** Was ist mit der Anmeldung der Gesellschaft anzumelden, wenn an der Feststellung der Satzung
    `beteiligte` Personen mitgewirkt haben? Bei genau einer die Angaben (Geburtsdatum oder Firmenbuchnummer, soweit es
    sie gibt); bei mehreren nichts nach Abs 1. Keine Person: keine Antwort.
    @key 10002070/p35/abs1 -/
def angabenBeiAnmeldung35 (tag : Datum) (beteiligte : Nat) (hatDatumOderNummer : Bool) : Option (List Angabe35) :=
  if beteiligte = 0 then none
  else gelesen ab35 tag
    (if beteiligte = 1 then
      .alleinaktionaerUmstand :: .name :: (if hatDatumOderNummer then [.geburtsdatumOderFirmenbuchnummer] else [])
     else [])

/-- **§ 35 Abs 2 Satz 1:** Muss ein Aktionär dem Vorstand mitteilen? Ja, wenn er nach der Eintragung der Gesellschaft
    alle Aktien erwirbt, die nicht der Gesellschaft selbst gehören. `aktien` ist die Zahl aller Aktien, `eigene` die der
    Gesellschaft, `seine` die des Aktionärs nach dem Erwerb. Mehr Aktien als es gibt: keine Antwort.
    @key 10002070/p35/abs2/satz1 -/
def mitteilungspflicht35 (tag : Datum) (eingetragen : Bool) (aktien eigene seine : Nat) : Option Ausgang :=
  if aktien < eigene + seine then none
  else gelesen ab35 tag
    (if eingetragen ∧ 0 < seine ∧ seine + eigene = aktien then .besteht else .nichtGeregelt)

/-- **§ 35 Abs 2 Satz 2:** Muss der Vorstand die Angaben zum Firmenbuch anmelden? Ja, wenn sie ihm mitgeteilt sind; das
    ‚unverzüglich‘ ist nicht gerechnet. Ohne Mitteilung sagt der Satz nichts.
    @key 10002070/p35/abs2/satz2 -/
def anmeldungDurchVorstand35 (tag : Datum) (angabenMitgeteilt : Bool) : Option Ausgang :=
  gelesen ab35 tag (if angabenMitgeteilt then .besteht else .nichtGeregelt)

/-- Unterrichtung des Vorstands. -/
def unterrichtungspflicht35 (tag : Datum) (alsEinpersonenEingetragen weiterePersonErwirbt : Bool) : Option Ausgang :=
  gelesen ab35 tag (if alsEinpersonenEingetragen ∧ weiterePersonErwirbt then .besteht else .nichtGeregelt)

/-- Die beiden Folgen, wenn zur eingetragenen Einpersonen-Gesellschaft eine weitere Person hinzukommt. -/
structure Folgen35 where
  /-- Der bisherige Alleinaktionär oder seine Rechtsnachfolger unterrichten den Vorstand. -/
  unterrichtung : Ausgang
  /-- Der Vorstand meldet die Löschung an. -/
  loeschungsanmeldung : Ausgang
  deriving DecidableEq

/-- **§ 35 Abs 3:** Erwirbt eine weitere Person Aktien an einer als Einpersonen-Gesellschaft eingetragenen Gesellschaft, so
    ist der Vorstand zu unterrichten und hat die Löschung des Vermerks anzumelden (die Unterrichtung ist ein Schritt,
    keine Voraussetzung der Anmeldepflicht). Sonst sagt Abs 3 nichts.
    @key 10002070/p35/abs3/satz1
    @key 10002070/p35/abs3/satz2 -/
def folgenWeitererErwerb35 (tag : Datum) (alsEinpersonenEingetragen weiterePersonErwirbt : Bool) : Option Folgen35 :=
  (unterrichtungspflicht35 tag alsEinpersonenEingetragen weiterePersonErwirbt).map
    (fun a => { unterrichtung := a, loeschungsanmeldung := a })

/-! ## Sätze -/

/-- Ohne Sacheinlagen und Sachübernahmen verlangt § 33 Abs 3 keine Eröffnungsbilanz; mit ihnen schon, und dann fehlen
    ohne einen erledigten Schritt alle fünf. -/
theorem eroeffnungsbilanz_nur_mit_sacheinlagen_ag33 :
    eroeffnungsbilanzPflicht33 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    eroeffnungsbilanzPflicht33 ⟨2026, 3, 1⟩ true = some .besteht ∧
    offeneSchritte33 ⟨2026, 3, 1⟩ false [] = some [] ∧
    offeneSchritte33 ⟨2026, 3, 1⟩ true [] =
      some [.aufgestellt, .vonPrueferBestaetigt, .aufsichtsratVorgelegt, .veroeffentlicht, .zumFirmenbuchEingereicht] ∧
    offeneSchritte33 ⟨2026, 3, 1⟩ true [.aufgestellt, .vonPrueferBestaetigt, .aufsichtsratVorgelegt] =
      some [.veroeffentlicht, .zumFirmenbuchEingereicht] := by
  decide

/-- Genau neun Monate vor der Errichtung (15. Jänner 2026 bei Errichtung am 15. Oktober 2026) genügen, ein Tag mehr
    nicht; ohne eingebrachtes Unternehmen nur der Errichtungstag; ein späterer Stichtag wird nicht beurteilt. -/
theorem stichtag_neun_monate_ag33 :
    stichtagZulaessig33 ⟨2026, 11, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 1, 15⟩ (some ⟨2026, 1, 15⟩) = some .besteht ∧
    stichtagZulaessig33 ⟨2026, 11, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 1, 14⟩ (some ⟨2026, 1, 14⟩) = some .ausgeschlossen ∧
    stichtagZulaessig33 ⟨2026, 11, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 2, 1⟩ (some ⟨2026, 1, 15⟩) = some .ausgeschlossen ∧
    stichtagZulaessig33 ⟨2026, 11, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 10, 15⟩ none = some .besteht ∧
    stichtagZulaessig33 ⟨2026, 11, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 9, 30⟩ none = some .ausgeschlossen ∧
    stichtagZulaessig33 ⟨2026, 11, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 10, 16⟩ none = none ∧
    stichtagZulaessig33 ⟨2011, 7, 31⟩ ⟨2011, 1, 1⟩ ⟨2011, 1, 1⟩ none = none ∧
    stichtagZulaessig33 ⟨2011, 8, 1⟩ ⟨2011, 1, 1⟩ ⟨2011, 1, 1⟩ none = some .besteht := by
  decide

/-- Die Veröffentlichung binnen drei Monaten: Eintragung am 2. März 2026, Ende am 2. Juni 2026 (Dienstag). Fällt das Ende
    auf einen Samstag (Eintragung am 6. März, Ende am 6. Juni), gilt nach der Regel des Zivilrechts der Montag. -/
theorem bilanzfrist_beispiele_ag33 :
    bilanzRechtzeitig33 (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2026, 6, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    bilanzRechtzeitig33 (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2026, 6, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    bilanzRechtzeitig33 (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2026, 6, 1⟩ ⟨2026, 3, 6⟩ ⟨2026, 6, 8⟩ = some .ja ∧
    bilanzRechtzeitig33 (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2026, 6, 1⟩ ⟨2026, 3, 6⟩ ⟨2026, 6, 9⟩ = some .nein ∧
    bilanzRechtzeitig33 (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2026, 6, 1⟩ ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ = none := by
  decide +kernel

/-- Eine Veröffentlichung, der alle Angaben fehlen, der keine fehlt, und der nur der Hinweis auf die Einsicht fehlt. -/
theorem angaben_veroeffentlichung_ag33 :
    fehlendeAngaben33 ⟨2026, 3, 1⟩ [] = some [.festsetzungen, .ausgabebetrag, .gruender, .einsichtsHinweis] ∧
    fehlendeAngaben33 ⟨2026, 3, 1⟩ pflichtangaben33 = some [] ∧
    fehlendeAngaben33 ⟨2026, 3, 1⟩ [.festsetzungen, .ausgabebetrag, .gruender] = some [.einsichtsHinweis] ∧
    fehlendeAngaben33 ⟨2011, 7, 31⟩ [] = none := by
  decide

/-- Wer nach der Eintragung alle Aktien bis auf die der Gesellschaft hält, teilt mit; eine Aktie bei einem anderen
    genügt, damit er nicht muss; vor der Eintragung regelt Abs 2 nichts. Kommt ein weiterer Aktionär hinzu, wird
    unterrichtet und gelöscht. -/
theorem einpersonen_beide_richtungen_ag35 :
    mitteilungspflicht35 ⟨2026, 1, 1⟩ true 100 10 90 = some .besteht ∧
    mitteilungspflicht35 ⟨2026, 1, 1⟩ true 100 10 89 = some .nichtGeregelt ∧
    mitteilungspflicht35 ⟨2026, 1, 1⟩ true 100 100 0 = some .nichtGeregelt ∧
    mitteilungspflicht35 ⟨2026, 1, 1⟩ false 100 0 100 = some .nichtGeregelt ∧
    mitteilungspflicht35 ⟨2026, 1, 1⟩ true 100 11 90 = none ∧
    mitteilungspflicht35 ⟨2009, 7, 31⟩ true 100 0 100 = none ∧
    folgenWeitererErwerb35 ⟨2026, 1, 1⟩ true true = some { unterrichtung := .besteht, loeschungsanmeldung := .besteht } ∧
    folgenWeitererErwerb35 ⟨2026, 1, 1⟩ false true =
      some { unterrichtung := .nichtGeregelt, loeschungsanmeldung := .nichtGeregelt } ∧
    folgenWeitererErwerb35 ⟨2026, 1, 1⟩ true false =
      some { unterrichtung := .nichtGeregelt, loeschungsanmeldung := .nichtGeregelt } ∧
    folgenWeitererErwerb35 ⟨2009, 7, 31⟩ true true = none := by
  decide

/-- Bei einer Alleingründung werden Umstand und Name angemeldet, Geburtsdatum oder Nummer nur, wenn es sie gibt; bei zwei
    Gründern nichts nach Abs 1. Die Anmeldung durch den Vorstand folgt der Mitteilung. -/
theorem anmeldung_alleingesellschafter_ag35 :
    angabenBeiAnmeldung35 ⟨2026, 1, 1⟩ 1 true =
      some [.alleinaktionaerUmstand, .name, .geburtsdatumOderFirmenbuchnummer] ∧
    angabenBeiAnmeldung35 ⟨2026, 1, 1⟩ 1 false = some [.alleinaktionaerUmstand, .name] ∧
    angabenBeiAnmeldung35 ⟨2026, 1, 1⟩ 2 true = some [] ∧
    angabenBeiAnmeldung35 ⟨2026, 1, 1⟩ 0 true = none ∧
    anmeldungDurchVorstand35 ⟨2026, 1, 1⟩ true = some .besteht ∧
    anmeldungDurchVorstand35 ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    anmeldungDurchVorstand35 ⟨2009, 7, 31⟩ true = none := by
  decide

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht am Vortag. -/
theorem geltungstage_ag33 :
    (eroeffnungsbilanzPflicht33 ⟨2011, 8, 1⟩ true).isSome = true ∧
    eroeffnungsbilanzPflicht33 ⟨2011, 7, 31⟩ true = none ∧
    (offeneSchritte33 ⟨2011, 8, 1⟩ true []).isSome = true ∧
    offeneSchritte33 ⟨2011, 7, 31⟩ true [] = none ∧
    (bilanzRechtzeitig33 AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2011, 8, 1⟩ ⟨2011, 3, 1⟩ ⟨2011, 3, 1⟩).isSome = true ∧
    bilanzRechtzeitig33 AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2011, 7, 31⟩ ⟨2011, 3, 1⟩ ⟨2011, 3, 1⟩ = none ∧
    (angabenBeiAnmeldung35 ⟨2009, 8, 1⟩ 1 true).isSome = true ∧
    angabenBeiAnmeldung35 ⟨2009, 7, 31⟩ 1 true = none ∧
    (mitteilungspflicht35 ⟨2009, 8, 1⟩ true 100 99 1).isSome = true ∧
    mitteilungspflicht35 ⟨2009, 7, 31⟩ true 100 99 1 = none ∧
    (anmeldungDurchVorstand35 ⟨2009, 8, 1⟩ true).isSome = true ∧
    anmeldungDurchVorstand35 ⟨2009, 7, 31⟩ true = none ∧
    (unterrichtungspflicht35 ⟨2009, 8, 1⟩ true true).isSome = true ∧
    unterrichtungspflicht35 ⟨2009, 7, 31⟩ true true = none := by
  decide +kernel

/-- Schon eine einzige eigene Aktie des Alleinaktionärs genügt; veröffentlicht am Tag der Eintragung ist rechtzeitig. -/
theorem grenzfaelle_ag35 :
    mitteilungspflicht35 ⟨2026, 1, 1⟩ true 100 99 1 = some .besteht ∧
    bilanzRechtzeitig33 AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 6, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.AktG.Eintragungsfolgen33
