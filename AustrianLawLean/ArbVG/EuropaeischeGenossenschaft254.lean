import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244

/-!
# Europäische Genossenschaft: Geltung, Begriffe, Sonderregeln zur Beteiligung (§§ 254 bis 257 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 254 (`NOR40078757`), § 255 (`NOR40078758`), § 256 (`NOR40078759`), § 257 (`NOR40078760`).

Zitate:
* **§ 254 ArbVG:**
  * § 254 Abs 1 Satz 1: „Die Bestimmungen des VII.“
  * § 254 Abs 1 Satz 2: „Teiles gelten für Unternehmen, die unter den II.“
  * § 254 Abs 1 Satz 3: „Teil fallen und nach der in der Verordnung (EG) Nr. 1435/2003 vom 22. Juli 2003 über das Statut der Europäischen Genossenschaft (SCE) vorgesehenen Rechtsform“
  * § 254 Abs 1 Z 1: „durch Neugründung, an der mindestens zwei nach dem Recht eines Mitgliedstaates gegründete juristische Personen, die dem Recht mindestens zweier verschiedener Mitgliedstaaten unterliegen sowie allenfalls eine oder mehrere natürliche Personen beteiligt sind, oder“
  * § 254 Abs 1 Z 2: „durch Verschmelzung von Genossenschaften, die nach dem Recht eines Mitgliedstaates gegründet worden sind und ihren Sitz sowie ihre Hauptverwaltung in einem Mitgliedstaat haben, sofern mindestens zwei von ihnen dem Recht verschiedener Mitgliedstaaten unterliegen, oder“
  * § 254 Abs 1 Z 3: „durch Umwandlung einer Genossenschaft, die nach dem Recht eines Mitgliedstaates gegründet worden ist und ihren Sitz sowie ihre Hauptverwaltung in einem Mitgliedstaat hat, sofern sie seit mindestens zwei Jahren eine dem Recht eines anderen Mitgliedstaates unterliegende Tochtergesellschaft oder Niederlassung hat,“
  * § 254 Abs 1 Schlussteil: „gegründet oder geführt werden und ihren Sitz im Inland haben oder haben werden.“
  * § 254 Abs 2 Satz 1: „Die Bestimmungen des VII.“
  * § 254 Abs 2 Satz 2: „Teiles gelten weiters für Unternehmen, die unter den II.“
  * § 254 Abs 2 Satz 3: „Teil fallen und nach der in der Verordnung (EG) Nr. 1435/2003 vom 22. Juli 2003 über das Statut der Europäischen Genossenschaft (SCE) vorgesehenen Rechtsform“
  * § 254 Abs 2 Z 1: „ausschließlich von natürlichen Personen oder“
  * § 254 Abs 2 Z 2: „von einer einzigen nach dem Recht eines Mitgliedstaates gegründeten juristischen Person und von natürlichen Personen“
  * § 254 Abs 2 Schlussteil: „gegründet oder geführt werden und ihren Sitz im Inland haben oder haben werden, sofern diese in mindestens zwei Mitgliedstaaten insgesamt mindestens 50 Arbeitnehmer beschäftigen.“
  * § 254 Abs 3 Satz 1: „Die Bestimmungen des VII.“
  * § 254 Abs 3 Satz 2: „Teiles gelten weiters für Unternehmen, die unter den II.“
  * § 254 Abs 3 Satz 3: „Teil fallen und nach der in der Verordnung (EG) Nr. 1435/2003 vom 22. Juli 2003 über das Statut der Europäischen Genossenschaft (SCE) vorgesehenen Rechtsform“
  * § 254 Abs 3 Z 1: „ausschließlich von natürlichen Personen oder“
  * § 254 Abs 3 Z 2: „von einer einzigen nach dem Recht eines Mitgliedstaates gegründeten juristischen Person und von natürlichen Personen“
  * § 254 Abs 3 Schlussteil Satz 1: „gegründet worden sind, ihren Sitz im Inland haben und insgesamt weniger als 50 Arbeitnehmer oder in nur einem Mitgliedstaat 50 oder mehr Arbeitnehmer beschäftigen, sofern nach deren Eintragung mindestens ein Drittel der Gesamtzahl der Arbeitnehmer der Europäischen Genossenschaft und ihrer Tochtergesellschaften und Betriebe in mindestens zwei verschiedenen Mitgliedstaaten einen entsprechenden Antrag stellt oder die Gesamtzahl von 50 Arbeitnehmern in mindestens zwei Mitgliedstaaten erreicht oder überschritten wird.“
  * § 254 Abs 3 Schlussteil Satz 2: „In diesem Fall sind die Bestimmungen des VII.“
  * § 254 Abs 3 Schlussteil Satz 3: „Teiles mit der Maßgabe anzuwenden, dass die Europäische Genossenschaft an Stelle der beteiligten juristischen Personen und die Tochtergesellschaften und Betriebe der Europäischen Genossenschaft an Stelle der betroffenen Tochtergesellschaften und Betriebe treten.“
  * § 254 Abs 4 Satz 1: „Wenn an der Gründung einer Europäischen Genossenschaft natürliche Personen beteiligt sind, so sind die Bestimmungen des VII.“
  * § 254 Abs 4 Satz 2: „Teiles mit der Maßgabe anzuwenden, dass alle für die beteiligten juristischen Personen geltenden Regelungen in gleicher Weise auch für die beteiligten natürlichen Personen gelten.“
* **§ 255 ArbVG:**
  * § 255 Abs 1 Satz 1: „Unter beteiligten juristischen Personen im Sinne des VII.“
  * § 255 Abs 1 Satz 2: „Teiles sind die unmittelbar an der Gründung einer Europäischen Genossenschaft beteiligten Unternehmen zu verstehen.“
  * § 255 Abs 1 Satz 3: „Dies sind im Falle der“
  * § 255 Abs 1 Z 1: „Neugründung die daran beteiligten Unternehmen;“
  * § 255 Abs 1 Z 2: „Verschmelzung die zu verschmelzenden Genossenschaften;“
  * § 255 Abs 1 Z 3: „Umwandlung die umzuwandelnde Genossenschaft.“
  * § 255 Abs 2 Satz 1: „Unter Tochtergesellschaft einer beteiligten juristischen Person oder einer Europäischen Genossenschaft im Sinne des VII.“
  * § 255 Abs 2 Satz 2: „Teiles ist ein Unternehmen zu verstehen, auf das die betreffende juristische Person oder die betreffende Europäische Genossenschaft einen beherrschenden Einfluss im Sinne des § 176 ausübt.“
  * § 255 Abs 3: „Unter betroffener Tochtergesellschaft ist eine Tochtergesellschaft einer beteiligten juristischen Person zu verstehen, die bei der Gründung einer Europäischen Genossenschaft zu deren Tochtergesellschaft werden soll.“
  * § 255 Abs 4: „Unter betroffenem Betrieb ist ein Betrieb einer beteiligten juristischen Person zu verstehen, der bei der Gründung einer Europäischen Genossenschaft zu deren Betrieb werden soll.“
* **§ 256 ArbVG:**
  * § 256 Satz 1: „In den Unternehmen, die die Voraussetzungen des § 254 erfüllen, ist nach Maßgabe der Bestimmungen des VII.“
  * § 256 Satz 2: „Teiles ein besonderes Verhandlungsgremium einzusetzen sowie ein SCE-Betriebsrat zu errichten oder ein anderes Verfahren zur Beteiligung der Arbeitnehmer zu schaffen.“
* **§ 257 ArbVG:**
  * § 257 Abs 1 Satz 1: „Im Übrigen gelten die Bestimmungen des VI.“
  * § 257 Abs 1 Satz 2: „Teiles mit der Maßgabe, dass an die Stelle der beteiligten Gesellschaften die beteiligten juristischen Personen, an die Stelle der Europäischen Gesellschaft die Europäische Genossenschaft und an die Stelle des SE-Betriebsrates der SCE-Betriebsrat tritt.“
  * § 257 Abs 2 Satz 1: „§ 215 Abs. 2 gilt mit der Maßgabe, dass die Aufforderung zur Errichtung des besonderen Verhandlungsgremiums“
  * § 257 Abs 2 Z 1: „im Fall der Neugründung einer Europäischen Genossenschaft gemäß § 254 Abs. 1 Z 1 oder Abs. 2 mindestens vier Wochen vor Unterzeichnung der Satzung,“
  * § 257 Abs 2 Z 2: „im Fall einer gemäß § 254 Abs. 3 gegründeten Europäischen Genossenschaft unmittelbar nachdem mindestens ein Drittel der Gesamtzahl der Arbeitnehmer der Europäischen Genossenschaft und ihrer Tochtergesellschaften und Betriebe in mindestens zwei verschiedenen Mitgliedstaaten einen entsprechenden Antrag gestellt hat oder die Gesamtzahl von 50 Arbeitnehmern in mindestens zwei Mitgliedstaaten erreicht oder überschritten wird,“
  * § 257 Abs 2 Schlussteil: „zu erfolgen hat.“
  * § 257 Abs 3: „§ 221 Abs. 2 Z 2 gilt mit der Maßgabe, dass der Abschluss einer Vereinbarung, die eine Minderung der Mitbestimmungsrechte der Arbeitnehmer zur Folge hat, nur dann der Mehrheit von zwei Drittel der Stimmen des besonderen Verhandlungsgremiums, die mindestens zwei Drittel der Arbeitnehmer in mindestens zwei Mitgliedstaaten vertreten, bedarf, wenn sich die Mitbestimmung im Fall einer Europäischen Genossenschaft, die gemäß § 254 Abs. 1 Z 1, Abs. 2 oder Abs. 3 gegründet werden soll, auf mindestens 50% der Gesamtzahl der Arbeitnehmer der beteiligten juristischen Personen erstreckt.“
  * § 257 Abs 4 Satz 1: „Die Bestimmungen des 3. Abschnittes des 3. Hauptstückes des VI.“
  * § 257 Abs 4 Satz 2: „Teiles über die Mitbestimmung der Arbeitnehmer kommen im Fall einer Europäischen Genossenschaft, die gemäß § 254 Abs. 1 Z 1, Abs. 2 oder Abs. 3 gegründet werden soll, nur dann zur Anwendung, wenn“
  * § 257 Abs 4 Z 1: „in mindestens einer der beteiligten juristischen Personen Mitbestimmung besteht und sich auf mindestens 50% der Gesamtzahl der Arbeitnehmer aller beteiligten juristischen Personen erstreckt oder“
  * § 257 Abs 4 Z 2: „in mindestens einer der beteiligten juristischen Personen Mitbestimmung besteht und sich auf weniger als 50% der Gesamtzahl der Arbeitnehmer aller beteiligten juristischen Personen erstreckt, sofern das besondere Verhandlungsgremium einen entsprechenden Beschluss fasst.“
  * § 257 Abs 5 Satz 1: „§ 252 Abs. 2 zweiter Satz ist mit der Maßgabe anzuwenden, dass § 110 auch auf jene Europäischen Genossenschaften Anwendung findet, die gemäß § 254 den Bestimmungen des VII.“
  * § 257 Abs 5 Satz 2: „Teiles nicht unterliegen.“
  * § 257 Abs 6 Satz 1: „Wird der Sitz einer Europäischen Genossenschaft, in der Vorschriften über die Mitbestimmung bestehen, die aber den Bestimmungen des VII.“
  * § 257 Abs 6 Satz 2: „Teiles nicht unterliegt, ins Inland verlegt, so ist den Arbeitnehmern weiterhin zumindest dasselbe Niveau an Mitbestimmungsrechten zu gewährleisten.“
  * § 257 Abs 7: „Auf die nach den Bestimmungen dieses Teiles in den Verwaltungsrat einer Europäischen Genossenschaft entsendeten Arbeitnehmervertreter finden jene Bestimmungen in Aufsichtsgesetzen keine Anwendung, die für Mitglieder des Verwaltungsrates eine besondere fachliche Eignung, besondere Qualifikationserfordernisse oder ähnliche Voraussetzungen vorschreiben, es sei denn die Arbeitnehmervertreter werden gemäß § 25 Abs. 1 des SCE-Gesetzes, BGBl. I Nr. 104/2006, zu geschäftsführenden Direktoren des Verwaltungsrates bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz, Rechtssätze mit der Suche ‚ArbVG §…‘: § 254, § 255, § 256, § 257 (je 0 Treffer; das Suchformat findet nicht jede Entscheidung). Zusätzlich ‚Europäische Genossenschaft Arbeitnehmer‘ (Justiz, Entscheidungstexte 4, gesichtet, keine einschlägig). Zusätzlich am 26. Dezember 2026 Suche mit Suchworten: ‚Europäische Gesellschaft Mitbestimmung‘ (Justiz, Rechtssätze 0 Treffer; Entscheidungstexte 9, gesichtet, keine zu den §§ 244 bis 272), ‚SE-Betriebsrat‘ (VwGH, Entscheidungstexte 0 Treffer). VfGH nicht abgefragt. Urteile des EuGH nicht geladen und nicht zitiert.

## Befunde

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 254 Abs 2 stellt auf 50 Arbeitnehmer in mindestens zwei Mitgliedstaaten ab; ein Gesamtantrag nach Abs 3 und 4 ist eine eigene Schwelle
  (ein Drittel), beide werden getrennt geprüft.
* § 254 Abs 3 Z 1 und 2 spricht von Gründungen ‚ausschließlich von natürlichen Personen‘ oder einer juristischen Person mit
  natürlichen Personen. Sind mehrere juristische Personen beteiligt, ist das ein Fall des Abs 1 oder eine falsch eingeordnete Eingabe
  (`Sce.natuerliche` mit zwei oder mehr juristischen Personen: keine Aussage).
* § 257 Abs 6 verlangt ‚zumindest dasselbe Niveau an Mitbestimmungsrechten‘. Ein kleinerer Anteil an Arbeitnehmervertretern genügt
  nicht; ein gleicher oder größerer ist notwendig, aber nicht hinreichend (Rechte, Ausschüsse, Organ). Das Modell antwortet dann `offen`.

**Annahmen:**

* Der VII. Teil gilt seit 18. August 2006 (§ 272 Abs 18). Funktionen ohne Datum gelten für Sachverhalte seit diesem Tag.
* Arbeitnehmerzahlen je Staat sind Kopfzahlen; die Zahl der Staaten zählt nur Staaten mit mindestens einem Arbeitnehmer.

## Nicht modelliert

Die sinngemäß anwendbaren Bestimmungen über die Europäische Gesellschaft werden nicht noch einmal gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 254 bis 257 ArbVG; RL 2003/72/EG | `arbvg_mb_sce_gruendungsarten`, `arbvg_mb_sce_50`, `arbvg_mb_sce_antrag`, `arbvg_mb_sce_antrag_unmoeglich`, `arbvg_mb_sce_begriffe`, `arbvg_mb_sce_aufforderung`, `arbvg_mb_sce_schwellen`, `arbvg_mb_sce_niveau`, `arbvg_mb_sce_raender`

namespace AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244
  (Gruendungsform Weg Anwendung arbvgMbAnteilErreicht arbvgMbAnwendung244)

/-! ## Geltungsbereich (§ 254) -/

/-- Wie die Europäische Genossenschaft gegründet oder geführt wird. -/
inductive Sce where
  /-- Neugründung mit mindestens zwei juristischen Personen (Abs 1 Z 1). -/
  | neugruendung (juristischePersonen rechtsordnungen natuerlichePersonen : Nat)
  /-- Verschmelzung (Abs 1 Z 2). -/
  | verschmelzung (genossenschaften rechtsordnungen : Nat) (sitzUndVerwaltungImMitgliedstaat : Bool)
  /-- Umwandlung (Abs 1 Z 3): Tochter oder Niederlassung in einem anderen Mitgliedstaat seit diesem Tag. -/
  | umwandlung (sitzUndVerwaltungImMitgliedstaat : Bool) (auslandsniederlassungSeit : Datum)
  /-- Nur natürliche Personen oder eine juristische und natürliche Personen (Abs 2 und 3). -/
  | natuerliche (juristischePersonen natuerlichePersonen : Nat)
  deriving Repr

/-- **§ 254 Abs 1 Z 1 bis 3:** Trifft eine der drei Gründungsarten zu? `stichtag` für die zwei Jahre der Z 3.
    @key 10008329/p254/abs1/z1
    @key 10008329/p254/abs1/z2
    @key 10008329/p254/abs1/z3 -/
def arbvgMbSceAbs1 (s : Sce) (stichtag : Datum) : Bool :=
  match s with
  | .neugruendung p r _ => decide (2 ≤ p ∧ 2 ≤ r)
  | .verschmelzung g r sitz => decide (2 ≤ g ∧ 2 ≤ r) && sitz
  | .umwandlung sitz seit => sitz && Datum.le (seit.plusJahre 2) stichtag
  | .natuerliche _ _ => false

/-- **Abs 2 und 3:** Gründung nur durch natürliche Personen oder durch genau eine juristische Person und natürliche Personen. -/
def arbvgMbSceNatuerlich : Sce → Bool
  | .natuerliche j n => decide (j ≤ 1 ∧ 0 < n)
  | _ => false

/-- **§ 254 Abs 2 Schlussteil:** insgesamt mindestens 50 Arbeitnehmer in mindestens zwei Mitgliedstaaten. `jeStaat`: Zahl je
    Mitgliedstaat.
    @key 10008329/p254/abs2/s1 -/
def arbvgMbSce50 (jeStaat : List Nat) : Bool := decide (50 ≤ jeStaat.sum ∧ 2 ≤ (jeStaat.filter (fun n => decide (0 < n))).length)

/-- Seit diesem Tag gilt der VII. Teil (§ 272 Abs 18). -/
def arbvgMbSceGeltungAb : Datum := ⟨2006, 8, 18⟩

/-- `natuerliche` mit zwei oder mehr juristischen Personen ist kein Fall des § 254 Abs 2 oder 3 (dann Abs 1, `neugruendung`). -/
def arbvgMbSceFalschEingeordnet : Sce → Bool
  | .natuerliche j _ => decide (2 ≤ j)
  | _ => false

/-- Wie die Geltung für eine Genossenschaft ausgeht. -/
inductive Geltung where
  /-- Die Bestimmungen des VII. Teiles gelten. -/
  | gilt
  /-- Sie gelten erst nach Antrag oder Erreichen der 50 Arbeitnehmer (Abs 3). -/
  | nochNicht
  /-- Nicht erfasst. -/
  | nichtErfasst
  /-- Vor dem 18. August 2006: Den VII. Teil gab es nicht. -/
  | nichtInKraft
  /-- Unmögliche oder falsch eingeordnete Eingabe: Anträge je Staat, die nicht zu den Arbeitnehmern passen (andere Zahl der Staaten
      oder mehr Antragende als Beschäftigte), oder mehrere juristische Personen unter `natuerliche`. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- **§ 254 Abs 1 bis 3:** Gilt der VII. Teil? `zweiterTeil`: das Unternehmen fällt unter den II. Teil; `sitzInland`: Sitz im Inland
    (jetzt oder künftig; bei Abs 3 jetzt); `eingetragen`: die Genossenschaft ist eingetragen (Abs 3 verlangt Anträge ‚nach deren
    Eintragung‘); `antrag`: Zahl der antragstellenden Arbeitnehmer je Mitgliedstaat, in derselben Reihenfolge wie `jeStaat` (nur bei
    Abs 3). Nach Abs 3 zählen Anträge von mindestens einem Drittel aller Arbeitnehmer aus mindestens zwei Staaten nach der Eintragung
    oder das Erreichen von 50.
    @key 10008329/p254/abs1/satz1
    @key 10008329/p254/abs1/satz2
    @key 10008329/p254/abs1/satz3
    @key 10008329/p254/abs1/s1
    @key 10008329/p254/abs2/satz1
    @key 10008329/p254/abs2/satz2
    @key 10008329/p254/abs2/satz3
    @key 10008329/p254/abs2/z1
    @key 10008329/p254/abs2/z2
    @key 10008329/p254/abs3/satz1
    @key 10008329/p254/abs3/satz2
    @key 10008329/p254/abs3/satz3
    @key 10008329/p254/abs3/z1
    @key 10008329/p254/abs3/z2
    @key 10008329/p254/abs3/s1/satz1
    @nicht-modelliert 10008329/p254/abs3/s1/satz2: Begriffsersetzung ohne eigene Rechtsfolge
    @nicht-modelliert 10008329/p254/abs3/s1/satz3: Fortsetzung des Satzes -/
def arbvgMbSceGeltung254 (s : Sce) (stichtag : Datum) (zweiterTeil sitzInland eingetragen : Bool) (jeStaat antrag : List Nat) :
    Geltung :=
  if Datum.lt stichtag arbvgMbSceGeltungAb then .nichtInKraft
  else if jeStaat.length != antrag.length || (List.zipWith (fun n a => decide (n < a)) jeStaat antrag).any id ||
      arbvgMbSceFalschEingeordnet s then .unmoeglich
  else if !(zweiterTeil && sitzInland) then .nichtErfasst
  else if arbvgMbSceAbs1 s stichtag then .gilt
  else if arbvgMbSceNatuerlich s then
    if arbvgMbSce50 jeStaat then .gilt
    else if eingetragen && decide (jeStaat.sum ≤ 3 * antrag.sum) && decide (2 ≤ (antrag.filter (fun n => decide (0 < n))).length) then
      .gilt
    else .nochNicht
  else .nichtErfasst

/-! ## Begriffe, Organe, Verweisung auf den VI. Teil (§§ 255 bis 257) -/

/-- **§ 255 Abs 1:** Beteiligte juristische Personen je nach Gründungsart: bei der Neugründung die daran beteiligten Unternehmen,
    bei Verschmelzung die zu verschmelzenden, bei Umwandlung die umzuwandelnde Genossenschaft. Wirken natürliche Personen an der
    Gründung mit, zählen sie gleich wie juristische (§ 254 Abs 4).
    @key 10008329/p254/abs4/satz1
    @key 10008329/p254/abs4/satz2
    @key 10008329/p255/abs1/satz1
    @key 10008329/p255/abs1/satz2
    @key 10008329/p255/abs1/satz3
    @key 10008329/p255/abs1/z1
    @key 10008329/p255/abs1/z2
    @key 10008329/p255/abs1/z3 -/
def arbvgMbSceBeteiligte255 : Sce → Nat
  | .neugruendung p _ n => p + n
  | .verschmelzung g _ _ => g
  | .umwandlung _ _ => 1
  | .natuerliche j n => j + n

/-- **§ 255 Abs 2 bis 4:** Betroffen ist eine Tochter oder ein Betrieb einer beteiligten juristischen Person, die oder der bei der
    Gründung Tochter oder Betrieb der SCE werden soll; Tochter ist, worauf beherrschender Einfluss (§ 176) besteht. Ob das der Fall
    ist, ist Eingabe (`vonBeteiligter`).
    @nicht-modelliert 10008329/p255/abs2/satz1: Begriff der Tochtergesellschaft; der beherrschende Einfluss nach § 176 ist Eingabe
    @nicht-modelliert 10008329/p255/abs2/satz2: Fortsetzung des Satzes; die Beherrschung nach § 176 wird nicht gerechnet
    @key 10008329/p255/abs3
    @key 10008329/p255/abs4 -/
def arbvgMbSceBetroffen255 (vonBeteiligter : Wertung) (wirdTeilDerSce : Bool) : Wertung := und vonBeteiligter (ofBool wirdTeilDerSce)

/-- Ereignis, ab dem zur Errichtung des Verhandlungsgremiums aufgefordert werden muss. -/
inductive Aufforderung where
  /-- Spätestens an diesem Tag (rückwärts gerechnet, ohne Verschiebung). -/
  | spaetestens (tag : Nat)
  /-- Unmittelbar nach dem Antrag oder dem Erreichen der 50 Arbeitnehmer. -/
  | unmittelbarNachSchwelle
  /-- § 257 Abs 2 regelt den Fall nicht; nach Abs 1 gilt § 215 Abs 2. -/
  | nachP215
  /-- Unterzeichnung vor dem 18. August 2006: Den VII. Teil gab es nicht. -/
  | nichtInKraft
  deriving DecidableEq, Repr

/-- **§ 257 Abs 2:** Neugründung nach Abs 1 Z 1 oder Abs 2: mindestens vier Wochen vor Unterzeichnung der Satzung
    (`unterzeichnung`); Gründung nach Abs 3: unmittelbar nach Erreichen der Schwelle. `abs2Fall`: es liegt ein Fall des § 254 Abs 2
    vor (50 Arbeitnehmer in zwei Staaten).
    @key 10008329/p257/abs2/satz1
    @key 10008329/p257/abs2/z1
    @key 10008329/p257/abs2/z2
    @key 10008329/p257/abs2/s1
    @nicht-modelliert 10008329/p256/t1/satz1: Pflicht, ein Verhandlungsgremium einzusetzen und einen SCE-Betriebsrat oder ein anderes Verfahren zu schaffen; Einzelheiten nach dem VI. Teil
    @nicht-modelliert 10008329/p256/t1/satz2: Fortsetzung des Satzes
    @nicht-modelliert 10008329/p257/abs1/satz1: Verweis auf den VI. Teil mit Begriffsersetzungen
    @nicht-modelliert 10008329/p257/abs1/satz2: Fortsetzung des Satzes -/
def arbvgMbSceAufforderung257 (s : Sce) (abs2Fall : Bool) (unterzeichnung : Datum) : Aufforderung :=
  if Datum.lt unterzeichnung arbvgMbSceGeltungAb then .nichtInKraft else match s with
  | .neugruendung _ _ _ => .spaetestens (unterzeichnung.toTag - 28)
  | .natuerliche _ _ => if abs2Fall then .spaetestens (unterzeichnung.toTag - 28) else .unmittelbarNachSchwelle
  | .verschmelzung _ _ _ => .nachP215
  | .umwandlung _ _ => .nachP215

/-- Die für § 244 maßgebliche Gründungsform (Abs 1 und 4). -/
def arbvgMbSceForm : Sce → Gruendungsform
  | .neugruendung _ _ _ => .holding
  | .natuerliche _ _ => .holding
  | .verschmelzung _ _ _ => .verschmelzung
  | .umwandlung _ _ => .umwandlung

/-- Ob eine Minderung der Mitbestimmung die Zweidrittelmehrheit braucht. -/
inductive Mehrheit257 where
  /-- Zwei Drittel der Stimmen. -/
  | noetig
  /-- Keine besondere Mehrheit. -/
  | nichtNoetig
  /-- Bei der Umwandlung ist eine Minderung nicht zulässig (§ 221 Abs 3). -/
  | minderungAusgeschlossen
  /-- Unmögliche Zahlen. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- **§ 257 Abs 3:** Braucht eine Minderung der Mitbestimmung die Zweidrittelmehrheit? Bei Neugründung und den Fällen der Abs 2
    und 3 erst ab der Hälfte der Arbeitnehmer; bei Verschmelzung (§ 221 Abs 2 Z 1 sinngemäß) ab einem Viertel; bei Umwandlung ist
    eine Minderung ausgeschlossen (§ 221 Abs 3).
    @key 10008329/p257/abs3 -/
def arbvgMbSceBesondereMehrheit257 (s : Sce) (mitbestimmt gesamt : Nat) : Mehrheit257 :=
  if gesamt = 0 ∨ gesamt < mitbestimmt then .unmoeglich else
  match arbvgMbSceForm s with
  | .holding | .tochter => if arbvgMbAnteilErreicht 2 mitbestimmt gesamt then .noetig else .nichtNoetig
  | .verschmelzung => if arbvgMbAnteilErreicht 4 mitbestimmt gesamt then .noetig else .nichtNoetig
  | .umwandlung => .minderungAusgeschlossen

/-- **§ 257 Abs 4 (mit § 244 über Abs 1):** Mitbestimmung kraft Gesetzes in der SCE: bei Neugründung und den Fällen der Abs 2 und 3
    ab der Hälfte, darunter nur mit Beschluss; bei Verschmelzung und Umwandlung nach § 244.
    @key 10008329/p257/abs4/satz1
    @key 10008329/p257/abs4/satz2
    @key 10008329/p257/abs4/z1
    @key 10008329/p257/abs4/z2 -/
def arbvgMbSceMitbestimmung257 (s : Sce) (weg : Weg) (besteht : Bool) (erfasst gesamt : Nat) (beschluss : Bool) : Anwendung :=
  arbvgMbAnwendung244 (arbvgMbSceForm s) weg besteht erfasst gesamt beschluss

/-- **§ 257 Abs 5:** § 110 gilt über § 252 Abs 2 hinaus auch für jene Europäischen Genossenschaften, die nach § 254 nicht dem VII.
    Teil unterliegen. Für die anderen gilt § 110 nach § 252 Abs 2 sinngemäß nicht.
    @key 10008329/p257/abs5/satz1
    @key 10008329/p257/abs5/satz2 -/
def arbvgMbSceP110 (unterliegtTeil7 : Bool) : Bool := !unterliegtTeil7

/-- **§ 257 Abs 6:** Verlegt eine nicht dem VII. Teil unterliegende SCE mit Mitbestimmung ihren Sitz ins Inland, ist mindestens
    dasselbe Niveau zu gewährleisten. Verglichen wird der Anteil der Arbeitnehmervertreter als Bruch: Ein kleinerer Anteil genügt
    nicht (`nein`); ein gleicher oder größerer ist nur notwendig (`offen`). `none`: unmögliche Zahlen.
    @key 10008329/p257/abs6/satz1
    @key 10008329/p257/abs6/satz2 -/
def arbvgMbSceNiveau257 (neuZ neuN altZ altN : Nat) : Option Wertung :=
  if neuN = 0 ∨ altN = 0 ∨ neuN < neuZ ∨ altN < altZ then none
  else some (if neuZ * altN < altZ * neuN then nein else offen)

/-- **§ 257 Abs 7:** wie § 252 Abs 5 für die SCE (Ausnahme: Bestellung zu geschäftsführenden Direktoren nach § 25 Abs 1 SCE-Gesetz).
    @key 10008329/p257/abs7 -/
def arbvgMbSceEignungGilt (entsandtNachDiesemTeil geschaeftsfuehrenderDirektor : Bool) : Bool :=
  !entsandtNachDiesemTeil || geschaeftsfuehrenderDirektor

/-! ## Sätze -/

/-- **Satz (Abs 1):** Zwei juristische Personen aus zwei Rechtsordnungen; die Umwandlung braucht zwei volle Jahre. -/
theorem arbvg_mb_sce_gruendungsarten :
    arbvgMbSceAbs1 (.neugruendung 2 2 0) ⟨2026, 1, 1⟩ = true ∧ arbvgMbSceAbs1 (.neugruendung 2 1 0) ⟨2026, 1, 1⟩ = false ∧
    arbvgMbSceAbs1 (.neugruendung 1 2 0) ⟨2026, 1, 1⟩ = false ∧ arbvgMbSceAbs1 (.verschmelzung 2 2 true) ⟨2026, 1, 1⟩ = true ∧
    arbvgMbSceAbs1 (.verschmelzung 2 2 false) ⟨2026, 1, 1⟩ = false ∧
    arbvgMbSceAbs1 (.verschmelzung 2 1 true) ⟨2026, 1, 1⟩ = false ∧
    arbvgMbSceAbs1 (.umwandlung true ⟨2024, 1, 1⟩) ⟨2026, 1, 1⟩ = true ∧
    arbvgMbSceAbs1 (.umwandlung true ⟨2024, 1, 2⟩) ⟨2026, 1, 1⟩ = false ∧
    arbvgMbSceAbs1 (.umwandlung false ⟨2020, 1, 1⟩) ⟨2026, 1, 1⟩ = false := by decide +kernel

/-- **Satz (50 Arbeitnehmer):** 50 in zwei Staaten genügt, 49 nicht, 60 in nur einem Staat nicht. -/
theorem arbvg_mb_sce_50 :
    arbvgMbSce50 [49, 1] = true ∧ arbvgMbSce50 [48, 1] = false ∧ arbvgMbSce50 [60, 0] = false ∧ arbvgMbSce50 [60] = false := by
  decide

/-- **Satz (Abs 3):** Nach der Eintragung genügt ein Drittel aus zwei Staaten; vorher, knapp darunter oder aus nur einem Staat
    noch nicht. -/
theorem arbvg_mb_sce_antrag :
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30, 0] [10, 0] = .nochNicht ∧
    arbvgMbSceGeltung254 (.natuerliche 1 5) ⟨2026, 1, 1⟩ true true true [30, 3] [10, 1] = .gilt ∧
    arbvgMbSceGeltung254 (.natuerliche 1 5) ⟨2026, 1, 1⟩ true true false [30, 3] [10, 1] = .nochNicht ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30, 3] [9, 1] = .nochNicht ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true false [30, 20] [0, 0] = .gilt ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true false true [30, 20] [0, 0] = .nichtErfasst ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ false true true [30, 20] [0, 0] = .nichtErfasst ∧
    arbvgMbSceGeltung254 (.natuerliche 2 5) ⟨2026, 1, 1⟩ true true true [30, 20] [0, 0] = .unmoeglich ∧
    arbvgMbSceGeltung254 (.neugruendung 2 2 1) ⟨2026, 1, 1⟩ true true false [1] [0] = .gilt := by decide

/-- **Satz (Anträge je Staat):** Mehr Antragende als Beschäftigte in einem Staat oder eine andere Zahl der Staaten: keine
    Entscheidung. -/
theorem arbvg_mb_sce_antrag_unmoeglich :
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30, 0] [10, 10] = .unmoeglich ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30, 3] [10] = .unmoeglich ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30] [10, 1] = .unmoeglich ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [3, 3] [3, 3] = .gilt := by decide

/-- **Satz (Begriffe):** Beteiligte je Gründungsart und betroffene Einheiten. -/
theorem arbvg_mb_sce_begriffe :
    arbvgMbSceBeteiligte255 (.neugruendung 3 2 0) = 3 ∧ arbvgMbSceBeteiligte255 (.neugruendung 2 2 3) = 5 ∧ arbvgMbSceBeteiligte255 (.verschmelzung 2 2 true) = 2 ∧
    arbvgMbSceBeteiligte255 (.umwandlung true ⟨2020, 1, 1⟩) = 1 ∧
    arbvgMbSceBeteiligte255 (.natuerliche 1 5) = 6 ∧ arbvgMbSceBetroffen255 ja true = ja ∧
    arbvgMbSceBetroffen255 ja false = nein ∧ arbvgMbSceBetroffen255 offen true = offen := by decide

/-- **Satz (Aufforderung):** Bei Unterzeichnung am 29. Jänner 2026 spätestens am 1. Jänner (Feiertag, nicht verschoben); in den
    Fällen des Abs 3 unmittelbar nach der Schwelle. -/
theorem arbvg_mb_sce_aufforderung :
    arbvgMbSceAufforderung257 (.neugruendung 2 2 0) false ⟨2026, 1, 29⟩ = .spaetestens (Datum.toTag ⟨2026, 1, 1⟩) ∧
    arbvgMbSceAufforderung257 (.natuerliche 0 5) true ⟨2026, 1, 29⟩ = .spaetestens (Datum.toTag ⟨2026, 1, 1⟩) ∧
    arbvgMbSceAufforderung257 (.neugruendung 2 2 0) false ⟨2006, 8, 17⟩ = .nichtInKraft ∧
    arbvgMbSceAufforderung257 (.neugruendung 2 2 0) false ⟨2006, 8, 18⟩ = .spaetestens (Datum.toTag ⟨2006, 7, 21⟩) ∧
    arbvgMbSceAufforderung257 (.natuerliche 0 5) false ⟨2026, 1, 29⟩ = .unmittelbarNachSchwelle ∧
    arbvgMbSceAufforderung257 (.umwandlung true ⟨2020, 1, 1⟩) false ⟨2026, 1, 29⟩ = .nachP215 ∧
    arbvgMbSceAufforderung257 (.verschmelzung 2 2 true) false ⟨2026, 1, 29⟩ = .nachP215 := by decide +kernel

/-- **Satz (Hälfte statt Viertel):** Bei der Neugründung genügt erst die Hälfte (299 von 600 nur mit Beschluss), bei der
    Verschmelzung schon ein Viertel; die besondere Mehrheit ebenso. -/
theorem arbvg_mb_sce_schwellen :
    arbvgMbSceMitbestimmung257 (.neugruendung 2 2 0) .vereinbart true 300 600 false = .angewendet ∧
    arbvgMbSceMitbestimmung257 (.neugruendung 2 2 0) .vereinbart true 299 600 false = .nichtAngewendet ∧
    arbvgMbSceMitbestimmung257 (.neugruendung 2 2 0) .vereinbart true 299 600 true = .angewendet ∧
    arbvgMbSceMitbestimmung257 (.verschmelzung 2 2 true) .vereinbart true 150 600 false = .angewendet ∧
    arbvgMbSceMitbestimmung257 (.umwandlung true ⟨2020, 1, 1⟩) .vereinbart true 1 600 false = .angewendet ∧
    arbvgMbSceBesondereMehrheit257 (.natuerliche 0 5) 299 600 = .nichtNoetig ∧
    arbvgMbSceBesondereMehrheit257 (.natuerliche 0 5) 300 600 = .noetig ∧
    arbvgMbSceBesondereMehrheit257 (.verschmelzung 2 2 true) 150 600 = .noetig ∧
    arbvgMbSceBesondereMehrheit257 (.verschmelzung 2 2 true) 149 600 = .nichtNoetig ∧
    arbvgMbSceBesondereMehrheit257 (.umwandlung true ⟨2020, 1, 1⟩) 600 600 = .minderungAusgeschlossen := by decide

/-- **Satz (§ 110, Niveau, Eignung):** § 110 nur außerhalb des VII. Teiles; ein kleinerer Anteil genügt nicht (1/3 auf 1/4), ein gleicher oder
    größerer ist nur notwendig; Eignungserfordernisse nur für geschäftsführende Direktoren. -/
theorem arbvg_mb_sce_niveau :
    arbvgMbSceP110 true = false ∧ arbvgMbSceP110 false = true ∧ arbvgMbSceNiveau257 1 3 1 3 = some offen ∧
    arbvgMbSceNiveau257 1 4 1 3 = some nein ∧ arbvgMbSceNiveau257 2 5 1 3 = some offen ∧ arbvgMbSceEignungGilt true false = false ∧
    arbvgMbSceEignungGilt true true = true ∧ arbvgMbSceEignungGilt false false = true := by decide

/-- **Satz (Ränder):** Eine einzige Genossenschaft verschmilzt nicht; eine natürliche Person genügt, keine nicht; unmögliche
    Zahlen und die Zeit vor dem 18. August 2006 werden nicht entschieden. -/
theorem arbvg_mb_sce_raender :
    arbvgMbSceAbs1 (.verschmelzung 1 2 true) ⟨2026, 1, 1⟩ = false ∧ arbvgMbSceNatuerlich (.natuerliche 0 1) = true ∧
    arbvgMbSceNatuerlich (.natuerliche 0 0) = false ∧ arbvgMbSceNatuerlich (.neugruendung 2 2 0) = false ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [3] [4] = .unmoeglich ∧
    arbvgMbSceGeltung254 (.neugruendung 2 1 0) ⟨2026, 1, 1⟩ true true true [60, 60] [0, 0] = .nichtErfasst ∧
    arbvgMbSceGeltung254 (.neugruendung 2 2 0) ⟨2006, 8, 17⟩ true true true [1] [0] = .nichtInKraft ∧
    arbvgMbSceGeltung254 (.neugruendung 2 2 0) ⟨2006, 8, 18⟩ true true false [1] [0] = .gilt ∧
    arbvgMbSceBesondereMehrheit257 (.neugruendung 2 2 0) 2 1 = .unmoeglich ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [2, 1] [2, 1] = .gilt ∧
    arbvgMbSceBesondereMehrheit257 (.neugruendung 2 2 0) 1 1 = .noetig ∧ arbvgMbSceNiveau257 1 1 1 1 = some offen ∧
    arbvgMbSceNiveau257 1 0 1 3 = none ∧ arbvgMbSceNiveau257 1 3 4 3 = none := by decide +kernel

end AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254
