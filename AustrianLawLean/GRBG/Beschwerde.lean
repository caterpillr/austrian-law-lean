import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Grundrechtsbeschwerde an den Obersten Gerichtshof (GRBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Grundrechtsbeschwerde-Gesetz (GRBG, BGBl. Nr. 864/1992, Gesetzesnummer 10001156): § 0 (`NOR11001161`), § 1 (`NOR12013739`), § 2 (`NOR12013740`), § 3 (`NOR12013741`),
§ 4 (`NOR12013742`), § 5 (`NOR12013743`), § 6 (`NOR12013744`), § 7 (`NOR12013745`), § 8 (`NOR12013746`), § 9 (`NOR12013747`), § 10 (`NOR12013748`), § 11 (`NOR12013749`), § 12 (`NOR12013750`), § 13 (`NOR12013751`).
Keine kundgemachte künftige Fassung. **Rang:** einfaches Bundesgesetz (Bundesgesetz über die Beschwerde an den Obersten Gerichtshof wegen Verletzung des Grundrechtes auf persönliche Freiheit); es gilt seit 1. Jänner 1993 (§ 12 Abs 1).

Zitate:
* **§ 1 Abs 1:** „Wegen Verletzung des Grundrechtes auf persönliche Freiheit durch eine strafgerichtliche Entscheidung oder Verfügung steht dem Betroffenen nach Erschöpfung des Instanzenzuges die Grundrechtsbeschwerde an den Obersten Gerichtshof zu.“
* **§ 1 Abs 2:** „Abs. 1 gilt nicht für die Verhängung und den Vollzug von Freiheitsstrafen und vorbeugenden Maßnahmen wegen gerichtlich strafbarer Handlungen.“
* **§ 2 Abs 1:** „Das Grundrecht auf persönliche Freiheit (Bundesverfassungsgesetz über den Schutz der persönlichen Freiheit, BGBl. Nr. 684/1988, Art. 5 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958) ist insbesondere
  dann verletzt, wenn die Verhängung oder Aufrechterhaltung einer Haft zum Zweck der Maßnahme außer Verhältnis steht, die Dauer einer Haft unverhältnismäßig geworden ist, die Voraussetzungen einer Haft, wie Tatverdacht oder Haftgründe, unrichtig beurteilt wurden oder sonst bei einer
  Festnahme oder Anhaltung das Gesetz unrichtig angewendet wurde.“
* **§ 2 Abs 2:** „Die Beschwerde kann auch aus Anlaß einer die Freiheitsbeschränkung beendenden Entscheidung oder Verfügung mit der Behauptung erhoben werden, daß die Entscheidung oder Verfügung zu spät getroffen worden sei.“
* **§ 3 Abs 1 Satz 2 und 3:** „Die angefochtene oder zum Anlaß der Beschwerde genommene Entscheidung oder Verfügung ist genau zu bezeichnen. Der Tag, der für den Beginn der Beschwerdefrist maßgeblich ist, (§ 4 Abs. 1) ist anzuführen.“
* **§ 3 Abs 2:** „Die Beschwerde muß von einem Verteidiger unterschrieben sein. Ist die Beschwerde nicht von einem Verteidiger unterschrieben, so ist die Eingabe vorerst zur Behebung dieses Mangels und Wiedervorlage an das Gericht erster Instanz binnen einer Woche zurückzustellen.“
* **§ 4 Abs 1:** „Die Beschwerde ist binnen 14 Tagen ab dem Tag, an dem der Betroffene von der Entscheidung oder Verfügung Kenntnis erlangt hat, beim Gericht erster Instanz einzubringen. Die Frist ist auch gewahrt, wenn die Beschwerde rechtzeitig bei einem im Instanzenzug befaßten Gericht oder beim Obersten
  Gerichtshof eingebracht wird. Wird die Entscheidung oder Verfügung schriftlich ausgefertigt und zugestellt, so endet die Frist nicht vor Ablauf von 14 Tagen ab dem Tag der Zustellung an den Betroffenen.“
* **§ 5:** „Die Beschwerde hat keine aufschiebende Wirkung.“
* **§ 6:** „Der Oberste Gerichtshof entscheidet über die Beschwerde nach Anhörung des Generalprokurators in nichtöffentlicher Sitzung in einem Senat von drei Richtern durch Erkenntnis.“
* **§ 7 Abs 1:** „Das Erkenntnis des Obersten Gerichtshofes hat auszusprechen, ob eine Verletzung des Grundrechtes auf persönliche Freiheit stattgefunden hat, und erforderlichenfalls die angefochtene Entscheidung oder Verfügung aufzuheben.“
* **§ 7 Abs 2:** „Wird der Beschwerde stattgegeben, so sind die Gerichte verpflichtet, mit den ihnen zu Gebote stehenden rechtlichen Mitteln unverzüglich den der Rechtsanschauung des Obersten Gerichtshofes entsprechenden Rechtszustand herzustellen.“
* **§ 8:** „In einem stattgebenden Erkenntnis ist dem Bund der Ersatz der Beschwerdekosten an den Beschwerdeführer aufzuerlegen.“
* **§ 10:** „Im Verfahren über Grundrechtsbeschwerden sind, soweit dieses Bundesgesetz nichts anderes vorsieht, die für den Obersten Gerichtshof und die für das gerichtliche Strafverfahren geltenden Vorschriften sinngemäß anzuwenden.“
* **§ 11:** „Bei der Anwendung des Strafrechtlichen Entschädigungsgesetzes bedarf es keines Antrages und keiner Beschlußfassung des übergeordneten Gerichtshofes nach § 6 Abs. 1 StEG, soweit der Oberste Gerichtshof aus Anlaß einer Grundrechtsbeschwerde festgestellt hat, daß der Geschädigte im
  Grundrecht auf persönliche Freiheit verletzt wurde.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "GRBG §1"`, „GRBG §2“, „GRBG §3“, „GRBG §4“ (Justiz, mit Text); die folgenden Rechtssätze sind im RIS gelesen (Wortlaut nur in den kurzen Anführungen).
* **OGH RS0122464** (ECLI:AT:OGH0002:2007:RS0122464): »Ein nach §§ 1 Abs 1, 2 Abs 1 GRBG fassbarer Beschwerdegegenstand setzt eine strafgerichtlich angeordnete Freiheitsentziehung voraus.« Gerichtlich angeordnete Auflagen (Meldepflicht, Abnahme des Reisepasses) »werden aber [...] vom
  spezifischen Schutzzweck des Grundrechtsbeschwerdegesetzes nicht erfasst« (`Beschwerde.freiheitsentziehung`).
* **OGH RS0110492** (ECLI:AT:OGH0002:1998:RS0110492): »Bei einem durch einen Verteidiger vertretenen Beschuldigten (Angeklagten) beginnt die 14-tägige Frist für die Grundrechtsbeschwerde nicht schon mit der Zustellung an den Beschuldigten selbst, sondern erst mit jener an den Verteidiger.« Im Modell ist
  `zustellung` bei vertretenen Beschuldigten der Tag der Zustellung an den Verteidiger.
* **OGH RS0121605** (ECLI:AT:OGH0002:2006:RS0121605): »§ 2 Abs 1 GRBG bezeichnet nur unrichtige Gesetzesanwendung als Grundrechtsverletzung«; der Oberste Gerichtshof sei »nicht dazu aufgerufen, als weitere Haftbeschwerdeinstanz eigenes Ermessen an die Stelle desjenigen der angefochtenen Entscheidung zu setzen«.
  Darum sind die Gründe der Verletzung (§ 2 Abs 1) im Modell Wertungen über Rechtsfehler, nicht über Ermessen.
* **OGH RS0061460** (ECLI:AT:OGH0002:1993:RS0061460): Eine Beschwerde, die weder die angefochtene Entscheidung präzisiert noch den für den Beginn der Beschwerdefrist maßgeblichen Tag anführt, ist »wegen dieser nicht verbesserungsfähigen Formmängel als unzulässig zurückzuweisen«, weil von allen formellen
  Beschwerdevoraussetzungen nur die Unterschrift eines Verteidigers nachgeholt werden kann (`Beschwerde.formmangelNichtVerbesserbar`).
* **OGH RS0075169** (ECLI:AT:OGH0002:1996:RS0075169): »Wird einem Verbesserungsauftrag nicht binnen der Wochenfrist des § 3 Abs 2 GRBG nachgekommen, so ist die Grundrechtsbeschwerde zurückzuweisen. Eine Verlängerung dieser gesetzlichen Frist ist gemäß § 6 Abs 1 erster Satz StPO (in Verbindung mit § 10 GRBG) unzulässig« (§ 6 StPO in der damaligen Fassung). Danach ist es eine gesetzliche Frist, und die
  Fristregeln der StPO gelten über § 10 GRBG; zur Verschiebung an einem freien Tag sagt der Rechtssatz nichts. Die Zurückweisung nach Fristablauf rechnet das Modell nicht. Den Beginn der Woche nennt das Gesetz nicht; das Modell nimmt den Tag der Zurückstellung (Lesart). **OGH RS0114092** (ECLI:AT:OGH0002:2000:RS0114092): Das Fehlen allein des Tages führt nicht zur Zurückweisung, wenn sich die Rechtzeitigkeit aus den Akten ergibt.

## Rechenregel: Frist des § 4 Abs 1

„binnen 14 Tagen ab dem Tag, an dem der Betroffene von der Entscheidung oder Verfügung Kenntnis erlangt hat“: Das Fristende ist der Tag der Kenntnis plus 14 Tage (der Tag der Kenntnis zählt nicht mit; die Lesart folgt § 84 Abs 1 Z 3 StPO und der Übung bei Tagesfristen; der Wortlaut „ab dem Tag“ sagt es nicht). Mit schriftlicher
Zustellung endet die Frist „nicht vor Ablauf von 14 Tagen ab dem Tag der Zustellung“: das Ende ist der spätere der beiden Tage. Fällt das Ende auf einen Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag, ist der nächste Werktag der letzte Tag der Frist (§ 84 Abs 1 Z 5 StPO, `NOR40124598`:
„Samstage, Sonntage, gesetzliche Feiertage und der Karfreitag sind ohne Einfluss auf Beginn und Lauf einer Frist; endet eine Frist an einem solchen Tag, so gilt der nächste Werktag als letzter Tag der Frist.“). Die StPO gilt nach § 10 GRBG „sinngemäß“ (Analogie nach dem Wortlaut des § 10, siehe Spannungen).
**Der 24. Dezember ist anders als nach § 33 Abs 2 AVG kein freier Tag** (`Grundlagen.Fristende.werktagStPO`): Er ist in § 84 StPO nicht genannt. **Grenzen beidseitig:** Das Fristende selbst ist noch rechtzeitig, der Tag danach nicht (`frist_grenzen`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Die Verletzung des Grundrechts (§ 2 Abs 1) ist Kleene-„oder“ aus vier Wertungen (Voreinstellung `offen`): Wer nichts entscheidet, bekommt `offen`; ein einziges `ja` ergibt `ja`; `nein` nur, wenn alle vier `nein` sind (`verletzung_iff_nein`). `Beschwerde.freiheitsentziehung` ist eine Wertung (Voreinstellung `offen`).
* **`Zulaessigkeit.zulaessig` heißt nur: Die formellen Voraussetzungen sind erfüllt.** Das sagt nichts darüber, ob die Beschwerde begründet ist (`Verletzung`, § 2). Ein feststehender Mangel (Frist, Gegenstand, Ausnahme) schlägt eine offene Wertung (`mangel_vor_offen`); `offen` heißt: kein feststehender Mangel,
  aber eine Wertung fehlt.

## Befunde

* **Ohne Verteidigerunterschrift nie zulässig, aber verbesserbar (`ohne_unterschrift_nie_zulaessig`, `nur_unterschrift_fehlt`):** Fehlt nur die Unterschrift, ist das Ergebnis der Verbesserungsauftrag („zurückzustellen“), keine Zurückweisung; die Verbesserung ist binnen einer Woche vorzulegen (`verbesserungsFrist`).
* **Die Frist läuft durch Zustellung länger (`frist_nach_zustellung`) und nie kürzer als 14 Tage (`frist_mindestens_14_tage`).**
* **Der 24. Dezember zählt nach der StPO als Werktag (`heiligabend_unterschied`):** Eine am 10. Dezember 2026 bekannt gewordene Entscheidung muss bis 24. Dezember 2026 angefochten werden; nach § 33 Abs 2 AVG (`Grundlagen.Fristende.werktagAvg`) wäre es der 28. Dezember. Wer nach der falschen Lesart rechnet, versäumt die Frist.
* **Die Beschwerde hat keine aufschiebende Wirkung (`keine_aufschiebende_wirkung`), und das Erkenntnis wirkt auf die Haft nur durch Aufhebung und Herstellung des Rechtszustandes (`§ 7`).**
* **Kosten und StEG (`kosten_nur_bei_stattgabe`, `steg_antrag_entbehrlich_nur_bei_verletzung`):** Der Bund trägt die Kosten nur bei stattgebendem Erkenntnis; § 11 GRBG erspart nur den Antrag nach § 6 Abs 1 StEG, begründet aber keinen Anspruch (StEG nicht modelliert).

## Nicht modelliert

* Hemmungen der Frist durch Sondergesetze (etwa die COVID-19-Gesetze des Frühjahres 2020); der Feiertagskatalog des § 7 Abs 2 ARG gilt für jedes Jahr.
* Die Zuständigkeit im Instanzenzug, die Verfahrenshilfe (§ 3 Abs 3, § 41 Abs 2, §§ 42, 43a StPO, Unterbrechung des Fristenlaufes), die Vorlagepflicht der Akten (§ 4 Abs 2), die Höhe der Kosten (§ 9, Verordnung), das Inkrafttreten (§ 12, Vollziehung § 13) und die analoge Anwendung bei Auslieferung.
* Der Inhalt der Prüfung des Obersten Gerichtshofs (Haftgründe, Tatverdacht: `StPO.Haft`), Beschwerdepunkte im Einzelnen, die Zuständigkeit zur Entscheidung im Senat (nur die Zusammensetzung in `senatOrdnungsgemaess`).
* Der Beschwerdegegenstand im Einzelnen: Was eine „strafgerichtliche Entscheidung oder Verfügung“ ist und was eine „Freiheitsentziehung“ gegenüber einer Freiheitsbeschränkung (nur als Wertung, siehe RS0122464).

## Spannungen

* **Art: Analogie.** § 10 GRBG erklärt die für den OGH und das Strafverfahren geltenden Vorschriften „sinngemäß“ für anwendbar. Dass damit § 84 Abs 1 Z 3 und 5 StPO die 14-Tage-Frist erfassen (Beginn mit dem Tag nach der Kenntnis, Verschiebung bei Samstag, Sonntag, Feiertag, Karfreitag), ist eine Anwendung nach § 10, kein
  Rechtssatz, den das Modell belegt. Wer die Frist nach dem AVG-Kalender rechnet, kommt (am 24. Dezember) zu anderen Ergebnissen (`heiligabend_unterschied`).
* **Art: Ergänzung.** § 4 Abs 1 Satz 2 nennt als zulässige Einbringungsorte das Gericht erster Instanz, ein im Instanzenzug befasstes Gericht und den Obersten Gerichtshof. Das Modell sieht jede andere Stelle (etwa die Staatsanwaltschaft) als nicht fristwahrend an (`Einbringungsort.andere`); der Wortlaut sagt
  das nicht ausdrücklich („auch gewahrt“ heißt nur, dass diese Orte reichen), die Rechtsprechung dazu ist hier nicht geprüft. Es ist eine starke Lesart: Ein feststehender Mangel statt `offen` (Issue-Kandidat im Review ap193a).
* **Art: Ergänzung.** Fehlt nur die genaue Bezeichnung der Entscheidung (§ 3 Abs 1 Satz 2), der Tag aber nicht, ergibt das Modell `offen`: Der Wortlaut verlangt die Bezeichnung, RS0061460 behandelt nur den Fall „weder … noch“ als nicht verbesserungsfähig, die Behandlung des Einzelmangels ist hier nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0 bis 13 GRBG (Grundrechtsbeschwerde: Beschwerdegegenstand, 14-Tage-Frist mit den freien Tagen der StPO, Unterschrift des Verteidigers, Verletzungsgründe, Senat, Kosten, StEG), OGH RS0122464, RS0110492, RS0121605, RS0061460, RS0114092 | `frist_grenzen`, `heiligabend_unterschied`, `ohne_unterschrift_nie_zulaessig`, `nur_unterschrift_fehlt`, `mangel_vor_offen`, `freiheitsentziehung_offen`, `verletzung_iff_nein`, `senat_iff`

namespace AustrianLawLean.GRBG.Beschwerde

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-! ## Die Frist des § 4 Abs 1 (mit der Verschiebung nach § 84 StPO) -/

/-- § 4 Abs 1: Das Ende der Frist: der spätere der Tage `kenntnis + 14` und (bei Zustellung) `zustellung + 14`, verschoben nach § 84 Abs 1 Z 5 StPO. -/
def fristEnde (kenntnis : Tag) (zustellung : Option Tag) : Tag :=
  AustrianLawLean.Grundlagen.Fristende.werktagStPO (match zustellung with
    | some z => max (kenntnis + 14) (z + 14)
    | none => kenntnis + 14)

/-- **Satz (nie kürzer als 14 Tage):** Die Frist endet nie vor dem Tag der Kenntnis plus 14. -/
theorem frist_mindestens_14_tage (kenntnis : Tag) (zustellung : Option Tag) : kenntnis + 14 ≤ fristEnde kenntnis zustellung := by
  unfold fristEnde
  cases zustellung with
  | none => exact AustrianLawLean.Grundlagen.Fristende.werktagStPO_nie_frueher _
  | some z => exact Nat.le_trans (Nat.le_max_left _ _) (AustrianLawLean.Grundlagen.Fristende.werktagStPO_nie_frueher _)

/-- **Satz (Zustellung verlängert):** Mit Zustellung am Tag `z` endet die Frist nicht vor `z + 14`. -/
theorem frist_nach_zustellung (kenntnis z : Tag) : z + 14 ≤ fristEnde kenntnis (some z) := by
  unfold fristEnde
  exact Nat.le_trans (Nat.le_max_right _ _) (AustrianLawLean.Grundlagen.Fristende.werktagStPO_nie_frueher _)

/-- Ist die Beschwerde, am Tag `einbringung` eingebracht, rechtzeitig? -/
def fristGewahrt (kenntnis : Tag) (zustellung : Option Tag) (einbringung : Tag) : Bool :=
  decide (einbringung ≤ fristEnde kenntnis zustellung)

/-- **Satz (Grenzen beidseitig):** Am Fristende rechtzeitig, am Tag danach nicht. Beispiel: Kenntnis am Montag, 2. November 2026 (Allerheiligen war Sonntag, der 1.): Ende Montag, 16. November; Kenntnis am Samstag, 12. Dezember 2026: 26. Dezember ist ein Samstag und Feiertag, 27. ein Sonntag: Ende Montag, 28. Dezember. -/
theorem frist_grenzen :
    fristEnde (tagNr 2026 11 2) none = tagNr 2026 11 16 ∧
    fristGewahrt (tagNr 2026 11 2) none (tagNr 2026 11 16) = true ∧ fristGewahrt (tagNr 2026 11 2) none (tagNr 2026 11 17) = false ∧
    fristEnde (tagNr 2026 12 12) none = tagNr 2026 12 28 ∧
    fristGewahrt (tagNr 2026 12 12) none (tagNr 2026 12 28) = true ∧ fristGewahrt (tagNr 2026 12 12) none (tagNr 2026 12 29) = false := by
  decide

/-- **Satz (Heiligabend):** Kenntnis am 10. Dezember 2026: nach der StPO endet die Frist am Donnerstag, 24. Dezember 2026; nach § 33 Abs 2 AVG (Heiligabend frei, 25. und 26. Feiertag, 27. Sonntag) wäre es Montag, 28. Dezember. -/
theorem heiligabend_unterschied :
    fristEnde (tagNr 2026 12 10) none = tagNr 2026 12 24 ∧
    AustrianLawLean.Grundlagen.Fristende.werktagAvg (tagNr 2026 12 10 + 14) = tagNr 2026 12 28 := by
  decide

/-- **Satz (Zustellung, Beispiel):** Kenntnis am 1. Dezember 2026, Zustellung am 9. Dezember 2026: Das Ende ist der 23. Dezember (Mittwoch), nicht der 15. -/
theorem zustellung_beispiel :
    fristEnde (tagNr 2026 12 1) none = tagNr 2026 12 15 ∧ fristEnde (tagNr 2026 12 1) (some (tagNr 2026 12 9)) = tagNr 2026 12 23 := by
  decide

/-! ## Zulässigkeit (§§ 1 bis 4) -/

/-- Wo wurde die Beschwerde eingebracht? -/
inductive Einbringungsort where
  /-- Beim Gericht erster Instanz (§ 4 Abs 1 Satz 1). -/
  | gerichtErsterInstanz
  /-- Bei einem im Instanzenzug befassten Gericht (§ 4 Abs 1 Satz 2). -/
  | gerichtImInstanzenzug
  /-- Beim Obersten Gerichtshof (§ 4 Abs 1 Satz 2). -/
  | obersterGerichtshof
  /-- Bei einer anderen Stelle (Lesart: fristwahrend nicht, siehe Spannungen). -/
  | andere
  deriving DecidableEq, Repr

/-- Eine Grundrechtsbeschwerde. Die Wertung `freiheitsentziehung` hat die Voreinstellung `offen`. -/
structure Beschwerde where
  /-- § 1 Abs 1: Die Entscheidung oder Verfügung ist eine strafgerichtliche. -/
  strafgerichtlich : Bool
  /-- OGH RS0122464: Die Entscheidung betrifft eine Freiheitsentziehung (nicht bloß eine Auflage). Voreinstellung `offen`. -/
  freiheitsentziehung : Wertung := .offen
  /-- § 2 Abs 2: Die Beschwerde rügt, eine die Freiheitsbeschränkung beendende Entscheidung sei zu spät getroffen worden (dann fehlt die laufende Freiheitsentziehung nicht als Mangel). -/
  verspaetungsruege : Bool := false
  /-- § 1 Abs 2: Die Beschwerde richtet sich gegen Verhängung oder Vollzug einer Freiheitsstrafe oder vorbeugenden Maßnahme wegen gerichtlich strafbarer Handlungen. -/
  gegenFreiheitsstrafe : Bool := false
  /-- § 1 Abs 1: Der Instanzenzug ist erschöpft. -/
  instanzenzugErschoepft : Bool
  /-- § 4 Abs 1: Tag der Kenntnis des Betroffenen von der Entscheidung. -/
  kenntnis : Tag
  /-- § 4 Abs 1 Satz 3: Tag der schriftlichen Zustellung (bei vertretenen Beschuldigten: an den Verteidiger, RS0110492). -/
  zustellung : Option Tag := none
  /-- Tag der Einbringung. -/
  einbringung : Tag
  /-- Wo wurde die Beschwerde eingebracht? -/
  ort : Einbringungsort := .gerichtErsterInstanz
  /-- § 3 Abs 2: Die Beschwerde ist von einem Verteidiger unterschrieben. -/
  verteidigerUnterschrift : Bool
  /-- § 3 Abs 1 Satz 2: Die angefochtene Entscheidung ist genau bezeichnet (Tatsache, keine Voreinstellung). -/
  entscheidungBezeichnet : Bool
  /-- § 3 Abs 1 Satz 3: Der für den Beginn der Frist maßgebliche Tag ist angeführt (Tatsache, keine Voreinstellung). -/
  tagAngefuehrt : Bool
  deriving DecidableEq, Repr

/-- Der Mangel, der die Beschwerde unzulässig macht. -/
inductive Mangel where
  /-- Keine strafgerichtliche Entscheidung (§ 1 Abs 1). -/
  | keineStrafgerichtlicheEntscheidung
  /-- Verhängung oder Vollzug einer Freiheitsstrafe oder vorbeugenden Maßnahme (§ 1 Abs 2). -/
  | ausnahmeFreiheitsstrafe
  /-- Instanzenzug nicht erschöpft (§ 1 Abs 1). -/
  | instanzenzugNichtErschoepft
  /-- Eingebracht an einer anderen Stelle (§ 4 Abs 1, Lesart). -/
  | falscherEinbringungsort
  /-- Frist versäumt (§ 4 Abs 1). -/
  | verspaetet
  /-- Weder Entscheidung bezeichnet noch Tag angeführt: nicht verbesserungsfähig (RS0061460). -/
  | formmangelNichtVerbesserbar
  /-- Keine Freiheitsentziehung (RS0122464). -/
  | keineFreiheitsentziehung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Zulässigkeit. `zulaessig` heißt nur: formell zulässig, nichts über die Begründetheit. -/
inductive Zulaessigkeit where
  /-- Alle formellen Voraussetzungen sind erfüllt. -/
  | zulaessig
  /-- Nur die Verteidigerunterschrift fehlt: Zurückstellung zur Behebung binnen einer Woche (§ 3 Abs 2). -/
  | verbesserungsauftrag
  /-- Ein feststehender Mangel. -/
  | unzulaessig (m : Mangel)
  /-- Kein feststehender Mangel, aber eine Wertung fehlt: `freiheitsentziehung` ist offen, oder die Entscheidung ist nicht genau bezeichnet (§ 3 Abs 1 Satz 2; der Tag ist angeführt), was RS0061460 nicht entscheidet. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ort wahrt die Frist? (§ 4 Abs 1 Satz 1 und 2) -/
def Einbringungsort.wahrt : Einbringungsort → Bool
  | .andere => false
  | _ => true

/-- Prüfung der Zulässigkeit in der Reihenfolge: Gegenstand, Ausnahme, Instanzenzug, Ort, Frist, nicht verbesserungsfähiger Formmangel, Freiheitsentziehung, Bezeichnung der Entscheidung, Unterschrift. Fehlt nur die Bezeichnung der Entscheidung (der Tag ist angeführt), steht kein Mangel nach RS0061460 fest (das Gericht erfasst nur „weder … noch“): das Ergebnis ist `offen`, nie `zulaessig`. -/
def pruefeZulaessigkeit (b : Beschwerde) : Zulaessigkeit :=
  if !b.strafgerichtlich then .unzulaessig .keineStrafgerichtlicheEntscheidung
  else if b.gegenFreiheitsstrafe then .unzulaessig .ausnahmeFreiheitsstrafe
  else if !b.instanzenzugErschoepft then .unzulaessig .instanzenzugNichtErschoepft
  else if !b.ort.wahrt then .unzulaessig .falscherEinbringungsort
  else if !fristGewahrt b.kenntnis b.zustellung b.einbringung then .unzulaessig .verspaetet
  else if !b.entscheidungBezeichnet && !b.tagAngefuehrt then .unzulaessig .formmangelNichtVerbesserbar
  else match (if b.verspaetungsruege then Wertung.ja else b.freiheitsentziehung) with
    | .nein => .unzulaessig .keineFreiheitsentziehung
    | .offen => .offen
    | .ja =>
      if !b.entscheidungBezeichnet then .offen
      else if b.verteidigerUnterschrift then .zulaessig else .verbesserungsauftrag

/-- § 3 Abs 2: Die Verbesserung (Unterschrift) ist binnen einer Woche dem Gericht erster Instanz vorzulegen: Tag der Zurückstellung plus 7, an einem
    freien Tag der nächste Werktag (§ 84 Abs 1 Z 5 StPO mit § 10 GRBG, dieselbe Anwendung wie bei `fristEnde`). -/
def verbesserungsFrist (zurueckgestellt : Tag) : Tag := AustrianLawLean.Grundlagen.Fristende.werktagStPO (zurueckgestellt + 7)

/-- Die Verbesserungsfrist ist nie kürzer als eine Woche. -/
theorem verbesserungsFrist_mindestens (t : Tag) : t + 7 ≤ verbesserungsFrist t :=
  AustrianLawLean.Grundlagen.Fristende.werktagStPO_nie_frueher _

/-- Zurückgestellt am Freitag, 18. Dezember 2026: Der 25. ist Feiertag, der 26. und 27. sind frei: Ende am 28. Dezember. Zurückgestellt am
    17. Dezember: Der 24. Dezember ist nach der StPO ein Werktag. -/
example : verbesserungsFrist (tagNr 2026 12 18) = tagNr 2026 12 28 ∧ verbesserungsFrist (tagNr 2026 12 17) = tagNr 2026 12 24 ∧
    17 + 7 ≤ verbesserungsFrist 17 := ⟨by decide, by decide, verbesserungsFrist_mindestens 17⟩

/-- **Satz (ohne Unterschrift nie zulässig):** Ohne Verteidigerunterschrift ist das Ergebnis nie `zulaessig`. -/
theorem ohne_unterschrift_nie_zulaessig (b : Beschwerde) (h : b.verteidigerUnterschrift = false) : pruefeZulaessigkeit b ≠ .zulaessig := by
  unfold pruefeZulaessigkeit
  cases b.strafgerichtlich <;> cases b.gegenFreiheitsstrafe <;> cases b.instanzenzugErschoepft <;> cases b.ort.wahrt <;>
    cases fristGewahrt b.kenntnis b.zustellung b.einbringung <;> cases b.entscheidungBezeichnet <;> cases b.tagAngefuehrt <;>
    cases b.verspaetungsruege <;> cases b.freiheitsentziehung <;> simp [h]

/-- **Satz (nur die Unterschrift fehlt, nicht unzulässig):** Fehlt nur die Verteidigerunterschrift (sonst alles erfüllt, die Freiheitsentziehung feststehend, die Entscheidung bezeichnet), ist das Ergebnis der Verbesserungsauftrag, keine Zurückweisung. -/
theorem nur_unterschrift_fehlt (b : Beschwerde) (h1 : b.strafgerichtlich = true) (h2 : b.gegenFreiheitsstrafe = false)
    (h3 : b.instanzenzugErschoepft = true) (h4 : b.ort.wahrt = true) (h5 : fristGewahrt b.kenntnis b.zustellung b.einbringung = true)
    (h6 : b.freiheitsentziehung = .ja) (h7 : b.verteidigerUnterschrift = false) (h8 : b.entscheidungBezeichnet = true) :
    pruefeZulaessigkeit b = .verbesserungsauftrag := by
  cases hv : b.verspaetungsruege <;> simp [pruefeZulaessigkeit, h1, h2, h3, h4, h5, h6, h7, h8, hv]

/-- **Satz (Mangel vor Offen):** Ist die Frist versäumt, ist die Beschwerde unzulässig, auch wenn die Freiheitsentziehung offen ist. -/
theorem mangel_vor_offen (b : Beschwerde) (h1 : b.strafgerichtlich = true) (h2 : b.gegenFreiheitsstrafe = false)
    (h3 : b.instanzenzugErschoepft = true) (h4 : b.ort.wahrt = true) (h5 : fristGewahrt b.kenntnis b.zustellung b.einbringung = false) :
    pruefeZulaessigkeit b = .unzulaessig .verspaetet := by
  simp [pruefeZulaessigkeit, h1, h2, h3, h4, h5]

/-- **Satz (offen bleibt offen):** Ist die Freiheitsentziehung offen und sonst kein Mangel feststehend, ist das Ergebnis `offen`: nie `zulaessig`. -/
theorem freiheitsentziehung_offen (b : Beschwerde) (h1 : b.strafgerichtlich = true) (h2 : b.gegenFreiheitsstrafe = false)
    (h3 : b.instanzenzugErschoepft = true) (h4 : b.ort.wahrt = true) (h5 : fristGewahrt b.kenntnis b.zustellung b.einbringung = true)
    (h6 : b.freiheitsentziehung = .offen) (hv : b.verspaetungsruege = false) (hf : b.entscheidungBezeichnet = true) :
    pruefeZulaessigkeit b = .offen := by
  simp [pruefeZulaessigkeit, h1, h2, h3, h4, h5, h6, hv, hf]

/-! ## Verletzung (§ 2) -/

/-- Die vier Gründe des § 2 Abs 1 („insbesondere“): Jede Wertung hat die Voreinstellung `offen`. -/
structure Verletzung where
  /-- Verhängung oder Aufrechterhaltung einer Haft steht zum Zweck der Maßnahme außer Verhältnis. -/
  ausserVerhaeltnis : Wertung := .offen
  /-- Die Dauer einer Haft ist unverhältnismäßig geworden. -/
  dauerUnverhaeltnismaessig : Wertung := .offen
  /-- Die Voraussetzungen einer Haft (Tatverdacht, Haftgründe) sind unrichtig beurteilt. -/
  voraussetzungenUnrichtig : Wertung := .offen
  /-- Das Gesetz ist sonst bei einer Festnahme oder Anhaltung unrichtig angewendet worden. -/
  sonstUnrichtig : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ist das Grundrecht verletzt? Kleene-„oder“ der vier Wertungen. -/
def Verletzung.verletzt (v : Verletzung) : Wertung :=
  Wertung.oder (Wertung.oder v.ausserVerhaeltnis v.dauerUnverhaeltnismaessig) (Wertung.oder v.voraussetzungenUnrichtig v.sonstUnrichtig)

/-- **Satz (nein nur bei allen nein):** Das Ergebnis ist genau dann `nein`, wenn alle vier Wertungen `nein` sind; ein `offen` genügt nicht für `nein`, ein einziges `ja` ergibt `ja`. -/
theorem verletzung_iff_nein (v : Verletzung) :
    v.verletzt = .nein ↔ v.ausserVerhaeltnis = .nein ∧ v.dauerUnverhaeltnismaessig = .nein ∧ v.voraussetzungenUnrichtig = .nein ∧ v.sonstUnrichtig = .nein := by
  unfold Verletzung.verletzt
  cases v.ausserVerhaeltnis <;> cases v.dauerUnverhaeltnismaessig <;> cases v.voraussetzungenUnrichtig <;> cases v.sonstUnrichtig <;> simp [Wertung.oder]

/-- **Satz (ein ja genügt):** Ist eine der vier Wertungen `ja`, ist das Grundrecht verletzt, gleich wie die anderen ausfallen. -/
theorem verletzung_ein_ja (v : Verletzung) (h : v.ausserVerhaeltnis = .ja ∨ v.dauerUnverhaeltnismaessig = .ja ∨ v.voraussetzungenUnrichtig = .ja ∨ v.sonstUnrichtig = .ja) :
    v.verletzt = .ja := by
  unfold Verletzung.verletzt
  rcases h with h | h | h | h <;> rw [h] <;>
    cases v.ausserVerhaeltnis <;> cases v.dauerUnverhaeltnismaessig <;> cases v.voraussetzungenUnrichtig <;> cases v.sonstUnrichtig <;> simp_all [Wertung.oder]

/-! ## Entscheidung und Folgen (§§ 5 bis 8, 11) -/

/-- § 5: Die Beschwerde hat keine aufschiebende Wirkung. -/
def aufschiebendeWirkung : Bool := false

/-- **Satz (§ 5):** Die Beschwerde hat keine aufschiebende Wirkung. -/
theorem keine_aufschiebende_wirkung : aufschiebendeWirkung = false := rfl

/-- § 6: Die Besetzung des Obersten Gerichtshofs: nach Anhörung des Generalprokurators, nichtöffentlich, Senat von drei Richtern. -/
def senatOrdnungsgemaess (richter : Nat) (oeffentlich generalprokuratorAngehoert : Bool) : Bool :=
  richter == 3 && !oeffentlich && generalprokuratorAngehoert

/-- **Satz (§ 6, ein Mangel genügt):** Zwei Richter, eine öffentliche Sitzung oder eine fehlende Anhörung machen die Besetzung nicht ordnungsgemäß. -/
theorem senat_iff (r : Nat) (o g : Bool) : senatOrdnungsgemaess r o g = true ↔ r = 3 ∧ o = false ∧ g = true := by
  cases o <;> cases g <;> simp [senatOrdnungsgemaess]

/-- Das Erkenntnis (§ 7 Abs 1): Es spricht aus, ob die Verletzung stattgefunden hat. -/
structure Erkenntnis where
  /-- Der Oberste Gerichtshof spricht eine Verletzung aus (stattgebendes Erkenntnis). -/
  verletzung : Bool
  deriving DecidableEq, Repr

/-- § 8: Dem Bund ist der Ersatz der Beschwerdekosten aufzuerlegen, nur in einem stattgebenden Erkenntnis. -/
def Erkenntnis.kostenAmBund (e : Erkenntnis) : Bool := e.verletzung

/-- § 7 Abs 2: Die Gerichte sind verpflichtet, den Rechtszustand herzustellen, wenn der Beschwerde stattgegeben wurde. -/
def Erkenntnis.rechtszustandHerzustellen (e : Erkenntnis) : Bool := e.verletzung

/-- § 11: Der Antrag und die Beschlussfassung nach § 6 Abs 1 StEG entfallen, soweit der Oberste Gerichtshof die Verletzung festgestellt hat. Das begründet keinen Anspruch nach dem StEG (nicht modelliert). -/
def Erkenntnis.stegAntragEntbehrlich (e : Erkenntnis) : Bool := e.verletzung

/-- **Satz (§ 8):** Die Kosten treffen den Bund nur bei stattgebendem Erkenntnis. -/
theorem kosten_nur_bei_stattgabe (e : Erkenntnis) : e.kostenAmBund = true ↔ e.verletzung = true := Iff.rfl

/-- **Satz (§ 11):** Der Antrag nach § 6 Abs 1 StEG entfällt nur, wenn eine Verletzung festgestellt ist. -/
theorem steg_antrag_entbehrlich_nur_bei_verletzung (e : Erkenntnis) : e.stegAntragEntbehrlich = true ↔ e.verletzung = true := Iff.rfl

/-- Auch nach 2027 zählen die Feiertage: Kenntnis am 17. April 2028, der 14. Tag ist der 1. Mai (Feiertag); Ende am 2. Mai. -/
example : fristEnde (tagNr 2028 4 17) none = tagNr 2028 5 2 := by decide

end AustrianLawLean.GRBG.Beschwerde
