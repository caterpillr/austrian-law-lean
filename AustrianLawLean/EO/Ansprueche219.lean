import AustrianLawLean.EO.Verteilung209
import AustrianLawLean.ZPO.Kostenzinsen54a

/-!
# Renten, bedingte Forderungen, Simultanhypothek und Übernahme bei der Meistbotsverteilung (§§ 219 bis 223 EO)

Wie die nach §§ 216 bis 218 (`Rang215`) zugewiesenen Beträge an pfandrechtlich sichergestellte Forderungen berichtigt werden: Renten über ein zinstragend angelegtes Deckungskapital (§ 219), Forderungen unter auflösender oder aufschiebender Bedingung (§§ 220, 221), Simultanhypotheken mit verhältnismäßigem Beitrag der Massen und Ersatz der Nachstehenden (§ 222) und alle anderen Forderungen bar oder durch Übernahme (§ 223). Die Zuweisung selbst kommt aus `Rang215.verteilung216`; frei werdende Beträge laufen wie § 218 und § 124 über `Verteilung122.stufen124` und `Verteilung122.rest126`, der Beitrag der Massen nach § 222 Abs 2 wie § 125 Abs 2 über `Verteilung122.tilgungNach125`. Der gemeinsame Typ `Zuweisung219` (bar, angelegt, übernommen) ist für den Verteilungsbeschluss (§ 229) gedacht.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 219 (`NOR40237100`), § 220 (`NOR40237101`), § 221 (`NOR40237102`), § 222 (`NOR40237103`), § 223 (`NOR40237104`).

Frühere Fassungen, nur für die Einordnung der Rechtsprechung gelesen (gleiche Gesetzesnummer): §§ 219 bis 223 vom 1. 10. 2000 bis 30. 6. 2021 (`NOR40009587`, `NOR40009588`, `NOR40009589`, `NOR40009590`, `NOR40009591`), §§ 219 bis 221 und 223 vom 1. 8. 1989 bis 30. 9. 2000 (`NOR12021142`, `NOR12021143`, `NOR12021144`, `NOR12021146`), § 222 vom 1. 7. 1992 bis 30. 9. 2000 (`NOR12021145`; eine ältere Fassung führt das RIS nicht). §§ 219 bis 222 lauten in allen diesen Fassungen bis auf die Schreibweise wie heute, ebenso § 223 seit 1. 10. 2000; bis 30. 9. 2000 war nach § 223 Abs 1 die Übernahme die Regel und die Barzahlung auf Begehren (Zitat unten). Die Nummern haben sich mit BGBl. I Nr. 86/2021 nicht geändert.

Fremde Norm (Eingabe, nicht gerechnet): der gesetzliche Zinssatz nach § 1000 ABGB (Gesetzesnummer 10001622, `NOR40117762`) in `zinsen223`.

Zitate:
* **§ 219 EO:**
  * § 219 Abs 1: „Pfandrechtlich sichergestellte Ansprüche auf jährliche Renten, Unterhaltsgelder und andere wiederkehrende Zahlungen werden aus der Verteilungsmasse in der Art berichtigt, dass zunächst die bis zum Tag der Erteilung des Zuschlages rückständigen Leistungen (§§ 216 und 217) bezahlt und sodann das Kapital, das erforderlich ist, um die vom Tag der Erteilung des Zuschlages an verfallenden Leistungen aus seinen Zinsen zu berichtigen, zinstragend angelegt wird.“
  * § 219 Abs 2: „Das durch Erlöschen des Bezugsrechtes frei werdende Kapital ist, soweit tunlich, schon im Voraus nach Maßgabe der Priorität ihrer Ansprüche den Berechtigten, deren Ansprüche aus der Verteilungsmasse nicht mehr voll zum Zug gelangen, und in Ermanglung solcher dem Verpflichteten zu überweisen.“
* **§ 220 EO:**
  * § 220 Abs 1: „Pfandrechtlich sichergestellte Forderungen unter auflösender Bedingung sind durch Zuweisung des nach §§ 216 und 217 auf die Forderung entfallenden Barbetrages zu berichtigen; der Gläubiger hat die Rückleistung des Empfangenen für den Fall des Eintrittes der Bedingung sicherzustellen.“
  * § 220 Abs 2 Satz 1: „Wird die Sicherstellung verweigert, so ist der zur Berichtigung erforderliche Betrag für die Zeit, bis der Nichteintritt der Bedingung gewiss ist, zinstragend anzulegen.“
  * § 220 Abs 2 Satz 2: „Die bis dahin laufenden Zinsen sind dem bedingt berechtigten Gläubiger als Ersatz der ihm vertragsmäßig gebührenden Zinsen, wenn aber die Forderung eine unverzinsliche ist, den aus der Verteilungsmasse nicht mehr voll zum Zug gelangenden Berechtigten nach der Rangordnung ihrer Ansprüche oder mangels solcher dem Verpflichteten zuzuweisen.“
  * § 220 Abs 2 Satz 3: „Die Sicherstellung gilt als verweigert, wenn sich der Gläubiger nicht spätestens bei der letzten Verteilungstagsatzung zu deren Leistung bereit erklärt oder wenn er die rechtzeitig angebotene Sicherheit vor Rechtskraft des Verteilungsbeschlusses nicht leistet.“
  * § 220 Abs 3: „In beiden Fällen ist bei der Verteilung auf das Eintreten der Bedingung im Sinne des § 219 Abs. 2, entsprechend Bedacht zu nehmen.“
  * § 220 Abs 4: „Forderungen, hinsichtlich deren im öffentlichen Buch eine Streitanmerkung oder die Anmerkung der Löschungsklage eingetragen ist, sind wie Forderungen unter auflösender Bedingung zu behandeln.“
* **§ 221 EO:**
  * § 221 Abs 1: „Die Beträge, welche aus der Verteilungsmasse nach barer Berichtigung der dem Gläubiger nach §§ 216 und 217 zukommenden Nebengebühren auf pfandrechtlich sichergestellte Forderungen unter aufschiebender Bedingung entfallen, sind für die Zeit bis zum Eintritt der Bedingung zinstragend anzulegen.“
  * § 221 Abs 2 Satz 1: „Die Zinsen sind dem bedingt berechtigten Gläubiger, wenn diesem aber der Zinsenbezug nicht gebührt, den im § 220 Abs. 2, genannten Personen zuzuweisen.“
  * § 221 Abs 2 Satz 2: „Für die Verwendung des frei werdenden Kapitals gelten die Vorschriften des § 219 Abs. 2.“
* **§ 222 EO:**
  * § 222 Abs 1: „Forderungen, für die eine Simultanhypothek bestellt ist, sind durch Barzahlung aus der Verteilungsmasse zu berichtigen (§§ 216 und 217).“
  * § 222 Abs 2: „Werden sämtliche für die Forderung ungeteilt haftenden Liegenschaften versteigert, so haben die einzelnen Verteilungsmassen zur Befriedigung der Forderung mit jener Teilsumme beizutragen, die sich zur Forderung einschließlich ihrer Nebengebühren verhält, wie der bei jeder einzelnen Liegenschaft nach Berichtigung der vorausgehenden Ansprüche erübrigende Rest der Verteilungsmasse zur Summe aller dieser Reste.“
  * § 222 Abs 3: „Fordert der Gläubiger die Bezahlung in einem anderen Verhältnis, so können die nachstehenden Berechtigten, die infolge dessen weniger erhalten, als wenn der Gläubiger seine Befriedigung gemäß Abs. 2 aus allen versteigerten Liegenschaften genommen hätte, begehren, dass aus den einzelnen Verteilungsmassen der Betrag, welcher nach der in Abs. 2 vorgesehenen Verteilung auf die ungeteilt haftende Forderung entfallen wäre, insoweit an sie abgeführt werde, als dies zur Deckung ihres Ausfalles notwendig ist.“
  * § 222 Abs 4 Satz 1: „Wenn nicht sämtliche mitverhafteten Liegenschaften zur Versteigerung gelangen, sind der Berechnung des den nachstehenden Berechtigten gebührenden Ersatzes anstelle der Restbeträge der einzelnen Verteilungsmassen die Einheitswerte sämtlicher ungeteilt haftender Liegenschaften zugrunde zu legen.“
  * § 222 Abs 4 Satz 2: „Die Finanzbehörden sind zur Auskunft über die Einheitswerte verpflichtet.“
  * § 222 Abs 4 Satz 3: „Der Ersatzanspruch der nachstehenden Berechtigten ist in diesem Fall zu deren Gunsten auf den nicht versteigerten, mitverhafteten Liegenschaften in der Rangordnung der ganz oder teilweise getilgten und gleichzeitig zu löschenden Forderung des befriedigten Simultanpfandgläubigers einzuverleiben.“
  * § 222 Abs 4 Satz 4: „Diese Einverleibung ist vom Gericht auf Antrag zu verfügen.“
* **§ 223 EO:**
  * § 223 Abs 1 Satz 1: „Auch alle anderen pfandrechtlich sichergestellten Forderungen, einschließlich der pfandrechtlich sichergestellten Steuern- und Gebührenforderungen sind durch Barzahlung zu berichtigen.“
  * § 223 Abs 1 Satz 2: „Der Gläubiger kann sich aber noch in der Verteilungstagsatzung mit der Übernahme der Schuld in Anrechnung auf das Meistbot durch den Ersteher und der Befreiung des früheren Schuldners einverstanden erklären.“
  * § 223 Abs 2: „Bei Berichtigung von pfandrechtlich sichergestellten Forderungen durch Übernahme sind lediglich die bis zum Tag der Erteilung des Zuschlages rückständigen Zinsen, sowie die sonstigen Nebengebühren (§§ 216 und 217) durch Barzahlung aus der Verteilungsmasse zu berichtigen.“
  * § 223 Abs 3 Satz 1: „Bei Berichtigung von unverzinslichen betagten Forderungen durch Barzahlung ist der aus der Verteilungsmasse auf die Forderung entfallende Betrag für die Zeit bis zum Eintritt der Fälligkeit zinstragend anzulegen.“
  * § 223 Abs 3 Satz 2: „Die bis zum Fälligkeitstag laufenden Zinsen sind den aus der Verteilungsmasse nicht mehr voll zum Zug gelangenden Berechtigten nach der Rangordnung ihrer Ansprüche, mangels solcher Berechtigter aber dem Verpflichteten zuzuweisen.“
  * § 223 Abs 4 Satz 1: „Für unverzinsliche betagte Forderungen, die in Anrechnung auf das Meistbot übernommen werden, hat der Ersteher vom Tag der Erteilung des Zuschlages bis zum Eintritt der Fälligkeit Zinsen in der Höhe der gesetzlichen Zinsen zu entrichten.“
  * § 223 Abs 4 Satz 2: „Diese Zinsen sind nach den Bestimmungen des vorhergehenden Absatzes zu verwenden.“
* **Frühere Fassung:**
  * § 223 Abs 1 idF bis 30. 9. 2000 (`NOR12021146`): „Alle anderen pfandrechtlich sichergestellten Forderungen, einschließlich der pfandrechtlich sichergestellten Steuern- und Gebürenforderungen sind, wenn nicht ihre Barzahlung spätestens acht Tage vor dem Versteigerungstermine begehrt wurde, durch Übernahme der Schuld in Anrechnung auf das Meistbot zu berichtigen. Gläubiger, die rechtzeitig die Barzahlung begehrten, können von diesem Begehren während der Vertheilungstagsatzung zurücktreten und sich mit der Übernahme der Schuld durch den Ersteher und der Befreiung ihres früheren Schuldners einverstanden erklären.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 219 (10 Treffer), § 220 (7 Treffer), § 221 (4 Treffer), § 222 (68 Treffer, nur die ersten zehn gelesen), § 223 (8 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 219, OGH **RS0003422** (`ECLI:AT:OGH0002:1983:RS0003422`, 3Ob186/82; 3Ob59/84; 3Ob144/07h; 2007-08-16): »Der Ersteher hat dem aus einem einverleibten Ausgedinge Berechtigten die zustehenden Leistungen zu erbringen und wird durch die Zinsen entschädigt; er ist daher anders als bei einer Verpflichtung zur Erbringung wiederkehrender Zahlungen nach § 219 Abs 1 EO nicht mit dem Erlag des Meistbotes von jeder witeren Verpflichtung gegenüber dem Berechtigten frei.« Einordnung: Abgrenzung zum Ausgedinge (§ 226), dort zu modellieren (`Dienstbarkeit224`); bestätigt, dass § 219 Abs 1 nur wiederkehrende Zahlungen erfasst (`Forderung219.rente`).
* § 219, OGH **RS0114039** (`ECLI:AT:OGH0002:2000:RS0114039`, 3Ob217/99d; 2000-05-24): »Zur Frage, was mit den Zinsen des Deckungskapitals (und den Ergänzungsbeträgen nach § 226 Abs 2 EO, die notwendig sind, wenn das Meistbot das erforderliche Deckungskapital nicht erreicht hat) zu geschehen hat: Für die Zeit nach Abdeckung des vorrangig angemeldeten Kapitals der führenden betreibenden Partei stehen die laufenden Gegenwerte für das Ausgedinge auf dessen Dauer der führenden betreibenden Partei als Ersteherin zu. Erst nach Beendigung des Ausgedinges wird ein allenfalls noch vorhandenes Deckungskapital frei. Sollte nach Erlöschen des Ausgedingerechtes noch Kapital vorhanden sein, wird diesbezüglich eine Nachtragsverteilung stattzufinden haben.« Einordnung: Betrifft die Zinsen des Deckungskapitals eines Ausgedinges und § 226 Abs 2; gehört zu `Dienstbarkeit224`.
* § 219, OGH **RS0003357** (`ECLI:AT:OGH0002:1984:RS0003357`, 3Ob7/84; 1984-07-04): »Erwirbt der Rentenbezugsberechtigte die Pfandliegenschaft durch Zuschlag, erlischt - auch bei vereinbarter Berichtigung durch Übernahme - das Bezugsrecht nicht. Nur soweit ein Abfindungsbetrag übernommen wird, ist die Forderung durch Vereinigung von Gläubiger und Schuldner erloschen, nicht aber vor der Zuweisung aus der Verteilungsmasse.« Einordnung: Rentenberechtigter als Ersteher, Erlöschen durch Vereinigung; nicht modelliert (keine Stelle der §§ 219 bis 223 regelt es).
* §§ 219 und 221, OGH **RS0003333** (`ECLI:AT:OGH0002:1984:RS0003333`, 3Ob7/84; 1984-07-04): »Die Regelung des § 219 EO, die den nachfolgenden Berechtigten zunächst einen hohen Kapitalbetrag entzieht, führt dazu, daß das Deckungskapital auf Jahre gebunden ist. Es ist deshalb vorteilhaft, daß sich die Berechtigten dahin einigen, daß dem Rentenbezugsberechtigten eine Kapitalabfindung geleistet wird und er auf sein Bezugsrecht verzichtet (§ 211 Abs 2 EO). Dieses Vorgehen setzt aber die Zustimmung aller Betroffenen voraus (§ 214 Abs 2 EO). Nur dann kann dem Berechtigten ein Kapitalbetrag ausgefolgt werden.« Einordnung: Deckt sich mit § 219 Abs 1 und § 214 Abs 2; gerechnet in `abfindung219` (`abfindung219_beispiele`).
* § 219, OGH **RS0003025** (`ECLI:AT:OGH0002:1982:RS0003025`, 3Ob63/81 (3Ob 64/81); 1982-01-27): »Wenn ein Zuweisungsgläubiger einen ihm im Verteilungsbeschluß zugewiesenen Betrag "freigibt", sind solche freigegebene Zuweisungsbeträge in Abänderung des - wenn auch rechtskräftig gewordenen Verteilungsbeschlusses - neuerlich zu verteilen. Ist bei der Verteilungstagsatzung niemand erschienen, so ist die Verteilung des freigewordenen Betrages grundsätzlich ohne Anberaumung einer neuerlichen Verteilungstagsatzung vorzunehmen. Nur dann, wenn über den freigewordenen Betrag bzw. über den diesem entsprechenden Teil des Meistbotes in der Verteilungstagsatzung verhandelt wurde, ist überhaupt eine neuerliche Verteilungstagsatzung vor Entscheidung über die Zuweisung des freigewordenen Betrages durzuführen. Der Umstand, daß das Gericht dennoch eine Verteilungstagsatzung anberaumt und zu dieser alle Buchberechtigten lädt und daß vor dieser Tagsatzung nachträglich eine (weitere) Forderungsanmeldung eingebracht wurde, kann nicht dazu führen, daß diese erst nachträglich angemeldete Forderung nunmehr berücksichtigt wird.« Einordnung: Neuerliche Verteilung freigegebener Beträge (Verfahren der Nachtragsverteilung); nicht modelliert.
* § 219, OGH **RS0002897** (`ECLI:AT:OGH0002:1977:RS0002897`, 3Ob60/77; 1977-06-07): »Unter Deckungskapital wird jenes Kapital verstanden, welches erforderlich ist, um pfandrechtlich sichergestellte Ansprüche auf Renten (und andere in der genannten Gesetzesstelle angeführte wiederkehrende Zahlungen) aus seinen Zinsen zu berichtigen, während unter "Entschädigungsanspruch" jener Anspruch zu verstehen ist, den der dinglich Berechtigte bei den in § 211 Abs 1 EO angeführten Rechten durch Anmeldung geltend machen kann.« Einordnung: Deckt sich mit § 219 Abs 1 (Quelle); gerechnet in `deckungskapital219`.
* § 219, OGH **RS0003360** (`ECLI:AT:OGH0002:1976:RS0003360`, 3Ob82/76; 1976-08-31): »Trotz unzureichendem Deckungskapital besteht bei einem Anspruch auf pfandrechtlich sichergestellte wiederkehrende Zahlungen die Möglichkeit einer vollständigen Deckung dieses Anspruches durch Kapital zuzüglich der Erlagszinsen, weil zur Bestreitung derartiger wiederkehrender Zahlungen bei unzureichendem Deckungskapital neben den Erlagszinsen auch das Kapital heranzuziehen ist.« Einordnung: Ergänzung zu § 219 Abs 1; Spannung ‚Unzureichendes Deckungskapital‘, `kapitalNach219`.
* § 219, OGH **RS0003201** (`ECLI:AT:OGH0002:1975:RS0003201`, 3Ob189/75; 1975-10-14): »Wird eine durch eine Kredit- oder Kautionshypothek sichergestellte Forderung durch Barzahlung berichtigt, obwohl sie nicht bescheinigt ist (§ 210 EO) steht das Rekursrecht auch den Berechtigten zu, die zur Teilnahme an der Nachtragsverteilung des richtigerweise zinstragend anzulegenden Barbetrages berechtigt sind. In einem solchen Fall ist es nicht unbedingt erforderlich, daß der Rekurrent im Verteilungsbeschluß zum Zuge kommt oder bei der Nachtragsverteilung sicher zum Zuge kommen wird.« Einordnung: Rekursrecht bei Barzahlung einer nicht bescheinigten Kredit- oder Kautionshypothek (§§ 210, 224); nicht modelliert (Rechtsmittel).
* § 219, OGH **RS0003366** (`ECLI:AT:OGH0002:1969:RS0003366`, 3Ob66/69; 1969-06-25): »Wurde eine Leibrente zu Unrecht aus der Konkursmasse statt aus der Sondermasse (= mit der Leibrente belastete versteigerte Liegenschaft) bezahlt, so können die nachfolgenden Buchberechtigten hiedurch nicht begünstigt werden, sondern es sind die betreffenden für die Rente bezahlten Beträge der Masse zu Gunsten der Massegläubiger zuzuweisen.« Einordnung: Leibrente aus der Konkursmasse; nicht einschlägig (Insolvenzverfahren).
* § 219, OGH **RS0003363** (`ECLI:AT:OGH0002:1954:RS0003363`, 2Ob489/54; 1954-07-01): »In den Versteigerungsbedingungen kann nicht bestimmt werden, daß die Forderung aus einem Leibrentenvertrage vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen ist.« Einordnung: Versteigerungsbedingungen (§ 146); nicht modelliert, bestätigt nur die Anrechnung auf das Meistbot.
* § 220, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Eignung der Sicherheit nach § 220 Abs 1; die Eignung ist Wertungseingabe von `verweigert220`.
* § 220, OGH **RS0112358** (`ECLI:AT:OGH0002:1999:RS0112358`, 3Ob258/97f; 1999-08-25): »Der Anspruch des Verpflichteten auf Zuweisung eines allfälligen Meistbotsrest stellt eine Forderung dar, die Ausfluß aus dessen vormaligem Eigentumsrecht an der versteigerten Liegenschaft ist. Wenn daher beim Eigentumsrecht der Verpflichteten die Löschungsklage angemerkt war, bedeutet dies nach Ansicht des erkennenden Senates bei extensiver Wortinterpretation des § 220 Abs 4 EO, daß nach dessen äußerst möglichem Wortsinn - ... Forderungen, hinsichtlich deren ... - auch der Anspruch des Verpflichteten auf Zuweisung eines allfälligen Meistbotrest eine Forderung im Sinne des § 220 Abs 4 EO ist, hinsichtlich derer - hier: beim Eigentumsrecht der Verpflichteten - die Löschungsklage angemerkt ist. Die Anmerkung der Löschungsklage ist sohin bei extensiver Wortinterpretation des § 220 Abs 4 EO auch unter diese Bestimmung zu subsumieren.« Einordnung: Ergänzung zu § 220 Abs 4; Spannung ‚Meistbotsrest bei Löschungsklage am Eigentum‘, `wieAufloesendNach220`.
* § 220, OGH **RS0013500** (`ECLI:AT:OGH0002:1993:RS0013500`, 3Ob128/93 (3Ob129/93); 1993-10-20): »Ein Auftrag zu einer Sicherstellung, die der Gläubiger bereits verweigert hat, ist nicht zu erteilen.« Einordnung: Folge der Verweigerung nach § 220 Abs 2 Satz 3 (kein neuer Auftrag); bestätigt, dass `verweigert220` nach einer Verweigerung nicht mehr `offen` gibt.
* § 220, OGH **RS0003434** (`ECLI:AT:OGH0002:1980:RS0003434`, 3Ob163/79; 1980-06-04): »Im Falle der bücherlichen Anmerkung der Anfechtungsklage kann § 220 Abs 4 EO nicht angewendet werden, wenn der Anfechtungsgegner als betreibender Gläubiger einschreitet und dem Verpflichteten daher der Widerspruch gegen die Berücksichtigung der angefochtenen Forderung und die Gültigkeit des Pfandrechtes versagt ist.« Einordnung: Einschränkung zu § 220 Abs 4; Spannung ‚Anmerkung der Anfechtungsklage‘, `wieAufloesendNach220`.
* § 220, OGH **RS0003431** (`ECLI:AT:OGH0002:1976:RS0003431`, 3Ob126/76; 1976-11-09): »In einem Widerspruch gegen die Berücksichtigung einer Forderung, die richtig nicht als unbedingte, sondern als auflösend bedingte Forderung zu behandeln wäre, liegt auch der Widerspruch dagegen, daß diese Forderung nicht als bedingte behandelt wurde. Ergibt sich, daß die Forderung deren Berücksichtigugn mit Widerspruch bekämpft wird, zwar nicht erloschen aber weiterhin im Verteilungsverfahren als auflösend bedingt hätte behandelt werden müssen, so ist dem Widerspruch teilweise stattzugeben und über den bestrittenen Anspruch gem § 233 Abs 1 EO iS der Verteilungsgrundsätze des § 220 EO zu entscheiden.« Einordnung: Widerspruch und Entscheidung nach § 233 (Teil-Agent B, `Verteilungsbeschluss229`); hier nicht modelliert.
* §§ 220 und 221, OGH **RS0003427** (`ECLI:AT:OGH0002:1956:RS0003427`, 3Ob610/56; 1956-12-19): »Aufschiebend bedingte Forderungen sind für den Fall des Eintrittes der Bedingung sicherzustellen und geben eine Anspruch auf das Meistbot.« Einordnung: Deckt sich mit § 221 Abs 1 (Anlage, Anspruch auf das Meistbot); gerechnet in `behandlung219` (`Forderung219.aufschiebend`).
* § 220, OGH **RS0002984** (`ECLI:AT:OGH0002:1938:RS0002984`, 2Ob294/38; 1938-04-27): »Die Anmerkung der Anfechtungsklage bei einer Hypothek bewirkt, daß der auf die Hypothek entfallende Anteil aus dem Meistbot grundsätzlich (§ 214 Abs 2 EO) bar zuzuweisen ist (§ 220 Abs 1 und 4 EO). Die Anmerkung der Anfechtungsklage hindert aber den Hypothekargläubiger nicht an der Erklärung, mit der Übernahme der Hypothek durch den Ersteher einverstanden zu sein.« Einordnung: Ergänzung zu § 220 Abs 4; Spannung ‚Anmerkung der Anfechtungsklage‘, `wieAufloesendNach220`; die Übernahme bleibt nach § 223 Abs 1 Satz 2 möglich (`uebernahme223`).
* § 221, OGH **RS0119796** (`ECLI:AT:OGH0002:2005:RS0119796`, 3Ob96/04w; 2005-01-26): »Zur Frage der Berücksichtigung von Forderungen (Steuern und öffentliche Abgaben), für die gemäß §38 lit. c GBG ein Pfandrecht vorgemerkt ist, im Meistbotsverteilungsverfahren: Da hier eine Rechtfertigung durch Klage nicht in Betracht kommt, ist dieses Pfandrecht stets als solches für eine aufschiebend bedingte Forderung gemäß §221 EO zu behandeln, es sei denn, dass spätestens in der Verteilungstagsatzung ein Rückstandsausweis vorgelegt wird, in welchem Fall die Forderung sofort zu berichtigen ist (ZBl1936/318 = RZ1936, 175; Angst aaO §228 Rz6). Da es nicht Aufgabe des Exekutionsgerichts sein kann, im Interesse der übrigen Gläubiger der Behörde im Meistbotsverteilungsbeschluss aufzutragen, binnen einer bestimmten Frist den Abgabenbescheid dem Gericht vorzulegen, ist die durch das gemäß §38 lit. c GBG vorgemerkte Pfandrecht gesicherte Forderung zuzuweisen, der zugewiesene Betrag jedoch zufolge § 221 Abs 1 EO dem Gläubiger nicht auszufolgen, sondern zinstragend anzulegen.« Einordnung: Vorgemerktes Abgabenpfandrecht wie aufschiebend bedingt (§ 221); gehört zu § 228 und wird in `Dienstbarkeit224` modelliert; hier `Forderung219.aufschiebend`.
* § 221, OGH **RS0032989** (`ECLI:AT:OGH0002:1994:RS0032989`, 3Ob15/94; 1994-11-09): »Eine nach § 98 VersVG verbotene Abtretung ist zwar nur den privilegierten Personen gegenüber wirksam, die Unpfändbarkeit der Entschädigungsforderung nach dem 3.Satz dieser Bestimmung kann aber auch der aus dem Versicherungsvertrag Begünstigte geltend machen. Unpfändbar wird die Entschädigungsforderung aber erst dann, wenn die Wiederherstellung des versicherten Gebäudes durch die begünstigten Personen gesichert ist. Ist der Versicherer vor diesem Zeitpunkt zur Zahlung bereit, hat er den Entschädigungsbetrag gemäß § 307 EO zu hinterlegen. Bei der Verteilung der Forderung ist dann § 221 EO sinngemäß anzuwenden.« Einordnung: Sinngemäße Anwendung des § 221 auf die Verteilung einer hinterlegten Versicherungsentschädigung; nicht modelliert (Forderungsexekution).
* § 222, OGH **RS0003455** (`ECLI:AT:OGH0002:1986:RS0003455`, 3Ob123/85; 3Ob109/98w; 3Ob134/99y; 3Ob234/06t; 3Ob17/07g; 6Ob111/10g; 5Ob234/22f; 5Ob151/25d; 17Ob2/26g; 2026-07-06): »Wenn dem Gläubiger für dieselbe Forderung mehrere Sicherheiten zustehen, haftet grundsätzlich jede Sicherheit für die ganze Forderung und der Gläubiger kann frei entscheiden, welche Sicherheit er zunächst in Anspruch nimmt oder ob er etwa mehrere Sicherheiten gleichzeitig durchsetzen will.« Einordnung: Freie Wahl des Simultangläubigers; deckt sich mit § 222 Abs 3 (‚in einem anderen Verhältnis‘); die genommenen Beträge sind Eingabe von `ersatz222`.
* § 222, OGH **RS0003608** (`ECLI:AT:OGH0002:1973:RS0003608`, 3Ob217/73; 3Ob523/76; 3Ob136/79; 3Ob12/84; 3Ob40/84; 3Ob101/88; 8Ob51/24v; 2024-08-26): »Ersatzansprüche gem § 222 Abs 3 und 4 EO müssen spätestens in der Verteilungstagsatzung erhoben werden (Heller-Berger-Stix S 1521, 1524).« Einordnung: Ergänzung zu § 222 Abs 3 und 4 (Frist); Spannung ‚Ersatzanspruch spätestens in der Verteilungstagsatzung‘, `ersatzanspruchNach222`.
* § 222, OGH **RS0003511** (`ECLI:AT:OGH0002:1961:RS0003511`, 3Ob269/61; 3Ob164/63 (3Ob165/63); 3Ob124/87; 3Ob172/02v; 3Ob91/24i; 2024-07-03): »Ersatzanspruch des nachfolgenden Simultanpfandgläubigers (Vgl auch SZ 11/163, 15/95, 19/48). Die Eintragung einer Ersatzhypothek setzt die gleichzeitige zumindest teilweise Löschung des Simultanpfandrechtes von den nicht versteigerten Liegenschaften, auf die die Ersatzhypothek eingetragen werden soll, voraus. (Ausführungen des Vorsitzenden zur Frage, inwieweit das Verfügungrecht des Eigentümers mit der Einverleibung der Ersatzhypothek im Grundbuch in Einklang gebracht werden kann, erliegen im Akt).« Einordnung: Deckt sich mit § 222 Abs 4 Satz 3 (‚gleichzeitig zu löschenden‘); in `rangNach222` (Wortlaut setzt die gleichzeitige Löschung voraus).
* § 222, OGH **RS0003583** (`ECLI:AT:OGH0002:1976:RS0003583`, 3Ob523/76; 3Ob136/79; 3Ob88/87; 3Ob101/88; 3Ob91/24i; 2024-07-03): »Rechtsgrundlage des Anspruches auf Einräumung einer Ersatzhypothek iS des § 222 Abs 4 EO ist ausschließlich der Umstand, daß ein nachfolgender Buchberechtigter bei Verteilung des Erlöses einer Pfandsache infolge unverhältnismäßiger Befriedigung eines vorrangigen Gläubigers nichts (oder nicht soviel) erhalten hat, obwohl er bei verhältnismäßiger Befriedigung der ihm im Rang vorausgehenden Gläubiger aus allen diesen Gläubigern zur Verfügung stehenden Pfandobjekten zum Zuge gekommen wäre. Diese Rechtsgrundlage erfordert keinerlei Rechtsbeziehungen des durch die unverhältnismäßige Zuweisung verkürzten Gläubigers zum Eigentümer der dem unverhältnismäßig befriedigten Gläubiger verhafteten weiteren Pfandobjekte.« Einordnung: Deckt sich mit § 222 Abs 3 und 4 (Grund des Ersatzes); gerechnet in `ersatz222`.
* § 222, OGH **RS0003565** (`ECLI:AT:OGH0002:1976:RS0003565`, 3Ob523/76; 3Ob67/83; 3Ob94/87; 1Ob671/87; 8Ob27/94; 3Ob1035/95; 3Ob91/24i; 2024-07-03): »Der Ersatzhypothekaranspruch gem § 222 Abs 4 EO ist auch auf den Fall der Zwangsversteigerung nur einzelner Liegenschaftsanteile anwendbar (Spruch 186).« Einordnung: Ergänzung zu § 222 Abs 4 für Liegenschaftsanteile; Spannung ‚Ersatzanspruch bei Liegenschaftsanteilen‘, `ersatzanspruchNach222`.
* § 222, OGH **RS0134878** (`ECLI:AT:OGH0002:2024:RS0134878`, 3Ob91/24i; 2024-07-03): »Wurde das Simultanpfandrecht vorzeitig gelöscht, ist die Ersatzhypothek im laufenden Rang einzutragen.« Einordnung: Ergänzung zu § 222 Abs 4 Satz 3; Spannung ‚Ersatzhypothek nach vorzeitiger Löschung‘, `rangNach222`.
* § 222, OGH **RS0003612** (`ECLI:AT:OGH0002:1930:RS0003612`, 1Ob339/30; 6Ob620/79; 5Ob234/22f; 2023-04-12): »Der Nachhypothekar, der den Ersatzanspruch nach § 222 Abs 4 EO nicht geltend gemacht hat, kann gegen den Eigentümer der nicht versteigerten Liegenschaft keinen Bereicherungsanspruch erheben.« Einordnung: Folge des nicht geltend gemachten Ersatzanspruchs (kein Bereicherungsanspruch); nicht modelliert (außerhalb der EO).
* § 222, OGH **RS0003469** (`ECLI:AT:OGH0002:1988:RS0003469`, 1Ob540/88; 5Ob234/22f; 2023-04-12): »Der Simultanpfandgläubiger und sein Nachhypothekar stehen zueinander in keinem Rückgriff oder Schadenersatz auslösenden Verpflichtungsverhältnis. Insbesondere besteht keine dem § 1360 ABGB ähnliche Rechtsbeziehung (Ablehnung von Hoyer, JBl 1987, 773 f und ÖBA 1987, 275). Ein Simultanpfandgläubiger kann daher, soweit nicht eine im allgemeinen Schadenersatzrecht anerkannte Haftung für einen Eingriff in fremde Recht gegeben ist , ohne ausgleichs- oder schadenersatzpflichtig zu werden, einen Pfandschuldner aus der Haftung entlassen, auch wenn dadurch bei einer späteren Zwangsversteigerung der Nachhypothekar einen Ausfall erleidet, der ihn sonst zur Einräumung einer Ersatzhypothek berechtigt hätte.« Einordnung: Verhältnis Simultangläubiger und Nachhypothekar außerhalb der Verteilung; nicht modelliert.
* § 222, OGH **RS0134338** (`ECLI:AT:OGH0002:2023:RS0134338`, 5Ob234/22f; 2023-04-12): »Jedenfalls bei Schuldner‑ und/oder Gläubigerwechsel ist die Aufteilung einer Simultanhypothek auf mehrere Singularhypotheken unter Löschung der Anmerkung der Simultanhaftung zulässig. Deren Verbücherung bedarf einer grundbuchsfähigen Vereinbarung zwischen sämtlichen haftenden Liegenschaftseigentümern und der Hypothekargläubigerin. Es bedarf jedenfalls für den Fall einer derartigen Vereinbarung sämtlicher Liegenschaftseigentümer mit der Simultanpfandgläubigerin keiner grundbuchsfähigen Zustimmung der Nachhypothekare zur Aufteilung. Auch auf eine proportionale Aufteilung im Sinn des § 222 Abs 4 EO kommt es in einem solchen Fall nicht an.« Einordnung: Aufteilung einer Simultanhypothek im Grundbuch; nicht modelliert (Grundbuchsrecht).
* § 222, OGH **RS0003457** (`ECLI:AT:OGH0002:1969:RS0003457`, 5Ob9/69; 3Ob67/83; 1Ob634/86; 1Ob540/88; 3Ob568/94; 5Ob234/22f; 2023-04-12): »Es ist ein Recht des Gläubigers, auf das für seine Forderung bestellte Pfandrecht zu verzichten. Wenn es sich um einen Simultanpfandgläubiger handelt, ist dieser befugt, jedes beliebige Pfandrecht aus der Haftung für seine Forderung zu entlassen, und zwar auch dann, wenn der Simultanhypothek in der Haupteinlage andere Pfandrechte nachfolgen.« Einordnung: Verzicht des Simultangläubigers auf ein Pfandrecht; nicht modelliert.
* § 223, OGH **RS0119553** (`ECLI:AT:OGH0002:2004:RS0119553`, 1Ob298/03k; 2004-11-23): »Zur Rechtslage vor der EO-Novelle 2000: Ging aus dem Inhalt des Meistbotsverteilungsbeschlusses nicht hervor, dass eine Last in Anrechnung auf das Meistbot zu übernehmen ist, sei es wegen Barzahlung, sei es, weil darauf kein Meistbotsrest entfällt, konnte sie gelöscht werden. Auch wenn das Recht im Verteilungsbeschluss zu Unrecht nicht berücksichtigt wurde, stand dies der Löschung nicht entgegen. Der Berechtigte hätte sich dagegen durch Rekurs gegen den Verteilungsbeschluss wehren müssen.« Einordnung: Rechtssatz zu früherer Fassung (vor der EO-Novelle 2000, § 223 Abs 1 idF bis 30. 9. 2000, `NOR12021146`: Übernahme als Regel); betrifft die Löschung nach dem Verteilungsbeschluss; nicht modelliert.
* § 223, OGH **RS0002981** (`ECLI:AT:OGH0002:1954:RS0002981`, 3Ob802/53; 5Ob84/63; 1Ob298/03k; 2004-11-23): »Der Gläubiger einer pfandrechtlich sichergestellten effektiven Auslandsschuld, die vom Ersteher der Hypothekarliegenschaft in Anrechnung auf das Meistbot übernommen wurde, ist nicht gehalten, Befriedigung ausschließlich aus der Liegenschaft zu suchen, da der Ersteher Personalschuldner des Gläubigers wurde.« Einordnung: Folge der Übernahme (Ersteher wird Personalschuldner); deckt sich mit § 223 Abs 1 Satz 2 (Befreiung des früheren Schuldners); nicht eigens gerechnet.
* § 223, OGH **RS0002148** (`ECLI:AT:OGH0002:1980:RS0002148`, 3Ob145/80; 1980-11-26): »Eine Übernahme einer Forderung im Zuge des Verteilungsverfahrens ist im übrigen überhaupt nur in Ansehung pfandrechtlich sichergestellter Forderungen rechtlich möglich. Eine allfällige Mithaftung einer dritten Person (neben dem Verpflichteten des Exekutionsverfahrens) für eine im Verteilungsverfahren angemeldete Forderung begründet für diesen Mithaftenden an sich noch kein Recht auf Beteiligung am Verteilungsverfahren, solange das Verteilungsverfahren nicht ausdrücklich und unmittelbar in seine Rechte und Pflichten eingreift.« Einordnung: Übernahme nur bei pfandrechtlich sichergestellten Forderungen; deckt sich mit § 223 (Quelle); `Forderung219` erfasst nur solche.
* § 223, OGH **RS0003683** (`ECLI:AT:OGH0002:1973:RS0003683`, 3Ob208/73; 3Ob82/74; 3Ob126/76; 1976-11-09): »Im Falle einer Meistbotszuweisung gem § 19 Abs 5 WWG besteht kein Anspruch auf Zahlungsbegünstigung nach dem Rückzahlungsbegünstigungsgesetz (Kontravotum 51, 66).« Einordnung: Meistbotszuweisung nach dem Wohnhaus-Wiederaufbaugesetz; nicht einschlägig.
* § 223, OGH **RS0003667** (`ECLI:AT:OGH0002:1974:RS0003667`, 3Ob188/74; 1974-11-11): »Bei der "Berichtigung" von Hypothekarforderungen durch Forderungsübernahme (§ 223 Abs 2 EO) kann es sich grundsätzlich nur um eine privative Schuldübernahme handeln (Vgl hiezu §§ 171 Abs 2 und 223 Abs 1 EO).« Einordnung: Deckt sich mit § 223 Abs 1 Satz 2 (‚Befreiung des früheren Schuldners‘: privative Schuldübernahme; Quelle).
* § 223, OGH **RS0003675** (`ECLI:AT:OGH0002:1963:RS0003675`, 5Ob84/63; 1963-03-27): »Auch wenn der Rücktritt von dem Begehren auf Barzahlung ohne ausdrückliche Erklärung der Befreiung des früheren Schuldners erfolgt, übernimmt der Ersteher die Schuld, wenn der geschuldete Betrag im Verteilungsbeschluß zur Berichtigung durch Übernahme zugewiesen wurde.« Einordnung: Rechtssatz zu früherer Fassung: § 223 Abs 1 Satz 2 idF bis 30. 9. 2000 (`NOR12021146`): „Gläubiger, die rechtzeitig die Barzahlung begehrten, können von diesem Begehren während der Vertheilungstagsatzung zurücktreten und sich mit der Übernahme der Schuld durch den Ersteher und der Befreiung ihres früheren Schuldners einverstanden erklären.“ Heute gibt es kein Barzahlungsbegehren mehr (Barzahlung ist die Regel); der Satz betrifft die Wirkung des Verteilungsbeschlusses, nicht modelliert.
* § 223, OGH **RS0003664** (`ECLI:AT:OGH0002:1957:RS0003664`, 1Ob345/57; 1957-10-30): »Unwiderruflichkeit der Erklägung des Erstehers, seine Hypothekarforderung mit dem Meistbot zu verrechnen.« Einordnung: Unwiderruflichkeit der Verrechnungserklärung des Erstehers; nicht modelliert.
* § 223, OGH **RS0003670** (`ECLI:AT:OGH0002:1956:RS0003670`, 3Ob610/56; 1956-12-19): »Auch der Bestandnehmer, dessen bücherliches Recht zwar eingetragen ist, vom Ersteher aber nicht übernommen werden muß, hat das Recht, vom früheren Bestandgeber Entschädigung nach § 1120 ABGB zu verlangen und kann, wenn er sein Recht bei der Verteilungstagsatzung anmeldet, die vom Richter zu bestimmende Entschädigung nach § 223 Abs 3 und 4 EO bedingt zugewiesen erhalten, obwohl sein Bestandrecht erst nach gehöriger Aufkündigung erlischt, daher vor einer Aufkündigung durch den Ersteher ein Schadenersatzanspruch noch gar nicht existent geworden ist.« Einordnung: Rechtssatz zu früherer Fassung (1956; das RIS führt § 223 erst ab 1. 8. 1989, `NOR12021146`, dort Abs 3 und 4 zu unverzinslichen betagten Forderungen wie heute; Folgerung): sinngemäße bedingte Zuweisung einer Entschädigung des Bestandnehmers; nicht modelliert.

## Spannungen

### Unzureichendes Deckungskapital
**Art:** Ergänzung

**Wortlaut:** § 219 Abs 1 EO (`NOR40237100`): „… und sodann das Kapital, das erforderlich ist, um die vom Tag der Erteilung des Zuschlages an verfallenden Leistungen aus seinen Zinsen zu berichtigen, zinstragend angelegt wird.“ § 219 Abs 2 EO (`NOR40237100`): „Das durch Erlöschen des Bezugsrechtes frei werdende Kapital ist …“

**Rechtsprechung:** OGH RS0003360, 3Ob82/76, 1976-08-31: »Trotz unzureichendem Deckungskapital besteht bei einem Anspruch auf pfandrechtlich sichergestellte wiederkehrende Zahlungen die Möglichkeit einer vollständigen Deckung dieses Anspruches durch Kapital zuzüglich der Erlagszinsen, weil zur Bestreitung derartiger wiederkehrender Zahlungen bei unzureichendem Deckungskapital neben den Erlagszinsen auch das Kapital heranzuziehen ist.«

**Modell:** `kapitalNach219` gibt bei einer Zuweisung unter dem Deckungskapital nach dem Wortlaut ‚nicht geregelt‘ (der Text kennt nur die Zinsen und das Freiwerden durch Erlöschen), nach der Rechtsprechung `besteht`; beide zusammen `offen` (`kapital219_grenze`, `rente219_beispiel`). Reicht die Zuweisung, sagen beide nichts.

### Anmerkung der Anfechtungsklage
**Art:** Ergänzung

**Wortlaut:** § 220 Abs 4 EO (`NOR40237101`): „Forderungen, hinsichtlich deren im öffentlichen Buch eine Streitanmerkung oder die Anmerkung der Löschungsklage eingetragen ist, sind wie Forderungen unter auflösender Bedingung zu behandeln.“

**Rechtsprechung:** OGH RS0002984, 2Ob294/38, 1938-04-27: »Die Anmerkung der Anfechtungsklage bei einer Hypothek bewirkt, daß der auf die Hypothek entfallende Anteil aus dem Meistbot grundsätzlich (§ 214 Abs 2 EO) bar zuzuweisen ist (§ 220 Abs 1 und 4 EO).« Einschränkend OGH RS0003434, 3Ob163/79, 1980-06-04: »Im Falle der bücherlichen Anmerkung der Anfechtungsklage kann § 220 Abs 4 EO nicht angewendet werden, wenn der Anfechtungsgegner als betreibender Gläubiger einschreitet und dem Verpflichteten daher der Widerspruch gegen die Berücksichtigung der angefochtenen Forderung und die Gültigkeit des Pfandrechtes versagt ist.«

**Modell:** `wieAufloesendNach220` gibt für die Anmerkung der Anfechtungsklage nach dem Wortlaut `offen` (ob sie eine Streitanmerkung ist, sagt der Text nicht), nach der Rechtsprechung `besteht`, beim Anfechtungsgegner als betreibendem Gläubiger `ausgeschlossen`; zusammen `offen` (`wieAufloesend220_beispiele`).

### Meistbotsrest bei Löschungsklage am Eigentum
**Art:** Ergänzung

**Wortlaut:** § 220 Abs 4 EO (`NOR40237101`): „Forderungen, hinsichtlich deren im öffentlichen Buch eine Streitanmerkung oder die Anmerkung der Löschungsklage eingetragen ist, …“

**Rechtsprechung:** OGH RS0112358, 3Ob258/97f, 1999-08-25: »Die Anmerkung der Löschungsklage ist sohin bei extensiver Wortinterpretation des § 220 Abs 4 EO auch unter diese Bestimmung zu subsumieren.«

**Modell:** `wieAufloesendNach220` gibt für den Meistbotsrest des Verpflichteten bei angemerkter Löschungsklage am Eigentum nach dem Wortlaut ‚nicht geregelt‘ (eine Forderung des Verpflichteten nennt der Text nicht), nach der Rechtsprechung `besteht`; zusammen `offen` (`wieAufloesend220_beispiele`).

### Ersatzanspruch spätestens in der Verteilungstagsatzung
**Art:** Einschränkung

**Wortlaut:** § 222 Abs 3 EO (`NOR40237103`): „… so können die nachstehenden Berechtigten, … begehren, dass aus den einzelnen Verteilungsmassen der Betrag, … insoweit an sie abgeführt werde, als dies zur Deckung ihres Ausfalles notwendig ist.“

**Rechtsprechung:** OGH RS0003608, 3Ob217/73, zuletzt 8Ob51/24v, 2024-08-26: »Ersatzansprüche gem § 222 Abs 3 und 4 EO müssen spätestens in der Verteilungstagsatzung erhoben werden (Heller-Berger-Stix S 1521, 1524).«

**Modell:** `ersatzanspruchNach222` gibt nach dem Wortlaut ohne Frist `besteht`, nach der Rechtsprechung `ausgeschlossen`, wenn der Anspruch nicht bis zum Tag der Tagsatzung erhoben wurde; zusammen `offen` (`ersatzanspruch222_wortlaut_und_rechtsprechung`, Tagsatzung am Feiertag 8. 12. 2026).

### Ersatzanspruch bei Liegenschaftsanteilen
**Art:** Analogie

**Wortlaut:** § 222 Abs 2 EO (`NOR40237103`): „Werden sämtliche für die Forderung ungeteilt haftenden Liegenschaften versteigert, …“ § 222 Abs 4 Satz 1 EO (`NOR40237103`): „Wenn nicht sämtliche mitverhafteten Liegenschaften zur Versteigerung gelangen, …“

**Rechtsprechung:** OGH RS0003565, 3Ob523/76, zuletzt 3Ob91/24i, 2024-07-03: »Der Ersatzhypothekaranspruch gem § 222 Abs 4 EO ist auch auf den Fall der Zwangsversteigerung nur einzelner Liegenschaftsanteile anwendbar (Spruch 186).«

**Modell:** `ersatzanspruchNach222` liest den Gegenstand: nach dem Wortlaut über § 238 (`Versteigerung133.liegenschaft238`, für den Anteil `offen`), nach der Rechtsprechung für den Anteil `besteht`; zusammen `offen` (`ersatzanspruch222_wortlaut_und_rechtsprechung`). Superädifikat und Baurecht bleiben in beiden Sichten bei § 238.

### Ersatzhypothek nach vorzeitiger Löschung
**Art:** Ergänzung

**Wortlaut:** § 222 Abs 4 Satz 3 EO (`NOR40237103`): „Der Ersatzanspruch der nachstehenden Berechtigten ist in diesem Fall zu deren Gunsten auf den nicht versteigerten, mitverhafteten Liegenschaften in der Rangordnung der ganz oder teilweise getilgten und gleichzeitig zu löschenden Forderung des befriedigten Simultanpfandgläubigers einzuverleiben.“

**Rechtsprechung:** OGH RS0134878, 3Ob91/24i, 2024-07-03: »Wurde das Simultanpfandrecht vorzeitig gelöscht, ist die Ersatzhypothek im laufenden Rang einzutragen.«

**Modell:** `rangNach222` gibt nach vorzeitiger Löschung nach dem Wortlaut für beide Ränge ‚nicht geregelt‘ (der Text setzt die gleichzeitige Löschung voraus, so auch OGH RS0003511), nach der Rechtsprechung dem laufenden Rang `besteht` und dem Rang der Simultanhypothek `ausgeschlossen`; zusammen `offen` (`rang222_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zinssatz und Rundung des Deckungskapitals (§ 219 Abs 1):** Den Zinssatz der Anlage nennt die EO nicht (Eingabe in Basispunkten); ob auf- oder abgerundet wird, ist Lesart `Rundung219`. `deckungskapital219_grenzen` beweist für alle Leistungen und Zinssätze über null: aufgerundet decken die Zinsen die Leistung, abgerundet nicht mehr als sie, beide höchstens einen Cent auseinander.
* **‚soweit tunlich‘ (§ 219 Abs 2):** Wertung (`imVoraus219`); ist es nicht tunlich, sagt Abs 2 nichts.
* **Rundung beim Beitrag der Massen und bei den Anteilen nach Einheitswerten (§ 222 Abs 2 und Abs 4):** Lesart `Verteilung122.Rundung125`. Für alle Eingaben übersteigen die Beiträge nie die Forderung und keine Masse ihren Rest (`beitrag222_hoechstens`); die Anteile nach Einheitswerten ergeben abgerundet höchstens, mit dem Rest an die erste Liegenschaft genau die Forderung (`anteil222_summe`).
* **Forderung über der Summe der Reste (§ 222 Abs 2):** Die Verhältnisrechnung gäbe einer Masse mehr als ihren Rest; das Modell nimmt dann wie § 125 Abs 2 die ganzen Reste (`beitrag222_beispiele`).
* **Ersatz bei mehreren Massen (§ 222 Abs 3):** Der Text sagt nicht, wie ein Ausfall auf mehrere Massen zu verteilen ist, aus denen der Gläubiger mehr genommen hat; `ersatz222` rechnet je Masse (höchstens Ausfall und Mehrbetrag), `ersatz222_gedeckt` zeigt, dass der ganze Ersatz aus nicht verwendeten Beträgen (`fonds222`) gedeckt ist.
* **‚vor Rechtskraft‘ (§ 220 Abs 2 Satz 3):** Am Tag der Rechtskraft geleistet: `offen`; ob die Sicherheit geeignet ist, ist Wertung (`verweigert220_grenze`). Die Verteilungstagsatzung ist ein Termin, keine Frist: keine Verschiebung an Feiertagen (Beispiel 8. 12. 2026).
* **Erklärung nach der Verteilungstagsatzung (§ 223 Abs 1 Satz 2):** ‚noch in der Verteilungstagsatzung‘ ohne ‚nur‘: später ‚nicht geregelt‘, kein Ausschluss (`uebernahme223_grenze`).
* **Gesetzliche Zinsen (§ 223 Abs 4):** Satz und Tageszählung (Jahr zu 365 Tagen, der Tag des Zuschlags zählt nicht, abgerundet über `ZPO.Kostenzinsen54a.zinsbetrag`) sind Eingabe oder Annahme (`zinsen223_beispiel`).
* **Verzinslichkeit und Zinsenbezug (§ 220 Abs 2 Satz 2, § 221 Abs 2 Satz 1):** Tatsachen der Forderung (`zinsenAn219`).

## Befunde

Das Modul `Ansprueche219` bildet §§ 219 bis 223 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Berichtigung nie über die Zuweisung (`behandlung219_hoechstens`, `behandlung219_unmoeglich`):** Für alle Arten, Forderungen und Zuweisungen ergeben bar, angelegt und übernommen genau die Zuweisung; eine Zuweisung über dem Gesamtbetrag samt Nebengebühren ist unmöglich (`none`). Beispiele je Art in `behandlung219_beispiele`.
* **Frei werdende Beträge nie über den Betrag (`frei219_hoechstens`):** Für alle Rundungen, Beträge und Ausfälle übersteigen Überwiesenes und Rest für den Verpflichteten nie den frei werdenden Betrag, kein Berechtigter erhält mehr als seinen Ausfall; reicht der Betrag, wird er genau aufgeteilt (aus `Verteilung122.stufen124_erhaltung` und `Verteilung122.stufen124_je`). Beispiel `frei219_beispiel`.
* **Simultanhypothek nie über die Forderung (`beitrag222_hoechstens`, `anteil222_summe`, `ersatz222_gedeckt`):** für alle Eingaben (siehe Wortlautfragen).
* **Rente mit § 216 (`rente219_beispiel`):** Der Anspruch aus `anspruch219` nimmt an `Rang215.verteilung216` teil; die Ausfälle aus `ausfaelle219` sind die Berechtigten des § 219 Abs 2.
* **§ 223 Abs 2 mit § 201 Abs 1 Satz 3 (`uebernahme223_wie_201`):** Für alle Forderungen und möglichen Zuweisungen ist der übernommene Teil genau die Minderung des Erlags nach `Lasten200.betrag201` mit Einverständnis, bei Barzahlung null wie ohne Einverständnis.
* **§ 219 mit § 214 Abs 2 (`abfindung219_beispiele`):** Kapitalabfindung nur über `Verteilung209.einverstaendnis214`.
* **§ 220 Abs 1 und 2 (`anlage220_behandlung`):** Für alle Wertungen und möglichen Zuweisungen: angelegt genau bei verweigerter Sicherstellung.
* **Termine am Feiertag (`verweigert220_grenze`, `uebernahme223_grenze`, `ersatzanspruch222_wortlaut_und_rechtsprechung`):** Tagsatzung am 8. 12. 2026; Grenzen auf beiden Seiten.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Rechtsfolge = `besteht`; ‚kann … begehren‘, ‚kann sich … einverstanden erklären‘ = Befugnis (`besteht`); Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent, Zinssätze in Basispunkten (§ 219) oder Promille (§ 223). Art der Forderung, Verzinslichkeit, Zinsenbezug, Anmerkung, Antrag, vorzeitige Löschung und Gegenstand sind Tatsachen; ‚tunlich‘, die Eignung der Sicherheit und die Verweigerung sind Wertungen.
* Die Stufen der Ausfälle und die von der Simultanhypothek genommenen Beträge je Masse sind Eingabe (aus `Rang215.verteilung216` je Masse).
* Tage als `KalenderTag`.
* Unmögliche Eingaben ergeben `none`: Zinssatz null (`deckungskapital219`), Zuweisung über dem Gesamtbetrag (`behandlung219`), Rechtskraft vor der letzten Tagsatzung (`verweigert220`), weniger als zwei Liegenschaften oder Einheitswerte null (`beitrag222`, `anteil222`), Listen verschiedener Länge (`ersatz222`), Fälligkeit vor dem Zuschlag (`zinsen223`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Ansprueche219`. Erster Lauf: 117 Mutanten, 93 gültig, 85 getötet, 8 überlebt, 24 ungültig (Typfehler im Mutanten). Danach neue Fälle in `verweigert220_grenze` (Rechtskraft am Tag der Tagsatzung), `anteil222_beispiel` (zwei Liegenschaften, eine Liegenschaft) und `abfindung219_beispiele` (Sichten des § 214 Abs 2 verschieden), `anlage220_behandlung` als Äquivalenzen. Zweiter, voller Lauf: 117 Mutanten, 93 gültig, 89 getötet, 4 überlebt, 24 ungültig. Die vier Überlebenden sind gleichwertig:

* `kapital219`, `wieAufloesend220` und `rang222` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `zinsen223` mit vertauschtem Zinssatz und Tagen: `ZPO.Kostenzinsen54a.zinsbetrag` multipliziert beide.

Ohne gültigen Werkzeug-Mutanten waren `frei219`, `imVoraus219`, `abfindung219`, `anlage220` und `ersatzanspruch222`; zehn Handmutanten (je eigene Datei unter `~/scratch/eo/tmp-A12/`): Rest null, Rest plus ein Cent, ein Cent weniger verteilt (`frei219`), ‚tunlich‘ immer offen (`imVoraus219`), ‚nicht geregelt‘ statt ausgeschlossen und offen als ausgeschlossen (`abfindung219`), ‚nicht geregelt‘ statt ausgeschlossen (erst nach der Äquivalenz in `anlage220_behandlung` getötet) und offen als besteht (`anlage220`), nur die Rechtsprechung (`ersatzanspruch222`): alle getötet.

## Nicht modelliert

* @nicht-modelliert p222/abs4/satz2: Auskunftspflicht der Finanzbehörden über die Einheitswerte; ohne Zahl, Frist oder Ausnahme, die Einheitswerte sind Eingabe von `anteil222`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 219, 220, 221, 222, 223 EO, OGH RS0003360, RS0002984, RS0003434, RS0112358, RS0003608, RS0003565, RS0134878 | `behandlung219_hoechstens`, `frei219_hoechstens`, `deckungskapital219_grenzen`, `beitrag222_hoechstens`, `anteil222_summe`, `ersatz222_gedeckt`, `uebernahme223_wie_201`, `verweigert220_grenze`, `ersatzanspruch222_wortlaut_und_rechtsprechung`, `rang222_beispiele`

namespace AustrianLawLean.EO.Ansprueche219

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Verteilung122 (Rundung125 stufen124 rest126 tilgungNach125)
open AustrianLawLean.EO.Rang215 (Anspruch216 Ordnung216 gesamt216 aufteilung216 verteilung216 stufen216)

/-! ## Renten und wiederkehrende Leistungen (§ 219) -/

/-- Wie das Deckungskapital auf ganze Cent gebracht wird (§ 219 Abs 1; Lesart, keine Voreinstellung; die EO sagt es nicht). -/
inductive Rundung219 where
  /-- Aufgerundet: das kleinste Kapital in Cent, dessen Zinsen die Leistung voll decken. -/
  | auf
  /-- Abgerundet: das größte Kapital in Cent, dessen Zinsen die Leistung nicht übersteigen. -/
  | ab
  deriving DecidableEq, Repr

/-- **§ 219 Abs 1 (je Rundung):** Wie hoch ist das Kapital (Cent), ‚das erforderlich ist, um die vom Tag der Erteilung des Zuschlages an verfallenden Leistungen aus seinen Zinsen zu berichtigen‘? Die jährliche Leistung (Cent) geteilt durch den Zinssatz der zinstragenden Anlegung (Basispunkte, ein Hundertstel Prozent; Eingabe, die EO nennt ihn nicht), auf Cent nach `Rundung219`. Ein Zinssatz null ist unmöglich (kein Kapital trägt dann Zinsen): `none`.
    * @key p219/abs1 -/
def deckungskapital219 (r : Rundung219) (jahresleistung zinssatz : Nat) : Option Nat :=
  if zinssatz = 0 then none
  else some (match r with
    | .ab => jahresleistung * 10000 / zinssatz
    | .auf => (jahresleistung * 10000 + zinssatz - 1) / zinssatz)

/-- **§ 219 Abs 1 mit §§ 216 und 217:** Welcher Anspruch (`Rang215.Anspruch216`) nimmt eine pfandrechtlich sichergestellte Rente an der Verteilung teil? Die bis zum Tag des Zuschlags rückständigen Leistungen (Cent) mit der Priorität des Bezugsrechts (§ 216 Abs 2 Satz 1, `Rang215.prioritaet216`; ältere stehen nach § 217 Abs 1 Z 2 in eigener Stufe) als Nebengebühren, das Deckungskapital (`deckungskapital219`) als Kapital. `none` wie dort.
    * @key p219/abs1 -/
def anspruch219 (r : Rundung219) (rueckstaende jahresleistung zinssatz : Nat) : Option Anspruch216 :=
  (deckungskapital219 r jahresleistung zinssatz).map fun k => ⟨rueckstaende, k⟩

/-- Wie die Zuweisung an eine pfandrechtlich sichergestellte Forderung berichtigt wird (Cent): bar ausgefolgt, zinstragend angelegt oder durch Übernahme in Anrechnung auf das Meistbot. Gemeinsamer Typ für §§ 219 bis 224 und den Verteilungsbeschluss (§ 229). -/
structure Zuweisung219 where
  /-- Durch Barzahlung (Ausfolgung). -/
  bar : Nat
  /-- Zinstragend angelegt. -/
  angelegt : Nat
  /-- Vom Ersteher in Anrechnung auf das Meistbot übernommen. -/
  uebernommen : Nat
  deriving DecidableEq, Repr

/-- Die Art der pfandrechtlich sichergestellten Forderung, soweit §§ 219 bis 223 ihre Berichtigung unterscheiden. -/
inductive Forderung219 where
  /-- § 219 Abs 1: Rente, Unterhaltsgeld oder andere wiederkehrende Zahlung. -/
  | rente
  /-- § 220 Abs 1 und 2 (auch Abs 4): Forderung unter auflösender Bedingung; das Feld sagt, ob die Sicherstellung verweigert ist (Tatsache; ob sie als verweigert gilt, rechnet `verweigert220`). -/
  | aufloesend (verweigert : Bool)
  /-- § 221 Abs 1: Forderung unter aufschiebender Bedingung. -/
  | aufschiebend
  /-- § 222 Abs 1, § 223 Abs 1 Satz 1: durch Barzahlung zu berichtigen (Simultanhypothek und andere Forderungen). -/
  | bar
  /-- § 223 Abs 1 Satz 2 und Abs 2, Abs 4: durch Übernahme der Schuld in Anrechnung auf das Meistbot. -/
  | uebernahme
  /-- § 223 Abs 3: unverzinsliche betagte Forderung, durch Barzahlung berichtigt. -/
  | betagtBar
  deriving DecidableEq, Repr

/-- **§§ 219 bis 223:** Wie ist die Zuweisung (Cent, aus `Rang215.verteilung216`) an die Forderung (`Rang215.Anspruch216`, Nebengebühren und Kapital) zu berichtigen? Eine Zuweisung über dem Gesamtbetrag samt Nebengebühren (`Rang215.gesamt216`) ist unmöglich: `none`.
    * Rente (§ 219 Abs 1): ‚zunächst die … rückständigen Leistungen … bezahlt und sodann das Kapital … zinstragend angelegt‘: die Nebengebühren bar, das Kapital angelegt, in der Reihenfolge von `Rang215.aufteilung216`.
    * Auflösende Bedingung (§ 220 Abs 1, Abs 2 Satz 1): ‚durch Zuweisung des … Barbetrages‘ bar (gegen Sicherstellung der Rückleistung in derselben Höhe); ist die Sicherstellung verweigert, ist ‚der zur Berichtigung erforderliche Betrag‘ ganz angelegt.
    * Aufschiebende Bedingung (§ 221 Abs 1): ‚nach barer Berichtigung der … Nebengebühren‘ der Rest angelegt.
    * Barzahlung (§ 222 Abs 1, § 223 Abs 1 Satz 1): ganz bar.
    * Übernahme (§ 223 Abs 2): ‚lediglich die … rückständigen Zinsen, sowie die sonstigen Nebengebühren … durch Barzahlung‘, das Kapital übernommen.
    * Unverzinslich betagt, bar (§ 223 Abs 3 Satz 1): ‚der … auf die Forderung entfallende Betrag‘ ganz angelegt.
    * @key p220/abs1
    * @key p220/abs2/satz1
    * @key p221/abs1
    * @key p222/abs1
    * @key p223/abs1/satz1
    * @key p223/abs2
    * @key p223/abs3/satz1 -/
def behandlung219 (f : Forderung219) (a : Anspruch216) (zuweisung : Nat) : Option Zuweisung219 :=
  if gesamt216 a < zuweisung then none
  else
    let t := aufteilung216 a zuweisung
    some (match f with
      | .rente | .aufschiebend => ⟨t.1, t.2, 0⟩
      | .aufloesend v => if v then ⟨0, zuweisung, 0⟩ else ⟨zuweisung, 0, 0⟩
      | .bar => ⟨zuweisung, 0, 0⟩
      | .uebernahme => ⟨t.1, 0, t.2⟩
      | .betagtBar => ⟨0, zuweisung, 0⟩)

/-- Wem die Zinsen eines angelegten Betrags zuzuweisen sind (§§ 219 bis 225). -/
inductive Empfaenger219 where
  /-- Dem Berechtigten der Forderung (dem Gläubiger). -/
  | glaeubiger
  /-- Den aus der Verteilungsmasse nicht mehr voll zum Zug gelangenden Berechtigten nach der Rangordnung, mangels solcher dem Verpflichteten (`frei219`). -/
  | nachstehende
  /-- Dem Ersteher (§ 225 Abs 2 Satz 2). -/
  | ersteher
  deriving DecidableEq, Repr

/-- Weshalb ein Betrag zinstragend angelegt ist (§§ 219 bis 223). -/
inductive Anlage219 where
  /-- § 219 Abs 1: Deckungskapital einer Rente. -/
  | rente
  /-- § 220 Abs 2: auflösende Bedingung, Sicherstellung verweigert; das Feld sagt, ob die Forderung verzinslich ist (Tatsache). -/
  | aufloesend (verzinslich : Bool)
  /-- § 221 Abs 1: aufschiebende Bedingung; das Feld sagt, ob dem Gläubiger der Zinsenbezug gebührt (Tatsache). -/
  | aufschiebend (zinsenbezug : Bool)
  /-- § 223 Abs 3 und 4: unverzinsliche betagte Forderung (angelegter Betrag oder Zinsen des Erstehers). -/
  | betagt
  deriving DecidableEq, Repr

/-- **§ 219 Abs 1, § 220 Abs 2 Satz 2, § 221 Abs 2 Satz 1, § 223 Abs 3 Satz 2 und Abs 4 Satz 2:** Wem sind die Zinsen zuzuweisen? Beim Deckungskapital der Rente dem Berechtigten (die Leistungen sind ‚aus seinen Zinsen zu berichtigen‘). Bei der auflösenden Bedingung dem Gläubiger ‚als Ersatz der ihm vertragsmäßig gebührenden Zinsen‘, bei einer unverzinslichen Forderung den nicht mehr voll zum Zug gelangenden Berechtigten. Bei der aufschiebenden Bedingung dem Gläubiger, ‚wenn diesem aber der Zinsenbezug nicht gebührt, den im § 220 Abs. 2, genannten Personen‘. Bei der unverzinslichen betagten Forderung den nicht mehr voll zum Zug gelangenden Berechtigten, auch die Zinsen des Erstehers nach Abs 4 (‚nach den Bestimmungen des vorhergehenden Absatzes‘).
    * @key p219/abs1
    * @key p220/abs2/satz2
    * @key p221/abs2/satz1
    * @key p223/abs3/satz2
    * @key p223/abs4/satz2 -/
def zinsenAn219 : Anlage219 → Empfaenger219
  | .rente => .glaeubiger
  | .aufloesend v => if v then .glaeubiger else .nachstehende
  | .aufschiebend z => if z then .glaeubiger else .nachstehende
  | .betagt => .nachstehende

/-- **§ 219 Abs 2 (je Rundung), mit § 220 Abs 2 Satz 2 und Abs 3, § 221 Abs 2 Satz 2, § 223 Abs 3 Satz 2:** Wie ist ein frei werdender Betrag (Cent: Kapital, Zinsen oder Rückleistung) zu überweisen? ‚nach Maßgabe der Priorität ihrer Ansprüche den Berechtigten, deren Ansprüche aus der Verteilungsmasse nicht mehr voll zum Zug gelangen‘ (ihre Ausfälle in Cent, Stufen nach der Priorität, etwa aus `ausfaelle219`), ‚und in Ermanglung solcher dem Verpflichteten‘ (der Rest). Die Reihenfolge über `Verteilung122.stufen124`, Ausfälle gleicher Priorität nach dem Verhältnis wie § 218 Abs 1 (Rundung als Lesart `Verteilung122.Rundung125`), der Rest über `Verteilung122.rest126`. Bei der auflösenden Bedingung ist so ‚auf das Eintreten der Bedingung im Sinne des § 219 Abs. 2, entsprechend Bedacht zu nehmen‘ (§ 220 Abs 3, in beiden Fällen: der angelegte Betrag oder die sichergestellte Rückleistung).
    * @key p219/abs2
    * @key p220/abs3
    * @key p221/abs2/satz2 -/
def frei219 (r : Rundung125) (betrag : Nat) (ausfaelle : List (List Nat)) : List (List Nat) × Nat :=
  (stufen124 r betrag ausfaelle, rest126 betrag ausfaelle)

/-- **§ 219 Abs 2:** Ist das frei werdende Kapital ‚schon im Voraus‘ (im Verteilungsbeschluss) zu überweisen? ‚soweit tunlich‘ (Wertung): `besteht`, offen `offen`; nicht tunlich sagt Abs 2 nichts (dann nach dem Erlöschen).
    * @key p219/abs2 -/
def imVoraus219 (tunlich : Wertung) : Ausgang :=
  folgeWenn tunlich

/-- **§ 219 Abs 2, § 220 Abs 2 Satz 2, § 223 Abs 3 Satz 2 (je Rundung):** Welche Berechtigten gelangen aus der Verteilungsmasse ‚nicht mehr voll zum Zug‘, und mit welchem Ausfall (Cent)? Je Anspruch der Gesamtbetrag samt Nebengebühren (`Rang215.gesamt216`) minus seine Zuweisung aus `Rang215.verteilung216`, in den Stufen von `Rang215.stufen216` (null: voll zum Zug gelangt). `none` wie `Rang215.stufen216`.
    * @key p219/abs2 -/
def ausfaelle219 (r : Rundung125) (masse : Nat) (o : Ordnung216) : Option (List (List Nat)) :=
  (stufen216 o).map fun st =>
    let g := st.map (·.map gesamt216)
    (g.zip (stufen124 r masse g)).map fun p => (p.1.zip p.2).map fun q => q.1 - q.2

/-- **§ 219 Abs 1 mit § 214 Abs 2:** Kann dem Rentenberechtigten statt des Deckungskapitals eine Kapitalabfindung ausgefolgt werden? § 219 Abs 1 bestimmt die Art der Berichtigung (‚werden … in der Art berichtigt‘); anders nur nach einem Einverständnis aller Betroffenen nach § 214 Abs 2 (der Ausgang von `Verteilung209.einverstaendnis214`): `besteht`, wenn es besteht; offen `offen`; sonst `ausgeschlossen` (so auch OGH RS0003333).
    * @key p219/abs1 -/
def abfindung219 (einverstaendnis : Ausgang) : Ausgang :=
  match einverstaendnis with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .ausgeschlossen

/-- **§ 219 Abs 1 (je Sicht):** Dürfen die laufenden Leistungen auch aus dem angelegten Kapital selbst (nicht nur aus seinen Zinsen) berichtigt werden? Maßgebend ist, ob die Zuweisung (Cent) das Deckungskapital (Cent, `deckungskapital219`) erreicht. Nach dem **Wortlaut** sind die Leistungen ‚aus seinen Zinsen zu berichtigen‘, das Kapital wird erst ‚durch Erlöschen des Bezugsrechtes frei‘ (Abs 2); den Fall eines unzureichenden Kapitals regelt der Text nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** ist bei unzureichendem Deckungskapital ‚neben den Erlagszinsen auch das Kapital heranzuziehen‘ (OGH RS0003360: `besteht`). Reicht die Zuweisung, sagen beide nichts (‚nicht geregelt‘).
    * @key p219/abs1 -/
def kapitalNach219 (s : Sicht5b) (zuweisung deckungskapital : Nat) : Ausgang :=
  if deckungskapital ≤ zuweisung then .nichtGeregelt
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .besteht

/-- **§ 219 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p219/abs1 -/
def kapital219 (zuweisung deckungskapital : Nat) : Ausgang :=
  beide5b (kapitalNach219 .wortlaut zuweisung deckungskapital) (kapitalNach219 .rechtsprechung zuweisung deckungskapital)

/-! ## Bedingte Forderungen (§§ 220 und 221) -/

/-- Eine Anmerkung im öffentlichen Buch, die § 220 Abs 4 erfassen kann. -/
inductive Anmerkung220 where
  /-- Eine Streitanmerkung bei der Forderung. -/
  | streit
  /-- Die Anmerkung der Löschungsklage bei der Forderung. -/
  | loeschungsklage
  /-- Die Anmerkung der Anfechtungsklage bei der Hypothek; das Feld sagt, ob der Anfechtungsgegner als betreibender Gläubiger einschreitet (Tatsache). -/
  | anfechtungsklage (gegnerBetreibend : Bool)
  /-- Die Anmerkung der Löschungsklage beim Eigentumsrecht des Verpflichteten; betroffen ist sein Anspruch auf den Meistbotsrest. -/
  | meistbotsrest
  /-- Keine solche Anmerkung. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 220 Abs 4 (je Sicht):** Ist der Anspruch ‚wie Forderungen unter auflösender Bedingung zu behandeln‘? Nach dem **Wortlaut** bei ‚einer Streitanmerkung oder der Anmerkung der Löschungsklage‘ bei der Forderung `besteht`; ob die Anmerkung der Anfechtungsklage eine Streitanmerkung ist, sagt der Text nicht (`offen`); den Meistbotsrest des Verpflichteten nennt er nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** ist die Anfechtungsklage erfasst (OGH RS0002984), außer der Anfechtungsgegner schreitet als betreibender Gläubiger ein (OGH RS0003434: `ausgeschlossen`), und bei extensiver Wortinterpretation auch der Anspruch des Verpflichteten auf den Meistbotsrest, wenn beim Eigentumsrecht die Löschungsklage angemerkt ist (OGH RS0112358). Ohne Anmerkung sagt Abs 4 nichts.
    * @key p220/abs4 -/
def wieAufloesendNach220 (s : Sicht5b) : Anmerkung220 → Ausgang
  | .streit | .loeschungsklage => .besteht
  | .anfechtungsklage g =>
    match s with
    | .wortlaut => .offen
    | .rechtsprechung => if g then .ausgeschlossen else .besteht
  | .meistbotsrest =>
    match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .besteht
  | .keine => .nichtGeregelt

/-- **§ 220 Abs 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p220/abs4 -/
def wieAufloesend220 (a : Anmerkung220) : Ausgang :=
  beide5b (wieAufloesendNach220 .wortlaut a) (wieAufloesendNach220 .rechtsprechung a)

/-- **§ 220 Abs 1 und Abs 2 Satz 3:** Gilt die Sicherstellung der Rückleistung als verweigert? ‚wenn sich der Gläubiger nicht spätestens bei der letzten Verteilungstagsatzung zu deren Leistung bereit erklärt‘ (Tag der Erklärung, keine: `ja`; nach der Tagsatzung: `ja`; der Tag der Tagsatzung zählt, keine Verschiebung, denn die Tagsatzung ist ein Termin) ‚oder wenn er die rechtzeitig angebotene Sicherheit vor Rechtskraft des Verteilungsbeschlusses nicht leistet‘: geleistet vor dem Tag der Rechtskraft mit einer geeigneten Sicherheit `nein`; ob die Sicherheit geeignet ist, ist eine Wertung (eine befristete Bankgarantie ohne zusätzliche Bedingungen und Effektivklauseln ist es nach OGH RS0107697), eine ungeeignete ist nicht geleistet. Am Tag der Rechtskraft geleistet: `offen` (‚vor‘ auf den Tag genau); danach oder nicht geleistet nach der Rechtskraft: `ja`; vor der Rechtskraft noch nicht geleistet: `offen` (steht noch nicht fest). Rechtskraft vor der letzten Tagsatzung ist unmöglich: `none`.
    * @key p220/abs1
    * @key p220/abs2/satz3 -/
def verweigert220 (bereit : Option KalenderTag) (letzteTagsatzung : KalenderTag) (geleistet rechtskraft : Option KalenderTag)
    (geeignet : Wertung) : Option Wertung :=
  let unmoeglich : Bool := match rechtskraft with
    | some rk => decide (rk.val.toTag < letzteTagsatzung.val.toTag)
    | none => false
  if unmoeglich then none
  else some (match bereit with
    | none => .ja
    | some b =>
      if letzteTagsatzung.val.toTag < b.val.toTag then .ja
      else match geleistet, rechtskraft with
        | some g, some rk =>
          if g.val.toTag < rk.val.toTag then Wertung.nicht geeignet
          else if g.val.toTag = rk.val.toTag then Wertung.oder .offen (Wertung.nicht geeignet)
          else .ja
        | some _, none => Wertung.nicht geeignet
        | none, some _ => .ja
        | none, none => .offen)

/-- **§ 220 Abs 1 und Abs 2 Satz 1:** Ist der Betrag der auflösend bedingten Forderung zinstragend anzulegen (statt bar zugewiesen)? Gilt die Sicherstellung als verweigert (`verweigert220` `ja`): `besteht`; sonst bleibt es bei der Barzuweisung nach Abs 1 (`ausgeschlossen`); offen `offen`.
    * @key p220/abs1
    * @key p220/abs2/satz1 -/
def anlage220 (verweigert : Wertung) : Ausgang :=
  match verweigert with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## Simultanhypothek (§ 222) -/

/-- **§ 222 Abs 2 (je Rundung):** Mit welcher Teilsumme (Cent) hat jede Verteilungsmasse zur Befriedigung der Forderung beizutragen, wenn ‚sämtliche für die Forderung ungeteilt haftenden Liegenschaften versteigert‘ werden? Die Teilsumme verhält sich ‚zur Forderung einschließlich ihrer Nebengebühren‘ (Cent) wie der Rest der Masse ‚nach Berichtigung der vorausgehenden Ansprüche‘ (Cent je Liegenschaft) zur Summe aller Reste: gleich gebaut wie § 125 Abs 2 Satz 1 (`Verteilung122.tilgungNach125`, mit der Rundung als Lesart `Verteilung122.Rundung125`). Übersteigt die Forderung die Summe der Reste, trägt jede Masse ihren ganzen Rest bei (mehr kann sie nicht geben). Eine Simultanhypothek haftet auf mindestens zwei Liegenschaften; weniger Reste sind unmöglich: `none`.
    * @key p222/abs2 -/
def beitrag222 (r : Rundung125) (forderung : Nat) (reste : List Nat) : Option (List Nat) :=
  if reste.length < 2 then none else some (tilgungNach125 r forderung reste)

/-- **§ 222 Abs 4 Satz 1 (je Rundung):** Welche Teilsumme (Cent) wäre auf jede Liegenschaft entfallen, wenn ‚nicht sämtliche mitverhafteten Liegenschaften zur Versteigerung gelangen‘? Wie Abs 2, aber ‚anstelle der Restbeträge der einzelnen Verteilungsmassen die Einheitswerte sämtlicher ungeteilt haftender Liegenschaften‘ (Cent je Liegenschaft): die Forderung samt Nebengebühren nach dem Verhältnis der Einheitswerte (sie sind Gewichte, keine Obergrenzen). Abgerundet; bei `Verteilung122.Rundung125.restAnErsten` geht der Rundungsrest an die erste Liegenschaft. Weniger als zwei Liegenschaften oder Einheitswerte zusammen null: `none`.
    * @key p222/abs4/satz1 -/
def anteil222 (r : Rundung125) (forderung : Nat) (einheitswerte : List Nat) : Option (List Nat) :=
  if einheitswerte.length < 2 || einheitswerte.sum == 0 then none
  else
    let a := einheitswerte.map fun b => b * forderung / einheitswerte.sum
    match r, a with
    | .restAnErsten, x :: xs => some ((x + (forderung - a.sum)) :: xs)
    | _, _ => some a

/-- **§ 222 Abs 3:** Welcher Betrag (Cent) aus jeder Verteilungsmasse wäre nach Abs 2 (oder Abs 4) auf die Forderung entfallen, ist aber nicht für sie verwendet worden? Je Masse der Anteil nach Abs 2 minus der tatsächlich genommene Betrag (null, wenn der Gläubiger dort mehr genommen hat). Aus diesen Beträgen ist an die Nachstehenden ‚abzuführen‘.
    * @key p222/abs3 -/
def fonds222 : List Nat → List Nat → List Nat
  | v :: vs, t :: ts => (v - t) :: fonds222 vs ts
  | _, _ => []

/-- **§ 222 Abs 3 und Abs 4 Satz 1:** Wie viel Ersatz (Cent) können die nachstehenden Berechtigten jeder Masse begehren, wenn der Gläubiger ‚die Bezahlung in einem anderen Verhältnis‘ fordert? Je Masse ‚insoweit …, als dies zur Deckung ihres Ausfalles notwendig ist‘ (Ausfall der Nachstehenden in Cent, Eingabe) und höchstens um so viel, wie der Gläubiger dort mehr genommen hat als seinen Anteil nach Abs 2 (`beitrag222`) oder Abs 4 (`anteil222`): ‚die infolge dessen weniger erhalten‘. Listen verschiedener Länge sind unmöglich: `none`. Wie der Ersatz unter mehreren Massen aufgeteilt wird, sagt der Text nicht (siehe Kopf); `fonds222` zeigt, woraus er zu decken ist.
    * @key p222/abs3
    * @key p222/abs4/satz1 -/
def ersatz222 : List Nat → List Nat → List Nat → Option (List Nat)
  | [], [], [] => some []
  | v :: vs, t :: ts, a :: as => (ersatz222 vs ts as).map (min a (t - v) :: ·)
  | _, _, _ => none

/-- **§ 222 Abs 3 und 4 (je Sicht):** Besteht der Ersatzanspruch der nachstehenden Berechtigten (Ersatz in Cent, etwa aus `ersatz222`; Gegenstand der Versteigerung; Tag, an dem er erhoben wurde)? Nach dem **Wortlaut** ‚können … begehren‘: Befugnis (`besteht`), bei Anteil, Superädifikat und Baurecht über § 238 (`Versteigerung133.liegenschaft238`: `offen`); eine Frist nennt der Text nicht. Nach der **Rechtsprechung** müssen die Ersatzansprüche ‚spätestens in der Verteilungstagsatzung erhoben werden‘ (OGH RS0003608: sonst `ausgeschlossen`), und der Anspruch besteht auch bei der Versteigerung nur einzelner Liegenschaftsanteile (OGH RS0003565). Kein Ersatz (null): ‚nicht geregelt‘.
    * @key p222/abs3
    * @key p222/abs4/satz1 -/
def ersatzanspruchNach222 (s : Sicht5b) (g : Gegenstand97) (erhoben : Option KalenderTag) (tagsatzung : KalenderTag)
    (ersatz : Nat) : Ausgang :=
  if ersatz = 0 then .nichtGeregelt
  else match s with
    | .wortlaut => liegenschaft238 g .besteht
    | .rechtsprechung =>
      let rechtzeitig : Bool := match erhoben with
        | some e => decide (e.val.toTag ≤ tagsatzung.val.toTag)
        | none => false
      if !rechtzeitig then .ausgeschlossen
      else match g with
        | .anteil _ => .besteht
        | _ => liegenschaft238 g .besteht

/-- **§ 222 Abs 3 und 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p222/abs3 -/
def ersatzanspruch222 (g : Gegenstand97) (erhoben : Option KalenderTag) (tagsatzung : KalenderTag) (ersatz : Nat) : Ausgang :=
  beide5b (ersatzanspruchNach222 .wortlaut g erhoben tagsatzung ersatz)
    (ersatzanspruchNach222 .rechtsprechung g erhoben tagsatzung ersatz)

/-- **§ 222 Abs 4 Satz 3 und 4:** Ist der Ersatzanspruch auf den nicht versteigerten, mitverhafteten Liegenschaften einzuverleiben? ‚in diesem Fall‘ (nicht sämtliche Liegenschaften versteigert, Tatsache), mit einem Ersatz über null Cent und ‚auf Antrag‘ (Tatsache): `besteht`; sonst sagen Satz 3 und 4 nichts.
    * @key p222/abs4/satz3
    * @key p222/abs4/satz4 -/
def einverleibung222 (nichtAlleVersteigert antrag : Bool) (ersatz : Nat) : Ausgang :=
  if nichtAlleVersteigert && antrag && decide (0 < ersatz) then .besteht else .nichtGeregelt

/-- Der Rang der Ersatzhypothek (§ 222 Abs 4 Satz 3). -/
inductive Rang222 where
  /-- In der Rangordnung der getilgten und gleichzeitig zu löschenden Forderung des Simultanpfandgläubigers. -/
  | simultan
  /-- Im laufenden Rang. -/
  | laufend
  deriving DecidableEq, Repr

/-- **§ 222 Abs 4 Satz 3 (je Sicht):** Ist die Ersatzhypothek in diesem Rang einzuverleiben (Simultanpfandrecht vorzeitig gelöscht: Tatsache)? Nach dem **Wortlaut** ‚in der Rangordnung der … gleichzeitig zu löschenden Forderung‘: `besteht`; war das Simultanpfandrecht schon vorher gelöscht, sagt der Text nichts (er setzt die gleichzeitige Löschung voraus, so auch OGH RS0003511). Nach der **Rechtsprechung** ist sie dann ‚im laufenden Rang einzutragen‘ (OGH RS0134878: der laufende Rang `besteht`, der frühere `ausgeschlossen`).
    * @key p222/abs4/satz3 -/
def rangNach222 (s : Sicht5b) (vorzeitigGeloescht : Bool) : Rang222 → Ausgang
  | .simultan =>
    if !vorzeitigGeloescht then .besteht
    else match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => .ausgeschlossen
  | .laufend =>
    if vorzeitigGeloescht && s = .rechtsprechung then .besteht else .nichtGeregelt

/-- **§ 222 Abs 4 Satz 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p222/abs4/satz3 -/
def rang222 (vorzeitigGeloescht : Bool) (r : Rang222) : Ausgang :=
  beide5b (rangNach222 .wortlaut vorzeitigGeloescht r) (rangNach222 .rechtsprechung vorzeitigGeloescht r)

/-! ## Andere pfandrechtlich sichergestellte Forderungen (§ 223) -/

/-- **§ 223 Abs 1 Satz 2:** Kann sich der Gläubiger mit der Übernahme der Schuld in Anrechnung auf das Meistbot und der Befreiung des früheren Schuldners einverstanden erklären (Tag der Erklärung)? ‚noch in der Verteilungstagsatzung‘: bis zum Tag der Tagsatzung `besteht` (Befugnis; dann Berichtigung nach Abs 2, `Forderung219.uebernahme`); später oder ohne Erklärung sagt Satz 2 nichts (kein ‚nur‘), es bleibt bei der Barzahlung nach Satz 1.
    * @key p223/abs1/satz2 -/
def uebernahme223 (erklaerung : Option KalenderTag) (tagsatzung : KalenderTag) : Ausgang :=
  match erklaerung with
  | some e => if e.val.toTag ≤ tagsatzung.val.toTag then .besteht else .nichtGeregelt
  | none => .nichtGeregelt

/-- **§ 223 Abs 4 Satz 1:** Welche Zinsen (Cent) hat der Ersteher für eine übernommene unverzinsliche betagte Forderung (Betrag in Cent) zu entrichten? ‚vom Tag der Erteilung des Zuschlages bis zum Eintritt der Fälligkeit … in der Höhe der gesetzlichen Zinsen‘: der gesetzliche Zinssatz ist Eingabe (Promille im Jahr, etwa 40 nach § 1000 ABGB), gerechnet mit `ZPO.Kostenzinsen54a.zinsbetrag` (Jahr zu 365 Tagen, abgerundet) für die Tage vom Zuschlag bis zur Fälligkeit (der Tag des Zuschlags zählt nicht). Fällig vor dem Zuschlag ist keine betagte Forderung: `none`.
    * @key p223/abs4/satz1 -/
def zinsen223 (zuschlag faelligkeit : KalenderTag) (betrag promille : Nat) : Option Nat :=
  if faelligkeit.val.toTag < zuschlag.val.toTag then none
  else some (ZPO.Kostenzinsen54a.zinsbetrag betrag promille (faelligkeit.val.toTag - zuschlag.val.toTag))

/-! ## Sätze -/

/-- **§ 219 Abs 1 (für alle Leistungen und Zinssätze über null):** Das aufgerundete Deckungskapital trägt Zinsen von mindestens der Leistung, das abgerundete höchstens; die Zinsen des um einen Cent größeren abgerundeten Kapitals übersteigen die Leistung; beide liegen höchstens einen Cent auseinander. -/
theorem deckungskapital219_grenzen (l z : Nat) (hz : 0 < z) :
    ∃ a b, deckungskapital219 .ab l z = some a ∧ deckungskapital219 .auf l z = some b ∧
      a * z ≤ l * 10000 ∧ l * 10000 < (a + 1) * z ∧ l * 10000 ≤ b * z ∧ a ≤ b ∧ b ≤ a + 1 := by
  have hz0 : z ≠ 0 := Nat.pos_iff_ne_zero.mp hz
  refine ⟨l * 10000 / z, (l * 10000 + z - 1) / z, by simp [deckungskapital219, hz0],
    by simp [deckungskapital219, hz0], Nat.div_mul_le_self _ _, ?_, ?_, ?_, ?_⟩
  · have h := Nat.lt_div_mul_add (a := l * 10000) hz
    rw [Nat.add_mul, Nat.one_mul]; exact h
  · have h := Nat.lt_div_mul_add (a := l * 10000 + z - 1) hz
    omega
  · exact Nat.div_le_div_right (by omega)
  · have h1 : (l * 10000 + z - 1) / z ≤ (l * 10000 + z) / z := Nat.div_le_div_right (by omega)
    rw [Nat.add_div_right _ hz] at h1
    exact h1

/-- **§ 219 Abs 1, Beispiel:** Rente von 6 000 Euro im Jahr bei 3 % Zinsen: Deckungskapital 200 000 Euro in beiden Rundungen. Leistung von einem Euro bei 3 %: 33,33 Euro abgerundet, 33,34 Euro aufgerundet. Zinssatz null: unmöglich. -/
theorem deckungskapital219_beispiel :
    deckungskapital219 .ab 600000 300 = some 20000000 ∧ deckungskapital219 .auf 600000 300 = some 20000000 ∧
    deckungskapital219 .ab 100 300 = some 3333 ∧ deckungskapital219 .auf 100 300 = some 3334 ∧
    deckungskapital219 .auf 100 0 = none := by decide

/-- **§§ 219 bis 223 (für alle Arten, Forderungen und Zuweisungen):** Bar, angelegt und übernommen zusammen ergeben genau die Zuweisung, und diese übersteigt nie den Gesamtbetrag samt Nebengebühren. -/
theorem behandlung219_hoechstens (f : Forderung219) (a : Anspruch216) (z : Nat) (w : Zuweisung219)
    (h : behandlung219 f a z = some w) : w.bar + w.angelegt + w.uebernommen = z ∧ z ≤ gesamt216 a := by
  unfold behandlung219 at h
  split at h
  · cases h
  · rename_i hz
    cases h
    cases f with
    | aufloesend v => cases v <;> simp [gesamt216] at hz ⊢ <;> omega
    | _ => simp [aufteilung216, gesamt216] at hz ⊢ <;> omega

/-- **§§ 219 bis 223 (für alle Arten, Forderungen und Zuweisungen):** Unmöglich (`none`) genau dann, wenn die Zuweisung den Gesamtbetrag samt Nebengebühren übersteigt. -/
theorem behandlung219_unmoeglich (f : Forderung219) (a : Anspruch216) (z : Nat) :
    behandlung219 f a z = none ↔ gesamt216 a < z := by
  unfold behandlung219
  split <;> simp_all

/-- **§§ 219 bis 223 (Beispiele):** Forderung mit 1 000 Euro Nebengebühren und 20 000 Euro Kapital, Zuweisung 15 000 Euro. Rente und aufschiebende Bedingung: 1 000 Euro bar, 14 000 Euro angelegt; auflösende Bedingung bar, nach verweigerter Sicherstellung ganz angelegt; Barzahlung ganz bar; Übernahme: 1 000 Euro bar, 14 000 Euro übernommen; unverzinslich betagt: ganz angelegt. Zuweisung genau 21 000 Euro: ganz bar; 21 000,01 Euro: unmöglich. -/
theorem behandlung219_beispiele :
    behandlung219 .rente ⟨100000, 2000000⟩ 1500000 = some ⟨100000, 1400000, 0⟩ ∧
    behandlung219 .aufschiebend ⟨100000, 2000000⟩ 1500000 = some ⟨100000, 1400000, 0⟩ ∧
    behandlung219 (.aufloesend false) ⟨100000, 2000000⟩ 1500000 = some ⟨1500000, 0, 0⟩ ∧
    behandlung219 (.aufloesend true) ⟨100000, 2000000⟩ 1500000 = some ⟨0, 1500000, 0⟩ ∧
    behandlung219 .bar ⟨100000, 2000000⟩ 1500000 = some ⟨1500000, 0, 0⟩ ∧
    behandlung219 .uebernahme ⟨100000, 2000000⟩ 1500000 = some ⟨100000, 0, 1400000⟩ ∧
    behandlung219 .betagtBar ⟨100000, 2000000⟩ 1500000 = some ⟨0, 1500000, 0⟩ ∧
    behandlung219 .bar ⟨100000, 2000000⟩ 2100000 = some ⟨2100000, 0, 0⟩ ∧
    behandlung219 .bar ⟨100000, 2000000⟩ 2100001 = none ∧
    behandlung219 .rente ⟨100000, 2000000⟩ 50000 = some ⟨50000, 0, 0⟩ := by decide

/-- **§ 223 Abs 2 mit § 201 Abs 1 Satz 3 (für alle Forderungen und möglichen Zuweisungen):** Der übernommene Teil ist genau der Betrag, um den die Forderung eines einverstandenen Pfandgläubigers den Erlag mindert (`Lasten200.betrag201`), wenn ihre Deckung die Zuweisung nach den bar berichtigten Nebengebühren ist; ohne Einverständnis (Barzahlung) mindert sie nichts, und es wird nichts übernommen. -/
theorem uebernahme223_wie_201 (a : Anspruch216) (z : Nat) (hz : z ≤ gesamt216 a) :
    (behandlung219 .uebernahme a z).map (·.uebernommen) =
      some (Lasten200.betrag201 (.forderung a.kapital (z - a.neben) true)) ∧
    (behandlung219 .bar a z).map (·.uebernommen) =
      some (Lasten200.betrag201 (.forderung a.kapital (z - a.neben) false)) := by
  have h : ¬ gesamt216 a < z := Nat.not_lt.mpr hz
  simp [behandlung219, h, aufteilung216, Lasten200.betrag201, Nat.min_comm]

/-- **§ 219 Abs 1 mit §§ 216 und 218 (Beispiel):** Masse 230 000 Euro. Erste Hypothek 100 000 Euro; dann die Rente von 6 000 Euro im Jahr (3 %, Deckungskapital 200 000 Euro) mit 4 000 Euro Rückständen; dann eine Hypothek von 50 000 Euro. Die Rente erhält 130 000 Euro: 4 000 Euro Rückstände bar, 126 000 Euro Deckungskapital angelegt; die spätere Hypothek fällt mit 50 000 Euro aus, die Rente mit 74 000 Euro. -/
theorem rente219_beispiel :
    anspruch219 .auf 400000 600000 300 = some ⟨400000, 20000000⟩ ∧
    (let o : Ordnung216 := ⟨[], [], [], [[⟨0, 10000000⟩], [⟨400000, 20000000⟩], [⟨0, 5000000⟩]], 0, [], [], []⟩
     verteilung216 .abwaerts 23000000 o =
       some ([[], [], [], [10000000], [], [13000000], [0], []], 0) ∧
     ausfaelle219 .abwaerts 23000000 o = some [[], [], [], [0], [], [7400000], [5000000], []] ∧
     behandlung219 .rente ⟨400000, 20000000⟩ 13000000 = some ⟨400000, 12600000, 0⟩ ∧
     kapital219 13000000 20000000 = .offen) := by
  decide

/-- **§ 219 Abs 2 (für alle Rundungen, Beträge und Ausfälle):** Überwiesenes und Rest für den Verpflichteten übersteigen nie den frei werdenden Betrag; kein Berechtigter erhält mehr als seinen Ausfall; reicht der Betrag für alle Ausfälle, wird er genau aufgeteilt. -/
theorem frei219_hoechstens (r : Rundung125) (k : Nat) (l : List (List Nat)) :
    ((frei219 r k l).1.map List.sum).sum + (frei219 r k l).2 ≤ k ∧
    ((l.map List.sum).sum ≤ k → ((frei219 r k l).1.map List.sum).sum + (frei219 r k l).2 = k) ∧
    ∀ p ∈ (frei219 r k l).1.zip l, ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2 :=
  ⟨(Verteilung122.stufen124_erhaltung r k l).1, (Verteilung122.stufen124_erhaltung r k l).2,
    (Verteilung122.stufen124_je r k l).2⟩

/-- **§ 219 Abs 2 (Beispiel):** Frei werdendes Kapital 126 000 Euro, Ausfälle 74 000 Euro (die Rente selbst, zuerst) und 50 000 Euro: beide voll, 2 000 Euro an den Verpflichteten. Nur 100 000 Euro frei: 74 000 und 26 000 Euro, nichts an den Verpflichteten. Zwei gleichrangige Ausfälle von 30 000 und 10 000 Euro aus 20 000 Euro: 15 000 und 5 000 Euro. Im Voraus, soweit tunlich. -/
theorem frei219_beispiel :
    frei219 .abwaerts 12600000 [[7400000], [5000000]] = ([[7400000], [5000000]], 200000) ∧
    frei219 .abwaerts 10000000 [[7400000], [5000000]] = ([[7400000], [2600000]], 0) ∧
    frei219 .abwaerts 2000000 [[3000000, 1000000]] = ([[1500000, 500000]], 0) ∧
    imVoraus219 .ja = .besteht ∧ imVoraus219 .offen = .offen ∧ imVoraus219 .nein = .nichtGeregelt := by decide

/-- **§ 219 Abs 1 mit § 214 Abs 2 (Beispiele):** Kapitalabfindung nur mit Einverständnis aller (`Verteilung209.einverstaendnis214`); ohne ausgeschlossen; ohne den Verpflichteten (Sichten des § 214 Abs 2 verschieden) `offen`. -/
theorem abfindung219_beispiele :
    abfindung219 (Verteilung209.einverstaendnis214 true true) = .besteht ∧
    abfindung219 (Verteilung209.einverstaendnis214 false false) = .ausgeschlossen ∧
    abfindung219 (Verteilung209.einverstaendnis214 true false) = .offen ∧
    abfindung219 .offen = .offen := by decide

/-- **§ 219 Abs 1 (Spannung OGH RS0003360, Grenze):** Deckungskapital 200 000 Euro. Zuweisung 199 999,99 Euro: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung darf das Kapital herangezogen werden (zusammen `offen`). Zuweisung genau 200 000 Euro: beide nichts. -/
theorem kapital219_grenze :
    kapitalNach219 .wortlaut 19999999 20000000 = .nichtGeregelt ∧
    kapitalNach219 .rechtsprechung 19999999 20000000 = .besteht ∧
    kapital219 19999999 20000000 = .offen ∧
    kapital219 20000000 20000000 = .nichtGeregelt := by decide

/-- **§§ 219 bis 223 (Zinsen, Beispiele):** Rente: Gläubiger; auflösend verzinslich: Gläubiger, unverzinslich: Nachstehende; aufschiebend mit Zinsenbezug: Gläubiger, ohne: Nachstehende; betagt: Nachstehende. -/
theorem zinsenAn219_beispiele :
    zinsenAn219 .rente = .glaeubiger ∧ zinsenAn219 (.aufloesend true) = .glaeubiger ∧
    zinsenAn219 (.aufloesend false) = .nachstehende ∧ zinsenAn219 (.aufschiebend true) = .glaeubiger ∧
    zinsenAn219 (.aufschiebend false) = .nachstehende ∧ zinsenAn219 .betagt = .nachstehende := by decide

/-- **§ 220 Abs 4 (Beispiele und Spannungen, OGH RS0002984, RS0003434, RS0112358):** Streitanmerkung und Löschungsklage: wie auflösend bedingt. Anfechtungsklage: Wortlaut `offen`, Rechtsprechung erfasst, außer der Anfechtungsgegner betreibt (ausgeschlossen); zusammen `offen`. Meistbotsrest bei Löschungsklage am Eigentum: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung erfasst (`offen`). Ohne Anmerkung nichts. -/
theorem wieAufloesend220_beispiele :
    wieAufloesend220 .streit = .besteht ∧ wieAufloesend220 .loeschungsklage = .besteht ∧
    wieAufloesendNach220 .rechtsprechung (.anfechtungsklage false) = .besteht ∧
    wieAufloesendNach220 .rechtsprechung (.anfechtungsklage true) = .ausgeschlossen ∧
    wieAufloesend220 (.anfechtungsklage false) = .offen ∧
    wieAufloesendNach220 .wortlaut .meistbotsrest = .nichtGeregelt ∧
    wieAufloesendNach220 .rechtsprechung .meistbotsrest = .besteht ∧
    wieAufloesend220 .meistbotsrest = .offen ∧ wieAufloesend220 .keine = .nichtGeregelt := by decide

/-- **§ 220 Abs 2 Satz 3, Grenze und Feiertag:** Letzte Verteilungstagsatzung am Dienstag, 8. 12. 2026 (Feiertag; ein Termin, keine Frist). Bereit erklärt am 8. 12., Sicherheit (geeignet) am 14. 1. 2027 geleistet, Rechtskraft am 15. 1.: nicht verweigert; am 15. 1. geleistet `offen`; am 16. 1. verweigert. Bereit erklärt erst am 9. 12.: verweigert. Keine Erklärung: verweigert. Ungeeignete Sicherheit vor der Rechtskraft: verweigert; Eignung offen: `offen`. Noch keine Rechtskraft, nichts geleistet: `offen`. Rechtskraft vor der Tagsatzung: unmöglich; am Tag der Tagsatzung möglich (dann am selben Tag geleistet `offen`). -/
theorem verweigert220_grenze :
    verweigert220 (some (kt 2026 12 8)) (kt 2026 12 8) (some (kt 2027 1 14)) (some (kt 2027 1 15)) .ja = some .nein ∧
    verweigert220 (some (kt 2026 12 8)) (kt 2026 12 8) (some (kt 2027 1 15)) (some (kt 2027 1 15)) .ja = some .offen ∧
    verweigert220 (some (kt 2026 12 8)) (kt 2026 12 8) (some (kt 2027 1 15)) (some (kt 2027 1 15)) .nein = some .ja ∧
    verweigert220 (some (kt 2026 12 8)) (kt 2026 12 8) (some (kt 2027 1 16)) (some (kt 2027 1 15)) .ja = some .ja ∧
    verweigert220 (some (kt 2026 12 9)) (kt 2026 12 8) (some (kt 2027 1 14)) (some (kt 2027 1 15)) .ja = some .ja ∧
    verweigert220 none (kt 2026 12 8) none (some (kt 2027 1 15)) .ja = some .ja ∧
    verweigert220 (some (kt 2026 12 1)) (kt 2026 12 8) (some (kt 2027 1 14)) (some (kt 2027 1 15)) .nein = some .ja ∧
    verweigert220 (some (kt 2026 12 1)) (kt 2026 12 8) (some (kt 2027 1 14)) (some (kt 2027 1 15)) .offen = some .offen ∧
    verweigert220 (some (kt 2026 12 1)) (kt 2026 12 8) (some (kt 2026 12 20)) none .ja = some .nein ∧
    verweigert220 (some (kt 2026 12 1)) (kt 2026 12 8) none none .ja = some .offen ∧
    verweigert220 (some (kt 2026 12 1)) (kt 2026 12 8) none (some (kt 2027 1 15)) .ja = some .ja ∧
    verweigert220 (some (kt 2026 12 1)) (kt 2026 12 8) none (some (kt 2026 12 7)) .ja = none ∧
    verweigert220 (some (kt 2026 12 8)) (kt 2026 12 8) (some (kt 2026 12 8)) (some (kt 2026 12 8)) .ja = some .offen := by
  decide +kernel

/-- **§ 220 Abs 1 und 2 (für alle Wertungen, Forderungen und möglichen Zuweisungen):** Ist anzulegen (`anlage220` `besteht`), ist die verweigerte Sicherstellung `ja`, und die Zuweisung ist ganz angelegt; ist die Anlage ausgeschlossen, ist sie `nein`, und es wird ganz bar zugewiesen; `offen` nur bei offener Verweigerung. -/
theorem anlage220_behandlung (w : Wertung) (a : Anspruch216) (z : Nat) (hz : z ≤ gesamt216 a) :
    (anlage220 w = .besteht ↔ w = .ja) ∧ (anlage220 w = .ausgeschlossen ↔ w = .nein) ∧
    (anlage220 w = .offen ↔ w = .offen) ∧
    behandlung219 (.aufloesend true) a z = some ⟨0, z, 0⟩ ∧ behandlung219 (.aufloesend false) a z = some ⟨z, 0, 0⟩ := by
  have h : ¬ gesamt216 a < z := Nat.not_lt.mpr hz
  cases w <;> simp [anlage220, behandlung219, h]

/-- **§ 222 Abs 2 (für alle Rundungen, Forderungen und Reste):** Die Beiträge der Massen übersteigen zusammen nie die Forderung samt Nebengebühren, und keine Masse trägt mehr bei als ihren Rest. -/
theorem beitrag222_hoechstens (r : Rundung125) (f : Nat) (reste bs : List Nat) (h : beitrag222 r f reste = some bs) :
    bs.sum ≤ f ∧ bs.length = reste.length ∧ ∀ p ∈ bs.zip reste, p.1 ≤ p.2 := by
  unfold beitrag222 at h
  split at h
  · cases h
  · cases h
    exact Verteilung122.tilgung125_hoechstens r f reste

/-- **§ 222 Abs 2 (Beispiele):** Reste 300 000 und 100 000 Euro, Forderung 200 000 Euro: 150 000 und 50 000 Euro. Forderung 500 000 Euro: die ganzen Reste. Drei Reste zu je 100 Euro, Forderung 100 Euro: abgerundet je 33,33 Euro, mit dem Rest an die erste 33,34 Euro. Nur eine Liegenschaft: unmöglich. -/
theorem beitrag222_beispiele :
    beitrag222 .abwaerts 20000000 [30000000, 10000000] = some [15000000, 5000000] ∧
    beitrag222 .abwaerts 50000000 [30000000, 10000000] = some [30000000, 10000000] ∧
    beitrag222 .abwaerts 10000 [10000, 10000, 10000] = some [3333, 3333, 3333] ∧
    beitrag222 .restAnErsten 10000 [10000, 10000, 10000] = some [3334, 3333, 3333] ∧
    beitrag222 .abwaerts 10000 [10000] = none := by decide

/-- **§ 222 Abs 4 Satz 1 (für alle Forderungen und Einheitswerte):** Abgerundet übersteigen die Anteile die Forderung nie; mit dem Rest an die erste Liegenschaft ergeben sie genau die Forderung. -/
theorem anteil222_summe (f : Nat) (ew a b : List Nat) (ha : anteil222 .abwaerts f ew = some a)
    (hb : anteil222 .restAnErsten f ew = some b) : a.sum ≤ f ∧ b.sum = f := by
  unfold anteil222 at ha hb
  split at ha
  · cases ha
  · rename_i hc
    simp only [Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq, not_or] at hc
    simp only [hc.1, hc.2, decide_false, Bool.false_or, beq_iff_eq, ↓reduceIte] at hb
    have hs := Verteilung122.summe_anteile125 f ew.sum ew
    have hpos : 0 < ew.sum := Nat.pos_of_ne_zero hc.2
    have he : ew.sum * f / ew.sum = f := by rw [Nat.mul_comm]; exact Nat.mul_div_cancel f hpos
    rw [he] at hs
    cases ha
    refine ⟨hs, ?_⟩
    revert hb hs
    generalize hx : List.map (fun b => b * f / ew.sum) ew = x
    intro hb hs
    cases x with
    | nil =>
      exfalso
      rw [List.map_eq_nil_iff] at hx
      subst hx
      simp at hc
    | cons y ys =>
      simp only [Option.some.injEq] at hb
      subst hb
      simp only [List.sum_cons] at hs ⊢
      omega

/-- **§ 222 Abs 4 Satz 1 (Beispiel):** Forderung 90 000 Euro, Einheitswerte 20 000, 10 000 und 10 000 Euro (die dritte Liegenschaft wird nicht versteigert): Anteile 45 000, 22 500 und 22 500 Euro. Forderung 100 Euro, drei gleiche Einheitswerte: 33,33 Euro je, mit dem Rest an die erste 33,34 Euro. Zwei Liegenschaften im Verhältnis 1 : 3: 25 und 75 Euro. Nur eine Liegenschaft oder Einheitswerte null: unmöglich. -/
theorem anteil222_beispiel :
    anteil222 .abwaerts 9000000 [2000000, 1000000, 1000000] = some [4500000, 2250000, 2250000] ∧
    anteil222 .abwaerts 10000 [500, 500, 500] = some [3333, 3333, 3333] ∧
    anteil222 .restAnErsten 10000 [500, 500, 500] = some [3334, 3333, 3333] ∧
    anteil222 .abwaerts 10000 [500, 1500] = some [2500, 7500] ∧
    anteil222 .abwaerts 10000 [500] = none ∧
    anteil222 .abwaerts 10000 [0, 0] = none := by decide

/-- **§ 222 Abs 3 (für alle Anteile, Beträge und Ausfälle):** Kein Ersatz übersteigt den Ausfall der Nachstehenden oder das, was der Gläubiger aus ihrer Masse mehr genommen hat als nach Abs 2; nimmt er insgesamt nicht mehr als nach Abs 2, ist der ganze Ersatz aus den Beträgen gedeckt, die nach Abs 2 auf die Forderung entfallen wären und nicht verwendet wurden (`fonds222`). -/
theorem ersatz222_gedeckt : ∀ (vs ts as es : List Nat), ersatz222 vs ts as = some es →
    (∀ p ∈ es.zip as, p.1 ≤ p.2) ∧ es.sum + vs.sum ≤ (fonds222 vs ts).sum + ts.sum
  | [], [], [], es, h => by simp [ersatz222] at h; subst h; simp [fonds222]
  | v :: vs, t :: ts, a :: as, es, h => by
    simp only [ersatz222] at h
    cases hr : ersatz222 vs ts as with
    | none => simp [hr] at h
    | some r =>
      simp only [hr, Option.map_some, Option.some.injEq] at h
      subst h
      have ih := ersatz222_gedeckt vs ts as r hr
      refine ⟨?_, ?_⟩
      · intro p hp
        simp only [List.zip_cons_cons, List.mem_cons] at hp
        rcases hp with rfl | hp
        · simp; omega
        · exact ih.1 p hp
      · simp only [List.sum_cons, fonds222]; omega
  | [], [], _ :: _, _, h | [], _ :: _, _, _, h | _ :: _, [], _, _, h | _ :: _, _ :: _, [], _, h => by
    simp [ersatz222] at h

/-- **§ 222 Abs 2 und 3 (Beispiel):** Reste 300 000 und 100 000 Euro, Forderung 200 000 Euro; nach Abs 2 je 150 000 und 50 000 Euro. Der Gläubiger nimmt 200 000 Euro ganz aus der ersten Masse; deren Nachstehender fällt mit 80 000 Euro aus: Ersatz 50 000 Euro (so viel wäre nach Abs 2 auf die zweite Masse entfallen und ist dort frei). Ausfall nur 30 000 Euro: Ersatz 30 000 Euro. -/
theorem ersatz222_beispiel :
    beitrag222 .abwaerts 20000000 [30000000, 10000000] = some [15000000, 5000000] ∧
    ersatz222 [15000000, 5000000] [20000000, 0] [8000000, 0] = some [5000000, 0] ∧
    ersatz222 [15000000, 5000000] [20000000, 0] [3000000, 0] = some [3000000, 0] ∧
    fonds222 [15000000, 5000000] [20000000, 0] = [0, 5000000] ∧
    ersatz222 [15000000] [20000000, 0] [3000000, 0] = none := by decide

/-- **§ 222 Abs 3 und 4 (beide Spannungen zum Ersatzanspruch):** Tagsatzung am Feiertag 8. 12. 2026. Ersatz 50 000 Euro, erhoben am 8. 12.: besteht. Erhoben am 9. 12.: nach dem Wortlaut keine Frist, nach der Rechtsprechung ausgeschlossen (zusammen `offen`). Liegenschaftsanteil: Wortlaut über § 238 `offen`, Rechtsprechung besteht. Kein Ersatz: nichts. -/
theorem ersatzanspruch222_wortlaut_und_rechtsprechung :
    ersatzanspruch222 .liegenschaft (some (kt 2026 12 8)) (kt 2026 12 8) 5000000 = .besteht ∧
    ersatzanspruchNach222 .wortlaut .liegenschaft (some (kt 2026 12 9)) (kt 2026 12 8) 5000000 = .besteht ∧
    ersatzanspruchNach222 .rechtsprechung .liegenschaft (some (kt 2026 12 9)) (kt 2026 12 8) 5000000 = .ausgeschlossen ∧
    ersatzanspruch222 .liegenschaft (some (kt 2026 12 9)) (kt 2026 12 8) 5000000 = .offen ∧
    ersatzanspruch222 .liegenschaft none (kt 2026 12 8) 5000000 = .offen ∧
    ersatzanspruchNach222 .wortlaut (.anteil false) (some (kt 2026 12 8)) (kt 2026 12 8) 5000000 = .offen ∧
    ersatzanspruchNach222 .rechtsprechung (.anteil false) (some (kt 2026 12 8)) (kt 2026 12 8) 5000000 = .besteht ∧
    ersatzanspruch222 .baurecht (some (kt 2026 12 8)) (kt 2026 12 8) 5000000 = .offen ∧
    ersatzanspruch222 .liegenschaft (some (kt 2026 12 8)) (kt 2026 12 8) 0 = .nichtGeregelt := by
  decide +kernel

/-- **§ 222 Abs 4 Satz 3 und 4 (Beispiele, Spannung OGH RS0134878):** Gleichzeitig gelöscht: im Rang der Simultanhypothek. Vorzeitig gelöscht: Wortlaut nichts, Rechtsprechung laufender Rang (zusammen `offen`). Einverleibung nur auf Antrag, wenn nicht alle versteigert und Ersatz über null. -/
theorem rang222_beispiele :
    rang222 false .simultan = .besteht ∧ rang222 false .laufend = .nichtGeregelt ∧
    rangNach222 .rechtsprechung true .laufend = .besteht ∧ rangNach222 .rechtsprechung true .simultan = .ausgeschlossen ∧
    rang222 true .simultan = .offen ∧ rang222 true .laufend = .offen ∧
    einverleibung222 true true 1 = .besteht ∧ einverleibung222 true false 1 = .nichtGeregelt ∧
    einverleibung222 false true 1 = .nichtGeregelt ∧ einverleibung222 true true 0 = .nichtGeregelt := by decide

/-- **§ 223 Abs 1 Satz 2, Grenze und Feiertag:** Verteilungstagsatzung am 8. 12. 2026: Erklärung am 8. 12. noch möglich, am 9. 12. sagt Satz 2 nichts; ohne Erklärung nichts. -/
theorem uebernahme223_grenze :
    uebernahme223 (some (kt 2026 12 8)) (kt 2026 12 8) = .besteht ∧
    uebernahme223 (some (kt 2026 12 9)) (kt 2026 12 8) = .nichtGeregelt ∧
    uebernahme223 none (kt 2026 12 8) = .nichtGeregelt := by decide +kernel

/-- **§ 223 Abs 4 Satz 1 (Beispiel):** Zuschlag am 1. 1. 2027, Fälligkeit am 1. 1. 2028 (365 Tage), unverzinsliche Forderung 10 000 Euro, gesetzliche Zinsen 4 %: 400 Euro; ein Tag früher fällig: 398,90 Euro. Fällig am Tag des Zuschlags: keine Zinsen. Fällig vor dem Zuschlag: keine betagte Forderung. -/
theorem zinsen223_beispiel :
    zinsen223 (kt 2027 1 1) (kt 2028 1 1) 1000000 40 = some 40000 ∧
    zinsen223 (kt 2027 1 1) (kt 2027 12 31) 1000000 40 = some 39890 ∧
    zinsen223 (kt 2027 1 1) (kt 2027 1 1) 1000000 40 = some 0 ∧
    zinsen223 (kt 2027 1 1) (kt 2026 12 31) 1000000 40 = none := by decide +kernel

end AustrianLawLean.EO.Ansprueche219
