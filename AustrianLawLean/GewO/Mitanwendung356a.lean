import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Gewerbeordnung: Große Anlagen, andere Gesetze, Umweltorganisationen (§§ 356a, 356b, 356d bis 356f GewO 1994)

Für große Industrieanlagen (‚IPPC‘) muss die Öffentlichkeit informiert werden, bei grenzüberschreitenden Folgen auch der Nachbarstaat. Braucht eine Anlage nach anderen Bundesgesetzen (etwa Wasserrecht)
zusätzliche Bewilligungen, erledigt das in einem Verfahren die Gewerbebehörde (‚Verfahrenskonzentration‘). Anerkannte Umweltorganisationen können sich beteiligen und Beschwerde erheben.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 356a (`NOR40194303`) und § 356d (`NOR40194305`) seit 18. Juli 2017, § 356b
(`NOR40273280`) seit 24. Dezember 2025, § 356e (`NOR12089039`) seit 1. Juli 1997, § 356f (`NOR40273283`) seit 24. Dezember 2025. Für § 356b Abs 1 bis 6 gilt die gelesene Fassung ab 18. Juli 2017
(`NOR40194304`, historisch); § 356b Abs 7 wird vor dem 24. Dezember 2025 nach dieser früheren Fassung gerechnet. Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 356a GewO 1994:**
  * § 356a Abs 1 Satz 1: „Die Behörde hat den Antrag um Genehmigung oder um Genehmigung einer wesentlichen Änderung einer IPPC-Anlage (§ 353a) in einer in der betroffenen Gemeinde verbreiteten periodisch erscheinenden Zeitung und im Internet bekannt zu geben.“
  * § 356a Abs 1 Satz 2: „Betriebs- und Geschäftsgeheimnisse sind zu wahren.“
  * § 356a Abs 1 Satz 3: „§ 356 bleibt unberührt.“
  * § 356a Abs 2 Satz 1: „Die Bekanntmachung gemäß Abs. 1 hat jedenfalls folgende Informationen zu enthalten:“
  * § 356a Abs 2 Z 1: „den Hinweis, bei welcher Behörde der Antrag sowie die zum Zeitpunkt der Bekanntmachung bei der Behörde vorliegenden wichtigsten entscheidungsrelevanten Berichte und Empfehlungen innerhalb eines bestimmten, mindestens sechs Wochen betragenden Zeitraums während der Amtsstunden zur Einsichtnahme aufliegen und dass jedermann innerhalb dieses mindestens sechswöchigen Zeitraums zum Antrag Stellung nehmen kann;“
  * § 356a Abs 2 Z 2: „den Hinweis, dass die Entscheidung mit Bescheid erfolgt;“
  * § 356a Abs 2 Z 3: „den Hinweis, dass allfällige weitere entscheidungsrelevante Informationen, die zum Zeitpunkt der Bekanntmachung noch nicht vorgelegen sind, in der Folge während des Genehmigungsverfahrens bei der Behörde während der Amtsstunden zur Einsichtnahme aufliegen;“
  * § 356a Abs 2 Z 4: „gegebenenfalls den Hinweis, dass Kontaktnahmen und Konsultationen gemäß Abs. 3 bis 5 erforderlich sind.“
  * § 356a Abs 3: „Wenn die Verwirklichung eines Projekts für eine dem § 77a unterliegende Betriebsanlage oder für die wesentliche Änderung (§ 81a Z 1) einer solchen Betriebsanlage erhebliche Auswirkungen auf die Umwelt eines anderen Staats haben könnte oder wenn ein von den Auswirkungen eines solchen Projekts möglicherweise betroffener Staat ein diesbezügliches Ersuchen stellt, hat die Behörde diesen Staat spätestens, wenn die Bekanntgabe (Abs. 1) erfolgt, über das Projekt zu benachrichtigen; verfügbare Informationen über mögliche grenzüberschreitende Auswirkungen und über den Ablauf des Genehmigungsverfahrens sind zu erteilen; eine angemessene Frist für die Mitteilung des Wunsches, am Verfahren teilzunehmen, ist einzuräumen.“
  * § 356a Abs 4 Satz 1: „Wünscht der Staat (Abs. 3 erster Satz) am Verfahren teilzunehmen, so sind ihm die Antragsunterlagen sowie allfällige weitere entscheidungsrelevante Unterlagen, die der Behörde zum Zeitpunkt der Bekanntgabe gemäß Abs. 1 noch nicht vorgelegen sind, zuzuleiten und ist ihm eine angemessene Frist zur Stellungnahme einzuräumen; diese Frist ist so zu bemessen, dass es dem am Verfahren teilnehmenden Staat ermöglicht wird, die Antragsunterlagen der Öffentlichkeit zugänglich zu machen und ihr Gelegenheit zur Stellungnahme zu geben.“
  * § 356a Abs 4 Satz 2: „Erforderlichenfalls sind Konsultationen über mögliche grenzüberschreitende Auswirkungen und allfällige Maßnahmen zur Vermeidung oder Verminderung schädlicher grenzüberschreitender Umweltauswirkungen zu führen.“
  * § 356a Abs 5: „Einem am Verfahren teilnehmenden Staat sind ferner die Ergebnisse des Ermittlungsverfahrens, die wesentlichen Entscheidungsgründe, Angaben über das Verfahren zur Beteiligung der Öffentlichkeit und die Entscheidung über den Genehmigungsantrag zu übermitteln.“
  * § 356a Abs 6 Satz 1: „Wird im Rahmen eines in einem anderen Staat durchgeführten Verfahrens betreffend die Genehmigung oder die wesentliche Änderung (§ 81a Z 1) einer dem § 77a unterliegenden Betriebsanlage der Genehmigungsantrag übermittelt, so hat die Behörde im Sinne des Abs. 1 vorzugehen.“
  * § 356a Abs 6 Satz 2: „Bei der Behörde eingelangte Stellungnahmen sind von der Behörde dem Staat zu übermitteln, in dem das Projekt, auf das sich der Genehmigungsantrag bezieht, verwirklicht werden soll.“
  * § 356a Abs 7: „Die Absätze 3 bis 6 gelten für Staaten, die nicht Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum sind, nur nach Maßgabe des Grundsatzes der Gegenseitigkeit.“
  * § 356a Abs 8: „Besondere staatsvertragliche Regelungen bleiben unberührt.“
* **§ 356b GewO 1994:**
  * § 356b Abs 1 Satz 1: „Bei nach diesem Bundesgesetz genehmigungspflichtigen Betriebsanlagen, zu deren Errichtung, Betrieb oder Änderung auch nach anderen Verwaltungsvorschriften des Bundes eine Genehmigung (Bewilligung) zum Schutz vor Auswirkungen der Anlage oder zum Schutz des Erscheinungsbildes der Anlage oder eine Bewilligung zur Verwendung von Waldboden zu anderen Zwecken als für solche der Waldkultur (Rodung) erforderlich ist, entfallen, soweit in den folgenden Absätzen nicht anderes bestimmt wird, gesonderte Genehmigungen (Bewilligungen) nach diesen anderen Verwaltungsvorschriften, es sind aber deren materiellrechtliche Genehmigungs-(Bewilligungs-)Regelungen bei Erteilung der Genehmigung anzuwenden.“
  * § 356b Abs 1 Satz 2: „Dem Verfahren sind Sachverständige für die von den anderen Verwaltungsvorschriften erfassten Gebiete beizuziehen.“
  * § 356b Abs 1 Satz 3: „Die Betriebsanlagengenehmigung bzw. Betriebsanlagenänderungsgenehmigung gilt auch als entsprechende Genehmigung (Bewilligung) nach den anderen Verwaltungsvorschriften des Bundes.“
  * § 356b Abs 1 Satz 4: „Die Mitanwendung der Bestimmungen des Wasserrechtsgesetzes 1959 – WRG 1959, BGBl. Nr. 215/1959, in der jeweils geltenden Fassung, bezieht sich auf folgende mit Errichtung, Betrieb oder Änderung der Betriebsanlage verbundene Maßnahmen:“
  * § 356b Abs 1 Z 1: „Wasserentnahmen aus Fließgewässern für Kühl- oder Feuerlöschzwecke (§ 9 WRG 1959);“
  * § 356b Abs 1 Z 2: „Erd- und Wasserwärmepumpen (§ 31c Abs. 5 WRG 1959);“
  * § 356b Abs 1 Z 3: „Abwassereinleitungen in Gewässer (§ 32 Abs. 2 lit. a, b und e WRG 1959), ausgenommen Abwassereinleitungen aus Anlagen zur Behandlung der in einer öffentlichen Kanalisation gesammelten Abwässer;“
  * § 356b Abs 1 Z 4: „Lagerung von Stoffen, die zur Folge haben, dass durch Eindringen (Versickern) von Stoffen in den Boden das Grundwasser verunreinigt wird (§ 32 Abs. 2 lit. c WRG 1959);“
  * § 356b Abs 1 Z 5: „Abwassereinleitungen in wasserrechtlich bewilligte Kanalisationsanlagen (§ 32b WRG 1959);“
  * § 356b Abs 1 Z 6: „Beseitigung von Dach-, Parkplatz- und Straßenwässern;“
  * § 356b Abs 1 Z 7: „Brücken und Stege im Hochwasserabflussbereich (§ 38 WRG 1959).“
  * § 356b Abs 1 Schlussteil Satz 1: „Insbesondere sind die Bestimmungen des Wasserrechtsgesetzes 1959 betreffend Stand der Technik einschließlich der Gewährung von Ausnahmen vom Stand der Technik, persönliche Ladung von Parteien, Emissions- und Immissionsbegrenzungen sowie Überwachung jedenfalls mitanzuwenden.“
  * § 356b Abs 1 Schlussteil Satz 2: „Dem wasserwirtschaftlichen Planungsorgan (§ 55 Abs. 4 WRG 1959) kommt in allen Verfahren, durch die wasserwirtschaftliche Interessen berührt werden, Parteistellung zur Wahrung dieser Interessen einschließlich der Beschwerdelegitimation an das Verwaltungsgericht des Landes, der Revision wegen Rechtswidrigkeit und des Antrages auf Fristsetzung wegen Verletzung der Entscheidungspflicht durch ein Verwaltungsgericht an den Verwaltungsgerichtshof zu.“
  * § 356b Abs 2: „Die Behörde hat das Betriebsanlagengenehmigungsverfahren gemäß Abs. 1 mit den anderen zuständigen Behörden zu koordinieren, wenn nach anderen nicht gemäß Abs. 1 mitanzuwendenden Verwaltungsvorschriften eine Genehmigung, Bewilligung oder eine Anzeige zum Schutz vor Auswirkungen der Betriebsanlage oder zum Schutz des Erscheinungsbildes der Betriebsanlage erforderlich ist.“
  * § 356b Abs 3 Satz 1: „Die nach anderen Verwaltungsvorschriften des Bundes im Sinne des Abs. 1 bestehenden behördlichen Befugnisse und Aufgaben zur Überprüfung der Ausführung der Anlage, zur Kontrolle, zur Herstellung des gesetzmäßigen Zustands, zur Gefahrenabwehr, zur nachträglichen Konsensanpassung, zur Vorschreibung und Durchführung von Maßnahmen bei Errichtung, Betrieb, Änderung und Auflassung, der Wiederverleihung von Rechten sind von der Behörde, hinsichtlich des Wasserrechtsgesetzes 1959 nur für die im Abs. 1 Z 1 bis 6 genannten Maßnahmen, wahrzunehmen.“
  * § 356b Abs 3 Satz 2: „Die Zuständigkeit des Landeshauptmanns nach § 17 des Altlastensanierungsgesetzes, BGBl. Nr. 299/1989, zuletzt geändert durch das Bundesgesetz BGBl. Nr. 760/1992, bleibt unberührt.“
  * § 356b Abs 3 Satz 3: „Die Bestimmungen betreffend die allgemeine Gewässeraufsicht (§§ 130ff WRG 1959) bleiben unberührt.“
  * § 356b Abs 4: „Die Abs. 1 bis 3 gelten nicht für die Errichtung, den Betrieb oder die Änderung von Anlagen, die dem § 37 des Abfallwirtschaftsgesetzes 2002 - AWG 2002, BGBl. I Nr. 102, in der jeweils geltenden Fassung, oder dem Umweltverträglichkeitsprüfungsgesetz 2000 - UVP-G 2000, BGBl. Nr. 697/1993, in der jeweils geltenden Fassung, unterliegen.“
  * § 356b Abs 5: „Die Absätze 1 bis 3 gelten auch für forstrechtliche Verfahren nach § 50 des Forstgesetzes 1975, BGBl. Nr. 440, in der jeweils geltenden Fassung.“
  * § 356b Abs 6: „Abs. 3 ist hinsichtlich der Aufgaben und Befugnisse, die nach dem Arbeitsinspektionsgesetz 1993, BGBl. Nr. 27, in der jeweils geltenden Fassung den Arbeitsinspektionen obliegen, nicht anzuwenden.“
  * § 356b Abs 7 Satz 1: „In Verfahren betreffend die Genehmigung oder die Genehmigung einer wesentlichen Änderung (§ 81a Z 1) einer IPPC-Anlage haben auch folgende Umweltorganisationen Parteistellung:“
  * § 356b Abs 7 Z 1: „Gemäß § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisationen, soweit sie während der Auflagefrist im Sinne des § 356a Abs. 2 Z 1 schriftliche Einwendungen erhoben haben; die Umweltorganisationen haben das Recht, die Einhaltung von Umweltschutzvorschriften im Verfahren geltend zu machen;“
  * § 356b Abs 7 Z 2 Satz 1: „Umweltorganisationen aus einem anderen Staat,“
  * § 356b Abs 7 Z 2 lit a: „sofern für die genehmigungspflichtige Errichtung, den genehmigungspflichtigen Betrieb oder die genehmigungspflichtige wesentliche Änderung eine Benachrichtigung des anderen Staates gemäß § 356a Abs. 3 erfolgt ist,“
  * § 356b Abs 7 Z 2 lit b: „sofern die genehmigungspflichtige Errichtung, der genehmigungspflichtige Betrieb oder die genehmigungspflichtige wesentliche Änderung voraussichtlich Auswirkungen auf jenen Teil der Umwelt des anderen Staates hat, für deren Schutz die Umweltorganisation eintritt,“
  * § 356b Abs 7 Z 2 lit c: „sofern sich die Umweltorganisation im anderen Staat am Verfahren betreffend die genehmigungspflichtige Errichtung, den genehmigungspflichtigen Betrieb oder die genehmigungspflichtige wesentliche Änderung einer im anderen Staat gelegenen dem § 77a unterliegenden Betriebsanlage beteiligen könnte, und“
  * § 356b Abs 7 Z 2 lit d: „soweit sie während der Auflagefrist gemäß § 356a Abs. 2 Z 1 schriftliche Einwendungen erhoben haben; die Umweltorganisationen haben das Recht, die Einhaltung von Umweltschutzvorschriften im Verfahren geltend zu machen.“
  * § 356b Abs 7 Schlussteil: „Gemäß § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisationen und Umweltorganisationen aus einem anderen Staat im Sinne der Z 2 lit. a bis c haben darüber hinaus das Recht, Beschwerde an das Verwaltungsgericht zu erheben.“
* **§ 356d GewO 1994:**
  * § 356d: „Im Fall der Festlegung weniger strenger Emissionsgrenzwerte im Sinne des § 77b Abs. 3 in einem Anpassungsverfahren gemäß § 81b sind die §§ 77a Abs. 7 bis 9, § 356a und § 356b Abs. 7 anzuwenden.“
* **§ 356e GewO 1994:**
  * § 356e Abs 1: „Betrifft ein Genehmigungsansuchen eine verschiedenen Gewerbebetrieben zu dienen bestimmte, dem § 356 Abs. 1 unterliegende Betriebsanlage (Gesamtanlage) und wird in diesem Genehmigungsansuchen ausdrücklich nur eine Generalgenehmigung beantragt, so ist die Genehmigung hinsichtlich der nicht nur einem einzelnen Gewerbebetrieb dienenden Anlagenteile (wie Rolltreppen, Aufzüge, Brandmeldeeinrichtungen, Sprinklereinrichtungen, Lüftungseinrichtungen) zu erteilen (Generalgenehmigung) und bedarf die Anlage eines Gewerbebetriebes in der Gesamtanlage, sofern sie geeignet ist, die Schutzinteressen des § 74 Abs. 2 zu berühren, einer gesonderten, den Bestand der Generalgenehmigung für die Gesamtanlage voraussetzenden Genehmigung (Spezialgenehmigung).“
  * § 356e Abs 2: „Mit dem Erlöschen der Generalgenehmigung erlischt auch die Spezialgenehmigung.“
* **§ 356f GewO 1994:**
  * § 356f Abs 1: „Gemäß § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisationen sind berechtigt, gegen Bescheide betreffend die Genehmigung oder betreffend die Genehmigung der Änderung von Betriebsanlagen mit Behandlungsanlagen, die gemäß § 37 Abs. 2 Z 1, 2, 3, 3a oder 4 AWG 2002 und nicht nach § 37 Abs. 1 AWG 2002 genehmigungspflichtig sind, weil sie der Genehmigungspflicht gemäß den §§ 74 ff dieses Bundesgesetzes unterliegen, hinsichtlich dieser Behandlungsanlagen Rechtsmittel zu ergreifen, um eine mögliche Verletzung von unionsrechtlich bedingten Vorschriften des Abfallwirtschaftsrechts geltend zu machen.“
  * § 356f Abs 2 Satz 1: „Die Behörde hat einen Bescheid gemäß Abs. 1 für sechs Wochen im Internet (Weblink) zugänglich zu machen.“
  * § 356f Abs 2 Satz 2: „Mit der Bereitstellung im Internet gilt der Bescheid gegenüber einer zur Erhebung eines Rechtsmittels berechtigten Umweltorganisation als zugestellt.“
  * § 356f Abs 2 Satz 3: „Die Behörde hat einer solchen Umweltorganisation ab dem Zeitpunkt der Bereitstellung im Internet Einsicht in den Verwaltungsakt zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Die Maßnahmen des Wasserrechts sind abschließend aufgezählt.** VwGH Ra 2022/04/0117 (ECLI:AT:VWGH:2025:RA2022040117.L06, ältere Fassung).
* **Die Änderungsgenehmigung kann als wasserrechtliche Bewilligung gelten, auch wenn der Spruch das WRG nicht nennt.** VwGH Ra 2022/04/0117 (ECLI:AT:VWGH:2025:RA2022040117.L07, ältere Fassung).
* **Parteistellung und Beschwerderecht anerkannter Umweltorganisationen nach § 356b Abs 7 Z 1 bestehen nur in IPPC-Verfahren.** VwGH Ra 2024/04/0426 (ECLI:AT:VWGH:2025:RA2024040426.L01, ältere Fassung).
* **Landesrechtliche Bewilligungen erfasst die Konzentration nicht.** VwGH Ra 2024/04/0426 (ECLI:AT:VWGH:2025:RA2024040426.L06).

Die Rechtsprechung des Gerichtshofs der EU zur Beteiligung von Umweltorganisationen wurde nicht gelesen.

## Spannungen

Keine belegte.

## Befunde

* **Für Abfallanlagen und UVP-Vorhaben gilt das eine Verfahren nicht.** Dann sagt das Modul zu den Folgen nichts (`konzentration_greift_bei_awg_und_uvp_nicht`).
* **Kommt ein Antrag aus dem Ausland, macht die Behörde ihn bekannt und schickt die Stellungnahmen an diesen Staat.** (`auslandsantrag_bekannt_geben_und_stellungnahmen_uebermitteln`)
* § 356b Abs 3 beschränkt die Kontrollbefugnisse beim Wasserrecht auf die Maßnahmen der Z 1 bis 6. Die Z 7 (Brücken und Stege im Hochwasserabflussbereich) kam mit 18. Juli 2017 in Abs 1 dazu; Abs 3 blieb
  unverändert. Für Z 7 weist das Modul die Kontrolle daher nicht der Gewerbebehörde zu.

## Annahmen

* § 382 Abs 94: Auf Verfahren, die beim Inkrafttreten des BGBl. I Nr. 96/2017 noch nicht abgeschlossen waren, ist § 356b Abs 1 in dieser Fassung nicht anzuwenden. Das Modul rechnet nur Verfahren, die danach begonnen haben.
* Die Einsichtsfrist von mindestens sechs Wochen ist bei genau 41 Tagen Abstand offen (je nach Zählung des ersten Tages), ab 42 Tagen erfüllt.
* Am Ende der Aufzählung in § 356b Abs 1 Schlussteil Satz 1 („jedenfalls“) bleiben nicht genannte Bestimmungen offen.
* Zustellung durch Internet-Bereitstellung beginnt die Beschwerdefrist nach § 7 Abs 4 VwGVG.

## Nicht modelliert

@nicht-modelliert 10007517/p356a/abs1/satz3: § 356 bleibt unberührt, keine eigene Regel.
@nicht-modelliert 10007517/p356a/abs8: Vorbehalt besonderer Staatsverträge, nichts zu berechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 356a, 356b, 356d bis 356f GewO 1994 | `gesonderteGenehmigungEntfaellt`, `wahrnehmungDurchGewerbebehoerde`, `umweltorganisationRechte`, `zugestelltAm`

namespace AustrianLawLean.GewO.Mitanwendung356a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 356a. -/
def fassung356a : Datum := ⟨2017, 7, 18⟩
/-- Beginn der Fassung des § 356b (Abs 1 bis 6 wie heute). -/
def fassung356b : Datum := ⟨2017, 7, 18⟩
/-- Beginn der geltenden Fassung des § 356b Abs 7. -/
def fassung356bAbs7 : Datum := ⟨2025, 12, 24⟩
/-- Beginn der gelesenen Fassung des § 356d. -/
def fassung356d : Datum := ⟨2017, 7, 18⟩
/-- Beginn der gelesenen Fassung des § 356e. -/
def fassung356e : Datum := ⟨1997, 7, 1⟩
/-- Beginn der gelesenen Fassung des § 356f. -/
def fassung356f : Datum := ⟨2025, 12, 24⟩

/-! ## § 356a: Öffentlichkeit und Nachbarstaaten -/

/-- Wege der Bekanntgabe eines IPPC-Antrags. -/
inductive Weg where
  | zeitung | internet
  deriving DecidableEq, Repr

/-- @key 10007517/p356a/abs1/satz1 -/
def fehlendeBekanntgabewege (tag : Datum) (inZeitung imInternet : Bool) : Option (List Weg) :=
  seit fassung356a tag ((if inZeitung then [] else [.zeitung]) ++ (if imInternet then [] else [.internet]))

/-- Darf die Angabe in die Bekanntgabe? Betriebs- und Geschäftsgeheimnisse nicht.
    @key 10007517/p356a/abs1/satz2 -/
def angabeInBekanntgabeZulaessig (tag : Datum) (geheimnis : Bool) : Option (Aussage Bool) :=
  seit fassung356a tag <| if geheimnis then .gilt false else .nichtGeregelt

/-- Der Pflichtinhalt. -/
inductive Information where
  | behoerdeUndEinsichtUndStellungnahme | entscheidungDurchBescheid | weitereInformationenSpaeter | konsultationenErforderlich
  deriving DecidableEq, Repr

/-- @key 10007517/p356a/abs2/satz1
    @key 10007517/p356a/abs2/z1
    @key 10007517/p356a/abs2/z2
    @key 10007517/p356a/abs2/z3
    @key 10007517/p356a/abs2/z4 -/
def fehlendeInformationen (tag : Datum) (konsultationenNoetig : Bool) (vorhanden : List Information) : Option (List Information) :=
  seit fassung356a tag <|
    ([Information.behoerdeUndEinsichtUndStellungnahme, .entscheidungDurchBescheid, .weitereInformationenSpaeter] ++
      (if konsultationenNoetig then [Information.konsultationenErforderlich] else [])).filter fun i => !vorhanden.contains i

/-- Ist der Zeitraum für Einsicht und Stellungnahme lang genug (mindestens sechs Wochen)?
    @key 10007517/p356a/abs2/z1 -/
def einsichtsfristGenuegt (tag von bis : Datum) : Option Wertung :=
  seit fassung356a tag <|
    let tage := bis.toTag - von.toTag
    if 42 ≤ tage then .ja else if tage = 41 then .offen else .nein

/-- Muss die Behörde den anderen Staat benachrichtigen? Bei Anlagen nach § 77a oder ihren wesentlichen Änderungen, wenn erhebliche Auswirkungen möglich sind oder der Staat darum ersucht.
    @key 10007517/p356a/abs3 -/
def staatBenachrichtigen (tag : Datum) (anlageNach77a : Bool) (erheblicheAuswirkungenMoeglich : Wertung) (ersuchenDesStaates : Bool) : Option (Aussage Wertung) :=
  seit fassung356a tag <|
    if anlageNach77a then .gilt (erheblicheAuswirkungenMoeglich.oder (Wertung.ofBool ersuchenDesStaates)) else .nichtGeregelt

/-- Erfolgt die Benachrichtigung spätestens mit der Bekanntgabe?
    @key 10007517/p356a/abs3 -/
def benachrichtigungRechtzeitig (tag benachrichtigtAm bekanntgegebenAm : Datum) : Option Bool :=
  seit fassung356a tag (Datum.le benachrichtigtAm bekanntgegebenAm)

/-- Was mit dem Staat geschieht, der teilnehmen will. -/
inductive Leistung where
  | antragsunterlagenUndWeitereZuleiten | stellungnahmefristEinraeumen | konsultationenFuehren
  | ergebnisseUndEntscheidungUebermitteln
  | verfahrensinformationenErteilen | fristFuerTeilnahmewunschEinraeumen
  | nachAbs1Bekanntgeben | stellungnahmenAnStaatUebermitteln
  deriving DecidableEq, Repr

/-- Was mit der Benachrichtigung zu verbinden ist: verfügbare Informationen über mögliche Auswirkungen und den Ablauf, und eine Frist, um die Teilnahme zu wünschen.
    @key 10007517/p356a/abs3 -/
def mitBenachrichtigungZuErbringen (tag : Datum) (staatZuBenachrichtigen : Bool) : Option (Aussage (List Leistung)) :=
  seit fassung356a tag <|
    if staatZuBenachrichtigen then .gilt [.verfahrensinformationenErteilen, .fristFuerTeilnahmewunschEinraeumen] else .nichtGeregelt

/-- Die Leistungen an den teilnehmenden Staat und ob Konsultationen zu führen sind (`offen`, solange ihre Erforderlichkeit offen ist). -/
structure AnTeilnehmer where
  leistungen : List Leistung
  konsultationen : Wertung
  deriving DecidableEq, Repr

/-- Unterlagen und Stellungnahmefrist auf Wunsch, Konsultationen erforderlichenfalls, am Ende die Ergebnisse, Gründe, Beteiligungsangaben und die Entscheidung.
    @key 10007517/p356a/abs4/satz1
    @key 10007517/p356a/abs4/satz2
    @key 10007517/p356a/abs5 -/
def leistungenAnTeilnehmendenStaat (tag : Datum) (wuenschtTeilnahme : Bool) (konsultationenErforderlich : Wertung) : Option (Aussage AnTeilnehmer) :=
  seit fassung356a tag <|
    if wuenschtTeilnahme then
      .gilt ⟨[.antragsunterlagenUndWeitereZuleiten, .stellungnahmefristEinraeumen, .ergebnisseUndEntscheidungUebermitteln], konsultationenErforderlich⟩
    else .nichtGeregelt

/-- Antrag aus dem Ausland: die Behörde geht nach Abs 1 vor (Bekanntgabe) und übermittelt eingelangte Stellungnahmen an den Staat.
    @key 10007517/p356a/abs6/satz1
    @key 10007517/p356a/abs6/satz2 -/
def beiAuslaendischemVerfahren (tag : Datum) (antragAusAuslandUebermittelt : Bool) : Option (Aussage (List Leistung)) :=
  seit fassung356a tag <| if antragAusAuslandUebermittelt then .gilt [.nachAbs1Bekanntgeben, .stellungnahmenAnStaatUebermitteln] else .nichtGeregelt

/-- Gelten die Abs 3 bis 6 für diesen Staat? Vertragsstaaten des EWR immer, andere nur bei Gegenseitigkeit.
    @key 10007517/p356a/abs7 -/
def absaetzeDreiBisSechsAnwendbar (tag : Datum) (ewrVertragspartei : Bool) (gegenseitigkeit : Wertung) : Option Wertung :=
  seit fassung356a tag ((Wertung.ofBool ewrVertragspartei).oder gegenseitigkeit)

/-! ## § 356b: Ein Verfahren für mehrere Bundesgesetze -/

/-- Wozu die andere Bewilligung dient. -/
inductive Zweck where
  | schutzVorAuswirkungen | schutzDesErscheinungsbildes | rodung | anderer
  deriving DecidableEq, Repr

/-- Gelten die Abs 1 bis 3 für die Anlage? Nicht für Anlagen nach § 37 AWG 2002 oder nach dem UVP-G 2000.
    @key 10007517/p356b/abs4 -/
def konzentrationAnwendbar (tag : Datum) (awgParagraf37 uvpPflichtig : Bool) : Option Bool :=
  seit fassung356b tag (!awgParagraf37 && !uvpPflichtig)

/-- Die Abs 1 bis 3 gelten nicht für AWG- und UVP-Anlagen (Abs 4): Dann regelt § 356b die Frage nicht. -/
private def nachAbs4 {α : Type} (tag : Datum) (awgParagraf37 uvpPflichtig : Bool) (a : Aussage α) : Option (Aussage α) :=
  (konzentrationAnwendbar tag awgParagraf37 uvpPflichtig).map fun gilt => if gilt then a else .nichtGeregelt

/-- Entfällt die gesonderte Bewilligung nach anderem Bundesrecht? Wenn die Anlage nach der Gewerbeordnung genehmigungspflichtig ist und die andere Bewilligung dem Schutz vor Auswirkungen, des Erscheinungsbildes oder der
    Rodung dient. Für AWG- und UVP-Anlagen nicht geregelt.
    @key 10007517/p356b/abs1/satz1 -/
def gesonderteGenehmigungEntfaellt (tag : Datum) (gewoGenehmigungspflichtig bundesrechtlich : Bool) (z : Zweck) (awgParagraf37 uvpPflichtig : Bool) : Option (Aussage Bool) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig (if gewoGenehmigungspflichtig && bundesrechtlich && z != .anderer then .gilt true else .nichtGeregelt)

/-- Die Folgen der Konzentration. -/
inductive Folge where
  | materielleRegelnAnwenden | sachverstaendigeBeiziehen | giltAlsBewilligungNachDemAnderenRecht
  deriving DecidableEq, Repr

/-- @key 10007517/p356b/abs1/satz1
    @key 10007517/p356b/abs1/satz2
    @key 10007517/p356b/abs1/satz3 -/
def konzentrationsfolgen (tag : Datum) (entfaellt awgParagraf37 uvpPflichtig : Bool) : Option (Aussage (List Folge)) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig <|
    if entfaellt then .gilt [.materielleRegelnAnwenden, .sachverstaendigeBeiziehen, .giltAlsBewilligungNachDemAnderenRecht] else .nichtGeregelt

/-- Die Maßnahmen, auf die sich das WRG 1959 bezieht, und andere. -/
inductive Massnahme where
  | wasserentnahmeKuehlungLoeschen
  | erdUndWasserwaermepumpe
  /-- Abwassereinleitung in Gewässer; `ausKlaeranlageOeffentlicherKanalisation`: ausgenommen. -/
  | abwasserInGewaesser (ausKlaeranlageOeffentlicherKanalisation : Bool)
  | lagerungMitGrundwassergefaehrdung
  | abwasserInKanalisation
  | dachParkplatzStrassenwaesser
  | brueckenUndStegeImHochwasserabfluss
  | andereMassnahme
  deriving DecidableEq, Repr

/-- Gehört die Maßnahme zur Mitanwendung des WRG 1959? Die Aufzählung ist abschließend (VwGH Ra 2022/04/0117).
    @key 10007517/p356b/abs1/satz4
    @key 10007517/p356b/abs1/z1
    @key 10007517/p356b/abs1/z2
    @key 10007517/p356b/abs1/z3
    @key 10007517/p356b/abs1/z4
    @key 10007517/p356b/abs1/z5
    @key 10007517/p356b/abs1/z6
    @key 10007517/p356b/abs1/z7 -/
def wrgMitanzuwenden (tag : Datum) (m : Massnahme) (awgParagraf37 uvpPflichtig : Bool) : Option (Aussage Bool) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig <|
    match m with
    | .andereMassnahme => .gilt false
    | .abwasserInGewaesser klaer => .gilt (!klaer)
    | _ => .gilt true

/-- Die Bestimmungen des WRG, die der Schlussteil nennt. -/
inductive WrgBestimmung where
  | standDerTechnik | ausnahmenVomStandDerTechnik | persoenlicheLadung | emissionsUndImmissionsbegrenzungen | ueberwachung
  | andere
  deriving DecidableEq, Repr

/-- „Jedenfalls“ mitanzuwenden; anderes bleibt offen.
    @key 10007517/p356b/abs1/s1/satz1 -/
def wrgBestimmungMitanzuwenden (tag : Datum) (b : WrgBestimmung) (awgParagraf37 uvpPflichtig : Bool) : Option (Aussage Bool) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig <| if b == .andere then .nichtGeregelt else .gilt true

/-- Die Rechte des wasserwirtschaftlichen Planungsorgans. -/
inductive Recht where
  | parteistellung | umweltschutzGeltendMachen | beschwerde | revision | fristsetzungsantrag
  deriving DecidableEq, Repr

/-- In allen Verfahren, die wasserwirtschaftliche Interessen berühren.
    @key 10007517/p356b/abs1/s1/satz2 -/
def planungsorganRechte (tag : Datum) (wasserwirtschaftlicheInteressenBeruehrt : Wertung) (awgParagraf37 uvpPflichtig : Bool) : Option (Aussage (List Recht)) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig <|
    match wasserwirtschaftlicheInteressenBeruehrt with
    | .ja => .gilt [.parteistellung, .beschwerde, .revision, .fristsetzungsantrag]
    | _ => .nichtGeregelt

/-- Muss die Gewerbebehörde mit anderen Behörden koordinieren? Wenn eine nicht mitangewendete Vorschrift eine Genehmigung, Bewilligung oder Anzeige zum Schutz vor Auswirkungen oder des Erscheinungsbildes verlangt.
    @key 10007517/p356b/abs2 -/
def zuKoordinieren (tag : Datum) (nichtMitangewendetesRechtVerlangtEtwas : Bool) (z : Zweck) (awgParagraf37 uvpPflichtig : Bool) : Option (Aussage Bool) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig <|
    if nichtMitangewendetesRechtVerlangtEtwas && (z == .schutzVorAuswirkungen || z == .schutzDesErscheinungsbildes) then .gilt true else .nichtGeregelt

/-- Woher eine Befugnis oder Aufgabe stammt. -/
inductive Quelle where
  /-- Anderes Bundesrecht nach Abs 1, außer WRG. -/
  | bundesrechtNachAbs1
  | wasserrecht (m : Massnahme)
  | altlastenParagraf17
  | gewaesseraufsicht
  | arbeitsinspektion
  deriving DecidableEq, Repr

/-- Nimmt die Gewerbebehörde die Kontrolle und die übrigen Befugnisse nach diesem anderen Recht wahr? Beim WRG nur für die Z 1 bis 6; nicht für die Arbeitsinspektion; der Landeshauptmann (Altlasten) und die
    Gewässeraufsicht bleiben unberührt.
    @key 10007517/p356b/abs3/satz1
    @key 10007517/p356b/abs3/satz2
    @key 10007517/p356b/abs3/satz3
    @key 10007517/p356b/abs6 -/
def wahrnehmungDurchGewerbebehoerde (tag : Datum) (q : Quelle) (awgParagraf37 uvpPflichtig : Bool) : Option (Aussage Bool) :=
  nachAbs4 tag awgParagraf37 uvpPflichtig <|
    match q with
    | .bundesrechtNachAbs1 => .gilt true
    | .wasserrecht .brueckenUndStegeImHochwasserabfluss => .gilt false
    | .wasserrecht .andereMassnahme => .gilt false
    | .wasserrecht (.abwasserInGewaesser klaer) => .gilt (!klaer)
    | .wasserrecht _ => .gilt true
    | .altlastenParagraf17 | .gewaesseraufsicht | .arbeitsinspektion => .gilt false

/-- Gelten die Abs 1 bis 3 auch im forstrechtlichen Verfahren nach § 50 ForstG?
    @key 10007517/p356b/abs5 -/
def geltenImForstverfahren (tag : Datum) (verfahrenNach50ForstG : Bool) : Option (Aussage Bool) :=
  seit fassung356b tag <| if verfahrenNach50ForstG then .gilt true else .nichtGeregelt

/-! ## § 356b Abs 7: Umweltorganisationen -/

/-- Die Organisation. -/
inductive Organisation where
  /-- Nach § 19 Abs 7 UVP-G 2000 anerkannt. -/
  | anerkannt
  /-- Aus einem anderen Staat; die drei Voraussetzungen der lit a bis c. -/
  | auslaendisch (staatBenachrichtigt auswirkungenAufDasGeschuetzteGebiet koennteSichImAuslandBeteiligen : Bool)
  deriving DecidableEq, Repr

/-- Zählt die Organisation überhaupt? Ausländische nur mit allen drei Voraussetzungen. -/
def erfasst : Organisation → Bool
  | .anerkannt => true
  | .auslaendisch a b c => a && b && c

/-- Die Rechte aus Abs 7: nur im IPPC-Genehmigungs- oder Änderungsverfahren. `einwendungenInDerAuflagefrist`: schriftliche Einwendungen während der Frist nach § 356a Abs 2 Z 1. Seit 24. Dezember 2025 besteht das Beschwerderecht auch
    ohne sie; davor gehörte das Rechtsmittel zur Parteistellung.
    @key 10007517/p356b/abs7/satz1
    @key 10007517/p356b/abs7/z1
    @key 10007517/p356b/abs7/z2/satz1
    @key 10007517/p356b/abs7/z2/lita
    @key 10007517/p356b/abs7/z2/litb
    @key 10007517/p356b/abs7/z2/litc
    @key 10007517/p356b/abs7/z2/litd
    @key 10007517/p356b/abs7/s1 -/
def umweltorganisationRechte (tag : Datum) (ippcGenehmigungOderWesentlicheAenderung : Bool) (o : Organisation) (einwendungenInDerAuflagefrist : Bool) : Option (Aussage (List Recht)) :=
  seit fassung356b tag <|
    if !ippcGenehmigungOderWesentlicheAenderung || !erfasst o then .gilt [] else
    .gilt (if einwendungenInDerAuflagefrist then [.parteistellung, .umweltschutzGeltendMachen, .beschwerde]
      else if Datum.le fassung356bAbs7 tag then [.beschwerde] else [])

/-! ## § 356d, § 356e -/

/-- Was bei weniger strengen Emissionsgrenzwerten anzuwenden ist. -/
inductive Anzuwenden where
  | paragraf77aAbs7bis9 | paragraf356a | paragraf356bAbs7
  deriving DecidableEq, Repr

/-- @key 10007517/p356d/t1 -/
def beiWenigerStrengenGrenzwerten (tag : Datum) (festlegungNach77bAbs3 imAnpassungsverfahrenNach81b : Bool) : Option (Aussage (List Anzuwenden)) :=
  seit fassung356d tag <|
    if festlegungNach77bAbs3 && imAnpassungsverfahrenNach81b then .gilt [.paragraf77aAbs7bis9, .paragraf356a, .paragraf356bAbs7] else .nichtGeregelt

/-- Die Genehmigungen bei Gesamtanlagen. -/
inductive Genehmigungsart where
  | generalgenehmigung | spezialgenehmigung
  deriving DecidableEq, Repr

/-- Generalgenehmigung: Gesamtanlage für mehrere Betriebe, die § 356 Abs 1 unterliegt, und nur eine Generalgenehmigung beantragt; sie erfasst die Teile, die nicht nur einem Betrieb dienen.
    @key 10007517/p356e/abs1 -/
def generalgenehmigungZuErteilen (tag : Datum) (fuerVerschiedeneBetriebe unterliegt356Abs1 ausdruecklichNurGeneralBeantragt anlagenteilDientNurEinemBetrieb : Bool) : Option (Aussage Bool) :=
  seit fassung356e tag <|
    if fuerVerschiedeneBetriebe && unterliegt356Abs1 && ausdruecklichNurGeneralBeantragt then .gilt (!anlagenteilDientNurEinemBetrieb) else .nichtGeregelt

/-- Braucht die Anlage eines Betriebs in der Gesamtanlage eine Spezialgenehmigung? Wenn sie die Schutzinteressen des § 74 Abs 2 berühren kann.
    @key 10007517/p356e/abs1 -/
def spezialgenehmigungNoetig (tag : Datum) (generalgenehmigungErteilt : Bool) (kannSchutzinteressenBeruehren : Wertung) : Option (Aussage Wertung) :=
  seit fassung356e tag <| if generalgenehmigungErteilt then .gilt kannSchutzinteressenBeruehren else .nichtGeregelt

/-- Mit dem Erlöschen der Generalgenehmigung erlischt auch die Spezialgenehmigung.
    @key 10007517/p356e/abs2 -/
def spezialgenehmigungErloschen (tag : Datum) (generalgenehmigungErloschen : Bool) : Option (Aussage Bool) :=
  seit fassung356e tag <| if generalgenehmigungErloschen then .gilt true else .nichtGeregelt

/-! ## § 356f: Rechtsmittel gegen Abfallbehandlungsanlagen -/

/-- Die Kategorie der Behandlungsanlage nach § 37 Abs 2 AWG 2002. -/
inductive AwgKategorie where
  | z1 | z2 | z3 | z3a | z4 | andere
  deriving DecidableEq, Repr

/-- Darf eine anerkannte Umweltorganisation gegen den Bescheid Rechtsmittel ergreifen (wegen unionsrechtlich bedingter Vorschriften des Abfallwirtschaftsrechts)?
    @key 10007517/p356f/abs1 -/
def rechtsmittel356f (tag : Datum) (anerkannt bescheidUeberGenehmigungOderAenderung : Bool) (k : AwgKategorie) (awg37Abs1Pflichtig wegenGewoGenehmigungspflicht : Bool) : Option (Aussage Bool) :=
  seit fassung356f tag <|
    if anerkannt && bescheidUeberGenehmigungOderAenderung && k != .andere && !awg37Abs1Pflichtig && wegenGewoGenehmigungspflicht then .gilt true else .nichtGeregelt

/-- War der Bescheid sechs Wochen im Internet? Bei genau 41 Tagen Abstand offen.
    @key 10007517/p356f/abs2/satz1 -/
def bereitstellungGenuegt (tag von bis : Datum) : Option Wertung :=
  seit fassung356f tag <|
    let tage := bis.toTag - von.toTag
    if 42 ≤ tage then .ja else if tage = 41 then .offen else .nein

/-- Als zugestellt gilt der Bescheid der berechtigten Organisation mit der Bereitstellung.
    @key 10007517/p356f/abs2/satz2 -/
def zugestelltAm (tag : Datum) (rechtsmittelBerechtigt : Bool) (bereitgestelltAm : Datum) : Option (Aussage Datum) :=
  seit fassung356f tag <| if rechtsmittelBerechtigt then .gilt bereitgestelltAm else .nichtGeregelt

/-- Ende der Beschwerdefrist von vier Wochen ab der Bereitstellung (`VwGVG.Beschwerde.beschwerdefristEnde`).
    @key 10007517/p356f/abs2/satz2 -/
def beschwerdefristEnde (tag : Datum) (k : AustrianLawLean.AVG.Fristen.Kalender) (bereitgestelltAm : Datum) : Option AustrianLawLean.AVG.Fristen.Tag :=
  seit fassung356f tag (AustrianLawLean.VwGVG.Beschwerde.beschwerdefristEnde k .bescheid bereitgestelltAm.toTag)

/-- Akteneinsicht ab der Bereitstellung im Internet.
    @key 10007517/p356f/abs2/satz3 -/
def akteneinsichtZuGewaehren (tag bereitgestelltAm heute : Datum) (rechtsmittelBerechtigt : Bool) : Option (Aussage Bool) :=
  seit fassung356f tag <| if rechtsmittelBerechtigt then .gilt (Datum.le bereitgestelltAm heute) else .nichtGeregelt

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem umweltverfahren_vor_fassung_ohne_antwort :
    fehlendeBekanntgabewege ⟨2017, 7, 17⟩ true true = none ∧ konzentrationAnwendbar ⟨2017, 7, 17⟩ false false = none ∧
    generalgenehmigungZuErteilen ⟨1997, 6, 30⟩ true true true false = none ∧ zugestelltAm ⟨2025, 12, 23⟩ true heute = none ∧
    gesonderteGenehmigungEntfaellt ⟨2017, 7, 17⟩ true true .rodung false false = none := by decide

set_option maxRecDepth 20000 in
/-- **Satz (§ 356a, Bekanntgabe):** Zeitung und Internet, vier Informationen, mindestens sechs Wochen. -/
theorem ippc_bekanntgabe_wege_inhalt_und_sechs_wochen :
    fehlendeBekanntgabewege heute true false = some [.internet] ∧ fehlendeBekanntgabewege heute false true = some [.zeitung] ∧
    angabeInBekanntgabeZulaessig heute true = some (.gilt false) ∧ angabeInBekanntgabeZulaessig heute false = some .nichtGeregelt ∧
    fehlendeInformationen heute false [.entscheidungDurchBescheid] = some [.behoerdeUndEinsichtUndStellungnahme, .weitereInformationenSpaeter] ∧
    fehlendeInformationen heute true [.behoerdeUndEinsichtUndStellungnahme, .entscheidungDurchBescheid, .weitereInformationenSpaeter] = some [.konsultationenErforderlich] ∧
    einsichtsfristGenuegt heute ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧ einsichtsfristGenuegt heute ⟨2026, 3, 2⟩ ⟨2026, 4, 12⟩ = some .offen ∧
    einsichtsfristGenuegt heute ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = some .nein := by decide

/-- **Satz (§ 356a, Nachbarstaat):** Benachrichtigung, Leistungen, Gegenseitigkeit nur außerhalb des EWR. -/
theorem staat_faelle :
    staatBenachrichtigen heute true .nein true = some (.gilt .ja) ∧ staatBenachrichtigen heute true .nein false = some (.gilt .nein) ∧
    staatBenachrichtigen heute false .ja true = some .nichtGeregelt ∧
    benachrichtigungRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some true ∧ benachrichtigungRechtzeitig heute ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = some false ∧
    mitBenachrichtigungZuErbringen heute true = some (.gilt [.verfahrensinformationenErteilen, .fristFuerTeilnahmewunschEinraeumen]) ∧
    mitBenachrichtigungZuErbringen heute false = some .nichtGeregelt ∧
    leistungenAnTeilnehmendenStaat heute true .ja = some (.gilt ⟨[.antragsunterlagenUndWeitereZuleiten, .stellungnahmefristEinraeumen, .ergebnisseUndEntscheidungUebermitteln], .ja⟩) ∧
    leistungenAnTeilnehmendenStaat heute true .offen = some (.gilt ⟨[.antragsunterlagenUndWeitereZuleiten, .stellungnahmefristEinraeumen, .ergebnisseUndEntscheidungUebermitteln], .offen⟩) ∧
    leistungenAnTeilnehmendenStaat heute false .ja = some .nichtGeregelt ∧
    absaetzeDreiBisSechsAnwendbar heute true .nein = some .ja ∧ absaetzeDreiBisSechsAnwendbar heute false .nein = some .nein ∧
    absaetzeDreiBisSechsAnwendbar heute false .ja = some .ja := by decide

/-- **Satz (Konzentration):** Entfällt bei Schutzzwecken und Rodung; nicht bei AWG oder UVP. -/
theorem konzentration_faelle :
    gesonderteGenehmigungEntfaellt heute true true .rodung false false = some (.gilt true) ∧
    gesonderteGenehmigungEntfaellt heute true true .schutzVorAuswirkungen false false = some (.gilt true) ∧
    gesonderteGenehmigungEntfaellt heute true true .schutzDesErscheinungsbildes false false = some (.gilt true) ∧
    gesonderteGenehmigungEntfaellt heute true true .anderer false false = some .nichtGeregelt ∧
    gesonderteGenehmigungEntfaellt heute true false .rodung false false = some .nichtGeregelt ∧
    gesonderteGenehmigungEntfaellt heute true true .rodung true false = some .nichtGeregelt ∧
    gesonderteGenehmigungEntfaellt heute true true .rodung false true = some .nichtGeregelt ∧
    konzentrationsfolgen heute true false false = some (.gilt [.materielleRegelnAnwenden, .sachverstaendigeBeiziehen, .giltAlsBewilligungNachDemAnderenRecht]) ∧
    geltenImForstverfahren heute true = some (.gilt true) ∧ geltenImForstverfahren heute false = some .nichtGeregelt := by decide

/-- **Satz (Wasserrecht):** Sieben Maßnahmen, Kläranlagen ausgenommen; Kontrolle nur für die Z 1 bis 6. -/
theorem wasser_faelle :
    wrgMitanzuwenden heute .brueckenUndStegeImHochwasserabfluss false false = some (.gilt true) ∧
    wrgMitanzuwenden heute (.abwasserInGewaesser true) false false = some (.gilt false) ∧ wrgMitanzuwenden heute (.abwasserInGewaesser false) false false = some (.gilt true) ∧
    wrgMitanzuwenden heute .wasserentnahmeKuehlungLoeschen false false = some (.gilt true) ∧ wrgMitanzuwenden heute .andereMassnahme false false = some (.gilt false) ∧
    wrgBestimmungMitanzuwenden heute .ueberwachung false false = some (.gilt true) ∧ wrgBestimmungMitanzuwenden heute .andere false false = some .nichtGeregelt ∧
    wahrnehmungDurchGewerbebehoerde heute (.wasserrecht .erdUndWasserwaermepumpe) false false = some (.gilt true) ∧
    wahrnehmungDurchGewerbebehoerde heute (.wasserrecht .brueckenUndStegeImHochwasserabfluss) false false = some (.gilt false) ∧
    wahrnehmungDurchGewerbebehoerde heute (.wasserrecht (.abwasserInGewaesser false)) false false = some (.gilt true) ∧
    wahrnehmungDurchGewerbebehoerde heute .bundesrechtNachAbs1 false false = some (.gilt true) ∧
    wahrnehmungDurchGewerbebehoerde heute .arbeitsinspektion false false = some (.gilt false) ∧
    wahrnehmungDurchGewerbebehoerde heute .altlastenParagraf17 false false = some (.gilt false) ∧
    wahrnehmungDurchGewerbebehoerde heute .gewaesseraufsicht false false = some (.gilt false) := by decide

/-- **Satz (Planungsorgan und Koordination):** Je ein Fall. -/
theorem planung_faelle :
    planungsorganRechte heute .ja false false = some (.gilt [.parteistellung, .beschwerde, .revision, .fristsetzungsantrag]) ∧
    planungsorganRechte heute .nein false false = some .nichtGeregelt ∧ zuKoordinieren heute true .schutzVorAuswirkungen false false = some (.gilt true) ∧
    zuKoordinieren heute true .rodung false false = some .nichtGeregelt ∧ zuKoordinieren heute false .schutzDesErscheinungsbildes false false = some .nichtGeregelt := by decide

/-- **Satz (Abs 4):** Bei AWG- und bei UVP-Anlagen antwortet keine Funktion zu Abs 1 bis 3 mit einer Regel. -/
theorem konzentration_greift_bei_awg_und_uvp_nicht :
    konzentrationsfolgen heute true true false = some .nichtGeregelt ∧ konzentrationsfolgen heute true false true = some .nichtGeregelt ∧
    wrgMitanzuwenden heute .wasserentnahmeKuehlungLoeschen true false = some .nichtGeregelt ∧ wrgMitanzuwenden heute .andereMassnahme false true = some .nichtGeregelt ∧
    wrgBestimmungMitanzuwenden heute .ueberwachung true false = some .nichtGeregelt ∧ wrgBestimmungMitanzuwenden heute .ueberwachung false true = some .nichtGeregelt ∧
    planungsorganRechte heute .ja true false = some .nichtGeregelt ∧ planungsorganRechte heute .ja false true = some .nichtGeregelt ∧
    zuKoordinieren heute true .schutzVorAuswirkungen true false = some .nichtGeregelt ∧ zuKoordinieren heute true .schutzVorAuswirkungen false true = some .nichtGeregelt ∧
    wahrnehmungDurchGewerbebehoerde heute .bundesrechtNachAbs1 true false = some .nichtGeregelt ∧ wahrnehmungDurchGewerbebehoerde heute .bundesrechtNachAbs1 false true = some .nichtGeregelt := by decide

/-- **Satz (§ 356a Abs 6):** Antrag aus dem Ausland: Bekanntgabe nach Abs 1 und Übermittlung der Stellungnahmen. -/
theorem auslandsantrag_bekannt_geben_und_stellungnahmen_uebermitteln :
    beiAuslaendischemVerfahren heute true = some (.gilt [.nachAbs1Bekanntgeben, .stellungnahmenAnStaatUebermitteln]) ∧
    beiAuslaendischemVerfahren heute false = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Umweltorganisationen):** Ohne Einwendungen seit 24. Dezember 2025 nur die Beschwerde, davor nichts; ausländische nur mit allen drei Voraussetzungen. -/
theorem umwelt_faelle :
    umweltorganisationRechte heute true .anerkannt true = some (.gilt [.parteistellung, .umweltschutzGeltendMachen, .beschwerde]) ∧
    umweltorganisationRechte heute true .anerkannt false = some (.gilt [.beschwerde]) ∧
    umweltorganisationRechte ⟨2025, 12, 23⟩ true .anerkannt false = some (.gilt []) ∧
    umweltorganisationRechte heute true (.auslaendisch true true true) false = some (.gilt [.beschwerde]) ∧
    umweltorganisationRechte heute true (.auslaendisch true false true) true = some (.gilt []) ∧
    umweltorganisationRechte heute false .anerkannt true = some (.gilt []) := by decide

/-- **Satz (§§ 356d, 356e):** Weniger strenge Grenzwerte, General- und Spezialgenehmigung. -/
theorem sonder_faelle :
    beiWenigerStrengenGrenzwerten heute true true = some (.gilt [.paragraf77aAbs7bis9, .paragraf356a, .paragraf356bAbs7]) ∧
    beiWenigerStrengenGrenzwerten heute true false = some .nichtGeregelt ∧
    generalgenehmigungZuErteilen heute true true true false = some (.gilt true) ∧
    generalgenehmigungZuErteilen heute true true true true = some (.gilt false) ∧
    generalgenehmigungZuErteilen heute true true false false = some .nichtGeregelt ∧
    spezialgenehmigungNoetig heute true .ja = some (.gilt .ja) ∧ spezialgenehmigungNoetig heute false .ja = some .nichtGeregelt ∧
    spezialgenehmigungErloschen heute true = some (.gilt true) ∧ spezialgenehmigungErloschen heute false = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (§ 356f):** Kategorien, Zustellfiktion und Beschwerdefrist: Bereitstellung am 2. März 2026, Fristende am 30. März. -/
theorem abfallanlage_rechtsmittel_zustellung_und_frist :
    rechtsmittel356f heute true true .z3a false true = some (.gilt true) ∧ rechtsmittel356f heute true true .andere false true = some .nichtGeregelt ∧
    rechtsmittel356f heute true true .z1 true true = some .nichtGeregelt ∧ rechtsmittel356f heute false true .z1 false true = some .nichtGeregelt ∧
    bereitstellungGenuegt heute ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧ bereitstellungGenuegt heute ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = some .nein ∧
    zugestelltAm heute true ⟨2026, 3, 2⟩ = some (.gilt ⟨2026, 3, 2⟩) ∧
    beschwerdefristEnde heute AustrianLawLean.AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ = some (AustrianLawLean.AVG.Fristen.tagNr 2026 3 30) ∧
    akteneinsichtZuGewaehren heute ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true = some (.gilt true) ∧
    akteneinsichtZuGewaehren heute ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true = some (.gilt false) := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Randfälle):** 42 Tage genügen, 41 sind offen, 40 nicht; andere Maßnahmen nimmt die Gewerbebehörde nicht wahr; ab dem 24. Dezember 2025 bleibt die Beschwerde. -/
theorem einsicht_und_beschwerde_randtage :
    bereitstellungGenuegt ⟨2026, 12, 25⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 12⟩ = some .ja ∧
    bereitstellungGenuegt ⟨2026, 12, 25⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 11⟩ = some .offen ∧
    bereitstellungGenuegt ⟨2026, 12, 25⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 10⟩ = some .nein ∧
    wahrnehmungDurchGewerbebehoerde ⟨2026, 12, 25⟩ (.wasserrecht .andereMassnahme) false false = some (.gilt false) ∧
    umweltorganisationRechte ⟨2025, 12, 24⟩ true .anerkannt false = some (.gilt [.beschwerde]) := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem anlagenverfahren356_beginn_je_funktion :
    (∀ (inZeitung imInternet : Bool), (fehlendeBekanntgabewege ⟨2017, 7, 18⟩ inZeitung imInternet).isSome = true ∧ fehlendeBekanntgabewege ⟨2017, 7, 17⟩ inZeitung imInternet = none) ∧
    (∀ (geheimnis : Bool), (angabeInBekanntgabeZulaessig ⟨2017, 7, 18⟩ geheimnis).isSome = true ∧ angabeInBekanntgabeZulaessig ⟨2017, 7, 17⟩ geheimnis = none) ∧
    (∀ (konsultationenNoetig : Bool) (vorhanden : List Information), (fehlendeInformationen ⟨2017, 7, 18⟩ konsultationenNoetig vorhanden).isSome = true ∧ fehlendeInformationen ⟨2017, 7, 17⟩ konsultationenNoetig vorhanden = none) ∧
    (∀ (von bis : Datum), (einsichtsfristGenuegt ⟨2017, 7, 18⟩ von bis).isSome = true ∧ einsichtsfristGenuegt ⟨2017, 7, 17⟩ von bis = none) ∧
    (∀ (anlageNach77a : Bool) (erheblicheAuswirkungenMoeglich : Wertung) (ersuchenDesStaates : Bool), (staatBenachrichtigen ⟨2017, 7, 18⟩ anlageNach77a erheblicheAuswirkungenMoeglich ersuchenDesStaates).isSome = true ∧ staatBenachrichtigen ⟨2017, 7, 17⟩ anlageNach77a erheblicheAuswirkungenMoeglich ersuchenDesStaates = none) ∧
    (∀ (benachrichtigtAm bekanntgegebenAm : Datum), (benachrichtigungRechtzeitig ⟨2017, 7, 18⟩ benachrichtigtAm bekanntgegebenAm).isSome = true ∧ benachrichtigungRechtzeitig ⟨2017, 7, 17⟩ benachrichtigtAm bekanntgegebenAm = none) ∧
    (∀ (wuenschtTeilnahme : Bool) (konsultationenErforderlich : Wertung), (leistungenAnTeilnehmendenStaat ⟨2017, 7, 18⟩ wuenschtTeilnahme konsultationenErforderlich).isSome = true ∧ leistungenAnTeilnehmendenStaat ⟨2017, 7, 17⟩ wuenschtTeilnahme konsultationenErforderlich = none) ∧
    (∀ (antragAusAuslandUebermittelt : Bool), (beiAuslaendischemVerfahren ⟨2017, 7, 18⟩ antragAusAuslandUebermittelt).isSome = true ∧ beiAuslaendischemVerfahren ⟨2017, 7, 17⟩ antragAusAuslandUebermittelt = none) ∧
    (∀ (b : Bool), (mitBenachrichtigungZuErbringen ⟨2017, 7, 18⟩ b).isSome = true ∧ mitBenachrichtigungZuErbringen ⟨2017, 7, 17⟩ b = none) ∧
    (∀ (ewrVertragspartei : Bool) (gegenseitigkeit : Wertung), (absaetzeDreiBisSechsAnwendbar ⟨2017, 7, 18⟩ ewrVertragspartei gegenseitigkeit).isSome = true ∧ absaetzeDreiBisSechsAnwendbar ⟨2017, 7, 17⟩ ewrVertragspartei gegenseitigkeit = none) ∧
    (∀ (awgParagraf37 uvpPflichtig : Bool), (konzentrationAnwendbar ⟨2017, 7, 18⟩ awgParagraf37 uvpPflichtig).isSome = true ∧ konzentrationAnwendbar ⟨2017, 7, 17⟩ awgParagraf37 uvpPflichtig = none) ∧
    (∀ (entfaellt awg uvp : Bool), (konzentrationsfolgen ⟨2017, 7, 18⟩ entfaellt awg uvp).isSome = true ∧ konzentrationsfolgen ⟨2017, 7, 17⟩ entfaellt awg uvp = none) ∧
    (∀ (m : Massnahme) (awg uvp : Bool), (wrgMitanzuwenden ⟨2017, 7, 18⟩ m awg uvp).isSome = true ∧ wrgMitanzuwenden ⟨2017, 7, 17⟩ m awg uvp = none) ∧
    (∀ (b : WrgBestimmung) (awg uvp : Bool), (wrgBestimmungMitanzuwenden ⟨2017, 7, 18⟩ b awg uvp).isSome = true ∧ wrgBestimmungMitanzuwenden ⟨2017, 7, 17⟩ b awg uvp = none) ∧
    (∀ (w : Wertung) (awg uvp : Bool), (planungsorganRechte ⟨2017, 7, 18⟩ w awg uvp).isSome = true ∧ planungsorganRechte ⟨2017, 7, 17⟩ w awg uvp = none) ∧
    (∀ (n : Bool) (z : Zweck) (awg uvp : Bool), (zuKoordinieren ⟨2017, 7, 18⟩ n z awg uvp).isSome = true ∧ zuKoordinieren ⟨2017, 7, 17⟩ n z awg uvp = none) ∧
    (∀ (q : Quelle) (awg uvp : Bool), (wahrnehmungDurchGewerbebehoerde ⟨2017, 7, 18⟩ q awg uvp).isSome = true ∧ wahrnehmungDurchGewerbebehoerde ⟨2017, 7, 17⟩ q awg uvp = none) ∧
    (∀ (verfahrenNach50ForstG : Bool), (geltenImForstverfahren ⟨2017, 7, 18⟩ verfahrenNach50ForstG).isSome = true ∧ geltenImForstverfahren ⟨2017, 7, 17⟩ verfahrenNach50ForstG = none) ∧
    (∀ (ippcGenehmigungOderWesentlicheAenderung : Bool) (o : Organisation) (einwendungenInDerAuflagefrist : Bool), (umweltorganisationRechte ⟨2017, 7, 18⟩ ippcGenehmigungOderWesentlicheAenderung o einwendungenInDerAuflagefrist).isSome = true ∧ umweltorganisationRechte ⟨2017, 7, 17⟩ ippcGenehmigungOderWesentlicheAenderung o einwendungenInDerAuflagefrist = none) ∧
    (∀ (festlegungNach77bAbs3 imAnpassungsverfahrenNach81b : Bool), (beiWenigerStrengenGrenzwerten ⟨2017, 7, 18⟩ festlegungNach77bAbs3 imAnpassungsverfahrenNach81b).isSome = true ∧ beiWenigerStrengenGrenzwerten ⟨2017, 7, 17⟩ festlegungNach77bAbs3 imAnpassungsverfahrenNach81b = none) ∧
    (∀ (fuerVerschiedeneBetriebe unterliegt356Abs1 ausdruecklichNurGeneralBeantragt anlagenteilDientNurEinemBetrieb : Bool), (generalgenehmigungZuErteilen ⟨1997, 7, 1⟩ fuerVerschiedeneBetriebe unterliegt356Abs1 ausdruecklichNurGeneralBeantragt anlagenteilDientNurEinemBetrieb).isSome = true ∧ generalgenehmigungZuErteilen ⟨1997, 6, 30⟩ fuerVerschiedeneBetriebe unterliegt356Abs1 ausdruecklichNurGeneralBeantragt anlagenteilDientNurEinemBetrieb = none) ∧
    (∀ (generalgenehmigungErteilt : Bool) (kannSchutzinteressenBeruehren : Wertung), (spezialgenehmigungNoetig ⟨1997, 7, 1⟩ generalgenehmigungErteilt kannSchutzinteressenBeruehren).isSome = true ∧ spezialgenehmigungNoetig ⟨1997, 6, 30⟩ generalgenehmigungErteilt kannSchutzinteressenBeruehren = none) ∧
    (∀ (generalgenehmigungErloschen : Bool), (spezialgenehmigungErloschen ⟨1997, 7, 1⟩ generalgenehmigungErloschen).isSome = true ∧ spezialgenehmigungErloschen ⟨1997, 6, 30⟩ generalgenehmigungErloschen = none) ∧
    (∀ (anerkannt bescheidUeberGenehmigungOderAenderung : Bool) (k : AwgKategorie) (awg37Abs1Pflichtig wegenGewoGenehmigungspflicht : Bool), (rechtsmittel356f ⟨2025, 12, 24⟩ anerkannt bescheidUeberGenehmigungOderAenderung k awg37Abs1Pflichtig wegenGewoGenehmigungspflicht).isSome = true ∧ rechtsmittel356f ⟨2025, 12, 23⟩ anerkannt bescheidUeberGenehmigungOderAenderung k awg37Abs1Pflichtig wegenGewoGenehmigungspflicht = none) ∧
    (∀ (von bis : Datum), (bereitstellungGenuegt ⟨2025, 12, 24⟩ von bis).isSome = true ∧ bereitstellungGenuegt ⟨2025, 12, 23⟩ von bis = none) ∧
    (∀ (rechtsmittelBerechtigt : Bool) (bereitgestelltAm : Datum), (zugestelltAm ⟨2025, 12, 24⟩ rechtsmittelBerechtigt bereitgestelltAm).isSome = true ∧ zugestelltAm ⟨2025, 12, 23⟩ rechtsmittelBerechtigt bereitgestelltAm = none) ∧
    (∀ (k : AustrianLawLean.AVG.Fristen.Kalender) (bereitgestelltAm : Datum), (beschwerdefristEnde ⟨2025, 12, 24⟩ k bereitgestelltAm).isSome = true ∧ beschwerdefristEnde ⟨2025, 12, 23⟩ k bereitgestelltAm = none) ∧
    (∀ (bereitgestelltAm heute : Datum) (rechtsmittelBerechtigt : Bool), (akteneinsichtZuGewaehren ⟨2025, 12, 24⟩ bereitgestelltAm heute rechtsmittelBerechtigt).isSome = true ∧ akteneinsichtZuGewaehren ⟨2025, 12, 23⟩ bereitgestelltAm heute rechtsmittelBerechtigt = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Mitanwendung356a
