import AustrianLawLean.WRG.Abwasser33b

/-!
# Hochwasserschutz: wer baut, Gefahrenzonenplanung, Beiträge (§§ 42 bis 45 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 42 (`NOR12141177`), § 42a (`NOR40127582`), § 43 (`NOR40127551`), § 44 (`NOR12141122`), § 45 (`NOR12141179`). Die §§ 42a und 43 gelten in dieser Fassung seit 31. März 2011, die §§ 42, 44 und 45 laut RIS seit 1. Oktober 1997.

Zitate:
* **§ 42 WRG:**
  * § 42 Abs 1: „Die Herstellung von Vorrichtungen und Bauten gegen die schädlichen Einwirkungen des Wassers bleibt, insofern Verpflichtungen anderer nicht bestehen und unbeschadet der Bestimmungen der §§ 44, 47 und 50 zunächst denjenigen überlassen, denen die bedrohten oder beschädigten Liegenschaften und Anlagen gehören.“
  * § 42 Abs 2: „Unterlassen die sonach Berufenen diesen Schutz und entsteht hieraus die Gefahr daß für fremdes Eigentum ein Schaden eintritt, so müssen sie in Ermanglung von Verpflichtungen Dritter jedenfalls die Ausführung der nötigen Schutzmaßregeln auf Kosten derjenigen, von welchen diese Gefahr abgewendet werden soll, entweder selbst vornehmen oder deren Vornahme gestatten und hiezu nach Verhältnis des erlangten Vorteiles oder nach dem Grade des abgewendeten Nachteiles beitragen (§ 117).“
* **§ 42a WRG:**
  * § 42a Abs 1: „Für Gebiete mit potenziellem signifikantem Hochwasserrisiko hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft mit dem Ziel der Verringerung hochwasserbedingter nachteiliger Folgen auf die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten Hochwasserrisikomanagementpläne (§ 55l) zu erstellen.“
  * § 42a Abs 2 Satz 1: „Insbesondere für Gebiete mit potenziellem signifikantem Hochwasserrisiko“
  * § 42a Abs 2 Z 1: „sind – sofern nicht bereits ausreichender Hochwasserschutz besteht oder Planungen vorliegen, die den nachstehenden Planungen gleichwertig sind – zur Erreichung der gemäß § 55l Abs. 2 festgelegten Ziele Gefahrenzonenplanungen zu erstellen und“
  * § 42a Abs 2 Z 2: „können auf der Grundlage der Gefahrenzonenplanungen wasserwirtschaftliche Regionalprogramme (§ 55g Abs. 1 Z 1) erlassen werden.“
  * § 42a Abs 2 Schlussteil: „Bis zum Vorliegen des ersten Hochwasserrisikomanagementplans können wasserwirtschaftliche Regionalprogramme auf der Grundlage von Planungen, die den Gefahrenzonenplanungen gleichwertig sind, erlassen werden.“
  * § 42a Abs 3 Satz 1: „Zur Erstellung der Gefahrenzonenplanungen und deren Anpassung an den jeweiligen Stand der Entwicklung ist der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft in Zusammenarbeit mit den Ländern zuständig.“
  * § 42a Abs 3 Satz 2: „Die aus diesen Planungen resultierenden Gefahrenzonen und Funktionsbereiche sind im Wasserbuch in geeigneter Weise ersichtlich zu machen.“
  * § 42a Abs 3 Satz 3: „Der Entwurf der Gefahrenzonenplanungen ist dem Bürgermeister zu übermitteln und von diesem durch vier Wochen in der Gemeinde zur allgemeinen Einsicht aufzulegen.“
  * § 42a Abs 3 Satz 4: „Die Auflegung ist öffentlich kundzumachen.“
  * § 42a Abs 3 Satz 5: „Jedermann, der ein berechtigtes Interesse glaubhaft machen kann, ist berechtigt, innerhalb der Auflegungsfrist zum Entwurf des Gefahrenzonenplanes schriftlich Stellung zu nehmen.“
  * § 42a Abs 3 Satz 6: „Auf diese Bestimmung ist in der Kundmachung ausdrücklich hinzuweisen.“
  * § 42a Abs 3 Satz 7: „Die Stellungnahmen sind bei der Ausarbeitung und vor der Ersichtlichmachung der Gefahrenzonenplanungen zu berücksichtigen.“
  * § 42a Abs 3 Satz 8: „In den Gefahrenzonenplanungen gemäß Abs. 2 Z 1 sind die Gebiete, die nach den Szenarien gemäß § 55k Abs. 2 überflutet werden können, darzustellen.“
  * § 42a Abs 3 Satz 9: „Unter Verwendung geeigneter Methoden sind Gefahrenzonen auf Basis des Bemessungsereignisses (Hochwasser mittlerer Wahrscheinlichkeit gemäß § 55k Abs. 2 Z 2) und Funktionsbereiche auf der Grundlage der relevanten Szenarien abzuleiten, in denen“
  * § 42a Abs 3 Z 1 Satz 1: „eine Freihaltung dieser Gebiete“
  * § 42a Abs 3 Z 1 lit a: „wegen der voraussichtlichen Schadenswirkung oder Gefährdung,“
  * § 42a Abs 3 Z 1 lit b: „zur Verhinderung eines Zuwachses des Schadenspotenzials,“
  * § 42a Abs 3 Z 1 lit c: „zur Reduktion der Hochwassergefahren,“
  * § 42a Abs 3 Z 1 lit d: „für Zwecke späterer schutzwasserwirtschaftlicher Maßnahmen“
  * § 42a Abs 3 Z 1 Schlussteil: „erforderlich ist oder“
  * § 42a Abs 3 Z 2: „die Voraussetzungen zur Reduktion bestehender Risiken zu schaffen sind.“
  * § 42a Abs 3 Schlussteil Satz 1: „Nähere Vorschriften über den Inhalt sowie die Form und Ausgestaltung der Gefahrenzonenplanungen hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung zu erlassen.“
  * § 42a Abs 3 Schlussteil Satz 2: „Die Regelungen über die Gefahrenzonenpläne für Wildbäche und Lawinen (§ 11 Forstgesetz 1975) bleiben durch diese Bestimmung unberührt.“
* **§ 43 WRG:**
  * § 43 Abs 1 Satz 1: „Soweit dies zur Unterstützung der Umsetzung der planerischen Vorgaben des Hochwasserrisikomanagementplanes erforderlich ist, ist in Gebieten, die mit hoher Wahrscheinlichkeit von Hochwasser überflutet werden können, durch die Bildung einer Wassergenossenschaft (§ 73) oder eines Wasserverbandes (§ 87) für die Ausführung von Maßnahmen des Hochwasserrisikomanagements Sorge zu tragen oder es sind die von Fall zu Fall durch Bundesgesetz bestimmten anderweitigen Vorsorgen zu treffen.“
  * § 43 Abs 1 Satz 2: „Insoweit es sich nicht um vom Bunde betreute Gewässer (§§ 7 und 8 des Wasserbautenförderungsgesetzes 1985) oder solche Gewässer handelt, welche die Grenze zwischen zwei Bundesländern oder gegen das Ausland bilden, ist die Landesgesetzgebung ermächtigt, fallweise die an Stelle der Bildung einer Wassergenossenschaft oder eines Wasserverbandes tretenden besonderen Maßnahmen, wie insbesondere Konkurrenzbildung und dergleichen durch Ausführungsgesetze zu regeln.“
  * § 43 Abs 2: „In solchen Landesgesetzen können, wenn es sich um umfassende Regulierungs- und Verbauungsmaßnahmen zum Schutz eines ganzen Talgebietes gegen Wasserverheerungen handelt, die dem Talgebiet angehörigen oder durch die beabsichtigten Baumaßnahmen geschützten Gemeinden Verkehrswege und Wasserwerke zur Beitragsleistung zu den Bau- und Erhaltungskosten herangezogen werden.“
* **§ 44 WRG:**
  * § 44 Abs 1: „Werden Schutz- und Regulierungswasserbauten sowie Arbeiten zur Instandhaltung der Gewässer unter Aufwendung von Bundes- oder Landesmitteln unternommen und gereichen sie zugleich den angrenzenden Liegenschaften oder den benachbarten Wasseranlagen durch Zuwendung eines Vorteiles oder durch Abwendung eines Nachteiles in erheblichem Grade zum Nutzen, so sind auf Verlangen des Bundes oder Landes die Eigentümer der Liegenschaften und die Wasserberechtigten durch Bescheid der Wasserrechtsbehörde zu verhalten, im Verhältnis des erlangten Vorteiles oder abgewendeten Nachteiles einen angemessenen Beitrag zu den Baukosten und zu den Kosten der Erhaltung zu leisten (§ 117).“
  * § 44 Abs 2 Satz 1: „Erstrecken sich Bauten der im Abs. 1 bezeichneten Art oder deren günstige Auswirkung über mehrere Gemeinden, so können durch Bescheid des Landeshauptmannes anstatt der Eigentümer der Liegenschaften die infolge Zuwendung eines Vorteils oder Abwendung eines Nachteiles (Abs. 1) beteiligten Gemeinden, Bezirke und allenfalls Straßenbezirke zur Beitragsleistung verpflichtet werden.“
  * § 44 Abs 2 Satz 2: „Die Aufbringung dieser Beiträge ist eine innere Angelegenheit jeder einzelnen Gemeinde, jedes Bezirkes und Straßenbezirkes und richtet sich nach den einschlägigen gesetzlichen Vorschriften.“
  * § 44 Abs 2 Satz 3: „Im Bescheid ist auch auszusprechen, ob und inwieweit Wasserberechtigte und zur Erhaltung von öffentlichen Verkehrswegen anderweitig Verpflichtete unter sinngemäßer Anwendung des Abs. 1 beitragspflichtig sind.“
* **§ 45 WRG:**
  * § 45 Satz 1: „In den Bescheiden über die Verpflichtung zu Beitragsleistungen gemäß § 44 Abs. 1 und 2 ist jedenfalls zugleich auch das Beitragsverhältnis der als beitragspflichtig erklärten Parteien festzusetzen.“
  * § 45 Satz 2: „Vorauszahlungen auf die zu leistenden Beiträge können nach Maßgabe des Baufortschrittes, nötigenfalls während des Baues, aufgetragen werden.“
  * § 45 Satz 3: „Hiebei macht es keinen Unterschied, ob den Beitragspflichtigen schon aus den zunächst in Angriff genommenen oder erst aus späteren, im Rahmen des festgestellten Entwurfes liegenden Arbeiten die im § 44 vorgesehene Zuwendung eines Vorteiles oder Abwendung eines Nachteiles erwächst.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH Norm „WRG 1959 §42“ (17, erste zehn), „§42a“ (1), „§43“ (3, alle), „§44“ (11, erste zehn), „§45“ (0 Treffer), nur Rechtssätze; OGH/Justiz Norm „WRG §42“ (gesehen), „§42a“ bis „§45“ (0 Treffer). VfGH und LVwG nicht abgefragt. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH 96/07/0080 (20. 2. 1997), § 42 (AT:VWGH:1997:1996070080.X03):** »Sind zu einem Gemeindegebiet gehörige Liegenschaften von einer Hochwassergefahr betroffen, so ist die Gemeinde zur Antragstellung gemäß § 42 WRG legitimiert.« Antragsbefugnis der Gemeinde; nicht modelliert.
* **VwGH Ro 2021/07/0007 (30. 6. 2022), § 43 Abs 1 (AT:VWGH:2022:RO2021070007.J01):** »§ 43 Abs. 1 erster Satz WRG 1959 bietet grundsätzlich die Möglichkeit, in einzelnen Fällen, insbesondere wenn großflächige Überflutungen vorkommen,« Deckt `vorsorgeDurchVerbandGeboten` als Vorsorge durch Genossenschaft oder Verband.
* **VwGH 0357/70 (29. 10. 1971), § 44 Abs 1 (AT:VWGH:1971:1970000357.X01):** »Aus § 44 Abs 1 WRG 1959 ergibt sich, daß die von den begünstigten Liegenschaftseigentümern zu leistenden Beiträge nicht höher sein dürfen, als der durch einen Schutz- bzw. Regulierungsbau für ihren Bereich erzielte Vorteil oder abgewendete Nachteil.« Deckt `beitragsanteil`: höchstens der Vorteil oder abgewendete Nachteil.
* **VwGH 83/07/0351 (28. 2. 1984), § 44 Abs 1 (AT:VWGH:1984:1983070351.X01):** »Aus der Bestimmung des § 44 Abs 1 WRG 1959 iVm § 13 Abs 3 AVG 1950 ergibt sich, daß der Antragsteller (Bund oder Land) seinen Antrag so zu konkretisieren hat,« Zum Antrag von Bund oder Land; im Modell nur `verlangenBundOderLand`.
* **VwGH 0641/60 (25. 5. 1961), § 44 Abs 2 (AT:VWGH:1961:1960000641.X02):** »Die Anwendung des § 44 Abs. 2 hat zur Voraussetzung, daß eine Beitragsverpflichtung von Gemeinden bisher nicht besteht und darum erst durch Bescheid dem Grunde und der Höhe nach festgestellt werden muß.« Gemeindebeiträge nach Abs 2 nur, wo noch keine Pflicht besteht; das Modell prüft das nicht.
* **VwGH zu § 42a:** Der einzige Rechtssatz (Ra 2023/07/0088) betrifft Abweichungen beim Kollaudierungsbescheid, nicht die Gefahrenzonenplanung; nicht einschlägig.

## Annahmen

* Ob ein Gebiet ein potenzielles signifikantes Hochwasserrisiko hat, ob ein Vorteil oder ein Nutzen erheblich ist und welcher Beitrag angemessen ist, sind Wertungen oder Eingaben. Die Verordnungen und Pläne sind nicht gelesen.
* Die Auflagefrist für die Stellungnahme zum Gefahrenzonenplan beträgt vier Wochen ab dem Auflegungstag (28 Tage); ob dafür § 33 AVG oder Art 5 EuFrÜb gilt, ist nicht entschieden (`WRG.Abwasser33b.fristHandlungCovidOffen`). Geschäftsgang und Postlauf sind nicht modelliert: Maßgeblich ist der Eingang.
* Geld in ganzen Cent; der Anteil nach dem Verhältnis wird abgerundet.

## Befunde

* **Befund in Alltagssprache (`wrg_schutz_wer42`):** Ein Haus vor Hochwasser zu schützen, bleibt zunächst dessen Eigentümerin oder Eigentümer überlassen. Gefährdet das Unterlassen fremdes Eigentum und ist niemand anderer verpflichtet, müssen Schutzmaßnahmen auf Kosten der Geschützten gesetzt oder geduldet werden.
* **Befund in Alltagssprache (`wrg_stellungnahme42a_grenzen`):** Zum Entwurf eines Gefahrenzonenplans kann man nur binnen vier Wochen schriftlich Stellung nehmen und braucht ein berechtigtes Interesse.

## Nicht modelliert

* @nicht-modelliert p42a/abs1: Auftrag an den Bundesminister, Hochwasserrisikomanagementpläne zu erstellen
* @nicht-modelliert p42a/abs3/satz1: Zuständigkeit für die Gefahrenzonenplanung, Organisation
* @nicht-modelliert p42a/abs3/satz2: Ersichtlichmachung im Wasserbuch
* @nicht-modelliert p42a/abs3/satz6: Hinweis in der Kundmachung
* @nicht-modelliert p42a/abs3/satz7: Berücksichtigung der Stellungnahmen, ohne prüfbare Rechtsfolge
* @nicht-modelliert p42a/abs3/satz8: Inhalt der Gefahrenzonenplanungen (Überflutungsszenarien)
* @nicht-modelliert p42a/abs3/s1/satz1: Verordnungsauftrag zu Inhalt und Form
* @nicht-modelliert p42a/abs3/s1/satz2: Regelungen für Wildbäche und Lawinen bleiben unberührt
* @nicht-modelliert p43/abs2: Ermächtigung der Landesgesetze zu Beiträgen von Gemeinden
* @nicht-modelliert p44/abs2/satz2: Aufbringung der Beiträge als innere Angelegenheit der Gemeinden
* @nicht-modelliert p44/abs2/satz3: Bescheidinhalt zur Beitragspflicht Dritter durch Verweis auf Abs 1
* @nicht-modelliert p45/t1/satz2: Befugnis, Vorauszahlungen nach Maßgabe des Baufortschritts aufzutragen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 45 WRG: Schutz gegen Hochwasser, Gefahrenzonenplanung mit Stellungnahme, Beiträge | `wrg_schutz_wer42`, `wrg_stellungnahme42a_grenzen`, `wrg_beitragsanteil_grenzen`

namespace AustrianLawLean.WRG.Schutzbauten42

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Abwasser33b (fristHandlungCovidOffen)

/-! ## § 42: wem der Schutz überlassen ist -/

/-- Wem die Herstellung der Schutzvorkehrungen überlassen ist. -/
inductive Herstellung where
  /-- Ein anderer, der dazu verpflichtet ist. -/
  | verpflichteteAndere
  /-- Die Herstellung bleibt zunächst den Eigentümern der bedrohten oder beschädigten Liegenschaften und Anlagen überlassen (keine Pflicht). -/
  | eigentuemerUeberlassen
  | offen
  deriving DecidableEq, Repr

/-- § 42 Abs 1: ‚Überlassen‘ ist keine Pflicht. Die Herstellung bleibt den Eigentümern der bedrohten Liegenschaften und Anlagen überlassen, sofern keine Verpflichtungen anderer bestehen (auch nach §§ 44, 47, 50).
    @key p42/abs1 -/
def herstellungUeberlassen (andereVerpflichtet : Wertung) : Herstellung :=
  match andereVerpflichtet with
  | .ja => .verpflichteteAndere
  | .nein => .eigentuemerUeberlassen
  | .offen => .offen

/-- § 42 Abs 2: Unterlassen die Berufenen den Schutz und droht fremdem Eigentum Schaden, ohne dass Dritte verpflichtet sind, müssen sie die nötigen Maßnahmen auf Kosten der Geschützten selbst vornehmen oder gestatten und nach Verhältnis des erlangten Vorteiles oder nach dem Grade des abgewendeten Nachteiles beitragen.
    @key p42/abs2 -/
def mussSchuetzenOderDulden (unterlassen gefahrFuerFremdes dritteVerpflichtet : Wertung) : Wertung :=
  unterlassen.und (gefahrFuerFremdes.und dritteVerpflichtet.nicht)

/-- Beitrag nach dem Verhältnis: `kostenCent` mal eigenes Maß durch Summe aller Maße (Vorteil oder abgewendeter Nachteil), abgerundet. `none`: nicht bestimmbar (keine Maße oder eigenes Maß über der Summe). Gilt für § 42 Abs 2, § 44 Abs 1 und § 45.
    @key p44/abs1 -/
def beitragsanteil (kostenCent eigenesMass summeMasse : Nat) : Option Nat :=
  if summeMasse = 0 || summeMasse < eigenesMass then none else some (kostenCent * eigenesMass / summeMasse)

/-! ## § 42a: Gefahrenzonenplanung -/

/-- § 42a Abs 2 Z 1: Gefahrenzonenplanungen sind zu erstellen, außer es besteht schon ausreichender Hochwasserschutz oder gleichwertige Planungen liegen vor (Gebiete mit potenziellem signifikantem Risiko).
    @key p42a/abs2/satz1
    @key p42a/abs2/z1 -/
def gefahrenzonenplanungGeboten (signifikantesRisiko ausreichenderSchutz gleichwertigePlanung : Wertung) : Wertung :=
  signifikantesRisiko.und (ausreichenderSchutz.oder gleichwertigePlanung).nicht

/-- § 42a Abs 2 Z 2 und Schlussteil: Regionalprogramme können auf der Grundlage der Gefahrenzonenplanungen erlassen werden, bis zum ersten Hochwasserrisikomanagementplan auch auf gleichwertiger Planung.
    @key p42a/abs2/z2
    @key p42a/abs2/s1 -/
def regionalprogrammGrundlage (gefahrenzonenplanungVorhanden ersterPlanVorliegt : Bool) (gleichwertigePlanung : Wertung) : Wertung :=
  if gefahrenzonenplanungVorhanden then .ja else if ersterPlanVorliegt then .nein else gleichwertigePlanung

/-- § 42a Abs 3 Satz 9, Z 1 und 2: Gefahrenzonen und Funktionsbereiche sind dort abzuleiten, wo eine Freihaltung wegen Schadenswirkung, gegen Zuwachs des Schadenspotenzials, zur Verringerung der Gefahr oder für spätere Maßnahmen erforderlich ist oder Voraussetzungen zur Reduktion bestehender Risiken zu schaffen sind.
    @key p42a/abs3/satz9
    @key p42a/abs3/z1/satz1
    @key p42a/abs3/z1/lita
    @key p42a/abs3/z1/litb
    @key p42a/abs3/z1/litc
    @key p42a/abs3/z1/litd
    @key p42a/abs3/z1/s1
    @key p42a/abs3/z2 -/
def zoneAbzuleiten (schadenswirkung zuwachsVerhindern gefahrReduzieren spaetereMassnahmen risikenReduzieren : Wertung) : Wertung :=
  (schadenswirkung.oder (zuwachsVerhindern.oder (gefahrReduzieren.oder spaetereMassnahmen))).oder risikenReduzieren

/-- § 42a Abs 3 Satz 3 bis 5: Der Entwurf liegt vier Wochen auf, kundgemacht; wer ein berechtigtes Interesse glaubhaft macht, kann innerhalb der Frist schriftlich Stellung nehmen. `beginn` ist der erste Tag der Auflage. Vor dem 31. März 2011 rechnet das Modell nicht.
    @key p42a/abs3/satz3
    @key p42a/abs3/satz4
    @key p42a/abs3/satz5 -/
def stellungnahmeZulaessig (beginn eingang : Datum) (schriftlich : Bool) (interesseGlaubhaft : Wertung) : Wertung :=
  if Datum.lt beginn ⟨2011, 3, 31⟩ || Datum.lt eingang beginn then .offen
  else (Wertung.ofBool schriftlich).und (interesseGlaubhaft.und (fristHandlungCovidOffen beginn (beginn.plusTage 28) eingang))

/-! ## §§ 43 bis 45 -/

/-- § 43 Abs 1 Satz 1: Zur Umsetzung des Hochwasserrisikomanagementplans ist in oft überfluteten Gebieten für eine Wassergenossenschaft oder einen Wasserverband zu sorgen oder eine andere Vorsorge durch Bundesgesetz zu treffen.
    @key p43/abs1/satz1 -/
def vorsorgeDurchVerbandGeboten (zurUmsetzungErforderlich hoheUeberflutungswahrscheinlichkeit : Wertung) : Wertung :=
  zurUmsetzungErforderlich.und hoheUeberflutungswahrscheinlichkeit

/-- § 43 Abs 1 Satz 2: Landesgesetze können anstelle von Genossenschaft oder Verband besondere Maßnahmen regeln, außer für vom Bund betreute Gewässer oder Grenzgewässer.
    @key p43/abs1/satz2 -/
def landesregelungNichtAusgeschlossen (bundBetreut grenzgewaesser : Bool) : Bool := !bundBetreut && !grenzgewaesser

/-- § 44 Abs 1: Auf Verlangen des Bundes oder Landes sind bei mit Bundes- oder Landesmitteln unternommenen Bauten und Instandhaltungsarbeiten Liegenschaftseigentümer und Wasserberechtigte zu einem angemessenen Beitrag zu verpflichten, wenn sie in erheblichem Grade Nutzen haben.
    @key p44/abs1 -/
def beitragspflichtig44 (bundesOderLandesmittel erheblicherNutzen verlangenBundOderLand : Wertung) : Wertung :=
  bundesOderLandesmittel.und (erheblicherNutzen.und verlangenBundOderLand)

/-- § 44 Abs 2 Satz 1: Bei Bauten oder Wirkungen über mehrere Gemeinden kann der Landeshauptmann statt der Eigentümer die beteiligten Gemeinden, Bezirke und Straßenbezirke verpflichten.
    @key p44/abs2/satz1 -/
def koerperschaftenStattEigentuemerZulaessig (mehrereGemeinden : Bool) : Wertung := if mehrereGemeinden then .ja else .offen

/-- § 45 Satz 1: Ein Bescheid, der zu Beiträgen verpflichtet, muss zugleich das Beitragsverhältnis festsetzen.
    @key p45/t1/satz1 -/
def bescheidVollstaendig45 (verpflichtet verhaeltnisFestgesetzt : Bool) : Bool := !verpflichtet || verhaeltnisFestgesetzt

/-- § 45 Satz 3: Ob der Vorteil aus den ersten oder aus späteren Arbeiten im Rahmen des festgestellten Entwurfs kommt, macht keinen Unterschied.
    @key p45/t1/satz3 -/
def vorteilZaehlt (ausErstenArbeiten ausSpaeterenArbeiten imRahmenDesEntwurfs : Bool) : Bool :=
  ausErstenArbeiten || (ausSpaeterenArbeiten && imRahmenDesEntwurfs)

/-! ## Sätze -/

/-- Ohne Verpflichtete bleibt der Schutz den Eigentümern überlassen; erst fremde Gefahr verpflichtet, außer Dritte sind es. -/
theorem wrg_schutz_wer42 :
    herstellungUeberlassen .ja = .verpflichteteAndere ∧ herstellungUeberlassen .nein = .eigentuemerUeberlassen ∧ herstellungUeberlassen .offen = .offen ∧
    mussSchuetzenOderDulden .ja .ja .nein = .ja ∧ mussSchuetzenOderDulden .ja .ja .ja = .nein ∧ mussSchuetzenOderDulden .ja .nein .nein = .nein ∧
    mussSchuetzenOderDulden .nein .ja .nein = .nein := by decide

/-- Beiträge nach Verhältnis: ein Viertel des Vorteils zahlt ein Viertel; ganzer Vorteil alles; Unbestimmbares ohne Betrag. -/
theorem wrg_beitragsanteil_grenzen :
    beitragsanteil 100000 1 4 = some 25000 ∧ beitragsanteil 100000 4 4 = some 100000 ∧ beitragsanteil 100000 5 4 = none ∧
    beitragsanteil 100000 0 4 = some 0 ∧ beitragsanteil 100000 0 0 = none ∧ beitragsanteil 100 1 3 = some 33 := by decide

/-- Stellungnahme am letzten Tag der vier Wochen zulässig, am nächsten nicht; ohne Schriftform oder Interesse nicht. -/
theorem wrg_stellungnahme42a_grenzen :
    stellungnahmeZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true .ja = .ja ∧ stellungnahmeZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true .ja = .nein ∧
    stellungnahmeZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ false .ja = .nein ∧ stellungnahmeZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ true .nein = .nein ∧
    stellungnahmeZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true .ja = .offen ∧ stellungnahmeZulaessig ⟨2010, 3, 2⟩ ⟨2010, 3, 10⟩ true .ja = .offen := by
  decide +kernel

/-- Fristende am Samstag, 7. März 2026: am Montag noch zulässig. -/
theorem wrg_stellungnahme42a_wochenende :
    stellungnahmeZulaessig ⟨2026, 2, 7⟩ ⟨2026, 3, 9⟩ true .ja = .ja ∧ stellungnahmeZulaessig ⟨2026, 2, 7⟩ ⟨2026, 3, 10⟩ true .ja = .nein := by
  decide +kernel

/-- Planung und Regionalprogramme. -/
theorem wrg_planung42a_faelle :
    gefahrenzonenplanungGeboten .ja .nein .nein = .ja ∧ gefahrenzonenplanungGeboten .ja .ja .nein = .nein ∧ gefahrenzonenplanungGeboten .ja .nein .ja = .nein ∧
    gefahrenzonenplanungGeboten .nein .nein .nein = .nein ∧ regionalprogrammGrundlage true true .nein = .ja ∧ regionalprogrammGrundlage false false .ja = .ja ∧
    regionalprogrammGrundlage false true .ja = .nein ∧ zoneAbzuleiten .ja .nein .nein .nein .nein = .ja ∧ zoneAbzuleiten .nein .ja .nein .nein .nein = .ja ∧
    zoneAbzuleiten .nein .nein .ja .nein .nein = .ja ∧ zoneAbzuleiten .nein .nein .nein .ja .nein = .ja ∧ zoneAbzuleiten .nein .nein .nein .nein .ja = .ja ∧
    zoneAbzuleiten .nein .nein .nein .nein .nein = .nein := by decide

/-- Beitrags- und Verbandsfälle. -/
theorem wrg_beitrag43bis45_faelle :
    vorsorgeDurchVerbandGeboten .ja .ja = .ja ∧ vorsorgeDurchVerbandGeboten .ja .nein = .nein ∧ landesregelungNichtAusgeschlossen false false = true ∧
    landesregelungNichtAusgeschlossen true false = false ∧ landesregelungNichtAusgeschlossen false true = false ∧ beitragspflichtig44 .ja .ja .ja = .ja ∧
    beitragspflichtig44 .ja .ja .nein = .nein ∧ beitragspflichtig44 .ja .nein .ja = .nein ∧ beitragspflichtig44 .nein .ja .ja = .nein ∧
    koerperschaftenStattEigentuemerZulaessig true = .ja ∧ koerperschaftenStattEigentuemerZulaessig false = .offen ∧
    bescheidVollstaendig45 true false = false ∧ bescheidVollstaendig45 true true = true ∧ vorteilZaehlt false true true = true ∧
    vorteilZaehlt false true false = false ∧ vorteilZaehlt true false false = true := by decide

/-- Die Stellungnahme wird ab der Auflage am 31. März 2011 gerechnet; am ersten Auflagetag ist sie zulässig. -/
theorem wrg_stellungnahme42a_stichtag :
    stellungnahmeZulaessig ⟨2011, 3, 31⟩ ⟨2011, 3, 31⟩ true .ja = .ja ∧ stellungnahmeZulaessig ⟨2011, 3, 30⟩ ⟨2011, 3, 31⟩ true .ja = .offen := by
  decide +kernel

end AustrianLawLean.WRG.Schutzbauten42
