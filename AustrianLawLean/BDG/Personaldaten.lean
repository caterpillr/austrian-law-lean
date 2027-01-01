import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbedienstete: Personaldaten, Aufbewahrung und Betroffenenrechte (§§ 280 bis 280c BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. BDG 1979, Gesetzesnummer `10008470`: § 280 (`NOR40274159`),
§ 280a (`NOR40230070`), § 280b (`NOR40230071`), § 280c (`NOR40274160`).
Die Bestimmungen gelten abweichend von § 1 für alle betroffenen Personen nach § 280 Abs 1 (auch Vertragsbedienstete,
Bewerberinnen und Bewerber und weitere dort genannte). Die DSGVO selbst wird nicht modelliert.

Zitate:
* **§ 280a Abs 2 Satz 1 BDG:** „Organisationsbezogene, ausbildungsbezogene und sonstige mit dem Rechtsverhältnis in unmittelbarem
  Zusammenhang stehende personenbezogene Daten und besondere Kategorien personenbezogener Daten betroffener Personen sind von einem
  Verantwortlichen ab der letztmaligen Verarbeitung, Übermittlung oder Weiterverarbeitung fünfzehn Jahre aufzubewahren.“
* **§ 280a Abs 4 Satz 2 BDG:** „Protokolldaten über lesende Zugriffe sind von einem Verantwortlichen ab ihrer letztmaligen Verarbeitung,
  Übermittlung oder Weiterverarbeitung drei Jahre aufzubewahren.“
* **§ 280a Abs 5 Satz 2 BDG:** „Protokolldaten über inhaltsändernde Zugriffe sind von einem Verantwortlichen ab ihrer letztmaligen
  Verarbeitung, Übermittlung oder Weiterverarbeitung sieben Jahre aufzubewahren.“
* **§ 280b Abs 4 Satz 2 und 3 BDG:** „Die Übermittlung von Informationen an die betroffene Person hat unentgeltlich innerhalb eines Monats
  nach Ausübung eines der genannten Rechte nach der DSGVO direkt schriftlich, gegebenenfalls elektronisch oder in einer anderen, schriftlich
  dokumentierten Form zu erfolgen. Die Frist kann vor Ablauf nach begründeter Verständigung der betroffenen Person um weitere zwei Monate
  verlängert werden, wenn dies unter Berücksichtigung der Komplexität und der Anzahl von Geltendmachungen erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Paragrafen wurde keine Rechtsprechung abgefragt.

## Befunde

* **Aufbewahrung 15, 7 und 3 Jahre (`bdg_aufbewahrungsfristen`):** Daten aus Organisation und Ausbildung 15 Jahre ab der letzten Verarbeitung,
  Dienst-, Besoldungs- und Pensionsdaten 15 Jahre über die Eintragung des Todes hinaus, Protokolle über lesende Zugriffe 3 und über
  ändernde 7 Jahre; ein anhängiges Verfahren und ein Fortbestand des Bedarfs verlängern.

**Annahmen:** Die Fristen sind Mindestfristen; ob das Ende auf einen freien Tag verschoben wird, ist bei Aufbewahrung ohne Bedeutung.
Die Monatsfrist des § 280b Abs 4 wird rechnerisch ausgegeben, ohne Verschiebung (ob die Verordnung (EWG, Euratom) Nr. 1182/71 oder
§ 33 Abs 2 AVG gilt, ist nicht geprüft).

**Verordnungen (§ 280a Abs 7):** Abweichende Fristen regelt etwa die BMKÖS-Datenaufbewahrungsverordnung (RIS,
Gesetzesnummer `20011653`, §§ 2 und 3, abweichend von § 280a Abs 2 bis 5, nur für ihren Bereich). Ihre Fristen sind nicht
modelliert, weitere Ressortverordnungen wurden nicht systematisch gesucht; `mindestensBis` gibt die gesetzliche Regel.

**Mutation:** Fünf Mutanten überleben; sie vertauschen nur die Argumente von `Wertung.und`, das kommutativ ist (gleichwertig). Alle übrigen gültigen Mutanten sind getötet.

## Nicht modelliert

@nicht-modelliert p280/abs1: Ermächtigung der Zentralstellen zur Verarbeitung und Übermittlung; Kreis der Personen in Z 1 bis 8, keine Rechtsfolge für die Einzelnen
@nicht-modelliert p280/abs4: Bestellung der Datenschutzbeauftragten, Organisation
@nicht-modelliert p280/abs5: Einsichtsermächtigung der Bundeskanzlerin oder des Bundeskanzlers zur Mitwirkung
@nicht-modelliert p280/abs6: Forschung und Statistik: Ermächtigung mit Einschränkung der Betroffenenrechte nach Notwendigkeit und Verhältnismäßigkeit, je Einzelfall
@nicht-modelliert p280/abs7: Ermächtigung zu Adresserhebungen für Befragungen
@nicht-modelliert p280/abs8: Anwendungsbereich abweichend von § 1, im Kopf genannt
@nicht-modelliert p280a/abs1: Personenkennzeichen aus der ZMR-Zahl, Technik
@nicht-modelliert p280a/abs4/satz1: Begriffsbestimmung der Protokolle über lesende Zugriffe
@nicht-modelliert p280a/abs5/satz1: Begriffsbestimmung der Protokolle über ändernde Zugriffe
@nicht-modelliert p280a/abs6/satz3: Ermächtigung zu Abfragen im Personenstandsregister
@nicht-modelliert p280a/abs6/satz4: Gebührenfreiheit der Abfragen der Verantwortlichen
@nicht-modelliert p280a/abs7/satz1: Verweis auf Art 32 bis 34 DSGVO, Datensicherheit
@nicht-modelliert p280a/abs7/satz2: Unveränderbarkeit der Protokolle, technische Vorgabe
@nicht-modelliert p280a/abs7/satz3: Ermächtigung zu nicht ändernden Verarbeitungen
@nicht-modelliert p280a/abs7/satz5: Einvernehmen mehrerer Verantwortlicher vor einer Verordnung
@nicht-modelliert p280a/abs8: Anwendungsbereich, im Kopf genannt
@nicht-modelliert p280b/abs1: Grundlagen und Richtlinien für IKT-Lösungen, Organisation
@nicht-modelliert p280b/abs2: Aufteilung der Pflichten unter gemeinsam Verantwortlichen durch Verordnung
@nicht-modelliert p280b/abs3: Verweis auf Art 28 Abs 3 DSGVO für Auftragsverarbeiter
@nicht-modelliert p280b/abs4/satz1: Weiterverweisung an den zuständigen Verantwortlichen, keine eigene Frist
@nicht-modelliert p280b/abs4/satz4: Hinweis und Information des Datenschutzbeauftragten bei beschränkten Rechten
@nicht-modelliert p280b/abs8/satz2: Information des Datenschutzbeauftragten über die Abwägung
@nicht-modelliert p280b/abs9: Anwendungsbereich, im Kopf genannt
@nicht-modelliert p280c/abs1/satz3: Dokumentation und Verfügbarhalten von Daten nach Art 10 DSGVO nach Rechtskraft
@nicht-modelliert p280c/abs2: Übermittlungspflicht zwischen Verantwortlichen und für Strafverfolgung
@nicht-modelliert p280c/abs3: Betroffenenrechte in Dienstverfahren richten sich nach dem Verfahrensrecht (Verweis)
@nicht-modelliert p280c/abs5: Datenschutzbeauftragte bei den Behörden des Bundeskanzleramts
@nicht-modelliert p280c/abs6: Anwendungsbereich, im Kopf genannt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 280 bis 280c BDG (Personaldaten: Aufbewahrung, Beschränkung von Rechten, Auskunftsfrist, Ersuchen) | `bdg_aufbewahrungsfristen`, `bdg_auskunft_ein_monat`, `bdg_rechte_beschraenkt`, `bdg_ersuchen_drei_bedingungen`

namespace AustrianLawLean.BDG.Personaldaten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum

/-- Art der aufzubewahrenden Daten. -/
inductive Art where
  /-- § 280a Abs 2: Organisation, Ausbildung, Sonstiges. -/
  | organisation
  /-- § 280a Abs 3: Dienst-, Arbeits-, Besoldungs-, Pensions- und Haushaltsdaten. -/
  | dienstrecht
  /-- § 280a Abs 4: Protokolle über lesende Zugriffe. -/
  | protokollLesend
  /-- § 280a Abs 5: Protokolle über ändernde Zugriffe. -/
  | protokollAendernd
  deriving DecidableEq, Repr

/-- Die Jahre der Aufbewahrung. -/
def jahre : Art → Nat
  | .organisation => 15
  | .dienstrecht => 15
  | .protokollLesend => 3
  | .protokollAendernd => 7

/-- Der spätere zweier Tage. -/
def spaeter (a b : Datum) : Datum := if lt a b then b else a

/-- § 280a Abs 2 bis 6 Satz 1: Bis wann mindestens aufzubewahren ist. `anker` ist der Tag der letztmaligen Verarbeitung, beim
    Dienstrecht (Abs 3) die Eintragung des Todes. Weiterer Bedarf nach § 280 (`wegfall`: Tag, an dem er wegfiel) und ein
    damit zusammenhängendes Verfahren (`rechtskraft` der abschließenden Entscheidung) verlängern; solange das Verfahren
    offen ist (`verfahrenOffen`), gibt es noch kein Ende. Eine längere gesetzliche Aufbewahrung geht vor (`vorrangigBis`).

    @key p280a/abs2/satz1, p280a/abs2/satz2, p280a/abs2/satz3, p280a/abs3/satz1, p280a/abs3/satz2, p280a/abs3/satz3
    @key p280a/abs4/satz2, p280a/abs4/satz3, p280a/abs4/satz4, p280a/abs5/satz2, p280a/abs5/satz3, p280a/abs5/satz4, p280a/abs6/satz1 -/
def mindestensBis (art : Art) (anker : Datum) (wegfall rechtskraft : Option Datum) (verfahrenOffen : Bool)
    (vorrangigBis : Option Datum) : Option Datum :=
  if verfahrenOffen then none
  else
    let n := jahre art
    let basis := plusJahre anker n
    let m := match wegfall with | some w => spaeter basis (plusJahre w n) | none => basis
    let v := match rechtskraft with | some r => spaeter m (plusJahre r n) | none => m
    some (match vorrangigBis with | some g => spaeter v g | none => v)

/-- § 280a Abs 6 Satz 2: Die gesetzlichen Löschpflichten (Strafregisterauskünfte nach §§ 9 und 9a StRegG, § 79e Abs 2a und
    § 109 Abs 2 BDG) gehen der Aufbewahrung nach Abs 3 vor: Muss gelöscht werden, obwohl Abs 3 noch aufbewahrte?
    @key p280a/abs6/satz2 -/
def loeschungGehtVor (art : Art) (gesetzlicheLoeschpflicht : Bool) : Option Bool :=
  if art == .dienstrecht then some gesetzlicheLoeschpflicht else none

/-- § 280a Abs 7 Satz 4: Darf eine Verordnung diese Aufbewahrungsdauer in Jahren vorsehen? Protokolle über lesende Zugriffe
    mindestens ein Jahr, über ändernde mindestens drei; für die Daten nennt der Satz keine Untergrenze (`.offen`).
    @key p280a/abs7/satz4 -/
def verordnungZulaessig (art : Art) (n : Nat) : Wertung :=
  match art with
  | .protokollLesend => .ofBool (1 ≤ n)
  | .protokollAendernd => .ofBool (3 ≤ n)
  | _ => .offen

/-- § 280b Abs 4 Satz 2 und 3: Bis wann die Information zu erteilen ist: ein Monat, verlängert um zwei weitere Monate, wenn die
    betroffene Person vor Ablauf begründet verständigt wurde und die Verlängerung erforderlich ist. Rechnerisches Ende ohne
    Verschiebung.

    @key p280b/abs4/satz2, p280b/abs4/satz3 -/
def auskunftBis (ausuebung : Datum) (verstaendigt : Option Datum) (erforderlich : Bool) : Datum :=
  let erstes := plusMonate ausuebung 1
  match verstaendigt with
  | some v => if le v erstes && erforderlich then plusMonate ausuebung 3 else erstes
  | none => erstes

/-- § 280b Abs 5 Satz 1: Ist die Berichtigung beschränkt? Wenn Rechtskraft oder Verjährung entgegenstehen oder ein zumutbarer
    Rechtsweg zur Klärung besteht oder bestand.
    @key p280b/abs5/satz1 -/
def berichtigungBeschraenkt (rechtskraft verjaehrung zumutbarerRechtsweg : Bool) : Bool :=
  rechtskraft || verjaehrung || zumutbarerRechtsweg

/-- § 280b Abs 5 Satz 2: Darf eine Stellungnahme abgegeben werden? Wenn die Berichtigung nach Satz 1 beschränkt ist und glaubhaft
    gemacht wird, dass die Daten die Person erheblich in ihren Rechten beeinträchtigen.
    @key p280b/abs5/satz2 -/
def stellungnahme (berichtigungIstBeschraenkt erheblichBeeintraechtigt : Bool) : Bool :=
  berichtigungIstBeschraenkt && erheblichBeeintraechtigt

/-- § 280b Abs 6 und 7: Welches Recht ist beschränkt? Die Löschung, solange eine Aufbewahrungspflicht besteht; auf Antrag wird
    ohne Aufbereitung gespeichert, wenn die Beeinträchtigung glaubhaft ist und keine weitere Verarbeitung vorgesehen ist. -/
inductive Loeschbegehren where
  /-- Keine Aufbewahrungspflicht: nach dieser Bestimmung nicht beschränkt. -/
  | nichtBeschraenkt
  /-- Beschränkt, Speicherung ohne Aufbereitung. -/
  | ohneAufbereitung
  /-- Beschränkt. -/
  | beschraenkt
  deriving DecidableEq, Repr

/-- @key p280b/abs6/satz1, p280b/abs6/satz2 -/
def loeschung (aufbewahrungspflicht antrag beeintraechtigt weitereVerarbeitung : Bool) : Loeschbegehren :=
  if !aufbewahrungspflicht then .nichtBeschraenkt
  else if antrag && beeintraechtigt && !weitereVerarbeitung then .ohneAufbereitung
  else .beschraenkt

/-- § 280b Abs 7: Ist die Einschränkung der Verarbeitung beschränkt? In integrierten Systemen während der Prüfung der bestrittenen
    Richtigkeit und solange über einen Widerspruch nicht entschieden ist.
    @key p280b/abs7 -/
def einschraenkungBeschraenkt (integriertesSystem richtigkeitInPruefung widerspruchOffen : Bool) : Bool :=
  integriertesSystem && (richtigkeitInPruefung || widerspruchOffen)

/-- § 280b Abs 8 Satz 1: Ist der Widerspruch beschränkt? Während einer Aufbewahrungspflicht, sofern die Person nicht Gründe aus ihrer
    besonderen Situation nachweist, die überwiegen (Wertung).
    @key p280b/abs8/satz1 -/
def widerspruchBeschraenkt (aufbewahrungspflicht : Bool) (gruendeUeberwiegen : Wertung) : Wertung :=
  Wertung.und (.ofBool aufbewahrungspflicht) gruendeUeberwiegen.nicht

/-- § 280c Abs 1 Satz 1 und 2: Darf eine Dienstbehörde besondere Kategorien oder Strafdaten verarbeiten? Nur für dienst- oder
    personalvertretungsrechtliche Verfahren erforderlich, und dann verhältnismäßig und unbedingt erforderlich.
    @key p280c/abs1/satz1, p280c/abs1/satz2 -/
def besondereDatenZulaessig (erforderlich verhaeltnismaessig unbedingtErforderlich : Wertung) : Wertung :=
  Wertung.und erforderlich (Wertung.und verhaeltnismaessig unbedingtErforderlich)

/-- § 280c Abs 4: Darf die Auskunft zu einem Disziplinarverfahren aufgeschoben werden? Soweit unbedingt erforderlich und
    verhältnismäßig zur Verhütung oder Aufklärung von Pflichtverletzungen oder Straftaten.
    @key p280c/abs4 -/
def auskunftAufschiebbar (unbedingtErforderlich verhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und unbedingtErforderlich verhaeltnismaessig

/-- § 280 Abs 2: Dient die Verarbeitung einem der drei Zwecke und ist sie dafür erforderlich?
    @key p280/abs2/satz1, p280/abs2/z1, p280/abs2/z2, p280/abs2/z3, p280/abs2/s1 -/
def verarbeitungZweckgebunden (administration rechtlichePflichtOderRecht oeffentlicheGewalt erforderlich : Bool) : Bool :=
  (administration || rechtlichePflichtOderRecht || oeffentlicheGewalt) && erforderlich

/-- § 280 Abs 3: Darf eine Zentralstelle auf Ersuchen einer Behörde Daten verarbeiten? Dokumentierter Verdacht einer Straftat im
    Zusammenhang mit dem Rechtsverhältnis, Ersuchen zu einem Sicherheitszweck und Erforderlichkeit.
    @key p280/abs3/satz1, p280/abs3/z1, p280/abs3/z2, p280/abs3/z3 -/
def ersuchenZulaessig (verdachtDokumentiert zweckSicherheit erforderlich : Bool) : Bool :=
  verdachtDokumentiert && zweckSicherheit && erforderlich

/-- § 280 Abs 3 Schlussteil Satz 1 und 2: Ist die betroffene Person zu informieren? Sobald die Information dem Zweck nicht mehr
    zuwiderläuft oder zuwiderlaufen kann (Wertung) und die ersuchende Behörde das der Zentralstelle mitgeteilt hat; dann
    schriftlich, und die Person darf Stellung nehmen.
    @key p280/abs3/s1/satz1, p280/abs3/s1/satz2 -/
def informationNoetig (zweckNichtMehrGefaehrdet : Wertung) (behoerdeHatMitgeteilt : Bool) : Wertung :=
  Wertung.und zweckNichtMehrGefaehrdet (.ofBool behoerdeHatMitgeteilt)

/-- § 280 Abs 3 Schlussteil Satz 3: Sind die Rechte nach Art 12 bis 22 DSGVO beschränkt? Vom Einlangen des Ersuchens bis zur
    Information, soweit sie den Zweck voraussichtlich vereiteln oder ernsthaft beeinträchtigen würden und die Beschränkung
    notwendig und verhältnismäßig ist.
    @key p280/abs3/s1/satz3 -/
def rechteBeschraenktBeiErsuchen (zwischenErsuchenUndInformation : Bool) (vereitelt notwendigVerhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und (.ofBool zwischenErsuchenUndInformation) (Wertung.und vereitelt notwendigVerhaeltnismaessig)

/-- Beispiele: Die vier Fristen; Verlängerung durch Bedarf, Verfahren und längere Aufbewahrung; offenes Verfahren. -/
theorem bdg_aufbewahrungsfristen :
    mindestensBis .organisation ⟨2027, 3, 1⟩ none none false none = some ⟨2042, 3, 1⟩ ∧
    mindestensBis .dienstrecht ⟨2030, 5, 5⟩ none none false none = some ⟨2045, 5, 5⟩ ∧
    mindestensBis .protokollLesend ⟨2027, 3, 1⟩ none none false none = some ⟨2030, 3, 1⟩ ∧
    mindestensBis .protokollAendernd ⟨2027, 3, 1⟩ none none false none = some ⟨2034, 3, 1⟩ ∧
    mindestensBis .protokollLesend ⟨2027, 3, 1⟩ (some ⟨2029, 1, 1⟩) none false none = some ⟨2032, 1, 1⟩ ∧
    mindestensBis .protokollLesend ⟨2027, 3, 1⟩ (some ⟨2029, 1, 1⟩) (some ⟨2031, 6, 1⟩) false none = some ⟨2034, 6, 1⟩ ∧
    mindestensBis .protokollLesend ⟨2027, 3, 1⟩ none none false (some ⟨2040, 1, 1⟩) = some ⟨2040, 1, 1⟩ ∧
    mindestensBis .protokollLesend ⟨2027, 3, 1⟩ none none true none = none := by decide +kernel

/-- Beispiele: ein Monat; drei Monate nur bei rechtzeitiger Verständigung und Erforderlichkeit. -/
theorem bdg_auskunft_ein_monat :
    auskunftBis ⟨2027, 3, 10⟩ none false = ⟨2027, 4, 10⟩ ∧
    auskunftBis ⟨2027, 3, 10⟩ (some ⟨2027, 4, 10⟩) true = ⟨2027, 6, 10⟩ ∧
    auskunftBis ⟨2027, 3, 10⟩ (some ⟨2027, 4, 11⟩) true = ⟨2027, 4, 10⟩ ∧
    auskunftBis ⟨2027, 3, 10⟩ (some ⟨2027, 4, 1⟩) false = ⟨2027, 4, 10⟩ := by decide +kernel

/-- Beispiele zu den Beschränkungen. -/
theorem bdg_rechte_beschraenkt :
    berichtigungBeschraenkt true false false = true ∧ berichtigungBeschraenkt false true false = true ∧
    berichtigungBeschraenkt false false true = true ∧ berichtigungBeschraenkt false false false = false ∧
    stellungnahme true true = true ∧ stellungnahme true false = false ∧ stellungnahme false true = false ∧
    loeschung false true true false = .nichtBeschraenkt ∧ loeschung true true true false = .ohneAufbereitung ∧
    loeschung true false true false = .beschraenkt ∧ loeschung true true false false = .beschraenkt ∧
    loeschung true true true true = .beschraenkt ∧
    einschraenkungBeschraenkt true true false = true ∧ einschraenkungBeschraenkt true false true = true ∧
    einschraenkungBeschraenkt false true true = false ∧ einschraenkungBeschraenkt true false false = false ∧
    widerspruchBeschraenkt true .nein = .ja ∧ widerspruchBeschraenkt true .ja = .nein ∧
    widerspruchBeschraenkt false .nein = .nein ∧ widerspruchBeschraenkt true .offen = .offen ∧
    besondereDatenZulaessig .ja .ja .ja = .ja ∧ besondereDatenZulaessig .ja .nein .ja = .nein ∧
    auskunftAufschiebbar .ja .offen = .offen ∧ auskunftAufschiebbar .ja .ja = .ja := by decide

/-- Beispiele zu den Zwecken, zum Ersuchen, zur Löschung und zur Verordnung. -/
theorem bdg_ersuchen_drei_bedingungen :
    verarbeitungZweckgebunden true false false true = true ∧ verarbeitungZweckgebunden false false true true = true ∧
    verarbeitungZweckgebunden false false false true = false ∧ verarbeitungZweckgebunden true true true false = false ∧
    ersuchenZulaessig true true true = true ∧ ersuchenZulaessig false true true = false ∧
    ersuchenZulaessig true false true = false ∧ ersuchenZulaessig true true false = false ∧
    informationNoetig .offen true = .offen ∧ informationNoetig .ja true = .ja ∧ informationNoetig .ja false = .nein ∧
    rechteBeschraenktBeiErsuchen true .ja .ja = .ja ∧ rechteBeschraenktBeiErsuchen false .ja .ja = .nein ∧
    rechteBeschraenktBeiErsuchen true .nein .ja = .nein ∧ rechteBeschraenktBeiErsuchen true .ja .offen = .offen ∧
    loeschungGehtVor .dienstrecht true = some true ∧ loeschungGehtVor .organisation true = none ∧
    verordnungZulaessig .protokollLesend 1 = .ja ∧ verordnungZulaessig .protokollLesend 0 = .nein ∧
    verordnungZulaessig .protokollAendernd 3 = .ja ∧ verordnungZulaessig .protokollAendernd 2 = .nein ∧
    verordnungZulaessig .organisation 1 = .offen := by decide

end AustrianLawLean.BDG.Personaldaten
