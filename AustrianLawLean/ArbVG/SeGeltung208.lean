import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Europäische Gesellschaft: Für wen gelten die Regeln zur Arbeitnehmerbeteiligung? (§§ 208 bis 214 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 208 (`NOR40053861`), § 209 (`NOR40053862`), § 210 (`NOR40053863`), § 211 (`NOR40053864`), § 212 (`NOR40053865`), § 213 (`NOR40053866`), § 214 (`NOR40053867`).

Der VI. Teil (BGBl. I Nr. 82/2004, in Kraft seit 8. Oktober 2004, § 272 Abs 16 ArbVG) setzt die Richtlinie 2001/86/EG um.
Eine Europäische Gesellschaft (SE) entsteht durch Verschmelzung, als Holding, als Tochtergesellschaft oder durch Umwandlung.
Ein österreichisches SE-Gesetz (Gesellschaftsrecht) ist im Bestand dieser Sammlung nicht modelliert.

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 208 ArbVG** (`NOR40053861`):
  * § 208: „Die Bestimmungen des VI. Teiles gelten für Unternehmen, die unter den II. Teil fallen und nach der in der Verordnung (EG) Nr. 2157/2001 vom 8. Oktober 2001 über das Statut der Europäischen Gesellschaft (SE) vorgesehenen Rechtsform gegründet oder geführt werden und ihren Sitz im Inland haben oder haben werden.“
* **§ 209 ArbVG** (`NOR40053862`):
  * § 209: „Für die Pflicht der beteiligten Gesellschaften im Inland zur Zusammenarbeit mit den Organen der Arbeitnehmerschaft gemäß § 214 Z 1, die Pflicht zur Bekanntgabe der Informationen gemäß § 215 Abs. 3, die Ermittlung der Zahl der im Inland beschäftigten Arbeitnehmer (§ 215 Abs. 4), die Entsendung der österreichischen Mitglieder in das besondere Verhandlungsgremium (§§ 217, 218), in den SE-Betriebsrat (§ 234) und in den Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft (§ 247), die Beendigung ihrer Mitgliedschaft zum besonderen Verhandlungsgremium (§ 223 Abs. 2), zum SE-Betriebsrat (§ 237 Abs. 5) und im Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft (§ 247 Abs. 4) sowie die für sie geltende Verschwiegenheitspflicht (§ 250) und die für sie geltenden Schutzbestimmungen (§ 251) gelten die Bestimmungen des VI. Teiles auch dann, wenn der Sitz der Europäischen Gesellschaft nicht im Inland liegt oder liegen wird.“
* **§ 210 ArbVG** (`NOR40053863`):
  * § 210 Abs 1: „Unter beteiligten Gesellschaften im Sinne des VI. Teiles sind die unmittelbar an der Gründung einer Europäischen Gesellschaft beteiligten Unternehmen zu verstehen. Dies sind im Falle der“
  * § 210 Abs 1 Z 1: „Verschmelzung die zu verschmelzenden Unternehmen;“
  * § 210 Abs 1 Z 2: „Gründung einer Holdinggesellschaft die diese gründenden Unternehmen;“
  * § 210 Abs 1 Z 3: „Gründung einer Tochtergesellschaft die diese gründenden Unternehmen;“
  * § 210 Abs 1 Z 4: „Umwandlung das umzuwandelnde Unternehmen.“
  * § 210 Abs 2: „Unter Tochtergesellschaft im Sinne des VI. Teiles ist ein Unternehmen zu verstehen, auf das ein anderes Unternehmen einen beherrschenden Einfluss im Sinne des § 176 ausübt.“
  * § 210 Abs 3: „Unter betroffener Tochtergesellschaft ist eine Tochtergesellschaft einer beteiligten Gesellschaft zu verstehen, die bei der Gründung einer Europäischen Gesellschaft zu deren Tochtergesellschaft werden soll.“
  * § 210 Abs 4: „Unter betroffenem Betrieb ist ein Betrieb einer beteiligten Gesellschaft zu verstehen, der bei der Gründung einer Europäischen Gesellschaft zu deren Betrieb werden soll.“
* **§ 211 ArbVG** (`NOR40053864`):
  * § 211: „In den Unternehmen, die die Voraussetzungen des § 208 erfüllen, ist nach Maßgabe der Bestimmungen des VI. Teiles ein besonderes Verhandlungsgremium einzusetzen sowie ein SE-Betriebsrat zu errichten oder ein anderes Verfahren zur Beteiligung der Arbeitnehmer zu schaffen.“
* **§ 212 ArbVG** (`NOR40053865`):
  * § 212 Abs 1: „Das Recht der Arbeitnehmer auf Beteiligung in der Europäischen Gesellschaft umfasst alle Verfahren, durch die die Arbeitnehmervertreter auf die Beschlussfassung in der Europäischen Gesellschaft Einfluss nehmen können. Insbesondere beinhaltet das Recht der Arbeitnehmer auf Beteiligung das Recht auf Unterrichtung, das Recht auf Anhörung und, nach Maßgabe der Bestimmungen des VI. Teiles, das Recht auf Mitbestimmung.“
  * § 212 Abs 2: „Unter Unterrichtung im Sinne des VI. Teiles ist die Unterrichtung des Organs zur Vertretung der Arbeitnehmer oder der Arbeitnehmervertreter durch das zuständige Organ der Europäischen Gesellschaft über alle Angelegenheiten zu verstehen, die diese selbst oder eine ihrer Tochtergesellschaften oder einen ihrer Betriebe in einem anderen Mitgliedstaat betreffen oder die über die Befugnisse der Entscheidungsorgane auf der Ebene des einzelnen Mitgliedstaates hinausgehen. Zeitpunkt, Form und Inhalt der Unterrichtung müssen den Arbeitnehmervertretern eine eingehende Prüfung der möglichen Auswirkungen und gegebenenfalls die Vorbereitung von Anhörungen mit dem zuständigen Organ der Europäischen Gesellschaft ermöglichen.“
  * § 212 Abs 3: „Unter Anhörung im Sinn des VI. Teiles ist der Meinungsaustausch und die Einrichtung eines Dialogs zwischen dem Organ zur Vertretung der Arbeitnehmer oder den Arbeitnehmervertretern und dem zuständigen Organ der Europäischen Gesellschaft zu verstehen. Zeitpunkt, Form und Inhalt der Anhörung müssen den Arbeitnehmervertretern auf der Grundlage der erfolgten Unterrichtung eine Stellungnahme zu den geplanten Maßnahmen des zuständigen Organs ermöglichen, die im Rahmen des Entscheidungsprozesses innerhalb der Europäischen Gesellschaft berücksichtigt werden kann.“
  * § 212 Abs 4: „Unter Mitbestimmung im Sinn des VI. Teiles ist die Einflussnahme des Organs zur Vertretung der Arbeitnehmer oder der Arbeitnehmervertreter auf alle Angelegenheiten der Europäischen Gesellschaft durch die Wahrnehmung des Rechts zu verstehen, einen Teil der Mitglieder des Aufsichts- oder des Verwaltungsrates der Europäischen Gesellschaft zu wählen oder zu bestellen oder einen Teil oder alle Mitglieder des Aufsichts- oder Verwaltungsrates der Europäischen Gesellschaft zu empfehlen oder abzulehnen.“
* **§ 213 ArbVG** (`NOR40053866`):
  * § 213: „Die jeweils zuständigen Leitungs- oder Verwaltungsorgane der beteiligten Gesellschaften haben“
  * § 213 Z 1: „die für die Einsetzung eines besonderen Verhandlungsgremiums sowie“
  * § 213 Z 2: „die für die Errichtung eines SE-Betriebsrates oder die Schaffung eines Verfahrens zur Unterrichtung und Anhörung der Arbeitnehmer“
  * § 213 Schlussteil: „notwendigen Voraussetzungen zu schaffen und die erforderlichen Mittel bereit zu stellen.“
* **§ 214 ArbVG** (`NOR40053867`):
  * § 214: „Die Organe der Arbeitnehmerschaft (§ 211) und die jeweils zuständigen Leitungs- und Verwaltungsorgane“
  * § 214 Z 1: „der beteiligten Gesellschaften bzw.“
  * § 214 Z 2: „der Europäischen Gesellschaft“
  * § 214 Schlussteil: „haben mit dem Willen zur Verständigung unter Beachtung ihrer jeweiligen Rechte und gegenseitigen Verpflichtungen zusammenzuarbeiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen des RIS (Justiz) am 26. Dezember 2026, je Norm ‚ArbVG §208‘ bis ‚ArbVG §214‘: ein Treffer (§ 210), sonst keiner.
Der eine Treffer (RW0000481, `ECLI:AT:OLG0009:1995:RW0000481`, OLG Wien, 1995) ist älter als der VI. Teil und betrifft die Suspendierung eines
Betriebsratsmitglieds, nicht die SE; er wird nicht verwendet. Suchworte ohne Verknüpfung ‚SE-Betriebsrat‘ (Justiz,
Rechtssätze und Entscheidungstexte; VwGH, Entscheidungstexte): je 0 Treffer. ‚besonderes Verhandlungsgremium‘,
‚Societas Europaea Betriebsrat‘ und ‚Arbeitnehmerbeteiligung Europäische Gesellschaft‘ (Justiz, Entscheidungstexte):
je 0 Treffer. ‚SE-Betriebsrat‘ beim VfGH (Entscheidungstexte): 1 Treffer (V72/11, `ECLI:AT:VFGH:2012:V72.2011`, 30. Juni 2012), er betrifft § 53
Abs 2 der Betriebsrats-Geschäftsordnung 1974 und wird nicht verwendet. Entscheidungen der Schlichtungsstellen und des
Bundeseinigungsamts nicht abgefragt.

## Befunde

* **Der Sitz entscheidet nicht über alles (`arbvg_se_ausland_nur_genannte`).** Liegt der Sitz der SE nicht im Inland, gilt der
  VI. Teil für die in § 209 genannten Pflichten und Entsendungen österreichischer Mitglieder trotzdem. Zu allem anderen ordnet
  das Gesetz die Geltung nicht an.

**Annahmen:** Die Merkmale der Geltung (II. Teil, Rechtsform, Sitz im Inland) sind Eingaben. § 208 verweist auf den II. Teil
(Betriebsverfassung); ob ein Unternehmen darunter fällt, entscheidet `ArbVG.Betriebsbegriff33` bzw. der Aufrufer.

## Nicht modelliert

* @nicht-modelliert p211: Programmsatz, der die Gremien nennt; Errichtung, Zusammensetzung und Entstehung stehen in den §§ 215 bis 238.
* @nicht-modelliert p213: Pflicht der Leitungsorgane, die ‚notwendigen‘ Voraussetzungen und ‚erforderlichen‘ Mittel bereitzustellen; die
  einzelnen Kostenfolgen stehen in §§ 224 und 238, eine eigene Zahl, Frist oder Ausnahme nennt die Bestimmung nicht.
* @nicht-modelliert p214: Verhaltensgebot der Zusammenarbeit ‚mit dem Willen zur Verständigung‘ ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 208 bis 214 ArbVG (SE: Geltungsbereich, auch bei Sitz im Ausland, beteiligte Gesellschaften, Unterrichtung, Anhörung, Mitbestimmung) | `arbvg_se_geltung_inland`, `arbvg_se_ausland_nur_genannte`, `arbvg_se_beteiligte_je_gruendungsform`

namespace AustrianLawLean.ArbVG.SeGeltung208

/-- Seit diesem Tag gilt der VI. Teil (§ 272 Abs 16 ArbVG). Davor gibt kein Modul dieses Pakets eine Antwort. -/
def seGeltungAb : AustrianLawLean.Grundlagen.Datum := ⟨2004, 10, 8⟩

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Merkmale eines Unternehmens für § 208. -/
structure SeUnternehmen where
  /-- Das Unternehmen fällt unter den II. Teil des ArbVG. -/
  unterZweitenTeil : Wertung := offen
  /-- Es wird nach der in der Verordnung (EG) Nr. 2157/2001 vorgesehenen Rechtsform (SE) gegründet oder geführt. -/
  seRechtsform : Wertung := offen
  /-- Sein Sitz ist im Inland oder wird dort sein. -/
  sitzImInland : Wertung := offen

/-- **§ 208:** Gilt der VI. Teil für das Unternehmen?
    @key p208 -/
def seGeltung (u : SeUnternehmen) : Wertung := und u.unterZweitenTeil (und u.seRechtsform u.sitzImInland)

/-- Die Regeln, die § 209 auch bei Sitz im Ausland anwendet, und eine Restgruppe. -/
inductive SeRegel where
  /-- Zusammenarbeit der beteiligten Gesellschaften im Inland mit den Organen der Arbeitnehmerschaft (§ 214 Z 1). -/
  | zusammenarbeit214
  /-- Bekanntgabe der Informationen (§ 215 Abs 3). -/
  | informationen215
  /-- Ermittlung der Zahl der im Inland beschäftigten Arbeitnehmer (§ 215 Abs 4). -/
  | arbeitnehmerzahl215
  /-- Entsendung der österreichischen Mitglieder in das besondere Verhandlungsgremium (§§ 217, 218). -/
  | entsendungGremium
  /-- Entsendung in den SE-Betriebsrat (§ 234). -/
  | entsendungSeBetriebsrat
  /-- Entsendung in den Aufsichts- oder Verwaltungsrat (§ 247). -/
  | entsendungAufsichtsrat
  /-- Ende der Mitgliedschaft im Verhandlungsgremium (§ 223 Abs 2). -/
  | endeMitgliedschaftGremium
  /-- Ende der Mitgliedschaft im SE-Betriebsrat (§ 237 Abs 5). -/
  | endeMitgliedschaftSeBetriebsrat
  /-- Ende der Mitgliedschaft im Aufsichts- oder Verwaltungsrat (§ 247 Abs 4). -/
  | endeMitgliedschaftAufsichtsrat
  /-- Verschwiegenheitspflicht (§ 250). -/
  | verschwiegenheit250
  /-- Schutzbestimmungen (§ 251). -/
  | schutz251
  /-- Jede andere Regel des VI. Teiles. -/
  | sonstige
  deriving DecidableEq

/-- Ergebnis zur Geltung einer Regel. -/
inductive Regelgeltung where
  /-- Die Regel gilt. -/
  | gilt
  /-- Das Gesetz ordnet ihre Geltung nicht an. -/
  | nichtAngeordnet
  deriving DecidableEq

/-- **§ 209:** Gilt die Regel, je nachdem ob der Sitz der SE im Inland liegt? Bei Sitz im Inland gilt § 208, bei Sitz im Ausland
    nur, was § 209 nennt. Die übrigen Merkmale des § 208 sind hier vorausgesetzt.
    @key p209 -/
def seRegelGilt (sitzImInland : Bool) (r : SeRegel) : Regelgeltung :=
  if sitzImInland then .gilt
  else match r with
    | .sonstige => .nichtAngeordnet
    | _ => .gilt

/-- Gründungsform einer Europäischen Gesellschaft (§ 210 Abs 1 Z 1 bis 4). -/
inductive Gruendungsform where
  /-- Verschmelzung. -/
  | verschmelzung
  /-- Gründung einer Holdinggesellschaft. -/
  | holding
  /-- Gründung einer Tochtergesellschaft. -/
  | tochter
  /-- Umwandlung. -/
  | umwandlung
  deriving DecidableEq

/-- Rolle eines Unternehmens bei der Gründung. -/
inductive Gruendungsrolle where
  /-- Ein zu verschmelzendes Unternehmen. -/
  | zuVerschmelzend
  /-- Ein gründendes Unternehmen. -/
  | gruendend
  /-- Das umzuwandelnde Unternehmen. -/
  | umzuwandelnd
  /-- Kein unmittelbar an der Gründung beteiligtes Unternehmen. -/
  | keine
  deriving DecidableEq

/-- **§ 210 Abs 1:** Ist das Unternehmen in dieser Rolle eine ‚beteiligte Gesellschaft‘?
    @key p210/abs1 -/
def seBeteiligte : Gruendungsform → Gruendungsrolle → Bool
  | .verschmelzung, .zuVerschmelzend => true
  | .holding, .gruendend => true
  | .tochter, .gruendend => true
  | .umwandlung, .umzuwandelnd => true
  | _, _ => false

/-- **§ 210 Abs 2 und 3:** Betroffene Tochtergesellschaft ist eine Tochter einer beteiligten Gesellschaft (diese übt einen
    beherrschenden Einfluss iSd § 176 aus), die bei der Gründung Tochter der SE werden soll.
    @key p210/abs2
    @key p210/abs3 -/
def seBetroffeneTochter (beherrschenderEinflussEinerBeteiligten : Wertung) (wirdTochterDerSe : Bool) : Wertung :=
  und beherrschenderEinflussEinerBeteiligten (ofBool wirdTochterDerSe)

/-- **§ 210 Abs 4:** Betroffener Betrieb ist ein Betrieb einer beteiligten Gesellschaft, der Betrieb der SE werden soll.
    @key p210/abs4 -/
def seBetroffenerBetrieb (betriebEinerBeteiligten wirdBetriebDerSe : Bool) : Bool := betriebEinerBeteiligten && wirdBetriebDerSe

/-- Formen der Beteiligung (§ 212 Abs 1 Satz 2). -/
inductive Beteiligungsform where
  /-- Recht auf Unterrichtung. -/
  | unterrichtung
  /-- Recht auf Anhörung. -/
  | anhoerung
  /-- Mitbestimmung (nach Maßgabe des VI. Teiles). -/
  | mitbestimmung
  deriving DecidableEq

/-- **§ 212 Abs 1:** Ist die Form in jedem Fall Teil des Beteiligungsrechts? Bei der Mitbestimmung entscheidet die Maßgabe
    des VI. Teiles (§ 244: Paket 7), hier `offen`.
    @key p212/abs1 -/
def seBeteiligungUmfasst : Beteiligungsform → Wertung
  | .unterrichtung => ja
  | .anhoerung => ja
  | .mitbestimmung => offen

/-- **§ 212 Abs 2 Satz 2:** Gegenstand der Unterrichtung: Angelegenheiten der SE selbst, einer Tochter oder eines Betriebs in einem
    anderen Mitgliedstaat, oder Angelegenheiten, die über die Befugnisse der Organe in einem einzelnen Staat hinausgehen.
    @key p212/abs2/satz1
    @key p212/abs2/satz2 -/
def seUnterrichtungGegenstand (betrifftSeSelbst betrifftTochterOderBetriebAnderswo uebersteigtBefugnisse : Bool) : Bool :=
  betrifftSeSelbst || betrifftTochterOderBetriebAnderswo || uebersteigtBefugnisse

/-- **§ 212 Abs 2 Satz 3 und Abs 3 Satz 3:** Zeitpunkt, Form und Inhalt müssen die Prüfung bzw. eine Stellungnahme ermöglichen.
    Alle drei Merkmale sind Wertungen.
    @key p212/abs2/satz3
    @key p212/abs3 -/
def seOrdnungsgemaess (zeitpunkt form inhalt : Wertung) : Wertung := und zeitpunkt (und form inhalt)

/-- Arten der Einflussnahme auf die Organe der SE. -/
inductive Einflussart where
  /-- Ein Teil der Mitglieder wird gewählt oder bestellt. -/
  | waehltTeil
  /-- Die Bestellung eines Teils oder aller Mitglieder wird empfohlen oder abgelehnt. -/
  | empfiehltOderLehntAb
  /-- Sonstiges (etwa Beratung). -/
  | sonstige
  deriving DecidableEq

/-- **§ 212 Abs 4:** Ist das Mitbestimmung?
    @key p212/abs4 -/
def seIstMitbestimmung : Einflussart → Bool
  | .waehltTeil => true
  | .empfiehltOderLehntAb => true
  | .sonstige => false

/-! ## Grenzfälle -/

/-- **Satz (§ 208):** Alle drei Merkmale: ja. Fehlt eines feststehend, nein, auch wenn ein anderes offen ist. -/
theorem arbvg_se_geltung_inland :
    seGeltung ⟨ja, ja, ja⟩ = ja ∧ seGeltung ⟨ja, ja, nein⟩ = nein ∧ seGeltung ⟨nein, offen, offen⟩ = nein ∧
    seGeltung ⟨ja, offen, ja⟩ = offen := by decide

/-- **Satz (§ 209):** Bei Sitz im Ausland gilt jede genannte Regel, die Restgruppe nicht; bei Sitz im Inland auch sie. -/
theorem arbvg_se_ausland_nur_genannte (r : SeRegel) :
    (seRegelGilt false r = .gilt ↔ r ≠ .sonstige) ∧ seRegelGilt true r = .gilt := by
  cases r <;> simp [seRegelGilt]

/-- **Satz (§ 210 Abs 1):** Je Gründungsform ist genau eine Rolle beteiligte Gesellschaft. -/
theorem arbvg_se_beteiligte_je_gruendungsform :
    seBeteiligte .verschmelzung .zuVerschmelzend = true ∧ seBeteiligte .holding .gruendend = true ∧
    seBeteiligte .tochter .gruendend = true ∧ seBeteiligte .umwandlung .umzuwandelnd = true ∧
    seBeteiligte .verschmelzung .gruendend = false ∧ seBeteiligte .holding .zuVerschmelzend = false ∧
    seBeteiligte .umwandlung .gruendend = false ∧ seBeteiligte .tochter .keine = false := by decide

/-- **Satz (§ 210 Abs 2 bis 4):** Betroffen ist nur, was Tochter bzw. Betrieb der SE werden soll. -/
theorem arbvg_se_betroffene :
    seBetroffeneTochter ja true = ja ∧ seBetroffeneTochter ja false = nein ∧ seBetroffeneTochter offen true = offen ∧
    seBetroffenerBetrieb true true = true ∧ seBetroffenerBetrieb false true = false ∧
    seBetroffenerBetrieb true false = false := by decide

/-- **Satz (§ 212 Abs 1 bis 3):** Unterrichtung und Anhörung gehören immer dazu; eine Angelegenheit, die weder die SE selbst,
    noch anderswo Liegendes berührt und nicht über die Befugnisse eines Staates hinausgeht, ist kein Gegenstand; Form und
    Zeitpunkt allein machen die Unterrichtung nicht ordnungsgemäß, wenn der Inhalt nicht reicht. -/
theorem arbvg_se_unterrichtung_grenzen :
    seBeteiligungUmfasst .unterrichtung = ja ∧ seBeteiligungUmfasst .anhoerung = ja ∧ seBeteiligungUmfasst .mitbestimmung = offen ∧
    seUnterrichtungGegenstand true false false = true ∧ seUnterrichtungGegenstand false true false = true ∧
    seUnterrichtungGegenstand false false true = true ∧ seUnterrichtungGegenstand false false false = false ∧
    seOrdnungsgemaess ja ja nein = nein ∧ seOrdnungsgemaess ja ja ja = ja ∧ seOrdnungsgemaess offen ja ja = offen := by decide

/-- **Satz (§ 212 Abs 4):** Wählen oder empfehlen ist Mitbestimmung, bloße Beratung nicht. -/
theorem arbvg_se_mitbestimmung :
    seIstMitbestimmung .waehltTeil = true ∧ seIstMitbestimmung .empfiehltOderLehntAb = true ∧
    seIstMitbestimmung .sonstige = false := by decide

end AustrianLawLean.ArbVG.SeGeltung208
