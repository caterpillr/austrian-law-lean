import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gerichtsgebühren: Arten, Entstehung, einmal je Instanz, Erlöschen (Art. 1 §§ 1 bis 3 und 30 GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 1 (`NOR40144778`), Art. 1 § 2 (`NOR40279819`), Art. 1 § 3 (`NOR40195888`), Art. 1 § 30 (`NOR40167918`). Übergang: Art. VI Z 74 (§ 2 Z 3, 6, 7 und 8 und andere ab 1. Mai 2022 für danach entstehende Gebühren) und Z 85 (§ 2 Z 1 lit a, c und d ab 1. Oktober 2026 für danach entstehende Gebühren). § 2 bis 30. September 2026: `NOR40243688`.

Zitate:
* **Art. 1 § 1 GGG:**
  * Art 1 § 1 Abs 1: „Den Gerichts- und Justizverwaltungsgebühren im Sinne dieses Bundesgesetzes unterliegt die Inanspruchnahme der Tätigkeit der Gerichte, Staatsanwaltschaften und Justizverwaltungsbehörden einschließlich der an diese gerichteten Eingaben sowie die Führung der öffentlichen Bücher, Urkundensammlungen sowie einsichtsfähigen Register nach Maßgabe der folgenden Bestimmungen und des angeschlossenen, einen Bestandteil dieses Bundesgesetzes bildenden Tarifs.“
  * Art 1 § 1 Abs 2 Satz 1: „Die Gebühren sind entweder feste Gebühren oder Hundert(Tausend)satzgebühren.“
  * Art 1 § 1 Abs 2 Satz 2: „Als feste Gebühren gelten auch die mit einem bestimmten Betrag festgesetzten Pauschalgebühren.“
  * Art 1 § 1 Abs 2 Satz 3: „Die Gebühren für Abfragen aus öffentlichen Büchern, Urkundensammlungen sowie einsichtsfähigen Registern und anderen IT-Anwendungen aus dem Tarif sind so zu bemessen, dass sie wenigstens die laufenden Kosten sowie einen angemessenen Zuschlag zu den Wartungs-, Sicherungs- und Weiterentwicklungskosten decken.“
* **Art. 1 § 2 GGG:**
  * Art 1 § 2 Satz 1: „Der Anspruch des Bundes auf die Gebühr wird, soweit im folgenden nichts anderes bestimmt wird, begründet:“
  * Art 1 § 2 Z 1 Satz 1: „hinsichtlich der Pauschalgebühren“
  * Art 1 § 2 Z 1 lit a: „für das zivilgerichtliche Verfahren erster Instanz mit der Überreichung der Klage, in den in den Anmerkungen 1 und 2 zur Tarifpost 1 angeführten Verfahren, außer im Fall der lit. d, mit der Überreichung des Antrags, bei Protokollaranträgen mit dem Beginn der Niederschrift, für Vergleiche in allen Verfahren mit der Beurkundung durch das Entscheidungsorgan;“
  * Art 1 § 2 Z 1 lit b: „für das zivilgerichtliche Verfahren, wenn das Klagebegehren erweitert wird, mit dem Zeitpunkt der Überreichung des Schriftsatzes; wird das Klagebegehren erweitert, ohne daß vorher die Klagserweiterung mit einem Schriftsatz dem Gericht mitgeteilt worden ist, so entsteht eine allfällige zusätzliche Pauschalgebühr mit dem Beginn der Protokollierung;“
  * Art 1 § 2 Z 1 lit c Satz 1: „für das zivilgerichtliche Verfahren zweiter und dritter Instanz sowie für die in der Anmerkung 1a zur Tarifpost 2 und in der Anmerkung 1a zur Tarifpost 3 angeführten Verfahren, außer im Fall der lit. d, mit der Überreichung der Rechtsmittelschrift, für das sozialgerichtliche Verfahren (Tarifpost 1 Z II) mit der Zustellung der Entscheidung jener Instanz, in der der Dolmetscher gemäß § 75 Abs. 4 ASGG beigezogen wurde, an den Versicherungsträger; wird eine Berufung nach mündlicher Verkündung des Urteils angemeldet, so entsteht ein Viertel der Pauschalgebühr für das zivilgerichtliche Verfahren zweiter Instanz bereits mit der Anmeldung der Berufung.“
  * Art 1 § 2 Z 1 lit c Satz 2: „Dieser Betrag ist aber nur dann zu entrichten, wenn die Berufung nicht erhoben wird, und wird mit Verstreichen der vierwöchigen Berufungsfrist ab Zustellung des vollschriftlichen Urteils fällig;“
  * Art 1 § 2 Z 1 lit d: „für Verfahren über die Erlassung einstweiliger Verfügungen nach den §§ 382b, 382c und 382d EO, sobald die Entscheidung der jeweiligen Instanz rechtskräftig ist;“
  * Art 1 § 2 Z 1 lit e: „für das Exekutionsverfahren mit der Überreichung des Exekutionsantrags, für das Verfahren nach § 419 EO und für Einwendungen nach § 35 Abs. 2 und § 36 Abs. 2 EO in Verfahren außer Streitsachen gegen Exekutionstitel in Unterhaltssachen und Unterhaltsvorschusssachen jeweils mit der Überreichung des Antrags, bei Protokollaranträgen mit dem Beginn der Niederschrift;“
  * Art 1 § 2 Z 1 lit f Satz 1: „für das Insolvenz-, Reorganisations- und Restrukturierungsverfahren erster Instanz:“
  * Art 1 § 2 Z 1 lit f lit aa: „für das Insolvenzverfahren mit der Verkündung, ohne Verkündung mit der Zustellung des in § 22 angeführten Beschlusses an den Zahlungspflichtigen;“
  * Art 1 § 2 Z 1 lit f lit bb: „für das Reorganisationsverfahren mit der Zustellung des Aufhebungsbeschlusses (§ 12 URG), für das (vereinfachte) Restrukturierungsverfahren mit der Verkündung, ohne Verkündung mit der Zustellung der Entscheidung über die Bestätigung des Restrukturierungsplans an den Antragsteller;“
  * Art 1 § 2 Z 1 lit g: „für Verfahren vor dem Verlassenschaftsgericht mit dem Zeitpunkt der Abgabe der Entscheidung erster Instanz an die Geschäftsstelle zur Ausfertigung;“
  * Art 1 § 2 Z 1 lit h: „für die in der Tarifpost 12 lit. a bis c, f und j angeführten außerstreitigen Verfahren mit der Überreichung der ersten Eingabe, bei Protokollaranträgen mit dem Beginn der Niederschrift, bei einer Vereinbarung nach § 55a Abs. 2 EheG oder einem anderen Vergleich über einen im Verfahren außer Streitsachen geltend zu machenden Anspruch mit der Beurkundung des Verhandlungsprotokolls durch den Richter;“
  * Art 1 § 2 Z 1 lit i: „für die in der Tarifpost 12 lit. d angeführten außerstreitigen Verfahren mit deren rechtskräftiger Beendigung, im Fall der Tarifpost 12 lit. d Anmerkung 4 mit Beendigung, spätestens ein Jahr nach dem letzten Verfahrensschritt, für das in Tarifpost 12 lit. h Z 2 angeführte Verfahren mit Ablauf von sechs Monaten ab Zustellung des Bestellungsbeschlusses beziehungsweise jeweils nach dem Ablauf der weiteren zwölf Monate; für das in Tarifpost 12 lit. i Z 2 angeführte Verfahren mit Ablauf von fünf Monaten ab Beauftragung der Familiengerichtshilfe beziehungsweise jeweils nach dem Ablauf der weiteren drei Monate;“
  * Art 1 § 2 Z 1 lit j: „für die in der Tarifpost 4 Z II und III, Tarifpost 5 Z II und III, Tarifpost 6 Z II und III, Tarifpost 7 Z II lit. c bis e und Z III lit. c bis e, Tarifpost 12a sowie Tarifpost 13 lit. d angeführten Rechtsmittelgebühren mit Überreichung der Rechtsmittelschrift;“
  * Art 1 § 2 Z 1 lit k: „für die in der Tarifpost 13a lit. a angeführten Rechtsmittelverfahren zwei Wochen nach dem Einlangen der Rechtsmittelschrift beim Oberlandesgericht Wien; für die in der Tarifpost 13a lit. b bis d angeführten Rechtsmittelverfahren zwei Wochen nach dem Einlangen der Rechtsmittelschrift beim Rechtsmittelgericht;“
  * Art 1 § 2 Z 2: „bei Eingabengebühren mit der Überreichung der Eingabe, bei Protokollaranträgen mit dem Beginn der Niederschrift;“
  * Art 1 § 2 Z 3 Satz 1: „bei Pauschalgebühren in Verfahren zur Entscheidung“
  * Art 1 § 2 Z 3 lit a: „über Ansprüche nach Tarifpost 7 Z I lit. a und b sowie in Rechtsmittelverfahren gegen solche Entscheidungen nach Tarifpost 7 Z II lit. a und b sowie Z III lit. a und b mit Rechtskraft der verfahrensbeendenden Entscheidung, im Falle eines Unterhaltsvergleichs aber mit der Beurkundung durch das Gericht;“
  * Art 1 § 2 Z 3 lit b: „in Pflegschaftssachen nach Tarifpost 7 Z I lit. c mit der Zustellung der Entscheidung an den gesetzlichen Vertreter;“
  * Art 1 § 2 Z 4: „hinsichtlich der Gebühren für die Eintragung in die öffentlichen Bücher oder in das Schiffsregister mit der Vornahme der Eintragung; in den Fällen der Selbstberechnung der Grunderwerbsteuer (§ 11 Grunderwerbsteuergesetz 1987) kann der Bundesminister für Justiz nach Maßgabe der technischen Möglichkeiten mit Verordnung (§ 26a Abs. 3) festsetzen, dass auch der Anspruch des Bundes auf die Eintragungsgebühr nach Tarifpost 9 lit. b Z 1 zu dem für die Fälligkeit der Grunderwerbsteuer maßgebenden Zeitpunkt begründet wird;“
  * Art 1 § 2 Z 5: „hinsichtlich der Gebühren für die gerichtliche Hinterlegung von Urkunden (§§ 434 bis 437, 451 Abs. 2 ABGB), die pfandweise Beschreibung (§§ 91 bis 94 EO) sowie die Einreihung der Protokollsabschrift über den Zuschlag (§ 183 EO) mit der Bewilligung;“
  * Art 1 § 2 Z 6: „hinsichtlich der in der Tarifpost 11 lit. c angeführten Amtshandlungen zu den im NTG festgelegten Zeitpunkten;“
  * Art 1 § 2 Z 7: „hinsichtlich der in Tarifpost 14 Z 1 bis 3, 8 bis 11, 13 bis 15, Anmerkung 3 zur Tarifpost 14 und in Tarifpost 15 lit. g angeführten Anträge mit deren Überreichung, bei Protokollaranträgen mit dem Beginn der Niederschrift;“
  * Art 1 § 2 Z 7a: „hinsichtlich der in der Tarifpost 14 Z 7 angeführten Pauschalgebühren bei der Gebühr für die erstmalige Eintragung mit deren Vornahme und bei der Gebühr für die Aufrechterhaltung der Eintragung mit dem Beginn des Verlängerungszeitraums; (Anm.: Z 7b aufgehoben durch Art. 6 Z 4, BGBl. I Nr. 61/2022)“
  * Art 1 § 2 Z 7c: „hinsichtlich der in den Tarifposten 14 Z 6 und 12 angeführten Pauschalgebühren für die Bekanntmachungen in der Ediktsdatei mit der Bekanntmachung;“
  * Art 1 § 2 Z 8: „bei Kopien oder Ausdrucken, Auszügen, Amtsbestätigungen und Apostillen mit deren Bestellung, Veranlassung beziehungsweise Herstellung durch die Partei;“
  * Art 1 § 2 Z 8a: „bei elektronischen Abfragen mit der Vornahme der Abfrage;“
  * Art 1 § 2 Z 9: „bei allen sonstigen Amtshandlungen und Verfahren mit deren Beginn.“
* **Art. 1 § 3 GGG:**
  * Art 1 § 3 Abs 1 Satz 1: „In zivilgerichtlichen Verfahren und Exekutionsverfahren ist die Pauschalgebühr nur einmal zu entrichten, gleichgültig, ob die Klage (der Exekutionsantrag) mehrere Anträge enthält oder ob sich die Eingabe auf mehrere Personen bezieht.“
  * Art 1 § 3 Abs 1 Satz 2: „Das gleiche gilt für alle anderen Eingaben und Schriften, sofern in der Folge nicht etwas anderes bestimmt ist.“
  * Art 1 § 3 Abs 2: „Wird eine gebührenpflichtige Klage oder ein Antrag der Partei zur Verbesserung zurückgestellt und neuerlich überreicht, so ist hiefür keine weitere Gebühr zu entrichten.“
  * Art 1 § 3 Abs 3 Satz 1: „Soweit im Folgenden nicht Anderes angeordnet ist, sind Pauschalgebühren“
  * Art 1 § 3 Abs 3 Z 1: „in zivilgerichtlichen Verfahren (Tarifposten 1 bis 3),“
  * Art 1 § 3 Abs 3 Z 2: „in Exekutionsverfahren (Tarifpost 4),“
  * Art 1 § 3 Abs 3 Z 3: „in Verfahren über Einwendungen gegen Exekutionstitel in Unterhalts- und Unterhaltsvorschusssachen sowie in Rechtsmittelverfahren bei Insolvenz-, Pflegschafts- und Unterhaltssachen (Tarifposten 5 Z II und III, 6 Z II und III sowie 7 Z I lit. d, Z II und Z III),“
  * Art 1 § 3 Abs 3 Z 4: „in sonstigen Geschäften des außerstreitigen Verfahrens sowie in solchen Rechtsmittelverfahren (Tarifposten 12 und 12a),“
  * Art 1 § 3 Abs 3 Z 5: „in Strafverfahren auf Grund von Privatanklagen (Tarifpost 13) und“
  * Art 1 § 3 Abs 3 Z 6: „in Rechtsmittelverfahren gegen Entscheidungen von Verwaltungsbehörden (Tarifpost 13a)“
  * Art 1 § 3 Abs 3 Schlussteil Satz 1: „ohne Rücksicht darauf zu entrichten, ob das Verfahren in der jeweiligen Instanz bis zum Ende durchgeführt wird; die Gebührenpflicht erlischt auch dann nicht, wenn über den das Verfahren in der jeweiligen Instanz einleitenden Schriftsatz nicht entschieden wird.“
  * Art 1 § 3 Abs 3 Schlussteil Satz 2: „Unbeschadet der Tarifpost 15 sind neben den Pauschalgebühren für die jeweilige Instanz keine weiteren Gerichtsgebühren zu entrichten.“
  * Art 1 § 3 Abs 4 Satz 1: „Die Pflicht zur Entrichtung der Pauschalgebühr in zivilgerichtlichen Verfahren, Exekutionsverfahren, Insolvenzverfahren, in erstinstanzlichen Verfahren in Pflegschaftssachen nach der Tarifpost 7 Z I lit. c Z 1 und über Einwendungen gegen Exekutionstitel in Unterhalts- und Unterhaltsvorschusssachen sowie in Rechtsmittelverfahren in Pflegschafts- und Unterhaltssachen, in sonstigen Geschäften des außerstreitigen Verfahrens, in Strafverfahren auf Grund von Privatanklagen und in Rechtsmittelverfahren gegen Entscheidungen von Verwaltungsbehörden wird dadurch nicht berührt, dass die im Verfahren ergangene Entscheidung aufgehoben oder abgeändert wird.“
  * Art 1 § 3 Abs 4 Satz 2: „Sie ist für jede Instanz auch dann nur einmal zu entrichten, wenn nach Aufhebung der Entscheidung das Verfahren fortgesetzt wird.“
  * Art 1 § 3 Abs 5 Satz 1: „Die Pauschalgebühren in zweit- und drittinstanzlichen“
  * Art 1 § 3 Abs 5 Z 1: „zivilgerichtlichen Verfahren (Tarifposten 2 und 3) und Exekutionsverfahren (Tarifpost 4 Z II und III),“
  * Art 1 § 3 Abs 5 Z 2: „Insolvenzverfahren (Tarifposten 5 Z II und III und Tarifpost 6 Z II und III),“
  * Art 1 § 3 Abs 5 Z 3: „Pflegschafts- und Unterhaltssachen (Tarifpost 7 Z II und III),“
  * Art 1 § 3 Abs 5 Z 4: „Verfahren über sonstige Geschäfte des außerstreitigen Verfahrens (Tarifposten 12, 12a) und“
  * Art 1 § 3 Abs 5 Z 5: „im Rechtsmittelverfahren gegen Entscheidungen des Ausschusses der Rechtsanwaltskammer, der Notariatskammer und der Übernahmekommission (Tarifpost 13a lit. b bis d)“
  * Art 1 § 3 Abs 5 Schlussteil Satz 1: „sind von jedem Rechtsmittelwerber nur einmal zu entrichten; dies gilt auch dann, wenn die betreffende Instanz im Zuge des Verfahrens vom Rechtsmittelwerber mehrmals angerufen wird.“
  * Art 1 § 3 Abs 5 Schlussteil Satz 2: „Die Pauschalgebühr für die Anrufung des Obersten Gerichtshofs ist ohne Rücksicht darauf zu entrichten, ob es sich um ein ordentliches oder außerordentliches Rechtsmittel handelt.“
* **Art. 1 § 30 GGG:**
  * Art 1 § 30 Abs 1: „Ist in diesem Bundesgesetz nichts anderes bestimmt, erlischt die Gebührenpflicht, wenn sie durch eine nachfolgende Entscheidung berührt wird.“
  * Art 1 § 30 Abs 2: „Ist die Vornahme einer Amtshandlung von der Entrichtung der Gebühr abhängig, so erlischt die Gebührenpflicht, wenn die Amtshandlung in der Folge unterbleibt.“
  * Art 1 § 30 Abs 2a Satz 1: „Wird der Anspruch des Bundes auf die Eintragungsgebühr zu dem für die Fälligkeit der Grunderwerbsteuer maßgebenden Zeitpunkt begründet (§ 2 Z 4 zweiter Halbsatz), so erlischt die Zahlungspflicht, wenn die Grundbuchseintragung nicht vorgenommen wurde.“
  * Art 1 § 30 Abs 2a Satz 2: „Die Partei, die die Gebühren bezahlt hat, kann die Rückzahlung der Gebühr verlangen, wenn sie eine Bescheinigung des für die Erhebung der Steuer zuständigen Finanzamts vorlegt, dass die Eintragungsgebühr beim Finanzamt entrichtet worden ist.“
  * Art 1 § 30 Abs 2a Satz 3: „Wird nach Rückzahlung der Gebühr die Eintragung bewirkt, so wird die Gebühr zu dem im § 2 Z 4 erster Halbsatz angeführten Zeitpunkt fällig; in diesem Fall ist die Gebühr nach den Bestimmungen des GEG einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS (VwGH, Rechtssätze mit „GGG §“ und Paragraphennummer, höchstens 50 Treffer angezeigt; Justiz ebenso; VfGH nur gezählt, BVwG nicht abgefragt). Treffer: § 2 165, § 3 11, § 30 55 (VwGH); § 2 8, § 30 1 (Justiz).
* **VwGH Ra 2025/16/0073 vom 20. 4. 2026** (ECLI:AT:VWGH:2026:RA2025160073.L02): »Hätte die Grundbuchseintragung nicht bewilligt werden dürfen oder fällt die Grundlage für die Eintragung auch mit Wirkung ex tunc weg, dann ändert dies nichts an dem bereits entstandenen Gebührenanspruch.«
* **VwGH Ra 2023/16/0066 vom 23. 5. 2025** (ECLI:AT:VWGH:2025:RA2023160066.L01): § 3 Abs 1 betrifft nur verfahrenseinleitende Eingaben, Abs 4 gilt nicht für das Rechtsmittelverfahren dritter Instanz (L02); daher `nichtGeregelt`.
* **VwGH Ra 2019/16/0142**: Erlöschen und Nichtentstehen einer Gebührenpflicht sind zu unterscheiden.
* **VwGH 2012/16/0078**: Eine Befreiungsbedingung, die später eintritt, lässt die entstandene Pflicht nicht wegfallen (alte Nummerierung des § 30 Abs 2 Z 1).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 30 Abs 1 lässt die Gebührenpflicht durch eine berührende Entscheidung erlöschen, § 3 Abs 4 nimmt Aufhebung und Abänderung für die genannten Verfahren aus. § 30 Abs 1 gilt nur, „Ist in diesem Bundesgesetz nichts anderes bestimmt“, beide passen zusammen (`ggg30_abs1_folgt_abs4`).
* § 2 Z 4 knüpft an die Eintragung an; die Löschung auf Rekurs regelt § 25 Abs 3 (Modul `Grundbuch`, dort auch die Rechtsprechung).

## Befunde

* **Ein gemeinsames Rechtsmittel im Zivil- oder Exekutionsverfahren kostet eine Gebühr, getrennte Schriftsätze kosten je eine** (`ggg3_abs5_gemeinsam_und_gesondert`).
* **Die Gebühr entsteht je nach Verfahren mit einem anderen Ereignis**, dieses Datum entscheidet über Fassung und Betrag (`ggg2_das_richtige_ereignis`).

**Annahmen:** Ob eine Frist abgelaufen ist, ob eine Entscheidung berührt, ob ein Zuschlag angemessen ist und ob eine Berufung erhoben wurde, sind Eingaben. Die Entstehungsdaten der Ereignisse sind Eingaben, ebenso die Verfahrensart nach § 3 Abs 4 und ob ein Rechtsmittel gemeinsam oder mit gesonderten Schriftsätzen erhoben wird.

## Nicht modelliert

* Beträge (Tarif), Fälligkeit außer in Z 1 lit c Satz 2 und § 30 Abs 2a, die Berufungsfrist, § 30 Abs 2a Satz 4.
* Die Fassung des § 2 vor dem 1. Mai 2022 (`none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1–3 und 30 GGG, VwGH Ra 2023/16/0066, Ra 2025/16/0073 | `ggg2_das_richtige_ereignis`, `ggg3_einmal_gleich_wie_viele`, `ggg30_abs1_folgt_abs4`

namespace AustrianLawLean.GGG.Gebuehrenpflicht

open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der gelesenen Fassung von §§ 2 und 3 (§ 2: Zivilverfahrens-Novelle 2022, § 3 seit 1. August 2017). -/
def lesestand2 : Datum := ⟨2022, 5, 1⟩
def lesestand3 : Datum := ⟨2017, 8, 1⟩
/-- § 2 Z 1 lit a, c und d in der Fassung BGBl. I Nr. 62/2026 gelten für Gebührenpflichten nach dem 30. September 2026. -/
def neuerStand : Datum := ⟨2026, 10, 1⟩

/-! ## § 1: Arten der Gebühren -/

/-- Wie eine Gebühr festgesetzt ist. -/
inductive Gebuehrenform where
  | festerBetrag
  | pauschalBetrag
  | hundertsatz
  | tausendsatz
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Satz 1 und 2: Ist die Gebühr eine feste Gebühr? Pauschalgebühren mit bestimmtem Betrag gelten als fest.
    @nicht-modelliert 10002667/art1p1/abs1: Rahmensatz, der auf den folgenden Gesetzestext und Tarif verweist
    @key 10002667/art1p1/abs2/satz1
    @key 10002667/art1p1/abs2/satz2 -/
def giltAlsFest : Gebuehrenform → Bool
  | .festerBetrag => true
  | .pauschalBetrag => true
  | .hundertsatz => false
  | .tausendsatz => false

inductive Bemessungsergebnis where
  | verfehlt
  | deckt
  | zuPruefen
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Satz 3: Die Abfragegebühren sind so zu bemessen, dass sie „wenigstens die laufenden Kosten sowie einen
    angemessenen Zuschlag zu den Wartungs-, Sicherungs- und Weiterentwicklungskosten decken“. Unter den laufenden Kosten ist die
    Vorgabe verfehlt; darüber entscheidet die Wertung zum Zuschlag.
    @key 10002667/art1p1/abs2/satz3 -/
def abfragegebuehrBemessung (ertrag laufendeKosten : Nat) (zuschlagAngemessenGedeckt : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    Bemessungsergebnis :=
  if ertrag < laufendeKosten then .verfehlt
  else match zuschlagAngemessenGedeckt with
    | .ja => .deckt
    | .nein => .verfehlt
    | .offen => .zuPruefen

/-! ## § 2: Entstehung des Anspruchs -/

/-- Der Gebührentatbestand, je Ziffer und lit. -/
inductive Tatbestand where
  /-- Z 1 lit a: Klage erster Instanz. -/
  | klage
  /-- Z 1 lit a: Antrag in den Anmerkungen 1 und 2 zur TP 1. -/
  | antragAnm1oder2
  /-- Z 1 lit a: derselbe Antrag als Protokollarantrag. -/
  | protokollantragAnm1oder2
  /-- Z 1 lit a: Vergleich. -/
  | vergleich
  /-- Z 1 lit b: Klagserweiterung mit Schriftsatz. -/
  | erweiterungSchriftsatz
  /-- Z 1 lit b: Klagserweiterung ohne vorherigen Schriftsatz. -/
  | erweiterungOhneSchriftsatz
  /-- Z 1 lit c: Rechtsmittel zweiter oder dritter Instanz (und Anmerkung 1a zur TP 2 und 3). -/
  | rechtsmittelZivil
  /-- Z 1 lit c: sozialgerichtliches Verfahren (TP 1 Z II). Vorausgesetzt ist, dass in der Instanz ein Dolmetscher nach § 75 Abs 4 ASGG
      beigezogen wurde; der Tag ist die Zustellung der Entscheidung dieser Instanz an den Versicherungsträger (`zustellung`). -/
  | sozialgerichtlich
  /-- Z 1 lit d: einstweilige Verfügung nach §§ 382b, 382c, 382d EO. -/
  | einstweiligeVerfuegungGewaltschutz
  /-- Z 1 lit e: Exekutionsantrag. -/
  | exekution
  /-- Z 1 lit e: Verfahren nach § 419 EO und Einwendungen nach §§ 35 Abs 2, 36 Abs 2 EO außer Streitsachen. -/
  | antragExekutionssonder
  /-- Dieselben Anträge als Protokollarantrag. -/
  | protokollantragExekutionssonder
  /-- Z 1 lit f aa: Insolvenzverfahren, Beschluss nach § 22 verkündet. -/
  | insolvenz (verkuendet : Bool)
  /-- Z 1 lit f bb: Reorganisationsverfahren. -/
  | reorganisation
  /-- Z 1 lit f bb: (vereinfachtes) Restrukturierungsverfahren. -/
  | restrukturierung (verkuendet : Bool)
  /-- Z 1 lit g: Verlassenschaftsgericht. -/
  | verlassenschaft
  /-- Z 1 lit h: außerstreitig nach TP 12 lit a bis c, f und j. -/
  | ausserstreitEingabe
  | ausserstreitProtokoll
  /-- Z 1 lit h: Vereinbarung nach § 55a Abs 2 EheG oder anderer Vergleich. -/
  | ausserstreitVergleich
  /-- Z 1 lit i: außerstreitig nach TP 12 lit d, rechtskräftige Beendigung. -/
  | ausserstreitLitD
  /-- Z 1 lit i: TP 12 lit d Anmerkung 4: Beendigung. -/
  | ausserstreitLitDAnm4
  /-- Z 1 lit i: TP 12 lit h Z 2 (Kinderbeistand), erstmals oder n weitere Jahre. -/
  | kinderbeistandAb (weitere : Nat)
  /-- Z 1 lit i: TP 12 lit i Z 2 (Besuchsmittler), erstmals oder n weitere Quartale. -/
  | besuchsmittlerAb (weitere : Nat)
  /-- Z 1 lit j: Rechtsmittelgebühren. -/
  | rechtsmittelschriftLitJ
  /-- Z 1 lit k: TP 13a lit a (beim OLG Wien) oder lit b bis d. -/
  | verwaltungsrechtsmittel
  /-- Z 2: Eingabengebühr. -/
  | eingabe
  | protokolleingabe
  /-- Z 3 lit a: Unterhalt (TP 7 Z I lit a, b): Rechtskraft, beim Unterhaltsvergleich die Beurkundung. -/
  | unterhaltEntscheidung
  | unterhaltVergleich
  /-- Z 3 lit b: Pflegschaftssachen nach TP 7 Z I lit c. -/
  | pflegschaft
  /-- Z 4: Eintragung; `selbstberechnungPerVerordnung`: eine Verordnung nach § 26a Abs 3 knüpft an die Fälligkeit der GrESt an. Die
      Verordnung kann das nur für die Eintragungsgebühr nach TP 9 lit b Z 1 festsetzen. -/
  | eintragung (selbstberechnungPerVerordnung : Bool)
  /-- Z 5: Urkundenhinterlegung, pfandweise Beschreibung, Einreihung. -/
  | bewilligungZ5
  /-- Z 6: Amtshandlungen nach TP 11 lit c (NTG). -/
  | ntgAmtshandlung
  /-- Z 7: Anträge nach TP 14 und TP 15 lit g. -/
  | antragZ7
  | protokollantragZ7
  /-- Z 7a: TP 14 Z 7: erstmalige Eintragung oder Aufrechterhaltung. -/
  | ersteintragungZ7a
  | aufrechterhaltungZ7a
  /-- Z 7c: Bekanntmachung in der Ediktsdatei. -/
  | bekanntmachung
  /-- Z 8: Kopien, Auszüge, Amtsbestätigungen, Apostillen. -/
  | kopie
  /-- Z 8a: elektronische Abfrage. -/
  | abfrage
  /-- Z 9: sonstige Amtshandlungen und Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Tage der Ereignisse; `none`: nicht eingetreten oder nicht bekannt. -/
structure Ereignisse where
  ueberreichung : Option Datum
  niederschriftBeginn : Option Datum
  beurkundung : Option Datum
  zustellung : Option Datum
  rechtskraft : Option Datum
  verkuendung : Option Datum
  abgabeGeschaeftsstelle : Option Datum
  vornahme : Option Datum
  bewilligung : Option Datum
  einlangen : Option Datum
  beendigung : Option Datum
  letzterSchritt : Option Datum
  grestFaelligkeit : Option Datum
  verlaengerungBeginn : Option Datum
  ntgZeitpunkt : Option Datum
  bestellungVeranlassung : Option Datum
  abfrageTag : Option Datum
  amtshandlungBeginn : Option Datum
  deriving DecidableEq, Repr

/-- Kein Ereignis eingetreten. -/
def keine : Ereignisse := ⟨none, none, none, none, none, none, none, none, none, none, none, none, none, none, none, none, none, none⟩

/-- Der früheste zweier Termine, wenn beide feststehen; sonst der feststehende. -/
def frueher : Option Datum → Option Datum → Option Datum
  | some a, some b => some (if Datum.lt b a then b else a)
  | some a, none => some a
  | none, b => b

/-- Der Zeitpunkt, mit dem der Anspruch des Bundes nach § 2 entsteht, nach dem Text der Ziffer; ohne Fassungsprüfung.
    Fristen nach lit i zählen ab Zustellung des Bestellungsbeschlusses (`zustellung`) bzw. ab Beauftragung
    (`bestellungVeranlassung`), lit k ab Einlangen; die Tage rücken nicht (bloßer Zeitablauf). -/
def zeitpunktKern : Tatbestand → Ereignisse → Option Datum
  | .klage, e | .antragAnm1oder2, e => e.ueberreichung
  | .protokollantragAnm1oder2, e => e.niederschriftBeginn
  | .vergleich, e => e.beurkundung
  | .erweiterungSchriftsatz, e => e.ueberreichung
  | .erweiterungOhneSchriftsatz, e => e.niederschriftBeginn
  | .rechtsmittelZivil, e => e.ueberreichung
  | .sozialgerichtlich, e => e.zustellung
  | .einstweiligeVerfuegungGewaltschutz, e => e.rechtskraft
  | .exekution, e => e.ueberreichung
  | .antragExekutionssonder, e => e.ueberreichung
  | .protokollantragExekutionssonder, e => e.niederschriftBeginn
  | .insolvenz true, e => e.verkuendung
  | .insolvenz false, e => e.zustellung
  | .reorganisation, e => e.zustellung
  | .restrukturierung true, e => e.verkuendung
  | .restrukturierung false, e => e.zustellung
  | .verlassenschaft, e => e.abgabeGeschaeftsstelle
  | .ausserstreitEingabe, e => e.ueberreichung
  | .ausserstreitProtokoll, e => e.niederschriftBeginn
  | .ausserstreitVergleich, e => e.beurkundung
  | .ausserstreitLitD, e => e.rechtskraft
  | .ausserstreitLitDAnm4, e => frueher e.beendigung (e.letzterSchritt.map (Datum.plusJahre · 1))
  | .kinderbeistandAb n, e => e.zustellung.map (Datum.plusMonate · (6 + 12 * n))
  | .besuchsmittlerAb n, e => e.bestellungVeranlassung.map (Datum.plusMonate · (5 + 3 * n))
  | .rechtsmittelschriftLitJ, e => e.ueberreichung
  | .verwaltungsrechtsmittel, e => e.einlangen.map (Datum.plusTage · 14)
  | .eingabe, e => e.ueberreichung
  | .protokolleingabe, e => e.niederschriftBeginn
  | .unterhaltEntscheidung, e => e.rechtskraft
  | .unterhaltVergleich, e => e.beurkundung
  | .pflegschaft, e => e.zustellung
  | .eintragung false, e => e.vornahme
  | .eintragung true, e => e.grestFaelligkeit
  | .bewilligungZ5, e => e.bewilligung
  | .ntgAmtshandlung, e => e.ntgZeitpunkt
  | .antragZ7, e => e.ueberreichung
  | .protokollantragZ7, e => e.niederschriftBeginn
  | .ersteintragungZ7a, e => e.vornahme
  | .aufrechterhaltungZ7a, e => e.verlaengerungBeginn
  | .bekanntmachung, e => e.vornahme
  | .kopie, e => e.bestellungVeranlassung
  | .abfrage, e => e.abfrageTag
  | .sonstiges, e => e.amtshandlungBeginn

/-- § 2: Entstehung des Anspruchs. `none`: Ereignis fehlt, oder der Tag liegt vor der gelesenen Fassung, oder (Gewaltschutz-
    verfügung) vor dem 1. Oktober 2026, weil die alte Regel dafür hier nicht gelesen ist. Für Klage, Antrag, Vergleich,
    Erweiterung und Rechtsmittel stimmt die alte Fassung im Zeitpunkt überein (außer dem neuen Vorbehalt der lit d).
    @key 10002667/art1p2/t1/satz1
    @key 10002667/art1p2/z1/satz1
    @key 10002667/art1p2/z1/lita
    @key 10002667/art1p2/z1/litb
    @key 10002667/art1p2/z1/litc/satz1
    @key 10002667/art1p2/z1/litd
    @key 10002667/art1p2/z1/lite
    @key 10002667/art1p2/z1/litf/satz1
    @key 10002667/art1p2/z1/litf/litaa
    @key 10002667/art1p2/z1/litf/litbb
    @key 10002667/art1p2/z1/litg
    @key 10002667/art1p2/z1/lith
    @key 10002667/art1p2/z1/liti
    @key 10002667/art1p2/z1/litj
    @key 10002667/art1p2/z1/litk
    @key 10002667/art1p2/z2
    @key 10002667/art1p2/z3/satz1
    @key 10002667/art1p2/z3/lita
    @key 10002667/art1p2/z3/litb
    @key 10002667/art1p2/z4
    @key 10002667/art1p2/z5
    @key 10002667/art1p2/z6
    @key 10002667/art1p2/z7
    @key 10002667/art1p2/z7a
    @key 10002667/art1p2/z7c
    @key 10002667/art1p2/z8
    @key 10002667/art1p2/z8a
    @key 10002667/art1p2/z9 -/
def anspruchEntsteht (t : Tatbestand) (e : Ereignisse) : Option Datum :=
  match zeitpunktKern t e with
  | none => none
  | some d =>
    if Datum.lt d lesestand2 then none
    else if t = .einstweiligeVerfuegungGewaltschutz ∧ Datum.lt d neuerStand then none
    else some d

/-- Was aus der Anmeldung einer Berufung nach mündlicher Verkündung folgt (§ 2 Z 1 lit c). -/
inductive Anmeldeviertel where
  /-- Vor dem 1. Oktober 2026 kennt das Gesetz kein Viertel. -/
  | keinViertel
  /-- Die Berufung wurde erhoben: das Viertel ist nicht gesondert zu entrichten. -/
  | nichtGesondertZuEntrichten
  /-- Entstanden, aber noch nicht fällig (die Berufungsfrist läuft). -/
  | entstandenNichtFaellig
  /-- Fällig: die vierwöchige Berufungsfrist ist ohne Berufung verstrichen. -/
  | faellig
  deriving DecidableEq, Repr

/-- § 2 Z 1 lit c Satz 2: Ein Viertel der Pauschalgebühr zweiter Instanz entsteht mit der Anmeldung; „Dieser Betrag ist aber nur
    dann zu entrichten, wenn die Berufung nicht erhoben wird, und wird mit Verstreichen der vierwöchigen Berufungsfrist ab
    Zustellung des vollschriftlichen Urteils fällig“. Ob die Frist verstrichen ist, rechnet die ZPO (Eingabe).
    @key 10002667/art1p2/z1/litc/satz2 -/
def berufungsanmeldung (anmeldung : Datum) (berufungErhoben berufungsfristVerstrichen : Bool) : Anmeldeviertel :=
  if Datum.lt anmeldung neuerStand then .keinViertel
  else if berufungErhoben then .nichtGesondertZuEntrichten
  else if berufungsfristVerstrichen then .faellig
  else .entstandenNichtFaellig

/-! ## § 3: Nur einmal je Verfahren und je Instanz -/

inductive Verfahrensart where
  | zivilgerichtlich
  | exekution
  | andereEingabe
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Zahl der Pauschalgebühren bei mehreren Anträgen oder Personen. Satz 1 (Zivil- und Exekutionsverfahren) ohne
    Vorbehalt, Satz 2 (andere Eingaben) nur, „sofern in der Folge nicht etwas anderes bestimmt ist“. Die Zahl der Anträge und
    Personen ist ohne Bedeutung. Die Regel gilt für verfahrenseinleitende Eingaben (VwGH Ra 2023/16/0066); für andere `none`.
    @key 10002667/art1p3/abs1/satz1
    @key 10002667/art1p3/abs1/satz2 -/
def anzahlAbs1 (art : Verfahrensart) (_antraege _personen : Nat) (verfahrenseinleitend etwasAnderesBestimmt : Bool)
    (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand3 then none
  else if !verfahrenseinleitend then none
  else match art with
    | .zivilgerichtlich | .exekution => some 1
    | .andereEingabe => if etwasAnderesBestimmt then none else some 1

inductive Folge3 where
  | keineWeitereGebuehr
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Zur Verbesserung zurückgestellt und neuerlich überreicht: keine weitere Gebühr.
    @key 10002667/art1p3/abs2 -/
def verbesserungAbs2 (zurVerbesserungZurueckgestellt neuUeberreicht : Bool) (tag : Datum) : Folge3 :=
  if Datum.lt tag lesestand3 then .nichtGeregelt
  else if zurVerbesserungZurueckgestellt && neuUeberreicht then .keineWeitereGebuehr
  else .nichtGeregelt

/-- Die Gruppen des § 3 Abs 3 (je Instanz). -/
inductive GruppeAbs3 where
  | zivil123
  | exekution4
  | einwendungenUndRechtsmittel567
  | ausserstreit12
  | privatanklage13
  | verwaltungsrechtsmittel13a
  deriving DecidableEq, Repr

inductive Gebuehrenbestand where
  | bleibt
  | erlischt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Die Pauschalgebühr ist zu entrichten, „ohne Rücksicht darauf“, ob das Verfahren bis zum Ende durchgeführt oder
    über den einleitenden Schriftsatz entschieden wird, soweit nichts anderes angeordnet ist (`andersAngeordnet`, etwa Ermäßigungen).
    @key 10002667/art1p3/abs3/satz1
    @key 10002667/art1p3/abs3/z1
    @key 10002667/art1p3/abs3/z2
    @key 10002667/art1p3/abs3/z3
    @key 10002667/art1p3/abs3/z4
    @key 10002667/art1p3/abs3/z5
    @key 10002667/art1p3/abs3/z6
    @key 10002667/art1p3/abs3/s1/satz1 -/
def bestandBeiUnvollstaendigemVerfahren (_gruppe : GruppeAbs3) (_bisZumEnde _entschieden andersAngeordnet : Bool)
    (tag : Datum) : Gebuehrenbestand :=
  if Datum.lt tag lesestand3 then .nichtGeregelt
  else if andersAngeordnet then .nichtGeregelt
  else .bleibt

/-- § 3 Abs 3 Schlussteil Satz 2: Neben der Pauschalgebühr sind für die Instanz keine weiteren Gerichtsgebühren zu entrichten,
    „Unbeschadet der Tarifpost 15“; zur Tarifpost 15 sagt der Satz nichts (`none`).
    @key 10002667/art1p3/abs3/s1/satz2 -/
def weitereGebuehrZulaessig (istTarifpost15 : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag lesestand3 then none
  else if istTarifpost15 then none else some false

/-- Die Verfahren des § 3 Abs 4 Satz 1; `andere` steht für jedes nicht aufgezählte. -/
inductive Verfahrensart4 where
  | zivilgerichtlich
  | exekution
  | insolvenz
  /-- Erstinstanzliche Verfahren in Pflegschaftssachen nach TP 7 Z I lit c Z 1. -/
  | pflegschaftErsteInstanzTP7Ic1
  /-- Einwendungen gegen Exekutionstitel in Unterhalts- und Unterhaltsvorschusssachen. -/
  | einwendungenUnterhalt
  | rechtsmittelPflegschaftUnterhalt
  | sonstigesAusserstreit
  | privatanklage
  | rechtsmittelVerwaltungsbehoerde
  | andere
  deriving DecidableEq, Repr

/-- § 3 Abs 4 Satz 1: Steht die Pflicht zu dieser Verfahrensart und Instanz in der Aufzählung, berührt eine Aufhebung oder
    Abänderung sie nicht (`bleibt`), sonst `nichtGeregelt`: nicht aufgezählte Verfahren, die Pflegschaftssachen nach TP 7 Z I lit c
    außerhalb der ersten Instanz, Rechtsmittelverfahren in erster Instanz und die dritte Instanz (VwGH Ra 2023/16/0066).
    Vor dem gelesenen Stand `nichtGeregelt`.
    @key 10002667/art1p3/abs4/satz1 -/
def bestandNachAufhebung (art : Verfahrensart4) (instanz : Nat) (tag : Datum) : Gebuehrenbestand :=
  if Datum.lt tag lesestand3 then .nichtGeregelt
  else match art with
    | .andere => .nichtGeregelt
    | .pflegschaftErsteInstanzTP7Ic1 => if instanz = 1 then .bleibt else .nichtGeregelt
    | .rechtsmittelPflegschaftUnterhalt | .rechtsmittelVerwaltungsbehoerde => if instanz = 2 then .bleibt else .nichtGeregelt
    | _ => if instanz = 1 ∨ instanz = 2 then .bleibt else .nichtGeregelt

/-- § 3 Abs 4 Satz 2: Wird das Verfahren nach Aufhebung der Entscheidung fortgesetzt, ist die Pauschalgebühr für die Instanz nur
    einmal zu entrichten. `none`: kein Fall des Satzes 1 oder nicht nach Aufhebung fortgesetzt.
    @key 10002667/art1p3/abs4/satz2 -/
def anzahlNachFortsetzung (art : Verfahrensart4) (instanz : Nat) (nachAufhebungFortgesetzt : Bool) (tag : Datum) : Option Nat :=
  if bestandNachAufhebung art instanz tag = .bleibt ∧ nachAufhebungFortgesetzt = true then some 1 else none

/-- Die Gruppen des § 3 Abs 5 (zweite und dritte Instanz). -/
inductive GruppeAbs5 where
  | zivilUndExekution
  | insolvenz
  | pflegschaftUnterhalt
  | sonstigeAusserstreit
  | verwaltungsrechtsmittelKammern
  deriving DecidableEq, Repr

/-- Wie mehrere Personen ihr Rechtsmittel einbringen. -/
inductive Rechtsmittelform where
  | gemeinsam
  | gesondert
  deriving DecidableEq, Repr

/-- § 3 Abs 5: Zahl der Gebühren in zweiter und dritter Instanz: „von jedem Rechtsmittelwerber nur einmal“, auch wenn er die
    Instanz mehrmals anruft. Bei gesonderten Schriftsätzen zahlt jeder (VwGH Ra 2016/16/0095). Erheben mehrere gemeinsam ein
    Rechtsmittel in Zivil- und Exekutionsverfahren (TP 2, 3, 4), ist es eine Gebühr: § 19a Abs 1 erhöht sie dafür um den
    Streitgenossenzuschlag, § 7 Abs 4 lässt für denselben Betrag zur ungeteilten Hand haften. Für die anderen Gruppen sagt der
    Wortlaut nichts Eindeutiges (`none`). `none` auch: Instanz außerhalb zwei und drei.
    @key 10002667/art1p3/abs5/satz1
    @key 10002667/art1p3/abs5/z1
    @key 10002667/art1p3/abs5/z2
    @key 10002667/art1p3/abs5/z3
    @key 10002667/art1p3/abs5/z4
    @key 10002667/art1p3/abs5/z5
    @key 10002667/art1p3/abs5/s1/satz1 -/
def anzahlAbs5 (gruppe : GruppeAbs5) (instanz rechtsmittelwerber _anrufungen : Nat) (form : Rechtsmittelform) (tag : Datum) :
    Option Nat :=
  if Datum.lt tag lesestand3 then none
  else if instanz = 2 ∨ instanz = 3 then
    match form with
    | .gesondert => some rechtsmittelwerber
    | .gemeinsam =>
      if rechtsmittelwerber ≤ 1 then some rechtsmittelwerber
      else if gruppe = .zivilUndExekution then some 1 else none
  else none

/-- § 3 Abs 5 Schlussteil Satz 2: Für die Anrufung des OGH ist die Gebühr zu entrichten, gleich ob das Rechtsmittel ordentlich
    oder außerordentlich ist.
    @key 10002667/art1p3/abs5/s1/satz2 -/
def ogGebuehrZuEntrichten (_ausserordentlich : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag lesestand3 then none else some true

/-! ## § 30: Erlöschen -/

/-- § 30 Abs 1: Ist nichts anderes bestimmt, erlischt die Gebührenpflicht, „wenn sie durch eine nachfolgende Entscheidung berührt
    wird“. Die Fälle, in denen § 3 Abs 4 die Pflicht bestehen lässt (`bestandNachAufhebung`), bleiben. Ohne berührende
    Entscheidung sagt der Absatz nichts (`nichtGeregelt`), ebenso vor dem gelesenen Stand.
    @key 10002667/art1p30/abs1 -/
def erloeschenDurchEntscheidung (beruehrt : AustrianLawLean.Grundlagen.Wertung.Wertung) (andersBestimmt : Bool)
    (art : Verfahrensart4) (instanz : Nat) (tag : Datum) : Gebuehrenbestand :=
  if Datum.lt tag lesestand3 then .nichtGeregelt
  else if andersBestimmt then .nichtGeregelt
  else match beruehrt with
    | .ja => if bestandNachAufhebung art instanz tag = .bleibt then .bleibt else .erlischt
    | .nein => .nichtGeregelt
    | .offen => .nichtGeregelt

/-- § 30 Abs 2: Hängt die Amtshandlung von der Entrichtung ab und unterbleibt sie, erlischt die Pflicht.
    @key 10002667/art1p30/abs2 -/
def erloeschenUnterbliebeneAmtshandlung (vonEntrichtungAbhaengig unterbleibt : Bool) : Gebuehrenbestand :=
  if vonEntrichtungAbhaengig && unterbleibt then .erlischt else .nichtGeregelt

/-- § 30 Abs 2a Satz 1: Eintragungsgebühr, entstanden zum Zeitpunkt der GrESt-Fälligkeit, Eintragung nicht vorgenommen.
    @key 10002667/art1p30/abs2a/satz1 -/
def erloeschenOhneEintragung (entstandenZurGrestFaelligkeit eintragungVorgenommen : Bool) : Gebuehrenbestand :=
  if entstandenZurGrestFaelligkeit && !eintragungVorgenommen then .erlischt else .nichtGeregelt

/-- § 30 Abs 2a Satz 2: Die zahlende Partei „kann die Rückzahlung der Gebühr verlangen“, wenn sie die Bescheinigung des Finanzamts
    vorlegt, dass die Eintragungsgebühr dort entrichtet worden ist; ohne Bescheinigung sagt der Satz nichts (`none`).
    @key 10002667/art1p30/abs2a/satz2 -/
def rueckzahlungNachBescheinigung (selbstGezahlt bescheinigungVorgelegt : Bool) : Option Bool :=
  if selbstGezahlt && bescheinigungVorgelegt then some true else none

/-- § 30 Abs 2a Satz 3: Wird nach der Rückzahlung eingetragen, wird die Gebühr mit der Vornahme fällig (§ 2 Z 4 erster Halbsatz)
    und nach dem GEG eingebracht. `none`: ohne Rückzahlung oder ohne Eintragung nicht berührt.
    @key 10002667/art1p30/abs2a/satz3
    @nicht-modelliert 10002667/art1p30/abs2a/satz4: Anmerkung über die aufgehobenen Abs 3, 3a und 4, keine Regel -/
def neuerlicheFaelligkeit (rueckgezahlt : Bool) (eintragungAm : Option Datum) : Option Datum :=
  if rueckgezahlt then eintragungAm else none

/-! ## Sätze -/

/-- Pauschalgebühren mit festem Betrag gelten als fest, Hundert- und Tausendsatzgebühren nicht; unter den laufenden Kosten ist
    die Vorgabe verfehlt. -/
theorem ggg1_formen_und_bemessung :
    giltAlsFest .pauschalBetrag = true ∧ giltAlsFest .hundertsatz = false ∧ giltAlsFest .tausendsatz = false ∧
      giltAlsFest .festerBetrag = true ∧
      abfragegebuehrBemessung 99 100 .ja = .verfehlt ∧ abfragegebuehrBemessung 100 100 .ja = .deckt ∧
      abfragegebuehrBemessung 100 100 .offen = .zuPruefen ∧ abfragegebuehrBemessung 100 100 .nein = .verfehlt := by decide

/-- Beim Überreichen zählt nur die Überreichung, bei Protokollaranträgen nur der Beginn der Niederschrift, beim Vergleich
    die Beurkundung. -/
theorem ggg2_das_richtige_ereignis :
    anspruchEntsteht .klage { keine with ueberreichung := some ⟨2026, 11, 3⟩, rechtskraft := some ⟨2026, 12, 1⟩ } = some ⟨2026, 11, 3⟩ ∧
      anspruchEntsteht .klage { keine with rechtskraft := some ⟨2026, 12, 1⟩ } = none ∧
      anspruchEntsteht .vergleich { keine with ueberreichung := some ⟨2026, 11, 3⟩ } = none ∧
      anspruchEntsteht .vergleich { keine with beurkundung := some ⟨2026, 11, 3⟩ } = some ⟨2026, 11, 3⟩ ∧
      anspruchEntsteht .unterhaltEntscheidung { keine with ueberreichung := some ⟨2026, 11, 3⟩, rechtskraft := some ⟨2027, 1, 5⟩ }
        = some ⟨2027, 1, 5⟩ ∧
      anspruchEntsteht .erweiterungOhneSchriftsatz { keine with niederschriftBeginn := some ⟨2026, 11, 3⟩ } = some ⟨2026, 11, 3⟩ ∧
      anspruchEntsteht (.eintragung false) { keine with vornahme := some ⟨2027, 2, 1⟩, grestFaelligkeit := some ⟨2027, 1, 1⟩ }
        = some ⟨2027, 2, 1⟩ ∧
      anspruchEntsteht (.eintragung true) { keine with vornahme := some ⟨2027, 2, 1⟩, grestFaelligkeit := some ⟨2027, 1, 1⟩ }
        = some ⟨2027, 1, 1⟩ := by decide

set_option maxRecDepth 100000 in
/-- Fristen der Z 1 lit i und k: sechs Monate, dann je zwölf; fünf Monate, dann je drei; vierzehn Tage; spätestens ein Jahr
    nach dem letzten Schritt. -/
theorem ggg2_fristen :
    anspruchEntsteht (.kinderbeistandAb 0) { keine with zustellung := some ⟨2026, 1, 15⟩ } = some ⟨2026, 7, 15⟩ ∧
      anspruchEntsteht (.kinderbeistandAb 1) { keine with zustellung := some ⟨2026, 1, 15⟩ } = some ⟨2027, 7, 15⟩ ∧
      anspruchEntsteht (.besuchsmittlerAb 1) { keine with bestellungVeranlassung := some ⟨2026, 1, 15⟩ } = some ⟨2026, 9, 15⟩ ∧
      anspruchEntsteht .verwaltungsrechtsmittel { keine with einlangen := some ⟨2026, 12, 20⟩ } = some ⟨2027, 1, 3⟩ ∧
      anspruchEntsteht .ausserstreitLitDAnm4 { keine with letzterSchritt := some ⟨2026, 3, 1⟩ } = some ⟨2027, 3, 1⟩ ∧
      anspruchEntsteht .ausserstreitLitDAnm4 { keine with beendigung := some ⟨2026, 9, 1⟩, letzterSchritt := some ⟨2026, 3, 1⟩ }
        = some ⟨2026, 9, 1⟩ := by decide

/-- Grenztage: vor dem 1. Mai 2022 keine Antwort, die Gewaltschutzverfügung erst ab dem 1. Oktober 2026; die Eintragung hängt an
    ihrer Vornahme. -/
theorem ggg2_grenztage :
    anspruchEntsteht .klage { keine with ueberreichung := some ⟨2022, 4, 30⟩ } = none ∧
      anspruchEntsteht .klage { keine with ueberreichung := some ⟨2022, 5, 1⟩ } = some ⟨2022, 5, 1⟩ ∧
      anspruchEntsteht .einstweiligeVerfuegungGewaltschutz { keine with rechtskraft := some ⟨2026, 9, 30⟩ } = none ∧
      anspruchEntsteht .einstweiligeVerfuegungGewaltschutz { keine with rechtskraft := some ⟨2026, 10, 1⟩ } = some ⟨2026, 10, 1⟩ ∧
      berufungsanmeldung ⟨2026, 9, 30⟩ false true = .keinViertel ∧
      berufungsanmeldung ⟨2026, 10, 1⟩ false true = .faellig ∧
      berufungsanmeldung ⟨2026, 10, 1⟩ false false = .entstandenNichtFaellig ∧
      berufungsanmeldung ⟨2026, 10, 1⟩ true true = .nichtGesondertZuEntrichten := by decide

/-- § 3 Abs 1: Zahl der Anträge und Personen ändert nichts; bei anderen Eingaben geht eine andere Bestimmung vor. -/
theorem ggg3_einmal_gleich_wie_viele (art : Verfahrensart) (a b a' b' : Nat) (v e : Bool) (t : Datum) :
    anzahlAbs1 art a b v e t = anzahlAbs1 art a' b' v e t := by rfl

theorem ggg3_abs1_beispiele :
    anzahlAbs1 .zivilgerichtlich 3 4 true true ⟨2026, 12, 1⟩ = some 1 ∧
      anzahlAbs1 .andereEingabe 1 1 true true ⟨2026, 12, 1⟩ = none ∧
      anzahlAbs1 .andereEingabe 2 1 true false ⟨2026, 12, 1⟩ = some 1 ∧
      anzahlAbs1 .zivilgerichtlich 1 1 false false ⟨2026, 12, 1⟩ = none ∧
      anzahlAbs1 .exekution 1 1 true false ⟨2017, 7, 31⟩ = none := by decide

/-- § 3 Abs 2 bis 5: Verbesserung, Verfahrensende, Aufhebung, Rechtsmittelwerber. -/
theorem ggg3_abs2_bis_5 :
    verbesserungAbs2 true true ⟨2026, 1, 2⟩ = .keineWeitereGebuehr ∧
      verbesserungAbs2 true false ⟨2026, 1, 2⟩ = .nichtGeregelt ∧ verbesserungAbs2 false true ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      bestandBeiUnvollstaendigemVerfahren .zivil123 false false false ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandBeiUnvollstaendigemVerfahren .privatanklage13 false true true ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      weitereGebuehrZulaessig false ⟨2026, 1, 2⟩ = some false ∧ weitereGebuehrZulaessig true ⟨2026, 1, 2⟩ = none ∧
      bestandNachAufhebung .zivilgerichtlich 2 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .zivilgerichtlich 3 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      anzahlAbs5 .zivilUndExekution 2 2 5 .gesondert ⟨2026, 1, 2⟩ = some 2 ∧
      anzahlAbs5 .insolvenz 1 2 1 .gesondert ⟨2026, 1, 2⟩ = none ∧
      ogGebuehrZuEntrichten true ⟨2026, 1, 2⟩ = some true ∧ ogGebuehrZuEntrichten false ⟨2026, 1, 2⟩ = some true := by decide

/-- § 30 Abs 1 und § 3 Abs 4 widersprechen einander nicht: Wo § 3 Abs 4 die Pflicht bestehen lässt, erlischt sie durch die
    aufhebende Entscheidung nicht. -/
theorem ggg30_abs1_folgt_abs4 (a : Verfahrensart4) (i : Nat) (t : Datum) (h : bestandNachAufhebung a i t = .bleibt) :
    erloeschenDurchEntscheidung .ja false a i t = .bleibt := by
  have hd : Datum.lt t lesestand3 = false := by
    cases hl : Datum.lt t lesestand3 with
    | false => rfl
    | true => simp [bestandNachAufhebung, hl] at h
  unfold erloeschenDurchEntscheidung
  simp [h, hd]

theorem ggg30_beispiele :
    erloeschenDurchEntscheidung .ja false .zivilgerichtlich 3 ⟨2026, 1, 2⟩ = .erlischt ∧
      erloeschenDurchEntscheidung .ja false .andere 1 ⟨2026, 1, 2⟩ = .erlischt ∧
      erloeschenDurchEntscheidung .nein false .andere 1 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      erloeschenDurchEntscheidung .offen false .andere 1 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      erloeschenDurchEntscheidung .ja true .zivilgerichtlich 1 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      erloeschenDurchEntscheidung .ja false .andere 1 ⟨2017, 8, 1⟩ = .erlischt ∧
      erloeschenDurchEntscheidung .ja false .andere 1 ⟨2017, 7, 31⟩ = .nichtGeregelt ∧
      erloeschenUnterbliebeneAmtshandlung true true = .erlischt ∧ erloeschenUnterbliebeneAmtshandlung false true = .nichtGeregelt ∧
      erloeschenOhneEintragung true false = .erlischt ∧ erloeschenOhneEintragung true true = .nichtGeregelt ∧
      erloeschenOhneEintragung false false = .nichtGeregelt ∧
      rueckzahlungNachBescheinigung true true = some true ∧ rueckzahlungNachBescheinigung true false = none ∧
      neuerlicheFaelligkeit true (some ⟨2027, 1, 2⟩) = some ⟨2027, 1, 2⟩ ∧ neuerlicheFaelligkeit false (some ⟨2027, 1, 2⟩) = none ∧
      neuerlicheFaelligkeit true none = none := by decide

/-- Stichtag der gelesenen Fassung des § 3: am 1. August 2017 antwortet jede Funktion, am Tag davor keine. -/
theorem ggg3_stichtag :
    anzahlAbs1 .zivilgerichtlich 1 1 true false ⟨2017, 8, 1⟩ = some 1 ∧
      verbesserungAbs2 true true ⟨2017, 8, 1⟩ = .keineWeitereGebuehr ∧ verbesserungAbs2 true true ⟨2017, 7, 31⟩ = .nichtGeregelt ∧
      bestandBeiUnvollstaendigemVerfahren .zivil123 false false false ⟨2017, 8, 1⟩ = .bleibt ∧
      bestandBeiUnvollstaendigemVerfahren .zivil123 false false false ⟨2017, 7, 31⟩ = .nichtGeregelt ∧
      weitereGebuehrZulaessig false ⟨2017, 8, 1⟩ = some false ∧ weitereGebuehrZulaessig false ⟨2017, 7, 31⟩ = none ∧
      bestandNachAufhebung .exekution 1 ⟨2017, 8, 1⟩ = .bleibt ∧
      bestandNachAufhebung .exekution 1 ⟨2017, 7, 31⟩ = .nichtGeregelt ∧
      bestandNachAufhebung .zivilgerichtlich 0 ⟨2017, 8, 1⟩ = .nichtGeregelt ∧
      anzahlAbs5 .zivilUndExekution 2 3 1 .gesondert ⟨2017, 8, 1⟩ = some 3 ∧
      anzahlAbs5 .zivilUndExekution 3 3 1 .gesondert ⟨2017, 8, 1⟩ = some 3 ∧
      anzahlAbs5 .zivilUndExekution 4 3 1 .gesondert ⟨2017, 8, 1⟩ = none ∧
      anzahlAbs5 .zivilUndExekution 2 3 1 .gesondert ⟨2017, 7, 31⟩ = none ∧
      ogGebuehrZuEntrichten false ⟨2017, 8, 1⟩ = some true ∧ ogGebuehrZuEntrichten false ⟨2017, 7, 31⟩ = none := by decide

/-- § 3 Abs 3: Ob das Verfahren zu Ende geführt und ob über den Schriftsatz entschieden wird, ändert nichts. -/
theorem ggg3_abs3_gleich_ob_zu_ende (g : GruppeAbs3) (b e b' e' x : Bool) (t : Datum) :
    bestandBeiUnvollstaendigemVerfahren g b e x t = bestandBeiUnvollstaendigemVerfahren g b' e' x t := by rfl

/-- § 3 Abs 5: Wie oft die Instanz angerufen wird und ob das Rechtsmittel an den OGH außerordentlich ist, ändert nichts. -/
theorem ggg3_abs5_gleich_wie_oft (g : GruppeAbs5) (i w n n' : Nat) (f : Rechtsmittelform) (t : Datum) (o o' : Bool) :
    anzahlAbs5 g i w n f t = anzahlAbs5 g i w n' f t ∧ ogGebuehrZuEntrichten o t = ogGebuehrZuEntrichten o' t :=
  ⟨rfl, rfl⟩

/-- § 3 Abs 5: Zwei gemeinsame Rechtsmittelwerber zahlen im Zivilverfahren eine Gebühr, getrennt zwei; in Insolvenzsachen ist
    die gemeinsame Eingabe offen. -/
theorem ggg3_abs5_gemeinsam_und_gesondert :
    anzahlAbs5 .zivilUndExekution 2 2 1 .gemeinsam ⟨2026, 1, 2⟩ = some 1 ∧
      anzahlAbs5 .zivilUndExekution 2 2 1 .gesondert ⟨2026, 1, 2⟩ = some 2 ∧
      anzahlAbs5 .insolvenz 2 2 1 .gemeinsam ⟨2026, 1, 2⟩ = none ∧
      anzahlAbs5 .pflegschaftUnterhalt 3 2 1 .gemeinsam ⟨2026, 1, 2⟩ = none ∧
      anzahlAbs5 .insolvenz 2 1 1 .gemeinsam ⟨2026, 1, 2⟩ = some 1 ∧
      anzahlAbs5 .insolvenz 2 0 1 .gemeinsam ⟨2026, 1, 2⟩ = some 0 ∧
      anzahlAbs5 .zivilUndExekution 1 2 1 .gemeinsam ⟨2026, 1, 2⟩ = none := by decide

/-- § 3 Abs 4: nur die aufgezählten Verfahren, je Instanz; nach Aufhebung fortgesetzt nur eine Gebühr. -/
theorem ggg3_abs4_aufzaehlung :
    bestandNachAufhebung .insolvenz 2 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .pflegschaftErsteInstanzTP7Ic1 1 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .pflegschaftErsteInstanzTP7Ic1 2 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      bestandNachAufhebung .einwendungenUnterhalt 1 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .rechtsmittelPflegschaftUnterhalt 2 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .rechtsmittelPflegschaftUnterhalt 1 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      bestandNachAufhebung .sonstigesAusserstreit 1 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .privatanklage 1 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .rechtsmittelVerwaltungsbehoerde 2 ⟨2026, 1, 2⟩ = .bleibt ∧
      bestandNachAufhebung .rechtsmittelVerwaltungsbehoerde 3 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      bestandNachAufhebung .andere 1 ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      anzahlNachFortsetzung .zivilgerichtlich 1 true ⟨2026, 1, 2⟩ = some 1 ∧
      anzahlNachFortsetzung .zivilgerichtlich 1 false ⟨2026, 1, 2⟩ = none ∧
      anzahlNachFortsetzung .andere 1 true ⟨2026, 1, 2⟩ = none ∧
      anzahlNachFortsetzung .zivilgerichtlich 1 true ⟨2017, 7, 31⟩ = none := by decide

set_option maxRecDepth 100000 in
/-- Die weiteren Zeiträume der lit i, und die Beendigung allein. -/
theorem ggg2_weitere_zeitraeume :
    anspruchEntsteht (.kinderbeistandAb 2) { keine with zustellung := some ⟨2026, 1, 15⟩ } = some ⟨2028, 7, 15⟩ ∧
      anspruchEntsteht (.besuchsmittlerAb 2) { keine with bestellungVeranlassung := some ⟨2026, 1, 15⟩ } = some ⟨2026, 12, 15⟩ ∧
      anspruchEntsteht .ausserstreitLitDAnm4 { keine with beendigung := some ⟨2026, 9, 1⟩ } = some ⟨2026, 9, 1⟩ := by decide

end AustrianLawLean.GGG.Gebuehrenpflicht
