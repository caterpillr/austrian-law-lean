import AustrianLawLean.EO.Abbruch277b
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Pfaendung253
import AustrianLawLean.EO.Verkauf264
import AustrianLawLean.EO.Ausfolgung235
import AustrianLawLean.EO.Rang215
import AustrianLawLean.EO.Verteilung209
import AustrianLawLean.EO.Saeumnis55a

/-!
# Erlös: Versteigerer, Verwendung des Verkaufserlöses, Exekutionskosten, Verteilung, behördliche Pfandrechte, Ausfolgung, Freihandverkauf (§§ 282b bis 288 EO)

Was der Versteigerer mit dem Erlös tut (§ 282b), wie das Vollstreckungsorgan den Erlös dem einzigen Gläubiger übergibt (§ 283), wie die Exekutionskosten ersetzt werden (§ 284), wann der Erlös bei Gericht zu erlegen und in einer Tagsatzung zu verteilen ist (§ 285), in welcher Reihenfolge verteilt wird (§ 286), wie Pfandrechte der Abgaben- und Verwaltungsbehörden berücksichtigt werden (§ 286a), wie der Erlös ausgefolgt wird (§ 287) und was beim Verkauf aus freier Hand gilt (§ 288). Gerechnet wird über die vorhandenen Module: der Erlös über `Abbruch277b.erloes279`, der Ort und die versteigernde Person über `Versteigerungsort274.Ort274` und `Durchfuehrung276.versteigerer276`, die Fristen über `Saeumnis55a.fristEnde56` und `Saeumnis55a.fristVersaeumt56`, das Erlöschen des Pfandrechts und der gleiche Rang über `Pfaendung253.erloeschen256` und `Pfaendung253.rang256`, die Verteilung in Stufen über `Verteilung122.stufen124` und `Verteilung122.rest126` mit den Nebengebühren nach `Rang215.gesamt216`, die Anmeldung im Vergleich mit `Verteilung209.beruecksichtigung210`, die Ausfolgung über `Ausfolgung235.angabe236` und `Ausfolgung235.ausfolgung236`, der Kostenersatz über `Kosten74.ersatz74` und `Kosten74.erloschen74` und der Freihandverkauf über `Verkauf264.freihand268`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 282b (`NOR40096482`), § 283 (`NOR40237124`), § 284 (`NOR40237125`), § 285 (`NOR40237126`), § 286 (`NOR40233789`), § 286a (`NOR40237127`), § 287 (`NOR40234145`), § 288 (`NOR40237128`).

Zitierte Normen außerhalb der Fassung: EO § 45a (`NOR40233558`, nur als Hindernis in `Hindernis285`), § 56 (`NOR40237076`, über `Saeumnis55a.fristEnde56` und `Saeumnis55a.fristVersaeumt56`), § 74 (`NOR40234045`, in `Kosten74`), § 124 (`NOR40233687`), § 125 (`NOR40237160`) und § 126 (`NOR40234058`, in `Verteilung122`, über `Verteilung122.stufen124`, `Verteilung122.Rundung125` und `Verteilung122.rest126`), § 210 (`NOR40009578`, in `Verteilung209`), § 212 (`NOR40237097`), § 213 (`NOR40234090`), § 214 (`NOR40234091`), § 219 (`NOR40237100`), § 220 (`NOR40237101`), § 221 (`NOR40237102`), § 223 (`NOR40237104`), § 229 (`NOR40237106`), § 231 (`NOR40237107`), § 232 (`NOR40234106`), § 233 (`NOR40237108`) und § 234 (`NOR40234108`, nur im Umfang des Verweises `verweis286`), § 216 (`NOR40237098`, in `Rang215`), § 217 (`NOR40237099`, nur im Zitat des § 286 Abs 4), § 218 (`NOR40237163`, über `Verteilung122.stufen124`), § 236 (`NOR40234109`, in `Ausfolgung235`), § 256 (`NOR40237114`, in `Pfaendung253`), § 268 (`NOR40233769`, in `Verkauf264`), § 274 (`NOR40233773`, in `Versteigerungsort274`), § 276 (`NOR40233775`, in `Durchfuehrung276`), § 278 (`NOR40233780`) und § 279 (`NOR40237123`, in `Abbruch277b`), § 280 (`NOR40233782`, nur als Beispiel eines sonst angeordneten Freihandverkaufs); § 2 AbgEO und § 3 VVG nur im Zitat des § 286a Abs 1.

Frühere Fassungen (Geltung nach RIS, Fassung vom 30. 6. 2021): § 282b gilt unverändert seit 1. 3. 2008 (`NOR40096482`). § 283 (`NOR40066147`, ab 6. 7. 2005 bis 30. 6. 2021) nannte im Erlös zusätzlich ‚die gemäß §. 271 oder §. 271a verfallene Sicherheit‘; Abs 2 bis 4 lauteten wie heute in alter Schreibung. § 285 (`NOR40096483`, ab 1. 3. 2008 bis 30. 6. 2021) nannte in Abs 2 ebenso die verfallene Sicherheit; Abs 1 und 3 lauteten wie heute in alter Schreibung. § 286 (`NOR40041587`, ab 1. 1. 2004 bis 30. 6. 2021) nannte in Abs 2 Z 1 nur ‚die vom Verkaufserlös abhängige Vergütung des Gerichtsvollziehers‘, ohne die Entlohnung des Verwalters. § 284 (`NOR12038170`), § 287 (`NOR12038173`) und § 288 (`NOR12038174`) galten in einer Fassung ab 1. 7. 1996 bis 30. 6. 2021; diese Texte sind nicht gelesen. Frühere Fassungen des § 286a sind nicht geprüft.

Zitate:
* **§ 282b EO:**
  * § 282b Abs 1 Satz 1: „Der Versteigerer hat dem Vollstreckungsorgan den Ausgang der Versteigerung mitzuteilen.“
  * § 282b Abs 1 Satz 2: „Er hat binnen vier Wochen nach Versteigerung oder Verkauf dem Gericht den Erlös abzüglich seiner Kosten zu überweisen.“
  * § 282b Abs 1 Satz 3: „Für spätere Zahlungen sind die gesetzlichen Verzugszinsen zu zahlen.“
  * § 282b Abs 2: „Ist die Berechnung der dem Versteigerungshaus zustehenden Kosten strittig, so hat hierüber das Exekutionsgericht auf Antrag eines Beteiligten zu entscheiden.“
* **§ 283 EO:**
  * § 283 Abs 1: „Aus dem bei der Versteigerung erzielten Erlöse, einschließlich des vom säumigen Meistbietenden gemäß § 278 geleisteten Ersatzes, hat das Vollstreckungsorgan, wenn die Exekution nur zu Gunsten desjenigen Gläubigers geführt wird, dem nach Inhalt der Pfändungsakten das alleinige Pfandrecht an den verkauften Gegenständen zusteht, diesem Gläubiger den nach Abzug der Versteigerungs- und Schätzungskosten erübrigenden, zur Befriedigung der vollstreckbaren Forderung samt Nebengebühren erforderlichen Betrag zu übergeben.“
  * § 283 Abs 2: „Bei verzinslichen Forderungen sind die Zinsen, soweit sie nicht verjährt sind, bis zum Versteigerungstermin zu berechnen.“
  * § 283 Abs 3: „Die Ausfolgung dieser Beträge an den betreibenden Gläubiger gilt als Zahlung des Verpflichteten.“
  * § 283 Abs 4: „Ein etwa verbleibender Rest ist, sofern nicht ein nachfolgender Pfandgläubiger inzwischen darauf gegriffen hat, dem Verpflichteten auszufolgen.“
* **§ 284 EO:**
  * § 284 Abs 1 Satz 1: „Begehrt der betreibende Gläubiger den Ersatz von noch nicht gerichtlich festgestellten Exekutionskosten, so hat er gleichzeitig dem Vollstreckungsorgan das Verzeichnis dieser Kosten vorzulegen.“
  * § 284 Abs 1 Satz 2: „Die bezüglichen Kosten sind in diesem Fall auf Anzeige des Vollstreckungsorganes durch das Exekutionsgericht zu bestimmen.“
  * § 284 Abs 2 Satz 1: „Den nach Angabe des Gläubigers zur Deckung der angesprochenen Kosten erforderlichen Betrag hat das Vollstreckungsorgan zurückzubehalten und bei Gericht zu erlegen.“
  * § 284 Abs 2 Satz 2: „In gleicher Weise ist mit dem Betrage zu verfahren, der vom Vollstreckungsorgan zur Deckung der Versteigerungskosten, einschließlich der für die Abschätzung der versteigerten Gegenstände zu entrichtenden Sachverständigengebühren, zurückbehalten wird.“
  * § 284 Abs 3: „Werden die erlegten Summen durch die dem betreibenden Gläubiger gerichtlich zuerkannten Kosten oder durch die gerichtlich bestimmten Versteigerungs- und Schätzungskosten nicht erschöpft, so ist der Restbetrag zur ferneren Befriedigung des betreibenden Gläubigers oder nach voller Tilgung seiner Ansprüche im Sinne des § 283 Abs. 4 zu verwenden.“
  * § 284 Abs 4: „Das Begehren um Kostenersatz muss vom betreibenden Gläubiger bei sonstigem Ausschlusse vor Beendigung des Versteigerungstermines gestellt werden.“
* **§ 285 EO:**
  * § 285 Abs 1: „Steht dem betreibenden Gläubiger nach Inhalt der Pfändungsakten nicht das alleinige Pfandrecht zu oder hat die Versteigerung zu Gunsten mehrerer betreibender Gläubiger stattgefunden, so ist der Erlös vom Vollstreckungsorgan bei Gericht zu erlegen und vom Exekutionsgericht zu verteilen.“
  * § 285 Abs 2: „Wenn der Erlös bis zur Verteilung fruchtbringend angelegt wurde, sind die Zinsen zur Verteilungsmasse zu schlagen; desgleichen ist der vom säumigen Meistbietenden gemäß § 278 geleistete Ersatz in die Verteilungsmasse einzubeziehen.“
  * § 285 Abs 3 Satz 1: „Die Verteilungstagsatzung ist vom Exekutionsgericht von amtswegen anzuberaumen.“
  * § 285 Abs 3 Satz 2: „Zur Tagsatzung sind der Verpflichtete und alle aus den Pfändungsakten ersichtlichen, noch nicht vollständig befriedigten Gläubiger zu laden, deren Pfandrecht nicht bereits gemäß § 256 Abs. 2, erloschen ist.“
  * § 285 Abs 3 Satz 3: „Die Gläubiger sind zugleich aufzufordern, ihre Ansprüche an Kapital, Zinsen, Kosten und sonstigen Nebenforderungen vor oder bei der Tagsatzung anzumelden.“
  * § 285 Abs 3 Satz 4: „Sie haben dazu die zum Nachweis ihrer Ansprüche dienenden Urkunden, falls sich diese nicht schon bei Gericht befinden, spätestens bei der Tagsatzung in Urschrift oder Abschrift vorzulegen.“
  * § 285 Abs 3 Satz 5: „Andernfalls werden ihre Ansprüche bei der Verteilung nur insoweit berücksichtigt, als zu deren Gunsten bereits die Exekution durch Versteigerung bewilligt wurde.“
  * § 285 Abs 3 Satz 6: „Eine nachträgliche Einstellung des Verkaufsverfahrens und die Aufschiebung der Exekution wegen einer Zahlungsvereinbarung nach § 45a hindern eine Berücksichtigung ebenso wie der Umstand, dass die gepfändeten Gegenstände vorerst nicht vorgefunden wurden und auf Antrag eines anderen betreibenden Gläubigers die Versteigerung der später vorgefundenen Gegenstände erfolgte oder dass für Gegenstände bei der Versteigerung das geringste Gebot vorerst nicht erzielt wurde und später auf Antrag eines anderen betreibenden Gläubigers die Gegenstände versteigert wurden.“
  * § 285 Abs 3 Satz 7: „Darüber sind die Gläubiger in der Aufforderung zu belehren.“
* **§ 286 EO:**
  * § 286 Abs 1: „Das Exekutionsgericht hat bei der Verteilung des Erlöses unter sinngemäßer Anwendung der §§ 212 bis 214, 219 bis 221, 223 Abs. 3, 229, 231 bis 234 und 236 vorzugehen.“
  * § 286 Abs 2 Satz 1: „Aus der Verteilungsmasse sind zu berichtigen“
  * § 286 Abs 2 Z 1: „die Entlohung des Verwalters und die vom Verkaufserlös abhängige Vergütung des Gerichtsvollziehers, hierauf“
  * § 286 Abs 2 Z 2: „die Kosten der Schätzung, der Überstellung und der Versteigerung und sodann“
  * § 286 Abs 2 Z 3: „die rechtzeitig angemeldeten Pfandforderungen sowie die vollstreckbaren Forderungen, zu deren Hereinbringung die Versteigerung bewilligt wurde.“
  * § 286 Abs 2 Schlussteil: „Der Betrag der Forderungen ist nach der Anmeldung und deren Belegen sowie nach den gerichtlichen Exekutionsbewilligungen zu berechnen.“
  * § 286 Abs 3: „Unbeschadet des Vorranges, den Zölle, Verbrauchs- und andere öffentliche Abgaben und Vermögensstrafen genießen oder der für einzelne Forderungen durch den Bestand eines gesetzlichen oder vertragsmäßigen Pfandrechtes begründet wird, ist für die Bezahlung der oben bezeichneten Forderungen die nach der gerichtlichen Pfändung zu beurteilende Rangordnung entscheidend.“
  * § 286 Abs 4: „In Ansehung der Berichtigung von Zinsen, wiederkehrenden Zahlungen, Prozess- und Exekutionskosten sind die in den §§ 216, 217, 218 Abs. 1, und 219 aufgestellten Grundsätze anzuwenden.“
* **§ 286a EO:**
  * § 286a Abs 1: „Auf Pfandrechte, die im Vollstreckungsverfahren einer Abgabenbehörde, des Amts für Betrugsbekämpfung oder einer Verwaltungsbehörde erworben wurden (§ 2 AbgEO und § 3 VVG), hat das Gericht bei Verwendung des Verkaufserlöses in dem durch die Pfändung begründeten Rang Bedacht zu nehmen.“
  * § 286a Abs 2: „Die Gerichte haben die ihnen von der Verwaltungsbehörde mitgeteilten Verwaltungspfandrechte im Pfändungsregister mit dem Namen der Vollstreckungsbehörde, der Zahl und dem Tag der Verwaltungspfändung und der Höhe der Forderung anzumerken und der Vollstreckungsbehörde Entstehungstag und Geschäftszahl gerichtlicher Pfandrechte mitzuteilen.“
  * § 286a Abs 3 Satz 1: „Bei abgabenbehördlichen Pfandrechten hat das Gericht zu jeder Verteilungstagsatzung die zuständige Abgabenbehörde oder das Amt für Betrugsbekämpfung zu laden.“
  * § 286a Abs 3 Satz 2: „Steht dem betreibenden Gläubiger nach Inhalt der Pfändungsakten das alleinige Pfandrecht zu (§ 285 Abs. 1), so hat das Gericht vor Ausfolgung des Erlöses durch Anfrage bei der Abgabenbehörde oder dem Amt für Betrugsbekämpfung zu erheben, ob ein abgabenbehördliches Pfandrecht besteht.“
  * § 286a Abs 3 Satz 3: „Falls binnen 14 Tagen nach Zustellung eine Äußerung nicht einlangt, kann der Verkaufserlös ausgefolgt werden.“
  * § 286a Abs 3 Satz 4: „Abgabenbehördliche Pfandrechte sind bei der Verteilung des Verkaufserlöses nur auf Anmelden zu berücksichtigen.“
  * § 286a Abs 4 Satz 1: „Bei verwaltungsbehördlichen Pfandrechten hat das Gericht zu jeder Verteilungstagsatzung die Vollstreckungsbehörde, die dem Gericht das Bestehen eines Pfandrechtes nach Abs. 2 mitgeteilt hat, zu laden.“
  * § 286a Abs 4 Satz 2: „Verwaltungspfandrechte sind bei der Verteilung des Verkaufserlöses nur auf Anmelden zu berücksichtigen.“
  * § 286a Abs 5 Satz 1: „Ein im abgaben- oder verwaltungsbehördlichen Vollstreckungsverfahren erzielter Verkaufserlös ist bei Gericht zu erlegen, falls an dem verkauften Gegenstand ein gerichtliches Pfandrecht besteht, auch wenn ein gerichtliches Verwertungsverfahren nicht anhängig ist.“
  * § 286a Abs 5 Satz 2: „Die Verteilung des Verkaufserlöses obliegt in diesem Fall dem Gericht.“
  * § 286a Abs 5 Satz 3: „Die Gerichte haben Anfragen der Abgabenbehörden oder des Amts für Betrugsbekämpfung oder der Verwaltungsbehörde, ob gerichtliche Pfandrechte an den verkauften Gegenständen haften, längstens binnen 14 Tagen zu beantworten.“
  * § 286a Abs 5 Satz 4: „Nach fruchtlosem Ablauf dieser Frist kann die Abgabenbehörde oder das Amt für Betrugsbekämpfung oder die Verwaltungsbehörde den Verkaufserlös verwenden.“
* **§ 287 EO:**
  * § 287 Satz 1: „Im Verteilungsbeschluss sind die für den Erlös bezugsberechtigten Personen und die diesen auszufolgenden Beträge anzugeben.“
  * § 287 Satz 2: „Diese Beträge sind nach Eintritt der Rechtskraft den bezugsberechtigten Personen auszufolgen.“
  * § 287 Satz 3: „Diese Verfügungen können auch gesondert getroffen werden, insbesondere, wenn hinsichtlich einzelner Posten die Erledigung im Rechtsweg abgewartet werden muss.“
* **§ 288 EO:**
  * § 288 Satz 1: „Die Bestimmungen der §§ 283 bis 287 haben für die Verwendung des Erlöses sinngemäß zu gelten, der bei einem Verkaufe aus freier Hand erzielt wurde.“
  * § 288 Satz 2: „Das Begehren um Kostenersatz muss in diesem Fall vom betreibenden Gläubiger bei sonstigem Ausschlusse innerhalb der im § 74 Abs. 2, festgesetzten Frist gestellt werden.“
  * § 288 Satz 3: „Vor Ablauf dieser Frist darf dem Verpflichteten von dem erzielten Erlöse nichts ausgefolgt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 282b (0 Treffer), § 283 (6 Treffer), § 284 (1 Treffer), § 285 (4 Treffer), § 286 (10 Treffer; die Abfrage liefert höchstens zehn, ob es mehr gibt, ist nicht geprüft), § 286a (0 Treffer), § 287 (0 Treffer), § 288 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Gericht zweiter Instanz unter den Treffern: LG Feldkirch (RFE0000046). Rechtssätze im Wortlaut:
* § 283, LG Feldkirch **RFE0000046** (`ECLI:AT:LG00929:1997:RFE0000046`, 3R396/97a; 1997-12-09): »Wird der Verkaufserlös dem einzigen betreibenden Gläubiger ausgefolgt, hat der Bestandgeber, der sein Bestandgeberpfandrecht im Exekutionsverfahren nicht geltend gemacht hat, einen Verwendungsanspruch gegenüber dem betreibenden Gläubiger. Das gesetzliche Pfandrecht am Verkaufserlös ist trotz § 269 EO nicht untergegangen.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; Bereicherungsanspruch des Bestandgebers gegen den Gläubiger nach der Übergabe; nicht modelliert (die Übergabe nach `uebergabe283` bleibt davon unberührt).
* § 283, OGH **RS0003745** (`ECLI:AT:OGH0002:1982:RS0003745`, 4Ob515/81; 1982-04-20): »Zu den aus dem Erlös vorweg zu berichtigenden "Versteigerungs- und Schätzungskosten" gehören nicht nur die Verwahrungskosten für das Fahrzeug, sondern auch die durch das vorangegangene Bergen und Abschleppen der Fahrzeuge entstandenen Auslagen, wenn diese vorangegangenen, im Interesse der Behörde vorgenommenen Bergungsmaßnahmen erst die Beschlagnahme und Verwertung ermöglichten und die Behörde diese Bergungsmaßnahmen nachträglich genehmigt hat.« Einordnung: Quelle: welche Auslagen zu den Versteigerungs- und Schätzungskosten gehören, ist Eingabe (Kosten in `uebergabe283`).
* § 283, OGH **RS0001068** (`ECLI:AT:OGH0002:1977:RS0001068`, 3Ob25/77; 1977-03-08): »In der Exekutionsordnung fehlt es an einer Bestimmung, wem der Erlös der mangels eines richterlichen Pfandrechtes zu Unrecht versteigerten Gegenstände auszufolgen ist. Es sind die Bestimmungen der EO über die Ausfolgung der Hyperocha sinngemäß anzuwenden.« Einordnung: Erlös zu Unrecht versteigerter Gegenstände; nicht modelliert.
* § 283, OGH **RS0002090** (`ECLI:AT:OGH0002:1962:RS0002090`, 3Ob6/62; 1962-01-17): »Die Gültigkeit einer Versteigerung hängt nicht davon ab, ob das Meistbot dem Vollstrecker bar bezahlt und von diesem bei Gericht erlegt oder das Meistbot einem einzigen betreibenden Gläubiger zur Verrechnung überlassen wird. War der Vorgang des Vollstreckers, auf den Barerlag des Meistbotes zu verzichten, unrichtig, weil ein zweiter Gläubiger mit besserem Rang vorhanden ist und weil der Bestimmung des P 130 Abs 1 Z 3 und des P 131 DV offenbar nicht entsprochen worden ist, so ist diesem Umstand im Sinne der Entscheidung ZBl 1927 Nr 64, der §§ 16, 68 EO durch teilweise Stattgebung der Beschwerde nach § 68 EO in dem Sinne Rechnung zu tragen, daß der vom Vollstrecker eingehaltene Vorgang zu beheben und daß dem Ersteher der Erlag der S 6.000,-- aufzutragen ist (sinngemäße Anwendung des § 118 EO).« Einordnung: Gültigkeit der Versteigerung bei Überlassung des Meistbots an den Gläubiger, Beschwerde nach § 68; nicht modelliert.
* § 283, OGH **RS0003822** (`ECLI:AT:OGH0002:1951:RS0003822`, 2Ob179/51; 1951-03-21): »Die Verfallserklärung einer Sicherheit nach § 280 Abs 1 EO hat die gleichen Wirkungen wie ein vollzogener Verkauf. Es kann daher an die Verteilung der Sicherheit geschritten werden, auch wenn noch nicht alle Gegenstände, auf die sich der Antrag auf freihändigen Verkauf bezogen hat, verkauft sind.« Einordnung: Rechtssatz zu früherer Fassung (verfallene Sicherheit nach § 280 Abs 1 in der Fassung von 1951; die Sicherheit ist seit 1. 7. 2021 nicht mehr Teil des Erlöses, siehe Frühere Fassungen); nicht modelliert.
* § 283, OGH **RS0003749** (`ECLI:AT:OGH0002:1938:RS0003749`, 3Ob273/38; 1938-04-05): »Wurden die Sachen, an denen der Verwahrer für seine Einlagerungskosten ein Zurückbehaltungsrecht hatte, zur Hereinbringung einer vollstreckbaren Forderung des Verwahrers im Verwahrungsraum versteigert, so ist der nach Tilgung der vollstreckbaren Forderung verbleibende Rest nicht dem Verpflichteten auszufolgen, sondern wegen der Verwahrungskosten eine Verteilungsverhandlung anzuordnen. Der Verwahrer hat dadurch, daß er die Versteigerung der zurückbehaltenen Sachen in seinen Räumen durchgesetzt hat, sein Zurückbehaltungsrecht nicht verwirkt, sonder hat Anspruch auf Befriedigung seiner Forderung an Einlagerungskosten im Range des erworbenen Zurückhaltungsrechtes vor später erworbenen Pfandrechten.« Einordnung: Ergänzt § 283 Abs 4 (siehe Spannungen): `restNach283`. Rechtssatz von 1938; Abs 4 lautete in der bis 30. 6. 2021 geltenden Fassung (`NOR40066147`) wie heute, die Fassung von 1938 ist im RIS nicht abrufbar.
* § 284, OGH **RS0005120** (`ECLI:AT:OGH0002:1973:RS0005120`, 3Ob110/73; 3Ob109/73; 1973-06-20): »Eine gem § 384 Abs 2 EO getroffene bücherliche Anordnung kann nur erfolgen, wenn Gegenstand der Grundbuchseintragung ein ganz genau bestimmtes bücherliches Recht ist.« Einordnung: Betrifft § 384 Abs 2 (bücherliche Anordnung); nicht einschlägig, nicht modelliert.
* § 285, OGH **RS0003760** (`ECLI:AT:OGH0002:1965:RS0003760`, 3Ob132/63; 1965-09-02): »Die Anmeldung von Ansprüchen zur Verteilungstagsatzung ist nach dem eindeutigen Inhalte der Bestimmung des § 285 Abs 3 EO bei der Verteilung des Erlöses nur dann zu berücksichtigen, wenn sie der Anberaumung der Verteilungstagsatzung nachfolgt, weil nur dadurch die vom Gesetz vorgesehene Aufforderung zur Anmeldung befolgt werden kann (hier: Geltendmachung des Pfandrechtes nach § 1101 ABGB).« Einordnung: Schränkt § 285 Abs 3 Satz 3 ein (siehe Spannungen): `betragNach285`. Satz 3 lautete in der bis 30. 6. 2021 geltenden Fassung (`NOR40096483`) wie heute.
* § 285, OGH **RS0003758** (`ECLI:AT:OGH0002:1960:RS0003758`, 3Ob402/60; 1960-11-09): »Wird eine durch Pfändung im Wege einer Sicherstellungsexekution gesicherte Forderung, die vor der Meistbotsverteilungstagsatzung vollstreckbar geworden ist und für die keine Versteigerung bewilligt wurde, zur Verteilungstagsatzung nicht angemeldet, findet auf sie keine Zuweisung statt.« Einordnung: Quelle: ohne Anmeldung und ohne bewilligte Versteigerung keine Zuweisung (`betragNach285` gibt null, `betrag285_beispiele`).
* § 285, OGH **RS0001836** (`ECLI:AT:OGH0002:1934:RS0001836`, 1Ob875/34; 3Ob463/57; 1957-10-16): »Der betreibende Gläubiger, der zur Hereinbringung seiner Forderung den Verkauf der Fahrnisse des Verpflichteten beantragt hat, braucht seinen Anspruch zur Meistbotsverteilung dann nicht anzumelden, wenn die Exekution infolge Einbringens einer Exszindierungsklage gemäß § 42 Z 5 EO aufgeschoben wurde.« Einordnung: Quelle: eine andere Aufschiebung als nach § 45a (hier wegen einer Exszindierungsklage) hindert die Berücksichtigung der bewilligten Forderung nicht (`Hindernis285`, `betrag285_beispiele`). Rechtssatz zu früherer Fassung (1934 und 1957, vor Satz 6 in der Fassung ab 1. 3. 2008); der geltende Satz 6 nennt nur die Aufschiebung nach § 45a, das Ergebnis folgt dem Wortlaut.
* § 285, OGH **RS0003755** (`ECLI:AT:OGH0002:1951:RS0003755`, 1Ob493/51; 1Ob473/52; 1953-06-11): »Die bei der Verteilung des Verkaufserlöses zum Nachweis der angemeldeten Forderung nach § 285 Abs 3 EO vorzulegenden Urkunden müssen nicht Exekutionstitel sein. Für den Nachweis einer Abgabenforderung und eines finanzbehördlichen Pfandrechtes an den verkauften Sachen genügt die Vorlage der Pfändungsprotokolle durch das Finanzamt.« Einordnung: Quelle: welche Urkunden den Anspruch nachweisen, ist Eingabe (Tatsache in `betragNach285`).
* § 286, OGH **RS0003223** (`ECLI:AT:OGH0002:1933:RS0003223`, 2Ob186/33; 3Ob123/85; 3Ob58/06k; 3Ob322/05g; 3Ob143/13w; 2013-10-08): »Die Verrechnung der gemäß § 261 Abs 1 EO bewirkten Zahlung hat nach den Vorschriften der §§ 286, 216 EO und nicht nach §§ 1415, 1416 ABGB zu geschehen.« Einordnung: Quelle für die Verrechnung samt Nebengebühren nach § 216 (`verteilung286` über `Rang215.gesamt216`); § 261 nicht modelliert.
* § 286, OGH **RS0003766** (`ECLI:AT:OGH0002:1963:RS0003766`, 3Ob67/63; 3Ob141/63; 3Ob174/65; 5Ob626/80; 3Ob676/80; Bkd64/87; 3Ob23/94; 1Ob338/97f; 8Ob291/98x; 3Ob199/99g; 1999-08-25): »Das gesetzliche Pfandrecht des Rechtanwaltes gemäß § 19 a RAO zur Sicherung seiner Kostenforderung gegen seinen Mandanten entsteht stets zugleich mit dem Entstehen der Kostenersatzforderung des Mandanten gegen den Prozeßgegner, die Kostenersatzforderung wird nur mit der Belastung durch das gesetzliche Pfandrecht existent, sodaß dem durch das Pfandrecht gesicherten Rechtsanwalt niemand zuvorkommen kann.« Einordnung: Rang des gesetzlichen Pfandrechts nach § 19a RAO; ein solcher Vorrang ist Eingabe (`Rang286`), nicht modelliert.
* § 286, OGH **RS0001204** (`ECLI:AT:OGH0002:1990:RS0001204`, 3Ob76/90; 1990-11-07): »Wird der Verkaufserlös einer bereits versteigerten Sache gegenüber allen Anspruchsberechtigten exszindiert, so besteht gegenüber dem Exekutionsgericht nur ein Anspruch auf Ausfolgung des nach Abzug der Verkaufskosten verbleibenden Erlöses, somit des Nettoerlöses. Der Streitwert kann daher nicht höher als dieser Nettoerlös sein.« Einordnung: Nettoerlös bei Exszindierung des Erlöses, Streitwert; nicht modelliert (der Nettoerlös entspricht dem Abzug der Kosten in `uebergabe283`).
* § 286, OGH **RS0003047** (`ECLI:AT:OGH0002:1972:RS0003047`, 3Ob42/72; 3Ob231/75; 1975-12-16): »Das Verhandlungsprotokoll muß die Grundzüge der Verteilung wiedergeben. Es sind also vom Gericht nicht bloß Anmeldungen und gegebenfalls Widersprüche gegen angemeldete Ansprüche zu protokollieren, sondern alle Ansprüche, ob sie von Amts wegen oder auf Anmelden zu berücksichtigen sind, zu behandeln.« Einordnung: Inhalt des Verhandlungsprotokolls; nicht modelliert.
* § 286, OGH **RS0003763** (`ECLI:AT:OGH0002:1967:RS0003763`, 3Ob129/67; 1967-12-06): »Die Bestimmungen des § 218 Abs 1 EO sind auch bei der Verteilung des Verkaufserlöses von Fahrnissen anzuwenden.« Einordnung: Quelle für die Verteilung nach dem Verhältnis nach § 218 Abs 1 (`verteilung286` über `Verteilung122.stufen124`); § 286 Abs 4 nennt § 218 Abs 1 heute ausdrücklich.
* § 286, OGH **RS0003154** (`ECLI:AT:OGH0002:1961:RS0003154`, 3Ob86/61; 1961-05-17): »Ein Fehler bei der für das materielle Pfandrecht entscheidenden Identifizierung der Pfandobjekte hinsichtlich der finanzämtlichen Pfandrechte und der gerichtlichen Pfandrechte (§ 567 Geo) ist nach dem Wortlaut des § 213 EO kein Gegenstand eines Widerspruches. Daher kommen diesbezüglich die Rekursbeschränkungen des § 234 EO hier nicht zur Anwendung.« Einordnung: Widerspruch und Rekurs (§§ 213, 234); nicht modelliert.
* § 286, OGH **RS0003758** (`ECLI:AT:OGH0002:1960:RS0003758`, 3Ob402/60; 1960-11-09): »Wird eine durch Pfändung im Wege einer Sicherstellungsexekution gesicherte Forderung, die vor der Meistbotsverteilungstagsatzung vollstreckbar geworden ist und für die keine Versteigerung bewilligt wurde, zur Verteilungstagsatzung nicht angemeldet, findet auf sie keine Zuweisung statt.« Einordnung: Wie zu § 285.
* § 286, OGH **RS0003349** (`ECLI:AT:OGH0002:1952:RS0003349`, 3Ob122/52; 1952-03-07): »Bei der Erlösverteilung im Mobiliarexekutionsverfahren ist eine angemeldete Bestandzinsforderung schon dann zu berücksichtigen, wenn die formellen Voraussetzungen des gesetzlichen Pfandrechtes offenkundig sind. Im Falle eines Widerspruches hat das Exekutionsgericht die Bestandzinsforderung im Verteilungsbeschluß vorläufig so zu behandeln, als ob sie unbeschritten wäre, und den Widersprechenden auf den Rechtsweg zu verweisen. Die Verteilung darf nicht von der Erledigung des Rechtsstreites abhängig gemacht werden.« Einordnung: Berücksichtigung einer Bestandzinsforderung und Behandlung eines Widerspruchs; nicht modelliert (Widerspruch in `Verteilung209`).
* § 286, OGH **RS0003749** (`ECLI:AT:OGH0002:1938:RS0003749`, 3Ob273/38; 1938-04-05): »Wurden die Sachen, an denen der Verwahrer für seine Einlagerungskosten ein Zurückbehaltungsrecht hatte, zur Hereinbringung einer vollstreckbaren Forderung des Verwahrers im Verwahrungsraum versteigert, so ist der nach Tilgung der vollstreckbaren Forderung verbleibende Rest nicht dem Verpflichteten auszufolgen, sondern wegen der Verwahrungskosten eine Verteilungsverhandlung anzuordnen. Der Verwahrer hat dadurch, daß er die Versteigerung der zurückbehaltenen Sachen in seinen Räumen durchgesetzt hat, sein Zurückbehaltungsrecht nicht verwirkt, sonder hat Anspruch auf Befriedigung seiner Forderung an Einlagerungskosten im Range des erworbenen Zurückhaltungsrechtes vor später erworbenen Pfandrechten.« Einordnung: Wie zu § 283; der Rang des Zurückbehaltungsrechts ist Eingabe (`Rang286`).
* § 286, OGH **RS0003257** (`ECLI:AT:OGH0002:1935:RS0003257`, 1Ob539/35; 1935-07-17): »Die Gebühren, die im Verfahren wegen Zwangsversteigerung von Liegenschaften für einen das Armenrecht geniessenden betreibenden Gläubiger aus dem Amtsverlage des Exekutionsgerichtes vorgeschossen wurden, können nicht aus dem Meistbot als Vorzugspost zugewiesen werden. Die Vorschrift des § 286 Abs 2 EO gilt nicht für die Verteilung des Meistbotes von Liegenschaften.« Einordnung: § 286 Abs 2 gilt nicht für die Verteilung des Meistbots von Liegenschaften; Quelle für den Anwendungsbereich (nur Fahrnisse, `verteilung286`).
* § 288, OGH **RS0003785** (`ECLI:AT:OGH0002:1985:RS0003785`, 10Os134/85; 1985-12-17): »Gepfändete Forderungen sind im Vermögensverzeichnis nach § 47 EO unter Bekanntgabe des betreffenden Pfandrechtes zu deklarieren, um sie dem betreibenden Gläubiger als (im Fall des Erlöschens der Pfandbelastung aktuelle) potentielle Befriedigungsobjekte zur Kenntnis zu bringen.« Einordnung: Vermögensverzeichnis nach § 47 (Strafsache); nicht einschlägig, nicht modelliert.

## Spannungen

### Zurückbehaltungsrecht des Verwahrers am Rest
**Art:** Ergänzung

**Wortlaut:** § 283 Abs 4 EO (`NOR40237124`): „Ein etwa verbleibender Rest ist, sofern nicht ein nachfolgender Pfandgläubiger inzwischen darauf gegriffen hat, dem Verpflichteten auszufolgen.“

**Rechtsprechung:** OGH RS0003749, 3Ob273/38, 1938-04-05: »Wurden die Sachen, an denen der Verwahrer für seine Einlagerungskosten ein Zurückbehaltungsrecht hatte, zur Hereinbringung einer vollstreckbaren Forderung des Verwahrers im Verwahrungsraum versteigert, so ist der nach Tilgung der vollstreckbaren Forderung verbleibende Rest nicht dem Verpflichteten auszufolgen, sondern wegen der Verwahrungskosten eine Verteilungsverhandlung anzuordnen.«

**Modell:** `restNach283` gibt nach dem Wortlaut die Ausfolgung an den Verpflichteten, nach der Rechtsprechung bei einem Zurückbehaltungsrecht des Verwahrers keine; `rest283` gibt dann offen (`rest283_beispiele`). Der Rechtssatz ist von 1938; Abs 4 lautete in der bis 30. 6. 2021 geltenden Fassung (`NOR40066147`) wie heute.

### Anmeldung vor der Anberaumung
**Art:** Einschränkung

**Wortlaut:** § 285 Abs 3 Satz 3 EO (`NOR40237126`): „Die Gläubiger sind zugleich aufzufordern, ihre Ansprüche an Kapital, Zinsen, Kosten und sonstigen Nebenforderungen vor oder bei der Tagsatzung anzumelden.“

**Rechtsprechung:** OGH RS0003760, 3Ob132/63, 1965-09-02: »Die Anmeldung von Ansprüchen zur Verteilungstagsatzung ist nach dem eindeutigen Inhalte der Bestimmung des § 285 Abs 3 EO bei der Verteilung des Erlöses nur dann zu berücksichtigen, wenn sie der Anberaumung der Verteilungstagsatzung nachfolgt, weil nur dadurch die vom Gesetz vorgesehene Aufforderung zur Anmeldung befolgt werden kann (hier: Geltendmachung des Pfandrechtes nach § 1101 ABGB).«

**Modell:** `betragNach285` berücksichtigt eine Anmeldung nach dem Wortlaut, wenn sie spätestens bei der Tagsatzung erfolgt, nach der Rechtsprechung nur, wenn sie zudem nicht vor der Anberaumung liegt; sonst zählt nur der Betrag der bewilligten Versteigerung. `betrag285` gibt den Rahmen beider Sichten (`betrag285_beispiele`).

### Ausfolgung vor der Rechtskraft
**Art:** Analogie

**Wortlaut:** § 287 Satz 2 EO (`NOR40234145`): „Diese Beträge sind nach Eintritt der Rechtskraft den bezugsberechtigten Personen auszufolgen.“

**Rechtsprechung:** OGH RS0003433, 3Ob127/90, zuletzt 8Ob104/18d, 2018-11-26: »Auch wenn das Erstgericht unter Verletzung der Vorschrift des § 236 Abs 1 EO das Meistbot schon vor Eintritt der Rechtskraft des Verteilungsbeschlusses aufgefolgt hat, kann dieser von der Rechtsmittelinstanz noch abgeändert werden.«

**Modell:** Der Rechtssatz betrifft § 236 Abs 1 Satz 2, der gleich lautet und auf den § 286 Abs 1 verweist; `ausfolgung287` rechnet über `Ausfolgung235.ausfolgung236`: vor der Rechtskraft nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen, zusammen offen (`ausfolgung287_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Der Versteigerer‘ (§ 282b Abs 1) und ‚dem Versteigerungshaus‘ (Abs 2):** Ob jeder Absatz nur die genannte Person oder beide trifft: Lesart `Lesart282b` (`pflicht282b_beispiele`).
* **‚innerhalb der im § 74 Abs. 2 festgesetzten Frist‘ (§ 288 Satz 2 und 3):** Ob die Frist beim Freihandverkauf ab dem Verkauf oder wie in § 74 Abs 2 ab der Beendigung läuft: Lesart `Lesart288` (`sperre288_feiertag`); die Sperre des Satzes 3 gilt in jeder Lesart (`sperre288_bis_ende`).
* **‚bis zum Versteigerungstermin‘ (§ 283 Abs 2):** Zinsen, die am Tag des Termins anfallen, zählen mit (Annahme in `zinsen283`).
* **‚längstens binnen 14 Tagen‘ (§ 286a Abs 5 Satz 3):** Der Beginn ist nicht genannt; er ist Eingabe von `verwendung286a` (naheliegend das Einlangen der Anfrage bei Gericht). Die Frist trifft das Gericht; ob ihr Ende an einem freien Tag rückt, bleibt offen. Die Äußerung nach Abs 3 Satz 3 ist dagegen eine Handlung gegenüber dem Gericht (Verfahrensfrist, `Fristart78`).
* **‚hindern eine Berücksichtigung‘ (§ 285 Abs 3 Satz 6):** Bezogen auf die Berücksichtigung nach Satz 5 (auf Grund einer bewilligten Versteigerung), nicht auf rechtzeitig angemeldete Ansprüche (`betragNach285`, `betrag285_hindernis`).
* **‚den Erlös abzüglich seiner Kosten‘ (§ 282b Abs 1 Satz 2):** Übersteigen die Kosten den Erlös, ist nichts zu überweisen (`betrag282b_grenzen`); ob der Versteigerer den Rest verlangen kann, sagt § 282b nicht.

## Befunde

Das Modul `Erloes282b` bildet §§ 282b bis 288 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 282b (`pflicht282b_nur_privat`, `verzugszinsen282b_feiertag`):** Für alle Lesarten, Vollzieher und Orte trifft § 282b weder das Vollstreckungsorgan noch den Leiter der Auktionshalle. Endet die Frist von vier Wochen rechnerisch am Feiertag 8. 12. 2026, fallen bis zum 9. 12. keine Verzugszinsen an (materielle Frist, `Fristart78`); bei einem Ende am Karfreitag ist es bis zum nächsten Werktag offen (`verzugszinsen282b_werktag_karfreitag`).
* **§ 283 Abs 1 und § 285 Abs 1 (`weg285_genau`):** Für alle Lagen besteht genau eine der Pflichten, zu übergeben oder zu erlegen und zu verteilen; die Übergabe gilt genau beim alleinigen Pfandrecht ohne mehrere betreibende Gläubiger.
* **§ 283 Abs 1, 3 und 4 (`uebergabe283_summe`):** Für alle Beträge ergeben Übergabe, Rest und die abgezogenen Kosten den Erlös; dem Gläubiger wird nie mehr als die Forderung übergeben, die Tilgung nach Abs 3 ist stets möglich, und einen Rest gibt es nur bei voller Deckung.
* **§ 283 Abs 2 (`zinsen283_rahmen`):** Die untere Grenze der Zinsen liegt für alle Raten nie über der oberen.
* **§ 284 (`erlag284_grenzen`, `ersatz284_spaet`):** Erlegtes und Verbleibendes ergeben den Erlös; vom Rest der erlegten Summe geht an den Gläubiger nie mehr als seine offene Forderung. Ein nach Beendigung des Versteigerungstermins begehrter Ersatz ist für alle Posten ausgeschlossen.
* **§ 285 Abs 3 mit § 210 (`betrag285_wie_210`, `betrag285_hindernis`):** Eine nach der Anberaumung und spätestens bei der Tagsatzung angemeldete Forderung mit Urkunden wird in beiden Sichten wie angemeldet berücksichtigt, ebenso nach `Verteilung209.beruecksichtigung210`. Ohne Anmeldung hindert jeder der vier Fälle des Satzes 6 die Berücksichtigung der bewilligten Forderung ganz.
* **§ 285 Abs 3 (`ladung285_uebergabe`):** Auf dem Weg der Übergabe sagt § 285 für keine Person etwas über eine Ladung.
* **§ 286 Abs 2 bis 4 (`verteilung286_hoechstens`):** Für alle Massen, Rundungen und Ansprüche übersteigen die Zuweisungen samt Rest nie die Masse, reicht die Masse, ergeben sie sie genau; keine Zuweisung liegt über ihrem Anspruch.
* **§ 286 Abs 3 mit § 256 Abs 3 (`vorgehen286_gleichzeitig`):** Gleichzeitige Pfändungen gehen einander nicht vor, von zwei verschiedenen genau die frühere.
* **§ 288 Satz 3 (`sperre288_bis_ende`):** Für alle Lesarten und Tage bis zum 28. Tag nach dem Beginn darf dem Verpflichteten nichts ausgefolgt werden.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚nur auf Anmelden‘ (§ 286a Abs 3 Satz 4, Abs 4 Satz 2) = notwendige Bedingung; ‚bei sonstigem Ausschlusse‘ und ‚nichts‘ (§ 288 Satz 3) = `ausgeschlossen`, als Sperre ‚darf nicht‘; Schweigen des Textes, ‚sofern nicht‘ und Fälle außerhalb des Tatbestands = ‚nicht geregelt‘. Bei `vorgehen286` heißt `ausgeschlossen` nur ‚geht nicht vor‘.
* Beträge in Cent. Pfandrecht, betreibende Gläubiger, Kosten, Anmeldung, Urkunden, Hindernisse, Mitteilungen und Anfragen sind Tatsachen; die Verjährung der Zinsen ist eine Wertung.
* Unmögliche Eingaben ergeben `none`: eine Zahlung vor der Versteigerung (`verzugszinsen282b`), mehr ausgefolgt als geschuldet (`tilgung283`), eine Tagsatzung vor ihrer Anberaumung (`betragNach285`, `betrag285`), eine Äußerung oder Antwort vor der Zustellung oder Anfrage (`ausfolgung286a`, `verwendung286a`); `ladungGlaeubiger285` und `ersatz288` geben `none` wie `Pfaendung253.erloeschen256` und `Kosten74.erloschen74`. Mögliche Nullfälle (Kosten über dem Erlös in `betrag282b`, `uebergabe283` und `rest284`) sind im Docstring genannt.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Erloes282b`. Erster Lauf: 213 Mutanten, 182 gültig, 174 getötet, 8 überlebt, 31 ungültig (Fehler in einer Definition). Echt waren die zwei Überlebenden in `verwendung286a` (14 Tage durch 13 oder 15 ersetzt); seither prüft `ausfolgung286a_feiertag` auch die Verwendung nach Abs 5 am 8., 9. und 10. 12. 2026, nach einer rechtzeitigen Antwort und bei einer Antwort vor der Anfrage. Zweiter voller Lauf: 213 Mutanten, 186 gültig, 180 getötet, 6 überlebt, 27 ungültig. Nach dem Review (Verlängerung nach § 282a Abs 2 in `ladungGlaeubiger285`) Nachlauf `--def ladungGlaeubiger285`: 6 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 2 ungültig. Die sechs Überlebenden sind gleichwertig:

* `betrag282b`, `uebergabe283` und `rest284` mit `<` statt `≤` beim Abzug: bei Gleichheit gibt auch der Zweig der Subtraktion null.
* `rest284` mit ‚zuerkannt minus bestimmt‘ in der Bedingung: liegt die erlegte Summe nicht über der Summe beider Kosten, gibt auch der andere Zweig null; liegt sie darüber, liegt sie auch über dem Unterschied.
* `rest283` mit verneintem Zurückbehaltungsrecht in der Sicht des Wortlauts (diese Sicht liest es nicht) und mit vertauschten Sichten (`beide5b` ist symmetrisch).

Ohne gültigen Mutanten des Werkzeugs blieb `beginn288`. Zwei Handmutanten (Kopien unter `~/scratch/eo/tmp-B15/`, je eine Lesart auf den anderen Tag umgelenkt) bricht `sperre288_feiertag`.

## Nicht modelliert

* Die Höhe der Verzugszinsen (§ 282b Abs 1 Satz 3), das Verfahren der Kostenbestimmung (§ 284 Abs 1 Satz 2) und der Inhalt der Anmerkung im Pfändungsregister (§ 286a Abs 2) sind nicht gerechnet; die Pflichten selbst sind abgebildet.
* Welche Ansprüche einen Vorrang nach § 286 Abs 3 haben (Abgaben, gesetzliche und vertragliche Pfandrechte), ist Eingabe (`Rang286`). Widerspruch, Protokoll und Rechtsmittel der sinngemäß anzuwendenden §§ 212 bis 234 sind in `Verteilung209`, `Ansprueche219` und `Verteilungsbeschluss229` gerechnet, hier nur der Umfang des Verweises (`verweis286`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 282b, 283, 284, 285, 286, 286a, 287, 288 EO, OGH RS0003749, RS0003760, RS0003433 | `weg285_genau`, `uebergabe283_summe`, `erlag284_grenzen`, `betrag285_wie_210`, `verteilung286_hoechstens`, `sperre288_bis_ende`, `verzugszinsen282b_feiertag`

namespace AustrianLawLean.EO.Erloes282b

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Kostenersatz41 (Posten)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b)
open AustrianLawLean.EO.Versteigerungsort274 (Ort274)
open AustrianLawLean.EO.Durchfuehrung276 (Person276 versteigerer276)
open AustrianLawLean.EO.Verkaufsverwahrung274f (Behoerde274g)
open AustrianLawLean.EO.Abbruch277b (Ergebnis278 erloes279)
open AustrianLawLean.EO.Verteilung122 (Rundung125 stufen124 rest126)
open AustrianLawLean.EO.Rang215 (Anspruch216 gesamt216)
open AustrianLawLean.EO.Verkauf264 (Sache268 freihand268)

/-! ## Erlös bei Versteigerung durch einen Versteigerer (§ 282b) -/

/-- Wen § 282b mit ‚Der Versteigerer‘ (Abs 1) und ‚dem Versteigerungshaus‘ (Abs 2) meint (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart282b where
  /-- Wörtlich: Abs 1 nur den Versteigerer, Abs 2 nur das Versteigerungshaus. -/
  | woertlich
  /-- Beide Absätze für den Versteigerer und das Versteigerungshaus. -/
  | beide
  deriving DecidableEq, Repr

/-- **§ 282b (Adressat):** Trifft der Absatz (Abs 2 oder Abs 1) die Person, die versteigert? Nur wenn sie am Ort nach `Durchfuehrung276.versteigerer276` versteigert (`besteht`); Abs 1 trifft den Versteigerer, Abs 2 den Bediensteten des Versteigerungshauses (für das Haus), in der Lesart `Lesart282b.beide` jeweils beide. Andere Personen (Vollstreckungsorgan, Leiter der Auktionshalle) trifft § 282b nicht.
    * @key p282b/abs1/satz1
    * @key p282b/abs2 -/
def adressat282b (l : Lesart282b) (absatz2 : Bool) (v : Vollzieher249b) (o : Ort274) (p : Person276) : Bool :=
  versteigerer276 v o p == .besteht &&
    match p with
    | .versteigerer => !absatz2 || l == .beide
    | .bediensteterHaus => absatz2 || l == .beide
    | _ => false

/-- **§ 282b Abs 1 Satz 1 und 2 (Pflicht):** Hat die Person dem Vollstreckungsorgan den Ausgang mitzuteilen und dem Gericht den Erlös zu überweisen? Für den Adressaten des Abs 1 (`adressat282b`) `besteht`; sonst sagt § 282b nichts.
    * @key p282b/abs1/satz1
    * @key p282b/abs1/satz2 -/
def pflicht282b (l : Lesart282b) (v : Vollzieher249b) (o : Ort274) (p : Person276) : Ausgang :=
  if adressat282b l false v o p then .besteht else .nichtGeregelt

/-- **§ 282b Abs 1 Satz 2 (Betrag):** Was (Cent) ist zu überweisen? ‚den Erlös abzüglich seiner Kosten‘. Übersteigen die Kosten den Erlös, ist nichts zu überweisen (null; ob der Versteigerer den Rest von jemandem verlangen kann, sagt § 282b nicht).
    * @key p282b/abs1/satz2 -/
def betrag282b (erloes kosten : Nat) : Nat :=
  if erloes ≤ kosten then 0 else erloes - kosten

/-- **§ 282b Abs 1 Satz 2 (Frist):** Bis wann ist zu überweisen? ‚binnen vier Wochen nach Versteigerung oder Verkauf‘: 28 Tage, der Tag der Versteigerung zählt nicht; materielle Frist (`Fristart78.Art78.materiell`; streitig, weil an das Gericht zu überweisen ist, Begründung und Gegenlesart in `Fristart78`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (über `Saeumnis55a.fristEnde56`).
    * @key p282b/abs1/satz2 -/
def fristEnde282b (k : Fristkalender) (versteigerung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .materiell k versteigerung 28

/-- **§ 282b Abs 1 Satz 3:** Sind für die Zahlung an einem Tag gesetzliche Verzugszinsen zu zahlen? Nach dem Ende der Frist (`fristEnde282b`) `besteht`, im offenen Rahmen `offen`, sonst sagt Satz 3 nichts. Eine Zahlung vor der Versteigerung ist unmöglich: `none`. Die Höhe der Zinsen ist nicht modelliert.
    * @key p282b/abs1/satz3 -/
def verzugszinsen282b (k : Fristkalender) (versteigerung zahlung : KalenderTag) : Option Ausgang :=
  if zahlung.val.toTag < versteigerung.val.toTag then none
  else some (folgeWenn (Wertung.nicht ((fristEnde282b k versteigerung).rechtzeitig zahlung.val.toTag)))

/-- **§ 282b Abs 2:** Hat das Exekutionsgericht über die Berechnung der Kosten zu entscheiden? Für den Adressaten des Abs 2 (`adressat282b`), wenn die Berechnung strittig ist und ein Beteiligter es beantragt (Tatsachen): `besteht`; sonst sagt Abs 2 nichts.
    * @key p282b/abs2 -/
def entscheidung282b (l : Lesart282b) (v : Vollzieher249b) (o : Ort274) (p : Person276) (strittig antrag : Bool) : Ausgang :=
  if adressat282b l true v o p && strittig && antrag then .besteht else .nichtGeregelt

/-! ## Verwendung des Verkaufserlöses (§§ 283, 285 Abs 1) -/

/-- Wie der Erlös verwendet wird: Übergabe an den einzigen Gläubiger (§ 283) oder Erlag und Verteilung (§ 285). -/
inductive Weg285 where
  | uebergabe283
  | verteilung285
  deriving DecidableEq, Repr

/-- **§ 283 Abs 1 und § 285 Abs 1:** Welcher Weg gilt? Steht dem betreibenden Gläubiger nach den Pfändungsakten nicht das alleinige Pfandrecht zu oder fand die Versteigerung zu Gunsten mehrerer betreibender Gläubiger statt (Tatsachen): Erlag und Verteilung; sonst (‚nur zu Gunsten desjenigen Gläubigers …, dem … das alleinige Pfandrecht … zusteht‘) die Übergabe.
    * @key p283/abs1
    * @key p285/abs1 -/
def weg285 (alleinigesPfandrecht mehrereBetreibende : Bool) : Weg285 :=
  if !alleinigesPfandrecht || mehrereBetreibende then .verteilung285 else .uebergabe283

/-- **§ 283 Abs 1 (Erlös):** Der Erlös (Cent) aus den Ergebnissen der Versteigerung (`Abbruch277b.erloes279`) ‚einschließlich des vom säumigen Meistbietenden gemäß § 278 geleisteten Ersatzes‘ (Cent, geleistet; etwa höchstens `Abbruch277b.ausfall278`).
    * @key p283/abs1 -/
def erloes283 (ergebnisse : List Ergebnis278) (ersatz : Nat) : Nat :=
  erloes279 ergebnisse + ersatz

/-- Die Verwendung des Erlöses nach § 283 (Cent): was dem Gläubiger zu übergeben ist und was übrig bleibt. -/
structure Uebergabe283 where
  anGlaeubiger : Nat
  rest : Nat
  deriving DecidableEq, Repr

/-- **§ 283 Abs 1 und 4 (Betrag):** Vom Erlös (Cent) die Versteigerungs- und Schätzungskosten (Cent) ab; übersteigen sie den Erlös, bleibt nichts. Davon ist dem Gläubiger ‚der … zur Befriedigung der vollstreckbaren Forderung samt Nebengebühren erforderliche Betrag‘ (Cent) zu übergeben, höchstens was erübrigt; der Rest ist der ‚etwa verbleibende Rest‘ des Abs 4.
    * @key p283/abs1
    * @key p283/abs4 -/
def uebergabe283 (erloes kosten forderung : Nat) : Uebergabe283 :=
  let netto := if erloes ≤ kosten then 0 else erloes - kosten
  { anGlaeubiger := min netto forderung, rest := netto - min netto forderung }

/-- **§ 283 Abs 1 (Pflicht):** Hat das Vollstreckungsorgan den Betrag dem Gläubiger zu übergeben? Auf dem Weg der Übergabe (`weg285`) `besteht`; sonst sagt § 283 nichts.
    * @key p283/abs1 -/
def pflicht283 (alleinigesPfandrecht mehrereBetreibende : Bool) : Ausgang :=
  if weg285 alleinigesPfandrecht mehrereBetreibende = .uebergabe283 then .besteht else .nichtGeregelt

/-- **§ 283 Abs 2:** Welche Zinsen (Cent) gehören zur Forderung? Je Zinsrate der Tag, an dem sie anfällt, ihr Betrag und ob sie verjährt ist (Wertung): die bis zum Versteigerungstermin angefallenen (Annahme: der Termin zählt mit), soweit sie nicht verjährt sind. Rahmen (unten, oben): unten ohne die Raten mit offener Verjährung, oben mit ihnen.
    * @key p283/abs2 -/
def zinsen283 (termin : KalenderTag) : List (KalenderTag × Nat × Wertung) → Nat × Nat
  | [] => (0, 0)
  | (t, b, w) :: rs =>
    let r := zinsen283 termin rs
    if t.val.toTag ≤ termin.val.toTag then
      match w with
      | .nein => (b + r.1, b + r.2)
      | .offen => (r.1, b + r.2)
      | .ja => r
    else r

/-- **§ 283 Abs 3:** Was (Cent) bleibt von der Forderung, wenn ein Betrag ausgefolgt wurde? ‚gilt als Zahlung des Verpflichteten‘: die Forderung mindert sich um den Betrag. Mehr ausgefolgt als geschuldet ist unmöglich (`uebergabe283` gibt nie mehr): `none`.
    * @key p283/abs3 -/
def tilgung283 (forderung ausgefolgt : Nat) : Option Nat :=
  if forderung < ausgefolgt then none else some (forderung - ausgefolgt)

/-- **§ 283 Abs 4 (je Sicht):** Ist der verbleibende Rest dem Verpflichteten auszufolgen? Hat ein nachfolgender Pfandgläubiger inzwischen darauf gegriffen (Tatsache), sagt Abs 4 nichts (‚sofern nicht‘). Sonst nach dem **Wortlaut** `besteht`. Nach der **Rechtsprechung** nicht, wenn der Verwahrer für seine Einlagerungskosten an den versteigerten Sachen ein Zurückbehaltungsrecht hatte (Tatsache; OGH RS0003749: Verteilungsverhandlung, `ausgeschlossen`).
    * @key p283/abs4 -/
def restNach283 (s : Sicht5b) (gegriffen zurueckbehaltung : Bool) : Ausgang :=
  if gegriffen then .nichtGeregelt
  else if zurueckbehaltung && s == .rechtsprechung then .ausgeschlossen
  else .besteht

/-- **§ 283 Abs 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p283/abs4 -/
def rest283 (gegriffen zurueckbehaltung : Bool) : Ausgang :=
  beide5b (restNach283 .wortlaut gegriffen zurueckbehaltung) (restNach283 .rechtsprechung gegriffen zurueckbehaltung)

/-! ## Ersatz der Exekutionskosten (§ 284) -/

/-- **§ 284 Abs 1:** Pflichten, wenn der betreibende Gläubiger den Ersatz von noch nicht gerichtlich festgestellten Exekutionskosten begehrt (Tatsachen): erstes Glied, er hat gleichzeitig das Verzeichnis vorzulegen (Satz 1); zweites Glied, das Exekutionsgericht hat die Kosten auf Anzeige des Vollstreckungsorgans (Tatsache) zu bestimmen (Satz 2). Sind die Kosten schon festgestellt oder wird kein Ersatz begehrt, sagt Abs 1 nichts; ohne Anzeige sagt Satz 2 nichts.
    * @key p284/abs1/satz1
    * @key p284/abs1/satz2 -/
def kosten284 (begehrt festgestellt angezeigt : Bool) : Ausgang × Ausgang :=
  if begehrt && !festgestellt then (.besteht, if angezeigt then .besteht else .nichtGeregelt)
  else (.nichtGeregelt, .nichtGeregelt)

/-- **§ 284 Abs 2:** Was (Cent) behält das Vollstreckungsorgan zurück und erlegt es bei Gericht, was bleibt für die Verwendung nach § 283? Den nach Angabe des Gläubigers zur Deckung der Kosten erforderlichen Betrag (Satz 1) und den Betrag zur Deckung der Versteigerungskosten samt Sachverständigengebühren (Satz 2), zusammen höchstens den Erlös (Cent).
    * @key p284/abs2/satz1
    * @key p284/abs2/satz2 -/
def erlag284 (erloes angabe versteigerungskosten : Nat) : Nat × Nat :=
  let e := min erloes (angabe + versteigerungskosten)
  (e, erloes - e)

/-- **§ 284 Abs 3:** Wie wird der Rest der erlegten Summe (Cent) verwendet, wenn die zuerkannten Kosten und die bestimmten Versteigerungs- und Schätzungskosten (Cent) sie nicht erschöpfen? Zur ferneren Befriedigung des Gläubigers bis zu seiner offenen Forderung (Cent), danach im Sinn des § 283 Abs 4 (zweites Glied). Erschöpfen sie die Summe, bleibt nichts (beide null).
    * @key p284/abs3 -/
def rest284 (erlegt zuerkannt bestimmt offen : Nat) : Nat × Nat :=
  let r := if erlegt ≤ zuerkannt + bestimmt then 0 else erlegt - (zuerkannt + bestimmt)
  (min r offen, r - min r offen)

/-- **§ 284 Abs 4 mit § 74 Abs 1:** Hat der Verpflichtete den Kostenposten zu ersetzen, wenn der Gläubiger ihn begehrt (Tatsache) und ob vor Beendigung des Versteigerungstermins (Tatsache)? ‚bei sonstigem Ausschlusse‘: später begehrt `ausgeschlossen` als Sonderregel für `Kosten74.ersatz74`; sonst nach § 74.
    * @key p284/abs4 -/
def ersatz284 (verlangt vorEnde : Bool) (p : Posten) : Ausgang :=
  Kosten74.ersatz74 (if verlangt && !vorEnde then .ausgeschlossen else .nichtGeregelt) verlangt p

/-! ## Verteilungstagsatzung (§ 285) -/

/-- **§ 285 Abs 1 und Abs 3 Satz 1:** Hat das Vollstreckungsorgan den Erlös bei Gericht zu erlegen, und hat das Exekutionsgericht ihn zu verteilen und die Tagsatzung von Amts wegen anzuberaumen? Auf dem Weg der Verteilung (`weg285`) `besteht`; sonst sagt § 285 nichts.
    * @key p285/abs1
    * @key p285/abs3/satz1 -/
def verteilungspflicht285 (alleinigesPfandrecht mehrereBetreibende : Bool) : Ausgang :=
  if weg285 alleinigesPfandrecht mehrereBetreibende = .verteilung285 then .besteht else .nichtGeregelt

/-- **§ 285 Abs 2:** Die Verteilungsmasse (Cent): der Erlös nach `erloes283` (samt dem Ersatz des säumigen Meistbietenden) und die Zinsen, wenn der Erlös fruchtbringend angelegt wurde (Cent; ohne Anlage null).
    * @key p285/abs2 -/
def masse285 (ergebnisse : List Ergebnis278) (ersatz zinsen : Nat) : Nat :=
  erloes283 ergebnisse ersatz + zinsen

/-- Wer zur Verteilungstagsatzung zu laden sein kann (§ 285 Abs 3 Satz 2, § 286a Abs 3 Satz 1 und Abs 4 Satz 1). -/
inductive Person285 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Gläubiger: ob er aus den Pfändungsakten ersichtlich (Tatsache) und noch nicht vollständig befriedigt ist (Tatsache), und ob sein Pfandrecht nach § 256 Abs 2 erloschen ist (Ergebnis von `Pfaendung253.erloeschen256` am Tag der Ladung). -/
  | glaeubiger (ersichtlich befriedigt : Bool) (erloschen : Ausgang)
  /-- Eine Behörde nach § 286a: ob sie ein Pfandrecht hat und ob sie es dem Gericht nach Abs 2 mitgeteilt hat (Tatsachen). -/
  | behoerde (b : Behoerde274g) (pfandrecht mitgeteilt : Bool)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 285 Abs 3 Satz 2, 3 und 7, § 286a Abs 3 Satz 1 und Abs 4 Satz 1:** Ist die Person zur Verteilungstagsatzung zu laden (beim Gläubiger samt Aufforderung zur Anmeldung und Belehrung)? Nur auf dem Weg der Verteilung (`weg285`; sonst gibt es keine Tagsatzung, ‚nicht geregelt‘). Der Verpflichtete: `besteht`. Ein Gläubiger, ersichtlich und nicht vollständig befriedigt: `besteht`, außer sein Pfandrecht ist erloschen (dann sagt Satz 2 nichts; offen `offen`). Die Abgabenbehörde und das Amt für Betrugsbekämpfung bei einem abgabenbehördlichen Pfandrecht, die Vollstreckungsbehörde bei einem verwaltungsbehördlichen, das sie mitgeteilt hat: `besteht`. Sonst sagt der Text nichts.
    * @key p285/abs3/satz2
    * @key p285/abs3/satz3
    * @key p285/abs3/satz7
    * @key p286a/abs3/satz1
    * @key p286a/abs4/satz1 -/
def ladung285 (w : Weg285) : Person285 → Ausgang
  | .verpflichteter => if w = .verteilung285 then .besteht else .nichtGeregelt
  | .glaeubiger ersichtlich befriedigt erloschen =>
    if w = .verteilung285 && ersichtlich && !befriedigt then
      match erloschen with
      | .besteht => .nichtGeregelt
      | .offen => .offen
      | _ => .besteht
    else .nichtGeregelt
  | .behoerde b pfandrecht mitgeteilt =>
    let geladen := match b with
      | .vollstreckungsbehoerde => pfandrecht && mitgeteilt
      | _ => pfandrecht
    if w = .verteilung285 && geladen then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- **§ 285 Abs 3 Satz 2 mit § 256 Abs 2:** Die Ladung eines ersichtlichen, nicht vollständig befriedigten Gläubigers, mit dem Erlöschen seines Pfandrechts am Tag der Ladung über `Pfaendung253.erloeschen256` (je Lesart des § 256, mit der Verlängerung nach § 282a Abs 2 in Tagen, etwa aus `Verwertungsversuch280.fristEndeNach282a`; ohne Aufschiebung null). `none` wie dort.
    * @key p285/abs3/satz2 -/
def ladungGlaeubiger285 (w : Weg285) (l : Pfaendung253.Lesart256) (k : Fristkalender) (sicherung : Bool)
    (pfaendung : KalenderTag) (vollstreckbar : Option KalenderTag) (hemmungTage aufschiebungTage verlaengerungTage : Nat)
    (nichtGehoerigFortgesetzt : Wertung) (befriedigt : Bool) (tag : KalenderTag) : Option Ausgang :=
  (Pfaendung253.erloeschen256 l k sicherung pfaendung vollstreckbar hemmungTage aufschiebungTage verlaengerungTage
    nichtGehoerigFortgesetzt tag).map fun e => ladung285 w (.glaeubiger true befriedigt e)

/-- Was die Berücksichtigung auf Grund einer bewilligten Versteigerung hindert (§ 285 Abs 3 Satz 6). -/
inductive Hindernis285 where
  /-- Keines. -/
  | keines
  /-- Eine nachträgliche Einstellung des Verkaufsverfahrens. -/
  | einstellung
  /-- Die Aufschiebung wegen einer Zahlungsvereinbarung nach § 45a. -/
  | aufschiebung45a
  /-- Die Gegenstände wurden vorerst nicht vorgefunden und auf Antrag eines anderen versteigert. -/
  | nichtVorgefunden
  /-- Das geringste Gebot wurde vorerst nicht erzielt, später auf Antrag eines anderen versteigert. -/
  | geringstesGebot
  /-- Eine andere Aufschiebung (etwa wegen einer Exszindierungsklage, OGH RS0001836). -/
  | andereAufschiebung
  deriving DecidableEq, Repr

/-- **§ 285 Abs 3 Satz 6:** Hindert der Umstand die Berücksichtigung? Die vier genannten Fälle: `true`; eine andere Aufschiebung und kein Hindernis: `false`.
    * @key p285/abs3/satz6 -/
def hindert285 : Hindernis285 → Bool
  | .keines | .andereAufschiebung => false
  | _ => true

/-- **§ 285 Abs 3 Satz 3 bis 6 und § 286 Abs 2 Schlussteil (je Sicht):** In welcher Höhe (Cent) ist der Anspruch eines Gläubigers bei der Verteilung zu berücksichtigen? Angemeldet vor oder bei der Tagsatzung (Tag) und mit den Urkunden spätestens bei der Tagsatzung (oder schon bei Gericht; Tatsache): der angemeldete Betrag; nach der **Rechtsprechung** zählt eine Anmeldung nur nach der Anberaumung (OGH RS0003760). ‚Andernfalls … nur insoweit, als zu deren Gunsten bereits die Exekution durch Versteigerung bewilligt wurde‘: der bewilligte Betrag, wenn kein Hindernis nach Satz 6 vorliegt (`hindert285`); sonst nichts. Eine Tagsatzung vor ihrer Anberaumung ist unmöglich: `none`.
    * @key p285/abs3/satz3
    * @key p285/abs3/satz4
    * @key p285/abs3/satz5
    * @key p285/abs3/satz6
    * @key p286/abs2/s1 -/
def betragNach285 (s : Sicht5b) (anberaumung tagsatzung : KalenderTag) (anmeldung : Option KalenderTag) (urkunden : Bool)
    (angemeldet : Nat) (bewilligt : Option Nat) (h : Hindernis285) : Option Nat :=
  if tagsatzung.val.toTag < anberaumung.val.toTag then none
  else
    let wirksam := match anmeldung with
      | some a => a.val.toTag ≤ tagsatzung.val.toTag && (s == .wortlaut || anberaumung.val.toTag ≤ a.val.toTag)
      | none => false
    if wirksam && urkunden then some angemeldet
    else match bewilligt with
      | some b => if hindert285 h then some 0 else some b
      | none => some 0

/-- **§ 285 Abs 3 (beide Sichten):** Der Rahmen (unten, oben) der Beträge nach `betragNach285` in beiden Sichten. `none` wie dort.
    * @key p285/abs3/satz5 -/
def betrag285 (anberaumung tagsatzung : KalenderTag) (anmeldung : Option KalenderTag) (urkunden : Bool) (angemeldet : Nat)
    (bewilligt : Option Nat) (h : Hindernis285) : Option (Nat × Nat) :=
  match betragNach285 .wortlaut anberaumung tagsatzung anmeldung urkunden angemeldet bewilligt h,
      betragNach285 .rechtsprechung anberaumung tagsatzung anmeldung urkunden angemeldet bewilligt h with
  | some a, some b => some (min a b, max a b)
  | _, _ => none

/-! ## Verteilung (§ 286) -/

/-- **§ 286 Abs 1 (Umfang des Verweises):** Ist der Paragraph (mit Absatz, null für den ganzen) bei der Verteilung sinngemäß anzuwenden? §§ 212 bis 214, 219 bis 221, 223 Abs 3, 229, 231 bis 234 und 236: `besteht`; andere: ‚nicht geregelt‘. Gerechnet werden davon hier § 236 (`ausfolgung287`) und § 219 über § 286 Abs 4 (`verteilung286`); die übrigen sind in `Verteilung209`, `Ansprueche219` und `Verteilungsbeschluss229` gerechnet.
    * @key p286/abs1 -/
def verweis286 (paragraph absatz : Nat) : Ausgang :=
  if (212 ≤ paragraph && paragraph ≤ 214) || (219 ≤ paragraph && paragraph ≤ 221) || (paragraph = 223 && absatz = 3) ||
      paragraph = 229 || (231 ≤ paragraph && paragraph ≤ 234) || paragraph = 236 then .besteht
  else .nichtGeregelt

/-- Der Rang eines Anspruchs der Z 3 (§ 286 Abs 3, § 286a Abs 1). -/
inductive Rang286 where
  /-- Rang nach der Pfändung, gerichtlich oder im Vollstreckungsverfahren einer Behörde (§ 286a Abs 1): der Zeitpunkt der Pfändung (in einer Zählung, die gleichzeitige Pfändungen gleich nummeriert). -/
  | pfaendung (zeitpunkt : Nat)
  /-- Ein Vorrang wegen Zöllen, Abgaben, Vermögensstrafen oder eines gesetzlichen oder vertragsmäßigen Pfandrechts. -/
  | vorrang
  deriving DecidableEq, Repr

/-- **§ 286 Abs 3, § 286a Abs 1, § 256 Abs 3:** Geht der erste Anspruch dem zweiten im Rang vor? Bei Rang nach der Pfändung entscheidet der Zeitpunkt: früher `besteht`, später `ausgeschlossen`, gleichzeitig gleicher Rang (`Pfaendung253.rang256`, `vorgehen286_gleichzeitig`), also auch `ausgeschlossen`. Ist ein Vorrang beteiligt, sagt Abs 3 nichts (‚Unbeschadet des Vorranges‘, er folgt aus anderen Vorschriften).
    * @key p286/abs3
    * @key p286a/abs1 -/
def vorgehen286 : Rang286 → Rang286 → Ausgang
  | .pfaendung x, .pfaendung y =>
    if x < y then .besteht else .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- **§ 286 Abs 2 und 4 (je Rundung):** Wie viel (Cent) erhält jeder Anspruch aus der Verteilungsmasse (Cent), und welcher Rest bleibt? Die Stufen der Reihe nach (‚hierauf‘, ‚sodann‘): Z 1 Entlohnung des Verwalters und Vergütung des Gerichtsvollziehers, Z 2 Kosten der Schätzung, Überstellung und Versteigerung, Z 3 die Pfandforderungen und vollstreckbaren Forderungen in Stufen nach dem Rang (`vorgehen286`; gleicher Rang in einer Stufe), je samt Nebengebühren (`Rang215.gesamt216`, § 286 Abs 4 mit § 216). Gerechnet über `Verteilung122.stufen124` und `Verteilung122.rest126`: reicht der Rest für eine Stufe, wird sie ganz berichtigt; sonst nach dem Verhältnis (§ 218 Abs 1 über Abs 4), die späteren erhalten nichts.
    * @key p286/abs2/satz1
    * @key p286/abs2/z1
    * @key p286/abs2/z2
    * @key p286/abs2/z3
    * @key p286/abs4 -/
def verteilung286 (r : Rundung125) (masse : Nat) (z1 z2 : List Nat) (z3 : List (List Anspruch216)) :
    List (List Nat) × Nat :=
  let st := [z1, z2] ++ z3.map (·.map gesamt216)
  (stufen124 r masse st, rest126 masse st)

/-! ## Abgabenbehördliche und verwaltungsbehördliche Pfandrechte (§ 286a) -/

/-- **§ 286a Abs 2:** Pflichten des Gerichts: erstes Glied, ein von der Verwaltungsbehörde mitgeteiltes Verwaltungspfandrecht im Pfändungsregister anzumerken (Tatsache: mitgeteilt); zweites Glied, der Vollstreckungsbehörde Entstehungstag und Geschäftszahl gerichtlicher Pfandrechte mitzuteilen (Tatsache: ein gerichtliches Pfandrecht besteht). Fehlt die Voraussetzung, sagt Abs 2 nichts.
    * @key p286a/abs2 -/
def register286a (mitgeteilt gerichtlichesPfandrecht : Bool) : Ausgang × Ausgang :=
  (if mitgeteilt then .besteht else .nichtGeregelt, if gerichtlichesPfandrecht then .besteht else .nichtGeregelt)

/-- **§ 286a Abs 3 Satz 2:** Hat das Gericht vor Ausfolgung des Erlöses bei der Abgabenbehörde oder dem Amt für Betrugsbekämpfung anzufragen? Auf dem Weg der Übergabe (`weg285`: dem betreibenden Gläubiger steht das alleinige Pfandrecht zu) `besteht`; sonst sagt Satz 2 nichts.
    * @key p286a/abs3/satz2 -/
def anfrage286a (w : Weg285) : Ausgang :=
  if w = .uebergabe283 then .besteht else .nichtGeregelt

/-- **§ 286a Abs 3 Satz 3:** Kann der Erlös am Tag ausgefolgt werden? ‚Falls binnen 14 Tagen nach Zustellung eine Äußerung nicht einlangt‘: über `Saeumnis55a.fristVersaeumt56` (14 Tage ab der Zustellung der Anfrage, Tag der Äußerung, falls eine einlangt): ist die Frist fruchtlos abgelaufen, `besteht`; vorher oder nach rechtzeitiger Äußerung sagt Satz 3 nichts (kein ‚erst‘). Eine Äußerung vor der Zustellung: `none`.
    * @key p286a/abs3/satz3 -/
def ausfolgung286a (k : Fristkalender) (zustellung : KalenderTag) (aeusserung : Option KalenderTag) (tag : KalenderTag) :
    Option Ausgang :=
  (Saeumnis55a.fristVersaeumt56 .verfahren k zustellung 14 aeusserung tag).map folgeWenn

/-- **§ 286a Abs 3 Satz 4 und Abs 4 Satz 2:** Ist ein abgabenbehördliches oder Verwaltungspfandrecht bei der Verteilung zu berücksichtigen? ‚nur auf Anmelden‘ (notwendige Bedingung): nicht angemeldet `ausgeschlossen`, angemeldet ‚nicht geregelt‘ (die Berücksichtigung selbst folgt aus Abs 1 und § 285).
    * @key p286a/abs3/satz4
    * @key p286a/abs4/satz2 -/
def anmeldung286a (angemeldet : Bool) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool angemeldet)

/-- **§ 286a Abs 5 Satz 1 und 2:** Ist ein im behördlichen Vollstreckungsverfahren erzielter Erlös bei Gericht zu erlegen und vom Gericht zu verteilen? Besteht an dem Gegenstand ein gerichtliches Pfandrecht (Tatsache), `besteht`, ‚auch wenn ein gerichtliches Verwertungsverfahren nicht anhängig ist‘; sonst sagt Abs 5 nichts.
    * @key p286a/abs5/satz1
    * @key p286a/abs5/satz2 -/
def erlag286a (gerichtlichesPfandrecht : Bool) : Ausgang :=
  if gerichtlichesPfandrecht then .besteht else .nichtGeregelt

/-- **§ 286a Abs 5 Satz 3 und 4:** Kann die Behörde den Erlös am Tag verwenden? Das Gericht hat die Anfrage ‚längstens binnen 14 Tagen‘ zu beantworten (der Fristbeginn ist Eingabe, naheliegend das Einlangen der Anfrage bei Gericht; Wortlautfrage im Kopf); ‚Nach fruchtlosem Ablauf dieser Frist‘ (über `Saeumnis55a.fristVersaeumt56`, mit dem Tag der Antwort, falls eine kommt): `besteht`; vorher oder nach rechtzeitiger Antwort sagt Satz 4 nichts; im offenen Rahmen `offen`. Eine Antwort vor der Anfrage: `none`.
    * @key p286a/abs5/satz3
    * @key p286a/abs5/satz4 -/
def verwendung286a (k : Fristkalender) (anfrage : KalenderTag) (antwort : Option KalenderTag) (tag : KalenderTag) :
    Option Ausgang :=
  (Saeumnis55a.fristVersaeumt56 .ungeklaert k anfrage 14 antwort tag).map folgeWenn

/-! ## Ausfolgung des Erlöses (§ 287) -/

/-- **§ 287 Satz 1 und 3:** Sind die Bezugsberechtigten und Beträge im Verteilungsbeschluss anzugeben? Gleicher Wortlaut wie § 236 Abs 1 Satz 1 und 3 (Satz 3 nennt zusätzlich als Beispiel, dass die Erledigung im Rechtsweg abgewartet werden muss): über `Ausfolgung235.angabe236`.
    * @key p287/t1/satz1
    * @key p287/t1/satz3 -/
def angabe287 (gesondert : Bool) : Ausgang :=
  Ausfolgung235.angabe236 gesondert

/-- **§ 287 Satz 2:** Sind die Beträge auszufolgen? Gleicher Wortlaut wie § 236 Abs 1 Satz 2, auf den § 286 Abs 1 ohnehin verweist (`verweis286`): über `Ausfolgung235.ausfolgung236` (nach Rechtskraft `besteht`; davor nach dem Wortlaut ‚nicht geregelt‘, nach OGH RS0003433 zu § 236 `ausgeschlossen`; zusammen offen).
    * @key p287/t1/satz2 -/
def ausfolgung287 (rechtskraeftig : Bool) : Ausgang :=
  Ausfolgung235.ausfolgung236 rechtskraeftig

/-! ## Erlös aus Freihandverkauf (§ 288) -/

/-- **§ 288 Satz 1:** Gelten §§ 283 bis 287 sinngemäß für den Erlös? Bei einem Verkauf aus freier Hand: nach § 268 (`Verkauf264.freihand268`: `besteht`) oder sonst angeordnet (Tatsache, etwa nach § 280): `besteht`; sonst sagt § 288 nichts.
    * @key p288/t1/satz1 -/
def verweis288 (s : Sache268) (sonstFreihand : Bool) : Ausgang :=
  if freihand268 s = .besteht || sonstFreihand then .besteht else .nichtGeregelt

/-- Ab wann die ‚im § 74 Abs. 2 festgesetzte Frist‘ beim Freihandverkauf läuft (§ 288 Satz 2; Wortlautfrage, keine Voreinstellung). -/
inductive Lesart288 where
  /-- Ab dem Verkauf aus freier Hand. -/
  | verkauf
  /-- Wie in § 74 Abs 2 ab der Beendigung oder Einstellung der Exekution. -/
  | beendigung
  deriving DecidableEq, Repr

/-- Der Beginn der Frist je Lesart.
    * Keine Stelle des Gesetzes; Baustein für `ersatz288` und `sperre288`. -/
def beginn288 (l : Lesart288) (verkauf beendigung : KalenderTag) : KalenderTag :=
  match l with
  | .verkauf => verkauf
  | .beendigung => beendigung

/-- **§ 288 Satz 2 mit § 74 (je Lesart):** Hat der Verpflichtete den Kostenposten zu ersetzen? ‚bei sonstigem Ausschlusse innerhalb der im § 74 Abs. 2 festgesetzten Frist‘: ob der Anspruch am Tag erloschen ist, über `Kosten74.erloschen74` (bis zur Beendigung entstandene, nicht zuerkannte Kosten, Antrag am Tag, falls gestellt) ab dem Beginn nach der Lesart; erloschen als Sonderregel `ausgeschlossen` für `Kosten74.ersatz74`. `none` wie `Kosten74.erloschen74`.
    * @key p288/t1/satz2 -/
def ersatz288 (l : Lesart288) (k : Fristkalender) (verkauf beendigung : KalenderTag) (antrag : Option KalenderTag)
    (tag : KalenderTag) (verlangt : Bool) (p : Posten) : Option Ausgang :=
  (Kosten74.erloschen74 k false (beginn288 l verkauf beendigung) .bisBeendigung antrag tag).map fun e =>
    Kosten74.ersatz74 (match e with
      | .besteht => .ausgeschlossen
      | .offen => .offen
      | _ => .nichtGeregelt) verlangt p

/-- **§ 288 Satz 3 (je Lesart):** Darf dem Verpflichteten am Tag etwas vom Erlös ausgefolgt werden? ‚Vor Ablauf dieser Frist … nichts‘ (28 Tage ab dem Beginn nach der Lesart, über `Saeumnis55a.fristEnde56` wie in `Kosten74.erloschen74`): bis zum Ende `ausgeschlossen`, danach sagt Satz 3 nichts (§ 283 Abs 4 gilt).
    * @key p288/t1/satz3 -/
def sperre288 (l : Lesart288) (k : Fristkalender) (verkauf beendigung tag : KalenderTag) : Ausgang :=
  ausschlussWenn ((Saeumnis55a.fristEnde56 .verfahren k (beginn288 l verkauf beendigung) 28).rechtzeitig tag.val.toTag)

/-! ## Sätze -/

/-- Ein Gerichtsvollzieher als Vollzieher (Muster).
    * Keine Stelle des Gesetzes; Muster. -/
def musterGv282b : Vollzieher249b := .organ .gerichtsvollzieher .nein .nein

/-- **§ 282b (Beispiele):** Auf einer anderen Plattform hat der Versteigerer mitzuteilen und zu überweisen, auf Justiz-Auktion.at gibt es keinen. Das Versteigerungshaus trifft Abs 1 nur in der Lesart ‚beide‘, Abs 2 in beiden Lesarten; den Versteigerer trifft Abs 2 nur in der Lesart ‚beide‘. Ohne Antrag oder ohne Streit entscheidet das Gericht nach Abs 2 nicht. -/
theorem pflicht282b_beispiele :
    pflicht282b .woertlich musterGv282b (.internet .andere) .versteigerer = .besteht ∧
    pflicht282b .beide musterGv282b (.internet .justizAuktion) .versteigerer = .nichtGeregelt ∧
    pflicht282b .woertlich musterGv282b .versteigerungshaus .bediensteterHaus = .nichtGeregelt ∧
    pflicht282b .beide musterGv282b .versteigerungshaus .bediensteterHaus = .besteht ∧
    pflicht282b .beide musterGv282b .auktionshalle .bediensteterHaus = .nichtGeregelt ∧
    entscheidung282b .woertlich musterGv282b .versteigerungshaus .bediensteterHaus true true = .besteht ∧
    entscheidung282b .woertlich musterGv282b .versteigerungshaus .bediensteterHaus true false = .nichtGeregelt ∧
    entscheidung282b .woertlich musterGv282b .versteigerungshaus .bediensteterHaus false true = .nichtGeregelt ∧
    entscheidung282b .woertlich musterGv282b (.internet .andere) .versteigerer true true = .nichtGeregelt ∧
    entscheidung282b .beide musterGv282b (.internet .andere) .versteigerer true true = .besteht := by
  decide

/-- **§ 282b (für alle Lesarten, Vollzieher und Orte):** Das Vollstreckungsorgan und den Leiter der Auktionshalle trifft § 282b nicht. -/
theorem pflicht282b_nur_privat (l : Lesart282b) (v : Vollzieher249b) (o : Ort274) (abs2 : Bool) :
    adressat282b l abs2 v o .vollstreckungsorgan = false ∧ adressat282b l abs2 v o .leiterHalle = false := by
  simp [adressat282b]

/-- **§ 282b Abs 1 Satz 2 (für alle Beträge):** Überwiesen wird nie mehr als der Erlös; übersteigt der Erlös die Kosten, ergeben Betrag und Kosten zusammen den Erlös, sonst ist der Betrag null. -/
theorem betrag282b_grenzen (e k : Nat) :
    betrag282b e k ≤ e ∧ (k < e → betrag282b e k + k = e) ∧ (e ≤ k → betrag282b e k = 0) := by
  unfold betrag282b
  split <;> omega

/-- **§ 282b Abs 1 Satz 2 und 3 (Fristende auf einem Feiertag):** Versteigerung am 10. 11. 2026: die vier Wochen fallen auf den Feiertag 8. 12. und enden am 9. 12.; Zahlung am Tag der Versteigerung, am 8. und am 9. 12. ohne Verzugszinsen, am 10. 12. mit Verzugszinsen. Zahlung vor der Versteigerung: `none`. -/
theorem verzugszinsen282b_feiertag :
    verzugszinsen282b kalender2026 (kt 2026 11 10) (kt 2026 11 10) = some .nichtGeregelt ∧
    verzugszinsen282b kalender2026 (kt 2026 11 10) (kt 2026 12 8) = some .nichtGeregelt ∧
    verzugszinsen282b kalender2026 (kt 2026 11 10) (kt 2026 12 9) = some .nichtGeregelt ∧
    verzugszinsen282b kalender2026 (kt 2026 11 10) (kt 2026 12 10) = some .besteht ∧
    verzugszinsen282b kalender2026 (kt 2026 11 10) (kt 2026 11 9) = none := by
  decide

/-- **§ 282b Abs 1 Satz 2 und 3 (Werktag und Karfreitag):** Versteigerung am 17. 11. 2026: die vier Wochen enden am Dienstag, 15. 12.; Zahlung am 16. 12. mit Verzugszinsen. Versteigerung am 6. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; Zahlung am 7. 4. `offen`, am 8. 4. mit Verzugszinsen. -/
theorem verzugszinsen282b_werktag_karfreitag :
    verzugszinsen282b kalender2026 (kt 2026 11 17) (kt 2026 12 15) = some .nichtGeregelt ∧
    verzugszinsen282b kalender2026 (kt 2026 11 17) (kt 2026 12 16) = some .besteht ∧
    verzugszinsen282b kalender2026 (kt 2026 3 6) (kt 2026 4 7) = some .offen ∧
    verzugszinsen282b kalender2026 (kt 2026 3 6) (kt 2026 4 8) = some .besteht := by
  decide

/-- **§ 283 Abs 1 und § 285 Abs 1 (für alle Lagen):** Die Übergabe gilt genau, wenn dem betreibenden Gläubiger das alleinige Pfandrecht zusteht und die Versteigerung nicht zu Gunsten mehrerer stattfand; die Pflicht zur Übergabe und die zur Verteilung schließen einander aus, eine von beiden besteht stets. -/
theorem weg285_genau (a m : Bool) :
    (weg285 a m = .uebergabe283 ↔ a = true ∧ m = false) ∧
    (pflicht283 a m = .besteht ↔ verteilungspflicht285 a m = .nichtGeregelt) ∧
    (pflicht283 a m = .besteht ∨ verteilungspflicht285 a m = .besteht) := by
  cases a <;> cases m <;> decide

/-- **§ 283 Abs 1, 3 und 4 (für alle Beträge):** Übergabe, Rest und die abgezogenen Kosten (höchstens der Erlös) ergeben zusammen den Erlös; dem Gläubiger wird nie mehr als die Forderung übergeben, also ist die Tilgung nach Abs 3 stets möglich; einen Rest gibt es nur, wenn die Forderung ganz gedeckt ist. -/
theorem uebergabe283_summe (e k f : Nat) :
    (uebergabe283 e k f).anGlaeubiger + (uebergabe283 e k f).rest + min e k = e ∧
    (uebergabe283 e k f).anGlaeubiger ≤ f ∧
    tilgung283 f (uebergabe283 e k f).anGlaeubiger = some (f - (uebergabe283 e k f).anGlaeubiger) ∧
    (0 < (uebergabe283 e k f).rest → (uebergabe283 e k f).anGlaeubiger = f) := by
  simp only [uebergabe283, tilgung283]
  split <;> (simp only [Nat.min_def]; split <;> split <;> simp_all <;> omega)

/-- **§ 283 (Beispiele):** 1 000 Euro Erlös, 150 Euro Kosten, 600 Euro Forderung: 600 Euro an den Gläubiger, 250 Euro Rest. Erlös aus zwei zugeschlagenen Gegenständen (500 und 300 Euro) und 50 Euro Ersatz: 850 Euro; mit 12 Euro Zinsen der Anlage ist die Masse nach § 285 Abs 2 862 Euro. Zinsen bis zum Termin 1. 12. 2026: die am 1. 10. und am Termin angefallenen sicher, die mit offener Verjährung im Rahmen, nicht die verjährte und nicht die nach dem Termin. Mehr ausgefolgt als geschuldet: `none`. -/
theorem uebergabe283_beispiele :
    uebergabe283 100000 15000 60000 = ⟨60000, 25000⟩ ∧
    uebergabe283 10000 15000 60000 = ⟨0, 0⟩ ∧
    erloes283 [.zugeschlagen 50000, .unverkauft, .zugeschlagen 30000, .abgebrochen] 5000 = 85000 ∧
    masse285 [.zugeschlagen 50000, .unverkauft, .zugeschlagen 30000, .abgebrochen] 5000 1200 = 86200 ∧
    zinsen283 (kt 2026 12 1) [(kt 2026 10 1, 500, .nein), (kt 2026 11 1, 500, .offen), (kt 2026 12 1, 500, .nein),
      (kt 2026 12 2, 500, .nein), (kt 2023 1 1, 500, .ja)] = (1000, 1500) ∧
    tilgung283 60000 60000 = some 0 ∧ tilgung283 60000 60001 = none := by
  decide

/-- **§ 283 Abs 2 (für alle Raten):** Die untere Grenze der Zinsen liegt nie über der oberen. -/
theorem zinsen283_rahmen (termin : KalenderTag) : ∀ rs : List (KalenderTag × Nat × Wertung),
    (zinsen283 termin rs).1 ≤ (zinsen283 termin rs).2
  | [] => Nat.le_refl 0
  | (t, b, w) :: rs => by
    have ih := zinsen283_rahmen termin rs
    simp only [zinsen283]
    split
    · cases w <;> simp <;> omega
    · exact ih

/-- **§ 283 Abs 4 (Beispiele):** Ohne Griff eines nachfolgenden Pfandgläubigers ist der Rest dem Verpflichteten auszufolgen; nach einem Griff sagt Abs 4 nichts; bei einem Zurückbehaltungsrecht des Verwahrers offen (OGH RS0003749). -/
theorem rest283_beispiele :
    rest283 false false = .besteht ∧ rest283 true false = .nichtGeregelt ∧ rest283 true true = .nichtGeregelt ∧
    rest283 false true = .offen ∧ restNach283 .rechtsprechung false true = .ausgeschlossen := by
  decide

/-- **§ 284 (Beispiele):** Verzeichnis und Bestimmung bei begehrten, nicht festgestellten Kosten; nichts bei festgestellten. 1 000 Euro Erlös, 100 Euro nach Angabe des Gläubigers und 150 Euro Versteigerungskosten: 250 Euro sind zu erlegen, 750 Euro bleiben; bei 200 Euro Erlös wird alles erlegt. Von 250 Euro erlegt, 80 Euro zuerkannt und 120 Euro bestimmt bleiben 50 Euro: bei 30 Euro offener Forderung 30 Euro an den Gläubiger, 20 Euro nach § 283 Abs 4. -/
theorem kosten284_beispiele :
    kosten284 true false true = (.besteht, .besteht) ∧ kosten284 true false false = (.besteht, .nichtGeregelt) ∧
    kosten284 true true true = (.nichtGeregelt, .nichtGeregelt) ∧ kosten284 false false true = (.nichtGeregelt, .nichtGeregelt) ∧
    erlag284 100000 10000 15000 = (25000, 75000) ∧ erlag284 20000 10000 15000 = (20000, 0) ∧
    rest284 25000 8000 12000 3000 = (3000, 2000) ∧ rest284 25000 8000 12000 9000 = (5000, 0) ∧
    rest284 25000 18000 12000 9000 = (0, 0) := by
  decide

/-- **§ 284 Abs 2 und 3 (für alle Beträge):** Erlegtes und Verbleibendes ergeben den Erlös, erlegt wird nie mehr als angegeben samt Versteigerungskosten; vom Rest der erlegten Summe geht nie mehr weg, als übrig ist, an den Gläubiger nie mehr als seine offene Forderung. -/
theorem erlag284_grenzen (e a v erlegt z b o : Nat) :
    (erlag284 e a v).1 + (erlag284 e a v).2 = e ∧ (erlag284 e a v).1 ≤ a + v ∧
    (rest284 erlegt z b o).1 + (rest284 erlegt z b o).2 + min erlegt (z + b) = erlegt ∧ (rest284 erlegt z b o).1 ≤ o := by
  simp only [erlag284, rest284]
  split <;> omega

/-- **§ 284 Abs 4 (für alle Posten):** Ein erst nach Beendigung des Versteigerungstermins begehrter Kostenersatz ist ausgeschlossen; rechtzeitig begehrt gilt § 74 (Beispiel mit `Kosten74.musterPosten74`). -/
theorem ersatz284_spaet (p : Posten) :
    ersatz284 true false p = .ausgeschlossen ∧
    ersatz284 true true (Kosten74.musterPosten74 .ja .ja) = .besteht ∧
    ersatz284 false false (Kosten74.musterPosten74 .ja .ja) = .nichtGeregelt := by
  refine ⟨rfl, by decide, by decide⟩

/-- **§ 285 Abs 3 Satz 2 und § 286a (Beispiele):** Auf dem Weg der Verteilung sind der Verpflichtete, der ersichtliche, nicht befriedigte Gläubiger, die Abgabenbehörde mit Pfandrecht und die Vollstreckungsbehörde nach Mitteilung zu laden; ein befriedigter Gläubiger, einer mit erloschenem Pfandrecht und die Vollstreckungsbehörde ohne Mitteilung nicht nach diesen Sätzen; ist das Erlöschen offen, offen. -/
theorem ladung285_beispiele :
    ladung285 .verteilung285 .verpflichteter = .besteht ∧
    ladung285 .verteilung285 (.glaeubiger true false .nichtGeregelt) = .besteht ∧
    ladung285 .verteilung285 (.glaeubiger true true .nichtGeregelt) = .nichtGeregelt ∧
    ladung285 .verteilung285 (.glaeubiger false false .nichtGeregelt) = .nichtGeregelt ∧
    ladung285 .verteilung285 (.glaeubiger true false .besteht) = .nichtGeregelt ∧
    ladung285 .verteilung285 (.glaeubiger true false .offen) = .offen ∧
    ladung285 .verteilung285 (.behoerde .abgabenbehoerde true false) = .besteht ∧
    ladung285 .verteilung285 (.behoerde .amtBetrugsbekaempfung false true) = .nichtGeregelt ∧
    ladung285 .verteilung285 (.behoerde .vollstreckungsbehoerde true false) = .nichtGeregelt ∧
    ladung285 .verteilung285 (.behoerde .vollstreckungsbehoerde true true) = .besteht ∧
    ladung285 .verteilung285 .andere = .nichtGeregelt := by
  decide

/-- **§ 285 Abs 3 (für alle Personen):** Auf dem Weg der Übergabe gibt es keine Verteilungstagsatzung, § 285 sagt über eine Ladung nichts. -/
theorem ladung285_uebergabe (p : Person285) : ladung285 .uebergabe283 p = .nichtGeregelt := by
  cases p <;> simp [ladung285]

/-- **§ 285 Abs 3 Satz 2 mit § 256 Abs 2 (Beispiele):** Pfändung am 10. 1. 2024, nicht gehörig fortgesetzt: am 1. 12. 2026 ist das Pfandrecht erloschen, der Gläubiger nicht nach Satz 2 zu laden; am 1. 12. 2025 noch zu laden. Pfändung am 8. 10. 2024, Ladung am 20. 11. 2026: ohne Aufschiebung erloschen, nicht zu laden; mit 61 Tagen Aufschiebung nach § 282a Abs 2 läuft die Frist noch, zu laden. -/
theorem ladungGlaeubiger285_beispiele :
    ladungGlaeubiger285 .verteilung285 .hemmt kalender2026 false (kt 2024 1 10) none 0 0 0 .ja false (kt 2026 12 1) =
      some .nichtGeregelt ∧
    ladungGlaeubiger285 .verteilung285 .hemmt kalender2026 false (kt 2024 1 10) none 0 0 0 .ja false (kt 2025 12 1) =
      some .besteht ∧
    ladungGlaeubiger285 .verteilung285 .hemmt kalender2026 false (kt 2024 10 8) none 0 0 0 .ja false (kt 2026 11 20) =
      some .nichtGeregelt ∧
    ladungGlaeubiger285 .verteilung285 .hemmt kalender2026 false (kt 2024 10 8) none 0 0 61 .ja false (kt 2026 11 20) =
      some .besteht := by
  decide

/-- **§ 285 Abs 3 (Beispiele):** Anberaumung 1. 10., Tagsatzung 1. 12. 2026. Angemeldet am 1. 11. mit Urkunden: 500 Euro wie angemeldet. Ohne Urkunden, mit bewilligter Versteigerung über 400 Euro: 400 Euro; nach einer Einstellung oder einer Aufschiebung nach § 45a nichts; nach einer anderen Aufschiebung 400 Euro. Angemeldet vor der Anberaumung (15. 9.): nach dem Wortlaut 500 Euro, nach der Rechtsprechung nur die bewilligten 400 Euro (OGH RS0003760). Angemeldet nach der Tagsatzung: wie ohne Anmeldung. Tagsatzung vor der Anberaumung: `none`. -/
theorem betrag285_beispiele :
    betrag285 (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 11 1)) true 50000 (some 40000) .keines = some (50000, 50000) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 11 1)) false 50000 (some 40000) .keines = some (40000, 40000) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 11 1)) false 50000 (some 40000) .einstellung = some (0, 0) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) none true 50000 (some 40000) .aufschiebung45a = some (0, 0) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) none true 50000 (some 40000) .nichtVorgefunden = some (0, 0) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) none true 50000 (some 40000) .geringstesGebot = some (0, 0) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) none true 50000 (some 40000) .andereAufschiebung = some (40000, 40000) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 9 15)) true 50000 (some 40000) .keines = some (40000, 50000) ∧
    betragNach285 .rechtsprechung (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 9 15)) true 50000 (some 40000) .keines =
      some 40000 ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 12 2)) true 50000 none .keines = some (0, 0) ∧
    betrag285 (kt 2026 10 1) (kt 2026 12 1) (some (kt 2026 12 1)) true 50000 none .keines = some (50000, 50000) ∧
    betrag285 (kt 2026 12 2) (kt 2026 12 1) none true 50000 none .keines = none := by
  decide

/-- **§ 285 Abs 3 mit § 210 (Brücke, für alle Eingaben):** Eine nach der Anberaumung und spätestens bei der Tagsatzung angemeldete Forderung mit Urkunden wird bei der Fahrnisverteilung in beiden Sichten wie angemeldet berücksichtigt, ebenso bei der Liegenschaftsverteilung nach `Verteilung209.beruecksichtigung210`. -/
theorem betrag285_wie_210 (s : Sicht5b) (anb t a : KalenderTag) (x : Nat) (b : Option Nat) (h : Hindernis285) (w : Wertung)
    (h1 : anb.val.toTag ≤ a.val.toTag) (h2 : a.val.toTag ≤ t.val.toTag) :
    betragNach285 s anb t (some a) true x b h = some x ∧ Verteilung209.beruecksichtigung210 (some a) t true w = .besteht := by
  have h3 : ¬ t.val.toTag < anb.val.toTag := by omega
  constructor
  · cases s <;> simp [betragNach285, h3, h1, h2]
  · simp [Verteilung209.beruecksichtigung210, h2]

/-- **§ 285 Abs 3 Satz 6 (für alle Hindernisse der Liste und Beträge):** Ohne Anmeldung hindert jeder der vier Fälle die Berücksichtigung der bewilligten Forderung ganz. -/
theorem betrag285_hindernis (s : Sicht5b) (anb t : KalenderTag) (u : Bool) (x b : Nat) (h : Hindernis285)
    (ht : anb.val.toTag ≤ t.val.toTag) (hh : hindert285 h = true) :
    betragNach285 s anb t none u x (some b) h = some 0 := by
  have h3 : ¬ t.val.toTag < anb.val.toTag := by omega
  simp [betragNach285, h3, hh]

/-- **§ 286 Abs 1 (Umfang des Verweises):** Erfasst sind §§ 212 bis 214, 219 bis 221, 223 Abs 3, 229, 231 bis 234 und 236; nicht §§ 211, 215 bis 218, 222, 223 Abs 1, 230, 235 und 237. -/
theorem verweis286_umfang :
    verweis286 212 0 = .besteht ∧ verweis286 214 0 = .besteht ∧ verweis286 219 0 = .besteht ∧
    verweis286 221 0 = .besteht ∧ verweis286 223 3 = .besteht ∧ verweis286 229 0 = .besteht ∧
    verweis286 231 0 = .besteht ∧ verweis286 234 0 = .besteht ∧ verweis286 236 1 = .besteht ∧
    verweis286 211 0 = .nichtGeregelt ∧ verweis286 215 0 = .nichtGeregelt ∧ verweis286 218 1 = .nichtGeregelt ∧
    verweis286 222 0 = .nichtGeregelt ∧ verweis286 223 1 = .nichtGeregelt ∧ verweis286 230 0 = .nichtGeregelt ∧
    verweis286 235 0 = .nichtGeregelt ∧ verweis286 237 0 = .nichtGeregelt := by
  decide

/-- **§ 286 Abs 3 mit § 256 Abs 3 (für alle Zeitpunkte):** Gleichzeitige Pfändungen haben gleichen Rang (`Pfaendung253.rang256`), keine geht der anderen vor; von zwei verschiedenen geht genau die frühere vor; ist ein Vorrang beteiligt, sagt Abs 3 nichts. -/
theorem vorgehen286_gleichzeitig (x y : Nat) :
    (vorgehen286 (.pfaendung x) (.pfaendung x) = .ausgeschlossen ∧ Pfaendung253.rang256 (x == x) = .besteht) ∧
    (x ≠ y → (vorgehen286 (.pfaendung x) (.pfaendung y) = .besteht ↔ vorgehen286 (.pfaendung y) (.pfaendung x) = .ausgeschlossen)) ∧
    vorgehen286 .vorrang (.pfaendung x) = .nichtGeregelt ∧ vorgehen286 (.pfaendung x) .vorrang = .nichtGeregelt := by
  refine ⟨⟨by simp [vorgehen286], by simp [Pfaendung253.rang256]⟩, fun hne => ?_, rfl, rfl⟩
  simp only [vorgehen286]
  constructor
  · intro h
    split at h
    · have : ¬ y < x := by omega
      simp [this]
    · cases h
  · intro h
    split at h
    · cases h
    · have : x < y := by omega
      simp [this]

/-- **§ 286 Abs 2 bis 4 (für alle Massen, Rundungen und Ansprüche):** Die Zuweisungen samt Rest übersteigen nie die Masse; reicht die Masse für alle, ergeben sie genau die Masse. Je Stufe so viele Zuweisungen wie Ansprüche, keine über ihrem Anspruch (über `Verteilung122.stufen124_erhaltung` und `Verteilung122.stufen124_je`). -/
theorem verteilung286_hoechstens (r : Rundung125) (masse : Nat) (z1 z2 : List Nat) (z3 : List (List Anspruch216)) :
    (((verteilung286 r masse z1 z2 z3).1.map List.sum).sum + (verteilung286 r masse z1 z2 z3).2 ≤ masse) ∧
    ((((([z1, z2] ++ z3.map (·.map gesamt216)).map List.sum).sum ≤ masse) →
      ((verteilung286 r masse z1 z2 z3).1.map List.sum).sum + (verteilung286 r masse z1 z2 z3).2 = masse)) ∧
    (verteilung286 r masse z1 z2 z3).1.map List.length = ([z1, z2] ++ z3.map (·.map gesamt216)).map List.length ∧
    ∀ p ∈ (verteilung286 r masse z1 z2 z3).1.zip ([z1, z2] ++ z3.map (·.map gesamt216)), ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2 :=
  ⟨(Verteilung122.stufen124_erhaltung r masse _).1, (Verteilung122.stufen124_erhaltung r masse _).2,
    (Verteilung122.stufen124_je r masse _).1, (Verteilung122.stufen124_je r masse _).2⟩

/-- **§ 286 Abs 2 bis 4 (Beispiele, Rundung abwärts):** Masse 1 000 Euro; Z 1: 50 und 30 Euro, Z 2: 100 Euro, Z 3 erste Stufe 10 Euro Zinsen und 500 Euro Kapital, zweite Stufe (gleicher Rang) 400 und 200 Euro. Z 1, Z 2 und die erste Stufe ganz, die zweite nach dem Verhältnis (206,66 und 103,33 Euro), kein Rest. Bei 2 000 Euro alles und 710 Euro Rest; bei 60 Euro nur Z 1 nach dem Verhältnis. -/
theorem verteilung286_beispiele :
    verteilung286 .abwaerts 100000 [5000, 3000] [10000] [[⟨1000, 50000⟩], [⟨0, 40000⟩, ⟨0, 20000⟩]] =
      ([[5000, 3000], [10000], [51000], [20666, 10333]], 0) ∧
    verteilung286 .abwaerts 200000 [5000, 3000] [10000] [[⟨1000, 50000⟩], [⟨0, 40000⟩, ⟨0, 20000⟩]] =
      ([[5000, 3000], [10000], [51000], [40000, 20000]], 71000) ∧
    verteilung286 .abwaerts 6000 [5000, 3000] [10000] [[⟨1000, 50000⟩]] = ([[3750, 2250], [0], [0]], 0) := by
  decide

/-- **§ 286a (Beispiele):** Anmerkung nach Mitteilung, Mitteilung bei gerichtlichem Pfandrecht; Anfrage nur auf dem Weg der Übergabe; Berücksichtigung nur auf Anmelden; Erlag bei Gericht bei gerichtlichem Pfandrecht. -/
theorem register286a_beispiele :
    register286a true false = (.besteht, .nichtGeregelt) ∧ register286a false true = (.nichtGeregelt, .besteht) ∧
    anfrage286a .uebergabe283 = .besteht ∧ anfrage286a .verteilung285 = .nichtGeregelt ∧
    anmeldung286a false = .ausgeschlossen ∧ anmeldung286a true = .nichtGeregelt ∧
    erlag286a true = .besteht ∧ erlag286a false = .nichtGeregelt := by
  decide

/-- **§ 286a Abs 3 Satz 3 und Abs 5 Satz 4 (Fristende auf einem Feiertag):** Zustellung der Anfrage am 24. 11. 2026: die 14 Tage enden rechnerisch am Feiertag 8. 12., verschoben auf den 9. 12.; am 8. und 9. 12. darf noch nicht nach Satz 3 ausgefolgt werden (nicht geregelt), ab 10. 12. ja; nach einer Äußerung am 7. 12. nicht nach Satz 3. Bei der Verwendung durch die Behörde nach Abs 5 bleibt das Ende offen (am 8. 12. nicht geregelt, am 9. 12. offen, am 10. 12. ja); eine Antwort vor der Anfrage: `none`. -/
theorem ausfolgung286a_feiertag :
    ausfolgung286a kalender2026 (kt 2026 11 24) none (kt 2026 12 8) = some .nichtGeregelt ∧
    ausfolgung286a kalender2026 (kt 2026 11 24) none (kt 2026 12 9) = some .nichtGeregelt ∧
    ausfolgung286a kalender2026 (kt 2026 11 24) none (kt 2026 12 10) = some .besteht ∧
    ausfolgung286a kalender2026 (kt 2026 11 24) (some (kt 2026 12 7)) (kt 2026 12 20) = some .nichtGeregelt ∧
    ausfolgung286a kalender2026 (kt 2026 11 24) (some (kt 2026 12 15)) (kt 2026 12 20) = some .besteht ∧
    verwendung286a kalender2026 (kt 2026 11 24) none (kt 2026 12 8) = some .nichtGeregelt ∧
    verwendung286a kalender2026 (kt 2026 11 24) none (kt 2026 12 9) = some .offen ∧
    verwendung286a kalender2026 (kt 2026 11 24) none (kt 2026 12 10) = some .besteht ∧
    verwendung286a kalender2026 (kt 2026 11 24) (some (kt 2026 12 1)) (kt 2026 12 10) = some .nichtGeregelt ∧
    verwendung286a kalender2026 (kt 2026 11 24) (some (kt 2026 11 23)) (kt 2026 12 10) = none := by
  decide

/-- **§ 286a Abs 3 Satz 3, Ende an einem Werktag:** Zustellung am Mittwoch, 25. 11. 2026: vierzehn Tage enden am Mittwoch, 9. 12.; ab 10. 12. kann ausgefolgt werden. Bindet die Länge der Frist. -/
theorem ausfolgung286a_werktag :
    ausfolgung286a kalender2026 (kt 2026 11 25) none (kt 2026 12 9) = some .nichtGeregelt ∧
    ausfolgung286a kalender2026 (kt 2026 11 25) none (kt 2026 12 10) = some .besteht := by
  decide

/-- **§ 286a Abs 3, Ende am Karfreitag:** Zustellung am 20. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Ohne Äußerung am 7. 4. noch keine Ausfolgung. -/
theorem ausfolgung286a_karfreitag :
    ausfolgung286a kalender2026 (kt 2026 3 20) none (kt 2026 4 7) = some .nichtGeregelt := by
  decide +kernel

/-- **§ 287 (Beispiele):** Angabe im Verteilungsbeschluss, außer die Verfügungen werden gesondert getroffen; Ausfolgung nach Rechtskraft, davor offen. -/
theorem ausfolgung287_beispiele :
    angabe287 false = .besteht ∧ angabe287 true = .nichtGeregelt ∧
    ausfolgung287 true = .besteht ∧ ausfolgung287 false = .offen := by
  decide

/-- **§ 288 Satz 1 (Beispiele):** Bei Gegenständen mit Börsenpreis und Wertpapieren (§ 268) und bei sonst angeordnetem Freihandverkauf gelten §§ 283 bis 287 sinngemäß; bei einem anderen Gegenstand ohne Freihandverkauf sagt § 288 nichts. -/
theorem verweis288_beispiele :
    verweis288 .boersenpreis false = .besteht ∧ verweis288 (.wertpapier true false) false = .besteht ∧
    verweis288 .andere true = .besteht ∧ verweis288 .andere false = .nichtGeregelt := by
  decide

/-- **§ 288 Satz 3 (für alle Lesarten und Tage):** Bis zum 28. Tag nach dem Beginn darf dem Verpflichteten nichts ausgefolgt werden, in jeder Lesart. -/
theorem sperre288_bis_ende (l : Lesart288) (k : Fristkalender) (verkauf beendigung tag : KalenderTag)
    (h : tag.val.toTag ≤ (beginn288 l verkauf beendigung).val.toTag + 28) :
    sperre288 l k verkauf beendigung tag = .ausgeschlossen := by
  unfold sperre288 Saeumnis55a.fristEnde56 Fristart78.ende78
  have h2 := Grundlagen.Fristende.ende_frueh_nie_frueher .zpo126 k ((beginn288 l verkauf beendigung).val.toTag + 28)
  rw [Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh]
  · rfl
  · exact Nat.le_trans h h2

/-- **§ 288 Satz 2 und 3 (Fristende auf einem Feiertag, je Lesart):** Verkauf aus freier Hand am 10. 11. 2026, Beendigung am 30. 11.: ab dem Verkauf endet die Frist am Feiertag 8. 12., verschoben auf den 9. 12.; am 8. und 9. 12. gesperrt, am 10. 12. frei; ab der Beendigung am 10. 12. noch gesperrt. Ein am 10. 12. ohne Antrag verlangter Ersatz: ab dem Verkauf erloschen (ausgeschlossen), ab der Beendigung nach § 74 zu ersetzen. -/
theorem sperre288_feiertag :
    sperre288 .verkauf kalender2026 (kt 2026 11 10) (kt 2026 11 30) (kt 2026 12 8) = .ausgeschlossen ∧
    sperre288 .verkauf kalender2026 (kt 2026 11 10) (kt 2026 11 30) (kt 2026 12 9) = .ausgeschlossen ∧
    sperre288 .verkauf kalender2026 (kt 2026 11 10) (kt 2026 11 30) (kt 2026 12 10) = .nichtGeregelt ∧
    sperre288 .beendigung kalender2026 (kt 2026 11 10) (kt 2026 11 30) (kt 2026 12 10) = .ausgeschlossen ∧
    ersatz288 .verkauf kalender2026 (kt 2026 11 10) (kt 2026 11 30) none (kt 2026 12 10) true
      (Kosten74.musterPosten74 .ja .ja) = some .ausgeschlossen ∧
    ersatz288 .beendigung kalender2026 (kt 2026 11 10) (kt 2026 11 30) none (kt 2026 12 10) true
      (Kosten74.musterPosten74 .ja .ja) = some .besteht ∧
    ersatz288 .verkauf kalender2026 (kt 2026 11 10) (kt 2026 11 30) (some (kt 2026 12 1)) (kt 2026 12 10) true
      (Kosten74.musterPosten74 .ja .ja) = some .besteht := by
  decide

/-- **§ 288 Satz 3, Ende an einem Werktag:** Verkauf am Mittwoch, 11. 11. 2026: die vier Wochen enden am Mittwoch, 9. 12.; am 9. 12. gesperrt, am 10. 12. frei. Bindet die Länge der Frist. -/
theorem sperre288_werktag :
    sperre288 .verkauf kalender2026 (kt 2026 11 11) (kt 2026 11 30) (kt 2026 12 9) = .ausgeschlossen ∧
    sperre288 .verkauf kalender2026 (kt 2026 11 11) (kt 2026 11 30) (kt 2026 12 10) = .nichtGeregelt := by
  decide +kernel

/-- **§ 288 Satz 3, Ende am Karfreitag:** Verkauf am 6. 3. 2026: die vier Wochen enden rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Am 7. 4. noch gesperrt. -/
theorem sperre288_karfreitag :
    sperre288 .verkauf kalender2026 (kt 2026 3 6) (kt 2026 3 20) (kt 2026 4 7) = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.EO.Erloes282b
