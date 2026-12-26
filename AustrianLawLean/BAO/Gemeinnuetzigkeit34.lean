import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinnützige, mildtätige und kirchliche Zwecke (§§ 34 bis 40b und 41a BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 34 (`NOR12056842`),
§ 35 (`NOR12043806`), § 36 (`NOR12050420`), § 37 (`NOR12043808`), § 38 (`NOR12043809`), § 39 (`NOR40258381`),
§ 40 (`NOR40258382`), § 40a (`NOR40258383`), § 40b (`NOR40258384`), § 41a (`NOR40104628`).
Fassungen vor 2024: § 39 (`NOR12043810`, historisch), § 40 (`NOR12043811`, historisch), § 40b (`NOR40205328`,
historisch).
Fassungen vor dem 15. August 2018 und bis 2023: § 40a (`NOR40178358`, `NOR40205327`, historisch), § 40b (`NOR40178359`,
historisch).

Zitate:
* **§ 34 BAO:** „Die Begünstigungen, die bei Betätigung für gemeinnützige, mildtätige oder kirchliche Zwecke auf
  abgabenrechtlichem Gebiet in einzelnen Abgabenvorschriften gewährt werden, sind an die Voraussetzungen geknüpft, daß
  die Körperschaft, Personenvereinigung oder Vermögensmasse, der die Begünstigung zukommen soll, nach Gesetz, Satzung,
  Stiftungsbrief oder ihrer sonstigen Rechtsgrundlage und nach ihrer tatsächlichen Geschäftsführung ausschließlich und
  unmittelbar der Förderung der genannten Zwecke dient.“ „Auf Verlangen der Abgabenbehörde haben Körperschaften,
  Personenvereinigungen und Vermögensmassen, die im Inland weder ihren Sitz noch ihre Geschäftsleitung (§ 27) haben,
  nachzuweisen, daß sie die Voraussetzungen des ersten Satzes erfüllen.“ „Die in den §§ 35 bis 47 für Körperschaften
  getroffenen Anordnungen gelten auch für Personenvereinigungen, Vermögensmassen und für Betriebe gewerblicher Art von
  Körperschaften des öffentlichen Rechtes.“
* **§ 35 BAO:** „Gemeinnützig sind solche Zwecke, durch deren Erfüllung die Allgemeinheit gefördert wird.“ „Eine
  Förderung der Allgemeinheit liegt nur vor, wenn die Tätigkeit dem Gemeinwohl auf geistigem, kulturellem, sittlichem
  oder materiellem Gebiet nützt.“ „Dies gilt insbesondere für die Förderung der Kunst und Wissenschaft, der
  Gesundheitspflege, der Kinder-, Jugend- und Familienfürsorge, der Fürsorge für alte, kranke oder mit körperlichen
  Gebrechen behaftete Personen, des Körpersports, des Volkswohnungswesens, der Schulbildung, der Erziehung, der
  Volksbildung, der Berufsausbildung, der Denkmalpflege, des Natur-, Tier- und Höhlenschutzes, der Heimatkunde, der
  Heimatpflege und der Bekämpfung von Elementarschäden.“
* **§ 36 BAO:** „Ein Personenkreis ist nicht als Allgemeinheit aufzufassen, wenn er durch ein engeres Band, wie
  Zugehörigkeit zu einer Familie, zu einem Familienverband oder zu einem Verein mit geschlossener Mitgliederzahl, durch
  Anstellung an einer bestimmten Anstalt und dergleichen fest abgeschlossen ist oder wenn infolge seiner Abgrenzung nach
  örtlichen, beruflichen oder sonstigen Merkmalen die Zahl der in Betracht kommenden Personen dauernd nur klein sein
  kann.“ „Der Umstand, daß die Erträge eines Unternehmens einer Gebietskörperschaft zufließen, bedeutet für sich allein
  noch keine unmittelbare Förderung der Allgemeinheit.“
* **§ 37 BAO:** „Mildtätig (humanitär, wohltätig) sind solche Zwecke, die darauf gerichtet sind, hilfsbedürftige Personen
  zu unterstützen.“
* **§ 38 BAO:** „Kirchlich sind solche Zwecke, durch deren Erfüllung gesetzlich anerkannte Kirchen und
  Religionsgesellschaften gefördert werden.“ „Zu den kirchlichen Zwecken gehören insbesondere die Errichtung, Erhaltung
  und Ausschmückung von Gottes(Bet)häusern und kirchlichen Gemeinde(Pfarr)häusern, die Abhaltung des Gottesdienstes, von
  kirchlichen Andachten und sonstigen religiösen oder seelsorglichen Veranstaltungen, die Ausbildung von Geistlichen und
  Ordenspersonen, die Erteilung von Religionsunterricht, die Beerdigung und Pflege des Andenkens der Toten in religiöser
  Hinsicht, ferner die Verwaltung des Kirchenvermögens, die Besoldung der Geistlichen und der kirchlichen Dienstnehmer,
  die Alters- und Invalidenversorgung dieser Personen und die Versorgung ihrer Witwen und Waisen einschließlich der
  Schaffung und Führung besonderer Einrichtungen (Heime) für diesen Personenkreis.“
* **§ 39 Abs 1 BAO:** „Ausschließliche Förderung liegt vor, wenn folgende fünf Voraussetzungen zutreffen:“ „Die
  Körperschaft darf, abgesehen von völlig untergeordneten“ „Nebenzwecken, keine anderen als gemeinnützige, mildtätige
  oder kirchliche Zwecke verfolgen.“ „Die Körperschaft darf keinen Gewinn erstreben.“ „Die Mitglieder dürfen keine
  Gewinnanteile und in ihrer Eigenschaft als Mitglieder keine sonstigen Zuwendungen aus Mitteln der Körperschaft
  erhalten.“ „Die Mitglieder dürfen bei ihrem Ausscheiden oder bei Auflösung der Körperschaft nicht mehr als ihre
  eingezahlten Kapitalanteile und den gemeinen Wert ihrer Sacheinlagen zurückerhalten, der nach dem Zeitpunkt der
  Leistung der Einlagen zu berechnen ist.“ „Die Körperschaft darf keine Person durch Verwaltungsausgaben, die dem Zweck
  der Körperschaft fremd sind, oder durch unverhältnismäßig hohe Vergütungen (insbesondere Vorstandsgehälter oder
  Aufsichtsratsvergütungen) begünstigen.“ „Bei Auflösung der Körperschaft oder bei Wegfall ihres bisherigen Zweckes darf
  das Vermögen der Körperschaft, soweit es die eingezahlten Kapitalanteile der Mitglieder und den gemeinen Wert der von
  den Mitgliedern geleisteten Sacheinlagen übersteigt, nur für gemeinnützige, mildtätige oder kirchliche Zwecke
  verwendet werden.“
* **§ 39 Abs 2 und 3 BAO:** „Die Voraussetzungen gemäß Abs. 1 Z 1 und 5 werden nicht verletzt, wenn eine Körperschaft
  satzungsgemäß zur Verwirklichung zumindest eines der von ihr verfolgten begünstigten Zwecke Mittel zur
  Vermögensausstattung an eine privatrechtliche Stiftung, eine vergleichbare Vermögensmasse oder einen Verein überträgt,
  die bzw. der die Voraussetzungen für die Gewährung abgabenrechtlicher Begünstigungen nach den §§ 34 bis 47 erfüllt.“
  „Wird allerdings bei der übernehmenden Körperschaft Abs. 1 verletzt, gilt dies auch für die übertragende Körperschaft,
  wenn die Auflösung der übernehmenden Körperschaft in Zusammenhang mit der vorhergehenden Vermögensübertragung steht.“
  „Übernimmt eine Körperschaft neben der unmittelbaren Förderung gemeinnütziger, mildtätiger oder kirchlicher Zwecke
  auch die Zusammenfassung oder Leitung von Körperschaften, liegt eine ausschließliche Förderung ihrer begünstigten
  Zwecke auch dann vor, wenn sich unter den zusammengefassten oder geleiteten Körperschaften auch solche befinden, die
  die Voraussetzungen für die Gewährung abgabenrechtlicher Begünstigungen gemäß §§ 34 bis 47 selbst nicht erfüllen, wenn
  diese von der Zuwendung von Mitteln (insbesondere Wirtschaftsgütern und wirtschaftlichen Vorteilen) durch die
  zusammenfassende oder leitende Körperschaft ausgeschlossen sind.“ „Die Erbringung von Leistungen im Rahmen der
  Zusammenfassungs- und/oder Leitungsfunktion gegenüber diesen Körperschaften hat entgeltlich, aber ohne
  Gewinnerzielungsabsicht zu erfolgen.“ „Eine ausschließliche Förderung begünstigter Zwecke liegt diesfalls nur vor,
  wenn im Wesentlichen die begünstigten Zwecke unmittelbar gefördert werden.“
* **§ 40 BAO:** „Unmittelbare Förderung liegt vor, wenn eine Körperschaft den gemeinnützigen, mildtätigen oder
  kirchlichen Zweck selbst erfüllt.“ „Dies kann auch durch einen Dritten geschehen, wenn dessen Wirken wie eigenes Wirken
  der Körperschaft anzusehen ist.“ „Eine Körperschaft, die sich auf die Zusammenfassung oder Leitung von Körperschaften
  beschränkt, dient gemeinnützigen, mildtätigen oder kirchlichen Zwecken, wenn alle diese Körperschaften gemeinnützigen,
  mildtätigen oder kirchlichen Zwecken dienen.“ „Eine unmittelbare Förderung im Sinne des Abs. 1 liegt auch dann vor,
  wenn eine Körperschaft satzungsgemäß durch planmäßiges Zusammenwirken (Kooperation) mit anderen Körperschaften, die die
  Voraussetzungen für die Gewährung abgabenrechtlicher Begünstigungen gemäß §§ 34 bis 47 erfüllen, ihren gemeinnützigen,
  mildtätigen oder kirchlichen Zweck verwirklicht.“ „Werden diese Voraussetzungen nicht von allen zusammenwirkenden
  Körperschaften erfüllt, liegt eine unmittelbare Förderung im Sinne des Abs. 1 nur unter folgenden Voraussetzungen vor:“
  „sowohl der Zweck der Kooperation als auch der Beitrag der begünstigten Körperschaft im Rahmen der Kooperation stellen
  eine unmittelbare Förderung ihres begünstigten Zweckes dar und“ „es kommt zu keinem Abfluss von Mitteln (insbesondere
  Wirtschaftsgütern oder wirtschaftlichen Vorteilen) an eine Körperschaft, die die Voraussetzungen für die Gewährung
  abgabenrechtlicher Begünstigungen gemäß §§ 34 bis 47 nicht erfüllt.“
* **§ 40a BAO:** „Eine Körperschaft verliert ihre wegen Betätigung für gemeinnützige, mildtätige oder kirchliche Zwecke
  zustehenden Begünstigungen auf abgabenrechtlichem Gebiet nicht dadurch, dass sie für die Verwirklichung zumindest eines
  der von ihr verfolgten begünstigten Zwecke“ „teilweise oder ausschließlich Mittel (insbesondere Wirtschaftsgüter und
  wirtschaftliche Vorteile) begünstigten Einrichtungen im Sinne des § 4a Abs. 3 und 6, des § 4b oder des § 4c EStG 1988
  zur unmittelbaren Förderung dieses Zweckes zuwendet,“ „teilweise, aber nicht überwiegend Lieferungen oder sonstige
  Leistungen entgeltlich, aber ohne Gewinnerzielungsabsicht an andere gemäß §§ 34 bis 47 abgabenrechtlich begünstigte
  Körperschaften erbringt.“ „Dabei hat zumindest einer der von der empfangenden Körperschaft verfolgten Zwecke in einem
  der von der zuwendenden oder leistungserbringenden Körperschaft verfolgten Zwecke Deckung zu finden
  (Zwecküberschneidung).“ „Eine abweichende territoriale Ausrichtung der beiden Körperschaften ist dabei unbeachtlich.“
* **§ 40b BAO:** „Eine Körperschaft verliert ihre wegen Betätigung für gemeinnützige Zwecke zustehenden Begünstigungen
  auf abgabenrechtlichem Gebiet nicht dadurch, dass sie für die Verwirklichung zumindest eines der von ihr verfolgten
  begünstigten Zwecke Mittel teilweise oder ausschließlich für die Vergabe von Stipendien oder Preisen verwendet.“ „Die
  Entscheidung über die Vergabe von Stipendien oder Preisen hat durch ein Organ der Körperschaft zu erfolgen, das
  zumindest zu einem Drittel aus Personen zusammengesetzt ist, denen eine Lehrbefugnis gemäß § 103 des
  Universitätsgesetzes 2002 (UG), BGBl. I Nr. 120/2002 (venia docendi), eine vergleichbare Lehrbefugnis durch eine
  akkreditierte Privathochschule (§ 2 des Privathochschulgesetzes (PrivHG), BGBl. I Nr. 77/2020) oder eine vergleichbare
  ausländische Lehrbefugnis erteilt wurde.“ „Dem gleichzuhalten ist die Mitgliedschaft in der Österreichischen Akademie
  der Wissenschaften oder einer vergleichbaren ausländischen Einrichtung.“ „Abweichend von Abs. 2 kann die Entscheidung
  über die Vergabe von Stipendien oder Preisen gemäß Abs. 1 an Studierende oder Wissenschaftler an Einrichtungen im Sinne
  des § 4a Abs. 6 Z 1 EStG 1988 an eine solche Einrichtung übertragen werden.“ „Die Entscheidung über die Vergabe von
  Stipendien oder Preisen zur Förderung von Grund- und Menschenrechten oder von demokratischen Grundprinzipien kann bei
  Stiftungen oder Fonds, auf die das Bundes-Stiftungs- und Fondsgesetz 2015 (BStFG 2015), BGBl. I Nr. 160/2015 anwendbar
  ist oder die nach diesem Bundesgesetz entsprechenden, landesgesetzlichen Regelungen errichtet wurden, auch durch ein
  nicht entsprechend Abs. 2 zusammengesetztes Organ der Körperschaft nach im Vorhinein schriftlich festgelegten,
  objektiven und transparenten Kriterien erfolgen.“ „Eine solche Entscheidung bedarf einer schriftlichen Begründung, die
  den Entscheidungsprozess objektiv und transparent nachvollziehbar darstellt.“ „Sowohl der Kriterienkatalog als auch die
  Entscheidung über die Vergabe samt Begründung sind im Internet zu veröffentlichen.“
* **§ 41a BAO:** „Für Landes- und Gemeindeabgaben gilt Folgendes: Die Anzeigepflicht gemäß § 41 Abs. 3 besteht
  gegenüber den Abgabenbehörden, denen die Erhebung der betroffenen Abgaben obliegt.“
* **§ 40a, 1. Jänner 2016 bis 14. August 2018:** „Eine Körperschaft verliert ihre wegen Betätigung für gemeinnützige,
  mildtätige oder kirchliche Zwecke zustehenden Begünstigungen auf abgabenrechtlichem Gebiet nicht dadurch, dass sie“
  „Mittel (insbesondere Wirtschaftsgüter und wirtschaftliche Vorteile) begünstigten Einrichtungen im Sinn des § 4a Abs. 3
  bis 6 und des § 4b EStG 1988 zur unmittelbaren Förderung derselben Zwecke wie die zuwendende Körperschaft zuwendet,“
  „Lieferungen oder sonstige Leistungen entgeltlich, aber ohne Gewinnerzielungsabsicht gegenüber Körperschaften erbringt,
  deren Tätigkeit dieselben Zwecke wie die leistungserbringende Körperschaft fördert.“
* **§ 40b, 1. Jänner 2016 bis 14. August 2018:** „Eine Körperschaft verliert ihre wegen Betätigung für gemeinnützige Zwecke
  zustehenden Begünstigungen auf abgabenrechtlichem Gebiet nicht dadurch, dass sie Mittel für Stipendien und Preise für
  der Wissenschaft dienende Forschungsaufgaben oder für der Erwachsenenbildung dienende Lehraufgaben sowie für damit
  verbundene wissenschaftliche Publikationen und Dokumentationen oder für Stipendien an Studierende an der betreffenden
  Einrichtung im Sinn des § 4a Abs. 3 Z 1 und 3 EStG 1988 oder einer Fachhochschule zur Verfügung stellt, soweit die
  Körperschaft die Entscheidung über solche Zuwendungen einer Einrichtung im Sinn des § 4a Abs. 3 Z 1 und 3 EStG 1988 oder
  einer Fachhochschule übertragen hat.“
* **§ 40b Abs 1, 15. August 2018 bis 2023** (fünf Zwecke: Forschung samt Publikationen, Erwachsenenbildung, Studierende,
  Zwecke des § 4a Abs 2 Z 3 oder 5 EStG 1988, Grund- und Menschenrechte oder demokratische Grundprinzipien), mit dem
  Vergabeorgan nach Abs 2, der Übertragung nach Abs 3 und dem Sonderweg nach Abs 4.
* **§ 323 Abs 60 BAO:** „§ 40b in der Fassung des BGBl. I Nr. 62/2018 ist auf alle offenen Verfahren anzuwenden.“ „Ist zur
  Erfüllung der Voraussetzungen des § 40b eine Änderung der Rechtsgrundlage erforderlich, ist die geänderte Satzung
  entgegen § 43 für das offene Verfahren zu berücksichtigen, wenn die Änderung vor dem 30. Juni 2019 erfolgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die neuen Fassungen der §§ 39, 40 Abs 2 und 3, 40a Z 1 und 40b gelten seit 1. Jänner 2024 (§ 323 Abs 80 BAO, BGBl. I
Nr. 188/2023). Die 2018 geänderten §§ 40a und 40b gelten seit 15. August 2018; § 40b war außerdem auf alle offenen
Verfahren anzuwenden (§ 323 Abs 60 BAO). Die §§ 40a und 40b traten mit 1. Jänner 2016 in Kraft (§ 323 Abs 47 BAO).
§ 41 steht in `BAO.Satzung41`; die §§ 42 bis 47 gehören zum nächsten Paket.

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §34" --gericht Vwgh --text` (131 Treffer, die ersten zehn gelesen); `ris.py judikatur
"BAO §39" --gericht Vwgh --text` (58 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §4 Abs1" --gericht Vwgh
--text` (183 Treffer, die ersten zehn gelesen). Zu §§ 35 bis 38 und 40 bis 41a nicht gesondert gesucht; Entscheidungstexte, OGH und BFG nicht abgefragt.
* **VwGH Ra 2021/15/0061** (ECLI:AT:VWGH:2023:RA2021150061.L01): »Eine Kinderbetreuungseinrichtung, deren Angebot sich
  vorwiegend an die Kinder von Mitarbeitern in einem bestimmten Unternehmen richtet, fördert nicht die Allgemeinheit.«
  (`bao_allgemeinheit`).
* **VwGH Ra 2019/15/0039** (ECLI:AT:VWGH:2022:RA2019150039.L02): »Die begünstigten Zwecke müssen durch die
  Körperschaft selbst und unmittelbar gefördert werden.« (Rechtslage vor 2024; `bao_unmittelbar`).
* **VwGH Ra 2018/15/0071** (ECLI:AT:VWGH:2019:RA2018150071.L02): »Ein bloßes Überwiegen des begünstigten Zwecks reicht
  nicht aus« (`bao_ausschliesslich`).
* **VwGH Ra 2020/15/0044** (ECLI:AT:VWGH:2023:RA2020150044.L02): »Diese Sicherung kann nur durch eindeutige
  Satzungsbestimmungen erreicht werden.« Vermögensbindung; die Satzungslage ist Eingabe.
* Zu § 40b fand die Abfrage (Vwgh, Norm `BAO §40b`, 26. 12. 2026) keinen Rechtssatz; zu §§ 37 und 41 wurden nur die
  Trefferlisten durchgesehen.
* **VwGH Ra 2026/15/0065** (ECLI:AT:VWGH:2026:RA2026150065.L02): »Nach diesem sogenannten Grundsatz der
  Zeitbezogenheit der Abgaben ist also die im Zeitpunkt (Zeitraum) der Entstehung des Abgabenanspruches geltende
  Rechtslage heranzuziehen«. Nach diesem Grundsatz wählt `bao_gemRefTag` die Fassung.

## Befunde

* **Kooperation und Vermögensausstattung sind erst seit 2024 ausdrücklich geregelt (`bao_kooperation_stichtag`).**
* **Zuwendungen an andere sind vor August 2018 enger geschützt als heute: Dort müssen die Zwecke dieselben sein, eine bloße
  Überschneidung genügt nicht (`bao_zuwendung_grenztag`).**
* **Ein Stipendium ist nur geschützt, wenn die Mittel einem eigenen begünstigten Zweck dienen und ein richtig besetztes
  Organ entscheidet oder die Entscheidung übertragen ist (`bao_stipendium_beispiele`).**
* **Ein Drittel im Vergabeorgan heißt: drei Lehrbefugte unter neun genügen, zwei unter neun nicht
  (`bao_organ_beispiele`).**

**Annahmen:** Zeiten sind Tage; maßgeblich ist der Tag, für den die Begünstigung beurteilt wird (Lesart: § 323 Abs 80
nennt nur das Inkrafttreten). Beträge Cent, Anteile in Cent oder Stück. Satzung und tatsächliche Geschäftsführung,
Gemeinwohl und Hilfsbedürftigkeit sind Wertungen.

## Nicht modelliert

* Die Begünstigungsfolgen (§§ 43 bis 47) und die Spendenbegünstigung (§ 4a EStG 1988); die Anforderungen an die Satzung
  stehen in `BAO.Satzung41`.
* Ob eine nach § 323 Abs 60 nötige Satzungsänderung rechtzeitig vor dem 30. Juni 2019 kam, ist nur für § 40b gerechnet;
  die übrigen Folgen des § 43 nicht.
* Ob eine Vergütung unverhältnismäßig oder ein Nebenzweck völlig untergeordnet ist: Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 40b, 41a BAO (gemeinnützig, mildtätig, kirchlich; ausschließlich und unmittelbar; Zuwendungen, Stipendien) | `bao_kooperation_stichtag`, `bao_zuwendung_grenztag`, `bao_stipendium_beispiele`, `bao_allgemeinheit_beispiele`

namespace AustrianLawLean.BAO.Gemeinnuetzigkeit34

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung

/-- § 323 Abs 80: ab diesem Tag die Fassungen des BGBl. I Nr. 188/2023. -/
def bao_gemRefTag : Tag := tagNr 2024 1 1

/-! ## Grundsatz (§ 34) -/

/-- § 34 Abs 1 Satz 1: Rechtsgrundlage und tatsächliche Geschäftsführung dienen ausschließlich und unmittelbar den Zwecken.
    Das ist nur diese Grundvoraussetzung: `.ja` heißt nicht, dass die Begünstigung zusteht; dafür gelten die §§ 39 bis 41.
    @key p34/abs1/satz1 -/
def bao_grundvoraussetzung34 (rechtsgrundlage geschaeftsfuehrung : Wertung) : Wertung := Wertung.und rechtsgrundlage geschaeftsfuehrung

/-- § 34 Abs 1 Satz 2: Muss die Körperschaft ohne inländischen Sitz und ohne inländische Geschäftsleitung die Voraussetzungen
    nachweisen? Auf Verlangen der Behörde.
    @key p34/abs1/satz2 -/
def bao_nachweisPflicht (verlangt inlandSitz inlandLeitung : Bool) : Bool := verlangt && !inlandSitz && !inlandLeitung

/-- Wer im Sinn des § 34 erfasst ist. -/
inductive Traeger where
  /-- Körperschaft. -/
  | koerperschaft
  /-- Personenvereinigung. -/
  | personenvereinigung
  /-- Vermögensmasse. -/
  | vermoegensmasse
  /-- Betrieb gewerblicher Art einer Körperschaft öffentlichen Rechts. -/
  | betriebGewerblicherArt
  /-- Natürliche Person. -/
  | natuerlichePerson
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Die §§ 35 bis 47 gelten auch für Vereinigungen, Vermögensmassen und Betriebe gewerblicher Art; für eine
    natürliche Person sagt die Bestimmung nichts.
    @key p34/abs2 -/
def bao_erfasst34 : Traeger → Option Bool
  | .natuerlichePerson => none
  | _ => some true

/-- Vier Träger erfasst, eine natürliche Person nicht geregelt; der Nachweis nur ohne Sitz und Leitung im Inland. -/
theorem bao_traeger_beispiele :
    bao_erfasst34 .koerperschaft = some true ∧ bao_erfasst34 .personenvereinigung = some true ∧
    bao_erfasst34 .vermoegensmasse = some true ∧ bao_erfasst34 .betriebGewerblicherArt = some true ∧
    bao_erfasst34 .natuerlichePerson = none ∧ bao_nachweisPflicht true false false = true ∧
    bao_nachweisPflicht true true false = false ∧ bao_nachweisPflicht true false true = false ∧
    bao_nachweisPflicht false false false = false ∧ bao_grundvoraussetzung34 .ja .nein = .nein ∧ bao_grundvoraussetzung34 .ja .ja = .ja := by
  decide

/-! ## Gemeinnützig, mildtätig, kirchlich (§§ 35 bis 38) -/

/-- § 36 Abs 1: Allgemeinheit ist ein Personenkreis nicht, wenn er durch ein engeres Band fest abgeschlossen ist oder dauernd
    nur klein sein kann.
    @key p36/abs1 -/
def bao_allgemeinheit (engeresBandAbgeschlossen dauerndKlein : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht engeresBandAbgeschlossen) (Wertung.nicht dauerndKlein)

/-- § 35: Ist der Zweck gemeinnützig? Die Allgemeinheit wird gefördert, das heißt, die Tätigkeit nützt dem Gemeinwohl.
    `.ja` sagt nur, dass der Zweck gemeinnützig ist, nicht, dass die Körperschaft begünstigt ist (§§ 34, 39 bis 41).
    @key p35/abs1
    @key p35/abs2/satz1 -/
def bao_zweckGemeinnuetzig (nuetztGemeinwohl engeresBandAbgeschlossen dauerndKlein : Wertung) : Wertung :=
  Wertung.und nuetztGemeinwohl (bao_allgemeinheit engeresBandAbgeschlossen dauerndKlein)

/-- Geschlossener Familienkreis oder dauernd kleiner Kreis: keine Allgemeinheit. -/
theorem bao_allgemeinheit_beispiele :
    bao_zweckGemeinnuetzig .ja .nein .nein = .ja ∧ bao_zweckGemeinnuetzig .ja .ja .nein = .nein ∧
    bao_zweckGemeinnuetzig .ja .nein .ja = .nein ∧ bao_zweckGemeinnuetzig .nein .nein .nein = .nein ∧
    bao_zweckGemeinnuetzig .ja .offen .nein = .offen := by decide

/-- Die in § 35 Abs 2 Satz 2 beispielhaft genannten Gebiete und die übrigen. -/
inductive Zweckgebiet where
  /-- Kunst und Wissenschaft. -/
  | kunstWissenschaft
  /-- Gesundheitspflege. -/
  | gesundheit
  /-- Kinder-, Jugend- und Familienfürsorge. -/
  | kinderJugendFamilie
  /-- Fürsorge für alte, kranke oder gebrechliche Personen. -/
  | alteKranke
  /-- Körpersport. -/
  | sport
  /-- Volkswohnungswesen. -/
  | volkswohnung
  /-- Schulbildung, Erziehung, Volksbildung, Berufsausbildung. -/
  | bildung
  /-- Denkmalpflege. -/
  | denkmal
  /-- Natur-, Tier- und Höhlenschutz. -/
  | naturTier
  /-- Heimatkunde und Heimatpflege. -/
  | heimat
  /-- Bekämpfung von Elementarschäden. -/
  | elementarschaeden
  /-- Etwas nicht Genanntes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 35 Abs 2 Satz 2: Die genannten Gebiete sind Beispiele für Gemeinwohl; bei anderen entscheidet die Wertung.
    @key p35/abs2/satz2 -/
def bao_gemeinwohlGebiet (z : Zweckgebiet) (sonst : Wertung) : Wertung :=
  match z with
  | .anderes => sonst
  | _ => .ja

/-- Beispielhaft aufgezählte Gebiete ja; bei anderen entscheidet die Wertung („insbesondere“). -/
theorem bao_gebiet_beispiele :
    bao_gemeinwohlGebiet .sport .nein = .ja ∧ bao_gemeinwohlGebiet .heimat .offen = .ja ∧
    bao_gemeinwohlGebiet .anderes .offen = .offen ∧ bao_gemeinwohlGebiet .anderes .nein = .nein := by decide

/-! § 36 Abs 2 (Erträge einer Gebietskörperschaft).

@nicht-modelliert p36/abs2: Der Zufluss allein bedeutet noch keine unmittelbare Förderung; das ist eine Klarstellung ohne
eigene Rechtsfolge, ob gefördert wird, entscheiden die übrigen Umstände (Wertung in §§ 34, 40). -/

/-! § 37 (mildtätige Zwecke).

@nicht-modelliert p37/t1: reine Begriffsbestimmung; ob Zwecke darauf gerichtet sind, hilfsbedürftige Personen zu
unterstützen, ist eine Wertung ohne eigene Rechtsfolge. -/

/-- Die in § 38 Abs 2 beispielhaft genannten Tätigkeiten. -/
inductive Kirchentaetigkeit where
  /-- Gebäude, Gottesdienst, Seelsorge, Ausbildung, Unterricht, Beerdigung, Vermögensverwaltung, Besoldung, Versorgung. -/
  | genannt
  /-- Nicht Genanntes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 38: kirchlich ist, was eine gesetzlich anerkannte Kirche oder Religionsgesellschaft fördert; die genannten
    Tätigkeiten gehören insbesondere dazu.
    @key p38/abs1
    @key p38/abs2 -/
def bao_kirchlich (anerkannt : Bool) (t : Kirchentaetigkeit) (foerdert : Wertung) : Wertung :=
  if !anerkannt then .nein
  else match t with
    | .genannt => .ja
    | .anderes => foerdert

/-- Ohne Anerkennung nie; genannte Tätigkeit ja; sonst die Wertung. -/
theorem bao_kirchlich_beispiele :
    bao_kirchlich false .genannt .ja = .nein ∧ bao_kirchlich true .genannt .nein = .ja ∧
    bao_kirchlich true .anderes .offen = .offen := by decide

/-! ## Ausschließliche Förderung (§ 39) -/

/-- Die fünf Voraussetzungen des § 39 Abs 1 Z 1 bis 5. -/
structure Satzungslage where
  /-- Z 1: Keine anderen als begünstigte Zwecke, außer völlig untergeordneten Nebenzwecken. -/
  nurBeguenstigteZwecke : Wertung
  /-- Z 2 Satz 1: Kein Gewinnstreben. -/
  keinGewinnstreben : Wertung
  /-- Z 2 Satz 2: Keine Gewinnanteile oder mitgliedschaftlichen Zuwendungen. -/
  keineZuwendungenAnMitglieder : Wertung
  /-- Z 3: Höchster Rückerstattungsbetrag beim Ausscheiden oder bei Auflösung (Cent). -/
  rueckerstattung : Nat
  /-- Z 3: Eingezahlte Kapitalanteile und gemeiner Wert der Sacheinlagen (Cent). -/
  einlagen : Nat
  /-- Z 4: Niemand wird durch zweckfremde Ausgaben oder zu hohe Vergütungen begünstigt. -/
  keineBeguenstigungPerson : Wertung
  /-- Z 5: Vermögen bei Auflösung oder Zweckwegfall (Cent). -/
  vermoegenBeiAufloesung : Nat
  /-- Z 5: Davon für begünstigte Zwecke bestimmt (Cent). -/
  fuerBeguenstigteBestimmt : Nat
  deriving DecidableEq, Repr

/-- § 39 Abs 1 (die Fassung bis 2023 hat dieselben fünf Voraussetzungen): Z 1 bis 5 müssen alle zutreffen.
    @key p39/abs1/satz1
    @key p39/abs1/z1
    @key p39/abs1/s1
    @key p39/abs1/z2/satz1
    @key p39/abs1/z2/satz2
    @key p39/abs1/z3
    @key p39/abs1/z4
    @key p39/abs1/z5 -/
def bao_ausschliesslich (s : Satzungslage) : Wertung :=
  if s.einlagen < s.rueckerstattung then .nein
  else if s.fuerBeguenstigteBestimmt < s.vermoegenBeiAufloesung - s.einlagen then .nein
  else Wertung.und s.nurBeguenstigteZwecke (Wertung.und s.keinGewinnstreben
    (Wertung.und s.keineZuwendungenAnMitglieder s.keineBeguenstigungPerson))

/-- Musterverein: Einlagen 100 000 Cent, Rückerstattung genau die Einlagen, Überschuss 50 000 Cent ganz begünstigt. -/
def musterSatzung : Satzungslage := ⟨.ja, .ja, .ja, 100000, 100000, .ja, 150000, 50000⟩

/-- Jeder Punkt kippt das Ergebnis; an den Grenzen der Beträge je ein Cent. -/
theorem bao_ausschliesslich_beispiele :
    bao_ausschliesslich musterSatzung = .ja ∧
    bao_ausschliesslich { musterSatzung with rueckerstattung := 100001 } = .nein ∧
    bao_ausschliesslich { musterSatzung with fuerBeguenstigteBestimmt := 49999 } = .nein ∧
    bao_ausschliesslich { musterSatzung with nurBeguenstigteZwecke := .nein } = .nein ∧
    bao_ausschliesslich { musterSatzung with keinGewinnstreben := .nein } = .nein ∧
    bao_ausschliesslich { musterSatzung with keineZuwendungenAnMitglieder := .nein } = .nein ∧
    bao_ausschliesslich { musterSatzung with keineBeguenstigungPerson := .offen } = .offen := by decide

/-- § 39 Abs 2 (seit 2024): Verletzt eine Vermögensausstattung an eine begünstigte Stiftung oder einen Verein die
    Voraussetzungen der Z 1 und 5? Nein, außer die Empfängerin verletzt Abs 1 und ihre Auflösung hängt mit der Übertragung
    zusammen. `none`: vor 2024 nicht geregelt oder die Voraussetzungen des Satzes 1 fehlen.
    @key p39/abs2/satz1
    @key p39/abs2/satz2 -/
def bao_ausstattungUnschaedlich (tag : Tag) (satzungsgemaess empfaengerinBeguenstigt empfaengerinVerletztSpaeter
    aufloesungHaengtZusammen : Bool) : Option Bool :=
  if tag < bao_gemRefTag || !satzungsgemaess || !empfaengerinBeguenstigt then none
  else some (!(empfaengerinVerletztSpaeter && aufloesungHaengtZusammen))

/-- Ab 2024 unschädlich, außer beides trifft zu; davor nicht geregelt. -/
theorem bao_ausstattung_beispiele :
    bao_ausstattungUnschaedlich (tagNr 2024 1 1) true true false false = some true ∧
    bao_ausstattungUnschaedlich (tagNr 2023 12 31) true true false false = none ∧
    bao_ausstattungUnschaedlich (tagNr 2025 1 1) true true true false = some true ∧
    bao_ausstattungUnschaedlich (tagNr 2025 1 1) true true false true = some true ∧
    bao_ausstattungUnschaedlich (tagNr 2025 1 1) true true true true = some false ∧
    bao_ausstattungUnschaedlich (tagNr 2025 1 1) false true false false = none ∧
    bao_ausstattungUnschaedlich (tagNr 2025 1 1) true false false false = none := by decide

/-- § 39 Abs 3 (seit 2024): Zusammenfassung oder Leitung auch von nicht begünstigten Körperschaften schadet nicht, wenn diese
    keine Mittel erhalten, die Leistungen entgeltlich ohne Gewinnabsicht erbracht werden und im Wesentlichen die begünstigten
    Zwecke unmittelbar gefördert werden.
    @key p39/abs3/satz1
    @key p39/abs3/satz2
    @key p39/abs3/satz3 -/
def bao_leitungUnschaedlich (tag : Tag) (ohneMittelAnNichtBeguenstigte entgeltlichOhneGewinn : Bool)
    (imWesentlichenUnmittelbar : Wertung) : Option Wertung :=
  if tag < bao_gemRefTag then none
  else some (if ohneMittelAnNichtBeguenstigte && entgeltlichOhneGewinn then imWesentlichenUnmittelbar else .nein)

/-- Beide Bedingungen und die Wertung „im Wesentlichen“. -/
theorem bao_leitung_beispiele :
    bao_leitungUnschaedlich (tagNr 2024 1 1) true true .ja = some .ja ∧
    bao_leitungUnschaedlich (tagNr 2024 1 1) false true .ja = some .nein ∧
    bao_leitungUnschaedlich (tagNr 2024 1 1) true false .ja = some .nein ∧
    bao_leitungUnschaedlich (tagNr 2024 1 1) true true .offen = some .offen ∧
    bao_leitungUnschaedlich (tagNr 2023 12 31) true true .ja = none := by decide

/-! ## Unmittelbare Förderung (§ 40) -/

/-- § 40 Abs 1: selbst, oder durch einen Dritten, dessen Wirken wie eigenes anzusehen ist.
    @key p40/abs1/satz1
    @key p40/abs1/satz2 -/
def bao_unmittelbar (selbst : Bool) (dritterWieEigenesWirken : Wertung) : Wertung :=
  if selbst then .ja else dritterWieEigenesWirken

/-- § 40 Abs 2: Wer sich auf Zusammenfassung oder Leitung beschränkt, dient begünstigten Zwecken, wenn alle geführten
    Körperschaften es tun (bis 2023: die Unterverbände). Der Text nennt nur diesen hinreichenden Weg: `none` heißt ‚nicht
    nach diesem Satz‘, nicht ‚dient keinem begünstigten Zweck‘.
    @key p40/abs2 -/
def bao_dachverband (nurLeitung alleBeguenstigt : Bool) : Option Bool :=
  if nurLeitung && alleBeguenstigt then some true else none

/-- § 40 Abs 3 (seit 2024): Kooperation. Erfüllen alle Partner die Voraussetzungen, unmittelbar; sonst nur, wenn Zweck und
    Beitrag unmittelbar fördern und keine Mittel an nicht begünstigte Körperschaften abfließen. `none`: vor 2024.
    @key p40/abs3/satz1
    @key p40/abs3/satz2
    @key p40/abs3/z1
    @key p40/abs3/z2 -/
def bao_kooperation (tag : Tag) (satzungsgemaess alleBeguenstigt zweckUndBeitragUnmittelbar mittelabfluss : Bool) :
    Option Bool :=
  if tag < bao_gemRefTag || !satzungsgemaess then none
  else some (alleBeguenstigt || (zweckUndBeitragUnmittelbar && !mittelabfluss))

/-- Vor 2024 sagt § 40 zur Kooperation nichts; ab 2024 die beiden Wege. -/
theorem bao_kooperation_stichtag :
    bao_kooperation (tagNr 2023 12 31) true true true false = none ∧
    bao_kooperation (tagNr 2024 1 1) true true false true = some true ∧
    bao_kooperation (tagNr 2024 1 1) true false true false = some true ∧
    bao_kooperation (tagNr 2024 1 1) true false true true = some false ∧
    bao_kooperation (tagNr 2024 1 1) true false false false = some false ∧
    bao_kooperation (tagNr 2024 1 1) false true true false = none := by decide

/-- Eigenes Wirken, Dritter und Dachverband. -/
theorem bao_unmittelbar_beispiele :
    bao_unmittelbar true .nein = .ja ∧ bao_unmittelbar false .ja = .ja ∧ bao_unmittelbar false .offen = .offen ∧
    bao_dachverband true true = some true ∧ bao_dachverband true false = none ∧ bao_dachverband false true = none := by
  decide

/-! ## Zuwendungen, Leistungen und Stipendien (§§ 40a, 40b) -/

/-- § 323 Abs 60: ab diesem Tag die 2018 geänderten §§ 40a und 40b (BGBl. I Nr. 62/2018). -/
def bao_reform2018 : Tag := tagNr 2018 8 15

/-- Was die §§ 40a und 40b über eine Körperschaft sagen. Keiner dieser Ausgänge heißt, dass die Begünstigung verloren geht:
    Das entscheiden die §§ 34 bis 47 insgesamt. -/
inductive Schutz where
  /-- Die Begünstigung geht durch dieses Vorgehen nicht verloren. -/
  | unschaedlich
  /-- Nach diesen Bestimmungen nicht geschützt. -/
  | nichtNachDieserBestimmung
  /-- Offen: eine Wertung ist nicht entschieden oder die Fassung hängt am Verfahren. -/
  | offen
  /-- Die Angaben können nicht zutreffen. -/
  | unmoeglicheAngaben
  deriving DecidableEq, Repr

/-- Wie die Zwecke der beiden Körperschaften zueinander stehen. -/
inductive Zweckverhaeltnis where
  /-- Dieselben Zwecke. -/
  | dieselben
  /-- Mindestens ein Zweck deckt sich (Zwecküberschneidung), aber nicht dieselben. -/
  | ueberschneidung
  /-- Keine Deckung. -/
  | keine
  deriving DecidableEq, Repr

/-- Welche Einrichtung Mittel erhält. -/
inductive Einrichtung where
  /-- Keine Mittel oder eine andere Einrichtung. -/
  | keine
  /-- Begünstigte Einrichtung im Sinn des § 4a (Abs 3 und 6, bis 2023 Abs 3 bis 6) oder des § 4b EStG 1988. -/
  | p4aOder4b
  /-- Einrichtung im Sinn des § 4c EStG 1988 (erst seit dem 15. August 2018 genannt). -/
  | p4c
  deriving DecidableEq, Repr

/-- Zuwendung oder Leistung an andere. -/
structure Zuwendungsfall where
  /-- Z 1: Mittel werden zugewendet, und an wen. -/
  mittel : Einrichtung
  /-- Z 2: Lieferungen oder sonstige Leistungen an Körperschaften, entgeltlich, aber ohne Gewinnerzielungsabsicht. -/
  leistungOhneGewinn : Bool
  /-- Z 2 (seit 15. August 2018): Die empfangende Körperschaft ist nach den §§ 34 bis 47 begünstigt. -/
  empfaengerBeguenstigt : Bool
  /-- Verhältnis der Zwecke. -/
  zwecke : Zweckverhaeltnis
  /-- Z 2 (seit 15. August 2018): Anteil dieser Leistungen an der gesamten Tätigkeit. -/
  leistungsanteil : Nat
  /-- Die gesamte Tätigkeit in derselben Einheit. -/
  gesamttaetigkeit : Nat
  /-- Die beiden Körperschaften sind territorial verschieden ausgerichtet. -/
  territorialAbweichend : Bool
  deriving DecidableEq, Repr

/-- § 40a: Die Begünstigung geht nicht verloren durch Zuwendungen an begünstigte Einrichtungen (Z 1) oder entgeltliche
    Leistungen ohne Gewinnabsicht an Körperschaften (Z 2). Bis 14. August 2018 nur bei denselben Zwecken; seither genügt die
    Zwecküberschneidung, die Leistungen dürfen aber nicht überwiegen und gehen nur an begünstigte Körperschaften. Vor 2016
    gab es die Bestimmung nicht (`none`). Die Fassung wählt der Tag (Lesart: Zeitbezogenheit, § 323 nennt für § 40a
    keine Übergangsregel).
    @key p40a/t1/satz1
    @key p40a/z1
    @key p40a/z2
    @key p40a/s1/satz1
    @key p40a/s1/satz2 -/
def bao_zuwendungUnschaedlich (tag : Tag) (f : Zuwendungsfall) : Option Schutz :=
  if tag < tagNr 2016 1 1 then none
  else if f.gesamttaetigkeit < f.leistungsanteil then some .unmoeglicheAngaben
  else
    let geschuetzt : Bool :=
      if tag < bao_reform2018 then
        decide (f.zwecke = .dieselben) && (decide (f.mittel = .p4aOder4b) || f.leistungOhneGewinn)
      else
        decide (f.zwecke ≠ .keine) &&
          (decide (f.mittel ≠ .keine) ||
            (f.leistungOhneGewinn && f.empfaengerBeguenstigt && decide (2 * f.leistungsanteil ≤ f.gesamttaetigkeit)))
    some (if geschuetzt then .unschaedlich else .nichtNachDieserBestimmung)

/-- Musterfall: Leistungen an eine begünstigte Körperschaft mit denselben Zwecken, die Hälfte der Tätigkeit. -/
def musterZuwendung : Zuwendungsfall := ⟨.keine, true, true, .dieselben, 50, 100, false⟩

/-- Die Fassung bis 14. August 2018 verlangt dieselben Zwecke, kennt aber keine Obergrenze und keine Begünstigung des
    Empfängers; § 4c zählt erst seit dem 15. August 2018. -/
theorem bao_zuwendung_grenztag :
    bao_zuwendungUnschaedlich (tagNr 2018 8 14) { musterZuwendung with zwecke := .ueberschneidung } =
      some .nichtNachDieserBestimmung ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 15) { musterZuwendung with zwecke := .ueberschneidung } = some .unschaedlich ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 14) { musterZuwendung with leistungsanteil := 100, empfaengerBeguenstigt := false } =
      some .unschaedlich ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 15) { musterZuwendung with leistungsanteil := 51 } =
      some .nichtNachDieserBestimmung ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 15) { musterZuwendung with empfaengerBeguenstigt := false } =
      some .nichtNachDieserBestimmung ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 14) { musterZuwendung with leistungOhneGewinn := false, mittel := .p4c } =
      some .nichtNachDieserBestimmung ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 15) { musterZuwendung with leistungOhneGewinn := false, mittel := .p4c } =
      some .unschaedlich ∧
    bao_zuwendungUnschaedlich (tagNr 2018 8 14) { musterZuwendung with leistungOhneGewinn := false, mittel := .p4aOder4b } =
      some .unschaedlich := by decide

/-- Stichtag 2016, Grenze der Hälfte, fehlende Zwecke, unmögliche Angaben. -/
theorem bao_zuwendung_beispiele :
    bao_zuwendungUnschaedlich (tagNr 2015 12 31) musterZuwendung = none ∧
    bao_zuwendungUnschaedlich (tagNr 2016 1 1) musterZuwendung = some .unschaedlich ∧
    bao_zuwendungUnschaedlich (tagNr 2025 1 1) musterZuwendung = some .unschaedlich ∧
    bao_zuwendungUnschaedlich (tagNr 2025 1 1) { musterZuwendung with zwecke := .keine } =
      some .nichtNachDieserBestimmung ∧
    bao_zuwendungUnschaedlich (tagNr 2025 1 1) { musterZuwendung with leistungOhneGewinn := false } =
      some .nichtNachDieserBestimmung ∧
    bao_zuwendungUnschaedlich (tagNr 2025 1 1) { musterZuwendung with leistungsanteil := 101 } =
      some .unmoeglicheAngaben := by decide

/-- Die territoriale Ausrichtung ändert nichts. -/
theorem bao_territorial_unerheblich (t : Tag) (f : Zuwendungsfall) :
    bao_zuwendungUnschaedlich t { f with territorialAbweichend := true } =
      bao_zuwendungUnschaedlich t { f with territorialAbweichend := false } := rfl

/-- § 40b Abs 2: Mindestens ein Drittel des Vergabeorgans hat eine Lehrbefugnis oder Akademie-Mitgliedschaft. `none`:
    ein leeres Organ oder mehr Qualifizierte als Mitglieder.
    @key p40b/abs2/satz1
    @key p40b/abs2/satz2 -/
def bao_vergabeorganRichtig (mitglieder qualifiziert : Nat) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < qualifiziert then none else some (decide (mitglieder ≤ 3 * qualifiziert))

/-- Drei von neun genügen, zwei nicht; unmögliche Angaben geben nichts. -/
theorem bao_organ_beispiele :
    bao_vergabeorganRichtig 9 3 = some true ∧ bao_vergabeorganRichtig 9 2 = some false ∧
    bao_vergabeorganRichtig 10 3 = some false ∧ bao_vergabeorganRichtig 10 4 = some true ∧
    bao_vergabeorganRichtig 9 9 = some true ∧ bao_vergabeorganRichtig 0 0 = none ∧ bao_vergabeorganRichtig 9 10 = none := by
  decide

/-- Wofür das Stipendium oder der Preis vergeben wird. -/
inductive Foerderzweck where
  /-- Forschung samt Publikationen oder Lehraufgaben der Erwachsenenbildung. -/
  | forschungLehrePublikation
  /-- Stipendium an Studierende an der betreffenden Einrichtung. -/
  | stipendiumAnStudierende
  /-- Zweck im Sinn des § 4a Abs 2 Z 3 oder 5 EStG 1988 (erst seit dem 15. August 2018 genannt). -/
  | zweckP4a
  /-- Grund- und Menschenrechte oder demokratische Grundprinzipien (erst seit dem 15. August 2018 genannt). -/
  | grundrechte
  /-- Anderes. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Lage eines Stipendiums oder Preises. -/
structure Stipendienfall where
  /-- Abs 1: Betätigung für gemeinnützige Zwecke (mildtätige oder kirchliche genügen nicht). -/
  gemeinnuetzigeBetaetigung : Wertung
  /-- Abs 1 (seit 15. August 2018): Die Mittel dienen der Verwirklichung eines eigenen begünstigten Zwecks. -/
  eigenerZweck : Wertung
  /-- Wofür vergeben wird. -/
  zweck : Foerderzweck
  /-- Die Entscheidung ist einer Einrichtung (§ 4a, Fachhochschule) übertragen. -/
  uebertragenAnEinrichtung : Bool
  /-- Abs 3: Die Empfänger sind Studierende oder Wissenschaftler an dieser Einrichtung. -/
  studierendeOderWissenschaftler : Bool
  /-- Abs 2: Mitglieder des eigenen Vergabeorgans. -/
  mitglieder : Nat
  /-- Abs 2: davon mit Lehrbefugnis oder Akademie-Mitgliedschaft. -/
  qualifiziert : Nat
  /-- Abs 4: Stiftung oder Fonds nach dem BStFG 2015 oder Landesrecht. -/
  stiftungOderFonds : Bool
  /-- Abs 4: vorher schriftliche, objektive und transparente Kriterien. -/
  kriterienVorher : Bool
  /-- Abs 4: schriftliche Begründung der Entscheidung. -/
  begruendungSchriftlich : Bool
  /-- Abs 4: Kriterien, Entscheidung und Begründung im Internet veröffentlicht. -/
  veroeffentlicht : Bool
  /-- § 323 Abs 60: War am 15. August 2018 das Verfahren für diesen Zeitraum offen? `none`: unbekannt. -/
  verfahrenOffen2018 : Option Bool
  /-- § 323 Abs 60: War für die neue Fassung eine Änderung der Rechtsgrundlage nötig? -/
  satzungsaenderungNoetig : Bool
  /-- § 323 Abs 60: Tag dieser Änderung. -/
  satzungsaenderung : Option Tag
  deriving DecidableEq, Repr

/-- Zwei Ergebnisse zusammen: gleich bleibt gleich, sonst offen. -/
def bao_beide (a b : Schutz) : Schutz := if a = b then a else .offen

/-- Abs 1 aus Tatsachen und Wertungen: `eigener` fehlt in der ersten Fassung. -/
private def schutzAus (tatsachen : Bool) (w : Wertung) : Schutz :=
  if !tatsachen then .nichtNachDieserBestimmung
  else match w with
    | .ja => .unschaedlich
    | .nein => .nichtNachDieserBestimmung
    | .offen => .offen

/-- § 40b vom 1. Jänner 2016 bis 14. August 2018: nur die genannten Zwecke, und nur soweit die Entscheidung übertragen ist. -/
def bao_stipendium2016 (f : Stipendienfall) : Schutz :=
  schutzAus ((decide (f.zweck = .forschungLehrePublikation) || decide (f.zweck = .stipendiumAnStudierende)) &&
    f.uebertragenAnEinrichtung) f.gemeinnuetzigeBetaetigung

/-- § 40b Abs 2 bis 4: Ist die Entscheidung zulässig getroffen? Ein richtig besetztes Organ, die Übertragung nach Abs 3 oder
    bei Stiftungen und Fonds der Sonderweg nach Abs 4 (nur Grundrechte und Demokratie).
    @key p40b/abs3
    @key p40b/abs4/satz1
    @key p40b/abs4/satz2
    @key p40b/abs4/satz3 -/
def bao_vergabeZulaessig (f : Stipendienfall) : Bool :=
  decide (bao_vergabeorganRichtig f.mitglieder f.qualifiziert = some true)
  || (f.uebertragenAnEinrichtung && f.studierendeOderWissenschaftler)
  || (f.stiftungOderFonds && decide (f.zweck = .grundrechte) && f.kriterienVorher && f.begruendungSchriftlich &&
      f.veroeffentlicht)

/-- § 40b ab 15. August 2018; bis 2023 nur die fünf genannten Zwecke (`liste`). Gemeinnützige Betätigung, eigener Zweck und
    zulässige Entscheidung sind je nötig. -/
def bao_stipendium2018 (liste : Bool) (f : Stipendienfall) : Schutz :=
  if f.mitglieder ≠ 0 ∧ f.mitglieder < f.qualifiziert then .unmoeglicheAngaben
  else schutzAus ((!liste || decide (f.zweck ≠ .sonstiger)) && bao_vergabeZulaessig f)
    (Wertung.und f.gemeinnuetzigeBetaetigung f.eigenerZweck)

/-- § 40b: Schadet das Stipendium oder der Preis der Begünstigung nicht? Vor 2016 gab es die Bestimmung nicht (`none`). Von
    2016 bis 14. August 2018 gilt die erste Fassung, außer das Verfahren war damals offen (§ 323 Abs 60); ist eine nötige
    Satzungsänderung nicht vor dem 30. Juni 2019 erfolgt, bleibt die erste Fassung neben der neuen maßgeblich (Lesart),
    und das Ergebnis ist nur fest, wenn beide übereinstimmen.
    @key p40b/abs1 -/
def bao_stipendium40b (tag : Tag) (f : Stipendienfall) : Option Schutz :=
  if tag < tagNr 2016 1 1 then none
  else if bao_gemRefTag ≤ tag then some (bao_stipendium2018 false f)
  else if bao_reform2018 ≤ tag then some (bao_stipendium2018 true f)
  else
    let alt := bao_stipendium2016 f
    let neu := bao_stipendium2018 true f
    let rueck :=
      if f.satzungsaenderungNoetig && !(f.satzungsaenderung.any (fun t => decide (t < tagNr 2019 6 30))) then
        bao_beide alt neu
      else neu
    some (match f.verfahrenOffen2018 with
      | some true => rueck
      | some false => alt
      | none => bao_beide alt rueck)

/-- Musterfall: gemeinnützig, eigener Zweck, Forschung, eigenes Organ mit drei Qualifizierten von neun. -/
def musterStipendium : Stipendienfall :=
  ⟨.ja, .ja, .forschungLehrePublikation, false, false, 9, 3, false, false, false, false, some false, false, none⟩

/-- Ab 2024 jeder Zweck, aber nur mit gemeinnütziger Betätigung, eigenem Zweck und zulässiger Entscheidung. -/
theorem bao_stipendium_beispiele :
    bao_stipendium40b (tagNr 2015 12 31) musterStipendium = none ∧
    bao_stipendium40b (tagNr 2024 1 1) musterStipendium = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with zweck := .sonstiger } = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2023 12 31) { musterStipendium with zweck := .sonstiger } =
      some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with eigenerZweck := .nein } = some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with gemeinnuetzigeBetaetigung := .nein } =
      some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with gemeinnuetzigeBetaetigung := .offen } = some .offen ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with qualifiziert := 2 } = some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with qualifiziert := 10 } = some .unmoeglicheAngaben ∧
    bao_stipendium40b (tagNr 2024 1 1)
      { musterStipendium with mitglieder := 0, qualifiziert := 0 } = some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with qualifiziert := 9 } = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2024 1 1) { musterStipendium with mitglieder := 1, qualifiziert := 2 } =
      some .unmoeglicheAngaben := by decide

/-- Übertragung und Sonderweg für Stiftungen. -/
theorem bao_vergabe_beispiele :
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, uebertragenAnEinrichtung := true, studierendeOderWissenschaftler := true } = true ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, uebertragenAnEinrichtung := true } = false ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, zweck := .grundrechte, stiftungOderFonds := true, kriterienVorher := true, begruendungSchriftlich := true, veroeffentlicht := true } = true ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, zweck := .forschungLehrePublikation, stiftungOderFonds := true, kriterienVorher := true, begruendungSchriftlich := true, veroeffentlicht := true } = false ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, zweck := .grundrechte, stiftungOderFonds := true, kriterienVorher := true, begruendungSchriftlich := true, veroeffentlicht := false } = false ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, zweck := .grundrechte, stiftungOderFonds := true, kriterienVorher := true, begruendungSchriftlich := false, veroeffentlicht := true } = false ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, zweck := .grundrechte, stiftungOderFonds := true, kriterienVorher := false, begruendungSchriftlich := true, veroeffentlicht := true } = false ∧
    bao_vergabeZulaessig { musterStipendium with qualifiziert := 0, zweck := .grundrechte, stiftungOderFonds := false, kriterienVorher := true, begruendungSchriftlich := true, veroeffentlicht := true } = false := by decide

/-- Vor dem 15. August 2018 zählt nur die Übertragung; offene Verfahren bekommen die neue Fassung. -/
theorem bao_stipendium_uebergang :
    bao_stipendium40b (tagNr 2016 1 1) musterStipendium = some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2018 8 14) musterStipendium = some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2018 8 15) musterStipendium = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2018 8 14) { musterStipendium with uebertragenAnEinrichtung := true } = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2018 8 14) { musterStipendium with uebertragenAnEinrichtung := true, zweck := .grundrechte } =
      some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with verfahrenOffen2018 := some true } = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with verfahrenOffen2018 := none } = some .offen ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with verfahrenOffen2018 := some true, satzungsaenderungNoetig := true, satzungsaenderung := some (tagNr 2019 6 29) } = some .unschaedlich ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with verfahrenOffen2018 := some true, satzungsaenderungNoetig := true, satzungsaenderung := some (tagNr 2019 6 30) } = some .offen ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with verfahrenOffen2018 := some true, satzungsaenderungNoetig := true } = some .offen ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with uebertragenAnEinrichtung := true, zweck := .zweckP4a } =
      some .nichtNachDieserBestimmung ∧
    bao_stipendium40b (tagNr 2017 1 1) { musterStipendium with verfahrenOffen2018 := some true, zweck := .sonstiger } =
      some .nichtNachDieserBestimmung := by decide

/-! ## Landes- und Gemeindeabgaben (§ 41a) -/

/-- § 41a: Die Anzeige nach § 41 Abs 3 ist bei Landes- und Gemeindeabgaben an die Behörde zu richten, die die betroffene
    Abgabe erhebt; für Bundesabgaben sagt § 41a nichts.
    @key p41a/t1 -/
def bao_anzeigeAdressat (landOderGemeinde : Bool) (erhebendeBehoerde : Nat) : Option Nat :=
  if landOderGemeinde then some erhebendeBehoerde else none

/-- Nur für Landes- und Gemeindeabgaben. -/
theorem bao_adressat_beispiele : bao_anzeigeAdressat true 4 = some 4 ∧ bao_anzeigeAdressat false 4 = none := by decide

end AustrianLawLean.BAO.Gemeinnuetzigkeit34
