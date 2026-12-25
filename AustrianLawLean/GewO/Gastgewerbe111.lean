import AustrianLawLean.GewO.Handwerk100
import AustrianLawLean.Jugendschutz

/-!
# Gastgewerbe: Befähigung, Nebenrechte, Ausschank und Jugendschutz (§§ 111, 112, 114 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 111 (`NOR40194284`), § 112 (`NOR40152942`), § 114 (`NOR40281312`).

Zitate:
* **§ 111 GewO 1994:**
  * § 111 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gastgewerbe (§ 94 Z 26) bedarf es für“
  * § 111 Abs 1 Z 1: „die Beherbergung von Gästen;“
  * § 111 Abs 1 Z 2: „die Verabreichung von Speisen jeder Art und den Ausschank von Getränken.“
  * § 111 Abs 2 Satz 1: „Keines Befähigungsnachweises für das Gastgewerbe bedarf es für“
  * § 111 Abs 2 Z 1: „den Ausschank und den Verkauf von in handelsüblich verschlossenen Gefäßen abgefüllten Getränken durch zur Ausübung des mit Omnibussen betriebenen Mietwagen-Gewerbes berechtigte Gewerbetreibende an ihre Fahrgäste;“
  * § 111 Abs 2 Z 2: „die Beherbergung von Gästen, die Verabreichung von Speisen jeder Art und den Verkauf von warmen und angerichteten kalten Speisen, den Ausschank von Getränken und den Verkauf dieser Getränke in unverschlossenen Gefäßen im Rahmen eines einfach ausgestatteten Betriebes, der in einer für den öffentlichen Verkehr nicht oder nur schlecht erschlossenen Gegend gelegen und auf die Bedürfnisse der Bergsteiger und Bergwanderer abgestellt ist (Schutzhütte);“
  * § 111 Abs 2 Z 3: „die Verabreichung von Speisen in einfacher Art und den Ausschank von nichtalkoholischen Getränken und von Bier in handelsüblichen verschlossenen Gefäßen, wenn hiebei nicht mehr als acht Verabreichungsplätze (zum Genuss von Speisen und Getränken bestimmte Plätze) bereitgestellt werden;“
  * § 111 Abs 2 Z 4: „die Beherbergung von Gästen, wenn nicht mehr als zehn Fremdenbetten bereitgestellt werden, und die Verabreichung des Frühstücks und von kleinen Imbissen und der Ausschank von nichtalkoholischen Getränken und von Bier in handelsüblichen verschlossenen Gefäßen sowie von gebrannten geistigen Getränken als Beigabe zu diesen Getränken an die Gäste;“
  * § 111 Abs 2 Z 5: „die Verabreichung von Speisen und den Ausschank von Getränken nach Maßgabe des § 143 Z 7 der Gewerbeordnung 1994 in der Fassung vor dem In-Kraft-Treten der Novelle BGBl. I Nr. 111/2002, wenn die Verabreichung von Speisen und der Ausschank von Getränken im Zusammenhang mit der Ausübung des Buschenschankes (§ 2 Abs. 9) nach Maßgabe landesgesetzlicher Vorschriften erfolgt;“
  * § 111 Abs 2 Z 6: „den Ausschank von nichtalkoholischen Getränken und den Verkauf dieser Getränke in unverschlossenen Gefäßen, wenn der Ausschank oder der Verkauf durch Automaten erfolgt.“
  * § 111 Abs 3: „Unter Verabreichung und unter Ausschank ist jede Vorkehrung oder Tätigkeit zu verstehen, die darauf abgestellt ist, dass die Speisen oder Getränke an Ort und Stelle genossen werden.“
  * § 111 Abs 4 Satz 1: „Unbeschadet der den Gastgewerbetreibenden gemäß § 32 zustehenden Rechte stehen ihnen noch folgende Rechte zu:“
  * § 111 Abs 4 Z 1: „das Einstellen von Fahrzeugen ihrer Gäste,“
  * § 111 Abs 4 Z 2: „das Halten von Spielen,“
  * § 111 Abs 4 Z 3: „soweit Gäste beherbergt werden, das Anbieten und die Veranstaltung von Pauschalreisen sowie das Anbieten und die vertragliche Zusage von verbundenen Reiseleistungen, jeweils bestehend aus der Unterbringung im eigenen Betrieb und dem Anbieten folgender sonstiger touristischer Leistungen: Ski- und Liftkarten, Verleih von Sportausrüstung, Sport- und Wanderführungen, Eintrittskarten für Veranstaltungen und Freizeiteinrichtungen, Wellnessbehandlungen, Veranstaltung von Tagesausflügen.“
  * § 111 Abs 4 Z 3a: „die Ausübung von Tätigkeiten der Massage (§ 94 Z 48) an den Beherbergungsgästen im Rahmen der Beherbergung, wenn die Leistung durch facheinschlägig ausgebildete Fachkräfte, die zumindest auf dem Niveau der Massage-Verordnung, BGBl. II Nr. 68/2003 in der Fassung BGBl. II Nr. 20/2017, ausgebildet sind, erbracht wird,“
  * § 111 Abs 4 Z 4 Satz 1: „während der Betriebszeiten des Gastgewerbebetriebes der Verkauf folgender Waren:“
  * § 111 Abs 4 Z 4 lit a: „die von ihnen verabreichten Speisen und ausgeschenkten Getränke, halbfertige Speisen, die von ihnen verwendeten Lebensmittel sowie Reiseproviant;“
  * § 111 Abs 4 Z 4 lit b: „Waren des üblichen Reisebedarfes (zB Treib- und Schmierstoffe, Toiletteartikel, Badeartikel, Fotoverbrauchsmaterial, Ansichtskarten, Lektüre, übliche Reiseandenken);“
  * § 111 Abs 4 Z 4 lit c: „Geschenkartikel.“
  * § 111 Abs 4 Z 4 Schlussteil Satz 1: „Beim Verkauf von Waren gemäß lit. a bis c muss der Charakter des Betriebes als Gastgewerbebetrieb gewahrt bleiben.“
  * § 111 Abs 4 Z 4 Schlussteil Satz 2: „Liegt auch eine Berechtigung nach § 94 Z 3 oder Z 19 vor, genügt es, dass der Charakter des Betriebes als Bäcker oder Fleischer gewahrt bleibt, hiebei müssen Verabreichungsplätze bereit gestellt werden.“
  * § 111 Abs 5 Satz 1: „Bei der Gewerbeanmeldung (§ 339) ist die Betriebsart zu bezeichnen, in der das Gastgewerbe ausgeübt werden soll.“
  * § 111 Abs 5 Satz 2: „Änderungen der Betriebsart sind der Behörde anzuzeigen; Änderungen einer in Abs. 2 genannten Betriebsart auf eine Betriebsart, für die ein Befähigungsnachweis für das reglementierte Gastgewerbe vorgeschrieben ist, sind im Verfahren gemäß § 339 anzumelden.“
* **§ 112 GewO 1994:**
  * § 112 Abs 1: „Ein Gastgewerbe wird auch dann ausgeübt, wenn einzelne Dienstleistungen, die in ihrer Gesamtheit eine gastgewerbliche Tätigkeit gemäß § 111 Abs. 1 ergeben, gesondert von zwei oder mehreren Unternehmern für dieselben Leistungsempfänger und im selben Standort erbracht werden.“
  * § 112 Abs 2 Satz 1: „Die Gastgewerbetreibenden haben die Betriebsräume und die allfälligen sonstigen Betriebsflächen und deren Einrichtung und Ausstattung stets in gutem Zustand zu erhalten und dafür zu sorgen, dass die Betriebsräume und die allfälligen sonstigen Betriebsflächen, die Betriebseinrichtung und die Betriebsführung den der Betriebsart entsprechenden Anforderungen Rechnung tragen.“
  * § 112 Abs 2 Satz 2: „Der Landeshauptmann hat erforderlichenfalls unter Bedachtnahme auf eine dem Ansehen der österreichischen Tourismuswirtschaft entsprechende Gewerbeausübung sowie auf besondere regionale oder örtliche Besonderheiten durch Verordnung festzulegen, durch welche Maßnahmen diesen Verpflichtungen der Gewerbetreibenden entsprochen wird.“
  * § 112 Abs 2a: „Die Behörde kann von den Bestimmungen einer Verordnung gemäß Abs. 2 abweichende Maßnahmen im Sinne des Abs. 2 mit Bescheid zulassen, wenn auch diese Maßnahmen die Einhaltung der im Abs. 2 umschriebenen Verpflichtungen des Gewerbetreibenden gewährleisten.“
  * § 112 Abs 2b: „Die Behörde kann erforderlichenfalls einem Gewerbetreibenden Maßnahmen im Sinne des Abs. 2 mit Bescheid auftragen, wenn diesbezüglich keine Regelung in einer Verordnung gemäß Abs. 2 erlassen worden ist.“
  * § 112 Abs 2c Satz 1: „Gastgewerbebetriebe, die zur Ausübung von Verabreichungs- und Ausschanktätigkeiten gemäß § 111 Abs. 1 Z 2 berechtigt sind, sind von den Bestimmungen der Abs. 2 bis 2b ausgenommen, wenn nicht mehr als acht Verabreichungsplätze (zum Genuss von Speisen oder Getränken bestimmte Plätze) bereitgestellt werden.“
  * § 112 Abs 2c Satz 2: „Die Abs. 2 bis 2b und gemäß Abs. 2 erlassene Verordnungen gelten sinngemäß für die im § 50 Abs. 1 Z 11 genannten Tätigkeiten, wenn hiebei mehr als acht Verabreichungsplätze bereitgestellt werden.“
  * § 112 Abs 3: „Abs. 2 bis 2b und gemäß Abs. 2 erlassene Verordnungen sind nicht auf die unter § 111 Abs. 2 Z 1, 3 und 6 fallenden Tätigkeiten anzuwenden. Abs. 2 bis 2b und gemäß Abs. 2 erlassene Verordnungen sind nicht auf die unter § 111 Abs. 2 Z 2, 4 und 5 fallenden Tätigkeiten anzuwenden, wenn hiebei höchstens acht Verabreichungsplätze bereitgestellt werden.“
  * § 112 Abs 4 Satz 1: „Gastgewerbetreibende, die alkoholische Getränke ausschenken, sind verpflichtet, auf Verlangen auch kalte nichtalkoholische Getränke auszuschenken.“
  * § 112 Abs 4 Satz 2: „Weiters sind sie verpflichtet, mindestens zwei Sorten kalter nichtalkoholischer Getränke zu einem nicht höheren Preis auszuschenken als das am billigsten angebotene kalte alkoholische Getränk (ausgenommen Obstwein) und diese besonders zu kennzeichnen.“
  * § 112 Abs 4 Satz 3: „Der Preisvergleich hat jeweils auf der Grundlage des hochgerechneten Preises für einen Liter der betreffenden Getränke zu erfolgen.“
  * § 112 Abs 5: „Die Gastgewerbetreibenden sind verpflichtet, Personen, die durch Trunkenheit, durch ihr sonstiges Verhalten oder ihren Zustand die Ruhe und Ordnung im Betrieb stören, keine alkoholischen Getränke mehr auszuschenken.“
  * § 112 Abs 6: „Wer das Gastgewerbe in der Form ausübt, dass er Geflügel grillt und dieses mit Beilagen verabreicht, kann diese Tätigkeit im Umgebungsbereich von Lebensmittelgeschäften regelmäßig ausüben, ohne dass er diese Tätigkeit als weitere Betriebsstätte (§ 46 Abs. 2) anzeigen muss.“
* **§ 114 GewO 1994:**
  * § 114 Satz 1: „Gewerbetreibenden ist es untersagt, selbst oder durch die im Betrieb beschäftigten Personen alkoholische Getränke an Jugendliche auszuschenken oder ausschenken zu lassen, abzugeben oder abgeben zu lassen, wenn Jugendlichen dieses Alters nach den landesrechtlichen Jugendschutzbestimmungen der Genuss von Alkohol verboten ist.“
  * § 114 Satz 2: „Die Gewerbetreibenden und die im Betrieb beschäftigten Personen müssen zur Feststellung des Alters der Jugendlichen entweder die Vorlage eines amtlichen Lichtbildausweises oder einer speziellen Jugendkarte, die nach den jeweiligen landesrechtlichen Jugendschutzbestimmungen zum Nachweis des Alters geeignet ist, verlangen oder eine Authentifizierung mittels E-ID (§ 2 Z 10 E-Government-Gesetz – E-GovG) einrichten.“
  * § 114 Satz 3: „Die Gewerbetreibenden haben an einer geeigneten Stelle der Betriebsräume einen Anschlag anzubringen, auf dem deutlich auf das im ersten Satz angeführte Verbot hingewiesen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 111‘ 93 Treffer (mit ‚Beherbergung‘ 27, mit ‚Verabreichung‘ 3), ‚§ 112‘ 13, ‚§ 114‘ 33 (mit ‚Jugendliche‘ 19). Nicht alle Volltexte gelesen; § 115 nicht abgefragt.

* **VwGH Ra 2018/04/0144** (Rechtssatz, 27. Februar 2019): Beherbergung oder bloße Wohnraumvermietung richtet sich nach allen Umständen; entscheidend ist etwa, ob das Erscheinungsbild eine
  ECLI:AT:VWGH:2019:RA2018040144.L01 »laufende Obsorge« und »Betreuung des Gastes« erkennen lässt.
* **VwGH Ro 2019/04/0019** (Rechtssätze, 3. März 2020): ECLI:AT:VWGH:2020:RO2019040019.J02 »Für die Abgrenzung der Beherbergung von Gästen zur bloßen Wohnraumvermietung ist - neben anderen Aspekten - maßgeblich, ob gleichzeitig mit der Zurverfügungstellung von Wohnraum damit üblicherweise in Zusammenhang stehende Dienstleistungen erbracht werden«.
  ECLI:AT:VWGH:2020:RO2019040019.J04 »Bereits die Erbringung von Dienstleistungen in nur geringem Ausmaß kann für die Einstufung als Beherbergung ausreichend sein«.
* **VwGH Ra 2025/04/0226** (Rechtssatz, 28. Jänner 2026): ECLI:AT:VWGH:2026:RA2025040226.L06 »Die vertragliche Ausgestaltung stellt ein Kriterium bei der Klärung der Abgrenzung«.
* **VwGH Ra 2019/04/0021** (Rechtssatz, 14. Oktober 2022): Seit der Novelle BGBl I Nr. 85/2013 sind die Tätigkeiten des § 111 Abs 2 Gastgewerbe ohne Befähigungsnachweis, auf die die Nebenrechte des Abs 4 anzuwenden sind: ECLI:AT:VWGH:2022:RA2019040021.L01.
  Die Entscheidung 2011/11/0009 (26. April 2013, ECLI:AT:VWGH:2013:2011110009.X08) zur früheren Rechtslage ist insoweit überholt.
* **VwGH Ro 2026/04/0085** (Rechtssätze, 30. September 2026) und **Ra 2026/04/0046** (30. April 2026): Die Strafe nach § 367a setzt voraus, dass tatsächlich an Jugendliche ausgeschenkt wurde; die Ausweiskontrolle ist keine eigene Verwaltungsvorschrift:
  ECLI:AT:VWGH:2026:RO2026040085.J06 »stellt diese Regelung keine von der Verpflichtung des § 114 erster Satz GewO 1994 getrennte … Verwaltungsvorschrift dar«. Ebenso ECLI:AT:VWGH:2026:RA2026040046.L04.

Die Fassung des § 114 vor dem 30. Oktober 2026 (`NOR40096330`, ohne E-ID) rechnet `altersfeststellungGenuegt` für frühere Tage.

## Befunde

* **Die Ausnahmen vom Befähigungsnachweis gelten nur für die jeweils genannte Tätigkeit (`befreiung_nur_fuer_die_genannte_taetigkeit`).**
* **Ein kleines Lokal mit höchstens acht Plätzen braucht keine Befähigungsprüfung (`kleines_cafe_ohne_befaehigung`)**, wenn es nur Speisen einfacher Art, alkoholfreie Getränke und Bier in verschlossenen Gefäßen anbietet. Eine Gewerbeberechtigung braucht es trotzdem. ‚Verabreichungsplatz‘ ist ein zum Essen und Trinken bestimmter Platz.
* **Ein Lokal muss zwei alkoholfreie Getränke so billig anbieten wie das billigste kalte alkoholische, je Liter verglichen (`zwei_guenstige_alkoholfreie_je_liter`).** Obstwein zählt nicht mit.
* **Ab neun Verabreichungsplätzen gelten die Ausstattungsvorschriften (`ausstattungspflicht_ab_neun_plaetzen`).**
* **Wann Alkohol an Jugendliche verboten ist, sagt das Jugendschutzgesetz des Landes (`abgabe_folgt_dem_landesjugendschutz`).** Das Verbot trifft alle Gewerbetreibenden, auch den Handel.
* **Die E-ID zählt seit 30. Oktober 2026 als Altersnachweis (`eid_erst_seit_oktober_2026`).**

## Annahmen

* Bei § 111 Abs 2 Z 3 und Z 4 bezieht das Modell die verschlossenen Gefäße auf das Bier (Lesart; der Wortlaut lässt auch die Beziehung auf beide Getränkegruppen zu).
* Die häusliche Nebenbeschäftigung (§ 2 Abs 1 Z 9) und die Abgrenzung zur Raumvermietung sind Wertungen. Zur Kurzzeitvermietung in Wien siehe auch `WrBO.DiagrammKurzzeitvermietung` und, im Wohnungseigentum, das WEG.
* Bei § 112 Abs 4 zählt jede Sorte einmal; ‚Sorte‘ ist eine Nummer der Eingabe. Preise in Cent je Menge in Millilitern, verglichen ohne Rundung.
* § 114 Satz 1 wird an einem allgemein zugänglichen Ort nach dem Jugendschutzmodell beurteilt. Es ist nicht datiert; `alkoholAbgabeVerboten` antwortet
  erst ab dem Tag, an dem die Landesgesetze gelesen wurden.

## Nicht modelliert

* @nicht-modelliert 10007517/p111/abs5/satz1: Angabe bei der Gewerbeanmeldung (Bezeichnung der Betriebsart) ohne an der Stelle genannte Rechtsfolge.
* @nicht-modelliert 10007517/p112/abs2/satz2: Verordnungsermächtigung des Landeshauptmanns zu den Ausstattungsmaßnahmen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111, 112, 114 GewO | `kleines_cafe_ohne_befaehigung`, `zwei_guenstige_alkoholfreie_je_liter`, `ausstattungspflicht_ab_neun_plaetzen`, `abgabe_folgt_dem_landesjugendschutz`

namespace AustrianLawLean.GewO.Gastgewerbe111

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Handwerk100 (Berechtigung)
open AustrianLawLean.Grundlagen (Datum Stoff Handlung Ort Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung111 : Datum := ⟨2017, 7, 18⟩
def fassung112 : Datum := ⟨2013, 8, 1⟩
/-- Beginn des § 114 vor der Novelle BGBl I 100/2026 (ohne E-ID). -/
def fassung114alt : Datum := ⟨2008, 2, 27⟩
/-- Seit diesem Tag kennt § 114 Satz 2 auch die Authentifizierung mittels E-ID. -/
def fassung114 : Datum := ⟨2026, 10, 30⟩

/-! ## § 111 Abs 1 bis 3: Gastgewerbe und Befähigungsnachweis -/

inductive Gasttaetigkeit where
  /-- Beherbergung; `istBeherbergung`: Beherbergung statt bloßer Raumvermietung. -/
  | beherbergung (istBeherbergung : Wertung)
  /-- Verabreichung oder Ausschank; `anOrtUndStelle`: die Vorkehrung ist darauf abgestellt, dass an Ort und Stelle genossen wird. -/
  | verabreichungAusschank (anOrtUndStelle : Wertung)
  deriving Repr

/-- Die sechs Fälle des § 111 Abs 2 mit ihren Merkmalen. -/
inductive Befreiungsfall where
  /-- Z 1: Omnibus-Mietwagen-Gewerbe, handelsüblich verschlossene Gefäße, an die Fahrgäste. -/
  | omnibus (berechtigterMietwagenUnternehmer verschlosseneGefaesse anFahrgaeste : Bool)
  /-- Z 2: Schutzhütte. -/
  | schutzhuette (einfachAusgestattet schlechtErschlosseneGegend aufBergsteigerAbgestellt : Wertung)
  /-- Z 3: Speisen einfacher Art; nur alkoholfreie Getränke und Bier, das Bier in verschlossenen Gefäßen; höchstens acht Plätze. -/
  | kleinbetrieb (speisenEinfacherArt : Wertung) (nurAlkoholfreiUndBier bierNurVerschlossen : Bool) (verabreichungsplaetze : Nat)
  /-- Z 4: Beherbergung mit höchstens zehn Betten; Frühstück, kleine Imbisse, alkoholfreie Getränke und Bier (verschlossen), Spirituosen als Beigabe. -/
  | fruehstueckspension (fremdenbetten : Nat) (nurDiesesAngebot : Bool)
  /-- Z 5: Buschenschank nach § 143 Z 7 alter Fassung im Zusammenhang mit dem Buschenschank nach Landesrecht. -/
  | buschenschank (nachMassgabeP143Z7 imZusammenhang nachLandesrecht : Wertung)
  /-- Z 6: Automaten, nur nichtalkoholische Getränke, unverschlossene Gefäße. -/
  | automat (nurAlkoholfrei durchAutomaten : Bool)
  | keiner
  deriving Repr

/-- **§ 111 Abs 2:** Greift eine der sechs Befreiungen vom Befähigungsnachweis?

    @key 10007517/p111/abs2/satz1
    @key 10007517/p111/abs2/z1
    @key 10007517/p111/abs2/z2
    @key 10007517/p111/abs2/z3
    @key 10007517/p111/abs2/z4
    @key 10007517/p111/abs2/z5
    @key 10007517/p111/abs2/z6 -/
def befreiungGreift (tag : Datum) (f : Befreiungsfall) : Option Wertung :=
  seit fassung111 tag (match f with
    | .omnibus b v g => Wertung.ofBool (b && v && g)
    | .schutzhuette e s a => Wertung.und e (Wertung.und s a)
    | .kleinbetrieb e n b p => Wertung.und e (Wertung.ofBool (n && b && decide (p ≤ 8)))
    | .fruehstueckspension betten nur => Wertung.ofBool (decide (betten ≤ 10) && nur)
    | .buschenschank p z l => Wertung.und p (Wertung.und z l)
    | .automat n a => Wertung.ofBool (n && a)
    | .keiner => .nein)

/-- **§ 111 Abs 2:** Nennt die Ziffer des Falls diese Art der Tätigkeit? Z 2 (Schutzhütte) und Z 4 (Frühstückspension) nennen Beherbergung und
    Verabreichung oder Ausschank, Z 1, 3, 5 und 6 nur Verabreichung oder Ausschank.

    @key 10007517/p111/abs2/satz1 -/
def Befreiungsfall.deckt : Befreiungsfall → Gasttaetigkeit → Bool
  | .schutzhuette .., _ => true
  | .fruehstueckspension .., _ => true
  | .omnibus .., .verabreichungAusschank _ => true
  | .kleinbetrieb .., .verabreichungAusschank _ => true
  | .buschenschank .., .verabreichungAusschank _ => true
  | .automat .., .verabreichungAusschank _ => true
  | _, _ => false

inductive Einstufung111 where
  | gastgewerbeMitBefaehigungsnachweis
  | gastgewerbeOhneBefaehigungsnachweis
  /-- Kein Gastgewerbe im Sinne der Stelle (Raumvermietung oder nicht zum Genuss an Ort und Stelle); eine andere Berechtigung kann nötig sein. -/
  | keinGastgewerbe
  /-- Häusliche Nebenbeschäftigung (§ 2 Abs 1 Z 9): Die GewO gilt nicht. -/
  | nichtUnterGewO
  | offen
  deriving DecidableEq, Repr

private def nachBefreiung (frei : Wertung) : Einstufung111 :=
  match frei with
  | .ja => .gastgewerbeOhneBefaehigungsnachweis
  | .nein => .gastgewerbeMitBefaehigungsnachweis
  | .offen => .offen

/-- **§ 111 Abs 1 und 3 mit Abs 2:** Gastgewerbe, mit oder ohne Befähigungsnachweis? Verabreichung und Ausschank nur, wenn auf Genuss an Ort und Stelle
    abgestellt ist; Abholen und Mitnehmen ist kein Gastgewerbe. Eine Befreiung wirkt nur für die Tätigkeit, die ihre Ziffer nennt
    (`Befreiungsfall.deckt`). `haeuslicheNebenbeschaeftigung` (§ 2 Abs 1 Z 9) geht vor, ist aber nach der Stelle selbst
    eine Frage des Einzelfalls.

    @key 10007517/p111/abs1/satz1
    @key 10007517/p111/abs1/z1
    @key 10007517/p111/abs1/z2
    @key 10007517/p111/abs3 -/
def einstufung (tag : Datum) (t : Gasttaetigkeit) (befreiung : Befreiungsfall) (haeuslicheNebenbeschaeftigung : Wertung) : Option Einstufung111 :=
  (befreiungGreift tag befreiung).map fun frei =>
    match haeuslicheNebenbeschaeftigung with
    | .ja => .nichtUnterGewO
    | .offen => .offen
    | .nein =>
      let istTaetigkeit := match t with | .beherbergung w => w | .verabreichungAusschank w => w
      match istTaetigkeit with
      | .nein => .keinGastgewerbe
      | .offen => .offen
      | .ja => nachBefreiung (if befreiung.deckt t then frei else .nein)

/-! ## § 111 Abs 4 und 5: Nebenrechte und Betriebsart -/

/-- Zusatzleistungen der Gastgewerbetreibenden. -/
inductive Gastnebenrecht where
  | fahrzeugeEinstellen (vonGaesten : Bool)
  | spieleHalten
  /-- Z 3: Pauschalreise oder verbundene Reiseleistung aus eigener Unterbringung und einer der genannten Leistungen. -/
  | pauschalreise (gaesteBeherbergt eigeneUnterbringung genannteLeistung : Bool)
  /-- Z 3a: Massage an Beherbergungsgästen im Rahmen der Beherbergung. -/
  | massage (beherbergungsgaeste fachkraftMindestensMassageVO : Bool)
  deriving DecidableEq, Repr

/-- **§ 111 Abs 4 Z 1 bis 3a:** Zusatzrechte „unbeschadet“ der Rechte nach § 32 (auch Gewerbetreibende mit Befreiung nach Abs 2, VwGH
    Ra 2019/04/0021).

    @key 10007517/p111/abs4/satz1
    @key 10007517/p111/abs4/z1
    @key 10007517/p111/abs4/z2
    @key 10007517/p111/abs4/z3
    @key 10007517/p111/abs4/z3a -/
def gastNebenrecht (tag : Datum) (r : Gastnebenrecht) : Option Berechtigung :=
  seit fassung111 tag (match r with
    | .fahrzeugeEinstellen g => if g then .nebenrecht else .ausDieserStelleNicht
    | .spieleHalten => .nebenrecht
    | .pauschalreise b e l => if b && e && l then .nebenrecht else .ausDieserStelleNicht
    | .massage g f => if g && f then .nebenrecht else .ausDieserStelleNicht)

/-- Waren nach § 111 Abs 4 Z 4. -/
inductive Gastware where
  /-- lit a: verabreichte Speisen und ausgeschenkte Getränke, halbfertige Speisen, verwendete Lebensmittel, Reiseproviant. -/
  | speisenGetraenkeProviant
  /-- lit b: Waren des üblichen Reisebedarfs. -/
  | reisebedarf
  /-- lit c. -/
  | geschenkartikel
  | andere
  deriving DecidableEq, Repr

/-- Wessen Charakter der Betrieb beim Verkauf wahren muss. -/
inductive Charakterpflicht where
  | gastgewerbe (gewahrt : Wertung)
  /-- Auch Bäcker oder Fleischer (§ 94 Z 3 oder Z 19): Charakter als Bäcker oder Fleischer mit Verabreichungsplätzen. -/
  | baeckerOderFleischer (gewahrt : Wertung) (verabreichungsplaetzeBereit : Bool)
  deriving Repr

/-- **§ 111 Abs 4 Z 4:** Verkauf von Waren nur während der Betriebszeiten; der Charakter des Betriebes muss gewahrt bleiben.

    @key 10007517/p111/abs4/z4/satz1
    @key 10007517/p111/abs4/z4/lita
    @key 10007517/p111/abs4/z4/litb
    @key 10007517/p111/abs4/z4/litc
    @key 10007517/p111/abs4/z4/s1/satz1
    @key 10007517/p111/abs4/z4/s1/satz2 -/
def warenverkauf (tag : Datum) (w : Gastware) (waehrendBetriebszeiten : Bool) (c : Charakterpflicht) : Option Berechtigung :=
  seit fassung111 tag (
    if w = .andere || !waehrendBetriebszeiten then .ausDieserStelleNicht
    else
      let gewahrt := match c with
        | .gastgewerbe g => g
        | .baeckerOderFleischer g p => Wertung.und g (Wertung.ofBool p)
      .aus gewahrt .nebenrecht .ausDieserStelleNicht)

/-- Wie eine Änderung der Betriebsart zur Behörde gelangt. -/
inductive Betriebsartmeldung where
  | anzeigen
  /-- Im Anmeldeverfahren nach § 339. -/
  | anmelden
  deriving DecidableEq, Repr

/-- **§ 111 Abs 5 Satz 2:** Änderung der Betriebsart: anzeigen; von einer Betriebsart nach Abs 2 auf eine mit Befähigungsnachweis: anmelden.

    @key 10007517/p111/abs5/satz2 -/
def betriebsartAenderung (tag : Datum) (vonAbs2Art nachBefaehigungspflichtig : Bool) : Option Betriebsartmeldung :=
  seit fassung111 tag (if vonAbs2Art && nachBefaehigungspflichtig then .anmelden else .anzeigen)

/-! ## § 112: Ausübungsvorschriften -/

/-- **§ 112 Abs 1:** Gastgewerbe auch, wenn zwei oder mehrere Unternehmer die Leistungen, die zusammen eine Tätigkeit nach § 111 Abs 1 ergeben,
    gesondert für dieselben Empfänger am selben Standort erbringen.

    @key 10007517/p112/abs1 -/
def getrennteLeistungenSindGastgewerbe (tag : Datum) (zusammenTaetigkeitNachP111 : Wertung) (unternehmer : Nat) (dieselbenEmpfaenger selberStandort : Bool) :
    Option Wertung :=
  seit fassung112 tag (Wertung.und zusammenTaetigkeitNachP111 (Wertung.ofBool (decide (2 ≤ unternehmer) && dieselbenEmpfaenger && selberStandort)))

/-- Welche Tätigkeit bei den Abs 2 bis 2b gefragt ist. -/
inductive Betriebstyp112 where
  | omnibusZ1
  | schutzhuetteZ2
  | kleinbetriebZ3
  | pensionZ4
  | buschenschankZ5
  | automatZ6
  /-- Zur Verabreichung und zum Ausschank nach § 111 Abs 1 Z 2 berechtigter Gastgewerbebetrieb. -/
  | verabreichungNachAbs1Z2
  /-- Tätigkeit nach § 50 Abs 1 Z 11. -/
  | ausserHausP50
  | sonstigerGastgewerbebetrieb
  deriving DecidableEq, Repr

/-- **§ 112 Abs 2 bis 3:** Gelten die Ausstattungspflichten (Abs 2 bis 2b samt Verordnungen)? Z 1, 3 und 6 nie; Z 2, 4 und 5 und die Betriebe nach
    Abs 1 Z 2 nur bei mehr als acht Verabreichungsplätzen; Tätigkeiten nach § 50 Abs 1 Z 11 sinngemäß bei mehr als acht.

    @key 10007517/p112/abs2c/satz1
    @key 10007517/p112/abs2c/satz2
    @key 10007517/p112/abs3 -/
def ausstattungspflichtGilt (tag : Datum) (b : Betriebstyp112) (verabreichungsplaetze : Nat) : Option Bool :=
  seit fassung112 tag (match b with
    | .omnibusZ1 => false
    | .kleinbetriebZ3 => false
    | .automatZ6 => false
    | .sonstigerGastgewerbebetrieb => true
    | _ => decide (8 < verabreichungsplaetze))

/-- **§ 112 Abs 2 Satz 1:** Sind Zustand, Einrichtung und Betriebsführung in Ordnung? Nur wo die Pflicht gilt, sonst `none`.

    @key 10007517/p112/abs2/satz1 -/
def ausstattungspflichtErfuellt (tag : Datum) (b : Betriebstyp112) (plaetze : Nat) (guterZustand entsprichtBetriebsart : Wertung) : Option Wertung :=
  match ausstattungspflichtGilt tag b plaetze with
  | some true => some (Wertung.und guterZustand entsprichtBetriebsart)
  | _ => none

/-- **§ 112 Abs 2a:** Darf die Behörde mit Bescheid Maßnahmen zulassen, die von einer Verordnung nach Abs 2 abweichen? Es braucht eine Verordnung, und
    die Maßnahmen müssen die Pflichten ebenfalls gewährleisten.

    @key 10007517/p112/abs2a -/
def abweichungZulassbar (tag : Datum) (verordnungVorhanden : Bool) (gewaehrleistetPflichten : Wertung) : Option Wertung :=
  seit fassung112 tag (Wertung.und (Wertung.ofBool verordnungVorhanden) gewaehrleistetPflichten)

/-- **§ 112 Abs 2b:** Darf die Behörde einem Gewerbetreibenden Maßnahmen auftragen? Erforderlich und keine Verordnungsregelung.

    @key 10007517/p112/abs2b -/
def massnahmenAuftragbar (tag : Datum) (erforderlich : Wertung) (keineVerordnungsregelung : Bool) : Option Wertung :=
  seit fassung112 tag (Wertung.und erforderlich (Wertung.ofBool keineVerordnungsregelung))

/-- Ein angebotenes Getränk. -/
structure Getraenk where
  /-- Nummer der Sorte; zwei Angebote derselben Sorte zählen einmal. -/
  sorte : Nat
  preisCent : Nat
  milliliter : Nat
  alkoholisch : Bool
  kalt : Bool
  obstwein : Bool
  /-- Besonders gekennzeichnet. -/
  gekennzeichnet : Bool
  deriving Repr, DecidableEq

/-- Preis je Liter von `a` nicht höher als von `b` (exakt, ohne Rundung). -/
def literpreisHoechstens (a b : Getraenk) : Bool :=
  decide (a.preisCent * b.milliliter ≤ b.preisCent * a.milliliter)

/-- Die kalten alkoholischen Getränke, mit denen verglichen wird (ohne Obstwein). -/
def vergleichsgetraenke (l : List Getraenk) : List Getraenk :=
  l.filter fun g => g.alkoholisch && g.kalt && !g.obstwein

/-- Kalte alkoholfreie Angebote mit Literpreis höchstens dem jedes Vergleichsgetränks. -/
def guenstigeAlkoholfreie (l : List Getraenk) : List Getraenk :=
  l.filter fun g => !g.alkoholisch && g.kalt && (vergleichsgetraenke l).all (literpreisHoechstens g)

inductive Preisbefund where
  /-- Zwei Sorten kalter alkoholfreier Getränke sind nicht teurer als das billigste kalte alkoholische Getränk. -/
  | erfuellt
  | verletzt
  /-- Es wird kein alkoholisches Getränk ausgeschenkt: Die Pflicht greift nicht. -/
  | keinAlkohol
  /-- Alkohol, aber kein kaltes alkoholisches Getränk außer Obstwein: Der Satz hat keinen Vergleichspreis. -/
  | keinVergleichsgetraenk
  deriving DecidableEq, Repr

/-- **§ 112 Abs 4 Satz 2 und 3:** Der Preisvergleich: mindestens zwei Sorten kalter alkoholfreier Getränke zum höchstens gleichen Literpreis wie das
    billigste kalte alkoholische Getränk (ohne Obstwein). Die Kennzeichnung prüft `guenstigeGekennzeichnet`.

    @key 10007517/p112/abs4/satz2
    @key 10007517/p112/abs4/satz3 -/
def preisbefund (tag : Datum) (l : List Getraenk) : Option Preisbefund :=
  seit fassung112 tag (
    if !(l.any (·.alkoholisch)) then .keinAlkohol
    else if (vergleichsgetraenke l).isEmpty then .keinVergleichsgetraenk
    else if 2 ≤ ((guenstigeAlkoholfreie l).map (·.sorte)).eraseDups.length then .erfuellt
    else .verletzt)

/-- **§ 112 Abs 4 Satz 2:** Sind mindestens zwei der günstigen Sorten besonders gekennzeichnet?

    @key 10007517/p112/abs4/satz2 -/
def guenstigeGekennzeichnet (tag : Datum) (l : List Getraenk) : Option Bool :=
  match preisbefund tag l with
  | some .erfuellt => some (decide (2 ≤ (((guenstigeAlkoholfreie l).filter (·.gekennzeichnet)).map (·.sorte)).eraseDups.length))
  | _ => none

/-- **§ 112 Abs 4 Satz 1:** Wer Alkohol ausschenkt, muss auf Verlangen auch kalte alkoholfreie Getränke ausschenken.

    @key 10007517/p112/abs4/satz1 -/
def alkoholfreiAufVerlangenPflicht (tag : Datum) (schenktAlkoholAus verlangt : Bool) : Option Bool :=
  seit fassung112 tag (schenktAlkoholAus && verlangt)

/-- **§ 112 Abs 5:** Kein Alkohol mehr an Personen, die durch Trunkenheit, durch ihr sonstiges Verhalten oder ihren Zustand die Ruhe und Ordnung im
    Betrieb stören. Eine dieser Ursachen und die Störung müssen vorliegen.

    @key 10007517/p112/abs5 -/
def alkoholAusschankVerboten (tag : Datum) (alkoholisch : Bool) (trunkenheit verhalten zustand stoertRuheUndOrdnung : Wertung) : Option Wertung :=
  seit fassung112 tag (Wertung.und (Wertung.ofBool alkoholisch)
    (Wertung.und (Wertung.oder trunkenheit (Wertung.oder verhalten zustand)) stoertRuheUndOrdnung))

/-- Ob eine Anzeige als weitere Betriebsstätte entfällt. -/
inductive Anzeige112 where
  | keineAnzeigeNoetig
  /-- Die Stelle sagt dazu nichts; es gilt § 46 (`Betriebsstaetten46`). -/
  | ausDieserStelleNicht
  deriving DecidableEq, Repr

/-- **§ 112 Abs 6:** Entfällt die Anzeige der Grillhuhn-Verabreichung als weitere Betriebsstätte? Ja, wenn Geflügel gegrillt, mit Beilagen verabreicht
    und im Umgebungsbereich von Lebensmittelgeschäften regelmäßig ausgeübt wird.

    @key 10007517/p112/abs6 -/
def grillhuhnAnzeigeEntfaellt (tag : Datum) (grilltGefluegelMitBeilagen umfeldLebensmittelgeschaeft : Bool) : Option Anzeige112 :=
  seit fassung112 tag (if grilltGefluegelMitBeilagen && umfeldLebensmittelgeschaeft then .keineAnzeigeNoetig else .ausDieserStelleNicht)

/-! ## § 114: Alkohol an Jugendliche -/

/-- Das alkoholische Getränk im Sinne des Jugendschutzes. -/
inductive Alkohol114 where
  | bierWein
  | spirituose
  deriving DecidableEq, Repr

private def stoff : Alkohol114 → Stoff
  | .bierWein => .bierWein
  | .spirituose => .spirituose

/-- Stand des Jugendschutzmodells je Land: der Tag, an dem die Landesgesetze gelesen wurden (Köpfe der Querschnittsmodule: 3., Tirol 4. Dezember 2026). -/
def jugendschutzStand : Bundesland → Datum
  | .tirol => ⟨2026, 12, 4⟩
  | _ => ⟨2026, 12, 3⟩

/-- **§ 114 Satz 1:** Dürfen Gewerbetreibende (auch Händler) an diesen Jugendlichen nicht ausschenken oder abgeben? Verboten, wenn nach dem
    Jugendschutzgesetz des Landes in diesem Alter der Genuss verboten ist (`Jugendschutz.darf`, an einem allgemein zugänglichen Ort). `none`, wenn das
    Jugendschutzmodell es nicht weiß oder der Tag vor seinem Stand liegt (`jugendschutzStand`): Die Landesgesetze sind nicht datiert, und frühere
    Grenzen waren zum Teil andere.

    @key 10007517/p114/t1/satz1 -/
def alkoholAbgabeVerboten (tag : Datum) (land : Bundesland) (alter : Nat) (a : Alkohol114) : Option Bool :=
  (seit (jugendschutzStand land) tag ()).bind fun _ => (AustrianLawLean.Jugendschutz.darf land alter (stoff a) .konsumieren Ort.strasse).map (!·)

/-- Wie das Alter festgestellt wird. -/
inductive Altersfeststellung where
  | amtlicherLichtbildausweisVerlangt
  /-- Spezielle Jugendkarte, die nach Landesrecht zum Altersnachweis geeignet ist. -/
  | jugendkarteVerlangt (geeignetNachLandesrecht : Bool)
  /-- Authentifizierung mittels E-ID eingerichtet. -/
  | eIdEingerichtet
  | nichts
  deriving DecidableEq, Repr

/-- **§ 114 Satz 2:** Erfüllt der Weg die Pflicht zur Altersfeststellung? Die E-ID zählt erst seit der Fassung vom 30. Oktober 2026.

    @key 10007517/p114/t1/satz2 -/
def altersfeststellungGenuegt (tag : Datum) (a : Altersfeststellung) : Option Bool :=
  seit fassung114alt tag (match a with
    | .amtlicherLichtbildausweisVerlangt => true
    | .jugendkarteVerlangt g => g
    | .eIdEingerichtet => Datum.le fassung114 tag
    | .nichts => false)

/-- **§ 114 Satz 3:** Anschlag an geeigneter Stelle der Betriebsräume mit deutlichem Hinweis auf das Verbot.

    @key 10007517/p114/t1/satz3 -/
def aushangGenuegt (tag : Datum) (angebracht geeigneteStelle deutlich : Bool) : Option Bool :=
  seit fassung114alt tag (angebracht && geeigneteStelle && deutlich)

/-! ## Sätze -/

theorem acht_plaetze_und_zehn_betten :
    befreiungGreift ⟨2026, 12, 25⟩ (.kleinbetrieb .ja true true 8) = some .ja ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.kleinbetrieb .ja true true 9) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.kleinbetrieb .ja false true 8) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.kleinbetrieb .ja true false 8) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.fruehstueckspension 10 true) = some .ja ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.fruehstueckspension 11 true) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.fruehstueckspension 10 false) = some .nein := by decide

theorem uebrige_befreiungen :
    befreiungGreift ⟨2026, 12, 25⟩ (.omnibus true true true) = some .ja ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.omnibus true false true) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.schutzhuette .ja .ja .ja) = some .ja ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.schutzhuette .ja .nein .ja) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.buschenschank .ja .ja .ja) = some .ja ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.buschenschank .ja .ja .nein) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.automat true true) = some .ja ∧
    befreiungGreift ⟨2026, 12, 25⟩ (.automat false true) = some .nein ∧
    befreiungGreift ⟨2026, 12, 25⟩ .keiner = some .nein := by decide

/-- Kleines Café mit acht Plätzen: Gastgewerbe ohne Befähigungsnachweis; Mitnehmen allein ist kein Gastgewerbe. -/
theorem kleines_cafe_ohne_befaehigung :
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.kleinbetrieb .ja true true 8) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.kleinbetrieb .ja true true 9) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .nein) .keiner .nein = some .keinGastgewerbe ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .offen) .keiner .nein = some .offen ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.fruehstueckspension 4 true) .ja = some .nichtUnterGewO ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) .keiner .offen = some .offen := by decide

theorem gastgewerbe_nebenrechte :
    gastNebenrecht ⟨2026, 12, 25⟩ (.fahrzeugeEinstellen true) = some .nebenrecht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ (.fahrzeugeEinstellen false) = some .ausDieserStelleNicht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ .spieleHalten = some .nebenrecht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ (.pauschalreise true true true) = some .nebenrecht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ (.pauschalreise false true true) = some .ausDieserStelleNicht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ (.pauschalreise true false true) = some .ausDieserStelleNicht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ (.massage true false) = some .ausDieserStelleNicht ∧
    gastNebenrecht ⟨2026, 12, 25⟩ (.massage true true) = some .nebenrecht := by decide

theorem warenverkauf_nur_waehrend_der_betriebszeit :
    warenverkauf ⟨2026, 12, 25⟩ .geschenkartikel true (.gastgewerbe .ja) = some .nebenrecht ∧
    warenverkauf ⟨2026, 12, 25⟩ .geschenkartikel false (.gastgewerbe .ja) = some .ausDieserStelleNicht ∧
    warenverkauf ⟨2026, 12, 25⟩ .andere true (.gastgewerbe .ja) = some .ausDieserStelleNicht ∧
    warenverkauf ⟨2026, 12, 25⟩ .reisebedarf true (.gastgewerbe .nein) = some .ausDieserStelleNicht ∧
    warenverkauf ⟨2026, 12, 25⟩ .speisenGetraenkeProviant true (.baeckerOderFleischer .ja true) = some .nebenrecht ∧
    warenverkauf ⟨2026, 12, 25⟩ .speisenGetraenkeProviant true (.baeckerOderFleischer .ja false) = some .ausDieserStelleNicht ∧
    betriebsartAenderung ⟨2026, 12, 25⟩ true true = some .anmelden ∧
    betriebsartAenderung ⟨2026, 12, 25⟩ true false = some .anzeigen ∧
    betriebsartAenderung ⟨2026, 12, 25⟩ false true = some .anzeigen := by decide

theorem ausstattungspflicht_ab_neun_plaetzen :
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .verabreichungNachAbs1Z2 8 = some false ∧
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .verabreichungNachAbs1Z2 9 = some true ∧
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .schutzhuetteZ2 9 = some true ∧
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .omnibusZ1 50 = some false ∧
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .automatZ6 50 = some false ∧
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .kleinbetriebZ3 50 = some false ∧
    ausstattungspflichtGilt ⟨2026, 12, 25⟩ .sonstigerGastgewerbebetrieb 0 = some true ∧
    ausstattungspflichtErfuellt ⟨2026, 12, 25⟩ .pensionZ4 9 .ja .nein = some .nein ∧
    ausstattungspflichtErfuellt ⟨2026, 12, 25⟩ .pensionZ4 8 .ja .nein = none ∧
    abweichungZulassbar ⟨2026, 12, 25⟩ false .ja = some .nein ∧ abweichungZulassbar ⟨2026, 12, 25⟩ true .ja = some .ja ∧
    massnahmenAuftragbar ⟨2026, 12, 25⟩ .ja true = some .ja ∧ massnahmenAuftragbar ⟨2026, 12, 25⟩ .ja false = some .nein ∧
    getrennteLeistungenSindGastgewerbe ⟨2026, 12, 25⟩ .ja 2 true true = some .ja ∧
    getrennteLeistungenSindGastgewerbe ⟨2026, 12, 25⟩ .ja 1 true true = some .nein ∧
    getrennteLeistungenSindGastgewerbe ⟨2026, 12, 25⟩ .ja 2 false true = some .nein ∧
    getrennteLeistungenSindGastgewerbe ⟨2026, 12, 25⟩ .ja 2 true false = some .nein := by decide

/-- Beispielkarte: Bier 0,5 l um 4,00 Euro (8,00 je Liter); Soda 0,25 l um 2,00 (8,00), Saft 0,5 l um 4,10 (8,20). -/
def karte (saftCent : Nat) : List Getraenk :=
  [⟨0, 400, 500, true, true, false, false⟩, ⟨1, 200, 250, false, true, false, true⟩, ⟨2, saftCent, 500, false, true, false, true⟩,
   ⟨3, 100, 500, true, true, true, false⟩]

theorem zwei_guenstige_alkoholfreie_je_liter :
    preisbefund ⟨2026, 12, 25⟩ (karte 400) = some .erfuellt ∧
    preisbefund ⟨2026, 12, 25⟩ (karte 401) = some .verletzt ∧
    guenstigeGekennzeichnet ⟨2026, 12, 25⟩ (karte 400) = some true ∧
    preisbefund ⟨2026, 12, 25⟩ [⟨0, 200, 250, false, true, false, true⟩] = some .keinAlkohol ∧
    preisbefund ⟨2026, 12, 25⟩ [⟨0, 200, 250, true, true, true, false⟩] = some .keinVergleichsgetraenk ∧
    preisbefund ⟨2026, 12, 25⟩ [⟨0, 400, 500, true, true, false, false⟩, ⟨1, 100, 500, false, true, false, false⟩,
      ⟨1, 100, 250, false, true, false, false⟩] = some .verletzt ∧
    guenstigeGekennzeichnet ⟨2026, 12, 25⟩ (karte 401) = none ∧
    alkoholfreiAufVerlangenPflicht ⟨2026, 12, 25⟩ true true = some true ∧
    alkoholfreiAufVerlangenPflicht ⟨2026, 12, 25⟩ false true = some false ∧
    alkoholAusschankVerboten ⟨2026, 12, 25⟩ true .ja .nein .nein .ja = some .ja ∧
    alkoholAusschankVerboten ⟨2026, 12, 25⟩ false .ja .nein .nein .ja = some .nein ∧
    alkoholAusschankVerboten ⟨2026, 12, 25⟩ true .nein .nein .nein .ja = some .nein ∧
    alkoholAusschankVerboten ⟨2026, 12, 25⟩ true .nein .nein .ja .nein = some .nein := by decide +kernel

theorem grillhuhn_vor_dem_supermarkt :
    grillhuhnAnzeigeEntfaellt ⟨2026, 12, 25⟩ true true = some .keineAnzeigeNoetig ∧
    grillhuhnAnzeigeEntfaellt ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNicht ∧
    grillhuhnAnzeigeEntfaellt ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNicht := by decide

/-- Je Ziffer des § 111 Abs 2: Die Befreiung wirkt für die genannte Tätigkeit, für eine nicht genannte nicht (Beherbergung im Kleinbetrieb, im
    Omnibus, am Automaten und im Buschenschank braucht den Befähigungsnachweis). -/
theorem befreiung_nur_fuer_die_genannte_taetigkeit :
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.omnibus true true true) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.omnibus true true true) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.schutzhuette .ja .ja .ja) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.schutzhuette .ja .ja .ja) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.kleinbetrieb .ja true true 8) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.kleinbetrieb .ja true true 8) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.kleinbetrieb .offen true true 8) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.fruehstueckspension 10 true) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.fruehstueckspension 10 true) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.buschenschank .ja .ja .ja) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.buschenschank .ja .ja .ja) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.automat true true) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) (.automat true true) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.beherbergung .ja) .keiner .nein = some .gastgewerbeMitBefaehigungsnachweis := by decide

/-- Vor dem Stand des Jugendschutzmodells gibt es keine Antwort. -/
theorem abgabe_vor_dem_stand_unbekannt :
    alkoholAbgabeVerboten ⟨2026, 12, 2⟩ .wien 16 .bierWein = none ∧ (alkoholAbgabeVerboten ⟨2026, 12, 3⟩ .wien 16 .bierWein).isSome = true ∧
    alkoholAbgabeVerboten ⟨2026, 12, 3⟩ .tirol 16 .bierWein = none ∧ (alkoholAbgabeVerboten ⟨2026, 12, 4⟩ .tirol 16 .bierWein).isSome = true ∧
    alkoholAbgabeVerboten ⟨2018, 6, 1⟩ .wien 16 .bierWein = none := by decide +kernel

/-- Bier an 16-Jährige in Wien ist erlaubt, Schnaps nicht. -/
theorem abgabe_folgt_dem_landesjugendschutz :
    alkoholAbgabeVerboten ⟨2026, 12, 25⟩ .wien 16 .bierWein = some false ∧
    alkoholAbgabeVerboten ⟨2026, 12, 25⟩ .wien 16 .spirituose = some true ∧
    alkoholAbgabeVerboten ⟨2026, 12, 25⟩ .wien 15 .bierWein = some true := by decide +kernel

/-- Die E-ID genügt erst seit 30. Oktober 2026. -/
theorem eid_erst_seit_oktober_2026 :
    altersfeststellungGenuegt ⟨2026, 10, 29⟩ .eIdEingerichtet = some false ∧
    altersfeststellungGenuegt ⟨2026, 10, 30⟩ .eIdEingerichtet = some true ∧
    altersfeststellungGenuegt ⟨2026, 10, 29⟩ .amtlicherLichtbildausweisVerlangt = some true ∧
    altersfeststellungGenuegt ⟨2026, 12, 25⟩ (.jugendkarteVerlangt false) = some false ∧
    altersfeststellungGenuegt ⟨2026, 12, 25⟩ (.jugendkarteVerlangt true) = some true ∧
    altersfeststellungGenuegt ⟨2026, 12, 25⟩ .nichts = some false ∧
    aushangGenuegt ⟨2026, 12, 25⟩ true true true = some true ∧ aushangGenuegt ⟨2026, 12, 25⟩ true true false = some false := by decide

theorem ausschank_und_kennzeichnung_randfaelle :
    preisbefund ⟨2026, 12, 25⟩ [⟨0, 400, 500, true, true, false, false⟩, ⟨1, 500, 500, false, true, false, false⟩] = some .verletzt ∧
    guenstigeGekennzeichnet ⟨2026, 12, 25⟩ [⟨0, 400, 500, true, true, false, false⟩, ⟨1, 100, 500, false, true, false, true⟩,
      ⟨2, 100, 500, false, true, false, false⟩] = some false ∧
    alkoholAusschankVerboten ⟨2026, 12, 25⟩ true .nein .ja .nein .ja = some .ja ∧
    alkoholAusschankVerboten ⟨2026, 12, 25⟩ true .nein .nein .ja .ja = some .ja := by decide +kernel

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem gastgewerbe_fassungsgrenzen_gewo5 :
    (befreiungGreift ⟨2017, 7, 17⟩ (.kleinbetrieb .ja true true 8)).isSome = false ∧ (befreiungGreift ⟨2017, 7, 18⟩ (.kleinbetrieb .ja true true 8)).isSome = true ∧
    (gastNebenrecht ⟨2017, 7, 17⟩ (.fahrzeugeEinstellen true)).isSome = false ∧ (gastNebenrecht ⟨2017, 7, 18⟩ (.fahrzeugeEinstellen true)).isSome = true ∧
    (warenverkauf ⟨2017, 7, 17⟩ .geschenkartikel true (.gastgewerbe .ja)).isSome = false ∧ (warenverkauf ⟨2017, 7, 18⟩ .geschenkartikel true (.gastgewerbe .ja)).isSome = true ∧
    (betriebsartAenderung ⟨2017, 7, 17⟩ true true).isSome = false ∧ (betriebsartAenderung ⟨2017, 7, 18⟩ true true).isSome = true ∧
    (getrennteLeistungenSindGastgewerbe ⟨2013, 7, 31⟩ .ja 2 true true).isSome = false ∧ (getrennteLeistungenSindGastgewerbe ⟨2013, 8, 1⟩ .ja 2 true true).isSome = true ∧
    (ausstattungspflichtGilt ⟨2013, 7, 31⟩ .verabreichungNachAbs1Z2 8).isSome = false ∧ (ausstattungspflichtGilt ⟨2013, 8, 1⟩ .verabreichungNachAbs1Z2 8).isSome = true ∧
    (abweichungZulassbar ⟨2013, 7, 31⟩ false .ja).isSome = false ∧ (abweichungZulassbar ⟨2013, 8, 1⟩ false .ja).isSome = true ∧
    (massnahmenAuftragbar ⟨2013, 7, 31⟩ .ja true).isSome = false ∧ (massnahmenAuftragbar ⟨2013, 8, 1⟩ .ja true).isSome = true ∧
    (preisbefund ⟨2013, 7, 31⟩ (karte 400)).isSome = false ∧ (preisbefund ⟨2013, 8, 1⟩ (karte 400)).isSome = true ∧
    (alkoholfreiAufVerlangenPflicht ⟨2013, 7, 31⟩ true true).isSome = false ∧ (alkoholfreiAufVerlangenPflicht ⟨2013, 8, 1⟩ true true).isSome = true ∧
    (alkoholAusschankVerboten ⟨2013, 7, 31⟩ true .ja .nein .nein .ja).isSome = false ∧ (alkoholAusschankVerboten ⟨2013, 8, 1⟩ true .ja .nein .nein .ja).isSome = true ∧
    (grillhuhnAnzeigeEntfaellt ⟨2013, 7, 31⟩ true true).isSome = false ∧ (grillhuhnAnzeigeEntfaellt ⟨2013, 8, 1⟩ true true).isSome = true ∧
    (altersfeststellungGenuegt ⟨2008, 2, 26⟩ .eIdEingerichtet).isSome = false ∧ (altersfeststellungGenuegt ⟨2008, 2, 27⟩ .eIdEingerichtet).isSome = true ∧
    (aushangGenuegt ⟨2008, 2, 26⟩ true true true).isSome = false ∧ (aushangGenuegt ⟨2008, 2, 27⟩ true true true).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Gastgewerbe111
