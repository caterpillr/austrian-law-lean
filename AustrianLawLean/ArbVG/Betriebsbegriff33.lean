import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.Belegschaft37

/-!
# Was ist ein Betrieb und wer zählt als Arbeitnehmer in der Betriebsverfassung (§§ 33 bis 36 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 33 (`NOR40047754`), § 34 (`NOR12097002`), § 35 (`NOR12097003`), § 36 (`NOR12097004`).

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 33 ArbVG:** „Die Bestimmungen des II. Teiles gelten für Betriebe aller Art.“ (Abs 1) Abs 2: „Unter die Bestimmungen des II. Teiles fallen nicht“ 1. „die Betriebe der Land- und Forstwirtschaft, sofern sie nicht Betriebe des Bundes, der Länder, der Gemeindeverbände oder der Gemeinden sind;“ 2. „die Behörden, Ämter und sonstigen Verwaltungsstellen des Bundes, der Länder, Gemeindeverbände und Gemeinden;“ 4. „die öffentlichen Unterrichts- und Erziehungsanstalten, sofern für sie die Bestimmungen des Bundes-Personalvertretungsgesetzes, BGBl. Nr. 133/1967, gelten;“ 5. „die privaten Haushalte.“
* **§ 34 ArbVG:**
  * § 34 Abs 1: „Als Betrieb gilt jede Arbeitsstätte, die eine organisatorische Einheit bildet, innerhalb der eine physische oder juristische Person oder eine Personengemeinschaft mit technischen oder immateriellen Mitteln die Erzielung bestimmter Arbeitsergebnisse fortgesetzt verfolgt, ohne Rücksicht darauf, ob Erwerbsabsicht besteht oder nicht.“
  * § 34 Abs 2 Satz 1: „Das Gericht hat auf Grund einer Klage festzustellen, ob ein Betrieb im Sinne des Abs. 1 vorliegt.“
  * § 34 Abs 2 Satz 2: „Das Urteil des Gerichtes hat so lange bindende Wirkung, als sich nicht die Voraussetzungen, die für das Urteil maßgebend waren, wesentlich geändert haben und dies in einem neuerlichen Verfahren festgestellt wird.“
  * § 34 Abs 3 Satz 1: „Zur Klage im Sinne des Abs. 2 sind bei Vorliegen eines rechtlichen Interesses der Betriebsinhaber, der Betriebsrat, mindestens so viele wahlberechtigte Arbeitnehmer als Betriebsratsmitglieder zu wählen wären, sowie die zuständige freiwillige Berufsvereinigung und die gesetzliche Interessenvertretung der Arbeitnehmer berechtigt.“
  * § 34 Abs 3 Satz 2: „Jeder im Betrieb bestehende Wahlvorstand ist im Verfahren parteifähig.“
* **§ 35 ArbVG:**
  * § 35 Abs 1: „Das Gericht hat auf Grund einer Klage eine Arbeitsstätte, in der dauernd mehr als 50 Arbeitnehmer beschäftigt sind und die nicht alle Merkmale eines Betriebes gemäß § 34 Abs. 1 aufweist, einem selbständigen Betrieb gleichzustellen, wenn sie räumlich vom Hauptbetrieb weit entfernt ist und hinsichtlich Aufgabenbereich und Organisation eine Eigenständigkeit besitzt, die der eines Betriebes nahekommt.“
  * § 35 Abs 2: „Das Gericht hat die Gleichstellung auf Grund einer Klage für beendet zu erklären, wenn die Voraussetzungen des Abs. 1 nicht mehr gegeben sind.“
  * § 35 Abs 3: „Zur Klage gemäß Abs. 1 und 2 sind der Betriebsrat, mindestens soviele Arbeitnehmer, als Betriebsratsmitglieder zu wählen wären, die zuständige freiwillige Berufsvereinigung und die gesetzliche Interessenvertretung der Arbeitnehmer berechtigt; zur Klage gemäß Abs. 2 ist auch der Betriebsinhaber berechtigt.“
* **§ 36 ArbVG:** „Arbeitnehmer im Sinne des II. Teiles sind alle im Rahmen eines Betriebes beschäftigten Personen einschließlich der Lehrlinge und der Heimarbeiter ohne Unterschied des Alters.“ (Abs 1) Abs 2 Z 3: „leitende Angestellte, denen maßgebender Einfluß auf die Führung des Betriebes zusteht;“ Z 4: „Personen, die vorwiegend zur ihrer Erziehung, Behandlung, Heilung oder Wiedereingliederung beschäftigt werden, sofern sie nicht auf Grund eines Arbeitsvertrages beschäftigt sind;“

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte), erste 10 Treffer je Paragraph; VwGH und VfGH nicht abgefragt. Entscheidungen des Bundeseinigungsamts nicht abgefragt. § 34: 38 Treffer, § 35: 3; § 36 eigene Abfrage, 22 Treffer, 10 gelesen; § 33: 16 Treffer, gelesen nur die vier folgenden.
* **OGH RS0110827** (ECLI:AT:OGH0002:1998:RS0110827): »Unterrichtsanstalten und Erziehungsanstalten der Länder und Gemeinden fallen nicht mehr in den Geltungsbereich des ArbVG, wenn das Land entsprechende Personalvertretungsvorschriften erlassen hat.«
* **OGH RS0051030** (ECLI:AT:OGH0002:1995:RS0051030): »Ein als Privatschule mit Öffentlichkeitsrecht von einer Gebietskörperschaft geführtes Konservatorium ist eine öffentliche Unterrichtsanstalt und Erziehungsanstalt im Sinne dieser Gesetzesstelle; ist ein Landes - PVG darauf anzuwenden, gilt die Ausnahmsbestimmung des § 33 Abs 2 Z 4 ArbVG.«
* **OGH RS0125258** (ECLI:AT:OGH0002:2009:RS0125258): »Nimmt der Landesgesetzgeber seine Kompetenz zur Regelung des Personalvertretungsrechts für an ausgegliederte Betriebe zugewiesene Gemeindebedienstete in Anspruch, ist bei verfassungskonformer Auslegung des § 33 ArbVG hinsichtlich dieser Beschäftigter für die Fortwirkung der Betriebsverfassung des ArbVG kein Raum.« Betrifft zugewiesene Personen, nicht den Betrieb; nicht modelliert.
* **OGH RS0051009** (ECLI:AT:OGH0002:1994:RS0051009): »Bei den Verwaltungsstellen ist an solche Stellen gedacht, die im Rahmen der höchsten Verwaltung der betreffenden Gebietskörperschaft tätig sind, nicht aber an die Wirtschaftsbetriebe dieser Körperschaften, die auch von Privaten geführt werden könnten.« Wirtschaftsbetriebe sind keine Verwaltungsstellen.
* **OGH RS0051119** (ECLI:AT:OGH0002:1983:RS0051119): »Die Wesenselemente des Betriebs sind der Betriebsinhaber, die Betriebsmittel, die Beschäftigten, der Betriebszweck, die einheitliche Betriebsorganisation und der Dauercharakter.« Wesenselemente; Dauercharakter ist „fortgesetzt“.
* **OGH RS0051107** (ECLI:AT:OGH0002:1981:RS0051107): »In der "Organisatorischen Einheit" muss die Einheit des Betriebsinhabers, des Betriebszweckes und der Organisation zum Ausdruck kommen (VwGH 21.10.1969, 492/69, VwSlgNF 7664/A = Arb 8674). Dieser Einheit muss also ein gewisses Mindestmaß an Selbständigkeit, insbesondere in technischer Hinsicht, eingeräumt sein« Organisatorische Einheit braucht ein Mindestmaß an Selbständigkeit (Wertung).
* **OGH RS0051151** (ECLI:AT:OGH0002:1986:RS0051151): »Die für den Betriebsbegriff zu verlangende organisatorisch - technische Einheit wird nicht entscheidend beeinträchtigt, wenn bestimmte administrative, kaufmännische oder wirtschaftliche Agenden für eine Reihe von Betriebsstellen in einer Zentrale gemeinsam geführt werden« Zentral geführte Verwaltung nimmt den Betriebscharakter nicht.
* **OGH RS0051091** (ECLI:AT:OGH0002:1994:RS0051091): »Mehrere Arbeitsstätten zusammen können dann als Betrieb angesehen werden, wenn der Betriebsinhaber in diesen Arbeitsstätten einen einheitlichen Zweck verfolgt.« Mehrere Arbeitsstätten können ein Betrieb sein.
* **OGH RS0051097** (ECLI:AT:OGH0002:1994:RS0051097): »Als Betriebsinhaber ist anzusehen, wer über die Arbeitsstätte verfügen kann und daher auch in der Lage ist, durch zweckentsprechenden Einsatz der vorhandenen technischen und immateriellen Mittel Arbeitsergebnisse zu verfolgen.« Betriebsinhaber und Arbeitgeber müssen nicht gleich sein.
* **OGH RS0051751** (ECLI:AT:OGH0002:1983:RS0051751): »Bei der Beantwortung der Frage, wann die Betriebsindentität noch gegeben und bei welcher Veränderung sie als beseitigt anzusehen ist, muß von den Hauptelementen des Betriebes (§ 34 ArbVG) ausgegangen werden. Die Änderung eines dieser Elemente vermag die Betriebsidentität grundsätzlich nicht zu beseitigen.« Betriebsidentität; nicht modelliert.
* **OGH RS0051125** (ECLI:AT:OGH0002:1983:RS0051125): »Grundsätzlich wird die Betriebsidentität durch den Wechsel des Betriebsinhabers nicht berührt.« Inhaberwechsel berührt die Identität nicht.
* **OGH RS0051058** (ECLI:AT:OGH0002:1987:RS0051058): »Der Betriebsbegriff der Betriebsverfassung findet im Arbeitsrecht keine schematische bzw generelle Anwendung. Eine analoge Heranziehung des § 34 Abs 1 ArbVG hängt von der nach Gesetzeslage und Interessenlage vorzunehmenden Wertung ab, inwieweit der Betriebsbegriff der Betriebsverfassung auf andere Gesetze anwendbar ist.« Der Begriff wird nicht automatisch in anderen Gesetzen verwendet.
* **OGH RS0051185** (ECLI:AT:OGH0002:1979:RS0051185): »Ein Feststellungsbescheid des Einigungsamtes gemäß § 34 Abs 2 ArbVG, wonach nicht mehrere Betriebe sondern nur ein einheitlicher Betrieb vorliegt, bewirkt keine Endigung der Tätigkeitsdauer des Zentralbetriebsrates oder des Betriebsrates. Ein solcher Bescheid wirkt nur in die Zukunft.« Ein Feststellungsbescheid wirkt nur in die Zukunft (alte Fassung, Einigungsamt).
* **OGH RS0121025** (ECLI:AT:OGH0002:2006:RS0121025): »Jede Ausgliederung aus dem Dienststellenverband der Landesverwaltung, die zu einer betrieblichen Struktur führt, beseitigt die Regelungsbefugnis des Landes für die innerbetriebliche Interessenvertretung im ausgegliederten Bereich. Sind daher Beamte oder Vertragsbedienstete des Landes dauernd einem Betrieb im Sinn des § 36 ArbVG zugeteilt« … »sind sie Arbeitnehmer dieses Betriebes und besitzen damit das uneingeschränkte aktive und passive Wahlrecht gemäß §§ 52 ff ArbVG.« Nach Ausgliederung dauernd zugeteilte Landesbedienstete sind Arbeitnehmer des Betriebs.
* **OGH RS0051002** (ECLI:AT:OGH0002:1992:RS0051002): »Als leitender Angestellter im Sinne dieser Gesetzesbestimmung ist vor allem ein Arbeitnehmer anzusehen, der durch seine Position an der Seite des Arbeitgebers und durch Ausübung von Arbeitgeberfunktionen in einen Interessengegensatz zu anderen Arbeitnehmern geraten kann.« Leitende: Interessengegensatz zu anderen Arbeitnehmern.
* **OGH RS0053034** (ECLI:AT:OGH0002:1992:RS0053034): »Maßgeblich ist vor allem die Entscheidungsbefugnis im personellen Bereich, weil sie den Interessengegensatz zu den übrigen Belegschaftsmitgliedern bewirkt, der der Ausnahmebestimmung des § 36 Abs 2 Z 3 ArbVG zugrundeliegt.« Personelle Entscheidungsbefugnis steht im Vordergrund.
* **OGH RS0050979** (ECLI:AT:OGH0002:1992:RS0050979): »Völlige Weisungsfreiheit ist hingegen nicht erforderlich und kann mit Rücksicht auf die aus der Sicht des Arbeitsvertragsrechtes gegebene Arbeitnehmereigenschaft auch des leitenden Angestellten nicht verlangt werden.« Völlige Weisungsfreiheit ist nicht nötig.
* **OGH RS0051284** (ECLI:AT:OGH0002:1975:RS0051284): »Leitender Angestellter auch dann, wenn er an Weisungen der Geschäftsleitung gebunden war, weil es eine völlige Entscheidungsfreiheit im Rahmen eines Arbeitsverhältnisses gar nicht geben kann.« Weisungen schließen Leitende nicht aus.
* **OGH RS0051011** (ECLI:AT:OGH0002:1992:RS0051011): »Hat ein Abteilungsleiter Dispositionsbefugnisse bezüglich der Arbeitsverhältnisse der ihm unterstellten Mitarbeiter - Begründung und Auflösung von Dienstverhältnissen, Vereinbarung des Gehalts im Rahmen eines vorgegebenen Budgets, Entscheidung darüber, in welchen Bereichen die Arbeitnehmer eingesetzt werden - dann ist er leitender Angestellter im Sinne dieser Gesetzesbestimmung.« Beispiel für einen Abteilungsleiter, der leitend ist.
* **OGH RS0110951** (ECLI:AT:OGH0002:1998:RS0110951): »Bloße Abteilungsleiter ohne rechtliche Einflußmöglichkeiten auf die Betriebsführung, die einem Hauptabteilungsleiter unterstehen, kein Budget zur Verfügung haben und das Marketingkonzept nicht frei und eigenverantwortlich durchsetzen können, sind keine Personen, denen maßgeblicher eigenverantwortlicher Einfluß auf die Betriebsführung zukommt.« Beispiel für einen Abteilungsleiter, der es nicht ist.
* **OGH RS0053024** (ECLI:AT:OGH0002:1995:RS0053024): »Die Vorbereitung von Personalentscheidungen (Vorauswahl von Bewerbern, Ausfertigung von Mitteilungen auftrags des Personalleiters) begründet keine Eigenschaft des Personalreferenten als leitender Angestellter im Sinne § 36 Abs 2 Z 3 ArbVG.« Beispiel: Personalreferent nicht leitend.
* **OGH RS0050959** (ECLI:AT:OGH0002:1988:RS0050959): »hinsichtlich des Arbeitnehmerbegriffes des II.Teils des ArbVG, der die gesetzliche Betriebsverfassung behandelt, ist nämlich nicht vom allgemeinen Arbeitnehmerbegriff auszugehen, wie er von Lehre und Rechtsprechung auf Grund des § 1151 ABGB entwickelt wurde, sondern von dem davon abweichenden Begriff des § 36 ArbVG.« Der Arbeitnehmerbegriff weicht vom allgemeinen ab.

## Spannungen

### Schulen mit Landes-Personalvertretung: nach dem Wortlaut zählt nur das Bundesgesetz
**Art:** Höchstgericht

**Wortlaut:** § 33 Abs 2 Z 4 ArbVG nimmt „die öffentlichen Unterrichts- und Erziehungsanstalten, sofern für sie die Bestimmungen des Bundes-Personalvertretungsgesetzes, BGBl. Nr. 133/1967, gelten;“ aus (`NOR40047754`).

**Rechtsprechung:** OGH, RS0110827: »Unterrichtsanstalten und Erziehungsanstalten der Länder und Gemeinden fallen nicht mehr in den Geltungsbereich des ArbVG, wenn das Land entsprechende Personalvertretungsvorschriften erlassen hat.«

**Modell:** folgt der Rechtsprechung (`ArbVG.Betriebsbegriff33.teil2Gilt`); der Unterschied steht in `ArbVG.Betriebsbegriff33.arbvg_teil2_ausnahmen`.


## Befunde

* **Betrieb (`arbvg_betrieb_kumulativ`, `arbvg_betrieb_ohne_erwerbsabsicht`):** Arbeitsstätte, Einheit, Rechtsträger, Mittel, bestimmte Ergebnisse und Dauer müssen zusammen vorliegen, Gewinnabsicht nicht. Die Merkmale sind Wertungen.
* **Schulen der Länder (`arbvg_teil2_ausnahmen`):** Auch ein Landes-Personalvertretungsgesetz nimmt die Schule aus der Betriebsverfassung.
* **Außenstelle (`arbvg_gleichstellung_grenze`):** Erst mit dauernd mehr als 50 Beschäftigten, weit entfernt und eigenständig kann sie wie ein Betrieb behandelt werden, durch Urteil auf Klage.
* **Leitende (`arbvg_arbeitnehmer_ausnahmen`):** Wer maßgebenden Einfluss auf die Führung hat, zählt nicht; das ist eine Wertung und zählt dann auch nicht für den Betriebsrat (`arbvg_nicht_arbeitnehmer_zaehlt_nicht`).

**Annahmen:** Die Berufsvereinigung in §§ 34, 35 ist die zuständige (Sachverhalt); ihre Fähigkeit kommt aus `ArbVG.Kollektivvertragsfaehigkeit4.status`. „Dauernd“ und die Merkmale des Betriebs sind Sachverhalt bzw. Wertung. Bei weniger als fünf wahlberechtigten Arbeitnehmern ist kein Betriebsrat zu wählen, deshalb bleibt die Mindestzahl für die Klage offen.

## Nicht modelliert

* @nicht-modelliert p34/abs3/satz2: Parteifähigkeit des Wahlvorstands; Verfahrensregel ohne Tatbestand.
* Betriebsidentität bei Veränderungen (RS0051751, RS0051125), Feststellungsklage nach dem ASGG.
* § 33 Abs 2 Z 3 ist aufgehoben (BGBl. I Nr. 138/2003).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 bis 36 ArbVG, OGH RS0051119, RS0051002 | `arbvg_teil2_ausnahmen`, `arbvg_betrieb_kumulativ`, `arbvg_gleichstellung_grenze`, `arbvg_arbeitnehmer_ausnahmen`

namespace AustrianLawLean.ArbVG.Betriebsbegriff33

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat
open AustrianLawLean.ArbVG.Belegschaft37 (befugnisseFreiwilliger)

/-! ## Geltungsbereich des II. Teiles (§ 33) -/

/-- Art des Betriebs. -/
inductive BetriebsArt where
  | sonstig
  /-- Land- oder Forstwirtschaft, nicht von Bund, Land, Gemeindeverband oder Gemeinde. -/
  | landForstPrivat
  /-- Land- oder Forstwirtschaft des Bundes, eines Landes, eines Gemeindeverbands oder einer Gemeinde. -/
  | landForstGebietskoerperschaft
  /-- Behörde, Amt oder sonstige Verwaltungsstelle. -/
  | verwaltungsstelle
  /-- Öffentliche Unterrichts- oder Erziehungsanstalt; `pvgGilt`: für sie gilt das Bundes-Personalvertretungsgesetz; `landesPvgGilt`: ein Land hat für sie
  entsprechende Personalvertretungsvorschriften erlassen (RS0110827, RS0051030). -/
  | unterrichtsanstalt (pvgGilt landesPvgGilt : Bool)
  | privatHaushalt
  deriving DecidableEq, Repr

/-- **Fällt der Betrieb unter den II. Teil? (§ 33):** Alle Betriebe aller Art, außer den Fällen des Abs 2 (Z 3 ist aufgehoben). Der Wortlaut der Z 4 nennt nur das Bundesgesetz;
nach RS0110827 gilt dasselbe bei entsprechendem Landesrecht (siehe Spannungen). `verwaltungsstelle` sind nicht die Wirtschaftsbetriebe einer Gebietskörperschaft (RS0051009).
@key p33/abs1
@key p33/abs2/satz1-2
@key p33/abs2/z1
@key p33/abs2/z2
@key p33/abs2/z4
@key p33/abs2/z5 -/
def teil2Gilt : BetriebsArt → Bool
  | .landForstPrivat => false
  | .verwaltungsstelle => false
  | .unterrichtsanstalt pvgGilt landesPvgGilt => !(pvgGilt || landesPvgGilt)
  | .privatHaushalt => false
  | _ => true

/-! ## Betrieb und Gleichstellung (§§ 34, 35) -/

/-- **Betrieb (§ 34 Abs 1):** eine Arbeitsstätte als organisatorische Einheit, innerhalb der ein Rechtsträger (physische oder juristische Person oder Personengemeinschaft) mit
technischen oder immateriellen Mitteln bestimmte Arbeitsergebnisse fortgesetzt verfolgt. Die Erwerbsabsicht ist ohne Bedeutung.
@key p34/abs1 -/
def istBetrieb (arbeitsstaette organisatorischeEinheit rechtstraeger mittel bestimmteErgebnisse fortgesetzt : Wertung) (_erwerbsabsicht : Bool) : Wertung :=
  und arbeitsstaette (und organisatorischeEinheit (und rechtstraeger (und mittel (und bestimmteErgebnisse fortgesetzt))))

/-- **Bindung des Urteils (§ 34 Abs 2):** Es bindet, bis sich die maßgebenden Voraussetzungen wesentlich geändert haben **und** dies neu festgestellt ist.
@key p34/abs2/satz1
@key p34/abs2/satz2 -/
def urteilBindet (wesentlichGeaendert : Wertung) (neuFestgestellt : Bool) : Wertung :=
  if neuFestgestellt then nicht wesentlichGeaendert else ja

/-- Wer klagen kann. -/
inductive Klaeger where
  | betriebsinhaber
  | betriebsrat
  /-- Gruppe wahlberechtigter Arbeitnehmer. -/
  | arbeitnehmer (zahl wahlberechtigteImBetrieb : Nat)
  /-- Zuständige freiwillige Berufsvereinigung mit ihrem Stand nach § 5 (§ 39 Abs 5). -/
  | berufsvereinigung (status : AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.Status)
  | gesetzlicheVertretung
  | sonstige
  deriving DecidableEq, Repr

/-- Reicht die Zahl der Arbeitnehmer (mindestens so viele, wie Betriebsratsmitglieder zu wählen wären, Staffel `ArbVG.Betriebsrat.mitgliederzahl`)? Bei weniger
als fünf wahlberechtigten (kein Betriebsrat zu wählen) sagt der Text nichts (`offen`), ebenso bei mehr klagenden als wahlberechtigten Arbeitnehmern (Eingabe
widersprüchlich). -/
def arbeitnehmerZahlReicht (zahl wahlberechtigt : Nat) : Wertung :=
  if mitgliederzahl wahlberechtigt = 0 || wahlberechtigt < zahl then offen else ofBool (mitgliederzahl wahlberechtigt ≤ zahl)

/-- **Klage auf Feststellung (§ 34 Abs 3):** rechtliches Interesse und eine der genannten Personen; die freiwillige Vereinigung nur mit zuerkannter Fähigkeit (§ 39 Abs 5).
@key p34/abs3/satz1 -/
def klageFeststellung (interesse : Wertung) : Klaeger → Wertung
  | .betriebsinhaber => interesse
  | .betriebsrat => interesse
  | .arbeitnehmer z w => und interesse (arbeitnehmerZahlReicht z w)
  | .berufsvereinigung s => und interesse (ofBool (befugnisseFreiwilliger s))
  | .gesetzlicheVertretung => interesse
  | .sonstige => nein

/-- Ergebnis der Gleichstellungsprüfung. -/
inductive Gleichstellung where
  /-- Die Arbeitsstätte hat alle Merkmale eines Betriebes; § 35 ist nicht nötig. -/
  | istSchonBetrieb
  /-- Das Gericht hat gleichzustellen (auf Klage). -/
  | gleichzustellen
  | nichtGleichzustellen
  | offen
  deriving DecidableEq, Repr

/-- **Gleichstellung (§ 35 Abs 1):** auf Klage; dauernd mehr als 50 Arbeitnehmer, nicht alle Merkmale eines Betriebes, räumlich weit vom Hauptbetrieb **und** eigenständig
wie ein Betrieb.
@key p35/abs1 -/
def gleichstellung (klage : Bool) (dauerndBeschaeftigte : Nat) (alleBetriebsmerkmale weitEntfernt eigenstaendig : Wertung) : Gleichstellung :=
  match alleBetriebsmerkmale with
  | ja => .istSchonBetrieb
  | _ =>
    if !klage || dauerndBeschaeftigte ≤ 50 then .nichtGleichzustellen else
    match und (nicht alleBetriebsmerkmale) (und weitEntfernt eigenstaendig) with
    | ja => .gleichzustellen
    | nein => .nichtGleichzustellen
    | offen => .offen

/-- **Beendigung (§ 35 Abs 2):** auf Klage, wenn die Voraussetzungen nicht mehr gegeben sind.
@key p35/abs2 -/
def gleichstellungBeenden (klage : Bool) (voraussetzungenNochGegeben : Wertung) : Wertung := und (ofBool klage) (nicht voraussetzungenNochGegeben)

/-- **Klage nach § 35 (Abs 3):** Betriebsrat, genügend Arbeitnehmer, Berufsvereinigung mit zuerkannter Fähigkeit (§ 39 Abs 5), gesetzliche Vertretung; der Betriebsinhaber nur auf Beendigung.
@key p35/abs3 -/
def klage35 (beendigung : Bool) : Klaeger → Wertung
  | .betriebsinhaber => ofBool beendigung
  | .betriebsrat => ja
  | .arbeitnehmer z w => arbeitnehmerZahlReicht z w
  | .berufsvereinigung s => ofBool (befugnisseFreiwilliger s)
  | .gesetzlicheVertretung => ja
  | .sonstige => nein

/-! ## Arbeitnehmer im II. Teil (§ 36) -/

/-- Umstände einer im Betrieb beschäftigten Person. -/
structure Beschaeftigte where
  /-- Im Rahmen eines Betriebes beschäftigt (Abs 1, mit Lehrlingen und Heimarbeitern jeden Alters). -/
  imBetrieb : Bool
  /-- Z 1: Mitglied des vertretungsbefugten Organs der juristischen Person. -/
  organmitglied : Bool
  /-- Z 3: maßgebender Einfluss auf die Führung des Betriebes (Wertung; RS0051002, RS0053034). -/
  leitendMitEinfluss : Wertung
  /-- Z 4: vorwiegend zur Erziehung, Behandlung, Heilung oder Wiedereingliederung beschäftigt. -/
  zurErziehungOderBehandlung : Bool
  /-- Z 5: im Vollzug einer Haft oder freiheitsentziehenden Maßnahme beschäftigt. -/
  imStrafvollzug : Bool
  /-- Z 6: vorwiegend religiöse, karitative oder soziale Motive. -/
  religioesOderKaritativ : Bool
  /-- Z 7: kurzfristig zu Schulungs- und Ausbildungszwecken beschäftigt. -/
  kurzfristigZurSchulung : Bool
  /-- Beschäftigt auf Grund eines Arbeitsvertrags (nimmt Z 4 und 6 zurück). -/
  arbeitsvertrag : Bool

/-- **Arbeitnehmer im Sinne des II. Teiles (§ 36):** alle im Betrieb Beschäftigten, außer den Ausnahmen des Abs 2 (Z 2 ist aufgehoben).
@key p36/abs1
@key p36/abs2/satz1
@key p36/abs2/z1
@key p36/abs2/z3
@key p36/abs2/z4
@key p36/abs2/z5
@key p36/abs2/z6
@key p36/abs2/z7 -/
def arbeitnehmerImTeil2 (p : Beschaeftigte) : Wertung :=
  und (ofBool (p.imBetrieb && !p.organmitglied && !(p.zurErziehungOderBehandlung && !p.arbeitsvertrag) && !p.imStrafvollzug &&
    !(p.religioesOderKaritativ && !p.arbeitsvertrag) && !p.kurzfristigZurSchulung)) (nicht p.leitendMitEinfluss)

/-! ## Sätze -/

/-- **Satz (Ausnahmen § 33 Abs 2):** Private Land- und Forstwirtschaft, Verwaltungsstellen, Haushalte nein; Landwirtschaft der Gemeinde ja; Schulen nur ohne Bundes- und
ohne Landes-Personalvertretung. Der Wortlaut nennt nur das Bundesgesetz; die Rechtsprechung nimmt auch Landesrecht aus. -/
theorem arbvg_teil2_ausnahmen :
    teil2Gilt .sonstig = true ∧ teil2Gilt .landForstPrivat = false ∧ teil2Gilt .landForstGebietskoerperschaft = true ∧
    teil2Gilt .verwaltungsstelle = false ∧ teil2Gilt (.unterrichtsanstalt true false) = false ∧ teil2Gilt (.unterrichtsanstalt false false) = true ∧
    teil2Gilt (.unterrichtsanstalt false true) = false ∧ teil2Gilt .privatHaushalt = false := by decide

/-- **Satz (Erwerbsabsicht):** Ob Gewinn beabsichtigt ist, ändert nichts. -/
theorem arbvg_betrieb_ohne_erwerbsabsicht (a b c d e f : Wertung) : istBetrieb a b c d e f true = istBetrieb a b c d e f false := rfl

/-- **Satz (Betrieb, kumulativ):** Ohne Arbeitsstätte, Einheit, Rechtsträger, Mittel, bestimmte Ergebnisse oder Dauer kein Betrieb. -/
theorem arbvg_betrieb_kumulativ :
    istBetrieb ja ja ja ja ja ja false = ja ∧ istBetrieb nein ja ja ja ja ja false = nein ∧ istBetrieb ja nein ja ja ja offen false = nein ∧
    istBetrieb ja ja nein ja ja ja false = nein ∧ istBetrieb ja ja ja nein ja ja false = nein ∧ istBetrieb ja ja ja ja nein ja false = nein ∧
    istBetrieb ja ja ja ja ja nein false = nein ∧ istBetrieb ja ja ja ja ja offen false = offen := by
  decide

/-- **Satz (Bindung):** Ohne neues Verfahren bindet das Urteil, auch wenn sich alles geändert hätte. -/
theorem arbvg_urteil_bindet (w : Wertung) :
    urteilBindet w false = ja ∧ urteilBindet ja true = nein ∧ urteilBindet nein true = ja := by
  cases w <;> decide

/-- **Satz (Klage und Zahl):** 20 Wahlberechtigte: drei Betriebsratsmitglieder wären zu wählen (§ 50 Abs 1: ab zwanzig drei), also reichen drei, zwei nicht. Die
freiwillige Vereinigung nur mit zuerkannter Fähigkeit. -/
theorem arbvg_klage_arbeitnehmerzahl :
    klageFeststellung ja (.arbeitnehmer 3 20) = ja ∧ klageFeststellung ja (.arbeitnehmer 2 20) = nein ∧ klageFeststellung ja (.arbeitnehmer 20 20) = ja ∧
    klageFeststellung ja (.arbeitnehmer 1 4) = offen ∧ klageFeststellung ja (.arbeitnehmer 30 20) = offen ∧
    klageFeststellung ja (.berufsvereinigung .faehig) = ja ∧ klageFeststellung ja (.berufsvereinigung .zuerkennungOffen) = nein ∧
    klageFeststellung nein .betriebsrat = nein ∧ klageFeststellung ja .sonstige = nein := by decide

/-- **Satz (Gleichstellung, Grenze 50/51):** Erst mehr als 50 genügt und nur auf Klage; fehlt ein Kriterium, nein; eine echte Betriebsstätte braucht keine Gleichstellung. -/
theorem arbvg_gleichstellung_grenze :
    gleichstellung true 51 nein ja ja = .gleichzustellen ∧ gleichstellung true 50 nein ja ja = .nichtGleichzustellen ∧
    gleichstellung false 51 nein ja ja = .nichtGleichzustellen ∧
    gleichstellung true 51 nein nein ja = .nichtGleichzustellen ∧ gleichstellung true 51 nein ja offen = .offen ∧
    gleichstellung true 51 offen ja ja = .offen ∧ gleichstellung false 10 ja nein nein = .istSchonBetrieb := by decide

/-- **Satz (Klage § 35):** Der Betriebsinhaber kann nur die Beendigung einklagen. -/
theorem arbvg_klage_gleichstellung :
    klage35 false .betriebsinhaber = nein ∧ klage35 true .betriebsinhaber = ja ∧ klage35 false .betriebsrat = ja ∧
    klage35 false (.arbeitnehmer 3 20) = ja ∧ klage35 false (.arbeitnehmer 2 20) = nein ∧ klage35 false (.berufsvereinigung .faehig) = ja ∧
    klage35 false (.berufsvereinigung .nichtFaehig) = nein ∧ klage35 false .gesetzlicheVertretung = ja ∧ klage35 false .sonstige = nein ∧
    gleichstellungBeenden true nein = ja ∧ gleichstellungBeenden false nein = nein ∧ gleichstellungBeenden true ja = nein := by decide

/-- Beschäftigte ohne Ausnahmegrund (nur Beispiel). -/
def musterBeschaeftigte : Beschaeftigte := ⟨true, false, nein, false, false, false, false, true⟩

/-- **Satz (Ausnahmen § 36):** Leitende mit maßgebendem Einfluss und Organmitglieder nein; Behandlung oder Karitatives nur ohne Arbeitsvertrag nein; offener Einfluss
bleibt offen. -/
theorem arbvg_arbeitnehmer_ausnahmen :
    arbeitnehmerImTeil2 musterBeschaeftigte = ja ∧ arbeitnehmerImTeil2 { musterBeschaeftigte with leitendMitEinfluss := ja } = nein ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with leitendMitEinfluss := offen } = offen ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with organmitglied := true } = nein ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with zurErziehungOderBehandlung := true, arbeitsvertrag := false } = nein ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with zurErziehungOderBehandlung := true } = ja ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with religioesOderKaritativ := true, arbeitsvertrag := false } = nein ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with imStrafvollzug := true } = nein ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with kurzfristigZurSchulung := true } = nein ∧
    arbeitnehmerImTeil2 { musterBeschaeftigte with arbeitsvertrag := false } = ja := by decide

/-- **Satz (Gleichlauf mit der Zählung, `ArbVG.Betriebsrat`):** Wer nach § 36 nicht Arbeitnehmer ist, zählt nicht für die Schwelle des § 40. -/
theorem arbvg_nicht_arbeitnehmer_zaehlt_nicht (p : BrPerson) (b : Beschaeftigte) (h : arbeitnehmerImTeil2 b = nein) :
    zaehltFuerBetriebsrat { p with arbeitnehmer := arbeitnehmerImTeil2 b } = nein := by
  cases p with
  | mk alter gruppe lehrling heim fam an dauernd =>
    simp only [zaehltFuerBetriebsrat, h]
    cases ofBool (decide (16 ≤ alter) && !heim && !fam) <;> cases dauernd <;> rfl

end AustrianLawLean.ArbVG.Betriebsbegriff33
