import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ArbVG.SeBeschluesse221

/-!
# Mitbestimmung kraft Gesetzes in der Europäischen Gesellschaft: Wann, in welcher Form, wie viele Sitze (§§ 244 bis 246 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 244 (`NOR40053897`), § 245 (`NOR40053898`), § 246 (`NOR40053899`).

Zitate:
* **§ 244 ArbVG:**
  * § 244 Abs 1 Satz 1: „Die Bestimmungen dieses Hauptstückes über die Mitbestimmung der Arbeitnehmer kommen zur Anwendung, wenn“
  * § 244 Abs 1 Z 1: „die zuständigen Organe der beteiligten Gesellschaften und das besondere Verhandlungsgremium dies vereinbaren oder“
  * § 244 Abs 1 Z 2: „innerhalb des gemäß § 226 für die Verhandlungen bestimmten Zeitraumes keine Vereinbarung gemäß den §§ 230 oder 231 zustande gekommen ist und das besondere Verhandlungsgremium keinen Beschluss gemäß § 227 Abs. 1 gefasst hat.“
  * § 244 Abs 2 Satz 1: „Die Bestimmungen dieses Hauptstückes über die Mitbestimmung der Arbeitnehmer kommen im Fall einer Europäischen Gesellschaft, die“
  * § 244 Abs 2 Z 1: „durch Umwandlung gegründet werden soll, nur dann zur Anwendung, wenn in der umzuwandelnden Gesellschaft Vorschriften über die Mitbestimmung bestanden haben;“
  * § 244 Abs 2 Z 2 Satz 1: „durch Verschmelzung gegründet werden soll, nur dann zur Anwendung, wenn“
  * § 244 Abs 2 Z 2 lit a: „in mindestens einer der beteiligten Gesellschaften Mitbestimmung besteht und sich auf mindestens 25% der Gesamtzahl der Arbeitnehmer aller beteiligten Gesellschaften erstreckt oder“
  * § 244 Abs 2 Z 2 lit b: „in mindestens einer der beteiligten Gesellschaften Mitbestimmung besteht und sich auf weniger als 25% der Gesamtzahl der Arbeitnehmer aller beteiligten Gesellschaften erstreckt, sofern das besondere Verhandlungsgremium einen entsprechenden Beschluss fasst;“
  * § 244 Abs 2 Z 3 Satz 1: „durch Errichtung einer Holdinggesellschaft oder einer Tochtergesellschaft gegründet werden soll, nur dann zur Anwendung, wenn“
  * § 244 Abs 2 Z 3 lit a: „in mindestens einer der beteiligten Gesellschaften Mitbestimmung besteht und sich auf mindestens 50% der Gesamtzahl der Arbeitnehmer aller beteiligten Gesellschaften erstreckt oder“
  * § 244 Abs 2 Z 3 lit b: „in mindestens einer der beteiligten Gesellschaften Mitbestimmung besteht und sich auf weniger als 50% der Gesamtzahl der Arbeitnehmer aller beteiligten Gesellschaften erstreckt, sofern das besondere Verhandlungsgremium einen entsprechenden Beschluss fasst.“
  * § 244 Abs 3: „Wenn in den beteiligten Gesellschaften mehr als eine Form der Mitbestimmung besteht, so hat das besondere Verhandlungsgremium zu beschließen, welche von ihnen in der Europäischen Gesellschaft eingeführt wird.“
  * § 244 Abs 4: „Das besondere Verhandlungsgremium hat das jeweils zuständige Organ der beteiligten Gesellschaften über die von ihm gemäß den Abs. 2 und 3 gefassten Beschlüssen zu unterrichten.“
  * § 244 Abs 5: „Wenn das besondere Verhandlungsgremium keinen Beschluss gemäß Abs. 3 fasst, findet die Form der Mitbestimmung Anwendung, die sich auf die höchste Zahl der in den beteiligten Gesellschaften beschäftigten Arbeitnehmer erstreckt.“
* **§ 245 ArbVG:**
  * § 245 Abs 1 Satz 1: „Die in der Europäischen Gesellschaft, ihren Tochtergesellschaften und Betrieben bestehenden Organe zur Vertretung der Arbeitnehmer oder die Arbeitnehmervertreter haben das Recht, einen Teil der Mitglieder des Aufsichts- oder Verwaltungsrates der Europäischen Gesellschaft zu wählen oder zu bestellen oder deren Bestellung zu empfehlen oder abzulehnen.“
  * § 245 Abs 1 Satz 2: „Die Anzahl dieser Mitglieder bestimmt sich nach dem höchsten maßgeblichen Anteil der Arbeitnehmervertreter im Aufsichts- oder Verwaltungsorgan in den beteiligten Gesellschaften vor der Eintragung der Europäischen Gesellschaft.“
  * § 245 Abs 2: „Im Fall einer Europäischen Gesellschaft, die durch Umwandlung gegründet werden soll, finden die für die umzuwandelnde Gesellschaft geltenden Bestimmungen über die Mitbestimmung der Arbeitnehmer nach Maßgabe der §§ 246 bis 248 Anwendung.“
* **§ 246 ArbVG:**
  * § 246 Abs 1: „Der SE-Betriebsrat entscheidet über die Verteilung der Sitze im Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft auf die Arbeitnehmervertreter aus verschiedenen Mitgliedstaaten entsprechend den jeweiligen Anteilen der in den einzelnen Mitgliedstaaten beschäftigten Arbeitnehmer der Europäischen Gesellschaft, ihrer Tochtergesellschaften und Betriebe.“
  * § 246 Abs 2 Satz 1: „Wenn auf diese Weise mehrere Sitze Arbeitnehmervertretern aus demselben Mitgliedstaat zufallen und zugleich Arbeitnehmer aus einem oder mehreren Mitgliedstaaten unberücksichtigt bleiben würden, hat der SE-Betriebsrat eine neuerliche Verteilung der Sitze gemäß Abs. 1 vorzunehmen, wobei ein Sitz nicht in die Verteilung einzubeziehen ist.“
  * § 246 Abs 2 Satz 2: „Dieser Sitz ist einem Arbeitnehmervertreter aus einem der nicht repräsentierten Mitgliedstaaten zuzuweisen.“
  * § 246 Abs 2 Satz 3: „Dabei ist so vorzugehen, dass dieser Sitz den Arbeitnehmervertretern aus dem Mitgliedstaat, in dem die Europäische Gesellschaft ihren Sitz haben wird, zuzuweisen ist.“
  * § 246 Abs 2 Satz 4: „Kommt diesem Mitgliedstaat ein Sitz im Aufsichts- oder Verwaltungsrat bereits gemäß Abs. 1 zu, so ist dieser Sitz den Arbeitnehmervertretern aus dem bisher unberücksichtigten Mitgliedstaat zuzuweisen, in dem der höchste Anteil an Arbeitnehmern beschäftigt ist.“
  * § 246 Abs 3: „Wenn sich die Zahl der vom zuständigen Organ der Europäischen Gesellschaft bestellten Mitglieder des Aufsichts- oder Verwaltungsrates ändert, hat der SE-Betriebsrat über die Verteilung der Sitze der Arbeitnehmervertreter unter Beachtung der in den Abs. 1 und 2 normierten Grundsätze neu zu entscheiden, indem er überzählige Arbeitnehmervertreter abberuft bzw. zusätzliche Sitze auf die Arbeitnehmervertreter aus den jeweiligen Mitgliedstaaten verteilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz, Rechtssätze mit der Suche ‚ArbVG §…‘: § 244, § 245, § 246 (je 0 Treffer; das Suchformat findet nicht jede Entscheidung). Zusätzlich am 26. Dezember 2026 Suche mit Suchworten: ‚Europäische Gesellschaft Mitbestimmung‘ (Justiz, Rechtssätze 0 Treffer; Entscheidungstexte 9, gesichtet, keine zu den §§ 244 bis 272), ‚SE-Betriebsrat‘ (VwGH, Entscheidungstexte 0 Treffer). VfGH nicht abgefragt. Urteile des EuGH nicht geladen und nicht zitiert.

## Befunde

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 244 Abs 1 Z 2 nennt nicht die Zustimmung des zuständigen Organs jeder beteiligten Gesellschaft, die Art. 7 Abs. 1 Buchstabe b der
  Richtlinie 2001/86/EG für die Auffangregelung zusätzlich verlangt. Das ist dieselbe Lücke wie bei § 232; die Spannung dazu führt
  `ArbVG/SeBetriebsrat232`. Hier wird sie nicht noch einmal geführt.
* § 244 Abs 3 und 5 regeln keinen Gleichstand; das Modell antwortet dann `offen` (`arbvgMbForm244`).
* § 245 Abs 1 und § 246 Abs 1 nennen keine Rundungsregel und keine Verteilungsmethode.

**Annahmen:**

* Bei der Umwandlung mit Mitbestimmung ist ein Beschluss nach § 227 Abs 1 unwirksam (§ 227 Abs 2): Er zählt nicht
  (`arbvgMbWegWirksam244`), ebenso wenig wiederaufgenommene Verhandlungen, die einen solchen Beschluss voraussetzen.
* Der VI. Teil gilt seit 8. Oktober 2004 (§ 272 Abs 16). Die Funktionen ohne Datum gelten für Sachverhalte seit diesem Tag.
* §§ 245 und 246 stehen im 3. Hauptstück: Sie gelten nur für die Mitbestimmung kraft Gesetzes, nicht für eine vereinbarte (§ 232 Abs 2).
* Arbeitnehmerzahlen sind Kopfzahlen aller beteiligten Gesellschaften; die Prozentschwellen werden ohne Rundung verglichen.
* ‚entsprechend den jeweiligen Anteilen‘ (§ 246 Abs 1): Das Modell prüft eine vorgelegte Verteilung; ob eine Aufteilung innerhalb der Rundung
  zulässig ist, ist eine benannte Lesart (`arbvgMbQuotenLesart246`), keine Vorgabe des Wortlauts.

## Nicht modelliert

Die Unterrichtung nach § 244 Abs 4 ist eine Verfahrenspflicht ohne eigene Rechtsfolge im Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 244 bis 246 ArbVG; Art. 7 RL 2001/86/EG | `arbvg_mb_244_unmoegliche_eingaben`, `arbvg_mb_246_raender`, `arbvg_mb_244_weg`, `arbvg_mb_244_schwellen`, `arbvg_mb_244_umwandlung_beschluss227`, `arbvg_mb_244_bedingung_notwendig`, `arbvg_mb_244_form`, `arbvg_mb_245_anteil`, `arbvg_mb_246_anteile`, `arbvg_mb_246_zusatzsitz`, `arbvg_mb_246_aenderung`

namespace AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Anwendbarkeit (§ 244) -/

/-- Gründungsform einer Europäischen Gesellschaft. -/
inductive Gruendungsform where
  | verschmelzung
  | holding
  | tochter
  | umwandlung
  deriving DecidableEq, Repr

/-- Auf welchem Weg die Bestimmungen in Betracht kommen (§ 244 Abs 1). -/
inductive Weg where
  /-- Organe der beteiligten Gesellschaften und Verhandlungsgremium vereinbaren die Anwendung (Z 1). -/
  | vereinbart
  /-- Keine Vereinbarung über die Anwendung: ist der Zeitraum des § 226 abgelaufen, eine Vereinbarung nach § 230 oder § 231
      zustande gekommen, ein Beschluss nach § 227 Abs 1 gefasst? (Z 2) `wiederaufgenommen`: Der Zeitraum ist der der nach
      § 227 Abs 3 wieder aufgenommenen Verhandlungen (dann gilt das 3. Hauptstück nach § 227 Abs 4 nicht). -/
  | ohne (zeitraumAbgelaufen vereinbarungZustande beschluss227 wiederaufgenommen : Bool)

/-- **Ist ein Weg des § 244 Abs 1 beschritten?**
    @key 10008329/p244/abs1/satz1
    @key 10008329/p244/abs1/z1
    @key 10008329/p244/abs1/z2 -/
def arbvgMbWeg244 : Weg → Bool
  | .vereinbart => true
  | .ohne abgelaufen vereinbarung beschluss wieder => abgelaufen && !vereinbarung && !beschluss && !wieder

/-- Ist der Anteil von mindestens `1 / kehrwert` erreicht (4: ein Viertel, 3: ein Drittel, 2: die Hälfte)? Ganzzahlig, ohne Rundung. -/
def arbvgMbAnteilErreicht (kehrwert erfasst gesamt : Nat) : Bool := decide (gesamt ≤ kehrwert * erfasst)

/-- Ergebnis zur Mitbestimmung kraft Gesetzes. -/
inductive Anwendung where
  /-- Die Bestimmungen des 3. Abschnittes kommen zur Anwendung. -/
  | angewendet
  /-- Sie kommen nicht zur Anwendung. -/
  | nichtAngewendet
  /-- Die Zahlen sind unmöglich (mehr erfasste Arbeitnehmer als vorhanden, oder gar keine). -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- **Mitbestimmung kraft Gesetzes, mit dem Kehrwert der Schwelle bei der Verschmelzung als Parameter** (§ 244 Abs 2 Z 2: 4;
    § 260 Abs 4 setzt dort 3 ein). Ohne Weg nach Abs 1 nie. Bei der Umwandlung: nur, wenn schon Mitbestimmung bestand. Bei
    Holding und Tochter: die Hälfte. Darunter nur mit Beschluss des Verhandlungsgremiums, immer nur, wenn in mindestens einer
    Gesellschaft Mitbestimmung besteht. -/
def arbvgMbAnwendungMit (verschmelzungKehrwert : Nat) (form : Gruendungsform) (weg : Weg) (besteht : Bool) (erfasst gesamt : Nat)
    (beschluss : Bool) : Anwendung :=
  if gesamt = 0 ∨ gesamt < erfasst then .unmoeglich
  else if !(arbvgMbWeg244 weg && besteht) then .nichtAngewendet
  else match form with
    | .umwandlung => .angewendet
    | .verschmelzung => if arbvgMbAnteilErreicht verschmelzungKehrwert erfasst gesamt || beschluss then .angewendet else .nichtAngewendet
    | .holding | .tochter => if arbvgMbAnteilErreicht 2 erfasst gesamt || beschluss then .angewendet else .nichtAngewendet

/-- Dieselbe Gründungsform in der Aufzählung des § 210 (für § 227 Abs 2). -/
def arbvgMbForm227 : Gruendungsform → AustrianLawLean.ArbVG.SeGeltung208.Gruendungsform
  | .verschmelzung => .verschmelzung
  | .holding => .holding
  | .tochter => .tochter
  | .umwandlung => .umwandlung

/-- **§ 227 Abs 2 im Weg des § 244 Abs 1:** Ist der Beschluss nach § 227 Abs 1 ausgeschlossen (Umwandlung mit Mitbestimmung,
    `ArbVG.SeBeschluesse221.seAbbruchAusgeschlossen227`), zählt er nicht; die nach § 227 Abs 3 wieder aufgenommenen Verhandlungen
    setzen ihn voraus und zählen dann auch nicht. -/
def arbvgMbWegWirksam244 (form : Gruendungsform) (besteht : Bool) : Weg → Weg
  | .vereinbart => .vereinbart
  | .ohne abgelaufen vereinbarung beschluss wieder =>
    if AustrianLawLean.ArbVG.SeBeschluesse221.seAbbruchAusgeschlossen227 (arbvgMbForm227 form) besteht then
      .ohne abgelaufen vereinbarung false false
    else .ohne abgelaufen vereinbarung beschluss wieder

/-- **§ 244 Abs 1 und 2:** Kommt die Mitbestimmung kraft Gesetzes in der Europäischen Gesellschaft zur Anwendung?
    ‚Nur dann‘ ist eine notwendige Bedingung: Ohne sie ist das Ergebnis ‚nicht angewendet‘, mit ihr zusammen mit einem Weg des
    Abs 1 ‚angewendet‘. Ein nach § 227 Abs 2 unwirksamer Beschluss zählt nicht.
    @key 10008329/p244/abs2/satz1
    @key 10008329/p244/abs2/z1
    @key 10008329/p244/abs2/z2/satz1
    @key 10008329/p244/abs2/z2/lita
    @key 10008329/p244/abs2/z2/litb
    @key 10008329/p244/abs2/z3/satz1
    @key 10008329/p244/abs2/z3/lita
    @key 10008329/p244/abs2/z3/litb -/
def arbvgMbAnwendung244 (form : Gruendungsform) (weg : Weg) (besteht : Bool) (erfasst gesamt : Nat) (beschluss : Bool) : Anwendung :=
  arbvgMbAnwendungMit 4 form (arbvgMbWegWirksam244 form besteht weg) besteht erfasst gesamt beschluss

/-! ## Form der Mitbestimmung (§ 244 Abs 3 bis 5) -/

/-- Ergebnis einer Auswahl nach der höchsten Zahl. -/
inductive Wahl where
  /-- Diese Möglichkeit gilt. -/
  | eine (name : String)
  /-- Mehrere haben die gleiche höchste Zahl: Der Text sagt nichts. -/
  | gleichstand
  /-- Der Beschluss nennt eine Form, die es in den Gesellschaften nicht gibt. -/
  | unzulaessig
  /-- Es gibt nichts auszuwählen. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Möglichkeit mit der höchsten Zahl; bei Gleichstand keine Entscheidung. -/
def arbvgMbHoechste (l : List (String × Nat)) : Wahl :=
  match l.filter (fun p => l.all (fun q => decide (q.2 ≤ p.2))) with
  | [] => .keine
  | [p] => .eine p.1
  | _ => .gleichstand

/-- **§ 244 Abs 3 und 5:** Welche Form gilt, wenn mehrere bestehen? Der Beschluss des Verhandlungsgremiums entscheidet; ohne
    Beschluss die Form, die sich auf die meisten Arbeitnehmer erstreckt. `formen` nennt je Form die erfasste Zahl.
    @key 10008329/p244/abs3
    @key 10008329/p244/abs5
    @nicht-modelliert 10008329/p244/abs4: Unterrichtungspflicht des Verhandlungsgremiums ohne Frist und ohne eigene Rechtsfolge -/
def arbvgMbForm244 (formen : List (String × Nat)) (beschluss : Option String) : Wahl :=
  match formen with
  | [] => .keine
  | [p] => .eine p.1
  | _ => match beschluss with
    | none => arbvgMbHoechste formen
    | some f => if formen.any (fun p => p.1 == f) then .eine f else .unzulaessig

/-! ## Zahl der Sitze (§ 245) -/

/-- **§ 245 Abs 1 Satz 2:** Der höchste Anteil an Arbeitnehmervertretern (Arbeitnehmervertreter, Mitglieder) in den
    beteiligten Gesellschaften vor der Eintragung; Vergleich der Brüche ohne Rundung.
    @key 10008329/p245/abs1/satz2
    @nicht-modelliert 10008329/p245/abs1/satz1: Recht, Mitglieder zu wählen, zu bestellen, zu empfehlen oder abzulehnen; Zahl in Satz 2, Verfahren in §§ 246 und 247
    @nicht-modelliert 10008329/p245/abs2: verweist auf die Mitbestimmungsregeln der umzuwandelnden Gesellschaft, deren Inhalt nicht Teil dieses Gesetzes ist -/
def arbvgMbHoechsterAnteil245 (organe : List (Nat × Nat)) : Option (Nat × Nat) :=
  if organe.any (fun p => p.2 == 0 || decide (p.2 < p.1)) then none
  else organe.foldl (fun best p =>
    match best with
    | none => some p
    | some q => if q.1 * p.2 < p.1 * q.2 then some p else some q) none

/-- **Wie viele Sitze folgen aus dem Anteil?** Nur ein ganzzahliges Ergebnis ist eindeutig; wie zu runden wäre, sagt § 245 nicht
    (`none`). -/
def arbvgMbSitze245 (anteil : Nat × Nat) (organ : Nat) : Option Nat :=
  if anteil.2 = 0 ∨ anteil.2 < anteil.1 then none
  else if anteil.1 * organ % anteil.2 = 0 then some (anteil.1 * organ / anteil.2) else none

/-! ## Verteilung auf die Mitgliedstaaten (§ 246) -/

/-- Ein Mitgliedstaat mit Arbeitnehmerzahl und zugeteilten Sitzen. -/
structure Staat where
  name : String
  arbeitnehmer : Nat
  sitze : Nat

/-- Ergebnis der Prüfung einer Verteilung. -/
inductive Pruefung where
  /-- Entspricht den Anteilen. -/
  | entspricht
  /-- Widerspricht dem Gesetz. -/
  | widerspricht
  /-- Nicht entschieden: Das Gesetz nennt kein Verfahren für Bruchteile. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 246 Abs 1:** Entspricht eine Verteilung von `sitze` Sitzen den Anteilen? Genau proportional: ja. Falsche Summe: nein.
    Sonst offen, denn ein Verfahren für Bruchteile steht nicht im Text.
    @key 10008329/p246/abs1 -/
def arbvgMbVerteilung246 (sitze : Nat) (staaten : List Staat) : Pruefung :=
  if (staaten.map (·.sitze)).sum != sitze then .widerspricht
  else if (staaten.map (·.arbeitnehmer)).sum == 0 then .offen
  else if staaten.all (fun s => s.sitze * (staaten.map (·.arbeitnehmer)).sum == sitze * s.arbeitnehmer) then .entspricht
  else .offen

/-- **Gekennzeichnete Lesart (nicht im Text):** Jeder Staat erhält seine Quote, ab- oder aufgerundet. -/
def arbvgMbQuotenLesart246 (sitze : Nat) (staaten : List Staat) : Bool :=
  let gesamt := (staaten.map (·.arbeitnehmer)).sum
  decide (gesamt ≠ 0) && (staaten.map (·.sitze)).sum == sitze &&
    staaten.all (fun s => decide (s.sitze * gesamt < sitze * s.arbeitnehmer + gesamt) && decide (sitze * s.arbeitnehmer < s.sitze * gesamt + gesamt))

/-- **§ 246 Abs 2 Satz 1:** Neu zu verteilen ist, wenn einem Staat mehrere Sitze zufallen und zugleich ein Staat mit
    Arbeitnehmern leer ausgeht.
    @key 10008329/p246/abs2/satz1 -/
def arbvgMbNeuverteilung246 (staaten : List Staat) : Bool :=
  staaten.any (fun s => decide (2 ≤ s.sitze)) && staaten.any (fun s => decide (0 < s.arbeitnehmer) && s.sitze == 0)

/-- Wem der zurückbehaltene Sitz zufällt. -/
inductive Zusatzsitz where
  | an (name : String)
  | gleichstand
  /-- Der Text regelt den Fall nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 246 Abs 2 Satz 2 bis 4:** Der Sitz geht an einen bisher nicht vertretenen Staat: zuerst an den Sitzstaat; hat dieser
    schon einen Sitz, an den unberücksichtigten Staat mit dem höchsten Anteil. `staaten` ist die neuerliche Verteilung ohne den
    zurückbehaltenen Sitz.
    @key 10008329/p246/abs2/satz2
    @key 10008329/p246/abs2/satz3
    @key 10008329/p246/abs2/satz4 -/
def arbvgMbZusatzsitz246 (sitzstaat : String) (staaten : List Staat) : Zusatzsitz :=
  let ohne := staaten.filter (fun s => decide (0 < s.arbeitnehmer) && s.sitze == 0)
  if ohne.any (fun s => s.name == sitzstaat) then .an sitzstaat
  else if staaten.any (fun s => s.name == sitzstaat && decide (0 < s.sitze)) then
    match arbvgMbHoechste (ohne.map (fun s => (s.name, s.arbeitnehmer))) with
    | .eine n => .an n
    | .gleichstand => .gleichstand
    | _ => .offen
  else .offen

/-- **§ 246 Abs 3:** Ändert sich die Zahl der bestellten Mitglieder, entscheidet der SE-Betriebsrat neu: (abzuberufende, neu zu
    verteilende Sitze) bei der Zahl der Arbeitnehmersitze `alt` und `neu`.
    @key 10008329/p246/abs3 -/
def arbvgMbAenderung246 (alt neu : Nat) : Nat × Nat := (alt - neu, neu - alt)

/-! ## Sätze -/

/-- **Satz (Grenzen und unmögliche Zahlen):** Alle erfasst: möglich. Ein gescheiterter zweiter Anlauf (§ 227 Abs 4) sperrt. Mehr
    Arbeitnehmervertreter als Mitglieder oder keine Mitglieder: keine Aussage; ebenso ohne Arbeitnehmer. -/
theorem arbvg_mb_244_unmoegliche_eingaben :
    arbvgMbAnwendung244 .holding .vereinbart true 100 100 false = .angewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false false true) true 60 100 false = .nichtAngewendet ∧
    arbvgMbHoechsterAnteil245 [(2, 1)] = none ∧ arbvgMbHoechsterAnteil245 [(0, 0)] = none ∧
    arbvgMbHoechsterAnteil245 [(1, 1)] = some (1, 1) ∧ arbvgMbSitze245 (3, 2) 4 = none ∧ arbvgMbSitze245 (0, 0) 4 = none ∧
    arbvgMbSitze245 (1, 1) 4 = some 4 ∧ arbvgMbVerteilung246 1 [⟨"AT", 0, 1⟩] = .offen := by decide

/-- **Satz (Ränder von § 246):** Die Lesart verlangt die Quote streng zwischen Sitzzahl minus und plus eins. Schon ein einziger
    Arbeitnehmer zählt, und ein einziger Sitz des Sitzstaats genügt. -/
theorem arbvg_mb_246_raender :
    arbvgMbQuotenLesart246 2 [⟨"AT", 1, 1⟩, ⟨"DE", 1, 1⟩] = true ∧ arbvgMbQuotenLesart246 2 [⟨"AT", 1, 2⟩, ⟨"DE", 1, 0⟩] = false ∧
    arbvgMbQuotenLesart246 2 [⟨"AT", 0, 0⟩, ⟨"DE", 1, 2⟩] = true ∧ arbvgMbQuotenLesart246 1 [⟨"AT", 1, 1⟩] = true ∧
    arbvgMbQuotenLesart246 1 [⟨"AT", 0, 1⟩] = false ∧
    arbvgMbQuotenLesart246 2 [⟨"AT", 2, 2⟩, ⟨"DE", 1, 0⟩, ⟨"FR", 1, 0⟩] = false ∧
    arbvgMbQuotenLesart246 2 [⟨"AT", 2, 0⟩, ⟨"DE", 1, 1⟩, ⟨"FR", 1, 1⟩] = false ∧
    arbvgMbNeuverteilung246 [⟨"AT", 9, 2⟩, ⟨"DE", 1, 0⟩] = true ∧ arbvgMbNeuverteilung246 [⟨"AT", 9, 2⟩, ⟨"DE", 0, 0⟩] = false ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 1, 0⟩, ⟨"DE", 9, 1⟩] = .an "AT" ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 9, 1⟩, ⟨"DE", 1, 0⟩] = .an "DE" ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 9, 0⟩, ⟨"DE", 0, 0⟩] = .an "AT" ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 0, 0⟩, ⟨"DE", 9, 1⟩, ⟨"FR", 1, 0⟩] = .offen := by decide

/-- **Satz (Weg, § 244 Abs 1):** Vereinbarung genügt; sonst nur nach Ablauf des Zeitraums ohne Vereinbarung und ohne Beschluss. -/
theorem arbvg_mb_244_weg :
    arbvgMbWeg244 .vereinbart = true ∧ arbvgMbWeg244 (.ohne true false false false) = true ∧
    arbvgMbWeg244 (.ohne false false false false) = false ∧ arbvgMbWeg244 (.ohne true true false false) = false ∧
    arbvgMbWeg244 (.ohne true false true false) = false := by decide

/-- **Satz (§ 227 Abs 2):** Bei der Umwandlung mit Mitbestimmung sperrt weder ein Beschluss nach § 227 Abs 1 noch eine
    Wiederaufnahme; bei der Holding sperrt der Beschluss. Ebenso gibt § 227 selbst den Beschluss als ausgeschlossen aus. -/
theorem arbvg_mb_244_umwandlung_beschluss227 :
    arbvgMbAnwendung244 .umwandlung (.ohne true false true false) true 1 100 false = .angewendet ∧
    arbvgMbAnwendung244 .umwandlung (.ohne true false false true) true 1 100 false = .angewendet ∧
    arbvgMbAnwendung244 .umwandlung (.ohne true false true false) false 1 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .umwandlung (.ohne false false true false) true 1 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .umwandlung (.ohne true true true false) true 1 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false true false) true 60 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .tochter (.ohne true false true false) true 60 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne true false true false) true 60 100 false = .nichtAngewendet ∧
    AustrianLawLean.ArbVG.SeBeschluesse221.seAbbruchbeschluss .umwandlung true ⟨10, 8, 2, 100, 80, 20, 2⟩ = .ausgeschlossen := by
  decide

/-- **Satz (25 und 50 Prozent, § 244 Abs 2):** Verschmelzung: 250 von 1 000 genügt, 249 nur mit Beschluss; Holding und Tochter:
    500 genügt, 499 nur mit Beschluss. -/
theorem arbvg_mb_244_schwellen :
    arbvgMbAnwendung244 .verschmelzung .vereinbart true 250 1000 false = .angewendet ∧
    arbvgMbAnwendung244 .verschmelzung .vereinbart true 249 1000 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung .vereinbart true 249 1000 true = .angewendet ∧
    arbvgMbAnwendung244 .holding .vereinbart true 500 1000 false = .angewendet ∧
    arbvgMbAnwendung244 .holding .vereinbart true 499 1000 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .tochter .vereinbart true 500 1000 false = .angewendet ∧
    arbvgMbAnwendung244 .tochter .vereinbart true 499 1000 true = .angewendet := by decide

/-- **Satz (notwendige Bedingung):** Ohne Mitbestimmung oder ohne Weg nie, auch mit Beschluss; bei der Umwandlung genügt eine
    bestehende Mitbestimmung ohne Schwelle; unmögliche Zahlen. -/
theorem arbvg_mb_244_bedingung_notwendig :
    arbvgMbAnwendung244 .verschmelzung .vereinbart false 900 1000 true = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne true true false false) true 900 1000 true = .nichtAngewendet ∧
    arbvgMbAnwendung244 .umwandlung .vereinbart true 1 1000 false = .angewendet ∧
    arbvgMbAnwendung244 .umwandlung .vereinbart false 1 1000 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung .vereinbart true 1001 1000 false = .unmoeglich ∧
    arbvgMbAnwendung244 .verschmelzung .vereinbart true 0 0 false = .unmoeglich := by decide

/-- **Satz (Form der Mitbestimmung):** Ohne Beschluss die Form mit den meisten Arbeitnehmern, bei Gleichstand keine
    Entscheidung; der Beschluss geht vor, eine fremde Form nicht. -/
theorem arbvg_mb_244_form :
    arbvgMbForm244 [("Aufsichtsrat", 300), ("Empfehlung", 200)] none = .eine "Aufsichtsrat" ∧
    arbvgMbForm244 [("Aufsichtsrat", 300), ("Empfehlung", 300)] none = .gleichstand ∧
    arbvgMbForm244 [("Aufsichtsrat", 300), ("Empfehlung", 200)] (some "Empfehlung") = .eine "Empfehlung" ∧
    arbvgMbForm244 [("Aufsichtsrat", 300), ("Empfehlung", 200)] (some "Ablehnung") = .unzulaessig ∧
    arbvgMbForm244 [("Aufsichtsrat", 300)] (some "Ablehnung") = .eine "Aufsichtsrat" ∧ arbvgMbForm244 [] none = .keine := by
  decide

/-- **Satz (höchster Anteil, § 245):** 3 von 8 ist mehr als 1 von 3; die Sitze sind nur bei ganzzahligem Ergebnis bestimmt. -/
theorem arbvg_mb_245_anteil :
    arbvgMbHoechsterAnteil245 [(1, 3), (3, 8), (2, 6)] = some (3, 8) ∧ arbvgMbHoechsterAnteil245 [(2, 6), (1, 3)] = some (2, 6) ∧
    arbvgMbHoechsterAnteil245 [(1, 0)] = none ∧ arbvgMbSitze245 (1, 3) 12 = some 4 ∧ arbvgMbSitze245 (1, 3) 10 = none ∧
    arbvgMbSitze245 (1, 0) 10 = none := by decide

/-- **Satz (Verteilung, § 246 Abs 1):** Genau proportionale Verteilung entspricht, falsche Summe nicht, Bruchteile bleiben offen;
    die Quotenlesart lässt 2 und 1 von drei Sitzen bei 600 und 400 zu, nicht 3 und 0. -/
theorem arbvg_mb_246_anteile :
    arbvgMbVerteilung246 5 [⟨"AT", 600, 3⟩, ⟨"DE", 400, 2⟩] = .entspricht ∧
    arbvgMbVerteilung246 5 [⟨"AT", 600, 3⟩, ⟨"DE", 400, 1⟩] = .widerspricht ∧
    arbvgMbVerteilung246 3 [⟨"AT", 600, 2⟩, ⟨"DE", 400, 1⟩] = .offen ∧
    arbvgMbQuotenLesart246 3 [⟨"AT", 600, 2⟩, ⟨"DE", 400, 1⟩] = true ∧
    arbvgMbQuotenLesart246 3 [⟨"AT", 600, 1⟩, ⟨"DE", 400, 2⟩] = true ∧
    arbvgMbQuotenLesart246 3 [⟨"AT", 600, 3⟩, ⟨"DE", 400, 0⟩] = false ∧
    arbvgMbQuotenLesart246 3 [⟨"AT", 0, 3⟩] = false := by decide

/-- **Satz (Zusatzsitz, § 246 Abs 2):** Sitzstaat zuerst; hat er schon einen Sitz, der größte unberücksichtigte; Gleichstand
    bleibt offen. -/
theorem arbvg_mb_246_zusatzsitz :
    arbvgMbNeuverteilung246 [⟨"AT", 600, 2⟩, ⟨"DE", 400, 0⟩] = true ∧
    arbvgMbNeuverteilung246 [⟨"AT", 600, 1⟩, ⟨"DE", 400, 0⟩] = false ∧
    arbvgMbNeuverteilung246 [⟨"AT", 600, 2⟩, ⟨"DE", 400, 1⟩] = false ∧
    arbvgMbZusatzsitz246 "IT" [⟨"AT", 600, 2⟩, ⟨"DE", 400, 0⟩, ⟨"IT", 100, 0⟩] = .an "IT" ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 600, 2⟩, ⟨"DE", 400, 0⟩, ⟨"IT", 100, 0⟩] = .an "DE" ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 600, 2⟩, ⟨"DE", 100, 0⟩, ⟨"IT", 100, 0⟩] = .gleichstand ∧
    arbvgMbZusatzsitz246 "FR" [⟨"AT", 600, 2⟩, ⟨"DE", 100, 0⟩] = .offen ∧
    arbvgMbZusatzsitz246 "AT" [⟨"AT", 600, 2⟩] = .offen := by decide

/-- **Satz (neue Zahl, § 246 Abs 3):** Von 4 auf 3 ist ein Vertreter abzuberufen, von 3 auf 5 sind zwei Sitze zu verteilen. -/
theorem arbvg_mb_246_aenderung : arbvgMbAenderung246 4 3 = (1, 0) ∧ arbvgMbAenderung246 3 5 = (0, 2) := by decide

end AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244
