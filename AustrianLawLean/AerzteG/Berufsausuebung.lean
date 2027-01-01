import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Begriffe, ärztlicher Beruf und Berufsvorbehalt (§§ 1 bis 3b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 1 (`NOR40260656`), § 2 (`NOR40253527`), § 3 (`NOR40260657`), § 3a (`NOR40179646`), § 3b (`NOR40203543`).
Geltung: § 1 und § 3 Abs 1 und 4 in dieser Fassung seit 1. Juni 2026 (§ 263 Abs 3); für frühere Tage rechnet das Modul
nicht.

Zitate:
* **§ 2 Abs 2 ÄrzteG:** „Die Ausübung des ärztlichen Berufes umfaßt jede auf medizinisch-wissenschaftlichen Erkenntnissen
  begründete Tätigkeit, die unmittelbar am Menschen oder mittelbar für den Menschen ausgeführt wird, insbesondere“ […].
* **§ 2 Abs 3:** „Jeder zur selbständigen Ausübung des Berufes berechtigte Arzt ist befugt, ärztliche Zeugnisse
  auszustellen und ärztliche Gutachten zu erstatten.“
* **§ 3 Abs 3:** „sind lediglich zur unselbstständigen Ausübung der im § 2 Abs. 2 und 3 umschriebenen Tätigkeiten im
  Rahmen“ […] „unter Anleitung und Aufsicht der ausbildenden Ärztinnen/Ärzte berechtigt.“
* **§ 3 Abs 4:** „Anderen als den in den § 1 Z 1 Genannten ist jede Ausübung des ärztlichen Berufes verboten.“

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Rechtssätze). Justiz: Die Norm heißt im RIS hier „ÄrzteG §N“; unter „ÄrzteG 1998 §N“ gibt es zu
§§ 1 bis 3b keine Treffer. Zu § 2 gibt es 14 Rechtssätze (zehn gelesen), zu § 1 sieben.
* **OGH RS0116754** (4 Ob 70/02a, 4 Ob 166/03w, `ECLI:AT:OGH0002:2002:RS0116754`): »Die Erstellung einer Diagnose ist eine
  Ärzten vorbehaltene Tätigkeit. Bestrahlungen mit einer Mineralienlampe oder das Auflegen von Blütenessenzen ohne
  vorangehende Diagnose für sich allein ist hingegen keine auf medizinisch-wissenschaftlichen Erkenntnissen begründete
  Tätigkeit iSd §2 Abs2 Z3 ÄrzteG.«
* **OGH RS0119587** (4 Ob 217/04x, 4 Ob 252/15k, `ECLI:AT:OGH0002:2004:RS0119587`): »Eine auf medizinisch-wissenschaftlichen
  Erkenntnissen gegründete Tätigkeit wird ausgeübt, wenn die angewandte Methode ein gewisses Mindestmaß an Rationalität
  aufweist und für ihre Durchführung das typischerweise durch das Medizinstudium vermittelte umfassende Wissen erforderlich
  ist.«
* **OGH RS0121497** (4 Ob 151/06v, 4 Ob 155/10p, `ECLI:AT:OGH0002:2006:RS0121497`) zur Irisdiagnose: Maßgebend ist »nicht der
  Eindruck nach außen, sondern das objektiv zu bestimmende Wissenschaftlichkeitskriterium«.
* **VwGH Ro 2017/11/0018** (`ECLI:AT:VWGH:2018:RO2017110018.J03`) zu einer „Energieübertragung“ durch Streichen mit den
  Händen: kein Hinweis darauf, dass dafür das typischerweise durch ein Medizinstudium vermittelte Wissen erforderlich ist
  »oder diese Methode ein Mindestmaß an Rationalität aufweist«.
* **VwGH Ra 2018/11/0042** (`ECLI:AT:VWGH:2020:RA2018110042.L01`): Turnusärzte sind auch Ärzte in Ausbildung zum Facharzt,
  »selbst wenn Letztere bereits eine selbständige Berufsausübungsberechtigung als Arzt für Allgemeinmedizin erworben haben«.
* **VwGH Ra 2026/11/0012** (`ECLI:AT:VWGH:2026:RA2026110012.L08`): »Diese Aufzählung ist demonstrativ und nicht taxativ«;
  ärztliche Tätigkeiten sind auch solche, die den aufgezählten vergleichbar sind.

## Spannungen

Keine.

## Befunde

* **Ohne Aufsicht nur an einer Abteilung (`aerzteg_turnus_zwei_abteilungen`):** Ein Turnusarzt darf ohne Aufsicht auch
  vorübergehend nicht für mehr als eine Abteilung gleichzeitig tätig werden.

## Annahmen

* Lesart zu § 2 Abs 2: Die in Z 1 bis 8 genannten Tätigkeiten sind ärztliche Tätigkeiten, solange nicht feststeht, dass
  ihnen die wissenschaftliche Grundlage fehlt.
* Das Ergebnis betrifft nur den Berufsvorbehalt. Wer als Nichtarzt Diagnosen erteilt, kann auch ohne wissenschaftliche
  Methode gegen das UWG verstoßen (OGH RS0118088).
* Ob eine nicht aufgezählte Tätigkeit wissenschaftlich begründet ist und ob jemand hinreichend ausgebildet ist, sind
  Wertungen. Die Erste Hilfe ist ein eigener Eingang, weil § 48 sie vom Arzt verlangt und für Laien andere Regeln
  gelten; für sie ist das Ergebnis offen.

## Nicht modelliert

* Die eigenen Berufsrechte anderer Gesundheitsberufe (Hebammen, Pflege und andere): Wer danach tätig werden darf, ist
  Eingabe; das Ergebnis ist dann offen.
* Die Aufsicht bei Notarzteinsätzen im Einzelnen (§ 40 Abs 4 und 5); ob deren Voraussetzungen vorliegen, ist Eingabe.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p1/z2: Begriffsbestimmung der fachärztlichen Prüfung; sie ist Eingabe der Ausbildungsfunktionen`
* `@nicht-modelliert 10011138/p1/z3: Das Sonderfach bestimmt die Verordnung nach § 24 Abs 1, die nicht gelesen ist`
* `@nicht-modelliert 10011138/p3a: Umsetzungshinweis auf Richtlinien und Abkommen; er ordnet keine Rechtsfolge an`
* `@nicht-modelliert 10011138/p3b: Datenschutzrechtlicher Rahmen (Zweckbindung, ausgeschlossene Betroffenenrechte) ohne Rechengröße für Berufsausübung oder Ausbildung`
-/

-- Modultabelle: §§ 1, 2, 3 ÄrzteG (Begriffe, ärztliche Tätigkeit, Vorbehalt, Turnusaufsicht, Verbot) | `aerzteg_turnus_zwei_abteilungen`, `aerzteg_zeugnis_selbstaendig`, `aerzteg_turnus_ist_nicht_selbstaendig`

namespace AustrianLawLean.AerzteG.Berufsausuebung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Z 1: die Kategorien der Ärztinnen und Ärzte (lit a bis f) und alle anderen Personen. -/
inductive Kategorie where
  /-- Lit a: Fachärztin oder Facharzt eines Sonderfaches. -/
  | facharzt
  /-- Lit b: Ärztin oder Arzt für Allgemeinmedizin. -/
  | allgemeinmedizin
  /-- Lit c: approbierte Ärztin oder approbierter Arzt. -/
  | approbiert
  /-- Lit d: partieller Berufszugang nach § 5a Abs 1a. -/
  | partiell
  /-- Lit e: Sonderberechtigung nach den §§ 34, 36, 36a, 36b oder § 205. -/
  | sonderberechtigung
  /-- Lit f: Turnusärztin oder Turnusarzt. -/
  | turnus
  /-- Lit e in Verbindung mit den §§ 35 bis 35b: Berechtigungen, die § 1 Z 1 nennt, § 3 Abs 1 aber nicht. -/
  | sonderberechtigungParagraph35
  /-- Alle anderen Personen. -/
  | keine
  deriving DecidableEq, Repr

/-- @key 10011138/p1/t1, 10011138/p1/z1
    § 1 Z 1: Ärztin oder Arzt im Sinn des Gesetzes ist, wer eine der Berechtigungen nach lit a bis f hat. -/
def istAerztin : Kategorie → Bool
  | .keine => false
  | _ => true

/-- @key 10011138/p1/z4
    § 1 Z 4: Turnusärztin ist, wer in Ausbildung zum Facharzt eines Sonderfaches oder zum Arzt für Allgemeinmedizin ist. -/
def istTurnusarzt (inAusbildungFacharzt inAusbildungAllgemeinmedizin : Bool) : Bool :=
  inAusbildungFacharzt || inAusbildungAllgemeinmedizin

/-- Die Tätigkeiten des § 2 Abs 2 Z 1 bis 8, die das Gesetz beispielhaft nennt. -/
inductive Beispiel where
  /-- Z 1: Untersuchung auf Krankheiten, Störungen, Behinderungen, Anomalien. -/
  | untersuchung
  /-- Z 2: Beurteilung solcher Zustände mit medizinisch-diagnostischen Hilfsmitteln. -/
  | beurteilung
  /-- Z 3: Behandlung solcher Zustände. -/
  | behandlung
  /-- Z 4: operative Eingriffe einschließlich Entnahme oder Infusion von Blut. -/
  | eingriff
  /-- Z 5: Vorbeugung von Erkrankungen. -/
  | vorbeugung
  /-- Z 6: Geburtshilfe und medizinische Fortpflanzungshilfe. -/
  | geburtshilfe
  /-- Z 6a: Schmerztherapie und Palliativmedizin. -/
  | schmerztherapie
  /-- Z 7: Verordnung von Heilmitteln, Heilbehelfen und diagnostischen Hilfsmitteln. -/
  | verordnung
  /-- Z 8: Leichenöffnung. -/
  | leichenoeffnung
  deriving DecidableEq, Repr

/-- @key 10011138/p2/abs1, 10011138/p2/abs2
    § 2 Abs 2: Gehört eine Tätigkeit zur Ausübung des ärztlichen Berufes? Sie muss am oder für den Menschen erfolgen und auf
    medizinisch-wissenschaftlichen Erkenntnissen begründet sein (`wissenschaftlich`: Mindestmaß an Rationalität und Wissen
    aus dem Medizinstudium, OGH RS0119587). Bei den Beispielen der Z 1 bis 8 genügt es, dass die Grundlage nicht verneint
    ist; steht fest, dass sie fehlt, liegt auch dort keine ärztliche Tätigkeit vor (OGH RS0116754, RS0121497). -/
def aerztlicheTaetigkeit (beispiel : Option Beispiel) (wissenschaftlich : Wertung) (amOderFuerMenschen : Bool) : Wertung :=
  if !amOderFuerMenschen then .nein
  else match beispiel with
    | some _ => if wissenschaftlich == .nein then .nein else .ja
    | none => wissenschaftlich

/-- @key 10011138/p3/abs1
    § 3 Abs 1: Die selbstständige Ausübung ist Ärztinnen und Ärzten für Allgemeinmedizin, Approbierten, Fachärzten,
    Ärzten mit partiellem Berufszugang und Sonderberechtigten der §§ 34, 36, 36a, 36b, 205 vorbehalten. -/
def selbstaendigBerechtigt : Kategorie → Bool
  | .facharzt | .allgemeinmedizin | .approbiert | .partiell | .sonderberechtigung => true
  | .turnus | .sonderberechtigungParagraph35 | .keine => false

/-- @key 10011138/p2/abs3
    § 2 Abs 3: Wer selbständig berechtigt ist, darf Zeugnisse ausstellen und Gutachten erstatten; über andere sagt die
    Stelle nichts. -/
def zeugnisbefugnis (k : Kategorie) : Wertung :=
  if selbstaendigBerechtigt k then .ja else .offen

/-- @key 10011138/p3/abs2
    § 3 Abs 2: Selbstständige Ausübung ist die eigenverantwortliche Ausführung der in § 2 Abs 2 und 3 genannten
    Tätigkeiten; freiberuflich oder im Dienstverhältnis ist gleichgültig. -/
def selbstaendigeAusuebung (aerztlich : Wertung) (eigenverantwortlich : Bool) : Wertung :=
  Wertung.und aerztlich (Wertung.ofBool eigenverantwortlich)

/-- Wo eine Turnusärztin tätig ist (§ 3 Abs 3 Satz 1 Z 1 bis 3). -/
inductive Ort where
  /-- Z 1: anerkannte Ausbildungsstätte nach den §§ 6a, 9 und 10. -/
  | ausbildungsstaette
  /-- Z 2: Organisationseinheit mit angebundenem organisiertem Notarztdienst (§ 40 Abs 4). -/
  | notarztEinheit
  /-- Z 3: bewilligte Lehrpraxis, Lehrgruppenpraxis oder Lehrambulatorium (§§ 12, 12a, 13). -/
  | lehrpraxisOderAmbulatorium
  /-- Jeder andere Ort. -/
  | andererOrt
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 3 Abs 3 Satz 2 für ein vorübergehendes Tätigwerden ohne Aufsicht. -/
structure OhneAufsicht where
  /-- Die krankenanstaltenrechtlichen Organisationsvorschriften verlangen keine dauernde Anwesenheit eines Facharztes. -/
  keineDauerndeFacharztPflicht : Bool
  /-- Die Tätigkeit ist an einer Abteilung oder Organisationseinheit für ein Sonderfach. -/
  anAbteilungEinesSonderfachs : Bool
  /-- Die Turnusärztin ist im Turnus in dem Sonderfach hinreichend ausgebildet (Wertung). -/
  hinreichendAusgebildet : Wertung
  /-- Sie verfügt über die für das Tätigwerden ohne Aufsicht entsprechenden Kenntnisse und Fertigkeiten (Wertung). -/
  kenntnisseVorhanden : Wertung
  /-- Das Tätigwerden ist vorübergehend (Wertung). -/
  voruebergehend : Wertung
  /-- Gleichzeitig wird nur für eine Abteilung oder Organisationseinheit gearbeitet. -/
  nurEineEinheit : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p3/abs3
    § 3 Abs 3: Darf die Turnusärztin so tätig werden? Nur an den genannten Orten und unter Anleitung und Aufsicht;
    ohne Aufsicht nur mit allen Voraussetzungen des Satzes 2 (an einer Abteilung oder Organisationseinheit, also nicht
    in einer Lehrpraxis) oder, beim Notarzteinsatz, unter den Voraussetzungen des § 40 Abs 5 (`notarztAusnahme`). Erste Hilfe im Notfall ist offen. -/
def turnusTaetigkeit (ort : Ort) (unterAufsicht : Bool) (ohne : OhneAufsicht) (notarztAusnahme : Bool)
    (ersteHilfeImNotfall : Bool) : Wertung :=
  if ersteHilfeImNotfall then .offen
  else if ort == .andererOrt then .nein
  else if unterAufsicht then .ja
  else if notarztAusnahme && ort == .notarztEinheit then .ja
  else if ort == .lehrpraxisOderAmbulatorium then .nein
  else if !ohne.keineDauerndeFacharztPflicht || !ohne.anAbteilungEinesSonderfachs || !ohne.nurEineEinheit then .nein
  else Wertung.und ohne.hinreichendAusgebildet (Wertung.und ohne.kenntnisseVorhanden ohne.voruebergehend)

/-- @key 10011138/p3/abs4
    § 3 Abs 4: Ist die Ausübung verboten? Wer nicht in § 1 Z 1 genannt ist, darf den Beruf nicht ausüben. Erste Hilfe im
    Notfall und ein eigenes Berufsrecht eines anderen Gesundheitsberufs lassen das Ergebnis offen. -/
def ausuebungVerboten (k : Kategorie) (ersteHilfeImNotfall eigenesBerufsrecht : Bool) : Wertung :=
  if istAerztin k then .nein
  else if ersteHilfeImNotfall || eigenesBerufsrecht then .offen
  else .ja

/-- Beispiel: alle Voraussetzungen des § 3 Abs 3 Satz 2 erfüllt. -/
def ohneAufsichtErfuellt : OhneAufsicht :=
  { keineDauerndeFacharztPflicht := true, anAbteilungEinesSonderfachs := true, hinreichendAusgebildet := .ja,
    kenntnisseVorhanden := .ja, voruebergehend := .ja, nurEineEinheit := true }

/-- Wer für zwei Abteilungen zugleich ohne Aufsicht arbeitet, darf es nicht. -/
theorem aerzteg_turnus_zwei_abteilungen (ort : Ort) (h : ort ≠ .andererOrt) :
    turnusTaetigkeit ort false { ohneAufsichtErfuellt with nurEineEinheit := false } false false = .nein := by
  cases ort <;> first | decide | exact absurd rfl h

/-- Zeugnisse darf ausstellen, wer selbständig berechtigt ist; die Turnusärztin ist es nicht. -/
theorem aerzteg_zeugnis_selbstaendig :
    zeugnisbefugnis .facharzt = .ja ∧ zeugnisbefugnis .turnus = .offen ∧
    zeugnisbefugnis .sonderberechtigungParagraph35 = .offen ∧ zeugnisbefugnis .keine = .offen := by
  decide

/-- Turnusärztinnen sind Ärztinnen im Sinn des § 1, aber nicht selbständig berechtigt. -/
theorem aerzteg_turnus_ist_nicht_selbstaendig :
    istAerztin .turnus = true ∧ selbstaendigBerechtigt .turnus = false := by
  decide

example :
    istAerztin .facharzt = true ∧ istAerztin .keine = false ∧
    istTurnusarzt true false = true ∧ istTurnusarzt false true = true ∧ istTurnusarzt false false = false ∧
    selbstaendigBerechtigt .approbiert = true ∧ selbstaendigBerechtigt .partiell = true ∧
    selbstaendigBerechtigt .allgemeinmedizin = true ∧ selbstaendigBerechtigt .sonderberechtigung = true ∧
    selbstaendigBerechtigt .sonderberechtigungParagraph35 = false ∧ selbstaendigBerechtigt .keine = false := by
  decide

example :
    aerztlicheTaetigkeit (some .behandlung) .offen true = .ja ∧
    aerztlicheTaetigkeit (some .behandlung) .ja false = .nein ∧
    aerztlicheTaetigkeit none .ja true = .ja ∧ aerztlicheTaetigkeit none .nein true = .nein ∧
    aerztlicheTaetigkeit none .offen true = .offen ∧ aerztlicheTaetigkeit (some .behandlung) .nein true = .nein ∧
    aerztlicheTaetigkeit (some .untersuchung) .nein true = .nein ∧
    aerztlicheTaetigkeit (some .behandlung) .ja true = .ja ∧
    selbstaendigeAusuebung .ja true = .ja ∧ selbstaendigeAusuebung .ja false = .nein ∧
    selbstaendigeAusuebung .offen true = .offen := by
  decide

example :
    turnusTaetigkeit .ausbildungsstaette true ohneAufsichtErfuellt false false = .ja ∧
    turnusTaetigkeit .andererOrt true ohneAufsichtErfuellt true false = .nein ∧
    turnusTaetigkeit .andererOrt false ohneAufsichtErfuellt false true = .offen ∧
    turnusTaetigkeit .ausbildungsstaette false ohneAufsichtErfuellt false false = .ja ∧
    turnusTaetigkeit .lehrpraxisOderAmbulatorium false ohneAufsichtErfuellt false false = .nein ∧
    turnusTaetigkeit .lehrpraxisOderAmbulatorium true ohneAufsichtErfuellt false false = .ja ∧
    turnusTaetigkeit .ausbildungsstaette false { ohneAufsichtErfuellt with keineDauerndeFacharztPflicht := false } false false = .nein ∧
    turnusTaetigkeit .ausbildungsstaette false { ohneAufsichtErfuellt with anAbteilungEinesSonderfachs := false } false false = .nein ∧
    turnusTaetigkeit .ausbildungsstaette false { ohneAufsichtErfuellt with hinreichendAusgebildet := .nein } false false = .nein ∧
    turnusTaetigkeit .ausbildungsstaette false { ohneAufsichtErfuellt with kenntnisseVorhanden := .offen } false false = .offen ∧
    turnusTaetigkeit .ausbildungsstaette false { ohneAufsichtErfuellt with voruebergehend := .nein } false false = .nein ∧
    turnusTaetigkeit .notarztEinheit false { ohneAufsichtErfuellt with nurEineEinheit := false } true false = .ja ∧
    turnusTaetigkeit .ausbildungsstaette false { ohneAufsichtErfuellt with nurEineEinheit := false } true false = .nein := by
  decide

example :
    ausuebungVerboten .keine false false = .ja ∧ ausuebungVerboten .keine true false = .offen ∧
    ausuebungVerboten .keine false true = .offen ∧ ausuebungVerboten .turnus false false = .nein := by
  decide

end AustrianLawLean.AerzteG.Berufsausuebung
