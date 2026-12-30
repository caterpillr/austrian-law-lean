import AustrianLawLean.Grundlagen.Wertung

/-!
# Schulderlass, Progressionsermäßigung und Patentverwertung (§§ 36, 37, 38 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 36 (`NOR40240429`), § 37 (`NOR40282700`), § 38 (`NOR40087697`).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 37 `NOR40275480`.

§ 36 mildert die Steuer auf Gewinne aus einem Schulderlass im Insolvenzverfahren; § 37 ermäßigt die Progression (halber Durchschnittssteuersatz für außerordentliche Einkünfte und besondere Waldnutzungen) oder verteilt bestimmte Einkünfte auf drei oder fünf Jahre; § 38 gibt dem Erfinder dieselbe Ermäßigung für Einkünfte aus der Verwertung von Patenten. Das Modul rechnet den Schulderlass, den ermäßigten Satz, die Verteilung samt Grenzen (sieben Jahre, 60. Lebensjahr, 22 000 und 730 Euro) und die Voraussetzungen des § 38 nach. Der Veräußerungsgewinn und sein Freibetrag stehen in `EStG.Mitunternehmerverluste` (§ 24), der Tarif in `EStG.Tarif`.

Zitate:
* **§ 36 EStG 1988:**
  * § 36 Abs 1: „Sind im Einkommen eines Steuerpflichtigen aus einem Schulderlass resultierende Gewinne enthalten, hat die Steuerfestsetzung in den Fällen des Abs. 2 nach Maßgabe des Abs. 3 zu erfolgen.“
  * § 36 Abs 2 Satz 1: „Aus dem Schulderlass resultierende Gewinne sind solche, die entstanden sind durch:“
  * § 36 Abs 2 Z 1: „Erfüllung eines Sanierungsplans gemäß §§ 140 bis 156 der Insolvenzordnung (IO) oder einer vergleichbaren außergerichtlichen Sanierung,“
  * § 36 Abs 2 Z 2: „Erfüllung eines Zahlungsplanes (§§ 193 bis 198 IO) oder“
  * § 36 Abs 2 Z 3: „Erteilung einer Restschuldbefreiung nach Durchführung eines Abschöpfungsverfahrens (§§ 199 bis 216 IO).“
  * § 36 Abs 3 Satz 1: „Für die Steuerfestsetzung gilt:“
  * § 36 Abs 3 Z 1: „Es ist die Steuer vom Einkommen sowohl einschließlich als auch ausschließlich der aus dem Schulderlass resultierenden Gewinne zu berechnen und daraus der Unterschiedsbetrag zu ermitteln.“
  * § 36 Abs 3 Z 2: „Auf den nach Z 1 ermittelten Unterschiedsbetrag ist der dem Schulderlass entsprechende Prozentsatz (100 Prozent abzüglich der Quote) anzuwenden.“
  * § 36 Abs 3 Z 3: „Der nach Z 2 ermittelte Betrag ist von der Steuer abzuziehen, die sich aus dem Einkommen einschließlich der aus dem Schulderlass resultierenden Gewinne ergibt.“
* **§ 37 EStG 1988:**
  * § 37 Abs 1 Satz 1: „Der Steuersatz ermäßigt sich für“
  * § 37 Abs 1 Strich 1: „außerordentliche Einkünfte (Abs. 5),“
  * § 37 Abs 1 Strich 2: „Einkünfte aus besonderen Waldnutzungen (Abs. 6), soweit diese vorrangig den Verlust aus anderen Holznutzungen und sodann einen weiteren Verlust aus demselben forstwirtschaftlichen Betriebszweig, in dem die Einkünfte aus besonderer Waldnutzung angefallen sind, übersteigen,“
  * § 37 Abs 1 Strich 3: „Einkünfte aus der Verwertung patentrechtlich geschützter Erfindungen (§ 38)“
  * § 37 Abs 1 Schlussteil: „auf die Hälfte des auf das gesamte Einkommen entfallenden Durchschnittssteuersatzes.“
  * § 37 Abs 2 Satz 1: „Über Antrag sind nachstehende Einkünfte, beginnend mit dem Veranlagungsjahr, dem der Vorgang zuzurechnen ist, gleichmäßig verteilt auf drei Jahre anzusetzen:“
  * § 37 Abs 2 Z 1: „Veräußerungsgewinne im Sinne des § 24, wenn seit der Eröffnung oder dem letzten entgeltlichen Erwerbsvorgang sieben Jahre verstrichen sind.“
  * § 37 Abs 2 Z 2 Satz 1: „Entschädigungen im Sinne des § 32 Abs. 1 Z 1, wenn überdies im Falle der lit. a oder b der Zeitraum, für den die Entschädigungen gewährt werden, mindestens sieben Jahre beträgt.“
  * § 37 Abs 3 Satz 1: „Über Antrag sind stille Reserven, die deswegen aufgedeckt werden, weil Wirtschaftsgüter durch behördlichen Eingriff oder zur Vermeidung eines solchen nachweisbar unmittelbar drohenden Eingriffs aus dem Betriebsvermögen ausscheiden, beginnend mit dem Veranlagungsjahr, dem der Vorgang zuzurechnen ist, gleichmäßig verteilt auf fünf Jahre anzusetzen.“
  * § 37 Abs 3 Satz 2: „Diese Bestimmung ist nicht anzuwenden, soweit stille Reserven nach § 12 übertragen oder einer Übertragungsrücklage zugeführt werden.“
  * § 37 Abs 4 Satz 1: „Über Antrag sind Einkünfte gemäß § 21 gleichmäßig auf drei Jahre verteilt anzusetzen.“
  * § 37 Abs 4 Satz 2: „Dabei gilt:“
  * § 37 Abs 4 Z 1 Satz 1: „In die Verteilung einzubeziehen sind:“
  * § 37 Abs 4 Z 1 lit a: „Einkünfte aus dem Betrieb von Landwirtschaft, Forstwirtschaft, Weinbau, Gartenbau, Obstbau, Gemüsebau und aus allen Betrieben, die Pflanzen und Pflanzenteile mit Hilfe der Naturkräfte gewinnen;“
  * § 37 Abs 4 Z 1 lit b: „Einkünfte aus Tierzucht- und Tierhaltungsbetrieben im Sinne des § 30 Abs. 3 bis 7 des Bewertungsgesetzes 1955;“
  * § 37 Abs 4 Z 1 lit c: „Einkünfte aus Binnenfischerei, Fischzucht und Teichwirtschaft und aus Bienenzucht;“
  * § 37 Abs 4 Z 1 lit d: „Einkünfte aus übrigem land- und forstwirtschaftlichem Vermögen im Sinne des § 50 des Bewertungsgesetzes 1955,“
  * § 37 Abs 4 Z 1 Schlussteil: „wenn diese durch Teilpauschalierung (Betriebsausgabenpauschalierung), Einnahmen-Ausgaben-Rechnung oder Buchführung ermittelt worden sind.“
  * § 37 Abs 4 Z 2 Satz 1: „Folgende Einkünfte gemäß Z 1 sind nicht in die Verteilung einzubeziehen:“
  * § 37 Abs 4 Z 2 lit a: „Einkünfte aus Nebenerwerb und Nebentätigkeiten, aus be- und/oder verarbeiteten eigenen oder zugekauften Urprodukten, aus dem Wein- und Mostbuschenschank und dem Almausschank;“
  * § 37 Abs 4 Z 2 lit b: „Einkünfte gemäß § 27;“
  * § 37 Abs 4 Z 2 lit c: „Einkünfte aus nicht regelmäßig im Betrieb anfallenden Vorgängen (insbesondere Einkünfte aus der Veräußerung von Grundstücken und Einkünfte aus der Einräumung von Rechten);“
  * § 37 Abs 4 Z 2 lit d: „Entschädigungen im Sinne des § 32 Abs. 1 Z 1 lit. a und b, wenn sie gemäß Abs. 2 verteilt angesetzt werden;“
  * § 37 Abs 4 Z 2 lit e: „Einkünfte aus besonderen Waldnutzungen, für die sich der Steuersatz gemäß Abs. 1 iVm 6 ermäßigt;“
  * § 37 Abs 4 Z 2 lit f: „Einkünfte, die gemäß Abs. 3 verteilt angesetzt werden;“
  * § 37 Abs 4 Z 2 lit g: „Übergangsgewinne und Übergangsverluste;“
  * § 37 Abs 4 Z 2 lit h: „Veräußerungsgewinne gemäß § 24.“
  * § 37 Abs 4 Z 3 Satz 1: „Erfasst die Verteilung nicht sämtliche Einkünfte aus dem Betrieb, ist die Verteilung nur zulässig, wenn aus den Aufzeichnungen klar erkennbar ist, welche Einkünfte in die Verteilung einbezogen wurden und wie sie ermittelt wurden.“
  * § 37 Abs 4 Z 3 Satz 2: „Nicht eindeutig zuordenbare Betriebsausgaben sind nach dem Verhältnis der Betriebseinnahmen aus zu verteilenden Einkünften und nicht zu verteilenden Einkünften aufzuteilen.“
  * § 37 Abs 4 Z 3 Satz 3: „Ist eine derartige Aufteilung nicht möglich, sind die nicht eindeutig zuordenbaren Betriebsausgaben zur Gänze bei den zu verteilenden Einkünften zu berücksichtigen.“
  * § 37 Abs 4 Z 4: „Zu verteilen ist der positive Saldo aus den zu verteilenden Einkünften des Betriebes, höchstens aber die gesamten aus dem Betrieb erzielten positiven Einkünfte gemäß § 21.“
  * § 37 Abs 4 Z 5: „Die Einkünfte gemäß Z 1 sind im Veranlagungsjahr und den beiden Folgejahren jeweils zu einem Drittel zu berücksichtigen.“
  * § 37 Abs 4 Z 6: „Der Antrag betrifft alle verteilungsfähigen Einkünfte eines Betriebes und ist bis zur Beendigung (Z 7) für die Folgejahre bindend.“
  * § 37 Abs 4 Z 7 Satz 1: „Die Verteilung endet, wenn einer der folgenden Umstände eingetreten ist:“
  * § 37 Abs 4 Z 7 lit a: „Tod des Steuerpflichtigen;“
  * § 37 Abs 4 Z 7 lit b: „Wegfall der Voraussetzung für die Verteilung sowie Betriebsveräußerung, Betriebsaufgabe oder Veräußerung oder Aufgabe der Betätigung, aus der zu verteilende Einkünfte stammen;“
  * § 37 Abs 4 Z 7 lit c: „Übertragung des Betriebes oder Teilbetriebes, aus dem zu verteilende Einkünfte stammen, im Wege einer Umgründung gemäß Art. III, Art. IV oder Art. V des Umgründungssteuergesetzes;“
  * § 37 Abs 4 Z 7 lit d: „Unentgeltliche Übertragung des Betriebes oder der Betätigung, aus der zu verteilende Einkünfte stammen;“
  * § 37 Abs 4 Z 7 lit e Satz 1: „Widerruf des Antrages auf Verteilung durch den Steuerpflichtigen.“
  * § 37 Abs 4 Z 7 lit e Satz 2: „Im Fall eines Widerrufs kann ein neuerlicher Antrag erst nach Ablauf von fünf Veranlagungsjahren gestellt werden;“
  * § 37 Abs 4 Z 7 lit f Satz 1: „Nichterfüllung oder grob mangelhafte Erfüllung der Aufzeichnungsverpflichtung gemäß Z 3.“
  * § 37 Abs 4 Z 7 lit f Satz 2: „In diesem Fall hat das Finanzamt im Abgabenbescheid festzustellen, dass die Verteilung unterbleibt oder endet; noch ausstehende Drittelbeträge sind in einem Gesamtbetrag im Jahr der Beendigung zu erfassen.“
  * § 37 Abs 4 Z 7 lit f Satz 3: „Ein neuerlicher Antrag kann erst nach Ablauf von fünf Veranlagungsjahren gestellt werden.“
  * § 37 Abs 4 Z 8 Satz 1: „Die Beendigung der Verteilung ist in den Fällen der Z 7 lit. a bis e für das betreffende Jahr bekannt zu geben.“
  * § 37 Abs 4 Z 8 Satz 2: „In den Fällen der Z 7 lit. b bis e hat eine Bekanntgabe zu unterbleiben, wenn die Verteilung in Bezug auf Einkünfte aus einem anderen Betrieb als jenem, auf den sich der Beendigungsgrund bezieht, aufrecht bleiben soll.“
  * § 37 Abs 4 Z 8 Satz 3: „Im Fall der Bekanntgabe der Beendigung ist im Beendigungsjahr und dem Folgejahr die Gesamtsumme der noch nicht erfassten Drittelbeträge jeweils zur Hälfte zu erfassen.“
  * § 37 Abs 4 Z 8 Satz 4: „Abweichend davon gilt bei Beendigung gemäß Z 7 lit. a bis e:“
  * § 37 Abs 4 Z 8 lit a: „Ist das Beendigungsjahr zumindest das zweitfolgende nach der erstmaligen Verteilung, ist auf Antrag der Gesamtbetrag aus den noch zu berücksichtigenden Drittelbeträgen entweder im Jahr der Beendigung zur Gänze oder im Jahr der Beendigung und den nachfolgenden drei Jahren jeweils zu einem Viertel gleichmäßig verteilt zu erfassen.“
  * § 37 Abs 4 Z 8 lit b: „Ist das Beendigungsjahr das der erstmaligen Verteilung folgende Jahr, ist der Gesamtbetrag aus den noch zu berücksichtigenden zwei Drittelbeträgen im Jahr der Beendigung zu erfassen.“
  * § 37 Abs 5 Satz 1: „Außerordentliche Einkünfte sind Veräußerungs- und Übergangsgewinne, wenn die Betriebsveräußerung oder -aufgabe aus folgenden Gründen erfolgt:“
  * § 37 Abs 5 Z 1: „Der Steuerpflichtige ist gestorben und es wird dadurch eine Betriebsveräußerung oder Betriebsaufgabe veranlasst.“
  * § 37 Abs 5 Z 2 Satz 1: „Der Steuerpflichtige ist wegen körperlicher oder geistiger Behinderung in einem Ausmaß erwerbsunfähig, dass er nicht in der Lage ist, seinen Betrieb fortzuführen oder die mit seiner Stellung als Mitunternehmer verbundenen Aufgaben oder Verpflichtungen zu erfüllen.“
  * § 37 Abs 5 Z 2 Satz 2: „Das Vorliegen dieser Voraussetzung ist auf Grundlage eines vom Steuerpflichtigen beigebrachten medizinischen Gutachtens eines allgemein beeideten und gerichtlich zertifizierten Sachverständigen zu beurteilen, es sei denn, es liegt eine medizinische Beurteilung durch den für den Steuerpflichtigen zuständigen Sozialversicherungsträger vor.“
  * § 37 Abs 5 Z 3 Satz 1: „Der Steuerpflichtige hat das 60. Lebensjahr vollendet und stellt seine Erwerbstätigkeit ein.“
  * § 37 Abs 5 Z 3 Satz 2: „Eine Erwerbstätigkeit liegt nicht vor, wenn der Gesamtumsatz aus den ausgeübten Tätigkeiten 22.000 Euro und die gesamten Einkünfte aus den ausgeübten Tätigkeiten 730 Euro im Kalenderjahr nicht übersteigen.“
  * § 37 Abs 5 Schlussteil: „Für Veräußerungs- und Übergangsgewinne steht der ermäßigte Steuersatz nur über Antrag und nur dann zu, wenn seit der Eröffnung oder dem letzten entgeltlichen Erwerbsvorgang sieben Jahre verstrichen sind.“
  * § 37 Abs 6 Satz 1: „Einkünfte aus besonderen Waldnutzungen liegen nur vor, wenn für das stehende Holz kein Bestandsvergleich vorgenommen wird und überdies außerordentliche Waldnutzungen oder Waldnutzungen infolge höherer Gewalt vorliegen.“
  * § 37 Abs 6 Satz 2: „Einkünfte aus außerordentlichen Waldnutzungen sind solche, die aus wirtschaftlichen Gründen geboten sind und über die nach forstwirtschaftlichen Grundsätzen nachhaltig zu erzielenden jährlichen regelmäßigen Nutzungen hinausgehen.“
  * § 37 Abs 6 Satz 3: „Die Betriebsart ist unmaßgeblich.“
  * § 37 Abs 6 Satz 4: „Bei Einkünften aus Waldnutzungen infolge höherer Gewalt hindert die Behandlung eines Teiles der stillen Reserve nach § 12 Abs. 7 nicht die Versteuerung des restlichen Teiles der Einkünfte zum ermäßigten Steuersatz gemäß Abs. 1.“
  * § 37 Abs 7 Satz 1: „Die Progressionsermäßigung nach Abs. 2, Abs. 3 oder Abs. 5 steht nicht zu, wenn Einkünfte nicht in einem Veranlagungszeitraum anfallen.“
  * § 37 Abs 7 Satz 2: „Für Einkünfte, die zum Teil mit dem festen Steuersatz des § 67 versteuert werden, steht keine Progressionsermäßigung zu.“
  * § 37 Abs 9 Satz 1: „Bei der erstmaligen Veranlagung für ein Kalenderjahr sind auf Antrag positive Einkünfte aus selbständiger künstlerischer Tätigkeit im Sinne des § 10 Abs. 3 Z 4 des Umsatzsteuergesetzes 1994 und aus schriftstellerischer Tätigkeit beginnend mit dem Veranlagungsjahr, das zwei Jahre vor dem Kalenderjahr liegt, dem die Einkünfte zuzurechnen sind, gleichmäßig auf drei Jahre zu verteilen.“
  * § 37 Abs 9 Satz 2: „Der Antrag ist in der Steuererklärung für das Kalenderjahr zu stellen, dem die zu verteilenden Einkünfte zuzurechnen sind.“
  * § 37 Abs 9 Satz 3: „Der Antrag ist unwiderruflich.“
  * § 37 Abs 9 Satz 4: „Wird ein derartiger Antrag gestellt, sind die betreffenden Verfahren wiederaufzunehmen.“
* **§ 38 EStG 1988:**
  * § 38 Abs 1 Satz 1: „Sind im Einkommen Einkünfte aus der Verwertung patentrechtlich geschützter Erfindungen durch andere Personen enthalten, so ermäßigt sich der Steuersatz auf die Hälfte des auf das gesamte Einkommen entfallenden Durchschnittssteuersatzes.“
  * § 38 Abs 1 Satz 2: „Diese Begünstigung steht nur dem Erfinder selbst zu.“
  * § 38 Abs 2 Satz 1: „Der patentrechtliche Schutz muß für jenen Zeitraum gegeben sein, für den Lizenzzahlungen erfolgen oder in dem die Erfindung veräußert wird.“
  * § 38 Abs 2 Satz 2: „Die Erfindung muß in jenem Gebiet patentrechtlich geschützt sein, in dem sie im Sinne des Abs. 1 verwertet wird; erfolgt diese Verwertung im Ausland, so genügt es, wenn die Erfindung in Österreich patentrechtlich geschützt ist.“
  * § 38 Abs 3 Satz 1: „Der ermäßigte Steuersatz steht nur für Veranlagungszeiträume zu, für die der Patentschutz nach Abs. 2 aufrecht ist.“
  * § 38 Abs 3 Satz 2: „Der aufrechte Patentschutz ist auf Verlangen der Abgabenbehörde vom Steuerpflichtigen nachzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 36 (0 Treffer), § 37 (0 Treffer), § 38 (0 Treffer). 0 Treffer heißt nur, dass das RIS unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtssätze gefunden).

## Befunde

* Die Ermäßigung nach § 37 Abs 1 wirkt nur auf die begünstigten Einkünfte: Sind alle Einkünfte begünstigt, ist die Steuer genau die Hälfte der Gesamtsteuer (`alles_beguenstigt_haelfte`); ohne begünstigte Einkünfte ist sie null (`ermaessigung_beispiele`).
* Die Sieben-Jahres-Grenze gilt in Abs 2 Z 1, Abs 2 Z 2 lit a und b und Abs 5; nicht bei Entschädigungen für enteignete oder von Enteignung bedrohte Bestandrechte (`sieben_jahre_beidseitig`). Nach § 24 Abs 4 schließt dieselbe Ermäßigung den Freibetrag von 7 300 Euro aus.
* Die Altersgrenze (vollendetes 60. Lebensjahr) und die Bagatellgrenzen für eine weitere Tätigkeit sind beidseitig geprüft (`abs5_grenzfaelle`); dass eine kleine weitere Tätigkeit die Einstellung der Erwerbstätigkeit nicht ausschließt, folgt aus Z 3 Satz 2.
* Wird die Verteilung nach Abs 4 beendet, hängt die Erfassung des Rests davon ab, in welchem Jahr nach dem ersten Verteilungsjahr das geschieht; ab dem zweitfolgenden Jahr gilt ohne Antrag die Grundregel des Satzes 3 (je zur Hälfte im Beendigungsjahr und im Folgejahr), auf Antrag die Wahl nach Satz 4 lit a (`rest_beispiele`).

**Annahmen:** Beträge sind ganze Cent, die Quote in Basispunkten. Die Verteilung auf mehrere Jahre legt einen Rest von Cent je einen in die ersten Jahre (der Text sagt nichts dazu). Bei der Ermäßigung nach § 37 Abs 1 und § 38 Abs 1 rechnet das Modell nur die Steuer auf die begünstigten Einkünfte (halber Durchschnittssteuersatz auf diese); wie der Rest des Einkommens besteuert wird, sagt der Text nicht und ist Eingabe des Aufrufers. Die Zählweise von „fünf Veranlagungsjahren“ in Abs 4 Z 7 lit e und f (ob das Jahr des Widerrufs mitzählt) ist im Text offen und nicht modelliert. „Sieben Jahre verstrichen“ ist als mindestens sieben volle Jahre seit Eröffnung oder letztem entgeltlichen Erwerbsvorgang gelesen. Die Abs 5 Z 2 verlangte Beurteilung der Erwerbsunfähigkeit durch Gutachten ist als `Wertung` Eingabe.

## Nicht modelliert

* @nicht-modelliert p37/abs3/satz1: Die Verteilung selbst ist `verteilen`; der Anwendungsfall (behördlicher Eingriff, nachweisbar unmittelbar drohender Eingriff) ist eine Tatsachenfrage.
* @nicht-modelliert p37/abs4/satz2: Einleitungssatz zu den Ziffern 1 bis 8.
* @nicht-modelliert p37/abs4/z1: Aufzählung der in die Verteilung einzubeziehenden land- und forstwirtschaftlichen Einkünfte nach Betriebsart (lit a bis d) bei Teilpauschalierung, Einnahmen-Ausgaben-Rechnung oder Buchführung: Zuordnung nach Betriebsarten ohne Rechenregel.
* @nicht-modelliert p37/abs4/z2: Aufzählung der nicht einzubeziehenden Einkünfte (Nebenerwerb, Kapitalerträge nach § 27, nicht regelmäßig anfallende Vorgänge, Entschädigungen, besondere Waldnutzungen, Übergangsgewinne, Veräußerungsgewinne): Zuordnung der Einkünfte, keine Rechenregel.
* @nicht-modelliert p37/abs4/z3/satz1: Verteilung nur zulässig, wenn aus den Aufzeichnungen klar erkennbar ist, welche Einkünfte einbezogen wurden und wie sie ermittelt wurden: Anforderung an die Buchführung, keine Rechenregel.
* @nicht-modelliert p37/abs4/z6: Bindung des Antrags für die Folgejahre bis zur Beendigung: Verfahrens- und Bindungswirkung eines Antrags ohne Rechenregel.
* @nicht-modelliert p37/abs4/z7/satz1: Einleitungssatz zu den Beendigungsgründen lit a bis f.
* @nicht-modelliert p37/abs4/z7/lita: Beendigungsgrund Tod des Steuerpflichtigen: Tatsache; die Rechenfolge steht in `restErfassung`.
* @nicht-modelliert p37/abs4/z7/litb: Beendigungsgrund Wegfall der Voraussetzung, Betriebsveräußerung oder -aufgabe: Tatsache; die Rechenfolge steht in `restErfassung`.
* @nicht-modelliert p37/abs4/z7/litc: Beendigungsgrund Umgründung nach dem Umgründungssteuergesetz: Tatsache; die Rechenfolge steht in `restErfassung`.
* @nicht-modelliert p37/abs4/z7/litd: Beendigungsgrund unentgeltliche Übertragung: Tatsache; die Rechenfolge steht in `restErfassung`.
* @nicht-modelliert p37/abs4/z7/lite: Widerruf des Antrags und neuerlicher Antrag erst nach Ablauf von fünf Veranlagungsjahren: Die Zählweise („nach Ablauf von fünf Veranlagungsjahren“, ob das Jahr des Widerrufs mitzählt) lässt der Text offen; deshalb nicht modelliert.
* @nicht-modelliert p37/abs4/z7/litf/satz1: Beendigungsgrund Nichterfüllung oder grob mangelhafte Erfüllung der Aufzeichnungsverpflichtung: Tatsache; die Rechenfolge steht in `restBeiAufzeichnungsmangel`.
* @nicht-modelliert p37/abs4/z7/litf/satz3: Neuerlicher Antrag erst nach Ablauf von fünf Veranlagungsjahren: Zählweise im Text offen, siehe lit e.
* @nicht-modelliert p37/abs4/z8/satz1: Bekanntgabe der Beendigung für das betreffende Jahr: Verfahrensvorschrift.
* @nicht-modelliert p37/abs4/z8/satz2: Unterbleiben der Bekanntgabe, wenn die Verteilung für einen anderen Betrieb aufrecht bleiben soll: Verfahrensvorschrift je Betrieb.
* @nicht-modelliert p37/abs6/satz3: Die Betriebsart ist unmaßgeblich: im Modell ist die Betriebsart keine Eingabe, das Ergebnis hängt nicht von ihr ab.
* @nicht-modelliert p37/abs6/satz4: Bei Waldnutzungen infolge höherer Gewalt hindert die Behandlung eines Teils der stillen Reserve nach § 12 Abs 7 die Ermäßigung für den Rest nicht: Das Modell rechnet nur mit den Einkünften, die ermäßigt besteuert werden sollen (Eingabe der Höhe), die Teilbehandlung ist keine Eingabe.
* @nicht-modelliert p37/abs5/z3/litb/satz2: Die Zurückbehaltung eines kapitalistischen Anteils ist unschädlich: keine eigene Rechenregel, sie ist in der Eingabe zum ganzen Mitunternehmeranteil erfasst.
* @nicht-modelliert p37/abs5/z3/litb/satz4: Die Zurückbehaltung von Wirtschaftsgütern ist unschädlich, wenn die wesentlichen Betriebsgrundlagen übertragen werden: unbestimmter Begriff, fließt in die Eingabe zum ganzen Betrieb ein.
* @nicht-modelliert p37/abs5/z2/satz2: Beweis der Erwerbsunfähigkeit durch Gutachten eines beeideten, gerichtlich zertifizierten Sachverständigen oder medizinische Beurteilung des Sozialversicherungsträgers: Beweismittelregel; das Ergebnis der Beurteilung ist die `Wertung`-Eingabe `erwerbsunfaehig`.
* @nicht-modelliert p37/abs7/satz3: Anmerkung: Abs 8 aufgehoben durch BGBl. I Nr. 111/2010; keine Regel.
* @nicht-modelliert p37/abs9/satz2: Der Antrag ist in der Steuererklärung für das Kalenderjahr zu stellen, dem die Einkünfte zuzurechnen sind: Form- und Verfahrensvorschrift.
* @nicht-modelliert p37/abs9/satz3: Der Antrag ist unwiderruflich: Bindungswirkung ohne Rechenregel.
* @nicht-modelliert p37/abs9/satz4: Wiederaufnahme der betreffenden Verfahren: Verfahrensrecht.
* @nicht-modelliert p38/abs3/satz2: Der aufrechte Patentschutz ist auf Verlangen der Abgabenbehörde nachzuweisen: Beweislastvorschrift.

**Änderung BGBl. I Nr. 129/2026** (§ 37 Abs 5, `NOR40282700`): erstmalig bei der Veranlagung 2027 (§ 124b Z 510, `NOR40282710`); die Zitate oben zu Z 2 und 3 sind die Fassung bis zur Veranlagung 2026 (`NOR40275480`). Neu:
* § 37 Abs 5 Satz 1: „Außerordentliche Einkünfte sind Veräußerungs- und Übergangsgewinne, wenn die Betriebsveräußerung oder -aufgabe (des gesamten Betriebs oder gesamten Mitunternehmeranteils) aus folgenden Gründen erfolgt:“
* § 37 Abs 5 Z 3 Satz 1: „Der Steuerpflichtige hat das 60. Lebensjahr vollendet und ein Betrieb oder Mitunternehmeranteil wird veräußert oder aufgegeben.“
* § 37 Abs 5 Z 3 lit a: „Die Begünstigung nach dieser Ziffer kann der Steuerpflichtige nur einmal im Leben für alle in einem Veranlagungsjahr anfallenden Veräußerungs- und Aufgabegewinne in Anspruch nehmen.“
* § 37 Abs 5 Z 3 lit b: „Die Veräußerung oder Aufgabe eines Mitunternehmeranteils begründet keine außerordentlichen Einkünfte, wenn der Gesellschafter zum Zeitpunkt der Veräußerung oder Aufgabe kapitalistischer Mitunternehmer (§ 23a Abs. 2) ist oder in einem Zeitraum von sieben Jahren davor war.“
* § 124b Z 510 Satz 2: „Für Tätigkeiten ab dem 1. Jänner 2027 liegt eine begünstigungsschädliche Erwerbstätigkeit im Sinne des § 37 Abs. 5 in der Fassung vor dem BGBl. I Nr. 129/2026 nicht vor, wenn die (Betriebs-)Einnahmen aus den ausgeübten Tätigkeiten 55.000 Euro im Kalenderjahr nicht übersteigen.“

Modelliert in `ausserordentlichGrund2027`, `ausserordentlichGrundAlt` (mit `altfallSchaedlich`) und `ausserordentlichGrundImJahr`; `ausserordentlichGrund` und `erwerbstaetigkeitLiegtVor` sind die alte Fassung ohne die Übergangsregel. Nicht modelliert: Die Zurückbehaltung von Wirtschaftsgütern und eines kapitalistischen Anteils ist unschädlich (sie fließt in die Eingabe zum ganzen Betrieb ein).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 38 EStG 1988 | `schulderlass_grenzfaelle`, `verteilung_beispiele`, `abs5_grenzfaelle`, `patent_beispiele`

namespace AustrianLawLean.EStG.Progressionsermaessigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 36: Steuerfestsetzung bei Schulderlass im Insolvenzverfahren -/

/-- Die drei Fälle des Abs 2, in denen aus einem Schulderlass resultierende Gewinne entstehen: Erfüllung
    eines Sanierungsplans (oder einer vergleichbaren außergerichtlichen Sanierung), Erfüllung eines
    Zahlungsplans, Erteilung einer Restschuldbefreiung nach einem Abschöpfungsverfahren.
    @key p36/abs2 -/
inductive Erlassfall where
  | sanierungsplan
  | zahlungsplan
  | restschuldbefreiung
  deriving DecidableEq, Repr

/-- Abs 1 und 3: Sind im Einkommen aus einem Schulderlass resultierende Gewinne enthalten und liegt ein Fall
    des Abs 2 vor, wird (Z 1) die Steuer vom Einkommen einschließlich und ausschließlich dieser Gewinne
    berechnet und der Unterschiedsbetrag ermittelt, (Z 2) auf diesen der dem Schulderlass entsprechende
    Prozentsatz (100 Prozent abzüglich der Quote) angewandt und (Z 3) dieser Betrag von der Steuer
    abgezogen, die sich aus dem Einkommen einschließlich der Gewinne ergibt (Cent; die Quote in
    Basispunkten, 10 000 sind 100 %; der Abzug wird abgerundet). Ohne Fall des Abs 2 bleibt es bei
    der Steuer einschließlich der Gewinne.
    @key p36/abs1, p36/abs3 -/
def steuerBeiSchulderlass (fall : Option Erlassfall) (steuerMitGewinnenCent steuerOhneGewinneCent quoteBp : Nat) :
    Nat :=
  match fall with
  | none => steuerMitGewinnenCent
  | some _ =>
    let unterschied := steuerMitGewinnenCent - steuerOhneGewinneCent
    steuerMitGewinnenCent - unterschied * (10000 - min quoteBp 10000) / 10000

theorem schulderlass_grenzfaelle :
    -- volle Quote (100 %): kein Schulderlass, keine Ermäßigung
    steuerBeiSchulderlass (some .zahlungsplan) 50000 20000 10000 = 50000 ∧
    -- Quote 0 %: Die Steuer auf die Gewinne entfällt ganz
    steuerBeiSchulderlass (some .zahlungsplan) 50000 20000 0 = 20000 ∧
    -- Quote 25 %: 75 % des Unterschiedsbetrags von 30 000 fallen weg
    steuerBeiSchulderlass (some .sanierungsplan) 50000 20000 2500 = 27500 ∧
    steuerBeiSchulderlass none 50000 20000 0 = 50000 := by
  decide

/-- Das Ergebnis liegt zwischen der Steuer ohne und der Steuer mit den Gewinnen. -/
theorem schulderlass_zwischen (f : Erlassfall) (m o q : Nat) (h : o ≤ m) :
    o ≤ steuerBeiSchulderlass (some f) m o q ∧ steuerBeiSchulderlass (some f) m o q ≤ m := by
  unfold steuerBeiSchulderlass
  dsimp only
  have h1 : (m - o) * (10000 - min q 10000) / 10000 ≤ m - o := by
    apply Nat.div_le_of_le_mul
    have : (m - o) * (10000 - min q 10000) ≤ (m - o) * 10000 :=
      Nat.mul_le_mul_left _ (by omega)
    omega
  omega

/-! ## § 37: Progressionsermäßigung -/

/-- Abs 1 und § 38 Abs 1: Der Steuersatz für die begünstigten Einkünfte ermäßigt sich „auf die Hälfte des auf
    das gesamte Einkommen entfallenden Durchschnittssteuersatzes“. Die Steuer auf die begünstigten
    Einkünfte ist also die Hälfte von `steuerGesamt × begünstigte / Einkommen` (Cent, abgerundet).
    Wie das übrige Einkommen besteuert wird, sagt der Text nicht; das Modell lässt es als Eingabe
    des Aufrufers (siehe Annahmen).
    @key p37/abs1/satz1, p37/abs1/strich1, p37/abs1/strich3, p37/abs1/s1, p38/abs1/satz1 -/
def steuerAufBeguenstigteCent (steuerGesamtCent einkommenCent beguenstigteCent : Nat) : Nat :=
  if einkommenCent = 0 then 0 else steuerGesamtCent * beguenstigteCent / (2 * einkommenCent)

theorem ermaessigung_beispiele :
    steuerAufBeguenstigteCent 1000000 4000000 1000000 = 125000 ∧
    steuerAufBeguenstigteCent 1000000 4000000 0 = 0 ∧
    steuerAufBeguenstigteCent 1000000 4000000 4000000 = 500000 ∧
    steuerAufBeguenstigteCent 1000000 0 0 = 0 := by
  decide

/-- Alle Einkünfte begünstigt: genau die Hälfte der Gesamtsteuer. -/
theorem alles_beguenstigt_haelfte (steuer einkommen : Nat) (h : 0 < einkommen) :
    steuerAufBeguenstigteCent (2 * steuer) einkommen einkommen = steuer := by
  unfold steuerAufBeguenstigteCent
  have h0 : einkommen ≠ 0 := by omega
  simp only [h0, ↓reduceIte]
  have : 2 * steuer * einkommen = steuer * (2 * einkommen) := by
    rw [Nat.mul_comm 2 steuer, Nat.mul_assoc]
  rw [this]
  exact Nat.mul_div_cancel steuer (by omega)

/-- Abs 1 Strich 2: Einkünfte aus besonderen Waldnutzungen sind nur begünstigt, „soweit diese vorrangig den
    Verlust aus anderen Holznutzungen und sodann einen weiteren Verlust aus demselben
    forstwirtschaftlichen Betriebszweig“ übersteigen (Cent).
    @key p37/abs1/strich2 -/
def waldnutzungBeguenstigtCent (einkuenfteCent verlustAndereHolznutzungCent weitererVerlustCent : Nat) : Nat :=
  einkuenfteCent - verlustAndereHolznutzungCent - weitererVerlustCent

theorem wald_grenzfall :
    waldnutzungBeguenstigtCent 1000 600 400 = 0 ∧ waldnutzungBeguenstigtCent 1000 600 399 = 1 ∧
    waldnutzungBeguenstigtCent 1000 1500 0 = 0 := by
  decide

/-- Abs 6 Satz 1 und 2: Einkünfte aus besonderen Waldnutzungen liegen nur vor, wenn für das stehende Holz
    kein Bestandsvergleich vorgenommen wird und überdies außerordentliche Waldnutzungen (aus
    wirtschaftlichen Gründen geboten und über die nachhaltig zu erzielenden jährlichen regelmäßigen
    Nutzungen hinausgehend) oder Waldnutzungen infolge höherer Gewalt vorliegen. Die beiden
    Merkmale sind unbestimmt (`Wertung`).
    @key p37/abs6/satz1, p37/abs6/satz2 -/
def besondereWaldnutzung (bestandsvergleich : Bool) (ausserordentlich hoehereGewalt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!bestandsvergleich)) (Wertung.oder ausserordentlich hoehereGewalt)

theorem bestandsvergleich_schlaegt_offen (a h : Wertung) : besondereWaldnutzung true a h = Wertung.nein := by
  simp [besondereWaldnutzung, Wertung.ofBool, Wertung.und]

/-! ### Verteilung auf mehrere Jahre -/

/-- Gleichmäßig auf `n` Jahre verteilen: Jedes Jahr der gleiche Teil; ein Rest von Cent kommt, je einer, in
    die ersten Jahre (der Text regelt den Rest nicht).
    @key p37/abs2/satz1, p37/abs3/satz1, p37/abs4/satz1, p37/abs4/z5 -/
def verteilen (betrag n : Nat) : List Nat :=
  (List.range n).map fun i => betrag / n + (if i < betrag % n then 1 else 0)

/-- Die Jahre der Verteilung: `n` aufeinanderfolgende Veranlagungsjahre ab `beginn`. -/
def verteilungsjahre (beginn n : Nat) : List Nat := (List.range n).map (beginn + ·)

/-- Die verteilten Beträge je Veranlagungsjahr. -/
def verteilt (beginn n betrag : Nat) : List (Nat × Nat) := (verteilungsjahre beginn n).zip (verteilen betrag n)

theorem verteilung_beispiele :
    verteilen 3000 3 = [1000, 1000, 1000] ∧ verteilen 3001 3 = [1001, 1000, 1000] ∧
    verteilen 3002 3 = [1001, 1001, 1000] ∧ (verteilen 3002 3).sum = 3002 ∧
    (verteilen 10000 5).sum = 10000 ∧ (verteilen 10003 5).sum = 10003 ∧
    verteilt 2026 3 3000 = [(2026, 1000), (2027, 1000), (2028, 1000)] := by
  decide

theorem verteilung_laenge (betrag n : Nat) : (verteilen betrag n).length = n := by
  simp [verteilen]

/-- Abs 2 Z 1: Veräußerungsgewinne im Sinn des § 24 sind auf Antrag auf drei Jahre zu verteilen, wenn seit
    der Eröffnung oder dem letzten entgeltlichen Erwerbsvorgang sieben Jahre verstrichen sind.
    @key p37/abs2/z1 -/
def veraeusserungsgewinnVerteilbar (antrag : Bool) (jahreSeitErwerb : Nat) : Bool :=
  antrag && 7 ≤ jahreSeitErwerb

/-- Die vier Arten von Entschädigungen nach § 32 Abs 1 Z 1: entgangene Einnahmen (lit a),
    Aufgabe oder Nichtausübung einer Tätigkeit (lit b), Enteignung von Bestandrechten (lit c und d). -/
inductive Entschaedigung where
  | entgangeneEinnahmen
  | aufgabeTaetigkeit
  | bestandrechtEnteignet
  | bestandrechtDrohend
  deriving DecidableEq, Repr

/-- Abs 2 Z 2: Entschädigungen im Sinn des § 32 Abs 1 Z 1 werden auf Antrag verteilt, „wenn überdies im
    Falle der lit. a oder b der Zeitraum, für den die Entschädigungen gewährt werden, mindestens sieben
    Jahre beträgt“; für die Fälle der lit c und d gilt die Siebenjahresgrenze nicht.
    @key p37/abs2/z2 -/
def entschaedigungVerteilbar (antrag : Bool) (art : Entschaedigung) (zeitraumJahre : Nat) : Bool :=
  antrag &&
    (match art with
     | .entgangeneEinnahmen => 7 ≤ zeitraumJahre
     | .aufgabeTaetigkeit => 7 ≤ zeitraumJahre
     | .bestandrechtEnteignet => true
     | .bestandrechtDrohend => true)

theorem sieben_jahre_beidseitig :
    veraeusserungsgewinnVerteilbar true 6 = false ∧ veraeusserungsgewinnVerteilbar true 7 = true ∧
    veraeusserungsgewinnVerteilbar false 20 = false ∧
    entschaedigungVerteilbar true .entgangeneEinnahmen 6 = false ∧
    entschaedigungVerteilbar true .aufgabeTaetigkeit 7 = true ∧
    entschaedigungVerteilbar true .bestandrechtEnteignet 0 = true := by
  decide

/-- Abs 3: Stille Reserven, die durch behördlichen Eingriff aufgedeckt werden, sind auf Antrag auf fünf
    Jahre zu verteilen, nicht aber, soweit sie nach § 12 übertragen oder einer Übertragungsrücklage
    zugeführt werden (Cent: der zu verteilende Betrag).
    @key p37/abs3/satz2 -/
def stilleReservenZuVerteilenCent (stilleReservenCent uebertragenOderRuecklageCent : Nat) : Nat :=
  stilleReservenCent - uebertragenOderRuecklageCent

/-- Abs 4 Z 4: Zu verteilen ist der positive Saldo aus den zu verteilenden Einkünften des Betriebes, höchstens
    aber die gesamten aus dem Betrieb erzielten positiven Einkünfte gemäß § 21 (Cent).
    @key p37/abs4/z4 -/
def landwirtschaftZuVerteilenCent (saldoCent : Int) (positiveGesamteinkuenfteCent : Nat) : Nat :=
  min saldoCent.toNat positiveGesamteinkuenfteCent

theorem abs4_z4_grenzfaelle :
    landwirtschaftZuVerteilenCent (-5) 100 = 0 ∧ landwirtschaftZuVerteilenCent 80 100 = 80 ∧
    landwirtschaftZuVerteilenCent 150 100 = 100 := by
  decide

/-- Wie die Wahl in Abs 4 Z 8 lit a lautet: alles im Beendigungsjahr oder in vier Vierteln. -/
inductive Wahl where
  | gaenze
  | vierteln
  deriving DecidableEq, Repr

/-- Abs 4 Z 3 Satz 2 und 3: Nicht eindeutig zuordenbare Betriebsausgaben werden „nach dem Verhältnis der
    Betriebseinnahmen aus zu verteilenden Einkünften und nicht zu verteilenden Einkünften“ aufgeteilt;
    „ist eine derartige Aufteilung nicht möglich“ (Lesart: beide Betriebseinnahmen zusammen sind
    null), sind sie „zur Gänze bei den zu verteilenden Einkünften“ zu berücksichtigen. Ergebnis
    (Cent): Anteil bei den zu verteilenden und Anteil bei den nicht zu verteilenden Einkünften; der
    Rest der Division fällt den nicht zu verteilenden Einkünften zu (Lesart, der Text sagt nichts
    zur Rundung).
    @key p37/abs4/z3/satz2, p37/abs4/z3/satz3 -/
def ausgabenAufteilen (gemeinsameAusgabenCent einnahmenVerteilenCent einnahmenNichtVerteilenCent : Nat) :
    Nat × Nat :=
  if einnahmenVerteilenCent + einnahmenNichtVerteilenCent = 0 then (gemeinsameAusgabenCent, 0)
  else
    let anteil := gemeinsameAusgabenCent * einnahmenVerteilenCent /
      (einnahmenVerteilenCent + einnahmenNichtVerteilenCent)
    (anteil, gemeinsameAusgabenCent - anteil)

/-- Die Aufteilung verliert nichts: beide Anteile ergeben die gemeinsamen Ausgaben. -/
theorem ausgaben_aufteilen_summe (g v n : Nat) :
    (ausgabenAufteilen g v n).1 + (ausgabenAufteilen g v n).2 = g := by
  unfold ausgabenAufteilen
  split
  · simp
  · dsimp only
    have : g * v / (v + n) ≤ g := by
      apply Nat.div_le_of_le_mul
      have : v ≤ v + n := Nat.le_add_right _ _
      calc g * v ≤ g * (v + n) := Nat.mul_le_mul_left _ this
        _ = (v + n) * g := Nat.mul_comm _ _
    omega

theorem ausgaben_aufteilen_beispiele :
    ausgabenAufteilen 1000 300 700 = (300, 700) ∧ ausgabenAufteilen 1000 0 500 = (0, 1000) ∧
    ausgabenAufteilen 1000 500 0 = (1000, 0) ∧ ausgabenAufteilen 1000 0 0 = (1000, 0) ∧
    ausgabenAufteilen 100 1 2 = (33, 67) := by
  decide

/-- Abs 4 Z 8 Satz 3 und 4: Die Erfassung der noch nicht berücksichtigten Drittelbeträge bei Beendigung der
    Verteilung (Beendigungsgründe Z 7 lit a bis e) im Jahr `beendigung`, wenn die Verteilung im Jahr
    `erstesJahr` begann. Satz 3: Beendigung im ersten Jahr selbst: je zur Hälfte im Beendigungsjahr
    und im Folgejahr. Lit b: Beendigung im Folgejahr des ersten Jahres: der Gesamtbetrag im
    Beendigungsjahr. Lit a: ab dem zweitfolgenden Jahr auf Antrag der Gesamtbetrag entweder zur
    Gänze im Beendigungsjahr oder im Beendigungsjahr und den drei folgenden Jahren je zu einem Viertel.
    Ohne Antrag (`wahl = none`) bleibt es bei der Grundregel des Satzes 3 (je zur Hälfte im
    Beendigungsjahr und im Folgejahr): Nur Satz 4 ist „abweichend“, und lit a gilt nur „auf Antrag“.
    @key p37/abs4/z8/satz3, p37/abs4/z8/satz4, p37/abs4/z8/lita, p37/abs4/z8/litb -/
def restErfassung (restCent beendigung erstesJahr : Nat) (wahl : Option Wahl) :
    Option (List (Nat × Nat)) :=
  if beendigung ≤ erstesJahr then some (verteilt beendigung 2 restCent)
  else if beendigung = erstesJahr + 1 then some [(beendigung, restCent)]
  else
    match wahl with
    | none => some (verteilt beendigung 2 restCent)
    | some Wahl.gaenze => some [(beendigung, restCent)]
    | some Wahl.vierteln => some (verteilt beendigung 4 restCent)

/-- Abs 4 Z 7 lit f Satz 2: Bei grob mangelhafter Aufzeichnung sind noch ausstehende Drittelbeträge in
    einem Gesamtbetrag im Jahr der Beendigung zu erfassen.
    @key p37/abs4/z7/litf/satz2 -/
def restBeiAufzeichnungsmangel (restCent beendigung : Nat) : List (Nat × Nat) := [(beendigung, restCent)]

theorem rest_beispiele :
    restErfassung 20000 2026 2026 none = some [(2026, 10000), (2027, 10000)] ∧
    restErfassung 20000 2027 2026 none = some [(2027, 20000)] ∧
    restErfassung 10000 2028 2026 none = some [(2028, 5000), (2029, 5000)] ∧
    restErfassung 10000 2028 2026 (some .gaenze) = some [(2028, 10000)] ∧
    restErfassung 10000 2028 2026 (some .vierteln) =
      some [(2028, 2500), (2029, 2500), (2030, 2500), (2031, 2500)] := by
  decide

/-- Abs 9: Auf Antrag werden bei der erstmaligen Veranlagung positive Einkünfte aus selbständiger
    künstlerischer und schriftstellerischer Tätigkeit „beginnend mit dem Veranlagungsjahr, das zwei
    Jahre vor dem Kalenderjahr liegt, dem die Einkünfte zuzurechnen sind, gleichmäßig auf drei Jahre“
    verteilt: auf die Jahre `jahr - 2`, `jahr - 1` und `jahr`.
    @key p37/abs9/satz1 -/
def kuenstlerVerteilung (zurechnungsjahr betrag : Nat) : List (Nat × Nat) :=
  verteilt (zurechnungsjahr - 2) 3 betrag

theorem kuenstler_beispiel :
    kuenstlerVerteilung 2026 3000 = [(2024, 1000), (2025, 1000), (2026, 1000)] := by
  decide

/-- Abs 7: Die Progressionsermäßigung nach Abs 2, 3 oder 5 steht nicht zu, wenn die Einkünfte nicht in einem
    Veranlagungszeitraum anfallen (Satz 1); für Einkünfte, die zum Teil mit dem festen Steuersatz des § 67
    versteuert werden, steht gar keine zu (Satz 2).
    @key p37/abs7/satz1, p37/abs7/satz2 -/
def ermaessigungZulaessig (abs2Abs3OderAbs5 : Bool) (nichtInEinemVeranlagungszeitraum zumTeilFesterSatz67 : Bool) :
    Bool :=
  !zumTeilFesterSatz67 && !(abs2Abs3OderAbs5 && nichtInEinemVeranlagungszeitraum)

theorem abs7_beispiele :
    ermaessigungZulaessig true true false = false ∧ ermaessigungZulaessig false true false = true ∧
    ermaessigungZulaessig true false false = true ∧ ermaessigungZulaessig false false true = false := by
  decide

/-! ### Außerordentliche Einkünfte (Abs 5) -/

/-- Abs 5 Z 3 Satz 2: Eine Erwerbstätigkeit liegt nicht vor, wenn der Gesamtumsatz aus den ausgeübten
    Tätigkeiten 22 000 Euro und die gesamten Einkünfte 730 Euro im Kalenderjahr nicht übersteigen
    (Cent).
    @key p37/abs5/z3/satz2 -/
def erwerbstaetigkeitLiegtVor (gesamtumsatzCent gesamteEinkuenfteCent : Nat) : Bool :=
  2200000 < gesamtumsatzCent || 73000 < gesamteEinkuenfteCent

/-- Abs 5 Z 1 bis 3: Außerordentliche Einkünfte sind Veräußerungs- und Übergangsgewinne, wenn die
    Betriebsveräußerung oder -aufgabe erfolgt, weil der Steuerpflichtige gestorben ist (Z 1),
    wegen Behinderung erwerbsunfähig ist (Z 2, Wertung, belegt durch Gutachten) oder das 60. Lebensjahr
    vollendet hat und seine Erwerbstätigkeit einstellt (Z 3). Die weitere Tätigkeit unterhalb der
    Grenzen der Z 3 Satz 2 schadet nicht.
    @key p37/abs5/satz1, p37/abs5/z1, p37/abs5/z2, p37/abs5/z3/satz1 -/
def ausserordentlichGrund (gestorben : Bool) (erwerbsunfaehig : Wertung) (alterJahre : Nat)
    (taetigkeitBeendet : Bool) (gesamtumsatzCent gesamteEinkuenfteCent : Nat) : Wertung :=
  Wertung.oder (Wertung.ofBool gestorben)
    (Wertung.oder erwerbsunfaehig
      (Wertung.ofBool (60 ≤ alterJahre && taetigkeitBeendet &&
        !erwerbstaetigkeitLiegtVor gesamtumsatzCent gesamteEinkuenfteCent)))

/-- Abs 5 Schlussteil: Für Veräußerungs- und Übergangsgewinne steht der ermäßigte Steuersatz nur über Antrag
    und nur dann zu, wenn seit der Eröffnung oder dem letzten entgeltlichen Erwerbsvorgang sieben Jahre
    verstrichen sind.
    @key p37/abs5/z3/litb/satz3 -/
def ermaessigungAbs5Steht (antrag : Bool) (jahreSeitErwerb : Nat) : Bool := antrag && 7 ≤ jahreSeitErwerb

theorem abs5_grenzfaelle :
    ausserordentlichGrund false Wertung.nein 59 true 0 0 = Wertung.nein ∧
    ausserordentlichGrund false Wertung.nein 60 true 0 0 = Wertung.ja ∧
    ausserordentlichGrund false Wertung.nein 60 true 2200000 73000 = Wertung.ja ∧
    ausserordentlichGrund false Wertung.nein 60 true 2200001 0 = Wertung.nein ∧
    ausserordentlichGrund false Wertung.nein 60 true 0 73001 = Wertung.nein ∧
    ausserordentlichGrund true Wertung.nein 30 false 0 0 = Wertung.ja ∧
    ausserordentlichGrund false Wertung.offen 30 false 0 0 = Wertung.offen ∧
    ermaessigungAbs5Steht true 6 = false ∧ ermaessigungAbs5Steht true 7 = true ∧
    ermaessigungAbs5Steht false 7 = false := by
  decide

/-! ## § 38: Verwertung von Patentrechten -/

/-- § 38 Abs 1 Satz 2, Abs 2 und 3: Die Begünstigung steht nur dem Erfinder selbst zu (Abs 1 Satz 2),
    nur für Zeiträume, in denen der patentrechtliche Schutz gegeben ist (Abs 2 Satz 1 und Abs 3 Satz 1),
    und nur, wenn die Erfindung in dem Gebiet geschützt ist, in dem sie verwertet wird; bei
    Verwertung im Ausland genügt der Schutz in Österreich (Abs 2 Satz 2).
    @key p38/abs1/satz2, p38/abs2/satz1, p38/abs2/satz2, p38/abs3/satz1 -/
def patentBeguenstigungSteht (erfinderSelbst schutzFuerDenZeitraum : Bool) (verwertungImInland : Bool)
    (geschuetztImVerwertungsgebiet geschuetztInOesterreich : Bool) : Bool :=
  erfinderSelbst && schutzFuerDenZeitraum &&
    (if verwertungImInland then geschuetztInOesterreich
     else geschuetztImVerwertungsgebiet || geschuetztInOesterreich)

theorem patent_beispiele :
    patentBeguenstigungSteht true true true false true = true ∧
    patentBeguenstigungSteht false true true false true = false ∧
    patentBeguenstigungSteht true false true false true = false ∧
    patentBeguenstigungSteht true true false false true = true ∧
    patentBeguenstigungSteht true true false true false = true ∧
    patentBeguenstigungSteht true true false false false = false ∧
    patentBeguenstigungSteht true true true true false = false := by
  decide

/-! ## Weitere Grenzfälle -/

/-- Abs 6: Ohne Bestandsvergleich genügt eines der beiden Merkmale (außerordentliche Nutzung oder höhere Gewalt). -/
theorem waldnutzung_ein_merkmal :
    besondereWaldnutzung false .ja .nein = .ja ∧ besondereWaldnutzung false .nein .ja = .ja ∧
    besondereWaldnutzung false .nein .nein = .nein ∧ besondereWaldnutzung false .offen .nein = .offen := by
  decide

/-- Abs 2 Z 2: Die Siebenjahresgrenze gilt für lit a und b, nicht für lit c und d. -/
theorem entschaedigung_grenzfaelle :
    entschaedigungVerteilbar true .entgangeneEinnahmen 7 = true ∧
    entschaedigungVerteilbar true .entgangeneEinnahmen 6 = false ∧
    entschaedigungVerteilbar true .aufgabeTaetigkeit 7 = true ∧
    entschaedigungVerteilbar true .aufgabeTaetigkeit 6 = false ∧
    entschaedigungVerteilbar true .bestandrechtEnteignet 0 = true ∧
    entschaedigungVerteilbar true .bestandrechtDrohend 0 = true ∧
    entschaedigungVerteilbar false .bestandrechtDrohend 10 = false := by
  decide

/-- Abs 3 Satz 2: Nur der nicht übertragene Teil der stillen Reserven wird verteilt. -/
theorem stille_reserven_beispiel :
    stilleReservenZuVerteilenCent 1000 400 = 600 ∧ stilleReservenZuVerteilenCent 1000 0 = 1000 := by
  decide

/-- Im Jahr der ersten Verteilung selbst gilt auch mit Antrag die Grundregel des Satzes 3, denn lit a gilt
    erst ab dem zweitfolgenden Jahr. -/
theorem rest_im_ersten_jahr_auch_mit_antrag :
    restErfassung 20000 2026 2026 (some .gaenze) = some [(2026, 10000), (2027, 10000)] ∧
    restErfassung 20000 2026 2026 (some .vierteln) = some [(2026, 10000), (2027, 10000)] := by
  decide

/-! ### § 37 Abs 5 ab der Veranlagung 2027 (BGBl. I Nr. 129/2026) -/

/-- § 37 Abs 5 Z 1 bis 3 in der Fassung des BGBl. I Nr. 129/2026, erstmalig bei der Veranlagung 2027 (§ 124b Z 510).
    Z 3 verlangt nicht mehr, dass die Erwerbstätigkeit eingestellt wird, sondern dass ein Betrieb oder
    Mitunternehmeranteil veräußert oder aufgegeben wird. Lit a: die Begünstigung nur einmal im Leben für alle in
    einem Veranlagungsjahr anfallenden Gewinne (`schonInAnspruchGenommen`: in einem früheren Veranlagungsjahr nach
    dieser neuen Fassung; die Inanspruchnahme nach der alten Fassung ist unschädlich). Lit b: nicht bei
    kapitalistischem Mitunternehmer (§ 23a Abs 2), jetzt oder in den sieben Jahren davor (`kapitalistisch`). Der
    ganze Betrieb oder Mitunternehmeranteil muss erfasst sein (`gesamterBetrieb`).
    @key p37/abs5/satz1, p37/abs5/z1, p37/abs5/z2, p37/abs5/z3/satz1, p37/abs5/z3/lita/satz1, p37/abs5/z3/litb/satz1 -/
def ausserordentlichGrund2027 (gesamterBetrieb gestorben : Bool) (erwerbsunfaehig : Wertung) (alterJahre : Nat)
    (schonInAnspruchGenommen kapitalistisch : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool gesamterBetrieb)
    (Wertung.oder (Wertung.ofBool gestorben)
      (Wertung.oder erwerbsunfaehig
        (Wertung.ofBool (60 ≤ alterJahre && !schonInAnspruchGenommen && !kapitalistisch))))

/-- § 124b Z 510 Satz 2: Für Tätigkeiten ab dem 1. Jänner 2027 liegt eine für die alte Begünstigung schädliche
    Erwerbstätigkeit nicht vor, wenn die (Betriebs-)Einnahmen 55 000 Euro im Kalenderjahr nicht übersteigen.
    `taetigkeitsJahr` ist das Kalenderjahr der Tätigkeit (Cent). Darüber bleibt es bei der alten Definition
    (Umsatz über 22 000 Euro oder Einkünfte über 730 Euro). -/
def altfallSchaedlich (taetigkeitsJahr gesamtumsatzCent gesamteEinkuenfteCent einnahmenCent : Nat) : Bool :=
  erwerbstaetigkeitLiegtVor gesamtumsatzCent gesamteEinkuenfteCent &&
    !(2027 ≤ taetigkeitsJahr && decide (einnahmenCent ≤ 5500000))

/-- § 37 Abs 5 Z 1 bis 3 alte Fassung, für eine Aufgabe bis zur Veranlagung 2026 (§ 124b Z 510): wie
    `ausserordentlichGrund`, aber ob eine weitere Tätigkeit schadet, richtet sich nach `altfallSchaedlich`
    (Kalenderjahr der Tätigkeit, Einnahmen): ab 1. Jänner 2027 schaden Tätigkeiten bis 55 000 Euro Einnahmen nicht,
    davor bleibt es bei 22 000 Euro Umsatz und 730 Euro Einkünften. -/
def ausserordentlichGrundAlt (gestorben : Bool) (erwerbsunfaehig : Wertung) (alterJahre : Nat)
    (taetigkeitBeendet : Bool) (taetigkeitsJahr gesamtumsatzCent gesamteEinkuenfteCent einnahmenCent : Nat) : Wertung :=
  Wertung.oder (Wertung.ofBool gestorben)
    (Wertung.oder erwerbsunfaehig
      (Wertung.ofBool (60 ≤ alterJahre && taetigkeitBeendet &&
        !altfallSchaedlich taetigkeitsJahr gesamtumsatzCent gesamteEinkuenfteCent einnahmenCent)))

/-- Welche Fassung des Abs 5 gilt, richtet sich nach dem Veranlagungsjahr der Veräußerung oder Aufgabe (`jahr`,
    § 124b Z 510): bis 2026 die alte mit Einstellung der Erwerbstätigkeit, ab 2027 die neue. `taetigkeitBeendet`,
    `taetigkeitsJahr`, `gesamtumsatzCent`, `gesamteEinkuenfteCent` und `einnahmenCent` betreffen die weitere Tätigkeit
    nach der alten Fassung (ein Kalenderjahr); `gesamterBetrieb`, `schonInAnspruchGenommen` und `kapitalistisch`
    nur die neue. Die alte Fassung wird hier nicht auf den ganzen Betrieb geprüft: ihr Satz 1 nennt ihn nicht. -/
def ausserordentlichGrundImJahr (jahr : Nat) (gesamterBetrieb gestorben : Bool) (erwerbsunfaehig : Wertung)
    (alterJahre : Nat) (taetigkeitBeendet : Bool) (taetigkeitsJahr gesamtumsatzCent gesamteEinkuenfteCent einnahmenCent : Nat)
    (schonInAnspruchGenommen kapitalistisch : Bool) : Wertung :=
  if jahr < 2027 then
    ausserordentlichGrundAlt gestorben erwerbsunfaehig alterJahre taetigkeitBeendet taetigkeitsJahr gesamtumsatzCent
      gesamteEinkuenfteCent einnahmenCent
  else ausserordentlichGrund2027 gesamterBetrieb gestorben erwerbsunfaehig alterJahre schonInAnspruchGenommen kapitalistisch

theorem abs5_ab_2027 :
    ausserordentlichGrundImJahr 2026 true false .nein 60 false 2026 0 0 0 false false = .nein ∧
    ausserordentlichGrundImJahr 2027 true false .nein 60 false 2027 0 0 0 false false = .ja ∧
    ausserordentlichGrundImJahr 2027 true false .nein 59 false 2027 0 0 0 false false = .nein ∧
    ausserordentlichGrundImJahr 2027 true false .nein 60 false 2027 0 0 0 true false = .nein ∧
    ausserordentlichGrundImJahr 2027 true false .nein 60 false 2027 0 0 0 false true = .nein ∧
    ausserordentlichGrundImJahr 2027 false true .nein 30 false 2027 0 0 0 false false = .nein ∧
    ausserordentlichGrundImJahr 2027 true true .nein 30 false 2027 0 0 0 true true = .ja ∧
    ausserordentlichGrundImJahr 2027 true false .offen 30 false 2027 0 0 0 false false = .offen := by decide

/-- Aufgabe 2026 mit 61 Jahren: 30 000 Euro Umsatz und Einnahmen aus Tätigkeit 2027 schaden nicht, 2026 schaden sie;
    55 000,01 Euro Einnahmen 2027 schaden. Ohne Einstellung bleibt es bei nein. -/
theorem abs5_altfall_ergebnis :
    ausserordentlichGrundImJahr 2026 true false .nein 61 true 2027 3000000 0 3000000 false false = .ja ∧
    ausserordentlichGrundImJahr 2026 true false .nein 61 true 2027 3000000 0 5500000 false false = .ja ∧
    ausserordentlichGrundImJahr 2026 true false .nein 61 true 2027 3000000 0 5500001 false false = .nein ∧
    ausserordentlichGrundImJahr 2026 true false .nein 61 true 2026 3000000 0 3000000 false false = .nein ∧
    ausserordentlichGrundImJahr 2026 true false .nein 61 true 2026 2200000 73000 6000000 false false = .ja ∧
    ausserordentlichGrundImJahr 2026 true false .nein 61 false 2027 0 0 0 false false = .nein ∧
    ausserordentlichGrundImJahr 2026 true false .nein 59 true 2027 0 0 0 false false = .nein ∧
    ausserordentlichGrundImJahr 2026 true false .nein 60 true 2027 0 0 0 false false = .ja ∧
    ausserordentlichGrundImJahr 2026 true true .nein 30 false 2027 0 0 0 false false = .ja ∧
    ausserordentlichGrundImJahr 2026 true false .offen 30 false 2027 0 0 0 false false = .offen := by decide

theorem abs5_altfall_grenze :
    altfallSchaedlich 2027 3000000 0 5500000 = false ∧ altfallSchaedlich 2027 3000000 0 5500001 = true ∧
    altfallSchaedlich 2026 3000000 0 5500000 = true ∧ altfallSchaedlich 2027 0 0 6000000 = false ∧
    altfallSchaedlich 2026 100000 0 0 = false := by decide

end AustrianLawLean.EStG.Progressionsermaessigung
