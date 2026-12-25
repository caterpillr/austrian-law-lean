import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Tätigkeiten außerhalb der Betriebsstätte, Versandhandel, Automaten und ausländische Anbieter (§§ 50 bis 52 und 62 Abs 8 GewO 1994)

Ein Gewerbetreibender darf manches auch außerhalb seiner Räume tun (etwa liefern oder auf Messen verkaufen), anderes gar nicht (etwa Arzneimittel versenden oder aus Automaten verkaufen). Ausländische
Betriebe dürfen bestellte Arbeiten unter Bedingungen in Österreich ausführen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 50 (`NOR40140944`) und § 51 (`NOR40140945`) seit 14. September 2012,
§ 51a (`NOR40169897`) seit 30. Juni 2015, § 52 (`NOR40194275`) seit 18. Juli 2017, § 62 (`NOR40247749`) seit 1. Jänner 2025. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.
Für die Vorfassungen: § 46 bis 31. Juli 2002 (`NOR12082299`).

Zitate:
* **§ 50 GewO** (`NOR40140944`):
  * § 50 Abs 1 Satz 1: „Gewerbetreibende dürfen insbesondere, soweit gesetzlich nicht anderes bestimmt ist, im Rahmen ihres Gewerbes“
  * § 50 Abs 1 Z 1: „Waren, Roh- und Hilfsstoffe und Betriebsmittel überall einkaufen und einsammeln;“
  * § 50 Abs 1 Z 2: „Waren auf Bestellung überallhin liefern;“
  * § 50 Abs 1 Z 3: „bestellte Arbeiten überall verrichten;“
  * § 50 Abs 1 Z 4: „Tätigkeiten des Gewerbes, die ihrer Natur nach nur außerhalb von Betriebsstätten vorgenommen werden können, überall verrichten;“
  * § 50 Abs 1 Z 5: „nach Maßgabe der Bestimmungen der §§ 54 bis 62 Personen zum Zwecke des Sammelns von Bestellungen aufsuchen und Bestellungen entgegennehmen, in den Fällen des § 55 Abs. 2 zweiter Satz und Abs. 3 die dort bezeichneten Waren auch schon bei der Entgegennahme der Bestellung ausfolgen;“
  * § 50 Abs 1 Z 6: „Waren für andere als Privatpersonen (§ 57 Abs. 1) in geschlossenen Räumlichkeiten ausstellen, verkaufen oder Bestellungen entgegennehmen, wenn nur mittels an bestimmte Personen gerichteter Einladungen zum Besuch der Ausstellung aufgefordert wird;“
  * § 50 Abs 1 Z 7: „auf Märkten und marktähnlichen Veranstaltungen nach Maßgabe der §§ 286 ff. Waren verkaufen und Bestellungen entgegennehmen;“
  * § 50 Abs 1 Z 8: „auf Messen und messeähnlichen Veranstaltungen im Rahmen der einschlägigen Bestimmungen Waren verkaufen, Bestellungen entgegennehmen und Kostproben verabreichen oder ausschenken;“
  * § 50 Abs 1 Z 9: „unentgeltlich Kostproben in den zum Verkauf bestimmten Räumen eines anderen Gewerbetreibenden verabreichen oder ausschenken, sofern letzterer zum Verkauf der betreffenden Waren berechtigt ist;“
  * § 50 Abs 1 Z 10: „bei Festen, sportlichen Veranstaltungen, Landesausstellungen oder sonstigen Anlässen, die mit größeren Ansammlungen von Menschen verbunden sind, den Kleinverkauf von Lebensmitteln, Nahrungsergänzungsmitteln und sonstigen Waren, die zu diesen Gelegenheiten üblicherweise angeboten werden, vorübergehend ausüben, jedoch nicht im Umherziehen von Ort zu Ort oder von Haus zu Haus;“
  * § 50 Abs 1 Z 11: „vorübergehend aus Anlaß einzelner besonderer Gelegenheiten (Volksfeste, Wohltätigkeitsveranstaltungen, Ausstellungen, Märkte, Sportveranstaltungen, größere Baustellen u. dgl.) außerhalb der Betriebsräume und allfälligen sonstigen Betriebsflächen des Standortes ihres Gastgewerbes Speisen verabreichen und Getränke ausschenken.“
  * § 50 Abs 2 Satz 1: „Der Versandhandel mit Giften, Arzneimitteln, Heilbehelfen (ausgenommen Kontaktlinsen), Waffen und Munition sowie pyrotechnischen Artikeln an Letztverbraucher ist unzulässig.“
  * § 50 Abs 2 Satz 2: „Dieses Verbot gilt auch für den Absatz von aus eigener Erzeugung stammenden Waren oder von zugekauften Waren in der Art des Versandhandels an Letztverbraucher.“
  * § 50 Abs 3 Satz 1: „Der Bundesminister für wirtschaftliche Angelegenheiten hat, wenn es Gründe der öffentlichen Sicherheit erfordern, im Einvernehmen mit dem Bundesminister für Inneres, wenn es Gründe der Volksgesundheit oder des Konsumentenschutzes erfordern, im Einvernehmen mit dem Bundesminister für Gesundheit, Sport und Konsumentenschutz, wenn es Gründe des Jugendschutzes erfordern, im Einvernehmen mit dem Bundesminister für Umwelt, Jugend und Familie, oder wenn es – neben den Fällen des Abs. 2 – wegen der besonderen Gefahr einer Irreführung oder Benachteiligung der Bevölkerung erforderlich ist, mit Verordnung auch weitere Waren zu bezeichnen, hinsichtlich derer der Versandhandel an Letztverbraucher unzulässig ist.“
  * § 50 Abs 3 Satz 2: „Ein solches Verbot gilt auch für den Absatz von aus eigener Erzeugung stammenden Waren oder von zugekauften Waren in der Art des Versandhandels an Letztverbraucher.“
  * § 50 Abs 4: „Als Gifte im Sinne des Abs. 2 sowie der §§ 57 Abs. 1, 104 und 116 gelten Stoffe und Zubereitungen, die nach den Vorschriften des Chemikaliengesetzes 1996, BGBl. I Nr. 53/1997, als sehr giftig oder giftig einzustufen sind.“
* **§ 51 GewO** (`NOR40140945`):
  * § 51 Abs 1 Satz 1: „Ausländische natürliche Personen und sonstige ausländische Rechtsträger, die im Gebiet eines Mitgliedstaates des WTO-Abkommes, BGBl. Nr. 1/1995, eine Tätigkeit befugt ausüben, auf die die Bestimmungen dieses Bundesgesetzes anzuwenden wären, dürfen bestellte gewerbliche Tätigkeiten im Inland unter den gleichen Voraussetzungen, wie sie Inländer erfüllen müssen, ausführen, wenn“
  * § 51 Abs 1 Z 1 lit a: „die betreffende natürliche Person die Staatsangehörigkeit eines Mitgliedstaates des WTO-Abkommens besitzt oder in einem WTO-Mitgliedstaat im Sinne des Artikels XXVIII lit. k des Allgemeinen Abkommens über den Handel mit Dienstleistungen (GATS), kundgemacht im Anhang 1B des WTO-Abkommens, daueraufenthaltsberechtigt ist oder“
  * § 51 Abs 1 Z 1 lit b: „der betreffende sonstige ausländische Rechtsträger seinen Sitz oder eine Niederlassung in einem Mitgliedstaat des WTO-Abkommens hat und“
  * § 51 Abs 1 Z 2: „hinsichtlich der Ausführung der betreffenden Tätigkeit durch natürliche Personen im Inland in der Liste spezifischer Bindungen (Verpflichtungsliste) des GATS eine Marktzutrittsverpflichtung eingegangen wurde und die Bestimmungen, Beschränkungen und Bedingungen, die in der Verpflichtungsliste festgelegt sind, erfüllt sind.“
  * § 51 Abs 2 Satz 1: „Ausländische natürliche Personen und sonstige ausländische Rechtsträger, die eine Tätigkeit im Ausland befugt ausüben, auf die die Bestimmungen dieses Bundesgesetzes anzuwenden wären, und die die Voraussetzungen gemäß Abs. 1 Z 1 lit. a oder b nicht erfüllen, dürfen bestellte gewerbliche Tätigkeiten im Inland unter den gleichen Voraussetzungen, wie sie Inländer erfüllen müssen, ausführen, wenn sie durch Bescheid des Landeshauptmannes mit Rechtsträgern gemäß Abs. 1 Z 1 gleichgestellt wurden.“
  * § 51 Abs 2 Satz 2: „Die Gleichstellung ist auszusprechen, wenn nachgewiesen wird, daß die Ausführung der Tätigkeit durch den Gleichstellungswerber im volkswirtschaftlichen Interesse liegt und nicht den sonstigen öffentlichen Interessen zuwiderläuft.“
  * § 51 Abs 2 Satz 3: „Die Gleichstellung darf weiters nur insoweit ausgesprochen werden, als die Ausführung der betreffenden Tätigkeit durch natürliche Personen im Inland nach Abs. 1 Z 2 zulässig wäre.“
  * § 51 Abs 3 Satz 1: „Der Bundesminister für wirtschaftliche Angelegenheiten hat die Ausführung der Tätigkeiten zu verbieten, wenn einer der im § 87 Abs. 1 angeführten Entziehungsgründe oder der im § 85 Z 2 angeführte Endigungsgrund auf den zur Ausführung der Tätigkeiten Berechtigten zutrifft.“
  * § 51 Abs 3 Satz 2: „Zuwiderhandlungen gegen dieses Verbot sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“
* **§ 51a GewO** (`NOR40169897`):
  * § 51a Abs 1: „Ausländer italienischer Staatsangehörigkeit, die mit dem Sitz in der Region Trentino-Südtirol befugt Tätigkeiten ausüben, auf die die Bestimmungen dieses Bundesgesetzes anzuwenden wären, dürfen bestellte gewerbliche Arbeiten in den Bundesländern Tirol und Vorarlberg unter der Voraussetzung ausführen, daß österreichischen Staatsangehörigen, die mit dem Sitz in den Bundesländern Tirol und Vorarlberg Gewerbe ausüben, dasselbe Recht eingeräumt wird.“
  * § 51a Abs 2: „Abs. 1 gilt nicht für Tätigkeiten, die dem Rauchfangkehrergewerbe, soweit dieses sicherheitsrelevante Tätigkeiten nach § 120 Abs. 1 zweiter Satz umfasst, dem Waffengewerbe, dem Gewerbe der Sprengungsunternehmen, dem Gewerbe der Versteigerung beweglicher Sachen oder dem Gewerbe der Errichtung von Alarmanlagen vorbehalten sind.“
  * § 51a Abs 3: „Abs. 1 gilt auch für andere Rechtsträger als natürliche Personen, die mit dem Sitz in der Region Trentino-Südtirol befugt Tätigkeiten ausüben, auf die die Bestimmungen dieses Bundesgesetzes anzuwenden wären.“
* **§ 52 GewO** (`NOR40194275`):
  * § 52 Abs 1 Satz 1: „Die Ausübung gewerblicher Tätigkeiten mittels Automaten, die für die Selbstbedienung durch Kunden bestimmt sind, unterliegt nicht dem § 46 Abs. 1 bis 3, jedoch haben die Gewerbetreibenden die Aufstellung derartiger Automaten außerhalb des Standortes und außerhalb einer gemäß § 46 Abs. 3 geführten Betriebsstätte der Bezirksverwaltungsbehörde vorher anzuzeigen.“
  * § 52 Abs 1 Satz 2: „Die Abgabe von Betriebsstoffen an Kraftfahrer im Betrieb von Zapfstellen gemäß § 157, ausgenommen Stromtankstellen, gilt jedenfalls als Betriebsstätte.“
  * § 52 Abs 2: „Der Verkauf von Arzneimitteln sowie Heilbehelfen durch Automaten, ferner der Ausschank und der Verkauf von alkoholischen Getränken außerhalb der Betriebsräume durch Automaten ist verboten.“
  * § 52 Abs 3: „Der Bundesminister für wirtschaftliche Angelegenheiten hat, soweit es aus Gründen der öffentlichen Sicherheit, der Volksgesundheit oder des Jugendschutzes erforderlich ist, mit Verordnung zu bestimmen, daß auch andere als die im Abs. 2 genannten gewerblichen Tätigkeiten nicht oder nur unter bestimmten Voraussetzungen mittels Automaten ausgeübt, insbesondere daß bestimmte Waren nicht oder nur unter bestimmten Voraussetzungen mittels Automaten verkauft oder verabreicht werden dürfen.“
  * § 52 Abs 4 Satz 1: „Soweit dies zum Schutz von unmündigen Minderjährigen vor unüberlegten Geldausgaben oder vor den Gefahren des Straßenverkehrs erforderlich ist, kann die Gemeinde durch Verordnung die Ausübung gewerblicher Tätigkeiten mittels Automaten, die erfahrungsgemäß besonders auf die Inanspruchnahme durch unmündige Minderjährige ausgerichtet sind,“
  * § 52 Abs 4 Z 1: „im näheren Umkreis von Schulen, die von unmündigen Minderjährigen besucht werden,“
  * § 52 Abs 4 Z 2: „bei Aufnahmestellen des öffentlichen Verkehrs, die erfahrungsgemäß viel von unmündigen Minderjährigen auf dem Wege zur oder von der Schule benützt werden,“
  * § 52 Abs 4 Z 3: „bei Schulbushaltestellen, die von unmündigen Minderjährigen benützt werden,“
  * § 52 Abs 4 Z 4: „auf Plätzen oder in Räumen, die erfahrungsgemäß viel von unmündigen Minderjährigen besucht werden, oder“
  * § 52 Abs 4 Z 5: „im näheren Umkreis der in Z 4 angeführten Plätze und Räume untersagen.“
* **§ 62 Abs 8 GewO** (`NOR40247749`):
  * § 62 Abs 8 Satz 1: „Soweit Staatsverträge nicht anderes vorsehen, dürfen von den im § 51 angeführten natürlichen und juristischen Personen und sonstigen ausländischen Rechtsträgern Bestellungen im Inland nur unter Einhaltung der sinngemäß anzuwendenden §§ 54 bis 61 gesammelt oder entgegengenommen werden.“
  * § 62 Abs 8 Satz 2: „Die Abs. 1 bis 4 gelten in diesem Fall nur für Personen, die über keine Legitimationskarte im Sinne des Art. 10 der Internationalen Konvention zur Vereinfachung der Zollformalitäten, BGBl. Nr. 85/1925, verfügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 50‘ 19, ‚§ 52‘ 40 Treffer; VfGH ‚§ 50‘ 2, ‚§ 52‘ 6 Treffer; Justiz ‚§ 50‘ und ‚§ 52‘ keine Treffer. Volltext gelesen: Ra 2026/04/0008.

* **VwGH Ra 2016/04/0128** (Rechtssatz, 21. Dezember 2016, § 50 Abs 1 Z 11):
  Nur Gastgewerbetreibende, nur vorübergehend: ECLI:AT:VWGH:2016:RA2016040128.L01 »bezieht sich ausschließlich auf Gastgewerbetreibende«.
* **VwGH 2001/04/0213** (Rechtssätze, 14. September 2005, § 50 Abs 2; unter Berufung auf EuGH C-322/01 und C-497/03):
  Rezeptfreie Arzneimittel: ECLI:AT:VWGH:2005:2001040213.X01 »Artikel 30 EG dagegen nicht geltend gemacht werden kann, um ein absolutes Verbot des Versandhandels mit Arzneimitteln, die in dem betreffenden Mitgliedsstaat nicht verschreibungspflichtig sind, zu rechtfertigen«.
  Nahrungsergänzungsmittel: ECLI:AT:VWGH:2005:2001040213.X02 »dass die Republik Österreich dadurch gegen ihre Verpflichtung aus Artikel 28 EG verstoßen hat, dass sie im § 50 Abs. 2 der GewO (1994) ein Versandhandelsverbot für Nahrungsergänzungsmittel normiert hat«.
* **VfGH G74/01** (21. Juni 2001, Versandhandelsverbot für Verzehrprodukte in einer Vorfassung des § 50 Abs 2):
  Verfassungsrechtlich nicht beanstandet: ECLI:AT:VFGH:2001:G74.2001 »Abweisung des Antrags auf Aufhebung des Wortes "Verzehrprodukten," in §50 Abs2 GewO 1994 idF BGBl. I 63/1997«.
  Unionsrechtlich hat der EuGH später (2004, C-497/03) zum Verbot für Nahrungsergänzungsmittel anders entschieden; sie stehen heute nicht mehr in § 50 Abs 2.
* **VwGH Ra 2026/04/0008** (Rechtssatz, 15. April 2026, § 52 Abs 2):
  Ein Betriebsraum ist keine weitere Betriebsstätte: ECLI:AT:VWGH:2026:RA2026040008.L09 »kann nicht mit dem Begriff einer "weiteren Betriebsstätte" im Sinne des § 46 GewO 1994 gleichgesetzt werden«.
  Daran ändert auch die Anzeige als Betriebsstätte nichts: ECLI:AT:VWGH:2026:RA2026040008.L11 »nichts an der von § 52 Abs. 2 GewO 1994 fokussierten Gefahrengeneigtheit«.
* **VwGH Ra 2026/04/0110** (Rechtssatz, 25. September 2026, § 52 Abs 2):
  Ein reiner Automatenraum ohne Personal ist kein Betriebsraum: ECLI:AT:VWGH:2026:RA2026040110.L04 »Es ist auszuschließen, dass der Gesetzgeber mit dem Begriff eines Betriebsraums«.
* **VfGH V106/95** (26. Juni 1996, § 52 Abs 4 der Vorfassung GewO 1973):
  Die Gemeinde darf bei Haltestellen keinen Umkreis sperren: ECLI:AT:VFGH:1996:V106.1995 »nicht jedoch im näheren Umkreis davon«.
* **VfGH V34/11** (19. September 2011, § 52 Abs 4 Z 2):
  Das Erfordernis muss bei jeder erfassten Haltestelle erfüllt sein: ECLI:AT:VFGH:2011:V34.2011 »Für die Gesetzwidrigkeit der Verordnungsstelle genügt es bereits«.

## Spannungen

### Das Versandverbot für Arzneimittel unterscheidet nicht nach Rezeptpflicht und Herkunft
**Art:** Unionsrecht

**Wortlaut:** § 50 Abs 2 (`NOR40140944`): „Der Versandhandel mit Giften, Arzneimitteln, Heilbehelfen (ausgenommen Kontaktlinsen), Waffen und Munition sowie pyrotechnischen Artikeln an Letztverbraucher ist unzulässig.“

**Rechtsprechung:** EuGH, 11. Dezember 2003, C-322/01 (CELEX 62001CJ0322), Tenor 1 b: Ein absolutes Verbot des Versandhandels mit nicht verschreibungspflichtigen Arzneimitteln ist nicht nach Art 30 EG (heute Art 36 AEUV) zu rechtfertigen.
Der VwGH wendet das auf § 50 Abs 2 an: ECLI:AT:VWGH:2005:2001040213.X01 »Artikel 30 EG dagegen nicht geltend gemacht werden kann, um ein absolutes Verbot des Versandhandels mit Arzneimitteln, die in dem betreffenden Mitgliedsstaat nicht verschreibungspflichtig sind, zu rechtfertigen«.

**Modell:** `versand50` gibt für rezeptfreie Arzneimittel aus einem anderen EU- oder EWR-Staat `unionsrecht` (ob die Abgabe zulässig ist, richtet sich nach § 59 Abs 9 AMG, `AMG.Abgabe`), aus sonstigen Staaten `offen`, im reinen Inlandsfall bleibt es beim Wortlaut.

### Ein Verweis auf einen aufgehobenen Paragraphen
**Art:** Novelle

**Wortlaut:** § 50 Abs 1 Z 5 (`NOR40140944`) nennt ‚die Fälle des § 55 Abs. 2 zweiter Satz und Abs. 3‘. § 55 ist seit 1. August 2002 nicht mehr im Gesetz.

**Modell:** `erlaubt50` gibt für das Ausfolgen bei der Bestellung `offen`.

### Die Automaten-Anzeige verweist auf die Ausnahmen statt auf die angezeigte Betriebsstätte
**Art:** Novelle

**Wortlaut:** § 52 Abs 1 Satz 1 spricht von der ‚gemäß § 46 Abs. 3 geführten Betriebsstätte‘. Bis 31. Juli 2002 begründete § 46 Abs 3 (`NOR12082299`) das Recht zur Ausübung in einer weiteren Betriebsstätte durch Anzeige;
seither ist § 46 Abs 3 die Liste der Ausnahmen von der Anzeige, und die angezeigte Betriebsstätte steht in § 46 Abs 2.

**Modell:** `automatAnzeigePflichtig` rechnet den Wortlaut und die Lesart mit § 46 Abs 2 und gibt nur dort ja oder nein, wo beide gleich antworten.

## Befunde

* **Versandhandel mit Arzneimitteln, Waffen und Feuerwerk an Endkunden ist Gewerbetreibenden verboten (`versand_verboten`).** Bei rezeptfreien Arzneimitteln aus dem EU-Ausland geht das Unionsrecht vor (`versand_aus_dem_ausland`). Kontaktlinsen sind ausgenommen; aus Automaten dürfen sie nach § 52 Abs 2 trotzdem nicht verkauft werden
  (`linsen_im_automaten`).
* **Alkohol aus dem Automaten vor dem Geschäft ist verboten, im Betriebsraum nicht nach dieser Regel (`alkoholautomat`).**
* **Die Gemeinde kann nur bestimmte Orte sperren (`gemeinde_nur_genannte_orte`).** Bei Haltestellen nur an ihnen, nicht im Umkreis.
* **Ausländische Betriebe aus WTO-Staaten dürfen bestellte Arbeiten ausführen, wenn Österreich den Marktzutritt zugesagt hat (`wto_drei_bedingungen`).**

## Annahmen

* Für EU-, EWR- und Schweizer Anbieter gelten die §§ 373a ff (Paket 10); das Modell gibt für sie keine Antwort nach § 51.
* `einvernehmen50` und die Waren- und Ortsangaben ohne Datum rechnen die Regel der gelesenen Fassung.
* Ob Voraussetzungen wie ‚im Rahmen der Marktbestimmungen‘ erfüllt sind, ist Eingabe.
* Das EuGH-Urteil betraf den Versand durch eine Apotheke aus einem anderen Mitgliedstaat. Für die Schweiz und andere Staaten außerhalb von EU und EWR gibt das Modell `offen`.

## Nicht modelliert

* @nicht-modelliert 10007517/p52/abs3: Verordnungsauftrag für weitere Verbote; ob eine Verordnung die Ware erfasst, ist Eingabe (`automatVerboten`, `andere`).
* @nicht-modelliert 10007517/p51/abs4: Die Bestimmungen des VI. Hauptstückes bleiben unberührt (kein eigener Rechtssatz; im RIS als zwei Sätze getrennt: ‚VI.‘ und ‚Hauptstückes‘).
* Das Verpflichtungsheft des GATS (Eingabe), die Verordnungen nach § 50 Abs 3 und § 52 Abs 3 (nicht nachgesehen; Eingaben) und das Arzneimittelgesetz (Fernabsatz durch Apotheken, § 59 Abs 9 und 10 AMG, `AMG.Abgabe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50 bis 52, § 62 Abs 8 GewO | `versand_verboten`, `versand_aus_dem_ausland`, `alkoholautomat`, `linsen_im_automaten`

namespace AustrianLawLean.GewO.AusserHaus50

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung50 : Datum := ⟨2012, 9, 14⟩
def fassung51 : Datum := ⟨2012, 9, 14⟩
def fassung51a : Datum := ⟨2015, 6, 30⟩
def fassung52 : Datum := ⟨2017, 7, 18⟩
def fassung62 : Datum := ⟨2025, 1, 1⟩

/-! ## § 50 Abs 1: elf Rechte außerhalb der Betriebsstätte -/

/-- Die Tätigkeit nach § 50 Abs 1, je mit den Merkmalen der Ziffer. -/
inductive Taetigkeit50 where
  /-- Z 1: einkaufen und einsammeln. -/
  | einkaufen
  /-- Z 2: liefern. -/
  | liefern (aufBestellung : Bool)
  /-- Z 3: Arbeiten verrichten. -/
  | arbeiten (bestellt : Bool)
  /-- Z 4: Tätigkeit, die ihrer Natur nach nur außerhalb möglich ist. -/
  | nurAussenMoeglich (nurAussen : Wertung)
  /-- Z 5: Bestellungen sammeln und entgegennehmen; `nachMassgabe`: nach den §§ 54 bis 62. -/
  | bestellungen (nachMassgabe : Wertung) (beiBestellungAusfolgen : Bool)
  /-- Z 6: Waren ausstellen und verkaufen für andere als Privatpersonen. -/
  | geschlosseneAusstellung (kundenSindPrivat geschlosseneRaeume nurPersoenlicheEinladungen : Bool)
  /-- Z 7: Märkte; `nachMarktrecht`: nach den §§ 286 ff. -/
  | markt (nachMarktrecht : Wertung)
  /-- Z 8: Messen, im Rahmen der einschlägigen Bestimmungen. -/
  | messe (imRahmen : Wertung)
  /-- Z 9: Kostproben in Verkaufsräumen eines anderen. -/
  | kostproben (unentgeltlich inVerkaufsraeumenEinesAnderen andererBerechtigt : Bool)
  /-- Z 10: Kleinverkauf bei Festen und ähnlichem. -/
  | festverkauf (anlassMitAnsammlung : Wertung) (waresUeblich : Wertung) (voruebergehend : Wertung) (imUmherziehen : Bool)
  /-- Z 11: Gastgewerbe bei besonderen Gelegenheiten. -/
  | gastgewerbeAussen (gastgewerbe : Bool) (besondereGelegenheit : Wertung) (voruebergehend : Wertung) (ausserhalbDesStandorts : Bool)
  deriving Repr

/-- Ob die Ziffer die Tätigkeit deckt. `nichtGedeckt` ist kein Verbot: die Aufzählung ist beispielhaft (‚insbesondere‘). -/
inductive Deckung where
  | gedeckt
  | nichtGedeckt
  | offen
  deriving DecidableEq, Repr

private def ausW (w : Wertung) : Deckung :=
  match w with | .ja => .gedeckt | .nein => .nichtGedeckt | .offen => .offen

private def alle (bs : Bool) (w : Wertung) : Deckung := if bs then ausW w else .nichtGedeckt

/-- **§ 50 Abs 1 Z 1 bis 11:** Deckt die jeweilige Ziffer die Tätigkeit? Außerhalb des Rahmens des Gewerbes oder mit abweichender Regel nicht
    bzw. offen.

    @key 10007517/p50/abs1/satz1
    @key 10007517/p50/abs1/z1
    @key 10007517/p50/abs1/z2
    @key 10007517/p50/abs1/z3
    @key 10007517/p50/abs1/z4
    @key 10007517/p50/abs1/z5
    @key 10007517/p50/abs1/z6
    @key 10007517/p50/abs1/z7
    @key 10007517/p50/abs1/z8
    @key 10007517/p50/abs1/z9
    @key 10007517/p50/abs1/z10
    @key 10007517/p50/abs1/z11 -/
def erlaubt50 (tag : Datum) (imRahmenDesGewerbes andereGesetzlicheRegel : Bool) (t : Taetigkeit50) : Option Deckung :=
  seit fassung50 tag (
    if imRahmenDesGewerbes = false then .nichtGedeckt
    else if andereGesetzlicheRegel then .offen
    else match t with
    | .einkaufen => .gedeckt
    | .liefern b => if b then .gedeckt else .nichtGedeckt
    | .arbeiten b => if b then .gedeckt else .nichtGedeckt
    | .nurAussenMoeglich w => ausW w
    | .bestellungen w ausfolgen => if ausfolgen then (if w = .nein then .nichtGedeckt else .offen) else ausW w
    | .geschlosseneAusstellung privat raeume einladung => alle (!privat && raeume && einladung) .ja
    | .markt w => ausW w
    | .messe w => ausW w
    | .kostproben u r b => alle (u && r && b) .ja
    | .festverkauf a w v umher => if umher then .nichtGedeckt else ausW (Wertung.und a (Wertung.und w v))
    | .gastgewerbeAussen g b v aussen => alle (g && aussen) (Wertung.und b v))

/-! ## § 50 Abs 2 bis 4: Versandhandel -/

/-- Woher die Sendung kommt. -/
inductive Sendung where
  | inland
  | ausAnderemEuEwrStaat
  | sonstGrenzueberschreitend
  deriving DecidableEq, Repr

/-- Die Waren des § 50 Abs 2; bei Giften die Einstufung nach dem ChemG 1996 als sehr giftig oder giftig (Abs 4). -/
inductive Versandware where
  | gift (sehrGiftigOderGiftig : Wertung)
  | arzneimittel (rezeptpflichtig : Bool) (sendung : Sendung)
  | heilbehelf (kontaktlinsen : Bool)
  | waffenOderMunition
  | pyrotechnik
  | andere (durchVerordnungNachAbs3 : Wertung)
  deriving Repr

/-- Wie abgesetzt wird. -/
inductive Absatzart where
  | versandhandel
  /-- Eigene Erzeugung oder Zukauf ‚in der Art des Versandhandels‘ (Abs 2 Satz 2). -/
  | inDerArtDesVersandhandels
  | anders
  deriving DecidableEq, Repr

/-- Ergebnis des Verbots. -/
inductive Versandverbot where
  | unzulaessig
  /-- § 50 Abs 2 und 3 verbieten das nicht. -/
  | nichtVerboten
  /-- Der Wortlaut verbietet es, das Unionsrecht lässt ein absolutes Verbot nicht zu (EuGH C-322/01). -/
  | unionsrecht
  | offen
  deriving DecidableEq, Repr

private def ausWv (w : Wertung) : Versandverbot :=
  match w with | .ja => .unzulaessig | .nein => .nichtVerboten | .offen => .offen

/-- **§ 50 Abs 2 bis 4:** Ist der Absatz dieser Ware an Letztverbraucher verboten? Nur Versandhandel oder seine Art, nur an Letztverbraucher.

    @key 10007517/p50/abs2/satz1
    @key 10007517/p50/abs2/satz2
    @key 10007517/p50/abs3/satz2
    @key 10007517/p50/abs4 -/
def versand50 (tag : Datum) (w : Versandware) (art : Absatzart) (anLetztverbraucher : Bool) : Option Versandverbot :=
  seit fassung50 tag (
    if art = .anders ∨ anLetztverbraucher = false then .nichtVerboten
    else match w with
    | .gift g => ausWv g
    | .arzneimittel rp s => if rp then .unzulaessig else match s with
      | .inland => .unzulaessig
      | .ausAnderemEuEwrStaat => .unionsrecht
      | .sonstGrenzueberschreitend => .offen
    | .heilbehelf k => if k then .nichtVerboten else .unzulaessig
    | .waffenOderMunition => .unzulaessig
    | .pyrotechnik => .unzulaessig
    | .andere v => ausWv v)

/-- Der Grund einer Verordnung nach § 50 Abs 3. -/
inductive Grund50 where
  | oeffentlicheSicherheit
  | volksgesundheit
  | konsumentenschutz
  | jugendschutz
  | irrefuehrungOderBenachteiligung
  deriving DecidableEq, Repr

/-- Mit wem die Verordnung im Einvernehmen zu erlassen ist (Ressortnamen wie im Text). -/
inductive Einvernehmen where
  | inneres
  | gesundheitSportKonsumentenschutz
  | umweltJugendFamilie
  | keines
  deriving DecidableEq, Repr

/-- **§ 50 Abs 3 Satz 1:** Wer bei welchem Grund mitwirkt.

    @key 10007517/p50/abs3/satz1 -/
def einvernehmen50 : Grund50 → Einvernehmen
  | .oeffentlicheSicherheit => .inneres
  | .volksgesundheit | .konsumentenschutz => .gesundheitSportKonsumentenschutz
  | .jugendschutz => .umweltJugendFamilie
  | .irrefuehrungOderBenachteiligung => .keines

/-! ## § 52: Automaten -/

/-- Wo ein Selbstbedienungsautomat steht. -/
inductive Automatenort where
  | standort
  /-- Weitere Betriebsstätte, die nach § 46 Abs 2 angezeigt ist. -/
  | angezeigteWeitereBetriebsstaette
  /-- Messe oder Lager nach § 46 Abs 3. -/
  | ausnahmeDesP46Abs3
  | anderswo
  deriving DecidableEq, Repr

/-- **§ 52 Abs 1 Satz 1:** Ist die Aufstellung vorher anzuzeigen? Der Wortlaut nimmt Standort und ‚gemäß § 46 Abs. 3 geführte Betriebsstätte‘ aus; die
    verschobene Verweisung meint nach der Vorfassung die angezeigte Betriebsstätte. Ja oder nein nur, wo beide Lesarten gleich sind.

    @key 10007517/p52/abs1/satz1 -/
def automatAnzeigePflichtig (tag : Datum) (o : Automatenort) : Option Wertung :=
  seit fassung52 tag (match o with
    | .standort => .nein
    | .angezeigteWeitereBetriebsstaette => .offen
    | .ausnahmeDesP46Abs3 => .offen
    | .anderswo => .ja)

/-- **§ 52 Abs 1 Satz 2:** Gilt die Abgabe an Zapfstellen als Betriebsstätte? Für Stromtankstellen sagt der Satz nichts.

    @key 10007517/p52/abs1/satz2 -/
def zapfstelleIstBetriebsstaette (tag : Datum) (stromtankstelle : Bool) : Option Wertung :=
  seit fassung52 tag (if stromtankstelle then .offen else .ja)

/-- Was der Automat abgibt; bei Alkohol, ob er in Betriebsräumen steht (Raum, in dem der Betrieb mit Überwachung geführt wird; VwGH). -/
inductive Automatenware where
  | arzneimittel
  | heilbehelf
  | alkohol (imBetriebsraum : Wertung)
  | andere (durchVerordnungVerboten : Wertung)
  deriving Repr

/-- **§ 52 Abs 2 und 3:** Ist der Verkauf aus dem Automaten verboten? Heilbehelfe ohne Ausnahme für Kontaktlinsen.

    @key 10007517/p52/abs2 -/
def automatVerboten (tag : Datum) (w : Automatenware) : Option Versandverbot :=
  seit fassung52 tag (match w with
    | .arzneimittel => .unzulaessig
    | .heilbehelf => .unzulaessig
    | .alkohol b => ausWv (Wertung.nicht b)
    | .andere v => ausWv v)

/-- Wo die Gemeinde einschränken will. -/
inductive Schulort where
  | umkreisEinerSchule
  | anAufnahmestelleDesVerkehrs
  | anSchulbushaltestelle
  /-- Im Umkreis einer Haltestelle: nicht genannt. -/
  | umkreisEinerHaltestelle
  | vielBesuchterPlatzOderRaum
  | umkreisEinesSolchenPlatzes
  | anderer
  deriving DecidableEq, Repr

/-- **§ 52 Abs 4:** Darf die Gemeinde Automaten, die auf Unmündige ausgerichtet sind, an diesem Ort untersagen? Nur, soweit zum Schutz vor
    unüberlegten Geldausgaben oder Verkehrsgefahren erforderlich.

    @key 10007517/p52/abs4/satz1
    @key 10007517/p52/abs4/z1
    @key 10007517/p52/abs4/z2
    @key 10007517/p52/abs4/z3
    @key 10007517/p52/abs4/z4
    @key 10007517/p52/abs4/z5 -/
def gemeindeDarfUntersagen (tag : Datum) (aufUnmuendigeAusgerichtet erforderlich : Wertung) (ort : Schulort) : Option Wertung :=
  seit fassung52 tag (match ort with
    | .umkreisEinerHaltestelle => .nein
    | .anderer => .nein
    | _ => Wertung.und aufUnmuendigeAusgerichtet erforderlich)

/-! ## § 51: Anbieter aus dem Ausland -/

/-- Wer aus dem Ausland anbietet. -/
inductive Anbieter where
  | natuerlichePerson (wtoStaatsangehoerig wtoDaueraufenthaltsberechtigt : Bool)
  | rechtstraeger (sitzOderNiederlassungImWtoStaat : Bool)
  deriving Repr

/-- **§ 51 Abs 1 Z 1:** Erfüllt der Anbieter lit a oder b? -/
def z1Erfuellt : Anbieter → Bool
  | .natuerlichePerson s d => s || d
  | .rechtstraeger s => s

/-- Das Ergebnis nach § 51. -/
inductive Ausland51 where
  | darfAusfuehren
  /-- Nach § 51 nicht; EU-, EWR- und Schweizer Anbieter nach den §§ 373a ff. -/
  | nichtNachDiesenAbsaetzen
  /-- EU-, EWR- oder Schweizer Anbieter: §§ 373a ff. -/
  | europarecht
  | offen
  deriving DecidableEq, Repr

/-- Die Eingaben zu § 51. -/
structure Auftrag51 where
  anbieter : Anbieter
  europaeisch : Bool
  /-- Er übt die Tätigkeit befugt aus (im Gebiet eines WTO-Staates bzw. im Ausland). -/
  befugtImAusland : Bool
  /-- Die Tätigkeit ist bestellt. -/
  bestellt : Bool
  /-- Er erfüllt die Voraussetzungen, die auch Inländer erfüllen müssen. -/
  inlaenderVoraussetzungen : Wertung
  /-- Abs 1 Z 2: Marktzutrittsverpflichtung im GATS und ihre Bedingungen erfüllt. -/
  marktzutrittUndBedingungen : Wertung
  /-- Gleichstellung durch Bescheid des Landeshauptmannes (Abs 2). -/
  gleichgestellt : Bool
  deriving Repr

/-- **§ 51 Abs 1 und 2 Satz 1:** Darf er die bestellte Tätigkeit im Inland ausführen?

    @key 10007517/p51/abs1/satz1
    @key 10007517/p51/abs1/z1/lita
    @key 10007517/p51/abs1/z1/litb
    @key 10007517/p51/abs1/z2
    @key 10007517/p51/abs2/satz1 -/
def ausland51 (tag : Datum) (a : Auftrag51) : Option Ausland51 :=
  seit fassung51 tag (
    if a.europaeisch then .europarecht
    else if a.befugtImAusland = false ∨ a.bestellt = false then .nichtNachDiesenAbsaetzen
    else
      let weg : Wertung :=
        if z1Erfuellt a.anbieter then a.marktzutrittUndBedingungen
        else Wertung.ofBool a.gleichgestellt
      match Wertung.und weg a.inlaenderVoraussetzungen with
      | .ja => .darfAusfuehren
      | .nein => .nichtNachDiesenAbsaetzen
      | .offen => .offen)

/-- **§ 51 Abs 2 Satz 2 und 3:** Ist die Gleichstellung auszusprechen? Sie ist es bei nachgewiesenem volkswirtschaftlichem Interesse ohne
    Widerspruch zu sonstigen öffentlichen Interessen, aber nur, soweit die Tätigkeit nach Abs 1 Z 2 zulässig wäre; sonst ist nichts gesagt (`offen`).

    @key 10007517/p51/abs2/satz2
    @key 10007517/p51/abs2/satz3 -/
def gleichstellung51 (tag : Datum) (volkswirtschaftlichesInteresse keinWiderspruch zulaessigNachZ2 : Wertung) : Option Wertung :=
  seit fassung51 tag (
    if zulaessigNachZ2 = .nein then .nein
    else match Wertung.und (Wertung.und volkswirtschaftlichesInteresse keinWiderspruch) zulaessigNachZ2 with
    | .ja => .ja
    | _ => .offen)

/-- **§ 51 Abs 3 Satz 1:** Muss der Bundesminister die Ausführung verbieten?

    @key 10007517/p51/abs3/satz1 -/
def verbotNachAbs3 (tag : Datum) (entziehungsgrund87 endigungsgrund85Z2 : Wertung) : Option Wertung :=
  seit fassung51 tag (Wertung.oder entziehungsgrund87 endigungsgrund85Z2)

/-- **§ 51 Abs 3 Satz 2:** Zuwiderhandeln gegen das Verbot ist strafbar nach § 366 Abs 1 Z 1.

    @key 10007517/p51/abs3/satz2 -/
def zuwiderhandlungStrafbar (tag : Datum) (verboten ausgefuehrt : Bool) : Option Bool :=
  seit fassung51 tag (verboten && ausgefuehrt)

/-! ## § 51a: Südtirol und Trentino -/

/-- Wer aus der Region anbietet. -/
inductive Trentiner where
  | natuerlichePerson (italienischeStaatsangehoerigkeit : Bool)
  | andererRechtstraeger
  deriving Repr

/-- Wohin die Tätigkeit nach § 51a Abs 2 gehört. -/
inductive Vorbehalt where
  | keiner
  | rauchfangkehrer (sicherheitsrelevant : Bool)
  | waffen
  | sprengungen
  | versteigerung
  | alarmanlagen
  deriving Repr

/-- Die Eingaben zu § 51a. -/
structure Auftrag51a where
  wer : Trentiner
  sitzInTrentinoSuedtirol : Bool
  befugt : Bool
  bestellt : Bool
  /-- In Tirol oder Vorarlberg. -/
  inTirolOderVorarlberg : Bool
  /-- Österreichern mit Sitz in Tirol und Vorarlberg wird dasselbe Recht eingeräumt. -/
  gegenseitigkeit : Wertung
  vorbehalt : Vorbehalt
  deriving Repr

/-- **§ 51a Abs 1 bis 3:** Darf er die bestellten Arbeiten ausführen (`ja`) oder gibt ihm § 51a das nicht (`nein`)?

    @key 10007517/p51a/abs1
    @key 10007517/p51a/abs2
    @key 10007517/p51a/abs3 -/
def darf51a (tag : Datum) (a : Auftrag51a) : Option Wertung :=
  seit fassung51a tag (
    let person := match a.wer with | .natuerlichePerson i => i | .andererRechtstraeger => true
    let ausgenommen := match a.vorbehalt with
      | .keiner => false
      | .rauchfangkehrer s => s
      | _ => true
    if person && a.sitzInTrentinoSuedtirol && a.befugt && a.bestellt && a.inTirolOderVorarlberg && !ausgenommen then a.gegenseitigkeit else .nein)

/-! ## § 62 Abs 8: Bestellungen durch ausländische Anbieter -/

/-- Welche Regeln für Bestellungen eines ausländischen Anbieters gelten. -/
structure Regime62 where
  /-- Die §§ 54 bis 61 sind sinngemäß einzuhalten. -/
  regelnP54bis61 : Wertung
  /-- Die Abs 1 bis 4 (Legitimation) gelten. -/
  legitimationNachAbs1bis4 : Wertung
  deriving DecidableEq, Repr

/-- **§ 62 Abs 8 Satz 1 und 2:** Staatsverträge gehen vor (dann offen); Abs 1 bis 4 nur ohne Legitimationskarte nach der Zollkonvention.

    @key 10007517/p62/abs8/satz1
    @key 10007517/p62/abs8/satz2 -/
def bestellungenAusland (tag : Datum) (staatsvertragSiehtAnderesVor : Wertung) (legitimationskarteNachZollkonvention : Bool) : Option Regime62 :=
  seit fassung62 tag (
    match staatsvertragSiehtAnderesVor with
    | .ja => ⟨.offen, .offen⟩
    | .nein => ⟨.ja, Wertung.ofBool (!legitimationskarteNachZollkonvention)⟩
    | .offen => ⟨.offen, if legitimationskarteNachZollkonvention then .nein else .offen⟩)

/-! ## Sätze und Beispiele -/

def tag0 : Datum := ⟨2026, 3, 1⟩

theorem versand_verboten :
    versand50 tag0 (.arzneimittel false .inland) .versandhandel true = some .unzulaessig ∧
    versand50 tag0 (.arzneimittel false .inland) .inDerArtDesVersandhandels true = some .unzulaessig ∧
    versand50 tag0 .waffenOderMunition .versandhandel true = some .unzulaessig ∧
    versand50 tag0 .pyrotechnik .versandhandel true = some .unzulaessig ∧
    versand50 tag0 (.heilbehelf false) .versandhandel true = some .unzulaessig ∧
    versand50 tag0 (.heilbehelf true) .versandhandel true = some .nichtVerboten ∧
    versand50 tag0 (.arzneimittel true .inland) .versandhandel false = some .nichtVerboten ∧
    versand50 tag0 (.arzneimittel true .inland) .anders true = some .nichtVerboten ∧
    versand50 tag0 (.gift .ja) .versandhandel true = some .unzulaessig ∧
    versand50 tag0 (.gift .nein) .versandhandel true = some .nichtVerboten ∧
    versand50 tag0 (.gift .offen) .versandhandel true = some .offen ∧
    versand50 tag0 (.andere .ja) .versandhandel true = some .unzulaessig ∧
    versand50 tag0 (.andere .offen) .versandhandel true = some .offen ∧
    versand50 ⟨2012, 9, 13⟩ (.arzneimittel true .inland) .versandhandel true = none := by decide +kernel

/-- Rezeptfreie Arzneimittel aus dem Ausland; rezeptpflichtige bleiben verboten. -/
theorem versand_aus_dem_ausland :
    versand50 tag0 (.arzneimittel false .ausAnderemEuEwrStaat) .versandhandel true = some .unionsrecht ∧
    versand50 tag0 (.arzneimittel false .sonstGrenzueberschreitend) .versandhandel true = some .offen ∧
    versand50 tag0 (.arzneimittel true .ausAnderemEuEwrStaat) .versandhandel true = some .unzulaessig ∧
    versand50 tag0 (.arzneimittel true .sonstGrenzueberschreitend) .versandhandel true = some .unzulaessig := by decide +kernel

theorem einvernehmen_je_grund :
    einvernehmen50 .oeffentlicheSicherheit = .inneres ∧ einvernehmen50 .volksgesundheit = .gesundheitSportKonsumentenschutz ∧
    einvernehmen50 .konsumentenschutz = .gesundheitSportKonsumentenschutz ∧ einvernehmen50 .jugendschutz = .umweltJugendFamilie ∧
    einvernehmen50 .irrefuehrungOderBenachteiligung = .keines := by decide

theorem rechte_ausserhalb :
    erlaubt50 tag0 true false .einkaufen = some .gedeckt ∧
    erlaubt50 tag0 false false .einkaufen = some .nichtGedeckt ∧
    erlaubt50 tag0 true true .einkaufen = some .offen ∧
    erlaubt50 tag0 true false (.liefern true) = some .gedeckt ∧
    erlaubt50 tag0 true false (.liefern false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.arbeiten true) = some .gedeckt ∧
    erlaubt50 tag0 true false (.arbeiten false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.nurAussenMoeglich .offen) = some .offen ∧
    erlaubt50 tag0 true false (.bestellungen .ja false) = some .gedeckt ∧
    erlaubt50 tag0 true false (.bestellungen .ja true) = some .offen ∧
    erlaubt50 tag0 true false (.bestellungen .nein true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.geschlosseneAusstellung false true true) = some .gedeckt ∧
    erlaubt50 tag0 true false (.geschlosseneAusstellung true true true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.geschlosseneAusstellung false false true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.geschlosseneAusstellung false true false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.markt .ja) = some .gedeckt ∧
    erlaubt50 tag0 true false (.messe .nein) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.kostproben true true true) = some .gedeckt ∧
    erlaubt50 tag0 true false (.kostproben false true true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.kostproben true false true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.kostproben true true false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.festverkauf .ja .ja .ja false) = some .gedeckt ∧
    erlaubt50 tag0 true false (.festverkauf .ja .ja .ja true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.festverkauf .ja .nein .ja false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.festverkauf .nein .ja .ja false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.festverkauf .ja .ja .offen false) = some .offen ∧
    erlaubt50 tag0 true false (.gastgewerbeAussen true .ja .ja true) = some .gedeckt ∧
    erlaubt50 tag0 true false (.gastgewerbeAussen false .ja .ja true) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.gastgewerbeAussen true .ja .ja false) = some .nichtGedeckt ∧
    erlaubt50 tag0 true false (.gastgewerbeAussen true .nein .ja true) = some .nichtGedeckt ∧
    erlaubt50 ⟨2012, 9, 13⟩ true false .einkaufen = none := by decide +kernel

theorem alkoholautomat :
    automatVerboten tag0 (.alkohol .nein) = some .unzulaessig ∧ automatVerboten tag0 (.alkohol .ja) = some .nichtVerboten ∧
    automatVerboten tag0 (.alkohol .offen) = some .offen ∧ automatVerboten tag0 .arzneimittel = some .unzulaessig ∧
    automatVerboten tag0 (.andere .nein) = some .nichtVerboten ∧ automatVerboten tag0 (.andere .ja) = some .unzulaessig ∧
    automatVerboten ⟨2017, 7, 17⟩ .arzneimittel = none := by decide +kernel

/-- Kontaktlinsen darf man versenden, aber nicht aus dem Automaten verkaufen. -/
theorem linsen_im_automaten :
    versand50 tag0 (.heilbehelf true) .versandhandel true = some .nichtVerboten ∧
    automatVerboten tag0 .heilbehelf = some .unzulaessig := by decide +kernel

theorem automat_anzeige :
    automatAnzeigePflichtig tag0 .standort = some .nein ∧ automatAnzeigePflichtig tag0 .anderswo = some .ja ∧
    automatAnzeigePflichtig tag0 .angezeigteWeitereBetriebsstaette = some .offen ∧
    automatAnzeigePflichtig tag0 .ausnahmeDesP46Abs3 = some .offen ∧
    zapfstelleIstBetriebsstaette tag0 false = some .ja ∧ zapfstelleIstBetriebsstaette tag0 true = some .offen ∧
    automatAnzeigePflichtig ⟨2017, 7, 17⟩ .anderswo = none := by decide +kernel

theorem gemeinde_nur_genannte_orte :
    gemeindeDarfUntersagen tag0 .ja .ja .umkreisEinerSchule = some .ja ∧
    gemeindeDarfUntersagen tag0 .ja .ja .anAufnahmestelleDesVerkehrs = some .ja ∧
    gemeindeDarfUntersagen tag0 .ja .ja .anSchulbushaltestelle = some .ja ∧
    gemeindeDarfUntersagen tag0 .ja .ja .vielBesuchterPlatzOderRaum = some .ja ∧
    gemeindeDarfUntersagen tag0 .ja .ja .umkreisEinesSolchenPlatzes = some .ja ∧
    gemeindeDarfUntersagen tag0 .ja .ja .umkreisEinerHaltestelle = some .nein ∧
    gemeindeDarfUntersagen tag0 .ja .ja .anderer = some .nein ∧
    gemeindeDarfUntersagen tag0 .nein .ja .umkreisEinerSchule = some .nein ∧
    gemeindeDarfUntersagen tag0 .ja .offen .umkreisEinerSchule = some .offen := by decide +kernel

def beispielAuftrag : Auftrag51 :=
  { anbieter := .natuerlichePerson true false, europaeisch := false, befugtImAusland := true, bestellt := true,
    inlaenderVoraussetzungen := .ja, marktzutrittUndBedingungen := .ja, gleichgestellt := false }

theorem wto_drei_bedingungen :
    ausland51 tag0 beispielAuftrag = some .darfAusfuehren ∧
    ausland51 tag0 { beispielAuftrag with marktzutrittUndBedingungen := .nein } = some .nichtNachDiesenAbsaetzen ∧
    ausland51 tag0 { beispielAuftrag with anbieter := .natuerlichePerson false true } = some .darfAusfuehren ∧
    ausland51 tag0 { beispielAuftrag with anbieter := .natuerlichePerson false false } = some .nichtNachDiesenAbsaetzen ∧
    ausland51 tag0 { beispielAuftrag with anbieter := .natuerlichePerson false false, gleichgestellt := true } = some .darfAusfuehren ∧
    ausland51 tag0 { beispielAuftrag with anbieter := .rechtstraeger true } = some .darfAusfuehren ∧
    ausland51 tag0 { beispielAuftrag with anbieter := .rechtstraeger false } = some .nichtNachDiesenAbsaetzen ∧
    ausland51 tag0 { beispielAuftrag with befugtImAusland := false } = some .nichtNachDiesenAbsaetzen ∧
    ausland51 tag0 { beispielAuftrag with bestellt := false } = some .nichtNachDiesenAbsaetzen ∧
    ausland51 tag0 { beispielAuftrag with inlaenderVoraussetzungen := .offen } = some .offen ∧
    ausland51 tag0 { beispielAuftrag with europaeisch := true } = some .europarecht ∧
    ausland51 ⟨2012, 9, 13⟩ beispielAuftrag = none := by decide +kernel

theorem gleichstellung_faelle :
    gleichstellung51 tag0 .ja .ja .ja = some .ja ∧ gleichstellung51 tag0 .ja .ja .nein = some .nein ∧
    gleichstellung51 tag0 .nein .ja .ja = some .offen ∧ gleichstellung51 tag0 .ja .nein .ja = some .offen ∧
    gleichstellung51 tag0 .ja .ja .offen = some .offen ∧
    verbotNachAbs3 tag0 .nein .ja = some .ja ∧ verbotNachAbs3 tag0 .nein .nein = some .nein ∧
    verbotNachAbs3 tag0 .offen .nein = some .offen ∧
    zuwiderhandlungStrafbar tag0 true true = some true ∧ zuwiderhandlungStrafbar tag0 true false = some false ∧
    zuwiderhandlungStrafbar tag0 false true = some false := by decide +kernel

def beispiel51a : Auftrag51a :=
  { wer := .natuerlichePerson true, sitzInTrentinoSuedtirol := true, befugt := true, bestellt := true,
    inTirolOderVorarlberg := true, gegenseitigkeit := .ja, vorbehalt := .keiner }

theorem suedtirol :
    darf51a tag0 beispiel51a = some .ja ∧
    darf51a tag0 { beispiel51a with inTirolOderVorarlberg := false } = some .nein ∧
    darf51a tag0 { beispiel51a with wer := .natuerlichePerson false } = some .nein ∧
    darf51a tag0 { beispiel51a with wer := .andererRechtstraeger } = some .ja ∧
    darf51a tag0 { beispiel51a with sitzInTrentinoSuedtirol := false } = some .nein ∧
    darf51a tag0 { beispiel51a with befugt := false } = some .nein ∧
    darf51a tag0 { beispiel51a with bestellt := false } = some .nein ∧
    darf51a tag0 { beispiel51a with vorbehalt := .waffen } = some .nein ∧
    darf51a tag0 { beispiel51a with vorbehalt := .alarmanlagen } = some .nein ∧
    darf51a tag0 { beispiel51a with vorbehalt := .rauchfangkehrer false } = some .ja ∧
    darf51a tag0 { beispiel51a with vorbehalt := .rauchfangkehrer true } = some .nein ∧
    darf51a tag0 { beispiel51a with gegenseitigkeit := .offen } = some .offen ∧
    darf51a ⟨2015, 6, 29⟩ beispiel51a = none := by decide +kernel

theorem auslaendische_bestellungen :
    bestellungenAusland tag0 .nein false = some ⟨.ja, .ja⟩ ∧ bestellungenAusland tag0 .nein true = some ⟨.ja, .nein⟩ ∧
    bestellungenAusland tag0 .ja false = some ⟨.offen, .offen⟩ ∧ bestellungenAusland tag0 .offen true = some ⟨.offen, .nein⟩ ∧
    bestellungenAusland tag0 .offen false = some ⟨.offen, .offen⟩ ∧ bestellungenAusland ⟨2024, 12, 31⟩ .nein false = none := by decide +kernel

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen50 :
    (erlaubt50 ⟨2012, 9, 14⟩ true false .einkaufen).isSome = true ∧
    (erlaubt50 ⟨2012, 9, 13⟩ true false .einkaufen).isSome = false ∧
    (versand50 ⟨2012, 9, 14⟩ .waffenOderMunition .versandhandel true).isSome = true ∧
    (versand50 ⟨2012, 9, 13⟩ .waffenOderMunition .versandhandel true).isSome = false ∧
    (automatAnzeigePflichtig ⟨2017, 7, 18⟩ .standort).isSome = true ∧
    (automatAnzeigePflichtig ⟨2017, 7, 17⟩ .standort).isSome = false ∧
    (zapfstelleIstBetriebsstaette ⟨2017, 7, 18⟩ false).isSome = true ∧
    (zapfstelleIstBetriebsstaette ⟨2017, 7, 17⟩ false).isSome = false ∧
    (automatVerboten ⟨2017, 7, 18⟩ .arzneimittel).isSome = true ∧
    (automatVerboten ⟨2017, 7, 17⟩ .arzneimittel).isSome = false ∧
    (gemeindeDarfUntersagen ⟨2017, 7, 18⟩ .ja .ja .anderer).isSome = true ∧
    (gemeindeDarfUntersagen ⟨2017, 7, 17⟩ .ja .ja .anderer).isSome = false ∧
    (ausland51 ⟨2012, 9, 14⟩ beispielAuftrag).isSome = true ∧
    (ausland51 ⟨2012, 9, 13⟩ beispielAuftrag).isSome = false ∧
    (gleichstellung51 ⟨2012, 9, 14⟩ .ja .ja .ja).isSome = true ∧
    (gleichstellung51 ⟨2012, 9, 13⟩ .ja .ja .ja).isSome = false ∧
    (verbotNachAbs3 ⟨2012, 9, 14⟩ .ja .ja).isSome = true ∧
    (verbotNachAbs3 ⟨2012, 9, 13⟩ .ja .ja).isSome = false ∧
    (zuwiderhandlungStrafbar ⟨2012, 9, 14⟩ true true).isSome = true ∧
    (zuwiderhandlungStrafbar ⟨2012, 9, 13⟩ true true).isSome = false ∧
    (darf51a ⟨2015, 6, 30⟩ beispiel51a).isSome = true ∧
    (darf51a ⟨2015, 6, 29⟩ beispiel51a).isSome = false ∧
    (bestellungenAusland ⟨2025, 1, 1⟩ .nein true).isSome = true ∧
    (bestellungenAusland ⟨2024, 12, 31⟩ .nein true).isSome = false := by decide +kernel

end AustrianLawLean.GewO.AusserHaus50
