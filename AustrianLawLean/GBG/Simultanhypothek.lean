import AustrianLawLean.Grundlagen.Wertung

/-!
# Simultanhypothek: Haupt- und Nebeneinlage, Gesuche und Rang (GBG §§ 105 bis 110)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 105 (`NOR12025620`), § 106 (`NOR12025621`), § 107 (`NOR12025622`), § 108 (`NOR12025623`), § 109 (`NOR12025624`), § 110 (`NOR12025625`).

Zitate:
* **§ 105 GBG:**
  * § 105 Abs 1 Satz 1: „Bei Simultanhypotheken (§ 15), die durch Eintragung in verschiedene Grundbuchseinlagen gebildet werden sollen, ist eine Einlage als Haupteinlage und sind die übrigen Einlagen als Nebeneinlagen zu bezeichnen.“
  * § 105 Abs 1 Satz 2: „Fehlt eine solche Bezeichnung, so wird die im Gesuch erstgenannte Einlage als Haupteinlage angenommen.“
  * § 105 Abs 2: „Wird um die Ausdehnung einer für dieselbe Forderung bereits haftenden Hypothek auf andere Grundbuchseinlagen angesucht, so wird die ursprünglich belastete Einlage als Haupteinlage behandelt.“
  * § 105 Abs 3: „Bei der Haupteinlage ist auf die Nebeneinlagen und bei jeder Nebeneinlage auf die Haupteinlage durch eine Anmerkung hinzuweisen.“
* **§ 106 GBG:**
  * § 106 Abs 1: „Wenn ein Gläubiger um die Ausdehnung des für seine Forderung haftenden Pfandrechtes ansucht, ist er verpflichtet, die für diese Forderung bereits bestehende Hypothek anzuzeigen, damit die Simultanhaftung angemerkt werde.“
  * § 106 Abs 2: „Den durch Verschweigung einer bereits bestehenden Hypothek entstandenen Schaden hat der Gläubiger zu tragen.“
* **§ 107 GBG:**
  * § 107 Abs 1 Satz 1: „Sollte die Anmerkung einer Simultanhaftung aus was immer für einen Grund unterblieben sein, so kann der Hypothekarschuldner um die Anmerkung ansuchen.“
  * § 107 Abs 1 Satz 2: „Die hiedurch verursachten Kosten hat der Gläubiger zu ersetzen, wenn ihm diesfalls ein Verschulden zur Last fällt.“
  * § 107 Abs 2: „Wenn ein Grundbuchsgericht bei der Bewilligung der Einverleibung oder Vormerkung des Pfandrechtes für eine Forderung wahrnimmt, daß ein Pfandrecht für diese Forderung in seinen oder in den Büchern eines anderen Grundbuchsgerichtes eingetragen ist, hat es von Amts wegen darauf Bedacht zu nehmen, die Einlage, in der das Pfandrecht eingetragen ist, als Haupteinlage anzusehen und die Grundbuchsgerichte, in deren Büchern die Forderung bereits eingetragen ist, hievon zu verständigen.“
* **§ 108 GBG:**
  * § 108 Abs 1: „Die Eintragung einer Simultanhypothek bei mehreren Grundbuchsgerichten kann unter Anschluß von Originalurkunden oder beglaubigten Abschriften (§ 88) gleichzeitig bei den einzelnen Grundbuchsgerichten verlangt oder in einem einzigen Gesuch begehrt werden.“
  * § 108 Abs 2: „Im ersten Fall sind in jedem Gesuch die Haupteinlage und alle Nebeneinlagen anzugeben.“
  * § 108 Abs 3: „Im zweiten Fall ist das Gesuch bei dem Grundbuchsgericht anzubringen, bei dem die Haupteinlage geführt werden soll, und die Reihenfolge zu bezeichnen, in der das Gesuch den übrigen Grundbuchsgerichten zur Erledigung zuzusenden ist.“
* **§ 109 GBG:**
  * § 109 Abs 1: „Wenn bei der ursprünglichen oder späteren Eintragung einer Simultanhypothek mehrere Grundbuchsgerichte mitzuwirken haben, hat jedes von ihnen hinsichtlich der in seinen Büchern enthaltenen Hypothekarobjekte über die Frage der Einverleibung oder Vormerkung des Pfandrechtes selbständig zu entscheiden und die Entscheidung dem Grundbuchsgericht der Haupteinlage bekanntzugeben.“
  * § 109 Abs 2: „Der Rekurs gegen jeden der Beschlüsse ist bei dem Grundbuchsgericht anzubringen, das ihn erlassen hat.“
  * § 109 Abs 3: „Ist die von einem Grundbuchsgericht in den Nebeneinlagen bewilligte Einverleibung oder Vormerkung im Rekursweg aufgehoben und gelöscht worden, so muß diese Löschung dem Grundbuchsgericht der Haupteinlage zur Anmerkung mitgeteilt werden.“
* **§ 110 GBG:**
  * § 110: „Für die Rangordnung einer Simultanhypothek ist bei jedem einzelnen Hypothekarobjekt der Zeitpunkt entscheidend, in dem das Ansuchen um die Bewilligung der Eintragung bei dem Grundbuchsgericht eingelangt ist, in dessen Büchern die Eintragung stattgefunden hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, „GBG § n“, höchstens zehn Treffer je Paragraph): § 105 vier, § 106 einer, § 107 keiner, § 108 drei, § 109 und § 110 keiner.

* § 105, OGH **RS0060723** (`ECLI:AT:OGH0002:1988:RS0060723`): Anmerkung bei verschieden hohen Beträgen, nur zitiert. »Anmerkung der Simultanhaftung im Umfang der Übereinstimmung, wenn eine Liegenschaft für einen größeren Betrag und die andere Liegenschaft für einen kleineren Betrag derselben Forderung haftet.«
* § 105, OGH **RS0060725** (`ECLI:AT:OGH0002:1988:RS0060725`): Anmerkung bei Einverleibung neben Vormerkung, nur zitiert. »Die Anmerkung der Simultanhaftung ist auch möglich, wenn das Pfandrecht für dieselbe Forderung in der einen Einlage einverbleibt, in der anderen aber nur vorgemerkt ist.«
* § 106, OGH **RS0003455** (`ECLI:AT:OGH0002:1986:RS0003455`): Freie Wahl des Gläubigers zwischen mehreren Sicherheiten, nur zitiert (im Verteilungsverfahren siehe `EO.Ansprueche219`). »Wenn dem Gläubiger für dieselbe Forderung mehrere Sicherheiten zustehen, haftet grundsätzlich jede Sicherheit für die ganze Forderung und der Gläubiger kann frei entscheiden, welche Sicherheit er zunächst in Anspruch nimmt oder ob er etwa mehrere Sicherheiten gleichzeitig durchsetzen will.«
* § 108, OGH **RS0061048** (`ECLI:AT:OGH0002:1995:RS0061048`): Kumulierung bei Simultanpfandrechten, nur zitiert (siehe `GBG.Gesuchsinhalt`). »Zur Kumulierung von mehreren Begehren gemäß § 86 GBG ist entweder die Einheit der Urkunde oder die Einheit des Rechts oder die Einheit der Grundbuchseinlage erforderlich. Besonderes gilt unter anderem für Simultanpfandrechte (§ 108 GBG) sowie Abschreibungen und Zuschreibungen (§ 23 LiegTeilG).«
* § 108, OGH **RS0110728** (`ECLI:AT:OGH0002:1998:RS0110728`): Ebenso, nur zitiert. »Eine der Kumulierungsmöglichkeiten außerhalb des § 86 GBG, die das Gesetz selbst vorsieht, betrifft die in § 108 GBG geregelte Eintragung von Simultanpfandrechten. Hier ist das Kumulierungshindernis außer acht zu lassen, das sich daraus ergeben könnte, daß Eintragungen in verschiedenen Grundbuchseinlagen vorzunehmen sind; es ist also so vorzugehen, als bildeten alle Grundbuchseinlagen, in denen die Simultanhypothek zu verbüchern ist, eine Einheit.«
* § 108, OGH **RS0128861** (`ECLI:AT:OGH0002:2013:RS0128861`): Vollzug bei Bewilligung durch das Titelgericht, ausdrücklich zur Rechtslage vor der GB-Novelle 2008, nicht modelliert. »Wird die (sicherungsweise) Simultanpfandrechtsvormerkung vom Titelgericht bewilligt, hat dieses das Buchgericht der Haupteinlage [hier war die Rechtslage vor der GB‑Nov 2008 maßgebend] als Exekutionsgericht unter Übersendung von Ausfertigungen des Bewilligungsbeschlusses um den Exekutionsvollzug zu ersuchen.«

Nicht übernommen: RS0026771 (Amtshaftung), RS0053965 (Briefhypothek).

VwGH (abgefragt am 22. Dezember 2026, Rechtssätze): zu § 105 zwei Treffer (2000/16/0352 als Hinweis auf 2000/16/0636), zu den übrigen keine; VfGH keine.
* § 105, VwGH 2000/16/0636 (`ECLI:AT:VWGH:2000:2000160636.X01`): Gerichtsgebühren, nur zitiert. »Die Befreiungsvorschrift der Anm 7 zur TP 9 GGG bezieht sich ohne weitere Voraussetzungen auf die Einverleibung (Vormerkung) einer Simultanhypothek und stellt insb nicht darauf ab, ob im Grundbuch die Anmerkung der Simultanhaftung vorgenommen wird bzw bereits ersichtlich ist.«

## Spannungen

Keine.

## Befunde

* **Vorrang der Ausdehnung (`haupteinlage105_beispiele`):** Bei der Ausdehnung zählt die ursprünglich belastete Einlage auch dann als Haupteinlage, wenn das Gesuch eine andere bezeichnet.
* **Rang je Einlage (`rang110_je_gericht`):** Jede Einlage hat den Rang des Einlangens bei ihrem eigenen Gericht; die Zeiten anderer Gerichte zählen nicht.

## Annahmen

* Einlagen und Gerichte sind Nummern, Zeitpunkte sind fortlaufende Zahlen.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen: `verstaendigung107`, 4 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 2 ungültig.

## Nicht modelliert

Die Pflicht zur selbständigen Entscheidung jedes Gerichts als solche (§ 109 Abs 1) und die Mitteilungswege zwischen den Gerichten.


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105 bis 110 GBG, OGH RS0060723, RS0061048, VwGH 2000/16/0636 | `haupteinlage105_beispiele`, `rang110_je_gericht`

namespace AustrianLawLean.GBG.Simultanhypothek

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 105 -/

/-- § 105 Abs 1 und 2: Welche Einlage ist die Haupteinlage? Bei der Ausdehnung eines bereits haftenden Pfandrechtes die ursprünglich belastete (Abs 2), sonst die
    bezeichnete, sonst die im Gesuch erstgenannte; `none`, wenn das Gesuch keine Einlage nennt.
    @key 10001941/p105/abs1/satz1
    @key 10001941/p105/abs1/satz2
    @key 10001941/p105/abs2 -/
def haupteinlage105 (urspruenglichBelastet bezeichnet : Option Nat) (genannt : List Nat) : Option Nat :=
  urspruenglichBelastet <|> bezeichnet <|> genannt.head?

/-- § 105 Abs 3: Die Anmerkungen: bei der Haupteinlage ein Hinweis auf alle Nebeneinlagen, bei jeder Nebeneinlage einer auf die Haupteinlage (Paare Einlage und
    Hinweisziel).
    @key 10001941/p105/abs3 -/
def anmerkungen105 (haupt : Nat) (neben : List Nat) : List (Nat × Nat) :=
  neben.map (fun n => (haupt, n)) ++ neben.map (fun n => (n, haupt))

/-! ## §§ 106 und 107 -/

/-- § 106 Abs 1: Muss der Gläubiger die bestehende Hypothek anzeigen? Wenn er um die Ausdehnung ansucht; sonst sagt Abs 1 nichts.
    @key 10001941/p106/abs1 -/
def anzeigepflicht106 (suchtUmAusdehnungAn : Bool) : Wertung := if suchtUmAusdehnungAn then .ja else .offen

/-- § 106 Abs 2: Trägt der Gläubiger den Schaden? Den durch das Verschweigen einer bestehenden Hypothek entstandenen ja; für anderen Schaden sagt Abs 2 nichts.
    @key 10001941/p106/abs2 -/
def schadenTraegtGlaeubiger106 (verschwiegen schadenDadurchEntstanden : Bool) : Wertung :=
  if verschwiegen && schadenDadurchEntstanden then .ja else .offen

/-- § 107 Abs 1 Satz 1: Kann der Hypothekarschuldner um die Anmerkung ansuchen? Wenn sie, aus welchem Grund auch immer, unterblieben ist.
    @key 10001941/p107/abs1/satz1 -/
def anmerkungAnsuchbar107 (anmerkungUnterblieben : Bool) : Wertung := if anmerkungUnterblieben then .ja else .offen

/-- § 107 Abs 1 Satz 2: Hat der Gläubiger die Kosten zu ersetzen? Die durch das Unterbleiben verursachten, wenn ihm ein Verschulden zur Last fällt; ohne
    Verschulden sagt der Satz nichts.
    @key 10001941/p107/abs1/satz2 -/
def kostenersatz107 (durchUnterbleibenVerursacht : Bool) (verschulden : Wertung) : Wertung :=
  if !durchUnterbleibenVerursacht then .offen else match verschulden with | .ja => .ja | _ => .offen

/-- § 107 Abs 2: Welche Gerichte verständigt das Grundbuchsgericht, das bei der Bewilligung wahrnimmt, dass das Pfandrecht für dieselbe Forderung schon eingetragen
    ist, und welche Einlage ist Haupteinlage? Verständigt werden die Gerichte, in deren Büchern es steht (ohne sich selbst). Haupteinlage ist die bereits bestehende
    (§ 105), sonst die einzige Einlage, in der es steht; bei mehreren ohne bestehende Haupteinlage sagt Abs 2 nicht, welche (`none`).
    @key 10001941/p107/abs2 -/
def verstaendigung107 (eigenesGericht : Nat) (bestehendeHaupteinlage : Option Nat) (eingetragenBei : List (Nat × Nat)) : Option Nat × List Nat :=
  (bestehendeHaupteinlage <|> (match eingetragenBei with | [e] => some e.2 | _ => none),
    (eingetragenBei.map (fun e => e.1)).filter (fun g => g != eigenesGericht))

/-! ## § 108 -/

/-- Die zwei Wege zur Eintragung bei mehreren Grundbuchsgerichten. -/
inductive Gesuchsform108 where
  /-- Gleichzeitige Gesuche bei den einzelnen Gerichten. -/
  | einzelnGleichzeitig
  /-- Ein einziges Gesuch. -/
  | einGesuch
  deriving DecidableEq, Repr

/-- Was an einem solchen Gesuch fehlt. -/
inductive Fehler108 where
  | urkundenNichtInOriginalOderAbschrift
  | haupteinlageFehlt
  | nebeneinlagenFehlen
  | falschesGericht
  | reihenfolgeFehlt
  deriving DecidableEq, Repr

/-- Die Angaben eines Gesuches nach § 108. -/
structure Gesuch108 where
  originaleOderBeglaubigteAbschriften : Bool
  haupteinlageAngegeben : Bool
  alleNebeneinlagenAngegeben : Bool
  beiHaupteinlagengericht : Bool
  reihenfolgeBezeichnet : Bool

/-- § 108 Abs 1 bis 3: Was fehlt? Bei gleichzeitigen Gesuchen Urkunden im Original oder in beglaubigter Abschrift (§ 88) und in jedem die Haupteinlage und alle
    Nebeneinlagen; beim einzigen Gesuch das Gericht der Haupteinlage und die Reihenfolge für die Zusendung.
    @key 10001941/p108/abs1
    @key 10001941/p108/abs2
    @key 10001941/p108/abs3 -/
def fehler108 (form : Gesuchsform108) (g : Gesuch108) : List Fehler108 :=
  match form with
  | .einzelnGleichzeitig =>
    (if g.originaleOderBeglaubigteAbschriften then [] else [.urkundenNichtInOriginalOderAbschrift]) ++
    (if g.haupteinlageAngegeben then [] else [.haupteinlageFehlt]) ++
    (if g.alleNebeneinlagenAngegeben then [] else [.nebeneinlagenFehlen])
  | .einGesuch =>
    (if g.beiHaupteinlagengericht then [] else [.falschesGericht]) ++ (if g.reihenfolgeBezeichnet then [] else [.reihenfolgeFehlt])

/-! ## §§ 109 und 110 -/

/-- § 109 Abs 1: Wem gibt ein mitwirkendes Gericht seine Entscheidung bekannt? Dem Gericht der Haupteinlage; ist es selbst das Haupteinlagengericht, niemandem.
    @key 10001941/p109/abs1 -/
def bekanntgabe109 (entscheidendes haupteinlagengericht : Nat) : Option Nat :=
  if entscheidendes = haupteinlagengericht then none else some haupteinlagengericht

/-- § 109 Abs 2: Ist der Rekurs gegen diesen Beschluss beim richtigen Gericht angebracht? Bei dem, das ihn erlassen hat.
    @key 10001941/p109/abs2 -/
def rekursRichtig109 (erlassendesGericht eingebrachtBei : Nat) : Bool := decide (erlassendesGericht = eingebrachtBei)

/-- § 109 Abs 3: Ist die Löschung dem Gericht der Haupteinlage mitzuteilen? Wenn die Einverleibung oder Vormerkung in einer Nebeneinlage im Rekursweg aufgehoben und
    gelöscht wurde; sonst sagt Abs 3 nichts.
    @key 10001941/p109/abs3 -/
def mitteilung109 (nebeneinlage imRekurswegAufgehobenUndGeloescht : Bool) : Wertung :=
  if nebeneinlage && imRekurswegAufgehobenUndGeloescht then .ja else .offen

/-- § 110: Welcher Zeitpunkt ist für den Rang an der Einlage maßgebend, die bei diesem Gericht geführt wird? Der des Einlangens bei diesem Gericht (Liste aus
    Gericht und Zeitpunkt); `none`, wenn dort nichts eingelangt ist.
    @key 10001941/p110/t1 -/
def rang110 (einlangen : List (Nat × Nat)) (gericht : Nat) : Option Nat := (einlangen.find? (fun e => e.1 = gericht)).map (fun e => e.2)

/-! ## Sätze -/

/-- § 105 Abs 1 und 2: Ausdehnung schlägt Bezeichnung, Bezeichnung schlägt Erstnennung; ohne genannte Einlage keine. -/
theorem haupteinlage105_beispiele :
    haupteinlage105 (some 7) (some 3) [1, 2] = some 7 ∧ haupteinlage105 none (some 3) [1, 2] = some 3 ∧
      haupteinlage105 none none [1, 2] = some 1 ∧ haupteinlage105 none none [] = none := by decide

/-- § 105 Abs 3: Hin- und Rückverweis. -/
theorem anmerkungen105_beispiel : anmerkungen105 1 [2, 3] = [(1, 2), (1, 3), (2, 1), (3, 1)] := by decide

/-- §§ 106 und 107. -/
theorem anzeige106_und_anmerkung107 :
    anzeigepflicht106 true = .ja ∧ anzeigepflicht106 false = .offen ∧ schadenTraegtGlaeubiger106 true true = .ja ∧
      schadenTraegtGlaeubiger106 true false = .offen ∧ schadenTraegtGlaeubiger106 false true = .offen ∧
      anmerkungAnsuchbar107 true = .ja ∧ anmerkungAnsuchbar107 false = .offen ∧ kostenersatz107 true .ja = .ja ∧
      kostenersatz107 true .nein = .offen ∧ kostenersatz107 true .offen = .offen ∧ kostenersatz107 false .ja = .offen := by decide

/-- § 107 Abs 2: Zwei andere Gerichte werden verständigt, das eigene nicht; bei mehreren Einlagen ohne bestehende Haupteinlage bleibt sie unbestimmt, sonst gilt
    die bestehende oder die einzige. -/
theorem verstaendigung107_beispiel :
    verstaendigung107 1 none [(2, 20), (3, 30), (1, 10)] = (none, [2, 3]) ∧ verstaendigung107 1 (some 30) [(2, 20), (3, 30)] = (some 30, [2, 3]) ∧
      verstaendigung107 1 none [(2, 20)] = (some 20, [2]) ∧ verstaendigung107 1 (some 10) [(2, 20)] = (some 10, [2]) ∧
      verstaendigung107 1 none [] = (none, []) := by decide

private def vollstaendig : Gesuch108 := ⟨true, true, true, true, true⟩

/-- § 108: je Weg andere Erfordernisse. -/
theorem fehler108_beispiele :
    fehler108 .einzelnGleichzeitig vollstaendig = [] ∧ fehler108 .einGesuch vollstaendig = [] ∧
      fehler108 .einzelnGleichzeitig ⟨false, false, false, false, false⟩ =
        [.urkundenNichtInOriginalOderAbschrift, .haupteinlageFehlt, .nebeneinlagenFehlen] ∧
      fehler108 .einGesuch ⟨false, false, false, false, false⟩ = [.falschesGericht, .reihenfolgeFehlt] := by decide

/-- § 109. -/
theorem mitwirkung109_beispiele :
    bekanntgabe109 2 1 = some 1 ∧ bekanntgabe109 1 1 = none ∧ rekursRichtig109 2 2 = true ∧ rekursRichtig109 2 1 = false ∧
      mitteilung109 true true = .ja ∧ mitteilung109 true false = .offen ∧ mitteilung109 false true = .offen := by decide

/-- § 110: Der Rang an jeder Einlage folgt dem Einlangen bei ihrem Gericht, nicht dem früheren Einlangen anderswo. -/
theorem rang110_je_gericht :
    rang110 [(1, 100), (2, 105)] 1 = some 100 ∧ rang110 [(1, 100), (2, 105)] 2 = some 105 ∧ rang110 [(1, 100), (2, 105)] 3 = none := by decide

end AustrianLawLean.GBG.Simultanhypothek
