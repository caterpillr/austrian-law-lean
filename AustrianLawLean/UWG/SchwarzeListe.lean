import AustrianLawLean.UWG.Irrefuehrung

/-!
# Die schwarze Liste: Werbung, die immer verboten ist (Anhang zum UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. Anhang (Anl. 1, `NOR40279754`), § 44 (`NOR40279750`). Frühere Fassungen des Anhangs: `NOR40091907`, `NOR40146382`, `NOR40152572`, `NOR40187731`, `NOR40245462`, `NOR40279752`.

* **Was auf dieser Liste steht, ist immer unlauter.** Ob sich jemand davon wirklich beeinflussen ließ, prüft das Gericht nicht mehr.
* **Neu seit 27. September 2026:** „umweltfreundlich“ ohne Nachweis, „klimaneutral“ durch gekaufte Zertifikate, selbst gemachte Umweltsiegel, falsche Angaben zu Haltbarkeit und Reparatur.
* **Gefälschte Bewertungen** und **versteckte Werbung in Suchergebnissen** stehen seit 20. Juli 2022 auf der Liste.
* **Trifft kein Punkt genau zu,** kann die Werbung trotzdem irreführend oder aggressiv sein. Das prüft `UWG.Geschaeftspraktik`.

Ein Fall ist hier eine Ziffer des Anhangs mit ihren Voraussetzungen. Die Folge (jedenfalls irreführend oder aggressiv) rechnet `Geschaeftspraktik.einordnung`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm: Anhang 17 (Justiz), VwGH 0, VfGH 1. Alle Rechtssätze sind gelesen, dazu die Volltexte von 4 Ob 76/24s, 4 Ob 102/21k, 4 Ob 68/18f und 4 Ob 156/21a (rechtliche Beurteilung).

* **OGH RS0130270** (Z 2): Gemeint sind Auszeichnungen, »die aufgrund einer objektiven Prüfung vergeben werden und im Verkehr als Hinweis auf eine besondere Güte oder Qualität verstanden werden.«
* **OGH RS0133899:** Fehlt ein Merkmal der Z 2, »kann das allgemeine Irreführungsverbot greifen.«
* **OGH RS0130269** (Z 4): Der erste Fall gilt »auch dann, wenn der Unternehmer die entsprechenden Anforderungen eigentlich erfüllt«, der zweite, wenn er »die Bedingungen für die Bestätigung odgl nicht (mehr) einhält«.
* **OGH RS0125907:** Ein »reines Testergebnis« verstehen Kunden regelmäßig nicht als behördliche Genehmigung.
* **OGH RS0126196** (Z 10): Es muss »als Besonderheit des Angebots präsentiert werden«, also als etwas, was andere nicht bieten.
* **OGH RS0143751** (Z 11): Bezahlte Werbung im redaktionellen Teil ist »jedenfalls unlauter«, wenn das nicht eindeutig hervorgeht.
* **OGH 4 Ob 102/21k** (Z 20), Rn 24: Als Kosten gelten auch »vergütungspflichtige Folgeverpflichtungen (zB kostenpflichtige Abonnements, Mitgliedschaften)« und entgeltliche Vertragsbindungen. Rn 25: Gekoppelte Angebote sind erlaubt. Verboten sind »im Gesamtangebot versteckte Kosten«, wenn also die Hauptware teurer oder schlechter wird und das nicht erkennbar ist. Rn 26: Ein ‚Gratis‘-Handy war verboten, weil derselbe Tarif ohne Handy billiger war.
* **OGH 4 Ob 76/24s** (Z 20), Rn 27: Ergibt der Gesamteindruck, dass die Leistung für den Umworbenen gerade nicht gratis ist, »liegt kein Verstoß vor«. **RS0135297:** Eine »nachträgliche Aufklärung« beseitigt den Verstoß nicht, wenn schon der Blickfang gratis verspricht.
* **OGH RS0127113** (Z 26): Auch Drucksachen fallen darunter, nicht nur Telefon und E-Mail. **RS0127114:** Nötig ist »eine zumindest wiederholte Anwerbung«, und dass der Werbende wusste oder wissen musste, dass sie unerwünscht ist.
* **OGH RS0128245** (Z 28): Kinder sind »jedenfalls minderjährige unter vierzehn Jahren«. **RS0128246:** Ein Imperativ ist eine direkte Aufforderung. **RS0130876:** Sie muss »auf den Abschluss eines entgeltlichen Geschäfts gerichtet sein.« **RS0123823, RS0128919:** Werbung an Kinder ist sonst »nicht absolut unzulässig«.
* **OGH RS0132105** (Z 29): Wie eine Zahlungsaufforderung zählt, wenn der Verbraucher widersprechen muss, »um die vom Unternehmer behauptete Zahlungspflicht abzuwenden.« **RS0132106:** Das kann »auch im Rahmen einer Geschäftsbeziehung« vorkommen.

**Materialien** (Auslegungshilfe): ErläutRV 528 BlgNR XXVIII. GP zu Z 2a: Ein Siegel braucht ein Zertifizierungssystem oder muss von staatlichen Stellen festgesetzt sein. ErläutRV 2338 BlgNR XXIV. GP zu Z 31: Verboten sind Gewinnspiele auch dann, wenn Verbraucher Kosten ‚auch etwa nur für Post- oder Telefongebühren zum Standardtarif‘ haben. ErläutRV 528 zu Z 23g: „falsch“ hat ‚auch eine subjektive Komponente‘.

## Befunde

* **Alle 49 Ziffern sind gerechnet** (`uwg_liste_vollstaendig`), jede mit einem Fall, der sie erfüllt.
* **Ein fehlendes Merkmal genügt** (`uwg_liste_gegenbeispiele`), dann greift die Ziffer nicht.
* **„Klimaneutral“ durch gekaufte Zertifikate ist verboten, auch wenn die Zertifikate echt sind** (`uwg_klimaneutral_kompensation`).
* **Gratis heißt gratis** (`uwg_gratis`): Gebunden an einen bezahlten Kauf ist das nur erlaubt, wenn man die Bindung auf den ersten Blick erkennt und der Kauf dadurch nicht teurer ist.

## Auslegung

* **Z 2a „oder nicht“:** Der Text verbietet wörtlich jedes Siegel, dem eines von beiden fehlt. Nach den Materialien genügt eines. Auch Erwägungsgrund 7 der Richtlinie (EU) 2024/825 lässt ein Siegel ohne Zertifizierungssystem zu, wenn es eine staatliche Stelle festgesetzt hat. Das Modell folgt dem.
* **Z 4b und 4c „gegenüber Verbrauchern“:** Diese Ziffern gelten nur für Werbung an Verbraucher. Wo eine Ziffer vom „Umworbenen“ spricht, verlangt das Modell das nicht.
* **Z 23g „Falsche Behauptung“:** Der Text sagt nicht, ob der Unternehmer wissen muss, dass die Angabe falsch ist. Nach den Materialien hat „falsch“ auch eine subjektive Seite. Nach Erwägungsgrund 20 der Richtlinie (EU) 2024/825 ist beim Hersteller davon auszugehen, dass er es weiß; ein Verkäufer soll sich auf zuverlässige Angaben verlassen. Wusste er es, antwortet das Modell mit `ja`, sonst mit `offen` (`uwg_haltbarkeit_wissen`): Ob Wissenmüssen genügt, etwa bei einer unzuverlässigen Quelle, ist nicht entschieden. Eine falsche Angabe kann trotzdem nach § 2 irreführend sein.
* **Z 23c „zu Zwecken der Verkaufsförderung“:** Das Modell bezieht den Zweck nur auf den dritten Fall, die falsche Darstellung in sozialen Medien. Man kann ihn auch auf alle drei beziehen.
* **Z 28 „Kinder“:** Unter 14 Jahren steht das fest; von 14 bis 17 antwortet das Modell `offen`, ab 18 `nein`.
* **Z 32** schützt Hotels, nicht Verbraucher. Sie gilt auch für Verträge aus der Zeit davor (§ 44 Abs 10).

## Zeitlicher Bereich

* Der Anhang gilt seit 12. Dezember 2007. Später kamen dazu: Z 32 (31. Dezember 2016), Z 11a und 23a bis 23c (20. Juli 2022), Z 31a (29. Juli 2026), Z 2a, 4a bis 4c, 10a und 23d bis 23j (27. September 2026).
* Z 31 rechnet das Modell ab 12. Juli 2013. Davor waren Kosten bis zur Höhe von Post- und Telefongebühren zum Standardtarif erlaubt. Die übrigen Änderungen waren nur sprachlich.
* Vor diesen Tagen antworten die Funktionen mit `none`.
* Für Waren, die am 27. September 2026 schon in Verkehr waren, siehe `Irrefuehrung.warenansprueche`.

## Nicht modelliert

* @nicht-modelliert anl1/z26/satz2: Verweis auf EU-Richtlinien zu Fernabsatz und Datenschutz ohne eigene Rechtsfolge.
* Ob ein Merkmal im Einzelfall vorliegt, etwa ob ein Eindruck unrichtig ist: Das sind Eingaben.
* Ob Z 31a und Z 32 wie die übrigen Ziffern ohne weitere Prüfung zum Anspruch führen (Issue #454), siehe `UWG.Geschaeftspraktik`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anhang zum UWG, alle 49 Ziffern (Siegel, Umweltaussagen, Lockangebote, gratis, Bewertungen, Haltbarkeit, Kinder, unbestellte Ware, Gewinnspiele, Buchungsplattform), OGH RS0130270, RS0130269, RS0126196, RS0127114, RS0128245, RS0130876, RS0132105, RS0135297 | `uwg_liste_vollstaendig`, `uwg_liste_gegenbeispiele`, `uwg_liste_ab_wann`, `uwg_liste_folge`, `uwg_haltbarkeit_wissen`, `uwg_klimaneutral_kompensation`, `uwg_gratis`, `uwg_kinderwerbung`

namespace AustrianLawLean.UWG.SchwarzeListe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.UWG.Geschaeftspraktik (Ziffer Praktik Einordnung anhang einordnung)
open AustrianLawLean.UWG.Irrefuehrung (novelle2022 novelle2026 allgemeineUmweltaussage zertifizierungssystem)

/-- Eine Praktik, geprüft an einer Ziffer des Anhangs. Die Angaben sind die Voraussetzungen dieser Ziffer. -/
inductive Fall where
  /-- Z 1: Der Unternehmer sagt, er habe einen Verhaltenskodex unterzeichnet. -/
  | kodexUnterzeichnet (behauptet unrichtig : Wertung)
  /-- Z 2: Er verwendet ein Güte- oder Qualitätszeichen (OGH RS0130270) ohne die nötige Genehmigung. -/
  | guetezeichen (verwendet genehmigt : Wertung)
  /-- Z 2a: Er bringt ein Nachhaltigkeitssiegel an. `system`: Es beruht auf einem Zertifizierungssystem (`Irrefuehrung.zertifizierungssystem`). `staatlich`: Eine staatliche Stelle hat es festgesetzt. -/
  | nachhaltigkeitssiegel (angebracht system staatlich : Wertung)
  /-- Z 3: Er sagt, eine Stelle habe den Verhaltenskodex gebilligt. -/
  | kodexGebilligt (behauptet unrichtig : Wertung)
  /-- Z 4: Er sagt, eine Stelle habe Unternehmen oder Produkt bestätigt, gebilligt oder genehmigt. `bedingungen`: Er hält die Bedingungen dafür ein. -/
  | genehmigt (behauptet erteilt bedingungen : Wertung)
  /-- Z 4a: Allgemeine Umweltaussage (`Irrefuehrung.allgemeineUmweltaussage`) an Verbraucher. `nachgewiesen`: Er kann die anerkannte hervorragende Umweltleistung nachweisen. -/
  | umweltaussage (allgemein anVerbraucher nachgewiesen : Wertung)
  /-- Z 4b: Umweltaussage an Verbraucher zum ganzen Produkt oder zum ganzen Geschäft, die nur für einen Teil stimmt. -/
  | umweltaussageUeberGanzes (anVerbraucher zumGanzen nurEinTeil : Wertung)
  /-- Z 4c: Das Produkt sei für das Klima neutral, besser oder gut. `durchKompensation`: Das stützt sich auf Ausgleich, etwa gekaufte Zertifikate. -/
  | klimaneutral (anVerbraucher zumProdukt durchKompensation : Wertung)
  /-- Z 5: Lockangebot: Er nennt einen Preis. `kannNichtLiefern`: Er hat Grund zur Annahme, dass er diese oder eine gleichwertige Ware nicht angemessen lange und in angemessener Menge zu diesem Preis liefern oder durch ein anderes Unternehmen liefern lassen kann. `aufgeklaert`: Er sagt das. -/
  | lockangebot (preis kannNichtLiefern aufgeklaert : Wertung)
  /-- Z 6: Er bewirbt eine Ware mit Preis und zeigt sie dann nicht (lit a), nimmt keine Bestellung an oder will nicht in vertretbarer Zeit liefern (lit b) oder führt ein fehlerhaftes Stück vor (lit c), um etwas anderes zu verkaufen. -/
  | koeder (preis zeigtNicht liefertNicht fehlerhaftesStueck willAnderesVerkaufen : Wertung)
  /-- Z 7: „Nur noch heute!“ `sollDraengen`: Der Verbraucher soll sofort entscheiden, ohne Zeit für eine informierte Entscheidung. -/
  | nurKurzVerfuegbar (behauptet unrichtig sollDraengen : Wertung)
  /-- Z 8: Leistung nach dem Kauf nur in einer anderen Sprache. `fremdeSprache`: Vor dem Kauf hat er in einer Sprache verhandelt, die in seinem Staat keine Amtssprache ist. -/
  | andereSprache (fremdeSprache zugesichert nurAndersErbracht vorherAufgeklaert : Wertung)
  /-- Z 9: Er behauptet oder erweckt den Eindruck, das Produkt dürfe verkauft werden. -/
  | verkaufErlaubt (eindruck unrichtig : Wertung)
  /-- Z 10: Er stellt gesetzliche Rechte des Verbrauchers als Besonderheit seines Angebots dar. -/
  | rechteAlsBesonderheit (gesetzlich alsBesonderheit : Wertung)
  /-- Z 10a: Er stellt gegenüber Verbrauchern als Besonderheit dar, was alle Produkte dieser Art auf dem EU-Markt erfüllen müssen. -/
  | pflichtAlsBesonderheit (anVerbraucher fuerAlleVorgeschrieben alsBesonderheit : Wertung)
  /-- Z 11: Bezahlte Werbung als redaktioneller Beitrag. -/
  | getarnteWerbung (redaktionell bezahlt erkennbar : Wertung)
  /-- Z 11a: Ein Verbraucher sucht online. Werbung oder bezahlte bessere Plätze unter den Treffern. -/
  | bezahlteTreffer (sucheEinesVerbrauchers bezahlt offengelegt : Wertung)
  /-- Z 12: Er behauptet Unrichtiges über Art und Ausmaß einer Gefahr, falls der Umworbene nicht kauft. `persoenlicheSicherheit`: Es geht um die persönliche Sicherheit des Umworbenen oder seiner Familie, nicht nur um Geld. -/
  | angst (behauptet unrichtig persoenlicheSicherheit : Wertung)
  /-- Z 13: Er wirbt für ein ähnliches Produkt so, dass man es absichtlich für das eines bestimmten Herstellers halten soll. -/
  | nachahmung (aehnlich absicht vonDiesemHersteller : Wertung)
  /-- Z 14: Schneeballsystem. `verguetungInAussicht`: Verbraucher sollen etwas verdienen können. `ueberwiegendDurchWerben`: vor allem durch neue Teilnehmer, nicht durch Verkauf. -/
  | schneeball (betreibtOderFoerdert verguetungInAussicht ueberwiegendDurchWerben : Wertung)
  /-- Z 15: „Wir schließen!“ oder „Wir ziehen um!“ -/
  | geschaeftsaufgabe (behauptet unrichtig : Wertung)
  /-- Z 16: Das Produkt erhöhe die Chance bei Glücksspielen. -/
  | gluecksspiel (behauptet unrichtig : Wertung)
  /-- Z 17: Das Produkt heile Krankheiten. -/
  | heilung (behauptet unrichtig : Wertung)
  /-- Z 18: Unrichtiges über die Marktbedingungen oder die Möglichkeit, das Produkt zu finden, damit der Umworbene zu schlechteren Bedingungen kauft. -/
  | marktlage (unrichtig sollTeurerKaufen : Wertung)
  /-- Z 19: Preisausschreiben, bei dem weder der Preis noch etwas Gleichwertiges vergeben wird. -/
  | preisausschreiben (angeboten vergeben : Wertung)
  /-- Z 20: Als gratis beschrieben. `alsGratis`: nach dem Gesamteindruck, schon durch den Blickfang (OGH RS0135297); bei Zugaben siehe `zugabeAlsGratis`. `kosten`: Er muss doch etwas zahlen oder sich zahlungspflichtig binden. `unvermeidbar`: nur Kosten, die für die Antwort, die Abholung oder die Lieferung unvermeidbar sind. -/
  | gratis (alsGratis kosten unvermeidbar : Wertung)
  /-- Z 21: Werbung mit Rechnung oder Zahlungsaufforderung, als hätte man schon bestellt. -/
  | rechnungBeigelegt (rechnung unrichtigerEindruck : Wertung)
  /-- Z 22: Der Händler gibt sich als Verbraucher aus oder erweckt den Eindruck, privat zu handeln. -/
  | alsPrivater (istHaendler eindruckPrivat : Wertung)
  /-- Z 23: Kundendienst gebe es auch in einem anderen Mitgliedstaat als dem des Verkaufs. -/
  | kundendienst (eindruck unrichtig : Wertung)
  /-- Z 23a: Er verkauft Eintrittskarten an Verbraucher weiter, die er mit Programmen gekauft hat, um Mengengrenzen oder andere Regeln zu umgehen. -/
  | ticketbots (weiterverkaufAnVerbraucher mitProgramm umRegelnZuUmgehen : Wertung)
  /-- Z 23b: Er sagt, Bewertungen stammten von Verbrauchern, die das Produkt wirklich verwendet oder erworben haben. `geprueft`: Er hat angemessene Schritte gesetzt, das zu prüfen. -/
  | ungepruefteBewertungen (behauptetEcht geprueft : Wertung)
  /-- Z 23c: gefälschte Bewertungen abgegeben oder in Auftrag gegeben, oder Bewertungen in sozialen Medien falsch dargestellt, um den Verkauf zu fördern. Der Zweck zählt hier nur beim dritten Fall (siehe Auslegung). -/
  | gefaelschteBewertungen (abgegeben beauftragt falschDargestellt zurVerkaufsfoerderung : Wertung)
  /-- Z 23d: Ein Update schadet der Ware oder dem Dienst. `verschwiegen`: Er weiß das und sagt es Verbrauchern nicht. -/
  | schaedlichesUpdate (wirktNegativ verschwiegen : Wertung)
  /-- Z 23e: Er nennt Verbrauchern ein Update notwendig, das nur Funktionen verbessert. -/
  | unnoetigesUpdate (alsNotwendig nurFunktionen : Wertung)
  /-- Z 23f: Werbung an Verbraucher für eine Ware, die ein Merkmal hat, das eingeführt wurde, um ihre Haltbarkeit zu begrenzen. `infos`: Er hat Informationen über das Merkmal und seine Wirkung. -/
  | begrenzteHaltbarkeit (werbung begrenzendesMerkmal infos : Wertung)
  /-- Z 23g: Er behauptet gegenüber Verbrauchern eine bestimmte Haltbarkeit. `wusste`: Er wusste, dass sie nicht stimmt; sonst ist das Ergebnis offen. Beim Hersteller ist davon auszugehen (Erwägungsgrund 20 der Richtlinie (EU) 2024/825). -/
  | falscheHaltbarkeit (behauptet unrichtig wusste : Wertung)
  /-- Z 23h: Er stellt Verbrauchern eine Ware als reparierbar dar. -/
  | reparierbar (dargestellt istReparierbar : Wertung)
  /-- Z 23i: Er bringt Verbraucher dazu, Tinte, Filter und Ähnliches früher zu ersetzen oder aufzufüllen, als es technisch nötig ist. -/
  | betriebsstoffe (veranlasst technischNoetig : Wertung)
  /-- Z 23j: Er verschweigt Verbrauchern, dass die Ware mit fremden Ersatzteilen, Betriebsstoffen oder Zubehör schlechter läuft, oder behauptet das zu Unrecht. -/
  | fremdeErsatzteile (beeintraechtigt verschwiegen behauptet : Wertung)
  /-- Z 24: Er erweckt den Eindruck, man komme ohne Vertrag nicht hinaus. -/
  | festgehalten (eindruck : Wertung)
  /-- Z 25: Er geht nicht oder kommt wieder, obwohl der Verbraucher in der Wohnung ihn dazu aufgefordert hat. `gerechtfertigt`: um eine vertragliche Pflicht durchzusetzen, soweit erlaubt. -/
  | hausbesuch (aufgefordert missachtet gerechtfertigt : Wertung)
  /-- Z 26: Er spricht Kunden per Telefon, E-Mail, Brief usw. an. `wiederholt` und `wissenMuessen`: OGH RS0127114. -/
  | hartnaeckig (wiederholt unerwuenscht wissenMuessen gerechtfertigt : Wertung)
  /-- Z 27: Eine Versicherung verlangt Dokumente, die vernünftigerweise für den Anspruch nicht relevant sind, oder antwortet systematisch nicht auf einschlägige Schreiben, um den Verbraucher von seinen vertraglichen Rechten abzuhalten. -/
  | versicherung (unnoetigeDokumente antwortetNicht umAbzuhalten : Wertung)
  /-- Z 28: Werbung fordert Kinder dieses Alters auf. `direkt`: direkte Aufforderung, etwa im Imperativ (OGH RS0128246). `kaufen`: zu kaufen oder Erwachsene dazu zu überreden, gegen Entgelt (OGH RS0130876). -/
  | kinder (alter : Nat) (direkt kaufen : Wertung)
  /-- Z 29: Ware oder Leistung, die der Unternehmer ohne Veranlassung des Verbrauchers geliefert hat. `bestellt`: Der Verbraucher hat sie veranlasst. `aufgefordert`: zahlen, zurücksenden oder verwahren; auch, wer widersprechen muss, um nicht zu zahlen (OGH RS0132105). -/
  | unbestellt (geliefert bestellt aufgefordert : Wertung)
  /-- Z 30: Er weist den Verbraucher ausdrücklich darauf hin, dass Arbeitsplatz oder Lebensunterhalt des Unternehmers gefährdet sind. `fallsNichtGekauft`: und zwar für den Fall, dass der Verbraucher nicht kauft. -/
  | mitleid (ausdruecklich fallsNichtGekauft : Wertung)
  /-- Z 31: „Sie haben gewonnen!“ `keinPreis` (lit a): Es gibt keinen. `kostet` (lit b): Um ihn zu bekommen, muss man zahlen oder Kosten tragen. -/
  | gewinn (eindruck keinPreis kostet : Wertung)
  /-- Z 31a: Fernabsatz von Finanzdienstleistungen online. Der Verbraucher wird nochmals zu einer Auswahl aufgefordert, die er schon getroffen hat, etwa mit Pop-ups. `stoert`: Das beeinträchtigt die Nutzung. -/
  | nochmalsFragen (finanzOnline schonGewaehlt wiederholt stoert : Wertung)
  /-- Z 32: Eine Buchungsplattform verlangt von einem Hotel, anderswo nicht günstiger zu sein. -/
  | bestpreis (buchungsplattform verlangt : Wertung)
  deriving DecidableEq, Repr

/-- Die Ziffer des Anhangs, an der dieser Fall geprüft wird. -/
def Fall.ziffer : Fall → Ziffer
  | .kodexUnterzeichnet .. => ⟨1, 0⟩ | .guetezeichen .. => ⟨2, 0⟩ | .nachhaltigkeitssiegel .. => ⟨2, 1⟩ | .kodexGebilligt .. => ⟨3, 0⟩
  | .genehmigt .. => ⟨4, 0⟩ | .umweltaussage .. => ⟨4, 1⟩ | .umweltaussageUeberGanzes .. => ⟨4, 2⟩ | .klimaneutral .. => ⟨4, 3⟩
  | .lockangebot .. => ⟨5, 0⟩ | .koeder .. => ⟨6, 0⟩ | .nurKurzVerfuegbar .. => ⟨7, 0⟩ | .andereSprache .. => ⟨8, 0⟩
  | .verkaufErlaubt .. => ⟨9, 0⟩ | .rechteAlsBesonderheit .. => ⟨10, 0⟩ | .pflichtAlsBesonderheit .. => ⟨10, 1⟩
  | .getarnteWerbung .. => ⟨11, 0⟩ | .bezahlteTreffer .. => ⟨11, 1⟩ | .angst .. => ⟨12, 0⟩ | .nachahmung .. => ⟨13, 0⟩
  | .schneeball .. => ⟨14, 0⟩ | .geschaeftsaufgabe .. => ⟨15, 0⟩ | .gluecksspiel .. => ⟨16, 0⟩ | .heilung .. => ⟨17, 0⟩
  | .marktlage .. => ⟨18, 0⟩ | .preisausschreiben .. => ⟨19, 0⟩ | .gratis .. => ⟨20, 0⟩ | .rechnungBeigelegt .. => ⟨21, 0⟩
  | .alsPrivater .. => ⟨22, 0⟩ | .kundendienst .. => ⟨23, 0⟩ | .ticketbots .. => ⟨23, 1⟩ | .ungepruefteBewertungen .. => ⟨23, 2⟩
  | .gefaelschteBewertungen .. => ⟨23, 3⟩ | .schaedlichesUpdate .. => ⟨23, 4⟩ | .unnoetigesUpdate .. => ⟨23, 5⟩
  | .begrenzteHaltbarkeit .. => ⟨23, 6⟩ | .falscheHaltbarkeit .. => ⟨23, 7⟩ | .reparierbar .. => ⟨23, 8⟩ | .betriebsstoffe .. => ⟨23, 9⟩
  | .fremdeErsatzteile .. => ⟨23, 10⟩ | .festgehalten .. => ⟨24, 0⟩ | .hausbesuch .. => ⟨25, 0⟩ | .hartnaeckig .. => ⟨26, 0⟩
  | .versicherung .. => ⟨27, 0⟩ | .kinder .. => ⟨28, 0⟩ | .unbestellt .. => ⟨29, 0⟩ | .mitleid .. => ⟨30, 0⟩ | .gewinn .. => ⟨31, 0⟩
  | .nochmalsFragen .. => ⟨31, 1⟩ | .bestpreis .. => ⟨32, 0⟩

/-- Sind die Voraussetzungen der Ziffer erfüllt?
    * @key anl1/z1-25, anl1/z26/satz1, anl1/z27-32
    * @key anl1/z2a, anl1/z4a, anl1/z4b, anl1/z4c, anl1/z10a, anl1/z11a, anl1/z23a, anl1/z23b, anl1/z23c
    * @key anl1/z23d, anl1/z23e, anl1/z23f, anl1/z23g, anl1/z23h, anl1/z23i, anl1/z23j, anl1/z31a -/
def Fall.erfuellt : Fall → Wertung
  | .kodexUnterzeichnet b u | .kodexGebilligt b u | .verkaufErlaubt b u | .geschaeftsaufgabe b u | .gluecksspiel b u
  | .heilung b u | .kundendienst b u => und b u
  | .angst b u p => und b (und u p)
  | .guetezeichen v g => und v (nicht g)
  | .nachhaltigkeitssiegel a s st => und a (nicht (oder s st))
  | .genehmigt b e bed => und b (nicht (und e bed))
  | .umweltaussage a v n => und a (und v (nicht n))
  | .umweltaussageUeberGanzes v g t => und v (und g t)
  | .klimaneutral v p k => und v (und p k)
  | .lockangebot p k a => und p (und k (nicht a))
  | .koeder p a b c w => und p (und (oder a (oder b c)) w)
  | .nurKurzVerfuegbar b u d => und b (und u d)
  | .andereSprache f z n a => und f (und z (und n (nicht a)))
  | .rechteAlsBesonderheit g b => und g b
  | .pflichtAlsBesonderheit v a b => und v (und a b)
  | .getarnteWerbung r b e => und r (und b (nicht e))
  | .bezahlteTreffer s b o => und s (und b (nicht o))
  | .nachahmung ae ab h => und ae (und ab (nicht h))
  | .schneeball b v w => und b (und v w)
  | .marktlage u t => und u t
  | .preisausschreiben a v => und a (nicht v)
  | .gratis g k u => und g (und k (nicht u))
  | .rechnungBeigelegt r e => und r e
  | .alsPrivater h e => und h e
  | .ticketbots w p r => und w (und p r)
  | .ungepruefteBewertungen b g => und b (nicht g)
  | .gefaelschteBewertungen a b f v => oder (oder a b) (und f v)
  | .schaedlichesUpdate n v => und n v
  | .unnoetigesUpdate n f => und n f
  | .begrenzteHaltbarkeit w m i => und w (und m i)
  | .falscheHaltbarkeit b u w => und b (und u (oder w .offen))
  | .reparierbar d r => und d (nicht r)
  | .betriebsstoffe v n => und v (nicht n)
  | .fremdeErsatzteile b v h => oder (und b v) (und h (nicht b))
  | .festgehalten e => e
  | .hausbesuch a m g => und a (und m (nicht g))
  | .hartnaeckig w u k g => und w (und u (und k (nicht g)))
  | .versicherung d a z => und (oder d a) z
  | .kinder alter d k => und (if alter < 14 then .ja else if alter < 18 then .offen else .nein) (und d k)
  | .unbestellt g b a => und g (und (nicht b) a)
  | .mitleid a f => und a f
  | .gewinn e p k => und e (oder p k)
  | .nochmalsFragen f g w s => und f (und g (und w s))
  | .bestpreis b v => und b v

/-- § 44 Abs 7, 8, 10, 13 und 16: Seit wann gilt die Ziffer? Bei Z 31 die heutige Fassung.
    * @key p44/abs10
    * @key p44/abs16/satz1-2 -/
def seit (z : Ziffer) : Datum :=
  if z.nr = 32 then ⟨2016, 12, 31⟩
  else if z = ⟨31, 1⟩ then ⟨2026, 7, 29⟩
  else if z = ⟨31, 0⟩ then ⟨2013, 7, 12⟩
  else if z.zusatz = 0 then ⟨2007, 12, 12⟩
  else if z = ⟨11, 1⟩ || (z.nr = 23 && z.zusatz ≤ 3) then novelle2022
  else novelle2026

/-- Greift der Punkt der schwarzen Liste an diesem Tag? `none`: Es gab ihn in dieser Fassung noch nicht. -/
def Fall.verboten (f : Fall) (tag : Datum) : Option Wertung := if Datum.lt tag (seit f.ziffer) then none else some f.erfuellt

/-! ## Alle Ziffern -/

/-- Zu jeder Ziffer ein Fall, der sie erfüllt, in der Reihenfolge des Anhangs. -/
def treffer : List Fall :=
  [.kodexUnterzeichnet .ja .ja, .guetezeichen .ja .nein, .nachhaltigkeitssiegel .ja .nein .nein, .kodexGebilligt .ja .ja,
   .genehmigt .ja .nein .ja, .umweltaussage .ja .ja .nein, .umweltaussageUeberGanzes .ja .ja .ja, .klimaneutral .ja .ja .ja,
   .lockangebot .ja .ja .nein, .koeder .ja .ja .nein .nein .ja, .nurKurzVerfuegbar .ja .ja .ja, .andereSprache .ja .ja .ja .nein,
   .verkaufErlaubt .ja .ja, .rechteAlsBesonderheit .ja .ja, .pflichtAlsBesonderheit .ja .ja .ja, .getarnteWerbung .ja .ja .nein,
   .bezahlteTreffer .ja .ja .nein, .angst .ja .ja .ja, .nachahmung .ja .ja .nein, .schneeball .ja .ja .ja, .geschaeftsaufgabe .ja .ja,
   .gluecksspiel .ja .ja, .heilung .ja .ja, .marktlage .ja .ja, .preisausschreiben .ja .nein, .gratis .ja .ja .nein,
   .rechnungBeigelegt .ja .ja, .alsPrivater .ja .ja, .kundendienst .ja .ja, .ticketbots .ja .ja .ja, .ungepruefteBewertungen .ja .nein,
   .gefaelschteBewertungen .nein .ja .nein .nein, .schaedlichesUpdate .ja .ja, .unnoetigesUpdate .ja .ja, .begrenzteHaltbarkeit .ja .ja .ja,
   .falscheHaltbarkeit .ja .ja .ja, .reparierbar .ja .nein, .betriebsstoffe .ja .nein, .fremdeErsatzteile .ja .ja .nein,
   .festgehalten .ja, .hausbesuch .ja .ja .nein, .hartnaeckig .ja .ja .ja .nein, .versicherung .ja .nein .ja, .kinder 9 .ja .ja,
   .unbestellt .ja .nein .ja, .mitleid .ja .ja, .gewinn .ja .nein .ja, .nochmalsFragen .ja .ja .ja .ja, .bestpreis .ja .ja]

/-- Weitere Fälle, die eine Ziffer auf einem anderen Weg erfüllen: Bestätigung erteilt, aber Bedingungen verletzt; keine Lieferung oder ein fehlerhaftes Vorführstück; selbst gefälschte oder falsch dargestellte Bewertungen; grundlose Warnung vor fremder Tinte; Versicherung, die nie antwortet; ein Gewinn, den es nicht gibt. -/
def weitereTreffer : List Fall :=
  [.genehmigt .ja .ja .nein, .koeder .ja .nein .ja .nein .ja, .koeder .ja .nein .nein .ja .ja, .gefaelschteBewertungen .ja .nein .nein .nein,
   .gefaelschteBewertungen .nein .nein .ja .ja, .fremdeErsatzteile .nein .nein .ja, .versicherung .nein .ja .ja, .gewinn .ja .ja .nein]

/-- Jede der 49 Ziffern des Anhangs kommt genau einmal vor, und jeder Beispielfall ist am 25. Dezember 2026 verboten. -/
theorem uwg_liste_vollstaendig :
    treffer.map Fall.ziffer = anhang ∧ treffer.all (fun f => f.verboten ⟨2026, 12, 25⟩ = some .ja) = true ∧ weitereTreffer.all (fun f => f.verboten ⟨2026, 12, 25⟩ = some .ja) = true := by
  decide

/-- Fälle, denen jeweils genau ein Merkmal fehlt. -/
def gegenbeispiele : List Fall :=
  [.kodexUnterzeichnet .nein .ja, .kodexUnterzeichnet .ja .nein, .guetezeichen .nein .nein, .guetezeichen .ja .ja,
   .nachhaltigkeitssiegel .nein .nein .nein, .nachhaltigkeitssiegel .ja .ja .nein, .nachhaltigkeitssiegel .ja .nein .ja,
   .kodexGebilligt .nein .ja, .kodexGebilligt .ja .nein, .genehmigt .nein .nein .ja, .genehmigt .ja .ja .ja,
   .umweltaussage .nein .ja .nein, .umweltaussage .ja .nein .nein, .umweltaussage .ja .ja .ja,
   .umweltaussageUeberGanzes .nein .ja .ja, .umweltaussageUeberGanzes .ja .nein .ja, .umweltaussageUeberGanzes .ja .ja .nein,
   .klimaneutral .nein .ja .ja, .klimaneutral .ja .nein .ja, .klimaneutral .ja .ja .nein,
   .lockangebot .nein .ja .nein, .lockangebot .ja .nein .nein, .lockangebot .ja .ja .ja,
   .koeder .nein .ja .nein .nein .ja, .koeder .ja .nein .nein .nein .ja, .koeder .ja .ja .ja .ja .nein,
   .nurKurzVerfuegbar .nein .ja .ja, .nurKurzVerfuegbar .ja .nein .ja, .nurKurzVerfuegbar .ja .ja .nein,
   .andereSprache .nein .ja .ja .nein, .andereSprache .ja .nein .ja .nein, .andereSprache .ja .ja .nein .nein, .andereSprache .ja .ja .ja .ja,
   .verkaufErlaubt .nein .ja, .verkaufErlaubt .ja .nein, .rechteAlsBesonderheit .nein .ja, .rechteAlsBesonderheit .ja .nein,
   .pflichtAlsBesonderheit .nein .ja .ja, .pflichtAlsBesonderheit .ja .nein .ja, .pflichtAlsBesonderheit .ja .ja .nein,
   .getarnteWerbung .nein .ja .nein, .getarnteWerbung .ja .nein .nein, .getarnteWerbung .ja .ja .ja,
   .bezahlteTreffer .nein .ja .nein, .bezahlteTreffer .ja .nein .nein, .bezahlteTreffer .ja .ja .ja,
   .angst .nein .ja .ja, .angst .ja .nein .ja, .angst .ja .ja .nein, .nachahmung .nein .ja .nein, .nachahmung .ja .nein .nein, .nachahmung .ja .ja .ja,
   .schneeball .nein .ja .ja, .schneeball .ja .nein .ja, .schneeball .ja .ja .nein, .geschaeftsaufgabe .nein .ja, .geschaeftsaufgabe .ja .nein,
   .gluecksspiel .nein .ja, .gluecksspiel .ja .nein, .heilung .nein .ja, .heilung .ja .nein, .marktlage .nein .ja, .marktlage .ja .nein,
   .preisausschreiben .nein .nein, .preisausschreiben .ja .ja, .gratis .nein .ja .nein, .gratis .ja .nein .nein, .gratis .ja .ja .ja,
   .rechnungBeigelegt .nein .ja, .rechnungBeigelegt .ja .nein, .alsPrivater .nein .ja, .alsPrivater .ja .nein,
   .kundendienst .nein .ja, .kundendienst .ja .nein, .ticketbots .nein .ja .ja, .ticketbots .ja .nein .ja, .ticketbots .ja .ja .nein,
   .ungepruefteBewertungen .nein .nein, .ungepruefteBewertungen .ja .ja, .gefaelschteBewertungen .nein .nein .nein .ja, .gefaelschteBewertungen .nein .nein .ja .nein,
   .schaedlichesUpdate .nein .ja, .schaedlichesUpdate .ja .nein, .unnoetigesUpdate .nein .ja, .unnoetigesUpdate .ja .nein,
   .begrenzteHaltbarkeit .nein .ja .ja, .begrenzteHaltbarkeit .ja .nein .ja, .begrenzteHaltbarkeit .ja .ja .nein,
   .falscheHaltbarkeit .nein .ja .ja, .falscheHaltbarkeit .ja .nein .ja, .reparierbar .nein .nein, .reparierbar .ja .ja,
   .betriebsstoffe .nein .nein, .betriebsstoffe .ja .ja, .fremdeErsatzteile .ja .nein .ja, .fremdeErsatzteile .nein .ja .nein,
   .festgehalten .nein, .hausbesuch .nein .ja .nein, .hausbesuch .ja .nein .nein, .hausbesuch .ja .ja .ja,
   .hartnaeckig .nein .ja .ja .nein, .hartnaeckig .ja .nein .ja .nein, .hartnaeckig .ja .ja .nein .nein, .hartnaeckig .ja .ja .ja .ja,
   .versicherung .nein .nein .ja, .versicherung .ja .ja .nein, .kinder 9 .nein .ja, .kinder 9 .ja .nein,
   .unbestellt .nein .nein .ja, .unbestellt .ja .ja .ja, .unbestellt .ja .nein .nein, .mitleid .nein .ja, .mitleid .ja .nein,
   .gewinn .nein .ja .ja, .gewinn .ja .nein .nein, .nochmalsFragen .nein .ja .ja .ja, .nochmalsFragen .ja .nein .ja .ja, .nochmalsFragen .ja .ja .nein .ja, .nochmalsFragen .ja .ja .ja .nein,
   .bestpreis .nein .ja, .bestpreis .ja .nein]

/-- Fehlt ein Merkmal, greift die Ziffer nicht. Die Werbung kann trotzdem nach den allgemeinen Regeln unlauter sein. -/
theorem uwg_liste_gegenbeispiele : gegenbeispiele.all (fun f => f.verboten ⟨2026, 12, 25⟩ = some .nein) = true := by
  decide

/-- „Hält zehn Jahre“ stimmt nicht: Weiß das der Unternehmer, greift Z 23g. Weiß er es nicht, ist es offen. Stimmt die Angabe, greift Z 23g nicht. -/
theorem uwg_haltbarkeit_wissen :
    (Fall.falscheHaltbarkeit .ja .ja .ja).erfuellt = .ja ∧ (Fall.falscheHaltbarkeit .ja .ja .nein).erfuellt = .offen ∧ (Fall.falscheHaltbarkeit .ja .ja .offen).erfuellt = .offen ∧ (Fall.falscheHaltbarkeit .ja .nein .nein).erfuellt = .nein := by
  decide

/-- Der erste Tag jeder Gruppe und der Tag davor. -/
theorem uwg_liste_ab_wann :
    let gilt := fun (t : Datum) => ((treffer.filter (fun f => (f.verboten t).isSome)).map Fall.ziffer).length
    gilt ⟨2007, 12, 11⟩ = 0 ∧ gilt ⟨2007, 12, 12⟩ = 30 ∧ gilt ⟨2013, 7, 11⟩ = 30 ∧ gilt ⟨2013, 7, 12⟩ = 31 ∧ gilt ⟨2016, 12, 30⟩ = 31 ∧ gilt ⟨2016, 12, 31⟩ = 32 ∧
    gilt ⟨2022, 7, 19⟩ = 32 ∧ gilt ⟨2022, 7, 20⟩ = 36 ∧ gilt ⟨2026, 7, 28⟩ = 36 ∧ gilt ⟨2026, 7, 29⟩ = 37 ∧ gilt ⟨2026, 9, 26⟩ = 37 ∧ gilt ⟨2026, 9, 27⟩ = 49 ∧
    (Fall.gewinn .ja .nein .ja).verboten ⟨2013, 7, 11⟩ = none ∧ (Fall.bestpreis .ja .ja).verboten ⟨2016, 12, 30⟩ = none ∧ (Fall.bezahlteTreffer .ja .ja .nein).verboten ⟨2022, 7, 20⟩ = some .ja ∧ (Fall.gefaelschteBewertungen .ja .nein .nein .nein).verboten ⟨2022, 7, 20⟩ = some .ja ∧ (Fall.schaedlichesUpdate .ja .ja).verboten ⟨2026, 9, 26⟩ = none ∧ (Fall.nochmalsFragen .ja .ja .ja .ja).verboten ⟨2026, 7, 29⟩ = some .ja := by
  decide

/-! ## Folge und einzelne Beispiele -/

/-- § 2 Abs 2 und § 1a Abs 3 und 4 mit den allgemeinen Regeln: Wie ist die Praktik an diesem Tag einzuordnen? `sonst` sind die Angaben für die Prüfung nach den allgemeinen Regeln. Steht nicht fest, ob die Ziffer greift, und kommt es darauf an, ist die Einordnung `offen`. -/
def Fall.folge (f : Fall) (tag : Datum) (sonst : Praktik) : Einordnung :=
  let mit := einordnung { sonst with anhangZiffer := some f.ziffer }
  let ohne := einordnung { sonst with anhangZiffer := none }
  match f.verboten tag with
  | some .ja => mit
  | some .offen => if mit = ohne then mit else .offen
  | _ => ohne

/-- Gefälschte Bewertungen sind jedenfalls irreführend, „Kauf mich!“ an Kinder ist jedenfalls aggressiv. Greift die Liste nicht, zählen die allgemeinen Regeln: Eine unrichtige Angabe, die zum Kauf bringt, ist irreführend. Ist strittig, ob die Ziffer greift, bleibt die Einordnung offen. -/
theorem uwg_liste_folge :
    let t : Datum := ⟨2026, 12, 25⟩
    let harmlos : Praktik := { sonstWesentlichesFehlt := .nein }
    (Fall.gefaelschteBewertungen .ja .nein .nein .nein).folge t harmlos = .schwarzeListeIrrefuehrend ∧ (Fall.kinder 9 .ja .ja).folge t harmlos = .schwarzeListeAggressiv ∧ (Fall.bestpreis .ja .ja).folge t harmlos = .schwarzeListeBuchungsplattform ∧
    (Fall.gratis .nein .ja .nein).folge t { harmlos with unrichtigeAngabe := true, veranlasstEntscheidung := true } = .irrefuehrend ∧ (Fall.gratis .nein .ja .nein).folge t harmlos = .keinTatbestandErfuellt ∧ (Fall.gratis .offen .ja .nein).folge t harmlos = .offen ∧
    (Fall.klimaneutral .ja .ja .ja).folge ⟨2026, 9, 26⟩ harmlos = .keinTatbestandErfuellt := by
  decide

/-- „Klimaneutrales Produkt“ durch gekaufte Zertifikate ist seit 27. September 2026 verboten. Ein Betrieb, der über sich selbst sagt, was er ausgleicht, fällt nicht darunter. „Umweltfreundlich“ ohne Nachweis ist verboten. Ein Siegel, das sich eine Firma selbst ausstellt, auch. -/
theorem uwg_klimaneutral_kompensation :
    let t : Datum := ⟨2026, 9, 27⟩
    (Fall.klimaneutral .ja .ja .ja).verboten t = some .ja ∧ (Fall.klimaneutral .ja .nein .ja).verboten t = some .nein ∧ (Fall.klimaneutral .ja .ja .ja).verboten ⟨2026, 9, 26⟩ = none ∧
    (Fall.umweltaussage (allgemeineUmweltaussage .ja true false .nein) .ja .nein).verboten t = some .ja ∧ (Fall.umweltaussage (allgemeineUmweltaussage .ja true false .ja) .ja .nein).verboten t = some .nein ∧
    (Fall.nachhaltigkeitssiegel .ja (zertifizierungssystem .ja .ja .ja .ja .ja .nein) .nein).verboten t = some .ja ∧ (Fall.nachhaltigkeitssiegel .ja (zertifizierungssystem .ja .ja .ja .ja .ja .ja) .nein).verboten t = some .nein := by
  decide

/-- Z 20 mit OGH 4 Ob 102/21k und 4 Ob 76/24s: Gilt eine Zugabe zu einem bezahlten Kauf als gratis beschrieben, obwohl sie es nicht ist? `versprochen`: Die Werbung nennt sie gratis. `bindungErkennbar`: Man sieht gleich, dass es sie nur zum bezahlten Kauf gibt. `kaufTeurer`: Dieser Kauf kostet wegen der Zugabe mehr oder ist schlechter, etwa weil derselbe Tarif ohne Handy billiger ist. -/
def zugabeAlsGratis (versprochen bindungErkennbar kaufTeurer : Wertung) : Wertung := und versprochen (nicht (und bindungErkennbar (nicht kaufTeurer)))

/-- „Handy um 0 Euro“, und im Kleingedruckten stehen 3 Euro Abgabe: verboten. Nur das Porto für die Zusendung: erlaubt. Sieht man gleich, dass es das Handy nur zu einem Tarif gibt, und kostet der ohne Handy gleich viel, greift Z 20 nicht. Ist der Tarif ohne Handy billiger, ist ‚gratis‘ verboten. Ist der Gesamteindruck strittig, bleibt es offen. -/
theorem uwg_gratis :
    let t : Datum := ⟨2026, 12, 25⟩
    (Fall.gratis .ja .ja .nein).verboten t = some .ja ∧ (Fall.gratis .ja .ja .ja).verboten t = some .nein ∧ (Fall.gratis .nein .ja .nein).verboten t = some .nein ∧ (Fall.gratis .offen .ja .nein).verboten t = some .offen ∧
    (Fall.gratis (zugabeAlsGratis .ja .ja .nein) .ja .nein).verboten t = some .nein ∧ (Fall.gratis (zugabeAlsGratis .ja .ja .ja) .ja .nein).verboten t = some .ja ∧ (Fall.gratis (zugabeAlsGratis .ja .nein .nein) .ja .nein).verboten t = some .ja ∧ (Fall.gratis (zugabeAlsGratis .nein .nein .ja) .ja .nein).verboten t = some .nein := by
  decide

/-- „Hol dir das Spiel!“ an Kinder unter 14 ist verboten. Von 14 bis 17 ist es offen, an Erwachsene greift Z 28 nicht. -/
theorem uwg_kinderwerbung :
    (Fall.kinder 13 .ja .ja).erfuellt = .ja ∧ (Fall.kinder 14 .ja .ja).erfuellt = .offen ∧ (Fall.kinder 17 .ja .ja).erfuellt = .offen ∧ (Fall.kinder 18 .ja .ja).erfuellt = .nein ∧ (Fall.kinder 14 .nein .ja).erfuellt = .nein := by
  decide

end AustrianLawLean.UWG.SchwarzeListe
