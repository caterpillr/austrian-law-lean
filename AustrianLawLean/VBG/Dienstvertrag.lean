import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Bundes: Dienstvertrag, Befristung und Kettenverträge (§§ 4, 4a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 4 (`NOR40249760`), § 4a (`NOR40249695`). Personenkreis: Vertragsbedienstete des Bundes; § 4a gilt nach Abs 5 für alle vertraglich
Bediensteten des Bundes.

Zitate:
* **§ 4 Abs 1 VBG:** „Der oder dem Vertragsbediensteten ist unverzüglich nach dem Beginn des Dienstverhältnisses und spätestens einen Monat nach dem Wirksamkeitsbeginn jeder Änderung des Dienstvertrages eine schriftliche Ausfertigung des Dienstvertrages und allfälliger Nachträge zum Dienstvertrag auszufolgen. Die Ausfertigung hat die Informationen gemäß Abs. 2 zu enthalten und ist von beiden Vertragsteilen zu unterschreiben.“
* **§ 4 Abs 2a VBG:** „Die Informationen nach Abs. 2 Z 4, 9 bis 11 und 13 können durch Hinweis auf die Bestimmungen dieses Bundesgesetzes und die zu deren Durchführung erlassenen Verordnungen sowie die entsprechenden sozialversicherungsrechtlichen Vorschriften in der jeweils geltenden Fassung erteilt werden; hinsichtlich der Z 11 ist jedenfalls das aufgrund der Zuordnung nach Z 7 gebührende Mindestmonatsentgelt anzugeben.“
* **§ 4 Abs 3 VBG:** „Das Dienstverhältnis gilt nur dann als auf bestimmte Zeit eingegangen, wenn es von vornherein auf die Besorgung einer bestimmten, zeitlich begrenzten Arbeit oder auf eine kalendermäßig bestimmte Zeit abgestellt ist. Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer eines Monates eingegangen werden. Im Falle der Verlängerung des Dienstverhältnisses für dieselbe Verwendung ist die Vereinbarung einer weiteren Probezeit unzulässig.“
* **§ 4 Abs 4 VBG:** „Ein Dienstverhältnis, das auf bestimmte Zeit eingegangen worden ist, kann auf bestimmte Zeit einmal verlängert werden; diese Verlängerung darf drei Monate nicht überschreiten. Wird das Dienstverhältnis darüber hinaus fortgesetzt, so wird es von da ab so angesehen, wie wenn es von Anfang an auf unbestimmte Zeit eingegangen worden wäre.“
* **§ 4 Abs 6 VBG:** „Vertragsbedienstete mit einem auf bestimmte Zeit eingegangenen Dienstverhältnis dürfen gegenüber Vertragsbediensteten mit einem auf unbestimmte Zeit eingegangenen Dienstverhältnis nicht benachteiligt werden, es sei denn, sachliche Gründe rechtfertigen eine unterschiedliche Behandlung.“
* **§ 4 Abs 9 VBG:** „Die Informationen nach Abs. 2 und 8 sind jedenfalls innerhalb von sieben Kalendertagen nach dem Beginn und spätestens mit dem Wirksamkeitsbeginn jeder Änderung des Dienstverhältnisses in Form des Dienstvertrages bzw. eines Nachtrags zum Dienstvertrag oder in elektronischer Form zur Verfügung zu stellen.“
* **§ 4a Abs 4 VBG:** „Übersteigt die gesamte Dienstzeit eines oder mehrerer mit einem Vertragsbediensteten zu Vertretungszwecken eingegangenen befristeten Dienstverhältnisse fünf Jahre, gilt das zuletzt eingegangene Dienstverhältnis ab diesem Zeitpunkt als unbefristetes Dienstverhältnis.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: `ris.py judikatur "VBG §4"` (28 Treffer, die ersten 10 gelesen), `"VBG §4a"` (1 Treffer, gelesen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0109439 (9 ObA 422/97t u. a.), zu Befristungen:** »Es genügt, wenn der Endzeitpunkt objektiv feststellbar und der willkürlichen Beeinflussung durch die Vertragsparteien entzogen ist.« Nach dem Rechtssatz kann die Dauer auch an ein bestimmtes Ereignis anknüpfen, dessen Eintritt bei der Vereinbarung feststeht. § 4 Abs 3 nennt nur die Arbeit und die kalendermäßig bestimmte Zeit; das Modell führt das Ereignis als eigene Eingabe.
* **OGH RS0081601 (9 ObA 509/89 u. a.), zu § 4:** »Der Abschluß eines Dienstverhältnisses für die unbestimmte Zeit eines vorübergehenden Bedarfes ist im VBG nicht vorgesehen und damit - anders als nach § 1158 Abs 2 Satz 1 ABGB und § 20 Abs 5 AngG - überhaupt unzulässig.«
* **OGH RS0081784 (9 ObA 171/93 u. a.), zum Verbot der Kettendienstverträge:** »Das hier normierte Verbot von Kettendienstverträgen steht einer extensiven Interpretation von Ausnahmebestimmungen entgegen.« Die Ausnahmen des § 4a sind deshalb genau die aufgezählten.
* **OGH RS0031374 (4 Ob 19/69 u. a.), zu § 4 Abs 4:** »Die Vorschrift des § 4 Abs 4 VBG stellt einen gesetzlichen Ausschluß von sonst an sich zulässigen Kettenverträgen dar.«
* **OGH RS0113896 (9 ObA 97/00f u. a.):** »Befristete Dienstverträge sollen nur in den im Gesetz umschriebenen Fällen zulässig sein.«
* **OGH RS0103200 (9 ObA 10/96 u. a.), zu § 38 Abs 3 (Vertragslehrer):** »Im Fall einer "gemischten" Verwendung, kann diese Teilverwendung dem Ausnahmetatbestand nicht gesondert unterstellt werden« Betrifft die Lehrer; die Ausnahme „nur zur Vertretung“ des § 4a Abs 2 Z 1 verlangt im Modell ebenso eine reine Vertretung (Analogie).
* **OGH RS0008975 (4 Ob 115/79 u. a.), RS0081653 und RS0081706, zu § 4 Abs 2:** Der Vertrag muss Voll- oder Teilbeschäftigung vorsehen (RS0081706: »Im Dienstvertrag muss entweder Vollbeschäftigung oder Teilbeschäftigung vereinbart werden.«); Z 8 ist im Modell eine der Angaben. Die Folge eines Vertrags mit wechselndem Ausmaß ist nicht modelliert.
* **Nicht einschlägig:** RS0125136 (Ersatzkraft an Universitäten).

## Spannungen

### § 4 Abs 1 und Abs 9: zwei Fristen für Änderungen
**Art:** Wortlaut.
**Wortlaut:** Nach Abs 1 ist die Ausfertigung eines Nachtrags spätestens einen Monat nach dem Wirksamkeitsbeginn auszufolgen; nach Abs 9 sind die Informationen nach Abs 2 und 8 spätestens mit dem Wirksamkeitsbeginn in Form eines Nachtrags oder elektronisch zur Verfügung zu stellen.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §4“, die ersten 10 von 28 Treffern gelesen).
**Modell:** Beide Fristen werden getrennt gerechnet; die strengere gilt für die Informationen, die andere für die unterschriebene Ausfertigung.

## Befunde

* Eine Verlängerung wirkt höchstens für drei Monate befristet; danach gilt das Dienstverhältnis als von Anfang an unbefristet (`vbg_ueber_drei_monate_unbefristet`).

## Annahmen

* Fristen für das Ausfolgen und Bereitstellen sind Handlungsfristen des Dienstgebers: Sie enden am nächsten Werktag, wenn der letzte Tag auf Samstag, Sonntag oder Feiertag fällt (§ 903 ABGB, Art 5 Europäisches Fristenübereinkommen), wie `Grundlagen.Fristende.Fristfunktion.zivilrecht`.
* Die zehn Wochen des § 4a Abs 3: Als Aufnahme innerhalb gilt ein Beginn bis zum 70. Tag nach dem letzten Tag des früheren Verhältnisses; der 71. Tag (volle zehn freie Wochen) ist offen, je nachdem ob „verstrichen“ die freien Tage oder den Fristablauf meint.

## Nicht modelliert

* Vertretungszeiten vor 1999 zählen nach § 80 höchstens ein Jahr; die gekürzte Zeit rechnet `VBG.GeheimhaltungBefristung.befristungsstand80`.
* Die Rechtsfolge eines fehlenden Schriftstücks oder Mangels der Angaben: Das VBG nennt keine.
* Die Angaben des § 4 Abs 2 sind Listeneinträge; ihr Inhalt im Einzelnen wird nicht geprüft.

## Mutation

Überlebt sind `≤` gegen `<` in der Dreimonatsgrenze (bei Gleichheit derselbe Tag) und der Musterwert der Vertretungsmonate, den ohne Vertretung nichts liest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4a VBG (Dienstvertrag, Befristung, Kettenverträge, Anrechnung), OGH RS0109439, RS0081784, RS0031374 | `vbg_ueber_drei_monate_unbefristet`, `vbg_vertretung_ueber_fuenf_jahre_unbefristet`, `vbg_zweite_probezeit_unzulaessig`, `vbg_vorzeiten_bis_siebzig_tage`

namespace AustrianLawLean.VBG.Dienstvertrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende

/-! ## Schriftform und Fristen (§ 4 Abs 1 und 9) -/

/-- § 4 Abs 1: Letzter Tag, an dem die Ausfertigung eines Nachtrags auszufolgen ist: ein Monat nach dem Wirksamkeitsbeginn der
    Änderung (Wochenende und Feiertag rücken). Die Ausfertigung nach dem Beginn ist „unverzüglich“ auszufolgen, ohne Zahl. @key p4/abs1/satz1 -/
def ausfertigungAenderungBis (wirksam : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende argKalender (plusMonate wirksam 1).toTag

/-- § 4 Abs 1 Satz 2: Die Ausfertigung enthält die Informationen und ist von beiden Seiten unterschrieben. @key p4/abs1/satz2 -/
def ausfertigungOrdnungsgemaess (enthaeltInformationen unterschriebenVonBeiden schriftlich : Bool) : Bool :=
  enthaeltInformationen && unterschriebenVonBeiden && schriftlich

example : ausfertigungOrdnungsgemaess true true true = true ∧ ausfertigungOrdnungsgemaess false true true = false ∧
    ausfertigungOrdnungsgemaess true false true = false ∧ ausfertigungOrdnungsgemaess true true false = false := by decide

/-- § 4 Abs 9 Satz 1: Letzter Tag für die Informationen nach dem Beginn des Dienstverhältnisses: sieben Kalendertage.
    @key p4/abs9/satz1 -/
def informationenNachBeginnBis (beginn : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende argKalender (plusTage beginn 7).toTag

/-- § 4 Abs 9 Satz 1: Bei einer Änderung spätestens mit deren Wirksamkeitsbeginn. @key p4/abs9/satz1 -/
def informationenZurAenderungRechtzeitig (wirksam uebergabe : Datum) : Bool := Datum.le uebergabe wirksam

set_option maxRecDepth 100000 in
/-- Beispiele: Beginn 1. Februar 2027 (Montag): Informationen bis 8. Februar; Beginn 30. Jänner 2027: der 6. Februar ist ein
    Samstag, die Frist endet am Montag, 8. Februar. Nachtrag mit Wirkung 10. März 2027: Ausfertigung bis 10. April, ein Samstag,
    also bis Montag, 12. April. -/
example :
    (informationenNachBeginnBis ⟨2027, 2, 1⟩).rechtzeitig (⟨2027, 2, 8⟩ : Datum).toTag = .ja ∧
    (informationenNachBeginnBis ⟨2027, 2, 1⟩).rechtzeitig (⟨2027, 2, 9⟩ : Datum).toTag = .nein ∧
    (informationenNachBeginnBis ⟨2027, 1, 30⟩).rechtzeitig (⟨2027, 2, 8⟩ : Datum).toTag = .ja ∧
    (informationenNachBeginnBis ⟨2027, 1, 30⟩).rechtzeitig (⟨2027, 2, 9⟩ : Datum).toTag = .nein ∧
    (ausfertigungAenderungBis ⟨2027, 3, 10⟩).rechtzeitig (⟨2027, 4, 12⟩ : Datum).toTag = .ja ∧
    (ausfertigungAenderungBis ⟨2027, 3, 10⟩).rechtzeitig (⟨2027, 4, 13⟩ : Datum).toTag = .nein ∧
    informationenZurAenderungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧
    informationenZurAenderungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = false := by
  decide +kernel

/-- § 4 Abs 9 Satz 2: Elektronisch nur, wenn gespeichert und ausgedruckt werden kann und der Dienstgeber einen Übermittlungs- oder
    Empfangsnachweis erhält. @key p4/abs9/satz2 -/
def elektronischZulaessig (speicherbar ausdruckbar nachweis : Bool) : Bool := speicherbar && ausdruckbar && nachweis

example : elektronischZulaessig true true true = true ∧ elektronischZulaessig false true true = false ∧
    elektronischZulaessig true false true = false ∧ elektronischZulaessig true true false = false := by decide

/-! ## Mindestinhalt (§ 4 Abs 2, 2a und 8)

@nicht-modelliert p4/abs2/z8: Ausmaß der Wochendienstzeit als Listeneintrag; dass nur Voll- oder Teilbeschäftigung in Betracht kommt, steht in der Rechtsprechung
-/

/-- Die dreizehn Angaben des § 4 Abs 2. -/
inductive Angabe where
  /-- Z 1. -/
  | personalstelleNameGeburtsdatum
  /-- Z 2. -/
  | beginn
  /-- Z 3: Probe, bestimmte oder unbestimmte Zeit, Dauer oder Ende. -/
  | probeOderBefristung
  /-- Z 4: Bedingungen der Probezeit. -/
  | probezeitBedingungen
  /-- Z 5. -/
  | dienstort
  /-- Z 6: Vertretung. -/
  | vertretung
  /-- Z 7: Beschäftigungsart und Zuordnung. -/
  | zuordnung
  /-- Z 8. -/
  | wochendienstzeit
  /-- Z 9. -/
  | urlaubsausmass
  /-- Z 10: Kündigungsverfahren und Fristen. -/
  | kuendigungsverfahren
  /-- Z 11: Bezüge. -/
  | bezuege
  /-- Z 12: Grundausbildung. -/
  | grundausbildung
  /-- Z 13: Sozialversicherungsträger. -/
  | sozialversicherungstraeger
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Die Angaben, über die jedenfalls zu unterrichten ist. Die Bedingungen der Probezeit (Z 4) nur bei einem
    Dienstverhältnis auf Probe.
    @key p4/abs2/satz1 @key p4/abs2/z1 @key p4/abs2/z2 @key p4/abs2/z3 @key p4/abs2/z4 @key p4/abs2/z5 @key p4/abs2/z6
    @key p4/abs2/z7 @key p4/abs2/z9 @key p4/abs2/z10 @key p4/abs2/z11 @key p4/abs2/z12 @key p4/abs2/z13 -/
def erforderlicheAngaben (aufProbe : Bool) : List Angabe :=
  [.personalstelleNameGeburtsdatum, .beginn, .probeOderBefristung] ++ (if aufProbe then [.probezeitBedingungen] else []) ++
  [.dienstort, .vertretung, .zuordnung, .wochendienstzeit, .urlaubsausmass, .kuendigungsverfahren, .bezuege, .grundausbildung,
    .sozialversicherungstraeger]

example : (erforderlicheAngaben true).length = 13 ∧ (erforderlicheAngaben false).length = 12 ∧
    .probezeitBedingungen ∉ erforderlicheAngaben false := by decide

example : erforderlicheAngaben true =
    [.personalstelleNameGeburtsdatum, .beginn, .probeOderBefristung, .probezeitBedingungen, .dienstort, .vertretung, .zuordnung,
      .wochendienstzeit, .urlaubsausmass, .kuendigungsverfahren, .bezuege, .grundausbildung, .sozialversicherungstraeger] := by decide

/-- § 4 Abs 2a: Genügt für die Angabe ein Hinweis auf das Gesetz, die Verordnungen und das Sozialversicherungsrecht? Nur für
    Z 4, 9 bis 11 und 13; bei den Bezügen (Z 11) ist das Mindestmonatsentgelt trotzdem anzugeben.
    @key p4/abs2a -/
def hinweisGenuegt (a : Angabe) (mindestmonatsentgeltAngegeben : Bool) : Bool :=
  match a with
  | .probezeitBedingungen | .urlaubsausmass | .kuendigungsverfahren | .sozialversicherungstraeger => true
  | .bezuege => mindestmonatsentgeltAngegeben
  | _ => false

example : hinweisGenuegt .probezeitBedingungen false = true ∧ hinweisGenuegt .urlaubsausmass false = true ∧
    hinweisGenuegt .kuendigungsverfahren false = true ∧ hinweisGenuegt .sozialversicherungstraeger false = true ∧
    hinweisGenuegt .bezuege true = true ∧ hinweisGenuegt .bezuege false = false ∧ hinweisGenuegt .dienstort true = false := by decide

/-- Zusätzliche Angaben vor der Abreise ins Ausland (§ 4 Abs 8). -/
inductive Auslandsangabe where
  /-- Z 1: Staat und voraussichtliche Dauer. -/
  | staatUndDauer
  /-- Z 2: Währung. -/
  | waehrung
  /-- Z 3: zusätzliche Besoldungsbestandteile. -/
  | zusatzbesoldung
  /-- Z 4: Bedingungen der Rückführung. -/
  | rueckfuehrung
  deriving DecidableEq, Repr

/-- § 4 Abs 8: Bei einer Auslandsverwendung von mehr als vier Wochen (28 Tage) vor der Abreise zusätzlich zu den Angaben nach
    Abs 2. @key p4/abs8/satz1 @key p4/abs8/z1 @key p4/abs8/z2 @key p4/abs8/z3 @key p4/abs8/z4 -/
def auslandsangaben (tageImAusland : Nat) : List Auslandsangabe :=
  if 28 < tageImAusland then [.staatUndDauer, .waehrung, .zusatzbesoldung, .rueckfuehrung] else []

example : auslandsangaben 28 = [] ∧ auslandsangaben 29 = [.staatUndDauer, .waehrung, .zusatzbesoldung, .rueckfuehrung] := by decide

/-! ## Befristung und Probe (§ 4 Abs 3) -/

/-- Art des Dienstverhältnisses nach § 4 Abs 3 Satz 1. -/
inductive Befristungsart where
  /-- Auf bestimmte Zeit (Wortlaut). -/
  | befristet
  /-- Auf bestimmte Zeit nur nach der Rechtsprechung zum bestimmbaren Ereignis (RS0109439). -/
  | befristetNachRechtsprechung
  /-- Auf unbestimmte Zeit. -/
  | unbefristet
  deriving DecidableEq, Repr

/-- § 4 Abs 3 Satz 1: „nur dann“ befristet, wenn auf eine bestimmte begrenzte Arbeit oder eine kalendermäßig bestimmte Zeit
    abgestellt. @key p4/abs3/satz1 -/
def befristungsart (befristetVereinbart bestimmteBegrenzteArbeit kalendermaessigBestimmt ereignisObjektivFeststellbar : Bool) : Befristungsart :=
  if !befristetVereinbart then .unbefristet
  else if bestimmteBegrenzteArbeit || kalendermaessigBestimmt then .befristet
  else if ereignisObjektivFeststellbar then .befristetNachRechtsprechung
  else .unbefristet

example : befristungsart true true false false = .befristet ∧ befristungsart true false true false = .befristet ∧
    befristungsart true false false true = .befristetNachRechtsprechung ∧ befristungsart true false false false = .unbefristet ∧
    befristungsart false true true true = .unbefristet := by decide

/-- § 4 Abs 3 Satz 2: Höchstdauer der Probezeit: ein Monat; letzter zulässiger Tag ist der Vortag des Monatstages.
    @key p4/abs3/satz2 -/
def probezeitZulaessig (beginn ende : Datum) : Bool := Datum.le ende (vortag (plusMonate beginn 1))

example : probezeitZulaessig ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ = true ∧ probezeitZulaessig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = false := by decide

/-- § 4 Abs 3 Satz 3: Bei Verlängerung für dieselbe Verwendung ist eine weitere Probezeit unzulässig; sonst sagt der Satz nichts.
    @key p4/abs3/satz3 -/
def weiterProbezeitZulaessig (verlaengerung dieselbeVerwendung : Bool) : Option Bool :=
  if verlaengerung && dieselbeVerwendung then some false else none

/-- Befund: Wer für dieselbe Verwendung verlängert, kann nicht noch einmal auf Probe sein. -/
theorem vbg_zweite_probezeit_unzulaessig : weiterProbezeitZulaessig true true = some false ∧
    weiterProbezeitZulaessig true false = none ∧ weiterProbezeitZulaessig false true = none := by decide

/-! ## Kettenverträge (§ 4 Abs 4 und § 4a)

@nicht-modelliert p4/abs5: Zeiten eines Verwaltungspraktikums zählen nicht; in der Rechnung steht nur das Dienstverhältnis selbst
-/

/-- Die Fälle, für die § 4 Abs 4 nicht gilt (§ 4a Abs 1 und 2). -/
inductive Ausnahmefall where
  /-- § 4a Abs 1 Z 1: Kabinett, Büro eines obersten Organs oder der Regierungssprecherin. -/
  | kabinettOderBuero
  /-- § 4a Abs 1 Z 2: Zuweisung nach Art 30 Abs 5 B-VG nach dem 1. Mai 1995. -/
  | zuweisungParlament
  /-- § 4a Abs 1 Z 3: Generalsekretärin oder Generalsekretär durch Dienstvertrag. -/
  | generalsekretaer
  /-- § 4a Abs 1 Z 4: Regierungssprecherin oder Regierungssprecher. -/
  | regierungssprecher
  /-- § 4a Abs 2 Z 1: nur zur Vertretung aufgenommen. -/
  | vertretung
  /-- § 4a Abs 2 Z 2: Verlängerung zur Vertretung nach der Weiterverwendung von Lehrlingen. -/
  | lehrlingWeiterverwendungVertretung
  /-- § 4a Abs 2 Z 3: befristete Verlängerung nach dem Ausschreibungsgesetz (§§ 62, 70, 76). -/
  | ausschreibungsVerlaengerung
  /-- § 4a Abs 2 Z 4: neuerliche Übernahme nach § 86 Ausschreibungsgesetz. -/
  | ausschreibungNeuerlich
  deriving DecidableEq, Repr

/-- Angaben zum befristeten Dienstverhältnis. -/
structure Befristung where
  /-- Letzter Tag der ursprünglichen Befristung. -/
  urspruenglichesEnde : Datum
  /-- Letzter Tag der ersten vereinbarten Verlängerung, falls es eine gibt (nur einmal darf verlängert werden; eine zweite ändert
      nichts). Bei einer Ausnahme nach § 4a der letzte Tag der letzten Verlängerung. -/
  verlaengerungBis : Option Datum
  /-- Ausnahme nach § 4a Abs 1 oder 2. -/
  ausnahme : Option Ausnahmefall
  /-- Gesamte Dienstzeit der zu Vertretungszwecken eingegangenen befristeten Verhältnisse bis zum Stichtag, volle Monate. -/
  vertretungsMonate : Nat
  /-- Über die vollen Monate hinaus noch mindestens ein Tag. -/
  vertretungsResttage : Bool

/-- Der Stand des Dienstverhältnisses. -/
inductive Stand where
  /-- Befristet. -/
  | befristet
  /-- Befristet, weil § 4 Abs 4 nicht gilt (Ausnahme nach § 4a). -/
  | befristetOhneKettenregel
  /-- Von Anfang an unbefristet (§ 4 Abs 4 Satz 2). -/
  | unbefristetVonAnfang
  /-- Unbefristet ab der Fünfjahresgrenze (§ 4a Abs 4). -/
  | unbefristetAbFuenfJahren
  /-- Fortgesetzt ohne Vereinbarung oder außerhalb der Ausnahme: der Text entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Der letzte Tag, an dem eine einmalige Verlängerung noch befristet wirkt: ihr Ende, höchstens drei Monate nach dem
    ursprünglichen. -/
def kettengrenze (urspruenglichesEnde verlaengerungBis : Datum) : Datum :=
  if Datum.le verlaengerungBis (plusMonate urspruenglichesEnde 3) then verlaengerungBis else plusMonate urspruenglichesEnde 3

/-- § 4 Abs 4 und § 4a: Der Stand des Dienstverhältnisses, das am `stichtag` tatsächlich fortbesteht. Eine Verlängerung ist einmal
    und höchstens drei Monate befristet möglich; wird darüber hinaus fortgesetzt, gilt das Verhältnis als von Anfang an
    unbefristet. Ohne jede Verlängerungsvereinbarung sagt die Bestimmung nicht, ob die Fortsetzung die Verlängerung ist: bis drei
    Monate nach dem Ende offen, danach ist auch die längste zulässige Verlängerung überschritten. Die Fälle des § 4a Abs 1 und 2 sind
    ausgenommen; Vertretungsverhältnisse über zusammen fünf Jahre werden ab dann unbefristet. Ob das auch für die Verlängerung zur
    Vertretung nach einer Lehre gilt (Abs 2 Z 2, „zu Vertretungszwecken eingegangen“), ist offen.
    @key p4/abs4/satz1 @key p4/abs4/satz2 @key p4a/abs1/satz1 @key p4a/abs1/z1 @key p4a/abs1/z2 @key p4a/abs1/z3
    @key p4a/abs1/z4 @key p4a/abs1/s1 @key p4a/abs2/satz1 @key p4a/abs2/z1 @key p4a/abs2/z2 @key p4a/abs2/z3
    @key p4a/abs2/z4 @key p4a/abs4 @key p4a/abs5 -/
def befristungsstand (b : Befristung) (stichtag : Datum) : Stand :=
  let ueberFuenfJahre := 60 < b.vertretungsMonate || (b.vertretungsMonate == 60 && b.vertretungsResttage)
  if b.ausnahme == some .vertretung && ueberFuenfJahre then .unbefristetAbFuenfJahren
  else if b.ausnahme == some .lehrlingWeiterverwendungVertretung && ueberFuenfJahre then .offen
  else if b.ausnahme.isSome then
    (if Datum.le stichtag (b.verlaengerungBis.getD b.urspruenglichesEnde) then .befristetOhneKettenregel else .offen)
  else match b.verlaengerungBis with
    | none =>
      if Datum.le stichtag b.urspruenglichesEnde then .befristet
      else if Datum.le stichtag (plusMonate b.urspruenglichesEnde 3) then .offen else .unbefristetVonAnfang
    | some v => if Datum.le stichtag (kettengrenze b.urspruenglichesEnde v) then .befristet else .unbefristetVonAnfang

/-- Muster: befristet bis 31. März 2027, ohne Verlängerung, ohne Ausnahme. -/
def befristungMuster : Befristung :=
  { urspruenglichesEnde := ⟨2027, 3, 31⟩, verlaengerungBis := none, ausnahme := none, vertretungsMonate := 12, vertretungsResttage := false }

/-- Befund: Eine Verlängerung um mehr als drei Monate hilft nicht: nach drei Monaten ist das Verhältnis unbefristet, von Anfang
    an. Auch wer länger als eine Verlängerung von zwei Monaten bleibt, ist ab dann unbefristet. -/
theorem vbg_ueber_drei_monate_unbefristet :
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 9, 30⟩ } ⟨2027, 6, 30⟩ = .befristet ∧
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 9, 30⟩ } ⟨2027, 7, 1⟩ = .unbefristetVonAnfang ∧
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 5, 31⟩ } ⟨2027, 5, 31⟩ = .befristet ∧
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 5, 31⟩ } ⟨2027, 6, 1⟩ = .unbefristetVonAnfang := by
  decide

/-- Die Dreimonatsgrenze mit Verlängerungen knapp darüber und darunter. -/
example :
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 7, 31⟩ } ⟨2027, 7, 1⟩ = .unbefristetVonAnfang ∧
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 6, 15⟩ } ⟨2027, 6, 20⟩ = .unbefristetVonAnfang ∧
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 6, 15⟩ } ⟨2027, 6, 15⟩ = .befristet := by
  decide

/-- Befund: Vertretungsverträge werden ab mehr als fünf Jahren Gesamtdauer unbefristet, bei genau fünf Jahren noch nicht. -/
theorem vbg_vertretung_ueber_fuenf_jahre_unbefristet :
    befristungsstand { befristungMuster with ausnahme := some .vertretung, vertretungsMonate := 60 } ⟨2027, 3, 31⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .vertretung, vertretungsMonate := 60, vertretungsResttage := true } ⟨2027, 3, 31⟩ = .unbefristetAbFuenfJahren ∧
    befristungsstand { befristungMuster with ausnahme := some .vertretung, vertretungsMonate := 61 } ⟨2027, 3, 31⟩ = .unbefristetAbFuenfJahren := by
  decide

/-- Beispiele (alle Ausgänge und Ausnahmen; die Fünfjahresgrenze betrifft nur Vertretungen). -/
example :
    befristungsstand befristungMuster ⟨2027, 3, 31⟩ = .befristet ∧ befristungsstand befristungMuster ⟨2027, 4, 1⟩ = .offen ∧
    befristungsstand befristungMuster ⟨2027, 6, 30⟩ = .offen ∧ befristungsstand befristungMuster ⟨2027, 7, 1⟩ = .unbefristetVonAnfang ∧
    befristungsstand { befristungMuster with ausnahme := some .lehrlingWeiterverwendungVertretung, vertretungsMonate := 61 } ⟨2027, 3, 1⟩ = .offen ∧
    befristungsstand { befristungMuster with ausnahme := some .lehrlingWeiterverwendungVertretung, vertretungsMonate := 60 } ⟨2027, 3, 1⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .kabinettOderBuero, verlaengerungBis := some ⟨2028, 3, 31⟩ } ⟨2028, 3, 31⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .zuweisungParlament } ⟨2027, 4, 1⟩ = .offen ∧
    befristungsstand { befristungMuster with ausnahme := some .generalsekretaer, vertretungsMonate := 100 } ⟨2027, 3, 1⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .regierungssprecher } ⟨2027, 3, 1⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .lehrlingWeiterverwendungVertretung } ⟨2027, 3, 1⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .ausschreibungsVerlaengerung, verlaengerungBis := some ⟨2032, 3, 31⟩ } ⟨2030, 1, 1⟩ = .befristetOhneKettenregel ∧
    befristungsstand { befristungMuster with ausnahme := some .ausschreibungNeuerlich } ⟨2027, 3, 1⟩ = .befristetOhneKettenregel := by
  decide

/-- § 4a Abs 3: Sind die Zeiten eines früheren Verhältnisses (inländische Gebietskörperschaft, Eignungsausbildung,
    Verwaltungspraktikum) für dienstzeitabhängige Ansprüche zu berücksichtigen? Nur in den Fällen der Abs 1 und 2 (sonst gilt
    § 24 Abs 10), nur nach Zeitablauf oder Dienstgeberkündigung und nur, wenn nicht mehr als zehn Wochen verstrichen sind.
    @key p4a/abs3/satz1 @key p4a/abs3/z1 @key p4a/abs3/z2 -/
def vorzeitenAnrechenbar (fallNachAbs1oder2 zeitablaufOderDienstgeberKuendigung inlaendischeGebietskoerperschaftOderPraktikum : Bool)
    (letzterTagFrueher aufnahme : Datum) : Wertung.Wertung :=
  if !fallNachAbs1oder2 then .offen
  else if !zeitablaufOderDienstgeberKuendigung || !inlaendischeGebietskoerperschaftOderPraktikum then .nein
  else if aufnahme.toTag ≤ letzterTagFrueher.toTag + 70 then .ja
  else if aufnahme.toTag = letzterTagFrueher.toTag + 71 then .offen
  else .nein

/-- Befund: Bis zum 70. Tag nach dem Ende ist die frühere Zeit anzurechnen, am 72. nicht mehr. Endet es durch Kündigung der
    Vertragsbediensteten selbst, gar nicht. -/
theorem vbg_vorzeiten_bis_siebzig_tage :
    vorzeitenAnrechenbar true true true ⟨2027, 1, 1⟩ ⟨2027, 3, 12⟩ = .ja ∧
    vorzeitenAnrechenbar true true true ⟨2027, 1, 1⟩ ⟨2027, 3, 13⟩ = .offen ∧
    vorzeitenAnrechenbar true true true ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ = .nein ∧
    vorzeitenAnrechenbar true false true ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = .nein ∧
    vorzeitenAnrechenbar true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = .nein ∧
    vorzeitenAnrechenbar false true true ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = .offen := by
  decide

/-! ## Gleichbehandlung und Information (§ 4 Abs 6 und 7) -/

/-- § 4 Abs 6: Befristete dürfen gegenüber Unbefristeten nicht benachteiligt werden, außer sachliche Gründe rechtfertigen die
    unterschiedliche Behandlung. Ohne Benachteiligung sagt der Absatz nichts. @key p4/abs6 -/
def benachteiligungZulaessig (befristet benachteiligt : Bool) (sachlicheGruende : Wertung.Wertung) : Option Wertung.Wertung :=
  if befristet && benachteiligt then some sachlicheGruende else none

example : benachteiligungZulaessig true true .ja = some .ja ∧ benachteiligungZulaessig true true .nein = some .nein ∧
    benachteiligungZulaessig true true .offen = some .offen ∧ benachteiligungZulaessig false true .nein = none ∧
    benachteiligungZulaessig true false .nein = none := by decide

/-- § 4 Abs 7: Hat der Dienstgeber über frei werdende unbefristete Stellen informiert? Einzeln oder durch allgemeine Bekanntgabe an
    einer geeigneten, leicht zugänglichen Stelle in der Dienststelle. @key p4/abs7/satz1 @key p4/abs7/satz2 -/
def informationUeberUnbefristeteErfuellt (einzeln allgemein geeigneteZugaenglicheStelle : Bool) : Bool :=
  einzeln || (allgemein && geeigneteZugaenglicheStelle)

example : informationUeberUnbefristeteErfuellt true false false = true ∧ informationUeberUnbefristeteErfuellt false true true = true ∧
    informationUeberUnbefristeteErfuellt false true false = false ∧ informationUeberUnbefristeteErfuellt false false true = false := by
  decide

end AustrianLawLean.VBG.Dienstvertrag
