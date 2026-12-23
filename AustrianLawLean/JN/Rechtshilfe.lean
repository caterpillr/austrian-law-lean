import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Zustaendigkeitsstreit

/-!
# Rechtshilfe im Inland und für das Ausland (§§ 36 bis 40 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 36 (`NOR40013438`), § 37 (`NOR40202969`), § 37a (`NOR40202970`), § 38 (`NOR12020815`), § 39 (`NOR40271310`), § 39a (`NOR40271311`), § 40 (`NOR12020817`).

§ 40 gilt seit 1898, § 38 seit 1. Mai 1983, § 36 seit 1. Juli 2001, §§ 37 und 37a seit 25. Mai 2018, §§ 39 und 39a seit 25. Juli 2025. § 37 Abs 6 und § 37a gelten für Ersuchen nach dem 24. Mai 2018 (Artikel 114 (`NOR40202971`) Datenschutz-Anpassungsgesetz 2018); die frühere Fassung (`NOR12020814`) kennt beide nicht.

Zitate:
* **§ 36 JN:**
  * § 36 Abs 1 Satz 1: „Der Vollzug von Amtshandlungen, die ein Landes-, Handelsgericht oder ein Handels- und Seegericht gemäß § 32 Abs. 1 selbst vorzunehmen hätte, ist einem im Sprengel dieses Gerichtshofes gelegenen Bezirksgerichte zu übertragen, wenn dies entweder durch besondere gesetzliche Vorschriften angeordnet ist, oder wenn dadurch die Behandlung der Sache erleichtert oder unnützer Kostenaufwand vermieden werden kann.“
  * § 36 Abs 1 Satz 2: „Wegen des Vollzuges der außerhalb seines Sprengels vorzunehmenden Amtshandlungen (Rechtshilfe) hat sich das Gericht, bei welchem die Rechtssache anhängig ist, an das Gericht zu wenden, bei welchem oder in dessen Sprengel die Handlung vorzunehmen ist.“
  * § 36 Abs 2 Satz 1: „Die Übertragung des Vollzuges von Amtshandlungen an ein anderes Gericht (ersuchter Richter) geschieht durch ein an dasselbe gestelltes Ersuchen.“
  * § 36 Abs 2 Satz 2: „Wird ein ausländisches Gericht ersucht, so sind dabei die besonderen hierauf bezüglichen Anordnungen (Staatsverträge, Regierungserklärungen, Ministerialverordnungen) zu beobachten.“
  * § 36 Abs 3: „Um die Aufnahme eines Beweises darf ein Landes- oder Handelsgericht ein Bezirksgericht seines Sprengels nur dann ersuchen, wenn der Aufnahme des Beweises durch das erkennende Gericht unübersteigliche Hindernisse entgegenstehen oder sie unverhältnismäßige Kosten verursachen würde.“
* **§ 37 JN:**
  * § 37 Abs 1: „Die im Geltungsgebiete dieses Gesetzes befindlichen Gerichte haben sich gegenseitig Rechtshilfe zu leisten.“
  * § 37 Abs 2 Satz 1: „Das Ersuchen um eine im Geltungsgebiete dieses Gesetzes zu gewährende Rechtshilfe ist, wenn nichts anderes bestimmt ist, an das Bezirksgericht zu stellen, in dessen Sprengel die Amtshandlung vorgenommen werden soll.“
  * § 37 Abs 2 Satz 2: „Das Ersuchen um Vornahme solcher Amtshandlungen, die nur bei einem bestimmten Gerichte vorgenommen werden können, sind an das Gericht zu stellen, welches die Amtshandlung vorzunehmen hat.“
  * § 37 Abs 3: „Das Ersuchen ist abzulehnen, wenn der ersuchte Richter zu der betreffenden Handlung örtlich unzuständig ist.“
  * § 37 Abs 4 Satz 1: „Wird ein Rechtshilfeersuchen an ein unzuständiges Gericht gerichtet und ist diesem die Bestimmung des zuständigen Gerichtes möglich, so hat es das Ersuchen an dieses weiterzuleiten.“
  * § 37 Abs 4 Satz 2: „Hiebei ist der Abs. 5 sinngemäß anzuwenden.“
  * § 37 Abs 5: „Wären in einer Gemeinde für mehrere Amtshandlungen in derselben Rechtssache verschiedene Bezirksgerichte zuständig, so hat alle Amtshandlungen dasjenige Bezirksgericht vorzunehmen, das das ersuchende Gericht auswählt; bei dieser Auswahl hat es nach den Grundsätzen des § 36 Abs. 1 vorzugehen.“
  * § 37 Abs 6: „Wird einem Ersuchen auf Rechtshilfe eines inländischen Gerichts nicht oder nicht vollständig entsprochen oder entstehen sonstige Meinungsverschiedenheiten, so ist § 40 sinngemäß anzuwenden; zur Entscheidung ist das beiden Gerichten übergeordnete Gericht berufen.“
* **§ 37a JN:**
  * § 37a Satz 1: „Gerichte sind nur insoweit zur Amtshilfe durch Übermittlung von Gerichtsakten oder von Teilen dieser an Verwaltungsbehörden verpflichtet, als die Übermittlung auf einer ausdrücklichen gesetzlichen Grundlage beruht und ihr nicht im konkreten Fall besondere Rechtsvorschriften entgegenstehen.“
  * § 37a Satz 2: „Die ersuchende Behörde hat die gesetzliche Grundlage für die Übermittlung anzuführen.“
* **§ 38 JN:**
  * § 38 Abs 1: „Die im Geltungsgebiete dieses Gesetzes befindlichen Gerichte haben ausländischen Gerichten über Ersuchen Rechtshilfe zu leisten, sofern nicht besondere hierauf bezügliche Anordnungen (Staatsverträge, Regierungserklärungen, Ministerialverordnungen) etwas anderes festsetzen.“
  * § 38 Abs 2 Satz 1: „Die Rechtshilfe ist zu verweigern:“
  * § 38 Abs 2 Z 1: „wenn die von dem ersuchenden Gerichte begehrte Handlung nach den im Inlande hiefür geltenden Bestimmungen dem Geschäftskreise der Gerichte entzogen ist; sollte die begehrte Handlung im Geschäftskreise anderer inländischer Behörden gelegen sein, so kann das ersuchte Gericht das Ersuchen an die hiernach zuständige Behörde leiten;“
  * § 38 Abs 2 Z 2 Satz 1: „wenn die Vornahme einer Handlung begehrt wird, welche durch die für das inländische Gericht verbindlichen Gesetze verboten ist.“
* **§ 39 JN:**
  * § 39 Abs 1 Satz 1: „Die begehrte Rechtshilfe ist nach den Vorschriften der für das ersuchte Gericht verbindlichen Gesetze zu gewähren.“
  * § 39 Abs 1 Satz 2: „Soweit es nach diesen Gesetzen zulässig ist, hat das ersuchte Gericht alle zur Erfüllung des Ersuchens erforderlichen Vorkehrungen und Verfügungen von amtswegen zu treffen.“
  * § 39 Abs 2: „Bei Gewährung der Rechtshilfe von den Vorschriften der im Inlande geltenden Gesetze abzuweichen ist nur dann gestattet, wenn ausdrücklich ersucht wurde, bei den vorzunehmenden Handlungen einen bestimmten, durch das ausländische Recht geforderten Vorgang einzuhalten, und dieser Vorgang durch keine Vorschrift der inländischen Gesetzgebung verboten erscheint.“
  * § 39 Abs 3: „Auf die Teilnahme des ersuchenden Gerichtes an der Beweisaufnahme ist Art. 14 der Verordnung (EU) 1783/2020 über die Zusammenarbeit zwischen den Gerichten der Mitgliedstaaten auf dem Gebiet der Beweisaufnahme in Zivil- oder Handelssachen, ABl. Nr. L 405 vom 2.12.2020, S. 1, auch dann entsprechend anzuwenden, wenn es sich um kein Gericht eines Mitgliedstaates im Sinne dieser Verordnung handelt.“
* **§ 39a JN:**
  * § 39a Abs 1: „Eine unmittelbare Beweisaufnahme durch ausländische Gerichte ist im Inland nur zulässig, wenn sie vom Bundesminister für Justiz genehmigt wurde.“
  * § 39a Abs 2 Satz 1: „Außerhalb des Geltungsbereichs der Verordnung (EU) 1783/2020 ist die Genehmigung zu erteilen, wenn“
  * § 39a Abs 2 Z 1: „die Gegenseitigkeit gewährleistet ist,“
  * § 39a Abs 2 Z 2: „die beabsichtigte Beweisaufnahme nicht gegen Grundwertungen der österreichischen Rechtsordnung einschließlich der Bestimmungen der Konvention zum Schutze der Menschenrechte und Grundfreiheiten (EMRK), BGBl. Nr. 210/1958, verstößt,“
  * § 39a Abs 2 Z 3: „sichergestellt ist, dass alle von der Beweisaufnahme betroffenen Personen freiwillig mitwirken und dass das ausländische Gericht im Inland keine Zwangsmaßnahmen setzt, sowie“
  * § 39a Abs 2 Z 4: „die beabsichtigte Beweisaufnahme nicht völkerrechtlichen Verpflichtungen oder außenpolitischen Interessen der Republik Österreich zuwiderläuft; insofern ist vor Abgabe der Erklärung das Einvernehmen mit dem Bundesminister für auswärtige Angelegenheiten herzustellen.“
  * § 39a Abs 3 Satz 1: „Die Genehmigung kann davon abhängig gemacht werden, dass das nach § 37 Abs. 2 zuständige Gericht an der Beweisaufnahme teilnimmt.“
  * § 39a Abs 3 Satz 2: „Droht bei dieser Beweisaufnahme“
  * § 39a Abs 3 Z 1: „im Geltungsbereich der Verordnung (EU) 1783/2020 ein Verstoß gegen deren Art. 19 Abs. 2 oder Abs. 7 lit. c oder“
  * § 39a Abs 3 Z 2: „außerhalb des Geltungsbereichs der Verordnung (EU) 1783/2020 ein Verstoß gegen Abs. 2 Z 2 und 3,“
  * § 39a Abs 3 Schlussteil: „so hat dieses Gericht die Beweisaufnahme insofern zu untersagen.“
  * § 39a Abs 4: „Das nach § 37 Abs. 2 zuständige Gericht hat auf Ersuchen des ausländischen Gerichtes bei der Durchführung der Beweisaufnahme tatsächliche Unterstützung zu gewähren.“
* **§ 40 JN:**
  * § 40: „Wird die Gewährung der Rechtshilfe von dem ersuchten Gerichte verweigert, oder entstehen aus Anlaß der Gewährung der Rechtshilfe in Bezug auf deren Ausführung oder in anderer Hinsicht Meinungsverschiedenheiten zwischen dem ersuchenden und dem ersuchten Gerichte, so hat auf Begehren des ersuchenden ausländischen Gerichtes oder eines anderen hiezu berufenen ausländischen öffentlichen Organes das dem ersuchten Gerichte vorgesetzte Oberlandesgericht ohne vorhergehende mündliche Verhandlung über die Rechtmäßigkeit der Weigerung oder über den sonstigen Gegenstand der Meinungsverschiedenheit zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

1. § 37a Satz 1: ‚nur insoweit … als‘ macht die Amtshilfe von zwei Bedingungen abhängig; fehlt eine, besteht keine Pflicht.
2. § 39a Abs 2: die Genehmigungspflicht ist nur für den Fall geregelt, dass alle vier Ziffern vorliegen. Ob ohne sie genehmigt werden
   darf, sagt der Text nicht.
3. § 39 Abs 3 in der Zeit von 2004 bis 24. Juli 2025 verweist auf Art 12 der Verordnung (EG) 1206/2001 (`NOR40046887`), heute auf
   Art 14 der Verordnung (EU) 1783/2020.

4. § 36 Abs 3 geht als die engere Regel dem Abs 1 vor: Für Beweisaufnahmen genügen Erleichterung und Kostenvermeidung nicht. Ob eine
   besondere Vorschrift, die die Übertragung anordnet, den Abs 3 verdrängt, ist offen.
5. § 37 Abs 4 geht dem Abs 3 vor: Ein unzuständiges Gericht, das das zuständige bestimmen kann, leitet weiter und lehnt nicht ab.
6. § 37 Abs 6 vor dem 25. Mai 2018: Die Zuständigkeit des übergeordneten Gerichts folgt aus der Rechtsprechung (RS0046197).

## Rechtsprechung

Abfragen ‚JN §36‘ (2), ‚JN §37‘ (18), ‚JN §37a‘ (0), ‚JN §38‘ (3), ‚JN §39‘ (1), ‚JN §39a‘ (0), ‚JN §40‘ (4 Treffer), Justiz mit
Text, 23. Dezember 2026; die Treffer (bei mehr als zehn: alle bis zum dreißigsten) gelesen. VwGH und VfGH: nicht abgefragt.
* § 36 Abs 3, OGH **RS0046183**: »eine Stärkung des Grundsatzes der Unmittelbarkeit der Beweisaufnahme erfolgt ist.«
* § 37 Abs 3, OGH **RS0046235**: »Dieser Ablehnungsgrund ist nicht der einzig zulässige«; **RS0046210**: »Das ersuchte Gericht
  kann das Ersuchen wegen offenbarer Nichtigkeit des Verfahrens vor dem ersuchenden Gericht ablehnen.« Im Modell
  `weitererAblehnungsgrund`.
* § 37 Abs 3, OGH **RS0040593**: »Dem ersuchten Gericht ist die Prüfung der Zweckmäßigkeit und der prozessualen Richtigkeit des
  Rechtshilfeersuchens versagt.« Ein solcher Einwand ist kein weiterer Ablehnungsgrund.
* § 37 Abs 6, OGH **RS0133820**: »ist nur das ersuchende Gericht, somit nicht das ersuchte Gericht berechtigt«; im Modell
  `anrufungsberechtigt`. **RS0046197**: »Zur Entscheidung eines Streites wegen Verweigerung der Rechtshilfe ist in analoger
  Anwendung des § 47 Abs 1 JN das gemeinsam übergeordnete Gericht berufen.«

## Annahmen

Erleichterung, Kostenvermeidung, unübersteigliche Hindernisse, offenbare Nichtigkeit und die Gründe des § 39a Abs 2 sind Wertungen.

## Nicht modelliert

Die EU-Verordnungen zur Beweisaufnahme und die Rechtshilfeverträge selbst; die Form des Ersuchens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 40 JN, OGH RS0046183, RS0040593, RS0046235, RS0046210, RS0133820, RS0046197 | `jn36_beweisersuchen`, `jn39_abweichung_nur_dann`

namespace AustrianLawLean.JN.Rechtshilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.Zustaendigkeitsstreit (Knoten gemeinsamesHoeheres)

/-- § 36 Abs 1 Satz 2: Braucht es Rechtshilfe? Ja, wenn die Handlung außerhalb des eigenen Sprengels vorzunehmen ist.
    @key p36/abs1/satz2 -/
def rechtshilfeNoetig (eigenerSprengel handlungsSprengel : Nat) : Bool := eigenerSprengel != handlungsSprengel

/-- § 36 Abs 3: Darf der Gerichtshof ein Bezirksgericht seines Sprengels um eine Beweisaufnahme ersuchen? Nur bei unübersteiglichen
    Hindernissen oder unverhältnismäßigen Kosten.
    @key p36/abs3 -/
def beweisersuchenZulaessig (unuebersteiglicheHindernisse unverhaeltnismaessigeKosten : Wertung) : Wertung :=
  Wertung.oder unuebersteiglicheHindernisse unverhaeltnismaessigeKosten

/-- § 36 Abs 1 Satz 1 und Abs 3: Hat der Gerichtshof eine eigene Amtshandlung einem Bezirksgericht seines Sprengels zu übertragen?
    Geht es um eine Beweisaufnahme, geht Abs 3 vor: Erleichterung oder Kostenvermeidung genügen dann nicht. Ordnet eine besondere Vorschrift
    die Übertragung an und liegt kein Grund des Abs 3 vor, ist das Verhältnis offen.
    @key p36/abs1/satz1
    @nicht-modelliert p36/abs2/satz1: Wie das Ersuchen gestellt wird, hat keine weitere Folge im Modell.
    @nicht-modelliert p36/abs2/satz2: Der Inhalt der Staatsverträge und Verordnungen ist nicht gelesen. -/
def zuUebertragen (beweisaufnahme : Bool) (angeordnetDurchGesetz erleichtertBehandlung vermeidetKosten
    unuebersteiglicheHindernisse unverhaeltnismaessigeKosten : Wertung) : Wertung :=
  let abs1 := Wertung.oder angeordnetDurchGesetz (Wertung.oder erleichtertBehandlung vermeidetKosten)
  if beweisaufnahme then
    Wertung.und (Wertung.oder (beweisersuchenZulaessig unuebersteiglicheHindernisse unverhaeltnismaessigeKosten)
      (Wertung.und angeordnetDurchGesetz .offen)) abs1
  else abs1

/-- Wer ersucht wird. -/
inductive Adressat where
  | bezirksgerichtDesVollzugsortes
  | bestimmtesGericht
  | nachAndererRegel
  deriving DecidableEq, Repr

/-- § 37 Abs 2: An welches Gericht geht das Ersuchen im Inland?
    @key p37/abs2/satz1
    @key p37/abs2/satz2 -/
def adressat (andersBestimmt nurBeiBestimmtemGericht : Bool) : Adressat :=
  if nurBeiBestimmtemGericht then .bestimmtesGericht
  else if andersBestimmt then .nachAndererRegel else .bezirksgerichtDesVollzugsortes

/-- Weitere Gründe, die die Rechtsprechung neben § 37 Abs 3 zulässt (RS0046235, RS0046210). -/
inductive Einwand where
  | unzulaessigerRechtsweg
  | unerlaubt
  | unbestimmt
  | offenbareNichtigkeit
  | zweckmaessigkeit
  | prozessualeRichtigkeit
  deriving DecidableEq, Repr

/-- Darf das ersuchte Gericht aus diesem Grund ablehnen? Zweckmäßigkeit und prozessuale Richtigkeit prüft es nicht (RS0040593). -/
def weitererAblehnungsgrund : Einwand → Bool
  | .unzulaessigerRechtsweg | .unerlaubt | .unbestimmt | .offenbareNichtigkeit => true
  | .zweckmaessigkeit | .prozessualeRichtigkeit => false

/-- § 37 Abs 4 und 5: Ein unzuständiges Gericht leitet weiter, wenn es das zuständige bestimmen kann; bei mehreren Bezirksgerichten in
    einer Gemeinde wählt das ersuchende Gericht.
    @key p37/abs4/satz1
    @key p37/abs4/satz2 -/
def weiterzuleiten (unzustaendig zustaendigesBestimmbar : Bool) : Bool := unzustaendig && zustaendigesBestimmbar

/-- § 37 Abs 3 und 4: Ist das Ersuchen abzulehnen? Bei örtlicher Unzuständigkeit, wenn das zuständige Gericht nicht bestimmbar ist; sonst
    geht die Weiterleitung nach Abs 4 vor. Daneben die Gründe der Rechtsprechung.
    @key p37/abs3 -/
def abzulehnen (oertlichUnzustaendig zustaendigesBestimmbar : Bool) (einwand : Option Einwand) : Bool :=
  if weiterzuleiten oertlichUnzustaendig zustaendigesBestimmbar then false
  else oertlichUnzustaendig || (einwand.map weitererAblehnungsgrund).getD false

/-- § 37 Abs 1: Die Gerichte im Geltungsgebiet leisten einander Rechtshilfe, soweit das Ersuchen nicht abzulehnen ist. Für andere
    Gerichte sagt Abs 1 nichts (`none`).
    @key p37/abs1 -/
def pflichtZurRechtshilfe (beideImGeltungsgebiet ablehnbar : Bool) : Option Bool :=
  if beideImGeltungsgebiet then some (!ablehnbar) else none

/-- @key p37/abs5 -/
def bezirksgerichtBeiMehreren (zustaendige : List Nat) (auswahlDesErsuchenden : Nat) : Option Nat :=
  if zustaendige.contains auswahlDesErsuchenden then some auswahlDesErsuchenden else none

/-- Die beiden Seiten eines Ersuchens. -/
inductive Seite where
  | ersuchend
  | ersucht
  deriving DecidableEq, Repr

/-- Ab wann § 37 Abs 6 und § 37a gelten.
@key 10001697/art114/t1/satz1
@key 10001697/art114/t1/satz2 -/
def datenschutz2018 : Datum := ⟨2018, 5, 25⟩

/-- § 37 Abs 6: Wer darf bei Streit über die Rechtshilfe unter Inländern das übergeordnete Gericht anrufen (RS0133820)? Vor dem
    25. Mai 2018 kannte die Bestimmung den Weg nicht. -/
def anrufungsberechtigt (ersuchtAm : Datum) (seite : Seite) : Option Bool :=
  if Datum.lt ersuchtAm datenschutz2018 then none else some (seite == .ersuchend)

/-- Woraus die Zuständigkeit des übergeordneten Gerichts folgt. -/
inductive Streitgrundlage where
  /-- § 37 Abs 6, Ersuchen ab dem 25. Mai 2018. -/
  | gesetz
  /-- Vor dem 25. Mai 2018 die Rechtsprechung (RS0046197, analog § 47 Abs 1). -/
  | analogieRechtsprechung
  deriving DecidableEq, Repr

/-- § 37 Abs 6: Das beiden übergeordnete Gericht entscheidet; dieselbe Rangfolge wie bei § 47. Vor dem 25. Mai 2018 folgt das aus der
    Rechtsprechung (RS0046197), seither aus dem Gesetz.
    @key p37/abs6 -/
def streitgericht (ersuchtAm : Datum) (a b : AustrianLawLean.JN.Zustaendigkeitsstreit.Ort) : Option (Streitgrundlage × Knoten) :=
  (gemeinsamesHoeheres a b).map fun k => (if Datum.lt ersuchtAm datenschutz2018 then .analogieRechtsprechung else .gesetz, k)

/-- § 37a Satz 1: Muss das Gericht Akten an eine Verwaltungsbehörde übermitteln? Vor dem 25. Mai 2018 keine Regel.
    @key p37a/t1/satz1
    @nicht-modelliert p37a/t1/satz2: Die Angabe der Grundlage durch die Behörde hat keine eigene Rechtsfolge. -/
def aktenuebermittlung (ersuchtAm : Datum) (ausdruecklicheGrundlage besondereVorschriftSteht : Wertung) : Option Wertung :=
  if Datum.lt ersuchtAm datenschutz2018 then none else some (Wertung.und ausdruecklicheGrundlage besondereVorschriftSteht.nicht)

/-- Entscheidung über ein ausländisches Ersuchen. -/
inductive Antwort where
  | leisten
  | verweigern
  | nachStaatsvertrag
  deriving DecidableEq, Repr

/-- § 38: Ausländischen Gerichten ist Rechtshilfe zu leisten; anderes aus Verträgen geht vor. Verweigert wird, was den Gerichten entzogen
    oder verboten ist.
    @key p38/abs1
    @key p38/abs2/satz1
    @key p38/abs2/z2/satz1
    @nicht-modelliert p38/abs2/z2/satz2: Der Satz ist eine Anmerkung zur aufgehobenen Ziffer 3. -/
def auslaendischesErsuchen (andereAnordnung gerichtenEntzogen verboten : Bool) : Antwort :=
  if andereAnordnung then .nachStaatsvertrag else if gerichtenEntzogen || verboten then .verweigern else .leisten

/-- § 38 Abs 2 Z 1 Halbsatz 2: Darf weitergeleitet werden? Nur wenn andere inländische Behörden zuständig sind.
    @key p38/abs2/z1 -/
def anBehoerdeLeiten (gerichtenEntzogen behoerdeZustaendig : Bool) : Bool := gerichtenEntzogen && behoerdeZustaendig

/-- § 39 Abs 2: Abweichen vom inländischen Recht nur bei ausdrücklichem Ersuchen um einen bestimmten, nicht verbotenen Vorgang.
    @key p39/abs2 -/
def abweichungGestattet (ausdruecklichErsucht bestimmterVorgang verbotenNachInland : Bool) : Bool :=
  ausdruecklichErsucht && bestimmterVorgang && !verbotenNachInland

/-- Nach welchem Recht die Rechtshilfe gewährt wird. -/
inductive Vorgehen where
  | nachInlandsrecht
  | mitAuslaendischemVorgang
  deriving DecidableEq, Repr

/-- § 39 Abs 1 Satz 1: Die Rechtshilfe wird nach dem für das ersuchte Gericht verbindlichen Recht gewährt; nur beim gestatteten Vorgang
    (Abs 2) nach dem ausländischen Recht.
    @key p39/abs1/satz1 -/
def vorgehen (abweichungErlaubt : Bool) : Vorgehen := if abweichungErlaubt then .mitAuslaendischemVorgang else .nachInlandsrecht

/-- § 39 Abs 1 Satz 2: Was zur Erfüllung nötig und zulässig ist, trifft das ersuchte Gericht von Amts wegen.
    @key p39/abs1/satz2 -/
def vonAmtsWegenZuTreffen (zulaessig erforderlich : Bool) : Bool := zulaessig && erforderlich

/-- Auf welche Vorschrift § 39 Abs 3 für die Teilnahme des ersuchenden Gerichts verweist. -/
inductive Teilnahmevorschrift where
  | art12vo1206aus2001
  | art14vo1783aus2020
  deriving DecidableEq, Repr

/-- @key p39/abs3 -/
def teilnahmevorschrift (ersuchtAm : Datum) : Option Teilnahmevorschrift :=
  if Datum.lt ersuchtAm ⟨2004, 1, 1⟩ then none
  else if Datum.lt ersuchtAm ⟨2025, 7, 25⟩ then some .art12vo1206aus2001 else some .art14vo1783aus2020

/-- § 39a Abs 2: Außerhalb der EU-Verordnung ist zu genehmigen, wenn alle vier Voraussetzungen vorliegen; fehlt eine, sagt der Text
    nichts dazu. `none` heißt: hier nicht zu entscheiden.
    @key p39a/abs2/satz1
    @key p39a/abs2/z1
    @key p39a/abs2/z2
    @key p39a/abs2/z3
    @key p39a/abs2/z4 -/
def genehmigungZuErteilen (imGeltungsbereichDerVerordnung : Bool)
    (gegenseitigkeit grundwertungenGewahrt freiwilligOhneZwang voelkerrechtGewahrt : Wertung) : Option Wertung :=
  if imGeltungsbereichDerVerordnung then none
  else match Wertung.und gegenseitigkeit (Wertung.und grundwertungenGewahrt (Wertung.und freiwilligOhneZwang voelkerrechtGewahrt)) with
    | .ja => some .ja
    | .offen => some .offen
    | .nein => none

/-- Welches Verbot das teilnehmende Gericht schützt. -/
inductive Massstab where
  | art19abs2oder7cVO1783
  | abs2z2und3
  deriving DecidableEq, Repr

/-- § 39a Abs 3 Satz 2: Bei drohendem Verstoß untersagt das teilnehmende Gericht die Beweisaufnahme insofern.
    @key p39a/abs3/satz2
    @key p39a/abs3/z1
    @key p39a/abs3/z2
    @key p39a/abs3/s1 -/
def zuUntersagen (nimmtTeil imGeltungsbereich : Bool) (drohtVerstoss : Massstab → Bool) : Bool :=
  nimmtTeil && drohtVerstoss (if imGeltungsbereich then .art19abs2oder7cVO1783 else .abs2z2und3)

/-- § 39a Abs 1: Unmittelbar aufgenommen werden darf nur mit Genehmigung und soweit das teilnehmende Gericht nicht untersagt.
    Die Bedingung der Teilnahme (Abs 3 Satz 1) liegt im Ermessen der Genehmigung.
    @key p39a/abs1
    @nicht-modelliert p39a/abs3/satz1: Ob die Genehmigung an die Teilnahme geknüpft wird, ist Ermessen; daraus folgt im Modell nichts.
    @nicht-modelliert p39a/abs4: Die Unterstützung auf Ersuchen ist eine Pflicht ohne weitere Voraussetzung; nichts zu berechnen. -/
def unmittelbarZulaessig (genehmigt untersagt : Bool) : Bool := genehmigt && !untersagt

/-- § 40: Wann entscheidet das Oberlandesgericht über die Weigerung? Nur auf Begehren des ausländischen Gerichts oder Organs.
    @key p40/t1 -/
def oberlandesgerichtEntscheidet (verweigertOderStrittig begehrtVonAuslaendischerStelle : Bool) : Bool :=
  verweigertOderStrittig && begehrtVonAuslaendischerStelle

/-! ## Sätze -/

/-- Die Pflicht aus Satz 1 entsteht bei Gesetzesbefehl, Erleichterung oder Kostenvermeidung. -/
theorem jn36_uebertragung :
    zuUebertragen false .ja .nein .nein .nein .nein = .ja ∧ zuUebertragen false .nein .ja .nein .nein .nein = .ja ∧
      zuUebertragen false .nein .nein .ja .nein .nein = .ja ∧ zuUebertragen false .nein .nein .nein .nein .nein = .nein ∧
      zuUebertragen true .nein .ja .nein .ja .nein = .ja ∧ zuUebertragen true .nein .nein .nein .ja .nein = .nein ∧
      zuUebertragen true .nein .ja .nein .offen .nein = .offen ∧ zuUebertragen true .ja .nein .nein .nein .nein = .offen ∧
      zuUebertragen true .ja .nein .nein .ja .nein = .ja ∧ rechtshilfeNoetig 1 2 = true ∧ rechtshilfeNoetig 2 2 = false := by decide

/-- Abs 3 geht vor: ohne unübersteigliche Hindernisse und unverhältnismäßige Kosten wird keine Beweisaufnahme übertragen, auch wenn sie
    erleichterte oder Kosten sparte. -/
theorem jn36_beweisaufnahme_vorrang (erleichtert vermeidet : Wertung) :
    zuUebertragen true .nein erleichtert vermeidet .nein .nein = .nein := by
  cases erleichtert <;> cases vermeidet <;> decide

/-- Um Beweise wird nur bei Hindernis oder unverhältnismäßigen Kosten ersucht. -/
theorem jn36_beweisersuchen :
    beweisersuchenZulaessig .nein .nein = .nein ∧ beweisersuchenZulaessig .ja .nein = .ja ∧
      beweisersuchenZulaessig .nein .ja = .ja ∧ beweisersuchenZulaessig .offen .nein = .offen := by decide

/-- Ein bestimmtes Gericht geht vor, sonst gilt das Bezirksgericht des Vollzugsortes, wenn nichts anderes bestimmt ist. -/
theorem jn37_adressat (anders : Bool) :
    adressat anders true = .bestimmtesGericht ∧ adressat false false = .bezirksgerichtDesVollzugsortes ∧
      adressat true false = .nachAndererRegel := by cases anders <;> decide

/-- Zweckmäßigkeit und Richtigkeit rechtfertigen keine Ablehnung; Unzuständigkeit ohne bestimmbares Gericht und Nichtigkeit schon. -/
theorem jn37_ablehnung :
    abzulehnen true false none = true ∧ abzulehnen true true none = false ∧ abzulehnen false true none = false ∧
      abzulehnen false false (some .offenbareNichtigkeit) = true ∧ abzulehnen false false (some .unbestimmt) = true ∧
      abzulehnen false false (some .zweckmaessigkeit) = false ∧ abzulehnen false false (some .prozessualeRichtigkeit) = false := by decide

/-- Abs 4 geht Abs 3 vor: Was weiterzuleiten ist, wird nicht abgelehnt. -/
theorem jn37_weiterleitung_vor_ablehnung (unzustaendig bestimmbar : Bool) (e : Option Einwand)
    (h : weiterzuleiten unzustaendig bestimmbar = true) : abzulehnen unzustaendig bestimmbar e = false := by
  simp [abzulehnen, h]

/-- Die Pflicht besteht zwischen inländischen Gerichten, außer das Ersuchen ist abzulehnen. -/
theorem jn37_pflicht :
    pflichtZurRechtshilfe true false = some true ∧ pflichtZurRechtshilfe true true = some false ∧
      pflichtZurRechtshilfe false false = none := by decide

/-- Weitergeleitet wird nur, wenn das zuständige Gericht bestimmbar ist; gewählt wird unter den zuständigen. -/
theorem jn37_weiterleitung :
    weiterzuleiten true true = true ∧ weiterzuleiten true false = false ∧ weiterzuleiten false true = false ∧
      bezirksgerichtBeiMehreren [1, 2] 2 = some 2 ∧ bezirksgerichtBeiMehreren [1, 2] 3 = none := by decide

/-- Anrufen kann nur das ersuchende Gericht, und erst ab 25. Mai 2018. -/
theorem jn37_anrufung :
    anrufungsberechtigt ⟨2026, 1, 1⟩ .ersuchend = some true ∧ anrufungsberechtigt ⟨2026, 1, 1⟩ .ersucht = some false ∧
      anrufungsberechtigt ⟨2018, 5, 25⟩ .ersuchend = some true ∧ anrufungsberechtigt ⟨2018, 5, 24⟩ .ersuchend = none := by decide

/-- Das übergeordnete Gericht entscheidet über den Streit; vor dem 25. Mai 2018 aus der Rechtsprechung, seither aus dem Gesetz. -/
theorem jn37_streitgericht :
    streitgericht ⟨2018, 5, 25⟩ ⟨.bezirksgericht, 1, 5, 0, 1⟩ ⟨.bezirksgericht, 2, 5, 0, 1⟩ = some (.gesetz, .landesgericht 5) ∧
      streitgericht ⟨2018, 5, 24⟩ ⟨.bezirksgericht, 1, 5, 0, 1⟩ ⟨.bezirksgericht, 2, 5, 0, 1⟩ =
        some (.analogieRechtsprechung, .landesgericht 5) ∧
      aktenuebermittlung ⟨2018, 5, 25⟩ .ja .nein = some .ja := by decide

/-- Akten nur mit ausdrücklicher Grundlage und ohne entgegenstehende Vorschrift. -/
theorem jn37a_amtshilfe :
    aktenuebermittlung ⟨2026, 1, 1⟩ .ja .nein = some .ja ∧ aktenuebermittlung ⟨2026, 1, 1⟩ .nein .nein = some .nein ∧
      aktenuebermittlung ⟨2026, 1, 1⟩ .ja .ja = some .nein ∧ aktenuebermittlung ⟨2018, 5, 24⟩ .ja .nein = none := by decide

/-- Staatsvertrag geht vor; sonst verweigert wird nur Entzogenes oder Verbotenes. -/
theorem jn38_verweigerung (e v : Bool) :
    auslaendischesErsuchen true e v = .nachStaatsvertrag ∧ auslaendischesErsuchen false false false = .leisten ∧
      auslaendischesErsuchen false true false = .verweigern ∧ auslaendischesErsuchen false false true = .verweigern ∧
      anBehoerdeLeiten true true = true ∧ anBehoerdeLeiten false true = false := by cases e <;> cases v <;> decide

/-- Vom inländischen Recht wird nur abgewichen, wenn alles drei stimmt. -/
theorem jn39_abweichung_nur_dann :
    abweichungGestattet true true false = true ∧ abweichungGestattet false true false = false ∧
      abweichungGestattet true false false = false ∧ abweichungGestattet true true true = false ∧
      vonAmtsWegenZuTreffen true true = true ∧ vonAmtsWegenZuTreffen false true = false ∧
      vorgehen true = .mitAuslaendischemVorgang ∧ vorgehen false = .nachInlandsrecht := by decide

/-- Die Teilnahme richtet sich nach dem Tag des Ersuchens. -/
theorem jn39_teilnahme :
    teilnahmevorschrift ⟨2003, 12, 31⟩ = none ∧ teilnahmevorschrift ⟨2004, 1, 1⟩ = some .art12vo1206aus2001 ∧
      teilnahmevorschrift ⟨2025, 7, 24⟩ = some .art12vo1206aus2001 ∧ teilnahmevorschrift ⟨2025, 7, 25⟩ = some .art14vo1783aus2020 := by
  decide

/-- Ohne Genehmigung nicht; außerhalb der Verordnung ist bei allen vier Ziffern zu genehmigen. -/
theorem jn39a_genehmigung :
    unmittelbarZulaessig false false = false ∧ unmittelbarZulaessig true false = true ∧ unmittelbarZulaessig true true = false ∧
      genehmigungZuErteilen false .ja .ja .ja .ja = some .ja ∧ genehmigungZuErteilen false .nein .ja .ja .ja = none ∧
      genehmigungZuErteilen false .ja .nein .ja .ja = none ∧ genehmigungZuErteilen false .ja .ja .nein .ja = none ∧
      genehmigungZuErteilen false .ja .ja .ja .nein = none ∧ genehmigungZuErteilen false .ja .offen .ja .ja = some .offen ∧
      genehmigungZuErteilen true .ja .ja .ja .ja = none := by decide

/-- Der Maßstab des Verbots hängt davon ab, ob die Verordnung gilt; ohne Teilnahme untersagt niemand. -/
theorem jn39a_untersagung :
    zuUntersagen true true (· == .art19abs2oder7cVO1783) = true ∧ zuUntersagen true false (· == .art19abs2oder7cVO1783) = false ∧
      zuUntersagen true false (· == .abs2z2und3) = true ∧ zuUntersagen false true (fun _ => true) = false := by decide

/-- Das Oberlandesgericht entscheidet nur auf ausländisches Begehren. -/
theorem jn40_auslaendisches_begehren :
    oberlandesgerichtEntscheidet true true = true ∧ oberlandesgerichtEntscheidet true false = false ∧
      oberlandesgerichtEntscheidet false true = false := by decide

end AustrianLawLean.JN.Rechtshilfe
