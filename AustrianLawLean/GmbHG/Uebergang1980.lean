import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.GmbHG.Nachschuesse72
import AustrianLawLean.GmbHG.Aufloesung84
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Schlussbestimmungen121

/-!
# Übergangsbestimmungen aus BGBl. Nr. 320/1980 (Art. 3 §§ 2 bis 10, 12, 13 und Art. 4 §§ 1, 2 GmbHG)

Das Modul rechnet die Übergangsbestimmungen der GmbH-Novelle 1980: welche am 1. Jänner 1981 bestehende Gesellschaft den Fehlbetrag auf 250 000 S bar einzuzahlen (Art III § 2) oder ihr Stammkapital auf mindestens 500 000 S zu erhöhen hat (§ 4 Satz 1), was von den Mindestbareinlagen nach Anrechnung früherer Bareinzahlungen offen ist (§ 4 Satz 2), die Termine 31. Dezember 1982 und 31. Dezember 1986, die Nachfristen von sechs Monaten (§§ 3, 6, 7), die Auflösung von Amts wegen und ihre Wirksamkeit mit der Eintragung (§ 8, mit der Beschränkung auf bezeichnete Mängel nach § 3 Satz 3), die einfache Mehrheit der abgegebenen Stimmen (§ 9, über `Generalversammlung34.angenommen39`), die Umwandlung (§ 10), die Stammeinlagen bis 1 000 S (§ 12), die Fassungen der Rechnungslegung nach dem Beginn des Geschäftsjahrs (§ 13) und die steuerlichen Begleitregeln des Art IV (Steuerfreiheit der Umwandlung und der Kapitalerhöhung aus Gesellschaftsmitteln, Verlustabzug nach dem Ausmaß der Beteiligung, Übergangsgewinn, Ausnahmen). Beträge stehen in Schilling (Typ `Schilling1980`, in Groschen) und werden nicht in Euro umgerechnet. Aus der Zeit, als die Tageszählung des Projekts erst am 1. Jänner 2000 begann, rechnet das Modul noch die Termine mit einem um 400 Jahre verschobenen Kalender (`tag1980`, `kalender1980`). Abgeglichen werden `GmbHG.Vertragsaenderung49`, `GmbHG.Aufloesung84`, `GmbHG.Kapitalherabsetzung54`, `GmbHG.Anmeldung9`, `GmbHG.Gesellschaftsvertrag4` und `GmbHG.Schlussbestimmungen121`; die älteren Module bleiben unverändert.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 3 § 2 (`NOR12160160`), Art. 3 § 3 (`NOR12160161`), Art. 3 § 4 (`NOR12160162`), Art. 3 § 5 (`NOR12160163`), Art. 3 § 6 (`NOR12160164`), Art. 3 § 7 (`NOR12160165`), Art. 3 § 8 (`NOR12160166`), Art. 3 § 9 (`NOR12160167`), Art. 3 § 10 (`NOR12160168`), Art. 3 § 12 (`NOR12160169`), Art. 3 § 13 (`NOR12160170`), Art. 4 § 1 (`NOR12160171`), Art. 4 § 2 (`NOR12160172`).

Zitate:
* **Art. 3 § 2 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 2: „Beträgt das Stammkapital einer am 1. Jänner 1981 bestehenden Gesellschaft zwar mindestens 500 000 S, ist es aber nicht mit dem Betrag von mindestens 250 000 S aufgebracht, so ist bis zum 31. Dezember 1986 der Fehlbetrag auf 250 000 S bar einzuzahlen und nach den für die Gründung geltenden Bestimmungen anzumelden.“
* **Art. 3 § 3 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 3 Satz 1: „Soweit der Gesellschaftsvertrag einer am 1. Jänner 1981 bestehenden Gesellschaft den Bestimmungen dieses Bundesgesetzes nicht entspricht, ist seine Anpassung zu beschließen und bis zum 31. Dezember 1982 zum Firmenbuch anzumelden.“
  * Art 3 § 3 Satz 2: „Gesellschaften, die einen den Bestimmungen dieses Bundesgesetzes entsprechenden Gesellschaftsvertrag nicht rechtzeitig angemeldet haben, ist eine Nachfrist von sechs Monaten ab Rechtskraft des Beschlusses mit der Androhung zu setzen, daß sie nach fruchtlosem Ablauf der Nachfrist aufgelöst werden.“
  * Art 3 § 3 Satz 3: „Die Auflösung darf nur wegen solcher Mängel erfolgen, die im Beschluß, mit dem die Nachfrist gesetzt wurde, bezeichnet worden sind.“
  * Art 3 § 3 Satz 4: „Bei Anpassung dieses Bundesgesetzes kann eine Bestimmung des Gesellschaftsvertrages, die die Bestellung eines Aufsichtsrats anordnet, aufgehoben werden oder durch eine Bestimmung ersetzt werden, nach der ein Aufsichtsrat bestellt werden kann, aber nicht muß.“
* **Art. 3 § 4 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 4 Satz 1: „Ist das Stammkapital einer am 1. Jänner 1981 bestehenden Gesellschaft geringer als 500 000 S, so ist bis zum 31. Dezember 1986 eine Kapitalerhöhung auf mindestens diesen Betrag durchzuführen und der Gesellschaftsvertrag diesbezüglich anzupassen und zur Eintragung in das Firmenbuch anzumelden.“
  * Art 3 § 4 Satz 2: „Die Mindestbareinlagen sind voll einzuzahlen; frühere Bareinzahlungen sind jedoch anzurechnen.“
* **Art. 3 § 5 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 5 Satz 1: „Die Bareinlage kann durch Kapitalerhöhung aus Gesellschaftsmitteln ersetzt werden; der § 2 Abs. 5 und 6 des Kapitalberichtigungsgesetzes ist auf Gesellschaften, die nach Gesetz oder Gesellschaftsvertrag einen Aufsichtsrat haben müssen, sinngemäß anzuwenden.“
  * Art 3 § 5 Satz 2: „Die für gemeinnützige Bauvereinigungen geltenden Bestimmungen über Kapital- und Gewinnausschüttungen bleiben unberührt.“
* **Art. 3 § 6 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 6: „Langen die Anmeldungen gemäß §§ 2 und 4 nicht spätestens am 31. Dezember 1986 bei Gericht ein, so hat dieses der Gesellschaft eine Nachfrist von sechs Monaten ab Rechtskraft des Beschlusses zu setzen.“
* **Art. 3 § 7 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 7: „Werden die Beschlüsse gemäß § 3 oder § 4 rechtzeitig gefaßt, jedoch für nichtig erklärt oder wird eine rechtzeitig beantragte Eintragung des Beschlusses vom Gericht abgelehnt, so läuft eine Nachfrist von sechs Monaten nach rechtskräftiger Feststellung der Nichtigkeit oder ab rechtskräftiger Ablehnung der Eintragung.“
* **Art. 3 § 8 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 8 Satz 1: „Gesellschaften, deren zum Firmenbuch innerhalb der Nachfrist eingereichter Gesellschaftsvertrag nicht den Bestimmungen dieses Bundesgesetzes entspricht, oder deren, wenn auch an dieses Bundesgesetz angepaßter Gesellschaftsvertrag nicht innerhalb der Nachfrist zum Firmenbuch angemeldet wird, oder die die Beschlüsse nach den vorstehenden Bestimmungen nicht rechtzeitig anmelden, sind vom Gericht von Amts wegen aufzulösen.“
  * Art 3 § 8 Satz 2: „Die Auflösung tritt mit dem Tag ihrer Eintragung in das Firmenbuch in Wirksamkeit.“
* **Art. 3 § 9 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 9: „Für Gesellschafterbeschlüsse nach den vorstehenden Bestimmungen genügt die Mehrheit der abgegebenen Stimmen.“
* **Art. 3 § 10 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 10: „Eine Gesellschaft, die kein Vollhandelsgewerbe oder kein Handelsgewerbe betreibt, und die gemäß §§ 2 bis 4 zur Einzahlung des Fehlbetrages auf 250 000 S oder zur Kapitalerhöhung verpflichtet ist, kann ihre Umwandlung in sinngemäßer Anwendung des Bundesgesetzes vom 7. Juli 1954, BGBl. Nr. 187, über die Umwandlung von Handelsgesellschaften durch Übertragung des Unternehmens auf einen Gesellschafter (Nachfolgeunternehmer) oder auf eine Erwerbsgesellschaft nach bürgerlichem Recht (Nachfolgeunternehmen) beschließen; der Beschluß ist bis längstens 31. Dezember 1986 zum Firmenbuch anzumelden.“
* **Art. 3 § 12 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 12: „Eine Stammeinlage, die am 1. Jänner 1981 nicht mehr als 1 000 S beträgt, kann nicht herabgesetzt werden; ihre Erhöhung auf jeden Betrag ist zulässig.“
* **Art. 3 § 13 GmbHG (BGBl. Nr. 320/1980):**
  * Art 3 § 13 Satz 1: „Die Bestimmungen über die Rechnungslegung, den Geschäftsbericht und die Veröffentlichung des Jahresabschlusses sind erstmals für das nach dem 31. Dezember 1980 beginnende Geschäftsjahr anzuwenden.“
  * Art 3 § 13 Satz 2: „Die Anwendung auf frühere Geschäftsjahre ist zulässig.“
  * Art 3 § 13 Satz 3: „Wird von dieser Möglichkeit kein Gebrauch gemacht, so gelten die bisherigen Bestimmungen.“
  * Art 3 § 13 Satz 4: „Auf Gesellschaften, deren Aufsichtsrat nicht nach Gesetz zu bestellen ist, sind die Bestimmungen des § 23 Abs. 1 Z 3 erstmals für das nach dem 31. Dezember 1983 beginnende Geschäftsjahr anzuwenden.“
* **Art. 4 § 1 GmbHG (BGBl. Nr. 320/1980):**
  * Art 4 § 1 Abs 1 Satz 1: „Beschließt eine Gesellschaft, die gemäß Artikel III §§ 2 und 4 zur Einzahlung des Fehlbetrages auf 250 000 S oder zur Kapitalerhöhung verpflichtet ist, ihre Umwandlung nach dem Bundesgesetz vom 7. Juli 1954, BGBl. Nr. 187, über die Umwandlung von Handelsgesellschaften, durch Übertragung des Unternehmens auf einen Gesellschafter (Nachfolgeunternehmer) oder auf eine offene Handelsgesellschaft oder Kommanditgesellschaft (Nachfolgeunternehmen), und wird der Beschluß bis längstens 31. Dezember 1986 zum Firmenbuch angemeldet, so unterbleibt bei der umgewandelten Gesellschaft, wenn ihre Buchwerte weitergeführt werden, eine Besteuerung gemäß den §§ 18 und 19 Abs. 1 des Körperschaftsteuergesestzes 1966, BGBl. Nr. 156.“
  * Art 4 § 1 Abs 1 Satz 2: „Bei den Anteilseignern löst eine solche Umwandlung keine Besteuerung vom Einkommen und Ertrag aus.“
  * Art 4 § 1 Abs 2: „Der Abs. 1 ist auch auf Gesellschaften anzuwenden, auf die die Voraussetzungen des Artikels III § 10 zutreffen, wenn im Rahmen der Umwandlung ein Betrieb übertragen wird.“
  * Art 4 § 1 Abs 3 Satz 1: „Der § 3 Abs. 2 und die §§ 4 bis 7 im Artikel II sowie die Artikel VI und VII des Strukturverbesserungsgesetzes, BGBl. Nr. 69/1969, sind auf Vorgänge im Sinne der Abs. 1 und 2 entsprechend anzuwenden.“
  * Art 4 § 1 Abs 3 Satz 2: „Der Abzug von Verlusten gemäß § 18 Abs. 1 Z 4 des Einkommensteuergesetzes 1972, BGBl. Nr. 440, und von Fehlbeträgen gemäß § 6 Abs. 3 des Gewerbesteuergesetzes 1953, BGBl. Nr. 2/1954, die vor der Umwandlung entstanden sind, kann von den Rechtsnachfolgern mit jenem Betrag in Anspruch genommen werden, der sich aus dem Ausmaß ihrer Beteiligung an der umgewandelten Gesellschaft im Zeitpunkt der Umwandlung ergibt und der dem übertragenen Betrieb zugerechnet werden kann; das Ausmaß der Beteiligung verringert sich um jene Anteile, die nach dem 31. Dezember 1979 im Wege der Einzelrechtsnachfolge erworben sind, sofern die vorzutragenden Verluste oder Fehlbeträge nicht erst in Wirtschaftsjahren entstanden sind, die nach dem Anteilserwerb begonnen haben oder in Abgabenvorschriften nicht ausdrücklich etwas anderes vorgesehen ist.“
  * Art 4 § 1 Abs 4 Satz 1: „Scheiden Wirtschaftsgüter aus Anlaß der Umwandlung im Sinne der Abs. 1 bis 3 infolge eines Wechsels der Gewinnermittlungsart aus dem Betriebsvermögen aus oder bleibt ihr Wert beim Rechtsnachfolger außer Ansatz, so sind die stillen Rücklagen, die sich als Unterschiedsbetrag zwischen dem gemeinen Wert und den Buchwerten ergeben, vom Rechtsnachfolger im ersten Wirtschaftsjahr zu versteuern.“
  * Art 4 § 1 Abs 4 Satz 2: „Dies gilt auch für alle sonstigen Gewinnerhöhungen und Gewinnminderungen, die sich aus dem Wechsel der Gewinnermittlungsart oder der Änderung der Besteuerungsgrundsätze ergeben.“
  * Art 4 § 1 Abs 4 Satz 3: „Ein sich daraus insgesamt ergebender Gewinn ist bei der Festsetzung der Einkommensteuer als Übergangsgewinn im Sinn des § 37 Abs. 2 Z 3 des Einkommensteuergesetzes zu behandeln.“
  * Art 4 § 1 Abs 5 Satz 1: „Die Abs. 1 bis 4 sind nicht anzuwenden, wenn“
  * Art 4 § 1 Abs 5 Z 1: „in die Gesellschaft Betriebe oder Teilbetriebe unter Inanspruchnahme des begünstigten Steuersatzes gemäß § 8 Abs. 3 zweiter Satz des Strukturverbesserungsgesetzes eingebracht und die Beschlüsse nach dem 31. Dezember 1979 zum Firmenbuch angemeldet worden sind, oder“
  * Art 4 § 1 Abs 5 Z 2: „das Stammkapital der Gesellschaft nach dem 31. Dezember 1979 durch Kapitalherabsetzung auf einen Betrag von weniger als 500 000 S herabgesetzt worden ist; unberührt davon ist die Kapitalherabsetzung zum Zwecke der Sanierung einer sanierungsbedürftigen Gesellschaft ohne Rückzahlung von Stammeinlagen.“
* **Art. 4 § 2 GmbHG (BGBl. Nr. 320/1980):**
  * Art 4 § 2 Abs 1: „Beschließt eine Gesellschaft in Anwendung des Artikels III § 5 eine Erhöhung ihres Stammkapitals aus Gesellschaftsmitteln und wird der Beschluß bis längstens 31. Dezember 1986 zum Firmenbuch angemeldet, so löst der Erwerb der neuen Anteilsrechte durch die Gesellschafter keine Besteuerung vom Einkommen und Ertrag aus.“
  * Art 4 § 2 Abs 2: „Der § 1 Abs. 2 und die §§ 2 bis 6 des Bundesgesetzes vom 6. Juli 1966, BGBl. Nr. 157, über steuerliche Maßnahmen bei der Kapitalerhöhung aus Gesellschaftsmitteln, sind entsprechend anzuwenden.“

* **Verweisziel des Art 3 § 5 Satz 1 (KapBG, Gesetzesnummer `10002092`, `NOR40109027`, geltende Fassung; die Fassung von 1980 ist nicht gelesen):**
  * § 2 Abs 5 Satz 1 KapBG: „Wird eine Kapitalerhöhung aus Gesellschaftsmitteln einer Aktiengesellschaft beantragt, so hat der Vorstand einen Bericht aufzustellen und der Hauptversammlung vorzulegen, in dem die Vorschläge für diese Kapitalerhöhung zu machen und die wesentlichen Umstände darzulegen sind, die für die Vorschläge maßgebend sind.“
  * § 2 Abs 5 Satz 3 KapBG: „Dieser Bericht ist durch den oder die zur Prüfung des Jahresabschlusses (Abs. 2) bestellten Abschlußprüfer gesondert zu prüfen; die Prüfung hat sich darauf zu erstrecken, ob der Vorschlag für die Kapitalerhöhung aus Gesellschaftsmitteln den gesetzlichen Bestimmungen entspricht.“
  * § 2 Abs 5 Satz 4 KapBG: „Der Prüfungsbericht ist dem Vorstand, dem Aufsichtsrat und der Hauptversammlung vorzulegen.“
  * § 2 Abs 6 KapBG: „Der Abschlußprüfung (Abs. 2) und der Prüfung gemäß Abs. 5 steht die aufsichtsbehördliche Prüfung (§ 259 Abs. 2 Aktiengesetz 1965) gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz. Die Normabfrage „GmbHG Art III“ ergab 0 Treffer, weil das RIS die Rechtsprechung unter dem Änderungsgesetz führt. Die Normabfrage „GmbHGNov 1980 ArtIII“ ergab 3 Treffer, „GmbHGNov 1980 ArtIV“ 1 Treffer (derselbe wie zu Art III § 10), alle gelesen. Die Volltextsuche „BGBl 1980/320“ ergab 6 Treffer; davon ist RS0087590 unten gelesen, die übrigen fünf (RS0059513, RS0049295, RS0059435, RS0059547, RS0059447) betreffen nach ihren Normen §§ 2 und 115 GmbHG in der Fassung der Novelle, nicht die Übergangsbestimmungen, und sind nicht gelesen. Für Art III §§ 2 bis 7, 9, 12, 13 und Art IV § 2 fand sich nichts; das heißt nur, dass unter diesen Abfragen nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt.
* Art. 3 § 8, OGH **RS0087590** (`ECLI:AT:OGH0002:1988:RS0087590`, 6Ob5/88; 1988-02-25): »Die Ansicht des Rekursgerichtes, das Erstgericht habe die Auflösung der Gesellschaft zu Recht ausgesprochen, weil nicht innerhalb der Anpassungsfrist ein angepaßter Gesellschaftsvertrag zum Handelsregister angemeldet worden ist, woran auch ein nachträglich gefaßter Beschluß auf Erklärung des Stammkapitals nichts zu ändern vermag, entspricht dem Wortlaut des Art III § 8 des Gesetzes vom 02.07.1980, BGBl 1980/320 und ist daher nicht offenbar gesetzwidrig.« Einordnung: Bestätigt den Wortlaut (Prüfung nur auf offenbare Gesetzwidrigkeit); Quelle, kein eigener Rechtssatz. `aufloesungA3p8` gibt nach Ablauf der Nachfrist auch bei späterer Anmeldung `besteht` (`aufloesungA3p8_beispiele`).
* Art. 3 § 8, OGH **RS0060246** (`ECLI:AT:OGH0002:1990:RS0060246`, 7Ob514/90; 1990-03-08): »Nach rechtskräftiger Auflösung einer GmbH durch Gerichtsbeschluß gemäß Art III § 8 GmbHGNov 1980 ist ein Fortsetzungsbeschluß in Verbindung mit der Nachholung der Kapitalerhöhung unzulässig.« Einordnung: Über den Wortlaut hinaus; `fortsetzungA3p8` rechnet beide Sichten (siehe Spannungen).
* Art. 3 § 10 und Art. 4 § 1 Abs 2, OGH **RS0087450** (`ECLI:AT:OGH0002:1987:RS0087450`, 6Ob18/86; 6Ob18/87; 1987-11-26): »Die Rechtsauffassung, daß die im Art III § 10 GmbHGNov 1980 vorgesehene Umwandlungsmöglichkeit auch Komplementärgesellschaften zugute kommen kann, die Inanspruchnahme der abgabenrechtlichen Begünstigungen der Umwandlung indessen auch die Übernahme eines Betriebes voraussetzt, ist nicht offenbar gesetzwidrig.« Einordnung: Prüfung nur auf offenbare Gesetzwidrigkeit; der zweite Teil bestätigt Art IV § 1 Abs 2 (‚wenn im Rahmen der Umwandlung ein Betrieb übertragen wird‘, `umwandlungImSinneA4p1_beispiele`). Ob eine Komplementärgesellschaft kein Handelsgewerbe betreibt, bleibt Wertung (`umwandlungA3p10`); Quelle, kein eigener Rechtssatz.

## Spannungen

### Keine Fortsetzung mit nachgeholter Kapitalerhöhung nach der Auflösung
**Art:** Ergänzung

**Wortlaut:** Art 3 § 8 Satz 1 GmbHG: „Gesellschaften, deren zum Firmenbuch innerhalb der Nachfrist eingereichter Gesellschaftsvertrag nicht den Bestimmungen dieses Bundesgesetzes entspricht, oder deren, wenn auch an dieses Bundesgesetz angepaßter Gesellschaftsvertrag nicht innerhalb der Nachfrist zum Firmenbuch angemeldet wird, oder die die Beschlüsse nach den vorstehenden Bestimmungen nicht rechtzeitig anmelden, sind vom Gericht von Amts wegen aufzulösen.“ (`NOR12160166`)

**Rechtsprechung:** OGH RS0060246, 7Ob514/90 vom 8. 3. 1990: »Nach rechtskräftiger Auflösung einer GmbH durch Gerichtsbeschluß gemäß Art III § 8 GmbHGNov 1980 ist ein Fortsetzungsbeschluß in Verbindung mit der Nachholung der Kapitalerhöhung unzulässig.«

**Modell:** Der Text ordnet die Auflösung an und sagt nichts über eine Fortsetzung (‚nicht geregelt‘). Nach der Rechtsprechung ist die Fortsetzung mit nachgeholter Kapitalerhöhung `ausgeschlossen`. `fortsetzungA3p8` rechnet beide Sichten, `fortsetzungA3p8_sichten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die Bareinlage‘ (Art 3 § 5 Satz 1):** Der Satz folgt auf die Mindestbareinlagen des § 4 Satz 2. Ob er auch den bar einzuzahlenden Fehlbetrag des § 2 meint, sagt der Text nicht: `LesartA3p5`, beide rechnen (`ersatzNachA3p5`); `ersatzA3p5_lesarten` zeigt die Abweichung beim Fehlbetrag. Daran hängen auch `berichtA3p5` und die Steuerfreiheit nach Art 4 § 2 (`steuerA4p2_grenze`).
* **‚rechtzeitig‘ in Art 3 § 7 und § 8:** § 7 nennt rechtzeitig gefasste Beschlüsse und rechtzeitig beantragte Eintragungen ohne Termin; das Modell liest den Termin der jeweiligen Bestimmung (31. Dezember 1982 für § 3, 31. Dezember 1986 für § 4; `nachfristA3p7_grenze`). In § 8 Fall 3 (‚die Beschlüsse … nicht rechtzeitig anmelden‘) liest es ‚innerhalb der Nachfrist‘, weil die Nachfrist des § 6 sonst ohne Folge bliebe (Annahme).
* **Reichweite des Art 3 § 3 Satz 3:** Satz 3 steht in § 3 und bezieht sich auf den Beschluss, ‚mit dem die Nachfrist gesetzt wurde‘. Das Modell wendet ihn auf die Auflösung wegen des Gesellschaftsvertrags an (`aufloesungVertragA3`), nicht auf die Beschlüsse über das Stammkapital (§ 6 nennt keine Androhung); ob er dort gilt, sagt der Text nicht.
* **Art 3 § 13 Satz 4 und Satz 2:** Ob die freiwillige Anwendung auf frühere Geschäftsjahre (Satz 2) auch die spätere erste Anwendung des § 23 Abs 1 Z 3 (Satz 4) vorziehen kann, sagt der Text nicht: `p23Z3A3p13` gibt dann `offen`.
* **‚eine solche Umwandlung‘ (Art 4 § 1 Abs 1 Satz 2):** Ob die Bedingung der weitergeführten Buchwerte aus Satz 1 auch für die Anteilseigner gilt, sagt der Text nicht: `LesartA4p1`, beide rechnen (`steuerNachA4p1`); `steuerA4p1_lesarten` zeigt die Abweichung.
* **‚sofern … nicht … oder … nicht‘ (Art 4 § 1 Abs 3 Satz 2):** Wörtlich gilt die Verringerung, wenn eine der beiden Ausnahmen fehlt; sinnvoller wäre, dass jede Ausnahme genügt. `LesartVerlustA4p1`, beide rechnen (`verringertNachA4p1`); `verlustabzugA4p1_grenze` zeigt die Abweichung (Verluste erst nach dem Erwerb, 50 000 S: `offen`).
* **Termine an einem bestimmten Tag:** ‚bis zum 31. Dezember 1982‘, ‚spätestens am 31. Dezember 1986‘ und ‚bis längstens 31. Dezember 1986‘ rechnet das Modell wie Handlungsfristen mit offenem Rahmen der Verschiebung (Annahme 7 in `Grundlagen.Fristende`). Beide Termine sind Werktage (`termine1980_werktage`); der Rahmen wirkt erst bei den Nachfristen.

## Befunde

Das Modul `Uebergang1980` bildet Art III §§ 2 bis 10, 12, 13 und Art IV §§ 1, 2 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Grenzen (`pflichtA3_grenze`, `erhoehungA3p4_grenze`, `stammeinlageA3p12_grenze`):** 499 999,99 S Stammkapital verlangen die Erhöhung, 500 000 S mit 249 999,99 S aufgebracht einen Fehlbetrag von einem Groschen, mit 250 000 S keine Maßnahme. Eine Stammeinlage von 1 000 S kann nicht herabgesetzt werden, eine von 1 000,01 S fällt nicht unter § 12.
* **Termine und Nachfristen (`termine1980_werktage`, `nachfrist1980_feiertag`, `nachfristA3p6_grenze`, `nachfristA3p3_grenze`):** Eine Anmeldung am 31. Dezember 1986 ist rechtzeitig, am 2. Jänner 1987 nicht. Eine Nachfrist ab Rechtskraft am 8. Juni 1987 endet rechnerisch am 8. Dezember 1987 (Feiertag): am 9. Dezember `offen`, ab dem 10. ist die Gesellschaft aufzulösen.
* **Abweichung von `GmbHG.Vertragsaenderung49` (`mehrheitA3p9_und_50`):** Die Anpassung des Gesellschaftsvertrags nach Art III braucht nur die einfache Mehrheit der abgegebenen Stimmen; mit 6 zu 4 ist sie nach § 9 beschlossen, eine gewöhnliche Vertragsänderung nach § 50 Abs 1 nicht. Die Enthaltungen bleiben die offene Lesart des § 39 Abs 1 (`mehrheitA3p9_grenze`: 3 zu 2 bei 2 Enthaltungen `offen`).
* **Abweichung von `GmbHG.Aufloesung84` (`wirksamA3p8_und_84`):** Für eine Auflösung durch Beschluss des Handelsgerichts gibt `Aufloesung84.hoheitlich84` mit der Rechtskraft `besteht`; die Auflösung nach Art III § 8 wird erst mit der Eintragung wirksam.
* **Abweichung von `GmbHG.Kapitalherabsetzung54` (`herabsetzungA3p12_und_54`):** § 54 Abs 3 Satz 2 begrenzt die Herabsetzung des Nennbetrags einer Stammeinlage nicht; Art III § 12 schließt die Herabsetzung einer Einlage bis 1 000 S auf jedem Weg aus.
* **Abgleich mit `GmbHG.Anmeldung9` und `GmbHG.Gesellschaftsvertrag4` (`aufbringungA3p2_haelfte_wie_10`):** Wie § 10 Abs 1 heute (5 000 Euro bei 10 000 Euro Mindeststammkapital) verlangt Art III § 2 die Aufbringung der Hälfte der Grenze. Die Beträge selbst vergleicht das Modul nicht, weil der Text keinen Umrechnungskurs nennt.
* **Abweichung von `GmbHG.Schlussbestimmungen121` (`stammkapital1986_und_127`):** `Schlussbestimmungen121.fassung6_127` ordnet den 31. Dezember 1986 der Fassung ‚vor dem GesRÄG 2013‘ zu und rechnet 35 000 Euro; an diesem Tag lief die Frist zur Erhöhung auf 500 000 S. Das ältere Modul erfasst Schillingfassungen nach seinem Kopf nicht; für Tage vor der Umstellung auf Euro gibt es einen Betrag, der damals nicht galt.
* **Lesarten (`ersatzA3p5_lesarten`, `steuerA4p1_lesarten`, `verlustabzugA4p1_grenze`):** siehe Wortlautfragen.
* **Steuer (`umwandlungImSinneA4p1_beispiele`, `ausnahmeA4p1_grenze`, `uebergangsgewinnA4p1_grenze`, `steuerA4p2_grenze`):** Die Steuerfreiheit hängt an der Anmeldung bis 31. Dezember 1986; eine Herabsetzung auf 499 999,99 S nach dem 31. Dezember 1979 schließt sie aus, außer zur Sanierung ohne Rückzahlung.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Folge = `besteht`; ‚nur‘, ‚kann nicht‘ und ‚erstmals‘ später = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘. ‚tritt mit dem Tag … in Wirksamkeit‘ gilt ab Beginn dieses Tages, davor `ausgeschlossen`.
* Beträge in Schilling, gezählt in Groschen (`Schilling1980`); Stammkapital und Aufbringung am 1. Jänner 1981 sind Eingabe. Die Höhe der Mindestbareinlagen (§ 4 Satz 2) bestimmt § 4 nicht; sie ist Eingabe.
* Fristen: sechs Monate mit `Datum.plusMonate` (der Tag mit derselben Zahl, am Monatsende der letzte Tag des Monats); ‚nach‘ und ‚ab‘ der Rechtskraft zählen gleich. Rahmen der Verschiebung zwischen keiner und Art 5 EuFrÜb (`Kapitalherabsetzung54.rahmenOffen54`). Für die obere Grenze zählen die Feiertage des § 7 Abs 2 ARG des jeweiligen Jahres und der Karfreitag als frei (der weiteste Rahmen; zur Notifikation des Karfreitags siehe `Grundlagen.Fristende`). Die Tage zählt das Modul 400 Jahre später (`tag1980`): Wochentage stimmen, die Feiertage nimmt `kalender1980` aus dem ursprünglichen Jahr (`kalender1980_beispiele`).
* Art 3 § 8: Eine Anmeldung vor der Rechtskraft des Beschlusses über die Nachfrist zählt als innerhalb der Nachfrist; vor der Rechtskraft läuft keine Nachfrist (‚nicht geregelt‘).
* Art 4 § 1 Abs 3 Satz 2: Der Verlust ist der dem übertragenen Betrieb zurechenbare Teil (Eingabe); das Ausmaß der Beteiligung als Anteil an einem Gesamtausmaß, ohne Rundung (Kreuzmultiplikation). Abs 4: Ein Wirtschaftsgut mit gemeinem Wert unter dem Buchwert zählt mit seinem negativen Unterschied (Annahme).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 20. Dezember 2026, `-j 1`, ohne `musterUmwandlungA4p1`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang1980`): 256 Mutanten, 221 gültig, 210 getötet, 11 überlebt, 35 ungültig (Fehler in einer Definition). Ein erster Lauf ließ 19 überleben; die acht nicht gleichwertigen töten jetzt `kalender1980_karfreitag_verschoben` (`karfreitagNotifiziert` `offen` statt `nein`: der Karfreitag des verschobenen Jahres 2387 zählte), `aufloesungA3p8_beispiele` (Vergleich `≤` statt `<` am Tag der Anmeldung), `mehrheitA3p9_grenze` (Summe ohne die Jastimmen), `umwandlungImSinneA4p1_beispiele` (`zutreffendA4p1` mit `ja` statt `offen`; `!=` statt `==` beim Nachfolger) und `verlustabzugA4p1_grenze` (drei Grenzen der unmöglichen Eingaben).

* **Überlebende (11), alle gleichwertig:** Acht vertauschen die Argumente von `Wertung.und` oder `Wertung.oder` (in `aufloesungA3p8`, `umwandlungImSinneA4p1` dreimal, `ausnahmeA4p1`, `verringertNachA4p1` zweimal, `uebergangsgewinnA4p1`); beide sind kommutativ (`Grundlagen.Wertung`). In `berichtA3p5` steht `abs6` statt `abs5`: `verweisKapBGA3p5` gibt beiden Absätzen dasselbe. In `umwandlungImSinneA4p1` steht im Fall des Abs 2 die OHG oder KG statt des Gesellschafters: Für beide Nachfolger verlangt Abs 1 nur einen Teil dessen, was Abs 2 verlangt (Pflicht und Anmeldung), Abs 2 ändert das ‚oder‘ deshalb nicht. In `steuerNachA4p1` sind die Argumente von `Nachschuesse72.anwenden73` vertauscht: Für die erreichbaren Werte (der erste nie `ausgeschlossen`, der zweite `besteht` oder ‚nicht geregelt‘) gibt die Funktion in beiden Reihenfolgen dasselbe.
* **Sätze ohne brechenden Mutanten:** `stichtage1980_gueltig` (die Mutanten der Stichtage bleiben gültige Tage; die Tage selbst prüfen die Grenzsätze) und `wirksamA3p8_und_84` (Vergleichssatz; seine Teile prüfen auch `wirksamA3p8_grenze` und die Sätze von `GmbHG.Aufloesung84`).
* **Definitionen ohne gültigen Werkzeug-Mutanten:** sieben Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Uebergang1980/hand`), alle getötet: `tag1980` (ein Tag später, 9 Sätze brechen), `endeA3` (ohne Rahmen, nur Art 5 EuFrÜb), `rechtzeitigA3` (ein Tag früher), `aufloesungNurMaengelA3p3` (ohne `Wertung.nicht`), `ersatzNachA3p5` (Fehlbetrag nach `auchParagraph2` ‚nicht geregelt‘), `verweisKapBGA3p5` (anderer Absatz `besteht`), `nachfristA3p7` (immer der Termin des § 4).
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind der Inhalt des Umwandlungsgesetzes 1954, BGBl. Nr. 187, das Art 3 § 10 und Art 4 § 1 Abs 1 sinngemäß anwenden (nicht im Projekt; gerechnet sind die Befugnis, die Frist und die Steuerfolge), der Inhalt der übrigen Absätze des § 2 KapBG (der Verweis nennt nur Abs 5 und 6) und der Inhalt der früheren Fassung des § 23 Abs 1 Z 3 und der übrigen Bestimmungen über die Rechnungslegung (Art 3 § 13; gerechnet ist, welche Fassung gilt). Die Besteuerung nach §§ 18 und 19 Abs 1 KStG 1966 und § 37 Abs 2 Z 3 EStG 1972 rechnet das Modul nicht, nur ob sie unterbleibt oder ein Übergangsgewinn vorliegt; den Zeitpunkt ‚im ersten Wirtschaftsjahr‘ (Abs 4 Satz 1) nimmt es nicht als Datum.
* @nicht-modelliert 10001720/art3p5/t1/satz2: Vorbehalt zugunsten der Bestimmungen über Kapital- und Gewinnausschüttungen gemeinnütziger Bauvereinigungen; diese Bestimmungen sind im Projekt nicht modelliert, der Satz hat ohne sie keine eigene Rechenregel.
* @nicht-modelliert 10001720/art4p1/abs3/satz1: Verweis auf § 3 Abs 2, §§ 4 bis 7 des Art II und Art VI und VII des Strukturverbesserungsgesetzes, BGBl. Nr. 69/1969; das Gesetz ist nicht im Projekt und sein Wortlaut nicht gelesen, die verwiesenen Rechtsfolgen lassen sich deshalb nicht rechnen.
* @nicht-modelliert 10001720/art4p2/abs2: Verweis auf § 1 Abs 2 und §§ 2 bis 6 des Bundesgesetzes BGBl. Nr. 157/1966 über steuerliche Maßnahmen bei der Kapitalerhöhung aus Gesellschaftsmitteln; das Gesetz ist nicht im Projekt und sein Wortlaut nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 3 §§ 2 bis 10, 12, 13 und Art. 4 §§ 1, 2 GmbHG (BGBl. Nr. 320/1980), OGH RS0060246 | `pflichtA3_grenze`, `nachfrist1980_feiertag`, `mehrheitA3p9_und_50`, `wirksamA3p8_und_84`, `herabsetzungA3p12_und_54`, `fortsetzungA3p8_sichten`, `verlustabzugA4p1_grenze`

namespace AustrianLawLean.GmbHG.Uebergang1980

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag wtNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Beträge in Schilling, Stichtage -/

/-- Ein Betrag in Schilling, gezählt in Groschen (1 S = 100 Groschen). Ein eigener Typ, damit kein Schillingbetrag mit Euro-Cent verrechnet wird; BGBl. Nr. 320/1980 nennt keinen Umrechnungskurs, das Modul rechnet nicht um. -/
structure Schilling1980 where
  /-- Der Betrag in Groschen. -/
  groschen : Nat
  deriving DecidableEq, Repr

/-- **Art III § 2 und § 4:** 500 000 S, die Grenze des Stammkapitals (in Groschen). -/
def stammkapitalGrenzeA3 : Schilling1980 := ⟨50000000⟩

/-- **Art III § 2:** 250 000 S, der Betrag, mit dem das Stammkapital aufgebracht sein muss (in Groschen). -/
def aufbringungGrenzeA3p2 : Schilling1980 := ⟨25000000⟩

/-- **Art III § 12:** 1 000 S, die Grenze der Stammeinlage (in Groschen). -/
def einlageGrenzeA3p12 : Schilling1980 := ⟨100000⟩

/-- **Art III § 3 Satz 1:** der 31. Dezember 1982, bis zu dem die Anpassung des Gesellschaftsvertrags anzumelden ist. -/
def frist1982A3p3 : Datum := ⟨1982, 12, 31⟩

/-- **Art III §§ 2, 4, 6 und 10, Art IV §§ 1 und 2:** der 31. Dezember 1986. -/
def frist1986A3 : Datum := ⟨1986, 12, 31⟩

/-- **Art III § 13 Satz 1:** der 31. Dezember 1980 (Geschäftsjahre, die danach beginnen). -/
def stichtag1980A3p13 : Datum := ⟨1980, 12, 31⟩

/-- **Art III § 13 Satz 4:** der 31. Dezember 1983 (Geschäftsjahre, die danach beginnen). -/
def stichtag1983A3p13 : Datum := ⟨1983, 12, 31⟩

/-- **Art IV § 1 Abs 3 Satz 2 und Abs 5:** der 31. Dezember 1979. -/
def stichtag1979A4 : Datum := ⟨1979, 12, 31⟩

/-! ## Tage vor 2000: Kalender für die Fristen -/

/-- Ein Datum 400 Jahre später. Der gregorianische Kalender wiederholt seine Wochentage nach 400 Jahren (146 097 Tage sind 20 871 Wochen).
    * Keine Stelle des Gesetzes; Baustein für die Fristen der Jahre 1981 bis 1987. -/
def spaeter400 (d : Datum) : Datum := ⟨d.jahr + 400, d.monat, d.tag⟩

/-- Die Tageszahl eines Datums vor 2000 für `Grundlagen.Fristende`: Das Modul zählt jeden Tag 400 Jahre später (der Kalender wiederholt sich); der Wochentag stimmt.
    * Keine Stelle des Gesetzes; Baustein. -/
def tag1980 (d : Datum) : Tag := (spaeter400 d).toTag

/-- Ist der Tag frei nach Art 5 EuFrÜb (obere Grenze des Rahmens)? Ein Feiertag nach § 7 Abs 2 ARG (`ARG.Feiertage.istFeiertag`; für Jahre vor 2000 zählen beide Seiten des Vergleichs den Tag im Jahr, das Ergebnis stimmt) oder der Karfreitag (zwei Tage vor dem Ostersonntag des Jahres, `ARG.Feiertage.osterTag`). Samstag und Sonntag erkennt `Regel.frei` am Wochentag.
    * Keine Stelle des Gesetzes; Baustein. -/
def freierTag1980 (d : Datum) : Bool :=
  ARG.Feiertage.istFeiertag d || d.toTag + 2 == ARG.Feiertage.osterTag d.jahr

/-- Der Kalender für die um 400 Jahre verschobenen Tage (`tag1980`): Ein Tag ist frei, wenn der Tag 400 Jahre früher es nach `freierTag1980` war. Der Karfreitag steht im Prädikat, `karfreitagNotifiziert` ist deshalb `nein` (sonst zählte der Karfreitag des verschobenen Jahres). Nur für `Regel.keine` und `Regel.art5` gedacht, die Regeln des Rahmens dieses Moduls.
    * Keine Stelle des Gesetzes; Baustein. -/
def kalender1980 : Fristkalender :=
  { feiertagPraedikat := fun t =>
      let d := Datum.ofTag t
      freierTag1980 ⟨d.jahr - 400, d.monat, d.tag⟩,
    karfreitagNotifiziert := .nein }

/-- Das Ende eines Termins oder einer Frist mit dem rechnerischen letzten Tag `d`, offener Rahmen: Ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht; zwischen keiner Verschiebung und Art 5 EuFrÜb (`Kapitalherabsetzung54.rahmenOffen54`).
    * Keine Stelle des Gesetzes; Baustein für die Termine und Nachfristen des Art III. -/
def endeA3 (d : Datum) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 kalender1980 (tag1980 d)

/-- Ist eine Handlung am Tag `t` bis zum Termin `letzterTag` (‚bis zum …‘, ‚spätestens am …‘) erfolgt? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen` (`endeA3`).
    * Keine Stelle des Gesetzes; Baustein. -/
def rechtzeitigA3 (letzterTag : Datum) (t : KalenderTag) : Wertung :=
  (endeA3 letzterTag).rechtzeitig (tag1980 t.val)

/-- **Nachfrist von sechs Monaten (Art III § 3 Satz 2, § 6, § 7):** Ende sechs Monate nach dem Tag der Rechtskraft (`Datum.plusMonate`: der Tag mit derselben Zahl, am Monatsende der letzte Tag), offener Rahmen (`endeA3`).
    * @key 10001720/art3p6/t1
    * @key 10001720/art3p7/t1 -/
def nachfristEndeA3 (rechtskraft : KalenderTag) : Ende :=
  endeA3 (Datum.plusMonate rechtskraft.val 6)

/-- Ein Ergebnis `a` unter einem Ausschluss: Steht der Ausschluss fest (`ja`), `ausgeschlossen`; fehlt er, `a`; offen: `offen`, außer `a` ist schon ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Baustein für Art III § 3 Satz 3 und Art IV § 1 Abs 5. -/
def unterVorbehaltA3 (ausschluss : Wertung) (a : Ausgang) : Ausgang :=
  match ausschluss with
  | .ja => .ausgeschlossen
  | .nein => a
  | .offen => if a = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Stammkapital (Art III §§ 2, 4, 6) -/

/-- Welche Pflicht nach Art III § 2 oder § 4 eine Gesellschaft trifft. -/
inductive PflichtA3 where
  /-- Weder § 2 noch § 4 erfasst die Gesellschaft. -/
  | nichtErfasst
  /-- § 2: Der Fehlbetrag auf 250 000 S ist bar einzuzahlen. -/
  | fehlbetrag (betrag : Schilling1980)
  /-- § 4: Eine Kapitalerhöhung auf mindestens 500 000 S ist durchzuführen. -/
  | erhoehung
  deriving DecidableEq, Repr

/-- **Art III § 2 und § 4 Satz 1:** Welche Pflicht trifft eine Gesellschaft mit dem Stammkapital `stammkapital`, das mit `aufgebracht` aufgebracht ist (beide am 1. Jänner 1981)?
    * Nicht am 1. Jänner 1981 bestehend: weder § 2 noch § 4.
    * Stammkapital unter 500 000 S: Kapitalerhöhung auf mindestens diesen Betrag (§ 4).
    * Mindestens 500 000 S, aber nicht mit mindestens 250 000 S aufgebracht: der Fehlbetrag auf 250 000 S, bar einzuzahlen (§ 2).
    * Sonst erfasst keine der beiden die Gesellschaft.
    * Stammkapital 0 oder mehr aufgebracht als das Stammkapital: unmöglich, `none`.
    * Die Frist bis 31. Dezember 1986 und die Anmeldung rechnet `nachfristA3p6`.
    * @key 10001720/art3p2/t1
    * @key 10001720/art3p4/t1/satz1 -/
def pflichtA3 (bestandAm1981 : Bool) (stammkapital aufgebracht : Schilling1980) : Option PflichtA3 :=
  if stammkapital.groschen = 0 ∨ stammkapital.groschen < aufgebracht.groschen then none
  else if !bestandAm1981 then some .nichtErfasst
  else if stammkapital.groschen < stammkapitalGrenzeA3.groschen then some .erhoehung
  else if aufgebracht.groschen < aufbringungGrenzeA3p2.groschen then
    some (.fehlbetrag ⟨aufbringungGrenzeA3p2.groschen - aufgebracht.groschen⟩)
  else some .nichtErfasst

/-- **Art III § 10 und Art IV § 1 Abs 1:** Ist die Gesellschaft ‚gemäß §§ 2 bis 4 zur Einzahlung des Fehlbetrages auf 250 000 S oder zur Kapitalerhöhung verpflichtet‘? Tatfrage aus `pflichtA3`.
    * @key 10001720/art3p10/t1 -/
def verpflichtetA3 : PflichtA3 → Bool
  | .nichtErfasst => false
  | _ => true

/-- **Art III § 4 Satz 1:** Erfüllt eine Kapitalerhöhung auf `neu` die Pflicht des § 4? ‚auf mindestens diesen Betrag‘: ab 500 000 S `besteht`, darunter `ausgeschlossen`. Trifft § 4 die Gesellschaft nicht, ‚nicht geregelt‘.
    * @key 10001720/art3p4/t1/satz1 -/
def erhoehungA3p4 (p : PflichtA3) (neu : Schilling1980) : Ausgang :=
  if p = .erhoehung then (if stammkapitalGrenzeA3.groschen ≤ neu.groschen then .besteht else .ausgeschlossen)
  else .nichtGeregelt

/-- **Art III § 4 Satz 2:** Was von den Mindestbareinlagen noch bar einzuzahlen ist: ‚voll einzuzahlen; frühere Bareinzahlungen sind jedoch anzurechnen‘. Die Mindestbareinlagen sind Eingabe (ihre Höhe bestimmt § 4 nicht). Frühere Einzahlungen über den Mindestbareinlagen lassen nichts offen. Mindestbareinlagen von 0 S: kein Betrag, `none`.
    * @key 10001720/art3p4/t1/satz2 -/
def restA3p4 (mindestbareinlagen frueher : Schilling1980) : Option Schilling1980 :=
  if mindestbareinlagen.groschen = 0 then none
  else some ⟨mindestbareinlagen.groschen - frueher.groschen⟩

/-- **Art III § 6:** Hat das Gericht der Gesellschaft eine Nachfrist von sechs Monaten zu setzen? Trifft sie eine Pflicht nach § 2 oder § 4 und ist die Anmeldung nicht spätestens am 31. Dezember 1986 bei Gericht eingelangt (`eingang`, `none`: nicht eingelangt): `besteht`; im Rahmen `offen`; rechtzeitig ‚nicht geregelt‘. Ohne Pflicht nach § 2 oder § 4 ‚nicht geregelt‘. Das Ende der Nachfrist rechnet `nachfristEndeA3`.
    * @key 10001720/art3p2/t1
    * @key 10001720/art3p6/t1 -/
def nachfristA3p6 (p : PflichtA3) (eingang : Option KalenderTag) : Ausgang :=
  if !verpflichtetA3 p then .nichtGeregelt
  else match eingang with
    | none => .besteht
    | some e => folgeWenn (Wertung.nicht (rechtzeitigA3 frist1986A3 e))

/-! ## Gesellschaftsvertrag (Art III § 3) -/

/-- **Art III § 3 Satz 1:** Ist die Anpassung des Gesellschaftsvertrags zu beschließen und bis zum 31. Dezember 1982 anzumelden? Für eine am 1. Jänner 1981 bestehende Gesellschaft, ‚soweit‘ der Vertrag den Bestimmungen nicht entspricht (`entspricht`, Wertung): `besteht`; entspricht er, ‚nicht geregelt‘. Andere Gesellschaften erfasst der Satz nicht.
    * @key 10001720/art3p3/t1/satz1 -/
def anpassungA3p3 (bestandAm1981 : Bool) (entspricht : Wertung) : Ausgang :=
  if bestandAm1981 then folgeWenn (Wertung.nicht entspricht) else .nichtGeregelt

/-- **Art III § 3 Satz 1 und 2:** Ist der Gesellschaft eine Nachfrist von sechs Monaten mit der Androhung der Auflösung zu setzen? Wenn die Anpassung nach Satz 1 geschuldet ist (`anpassungA3p3`) und ein entsprechender Vertrag nicht bis zum 31. Dezember 1982 angemeldet wurde (`anmeldung`, `none`: nicht angemeldet; Rahmen `rechtzeitigA3`): `besteht`. Die Verknüpfung rechnet `Nachschuesse72.anwenden73` (Voraussetzung, Folge).
    * @key 10001720/art3p3/t1/satz1
    * @key 10001720/art3p3/t1/satz2 -/
def nachfristA3p3 (bestandAm1981 : Bool) (entspricht : Wertung) (anmeldung : Option KalenderTag) : Ausgang :=
  let rechtzeitig : Wertung := match anmeldung with
    | none => .nein
    | some a => rechtzeitigA3 frist1982A3p3 a
  Nachschuesse72.anwenden73 (anpassungA3p3 bestandAm1981 entspricht) (folgeWenn (Wertung.nicht rechtzeitig))

/-- **Art III § 3 Satz 3:** ‚Die Auflösung darf nur wegen solcher Mängel erfolgen, die im Beschluß, mit dem die Nachfrist gesetzt wurde, bezeichnet worden sind.‘ Notwendige Bedingung (‚nur‘): Ist der Mangel nicht bezeichnet (`bezeichnet` = `nein`), ist die Auflösung `ausgeschlossen`; sonst das Ergebnis `a` der Auflösung nach § 8 (`unterVorbehaltA3`).
    * @key 10001720/art3p3/t1/satz3 -/
def aufloesungNurMaengelA3p3 (bezeichnet : Wertung) (a : Ausgang) : Ausgang :=
  unterVorbehaltA3 (Wertung.nicht bezeichnet) a

/-- **Art III § 3 Satz 4:** Kann bei der Anpassung eine Bestimmung des Vertrags, die die Bestellung eines Aufsichtsrats anordnet, aufgehoben oder durch eine Bestimmung ersetzt werden, nach der ein Aufsichtsrat bestellt werden kann, aber nicht muss? Bei der Anpassung und für eine solche Bestimmung `besteht` die Befugnis (‚kann‘); sonst ‚nicht geregelt‘.
    * @key 10001720/art3p3/t1/satz4 -/
def aufsichtsratsklauselA3p3 (beiAnpassung bestimmungOrdnetBestellungAn : Bool) : Ausgang :=
  if beiAnpassung && bestimmungOrdnetBestellungAn then .besteht else .nichtGeregelt

/-! ## Kapitalerhöhung aus Gesellschaftsmitteln (Art III § 5) -/

/-- Worauf sich ‚Die Bareinlage‘ in Art III § 5 Satz 1 bezieht (Lesart, keine Voreinstellung). -/
inductive LesartA3p5 where
  /-- Auf die Mindestbareinlagen des § 4 Satz 2 (der Satz davor). -/
  | nurParagraph4
  /-- Auch auf den bar einzuzahlenden Fehlbetrag des § 2. -/
  | auchParagraph2
  deriving DecidableEq, Repr

/-- **Art III § 5 Satz 1, erster Halbsatz (eine Lesart):** Kann die Bareinlage durch eine Kapitalerhöhung aus Gesellschaftsmitteln ersetzt werden? Bei der Pflicht nach § 4 `besteht` die Befugnis; beim Fehlbetrag nach § 2 nur nach `LesartA3p5.auchParagraph2`; sonst ‚nicht geregelt‘.
    * @key 10001720/art3p5/t1/satz1 -/
def ersatzNachA3p5 (l : LesartA3p5) (p : PflichtA3) : Ausgang :=
  match p, l with
  | .erhoehung, _ => .besteht
  | .fehlbetrag _, .auchParagraph2 => .besteht
  | _, _ => .nichtGeregelt

/-- **Art III § 5 Satz 1, erster Halbsatz (beide Lesarten):** gleich, dann dieses Ergebnis; sonst `offen`.
    * @key 10001720/art3p5/t1/satz1 -/
def ersatzA3p5 (p : PflichtA3) : Ausgang :=
  let a := ersatzNachA3p5 .nurParagraph4 p
  let b := ersatzNachA3p5 .auchParagraph2 p
  if a = b then a else .offen

/-- Die Absätze des § 2 KapBG, auf die verwiesen sein könnte. -/
inductive ZielKapBGA3p5 where
  /-- § 2 Abs 5: Bericht, Prüfung durch den Abschlussprüfer, Vorlage. -/
  | abs5
  /-- § 2 Abs 6: Gleichstellung der aufsichtsbehördlichen Prüfung. -/
  | abs6
  /-- Ein anderer Absatz. -/
  | anderer
  deriving DecidableEq, Repr

/-- **Art III § 5 Satz 1, zweiter Halbsatz (Umfang des Verweises):** § 2 Abs 5 und 6 KapBG ist ‚auf Gesellschaften, die nach Gesetz oder Gesellschaftsvertrag einen Aufsichtsrat haben müssen, sinngemäß anzuwenden‘ (`aufsichtsratPflicht`, Wertung): dann `besteht` der Verweis auf Abs 5 und 6; andere Absätze nennt er nicht.
    * @key 10001720/art3p5/t1/satz1 -/
def verweisKapBGA3p5 (aufsichtsratPflicht : Wertung) : ZielKapBGA3p5 → Ausgang
  | .abs5 | .abs6 => folgeWenn aufsichtsratPflicht
  | .anderer => .nichtGeregelt

/-- **Art III § 5 Satz 1 mit § 2 Abs 5 KapBG (sinngemäß):** Haben die Geschäftsführer (an Stelle des Vorstands) einen Bericht mit den Vorschlägen und den maßgebenden Umständen aufzustellen, ist er vom Abschlussprüfer gesondert zu prüfen und der Prüfungsbericht vorzulegen? Wenn die Bareinlage durch eine Kapitalerhöhung aus Gesellschaftsmitteln ersetzt wird (`ersetzt`, Befugnis nach `ersatzA3p5`) und der Verweis greift (`verweisKapBGA3p5`): `besteht`.
    * @key 10001720/art3p5/t1/satz1 -/
def berichtA3p5 (p : PflichtA3) (ersetzt : Bool) (aufsichtsratPflicht : Wertung) : Ausgang :=
  if ersetzt then
    Nachschuesse72.anwenden73 (ersatzA3p5 p)
      (Nachschuesse72.anwenden73 (verweisKapBGA3p5 aufsichtsratPflicht .abs5) .besteht)
  else .nichtGeregelt

/-- **Art III § 5 Satz 1 mit § 2 Abs 6 KapBG (sinngemäß):** Steht eine aufsichtsbehördliche Prüfung (`aufsichtsbehoerdlich`) der Abschlussprüfung und der Prüfung nach Abs 5 gleich? Unter denselben Voraussetzungen wie `berichtA3p5` `besteht` die Gleichstellung; ohne aufsichtsbehördliche Prüfung ‚nicht geregelt‘.
    * @key 10001720/art3p5/t1/satz1 -/
def gleichstellungA3p5 (p : PflichtA3) (ersetzt : Bool) (aufsichtsratPflicht : Wertung) (aufsichtsbehoerdlich : Bool) : Ausgang :=
  if ersetzt then
    Nachschuesse72.anwenden73 (ersatzA3p5 p)
      (Nachschuesse72.anwenden73 (verweisKapBGA3p5 aufsichtsratPflicht .abs6)
        (if aufsichtsbehoerdlich then .besteht else .nichtGeregelt))
  else .nichtGeregelt

/-! ## Nachfristen und Auflösung (Art III §§ 7, 8) -/

/-- Die Bestimmung, nach der ein Beschluss gefasst wird (Art III § 7). -/
inductive ParagraphA3 where
  /-- § 3: Anpassung des Gesellschaftsvertrags, bis zum 31. Dezember 1982. -/
  | p3
  /-- § 4: Kapitalerhöhung, bis zum 31. Dezember 1986. -/
  | p4
  deriving DecidableEq, Repr

/-- Der Termin der Bestimmung (§ 3 Satz 1, § 4 Satz 1). -/
def terminA3 : ParagraphA3 → Datum
  | .p3 => frist1982A3p3
  | .p4 => frist1986A3

/-- **Art III § 7:** Läuft eine Nachfrist von sechs Monaten, weil der Beschluss nach § 3 oder § 4 für nichtig erklärt oder die Eintragung abgelehnt wurde? Wurde der Beschluss rechtzeitig gefasst bzw. die Eintragung rechtzeitig beantragt (Tag `handlung`; rechtzeitig heißt bis zum Termin der Bestimmung, Annahme): `besteht`; im Rahmen `offen`; sonst ‚nicht geregelt‘. Das Ende rechnet `nachfristEndeA3` ab der Rechtskraft der Feststellung der Nichtigkeit oder der Ablehnung (‚nach‘ und ‚ab‘ zählen gleich, Annahme).
    * @key 10001720/art3p7/t1 -/
def nachfristA3p7 (p : ParagraphA3) (handlung : KalenderTag) : Ausgang :=
  folgeWenn (rechtzeitigA3 (terminA3 p) handlung)

/-- Was innerhalb der Nachfrist anzumelden ist (Art III § 8 Satz 1). -/
inductive GegenstandA3p8 where
  /-- Der angepasste Gesellschaftsvertrag (Fall 1 und 2). -/
  | vertrag
  /-- Die Beschlüsse nach den vorstehenden Bestimmungen (Fall 3). -/
  | beschluesse
  deriving DecidableEq, Repr

/-- **Art III § 8 Satz 1:** Ist die Gesellschaft am Tag `tag` vom Gericht von Amts wegen aufzulösen? Die Nachfrist beginnt mit der Rechtskraft (`rechtskraft`) und endet nach `nachfristEndeA3`; `anmeldung` ist der Tag der Anmeldung (`none`: keine).
    * Fall 1: Ein innerhalb der Nachfrist eingereichter Gesellschaftsvertrag entspricht den Bestimmungen nicht (`entspricht`, Wertung): `besteht`.
    * Fall 2 und 3: Der Vertrag oder die Beschlüsse sind nicht innerhalb der Nachfrist angemeldet: nach ihrem Ablauf `besteht`, eine spätere Anmeldung ändert das nicht (OGH RS0087590); bis zum frühesten Ende ‚nicht geregelt‘, im Rahmen `offen`. ‚rechtzeitig‘ in Fall 3 liest das Modell als innerhalb der Nachfrist (Annahme).
    * Eine Anmeldung vor der Rechtskraft zählt als innerhalb der Nachfrist; eine Anmeldung nach dem Tag `tag` zählt an diesem Tag noch nicht.
    * Vor der Rechtskraft läuft keine Nachfrist: ‚nicht geregelt‘.
    * Die Beschränkung auf bezeichnete Mängel rechnet `aufloesungVertragA3`.
    * @key 10001720/art3p8/t1/satz1 -/
def aufloesungA3p8 (g : GegenstandA3p8) (rechtskraft : KalenderTag) (anmeldung : Option KalenderTag) (entspricht : Wertung)
    (tag : KalenderTag) : Ausgang :=
  if Datum.lt tag.val rechtskraft.val then .nichtGeregelt
  else
    let e := nachfristEndeA3 rechtskraft
    let abgelaufen := Wertung.nicht (e.rechtzeitig (tag1980 tag.val))
    match anmeldung with
    | none => folgeWenn abgelaufen
    | some a =>
      if Datum.lt tag.val a.val then folgeWenn abgelaufen
      else
        let innerhalb := e.rechtzeitig (tag1980 a.val)
        match g with
        | .vertrag => folgeWenn (Wertung.oder (Wertung.nicht innerhalb) (Wertung.und innerhalb (Wertung.nicht entspricht)))
        | .beschluesse => folgeWenn (Wertung.nicht innerhalb)

/-- **Art III § 3 Satz 3 mit § 8 Satz 1:** Die Auflösung wegen des Gesellschaftsvertrags, beschränkt auf die Mängel, die der Beschluss über die Nachfrist bezeichnet hat (`aufloesungNurMaengelA3p3`).
    * @key 10001720/art3p3/t1/satz3
    * @key 10001720/art3p8/t1/satz1 -/
def aufloesungVertragA3 (rechtskraft : KalenderTag) (anmeldung : Option KalenderTag) (entspricht bezeichnet : Wertung)
    (tag : KalenderTag) : Ausgang :=
  aufloesungNurMaengelA3p3 bezeichnet (aufloesungA3p8 .vertrag rechtskraft anmeldung entspricht tag)

/-- **Art III § 8 Satz 2:** Ist die Auflösung am Tag `tag` wirksam? ‚mit dem Tag ihrer Eintragung‘: ab diesem Tag `besteht`, davor und ohne Eintragung (`none`) `ausgeschlossen` (‚tritt mit … in Wirksamkeit‘, Kodierung wie im Kopf).
    * @key 10001720/art3p8/t1/satz2 -/
def wirksamA3p8 (eintragung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match eintragung with
  | none => .ausgeschlossen
  | some e => if Datum.lt tag.val e.val then .ausgeschlossen else .besteht

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive SichtA3p8 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **OGH RS0060246 zu Art III § 8:** Ist nach rechtskräftiger Auflösung durch Gerichtsbeschluss ein Fortsetzungsbeschluss in Verbindung mit der Nachholung der Kapitalerhöhung zulässig? Der Wortlaut sagt dazu nichts (‚nicht geregelt‘); nach der Rechtsprechung `ausgeschlossen`. Ohne rechtskräftige Auflösung oder ohne Nachholung der Kapitalerhöhung sagt auch der Rechtssatz nichts. Siehe Spannungen.
    * @key 10001720/art3p8/t1/satz1 -/
def fortsetzungA3p8 (s : SichtA3p8) (rechtskraeftigAufgeloest mitNachholungDerKapitalerhoehung : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if rechtskraeftigAufgeloest && mitNachholungDerKapitalerhoehung then .ausgeschlossen else .nichtGeregelt

/-! ## Mehrheit (Art III § 9) -/

/-- **Art III § 9:** ‚Für Gesellschafterbeschlüsse nach den vorstehenden Bestimmungen genügt die Mehrheit der abgegebenen Stimmen.‘ Mit der einfachen Mehrheit (`Generalversammlung34.angenommen39`, Enthaltungen als offene Lesart des § 39 Abs 1) `besteht` die Befugnis; ohne sie sagt § 9 nichts (‚genügt‘, ‚nicht geregelt‘); `offen`, wenn die Lesarten auseinandergehen. Keine Stimme abgegeben und keine Enthaltung: kein Beschluss, `none`.
    * @key 10001720/art3p9/t1 -/
def mehrheitA3p9 (ja nein enthaltungen : Nat) : Option Ausgang :=
  if ja + nein + enthaltungen = 0 then none
  else some (folgeWenn (Generalversammlung34.angenommen39 .einfach ja nein enthaltungen))

/-! ## Umwandlung (Art III § 10) -/

/-- **Art III § 10:** Kann die Gesellschaft ihre Umwandlung in sinngemäßer Anwendung des Umwandlungsgesetzes 1954 beschließen? Wenn sie nach §§ 2 bis 4 verpflichtet ist (`verpflichtetA3`) und kein Vollhandelsgewerbe oder kein Handelsgewerbe betreibt (zwei Wertungen, Kleene-‚oder‘): `besteht`. Sonst ‚nicht geregelt‘. Die Anmeldung ‚bis längstens 31. Dezember 1986‘ rechnet `rechtzeitigA3`; eine Folge der Versäumung nennt § 10 nicht (Ordnungsvorschrift), Art IV § 1 knüpft die Steuerfolge daran (`umwandlungImSinneA4p1`).
    * @key 10001720/art3p10/t1 -/
def umwandlungA3p10 (p : PflichtA3) (keinVollhandelsgewerbe keinHandelsgewerbe : Wertung) : Ausgang :=
  if verpflichtetA3 p then folgeWenn (Wertung.oder keinVollhandelsgewerbe keinHandelsgewerbe) else .nichtGeregelt

/-! ## Stammeinlagen bis 1 000 S (Art III § 12) -/

/-- **Art III § 12, erster Halbsatz:** Kann eine Stammeinlage, die am 1. Jänner 1981 `einlage` betrug, herabgesetzt werden? Bis 1 000 S `ausgeschlossen` (auf jedem Weg); darüber ‚nicht geregelt‘. Eine Stammeinlage von 0 S: `none`.
    * @key 10001720/art3p12/t1 -/
def herabsetzungA3p12 (einlage : Schilling1980) : Option Ausgang :=
  if einlage.groschen = 0 then none
  else some (if einlage.groschen ≤ einlageGrenzeA3p12.groschen then .ausgeschlossen else .nichtGeregelt)

/-- **Art III § 12, zweiter Halbsatz:** Ist die Erhöhung einer solchen Stammeinlage auf `neu` zulässig? ‚auf jeden Betrag‘: bis 1 000 S am 1. Jänner 1981 `besteht`; darüber ‚nicht geregelt‘. Keine Erhöhung (`neu` nicht größer) oder Einlage 0 S: `none`.
    * @key 10001720/art3p12/t1 -/
def erhoehungA3p12 (einlage neu : Schilling1980) : Option Ausgang :=
  if einlage.groschen = 0 ∨ neu.groschen ≤ einlage.groschen then none
  else some (if einlage.groschen ≤ einlageGrenzeA3p12.groschen then .besteht else .nichtGeregelt)

/-! ## Rechnungslegung (Art III § 13) -/

/-- Welche Bestimmungen über Rechnungslegung, Geschäftsbericht und Veröffentlichung gelten. -/
inductive FassungA3p13 where
  /-- Die Bestimmungen in der Fassung BGBl. Nr. 320/1980. -/
  | neu
  /-- Die bisherigen Bestimmungen. -/
  | bisherig
  deriving DecidableEq, Repr

/-- **Art III § 13 Satz 1 bis 3:** Welche Bestimmungen gelten für das Geschäftsjahr, das am Tag `beginn` beginnt? Nach dem 31. Dezember 1980 die neuen (‚erstmals‘); für frühere Geschäftsjahre die neuen, wenn die Gesellschaft von der Möglichkeit des Satzes 2 Gebrauch macht (`fruehereAnwendung`), sonst die bisherigen (Satz 3).
    * @key 10001720/art3p13/t1/satz1
    * @key 10001720/art3p13/t1/satz3 -/
def fassungA3p13 (beginn : KalenderTag) (fruehereAnwendung : Bool) : FassungA3p13 :=
  if Datum.lt stichtag1980A3p13 beginn.val || fruehereAnwendung then .neu else .bisherig

/-- **Art III § 13 Satz 2:** Ist die Anwendung auf das Geschäftsjahr, das am Tag `beginn` beginnt, als frühere zulässig? Beginnt es spätestens am 31. Dezember 1980, `besteht` die Befugnis; spätere Geschäftsjahre erfasst Satz 1 ohnehin (‚nicht geregelt‘).
    * @key 10001720/art3p13/t1/satz2 -/
def fruehereAnwendungA3p13 (beginn : KalenderTag) : Ausgang :=
  if Datum.lt stichtag1980A3p13 beginn.val then .nichtGeregelt else .besteht

/-- **Art III § 13 Satz 1 bis 4:** Ist § 23 Abs 1 Z 3 (in der Fassung BGBl. Nr. 320/1980) auf das Geschäftsjahr anzuwenden, das am Tag `beginn` beginnt?
    * Gesellschaft mit gesetzlich zu bestellendem Aufsichtsrat: nach Satz 1 bis 3 (`fassungA3p13`): neu `besteht`, bisherig `ausgeschlossen`.
    * Sonst ‚erstmals‘ für Geschäftsjahre, die nach dem 31. Dezember 1983 beginnen (Satz 4): dann `besteht`; früher `ausgeschlossen`. Ob die freiwillige frühere Anwendung des Satzes 2 auch für Satz 4 gilt, sagt der Text nicht: mit `fruehereAnwendung` `offen`.
    * @key 10001720/art3p13/t1/satz4 -/
def p23Z3A3p13 (aufsichtsratGesetzlich : Bool) (beginn : KalenderTag) (fruehereAnwendung : Bool) : Ausgang :=
  if aufsichtsratGesetzlich then
    match fassungA3p13 beginn fruehereAnwendung with
    | .neu => .besteht
    | .bisherig => .ausgeschlossen
  else if Datum.lt stichtag1983A3p13 beginn.val then .besteht
  else if fruehereAnwendung then .offen
  else .ausgeschlossen

/-! ## Steuerliche Begleitregeln (Art IV) -/

/-- Auf wen die Gesellschaft umgewandelt wird (Art III § 10, Art IV § 1 Abs 1 und 2). -/
inductive NachfolgerA4p1 where
  /-- Auf einen Gesellschafter (Nachfolgeunternehmer). -/
  | gesellschafter
  /-- Auf eine offene Handelsgesellschaft oder Kommanditgesellschaft (Art IV § 1 Abs 1). -/
  | offeneOderKommanditgesellschaft
  /-- Auf eine Erwerbsgesellschaft nach bürgerlichem Recht (Art III § 10). -/
  | erwerbsgesellschaftBR
  /-- Auf einen anderen Rechtsträger. -/
  | anderer
  deriving DecidableEq, Repr

/-- Eine Umwandlung nach Art IV § 1 (Tatsachen und Wertungen ohne Voreinstellung). -/
structure UmwandlungA4p1 where
  /-- Die Pflicht nach Art III § 2 oder § 4 (`pflichtA3`). -/
  pflicht : PflichtA3
  /-- Die Gesellschaft betreibt kein Vollhandelsgewerbe (Art III § 10). -/
  keinVollhandelsgewerbe : Wertung
  /-- Die Gesellschaft betreibt kein Handelsgewerbe (Art III § 10). -/
  keinHandelsgewerbe : Wertung
  /-- Auf wen umgewandelt wird. -/
  nachfolger : NachfolgerA4p1
  /-- Im Rahmen der Umwandlung wird ein Betrieb übertragen (Abs 2). -/
  betriebUebertragen : Wertung
  /-- Der Tag der Anmeldung des Umwandlungsbeschlusses zum Firmenbuch. -/
  anmeldung : KalenderTag

/-- Ob die Voraussetzungen eines Ausgangs zutreffen: `besteht` `ja`, `offen` `offen`, sonst `nein` (Tatfrage aus dem Ausgang).
    * Keine Stelle des Gesetzes; Baustein für Art IV § 1 Abs 2. -/
def zutreffendA4p1 : Ausgang → Wertung
  | .besteht => .ja
  | .offen => .offen
  | _ => .nein

/-- **Art IV § 1 Abs 1, 2 und 5 (Umwandlung im Sinne der Abs 1 und 2):** Fällt die Umwandlung unter Abs 1 (verpflichtete Gesellschaft, Umwandlung auf einen Gesellschafter oder eine OHG oder KG, Anmeldung bis 31. Dezember 1986) oder unter Abs 2 (Voraussetzungen des Art III § 10 nach `umwandlungA3p10`, Umwandlung auf einen Gesellschafter oder eine Erwerbsgesellschaft nach bürgerlichem Recht, Betrieb übertragen, Anmeldung wie Abs 1)? Dann `besteht`; nach Abs 5 (`ausnahme`) `ausgeschlossen` (`unterVorbehaltA3`).
    * @key 10001720/art4p1/abs1/satz1
    * @key 10001720/art4p1/abs2
    * @key 10001720/art4p1/abs5/satz1 -/
def umwandlungImSinneA4p1 (u : UmwandlungA4p1) (ausnahme : Wertung) : Ausgang :=
  let rechtzeitig := rechtzeitigA3 frist1986A3 u.anmeldung
  let abs1 := Wertung.und
    (Wertung.ofBool (verpflichtetA3 u.pflicht && (u.nachfolger == .gesellschafter || u.nachfolger == .offeneOderKommanditgesellschaft)))
    rechtzeitig
  let abs2 := Wertung.und
    (Wertung.und (zutreffendA4p1 (umwandlungA3p10 u.pflicht u.keinVollhandelsgewerbe u.keinHandelsgewerbe))
      (Wertung.ofBool (u.nachfolger == .gesellschafter || u.nachfolger == .erwerbsgesellschaftBR)))
    (Wertung.und u.betriebUebertragen rechtzeitig)
  unterVorbehaltA3 ausnahme (folgeWenn (Wertung.oder abs1 abs2))

/-- Bei wem die Besteuerung unterbleibt (Art IV § 1 Abs 1 Satz 1 oder 2). -/
inductive EbeneA4p1 where
  /-- Bei der umgewandelten Gesellschaft (Satz 1). -/
  | gesellschaft
  /-- Bei den Anteilseignern (Satz 2). -/
  | anteilseigner
  deriving DecidableEq, Repr

/-- Ob die Weiterführung der Buchwerte auch für Satz 2 gilt (Lesart, keine Voreinstellung). -/
inductive LesartA4p1 where
  /-- ‚eine solche Umwandlung‘ schließt die Bedingung der Buchwerte ein. -/
  | buchwerteAuchSatz2
  /-- Die Buchwerte sind nur Bedingung der Folge bei der Gesellschaft (Satz 1). -/
  | buchwerteNurSatz1
  deriving DecidableEq, Repr

/-- **Art IV § 1 Abs 1 (eine Lesart):** Unterbleibt die Besteuerung? Bei der Gesellschaft (Satz 1: §§ 18 und 19 Abs 1 KStG 1966), wenn die Umwandlung unter Abs 1 oder 2 fällt (`umwandlungImSinneA4p1`) und die Buchwerte weitergeführt werden; bei den Anteilseignern (Satz 2: keine Besteuerung vom Einkommen und Ertrag) für ‚eine solche Umwandlung‘, mit oder ohne die Bedingung der Buchwerte (Lesart). Fehlt eine Voraussetzung: ‚nicht geregelt‘; nach Abs 5 `ausgeschlossen`.
    * @key 10001720/art4p1/abs1/satz1
    * @key 10001720/art4p1/abs1/satz2 -/
def steuerNachA4p1 (l : LesartA4p1) (e : EbeneA4p1) (u : UmwandlungA4p1) (buchwerteWeitergefuehrt : Bool) (ausnahme : Wertung) : Ausgang :=
  let buch : Bool := match e, l with
    | .anteilseigner, .buchwerteNurSatz1 => true
    | _, _ => buchwerteWeitergefuehrt
  let imSinne := umwandlungImSinneA4p1 u ausnahme
  if imSinne = .ausgeschlossen then .ausgeschlossen
  else Nachschuesse72.anwenden73 imSinne (if buch then .besteht else .nichtGeregelt)

/-- **Art IV § 1 Abs 1 (beide Lesarten):** gleich, dann dieses Ergebnis; sonst `offen`.
    * @key 10001720/art4p1/abs1/satz1
    * @key 10001720/art4p1/abs1/satz2 -/
def steuerA4p1 (e : EbeneA4p1) (u : UmwandlungA4p1) (buchwerteWeitergefuehrt : Bool) (ausnahme : Wertung) : Ausgang :=
  let a := steuerNachA4p1 .buchwerteAuchSatz2 e u buchwerteWeitergefuehrt ausnahme
  let b := steuerNachA4p1 .buchwerteNurSatz1 e u buchwerteWeitergefuehrt ausnahme
  if a = b then a else .offen

/-- **Art IV § 1 Abs 5:** Sind die Abs 1 bis 4 nicht anzuwenden?
    * Z 1: In die Gesellschaft wurden Betriebe oder Teilbetriebe unter Inanspruchnahme des begünstigten Steuersatzes nach § 8 Abs 3 zweiter Satz StruktVG eingebracht, und die Beschlüsse wurden nach dem 31. Dezember 1979 angemeldet (`einbringung`: Tag der Anmeldung, `none`: keine solche Einbringung).
    * Z 2: Das Stammkapital wurde nach dem 31. Dezember 1979 durch Kapitalherabsetzung auf weniger als 500 000 S herabgesetzt (`herabsetzung`: Tag und Betrag danach); eine Herabsetzung zur Sanierung einer sanierungsbedürftigen Gesellschaft ohne Rückzahlung von Stammeinlagen (`sanierungOhneRueckzahlung`, Wertung) bleibt ‚unberührt‘, löst den Ausschluss also nicht aus.
    * Kleene-‚oder‘ der Ziffern. Herabsetzung auf 0 S: unmöglich, `none`.
    * @key 10001720/art4p1/abs5/satz1
    * @key 10001720/art4p1/abs5/z1
    * @key 10001720/art4p1/abs5/z2 -/
def ausnahmeA4p1 (einbringung : Option KalenderTag) (herabsetzung : Option (KalenderTag × Schilling1980))
    (sanierungOhneRueckzahlung : Wertung) : Option Wertung :=
  let z1 : Bool := match einbringung with
    | some t => Datum.lt stichtag1979A4 t.val
    | none => false
  match herabsetzung with
  | some (t, neu) =>
    if neu.groschen = 0 then none
    else
      let z2 : Wertung :=
        if Datum.lt stichtag1979A4 t.val && neu.groschen < stammkapitalGrenzeA3.groschen
        then Wertung.nicht sanierungOhneRueckzahlung else .nein
      some (Wertung.oder (Wertung.ofBool z1) z2)
  | none => some (Wertung.ofBool z1)

/-- Wie der Nachsatz des Art IV § 1 Abs 3 Satz 2 (‚sofern … nicht … oder … nicht …‘) zu lesen ist (Lesart, keine Voreinstellung). -/
inductive LesartVerlustA4p1 where
  /-- Die Verringerung entfällt, wenn eine der beiden Ausnahmen vorliegt (‚und nicht‘). -/
  | jedeAusnahmeGenuegt
  /-- Wörtlich ‚oder‘: Die Verringerung gilt, wenn eine der beiden Ausnahmen fehlt. -/
  | woertlichOder
  deriving DecidableEq, Repr

/-- **Art IV § 1 Abs 3 Satz 2 (eine Lesart):** Gilt die Verringerung des Ausmaßes der Beteiligung um die nach dem 31. Dezember 1979 durch Einzelrechtsnachfolge erworbenen Anteile? Ausnahmen: die Verluste sind erst in Wirtschaftsjahren nach dem Anteilserwerb entstanden (`verlusteErstNachErwerb`, Tatfrage) oder Abgabenvorschriften sehen ausdrücklich anderes vor (Wertung).
    * @key 10001720/art4p1/abs3/satz2 -/
def verringertNachA4p1 (l : LesartVerlustA4p1) (verlusteErstNachErwerb : Bool) (abgabenvorschriftAnders : Wertung) : Wertung :=
  match l with
  | .jedeAusnahmeGenuegt => Wertung.und (Wertung.ofBool !verlusteErstNachErwerb) (Wertung.nicht abgabenvorschriftAnders)
  | .woertlichOder => Wertung.oder (Wertung.ofBool !verlusteErstNachErwerb) (Wertung.nicht abgabenvorschriftAnders)

/-- **Art IV § 1 Abs 3 Satz 2:** Kann ein Rechtsnachfolger den Abzug von Verlusten oder Fehlbeträgen (dem übertragenen Betrieb zugerechnet, `verlust`) mit `betrag` in Anspruch nehmen? Höchstens mit dem Anteil, der dem Ausmaß seiner Beteiligung (`beteiligung` von `gesamt`) entspricht, verringert um die erworbenen Anteile (`erworbenNach1979`), wenn die Verringerung gilt (`verringertNachA4p1`, beide Lesarten). Kreuzmultiplikation, ohne Rundung. Bis zu diesem Betrag `besteht` die Befugnis, darüber ‚nicht geregelt‘, `offen`, wo die Lesarten oder die Wertung auseinandergehen.
    * Unmöglich (`none`): kein Gesamtausmaß, keine Beteiligung, Beteiligung über dem Gesamtausmaß, mehr erworben als beteiligt, kein Verlust, kein Betrag.
    * @key 10001720/art4p1/abs3/satz2 -/
def verlustabzugA4p1 (verlust : Schilling1980) (beteiligung erworbenNach1979 gesamt : Nat) (verlusteErstNachErwerb : Bool)
    (abgabenvorschriftAnders : Wertung) (betrag : Schilling1980) : Option Ausgang :=
  if gesamt = 0 ∨ beteiligung = 0 ∨ gesamt < beteiligung ∨ beteiligung < erworbenNach1979 ∨ verlust.groschen = 0 ∨ betrag.groschen = 0 then none
  else
    let mit : Bool := betrag.groschen * gesamt ≤ verlust.groschen * (beteiligung - erworbenNach1979)
    let ohne : Bool := betrag.groschen * gesamt ≤ verlust.groschen * beteiligung
    let nach : LesartVerlustA4p1 → Wertung := fun l =>
      match verringertNachA4p1 l verlusteErstNachErwerb abgabenvorschriftAnders with
      | .ja => Wertung.ofBool mit
      | .nein => Wertung.ofBool ohne
      | .offen => if mit = ohne then Wertung.ofBool mit else .offen
    let a := nach .jedeAusnahmeGenuegt
    let b := nach .woertlichOder
    some (folgeWenn (if a = b then a else .offen))

/-- **Art IV § 1 Abs 4 Satz 1 und 2:** Der insgesamt sich ergebende Betrag in Groschen: je Wirtschaftsgut der Unterschied zwischen gemeinem Wert und Buchwert (die stillen Rücklagen; ein negativer Unterschied zählt mit, Annahme), dazu die sonstigen Gewinnerhöhungen, abzüglich der Gewinnminderungen aus dem Wechsel der Gewinnermittlungsart oder der Besteuerungsgrundsätze.
    * @key 10001720/art4p1/abs4/satz1
    * @key 10001720/art4p1/abs4/satz2 -/
def insgesamtA4p1 (wirtschaftsgueter : List (Schilling1980 × Schilling1980)) (erhoehungen minderungen : Schilling1980) : Int :=
  (wirtschaftsgueter.map (fun p => (p.1.groschen : Int) - (p.2.groschen : Int))).foldl (· + ·) 0
    + (erhoehungen.groschen : Int) - (minderungen.groschen : Int)

/-- **Art IV § 1 Abs 4:** Ist ein Übergangsgewinn im Sinn des § 37 Abs 2 Z 3 EStG 1972 zu versteuern? Bei einer Umwandlung im Sinne der Abs 1 bis 3 (`umwandlung`, aus `umwandlungImSinneA4p1`), wenn Wirtschaftsgüter infolge eines Wechsels der Gewinnermittlungsart aus dem Betriebsvermögen ausscheiden oder ihr Wert beim Rechtsnachfolger außer Ansatz bleibt (zwei Wertungen, Kleene-‚oder‘), und wenn sich insgesamt ein Gewinn ergibt (`insgesamtA4p1` über null): `besteht`. Ohne Gewinn ‚nicht geregelt‘. Nach Abs 5 ausgeschlossene Umwandlung: `ausgeschlossen`.
    * @key 10001720/art4p1/abs4/satz1
    * @key 10001720/art4p1/abs4/satz3 -/
def uebergangsgewinnA4p1 (umwandlung : Ausgang) (ausscheiden ausserAnsatz : Wertung)
    (wirtschaftsgueter : List (Schilling1980 × Schilling1980)) (erhoehungen minderungen : Schilling1980) : Ausgang :=
  if umwandlung = .ausgeschlossen then .ausgeschlossen
  else if 0 < insgesamtA4p1 wirtschaftsgueter erhoehungen minderungen then
    Nachschuesse72.anwenden73 umwandlung (folgeWenn (Wertung.oder ausscheiden ausserAnsatz))
  else .nichtGeregelt

/-- **Art IV § 2 Abs 1:** Löst der Erwerb der neuen Anteilsrechte durch die Gesellschafter keine Besteuerung vom Einkommen und Ertrag aus? Wenn die Gesellschaft ‚in Anwendung des Artikels III § 5‘ (Befugnis nach `ersatzA3p5`) eine Erhöhung aus Gesellschaftsmitteln beschließt (`ausGesellschaftsmitteln`) und der Beschluss bis längstens 31. Dezember 1986 angemeldet wird (`rechtzeitigA3`): `besteht` (keine Besteuerung). Sonst ‚nicht geregelt‘.
    * @key 10001720/art4p2/abs1 -/
def steuerA4p2 (p : PflichtA3) (ausGesellschaftsmitteln : Bool) (anmeldung : KalenderTag) : Ausgang :=
  if ausGesellschaftsmitteln then
    Nachschuesse72.anwenden73 (ersatzA3p5 p) (folgeWenn (rechtzeitigA3 frist1986A3 anmeldung))
  else .nichtGeregelt

/-! ## Sätze -/

/-- Die Stichtage des Moduls sind gültige Kalendertage. -/
theorem stichtage1980_gueltig :
    frist1982A3p3.gueltig = true ∧ frist1986A3.gueltig = true ∧ stichtag1980A3p13.gueltig = true ∧
    stichtag1983A3p13.gueltig = true ∧ stichtag1979A4.gueltig = true := by decide

/-- **Kalender der Jahre vor 2000:** Der 31. Dezember 1986 war ein Mittwoch (`wtNr` 2), der 8. Dezember 1987 ein Dienstag, der 31. Dezember 1983 ein Samstag. Frei sind der Karfreitag (17. April 1987), der Ostermontag (20. April 1987) und der 8. Dezember 1987, nicht der 9. Dezember 1987 und nicht der Gründonnerstag (16. April 1987). -/
theorem kalender1980_beispiele :
    wtNr (tag1980 ⟨1986, 12, 31⟩) = 2 ∧ wtNr (tag1980 ⟨1987, 12, 8⟩) = 1 ∧ wtNr (tag1980 ⟨1983, 12, 31⟩) = 5 ∧
    freierTag1980 ⟨1987, 4, 17⟩ = true ∧ freierTag1980 ⟨1987, 4, 20⟩ = true ∧ freierTag1980 ⟨1987, 12, 8⟩ = true ∧
    freierTag1980 ⟨1987, 12, 9⟩ = false ∧ freierTag1980 ⟨1987, 4, 16⟩ = false ∧
    kalender1980.feiertagPraedikat (tag1980 ⟨1987, 4, 20⟩) = true ∧
    kalender1980.feiertagPraedikat (tag1980 ⟨1987, 4, 21⟩) = false := by
  decide +kernel

/-- **Die Termine fallen auf Werktage:** Der 31. Dezember 1982 (Freitag) und der 31. Dezember 1986 (Mittwoch) sind keine freien Tage; der Rahmen der Verschiebung ändert an ihnen nichts. -/
theorem termine1980_werktage :
    endeA3 frist1982A3p3 = .am (tag1980 frist1982A3p3) ∧ endeA3 frist1986A3 = .am (tag1980 frist1986A3) := by
  decide +kernel

/-- **Kein Karfreitag des verschobenen Jahres:** Der 3. April 2387 ist Karfreitag, der 3. April 1987 war ein gewöhnlicher Freitag. Ein Termin an diesem Tag wird nicht verschoben. -/
theorem kalender1980_karfreitag_verschoben :
    endeA3 ⟨1987, 4, 3⟩ = .am (tag1980 ⟨1987, 4, 3⟩) := by
  decide +kernel

/-- **Nachfrist mit Ende am Feiertag (Art III § 8):** Rechtskraft am 8. Juni 1987, rechnerisches Ende am 8. Dezember 1987 (Mariä Empfängnis): Rahmen bis 9. Dezember. Am 8. Dezember ‚nicht geregelt‘, am 9. `offen`, am 10. `besteht`. Am Tag der Rechtskraft ‚nicht geregelt‘, davor ebenso. Ende am Karfreitag 1987: Rahmen bis Dienstag nach Ostern. -/
theorem nachfrist1980_feiertag :
    nachfristEndeA3 (kt 1987 6 8) = .offen (tag1980 ⟨1987, 12, 8⟩) (tag1980 ⟨1987, 12, 9⟩) ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) none .ja (kt 1987 12 8) = .nichtGeregelt ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) none .ja (kt 1987 12 9) = .offen ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) none .ja (kt 1987 12 10) = .besteht ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) none .ja (kt 1987 6 8) = .nichtGeregelt ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) none .ja (kt 1987 6 7) = .nichtGeregelt ∧
    nachfristEndeA3 (kt 1986 10 17) = .offen (tag1980 ⟨1987, 4, 17⟩) (tag1980 ⟨1987, 4, 21⟩) := by
  decide +kernel

/-- **Art III § 8 Satz 1, Fälle (OGH RS0087590):** Nachfrist ab 8. Juni 1987. Ein innerhalb eingereichter Vertrag, der nicht entspricht: `besteht`; der entspricht: ‚nicht geregelt‘; offen: `offen`. Ein Vertrag, der erst am 10. Dezember 1987 angemeldet wird: `besteht`, auch wenn er entspricht (die spätere Anmeldung ändert nichts). Eine Anmeldung am 9. Dezember: `offen`. Am 1. Dezember zählt eine Anmeldung vom 2. Dezember noch nicht. Beschlüsse am 8. Dezember angemeldet: ‚nicht geregelt‘. Ein nicht entsprechender Vertrag, am 1. September angemeldet: schon an diesem Tag `besteht`. -/
theorem aufloesungA3p8_beispiele :
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 7 1)) .nein (kt 1987 7 2) = .besteht ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 7 1)) .ja (kt 1987 12 20) = .nichtGeregelt ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 7 1)) .offen (kt 1987 12 20) = .offen ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 12 10)) .ja (kt 1987 12 20) = .besteht ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 12 9)) .ja (kt 1987 12 20) = .offen ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 12 2)) .nein (kt 1987 12 1) = .nichtGeregelt ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 5 2)) .nein (kt 1987 6 8) = .besteht ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) (some (kt 1987 12 8)) .nein (kt 1987 12 20) = .nichtGeregelt ∧
    aufloesungA3p8 .beschluesse (kt 1987 6 8) (some (kt 1987 12 10)) .ja (kt 1987 12 20) = .besteht ∧
    aufloesungA3p8 .vertrag (kt 1987 6 8) (some (kt 1987 9 1)) .nein (kt 1987 9 1) = .besteht := by
  decide +kernel

/-- **Art III § 3 Satz 3:** Nur wegen bezeichneter Mängel: bezeichnet `besteht` die Auflösung, nicht bezeichnet `ausgeschlossen`, offen `offen`; ohne Auflösungsgrund ‚nicht geregelt‘, außer der Mangel ist nicht bezeichnet. -/
theorem aufloesungVertragA3_beispiele :
    aufloesungVertragA3 (kt 1987 6 8) (some (kt 1987 7 1)) .nein .ja (kt 1987 7 2) = .besteht ∧
    aufloesungVertragA3 (kt 1987 6 8) (some (kt 1987 7 1)) .nein .nein (kt 1987 7 2) = .ausgeschlossen ∧
    aufloesungVertragA3 (kt 1987 6 8) (some (kt 1987 7 1)) .nein .offen (kt 1987 7 2) = .offen ∧
    aufloesungVertragA3 (kt 1987 6 8) (some (kt 1987 7 1)) .ja .offen (kt 1987 7 2) = .nichtGeregelt ∧
    aufloesungVertragA3 (kt 1987 6 8) (some (kt 1987 7 1)) .ja .nein (kt 1987 7 2) = .ausgeschlossen := by
  decide +kernel

/-- **Art III § 2 und § 4 Satz 1, Grenzen:** 499 999,99 S Stammkapital: Kapitalerhöhung; 500 000 S, mit 249 999,99 S aufgebracht: Fehlbetrag 1 Groschen; mit 250 000 S: weder § 2 noch § 4. 500 000 S mit 100 000 S aufgebracht: Fehlbetrag 150 000 S. Nicht bestehende Gesellschaft: nicht erfasst. Unmöglich: Stammkapital 0, mehr aufgebracht als Stammkapital. -/
theorem pflichtA3_grenze :
    pflichtA3 true ⟨49999999⟩ ⟨49999999⟩ = some .erhoehung ∧
    pflichtA3 true ⟨50000000⟩ ⟨24999999⟩ = some (.fehlbetrag ⟨1⟩) ∧
    pflichtA3 true ⟨50000000⟩ ⟨25000000⟩ = some .nichtErfasst ∧
    pflichtA3 true ⟨50000000⟩ ⟨10000000⟩ = some (.fehlbetrag ⟨15000000⟩) ∧
    pflichtA3 false ⟨100⟩ ⟨0⟩ = some .nichtErfasst ∧
    pflichtA3 true ⟨0⟩ ⟨0⟩ = none ∧
    pflichtA3 true ⟨100⟩ ⟨101⟩ = none ∧
    pflichtA3 true ⟨100⟩ ⟨100⟩ = some .erhoehung := by
  decide

/-- **Art III § 6:** Anmeldung am 31. Dezember 1986 eingelangt: keine Nachfrist (‚nicht geregelt‘); am 2. Jänner 1987 oder gar nicht: `besteht`. Ohne Pflicht nach § 2 oder § 4: ‚nicht geregelt‘. -/
theorem nachfristA3p6_grenze :
    nachfristA3p6 .erhoehung (some (kt 1986 12 31)) = .nichtGeregelt ∧
    nachfristA3p6 .erhoehung (some (kt 1987 1 2)) = .besteht ∧
    nachfristA3p6 (.fehlbetrag ⟨1⟩) (some (kt 1987 1 1)) = .besteht ∧
    nachfristA3p6 (.fehlbetrag ⟨1⟩) none = .besteht ∧
    nachfristA3p6 .nichtErfasst none = .nichtGeregelt := by
  decide +kernel

/-- **Art III § 4 Satz 1 und 2:** Erhöhung auf 500 000 S erfüllt die Pflicht, auf 499 999,99 S nicht; ohne Pflicht ‚nicht geregelt‘. Mindestbareinlagen 250 000 S, früher 100 000 S bar eingezahlt: 150 000 S offen; früher mehr eingezahlt: nichts offen; keine Mindestbareinlagen: `none`. -/
theorem erhoehungA3p4_grenze :
    erhoehungA3p4 .erhoehung ⟨50000000⟩ = .besteht ∧
    erhoehungA3p4 .erhoehung ⟨49999999⟩ = .ausgeschlossen ∧
    erhoehungA3p4 .nichtErfasst ⟨50000000⟩ = .nichtGeregelt ∧
    restA3p4 ⟨25000000⟩ ⟨10000000⟩ = some ⟨15000000⟩ ∧
    restA3p4 ⟨25000000⟩ ⟨30000000⟩ = some ⟨0⟩ ∧
    restA3p4 ⟨0⟩ ⟨0⟩ = none := by
  decide

/-- **Art III § 3 Satz 1 und 2:** Anmeldung am 31. Dezember 1982 (Freitag): keine Nachfrist; am 1. Jänner 1983 oder gar nicht: `besteht`. Entspricht der Vertrag: ‚nicht geregelt‘; offen: `offen`, außer die Anmeldung war rechtzeitig. Nicht am 1. Jänner 1981 bestehend: ‚nicht geregelt‘. -/
theorem nachfristA3p3_grenze :
    nachfristA3p3 true .nein (some (kt 1982 12 31)) = .nichtGeregelt ∧
    nachfristA3p3 true .nein (some (kt 1983 1 1)) = .besteht ∧
    nachfristA3p3 true .nein none = .besteht ∧
    nachfristA3p3 true .ja none = .nichtGeregelt ∧
    nachfristA3p3 true .offen none = .offen ∧
    nachfristA3p3 true .offen (some (kt 1982 12 31)) = .nichtGeregelt ∧
    nachfristA3p3 false .nein none = .nichtGeregelt ∧
    anpassungA3p3 true .nein = .besteht := by
  decide +kernel

/-- **Art III § 3 Satz 4:** Befugnis nur bei der Anpassung und für eine Bestimmung, die die Bestellung anordnet. -/
theorem aufsichtsratsklauselA3p3_beispiele :
    aufsichtsratsklauselA3p3 true true = .besteht ∧ aufsichtsratsklauselA3p3 true false = .nichtGeregelt ∧
    aufsichtsratsklauselA3p3 false true = .nichtGeregelt := by decide

/-- **Art III § 5 Satz 1, Lesarten:** Bei der Kapitalerhöhung nach § 4 kann die Bareinlage ersetzt werden; beim Fehlbetrag nach § 2 gehen die Lesarten auseinander (`offen`); ohne Pflicht ‚nicht geregelt‘. -/
theorem ersatzA3p5_lesarten :
    ersatzA3p5 .erhoehung = .besteht ∧ ersatzA3p5 (.fehlbetrag ⟨1⟩) = .offen ∧ ersatzA3p5 .nichtErfasst = .nichtGeregelt ∧
    ersatzNachA3p5 .nurParagraph4 (.fehlbetrag ⟨1⟩) = .nichtGeregelt ∧
    ersatzNachA3p5 .auchParagraph2 (.fehlbetrag ⟨1⟩) = .besteht ∧
    ersatzNachA3p5 .auchParagraph2 .nichtErfasst = .nichtGeregelt := by decide

/-- **Art III § 5 Satz 1, Umfang des Verweises auf § 2 KapBG** (Umfangssatz): Abs 5 und 6 bei Gesellschaften mit Pflicht zum Aufsichtsrat, keine anderen Absätze. Bericht und Prüfung: mit Ersatz und Pflicht zum Aufsichtsrat `besteht`; ohne Ersatz oder ohne Pflicht ‚nicht geregelt‘; Pflicht offen oder Lesart offen: `offen`. Gleichstellung der aufsichtsbehördlichen Prüfung nur, wenn es eine gab. -/
theorem kapBG_A3p5_umfang :
    verweisKapBGA3p5 .ja .abs5 = .besteht ∧ verweisKapBGA3p5 .ja .abs6 = .besteht ∧
    verweisKapBGA3p5 .ja .anderer = .nichtGeregelt ∧ verweisKapBGA3p5 .nein .abs5 = .nichtGeregelt ∧
    berichtA3p5 .erhoehung true .ja = .besteht ∧ berichtA3p5 .erhoehung false .ja = .nichtGeregelt ∧
    berichtA3p5 .erhoehung true .nein = .nichtGeregelt ∧ berichtA3p5 .erhoehung true .offen = .offen ∧
    berichtA3p5 (.fehlbetrag ⟨1⟩) true .ja = .offen ∧ berichtA3p5 .nichtErfasst true .ja = .nichtGeregelt ∧
    gleichstellungA3p5 .erhoehung true .ja true = .besteht ∧ gleichstellungA3p5 .erhoehung true .ja false = .nichtGeregelt ∧
    gleichstellungA3p5 .erhoehung false .ja true = .nichtGeregelt ∧ gleichstellungA3p5 .erhoehung true .nein true = .nichtGeregelt := by
  decide

/-- **Art III § 7, Grenzen:** Beschluss nach § 3 am 31. Dezember 1982 gefasst: Nachfrist `besteht`; am 1. Jänner 1983: ‚nicht geregelt‘. Nach § 4 am 31. Dezember 1986 und am 1. Jänner 1987 ebenso. -/
theorem nachfristA3p7_grenze :
    nachfristA3p7 .p3 (kt 1982 12 31) = .besteht ∧ nachfristA3p7 .p3 (kt 1983 1 1) = .nichtGeregelt ∧
    nachfristA3p7 .p4 (kt 1986 12 31) = .besteht ∧ nachfristA3p7 .p4 (kt 1987 1 1) = .nichtGeregelt := by
  decide +kernel

/-- **Art III § 8 Satz 2:** Wirksam ab dem Tag der Eintragung, am Tag davor und ohne Eintragung nicht. -/
theorem wirksamA3p8_grenze :
    wirksamA3p8 (some (kt 1988 3 1)) (kt 1988 3 1) = .besteht ∧
    wirksamA3p8 (some (kt 1988 3 1)) (kt 1988 2 29) = .ausgeschlossen ∧
    wirksamA3p8 none (kt 1988 3 1) = .ausgeschlossen := by decide

/-- **Abweichung von `GmbHG.Aufloesung84` (Wirksamkeit):** Nach § 84 Abs 1 Z 6 ist die Gesellschaft mit dem rechtskräftigen Beschluss des Handelsgerichts aufgelöst (`Aufloesung84.hoheitlich84` gibt `besteht`); die Auflösung nach Art III § 8 wird erst mit ihrer Eintragung wirksam (ohne Eintragung `ausgeschlossen`). -/
theorem wirksamA3p8_und_84 :
    Aufloesung84.hoheitlich84 .rechtskraeftig = .besteht ∧ wirksamA3p8 none (kt 1988 3 1) = .ausgeschlossen := by decide

/-- **OGH RS0060246, zwei Sichten:** Fortsetzung mit Nachholung der Kapitalerhöhung nach rechtskräftiger Auflösung: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; ohne Nachholung oder ohne rechtskräftige Auflösung in beiden ‚nicht geregelt‘. -/
theorem fortsetzungA3p8_sichten :
    fortsetzungA3p8 .wortlaut true true = .nichtGeregelt ∧ fortsetzungA3p8 .rechtsprechung true true = .ausgeschlossen ∧
    fortsetzungA3p8 .rechtsprechung true false = .nichtGeregelt ∧ fortsetzungA3p8 .rechtsprechung false true = .nichtGeregelt := by
  decide

/-- **Art III § 9, Grenzen:** 101 zu 100: `besteht`; 100 zu 100: ‚nicht geregelt‘; 3 zu 2 bei 2 Enthaltungen hängt an der Lesart des § 39 Abs 1 (`offen`); 3 zu 1 bei 1 Enthaltung in beiden Lesarten angenommen; eine einzige Jastimme genügt; nur eine Enthaltung: ‚nicht geregelt‘; keine Stimme: `none`. -/
theorem mehrheitA3p9_grenze :
    mehrheitA3p9 101 100 0 = some .besteht ∧ mehrheitA3p9 100 100 0 = some .nichtGeregelt ∧
    mehrheitA3p9 3 2 2 = some .offen ∧ mehrheitA3p9 3 1 1 = some .besteht ∧ mehrheitA3p9 0 0 0 = none ∧
    mehrheitA3p9 0 0 1 = some .nichtGeregelt ∧ mehrheitA3p9 1 0 0 = some .besteht := by decide

/-- **Abweichung von `GmbHG.Vertragsaenderung49` (§ 50 Abs 1):** Eine Änderung des Gesellschaftsvertrags mit 6 zu 4 Stimmen ist nach § 50 Abs 1 `ausgeschlossen` (drei Viertel fehlen); für die Anpassung nach Art III genügt die einfache Mehrheit (`besteht`). -/
theorem mehrheitA3p9_und_50 :
    Vertragsaenderung49.mehrheit50 .sonstige none 6 4 0 = .ausgeschlossen ∧ mehrheitA3p9 6 4 0 = some .besteht := by decide

/-- **Art III § 10:** Verpflichtete Gesellschaft ohne Vollhandelsgewerbe: `besteht`; mit Handelsgewerbe: ‚nicht geregelt‘; offen: `offen`; nicht verpflichtet: ‚nicht geregelt‘. -/
theorem umwandlungA3p10_beispiele :
    umwandlungA3p10 .erhoehung .ja .nein = .besteht ∧ umwandlungA3p10 .erhoehung .nein .ja = .besteht ∧
    umwandlungA3p10 (.fehlbetrag ⟨1⟩) .nein .nein = .nichtGeregelt ∧
    umwandlungA3p10 .erhoehung .offen .nein = .offen ∧ umwandlungA3p10 .nichtErfasst .ja .ja = .nichtGeregelt := by decide

/-- **Art III § 12, Grenzen:** Eine Stammeinlage von 1 000 S kann nicht herabgesetzt werden, eine von 1 000,01 S fällt nicht unter § 12. Die Erhöhung einer Einlage von 1 000 S auf jeden höheren Betrag ist zulässig; eine Erhöhung einer größeren Einlage regelt § 12 nicht. Einlage 0 S oder keine Erhöhung: `none`. -/
theorem stammeinlageA3p12_grenze :
    herabsetzungA3p12 ⟨100000⟩ = some .ausgeschlossen ∧ herabsetzungA3p12 ⟨100001⟩ = some .nichtGeregelt ∧
    herabsetzungA3p12 ⟨0⟩ = none ∧
    erhoehungA3p12 ⟨100000⟩ ⟨100001⟩ = some .besteht ∧ erhoehungA3p12 ⟨100001⟩ ⟨200000⟩ = some .nichtGeregelt ∧
    erhoehungA3p12 ⟨100000⟩ ⟨100000⟩ = none ∧ erhoehungA3p12 ⟨0⟩ ⟨100⟩ = none := by decide

/-- **Abweichung von `GmbHG.Kapitalherabsetzung54` (§ 54 Abs 3 Satz 2):** Für die Herabsetzung des Nennbetrags einer Stammeinlage regelt § 54 Abs 3 Satz 2 keine Grenze (‚nicht geregelt‘); Art III § 12 schließt die Herabsetzung einer Einlage bis 1 000 S auf jedem Weg aus. -/
theorem herabsetzungA3p12_und_54 :
    Kapitalherabsetzung54.mindesteinlage54 .gmbh .herabsetzungDesNennbetrages [(10000, 5000)] = some .nichtGeregelt ∧
    herabsetzungA3p12 ⟨100000⟩ = some .ausgeschlossen := by decide

/-- **Art III § 13, Grenzen:** Geschäftsjahr ab 1. Jänner 1981: neue Bestimmungen; ab 31. Dezember 1980: bisherige, außer bei früherer Anwendung (zulässig). § 23 Abs 1 Z 3 ohne gesetzlichen Aufsichtsrat: ab dem Geschäftsjahr, das am 1. Jänner 1984 beginnt; am 31. Dezember 1983 beginnend `ausgeschlossen`, bei freiwilliger früherer Anwendung `offen`. Mit gesetzlichem Aufsichtsrat nach Satz 1 bis 3. -/
theorem rechnungslegungA3p13_grenze :
    fassungA3p13 (kt 1981 1 1) false = .neu ∧ fassungA3p13 (kt 1980 12 31) false = .bisherig ∧
    fassungA3p13 (kt 1980 12 31) true = .neu ∧
    fruehereAnwendungA3p13 (kt 1980 12 31) = .besteht ∧ fruehereAnwendungA3p13 (kt 1981 1 1) = .nichtGeregelt ∧
    p23Z3A3p13 false (kt 1984 1 1) false = .besteht ∧ p23Z3A3p13 false (kt 1983 12 31) false = .ausgeschlossen ∧
    p23Z3A3p13 false (kt 1982 7 1) true = .offen ∧
    p23Z3A3p13 true (kt 1981 1 1) false = .besteht ∧ p23Z3A3p13 true (kt 1980 12 31) false = .ausgeschlossen ∧
    p23Z3A3p13 true (kt 1980 12 31) true = .besteht := by decide

/-- Musterfall einer Umwandlung nach Art IV § 1 Abs 1: Gesellschaft mit Pflicht zur Kapitalerhöhung, Handelsgewerbe, Umwandlung auf einen Gesellschafter, Betrieb übertragen, Anmeldung am 31. Dezember 1986. -/
def musterUmwandlungA4p1 : UmwandlungA4p1 :=
  { pflicht := .erhoehung, keinVollhandelsgewerbe := .nein, keinHandelsgewerbe := .nein, nachfolger := .gesellschafter,
    betriebUebertragen := .ja, anmeldung := kt 1986 12 31 }

/-- **Art IV § 1 Abs 1, 2 und 5:** Der Musterfall fällt unter Abs 1; mit Anmeldung am 2. Jänner 1987 nicht mehr (‚nicht geregelt‘); mit Ausnahme nach Abs 5 `ausgeschlossen`. Eine Gesellschaft ohne Vollhandelsgewerbe, umgewandelt auf eine Erwerbsgesellschaft nach bürgerlichem Recht, fällt unter Abs 2, wenn ein Betrieb übertragen wird; ohne Betrieb nicht (OGH RS0087450). Ohne Pflicht nach Art III §§ 2 und 4: ‚nicht geregelt‘. Ist offen, ob die Gesellschaft ein Vollhandelsgewerbe betreibt: `offen`. Auf einen anderen Nachfolger auch ohne Vollhandelsgewerbe: ‚nicht geregelt‘. -/
theorem umwandlungImSinneA4p1_beispiele :
    umwandlungImSinneA4p1 musterUmwandlungA4p1 .nein = .besteht ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with anmeldung := kt 1987 1 2 } .nein = .nichtGeregelt ∧
    umwandlungImSinneA4p1 musterUmwandlungA4p1 .ja = .ausgeschlossen ∧
    umwandlungImSinneA4p1 musterUmwandlungA4p1 .offen = .offen ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .erwerbsgesellschaftBR, keinVollhandelsgewerbe := .ja } .nein = .besteht ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .erwerbsgesellschaftBR, keinVollhandelsgewerbe := .ja, betriebUebertragen := .nein } .nein = .nichtGeregelt ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .erwerbsgesellschaftBR } .nein = .nichtGeregelt ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .offeneOderKommanditgesellschaft } .nein = .besteht ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .anderer } .nein = .nichtGeregelt ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with pflicht := .nichtErfasst } .nein = .nichtGeregelt ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .erwerbsgesellschaftBR, keinVollhandelsgewerbe := .offen } .nein = .offen ∧
    umwandlungImSinneA4p1 { musterUmwandlungA4p1 with nachfolger := .anderer, keinVollhandelsgewerbe := .ja } .nein = .nichtGeregelt := by
  decide +kernel

/-- **Art IV § 1 Abs 1, Lesarten:** Bei der Gesellschaft unterbleibt die Besteuerung nur mit Weiterführung der Buchwerte. Bei den Anteilseignern ohne Weiterführung hängt es an der Lesart (`offen`); mit Weiterführung `besteht` in beiden. Ausnahme nach Abs 5: `ausgeschlossen`. -/
theorem steuerA4p1_lesarten :
    steuerA4p1 .gesellschaft musterUmwandlungA4p1 true .nein = .besteht ∧
    steuerA4p1 .gesellschaft musterUmwandlungA4p1 false .nein = .nichtGeregelt ∧
    steuerA4p1 .anteilseigner musterUmwandlungA4p1 true .nein = .besteht ∧
    steuerA4p1 .anteilseigner musterUmwandlungA4p1 false .nein = .offen ∧
    steuerNachA4p1 .buchwerteNurSatz1 .anteilseigner musterUmwandlungA4p1 false .nein = .besteht ∧
    steuerNachA4p1 .buchwerteAuchSatz2 .anteilseigner musterUmwandlungA4p1 false .nein = .nichtGeregelt ∧
    steuerA4p1 .gesellschaft musterUmwandlungA4p1 true .ja = .ausgeschlossen ∧
    steuerA4p1 .gesellschaft musterUmwandlungA4p1 true .offen = .offen := by
  decide +kernel

/-- **Art IV § 1 Abs 5, Grenzen:** Einbringung mit Anmeldung am 1. Jänner 1980: Ausschluss; am 31. Dezember 1979: nicht. Herabsetzung am 1. Jänner 1980 auf 499 999,99 S: Ausschluss, zur Sanierung ohne Rückzahlung nicht, offen `offen`; auf 500 000 S oder am 31. Dezember 1979: nicht. Herabsetzung auf 0 S: `none`. -/
theorem ausnahmeA4p1_grenze :
    ausnahmeA4p1 none none .offen = some .nein ∧
    ausnahmeA4p1 (some (kt 1980 1 1)) none .offen = some .ja ∧
    ausnahmeA4p1 (some (kt 1979 12 31)) none .offen = some .nein ∧
    ausnahmeA4p1 none (some (kt 1980 1 1, ⟨49999999⟩)) .nein = some .ja ∧
    ausnahmeA4p1 none (some (kt 1980 1 1, ⟨49999999⟩)) .ja = some .nein ∧
    ausnahmeA4p1 none (some (kt 1980 1 1, ⟨49999999⟩)) .offen = some .offen ∧
    ausnahmeA4p1 none (some (kt 1980 1 1, ⟨50000000⟩)) .nein = some .nein ∧
    ausnahmeA4p1 none (some (kt 1979 12 31, ⟨1⟩)) .nein = some .nein ∧
    ausnahmeA4p1 (some (kt 1980 1 1)) (some (kt 1979 12 31, ⟨1⟩)) .nein = some .ja ∧
    ausnahmeA4p1 none (some (kt 1980 1 1, ⟨0⟩)) .nein = none := by
  decide

/-- **Art IV § 1 Abs 3 Satz 2, Grenzen:** Verlust 100 000 S, Beteiligung 50 von 100, davon 10 nach 1979 erworben. Mit Verringerung bis 40 000 S; ohne sie bis 50 000 S. Sind die Verluste erst nach dem Erwerb entstanden, gehen die Lesarten zwischen 40 000 und 50 000 S auseinander (`offen`); sehen zudem Abgabenvorschriften anderes vor, gilt in beiden die volle Beteiligung. Alleingesellschafter (1 von 1): voller Verlust; alle Anteile nach 1979 erworben: nichts. Unmögliche Eingaben: `none`. -/
theorem verlustabzugA4p1_grenze :
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 false .nein ⟨4000000⟩ = some .besteht ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 false .nein ⟨4000001⟩ = some .nichtGeregelt ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 true .nein ⟨4000000⟩ = some .besteht ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 true .nein ⟨5000000⟩ = some .offen ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 true .ja ⟨5000000⟩ = some .besteht ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 true .ja ⟨5000001⟩ = some .nichtGeregelt ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 false .offen ⟨4000001⟩ = some .offen ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 true .offen ⟨5000000⟩ = some .offen ∧
    verringertNachA4p1 .jedeAusnahmeGenuegt true .nein = .nein ∧ verringertNachA4p1 .woertlichOder true .nein = .ja ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 0 false .nein ⟨1⟩ = none ∧
    verlustabzugA4p1 ⟨10000000⟩ 5 10 100 false .nein ⟨1⟩ = none ∧
    verlustabzugA4p1 ⟨10000000⟩ 101 10 100 false .nein ⟨1⟩ = none ∧
    verlustabzugA4p1 ⟨0⟩ 50 10 100 false .nein ⟨1⟩ = none ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 10 100 false .nein ⟨0⟩ = none ∧
    verlustabzugA4p1 ⟨10000000⟩ 0 0 100 false .nein ⟨1⟩ = none ∧
    verlustabzugA4p1 ⟨100⟩ 1 0 1 false .nein ⟨100⟩ = some .besteht ∧
    verlustabzugA4p1 ⟨10000000⟩ 50 50 100 false .nein ⟨1⟩ = some .nichtGeregelt := by
  decide

/-- **Art IV § 1 Abs 4, Grenzen:** Gemeiner Wert 3 S, Buchwert 1 S, Minderungen 2 S: insgesamt kein Gewinn (‚nicht geregelt‘); Minderungen 1,99 S: Gewinn von 1 Groschen, `besteht`. Eine nach Abs 5 ausgeschlossene Umwandlung: `ausgeschlossen`; keine Umwandlung im Sinne der Abs 1 bis 3: ‚nicht geregelt‘. -/
theorem uebergangsgewinnA4p1_grenze :
    insgesamtA4p1 [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨200⟩ = 0 ∧
    uebergangsgewinnA4p1 .besteht .ja .nein [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨200⟩ = .nichtGeregelt ∧
    uebergangsgewinnA4p1 .besteht .ja .nein [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨199⟩ = .besteht ∧
    uebergangsgewinnA4p1 .besteht .nein .offen [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨199⟩ = .offen ∧
    uebergangsgewinnA4p1 .besteht .nein .nein [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨199⟩ = .nichtGeregelt ∧
    uebergangsgewinnA4p1 .ausgeschlossen .ja .nein [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨199⟩ = .ausgeschlossen ∧
    uebergangsgewinnA4p1 .nichtGeregelt .ja .nein [(⟨300⟩, ⟨100⟩)] ⟨0⟩ ⟨199⟩ = .nichtGeregelt ∧
    insgesamtA4p1 [(⟨100⟩, ⟨300⟩), (⟨500⟩, ⟨100⟩)] ⟨50⟩ ⟨0⟩ = 250 := by
  decide

/-- **Art IV § 2 Abs 1:** Erhöhung aus Gesellschaftsmitteln in Anwendung des Art III § 5, angemeldet am 31. Dezember 1986: keine Besteuerung (`besteht`); am 1. Jänner 1987: ‚nicht geregelt‘. Beim Fehlbetrag nach § 2 hängt es an der Lesart zu § 5 (`offen`). Ohne Erhöhung aus Gesellschaftsmitteln ‚nicht geregelt‘. -/
theorem steuerA4p2_grenze :
    steuerA4p2 .erhoehung true (kt 1986 12 31) = .besteht ∧ steuerA4p2 .erhoehung true (kt 1987 1 1) = .nichtGeregelt ∧
    steuerA4p2 (.fehlbetrag ⟨1⟩) true (kt 1986 12 31) = .offen ∧ steuerA4p2 .erhoehung false (kt 1986 12 31) = .nichtGeregelt ∧
    steuerA4p2 .nichtErfasst true (kt 1986 12 31) = .nichtGeregelt := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Anmeldung9` und `GmbHG.Gesellschaftsvertrag4`:** Wie heute § 10 Abs 1 (5 000 Euro bar bei 10 000 Euro Mindeststammkapital, `Anmeldung9.mindestensInsgesamt10`, `Gesellschaftsvertrag4.mindestStammkapital6`) verlangt Art III § 2 die Aufbringung der Hälfte der Grenze von 500 000 S. -/
theorem aufbringungA3p2_haelfte_wie_10 :
    2 * aufbringungGrenzeA3p2.groschen = stammkapitalGrenzeA3.groschen ∧
    2 * Anmeldung9.mindestensInsgesamt10 = Gesellschaftsvertrag4.mindestStammkapital6 := by decide

/-- **Abweichung von `GmbHG.Schlussbestimmungen121`:** Für eine vor 2014 angemeldete Gesellschaft rechnet `Schlussbestimmungen121.mindestStammkapital127` am 31. Dezember 1986 die Fassung ‚vor dem GesRÄG 2013‘ mit 35 000 Euro (3 500 000 Cent); an diesem Tag lief nach Art III § 4 die Frist für die Erhöhung auf 500 000 S. Das ältere Modul erfasst Schillingfassungen nach seinem Kopf nicht. -/
theorem stammkapital1986_und_127 (l : Schlussbestimmungen121.LesartAltfall127) :
    Schlussbestimmungen121.mindestStammkapital127 (Schlussbestimmungen121.fassung6_127 l ⟨1981, 1, 1⟩ frist1986A3) = 3500000 ∧
    erhoehungA3p4 .erhoehung ⟨50000000⟩ = .besteht ∧ erhoehungA3p4 .erhoehung ⟨35000000⟩ = .ausgeschlossen := by
  cases l <;> decide

end AustrianLawLean.GmbHG.Uebergang1980
