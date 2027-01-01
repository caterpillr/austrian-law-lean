import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Anwendungsbereich und Begründung des Dienstverhältnisses (§§ 1 bis 3 und 5 bis 9 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 1 (`NOR40093365`), § 1a (`NOR40154470`), § 2 (`NOR40030906`), § 3 (`NOR40274148`),
§ 5 (`NOR12111004`), § 5a (`NOR40250348`), § 6 (`NOR12098832`), § 7 (`NOR12098833`), § 8 (`NOR40197714`),
§ 9 (`NOR40265541`). Eine kundgemachte künftige Fassung gibt es nicht. § 4 steht in `BDG.Ernennung`.

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1). Vertragsbedienstete, Landes- und Gemeindebeamte und
Richter sind nicht erfasst; für sie geben die Funktionen keine Auskunft über das BDG.

Zitate:
* **§ 1 Abs 1 BDG:** „Dieses Bundesgesetz ist auf alle Bediensteten anzuwenden, die in einem öffentlich-rechtlichen
  Dienstverhältnis zum Bund stehen.“
* **§ 1 Abs 2 und 3 BDG:** „ist dieses Bundesgesetz nicht anzuwenden.“ (Richteramtsanwärter und Richter) und „Auf die im
  Art. IIa RStDG angeführten Staatsanwälte ist dieses Bundesgesetz nur anzuwenden, soweit dies ausdrücklich bestimmt wird.“
* **§ 2 Abs 1 und 2 BDG:** „Ernennung ist die bescheidmäßige Verleihung einer Planstelle.“ „Abweichend vom Abs. 1 bedarf
  es keiner Ernennung, wenn“ … „der Bundespräsident das Recht der Ernennung auf die neue Planstelle gemäß Art. 66 B-VG
  übertragen hat.“
* **§ 2 Abs 4 Z 1 BDG:** „mit der Rechtskraft der Verwendungsänderung oder Versetzung, sofern im Bescheid kein
  späterer Wirksamkeitstermin festgelegt oder vorbehalten ist, oder,“
* **§ 5 Abs 2 BDG:** „Der Ernennungsbescheid ist dem Beamten spätestens an dem im Bescheid angeführten Tag der
  Wirksamkeit der Ernennung zuzustellen. Ist dies aus Gründen, die nicht vom Beamten zu vertreten sind, nicht möglich,
  so gilt die Zustellung als rechtzeitig, wenn sie innerhalb von zwei Wochen nach Wegfall des Hindernisses nachgeholt
  wird. Erfolgt die Zustellung nicht rechtzeitig, wird die Ernennung abweichend vom Abs. 1 mit dem Tag der Zustellung
  wirksam.“
* **§ 5a Abs 4 Satz 1 BDG:** „Die Informationen nach Abs. 1 und 3 sind jedenfalls innerhalb von sieben Kalendertagen nach
  Beginn und spätestens mit dem Wirksamkeitsbeginn jeder Änderung des Dienstverhältnisses schriftlich in Form einer
  Mitteilung oder in elektronischer Form zur Verfügung zu stellen.“
* **§ 6 Abs 2 BDG:** „Im Fall der Ernennung einer Person, die nicht bereits in einem Dienstverhältnis zum Bund steht,
  beginnt das öffentlich-rechtliche Dienstverhältnis abweichend vom § 5 frühestens mit dem Tag des Dienstantrittes. In
  diesem Fall tritt der Ernennungsbescheid und damit die Ernennung rückwirkend außer Kraft, wenn der Dienst nicht am Tag
  des Wirksamkeitsbeginnes der Ernennung (§ 5) angetreten wird. Diese Rechtsfolge tritt nicht ein, wenn die Säumnis
  innerhalb einer Woche gerechtfertigt und der Dienst am Tag nach dem Wegfall des Hinderungsgrundes, spätestens aber
  einen Monat nach dem Tag des Wirksamkeitsbeginnes angetreten wird.“
* **§ 6 Abs 3 BDG:** „Im Fall des Abs. 2 gilt der Dienst auch dann an einem Monatsersten als angetreten, wenn der Dienst
  zwar nicht an diesem, wohl aber am ersten Arbeitstag des Monats angetreten wird.“
* **§ 7 Abs 1 BDG:** „Der Beamte hat binnen vier Wochen nach Beginn des öffentlich-rechtlichen Dienstverhältnisses
  folgende Angelobung zu leisten:“
* **§ 8 Abs 1 und 2 BDG:** „sind mit Wirksamkeit vom 1. Jänner oder 1. Juli vorzunehmen. Außerhalb dieser Termine sind
  Ernennungen dieser Art nur zulässig, wenn wichtige dienstliche Gründe dies erfordern.“ „Die Ernennung auf eine
  Planstelle einer niedrigeren Verwendungsgruppe als jener, der der Beamte bisher angehört hat, bedarf seiner
  schriftlichen Zustimmung.“
* **§ 8 Abs 3 Satz 2 BDG:** „so kann innerhalb von sechs Monaten ab rechtskräftigem Abschluß des Verfahrens die
  vorbehaltene Ernennung mit Rückwirkung bis zum Tage des Vorbehaltes vollzogen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §6" --gericht Vwgh --text` (23 Treffer, die ersten zehn gelesen); zu
§§ 1, 2, 5, 7, 8 und 9 nicht abgefragt.
* **VwGH 94/12/0050 (ECLI:AT:VWGH:1997:1994120050.X02):** »Der Beamte hat seinen Dienst nach § 6 Abs 2 BDG 1979 dann
  angetreten, wenn er sich in der erkennbar zum Ausdruck gebrachten Bereitschaft, die ihm von der Dienstbehörde
  zugewiesene, seinem Amt entsprechende Tätigkeit unverzüglich aufzunehmen, bei jener Stelle eingefunden hat, an der er
  nach Willen der Dienstbehörde tätig sein soll« (Hinweis auf E 27.3.1958, 699/57). Die Funktion `dienstbeginn` nimmt den
  Tag des Dienstantritts in diesem Sinn als Eingabe.

**Wortlautfragen**
* § 6 Abs 2 Satz 3 sagt nicht, ab wann die Woche für die Rechtfertigung läuft; ob sie rechtzeitig war, ist Eingabe.

## Befunde

* **Wer nicht am Wirksamkeitstag antritt (`bdg_saeumnis_ohne_rechtfertigung`):** Bei einer Person ohne Bundesdienstverhältnis
  tritt die Ernennung rückwirkend außer Kraft, außer die Säumnis ist gerechtfertigt und der Dienst wird am Tag nach dem
  Wegfall des Hindernisses, spätestens einen Monat nach dem Wirksamkeitstag, angetreten. Am Monatsersten genügt der erste
  Arbeitstag.

**Annahmen:** Fristen zählen in Tagen und Monaten nach dem Kalender; bei der Angelobung wird neben dem rechnerischen
Ende das nach § 33 Abs 2 AVG verschobene Ende ausgewiesen (dazwischen offen). Bei § 5 Abs 2 und § 5a wird nicht
verschoben (Pflichten der Behörde).

**Mutation:** Der Überlebende in `angelobungRechtzeitig` ändert den Kalender der Fristfunktion; jedes Ergebnis außer `nein` wird ohnehin zu `offen`.

## Nicht modelliert

@nicht-modelliert p2/abs1: Begriffsbestimmung der Ernennung; keine eigene Rechtsfolge
@nicht-modelliert p2/abs5: Verweisungsregel auf die Verleihung einer Planstelle; sie ändert keine Funktion
@nicht-modelliert p3/abs1/satz1: die Zustimmung des Bundeskanzlers zu Planstellen ist Behördenzuständigkeit; ohne sie prüft das Modell nichts
@nicht-modelliert p3/abs1/satz2: Pflicht zur gleichmäßigen Behandlung ohne bestimmten Anspruch
@nicht-modelliert p3/abs2: Verordnungsermächtigung zu Ausnahmen von der Zustimmung; Personalorganisation
@nicht-modelliert p5/abs3: Rückwirkung bei Anrechnungen auf die Ausbildungsphase (§§ 138, 148); gehört zu späteren Paketen
@nicht-modelliert p5a/abs1/satz1: Unterrichtung über die wesentlichen Aspekte; die Einzelangaben nennt Abs 1 nur beispielhaft („jedenfalls“)
@nicht-modelliert p5a/abs1/satz2: Aufzählung der Mindestangaben
@nicht-modelliert p5a/abs1/z1, p5a/abs1/z2, p5a/abs1/z3, p5a/abs1/z4, p5a/abs1/z5, p5a/abs1/z6: Inhalt der Information; ein fehlender Punkt ändert nichts am Dienstverhältnis, das Modell prüft die Vollständigkeit nicht
@nicht-modelliert p5a/abs1/z7, p5a/abs1/z8, p5a/abs1/z9, p5a/abs1/z10, p5a/abs1/z11: Inhalt der Information; das Modell prüft die Vollständigkeit nicht
@nicht-modelliert p5a/abs3/z1, p5a/abs3/z2, p5a/abs3/z3, p5a/abs3/z4: Inhalt der Zusatzinformation bei Auslandsverwendung; Vollständigkeit wird nicht geprüft
@nicht-modelliert p7/abs2: die Angelobung vor einem beauftragten Beamten ist Form; ob eine andere Form wirkt, sagt das Modell nicht
@nicht-modelliert p9/abs1, p9/abs2, p9/abs3, p9/abs4: das Personalverzeichnis ist Verwaltung; daraus folgt kein im Modell gerechneter Anspruch

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 3, 5, 5a, 6, 7, 8, 9 BDG (Anwendungsbereich, Ernennung, Dienstbeginn, Angelobung), VwGH 94/12/0050 | `bdg_anwendbarkeit_beispiele`, `bdg_saeumnis_ohne_rechtfertigung`, `bdg_dienstbeginn_beispiele`, `bdg_wirksamkeit_beispiele`, `bdg_verleihung_beispiele`, `bdg_information_beispiele`, `bdg_vorbehalt_beispiele`

namespace AustrianLawLean.BDG.Dienstverhaeltnis

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Anwendungsbereich (§§ 1, 1a BDG) -/

/-- Wessen Dienstverhältnis es ist. -/
inductive Dienstrechtsstatus where
  /-- Öffentlich-rechtliches Dienstverhältnis zum Bund. -/
  | bundesbeamter
  /-- Richteramtsanwärterin, Richteramtsanwärter, Richterin oder Richter nach Art I RStDG. -/
  | richter
  /-- Staatsanwältin oder Staatsanwalt nach Art IIa RStDG. -/
  | staatsanwalt
  /-- Vertragsbedienstete, Landes- oder Gemeindebedienstete oder andere. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1: Ist das BDG anzuwenden? `ausdruecklichBestimmt` heißt: Die anzuwendende Bestimmung gilt ausdrücklich auch für
    Staatsanwälte. Für andere Bedienstete sagt § 1 nichts (`offen`), ein anderes Gesetz kann auf das BDG verweisen.

    @key p1/abs1/satz1, p1/abs1/satz2, p1/abs2, p1/abs3 -/
def anwendbarkeit (s : Dienstrechtsstatus) (ausdruecklichBestimmt : Bool) : Wertung :=
  match s with
  | .bundesbeamter => .ja
  | .richter => .nein
  | .staatsanwalt => Wertung.ofBool ausdruecklichBestimmt
  | .sonstiger => .offen

/-- Beispiele: Alle vier Gruppen, Staatsanwälte in beiden Fällen. -/
theorem bdg_anwendbarkeit_beispiele :
    anwendbarkeit .bundesbeamter false = .ja ∧ anwendbarkeit .richter true = .nein ∧
    anwendbarkeit .staatsanwalt true = .ja ∧ anwendbarkeit .staatsanwalt false = .nein ∧
    anwendbarkeit .sonstiger true = .offen := by
  decide

/-- Eine Bestimmung des BDG, bei der es um eingetragene Partnerinnen und Partner gehen kann. -/
inductive Partnerbestimmung where
  /-- § 42 Abs 2. -/
  | p42abs2
  /-- § 50b Abs 1 Z 3. -/
  | p50babs1z3
  /-- § 75 Abs 4 Z 1 lit c. -/
  | p75abs4
  /-- § 76 Abs 2. -/
  | p76abs2
  /-- Eine andere Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 1a: Gilt die Bestimmung sinngemäß für eingetragene Partnerinnen und Partner nach dem EPG? Für die vier genannten
    ja; für andere sagt § 1a nichts.

    @key p1a/t1 -/
def giltFuerEingetragenePartner : Partnerbestimmung → Wertung
  | .andere => .offen
  | _ => .ja

/-- Beispiele: die vier Fälle und der Rest. -/
theorem bdg_partnerbestimmungen :
    giltFuerEingetragenePartner .p42abs2 = .ja ∧ giltFuerEingetragenePartner .p50babs1z3 = .ja ∧
    giltFuerEingetragenePartner .p75abs4 = .ja ∧ giltFuerEingetragenePartner .p76abs2 = .ja ∧
    giltFuerEingetragenePartner .andere = .offen := by
  decide

/-! ## Ernennung und Verleihung einer Planstelle (§ 2 BDG) -/

/-- § 2 Abs 2: Braucht es keine Ernennung? Alle drei Bedingungen: Abberufung durch Verwendungsänderung oder Versetzung,
    gleiche Verwendungsgruppe, Übertragung des Ernennungsrechts auf die neue Planstelle nach Art 66 B-VG.

    @key p2/abs2/satz1, p2/abs2/z1, p2/abs2/z2, p2/abs2/z3 -/
def keineErnennungNoetig (abberufung gleicheVerwendungsgruppe rechtUebertragen : Bool) : Bool :=
  abberufung && gleicheVerwendungsgruppe && rechtUebertragen

/-- § 2 Abs 3: Liegt (auch) eine Verwendungsänderung vor? Ja, wenn der Arbeitsplatz wegen geänderter Aufgaben anders
    bewertet wird oder eine befristete Ernennung ohne Weiterbestellung endet; andere Fälle regelt der Absatz nicht.

    @key p2/abs3/satz1, p2/abs3/z1, p2/abs3/z2 -/
def verwendungsaenderungNachAbs3 (neuBewertet befristungEndetOhneWeiterbestellung : Bool) : Wertung :=
  if neuBewertet || befristungEndetOhneWeiterbestellung then .ja else .offen

/-- Was der Bescheid über den Wirksamkeitstermin sagt. -/
inductive Termin where
  /-- Kein späterer Termin festgelegt oder vorbehalten. -/
  | keiner
  /-- Ein späterer Termin ist festgelegt. -/
  | festgelegt (tag : Datum)
  /-- Der Termin ist vorbehalten und noch nicht bestimmt. -/
  | vorbehalten
  deriving DecidableEq, Repr

/-- § 2 Abs 4: Wann ist die Planstelle verliehen? Mit Dienstauftrag (Z 2, Verwendungsänderung oder Versetzung nach
    § 41) mit dem verfügten Wirksamkeitszeitpunkt, sonst mit der Rechtskraft, oder mit dem im Bescheid festgelegten
    späteren Tag; bei vorbehaltenem Termin steht er noch nicht fest.

    @key p2/abs4/satz1, p2/abs4/z1, p2/abs4/z2 -/
def planstelleVerliehenAm (dienstauftrag : Bool) (verfuegt rechtskraft : Datum) (termin : Termin) : Option Datum :=
  if dienstauftrag then some verfuegt
  else match termin with
    | .keiner => some rechtskraft
    | .festgelegt d => some d
    | .vorbehalten => none

/-- Beispiele: Rechtskraft, späterer Termin, Vorbehalt, Dienstauftrag; ohne eine der drei Bedingungen braucht es eine
    Ernennung. -/
theorem bdg_verleihung_beispiele :
    planstelleVerliehenAm false ⟨2027, 5, 1⟩ ⟨2027, 3, 10⟩ .keiner = some ⟨2027, 3, 10⟩ ∧
    planstelleVerliehenAm false ⟨2027, 5, 1⟩ ⟨2027, 3, 10⟩ (.festgelegt ⟨2027, 4, 1⟩) = some ⟨2027, 4, 1⟩ ∧
    planstelleVerliehenAm false ⟨2027, 5, 1⟩ ⟨2027, 3, 10⟩ .vorbehalten = none ∧
    planstelleVerliehenAm true ⟨2027, 5, 1⟩ ⟨2027, 3, 10⟩ .keiner = some ⟨2027, 5, 1⟩ ∧
    keineErnennungNoetig true true true = true ∧ keineErnennungNoetig false true true = false ∧
    keineErnennungNoetig true false true = false ∧ keineErnennungNoetig true true false = false ∧
    verwendungsaenderungNachAbs3 true false = .ja ∧ verwendungsaenderungNachAbs3 false true = .ja ∧
    verwendungsaenderungNachAbs3 false false = .offen := by
  decide

/-! ## Ernennungsbescheid und Wirksamkeit (§ 5 BDG) -/

/-- Eine Angabe, die der Ernennungsbescheid enthalten muss. -/
inductive Bescheidangabe where
  /-- Die Planstelle. -/
  | planstelle
  /-- Der Amtstitel. -/
  | amtstitel
  /-- Der Tag der Wirksamkeit. -/
  | wirksamkeitstag
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Welche Pflichtangaben fehlen im Ernennungsbescheid? Die Folge eines Fehlens nennt der Absatz nicht.

    @key p5/abs1 -/
def fehlendeBescheidangaben (planstelle amtstitel wirksamkeitstag : Bool) : List Bescheidangabe :=
  (if planstelle then [] else [.planstelle]) ++ (if amtstitel then [] else [.amtstitel])
    ++ (if wirksamkeitstag then [] else [.wirksamkeitstag])

/-- § 5 Abs 2: Wann wird die Ernennung wirksam? Bei Zustellung bis zum Wirksamkeitstag an diesem; sonst gilt die
    Zustellung als rechtzeitig, wenn die Person die Verspätung nicht zu vertreten hat und die Zustellung innerhalb von
    zwei Wochen (14 Tagen) nach Wegfall des Hindernisses nachgeholt wird; sonst wirkt die Ernennung mit der Zustellung.

    @key p5/abs2/satz1, p5/abs2/satz2, p5/abs2/satz3 -/
def wirksamkeitErnennung (wirksamTag zugestellt : Datum) (vomBeamtenZuVertreten : Bool)
    (hindernisWeggefallen : Datum) : Datum :=
  if le zugestellt wirksamTag then wirksamTag
  else if !vomBeamtenZuVertreten && le zugestellt (plusTage hindernisWeggefallen 14) then wirksamTag
  else zugestellt

/-- Beispiele: rechtzeitig, am 14. Tag nach Wegfall noch rechtzeitig, am 15. nicht, und bei eigenem Verschulden mit der
    Zustellung. -/
theorem bdg_wirksamkeit_beispiele :
    wirksamkeitErnennung ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧
    wirksamkeitErnennung ⟨2027, 3, 1⟩ ⟨2027, 3, 24⟩ false ⟨2027, 3, 10⟩ = ⟨2027, 3, 1⟩ ∧
    wirksamkeitErnennung ⟨2027, 3, 1⟩ ⟨2027, 3, 25⟩ false ⟨2027, 3, 10⟩ = ⟨2027, 3, 25⟩ ∧
    wirksamkeitErnennung ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ true ⟨2027, 3, 2⟩ = ⟨2027, 3, 2⟩ ∧
    fehlendeBescheidangaben true true true = [] ∧
    fehlendeBescheidangaben false true false = [.planstelle, .wirksamkeitstag] ∧
    fehlendeBescheidangaben true false true = [.amtstitel] := by
  decide

/-! ## Information über das Dienstverhältnis (§ 5a BDG) -/

/-- § 5a Abs 4: Ist die Information rechtzeitig? Bei Beginn des Dienstverhältnisses innerhalb von sieben Kalendertagen
    nach dem Beginn; bei einer Änderung spätestens mit deren Wirksamkeitsbeginn.

    @key p5a/abs4/satz1 -/
def informationRechtzeitig (aenderung : Bool) (beginnOderWirksam tag : Datum) : Bool :=
  if aenderung then le tag beginnOderWirksam else le tag (plusTage beginnOderWirksam 7)

/-- § 5a Abs 4 Satz 2: Ist die elektronische Zurverfügungstellung zulässig? Nur wenn die Informationen gespeichert und
    ausgedruckt werden können und der Dienstgeber einen Übermittlungs- oder Empfangsnachweis erhält.

    @key p5a/abs4/satz2 -/
def elektronischZulaessig (speicherbar ausdruckbar nachweis : Bool) : Bool := speicherbar && ausdruckbar && nachweis

/-- § 5a Abs 2: Genügt für die Ziffer `z` des Abs 1 ein Hinweis auf die Vorschriften? Nur für Z 3, 7 bis 9 und 11; bei
    Z 9 ist trotzdem der Mindestmonatsbezug anzugeben.

    @key p5a/abs2 -/
def hinweisGenuegt (z : Nat) : Bool := z == 3 || (7 ≤ z && z ≤ 9) || z == 11

/-- § 5a Abs 3: Sind zusätzliche Informationen vor der Abreise nötig? Bei einer Verwendung im Ausland, die länger als
    vier Wochen (28 Tage) dauert.

    @key p5a/abs3/satz1 -/
def auslandsinformationNoetig (tage : Nat) : Bool := decide (28 < tage)

/-- Beispiele: beide Seiten der sieben Tage, der 28 Tage und der elektronischen Form. -/
theorem bdg_information_beispiele :
    informationRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧
    informationRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = false ∧
    informationRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    informationRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = false ∧
    elektronischZulaessig true true true = true ∧ elektronischZulaessig false true true = false ∧
    elektronischZulaessig true false true = false ∧ elektronischZulaessig true true false = false ∧
    hinweisGenuegt 3 = true ∧ hinweisGenuegt 6 = false ∧ hinweisGenuegt 7 = true ∧ hinweisGenuegt 9 = true ∧
    hinweisGenuegt 10 = false ∧ hinweisGenuegt 11 = true ∧ hinweisGenuegt 12 = false ∧
    auslandsinformationNoetig 28 = false ∧ auslandsinformationNoetig 29 = true := by
  decide

/-! ## Beginn und Dienstantritt (§ 6 BDG) -/

/-- Ergebnis zum Beginn des Dienstverhältnisses. -/
inductive Dienstbeginn where
  /-- Das Dienstverhältnis beginnt an diesem Tag. -/
  | beginnt (tag : Datum)
  /-- Die Ernennung ist rückwirkend außer Kraft getreten. -/
  | ernennungAusserKraft
  deriving DecidableEq, Repr

/-- Der Dienstantritt einer Person ohne Bundesdienstverhältnis. -/
structure Antritt where
  /-- Tag des Dienstantritts. -/
  tag : Datum
  /-- Der Tag ist der erste Arbeitstag seines Monats (§ 6 Abs 3). -/
  ersterArbeitstagDesMonats : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 3: Wann beginnt das Dienstverhältnis? Wer schon Bundesbeamter ist, dessen Dienstverhältnis besteht
    (`none`, Abs 1: begründet wird es nicht neu). Wer schon in einem Dienstverhältnis zum Bund steht (aber nicht
    Beamter ist), für den gilt Abs 2 nicht; es beginnt mit dem Wirksamkeitstag. Sonst mit dem Dienstantritt am
    Wirksamkeitstag (Abs 3: am ersten Arbeitstag eines Monats gilt der Monatserste als angetreten) oder, bei innerhalb
    einer Woche gerechtfertigter Säumnis, mit dem Antritt am Tag nach dem Wegfall des Hinderungsgrundes bis spätestens
    einen Monat nach dem Wirksamkeitstag; sonst tritt die Ernennung außer Kraft.

    @key p6/abs1, p6/abs2/satz1, p6/abs2/satz2, p6/abs2/satz3, p6/abs3 -/
def dienstbeginn (bereitsBundesbeamter bereitsImBundesdienst : Bool) (wirksamTag : Datum) (antritt : Option Antritt)
    (saeumnisGerechtfertigt : Bool) (wegfall : Datum) : Option Dienstbeginn :=
  if bereitsBundesbeamter then none
  else if bereitsImBundesdienst then some (.beginnt wirksamTag)
  else match antritt with
    | none => some .ernennungAusserKraft
    | some a =>
      if a.tag == wirksamTag then some (.beginnt wirksamTag)
      else if wirksamTag.tag == 1 && a.ersterArbeitstagDesMonats && a.tag.jahr == wirksamTag.jahr
          && a.tag.monat == wirksamTag.monat then some (.beginnt wirksamTag)
      else if saeumnisGerechtfertigt && a.tag == folgetag wegfall && le a.tag (plusMonate wirksamTag 1) then
        some (.beginnt a.tag)
      else some .ernennungAusserKraft

/-- Befund: Ohne rechtzeitig gerechtfertigte Säumnis führt jeder spätere Antritt, der nicht am ersten Arbeitstag eines
    Monats mit Wirksamkeit am Monatsersten erfolgt, dazu, dass die Ernennung außer Kraft tritt. -/
theorem bdg_saeumnis_ohne_rechtfertigung (w : Datum) (a : Antritt) (wg : Datum) (h1 : a.tag ≠ w)
    (h2 : w.tag ≠ 1) : dienstbeginn false false w (some a) false wg = some .ernennungAusserKraft := by
  have e1 : (a.tag == w) = false := by simp [h1]
  have e2 : (w.tag == 1) = false := by simp [h2]
  simp [dienstbeginn, e1, e2]

/-- Beispiele (Wirksamkeit 1. März 2027): alle Wege und beide Seiten der Monatsfrist. -/
theorem bdg_dienstbeginn_beispiele :
    dienstbeginn true true ⟨2027, 3, 1⟩ none false ⟨2027, 3, 1⟩ = none ∧
    dienstbeginn false true ⟨2027, 3, 1⟩ none false ⟨2027, 3, 1⟩ = some (.beginnt ⟨2027, 3, 1⟩) ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ none true ⟨2027, 3, 5⟩ = some .ernennungAusserKraft ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 3, 1⟩, false⟩) false ⟨2027, 3, 1⟩ = some (.beginnt ⟨2027, 3, 1⟩) ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 3, 2⟩, true⟩) false ⟨2027, 3, 1⟩ = some (.beginnt ⟨2027, 3, 1⟩) ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 3, 11⟩, false⟩) true ⟨2027, 3, 10⟩ = some (.beginnt ⟨2027, 3, 11⟩) ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 4, 1⟩, false⟩) true ⟨2027, 3, 31⟩ = some (.beginnt ⟨2027, 4, 1⟩) ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 4, 2⟩, false⟩) true ⟨2027, 4, 1⟩ = some .ernennungAusserKraft ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 3, 12⟩, false⟩) true ⟨2027, 3, 10⟩ = some .ernennungAusserKraft ∧
    dienstbeginn false false ⟨2027, 3, 1⟩ (some ⟨⟨2027, 4, 1⟩, true⟩) false ⟨2027, 3, 1⟩ = some .ernennungAusserKraft ∧
    dienstbeginn false false ⟨2027, 3, 2⟩ (some ⟨⟨2027, 3, 3⟩, true⟩) false ⟨2027, 3, 2⟩ = some .ernennungAusserKraft := by
  decide

/-! ## Angelobung (§ 7 BDG) -/

/-- § 7 Abs 1: Ist die Angelobung binnen vier Wochen (28 Tage) nach Beginn geleistet? Bis zum rechnerischen Ende ja;
    fällt dieses auf einen nach § 33 Abs 2 AVG freien Tag, ist die Leistung bis zum nächsten Werktag offen (ob die Regel
    des AVG für diese Frist gilt, ist offen), danach nein.

    @key p7/abs1 -/
def angelobungRechtzeitig (beginn tag : Datum) : Wertung :=
  let ende := plusTage beginn 28
  if le tag ende then .ja
  else match (Fristende.Fristfunktion.handlung .avg33).ende (Fristende.argKalender .offen) (toTag ende) |>.rechtzeitig (toTag tag) with
    | .nein => .nein
    | _ => .offen

/-- Beispiele (Beginn 5. März 2027): Fristende Freitag, 2. April; Beginn 6. März: Ende Samstag, 3. April, dann bis
    Montag offen, am Dienstag nein. -/
theorem bdg_angelobung_beispiele :
    angelobungRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 4, 2⟩ = .ja ∧ angelobungRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 4, 3⟩ = .nein ∧
    angelobungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 3⟩ = .ja ∧ angelobungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 5⟩ = .offen ∧
    angelobungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 6⟩ = .nein := by
  decide +kernel

/-! ## Ernennung (§ 8 BDG) -/

/-- § 8 Abs 1: Wahrt der Wirksamkeitstag die Terminvorschrift? `betroffen` heißt: Ernennung auf eine höhere Dienstklasse
    oder Dienststufe oder (bei Lehrpersonen) auf eine der genannten Leitungen. Außerhalb von 1. Jänner und 1. Juli nur, wenn
    wichtige dienstliche Gründe es erfordern (Wertung). Für andere Ernennungen gilt Abs 1 nicht.

    @key p8/abs1/satz1, p8/abs1/satz2 -/
def terminGewahrt (betroffen : Bool) (wirksam : Datum) (wichtigeGruende : Wertung) : Wertung :=
  if !betroffen then .ja
  else if wirksam.tag == 1 && (wirksam.monat == 1 || wirksam.monat == 7) then .ja
  else wichtigeGruende

/-- § 8 Abs 2: Ist die Ernennung auf eine Planstelle zulässig, was die Zustimmung betrifft? Bei einer niedrigeren
    Verwendungsgruppe nur mit schriftlicher Zustimmung.

    @key p8/abs2 -/
def zustimmungGewahrt (niedrigereVerwendungsgruppe schriftlicheZustimmung : Bool) : Bool :=
  !niedrigereVerwendungsgruppe || schriftlicheZustimmung

/-- Wie das Verfahren endet, wegen dessen die Ernennung vorbehalten war (§ 8 Abs 3 Satz 2). -/
inductive Vorbehaltsende where
  /-- Suspendierung ohne Einleitung eines Disziplinarverfahrens aufgehoben. -/
  | suspendierungAufgehoben
  /-- Einstellung. -/
  | einstellung
  /-- Freispruch. -/
  | freispruch
  /-- Schuldspruch ohne Strafe. -/
  | schuldspruchOhneStrafe
  /-- Verweis. -/
  | verweis
  /-- Geldbuße. -/
  | geldbusse
  /-- Eine schwerere Strafe. -/
  | schwerereStrafe
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Kann die Ernennung eines Beamten unter Offenhalten der Planstelle vorbehalten werden? Bei (vorläufiger)
    Suspendierung oder eingeleitetem Disziplinarverfahren (Ermessen).

    @key p8/abs3/satz1 -/
def vorbehaltMoeglich (suspendiert verfahrenEingeleitet : Bool) : Bool := suspendiert || verfahrenEingeleitet

/-- § 8 Abs 3 Satz 2: Kann die vorbehaltene Ernennung mit Rückwirkung vollzogen werden? Nur nach diesen Ausgängen, innerhalb
    von sechs Monaten ab rechtskräftigem Abschluss, und die Rückwirkung reicht höchstens bis zum Tag des Vorbehalts.

    @key p8/abs3/satz2 -/
def rueckwirkendVollziehbar (ende : Vorbehaltsende) (abschluss vollzug vorbehalt rueckwirkungAb : Datum) : Bool :=
  ende != .schwerereStrafe && le vollzug (plusMonate abschluss 6) && le vorbehalt rueckwirkungAb

/-- Beispiele: Termine, Zustimmung, Vorbehalt und beide Seiten der sechs Monate und der Rückwirkung. -/
theorem bdg_vorbehalt_beispiele :
    terminGewahrt true ⟨2027, 7, 1⟩ .nein = .ja ∧ terminGewahrt true ⟨2027, 1, 1⟩ .nein = .ja ∧
    terminGewahrt true ⟨2027, 7, 2⟩ .nein = .nein ∧ terminGewahrt true ⟨2027, 3, 1⟩ .offen = .offen ∧
    terminGewahrt false ⟨2027, 3, 5⟩ .nein = .ja ∧
    zustimmungGewahrt true false = false ∧ zustimmungGewahrt true true = true ∧ zustimmungGewahrt false false = true ∧
    vorbehaltMoeglich true false = true ∧ vorbehaltMoeglich false true = true ∧ vorbehaltMoeglich false false = false ∧
    rueckwirkendVollziehbar .verweis ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = true ∧
    rueckwirkendVollziehbar .einstellung ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = false ∧
    rueckwirkendVollziehbar .geldbusse ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 4, 30⟩ = false ∧
    rueckwirkendVollziehbar .schwerereStrafe ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = false := by
  decide

end AustrianLawLean.BDG.Dienstverhaeltnis
