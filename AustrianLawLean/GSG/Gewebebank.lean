import AustrianLawLean.GSG.Dokumentation

/-!
# Gewebebank: Bewilligung, verantwortliche Person, Entgegennahme, Freigabe und Code (§§ 8, 9, 12, 15, 15a, 31, 37a GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 8 (`NOR40096675`), § 9 (`NOR40096676`), § 12 (`NOR40188207`), § 15 (`NOR40188208`), § 15a (`NOR40188219`), § 31 (`NOR40096698`), § 37a (`NOR40203837`).

Zitat (RIS, geltende Fassung):
* **§ 8 Abs 1 GSG:** „Die Verarbeitung, Lagerung oder Verteilung von Zellen und Geweben darf nur in einer Gewebebank erfolgen,
  die eine Bewilligung gemäß § 22 aufweist. Dabei bedürfen auch die anzuwendenden Verarbeitungsverfahren einer Genehmigung.“
* **§ 9 Abs 2 GSG:** „ein Studium der Humanmedizin, Zahnmedizin, Veterinärmedizin, Pharmazie oder einer anderen Biowissenschaft“
  und „nach Beendigung der genannten Ausbildung eine mindestens zweijährige Tätigkeit in einer Gewebebank“.
* **§ 12 Abs 1 GSG:** „Die Ein- und Ausfuhr von bzw. nach Drittstaaten von gewonnenen Spenden menschlicher Zellen und Gewebe zur
  Verarbeitung, Lagerung oder Verteilung darf nur durch dafür bewilligte und zertifizierte (§ 26 Abs. 1a) Gewebebanken erfolgen.“
* **§ 15 Abs 4 GSG:** „Bei einmaligen Einfuhren hat die Gewebebank sicherzustellen, dass eine Verwendung der eingeführten Zellen
  oder Gewebe bei anderen Personen als den vorgesehenen Empfängern ausgeschlossen ist.“
* **§ 15a Abs 3 GSG:** „Abs. 1 gilt nicht für“ vier Fälle (Z 1 bis 4).
* **§ 31 Abs 2 GSG:** Zellen und Gewebe einer Direktverwendungs-Verordnung können „von einer Entnahmeeinrichtung verarbeitet,
  gelagert und verteilt werden, ohne dass diese Einrichtung eine Bewilligung gemäß § 22 aufweisen muss“.
* **§ 37a Abs 2 GSG:** „Die Verpflichtung zur Anbringung des Einheitlichen Europäischen Codes gilt nicht für Zellen oder Gewebe,
  die bereits am 29. Oktober 2016 gelagert wurden, sofern die Gewebe und Zellen spätestens fünf Jahre nach diesem Zeitpunkt für
  den Verkehr freigegeben werden und ihre Rückverfolgbarkeit anderweitig gewährleistet ist.“

## Rechtsprechung

Suchweg: siehe `GSG/Aufsicht.lean`.

## Befunde

* Die Regel, dass nur eine bewilligte Gewebebank verarbeiten, lagern und verteilen darf, hat Ausnahmen außerhalb ihres
  Paragraphen: Die Verteilung darf übertragen werden (§ 11 Abs 3a), am 20. März 2008
  bestehende Gewebebanken durften bis zur Entscheidung über ihren Antrag weiterbetrieben werden (§ 37 Abs 2), und für die Zellen und Gewebe einer Verordnung nach § 31 Abs 1
  darf auch die Entnahmeeinrichtung ohne Bewilligung verarbeiten, lagern und verteilen (`direktverwendung_braucht_keine_bewilligung`).
* Zeit in der Gewebebank vor dem Studienabschluss zählt für § 9 Abs 2 nicht: Gezählt wird nur Tätigkeit nach dem Abschluss (`vor_abschluss_zaehlt_nicht`).
* Von der Pflicht zum Einheitlichen Europäischen Code sind bei Freigaben zur Verwendung beim Menschen die vier Fälle des § 15a Abs 3
  und befristet der Altbestand (§ 37a Abs 2) ausgenommen; bei Freigaben in anderen Fällen ist mindestens die Spenderkennungssequenz
  in den Begleitunterlagen zu dokumentieren (`code_ausnahmen`).

## Geltungsbeginn

Frühere Fassungen, gelesen am 28. Dezember 2026: § 12 bis 28. April 2017 (`NOR40096679`: Abs 1 ohne Bewilligung und Zertifikat,
Abs 7 mit ISBT-128-Kennzeichnung; die Regeln der heutigen Abs 3 bis 5 und 7 standen dort als Abs 3 bis 5 und 8) und § 15 bis
28. April 2017 (`NOR40096682`: ohne Abs 4, Abs 1 gleich). Für §§ 8, 9 und 31 nennt das RIS nur die Fassung von 2008.

Das GSG gilt seit 20. März 2008. § 12 Abs 1, § 15 Abs 4 und § 15a kamen mit BGBl. I Nr. 105/2016 am 29. April 2017 (§ 37a Abs 1);
die Funktionen dazu geben davor `none`.

## Nicht modelliert

* § 7 (Verordnungsermächtigung), § 8 Abs 2 Satz 1 und Abs 3 (Ausstattung nach Stand der Technik), § 8 Abs 4 (Vertrag mit einer
  anderen Gewebebank für den Fall der Einstellung), § 9 Abs 3 und 4 (Sorgfaltspflichten, unverzügliche Meldung).
* § 10 (Qualitätssystem), § 12 Abs 2 Satz 2 und 3 (Unterlagen und Rückverfolgbarkeit bei Einfuhr), § 13 und § 14 (Verarbeitung
  und Lagerung), § 15 Abs 2 und 3 (Qualität bei Verteilung, Rückrufverfahren), § 15a Abs 4, 6 und 7 (Spendennummern, Druckbild).
* § 12 Abs 2 Satz 1 (gleichwertige Standards bei der Einfuhr): reine Wertung.
* **Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 12 Abs 3 nennt keine Lieferanten in Drittstaaten,
  obwohl Abs 1 und 2 die Einfuhr von ihnen regeln.
* Ob ein Studium ‚eine andere Biowissenschaft‘ ist und ob die Erfahrung alle drei Tätigkeiten umfasst: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 12, 15, 15a GSG: Bewilligung, verantwortliche Person, Ein- und Ausfuhr, Freigabe und Einheitlicher Europäischer Code | `code_ausnahmen`, `direktverwendung_braucht_keine_bewilligung`

namespace AustrianLawLean.GSG.Gewebebank

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GSG.Einrichtung (inkrafttreten einfuhrRegelAb)

/-- Wer verarbeitet, lagert oder verteilt. -/
inductive Stelle where
  /-- Gewebebank mit Bewilligung nach § 22. -/
  | bewilligteGewebebank
  /-- Gewebebank ohne Bewilligung, die nicht unter § 37 Abs 2 fällt. -/
  | unbewilligteGewebebank
  /-- Am 20. März 2008 bestehende Gewebebank vor der Entscheidung über ihren Antrag (§ 37 Abs 2). -/
  | altbankVorEntscheidung
  /-- Gemeldete Entnahmeeinrichtung (§ 19). -/
  | entnahmeeinrichtung
  /-- Betrieb ohne Bewilligung, dem eine Gewebebank die Verteilung übertragen hat (§ 11 Abs 3a). -/
  | beauftragterBetrieb
  deriving DecidableEq, Repr

/-- Die drei Tätigkeiten des § 8 Abs 1. -/
inductive Vorgang where
  | verarbeiten
  | lagern
  | verteilen
  deriving DecidableEq, Repr

/-- § 11 Abs 3a gilt seit 16. Juli 2009 (BGBl. I Nr. 63/2009, `NOR40107321`). -/
def abs3aAb : Datum := { jahr := 2009, monat := 7, tag := 16 }

/-- § 8 Abs 1, § 11 Abs 3a und § 31 Abs 2 Z 1: ob der Bewilligungsvorbehalt der Tätigkeit nicht entgegensteht. `true` sagt nicht,
dass die Stelle sie ausüben darf: Ob etwa eine vorläufige Untersagung oder Sperre nach § 27 besteht, prüft `GSG/Aufsicht.lean`. `direktverwendbar` heißt, dass eine
Verordnung nach § 31 Abs 1 auf die Zellen oder Gewebe Anwendung findet, `verfahrenGenehmigt` die Genehmigung des
Verarbeitungsverfahrens. Die Genehmigung wird nur für das Verarbeiten verlangt (§ 8 Abs 1 Satz 2 nennt die
‚Verarbeitungsverfahren‘) und nur von der Gewebebank, nicht von der Entnahmeeinrichtung im Fall des § 31 (Lesart). `none` vor dem
20. März 2008 und für die Altbank vor der Entscheidung: Für sie gilt § 37 Abs 2 (`GSG.Aufsicht.altbankWeiterbetrieb`). -/
def bewilligungStehtNichtEntgegen (stichtag : Datum) (stelle : Stelle) (vorgang : Vorgang) (direktverwendbar verfahrenGenehmigt : Bool) :
    Option Bool :=
  if Datum.lt stichtag inkrafttreten || stelle == .altbankVorEntscheidung then none
  else some (match stelle with
    | .bewilligteGewebebank => vorgang != .verarbeiten || verfahrenGenehmigt
    | .entnahmeeinrichtung => direktverwendbar
    | .beauftragterBetrieb => vorgang == .verteilen && Datum.le abs3aAb stichtag
    | .unbewilligteGewebebank | .altbankVorEntscheidung => false)

/-- § 8 Abs 2: Ende der Mindestaufbewahrung der Schulungsdokumentation (fünf Jahre ab `beginn`). Das Gesetz nennt den Beginn
nicht; er ist Eingabe. -/
def schulungAufzubewahren (beginn stichtag : Datum) : Option Bool :=
  if Datum.lt beginn inkrafttreten then none else some (Datum.le stichtag (beginn.plusJahre 5))

/-- Die Ausbildung der verantwortlichen Person (§ 9 Abs 2). -/
structure Ausbildung where
  /-- Studium der Humanmedizin, Zahnmedizin, Veterinärmedizin, Pharmazie oder einer anderen Biowissenschaft in einem EWR-Staat oder
  der Schweiz, erfolgreich abgeschlossen. -/
  studiumEwrOderSchweiz : Bool
  /-- Andere Ausbildung, die ein anderer Vertragsstaat oder die Schweiz als gleichwertig anerkannt hat. -/
  alsGleichwertigAnerkannt : Bool
  /-- Tag des Abschlusses. -/
  abschluss : Datum
  deriving DecidableEq, Repr

/-- Eine Tätigkeit in einer Gewebebank in einem EWR-Staat oder der Schweiz, vom Tag `von` bis einschließlich `bis`. -/
structure Taetigkeit where
  von : Datum
  bis : Datum
  /-- Praktische Erfahrung bei Verarbeitung, Lagerung und Verteilung erworben. -/
  praktischeErfahrung : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 2: zweijährige Tätigkeit nach dem Abschluss. Gezählt wird erst ab dem Tag nach dem Abschluss, auch wenn die Tätigkeit
schon vorher begonnen hat. Lesart der Zählung: zwei Jahre ab diesem Beginn sind voll, wenn `bis` mindestens der Tag vor dem zweiten
Jahrestag ist. Eine einzige zusammenhängende Tätigkeit wird geprüft; ob mehrere kürzere Zeiten zusammenzuzählen sind, sagt der Text
nicht, und das Modell beantwortet es nicht. -/
def zweiJahreNachAbschluss (abschluss : Datum) (t : Taetigkeit) : Bool :=
  let beginn := if Datum.lt abschluss t.von then t.von else abschluss.folgetag
  Datum.le (beginn.plusJahre 2) t.bis.folgetag

/-- § 9 Abs 2: ob die Person als verantwortliche Person geeignet ist. -/
def qualifiziert (a : Ausbildung) (t : Taetigkeit) : Bool :=
  (a.studiumEwrOderSchweiz || a.alsGleichwertigAnerkannt) && zweiJahreNachAbschluss a.abschluss t && t.praktischeErfahrung

/-- § 9 Abs 1: eine Gewebebank muss ununterbrochen eine verantwortliche Person haben. `besetzt` sind die Zeiträume (erster und letzter
Tag) mit einer qualifizierten Person; `lueckenlos` prüft den Zeitraum von `von` bis `bis`. Die Liste muss nach dem Beginn geordnet
sein. -/
def lueckenlos (von bis : Datum) : List (Datum × Datum) → Bool
  | [] => Datum.lt bis von
  | (a, b) :: rest =>
    if Datum.lt bis von then true
    else Datum.le a von && (if Datum.lt b von then lueckenlos von bis rest else lueckenlos b.folgetag bis rest)

/-- Die Herkunft einer Spende bei der Entgegennahme (§ 12 Abs 3). -/
inductive Herkunft where
  /-- Gemeldete Entnahmeeinrichtung nach § 19. -/
  | gemeldeteEntnahmeeinrichtung
  /-- Eine Gewebebank. -/
  | gewebebank
  /-- Entnahmeeinrichtung einer anderen EWR-Vertragspartei, die Art 5 oder 6 der Richtlinie 2004/23/EG entspricht. -/
  | entnahmeeinrichtungEwr
  /-- Ein Lieferant in einem Drittstaat (Einfuhr, § 12 Abs 1 und 2). -/
  | drittstaatslieferant
  /-- Alles andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 12 Abs 3: ob eine Gewebebank die zur Verarbeitung, Lagerung oder Verteilung bestimmte Spende entgegennehmen darf.
`direkt` heißt, dass sie ohne Zwischenstelle übernommen wird. Abs 3 nennt keinen Drittstaatslieferanten, die Abs 1 und 2 setzen
die Einfuhr von ihm voraus; wie sich das verhält, sagt der Text nicht (`offen`). Abs 3 ist eine notwendige Bedingung („nur … wenn“):
`ja` heißt nur, dass er nicht entgegensteht. `none` vor dem 20. März 2008. -/
def entgegennahmeZulaessig (stichtag : Datum) (herkunft : Herkunft) (direkt : Bool) : Option Wertung :=
  if Datum.lt stichtag inkrafttreten then none
  else some (match herkunft with
    | .drittstaatslieferant => .offen
    | .andere => .nein
    | _ => .ofBool direkt)

/-- § 12 Abs 4, 5 und 7: was mit einer entgegengenommenen Spende geschehen darf. -/
inductive Verwendbarkeit where
  /-- Verarbeiten oder zur Verteilung lagern. -/
  | verarbeiten
  /-- Zu verwerfen. -/
  | verwerfen
  /-- Noch nicht: Das Ergebnis der Eignungsprüfung liegt nicht vor. -/
  | warten
  /-- Die Prüfung hat die Eignung verneint: nicht verarbeiten und nicht zur Verteilung lagern (Abs 7); was sonst geschieht,
  sagt Abs 7 nicht. -/
  | nichtZuVerarbeiten
  deriving DecidableEq, Repr

/-- § 12 Abs 4, 5 und 7: Ergebnis aus der Verpackungsprüfung (`verpackungNachStand`) und der Eignungsprüfung (`eignung`, `none`
solange sie nicht abgeschlossen ist). Die Verpackungsregel (Abs 5) geht vor. -/
def verwendbarkeit (verpackungNachStand : Bool) (eignung : Option Bool) : Verwendbarkeit :=
  if !verpackungNachStand then .verwerfen
  else match eignung with
    | none => .warten
    | some true => .verarbeiten
    | some false => .nichtZuVerarbeiten

/-- § 12 Abs 1 und § 31 Abs 2 Z 2: Ein- und Ausfuhr aus oder nach Drittstaaten. `direktverwendbar`: eine Verordnung nach § 31 Abs 1
findet Anwendung; dann dürfen Anwender direkt einführen oder entgegennehmen und die Entnahmeeinrichtung ausführen. -/
inductive Einfuehrer where
  | gewebebank (bewilligtZurEinfuhr zertifiziert : Bool)
  | anwender
  | entnahmeeinrichtung
  deriving DecidableEq, Repr

/-- Richtung des Verbringens. -/
inductive Richtung where
  | einfuhr
  | ausfuhr
  deriving DecidableEq, Repr

/-- § 12 Abs 1 (seit 29. April 2017, BGBl. I Nr. 105/2016) und § 31 Abs 2 Z 2: ob die Ein- oder Ausfuhr aus oder nach einem
Drittstaat an der Befugnis des § 12 Abs 1 oder des § 31 Abs 2 Z 2 nicht scheitert. `true` sagt nicht, dass sie zulässig ist: Die
weiteren Bedingungen (§ 12 Abs 2: gleichwertige Standards, Unterlagen, Rückverfolgbarkeit; § 11 Abs 7: Vereinbarung) sind nicht
geprüft. Nach dem Wortlaut des § 31 Abs 2 Z 2 wird der Anwender nur beim direkten
Einführen oder Entgegennehmen genannt, die Entnahmeeinrichtung nur beim Ausführen. -/
def einAusfuhrBefugnisStehtNichtEntgegen (stichtag : Datum) (e : Einfuehrer) (r : Richtung) (direktverwendbar : Bool) : Option Bool :=
  if Datum.lt stichtag einfuhrRegelAb then none
  else some (match e with
    | .gewebebank b z => b && z
    | .anwender => direktverwendbar && r == .einfuhr
    | .entnahmeeinrichtung => direktverwendbar && r == .ausfuhr)

/-- § 15 Abs 1: Freigabe zur Verteilung nur, wenn alle Anforderungen erfüllt sind (Wertung: auch der Stand der Technik) und die
verantwortliche Person sie vornimmt. -/
def freigabeZulaessig (anforderungen : Wertung) (durchVerantwortliche : Bool) : Wertung :=
  if durchVerantwortliche then anforderungen else .nein

/-- § 15 Abs 4 (seit 29. April 2017): Zellen aus einer einmaligen Einfuhr nur bei den vorgesehenen Empfängern. `true` heißt: Abs 4
steht der Verwendung nicht entgegen. -/
def einmaligeEinfuhrErlaubt (stichtag : Datum) (einmaligeEinfuhr vorgesehenerEmpfaenger : Bool) : Option Bool :=
  if Datum.lt stichtag einfuhrRegelAb then none else some (!einmaligeEinfuhr || vorgesehenerEmpfaenger)

/-- § 15a: die Freigabe. -/
structure Freigabe where
  /-- Freigegeben zur Verwendung beim Menschen (Abs 1), sonst in einem anderen Fall für den Verkehr (Abs 2). -/
  zurVerwendungBeimMenschen : Bool
  /-- Abs 3 Z 1: Keimzellen aus Partnerspenden. -/
  keimzellenPartnerspende : Bool
  /-- Abs 3 Z 2: verbleiben in derselben Einrichtung. -/
  bleibtInEinrichtung : Bool
  /-- Abs 3 Z 3: aus Drittstaaten eingeführt, über eine Gewebebank mit Einfuhrbewilligung in der Krankenanstalt der Anwendung. -/
  drittstaatUeberHausbank : Bool
  /-- Abs 3 Z 4: zur Direktverwendung direkt an Anwender verteilt. -/
  direktverwendung : Bool
  /-- Am 29. Oktober 2016 bereits gelagert. -/
  gelagertAm29Okt2016 : Bool
  /-- Rückverfolgbarkeit anderweitig gewährleistet. -/
  anderweitigRueckverfolgbar : Bool
  /-- Tag der Freigabe. -/
  freigabe : Datum
  deriving DecidableEq, Repr

/-- § 37a Abs 2: letzter Tag der fünf Jahre nach dem 29. Oktober 2016 (ein Freitag). -/
def uebergangCodeBis : Datum := { jahr := 2021, monat := 10, tag := 29 }

/-- Was bei der Freigabe an Kennzeichnung verlangt ist. -/
inductive Kennzeichnung where
  /-- Einheitlicher Europäischer Code (Abs 1, 5, 6). -/
  | europaeischerCode
  /-- Mindestens die Spenderkennungssequenz in den Begleitunterlagen (Abs 2). -/
  | spenderkennung
  /-- § 15a Abs 1 gilt nach Abs 3 nicht; dass Abs 2 dann gilt, sagt der Text nicht. -/
  | keinCodeAbs3
  /-- § 37a Abs 2 erster Satz: keine Code-Pflicht für vor dem Stichtag gelagerte Ware. -/
  | keinCodeUebergang
  deriving DecidableEq, Repr

/-- § 15a Abs 1 bis 3 und § 37a Abs 2 Satz 1 (seit 29. April 2017): welche Kennzeichnung die Freigabe verlangt. `none` davor. -/
def kennzeichnung (f : Freigabe) : Option Kennzeichnung :=
  if Datum.lt f.freigabe einfuhrRegelAb then none
  else some (
    if !f.zurVerwendungBeimMenschen then .spenderkennung
    else if f.keimzellenPartnerspende || f.bleibtInEinrichtung || f.drittstaatUeberHausbank || f.direktverwendung then .keinCodeAbs3
    else if f.gelagertAm29Okt2016 && f.anderweitigRueckverfolgbar && Datum.le f.freigabe uebergangCodeBis then .keinCodeUebergang
    else .europaeischerCode)

/-- § 15a Abs 5 und § 37a Abs 2 Satz 2: ob die Anbringung genügt. Code mit vorangestelltem ‚SEC‘ in optisch lesbarer Form,
unlöschbar und dauerhaft auf dem Etikett und in den Begleitunterlagen. Kann er aus `platzmangel` nicht auf das Etikett, oder ist es
Altbestand vom 29. Oktober 2016, der erst nach den fünf Jahren freigegeben wird und nicht etikettiert werden kann
(`altbestandNichtAnbringbar`, etwa tiefgekühlt), genügt die eindeutige Zuordnung durch die Begleitunterlagen. `none` für eine Freigabe vor dem 29. April 2017. -/
def codeAngebracht (freigabe : Datum) (etikettMitSecUndLesbar dauerhaft platzmangel altbestandNichtAnbringbar inBegleitunterlagen
    eindeutigZugeordnet : Bool) : Option Bool :=
  if Datum.lt freigabe einfuhrRegelAb then none
  else some (if platzmangel || altbestandNichtAnbringbar then inBegleitunterlagen && eindeutigZugeordnet
    else etikettMitSecUndLesbar && dauerhaft && inBegleitunterlagen)

/-! ## Sätze -/

/-- Die Genehmigung braucht die Gewebebank nur zum Verarbeiten; die Entnahmeeinrichtung darf nur Zellen der
Direktverwendungs-Verordnung; der beauftragte Betrieb darf seit dem 16. Juli 2009 nur verteilen. -/
theorem direktverwendung_braucht_keine_bewilligung :
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .entnahmeeinrichtung .verarbeiten true false = some true ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .entnahmeeinrichtung .lagern false true = some false ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .bewilligteGewebebank .verarbeiten false true = some true ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .bewilligteGewebebank .verarbeiten true false = some false ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .bewilligteGewebebank .lagern false false = some true ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .unbewilligteGewebebank .verteilen true true = some false ∧
    bewilligungStehtNichtEntgegen ⟨2009, 7, 16⟩ .beauftragterBetrieb .verteilen false false = some true ∧
    bewilligungStehtNichtEntgegen ⟨2009, 7, 15⟩ .beauftragterBetrieb .verteilen false false = some false ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .beauftragterBetrieb .lagern false false = some false ∧
    bewilligungStehtNichtEntgegen ⟨2008, 3, 19⟩ .bewilligteGewebebank .lagern false true = none ∧
    bewilligungStehtNichtEntgegen ⟨2008, 3, 20⟩ .bewilligteGewebebank .lagern false true = some true ∧
    bewilligungStehtNichtEntgegen ⟨2009, 1, 1⟩ .altbankVorEntscheidung .lagern false false = none := by decide

/-- Fünf Jahre Schulungsdokumentation: am fünften Jahrestag noch Pflicht, am Tag danach nicht. -/
theorem schulung_grenze :
    schulungAufzubewahren ⟨2020, 6, 30⟩ ⟨2025, 6, 30⟩ = some true ∧ schulungAufzubewahren ⟨2020, 6, 30⟩ ⟨2025, 7, 1⟩ = some false := by
  decide

/-- Zwei Jahre nach dem Abschluss: eine Tätigkeit vom 1. März 2020 reicht bis zum 28. Februar 2022, nicht bis zum 27.; hat sie
schon vor dem Abschluss begonnen, zählt nur die Zeit ab dem Tag danach. -/
theorem vor_abschluss_zaehlt_nicht :
    qualifiziert ⟨true, false, ⟨2020, 2, 28⟩⟩ ⟨⟨2020, 3, 1⟩, ⟨2022, 2, 28⟩, true⟩ = true ∧
    qualifiziert ⟨true, false, ⟨2020, 2, 28⟩⟩ ⟨⟨2020, 3, 1⟩, ⟨2022, 2, 27⟩, true⟩ = false ∧
    qualifiziert ⟨true, false, ⟨2020, 3, 1⟩⟩ ⟨⟨2018, 1, 1⟩, ⟨2022, 3, 1⟩, true⟩ = true ∧
    qualifiziert ⟨true, false, ⟨2020, 3, 1⟩⟩ ⟨⟨2018, 1, 1⟩, ⟨2022, 2, 28⟩, true⟩ = false ∧
    qualifiziert ⟨false, true, ⟨2015, 1, 1⟩⟩ ⟨⟨2016, 1, 1⟩, ⟨2030, 1, 1⟩, true⟩ = true ∧
    qualifiziert ⟨false, false, ⟨2015, 1, 1⟩⟩ ⟨⟨2016, 1, 1⟩, ⟨2030, 1, 1⟩, true⟩ = false ∧
    qualifiziert ⟨true, false, ⟨2015, 1, 1⟩⟩ ⟨⟨2016, 1, 1⟩, ⟨2030, 1, 1⟩, false⟩ = false := by decide +kernel

/-- Eine Lücke von einem Tag bricht die Ununterbrochenheit, ein nahtloser Wechsel nicht. -/
theorem luecke_ein_tag :
    lueckenlos ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ [(⟨2025, 1, 1⟩, ⟨2026, 6, 30⟩), (⟨2026, 7, 1⟩, ⟨2027, 1, 1⟩)] = true ∧
    lueckenlos ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ [(⟨2025, 1, 1⟩, ⟨2026, 6, 30⟩), (⟨2026, 7, 2⟩, ⟨2027, 1, 1⟩)] = false ∧
    lueckenlos ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ [(⟨2025, 1, 1⟩, ⟨2026, 6, 30⟩)] = false ∧
    lueckenlos ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ [] = false := by decide +kernel

/-- Entgegennahme nur direkt von den genannten Stellen; beim Drittstaatslieferanten offen. -/
theorem herkunft_grenzen :
    entgegennahmeZulaessig ⟨2026, 1, 1⟩ .gewebebank true = some .ja ∧
    entgegennahmeZulaessig ⟨2026, 1, 1⟩ .gemeldeteEntnahmeeinrichtung false = some .nein ∧
    entgegennahmeZulaessig ⟨2026, 1, 1⟩ .entnahmeeinrichtungEwr true = some .ja ∧
    entgegennahmeZulaessig ⟨2026, 1, 1⟩ .drittstaatslieferant true = some .offen ∧
    entgegennahmeZulaessig ⟨2026, 1, 1⟩ .andere true = some .nein ∧
    entgegennahmeZulaessig ⟨2008, 3, 19⟩ .gewebebank true = none := by decide

/-- Schlechte Verpackung führt zum Verwerfen, auch wenn die Eignung bejaht ist; ohne Prüfergebnis wird gewartet, eine verneinte
Eignung sperrt die Verarbeitung. -/
theorem verpackung_geht_vor :
    verwendbarkeit false (some true) = .verwerfen ∧ verwendbarkeit true none = .warten ∧
    verwendbarkeit true (some false) = .nichtZuVerarbeiten ∧ verwendbarkeit true (some true) = .verarbeiten := by decide

theorem einmalige_einfuhr_empfaenger :
    einmaligeEinfuhrErlaubt ⟨2026, 1, 1⟩ true false = some false ∧ einmaligeEinfuhrErlaubt ⟨2026, 1, 1⟩ true true = some true ∧
    einmaligeEinfuhrErlaubt ⟨2026, 1, 1⟩ false false = some true ∧ einmaligeEinfuhrErlaubt ⟨2017, 4, 28⟩ true true = none := by
  decide

/-- Ein- und Ausfuhr: die Gewebebank braucht Bewilligung und Zertifikat; Anwender dürfen nur bei Direktverwendungs-Zellen
einführen, Entnahmeeinrichtungen nur ausführen. -/
theorem einfuhr_grenzen :
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2026, 1, 1⟩ (.gewebebank true false) .einfuhr false = some false ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2026, 1, 1⟩ (.gewebebank true true) .ausfuhr false = some true ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2026, 1, 1⟩ .anwender .einfuhr true = some true ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2026, 1, 1⟩ .anwender .ausfuhr true = some false ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2026, 1, 1⟩ .entnahmeeinrichtung .ausfuhr true = some true ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2026, 1, 1⟩ .entnahmeeinrichtung .einfuhr true = some false ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2017, 4, 28⟩ (.gewebebank true true) .einfuhr false = none ∧
    einAusfuhrBefugnisStehtNichtEntgegen ⟨2017, 4, 29⟩ (.gewebebank true true) .einfuhr false = some true := by decide

/-- Die vier Ausnahmen vom Code, die Übergangsregel bis zum 29. Oktober 2021 und die Regelfälle. -/
theorem code_ausnahmen :
    let f : Freigabe := ⟨true, false, false, false, false, false, false, ⟨2026, 1, 1⟩⟩
    kennzeichnung f = some .europaeischerCode ∧
    kennzeichnung { f with zurVerwendungBeimMenschen := false } = some .spenderkennung ∧
    kennzeichnung { f with keimzellenPartnerspende := true } = some .keinCodeAbs3 ∧
    kennzeichnung { f with keimzellenPartnerspende := true, zurVerwendungBeimMenschen := false } = some .spenderkennung ∧
    kennzeichnung { f with bleibtInEinrichtung := true } = some .keinCodeAbs3 ∧
    kennzeichnung { f with drittstaatUeberHausbank := true } = some .keinCodeAbs3 ∧
    kennzeichnung { f with direktverwendung := true } = some .keinCodeAbs3 ∧
    kennzeichnung { f with gelagertAm29Okt2016 := true, anderweitigRueckverfolgbar := true, freigabe := ⟨2021, 10, 29⟩ }
      = some .keinCodeUebergang ∧
    kennzeichnung { f with gelagertAm29Okt2016 := true, anderweitigRueckverfolgbar := true, freigabe := ⟨2021, 10, 30⟩ }
      = some .europaeischerCode ∧
    kennzeichnung { f with gelagertAm29Okt2016 := true, freigabe := ⟨2021, 10, 29⟩ } = some .europaeischerCode ∧
    kennzeichnung { f with freigabe := ⟨2017, 4, 28⟩ } = none := by decide +kernel

/-- Platzmangel oder nicht etikettierbarer Altbestand ersetzt das Etikett durch die eindeutige Zuordnung in den Begleitunterlagen. -/
theorem code_platzmangel :
    codeAngebracht ⟨2026, 1, 1⟩ false false true false true true = some true ∧ codeAngebracht ⟨2026, 1, 1⟩ false false false true true true = some true ∧
    codeAngebracht ⟨2026, 1, 1⟩ false false true false true false = some false ∧ codeAngebracht ⟨2026, 1, 1⟩ false true false false true true = some false ∧
    codeAngebracht ⟨2026, 1, 1⟩ true false false false true true = some false ∧ codeAngebracht ⟨2026, 1, 1⟩ true true false false true false = some true ∧
    codeAngebracht ⟨2026, 1, 1⟩ true true false false false true = some false ∧
    codeAngebracht ⟨2017, 4, 28⟩ true true false false true true = none ∧
    codeAngebracht ⟨2017, 4, 29⟩ true true false false true true = some true := by decide

/-- Ohne die verantwortliche Person ist keine Freigabe zulässig; sonst entscheidet die Wertung zu den Anforderungen. -/
theorem freigabe_nur_durch_verantwortliche :
    freigabeZulaessig .ja false = .nein ∧ freigabeZulaessig .offen true = .offen ∧ freigabeZulaessig .ja true = .ja := by decide

end AustrianLawLean.GSG.Gewebebank
