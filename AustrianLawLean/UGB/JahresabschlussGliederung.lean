import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.UGB.Jahresabschluss
import AustrianLawLean.UGB.BilanzAnsatzInhalt

/-!
# Allgemeine Vorschriften und Gliederung der Bilanz: Aufstellung, Anlagenspiegel, Ausleihungen (§§ 222 bis 227 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 222 (`NOR40275560`), § 223 (`NOR40275561`), § 224 (`NOR40181521`), § 225 (`NOR40167654`), § 226 (`NOR40167655`), § 227 (`NOR40167656`).

Zitate:
* **§ 222 UGB:**
  * § 222 Abs 1 Satz 1: „Die gesetzlichen Vertreter einer Kapitalgesellschaft haben in den ersten fünf Monaten des Geschäftsjahrs für das vorangegangene Geschäftsjahr den um den Anhang erweiterten Jahresabschluss, einen Lagebericht sowie gegebenenfalls einen Corporate Governance-Bericht und einen Bericht über Zahlungen an staatliche Stellen aufzustellen und den Mitgliedern des Aufsichtsrats vorzulegen.“
  * § 222 Abs 1 Satz 2: „Der Tag der Beschlussfassung über die Aufstellung und die Fassung, in der die Unterlagen einvernehmlich beschlossen wurden, sind von sämtlichen gesetzlichen Vertretern zu dokumentieren.“
  * § 222 Abs 1 Satz 3: „Die gesetzlichen Vertreter haben die gemeinsame Verantwortung, sicherzustellen, dass die Unterlagen entsprechend den gesetzlichen Anforderungen richtig und vollständig sind.“
  * § 222 Abs 2 Satz 1: „Der Jahresabschluß hat ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Unternehmens zu vermitteln.“
  * § 222 Abs 2 Satz 2: „Wenn dies aus besonderen Umständen nicht gelingt, sind im Anhang die erforderlichen zusätzlichen Angaben zu machen.“
  * § 222 Abs 3 Satz 1: „Führt in Ausnahmefällen die Anwendung einer in diesem Bundesgesetz festgelegten Rechnungslegungsvorschrift dazu, dass ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Unternehmens auch mit zusätzlichen Angaben nach Abs. 2 nicht vermittelt werden kann, so kann durch Verordnung angeordnet werden, dass die betreffende Bestimmung insoweit nicht anzuwenden ist, als dies erforderlich ist, um ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Unternehmens zu vermitteln.“
  * § 222 Abs 3 Satz 2: „Eine solche Verordnung ist vom Bundesminister für Justiz im Einvernehmen mit dem Bundesminister für Finanzen zu erlassen; sie hat die Ausnahmefälle zu definieren und vorzugeben, in welcher Art und welchem Ausmaß von der Bestimmung abgewichen werden muss, sowie die erforderlichen Anhangangaben zu regeln.“
* **§ 223 UGB:**
  * § 223 Abs 1 Satz 1: „Die einmal gewählte Form der Darstellung, insbesondere die Gliederung der aufeinanderfolgenden Bilanzen und Gewinn- und Verlustrechnungen, ist beizubehalten.“
  * § 223 Abs 1 Satz 2: „Ein Abweichen von diesem Grundsatz ist nur unter Beachtung der im § 222 Abs. 2 umschriebenen Zielsetzung zulässig.“
  * § 223 Abs 1 Satz 3: „Die Abweichungen sind im Anhang anzugeben und zu begründen.“
  * § 223 Abs 2 Satz 1: „Im Jahresabschluß ist zu jedem Posten der entsprechende Betrag des vorangegangenen Geschäftsjahrs zumindest in vollen 1 000 Euro anzugeben; dies gilt auch für die gesondert anzumerkenden Posten.“
  * § 223 Abs 2 Satz 2: „Sind die Beträge nicht vergleichbar, so ist dies im Anhang anzugeben und zu erläutern.“
  * § 223 Abs 2 Satz 3: „Wird der Vorjahresbetrag angepaßt, so ist auch dies im Anhang anzugeben und zu erläutern.“
  * § 223 Abs 3 Satz 1: „Betreibt eine Gesellschaft mehrere Geschäftszweige und bedingt dies die Gliederung des Jahresabschlusses nach verschiedenen Gliederungsvorschriften, so hat die Gesellschaft den Jahresabschluß nach der für den wirtschaftlich bedeutendsten Geschäftszweig vorgeschriebenen Gliederung aufzustellen und nach der für seine anderen Geschäftszweige jeweils vorgeschriebenen Gliederung zu ergänzen.“
  * § 223 Abs 3 Satz 2: „Gesellschaften, die nicht klein sind, haben die Ergänzung im Anhang anzugeben und zu begründen.“
  * § 223 Abs 4 Satz 1: „Eine weitere Untergliederung der Posten ist zulässig; dabei ist jedoch die vorgeschriebene Gliederung zu beachten.“
  * § 223 Abs 4 Satz 2: „Zusätzliche Posten und Zwischensummen dürfen hinzugefügt werden, wenn ihr Inhalt nicht von einem vorgeschriebenen Posten gedeckt wird.“
  * § 223 Abs 4 Satz 3: „Die Aufnahme weiterer zusätzlicher Posten ist geboten, soweit es zur Erreichung der im § 222 Abs. 2 umschriebenen Zielsetzung erforderlich ist.“
  * § 223 Abs 5 Satz 1: „Fällt ein Vermögensgegenstand oder eine Verbindlichkeit unter mehrere Posten der Bilanz, so ist die Zugehörigkeit auch zu anderen Posten bei dem Posten, unter dem der Ausweis erfolgt ist, zu vermerken oder im Anhang anzugeben, wenn dies zur Aufstellung eines klaren und übersichtlichen Jahresabschlusses erforderlich ist.“
  * § 223 Abs 7: „Ein Posten der Bilanz oder der Gewinn- und Verlustrechnung, der keinen Betrag ausweist, braucht nicht angeführt zu werden, es sei denn, daß im vorangegangenen Geschäftsjahr unter diesem Posten ein Betrag ausgewiesen wurde.“
  * § 223 Abs 8 Satz 1: „Gliederung und Bezeichnung der mit arabischen Zahlen versehenen Posten der Bilanz und der Gewinn- und Verlustrechnung sind zu ändern, wenn dies wegen Besonderheiten der Kapitalgesellschaft zur Aufstellung eines klaren und übersichtlichen Jahresabschlusses erforderlich ist.“
  * § 223 Abs 8 Satz 2: „Der Bundesminister für Justiz kann im Einvernehmen mit dem in seinem Wirkungsbereich berührten Bundesminister verbindliche Formblätter durch Verordnung festlegen.“
* **§ 224 UGB:**
  * § 224 Abs 1: „In der Bilanz sind, unbeschadet einer weiteren Gliederung, die in den Abs. 2 und 3 angeführten Posten gesondert und in der vorgeschriebenen Reihenfolge auszuweisen.“
  * § 224 Abs 2 Satz 1: „Aktivseite:“ (Gliederung der Aktivseite mit Anlagevermögen und immateriellen Vermögensgegenständen)
  * § 224 Abs 2 Z 1: „Konzessionen, gewerbliche Schutzrechte und ähnliche Rechte und Vorteile sowie daraus abgeleitete Lizenzen;“
  * § 224 Abs 2 Z 2: „Geschäfts(Firmen)wert;“
  * § 224 Abs 2 Z 3: „geleistete Anzahlungen;“
  * § 224 Abs 2 Satz 1: „Sachanlagen:“
  * § 224 Abs 2 Z 1: „Grundstücke, grundstücksgleiche Rechte und Bauten, einschließlich der Bauten auf fremdem Grund;“
  * § 224 Abs 2 Z 2: „technische Anlagen und Maschinen;“
  * § 224 Abs 2 Z 3: „andere Anlagen, Betriebs- und Geschäftsausstattung;“
  * § 224 Abs 2 Z 4: „geleistete Anzahlungen und Anlagen in Bau;“
  * § 224 Abs 2 Satz 1: „Finanzanlagen:“
  * § 224 Abs 2 Z 1: „Anteile an verbundenen Unternehmen;“
  * § 224 Abs 2 Z 2: „Ausleihungen an verbundene Unternehmen;“
  * § 224 Abs 2 Z 3: „Beteiligungen;“
  * § 224 Abs 2 Z 4: „Ausleihungen an Unternehmen, mit denen ein Beteiligungsverhältnis besteht;“
  * § 224 Abs 2 Z 5: „Wertpapiere (Wertrechte) des Anlagevermögens;“
  * § 224 Abs 2 Z 6: „sonstige Ausleihungen.“
  * § 224 Abs 2 Satz 1: „Umlaufvermögen: Vorräte:“
  * § 224 Abs 2 Z 1: „Roh-, Hilfs- und Betriebsstoffe;“
  * § 224 Abs 2 Z 2: „unfertige Erzeugnisse;“
  * § 224 Abs 2 Z 3: „fertige Erzeugnisse und Waren;“
  * § 224 Abs 2 Z 4: „noch nicht abrechenbare Leistungen;“
  * § 224 Abs 2 Z 5: „geleistete Anzahlungen;“
  * § 224 Abs 2 Satz 1: „Forderungen und sonstige Vermögensgegenstände:“
  * § 224 Abs 2 Z 1: „Forderungen aus Lieferungen und Leistungen;“
  * § 224 Abs 2 Z 2: „Forderungen gegenüber verbundenen Unternehmen;“
  * § 224 Abs 2 Z 3: „Forderungen gegenüber Unternehmen, mit denen ein Beteiligungsverhältnis besteht;“
  * § 224 Abs 2 Z 4: „sonstige Forderungen und Vermögensgegenstände;“
  * § 224 Abs 2 Satz 1: „Wertpapiere und Anteile:“
  * § 224 Abs 2 Z 1: „Anteile an verbundenen Unternehmen;“
  * § 224 Abs 2 Z 2: „sonstige Wertpapiere und Anteile;“
  * § 224 Abs 2 Satz 1: „Kassenbestand, Schecks, Guthaben bei Kreditinstituten.“
  * § 224 Abs 2 Satz 2: „Rechnungsabgrenzungsposten.“
  * § 224 Abs 2 Satz 3: „Aktive latente Steuern.“
  * § 224 Abs 3 Satz 1: „Passivseite:“ (Eigenkapital mit eingefordertem Nennkapital und Kapitalrücklagen)
  * § 224 Abs 3 Z 1: „gebundene;“
  * § 224 Abs 3 Z 2: „nicht gebundene;“
  * § 224 Abs 3 Satz 1: „Gewinnrücklagen:“
  * § 224 Abs 3 Z 1: „gesetzliche Rücklage;“
  * § 224 Abs 3 Z 2: „satzungsmäßige Rücklagen;“
  * § 224 Abs 3 Z 3: „andere Rücklagen (freie Rücklagen)“, „Bilanzgewinn (Bilanzverlust)“
  * § 224 Abs 3 Satz 1: „Rückstellungen:“
  * § 224 Abs 3 Z 1: „Rückstellungen für Abfertigungen;“
  * § 224 Abs 3 Z 2: „Rückstellungen für Pensionen;“
  * § 224 Abs 3 Z 3: „Steuerrückstellungen;“
  * § 224 Abs 3 Z 4: „sonstige Rückstellungen.“
  * § 224 Abs 3 Satz 1: „Verbindlichkeiten:“
  * § 224 Abs 3 Z 1: „Anleihen, davon konvertibel;“
  * § 224 Abs 3 Z 2: „Verbindlichkeiten gegenüber Kreditinstituten;“
  * § 224 Abs 3 Z 3: „erhaltene Anzahlungen auf Bestellungen;“
  * § 224 Abs 3 Z 4: „Verbindlichkeiten aus Lieferungen und Leistungen;“
  * § 224 Abs 3 Z 5: „Verbindlichkeiten aus der Annahme gezogener Wechsel und der Ausstellung eigener Wechsel;“
  * § 224 Abs 3 Z 6: „Verbindlichkeiten gegenüber verbundenen Unternehmen;“
  * § 224 Abs 3 Z 7: „Verbindlichkeiten gegenüber Unternehmen, mit denen ein Beteiligungsverhältnis besteht;“
  * § 224 Abs 3 Z 8: „sonstige Verbindlichkeiten, davon aus Steuern, davon im Rahmen der sozialen Sicherheit.“
  * § 224 Abs 3 Satz 1: „Rechnungsabgrenzungsposten.“
* **§ 225 UGB:**
  * § 225 Abs 1 Satz 1: „Ist das Eigenkapital durch Verluste aufgebraucht, so lautet dieser Posten … negatives Eigenkapital … .“
  * § 225 Abs 1 Satz 2: „Im Anhang ist zu erläutern, ob eine Überschuldung im Sinne des Insolvenzrechts vorliegt.“
  * § 225 Abs 2 Satz 1: „Forderungen und Verbindlichkeiten gegenüber verbundenen Unternehmen und gegenüber Unternehmen, mit denen ein Beteiligungsverhältnis besteht, sind in der Regel als solche jeweils gesondert auszuweisen.“
  * § 225 Abs 2 Satz 2: „Werden sie unter anderen Posten ausgewiesen, so ist dies zu vermerken.“
  * § 225 Abs 3 Satz 1: „Der Betrag der Forderungen mit einer Restlaufzeit von mehr als einem Jahr ist bei jedem gesondert ausgewiesenen Posten in der Bilanz anzumerken.“
  * § 225 Abs 3 Satz 2: „Sind unter dem Posten … sonstige Forderungen und Vermögensgegenstände … Erträge enthalten, die erst nach dem Abschlussstichtag zahlungswirksam werden, so haben Gesellschaften, die nicht klein sind, diese Beträge im Anhang zu erläutern, wenn diese Information wesentlich ist.“
  * § 225 Abs 4: „Wechsel dürfen als Wertpapiere nur ausgewiesen werden, wenn dem Unternehmen nicht die der Ausstellung zugrunde liegende Forderung zusteht; anderenfalls haben Gesellschaften, die nicht klein sind, bei Forderungen die wechselmäßige Verbriefung im Anhang anzugeben.“
  * § 225 Abs 5 Satz 1: „Anteile an Mutterunternehmen sind je nach ihrer Zweckbestimmung im Anlagevermögen oder im Umlaufvermögen in einem gesonderten Posten … Anteile an Mutterunternehmen … auszuweisen.“
  * § 225 Abs 5 Satz 2: „In gleicher Höhe ist auf der Passivseite eine Rücklage gesondert auszuweisen.“
  * § 225 Abs 5 Satz 3: „Diese Rücklage darf durch Umwidmung frei verfügbarer Kapital- und Gewinnrücklagen gebildet werden, soweit diese einen Verlustvortrag übersteigen.“
  * § 225 Abs 5 Satz 4: „Sie ist insoweit aufzulösen, als diese Anteile aus dem Vermögen ausscheiden oder für sie ein niedrigerer Betrag angesetzt wird.“
  * § 225 Abs 6 Satz 1: „Der Betrag der Verbindlichkeiten mit einer Restlaufzeit von bis zu einem Jahr und der Betrag der Verbindlichkeiten mit einer Restlaufzeit von mehr als einem Jahr sind bei den Posten C 1 bis 8 jeweils gesondert und für diese Posten insgesamt anzugeben.“
  * § 225 Abs 6 Satz 2: „Erhaltene Anzahlungen auf Bestellungen sind, soweit Anzahlungen auf Vorräte nicht von einzelnen Posten der Vorräte offen abgesetzt werden, unter den Verbindlichkeiten gesondert auszuweisen.“
  * § 225 Abs 6 Satz 3: „Sind unter dem Posten … sonstige Verbindlichkeiten … Aufwendungen enthalten, die erst nach dem Abschlussstichtag zahlungswirksam werden, so haben Gesellschaften, die nicht klein sind, diese Beträge im Anhang zu erläutern, wenn diese Information wesentlich ist.“
  * § 225 Abs 7: „Gesellschaften, die nicht klein sind, haben bei Grundstücken den Grundwert in der Bilanz anzumerken oder im Anhang anzugeben.“
* **§ 226 UGB:**
  * § 226 Abs 1 Satz 1: „Im Anhang ist die Entwicklung der einzelnen Posten des Anlagevermögens darzustellen.“
  * § 226 Abs 1 Satz 2: „Dabei sind für die verschiedenen Posten des Anlagevermögens jeweils gesondert anzugeben:“
  * § 226 Abs 1 Z 1: „die Anschaffungs- oder Herstellungskosten zum Beginn und Ende des Geschäftsjahrs;“
  * § 226 Abs 1 Z 2: „die Zu- und Abgänge sowie Umbuchungen im Laufe des Geschäftsjahrs;“
  * § 226 Abs 1 Z 3: „die kumulierten Abschreibungen zu Beginn und Ende des Geschäftsjahrs;“
  * § 226 Abs 1 Z 4: „die Ab- und Zuschreibungen des Geschäftsjahrs;“
  * § 226 Abs 1 Z 5: „die Bewegungen in Abschreibungen im Zusammenhang mit Zu- und Abgängen sowie Umbuchungen im Laufe des Geschäftsjahrs und“
  * § 226 Abs 1 Z 6: „der im Laufe des Geschäftsjahrs aktivierte Betrag, wenn Zinsen gemäß § 203 Abs. 4 aktiviert werden.“
  * § 226 Abs 3: „Werden Vermögensgegenstände des Anlagevermögens im Hinblick auf ihre Geringwertigkeit im Jahre ihrer Anschaffung oder Herstellung vollständig abgeschrieben, dann dürfen diese Vermögensgegenstände als Abgang behandelt werden.“
  * § 226 Abs 4 Satz 1: „Ein Geschäfts(Firmen)wert ist in die Darstellung der Entwicklung des Anlagevermögens aufzunehmen.“
  * § 226 Abs 4 Satz 2: „Ein voll abgeschriebener Geschäfts(Firmen)wert ist als Abgang zu behandeln.“
  * § 226 Abs 5 Satz 1: „Gesellschaften, die nicht klein sind, haben den Betrag einer Pauschalwertberichtigung zu Forderungen für den entsprechenden Posten der Bilanz im Anhang anzugeben.“
  * § 226 Abs 5 Satz 2: „Einzelwertberichtigungen zum Umlaufvermögen sind vom entsprechenden Aktivposten abzusetzen.“
* **§ 227 UGB:**
  * § 227 Satz 1: „Forderungen mit einer Laufzeit von mindestens fünf Jahren sind jedenfalls als Ausleihungen auszuweisen.“
  * § 227 Satz 2: „Gesellschaften, die nicht klein sind, haben Ausleihungen mit einer Restlaufzeit bis zu einem Jahr im Anhang anzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 222 (1 Treffer), § 223 (1 Treffer), §§ 224 bis 227 (je 0 Treffer; 0 Treffer heißt nur, dass unter „UGB §…“ nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.

* § 222, OLG **RW0000974** (`ECLI:AT:OLG0009:2020:RW0000974`, 30R116/20d; 2020-05-27): »Der Jahresabschluss muss von allen gesetzlichen Vertretern der Gesellschaft unterschrieben sein; die Einhaltung dieser Vorschrift ist mit Zwangsstrafen durchzusetzen.«
  Der Rechtssatz nennt weder Absatz noch Satz; das Modell liest ihn zu § 222 Abs 1 Satz 2 (`jahresabschlussUnterschrieben`, Wortlaut nur „dokumentieren“, siehe Spannungen). Eine Entscheidung eines Oberlandesgerichts, kein Rechtssatz des OGH.
* § 223, OGH **RS0125952** (`ECLI:AT:OGH0002:2010:RS0125952`, 6Ob262/09m; 6Ob17/12m; 6Ob32/12t; 6Ob185/14w; 2014-11-19): »Diese gemeinschaftsrechtlichen Vorgaben hat der österreichische Gesetzgeber in § 223 Abs 2 UGB umgesetzt.« Der Rechtssatz nennt ferner: »Das Unterlassen der Angabe der Vorjahreszahlen im Jahresabschluss stellt im Hinblick auf die erwähnten gemeinschaftsrechtlichen Vorgaben auch einen Verstoß gegen die §§ 277 bis 280a UGB dar.«
  Das Modell setzt die Folge um (`zwangsstrafeWegenFehlenderVorjahreszahlen`): fehlende Vorjahreszahlen bringen die Zwangsstrafe nach § 283 Abs 1 UGB (dieser Paragraph gehört nicht zum Paket). Der Wortlaut des § 223 Abs 2 nennt keine Rechtsfolge; der Rechtssatz ergänzt sie.

## Spannungen

### Unterschrift aller gesetzlichen Vertreter, obwohl § 222 Abs 1 Satz 2 nur von „dokumentieren“ spricht
**Art:** Ergänzung

**Wortlaut:** § 222 Abs 1 Satz 2: „Der Tag der Beschlussfassung über die Aufstellung und die Fassung, in der die Unterlagen einvernehmlich beschlossen wurden, sind von sämtlichen gesetzlichen Vertretern zu dokumentieren.“ (`NOR40275560`)

**Rechtsprechung:** OLG 30R116/20d, 27. 5. 2020 (RW0000974): »Der Jahresabschluss muss von allen gesetzlichen Vertretern der Gesellschaft unterschrieben sein; die Einhaltung dieser Vorschrift ist mit Zwangsstrafen durchzusetzen.«

**Modell:** Beides verlangt die Mitwirkung aller gesetzlichen Vertreter; das Modell führt die Unterschrift als eigene Prüfung (`jahresabschlussUnterschrieben`) neben der Dokumentation (`dokumentationVollstaendig`) und entscheidet nicht, ob die Unterschrift die Dokumentation ersetzt. Beide Prüfungen sind auf dieselbe Frage zurückgeführt (`vonAllenVertretern`), der Satz `glied_dokumentation_alle_vertreter` zeigt sie an Beispielen.

## Befunde

* **Eine Hilfsschicht für das ganze Paket (`wennDann`, `nurWenn`, `pflichtNichtKlein`):** Vorschriften des Typs „Gesellschaften, die nicht klein sind, haben … anzugeben, wenn …“ kommen in den §§ 223 bis 242 vielfach vor. `wennDann` übersetzt den Tatbestand (`ja`, `nein`, `offen`) in `Regelungslage.besteht`, `Regelungslage.nichtGeregelt` oder `Regelungslage.offen`: Ist der Tatbestand nicht erfüllt, schweigt die Stelle (nie „verboten“). Für „nur wenn“ (`nurWenn`) gilt das Gegenteil: Fehlt die notwendige Bedingung, steht das Ergebnis fest (`nein`), ist sie erfüllt, folgt nichts (`offen`). Beide sind monoton (`wennDann_monoton`, `nurWenn_monoton`).
* **Bilanzgliederung als Reihenfolge von 47 Posten (`vorgeschriebeneReihenfolge`, `glied_reihenfolge_47`):** § 224 Abs 2 und 3 listen die Posten der Aktiv- und Passivseite; die Prüfung `gliederungGenuegt` verlangt die Reihenfolge und den Ausweis jedes Postens mit Betrag oder Vorjahresbetrag (§ 223 Abs 7); fehlt ein Posten, dessen Vorjahresbetrag nicht null war, genügt die Gliederung nicht (`glied_gliederung_genuegt`).
* **Anlagenspiegel als Rechnung (`glied_spiegel_buchwert`):** Der Buchwert zum Ende ergibt sich aus Beginn, Zu- und Abgängen, Umbuchungen, Abschreibungen, Zuschreibungen und den Bewegungen in den Abschreibungen (§ 226 Abs 1 Z 1 bis 5); der Satz beweist die Rechnung für alle Eingaben.
* **Fristen von Restlaufzeiten beidseitig (`restlaufzeitUeber`, `baustein_restlaufzeit_beidseitig`):** „mehr als ein Jahr“ (§ 225 Abs 3, Abs 6, § 227) heißt: Fälligkeit nach dem Tag, der ein Jahr nach dem Stichtag liegt; fällig genau nach einem Jahr ist nicht mehr als ein Jahr; Schaltjahre klemmen auf den 28. 2.
* **Feststehendes vor offenem:** Eine fehlende Voraussetzung macht Satz 2 des § 222 Abs 2 und die Verordnungsbefugnis des Abs 3 zu `Regelungslage.nichtGeregelt`, nicht zu `ausgeschlossen`; nur wo der Text ausdrücklich ausnimmt (Anhang bei Kleinstkapitalgesellschaften, § 242), steht `Regelungslage.ausgeschlossen`.
* **Anwendungsbereich von § 229 Abs 1 Satz 2 (nicht in diesem Modul, siehe `EigenkapitalGuV`):** § 229 verweist auf § 10b GmbHG, der nur noch für Altgesellschaften weitergilt (§ 127 Abs 29 und 30 GmbHG), und dort nur bis zur nächsten Änderung des Gesellschaftsvertrags nach dem 31. Dezember 2024.

**Annahmen:** Beträge in Cent (`Int`, `Nat`), außer wo „Euro“ ausdrücklich genannt ist (`vorjahresbetragGenuegt`). Die Größenklasse (`Rechnungslegung.Klasse`) liefert der Aufrufer. „Wesentlich“ (§ 189a Z 10), „erforderlich“, „klar und übersichtlich“, „in der Regel“, „möglichst getreues Bild“ sind Wertungen des Aufrufers (`Wertung`). Die Fristen der Aufstellung rechnet `RechnungslegungFristen` (zwei Lesarten der Monatsrechnung); der Beginn des Geschäftsjahrs ist der Tag, ab dem die fünf Monate zählen.

## Nicht modelliert

* Abs 5 Satz 2 des § 223 (Anmerkung zur Aufhebung des Abs 6 durch BGBl. I Nr. 6/2026) und § 226 Abs 2 (aufgehoben): kein geltender Text.
* Die Verordnungen nach § 222 Abs 3 und § 223 Abs 8 (Inhalt, Formblätter): kein Teil dieses Gesetzes; das Modell sagt nur, wann die Befugnis besteht.
* Der Inhalt der Anhangangaben im Einzelnen (Erläuterung, Begründung): nur ob sie zu machen sind.

@nicht-modelliert 10001702/p223/abs5/satz2: Anmerkung zur Aufhebung des Abs. 6 durch BGBl. I Nr. 6/2026: kein geltender Rechtstext, nur ein Vermerk.
@nicht-modelliert 10001702/p226/abs2: aufgehoben durch BGBl. I Nr. 22/2015: kein geltender Rechtstext.

## Mutationstest

Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen (`verordnungBefugnis`, `ausweisUnterAnderemPostenZulaessig`, `ertraegeNachStichtagErlaeutern`, `aufwendungenNachStichtagErlaeutern`, `alsAbgangBehandeln`), sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. In `gliederungGenuegt` ist der Mutant mit vertauschten Beträgen gleichwertig, weil `ausweis` in beiden Beträgen symmetrisch ist (beide null). In `wechselAlsWertpapierZulaessig` ersetzt der Mutant `nurWenn` durch `abweichungZulaessig`, das denselben Rumpf hat: gleichwertig. `spiegelVollstaendig` und `geschaeftswertAlsAbgang` hatten überlebende Mutanten, die `glied_spiegel_vollstaendig_je_posten` und `glied_geschaeftswert_abgang_grenze` jetzt töten. Das Werkzeug bricht auch `glied_gemeinsame_verantwortung` mit keinem Mutanten, weil `gemeinsameVerantwortung` keinen gültigen Werkzeugmutanten hat; der Handmutant unten (Ergebnis immer `Wertung.ja`) bricht diesen Satz. `wennDann_monoton` ist eine Aussage für alle Eingaben und bricht keinen Mutanten; sie hängt an `wennDann`, das in vielen Sätzen geprüft wird.

Für Definitionen ohne gültigen Werkzeugmutanten wurde je ein Mutant von Hand gebildet und geprüft, dass ein Satz bricht: `gemeinsameVerantwortung` (Ergebnis immer `Wertung.ja`, bricht `glied_gemeinsame_verantwortung`), `zusatzangabenErforderlich` (ohne `Wertung.nicht`), `Posten.rang` (umgekehrte Liste), `abweichungZulaessig` (ohne `nurWenn`), `untergliederungZulaessig` (immer `true`), `mutterAnteileVermoegensart` (negierte Wertung), `mutterRuecklage` (um 1 erhöht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 222 bis 227 UGB (Aufstellung, Gliederung der Bilanz, Anlagenspiegel, Ausleihungen), OLG RW0000974, OGH RS0125952 | `glied_aufstellung_frist_beidseitig`, `glied_gliederung_genuegt`, `glied_spiegel_buchwert`, `glied_ausleihung`, `baustein_restlaufzeit_beidseitig`, `glied_reihenfolge_47`


namespace AustrianLawLean.UGB.JahresabschlussGliederung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.RechnungslegungFristen (monateAbBeginn rechtzeitigBis)

/-! ## Bausteine für das ganze Paket: Ausgänge, „nicht klein“, Fristen von Restlaufzeiten -/

/-- Die Rechtsform einer Kapitalgesellschaft, soweit die Vorschriften des Dritten Buchs sie unterscheiden. -/
inductive Rechtsform where
  | ag
  | gmbh
  /-- Jede andere Rechtsform (etwa eine Personengesellschaft nach § 189 Abs 1 Z 2): von den Bestimmungen dieses Pakets nicht erfasst. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Regelungslage einer Pflicht-, Erlaubnis- oder Ausnahmevorschrift. `besteht`: Der Tatbestand ist erfüllt, die Pflicht (oder Erlaubnis) besteht.
    `ausgeschlossen`: Das Gesetz schließt die Pflicht ausdrücklich aus. `nichtGeregelt`: Der Tatbestand ist nicht erfüllt, die Stelle sagt dazu nichts.
    `offen`: Die Wertung, an der es hängt, ist nicht entschieden, oder die Stelle nennt nur eine notwendige Bedingung. -/
inductive Regelungslage where
  | besteht
  | ausgeschlossen
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- `Regelungslage` als flacher Ergebnistyp mit dem Offen-Regelungslage `Regelungslage.offen`. -/
instance : Verfeinerbar Regelungslage := Verfeinerbar.flach Regelungslage.offen

/-- „Wenn, dann“: Ist der Tatbestand erfüllt (`ja`), besteht die Rechtsfolge; ist er nicht erfüllt (`nein`), sagt die Stelle nichts (`Regelungslage.nichtGeregelt`),
    nie „verboten“; ist er offen, ist es auch der Regelungslage. Das ist die Lesart für Pflichten und Befugnisse („kann … wenn“). -/
def wennDann (tatbestand : Wertung) : Regelungslage :=
  match tatbestand with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- „Nur wenn“: Fehlt die notwendige Bedingung, steht das Ergebnis fest (`nein`); ist sie erfüllt, folgt nichts (`offen`), denn eine notwendige Bedingung ist nicht hinreichend. -/
def nurWenn (notwendigeBedingung : Wertung) : Wertung :=
  match notwendigeBedingung with
  | .nein => .nein
  | _ => .offen

/-- Gesellschaften, die nicht klein sind (§ 221 Abs 1 bis 3): mittelgroße und große. Eine Kleinstkapitalgesellschaft ist eine kleine Kapitalgesellschaft (§ 221 Abs 1a). -/
def nichtKlein (k : Klasse) : Bool := decide (2 ≤ k.rang)

/-- Eine Pflicht, die nur Gesellschaften trifft, die nicht klein sind („Gesellschaften, die nicht klein sind, haben … anzugeben“): Für kleine sagt die Stelle nichts. -/
def pflichtNichtKlein (k : Klasse) (tatbestand : Wertung) : Regelungslage :=
  if nichtKlein k then wennDann tatbestand else .nichtGeregelt

/-- Die Restlaufzeit einer Forderung oder Verbindlichkeit, fällig am Tag `faellig`, beträgt am `stichtag` mehr als `jahre` Jahre. Beidseitig: Fällig genau
    nach `jahre` Jahren ist nicht „mehr als“, ein Tag später schon. -/
def restlaufzeitUeber (jahre : Nat) (stichtag faellig : Datum) : Bool := Datum.lt (stichtag.plusJahre jahre) faellig

/-- Die Beträge einer Liste von (Fälligkeit, Betrag) am `stichtag`: erster Teil Restlaufzeit bis zu `jahre` Jahren, zweiter Teil Restlaufzeit von mehr als `jahre` Jahren. -/
def aufteilung (jahre : Nat) (stichtag : Datum) : List (Datum × Nat) → Nat × Nat
  | [] => (0, 0)
  | (faellig, betrag) :: rest =>
    let r := aufteilung jahre stichtag rest
    if restlaufzeitUeber jahre stichtag faellig then (r.1, r.2 + betrag) else (r.1 + betrag, r.2)

theorem wennDann_monoton : Monoton wennDann := by
  intro a a' h
  show wennDann a = .offen ∨ wennDann a = wennDann a'
  rcases (h : Wertung.Verfeinert a a') with h | h
  · subst h; exact Or.inl rfl
  · subst h; exact Or.inr rfl

theorem nurWenn_monoton : Monoton nurWenn := by
  intro a a' h
  show Wertung.Verfeinert (nurWenn a) (nurWenn a')
  rcases (h : Wertung.Verfeinert a a') with h | h
  · subst h; exact Or.inl rfl
  · subst h; exact Or.inr rfl

/-! ## § 222: Aufstellung, getreues Bild, Verordnung -/

/-- Die Unterlagen, die Abs 1 Satz 1 nennt. -/
inductive Unterlage where
  | jahresabschlussMitAnhang
  | lagebericht
  | corporateGovernanceBericht
  | zahlungsbericht
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Die aufzustellenden Unterlagen: den um den Anhang erweiterten Jahresabschluss und einen Lagebericht (außer er entfällt, § 243 Abs 4), „gegebenenfalls“
    einen Corporate Governance-Bericht und einen Bericht über Zahlungen an staatliche Stellen.
    @key 10001702/p222/abs1/satz1 -/
def aufzustellendeUnterlagen (lageberichtEntfaellt cgBerichtPflicht zahlungsberichtPflicht : Bool) : List Unterlage :=
  [.jahresabschlussMitAnhang] ++ (if lageberichtEntfaellt then [] else [.lagebericht]) ++
    (if cgBerichtPflicht then [.corporateGovernanceBericht] else []) ++ (if zahlungsberichtPflicht then [.zahlungsbericht] else [])

/-- Abs 1 Satz 1: Ob die Aufstellung am `aufstellungstag` in den ersten fünf Monaten des Geschäftsjahrs liegt, das am `geschaeftsjahrBeginn` beginnt. `ja` bis zum
    nach Art 5 EuFrÜb verschobenen Ende der fünf Monate, danach `nein`; `offen` nur, wenn das Ende auf einen Karfreitag fällt (`RechnungslegungFristen.rechtzeitigBis`). Ohne die längere Frist der Pandemie (§ 3a COVID-19-GesG), die
    `UGB.JahresabschlussPandemie.aufstellungRechtzeitig` rechnet.
    @key 10001702/p222/abs1/satz1 -/
def aufstellungRechtzeitig (geschaeftsjahrBeginn aufstellungstag : Datum) : Wertung :=
  rechtzeitigBis (monateAbBeginn geschaeftsjahrBeginn 5) aufstellungstag

/-- Alle gesetzlichen Vertreter (nach Nummern) haben mitgewirkt (genannt in `beteiligte`); mindestens ein gesetzlicher Vertreter muss vorhanden sein. -/
def vonAllenVertretern (vertreter beteiligte : List Nat) : Bool := !vertreter.isEmpty && vertreter.all (fun v => beteiligte.contains v)

/-- Abs 1 Satz 2: Der Tag der Beschlussfassung über die Aufstellung und die Fassung, in der die Unterlagen einvernehmlich beschlossen wurden, sind von sämtlichen
    gesetzlichen Vertretern zu dokumentieren: beides ist dokumentiert, und jeder Vertreter hat mitgewirkt.
    @key 10001702/p222/abs1/satz2 -/
def dokumentationVollstaendig (vertreter dokumentierende : List Nat) (tagDokumentiert fassungDokumentiert : Bool) : Bool :=
  tagDokumentiert && fassungDokumentiert && vonAllenVertretern vertreter dokumentierende

/-- Der Jahresabschluss ist von allen gesetzlichen Vertretern unterschrieben (OLG-Rechtssatz RW0000974, siehe Spannungen): jeder Vertreter hat unterzeichnet, und es gibt mindestens einen. -/
def jahresabschlussUnterschrieben (vertreter unterzeichner : List Nat) : Bool := vonAllenVertretern vertreter unterzeichner

/-- Abs 1 Satz 3: Die gemeinsame Verantwortung für Richtigkeit und Vollständigkeit trifft mehrere gesetzliche Vertreter (zwei oder mehr: `ja`); bei einem einzigen
    sagt der Satz nichts (`offen`, wie in `Jahresabschluss.gemeinsamVerantwortlich`).
    @key 10001702/p222/abs1/satz3 -/
def gemeinsameVerantwortung (anzahlGesetzlicheVertreter : Nat) : Wertung :=
  AustrianLawLean.UGB.Jahresabschluss.gemeinsamVerantwortlich anzahlGesetzlicheVertreter

/-- Abs 2 Satz 1 und 2: Der Jahresabschluss soll ein möglichst getreues Bild vermitteln (Wertung `bildGelingt`). Gelingt das aus besonderen Umständen nicht (`nein`), sind im
    Anhang die erforderlichen zusätzlichen Angaben zu machen; gelingt es, sagt Satz 2 nichts.
    @key 10001702/p222/abs2/satz1, 10001702/p222/abs2/satz2 -/
def zusatzangabenErforderlich (bildGelingt : Wertung) : Regelungslage := wennDann (Wertung.nicht bildGelingt)

/-- Abs 3 Satz 1 und 2: Die Befugnis, durch Verordnung die Nichtanwendung einer Rechnungslegungsvorschrift anzuordnen, besteht nur in Ausnahmefällen, in denen das getreue Bild auch mit
    zusätzlichen Angaben nach Abs 2 nicht vermittelt werden kann, und wird vom Bundesminister für Justiz im Einvernehmen mit dem Bundesminister für Finanzen ausgeübt; ob und wie
    die Verordnung ergeht, sagt das Modell nicht. Inhalt der Verordnung (Ausnahmefälle definieren, Art und Ausmaß der Abweichung vorgeben, Anhangangaben regeln): nicht geprüft.
    @key 10001702/p222/abs3/satz1, 10001702/p222/abs3/satz2 -/
def verordnungBefugnis (ausnahmefall bildAuchMitZusatzangabenNichtMoeglich : Wertung) (einvernehmenFinanzen : Bool) : Regelungslage :=
  wennDann (Wertung.und (Wertung.und ausnahmefall bildAuchMitZusatzangabenNichtMoeglich) (Wertung.ofBool einvernehmenFinanzen))

/-! ## § 223: Allgemeine Grundsätze für die Gliederung -/

/-- Die Posten der Bilanz nach § 224 Abs 2 und 3, in der vorgeschriebenen Reihenfolge (Aktivseite A bis D, dann Passivseite A bis D). -/
inductive Posten where
  -- Aktivseite A I: Immaterielle Vermögensgegenstände
  | immaterielleRechte
  | geschaeftswert
  | immaterielleAnzahlungen
  -- Aktivseite A II: Sachanlagen
  | grundstuecke
  | technischeAnlagen
  | andereAnlagen
  | anzahlungenAnlagenInBau
  -- Aktivseite A III: Finanzanlagen
  | anteileVerbundeneAnlage
  | ausleihungenVerbundene
  | beteiligungen
  | ausleihungenBeteiligungsverhaeltnis
  | wertpapiereAnlage
  | sonstigeAusleihungen
  -- Aktivseite B I: Vorräte
  | rohHilfsBetriebsstoffe
  | unfertigeErzeugnisse
  | fertigeErzeugnisseWaren
  | nochNichtAbrechenbareLeistungen
  | vorraeteAnzahlungen
  -- Aktivseite B II: Forderungen und sonstige Vermögensgegenstände
  | forderungenLieferungenLeistungen
  | forderungenVerbundene
  | forderungenBeteiligungsverhaeltnis
  | sonstigeForderungen
  -- Aktivseite B III: Wertpapiere und Anteile
  | anteileVerbundeneUmlauf
  | sonstigeWertpapiere
  -- Aktivseite B IV, C, D
  | kassenbestandGuthaben
  | aktiverRechnungsabgrenzungsposten
  | aktiveLatenteSteuern
  -- Passivseite A: Eigenkapital
  | nennkapital
  | kapitalruecklageGebunden
  | kapitalruecklageNichtGebunden
  | gesetzlicheRuecklage
  | satzungsmaessigeRuecklagen
  | andereRuecklagen
  | bilanzgewinn
  -- Passivseite B: Rückstellungen
  | rueckstellungAbfertigungen
  | rueckstellungPensionen
  | steuerrueckstellungen
  | sonstigeRueckstellungen
  -- Passivseite C: Verbindlichkeiten
  | anleihen
  | verbindlichkeitenKreditinstitute
  | erhalteneAnzahlungen
  | verbindlichkeitenLieferungenLeistungen
  | verbindlichkeitenWechsel
  | verbindlichkeitenVerbundene
  | verbindlichkeitenBeteiligungsverhaeltnis
  | sonstigeVerbindlichkeiten
  -- Passivseite D
  | passiverRechnungsabgrenzungsposten
  deriving DecidableEq, Repr

/-- § 224 Abs 2 und 3: Die Posten in der vorgeschriebenen Reihenfolge.
    @key 10001702/p224/abs2, 10001702/p224/abs3 -/
def vorgeschriebeneReihenfolge : List Posten :=
  [.immaterielleRechte, .geschaeftswert, .immaterielleAnzahlungen, .grundstuecke, .technischeAnlagen, .andereAnlagen, .anzahlungenAnlagenInBau,
   .anteileVerbundeneAnlage, .ausleihungenVerbundene, .beteiligungen, .ausleihungenBeteiligungsverhaeltnis, .wertpapiereAnlage, .sonstigeAusleihungen,
   .rohHilfsBetriebsstoffe, .unfertigeErzeugnisse, .fertigeErzeugnisseWaren, .nochNichtAbrechenbareLeistungen, .vorraeteAnzahlungen,
   .forderungenLieferungenLeistungen, .forderungenVerbundene, .forderungenBeteiligungsverhaeltnis, .sonstigeForderungen,
   .anteileVerbundeneUmlauf, .sonstigeWertpapiere, .kassenbestandGuthaben, .aktiverRechnungsabgrenzungsposten, .aktiveLatenteSteuern,
   .nennkapital, .kapitalruecklageGebunden, .kapitalruecklageNichtGebunden, .gesetzlicheRuecklage, .satzungsmaessigeRuecklagen, .andereRuecklagen, .bilanzgewinn,
   .rueckstellungAbfertigungen, .rueckstellungPensionen, .steuerrueckstellungen, .sonstigeRueckstellungen,
   .anleihen, .verbindlichkeitenKreditinstitute, .erhalteneAnzahlungen, .verbindlichkeitenLieferungenLeistungen, .verbindlichkeitenWechsel,
   .verbindlichkeitenVerbundene, .verbindlichkeitenBeteiligungsverhaeltnis, .sonstigeVerbindlichkeiten, .passiverRechnungsabgrenzungsposten]

/-- Der Rang eines Postens in der vorgeschriebenen Reihenfolge. -/
def Posten.rang (p : Posten) : Nat := vorgeschriebeneReihenfolge.idxOf p

/-- Die Posten stehen in der vorgeschriebenen Reihenfolge: streng aufsteigend nach dem Rang (also auch keiner doppelt). -/
def aufsteigend : List Posten → Bool
  | a :: b :: rest => decide (a.rang < b.rang) && aufsteigend (b :: rest)
  | _ => true

/-- Abs 1 Satz 2: Ein Abweichen von der einmal gewählten Form der Darstellung ist nur unter Beachtung der Zielsetzung des § 222 Abs 2 zulässig: Fehlt die Beachtung, ist es
    unzulässig (`nein`); ist sie gegeben, folgt daraus allein noch nichts (`offen`).
    @key 10001702/p223/abs1/satz1, 10001702/p223/abs1/satz2 -/
def abweichungZulaessig (zielsetzungBeachtet : Wertung) : Wertung := nurWenn zielsetzungBeachtet

/-- Abs 1 Satz 3: Die Abweichungen sind im Anhang anzugeben und zu begründen: beides ist erfüllt.
    @key 10001702/p223/abs1/satz3 -/
def abweichungAnhangGenuegt (angegeben begruendet : Bool) : Bool := angegeben && begruendet

/-- Abs 2 Satz 1: Der Vorjahresbetrag ist zumindest in vollen 1 000 Euro anzugeben: Die Einheit der Angabe (in Euro) ist höchstens 1 000, aber mindestens 1 Euro. Beidseitig:
    1 000 Euro genügt, 1 001 Euro nicht (zu grob).
    @key 10001702/p223/abs2/satz1 -/
def vorjahresbetragGenuegt (einheitEuro : Nat) : Bool := decide (0 < einheitEuro ∧ einheitEuro ≤ 1000)

/-- § 223 Abs 2 mit RS0125952: Fehlen die Vorjahreszahlen im Jahresabschluss, ist das ein Verstoß auch gegen die §§ 277 bis 280a UGB, und das Gericht hat die Geschäftsführer mittels
    Zwangsstrafen anzuhalten (§ 283 Abs 1 UGB, nicht Teil dieses Pakets); sind sie angegeben, sagt der Rechtssatz nichts. -/
def zwangsstrafeWegenFehlenderVorjahreszahlen (vorjahreszahlenAngegeben : Bool) : Regelungslage := if vorjahreszahlenAngegeben then .nichtGeregelt else .besteht

/-- Ein Vermerk im Anhang zum Vorjahresbetrag. -/
inductive Vorjahresvermerk where
  | nichtVergleichbar
  | angepasst
  deriving DecidableEq, Repr

/-- Abs 2 Satz 2 und 3: Sind die Beträge nicht vergleichbar, ist das im Anhang anzugeben und zu erläutern; wird der Vorjahresbetrag angepasst, ebenso.
    @key 10001702/p223/abs2/satz2, 10001702/p223/abs2/satz3 -/
def vorjahresvermerke (vergleichbar angepasst : Bool) : List Vorjahresvermerk :=
  (if vergleichbar then [] else [.nichtVergleichbar]) ++ (if angepasst then [.angepasst] else [])

/-- Abs 3 Satz 1: Bedingt die Gliederung nach verschiedenen Gliederungsvorschriften (Wertung), ist nach der des wirtschaftlich bedeutendsten Geschäftszweigs aufzustellen und nach den
    anderen zu ergänzen.
    @key 10001702/p223/abs3/satz1 -/
def gliederungErgaenzen (verschiedeneGliederungsvorschriften : Wertung) : Regelungslage := wennDann verschiedeneGliederungsvorschriften

/-- Abs 3 Satz 2: Gesellschaften, die nicht klein sind, haben die vorgenommene Ergänzung im Anhang anzugeben und zu begründen.
    @key 10001702/p223/abs3/satz2 -/
def ergaenzungImAnhang (k : Klasse) (ergaenzungVorgenommen : Bool) : Regelungslage := pflichtNichtKlein k (Wertung.ofBool ergaenzungVorgenommen)

/-- Abs 4 Satz 1: Eine weitere Untergliederung ist zulässig, wenn die vorgeschriebene Gliederung beachtet wird: die Hauptposten stehen in der vorgeschriebenen Reihenfolge.
    @key 10001702/p223/abs4/satz1 -/
def untergliederungZulaessig (hauptposten : List Posten) : Bool := aufsteigend hauptposten

/-- Abs 4 Satz 2: Zusätzliche Posten und Zwischensummen dürfen hinzugefügt werden, wenn ihr Inhalt nicht von einem vorgeschriebenen Posten gedeckt wird; ist er gedeckt, sagt der Satz nichts.
    @key 10001702/p223/abs4/satz2 -/
def zusatzpostenZulaessig (gedecktVonVorgeschriebenemPosten : Wertung) : Regelungslage := wennDann (Wertung.nicht gedecktVonVorgeschriebenemPosten)

/-- Abs 4 Satz 3: Weitere zusätzliche Posten aufzunehmen ist geboten, soweit es zur Erreichung der Zielsetzung des § 222 Abs 2 erforderlich ist.
    @key 10001702/p223/abs4/satz3 -/
def zusatzpostenGeboten (zielsetzungErfordert : Wertung) : Regelungslage := wennDann zielsetzungErfordert

/-- Abs 5 Satz 1: Fällt ein Vermögensgegenstand oder eine Verbindlichkeit unter mehrere Posten, ist die Zugehörigkeit beim Ausweisposten zu vermerken oder im Anhang anzugeben, wenn das
    zur Aufstellung eines klaren und übersichtlichen Jahresabschlusses erforderlich ist.
    @key 10001702/p223/abs5/satz1 -/
def zugehoerigkeitVermerken (klarUndUebersichtlichErfordert : Wertung) : Regelungslage := wennDann klarUndUebersichtlichErfordert

/-- Ob ein Posten ausgewiesen werden muss. -/
inductive Ausweis where
  | auszuweisen
  /-- Der Posten braucht nicht angeführt zu werden. -/
  | darfEntfallen
  deriving DecidableEq, Repr

/-- Abs 7: Ein Posten ohne Betrag braucht nicht angeführt zu werden, es sei denn, im vorangegangenen Geschäftsjahr wurde unter ihm ein Betrag ausgewiesen. Hat er einen Betrag, gilt
    die Pflicht des § 224 Abs 1.
    @key 10001702/p223/abs7 -/
def ausweis (betrag vorjahresbetrag : Int) : Ausweis := if betrag = 0 ∧ vorjahresbetrag = 0 then .darfEntfallen else .auszuweisen

/-- Abs 8 Satz 1: Gliederung und Bezeichnung der arabisch bezifferten Posten sind zu ändern, wenn das wegen Besonderheiten der Kapitalgesellschaft zur Aufstellung eines klaren und
    übersichtlichen Jahresabschlusses erforderlich ist.
    @key 10001702/p223/abs8/satz1 -/
def aenderungGeboten (wegenBesonderheitenErforderlich : Wertung) : Regelungslage := wennDann wegenBesonderheitenErforderlich

/-- Abs 8 Satz 2: Der Bundesminister für Justiz kann im Einvernehmen mit dem berührten Bundesminister verbindliche Formblätter durch Verordnung festlegen: Die Befugnis besteht mit dem
    Einvernehmen; ohne es sagt der Satz nichts.
    @key 10001702/p223/abs8/satz2 -/
def formblattBefugnis (einvernehmenMitBerueherterMinister : Bool) : Regelungslage := if einvernehmenMitBerueherterMinister then .besteht else .nichtGeregelt

/-! ## § 224: Gliederung der Bilanz -/

/-- Abs 1: Die Bilanz genügt der Gliederung, wenn die ausgewiesenen Posten in der vorgeschriebenen Reihenfolge stehen und jeder Posten ausgewiesen ist, der ausgewiesen werden muss (§ 223 Abs 7).
    `betraege` führt je Posten Betrag und Vorjahresbetrag.
    @key 10001702/p224/abs1, 10001702/p224/abs2, 10001702/p224/abs3 -/
def gliederungGenuegt (ausgewiesen : List Posten) (betraege : List (Posten × Int × Int)) : Bool :=
  aufsteigend ausgewiesen &&
    betraege.all (fun e => decide (ausweis e.2.1 e.2.2 = .darfEntfallen) || ausgewiesen.contains e.1)

/-! ## § 225: Vorschriften zu einzelnen Posten der Bilanz -/

/-- Abs 1 Satz 1 und 2: Ist das Eigenkapital durch Verluste aufgebraucht, lautet der Posten „negatives Eigenkapital“, und im Anhang ist zu erläutern, ob eine Überschuldung im Sinn des
    Insolvenzrechts vorliegt (beide Rechtsfolgen treten gemeinsam ein). Negativ ist eindeutig „aufgebraucht“; bei genau null ist der Wortlaut offen (`offen`); ein positives Eigenkapital ist
    nicht aufgebraucht (Stelle sagt nichts).
    @key 10001702/p225/abs1/satz1, 10001702/p225/abs1/satz2 -/
def negativesEigenkapital (eigenkapital : Int) (durchVerlusteBedingt : Bool) : Regelungslage :=
  if !durchVerlusteBedingt then .nichtGeregelt
  else if eigenkapital < 0 then .besteht
  else if eigenkapital = 0 then .offen
  else .nichtGeregelt

/-- Abs 2 Satz 1 und 2: Forderungen und Verbindlichkeiten gegenüber verbundenen Unternehmen und Beteiligungsunternehmen sind „in der Regel“ gesondert auszuweisen; ein Ausweis unter anderen Posten
    ist nur bei einer Ausnahme von der Regel (Wertung) zulässig und mit Vermerk.
    @key 10001702/p225/abs2/satz1, 10001702/p225/abs2/satz2 -/
def ausweisUnterAnderemPostenZulaessig (ausnahmeVonDerRegel : Wertung) (vermerkt : Bool) : Wertung :=
  Wertung.und ausnahmeVonDerRegel (Wertung.ofBool vermerkt)

/-- Abs 3 Satz 1: Der Betrag der Forderungen mit einer Restlaufzeit von mehr als einem Jahr ist anzumerken.
    @key 10001702/p225/abs3/satz1 -/
def restlaufzeitAnmerken (stichtag faellig : Datum) : Bool := restlaufzeitUeber 1 stichtag faellig

/-- Abs 3 Satz 2: Enthält der Posten „sonstige Forderungen und Vermögensgegenstände“ Erträge, die erst nach dem Abschlussstichtag zahlungswirksam werden, haben Gesellschaften, die nicht klein sind,
    diese Beträge im Anhang zu erläutern, wenn die Information wesentlich ist (§ 189a Z 10).
    @key 10001702/p225/abs3/satz2 -/
def ertraegeNachStichtagErlaeutern (k : Klasse) (enthalten : Bool) (wesentlich : Wertung) : Regelungslage :=
  pflichtNichtKlein k (Wertung.und (Wertung.ofBool enthalten) wesentlich)

/-- Abs 4: Wechsel dürfen als Wertpapiere nur ausgewiesen werden, wenn dem Unternehmen nicht die der Ausstellung zugrunde liegende Forderung zusteht: Steht sie zu (`true`), ist der Ausweis
    als Wertpapier unzulässig (`nein`); sonst folgt aus der Stelle allein nichts (`offen`).
    @key 10001702/p225/abs4 -/
def wechselAlsWertpapierZulaessig (grundforderungSteht : Bool) : Wertung := nurWenn (Wertung.ofBool (!grundforderungSteht))

/-- Abs 4 (zweiter Halbsatz): Steht die Grundforderung zu, haben Gesellschaften, die nicht klein sind, bei Forderungen die wechselmäßige Verbriefung im Anhang anzugeben.
    @key 10001702/p225/abs4 -/
def wechselVerbriefungAngeben (k : Klasse) (grundforderungSteht : Bool) : Regelungslage := pflichtNichtKlein k (Wertung.ofBool grundforderungSteht)

/-- Abs 5 Satz 1: Anteile an Mutterunternehmen stehen je nach Zweckbestimmung im Anlage- oder im Umlaufvermögen, in einem gesonderten Posten „Anteile an Mutterunternehmen“
    (Zuordnung wie `BilanzAnsatzInhalt.vermoegensart`).
    @key 10001702/p225/abs5/satz1 -/
def mutterAnteileVermoegensart (bestimmtDauerndZuDienen : Wertung) : AustrianLawLean.UGB.BilanzAnsatzInhalt.Vermoegensart :=
  AustrianLawLean.UGB.BilanzAnsatzInhalt.vermoegensart bestimmtDauerndZuDienen

/-- Abs 5 Satz 2: In gleicher Höhe wie der Wertansatz der Anteile an Mutterunternehmen ist auf der Passivseite eine Rücklage gesondert auszuweisen.
    @key 10001702/p225/abs5/satz2 -/
def mutterRuecklage (wertansatzAnteile : Nat) : Nat := wertansatzAnteile

/-- Abs 5 Satz 3: Die Rücklage darf durch Umwidmung frei verfügbarer Kapital- und Gewinnrücklagen gebildet werden, soweit diese einen Verlustvortrag übersteigen: der Höchstbetrag der Umwidmung.
    @key 10001702/p225/abs5/satz3 -/
def umwidmungHoechstbetrag (freiVerfuegbareRuecklagen verlustvortrag : Nat) : Nat := freiVerfuegbareRuecklagen - verlustvortrag

/-- Abs 5 Satz 4: Die Rücklage ist insoweit aufzulösen, als die Anteile aus dem Vermögen ausscheiden oder für sie ein niedrigerer Betrag angesetzt wird: der Betrag der Auflösung.
    @key 10001702/p225/abs5/satz4 -/
def mutterRuecklageAufloesen (ruecklage neuerWertansatz : Nat) : Nat := ruecklage - neuerWertansatz

/-- Abs 6 Satz 1: Der Betrag der Verbindlichkeiten mit einer Restlaufzeit von bis zu einem Jahr und der Betrag mit einer Restlaufzeit von mehr als einem Jahr sind gesondert und insgesamt anzugeben
    (erster Teil bis zu einem Jahr, zweiter Teil mehr als ein Jahr).
    @key 10001702/p225/abs6/satz1 -/
def verbindlichkeitenNachRestlaufzeit (stichtag : Datum) (verbindlichkeiten : List (Datum × Nat)) : Nat × Nat := aufteilung 1 stichtag verbindlichkeiten

/-- Abs 6 Satz 2: Erhaltene Anzahlungen auf Bestellungen sind unter den Verbindlichkeiten gesondert auszuweisen, soweit Anzahlungen auf Vorräte nicht von einzelnen Posten der Vorräte offen
    abgesetzt werden.
    @key 10001702/p225/abs6/satz2 -/
def anzahlungenGesondertAusweisen (offenVonVorraetenAbgesetzt : Bool) : Regelungslage := if offenVonVorraetenAbgesetzt then .nichtGeregelt else .besteht

/-- Abs 6 Satz 3: Enthalten die sonstigen Verbindlichkeiten Aufwendungen, die erst nach dem Abschlussstichtag zahlungswirksam werden, haben Gesellschaften, die nicht klein sind, diese Beträge
    im Anhang zu erläutern, wenn die Information wesentlich ist.
    @key 10001702/p225/abs6/satz3 -/
def aufwendungenNachStichtagErlaeutern (k : Klasse) (enthalten : Bool) (wesentlich : Wertung) : Regelungslage :=
  pflichtNichtKlein k (Wertung.und (Wertung.ofBool enthalten) wesentlich)

/-- Abs 7: Gesellschaften, die nicht klein sind, haben bei Grundstücken den Grundwert in der Bilanz anzumerken oder im Anhang anzugeben.
    @key 10001702/p225/abs7 -/
def grundwertAngeben (k : Klasse) (hatGrundstuecke : Bool) : Regelungslage := pflichtNichtKlein k (Wertung.ofBool hatGrundstuecke)

/-! ## § 226: Entwicklung des Anlagevermögens, Pauschalwertberichtigung -/

/-- Die Posten des Anlagevermögens, deren Entwicklung darzustellen ist (Abs 1 Satz 1; der Geschäftswert gehört nach Abs 4 Satz 1 dazu). -/
inductive Anlagenposten where
  | immaterielleVermoegensgegenstaende
  | geschaeftswert
  | sachanlagen
  | finanzanlagen
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1 und Abs 4 Satz 1: Die Darstellung der Entwicklung ist vollständig, wenn alle Posten des Anlagevermögens, auch der Geschäftswert, darin vorkommen.
    @key 10001702/p226/abs1/satz1, 10001702/p226/abs4/satz1 -/
def spiegelVollstaendig (dargestellt : List Anlagenposten) : Bool :=
  [Anlagenposten.immaterielleVermoegensgegenstaende, .geschaeftswert, .sachanlagen, .finanzanlagen].all (fun p => dargestellt.contains p)

/-- Die Angaben der Entwicklung eines Postens (Abs 1 Satz 2 Z 1 bis 6), in Cent. Abschreibungen sind positiv, Zuschreibungen werden getrennt geführt. -/
structure Anlagenspiegel where
  /-- Z 1: Anschaffungs- oder Herstellungskosten zu Beginn. -/
  kostenBeginn : Int
  /-- Z 2: Zugänge. -/
  zugaenge : Int
  /-- Z 2: Abgänge (positiv). -/
  abgaenge : Int
  /-- Z 2: Umbuchungen (mit Vorzeichen). -/
  umbuchungen : Int
  /-- Z 3: kumulierte Abschreibungen zu Beginn. -/
  abschreibungenBeginn : Int
  /-- Z 4: Abschreibungen des Geschäftsjahrs. -/
  abschreibungenGeschaeftsjahr : Int
  /-- Z 4: Zuschreibungen des Geschäftsjahrs. -/
  zuschreibungenGeschaeftsjahr : Int
  /-- Z 5: Bewegungen in den Abschreibungen im Zusammenhang mit Zu- und Abgängen und Umbuchungen (mit Vorzeichen; Abgänge verringern die kumulierten Abschreibungen). -/
  bewegungenAbschreibungen : Int
  deriving DecidableEq, Repr

/-- Z 1: Anschaffungs- oder Herstellungskosten zum Ende des Geschäftsjahrs. -/
def Anlagenspiegel.kostenEnde (s : Anlagenspiegel) : Int := s.kostenBeginn + s.zugaenge - s.abgaenge + s.umbuchungen

/-- Z 3: Kumulierte Abschreibungen zum Ende des Geschäftsjahrs. -/
def Anlagenspiegel.abschreibungenEnde (s : Anlagenspiegel) : Int :=
  s.abschreibungenBeginn + s.abschreibungenGeschaeftsjahr - s.zuschreibungenGeschaeftsjahr + s.bewegungenAbschreibungen

/-- Der Buchwert zu Beginn. -/
def Anlagenspiegel.buchwertBeginn (s : Anlagenspiegel) : Int := s.kostenBeginn - s.abschreibungenBeginn

/-- Der Buchwert zum Ende: Kosten abzüglich kumulierter Abschreibungen.
    @key 10001702/p226/abs1/satz2, 10001702/p226/abs1/z1, 10001702/p226/abs1/z2, 10001702/p226/abs1/z3, 10001702/p226/abs1/z4, 10001702/p226/abs1/z5 -/
def Anlagenspiegel.buchwertEnde (s : Anlagenspiegel) : Int := s.kostenEnde - s.abschreibungenEnde

/-- Abs 1 Satz 2 Z 6: Der im Geschäftsjahr aktivierte Betrag ist anzugeben, wenn Zinsen gemäß § 203 Abs 4 aktiviert werden.
    @key 10001702/p226/abs1/z6 -/
def aktivierteZinsenAngeben (zinsenAktiviert : Bool) : Regelungslage := wennDann (Wertung.ofBool zinsenAktiviert)

/-- Abs 3: Vermögensgegenstände, die im Hinblick auf ihre Geringwertigkeit im Jahr der Anschaffung oder Herstellung vollständig abgeschrieben werden, dürfen als Abgang behandelt werden.
    @key 10001702/p226/abs3 -/
def alsAbgangBehandeln (geringwertig : Wertung) (imJahrDerAnschaffungVollAbgeschrieben : Bool) : Regelungslage :=
  wennDann (Wertung.und geringwertig (Wertung.ofBool imJahrDerAnschaffungVollAbgeschrieben))

/-- Abs 4 Satz 2: Ein voll abgeschriebener Geschäftswert ist als Abgang zu behandeln: Der Buchwert zum Ende ist null bei Kosten über null.
    @key 10001702/p226/abs4/satz2 -/
def geschaeftswertAlsAbgang (s : Anlagenspiegel) : Bool := s.buchwertEnde == 0 && 0 < s.kostenEnde

/-- Abs 5 Satz 1: Gesellschaften, die nicht klein sind, haben den Betrag einer Pauschalwertberichtigung zu Forderungen im Anhang anzugeben.
    @key 10001702/p226/abs5/satz1 -/
def pauschalwertberichtigungAngeben (k : Klasse) (pauschalwertberichtigungVorhanden : Bool) : Regelungslage :=
  pflichtNichtKlein k (Wertung.ofBool pauschalwertberichtigungVorhanden)

/-- Abs 5 Satz 2: Einzelwertberichtigungen zum Umlaufvermögen sind vom entsprechenden Aktivposten abzusetzen: der auszuweisende Betrag.
    @key 10001702/p226/abs5/satz2 -/
def aktivpostenNachEinzelwertberichtigung (brutto einzelwertberichtigung : Int) : Int := brutto - einzelwertberichtigung

/-! ## § 227: Ausleihungen -/

/-- Satz 1: Forderungen mit einer Laufzeit von mindestens fünf Jahren sind jedenfalls als Ausleihungen auszuweisen. „Mindestens fünf Jahre“: Die Fälligkeit liegt nicht vor dem Tag, der fünf Jahre
    nach dem Beginn liegt; bei kürzerer Laufzeit sagt der Satz nichts („jedenfalls“, kein Umkehrschluss).
    @key 10001702/p227/t1/satz1 -/
def ausleihungJedenfalls (beginn faellig : Datum) : Regelungslage :=
  if Datum.le (beginn.plusJahre 5) faellig then .besteht else .nichtGeregelt

/-- Satz 2: Gesellschaften, die nicht klein sind, haben Ausleihungen mit einer Restlaufzeit bis zu einem Jahr im Anhang anzugeben: die Fälligkeit liegt nicht mehr als ein Jahr nach dem Stichtag.
    @key 10001702/p227/t1/satz2 -/
def ausleihungKurzAngeben (k : Klasse) (stichtag faellig : Datum) (istAusleihung : Bool) : Regelungslage :=
  pflichtNichtKlein k (Wertung.ofBool (istAusleihung && !restlaufzeitUeber 1 stichtag faellig))

/-! ## Sätze -/

/-- Ausgänge: `wennDann` verneint nie (`nein` wird zu `nichtGeregelt`); `nurWenn` kennt ein feststehendes `nein`. -/
theorem baustein_wenn_dann_und_nur_wenn :
    wennDann .ja = .besteht ∧ wennDann .nein = .nichtGeregelt ∧ wennDann .offen = .offen ∧
    nurWenn .nein = .nein ∧ nurWenn .ja = .offen ∧ nurWenn .offen = .offen := by decide

/-- „Nicht klein“: mittelgroß und groß; kleinst und klein nicht. Eine Pflicht für nicht kleine Gesellschaften trifft kleine nicht (kein Umkehrschluss). -/
theorem baustein_nicht_klein :
    nichtKlein .kleinst = false ∧ nichtKlein .klein = false ∧ nichtKlein .mittel = true ∧ nichtKlein .gross = true ∧
    pflichtNichtKlein .klein .ja = .nichtGeregelt ∧ pflichtNichtKlein .kleinst .ja = .nichtGeregelt ∧
    pflichtNichtKlein .mittel .ja = .besteht ∧ pflichtNichtKlein .gross .nein = .nichtGeregelt ∧ pflichtNichtKlein .mittel .offen = .offen := by decide

/-- Restlaufzeit beidseitig: Stichtag 31. 12. 2026: fällig am 31. 12. 2027 ist nicht „mehr als ein Jahr“, am 1. 1. 2028 schon; fünf Jahre: 31. 12. 2031 nicht, 1. 1. 2032 ja. Schaltjahr: Stichtag 29. 2. 2028 plus ein Jahr
    ist der 28. 2. 2029. -/
theorem baustein_restlaufzeit_beidseitig :
    restlaufzeitUeber 1 ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = false ∧ restlaufzeitUeber 1 ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = true ∧
    restlaufzeitUeber 5 ⟨2026, 12, 31⟩ ⟨2031, 12, 31⟩ = false ∧ restlaufzeitUeber 5 ⟨2026, 12, 31⟩ ⟨2032, 1, 1⟩ = true ∧
    restlaufzeitUeber 1 ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = false ∧ restlaufzeitUeber 1 ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = true := by decide +kernel

/-- Die Aufteilung nach Restlaufzeit verliert nichts: die Summe der beiden Teile ist die Summe der Beträge. -/
theorem baustein_aufteilung_summe (jahre : Nat) (stichtag : Datum) (l : List (Datum × Nat)) :
    (aufteilung jahre stichtag l).1 + (aufteilung jahre stichtag l).2 = (l.map (fun e => e.2)).sum := by
  induction l with
  | nil => rfl
  | cons e rest ih =>
    obtain ⟨f, b⟩ := e
    simp only [aufteilung, List.map_cons, List.sum_cons]
    split <;> simp <;> omega

/-- § 225 Abs 6 Satz 1 an einem Beispiel: Stichtag 31. 12. 2026; 100 fällig am 31. 12. 2027 (bis zu einem Jahr), 50 fällig am 1. 1. 2028 und 25 am 30. 6. 2030 (mehr als ein Jahr). -/
theorem glied_verbindlichkeiten_restlaufzeit :
    verbindlichkeitenNachRestlaufzeit ⟨2026, 12, 31⟩ [(⟨2027, 12, 31⟩, 100), (⟨2028, 1, 1⟩, 50), (⟨2030, 6, 30⟩, 25)] = (100, 75) := by decide +kernel

/-- § 222 Abs 1 Satz 1: Die Unterlagen: Jahresabschluss mit Anhang immer; Lagebericht, wenn er nicht entfällt; die Berichte nur, wenn sie anfallen. -/
theorem glied_aufzustellende_unterlagen :
    aufzustellendeUnterlagen false false false = [.jahresabschlussMitAnhang, .lagebericht] ∧
    aufzustellendeUnterlagen true false false = [.jahresabschlussMitAnhang] ∧
    aufzustellendeUnterlagen false true true = [.jahresabschlussMitAnhang, .lagebericht, .corporateGovernanceBericht, .zahlungsbericht] := by decide

/-- § 222 Abs 1 Satz 1, beidseitig: Geschäftsjahr ab 1. 1. 2027 (Freitag), die fünf Monate enden am 31. 5. 2027 (Montag): am 31. 5. `ja`, am 1. 6. `nein`; Ende am Samstag: Geschäftsjahr ab 1. 1. 2029: Ende 31. 5. 2029 (Donnerstag),
    ab 1. 7. 2027 fünf Monate bis 30. 11. 2027 (Dienstag). -/
theorem glied_aufstellung_frist_beidseitig :
    aufstellungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 5, 31⟩ = .ja ∧ aufstellungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = .nein ∧
    aufstellungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ = .ja ∧ aufstellungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 11, 30⟩ = .ja ∧
    aufstellungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 12, 1⟩ = .nein := by decide +kernel

/-- § 222 Abs 1 Satz 2 und RW0000974: Die Dokumentation (und mit dem Rechtssatz die Unterschrift) braucht alle gesetzlichen Vertreter; fehlt einer, fehlt der Satz; ohne Vertreter genügt nichts. -/
theorem glied_dokumentation_alle_vertreter :
    dokumentationVollstaendig [1, 2] [1, 2] true true = true ∧ dokumentationVollstaendig [1, 2] [1] true true = false ∧
    dokumentationVollstaendig [1, 2] [2, 1, 3] true true = true ∧ dokumentationVollstaendig [1, 2] [1, 2] false true = false ∧
    dokumentationVollstaendig [1, 2] [1, 2] true false = false ∧ dokumentationVollstaendig [] [1] true true = false ∧
    vonAllenVertretern [7] [7] = true ∧ vonAllenVertretern [7, 8] [7] = false ∧
    jahresabschlussUnterschrieben [1, 2] [2, 1] = true ∧ jahresabschlussUnterschrieben [1, 2] [2] = false ∧ jahresabschlussUnterschrieben [] [] = false := by decide

/-- § 222 Abs 1 Satz 3: Zwei oder mehr gesetzliche Vertreter verantworten gemeinsam; bei einem sagt der Satz nichts. -/
theorem glied_gemeinsame_verantwortung :
    gemeinsameVerantwortung 2 = .ja ∧ gemeinsameVerantwortung 3 = .ja ∧ gemeinsameVerantwortung 1 = .offen := by decide

/-- § 222 Abs 2: Zusätzliche Angaben nur, wenn das getreue Bild nicht gelingt; gelingt es, sagt Satz 2 nichts; offen bleibt offen. -/
theorem glied_zusatzangaben :
    zusatzangabenErforderlich .nein = .besteht ∧ zusatzangabenErforderlich .ja = .nichtGeregelt ∧ zusatzangabenErforderlich .offen = .offen := by decide

/-- § 222 Abs 3: Die Verordnungsbefugnis braucht alle drei Voraussetzungen; ein feststehender Mangel macht sie „nicht geregelt“, eine offene Wertung lässt sie offen. -/
theorem glied_verordnung_befugnis :
    verordnungBefugnis .ja .ja true = .besteht ∧ verordnungBefugnis .nein .ja true = .nichtGeregelt ∧
    verordnungBefugnis .ja .nein true = .nichtGeregelt ∧ verordnungBefugnis .ja .ja false = .nichtGeregelt ∧
    verordnungBefugnis .offen .ja true = .offen ∧ verordnungBefugnis .offen .nein true = .nichtGeregelt := by decide

/-- § 223 Abs 1: Fehlt die Beachtung der Zielsetzung, ist das Abweichen unzulässig; ist sie gegeben, folgt nichts; die Angabe im Anhang braucht beides. -/
theorem glied_abweichung :
    abweichungZulaessig .nein = .nein ∧ abweichungZulaessig .ja = .offen ∧ abweichungZulaessig .offen = .offen ∧
    abweichungAnhangGenuegt true true = true ∧ abweichungAnhangGenuegt true false = false ∧ abweichungAnhangGenuegt false true = false := by decide

/-- § 223 Abs 2 beidseitig: Vorjahresbeträge in Euro (1), Tausend (1 000) genügen, 1 001 und 1 000 000 nicht; 0 ist keine Einheit. Vermerke: nicht vergleichbar, angepasst, beides, keines. -/
theorem glied_vorjahresbetrag :
    vorjahresbetragGenuegt 1 = true ∧ vorjahresbetragGenuegt 1000 = true ∧ vorjahresbetragGenuegt 1001 = false ∧ vorjahresbetragGenuegt 1000000 = false ∧
    vorjahresbetragGenuegt 0 = false ∧
    vorjahresvermerke true false = [] ∧ vorjahresvermerke false false = [.nichtVergleichbar] ∧ vorjahresvermerke true true = [.angepasst] ∧
    vorjahresvermerke false true = [.nichtVergleichbar, .angepasst] := by decide

/-- § 223 Abs 2 (RS0125952): Fehlende Vorjahreszahlen führen zur Zwangsstrafe, angegebene nicht. -/
theorem glied_zwangsstrafe_vorjahreszahlen :
    zwangsstrafeWegenFehlenderVorjahreszahlen false = .besteht ∧ zwangsstrafeWegenFehlenderVorjahreszahlen true = .nichtGeregelt := by decide

/-- § 223 Abs 3 und Abs 4: Mehrere Gliederungsvorschriften ergänzen; die Ergänzung ist für nicht kleine Gesellschaften im Anhang anzugeben; Zusatzposten nur, wenn nicht gedeckt; geboten, soweit erforderlich;
    Untergliederung unter Beachtung der Reihenfolge der Hauptposten. -/
theorem glied_ergaenzung_und_zusatzposten :
    gliederungErgaenzen .ja = .besteht ∧ gliederungErgaenzen .nein = .nichtGeregelt ∧ gliederungErgaenzen .offen = .offen ∧
    ergaenzungImAnhang .mittel true = .besteht ∧ ergaenzungImAnhang .klein true = .nichtGeregelt ∧ ergaenzungImAnhang .gross false = .nichtGeregelt ∧
    zusatzpostenZulaessig .nein = .besteht ∧ zusatzpostenZulaessig .ja = .nichtGeregelt ∧ zusatzpostenZulaessig .offen = .offen ∧
    zusatzpostenGeboten .ja = .besteht ∧ zusatzpostenGeboten .nein = .nichtGeregelt ∧ zusatzpostenGeboten .offen = .offen ∧
    untergliederungZulaessig [.geschaeftswert, .beteiligungen, .nennkapital] = true ∧
    untergliederungZulaessig [.beteiligungen, .geschaeftswert] = false ∧ untergliederungZulaessig [.geschaeftswert, .geschaeftswert] = false := by decide

/-- § 223 Abs 5, Abs 7 und Abs 8: Vermerk nur bei Erforderlichkeit; ein Posten ohne Betrag entfällt nur, wenn auch der Vorjahresbetrag null ist; Änderung geboten, wenn erforderlich; Formblatt-Verordnung mit Einvernehmen. -/
theorem glied_abs5_abs7_abs8 :
    zugehoerigkeitVermerken .ja = .besteht ∧ zugehoerigkeitVermerken .nein = .nichtGeregelt ∧ zugehoerigkeitVermerken .offen = .offen ∧
    ausweis 0 0 = .darfEntfallen ∧ ausweis 0 1 = .auszuweisen ∧ ausweis 1 0 = .auszuweisen ∧ ausweis (-5) 0 = .auszuweisen ∧
    aenderungGeboten .ja = .besteht ∧ aenderungGeboten .nein = .nichtGeregelt ∧ aenderungGeboten .offen = .offen ∧
    formblattBefugnis true = .besteht ∧ formblattBefugnis false = .nichtGeregelt := by decide

/-- § 224: Die Reihenfolge der 47 Posten ist vollständig und fehlerfrei (die Liste hat 47 verschiedene Einträge, jeder Rang ist der Index). -/
theorem glied_reihenfolge_47 :
    vorgeschriebeneReihenfolge.length = 47 ∧ aufsteigend vorgeschriebeneReihenfolge = true ∧
    Posten.immaterielleRechte.rang = 0 ∧ Posten.passiverRechnungsabgrenzungsposten.rang = 46 ∧ Posten.aktiveLatenteSteuern.rang = 26 ∧ Posten.nennkapital.rang = 27 := by decide

/-- § 224 Abs 1 und § 223 Abs 7 beidseitig: Ein Posten ohne Betrag darf fehlen, wenn auch der Vorjahresbetrag null ist; die Reihenfolge muss stimmen; ein Posten mit Betrag muss ausgewiesen sein. -/
theorem glied_gliederung_genuegt :
    gliederungGenuegt [.geschaeftswert, .beteiligungen] [(.geschaeftswert, 10, 0), (.beteiligungen, 5, 5), (.grundstuecke, 0, 0)] = true ∧
    gliederungGenuegt [.geschaeftswert, .beteiligungen] [(.geschaeftswert, 10, 0), (.beteiligungen, 5, 5), (.grundstuecke, 0, 1)] = false ∧
    gliederungGenuegt [.geschaeftswert, .beteiligungen] [(.geschaeftswert, 10, 0), (.beteiligungen, 5, 5), (.grundstuecke, 1, 0)] = false ∧
    gliederungGenuegt [.beteiligungen, .geschaeftswert] [(.geschaeftswert, 10, 0), (.beteiligungen, 5, 5)] = false ∧
    gliederungGenuegt [.geschaeftswert, .beteiligungen, .grundstuecke] [(.grundstuecke, 1, 0)] = false := by decide

/-- § 225 Abs 1: Negatives Eigenkapital bei Verlust; bei null offen; positiv und Eigenkapital ohne Verlustursache sagt die Stelle nichts. -/
theorem glied_negatives_eigenkapital :
    negativesEigenkapital (-1) true = .besteht ∧ negativesEigenkapital 0 true = .offen ∧ negativesEigenkapital 1 true = .nichtGeregelt ∧
    negativesEigenkapital (-1) false = .nichtGeregelt := by decide

/-- § 225 Abs 2: Der Ausweis unter anderem Posten braucht Ausnahme und Vermerk; ohne Ausnahme `nein`, ohne Vermerk `nein`, offene Ausnahme `offen`. -/
theorem glied_verbundene_ausweis :
    ausweisUnterAnderemPostenZulaessig .ja true = .ja ∧ ausweisUnterAnderemPostenZulaessig .ja false = .nein ∧
    ausweisUnterAnderemPostenZulaessig .nein true = .nein ∧ ausweisUnterAnderemPostenZulaessig .offen true = .offen ∧
    ausweisUnterAnderemPostenZulaessig .offen false = .nein := by decide

/-- § 225 Abs 3 Satz 1 beidseitig: Fälligkeit genau ein Jahr nach dem Stichtag nicht anmerken, einen Tag später ja. Satz 2, Abs 6 Satz 3 und Abs 7: nur für nicht kleine Gesellschaften und nur bei wesentlicher Information. -/
theorem glied_abs3_abs6_abs7 :
    restlaufzeitAnmerken ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = false ∧ restlaufzeitAnmerken ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = true ∧
    ertraegeNachStichtagErlaeutern .mittel true .ja = .besteht ∧ ertraegeNachStichtagErlaeutern .mittel true .nein = .nichtGeregelt ∧
    ertraegeNachStichtagErlaeutern .mittel false .ja = .nichtGeregelt ∧ ertraegeNachStichtagErlaeutern .klein true .ja = .nichtGeregelt ∧
    ertraegeNachStichtagErlaeutern .gross true .offen = .offen ∧
    aufwendungenNachStichtagErlaeutern .gross true .ja = .besteht ∧ aufwendungenNachStichtagErlaeutern .kleinst true .ja = .nichtGeregelt ∧
    aufwendungenNachStichtagErlaeutern .mittel true .offen = .offen ∧ aufwendungenNachStichtagErlaeutern .mittel false .offen = .nichtGeregelt ∧
    grundwertAngeben .mittel true = .besteht ∧ grundwertAngeben .klein true = .nichtGeregelt ∧ grundwertAngeben .gross false = .nichtGeregelt := by decide +kernel

/-- § 225 Abs 4: Steht die Grundforderung zu, darf der Wechsel nicht als Wertpapier ausgewiesen werden (`nein`) und nicht kleine Gesellschaften geben die Verbriefung an; steht sie nicht zu, folgt aus der Stelle nichts. -/
theorem glied_wechsel :
    wechselAlsWertpapierZulaessig true = .nein ∧ wechselAlsWertpapierZulaessig false = .offen ∧
    wechselVerbriefungAngeben .mittel true = .besteht ∧ wechselVerbriefungAngeben .mittel false = .nichtGeregelt ∧
    wechselVerbriefungAngeben .klein true = .nichtGeregelt := by decide

/-- § 225 Abs 5: Anteile an Mutterunternehmen: Rücklage in Höhe des Wertansatzes, Umwidmung höchstens über den Verlustvortrag hinaus, Auflösung bei Ausscheiden (neuer Wertansatz 0) oder niedrigerem Wertansatz; Anlage- oder Umlaufvermögen nach der Zweckbestimmung. -/
theorem glied_mutteranteile :
    mutterRuecklage 500 = 500 ∧ umwidmungHoechstbetrag 800 300 = 500 ∧ umwidmungHoechstbetrag 300 300 = 0 ∧ umwidmungHoechstbetrag 200 300 = 0 ∧
    mutterRuecklageAufloesen 500 0 = 500 ∧ mutterRuecklageAufloesen 500 200 = 300 ∧ mutterRuecklageAufloesen 500 500 = 0 ∧
    mutterAnteileVermoegensart .ja = .anlage ∧ mutterAnteileVermoegensart .nein = .umlauf ∧ mutterAnteileVermoegensart .offen = .offen := by decide

/-- § 225 Abs 6 Satz 2: Anzahlungen unter den Verbindlichkeiten gesondert, außer sie sind offen von den Vorräten abgesetzt. -/
theorem glied_anzahlungen :
    anzahlungenGesondertAusweisen false = .besteht ∧ anzahlungenGesondertAusweisen true = .nichtGeregelt := by decide

/-- § 226 Abs 1: Der Anlagenspiegel rechnet: Buchwert zum Ende = Buchwert zu Beginn + Zugänge − Abgänge + Umbuchungen − Abschreibungen + Zuschreibungen − Bewegungen in den Abschreibungen. -/
theorem glied_spiegel_buchwert (s : Anlagenspiegel) :
    s.buchwertEnde = s.buchwertBeginn + s.zugaenge - s.abgaenge + s.umbuchungen - s.abschreibungenGeschaeftsjahr + s.zuschreibungenGeschaeftsjahr - s.bewegungenAbschreibungen := by
  simp only [Anlagenspiegel.buchwertEnde, Anlagenspiegel.kostenEnde, Anlagenspiegel.abschreibungenEnde, Anlagenspiegel.buchwertBeginn]
  omega

/-- § 226 Abs 1 an einem Beispiel: Kosten 1 000, Zugang 200, Abgang 100, Umbuchung 0; Abschreibungen zu Beginn 300, im Jahr 150, Zuschreibung 20, Bewegung −60 (Abgang): Kosten 1 100, kumulierte Abschreibungen 370, Buchwert 730. -/
theorem glied_spiegel_beispiel :
    (Anlagenspiegel.mk 1000 200 100 0 300 150 20 (-60)).kostenEnde = 1100 ∧ (Anlagenspiegel.mk 1000 200 100 0 300 150 20 (-60)).abschreibungenEnde = 370 ∧
    (Anlagenspiegel.mk 1000 200 100 0 300 150 20 (-60)).buchwertEnde = 730 ∧ (Anlagenspiegel.mk 1000 200 100 0 300 150 20 (-60)).buchwertBeginn = 700 := by decide

/-- § 226 Abs 1, Abs 4: Die Entwicklung ist vollständig nur mit allen vier Posten, auch mit dem Geschäftswert; Zinsen: Angabe nur bei Aktivierung; Geringwertigkeit: Abgangsbehandlung nur mit beiden Voraussetzungen. -/
theorem glied_spiegel_vollstaendig :
    spiegelVollstaendig [.immaterielleVermoegensgegenstaende, .geschaeftswert, .sachanlagen, .finanzanlagen] = true ∧
    spiegelVollstaendig [.immaterielleVermoegensgegenstaende, .sachanlagen, .finanzanlagen] = false ∧ spiegelVollstaendig [] = false ∧
    aktivierteZinsenAngeben true = .besteht ∧ aktivierteZinsenAngeben false = .nichtGeregelt ∧
    alsAbgangBehandeln .ja true = .besteht ∧ alsAbgangBehandeln .ja false = .nichtGeregelt ∧ alsAbgangBehandeln .nein true = .nichtGeregelt ∧
    alsAbgangBehandeln .offen true = .offen := by decide

/-- § 226 Abs 4 Satz 2: Der voll abgeschriebene Geschäftswert ist ein Abgang; ein Restbuchwert oder kein Anschaffungswert nicht. Abs 5: Pauschalwertberichtigung nur für nicht kleine Gesellschaften; Einzelwertberichtigung wird abgesetzt. -/
theorem glied_geschaeftswert_abgang :
    geschaeftswertAlsAbgang (Anlagenspiegel.mk 100 0 0 0 100 0 0 0) = true ∧ geschaeftswertAlsAbgang (Anlagenspiegel.mk 100 0 0 0 99 0 0 0) = false ∧
    geschaeftswertAlsAbgang (Anlagenspiegel.mk 0 0 0 0 0 0 0 0) = false ∧
    pauschalwertberichtigungAngeben .mittel true = .besteht ∧ pauschalwertberichtigungAngeben .klein true = .nichtGeregelt ∧
    pauschalwertberichtigungAngeben .gross false = .nichtGeregelt ∧
    aktivpostenNachEinzelwertberichtigung 1000 150 = 850 ∧ aktivpostenNachEinzelwertberichtigung 100 150 = -50 := by decide

/-- § 227 beidseitig: Laufzeit ab 1. 1. 2027 bis 1. 1. 2032 (fünf Jahre) ist jedenfalls Ausleihung, bis 31. 12. 2031 nicht (Stelle sagt nichts); Satz 2: die kurze Restlaufzeit (bis 31. 12. 2027 vom Stichtag 31. 12. 2026) ist nur für nicht kleine Gesellschaften und nur
    für Ausleihungen anzugeben, die längere (1. 1. 2028) nicht. -/
theorem glied_ausleihung :
    ausleihungJedenfalls ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = .besteht ∧ ausleihungJedenfalls ⟨2027, 1, 1⟩ ⟨2031, 12, 31⟩ = .nichtGeregelt ∧
    ausleihungKurzAngeben .mittel ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ true = .besteht ∧ ausleihungKurzAngeben .mittel ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ true = .nichtGeregelt ∧
    ausleihungKurzAngeben .klein ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ true = .nichtGeregelt ∧ ausleihungKurzAngeben .mittel ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ false = .nichtGeregelt := by decide +kernel

/-- § 226 Abs 1 Z 1 bis 6: Fehlt einer der vier Posten, ist die Entwicklung nicht vollständig (jeder einzeln). -/
theorem glied_spiegel_vollstaendig_je_posten :
    spiegelVollstaendig [.geschaeftswert, .sachanlagen, .finanzanlagen] = false ∧ spiegelVollstaendig [.immaterielleVermoegensgegenstaende, .geschaeftswert, .finanzanlagen] = false ∧
    spiegelVollstaendig [.immaterielleVermoegensgegenstaende, .geschaeftswert, .sachanlagen] = false ∧
    spiegelVollstaendig [.finanzanlagen, .sachanlagen, .geschaeftswert, .immaterielleVermoegensgegenstaende] = true := by decide

/-- § 226 Abs 4 Satz 2: Ein Geschäftswert mit Anschaffungskosten von nur 1 Cent, der voll abgeschrieben ist, ist ein Abgang (Grenze: Anschaffungskosten über null). -/
theorem glied_geschaeftswert_abgang_grenze :
    geschaeftswertAlsAbgang (Anlagenspiegel.mk 1 0 0 0 1 0 0 0) = true ∧ geschaeftswertAlsAbgang (Anlagenspiegel.mk 1 0 0 0 0 0 0 0) = false := by decide

end AustrianLawLean.UGB.JahresabschlussGliederung
