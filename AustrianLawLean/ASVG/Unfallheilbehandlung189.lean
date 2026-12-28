import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Unfallheilbehandlung, Familien- und Taggeld, besondere Unterstützung, Versagung (§§ 189 bis 197 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 189 (`NOR40061177`), § 190 (`NOR12093681`), § 191 (`NOR12093682`), § 192 (`NOR40121019`), § 193 (`NOR12093684`), § 194 (`NOR40211077`), § 194a (`NOR12093686`), § 195 (`NOR40190892`), § 196 (`NOR12093688`), § 197 (`NOR40114491`).

Zitate:
* **§ 189 ASVG:**
  * § 189 Abs 1: „Die Unfallheilbehandlung hat mit allen geeigneten Mitteln die durch den Arbeitsunfall oder die Berufskrankheit hervorgerufene Gesundheitsstörung oder Körperbeschädigung sowie die durch den Arbeitsunfall oder die Berufskrankheit verursachte Minderung der Erwerbsfähigkeit bzw. der Fähigkeit zur Besorgung der lebenswichtigen persönlichen Angelegenheiten zu beseitigen oder zumindest zu bessern und eine Verschlimmerung der Folgen der Verletzung oder Erkrankung zu verhüten.“
  * § 189 Abs 2 Satz 1: „Die Unfallheilbehandlung umfaßt insbesondere:“
  * § 189 Abs 2 Z 1: „ärztliche Hilfe;“
  * § 189 Abs 2 Z 2: „Heilmittel;“
  * § 189 Abs 2 Z 3: „Heilbehelfe;“
  * § 189 Abs 2 Z 4: „Pflege in Kranken-, Kur- und sonstigen Anstalten.“
  * § 189 Abs 2 Schlussteil: „In den Fällen der Z 1 bis 4 sowie im Zusammenhang mit der körpergerechten Anpassung von Körperersatzstücken, orthopädischen Behelfen und anderen Hilfsmitteln können Reise- und Transportkosten nach Maßgabe der Bestimmungen der Satzung unter Bedachtnahme auf die wirtschaftlichen Verhältnisse des Versicherten übernommen werden.“
  * § 189 Abs 3: „(Grundsatzbestimmung) Nach Art. 12 Abs. 1 Z 1 B-VG gilt als Grundsatz, dass die Unfallversicherungsträger im Rahmen der im § 148 geregelten Beziehungen zu den landesgesundheitsfondsfinanzierten Krankenanstalten den Krankenversicherungsträgern gleichgestellt sind.“
* **§ 190 ASVG:**
  * § 190: „Die Unfallheilbehandlung wird so lange und so oft gewährt, als eine Besserung der Folgen des Arbeitsunfalles beziehungsweise der Berufskrankheit oder eine Steigerung der Erwerbsfähigkeit zu erwarten ist oder Heilmaßnahmen erforderlich sind, um eine Verschlimmerung zu verhüten.“
* **§ 191 ASVG:**
  * § 191 Abs 1: „Anspruch auf Unfallheilbehandlung besteht, wenn und soweit der Versehrte nicht auf die entsprechenden Leistungen aus einer gesetzlichen Krankenversicherung Anspruch hat bzw. für ihn kein solcher Anspruch besteht.“
  * § 191 Abs 2 Satz 1: „Der Träger der Unfallversicherung kann die Gewährung der sonst vom Träger der Krankenversicherung zu erbringenden Leistungen der im § 189 Abs. 2 bezeichneten Art jederzeit an sich ziehen.“
  * § 191 Abs 2 Satz 2: „Er tritt dann hinsichtlich dieser Leistungen dem Versehrten und seinen Angehörigen gegenüber in alle Pflichten und Rechte des Trägers der Krankenversicherung ein.“
  * § 191 Abs 2 Satz 3: „Der Träger der Unfallversicherung hat in diesen Fällen dem Träger der Krankenversicherung anzuzeigen, daß er von einem bestimmten Tage an die Heilbehandlung gewährt; von diesem Zeitpunkt an hat der Versehrte gegen den Träger der Krankenversicherung keinen Anspruch auf die entsprechenden Leistungen der Krankenversicherung.“
* **§ 192 ASVG:**
  * § 192 Satz 1: „Die gemäß § 7 Z. 2 lit. b teilversicherten Zwischenmeister (Stückmeister), die gemäß § 7 Z. 3 lit. c teilversicherten öffentlichen Verwalter, die gemäß den §§ 8 und 19 Unfallversicherten, die selbständig erwerbstätig sind, sowie ihre im Betrieb tätigen gemäß § 19 Abs. 1 Z. 2 versicherten Angehörigen, ferner die nach § 8 Abs. 1 Z 3 lit. h, i und l dieses Bundesgesetzes Teilversicherten, die gemäß den §§ 3 und 11 Abs. 1 Z. 1 des Bauern-Sozialversicherungsgesetzes Unfallversicherten sowie die gemäß § 11 Abs. 1 Z. 2 des Bauern-Sozialversicherungsgesetzes versicherten Angehörigen erhalten die Heilbehandlung gemäß § 191 erst vom Beginn des dritten Monats nach dem Eintritt des Versicherungsfalles an.“
  * § 192 Satz 2: „Der Träger der Unfallversicherung kann unter Bedachtnahme auf seine finanzielle Leistungsfähigkeit durch die Satzung bestimmen, ob, unter welchen Voraussetzungen und inwieweit schon von einem früheren Zeitpunkt an Heilbehandlung nach § 191 oder an deren Stelle Geldleistungen zu gewähren sind.“
* **§ 193 ASVG:**
  * § 193 Satz 1: „Der Träger der Unfallversicherung kann die Unfallheilbehandlung entweder unmittelbar durch hiezu bestimmte Einrichtungen oder Ärzte gewähren oder einen Krankenversicherungsträger mit der Durchführung der Heilbehandlung gegen Kostenersatz betrauen.“
  * § 193 Satz 2: „Der Träger der Krankenversicherung ist verpflichtet, einem solchen Ersuchen Folge zu leisten und die Behandlung so zu besorgen, wie es der Träger der Unfallversicherung verlangt.“
* **§ 194 ASVG:**
  * § 194 Satz 1: „In den vom Dachverband nach § 30a Abs. 1 Z 23 zu erlassenden Richtlinien ist auch die Zusammenarbeit der Träger der Kranken- und der Unfallversicherung bei der Durchführung der Unfallheilbehandlung, insbesondere hinsichtlich eines zweckmäßigen Verfahrens zur rechtzeitigen Erfassung der Verletzten für die Heilbehandlung, deren Zuweisung zu der erforderlichen fachärztlichen Behandlung oder Krankenanstaltspflege zu regeln.“
  * § 194 Satz 2: „Hiebei kann bestimmt werden, daß der in Betracht kommende Facharzt über die weitere Art der Behandlung zu entscheiden hat und bei welcher Art von Verletzungen die Unfallheilbehandlung in besonders bezeichneten Krankenanstalten stattfinden soll.“
* **§ 194a ASVG:**
  * § 194a: „Der Träger der Unfallversicherung kann unter Bedachtnahme auf seine finanzielle Leistungsfähigkeit durch die Satzung bestimmen, ob, unter welchen Voraussetzungen und inwieweit Versehrten, für die kein Anspruch auf Leistungen aus einer gesetzlichen Krankenversicherung besteht und die die Unfallheilbehandlung nicht in Anspruch genommen haben, an deren Stelle Geldleistungen zu gewähren sind.“
* **§ 195 ASVG:**
  * § 195 Abs 1 Satz 1: „Gewährt der Träger der Unfallversicherung als Unfallheilbehandlung Pflege in einer Kranken-, Kur- oder sonstigen Anstalt oder gewährt ein Träger der Krankenversicherung Anstaltspflege wegen der Folgen eines Arbeitsunfalles oder wegen einer Berufskrankheit, so gebührt dem Versehrten Familiengeld für seine Angehörigen (§ 123 Abs. 2, 4 und 7) bzw. Taggeld nach Maßgabe der Abs. 2 bis 6.“
  * § 195 Abs 1 Satz 2: „Das Familiengeld kann unmittelbar den Angehörigen ausgezahlt werden.“
  * § 195 Abs 2: „Das tägliche Familiengeld beträgt für einen Angehörigen 1,6 v. H., für jeden weiteren Angehörigen 0,4 v. H., zusammen jedoch nicht mehr als 2,8 v. H. eines Zwölftels der Bemessungsgrundlage.“
  * § 195 Abs 3: „Besteht wegen Fehlens von in Betracht kommenden Familienangehörigen kein Anspruch auf Familiengeld, so gebührt Taggeld in der Höhe von 1 v. H. eines Zwölftels der Bemessungsgrundlage.“
  * § 195 Abs 4 Satz 1: „Familiengeld und Taggeld gebühren nicht, wenn und solange der (die) Versehrte eine Pension aus der gesetzlichen Pensionsversicherung oder mehr als 50% der vollen Geld- und Sachbezüge (§ 49 Abs. 1) vor dem Eintritt der Arbeitsunfähigkeit (weiter) bezieht.“
  * § 195 Abs 4 Satz 2: „Bezieht der Versehrte 50 v. H. der vollen Geld- und Sachbezüge weiter, gebührt Familiengeld bzw. Taggeld zur Hälfte.“
  * § 195 Abs 4 Satz 3: „Eine Erhöhung der Geld- und Sachbezüge, die nach dem Beginn der Arbeitsunfähigkeit auf Grund gesetzlicher oder kollektivvertraglicher Regelungen eintritt, hat außer Betracht zu bleiben.“
  * § 195 Abs 5: „Bei Versehrten, die nach den Bestimmungen dieses Bundesgesetzes krankenversichert und vom Anspruch auf Krankengeld nicht ausgeschlossen (§ 138 Abs. 2) sind, fällt das Familiengeld bzw. das Taggeld mit Beginn der 27. Woche nach Eintritt des Versicherungsfalles an.“
  * § 195 Abs 6: „Trifft der Bezug von Krankengeld aus einer gesetzlichen Krankenversicherung oder eines Wiedereingliederungsgeldes oder einer Unterstützungsleistung bei lang andauernder Krankheit nach § 104a GSVG mit einem Anspruch auf Familiengeld bzw. Taggeld zusammen, so ruht dieser Anspruch mit dem Betrag des Krankengeldes oder des Wiedereingliederungsgeldes oder der Unterstützungsleistung; hiebei ist einem solchen Bezug die Zeit, für die gemäß § 138 Abs. 1 Anspruch auf Krankengeld nicht besteht, sowie die Zeit, für die ein Anspruch auf Krankengeld ruht, gleichzuhalten.“
  * § 195 Abs 7: „Die in der Unfallversicherung nach § 8 Abs. 1 Z 3 lit. h, i und l Teilversicherten sind vom Anspruch auf Familien- und Taggeld ausgeschlossen.“
* **§ 196 ASVG:**
  * § 196: „Für die Dauer einer Unfallheilbehandlung (§ 191) oder einer Krankenbehandlung (§ 119) kann der Träger der Unfallversicherung dem Versehrten oder seinen Angehörigen in Berücksichtigung der Schwere der Verletzungsfolgen und der langen Dauer der Behandlung eine besondere Unterstützung gewähren; eine solche Unterstützung kann unter Bedachtnahme auf die Familienverhältnisse des Versehrten und die wirtschaftliche Lage desselben bzw. der unterhaltspflichtigen Angehörigen auch zu dem Zweck gewährt werden, die Kosten des Transportes des Versehrten vom Ort der Behandlung an den Ort des Wohnsitzes ganz oder teilweise zu ersetzen.“
* **§ 197 ASVG:**
  * § 197 Abs 1: „Befolgt der Versehrte eine die Unfallheilbehandlung oder die Krankenbehandlung (§ 119) betreffende Anordnung ohne triftigen Grund nicht und wird dadurch seine Erwerbsfähigkeit ungünstig beeinflußt, so können ihm die Versehrtenrente und allfällige Zuschüsse auf Zeit ganz oder teilweise versagt werden, wenn er vorher auf die Folgen seines Verhaltens schriftlich hingewiesen worden ist.“
  * § 197 Abs 2 Satz 1: „Für die Dauer der Versagung gebührt den im Inland sich aufhaltenden Angehörigen, die im Falle des Todes des Versicherten infolge des Arbeitsunfalles (der Berufskrankheit) Anspruch auf Hinterbliebenenrenten hätten, eine Rente in der Höhe der Hälfte der versagten Rente bzw. des versagten Teiles der Rente mit Ausnahme allfälliger Kinderzuschüsse.“
  * § 197 Abs 2 Satz 2: „Zu dieser Rente gebühren allfällige Kinderzuschüsse in der Höhe der versagten Kinderzuschüsse bzw. des versagten Teiles dieser Zuschüsse.“
  * § 197 Abs 2 Satz 3: „Der Anspruch steht in folgender Reihenfolge zu: Ehegatte/Ehegattin oder eingetragener Partner/eingetragene Partnerin, Kinder, Eltern, Geschwister.“
  * § 197 Abs 2 Satz 4: „Den Leistungsansprüchen der Hinterbliebenen nach dem Ableben des Versicherten wird hiedurch nicht vorgegriffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, OGH (Justiz): § 189 (8 Treffer), § 191 (9), § 192 (4), § 193 (2), § 197 (1); §§ 190, 194, 194a, 195, 196 ohne Treffer unter diesen Normen. VwGH und VfGH nicht abgefragt.
* OGH **RS0084242** (10ObS230/93, 10ObS161/16y): »Die Unfallheilbehandlung umfaßt ebenso wie die Krankenbehandlung ärtzliche Hilfe, Heilmittel und Heilbehelfe, wobei die Aufzählung in der UV allerdings nicht taxativ ist.«
* OGH **RS0084240** (10ObS230/93, 10ObS134/17d): »§ 189 Abs 2 ASVG umfasst auch die Zahnbehandlungsleistung und Zahnersatzleistung.«
* OGH **RS0084257** (10ObS230/93 u. a.): »Bei einer Vorleistungspflicht des Trägers der Krankenversicherung ist der Anspruch auf Unfallheilbehandlung nur subsidiär.«
* OGH **RS0083928** (2Ob321/68): »Ein Ansichziehen nach § 191 Abs 2 ASVG kommt beim Krankengeld nicht in Betracht.«
* OGH **RS0083624** (10ObS229/92): »War der Versicherte im Unfallszeitpunkt nach § 8 Abs 1 Z 3 lit a ASVG in der Unfallversicherung teilversichert und gehörte demnach dem Personenkreis des § 192 ASVG an; fällt auch die Heilbehandlung gemäß § 191 ASVG durch den Träger der Unfallversicherung erst vom Beginn des dritten Monats nach dem Eintritt des Versicherungsfalles an.«
* OGH **RS0053726** (10ObS310/92): »Ausspruch des VfGH, daß im § 192 ASVG die Wortfolge "die gemäß den §§ 3 und 11 Abs 1 des BSVG Unfallversicherten" nicht verfassungswidrig ist.«
* OGH **RS0084261** (10ObS252/94 u. a.): »Ob der Träger der Unfallversicherung die Unfallheilbehandlung unmittelbar durch hiezu bestimmte Einrichtungen oder Ärzte gewährt oder einen Krankenversicherungsträger mit der Durchführung der Heilbehandlung gegen Kostenersatz betraut, liegt im freien Ermessen des Versicherungsträgers, dessen Entscheidung auch durch Klage beim Arbeitsgericht und Sozialgericht nicht angefochten werden kann.«
* OGH **RS0083949** (10ObS286/94 u. a.), Entziehung nach § 99 Abs 2, zum Vergleich: »Eine Entziehung ("Versagung") gemäß § 99 Abs 2 ASVG kommt nur in Betracht, wenn der Leistungsberechtigte trotz ausdrücklichen Hinweises auf die Folgen seines (Fehlverhaltens) Verhaltens Anordnungen des zuständigen Versicherungsträgers nicht befolgt.«

## Spannungen

**Wortlautfragen:**
* § 192 ‚vom Beginn des dritten Monats nach dem Eintritt‘: Monate ab dem Ereignistag oder Kalendermonate. Das Modell gibt zwischen den beiden Tagen ‚offen‘.
* § 195 Abs 5 ‚mit Beginn der 27. Woche‘: ob der Unfalltag zur ersten Woche zählt, sagt der Text nicht. Das Modell gibt am fraglichen Tag ‚offen‘.

## Befunde

* Die Unfallheilbehandlung der Unfallversicherung ist nachrangig: Soweit die Krankenversicherung leistet, besteht kein Anspruch; die Unfallversicherung kann die Leistungen aber an sich ziehen.
* Selbständige und weitere Teilversicherte bekommen die Heilbehandlung der Unfallversicherung erst ab dem dritten Monat, außer die Satzung sagt früher.
* Versagt werden kann die Versehrtenrente nur, wenn die versicherte Person vorher schriftlich auf die Folgen hingewiesen wurde; die Angehörigen im Inland bekommen dann die halbe Rente.

## Nicht modelliert

* @nicht-modelliert 10008147/p189/abs1: Ziel der Heilbehandlung; die Voraussetzung der Dauer steht in § 190.
* @nicht-modelliert 10008147/p189/abs3: Grundsatzbestimmung zum Krankenanstaltenrecht der Länder.
* @nicht-modelliert 10008147/p191/abs2/satz2: Eintritt in Rechte und Pflichten der Krankenversicherung als Rechtsfolge des Ansichziehens, ohne eigene Rechnung.
* @nicht-modelliert 10008147/p193/t1/satz1: Ermessen des Trägers, wie er durchführt (RS0084261), ohne Anspruch der Versicherten.
* @nicht-modelliert 10008147/p193/t1/satz2: Pflichten zwischen den Versicherungsträgern.
* @nicht-modelliert 10008147/p194/t1/satz1: Ermächtigung zu Richtlinien über die Zusammenarbeit der Träger.
* @nicht-modelliert 10008147/p194/t1/satz2: Inhalt der Richtlinien.
* Art und Umfang der Leistungen im Einzelnen und die Satzungen der Träger sind Eingaben.
* @nicht-modelliert 10008147/p195/abs1/satz2: Das Familiengeld kann unmittelbar an die Angehörigen ausgezahlt werden (Zahlungsweg).
* @nicht-modelliert 10008147/p195/abs4/satz3: Spätere gesetzliche oder kollektivvertragliche Bezugserhöhungen bleiben außer Betracht; der Vergleichsbetrag ist Eingabe ohne sie.

**Annahmen:** Die Fassungen gelten ab den Inkrafttretensdaten der Dokumente (§ 189 ab 1. 1. 2005, § 191 ab 1. 1. 1977, § 192 ab 1. 9. 2010, § 195 ab 19. 1. 2017, § 197 ab 1. 1. 2010, § 194a ab 1. 1. 1983, § 196 ab 1. 1. 1982); davor geben die Funktionen mit Stichtag keine Antwort. Die Funktionen ohne Stichtag (zu §§ 189, 190, Teile von §§ 195 und 197) rechnen die geltende Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 189 bis 197 ASVG, OGH RS0084242, RS0084257, RS0083624 | `asvg_subsidiaer`, `asvg_192_dritter_monat`, `asvg_familiengeld_hoechstens`, `asvg_versagung_braucht_hinweis`

namespace AustrianLawLean.ASVG.Unfallheilbehandlung189

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis einer Befugnis oder eines Anspruchs. -/
inductive Stand where
  | anspruch
  | kann
  | ausgeschlossen
  /-- Die gerechnete Vorschrift sagt dazu nichts. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- Arten der Unfallheilbehandlung nach § 189 Abs 2 samt Zahnbehandlung (RS0084240). -/
inductive Art where
  | aerztlicheHilfe
  | heilmittel
  | heilbehelfe
  | anstaltspflege
  | zahnbehandlungUndZahnersatz
  | sonstige
  deriving DecidableEq, Repr

/-- § 189 Abs 2: „insbesondere“, also nicht abschließend (RS0084242): genannte Arten gehören dazu,
    andere sind offen.
    @key 10008147/p189/abs2/satz1
    @key 10008147/p189/abs2/z1
    @key 10008147/p189/abs2/z2
    @key 10008147/p189/abs2/z3
    @key 10008147/p189/abs2/z4 -/
def gehoertZurHeilbehandlung : Art → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- § 189 Abs 2 Schlussteil: Reise- und Transportkosten können in den Fällen der Z 1 bis 4 und bei der
    Anpassung von Hilfsmitteln nach Maßgabe der Satzung (`satzung`) übernommen werden.
    @key 10008147/p189/abs2/s1 -/
def reisekosten (imFall : Bool) (satzung : Wertung := .offen) : Stand :=
  if !imFall then .nichtErfasst
  else match satzung with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_reisekosten_satzung :
    reisekosten true .ja = .kann ∧ reisekosten true .nein = .ausgeschlossen ∧
    reisekosten true = .offen ∧ reisekosten false .ja = .nichtErfasst := by decide

theorem asvg_art_nicht_abschliessend :
    gehoertZurHeilbehandlung .zahnbehandlungUndZahnersatz = .ja ∧
    gehoertZurHeilbehandlung .sonstige = .offen := by decide

/-- § 190: Die Unfallheilbehandlung wird so lange und so oft gewährt, als eine Besserung der Folgen
    oder eine Steigerung der Erwerbsfähigkeit zu erwarten ist oder Heilmaßnahmen nötig sind, um eine
    Verschlimmerung zu verhüten.
    @key 10008147/p190/t1 -/
def dauer (besserung steigerung verschlimmerungsschutz : Wertung) : Wertung :=
  Wertung.oder besserung (Wertung.oder steigerung verschlimmerungsschutz)

theorem asvg_190_dauer :
    dauer .nein .nein .nein = .nein ∧ dauer .nein .nein .ja = .ja ∧ dauer .nein .ja .nein = .ja ∧
    dauer .ja .nein .nein = .ja ∧ dauer .nein .offen .nein = .offen := by decide

/-- Deckung derselben Leistung durch eine gesetzliche Krankenversicherung. -/
inductive Deckung where
  | voll
  | teilweise
  | keine
  | unbekannt
  deriving DecidableEq, Repr

/-- § 191 Abs 1: Anspruch auf Unfallheilbehandlung, wenn und soweit kein Anspruch auf die
    entsprechende Leistung aus der gesetzlichen Krankenversicherung besteht (RS0084257).
    `teilweise`: Anspruch für den Rest. Vor dem 1. 1. 1977 offen.
    @key 10008147/p191/abs1 -/
def anspruchUV (stichtag : Datum) (kv : Deckung) : Stand :=
  if Datum.lt stichtag ⟨1977, 1, 1⟩ then .offen
  else match kv with
    | .voll => .ausgeschlossen
    | .teilweise => .anspruch
    | .keine => .anspruch
    | .unbekannt => .offen

theorem asvg_subsidiaer :
    anspruchUV ⟨2026, 1, 1⟩ .voll = .ausgeschlossen ∧
    anspruchUV ⟨2026, 1, 1⟩ .teilweise = .anspruch ∧
    anspruchUV ⟨2026, 1, 1⟩ .keine = .anspruch ∧
    anspruchUV ⟨2026, 1, 1⟩ .unbekannt = .offen ∧
    anspruchUV ⟨1976, 12, 31⟩ .keine = .offen ∧
    anspruchUV ⟨1977, 1, 1⟩ .keine = .anspruch := by decide

/-- § 191 Abs 2 Satz 1 und 3: Zieht der Träger der Unfallversicherung die Leistungen an sich, zeigt er
    der Krankenversicherung den Tag an (`ab`); von diesem Zeitpunkt an besteht gegen die
    Krankenversicherung kein Anspruch auf die entsprechenden Leistungen. `art189`: Leistung der in
    § 189 Abs 2 bezeichneten Art (Krankengeld zählt nicht, RS0083928). Ergebnis: Besteht an diesem
    Tag noch ein Anspruch gegen die Krankenversicherung aus diesem Grund ausgeschlossen? `true`, wenn
    er durch das Ansichziehen wegfällt.
    @key 10008147/p191/abs2/satz1
    @key 10008147/p191/abs2/satz3 -/
def kvAnspruchWeggefallen (ab : Option Datum) (art189 : Bool) (tag : Datum) : Bool :=
  match ab with
  | some a => art189 && Datum.le a tag
  | none => false

theorem asvg_ansichziehen :
    kvAnspruchWeggefallen (some ⟨2026, 3, 1⟩) true ⟨2026, 3, 1⟩ = true ∧
    kvAnspruchWeggefallen (some ⟨2026, 3, 1⟩) true ⟨2026, 2, 28⟩ = false ∧
    kvAnspruchWeggefallen (some ⟨2026, 3, 1⟩) false ⟨2026, 4, 1⟩ = false ∧
    kvAnspruchWeggefallen none true ⟨2026, 4, 1⟩ = false := by decide

/-- § 192 Satz 1: die genannten Teilversicherten. -/
inductive Gruppe192 where
  /-- Zwischenmeister nach § 7 Z 2 lit b. -/
  | zwischenmeister
  /-- Öffentliche Verwalter nach § 7 Z 3 lit c. -/
  | verwalter
  /-- Selbständig erwerbstätige Unfallversicherte nach §§ 8, 19 und ihre mitarbeitenden Angehörigen. -/
  | selbstaendigMitAngehoerigen
  /-- § 8 Abs 1 Z 3 lit h, i und l (Schüler, Studierende, Kinder im letzten Kindergartenjahr). -/
  | schuelerStudierendeKinder
  /-- Unfallversicherte nach §§ 3, 11 Abs 1 BSVG samt Angehörigen. -/
  | bauern
  /-- Nicht genannt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 192 Satz 1 und 2: Ab wann erhält eine Person dieser Gruppe die Heilbehandlung gemäß § 191? Die
    genannten erst vom Beginn des dritten Monats nach dem Eintritt an: Lesart A ab dem zwei Monate
    später folgenden Tag, Lesart B ab dem ersten Tag des dritten folgenden Kalendermonats. Ab dem
    späteren `ja`, vor dem früheren `nein`, dazwischen `offen`. Satz 2: Die Satzung kann früher
    gewähren (`satzungFrueher`). Andere Gruppen sind von § 192 nicht betroffen (`ja`). Vor dem
    1. 9. 2010 offen.
    @key 10008147/p192/t1/satz1
    @key 10008147/p192/t1/satz2 -/
def heilbehandlungAb (g : Gruppe192) (eintritt tag : Datum) (satzungFrueher : Wertung := .offen) :
    Wertung :=
  if Datum.lt tag ⟨2010, 9, 1⟩ then .offen
  else match g with
    | .andere => .ja
    | _ =>
      let a := Datum.plusMonate eintritt 2
      let k := Datum.plusMonate { eintritt with tag := 1 } 3
      let frueh := if Datum.lt a k then a else k
      let spaet := if Datum.lt a k then k else a
      if Datum.le spaet tag then .ja
      else if Datum.lt tag frueh then satzungFrueher
      else Wertung.oder satzungFrueher .offen

theorem asvg_192_dritter_monat :
    heilbehandlungAb .bauern ⟨2026, 3, 15⟩ ⟨2026, 5, 14⟩ .nein = .nein ∧
    heilbehandlungAb .bauern ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ .nein = .offen ∧
    heilbehandlungAb .bauern ⟨2026, 3, 15⟩ ⟨2026, 5, 31⟩ .nein = .offen ∧
    heilbehandlungAb .bauern ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩ .nein = .ja ∧
    heilbehandlungAb .bauern ⟨2026, 3, 15⟩ ⟨2026, 4, 1⟩ .ja = .ja ∧
    heilbehandlungAb .bauern ⟨2026, 3, 15⟩ ⟨2026, 4, 1⟩ = .offen ∧
    heilbehandlungAb .andere ⟨2026, 3, 15⟩ ⟨2026, 3, 16⟩ = .ja ∧
    heilbehandlungAb .bauern ⟨2010, 1, 1⟩ ⟨2010, 8, 31⟩ .nein = .offen := by decide

/-- § 194a: Geldleistungen an Stelle der Unfallheilbehandlung: nur für Versehrte ohne Anspruch aus
    einer gesetzlichen Krankenversicherung, die die Unfallheilbehandlung nicht in Anspruch genommen
    haben, und nur nach Maßgabe der Satzung (`satzung`). Vor dem 1. 1. 1983 offen.
    @key 10008147/p194a/t1 -/
def geld194a (stichtag : Datum) (kvAnspruch uhbGenommen : Bool) (satzung : Wertung := .offen) : Stand :=
  if Datum.lt stichtag ⟨1983, 1, 1⟩ then .offen
  else if kvAnspruch || uhbGenommen then .ausgeschlossen
  else match satzung with
    | .ja => .anspruch
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_194a_geld :
    geld194a ⟨2026, 1, 1⟩ false false .ja = .anspruch ∧
    geld194a ⟨2026, 1, 1⟩ true false .ja = .ausgeschlossen ∧
    geld194a ⟨2026, 1, 1⟩ false true .ja = .ausgeschlossen ∧
    geld194a ⟨2026, 1, 1⟩ false false = .offen ∧
    geld194a ⟨1982, 12, 31⟩ false false .ja = .offen ∧
    geld194a ⟨1983, 1, 1⟩ false false .ja = .anspruch := by decide

/-! ## Familien- und Taggeld (§ 195) -/

/-- Satz des Familiengeldes bzw. Taggeldes in Promille eines Zwölftels der Bemessungsgrundlage
    (§ 195 Abs 2 und 3): ohne Angehörige Taggeld 1 v. H.; sonst 1,6 v. H. für den ersten, 0,4 v. H.
    je weiteren, zusammen höchstens 2,8 v. H.
    @key 10008147/p195/abs2
    @key 10008147/p195/abs3 -/
def satzPromille (angehoerige : Nat) : Nat :=
  if angehoerige = 0 then 10 else min (16 + 4 * (angehoerige - 1)) 28

theorem asvg_familiengeld_hoechstens :
    satzPromille 0 = 10 ∧ satzPromille 1 = 16 ∧ satzPromille 2 = 20 ∧ satzPromille 3 = 24 ∧
    satzPromille 4 = 28 ∧ satzPromille 5 = 28 := by decide

/-- Täglicher Betrag in Cent aus der Bemessungsgrundlage (`bg`, Cent je Jahr) bei `p` Promille eines
    Zwölftels: untere und obere Schranke (der Text nennt keine Rundung). -/
def tagesbetrag (bg p : Nat) : Nat × Nat := (bg * p / 12000, (bg * p + 11999) / 12000)

/-- Beispiel: 3 600 000 Cent Bemessungsgrundlage, ein Angehöriger: 4 800 Cent je Tag. -/
theorem asvg_tagesbetrag_beispiel :
    tagesbetrag 3600000 (satzPromille 1) = (4800, 4800) ∧
    tagesbetrag 3600000 (satzPromille 0) = (3000, 3000) ∧
    tagesbetrag 3600001 16 = (4800, 4801) := ⟨rfl, rfl, rfl⟩

/-- § 195 Abs 4 Satz 1 und 2: Anteil des Familien- oder Taggeldes in Hälften: `0` keines (Pension aus
    der gesetzlichen Pensionsversicherung oder mehr als die Hälfte der Bezüge vor der
    Arbeitsunfähigkeit), `1` die Hälfte (genau die Hälfte), `2` voll. `weiter` und `vorher`: Geld- und
    Sachbezüge in Cent; spätere gesetzliche oder kollektivvertragliche Erhöhungen bleiben außer
    Betracht (Abs 4 Satz 3, `weiter` ohne sie anzugeben).
    @key 10008147/p195/abs4/satz1
    @key 10008147/p195/abs4/satz2 -/
def haelften (pension : Bool) (weiter vorher : Nat) : Nat :=
  if pension || decide (vorher < 2 * weiter) then 0
  else if 2 * weiter = vorher then 1
  else 2

theorem asvg_haelfte_genau :
    haelften false 100000 200000 = 1 ∧ haelften false 100001 200000 = 0 ∧
    haelften false 99999 200000 = 2 ∧ haelften true 0 200000 = 0 := by decide

/-- § 195 Abs 1 Satz 1 und Abs 7: Gebührt überhaupt Familien- oder Taggeld? Anstaltspflege als
    Unfallheilbehandlung oder durch die Krankenversicherung wegen der Folgen des Arbeitsunfalles
    oder der Berufskrankheit; die Teilversicherten nach § 8 Abs 1 Z 3 lit h, i und l sind
    ausgeschlossen. Vor dem 19. 1. 2017 offen.
    @key 10008147/p195/abs1/satz1
    @key 10008147/p195/abs7 -/
def gebuehrtDemGrunde (stichtag : Datum) (anstaltspflege litHIL : Bool) : Stand :=
  if Datum.lt stichtag ⟨2017, 1, 19⟩ then .offen
  else if litHIL || !anstaltspflege then .ausgeschlossen
  else .anspruch

theorem asvg_195_grund :
    gebuehrtDemGrunde ⟨2026, 1, 1⟩ true false = .anspruch ∧
    gebuehrtDemGrunde ⟨2026, 1, 1⟩ false false = .ausgeschlossen ∧
    gebuehrtDemGrunde ⟨2026, 1, 1⟩ true true = .ausgeschlossen ∧
    gebuehrtDemGrunde ⟨2017, 1, 18⟩ true false = .offen ∧
    gebuehrtDemGrunde ⟨2017, 1, 19⟩ true false = .anspruch := by decide

/-- § 195 Abs 5: Bei nach dem ASVG Krankenversicherten, die vom Krankengeld nicht ausgeschlossen
    sind (`mitKrankengeldanspruch`), fällt Familien- oder Taggeld erst mit Beginn der 27. Woche nach
    Eintritt des Versicherungsfalles an; ob der Eintrittstag zur ersten Woche zählt, ist offen (der
    182. Tag danach). Sonst sagt Abs 5 nichts dazu (`ja`, kein Aufschub aus diesem Absatz).
    @key 10008147/p195/abs5 -/
def aufschubVorbei (mitKrankengeldanspruch : Bool) (eintritt tag : Datum) : Wertung :=
  if !mitKrankengeldanspruch then .ja
  else if Datum.toTag tag < Datum.toTag eintritt + 182 then .nein
  else if Datum.toTag tag = Datum.toTag eintritt + 182 then .offen
  else .ja

theorem asvg_195_woche27 :
    aufschubVorbei true ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = .nein ∧
    aufschubVorbei true ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = .offen ∧
    aufschubVorbei true ⟨2026, 1, 1⟩ ⟨2026, 7, 3⟩ = .ja ∧
    aufschubVorbei false ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = .ja := by decide

/-- § 195 Abs 6: Trifft Familien- oder Taggeld mit Krankengeld, Wiedereingliederungsgeld oder der
    Unterstützungsleistung nach § 104a GSVG zusammen, ruht es mit dem Betrag dieser Leistung
    (`andere`, auch in Zeiten ohne oder mit ruhendem Krankengeld).
    @key 10008147/p195/abs6 -/
def nachRuhen (betrag andere : Nat) : Nat := betrag - andere

theorem asvg_195_ruhen :
    nachRuhen 4800 3000 = 1800 ∧ nachRuhen 4800 4800 = 0 ∧ nachRuhen 4800 6000 = 0 := by decide

/-- § 196: Während einer Unfallheilbehandlung oder Krankenbehandlung kann der Träger in
    Berücksichtigung der Schwere der Folgen und der Dauer eine besondere Unterstützung gewähren, auch
    zu den Transportkosten. Vor dem 1. 1. 1982 offen.
    @key 10008147/p196/t1 -/
def unterstuetzung (stichtag : Datum) (inBehandlung : Bool) : Stand :=
  if Datum.lt stichtag ⟨1982, 1, 1⟩ then .offen
  else if inBehandlung then .kann else .ausgeschlossen

theorem asvg_196_kann :
    unterstuetzung ⟨2026, 1, 1⟩ true = .kann ∧ unterstuetzung ⟨2026, 1, 1⟩ false = .ausgeschlossen ∧
    unterstuetzung ⟨1981, 12, 31⟩ true = .offen ∧ unterstuetzung ⟨1982, 1, 1⟩ true = .kann := by decide

/-! ## Versagung der Versehrtenrente (§ 197) -/

/-- Angaben zu einer nicht befolgten Anordnung. -/
structure Anordnung where
  /-- Wurde eine die Unfallheil- oder Krankenbehandlung betreffende Anordnung nicht befolgt? -/
  nichtBefolgt : Bool
  /-- Ohne triftigen Grund? -/
  ohneGrund : Wertung := .offen
  /-- Wird dadurch die Erwerbsfähigkeit ungünstig beeinflusst? -/
  unguenstig : Wertung := .offen
  /-- Wurde vorher schriftlich auf die Folgen hingewiesen? -/
  schriftlichHingewiesen : Bool

/-- § 197 Abs 1: Die Versehrtenrente und Zuschüsse können auf Zeit ganz oder teilweise versagt
    werden. Vor dem 1. 1. 2010 offen.
    @key 10008147/p197/abs1 -/
def versagung (stichtag : Datum) (a : Anordnung) : Stand :=
  if Datum.lt stichtag ⟨2010, 1, 1⟩ then .offen
  else if !a.nichtBefolgt || !a.schriftlichHingewiesen then .ausgeschlossen
  else match Wertung.und a.ohneGrund a.unguenstig with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_versagung_braucht_hinweis :
    versagung ⟨2026, 1, 1⟩ ⟨true, .ja, .ja, true⟩ = .kann ∧
    versagung ⟨2026, 1, 1⟩ ⟨true, .ja, .ja, false⟩ = .ausgeschlossen ∧
    versagung ⟨2026, 1, 1⟩ ⟨false, .ja, .ja, true⟩ = .ausgeschlossen ∧
    versagung ⟨2026, 1, 1⟩ ⟨true, .nein, .ja, true⟩ = .ausgeschlossen ∧
    versagung ⟨2026, 1, 1⟩ ⟨true, .ja, .nein, true⟩ = .ausgeschlossen ∧
    versagung ⟨2026, 1, 1⟩ ⟨true, .offen, .ja, true⟩ = .offen ∧
    versagung ⟨2009, 12, 31⟩ ⟨true, .ja, .ja, true⟩ = .offen ∧
    versagung ⟨2010, 1, 1⟩ ⟨true, .ja, .ja, true⟩ = .kann := by decide

/-- § 197 Abs 2 Satz 3: die Reihenfolge der Angehörigen. -/
inductive Angehoerige where
  | ehegatteOderPartner
  | kinder
  | eltern
  | geschwister
  deriving DecidableEq, Repr

/-- § 197 Abs 2: Wer von den Berechtigten (im Inland, mit Anspruch auf Hinterbliebenenrente im
    Todesfall) kommt zum Zug? Der erste in der Reihenfolge des Gesetzes.
    @key 10008147/p197/abs2/satz3 -/
def berechtigte (vorhanden : List Angehoerige) : Option Angehoerige :=
  [.ehegatteOderPartner, .kinder, .eltern, .geschwister].find? (fun a => vorhanden.contains a)

theorem asvg_197_reihenfolge :
    berechtigte [.eltern, .kinder] = some .kinder ∧
    berechtigte [.geschwister, .ehegatteOderPartner] = some .ehegatteOderPartner ∧
    berechtigte [] = none := by decide

/-- § 197 Abs 2 Satz 1 und 2: Die Angehörigen im Inland bekommen für die Dauer der Versagung eine
    Rente in Höhe der Hälfte der versagten Rente (ohne Kinderzuschüsse), dazu die Kinderzuschüsse in
    voller Höhe der versagten Kinderzuschüsse. Untere und obere Schranke in Cent (keine
    Rundungsregel).
    @key 10008147/p197/abs2/satz1
    @key 10008147/p197/abs2/satz2 -/
def angehoerigenRente (versagteRente versagteZuschuesse : Nat) : Nat × Nat :=
  (versagteRente / 2 + versagteZuschuesse, (versagteRente + 1) / 2 + versagteZuschuesse)

theorem asvg_197_haelfte :
    angehoerigenRente 100000 20000 = (70000, 70000) ∧
    angehoerigenRente 100001 0 = (50000, 50001) := by decide

/-- § 197 Abs 2 Satz 4: Ansprüche der Hinterbliebenen nach dem Ableben werden dadurch nicht
    vorweggenommen: Die Angehörigenrente endet mit der Versagung oder dem Tod.
    @key 10008147/p197/abs2/satz4 -/
def angehoerigenRenteLaeuft (versagungLaeuft versicherterLebt : Bool) : Bool :=
  versagungLaeuft && versicherterLebt

theorem asvg_197_ende :
    angehoerigenRenteLaeuft true true = true ∧ angehoerigenRenteLaeuft true false = false ∧
    angehoerigenRenteLaeuft false true = false := by decide

theorem asvg_192_ab_september_2010 :
    heilbehandlungAb .bauern ⟨2010, 1, 1⟩ ⟨2010, 9, 1⟩ .nein = .ja := by decide

theorem asvg_194a_satzung_nein : geld194a ⟨2026, 1, 1⟩ false false .nein = .ausgeschlossen := by decide

theorem asvg_tagesbetrag_schranken :
    tagesbetrag 144000000 10 = (120000, 120000) ∧ tagesbetrag 12001 1 = (1, 2) := ⟨rfl, rfl⟩

theorem asvg_197_einzelne :
    berechtigte [.eltern] = some .eltern ∧ berechtigte [.geschwister] = some .geschwister ∧
    berechtigte [.geschwister, .eltern] = some .eltern ∧
    berechtigte [.ehegatteOderPartner] = some .ehegatteOderPartner ∧
    berechtigte [.kinder] = some .kinder := by decide

end AustrianLawLean.ASVG.Unfallheilbehandlung189
