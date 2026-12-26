import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Vollzug von Freiheitsstrafen (§§ 53, 53a, 53b, 53c, 53d, 53e, 54, 54a, 54d VStG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 53 (`NOR40147737`),
§ 53a (`NOR40147738`), § 53b (`NOR40205651`), § 53c (`NOR40205671`), § 53d (`NOR40205653`), § 53e (`NOR40205654`),
§ 54 (`NOR40205655`), § 54a (`NOR40205656`), § 54d (`NOR40205658`).

Gerechnet wird der heutige Stand (Fassungen BGBl. I Nr. 57/2018 und älter; § 69 Abs 20). Für ältere Vollzüge sagt das
Modell nichts.

Zitate:
* **§ 53 VStG:**
  * § 53 Abs 1 Satz 1: „Die Freiheitsstrafe ist im Haftraum der Behörde oder jener Behörde zu vollziehen, der der Strafvollzug gemäß § 29a übertragen wurde.“
  * § 53 Abs 1 Satz 2: „Können diese Behörden die Strafe nicht vollziehen oder verlangt es der Bestrafte, so ist die dem ständigen Aufenthalt des Bestraften nächstgelegene Bezirksverwaltungsbehörde oder Landespolizeidirektion um den Strafvollzug zu ersuchen, wenn sie über einen Haftraum verfügt.“
  * § 53 Abs 1 Satz 3: „Kann auch diese Behörde die Strafe nicht vollziehen, so ist der Leiter des gerichtlichen Gefangenenhauses, in dessen Sprengel der Bestrafte seinen ständigen Aufenthalt hat, um den Strafvollzug zu ersuchen.“
  * § 53 Abs 1 Satz 4: „Dieser hat dem Ersuchen zu entsprechen, soweit dies ohne Beeinträchtigung anderer gesetzlicher Aufgaben möglich ist.“
  * § 53 Abs 2: „Im unmittelbaren Anschluß an eine gerichtliche Freiheitsstrafe, oder wenn andernfalls die Untersuchungshaft zu verhängen wäre, darf die von der Verwaltungsbehörde verhängte Freiheitsstrafe auch sonst in einem gerichtlichen Gefangenenhaus vollzogen werden; mit Zustimmung des Bestraften ist der Anschlußvollzug auch in einer Strafvollzugsanstalt zulässig.“
* **§ 53a VStG:**
  * § 53a Satz 1: „Alle Anordnungen und Entscheidungen im Zusammenhang mit dem Vollzug der Freiheitsstrafe obliegen bis zum Strafantritt der Behörde oder jener Behörde, der der Strafvollzug gemäß § 29a übertragen wurde.“
  * § 53a Satz 2: „Mit Strafantritt stehen diese Anordnungen und Entscheidungen, soweit nicht das Vollzugsgericht zuständig ist, der Verwaltungsbehörde zu, der gemäß § 53 der Strafvollzug obliegt (Strafvollzugsbehörde).“
* **§ 53b VStG:**
  * § 53b Abs 1: „Ein Bestrafter auf freiem Fuß, der die Strafe nicht sofort antritt, ist aufzufordern, die Freiheitsstrafe binnen einer bestimmten angemessenen Frist anzutreten.“
  * § 53b Abs 2 Satz 1: „Kommt der Bestrafte der Aufforderung zum Strafantritt nicht nach, so ist er zwangsweise vorzuführen.“
  * § 53b Abs 2 Satz 2: „Dies ist ohne vorherige Aufforderung sofort zu veranlassen, wenn die begründete Sorge besteht, daß er sich durch Flucht dem Vollzug der Freiheitsstrafe entziehen werde.“
  * § 53b Abs 2 Satz 3: „§ 36 Abs. 1 zweiter Satz und § 36 Abs. 3 sind anzuwenden.“
  * § 53b Abs 3 Satz 1: „Wird gegen das Erkenntnis des Verwaltungsgerichtes, mit dem die Freiheitsstrafe verhängt wurde, Revision beim Verwaltungsgerichtshof oder Beschwerde beim Verfassungsgerichtshof erhoben, so ist mit dem Vollzug der Freiheitsstrafe bis zu deren Entscheidung zuzuwarten.“
  * § 53b Abs 3 Satz 2: „Dies gilt nicht, wenn die Voraussetzungen des Abs. 2 zweiter Satz vorliegen.“
* **§ 53c VStG:**
  * § 53c Abs 1 Satz 2: „Sie dürfen sich selbst verköstigen, wenn dies nach den verfügbaren Einrichtungen weder die Aufsicht und Ordnung beeinträchtigt noch unverhältnismäßigen Verwaltungsmehraufwand verursacht.“
  * § 53c Abs 1 Satz 3: „Sie sind tunlichst von Häftlingen, die nach anderen Bestimmungen als nach diesem Bundesgesetz angehalten werden, männliche Häftlinge jedenfalls von weiblichen Häftlingen getrennt zu halten.“
  * § 53c Abs 3 Satz 1: „Ihr Briefverkehr darf nicht beschränkt, sondern nur durch Stichproben überwacht werden.“
  * § 53c Abs 3 Satz 2: „Schriftstücke, die offenbar der Vorbereitung oder Weiterführung strafbarer Handlungen oder deren Verschleierung dienen, sind zurückzuhalten.“
  * § 53c Abs 4: „Häftlinge dürfen innerhalb der Amtsstunden Besuche empfangen, soweit dies unter Berücksichtigung der erforderlichen Überwachung ohne Gefährdung der Sicherheit und Ordnung sowie ohne Beeinträchtigung des Dienstbetriebes möglich ist.“
  * § 53c Abs 5 Satz 1: „Der Brief- und Besuchsverkehr von Häftlingen mit inländischen Behörden und Rechtsbeiständen sowie mit Organen, die durch für Österreich verbindliche internationale Übereinkommen zum Schutz der Menschenrechte eingerichtet sind, darf weder beschränkt noch inhaltlich überwacht werden.“
  * § 53c Abs 5 Satz 2: „Das gleiche gilt für den Verkehr ausländischer Häftlinge mit konsularischen Vertretern ihres Heimatstaates.“
* **§ 53d VStG:**
  * § 53d Abs 1 Satz 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind auf den Vollzug von Freiheitsstrafen in gerichtlichen Gefangenenhäusern oder Strafvollzugsanstalten die Bestimmungen des Strafvollzugsgesetzes über den Vollzug von Freiheitsstrafen, deren Strafzeit achtzehn Monate nicht übersteigt, mit Ausnahme der §§ 31 Abs. 2, 32, 45 Abs. 1, 54 Abs. 3, 115, 127, 128, 132 Abs. 4 und 149 Abs. 1 und 4 sinngemäß anzuwenden, soweit dies nicht zu Anlaß und Dauer der von der Verwaltungsbehörde verhängten Freiheitsstrafe außer Verhältnis steht.“
  * § 53d Abs 2: „Soweit Häftlinge eine Arbeitsvergütung zu erhalten haben, ist ihnen diese nach Abzug des Vollzugskostenbeitrages (§ 32 Abs. 2 erster Fall und Abs. 3 StVG) zur Gänze als Hausgeld gutzuschreiben.“
  * § 53d Abs 3: „Wird eine Freiheitsstrafe nach § 53 Abs. 2 in einer Strafvollzugsanstalt vollzogen, so bleiben die im Strafvollzug gewährten Vergünstigungen und Lockerungen auch für den Vollzug der durch eine Verwaltungsbehörde verhängten Freiheitsstrafe aufrecht.“
* **§ 53e VStG:**
  * § 53e Abs 1: „Jugendliche Häftlinge sind von Erwachsenen zu trennen.“
  * § 53e Abs 2: „Auf den Strafvollzug an Jugendlichen in gerichtlichen Gefangenenhäusern oder Strafvollzugsanstalten sind die Bestimmungen des Jugendgerichtsgesetzes 1988, BGBl. Nr. 599/1988, über den Jugendstrafvollzug sinngemäß anzuwenden.“
* **§ 54 VStG:**
  * § 54 Abs 1: „An psychisch kranken oder körperlich schwer kranken Personen und an Jugendlichen unter 16 Jahren darf eine Freiheitsstrafe nicht vollzogen werden.“
  * § 54 Abs 2 Satz 1: „Der Vollzug der Freiheitsstrafe an einer Bestraften, die schwanger ist oder entbunden hat, ist bis zum Ablauf der achten Woche nach der Entbindung und darüber hinaus so lange auszusetzen, als sich das Kind in ihrer Pflege befindet, höchstens aber bis zum Ablauf eines Jahres nach der Entbindung.“
  * § 54 Abs 2 Satz 2: „Die Freiheitsstrafe kann jedoch vollzogen werden, wenn es die Bestrafte verlangt.“
  * § 54 Abs 3 Satz 1: „Auf Verlangen des Standeskörpers ist der Vollzug einer Freiheitsstrafe an Soldaten, die Präsenz- oder Ausbildungsdienst leisten, und im Fall eines Einsatzes des Bundesheeres (§ 2 Abs. 1 des Wehrgesetzes 2001, BGBl. I Nr. 146/2001) oder der unmittelbaren Vorbereitung eines solchen Einsatzes auch an anderen Soldaten auszusetzen.“
  * § 54 Abs 3 Satz 2: „Auf Verlangen der Zivildienstserviceagentur ist auch der Vollzug einer Freiheitsstrafe an Personen, die Zivildienst leisten, auszusetzen.“
* **§ 54a VStG:**
  * § 54a Abs 1 Satz 1: „Auf Antrag des Bestraften kann aus wichtigem Grund der Strafvollzug aufgeschoben werden, insbesondere wenn“
  * § 54a Abs 1 Z 1: „durch den sofortigen Vollzug der Freiheitsstrafe die Erwerbsmöglichkeit des Bestraften oder der notwendige Unterhalt der ihm gegenüber gesetzlich unterhaltsberechtigten Personen gefährdet würde oder“
  * § 54a Abs 1 Z 2: „dringende Angelegenheiten, die Angehörige (§ 36a AVG) betreffen, zu ordnen sind.“
  * § 54a Abs 2 Satz 1: „Auf Antrag des Bestraften kann aus wichtigem Grund (Abs. 1) auch die Unterbrechung des Vollzuges der Freiheitsstrafe bewilligt werden.“
  * § 54a Abs 2 Satz 2: „Die Zeit der Unterbrechung des Strafvollzuges ist nicht in die Strafzeit einzurechnen.“
  * § 54a Abs 3: „Der Strafvollzug ist auf Antrag oder von Amts wegen für die Dauer von mindestens sechs Monaten aufzuschieben oder zu unterbrechen, wenn der Bestrafte während der letzten sechs Monate schon ununterbrochen sechs Wochen wegen einer von einer Verwaltungsbehörde verhängten Strafe in Haft war und dem Strafvollzug nicht ausdrücklich zustimmt.“
  * § 54a Abs 4: „Liegen die Voraussetzungen des § 53b Abs. 2 zweiter Satz vor, darf der Aufschub oder die Unterbrechung des Strafvollzuges nicht bewilligt werden oder ist dessen bzw. deren Bewilligung von Amts wegen zu widerrufen.“
* **§ 54d VStG:**
  * § 54d Abs 1: „Den Aufwand für den Vollzug von Freiheitsstrafen hat jene Gebietskörperschaft zu tragen, die Rechtsträger jener Einrichtung ist, in der die Freiheitsstrafen vollzogen werden.“
  * § 54d Abs 2 Satz 1: „Außer dem Fall des § 53d Abs. 2 haben Häftlinge für jeden Hafttag einen Beitrag zu den Kosten des Vollzuges in der im § 32 Abs. 2 zweiter Fall StVG vorgesehenen Höhe zu leisten.“
  * § 54d Abs 2 Satz 2: „Eine solche Verpflichtung entfällt für jeden Tag, an dem der Häftling im Interesse einer Gebietskörperschaft nützliche Arbeit leistet, oder soweit ihn daran, dass er keine solche Arbeit leistet, weder ein vorsätzliches noch ein grob fahrlässiges Verschulden trifft.“
  * § 54d Abs 3 Satz 1: „Der Kostenbeitrag ist nach Beendigung des Vollzuges durch Bescheid, im Fall des Vollzuges in einem gerichtlichen Gefangenenhaus oder einer Strafvollzugsanstalt durch Bescheid des Vollzugsgerichtes vorzuschreiben, wenn er nicht ohne weiteres geleistet wird oder offenkundig uneinbringlich ist.“
  * § 54d Abs 3 Satz 2: „Der Kostenbeitrag ist nach den Bestimmungen des VVG über die Einbringung von Geldleistungen, im Fall der Vorschreibung durch das Vollzugsgericht nach den für die Einbringung gerichtlich festgesetzter Kostenbeiträge geltenden Bestimmungen einzutreiben.“
  * § 54d Abs 4 Satz 1: „Die Kostenbeiträge fließen der Gebietskörperschaft zu, die gemäß Abs. 1 den Aufwand für den Strafvollzug zu tragen hatte.“
  * § 54d Abs 4 Satz 2: „Dieser sind uneinbringliche Kostenbeiträge von jener Gebietskörperschaft zu refundieren, in deren Vollzugsbereich die Freiheitsstrafe verhängt wurde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Befund:** Nach 42 Tagen Haft ohne Unterbrechung muss aufgeschoben werden, außer der Bestrafte stimmt zu oder es
besteht Fluchtsorge (`zwingender_aufschub_grenze_42`). An Jugendlichen unter 16 Jahren darf keine Freiheitsstrafe
vollzogen werden (`haftunfaehigkeit_beispiele`).

## Rechtsprechung

Abfragen am 26. Dezember 2026, je die ersten zehn Treffer: VwGH zu „VStG §53b“ (62 Treffer), „VStG §54“ (6),
„VStG §54a“ (14); OGH zu „VStG §53c“ (1). § 53, § 53a, § 53d, § 53e und § 54d: unter diesen Normen keine VwGH-Abfrage
(beim OGH keine Treffer).

* **VwGH 84/03/0173 (17. 10. 1984, zu § 54 VStG 1950):** `ECLI:AT:VWGH:1984:1984030173.X03`: Die Haftunfähigkeit ist »von Amts wegen, dh. gegebenenfalls auch ohne Vorliegen eines Antrages wahrzunehmen«.
* **VwGH Ra 2024/02/0216:** `ECLI:AT:VWGH:2025:RA2024020216.L01`: Der Aufschub nach § 54a Abs 1 ist »eine Ermessensentscheidung«; die Gründe sind gegen die Strafzwecke abzuwägen.
* **VwGH 2010/09/0094, Aufschubgründe:** `ECLI:AT:VWGH:2010:2010090094.X01`: Z 1 und 2 sind »mit dem Wort "insbesondere" nur beispielsweise angeführt«.
* **VwGH 2010/09/0094, sechs Wochen:** `ECLI:AT:VWGH:2010:2010090094.X03`: Nach sechs Wochen ist »dem Bestraften jedenfalls ein Aufschub oder eine Unterbrechung des Strafvollzuges zu gewähren«.
* **OGH RS0102146 (11 Os 5/96), sexuelle Kontakte weiblicher Verwaltungshäftlinge:** `ECLI:AT:OGH0002:1996:RS0102146`: Der Haftvollzug verlangt »Abschließung des Häftlings von der Außenwelt und der Beschränkung seiner Lebensführung«.

## Annahmen

* Alter in Jahrestagen: unter 16 ist, wer den 16. Geburtstag noch nicht hatte (`Datum.plusJahre`).
* Die acht Wochen und das Jahr nach der Entbindung sind bloßer Zeitablauf ohne Handlung; sie rücken nicht wegen eines
  freien Tages (Lesart). „Bis zum Ablauf der achten Woche“ ist der Tag Entbindung plus 56.
* § 53 Abs 1 Satz 2: Verlangt der Bestrafte den Vollzug an einem anderen Ort, hat die nächstgelegene Behörde aber keinen
  Haftraum und könnte die erste Behörde vollziehen, sagt der Text nichts: `nichtGeregelt`.
* § 54a Abs 3: Eingabe ist die längste ununterbrochene Haft in Tagen innerhalb der letzten sechs Monate; sechs Wochen
  sind 42 Tage.

## Nicht modelliert

* § 53c Abs 1 Satz 1, Abs 2, Abs 3 Satz 3 und 4 und Abs 6: Haftbedingungen, Räume und Hausordnung ohne eigene
  Voraussetzungen, die ein Fall entscheiden würde.
* Der Vollzug selbst nach dem StVG und dem JGG, auf die verwiesen wird (siehe `StVG/`).
* Die Höhe des Kostenbeitrags nach § 32 Abs 2 StVG (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53 bis 54a und 54d VStG, VwGH zu Haftaufschub | `vollzugsort_beispiele`, `schwangerschaft_aufschub_grenzen`, `zwingender_aufschub_grenze_42`, `haftkosten_beispiele`

namespace AustrianLawLean.VStG.VollzugFreiheitsstrafen53

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Ort des Vollzugs (§ 53) -/

/-- Wo die Freiheitsstrafe vollzogen wird. -/
inductive Vollzugsort where
  /-- Haftraum der Behörde oder der Behörde nach § 29a. -/
  | eigeneBehoerde
  /-- Ersuchen an die nächstgelegene Bezirksverwaltungsbehörde oder Landespolizeidirektion. -/
  | naechstgelegeneBehoerde
  /-- Ersuchen an den Leiter des gerichtlichen Gefangenenhauses. -/
  | gefangenenhaus
  /-- Der Text regelt die Lage nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 53 Abs 1: die Kette Behörde, nächstgelegene Behörde, Gefangenenhaus. `behoerdeKann`: die erste Behörde kann
    vollziehen; `verlangt`: der Bestrafte verlangt den Vollzug am ständigen Aufenthalt; `naheKann`: die
    nächstgelegene Behörde hat einen Haftraum und kann vollziehen.
    @key 10005770/p53/abs1/satz1
    @key 10005770/p53/abs1/satz2
    @key 10005770/p53/abs1/satz3 -/
def vollzugsort (behoerdeKann verlangt naheKann : Bool) : Vollzugsort :=
  if behoerdeKann && !verlangt then .eigeneBehoerde
  else if naheKann then .naechstgelegeneBehoerde
  else if !behoerdeKann then .gefangenenhaus
  else .nichtGeregelt

/-- § 53 Abs 1 Satz 4: Das Gefangenenhaus muss dem Ersuchen entsprechen, soweit es andere Aufgaben nicht beeinträchtigt.
    @key 10005770/p53/abs1/satz4 -/
def gefangenenhausMussVollziehen (beeintraechtigtAndereAufgaben : Wertung) : Wertung :=
  Wertung.nicht beeintraechtigtAndereAufgaben

/-- § 53 Abs 2: Vollzug auch sonst im Gefangenenhaus, wenn an eine gerichtliche Freiheitsstrafe angeschlossen wird oder
    sonst Untersuchungshaft zu verhängen wäre.
    @key 10005770/p53/abs2 -/
def gefangenenhausAuchSonstZulaessig (anschlussAnGerichtlicheStrafe untersuchungshaftSonst : Bool) : Bool :=
  anschlussAnGerichtlicheStrafe || untersuchungshaftSonst

/-- § 53 Abs 2 zweiter Halbsatz: Anschlussvollzug in einer Strafvollzugsanstalt nur mit Zustimmung. -/
def anstaltZulaessig (anschlussAnGerichtlicheStrafe zustimmung : Bool) : Bool :=
  anschlussAnGerichtlicheStrafe && zustimmung

/-- Beispiele: alle Orte; der Vollzug in der Anstalt nur im Anschluss und mit Zustimmung. -/
theorem vollzugsort_beispiele :
    vollzugsort true false true = .eigeneBehoerde ∧ vollzugsort true true true = .naechstgelegeneBehoerde ∧
    vollzugsort false false true = .naechstgelegeneBehoerde ∧ vollzugsort false true false = .gefangenenhaus ∧
    vollzugsort true true false = .nichtGeregelt ∧ gefangenenhausMussVollziehen .ja = .nein ∧
    gefangenenhausMussVollziehen .nein = .ja ∧ gefangenenhausAuchSonstZulaessig false true = true ∧
    gefangenenhausAuchSonstZulaessig false false = false ∧ anstaltZulaessig true true = true ∧
    anstaltZulaessig true false = false ∧ anstaltZulaessig false true = false := by
  decide

/-! ## Zuständigkeit, Strafantritt und Zuwarten (§§ 53a, 53b) -/

/-- Wer anordnet. -/
inductive Anordnende where
  | behoerde
  | strafvollzugsbehoerde
  | vollzugsgericht
  deriving DecidableEq, Repr

/-- § 53a: Bis zum Strafantritt die Behörde (oder die nach § 29a), danach die Strafvollzugsbehörde, soweit nicht das
    Vollzugsgericht zuständig ist.
    @key 10005770/p53a/t1/satz1
    @key 10005770/p53a/t1/satz2 -/
def anordnendeStelle (angetreten vollzugsgerichtZustaendig : Bool) : Anordnende :=
  if !angetreten then .behoerde
  else if vollzugsgerichtZustaendig then .vollzugsgericht else .strafvollzugsbehoerde

/-- Was nach § 53b Abs 1 und 2 zu tun ist. -/
inductive Antritt where
  /-- Zum Strafantritt binnen angemessener Frist auffordern. -/
  | auffordern
  /-- Frist läuft. -/
  | abwarten
  /-- Zwangsweise vorführen. -/
  | vorfuehren
  /-- Offen (Fluchtsorge nicht geklärt). -/
  | offen
  deriving DecidableEq, Repr

/-- § 53b Abs 1 und 2 (Bestrafter auf freiem Fuß, der nicht sofort antritt): Bei Fluchtsorge sofort vorführen; sonst
    auffordern und erst bei Nichtbefolgung vorführen.
    @key 10005770/p53b/abs1
    @key 10005770/p53b/abs2/satz1
    @key 10005770/p53b/abs2/satz2 -/
def antrittSchritt (fluchtsorge : Wertung) (aufgefordert fristVerstrichen : Bool) : Antritt :=
  match fluchtsorge with
  | .ja => .vorfuehren
  | f =>
    let ohneFlucht : Antritt :=
      if !aufgefordert then .auffordern else if fristVerstrichen then .vorfuehren else .abwarten
    if f = .nein ∨ ohneFlucht = .vorfuehren then ohneFlucht else .offen

-- @nicht-modelliert 10005770/p53b/abs2/satz3: verweist für die Vorführung auf § 36 Abs 1 Satz 2 und Abs 3 , keine eigene Voraussetzung

/-- § 53b Abs 3: Muss mit dem Vollzug zugewartet werden? Ja bei Revision oder VfGH-Beschwerde gegen das Erkenntnis
    des Verwaltungsgerichts, außer bei Fluchtsorge (Satz 2).
    @key 10005770/p53b/abs3/satz1
    @key 10005770/p53b/abs3/satz2 -/
def zuwarten (hoechstgerichtAngerufen : Bool) (fluchtsorge : Wertung) : Option Wertung :=
  if hoechstgerichtAngerufen then some (Wertung.nicht fluchtsorge) else none

/-- Beispiele: Fluchtsorge führt sofort zur Vorführung; sonst Stufen; die Höchstgerichte verschieben den Vollzug. -/
theorem strafantritt53_beispiele :
    anordnendeStelle false true = .behoerde ∧ anordnendeStelle true true = .vollzugsgericht ∧
    anordnendeStelle true false = .strafvollzugsbehoerde ∧
    antrittSchritt .ja false false = .vorfuehren ∧ antrittSchritt .nein false false = .auffordern ∧
    antrittSchritt .nein true false = .abwarten ∧ antrittSchritt .nein true true = .vorfuehren ∧
    antrittSchritt .offen true true = .vorfuehren ∧ antrittSchritt .offen true false = .offen ∧
    antrittSchritt .offen false false = .offen ∧
    zuwarten true .nein = some .ja ∧ zuwarten true .ja = some .nein ∧ zuwarten true .offen = some .offen ∧
    zuwarten false .ja = none := by
  decide

/-! ## Haftalltag (§§ 53c, 53d, 53e) -/

/-- § 53c Abs 1 Satz 2: Selbstverköstigung, wenn sie weder Aufsicht und Ordnung beeinträchtigt noch unverhältnismäßigen
    Aufwand macht.
    @key 10005770/p53c/abs1/satz2 -/
def selbstverkoestigungErlaubt (beeintraechtigtOrdnung aufwandUnverhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht beeintraechtigtOrdnung) (Wertung.nicht aufwandUnverhaeltnismaessig)

/-- § 53c Abs 1 Satz 3: männliche und weibliche Häftlinge sind jedenfalls getrennt zu halten, andere Gruppen ‚tunlichst‘.
    @key 10005770/p53c/abs1/satz3 -/
def trennungZwingend (verschiedenesGeschlecht andereHaftgrundlage : Bool) : Option Bool :=
  if verschiedenesGeschlecht then some true else if andereHaftgrundlage then none else some false

/-- Mit wem ein Häftling Briefe wechselt. -/
inductive Briefpartner where
  | behoerdeRechtsbeistandMenschenrechtsorgan
  | konsularvertreterAuslaender
  | sonstige
  deriving DecidableEq, Repr

/-- Wie die Post überwacht werden darf. -/
inductive Ueberwachung where
  /-- Weder beschränken noch inhaltlich überwachen. -/
  | keine
  /-- Keine Beschränkung, nur Stichproben. -/
  | stichproben
  deriving DecidableEq, Repr

/-- § 53c Abs 3 Satz 1 und Abs 5: Briefverkehr wird nicht beschränkt und nur stichprobenweise überwacht; mit inländischen
    Behörden, Rechtsbeiständen, Menschenrechtsorganen und (für Ausländer) Konsuln gar nicht.
    @key 10005770/p53c/abs3/satz1
    @key 10005770/p53c/abs5/satz1
    @key 10005770/p53c/abs5/satz2 -/
def briefueberwachung : Briefpartner → Ueberwachung
  | .behoerdeRechtsbeistandMenschenrechtsorgan => .keine
  | .konsularvertreterAuslaender => .keine
  | .sonstige => .stichproben

/-- § 53c Abs 3 Satz 2: Schriftstücke, die offenbar der Vorbereitung oder Weiterführung strafbarer Handlungen oder deren
    Verschleierung dienen, sind zurückzuhalten.
    @key 10005770/p53c/abs3/satz2 -/
def schriftstueckZurueckhalten (vorbereitung weiterfuehrung verschleierung : Wertung) : Wertung :=
  Wertung.oder vorbereitung (Wertung.oder weiterfuehrung verschleierung)

/-- Was mit einer Sache aus einer Sendung geschieht. -/
inductive Sachfolge where
  /-- Sie wird ausgefolgt. -/
  | ausfolgen
  /-- Sie wird erst bei der Entlassung ausgefolgt. -/
  | beiEntlassung
  /-- Sie muss vernichtet werden. -/
  | vernichten
  | offen
  deriving DecidableEq, Repr

/-- § 53c Abs 3 Satz 5: Sachen, die Sicherheit und Ordnung gefährden können, erst bei der Entlassung, sofern sie nicht
    wegen ihrer Beschaffenheit vernichtet werden müssen.
    @key 10005770/p53c/abs3/satz5 -/
def sacheAusfolgen (kannGefaehrden mussVernichtetWerden : Wertung) : Sachfolge :=
  match kannGefaehrden, mussVernichtetWerden with
  | .nein, _ => .ausfolgen
  | .ja, .nein => .beiEntlassung
  | .ja, .ja => .vernichten
  | _, _ => .offen

/-- § 53c Abs 4: Besuche in den Amtsstunden, soweit ohne Gefährdung von Sicherheit, Ordnung und Dienstbetrieb möglich.
    @key 10005770/p53c/abs4 -/
def besuchErlaubt (innerhalbAmtsstunden : Bool) (gefaehrdetOrdnung stoertDienstbetrieb : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool innerhalbAmtsstunden)
    (Wertung.und (Wertung.nicht gefaehrdetOrdnung) (Wertung.nicht stoertDienstbetrieb))

/-- Die nach § 53d Abs 1 vom StVG ausgenommenen Bestimmungen (Paragraph, Absatz; `0`: der ganze Paragraph).
    @key 10005770/p53d/abs1/satz1 -/
def stvgAusgenommen : List (Nat × Nat) :=
  [(31, 2), (32, 0), (45, 1), (54, 3), (115, 0), (127, 0), (128, 0), (132, 4), (149, 1), (149, 4)]

/-- § 53d Abs 1: Gilt eine StVG-Bestimmung beim Vollzug in einem gerichtlichen Gefangenenhaus oder einer
    Strafvollzugsanstalt sinngemäß? Nicht, wenn ausgenommen; sonst nur, soweit sie nicht außer Verhältnis steht. Für den
    Haftraum der Behörde sagt Abs 1 nichts (`none`). -/
def stvgAnwendbar (paragraf absatz : Nat) (inGefangenenhausOderAnstalt : Bool) (ausserVerhaeltnis : Wertung) :
    Option Wertung :=
  if !inGefangenenhausOderAnstalt then none
  else if stvgAusgenommen.contains (paragraf, 0) || stvgAusgenommen.contains (paragraf, absatz) then some .nein
  else some (Wertung.nicht ausserVerhaeltnis)

-- @nicht-modelliert 10005770/p53d/abs1/satz2: Gerichtsorganisation (Einzelrichter) ohne Voraussetzung

/-- § 53d Abs 2: Hausgeld (Cent) ist die Arbeitsvergütung abzüglich des Vollzugskostenbeitrags.
    @key 10005770/p53d/abs2 -/
def hausgeld (verguetungCent kostenbeitragCent : Nat) : Nat := verguetungCent - kostenbeitragCent

/-- § 53d Abs 3: Vergünstigungen bleiben beim Anschlussvollzug in der Strafvollzugsanstalt aufrecht.
    @key 10005770/p53d/abs3 -/
def verguenstigungBleibt (anschlussInAnstalt : Bool) : Option Bool :=
  if anschlussInAnstalt then some true else none

/-- § 53e Abs 1: jugendliche und erwachsene Häftlinge sind zu trennen.
    @key 10005770/p53e/abs1 -/
def jugendTrennung (jugendlicher erwachsener : Bool) : Bool := jugendlicher && erwachsener

/-- § 53e Abs 2: In Gefangenenhäusern und Vollzugsanstalten gilt das JGG-Jugendstrafvollzugsrecht sinngemäß; für den
    Haftraum der Behörde sagt Abs 2 nichts.
    @key 10005770/p53e/abs2 -/
def jggVollzugsrechtGilt (jugendlicher inGefangenenhausOderAnstalt : Bool) : Option Bool :=
  if jugendlicher && inGefangenenhausOderAnstalt then some true else none

-- @nicht-modelliert 10005770/p53c/abs1/satz1: Recht auf eigene Kleidung und Beschäftigung ohne Voraussetzung, die ein Fall entscheiden würde
-- @nicht-modelliert 10005770/p53c/abs2/satz1: Ausstattung der Räume, keine Rechnung
-- @nicht-modelliert 10005770/p53c/abs2/satz2: Lüften und Heizen, keine Rechnung
-- @nicht-modelliert 10005770/p53c/abs2/satz3: Beleuchtung, keine Rechnung
-- @nicht-modelliert 10005770/p53c/abs2/satz4: Sicherstellen der Meldung von Vorfällen, keine Rechnung
-- @nicht-modelliert 10005770/p53c/abs3/satz3: freie Geld- und Paketsendungen ohne Voraussetzung
-- @nicht-modelliert 10005770/p53c/abs3/satz4: Öffnen der Pakete in Gegenwart des Häftlings, Verfahrensregel ohne Voraussetzung
-- @nicht-modelliert 10005770/p53c/abs6/satz1: Verordnungsermächtigung für die Hausordnung
-- @nicht-modelliert 10005770/p53c/abs6/satz2: Inhalt der Hausordnung
-- @nicht-modelliert 10005770/p53c/abs6/satz3: sinngemäße Geltung der §§ 76 ff StVG zur Unfallfürsorge
-- @nicht-modelliert 10005770/p53c/abs6/satz4: Zuständigkeit der obersten Behörde ohne Voraussetzung

/-- Beispiele: Haftalltag. -/
theorem haftalltag_beispiele :
    selbstverkoestigungErlaubt .nein .nein = .ja ∧ selbstverkoestigungErlaubt .ja .offen = .nein ∧
    selbstverkoestigungErlaubt .nein .offen = .offen ∧
    trennungZwingend true false = some true ∧ trennungZwingend false true = none ∧ trennungZwingend false false = some false ∧
    briefueberwachung .behoerdeRechtsbeistandMenschenrechtsorgan = .keine ∧
    briefueberwachung .konsularvertreterAuslaender = .keine ∧ briefueberwachung .sonstige = .stichproben ∧
    besuchErlaubt true .nein .nein = .ja ∧ besuchErlaubt false .nein .nein = .nein ∧ besuchErlaubt true .offen .ja = .nein ∧
    stvgAnwendbar 32 1 true .nein = some .nein ∧ stvgAnwendbar 31 2 true .nein = some .nein ∧
    stvgAnwendbar 31 1 true .nein = some .ja ∧ stvgAnwendbar 31 1 false .nein = none ∧
    stvgAnwendbar 149 4 true .nein = some .nein ∧ stvgAnwendbar 149 2 true .nein = some .ja ∧
    stvgAnwendbar 45 2 true .ja = some .nein ∧ stvgAnwendbar 20 1 true .offen = some .offen ∧
    stvgAnwendbar 32 2 true .nein = some .nein ∧ stvgAnwendbar 45 1 true .nein = some .nein ∧
    stvgAnwendbar 45 2 true .nein = some .ja ∧ stvgAnwendbar 54 3 true .nein = some .nein ∧
    stvgAnwendbar 115 2 true .nein = some .nein ∧ stvgAnwendbar 127 2 true .nein = some .nein ∧
    stvgAnwendbar 128 2 true .nein = some .nein ∧ stvgAnwendbar 132 4 true .nein = some .nein ∧
    stvgAnwendbar 149 1 true .nein = some .nein ∧ hausgeld 10000 2500 = 7500 ∧
    schriftstueckZurueckhalten .nein .nein .nein = .nein ∧ schriftstueckZurueckhalten .ja .nein .nein = .ja ∧
    schriftstueckZurueckhalten .nein .ja .nein = .ja ∧ schriftstueckZurueckhalten .nein .nein .ja = .ja ∧
    schriftstueckZurueckhalten .offen .nein .nein = .offen ∧
    sacheAusfolgen .nein .offen = .ausfolgen ∧ sacheAusfolgen .ja .nein = .beiEntlassung ∧
    sacheAusfolgen .ja .ja = .vernichten ∧ sacheAusfolgen .ja .offen = .offen ∧ sacheAusfolgen .offen .nein = .offen ∧
    verguenstigungBleibt true = some true ∧ verguenstigungBleibt false = none ∧
    jugendTrennung true true = true ∧ jugendTrennung true false = false ∧
    jggVollzugsrechtGilt true true = some true ∧ jggVollzugsrechtGilt true false = none := by
  decide

/-! ## Unzulässigkeit und Aussetzung des Vollzugs (§ 54) -/

/-- § 54 Abs 1: Unzulässig an psychisch Kranken, körperlich schwer Kranken und an Jugendlichen unter 16 Jahren (Alter am
    Vollzugstag). Haftunfähigkeit ist von Amts wegen wahrzunehmen (VwGH 84/03/0173).
    @key 10005770/p54/abs1 -/
def vollzugUnzulaessig (geburt tag : Datum) (psychischKrank koerperlichSchwerKrank : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (tag.toTag < (Datum.plusJahre geburt 16).toTag)))
    (Wertung.oder psychischKrank koerperlichSchwerKrank)

/-- Beispiele zur Altersgrenze (beidseitig): Am Vortag des 16. Geburtstags unzulässig, am Geburtstag nicht. -/
theorem haftunfaehigkeit_beispiele :
    vollzugUnzulaessig ⟨2010, 5, 3⟩ ⟨2026, 5, 2⟩ .nein .nein = .ja ∧
    vollzugUnzulaessig ⟨2010, 5, 3⟩ ⟨2026, 5, 3⟩ .nein .nein = .nein ∧
    vollzugUnzulaessig ⟨2000, 5, 3⟩ ⟨2026, 5, 3⟩ .offen .nein = .offen ∧
    vollzugUnzulaessig ⟨2000, 5, 3⟩ ⟨2026, 5, 3⟩ .nein .ja = .ja := by
  decide

/-- Was aus § 54 Abs 2 folgt. -/
inductive Mutterschaftsfolge where
  /-- Vollzug ist auszusetzen. -/
  | aussetzen
  /-- Vollzug kann auf Verlangen erfolgen. -/
  | vollzugAufVerlangen
  /-- § 54 Abs 2 hindert nicht. -/
  | keinHindernis
  deriving DecidableEq, Repr

/-- Letzter Tag der achten Woche nach der Entbindung. -/
def achteWocheEnde (entbindung : Datum) : Nat := entbindung.toTag + 56

/-- § 54 Abs 2: Aussetzung während der Schwangerschaft (`entbindung = none`) und bis zum Ablauf der achten Woche nach der
    Entbindung, darüber hinaus solange das Kind in Pflege ist, höchstens bis ein Jahr nach der Entbindung. Verlangt die
    Bestrafte den Vollzug, darf vollzogen werden.
    @key 10005770/p54/abs2/satz1
    @key 10005770/p54/abs2/satz2 -/
def mutterschaft (schwanger : Bool) (entbindung : Option Datum) (tag : Datum) (kindInPflege verlangtVollzug : Bool) :
    Mutterschaftsfolge :=
  let aussetzen : Bool :=
    schwanger || match entbindung with
      | none => false
      | some e => decide (tag.toTag ≤ achteWocheEnde e) ||
          (kindInPflege && decide (tag.toTag ≤ (Datum.plusJahre e 1).toTag))
  if !aussetzen then .keinHindernis
  else if verlangtVollzug then .vollzugAufVerlangen else .aussetzen

/-- **Satz (Grenzen beidseitig):** Entbindung am 1. März 2026: am 26. April (Tag 56) ist auszusetzen, am 27. nur noch
    mit Kind in Pflege; mit Kind am 1. März 2027 noch, am 2. nicht mehr. -/
theorem schwangerschaft_aufschub_grenzen :
    mutterschaft false (some ⟨2026, 3, 1⟩) ⟨2026, 4, 26⟩ false false = .aussetzen ∧
    mutterschaft false (some ⟨2026, 3, 1⟩) ⟨2026, 4, 27⟩ false false = .keinHindernis ∧
    mutterschaft false (some ⟨2026, 3, 1⟩) ⟨2026, 4, 27⟩ true false = .aussetzen ∧
    mutterschaft false (some ⟨2026, 3, 1⟩) ⟨2027, 3, 1⟩ true false = .aussetzen ∧
    mutterschaft false (some ⟨2026, 3, 1⟩) ⟨2027, 3, 2⟩ true false = .keinHindernis ∧
    mutterschaft true none ⟨2026, 5, 3⟩ false false = .aussetzen ∧
    mutterschaft true none ⟨2026, 5, 3⟩ false true = .vollzugAufVerlangen ∧
    mutterschaft false none ⟨2026, 5, 3⟩ true false = .keinHindernis := by
  decide

/-- Der Dienst, der die Aussetzung nach § 54 Abs 3 auslöst. -/
inductive Dienst where
  /-- Soldat im Präsenz- oder Ausbildungsdienst. -/
  | praesenzOderAusbildung
  /-- Anderer Soldat im Einsatz oder in dessen unmittelbarer Vorbereitung. -/
  | andererSoldatImEinsatz
  /-- Zivildiener. -/
  | zivildienst
  /-- Sonst. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 54 Abs 3: Aussetzung auf Verlangen des Standeskörpers (Soldaten) oder der Zivildienstserviceagentur (Zivildiener).
    Sonst folgt aus Abs 3 nichts.
    @key 10005770/p54/abs3/satz1
    @key 10005770/p54/abs3/satz2 -/
def dienstAussetzung (d : Dienst) (standeskoerperVerlangt zivildienstAgenturVerlangt : Bool) : Option Bool :=
  match d with
  | .praesenzOderAusbildung => if standeskoerperVerlangt then some true else none
  | .andererSoldatImEinsatz => if standeskoerperVerlangt then some true else none
  | .zivildienst => if zivildienstAgenturVerlangt then some true else none
  | .keiner => none

/-- Beispiele: ohne Verlangen keine Aussage. -/
theorem dienst_aussetzung_beispiele :
    dienstAussetzung .praesenzOderAusbildung true false = some true ∧
    dienstAussetzung .andererSoldatImEinsatz true false = some true ∧
    dienstAussetzung .zivildienst false true = some true ∧ dienstAussetzung .zivildienst true false = none ∧
    dienstAussetzung .praesenzOderAusbildung false true = none ∧ dienstAussetzung .keiner true true = none ∧ dienstAussetzung .andererSoldatImEinsatz false false = none := by
  decide

/-! ## Aufschub und Unterbrechung (§ 54a) -/

/-- § 54a Abs 1 und 2 mit Abs 4: Darf auf Antrag aufgeschoben oder unterbrochen werden? Ja nur bei Antrag und wichtigem
    Grund (Z 1, Z 2 oder ein anderer); bei Fluchtsorge nie. `ja` heißt: erlaubt (‚kann‘), nicht geschuldet.
    @key 10005770/p54a/abs1/satz1
    @key 10005770/p54a/abs1/z1
    @key 10005770/p54a/abs1/z2
    @key 10005770/p54a/abs2/satz1
    @key 10005770/p54a/abs4 -/
def aufschubErlaubt (antrag : Bool) (erwerbOderUnterhaltGefaehrdet angelegenheitenAngehoeriger andererWichtigerGrund
    fluchtsorge : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool antrag)
    (Wertung.und (Wertung.nicht fluchtsorge)
      (Wertung.oder erwerbOderUnterhaltGefaehrdet (Wertung.oder angelegenheitenAngehoeriger andererWichtigerGrund)))

/-- § 54a Abs 4: Eine schon bewilligte Aussetzung ist bei Fluchtsorge von Amts wegen zu widerrufen. -/
def bewilligungWiderrufen (bewilligt : Bool) (fluchtsorge : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool bewilligt) fluchtsorge

/-- § 54a Abs 2 Satz 2: Die Zeit der Unterbrechung zählt nicht zur Strafzeit; verbüßt (Tage) ist die Haftzeit ohne sie.
    @key 10005770/p54a/abs2/satz2 -/
def verbuessteTage (tageSeitAntritt tageUnterbrochen : Nat) : Nat := tageSeitAntritt - tageUnterbrochen

/-- § 54a Abs 3: Zwingender Aufschub oder Unterbrechung für mindestens sechs Monate, wenn in den letzten sechs Monaten
    ununterbrochen sechs Wochen (42 Tage) Verwaltungshaft lagen und der Bestrafte nicht ausdrücklich zustimmt. Bei
    Fluchtsorge darf nach Abs 4 nicht aufgeschoben werden.
    @key 10005770/p54a/abs3 -/
def zwingenderAufschub (ununterbrocheneHaftTage : Nat) (stimmtAusdruecklichZu : Bool) (fluchtsorge : Wertung) :
    Wertung :=
  Wertung.und (Wertung.ofBool (decide (42 ≤ ununterbrocheneHaftTage) && !stimmtAusdruecklichZu))
    (Wertung.nicht fluchtsorge)

/-- § 54a Abs 3: frühestes Ende eines zwingenden Aufschubs (sechs Monate). -/
def mindestAufschubBis (beginn : Datum) : Datum := Datum.plusMonate beginn 6

/-- **Satz (Grenze beidseitig):** 41 Tage genügen nicht, 42 genügen; mit ausdrücklicher Zustimmung oder bei
    Fluchtsorge wird nicht zwingend aufgeschoben. Sechs Monate ab dem 31. August reichen bis zum Monatsende im
    Februar. -/
theorem zwingender_aufschub_grenze_42 :
    zwingenderAufschub 41 false .nein = .nein ∧ zwingenderAufschub 42 false .nein = .ja ∧
    zwingenderAufschub 42 true .nein = .nein ∧ zwingenderAufschub 42 false .ja = .nein ∧
    zwingenderAufschub 42 false .offen = .offen ∧
    mindestAufschubBis ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ ∧
    aufschubErlaubt true .ja .nein .nein .nein = .ja ∧ aufschubErlaubt true .nein .nein .ja .nein = .ja ∧
    aufschubErlaubt false .ja .ja .ja .nein = .nein ∧ aufschubErlaubt true .ja .offen .offen .ja = .nein ∧
    aufschubErlaubt true .nein .nein .nein .nein = .nein ∧ aufschubErlaubt true .ja .nein .nein .offen = .offen ∧
    bewilligungWiderrufen true .ja = .ja ∧ bewilligungWiderrufen false .ja = .nein ∧ verbuessteTage 30 10 = 20 := by
  decide

/-! ## Kosten des Vollzugs (§ 54d) -/

-- @nicht-modelliert 10005770/p54d/abs1: ordnet die Last der Gebietskörperschaft des Rechtsträgers zu, ohne eigene Voraussetzung

/-- § 54d Abs 2: Schuldet der Häftling für diesen Tag einen Kostenbeitrag? Nicht im Fall des § 53d Abs 2 (Vergütung mit
    Abzug), nicht an Arbeitstagen, und nicht, soweit ihn am Nichtarbeiten weder Vorsatz noch grobe Fahrlässigkeit
    trifft.
    @key 10005770/p54d/abs2/satz1
    @key 10005770/p54d/abs2/satz2 -/
def beitragFuerHafttag (mitVerguetung nuetzlicheArbeit : Bool) (ohneVorsatzOderGrobeFahrlaessigkeit : Wertung) :
    Wertung :=
  if mitVerguetung || nuetzlicheArbeit then .nein else Wertung.nicht ohneVorsatzOderGrobeFahrlaessigkeit

/-- § 54d Abs 3 Satz 1: Wann ist durch Bescheid vorzuschreiben? Wenn der Beitrag nicht ohne weiteres geleistet wird oder
    offenkundig uneinbringlich ist.
    @key 10005770/p54d/abs3/satz1 -/
def beitragDurchBescheid (ohneWeiteresGeleistet offenkundigUneinbringlich : Bool) : Bool :=
  !ohneWeiteresGeleistet || offenkundigUneinbringlich

/-- § 54d Abs 3 Satz 1: Welches Organ den Bescheid erlässt. -/
def beitragsBescheidVom (inGefangenenhausOderAnstalt : Bool) : Anordnende :=
  if inGefangenenhausOderAnstalt then .vollzugsgericht else .strafvollzugsbehoerde

/-- § 54d Abs 3 Satz 2: nach welchen Regeln eingetrieben wird. -/
inductive Eintreibung where
  | vvg
  | gerichtlicheKostenbeitraege
  deriving DecidableEq, Repr

/-- § 54d Abs 3 Satz 2.
    @key 10005770/p54d/abs3/satz2 -/
def eintreibungNach (bescheidVomVollzugsgericht : Bool) : Eintreibung :=
  if bescheidVomVollzugsgericht then .gerichtlicheKostenbeitraege else .vvg

/-- § 54d Abs 4: Wer den Beitrag bekommt und wer uneinbringliche Beiträge ersetzt.
    @key 10005770/p54d/abs4/satz1
    @key 10005770/p54d/abs4/satz2 -/
def beitragsempfaenger {G : Type} (traegerAbs1 verhaengenderBereich : G) (uneinbringlich : Bool) : G × Option G :=
  (traegerAbs1, if uneinbringlich then some verhaengenderBereich else none)

/-- Beispiele: Arbeitstag und unverschuldetes Nichtarbeiten sind beitragsfrei; uneinbringliche Beiträge ersetzt die
    Körperschaft, in deren Bereich die Strafe verhängt wurde. -/
theorem haftkosten_beispiele :
    beitragFuerHafttag false false .nein = .ja ∧ beitragFuerHafttag false true .nein = .nein ∧
    beitragFuerHafttag true false .nein = .nein ∧ beitragFuerHafttag false false .ja = .nein ∧
    beitragFuerHafttag false false .offen = .offen ∧ beitragDurchBescheid true false = false ∧
    beitragDurchBescheid false false = true ∧ beitragDurchBescheid true true = true ∧
    beitragsBescheidVom true = .vollzugsgericht ∧ beitragsBescheidVom false = .strafvollzugsbehoerde ∧
    eintreibungNach true = .gerichtlicheKostenbeitraege ∧ eintreibungNach false = .vvg ∧
    beitragsempfaenger "Land" "Bund" true = ("Land", some "Bund") ∧
    beitragsempfaenger "Land" "Bund" false = ("Land", none) := by
  decide

end AustrianLawLean.VStG.VollzugFreiheitsstrafen53
