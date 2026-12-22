import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.ZustellungOeffentlichKurator
import AustrianLawLean.ZPO.Akten218
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.EO.Zahlungsunfaehigkeit49a
import AustrianLawLean.EO.Bewilligungsverfahren54b

/-!
# Ediktsdatei, Mitteilungen bei einer Exekutionshandlung und Akteneinsicht (§§ 71, 71a, 72, 73 EO)

Das Modul erfasst die öffentliche Bekanntmachung durch Aufnahme in die Ediktsdatei und die zusätzliche Bekanntmachung von Versteigerungsedikten (§ 71), die Löschung der Daten in der Ediktsdatei (§ 71a: Termine und Fristen, Kuratoren, Zwangsverwaltung, offenkundige Zahlungsunfähigkeit, übrige Daten), die Form der Aufforderungen und Mitteilungen bei einer Exekutionshandlung (§ 72) und die Akteneinsicht (§ 73). Der Weg der Bekanntmachung wird mit `ZPO.ZustellungOeffentlichKurator.bekanntmachungsweg` (§ 115 ZPO) und die Zeitungseinschaltung mit `ZPO.ZustellungOeffentlichKurator.zeitungseinschaltungAnordnbar` (§ 117 Abs 2 ZPO) abgeglichen, die Löschung der Kuratorbestellung und der übrigen Daten mit `ZPO.ZustellungOeffentlichKurator.ediktZuLoeschen` und `ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen` (§ 119 ZPO, gleicher Wortlaut), die Abweisung des Insolvenzantrags mit `EO.Zahlungsunfaehigkeit49a.gruende49a` und die Akteneinsicht mit `ZPO.Akten218.einsichtParteien` und `ZPO.Akten218.einsichtDritte` (§ 219 ZPO). Fristenden rechnen über `Fristart78.ende78`, die Sichten über `Zustaendigkeit5b.Sicht5b`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 71 (`NOR40233589`), § 71a (`NOR40233590`), § 72 (`NOR40237084`), § 73 (`NOR40237085`).

Zitate:
* **§ 71 EO:**
  * § 71 Abs 1: „Die öffentliche Bekanntmachung erfolgt durch Aufnahme in die Ediktsdatei.“
  * § 71 Abs 2: „Bei Versteigerungsedikten kann das Gericht jedoch von Amts wegen oder auf Antrag verfügen, dass das Edikt auch in Zeitungen veröffentlicht oder sonst bekannt gemacht wird, wenn dadurch offenkundig mehr Kaufinteressenten angesprochen werden.“
* **§ 71a EO:**
  * § 71a Abs 1: „Tagsatzungen, Termine und für Anträge eingeräumte Fristen sind nach dem dort vorgesehenen Termin bzw. dem Fristende zu löschen.“
  * § 71a Abs 2: „Soweit nichts anderes bestimmt ist, sind die Bestellungen von Kuratoren zu löschen, sobald der Kurator rechtskräftig seines Amtes enthoben wurde oder die Kuratel sonst erloschen ist.“
  * § 71a Abs 2a: „Die Daten einer Zwangsverwaltung sind zu löschen, sobald dieses Verfahren und die beigetretenen Verfahren rechtskräftig eingestellt wurden.“
  * § 71a Abs 2b Satz 1: „Die Daten der Eintragung der offenkundigen Zahlungsunfähigkeit sind auf Antrag und im Fall der Z 1 auch von Amts wegen zu löschen, wenn“
  * § 71a Abs 2b Z 1: „seit der Aufnahme in die Ediktsdatei zwei Jahre vergangen sind, oder“
  * § 71a Abs 2b Z 2: „die verpflichtete Partei bescheinigt, dass sämtliche Exekutionsverfahren eingestellt oder unter vollständiger Befriedigung der Gläubiger beendet worden sind, oder“
  * § 71a Abs 2b Z 3: „ein Antrag eines Gläubigers auf Eröffnung eines Insolvenzverfahrens über das Vermögen der verpflichteten Partei nach Aufnahme in die Ediktsdatei mangels Zahlungsunfähigkeit abgewiesen worden ist.“
  * § 71a Abs 3: „Die übrigen Daten sind zu löschen, wenn seit der Aufnahme in die Ediktsdatei ein Monat vergangen ist.“
* **§ 72 EO:**
  * § 72 Abs 1: „Die bei einer Exekutionshandlung vorkommenden Aufforderungen und sonstigen Mitteilungen erfolgen, falls nicht im gegenwärtigen Gesetz etwas anderes bestimmt ist, mündlich.“
  * § 72 Abs 2 Satz 1: „Aufforderungen und Mitteilungen, welche wegen Abwesenheit der Person, an welche sie zu richten sind, nicht mündlich geschehen können, sind derselben schriftlich zuzustellen.“
  * § 72 Abs 2 Satz 2: „Die Befolgung dieser Vorschrift ist im Protokolle zu bemerken.“
* **§ 73 EO:**
  * § 73 Satz 1: „Die Parteien und alle sonstigen Beteiligten können Einsicht in die das Exekutionsverfahren betreffenden Akten begehren und auf ihre Kosten von einzelnen Aktenstücken Abschriften verlangen.“
  * § 73 Satz 2: „Solche Einsicht- und Abschriftnahme kann auch dritten Personen, insoweit sie ein rechtliches Interesse glaubhaft machen, gestattet werden.“
  * § 73 Satz 3: „Durch die Abschriftnahme dürfen jedoch die gerade dringend benötigten Aktenstücke dem Vollstreckungsorgan nicht entzogen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 71 (8 Treffer), § 71a (0 Treffer), § 72 (0 Treffer), § 73 (4 Treffer); alle Treffer gelesen. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 71, OGH **RS0002153** (`ECLI:AT:OGH0002:1991:RS0002153`, 1Ob1/91; 3Ob2186/96h; 8Ob20/03d; 2003-10-16): »Die Bekanntmachung des Versteigerungsediktes soll den Parteien, aber auch den sonst Beteiligten, Gewähr für die Erzielung eines angemessenen Meistbotes bieten. Auch der Pfandgläubiger ist in diesen Schutzzweck einbezogen.« Einordnung: Quelle: Zweck der Bekanntmachung des Versteigerungsedikts (Schutz der Parteien, Beteiligten und Pfandgläubiger); bestätigt die Ausrichtung des Abs 2 auf mehr Kaufinteressenten (`verfuegung71`), keine eigene Rechtsfolge.
* § 71, OGH **RS0105478** (`ECLI:AT:OGH0002:1996:RS0105478`, 3Ob2186/96h; 1996-10-09): »Die zu amtlichen Kundmachungen bestimmte Zeitung ist ausschließlich die Wiener Zeitung.« Einordnung: Rechtssatz zu früherer Fassung: Abs 1 sah damals die Einschaltung in die zu amtlichen Kundmachungen bestimmte Zeitung vor; heute erfolgt die Bekanntmachung durch Aufnahme in die Ediktsdatei (`bekanntmachung71`). Keine Spannung.
* § 71, OGH **RS0002151** (`ECLI:AT:OGH0002:1991:RS0002151`, 1Ob1/91; 1991-03-06): »Der im § 23 Abs 2 Z 2 AbgEO (arg. "namentlich") bloß als Beispiel dafür, daß die Einschaltung in das Verlautbarungsblatt unterbleiben darf, besonders hervorgehobene Grund kann nur so verstanden werden, daß die Vollstreckungsbehörde ganz allgemein dann - aber nur dann - von der Einschaltung des Versteigerungsediktes absehen dar, wenn die Exekutionsobjekte "geringeren Wertes" sind oder sonst ein Grund vorliegt, der dem eigens angeführten Grund an Gewicht gleichkommt. Bei der Versteigerung eines Superädifikates mit beträchtlichem Wert, das voraussichtlich schwer absetzbar ist, darf von der Einschaltung nicht abgesehen werden.« Einordnung: Betrifft § 23 Abs 2 Z 2 AbgEO, ein anderes Gesetz; nicht einschlägig, nicht modelliert.
* § 71, OGH **RS0002155** (`ECLI:AT:OGH0002:1985:RS0002155`, 3Ob123/84; 1985-01-09): »Wird nur verfügt "Edikt einschalten", ist dem nicht zwingend zu entnehmen, ob das Edikt gemäß § 71 Abs 1 EO in der zu amtlichen Kundmachungen im Lande bestimmten Zeitung oder gem § 71 Abs 2 Satz 1 EO auch noch in anderen inländischen oder in ausländischen Zeitungen veröffentlicht werden soll, so daß diese im § 131 Z 6 Geo allerdings vorgesehene schlagwortartige Verfügung unzureichend ist.« Einordnung: Rechtssatz zu früherer Fassung (§ 71 Abs 2 Satz 1 alt, Zeitungseinschaltung als Regel); der geltende Abs 2 hat keinen Satz 1 dieser Art. Dass das Gericht verfügen muss, ob das Edikt auch anders bekannt gemacht wird, nimmt `bekanntmachung71` als Eingabe (verfügt). Keine Spannung.
* § 71, OGH **RS0002157** (`ECLI:AT:OGH0002:1985:RS0002157`, 3Ob123/84; 1985-01-09): »Im Zusammenhang mit Fehlern bei der Kundmachung des Versteigerungsediktes muß ein sehr strenger Maßstab angelegt werden, wenn es darum geht, eine dem Anscheine nach ganz normale und ordnungsgemäß durchgeführte Versteigerung oder einen ganz gewöhnlichen Freihandverkauf nachträglich wegen irgendeines Verfahrensmangels wieder für wirkungslos zu erklären.« Einordnung: Maßstab für die nachträgliche Aufhebung einer Versteigerung wegen Kundmachungsfehlern; Rechtsfolgen von Fehlern regelt § 71 nicht, nicht modelliert.
* § 71, OGH **RS0002154** (`ECLI:AT:OGH0002:1985:RS0002154`, 3Ob123/84; 1985-01-09): »Nur wenn bezüglich der Bekanntmachung durch das Edikt überhaupt nichts verfügt worden ist, ist § 71 Abs 1 EO anzuwenden gewesen. Und wenn der Text eine Hausformulares ohne Streichung dahin lauten würde, daß das Edikt nicht einzuschalten sei, ist eine Verfügung iSd § 71 Abs 2 Z 2 EO getroffen worden.« Einordnung: Rechtssatz zu früherer Fassung: ein § 71 Abs 2 Z 2 gibt es nicht mehr. Keine Spannung.
* § 71, OGH **RS0002158** (`ECLI:AT:OGH0002:1970:RS0002158`, 3Ob105/70; 1970-09-16): »Das Versteigerungsedikt muß wenigstens einen Monat vor dem Versteigerungstermin in der betreffenden Ortsgemeine in ortsüblicher Weise verlautbart werden. Eine nicht ordnungsgemäße Kundmachung begründet einen Widerspruchsgrund.« Einordnung: Rechtssatz zu älterer Rechtslage (1970: Verlautbarung in der Ortsgemeinde, ein Monat vor dem Termin); der geltende § 71 kennt das nicht. Keine Spannung.
* § 71, OGH **RS0004801** (`ECLI:AT:OGH0002:1967:RS0004801`, 8Ob361/66; 1967-04-18): »Das Gesetz begünstigt gegenüber dem nach den Bestimmungen der §§ 30 und 31 KO erhobenen Anfechtungsanspruch die Forderung des Anfechtungsgegners an Prozeß- und Exekutionskosten nicht. Auch § 371 Z 2 EO schafft keine Ausnahme von den Vorschriften der §§ 30 und 31 KO, wenn die Sicherung des Anspruches auf Grund eines im Mandats- oder Wechselverfahren erlassenen Zahlungsauftrages erwirkt wurde.« Einordnung: Anfechtung nach §§ 30, 31 KO und § 371 Z 2 EO; zu § 71 nicht einschlägig, nicht modelliert.
* § 73, OGH **RS0126769** (`ECLI:AT:OGH0002:2011:RS0126769`, 3Ob28/11f; 4Ob9/17b; 3Ob34/24g; 2024-04-03): »Wenn das Erstgericht spruchmäßig a) die nicht geschwärzten Teile einer von der einen Prozesspartei vorgelegten Urkunde als entscheidungswesentlich feststellt, b) nur diese Teile an die andere Prozesspartei weiterleitet und c) die ungeschwärzte vollständige Urkunde zum Akt nimmt, diese Urkunde aber von der Akteneinsicht ausschließt, handelt es sich um eine einheitliche Anordnung iSd § 298 Abs 2 ZPO, die gemäß § 319 Abs 1 ZPO unanfechtbar ist.« Einordnung: Unter den Treffern zu § 73 (3Ob34/24g ist eine Exekutionssache): Eine Urkunde kann durch Anordnung von der Akteneinsicht ausgeschlossen werden (§ 219 Abs 1 ZPO: kraft ausdrücklicher Anordnung entzogen). § 73 nennt keine Ausnahme; gerechnet in `einsicht73` (Sicht Rechtsprechung: `ausgeschlossen` für ein ausdrücklich entzogenes Aktenstück, siehe Spannungen). Die Anfechtbarkeit nach § 319 ZPO ist nicht modelliert.
* § 73, LG Leoben **RLE0000032** (`ECLI:AT:LG00609:2011:RLE0000032`, 32R47/11y; 2011-06-24; Gericht zweiter Instanz, nicht bindend): »Nach Aufhebung des § 73a EO durch die ZVN-Novelle 2009 sind Anträge Dritter auf Herstellung von Auszügen aus dem Namensverzeichnis grundsätzlich unzulässig.« Einordnung: Über den Wortlaut hinaus: Ein Auszug aus dem Namensverzeichnis ist keine Einsicht in die Akten eines Verfahrens; § 73 sagt dazu nichts. Gerechnet in `auskunft73` (Sicht Rechtsprechung `ausgeschlossen`, siehe Spannungen).
* § 73, LG Wels **RWE0000007** (`ECLI:AT:LG00519:1998:RWE0000007`, 22R78/98x; 1998-03-11; Gericht zweiter Instanz, nicht bindend): »Das Exekutionsgericht ist nicht verpflichtet, einem Antragsteller (zur Vorbereitung eines außergerichtlichen Ausgleiches) zu erheben und mitzuteilen, welche Gläubiger zu welchen Aktenzeichen und Forderungshöhen in einem bestimmten Zeitrau« Einordnung: Über den Wortlaut hinaus: Eine Erhebung und Mitteilung, welche Gläubiger gegen jemanden Exekution führten, ist keine Einsicht in die Akten; § 73 sagt dazu nichts. Gerechnet in `auskunft73` (Sicht Rechtsprechung `ausgeschlossen`, siehe Spannungen). Der Rechtssatz ist im RIS abgeschnitten.
* § 73, LG Wels **RWE0000008** (`ECLI:AT:LG00519:1998:RWE0000008`, 22R78/98x; 1998-03-11; Gericht zweiter Instanz, nicht bindend): »Das ExG ist nicht verpflichtet, einem Antragst. (z. Vorbereitung eines außergerichtlichen Ausgleiches) zu erheben und mitzuteilen, welche Gläubiger zu welchen AZ u. Forderungshöhen in einem bestimmten Zeitraum gegen ihn Exekution führten« Einordnung: Wie RWE0000007 (Kurzfassung desselben Beschlusses); gerechnet in `auskunft73`.

## Spannungen

### Ausdrücklich entzogene Aktenstücke
**Art:** Einschränkung

**Wortlaut:** § 73 Satz 1 EO: „Die Parteien und alle sonstigen Beteiligten können Einsicht in die das Exekutionsverfahren betreffenden Akten begehren und auf ihre Kosten von einzelnen Aktenstücken Abschriften verlangen.“ (`NOR40237085`)

**Rechtsprechung:** OGH RS0126769, zuletzt 3Ob34/24g, 2024-04-03: »… die ungeschwärzte vollständige Urkunde zum Akt nimmt, diese Urkunde aber von der Akteneinsicht ausschließt, handelt es sich um eine einheitliche Anordnung iSd § 298 Abs 2 ZPO, die gemäß § 319 Abs 1 ZPO unanfechtbar ist.«

**Modell:** § 73 nennt keine Ausnahme. Ob die Ausnahmen des § 219 Abs 1 ZPO über § 78 EO gelten, sagt der Wortlaut nicht: `einsicht73` gibt für die Ausnahmen in der Sicht Wortlaut `offen`. Nach der Rechtsprechung ist ein kraft ausdrücklicher Anordnung entzogenes Aktenstück ausgeschlossen, wie nach `ZPO.Akten218.einsichtParteien` (`einsicht73_wie_219`); die übrigen Ausnahmen bleiben in beiden Sichten `offen` (`einsicht73_sichten`).

### Auszüge aus dem Namensverzeichnis und Erhebungen über Gläubiger
**Art:** Ergänzung

**Wortlaut:** § 73 Satz 2 EO: „Solche Einsicht- und Abschriftnahme kann auch dritten Personen, insoweit sie ein rechtliches Interesse glaubhaft machen, gestattet werden.“ (`NOR40237085`)

**Rechtsprechung:** LG Leoben RLE0000032, 32R47/11y, 2011-06-24 (zweite Instanz): »Nach Aufhebung des § 73a EO durch die ZVN-Novelle 2009 sind Anträge Dritter auf Herstellung von Auszügen aus dem Namensverzeichnis grundsätzlich unzulässig.« LG Wels RWE0000008, 22R78/98x, 1998-03-11 (zweite Instanz): »Das ExG ist nicht verpflichtet, einem Antragst. (z. Vorbereitung eines außergerichtlichen Ausgleiches) zu erheben und mitzuteilen, welche Gläubiger zu welchen AZ u. Forderungshöhen in einem bestimmten Zeitraum gegen ihn Exekution führten«

**Modell:** Ein Auszug aus dem Namensverzeichnis und eine Erhebung über Gläubiger sind keine Einsicht in die Akten; § 73 sagt dazu nichts (‚nicht geregelt‘). Nach der Rechtsprechung zweiter Instanz sind sie ausgeschlossen, der Auszug für Dritte, die Erhebung für jeden Antragsteller (`auskunft73`, `auskunft73_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach Aufnahme in die Ediktsdatei‘ (§ 71a Abs 2b Z 3):** Ob der Antrag oder die Abweisung nach der Aufnahme liegen muss, sagt der Text nicht. Liegt die Abweisung vor der Aufnahme, ist Z 3 nicht erfüllt; liegen Antrag und Abweisung nach dem Tag der Aufnahme, ist sie erfüllt; dazwischen `offen` (`z3_71a`, `z3_71a_beispiele`).
* **‚seit der Aufnahme … vergangen‘ (§ 71a Abs 2b Z 1, Abs 3):** Am Tag, der durch seine Zahl der Aufnahme entspricht, ist offen, ob die Zeit schon vergangen ist (`vergangen71a`); am Tag danach ist sie vergangen. Die Löschung wartet nur auf den Zeitablauf, bis dahin muss niemand handeln; deshalb rückt das Ende an einem freien Tag nicht (Lesart, Gegenlesart § 126 Abs 2 ZPO, siehe `Fristart78`). Der gleichlautende § 119 Abs 2 ZPO ist noch mit offener Verschiebung gerechnet; bis zu seiner Umstellung stimmen beide nur überein, wenn der Monatstag nicht auf einen freien Tag fällt (`uebrige71a_wie_119ZPO`, `uebrige71a_anders_als_119ZPO`).
* **‚falls nicht im gegenwärtigen Gesetz etwas anderes bestimmt ist‘ (§ 72):** Der Vorbehalt steht in Abs 1; ob er auch die schriftliche Zustellung nach Abs 2 und den Vermerk betrifft, sagt der Text nicht. Das Modell gibt bei anderer Bestimmung für beide Absätze ‚nicht geregelt‘ (`form72`, `vermerk72`).
* **‚insoweit‘ (§ 73 Satz 2):** Die Einsicht Dritter ist eine Befugnis des Gerichts (‚kann … gestattet werden‘). ‚insoweit‘ steht ohne ‚nur‘: Mit glaubhaftem rechtlichem Interesse `besteht` die Befugnis, ohne es sagt § 73 nichts (‚nicht geregelt‘, kein Umkehrschluss). Ob dann § 219 Abs 2 ZPO über § 78 EO ergänzt (mit Zustimmung beider Parteien Einsicht, ohne sie nicht), sagt der Text nicht; § 219 Abs 2 ZPO entscheidet diese Fälle je nach der Zustimmung (`einsicht73_dritter_wie_219`).

## Befunde

Das Modul `Ediktsdatei71` bildet §§ 71, 71a, 72 und 73 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Weg gegen § 115 ZPO (`bekanntmachung71_gegen_115ZPO`):** Für alle Wege und Eingaben weicht § 71 von § 115 Satz 2 ZPO (`ZPO.ZustellungOeffentlichKurator.bekanntmachungsweg`) genau dann ab, wenn ein Versteigerungsedikt auf Verfügung des Gerichts auch in Zeitungen oder sonst bekannt gemacht wird.
* **Zeitung ohne Kostenschranke (`verfuegung71_gegen_117ZPO`):** Für jede Wertung ist die Befugnis nach § 71 Abs 2 die des § 117 Abs 2 Satz 2 ZPO ohne zu großen Kostenaufwand; bei zu großem Kostenaufwand trägt § 117 die Einschaltung nicht, § 71 schon.
* **Übrige Daten und § 119 Abs 2 ZPO (`uebrige71a_wie_119ZPO`, `uebrige71a_anders_als_119ZPO`, `uebrige71a_feiertag`):** Fällt der Monatstag nicht auf einen freien Tag, rechnet § 71a Abs 3 für alle Kalender, Aufnahme- und Stichtage wie `ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen` ohne längere Bekanntmachungsdauer. Aufnahme am 8. 11. 2026: Monatstag am Feiertag 8. 12.; am 8. 12. `offen`, ab 9. 12. zu löschen. § 119 Abs 2 ZPO ist im Modell am 9. 12. noch `offen`.
* **Zwei Jahre (`z1_71a_samstag`):** Aufnahme am 12. 12. 2024: Der Tag gleicher Zahl, 12. 12. 2026, ist ein Samstag; an ihm `offen`, ab Sonntag, 13. 12., zu löschen, auch von Amts wegen.
* **Abweisung des Insolvenzantrags (`z3_71a_gegen_49a`):** Für alle Tage: Eine Abweisung mangels kostendeckenden Vermögens erfüllt Z 3 nicht, ist aber ein Grund der Fortsetzung nach § 49a Abs 3 Z 2 (`EO.Zahlungsunfaehigkeit49a.gruende49a`).
* **Löschung nach Fristende (`loeschung71a1_feiertag`):** Einspruchsfrist nach § 54c Abs 2 ab Zustellung am 24. 11. 2026: rechnerisches Ende am Feiertag 8. 12., verschoben auf den 9. 12. (`EO.Bewilligungsverfahren54b.einspruchsfristEnde54c`); am 8. und 9. 12. noch nicht zu löschen, ab 10. 12. zu löschen.
* **Akteneinsicht wie § 219 ZPO (`einsicht73_wie_219`, `einsicht73_dritter_wie_219`, `einsicht73_sichten`):** Für alle Sichten und Wertungen rechnet die Einsicht der Parteien in sonstige Aktenstücke wie `ZPO.Akten218.einsichtParteien`. Wo § 73 Satz 2 die Einsicht eines Dritten regelt, rechnet er wie `ZPO.Akten218.einsichtDritte` ohne Zustimmung und ohne entgegenstehende Interessen; wo er nichts sagt (kein glaubhaftes Interesse), schließt § 219 Abs 2 ZPO die Einsicht ohne Zustimmung aus und gibt sie mit Zustimmung beider Parteien. Die Sichten weichen nur bei ausdrücklich entzogenen Aktenstücken ab.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; Befugnis, deren Voraussetzung erfüllt ist = `besteht`; ‚insoweit‘ ohne ‚nur‘ = keine notwendige Bedingung (‚nicht geregelt‘, wo sie fehlt); ‚dürfen … nicht‘ = `ausgeschlossen`; der Text schweigt = ‚nicht geregelt‘.
* Tage als `KalenderTag`. Aufnahme, Antrag, Abweisung, rechtskräftige Enthebung und Einstellung, Anwesenheit, Zustellung und Verfügung des Gerichts sind Tatsachen (Eingaben); die offenkundige Wirkung auf Kaufinteressenten, die Bescheinigung, das rechtliche Interesse und das dringende Benötigen sind Wertungen.
* Der Tag der Aufnahme zählt nicht mit (§ 125 Abs 1 ZPO über § 78 EO); die Monate und Jahre rechnen nach `Grundlagen.Datum.plusMonate` und `Grundlagen.Datum.plusJahre` (fehlt der Tag gleicher Zahl, der letzte Tag des Monats).

## Mutationstest

Nachlauf nach dem Review (geänderte Definitionen `einsicht73`, `einsichtBeide73`, `kurator71a` und `bekanntmachung71` mit dem neuen `bekanntmachung71_gegen_115ZPO`; `tools/mutiere.py` mit `-j 1`): 11 Mutanten, 10 gültig, 8 getötet, 2 überlebt, 1 ungültig. Beide Überlebenden sind gleichwertig: vertauschte Argumente von `ZPO.ZustellungOeffentlichKurator.ediktZuLoeschen` in `kurator71a` (das ‚oder‘ ist kommutativ) und vertauschte Sichten in `einsichtBeide73` (`Zustaendigkeit5b.beide5b` ist symmetrisch). `einsicht73` hat keinen gültigen Werkzeug-Mutanten; Handmutanten (Kopien unter `~/scratch/eo/tmp-Ediktsdatei71/hm5/`): Dritter wieder als notwendige Bedingung, Dritter immer befugt, Partei nur mit Interesse, Ausnahmen ‚nicht geregelt‘ statt `offen`, entzogenes Aktenstück nach der Rechtsprechung `offen`: 5 Mutanten, alle getötet (`einsicht73_beispiele`, `einsicht73_wie_219`, `einsicht73_dritter_wie_219`).

Zweiter Lauf (voll, nach dem neuen Glied in `z1_71a_samstag`; `tools/mutiere.py` mit `-j 1`): 59 Mutanten, 51 gültig, 49 getötet, 2 überlebt, 8 ungültig.

Erster Lauf (`-j 1`): 59 Mutanten, 51 gültig, 48 getötet, 3 überlebt, 8 ungültig. Danach getötet mit dem neuen Glied von `z1_71a_samstag` (Abfrage am Tag der Aufnahme): `z1_71a` mit `≤` statt `<` beim Vergleich von Abfrage und Aufnahme.

Gleichwertig und deshalb überlebend (2): vertauschte Glieder des Kleene-‚oder‘ in `zahlungsunfaehigkeit71a` (kommutativ) und vertauschte Sichten in `einsichtBeide73` (`Zustaendigkeit5b.beide5b` ist symmetrisch).

Handmutanten (Kopien unter `~/scratch/eo/tmp-Ediktsdatei71/hm/`) für die Definitionen ohne gültigen Werkzeug-Mutanten (`loeschung71a1`, `entziehung73`, `auskunft73`), die Definition ohne Killer (`einsichtBeide73`) und die Sätze ohne brechenden Werkzeug-Mutanten: 13 Mutanten, 12 getötet (`loeschung71a1_beispiele`, `loeschung71a1_feiertag`, `entziehung73_beispiele`, `auskunft73_sichten`, `einsicht73_wie_219`, `einsicht73_dritter_wie_219`, `einsicht73_sichten`), 1 überlebt, gleichwertig: `einsichtBeide73` nur mit der Wortlaut-Sicht. Beim ausdrücklich entzogenen Aktenstück gibt der Wortlaut `offen`, die Rechtsprechung `ausgeschlossen`; `beide5b` ergibt dann stets den Wortlaut, sonst sind beide Sichten gleich (`einsicht73_sichten`).

## Nicht modelliert

Alle Stellen der §§ 71 bis 73 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Nicht abgebildet sind die Rechtsfolgen von Fehlern bei der Kundmachung (RS0002157), der Inhalt des Edikts, die Technik der Ediktsdatei, die Anfechtbarkeit von Anordnungen über die Akteneinsicht (RS0126769, § 319 ZPO) und das Namensverzeichnis selbst (§ 73a alt, RLE0000032). Rechtssätze zu früheren Fassungen (RS0105478, RS0002155, RS0002154, RS0002158) und zu anderen Gesetzen (RS0002151, RS0004801) sind nur eingeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 71a, 72, 73 EO, OGH RS0126769, LG Leoben RLE0000032 | `bekanntmachung71_gegen_115ZPO`, `uebrige71a_wie_119ZPO`, `uebrige71a_anders_als_119ZPO`, `z1_71a_samstag`, `z3_71a_gegen_49a`, `einsicht73_sichten`

namespace AustrianLawLean.EO.Ediktsdatei71

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Akten218 (Aktenstueck)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zahlungsunfaehigkeit49a (Abweisung49a)

/-! ## Öffentliche Bekanntmachung (§ 71) -/

/-- Der Weg einer öffentlichen Bekanntmachung (§ 71). -/
inductive Weg71 where
  /-- Aufnahme in die Ediktsdatei (Abs 1). -/
  | ediktsdatei
  /-- Veröffentlichung in Zeitungen (Abs 2). -/
  | zeitung
  /-- Eine sonstige Bekanntmachung (Abs 2). -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 71 Abs 1 und 2:** Erfolgt die öffentliche Bekanntmachung auf dem Weg `w`? Durch Aufnahme in die Ediktsdatei immer (`besteht`). In Zeitungen oder sonst ‚auch‘, wenn es sich um ein Versteigerungsedikt handelt (`versteigerungsedikt`) und das Gericht dies verfügt hat (`verfuegt`, Tatsache; die Befugnis rechnet `verfuegung71`); sonst sagt § 71 nichts.
    * @key p71/abs1
    * @key p71/abs2 -/
def bekanntmachung71 (w : Weg71) (versteigerungsedikt verfuegt : Bool) : Ausgang :=
  match w with
  | .ediktsdatei => .besteht
  | _ => if versteigerungsedikt && verfuegt then .besteht else .nichtGeregelt

/-- **§ 71 Abs 2:** Kann das Gericht verfügen, dass das Edikt auch in Zeitungen veröffentlicht oder sonst bekannt gemacht wird? Bei einem Versteigerungsedikt, ‚wenn dadurch offenkundig mehr Kaufinteressenten angesprochen werden‘ (Wertung): Befugnis (`besteht`); ohne ‚nur‘ sagt Abs 2 sonst nichts. Ob von Amts wegen oder auf Antrag, ist gleich. Andere Edikte nennt Abs 2 nicht.
    * @key p71/abs2 -/
def verfuegung71 (versteigerungsedikt : Bool) (offenkundigMehrKaufinteressenten : Wertung) : Ausgang :=
  if versteigerungsedikt then folgeWenn offenkundigMehrKaufinteressenten else .nichtGeregelt

/-! ## Löschung (§ 71a) -/

/-- **§ 71a Abs 1:** Ist die Tagsatzung, der Termin oder die Frist am Tag `heute` zu löschen? ‚nach dem dort vorgesehenen Termin bzw. dem Fristende‘: Das Ende `ende` ist für eine Tagsatzung oder einen Termin der Tag selbst (`Ende.am`), für eine Frist ihr Ende (etwa `EO.Bewilligungsverfahren54b.einspruchsfristEnde54c`). Nach dem spätesten Ende `besteht`, bis zum frühesten ‚nicht geregelt‘, dazwischen `offen`.
    * @key p71a/abs1 -/
def loeschung71a1 (ende : Ende) (heute : KalenderTag) : Ausgang :=
  folgeWenn (Wertung.nicht (ende.rechtzeitig heute.val.toTag))

/-- **§ 71a Abs 2:** Ist die Bestellung eines Kurators zu löschen? ‚Soweit nichts anderes bestimmt ist‘ (`andersBestimmt`, Tatsache: dann ‚nicht geregelt‘), sobald der Kurator rechtskräftig seines Amtes enthoben wurde oder die Kuratel sonst erloschen ist: `besteht`. Der Rest hat den Wortlaut des § 119 Abs 1 ZPO und rechnet mit dessen Funktion `ZPO.ZustellungOeffentlichKurator.ediktZuLoeschen`.
    * @key p71a/abs2 -/
def kurator71a (andersBestimmt rechtskraeftigEnthoben kuratelErloschen : Bool) : Ausgang :=
  if andersBestimmt then .nichtGeregelt else ZPO.ZustellungOeffentlichKurator.ediktZuLoeschen rechtskraeftigEnthoben kuratelErloschen

/-- **§ 71a Abs 2a:** Sind die Daten einer Zwangsverwaltung zu löschen? Sobald dieses Verfahren (`hauptRechtskraeftigEingestellt`) und alle beigetretenen Verfahren (`beigetreteneRechtskraeftigEingestellt`, je Verfahren) rechtskräftig eingestellt wurden: `besteht`; sonst sagt Abs 2a nichts.
    * @key p71a/abs2a -/
def zwangsverwaltung71a (hauptRechtskraeftigEingestellt : Bool) (beigetreteneRechtskraeftigEingestellt : List Bool) : Ausgang :=
  if hauptRechtskraeftigEingestellt && beigetreteneRechtskraeftigEingestellt.all id then .besteht else .nichtGeregelt

/-- **§ 71a Abs 2b Z 1 und Abs 3 (Zeitablauf):** Ist am Tag `heute` die Zeit bis zum Tag `stichtag` (dem Tag, der durch seine Zahl der Aufnahme entspricht) ‚vergangen‘? Vor dem Stichtag `nein`. Am Stichtag `offen`, ob die Zeit schon vergangen ist, danach `ja`. Ein Stichtag an einem freien Tag rückt nicht (`Fristart78.Art78.zeitablauf`). Der gleichlautende § 119 Abs 2 ZPO rechnet die Verschiebung noch offen; er folgt mit den Fristen der ZPO.
    * @key p71a/abs2b/z1
    * @key p71a/abs3 -/
def vergangen71a (k : Fristkalender) (stichtag heute : Tag) : Wertung :=
  if heute < stichtag then .nein
  else if heute ≤ (Fristart78.ende78 .zeitablauf k stichtag).spaet then .offen
  else .ja

/-- **§ 71a Abs 2b Z 1:** Sind am Tag `heute` seit der Aufnahme in die Ediktsdatei (Tag `aufnahme`) zwei Jahre vergangen (`Datum.plusJahre`, `vergangen71a`)? Vor der Aufnahme: `none`.
    * @key p71a/abs2b/z1 -/
def z1_71a (k : Fristkalender) (aufnahme heute : KalenderTag) : Option Wertung :=
  if heute.val.toTag < aufnahme.val.toTag then none
  else some (vergangen71a k (Datum.plusJahre aufnahme.val 2).toTag heute.val.toTag)

/-- **§ 71a Abs 2b Z 3:** Ist ein Antrag eines Gläubigers (`glaeubigerantrag`) auf Eröffnung eines Insolvenzverfahrens (Tag `antrag`) nach Aufnahme in die Ediktsdatei (Tag `aufnahme`) mangels Zahlungsunfähigkeit abgewiesen worden (Art `g`, Tag `abweisung`)? Kein Gläubigerantrag, ein anderer Ausgang (auch mangels kostendeckenden Vermögens) oder eine Abweisung vor der Aufnahme: `nein`. Liegen Antrag und Abweisung nach dem Tag der Aufnahme: `ja`. Ob ‚nach Aufnahme‘ den Antrag oder die Abweisung meint und ob der Tag der Aufnahme selbst genügt, sagt der Text nicht: sonst `offen`. Abweisung vor dem Antrag: `none`.
    * @key p71a/abs2b/z3 -/
def z3_71a (glaeubigerantrag : Bool) (g : Abweisung49a) (aufnahme antrag abweisung : KalenderTag) : Option Wertung :=
  if abweisung.val.toTag < antrag.val.toTag then none
  else if !glaeubigerantrag || g != .mangelsZahlungsunfaehigkeit || abweisung.val.toTag < aufnahme.val.toTag then some .nein
  else if aufnahme.val.toTag < antrag.val.toTag then some .ja
  else some .offen

/-- Wie die Löschung nach § 71a Abs 2b angestoßen wird. -/
inductive Anstoss71a where
  /-- Auf Antrag. -/
  | antrag
  /-- Von Amts wegen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- **§ 71a Abs 2b Satz 1:** Sind die Daten der Eintragung der offenkundigen Zahlungsunfähigkeit zu löschen? Auf Antrag, wenn Z 1 (`z1`, etwa aus `z1_71a`), Z 2 (`bescheinigt`: die verpflichtete Partei bescheinigt, dass sämtliche Exekutionsverfahren eingestellt oder unter vollständiger Befriedigung der Gläubiger beendet worden sind, Wertung) oder Z 3 (`z3`, etwa aus `z3_71a`) vorliegt (Kleene-‚oder‘): `besteht`. Von Amts wegen ‚im Fall der Z 1‘; für Z 2 und 3 ohne Antrag sagt der Text nichts (kein ‚nur‘).
    * @key p71a/abs2b/satz1
    * @key p71a/abs2b/z2 -/
def zahlungsunfaehigkeit71a (a : Anstoss71a) (z1 bescheinigt z3 : Wertung) : Ausgang :=
  match a with
  | .antrag => folgeWenn (Wertung.oder z1 (Wertung.oder bescheinigt z3))
  | .vonAmtsWegen => folgeWenn z1

/-- **§ 71a Abs 3:** Sind die übrigen Daten am Tag `heute` zu löschen? Wenn seit der Aufnahme in die Ediktsdatei (Tag `aufnahme`) ein Monat vergangen ist (`ZPO.ZustellungOeffentlichKurator.monatstag`, `vergangen71a`): `besteht`; am Monatstag selbst `offen`; vorher ‚nicht geregelt‘. Vor der Aufnahme: `none`.
    * @key p71a/abs3 -/
def uebrige71a (k : Fristkalender) (aufnahme heute : KalenderTag) : Option Ausgang :=
  if heute.val.toTag < aufnahme.val.toTag then none
  else some (folgeWenn (vergangen71a k (ZPO.ZustellungOeffentlichKurator.monatstag aufnahme.val.toTag) heute.val.toTag))

/-! ## Aufforderungen und Mitteilungen (§ 72) -/

/-- Die Form einer Aufforderung oder Mitteilung (§ 72). -/
inductive Form72 where
  /-- Mündlich (Abs 1). -/
  | muendlich
  /-- Schriftliche Zustellung (Abs 2). -/
  | schriftlich
  deriving DecidableEq, Repr

/-- **§ 72 Abs 1 und Abs 2 Satz 1:** Erfolgt die bei einer Exekutionshandlung vorkommende Aufforderung oder Mitteilung in der Form `f`? ‚falls nicht im gegenwärtigen Gesetz etwas anderes bestimmt ist‘ (`andersBestimmt`, Tatsache: dann ‚nicht geregelt‘): ist die Person, an die sie zu richten ist, anwesend, mündlich (`besteht`); kann sie wegen ihrer Abwesenheit (`abwesend`, Tatsache) nicht mündlich geschehen, ist sie ihr schriftlich zuzustellen (`besteht`). Die andere Form verbietet § 72 nicht (‚nicht geregelt‘).
    * @key p72/abs1
    * @key p72/abs2/satz1 -/
def form72 (andersBestimmt abwesend : Bool) (f : Form72) : Ausgang :=
  if andersBestimmt then .nichtGeregelt
  else match abwesend, f with
    | false, .muendlich => .besteht
    | true, .schriftlich => .besteht
    | _, _ => .nichtGeregelt

/-- **§ 72 Abs 2 Satz 2:** Ist im Protokoll zu bemerken, dass die Aufforderung oder Mitteilung wegen Abwesenheit schriftlich zugestellt wurde? Wenn Abs 2 Satz 1 anzuwenden war (nichts anderes bestimmt, `abwesend`) und die Zustellung erfolgte (`zugestellt`, Tatsache): `besteht`; sonst sagt Satz 2 nichts. Eine Rechtsfolge des fehlenden Vermerks nennt der Text nicht.
    * @key p72/abs2/satz2 -/
def vermerk72 (andersBestimmt abwesend zugestellt : Bool) : Ausgang :=
  if !andersBestimmt && abwesend && zugestellt then .besteht else .nichtGeregelt

/-! ## Akteneinsicht (§ 73) -/

/-- Wer Einsicht begehrt (§ 73). -/
inductive Person73 where
  /-- Eine Partei. -/
  | partei
  /-- Ein sonstiger Beteiligter. -/
  | beteiligter
  /-- Eine dritte Person. -/
  | dritter
  deriving DecidableEq, Repr

/-- **§ 73 Satz 1 und 2 (je Sicht):** Kann die Person `p` Einsicht in das Aktenstück `a` nehmen und (auf ihre Kosten) Abschriften verlangen? Parteien und sonstige Beteiligte: `besteht`. Dritten ‚kann‘ sie gestattet werden, ‚insoweit sie ein rechtliches Interesse glaubhaft machen‘ (`rechtlichesInteresseGlaubhaft`): Befugnis (`besteht`); ‚insoweit‘ steht ohne ‚nur‘, ohne glaubhaftes Interesse sagt Satz 2 nichts (‚nicht geregelt‘, `folgeWenn`). Für die Aktenstücke, die § 219 Abs 1 ZPO ausnimmt, sagt der **Wortlaut** des § 73 nichts; ob § 219 Abs 1 über § 78 gilt, ist `offen`. Nach der **Rechtsprechung** ist ein kraft ausdrücklicher Anordnung entzogenes Aktenstück ausgeschlossen (OGH RS0126769).
    * @key p73/t1/satz1
    * @key p73/t1/satz2 -/
def einsicht73 (s : Sicht5b) (p : Person73) (a : Aktenstueck) (rechtlichesInteresseGlaubhaft : Wertung) : Ausgang :=
  match a, s with
  | .sonstiges, _ => match p with
    | .dritter => folgeWenn rechtlichesInteresseGlaubhaft
    | _ => .besteht
  | .ausdruecklichEntzogen, .rechtsprechung => .ausgeschlossen
  | _, _ => .offen

/-- **§ 73 Satz 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p73/t1/satz1
    * @key p73/t1/satz2 -/
def einsichtBeide73 (p : Person73) (a : Aktenstueck) (rechtlichesInteresseGlaubhaft : Wertung) : Ausgang :=
  beide5b (einsicht73 .wortlaut p a rechtlichesInteresseGlaubhaft) (einsicht73 .rechtsprechung p a rechtlichesInteresseGlaubhaft)

/-- **§ 73 Satz 3:** Darf das Aktenstück dem Vollstreckungsorgan durch die Abschriftnahme entzogen werden? Wenn es gerade dringend benötigt wird (Wertung): nicht (`ausgeschlossen`); sonst sagt Satz 3 nichts.
    * @key p73/t1/satz3 -/
def entziehung73 (dringendBenoetigt : Wertung) : Ausgang :=
  ausschlussWenn dringendBenoetigt

/-- Ein Begehren, das über die Einsicht in Akten hinausgeht. -/
inductive Begehren73 where
  /-- Ein Auszug aus dem Namensverzeichnis (LG Leoben RLE0000032). -/
  | auszugNamensverzeichnis
  /-- Eine Erhebung und Mitteilung, welche Gläubiger gegen den Antragsteller Exekution führten (LG Wels RWE0000007, RWE0000008). -/
  | erhebungGlaeubiger
  deriving DecidableEq, Repr

/-- **§ 73 (je Sicht), über den Wortlaut hinaus:** Ist dem Begehren `b` der Person `p` stattzugeben? Der **Wortlaut** regelt nur Einsicht und Abschriften: ‚nicht geregelt‘. Nach der **Rechtsprechung** zweiter Instanz ist ein Auszug aus dem Namensverzeichnis für Dritte grundsätzlich unzulässig (LG Leoben RLE0000032) und das Gericht nicht verpflichtet, Gläubiger zu erheben (LG Wels RWE0000007, RWE0000008): `ausgeschlossen`; den Auszug für Parteien oder Beteiligte nennt RLE0000032 nicht.
    * @key p73/t1/satz1
    * @key p73/t1/satz2 -/
def auskunft73 (s : Sicht5b) (p : Person73) (b : Begehren73) : Ausgang :=
  match s, b, p with
  | .wortlaut, _, _ => .nichtGeregelt
  | .rechtsprechung, .erhebungGlaeubiger, _ => .ausgeschlossen
  | .rechtsprechung, .auszugNamensverzeichnis, .dritter => .ausgeschlossen
  | .rechtsprechung, .auszugNamensverzeichnis, _ => .nichtGeregelt

/-! ## Sätze: § 71 -/

theorem bekanntmachung71_beispiele :
    bekanntmachung71 .ediktsdatei false false = .besteht ∧ bekanntmachung71 .zeitung true true = .besteht ∧
    bekanntmachung71 .sonst true true = .besteht ∧ bekanntmachung71 .zeitung true false = .nichtGeregelt ∧
    bekanntmachung71 .zeitung false true = .nichtGeregelt ∧ bekanntmachung71 .sonst false false = .nichtGeregelt := by
  decide

/-- Für alle Wege und Eingaben: § 71 weicht von § 115 Satz 2 ZPO (Ediktsdatei Pflicht, zu anderen Wegen nichts) genau dann ab, wenn ein Versteigerungsedikt auf Verfügung des Gerichts auf einem anderen Weg als der Ediktsdatei bekannt gemacht wird. -/
theorem bekanntmachung71_gegen_115ZPO (w : Weg71) (v f : Bool) :
    bekanntmachung71 w v f ≠
        ZPO.ZustellungOeffentlichKurator.bekanntmachungsweg (if w = .ediktsdatei then .ediktsdatei else .andere) ↔
      (w ≠ .ediktsdatei ∧ v = true ∧ f = true) := by
  cases w <;> cases v <;> cases f <;> decide

theorem verfuegung71_beispiele :
    verfuegung71 true .ja = .besteht ∧ verfuegung71 true .nein = .nichtGeregelt ∧ verfuegung71 true .offen = .offen ∧
    verfuegung71 false .ja = .nichtGeregelt := by
  decide

/-- § 71 Abs 2 ist für jede Wertung die Befugnis des § 117 Abs 2 Satz 2 ZPO ohne zu großen Kostenaufwand; ist der Aufwand zu groß, trägt § 117 die Einschaltung nicht, § 71 schon. -/
theorem verfuegung71_gegen_117ZPO (w : Wertung) :
    verfuegung71 true w = ZPO.ZustellungOeffentlichKurator.zeitungseinschaltungAnordnbar w .nein ∧
    verfuegung71 true .ja = .besteht ∧ ZPO.ZustellungOeffentlichKurator.zeitungseinschaltungAnordnbar .ja .ja ≠ .besteht := by
  cases w <;> decide

/-! ## Sätze: § 71a -/

theorem loeschung71a1_beispiele :
    loeschung71a1 (.am (tagNr 2026 12 9)) (kt 2026 12 9) = .nichtGeregelt ∧
    loeschung71a1 (.am (tagNr 2026 12 9)) (kt 2026 12 10) = .besteht ∧
    loeschung71a1 (.offen (tagNr 2026 12 9) (tagNr 2026 12 11)) (kt 2026 12 10) = .offen := by
  decide +kernel

/-- Einspruchsfrist nach § 54c Abs 2, Zustellung am 24. 11. 2026: rechnerisches Ende am Feiertag 8. 12., verschoben auf den 9. 12.; am 8. und 9. 12. nicht zu löschen, ab 10. 12. zu löschen. -/
theorem loeschung71a1_feiertag :
    loeschung71a1 (EO.Bewilligungsverfahren54b.einspruchsfristEnde54c argKalender (kt 2026 11 24)) (kt 2026 12 8) = .nichtGeregelt ∧
    loeschung71a1 (EO.Bewilligungsverfahren54b.einspruchsfristEnde54c argKalender (kt 2026 11 24)) (kt 2026 12 9) = .nichtGeregelt ∧
    loeschung71a1 (EO.Bewilligungsverfahren54b.einspruchsfristEnde54c argKalender (kt 2026 11 24)) (kt 2026 12 10) = .besteht := by
  decide +kernel

theorem kurator71a_beispiele :
    kurator71a false true false = .besteht ∧ kurator71a false false true = .besteht ∧
    kurator71a false false false = .nichtGeregelt ∧ kurator71a true true true = .nichtGeregelt := by
  decide

theorem zwangsverwaltung71a_beispiele :
    zwangsverwaltung71a true [] = .besteht ∧ zwangsverwaltung71a true [true, true] = .besteht ∧
    zwangsverwaltung71a true [true, false] = .nichtGeregelt ∧ zwangsverwaltung71a false [true] = .nichtGeregelt := by
  decide

/-- Aufnahme am 12. 12. 2024: Der Tag gleicher Zahl, 12. 12. 2026, ist ein Samstag; am 12. 12. `offen`, ab Sonntag, 13. 12., vergangen; am Tag der Aufnahme `nein`, vor der Aufnahme `none`. -/
theorem z1_71a_samstag :
    z1_71a argKalender (kt 2024 12 12) (kt 2026 12 11) = some .nein ∧
    z1_71a argKalender (kt 2024 12 12) (kt 2026 12 12) = some .offen ∧
    z1_71a argKalender (kt 2024 12 12) (kt 2026 12 13) = some .ja ∧
    z1_71a argKalender (kt 2024 12 12) (kt 2026 12 14) = some .ja ∧
    z1_71a argKalender (kt 2024 12 12) (kt 2024 12 12) = some .nein ∧
    z1_71a argKalender (kt 2024 12 12) (kt 2024 12 11) = none := by
  decide +kernel

theorem z3_71a_beispiele :
    z3_71a true .mangelsZahlungsunfaehigkeit (kt 2026 3 2) (kt 2026 4 1) (kt 2026 5 4) = some .ja ∧
    z3_71a true .mangelsZahlungsunfaehigkeit (kt 2026 3 2) (kt 2026 2 2) (kt 2026 5 4) = some .offen ∧
    z3_71a true .mangelsZahlungsunfaehigkeit (kt 2026 3 2) (kt 2026 3 2) (kt 2026 3 2) = some .offen ∧
    z3_71a true .mangelsZahlungsunfaehigkeit (kt 2026 3 2) (kt 2026 1 2) (kt 2026 3 1) = some .nein ∧
    z3_71a false .mangelsZahlungsunfaehigkeit (kt 2026 3 2) (kt 2026 4 1) (kt 2026 5 4) = some .nein ∧
    z3_71a true .anders (kt 2026 3 2) (kt 2026 4 1) (kt 2026 5 4) = some .nein ∧
    z3_71a true .mangelsZahlungsunfaehigkeit (kt 2026 3 2) (kt 2026 5 4) (kt 2026 4 1) = none := by
  decide +kernel

/-- Für alle Tage: Eine Abweisung mangels kostendeckenden Vermögens erfüllt § 71a Abs 2b Z 3 nicht, ist aber für alle anderen Eingaben ein Grund der Fortsetzung nach § 49a Abs 3 Z 2. -/
theorem z3_71a_gegen_49a (a an ab : KalenderTag) (h : ¬ ab.val.toTag < an.val.toTag) (w z4 : Wertung) (i : Bool) :
    z3_71a true .mangelsKostendeckendenVermoegens a an ab = some .nein ∧
    EO.Zahlungsunfaehigkeit49a.gruende49a w .mangelsKostendeckendenVermoegens i z4 = .ja := by
  constructor
  · simp [z3_71a, h]
  · cases w <;> cases z4 <;> cases i <;> decide

theorem zahlungsunfaehigkeit71a_beispiele :
    zahlungsunfaehigkeit71a .antrag .nein .ja .nein = .besteht ∧ zahlungsunfaehigkeit71a .antrag .nein .nein .ja = .besteht ∧
    zahlungsunfaehigkeit71a .antrag .nein .nein .nein = .nichtGeregelt ∧ zahlungsunfaehigkeit71a .antrag .offen .nein .nein = .offen ∧
    zahlungsunfaehigkeit71a .vonAmtsWegen .ja .nein .nein = .besteht ∧
    zahlungsunfaehigkeit71a .vonAmtsWegen .nein .ja .ja = .nichtGeregelt := by
  decide

/-- **§ 71a Abs 3 wie § 119 Abs 2 ZPO (gleicher Wortlaut), wenn der Monatstag nicht auf einen freien Tag fällt** (`hw`: er rückt nach § 126 Abs 2 ZPO nicht): Dann rechnen beide für alle Kalender, Aufnahme- und Stichtage gleich, ohne längere Bekanntmachungsdauer. An einem freien Tag weichen sie ab (`uebrige71a_anders_als_119ZPO`), solange § 119 ZPO die Verschiebung offen lässt. -/
theorem uebrige71a_wie_119ZPO (k : Fristkalender) (a h : KalenderTag) (hn : ¬ h.val.toTag < a.val.toTag)
    (hw : ZPO.ZustellungOeffentlichKurator.monatstagVerschoben k a.val.toTag = ZPO.ZustellungOeffentlichKurator.monatstag a.val.toTag) :
    uebrige71a k a h =
      some (ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen k a.val.toTag h.val.toTag false) := by
  simp only [uebrige71a, hn, ite_false, vergangen71a, Fristart78.zeitablauf_rechnerisch, Ende.spaet,
    ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen, hw]
  by_cases h1 : h.val.toTag < ZPO.ZustellungOeffentlichKurator.monatstag a.val.toTag
  · simp [h1, folgeWenn]
  · by_cases h2 : h.val.toTag ≤ ZPO.ZustellungOeffentlichKurator.monatstag a.val.toTag <;> simp [h1, h2, folgeWenn]

/-- **§ 71a Abs 3 anders als § 119 Abs 2 ZPO am freien Tag:** Aufnahme am 8. 11. 2026, Monatstag am Feiertag 8. 12.: Am 9. 12. ist nach § 71a zu löschen, § 119 ZPO ist im Modell noch `offen`; am 8. 12. sind beide `offen`, am 10. 12. ist nach beiden zu löschen. -/
theorem uebrige71a_anders_als_119ZPO :
    uebrige71a argKalender (kt 2026 11 8) (kt 2026 12 9) = some .besteht ∧
    ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen argKalender (tagNr 2026 11 8) (tagNr 2026 12 9) false = .offen ∧
    ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen argKalender (tagNr 2026 11 8) (tagNr 2026 12 8) false = .offen ∧
    ZPO.ZustellungOeffentlichKurator.mitteilungZuLoeschen argKalender (tagNr 2026 11 8) (tagNr 2026 12 10) false = .besteht := by
  decide +kernel

/-- Aufnahme am 8. 11. 2026: Der Monatstag 8. 12. ist ein Feiertag; am 7. 12. nicht zu löschen, am 8. 12. `offen`, ab 9. 12. zu löschen; vor der Aufnahme `none`. -/
theorem uebrige71a_feiertag :
    uebrige71a argKalender (kt 2026 11 8) (kt 2026 12 7) = some .nichtGeregelt ∧
    uebrige71a argKalender (kt 2026 11 8) (kt 2026 12 8) = some .offen ∧
    uebrige71a argKalender (kt 2026 11 8) (kt 2026 12 9) = some .besteht ∧
    uebrige71a argKalender (kt 2026 11 8) (kt 2026 12 10) = some .besteht ∧
    uebrige71a argKalender (kt 2026 11 8) (kt 2026 11 7) = none := by
  decide +kernel

/-! ## Sätze: § 72 -/

theorem form72_beispiele :
    form72 false false .muendlich = .besteht ∧ form72 false false .schriftlich = .nichtGeregelt ∧
    form72 false true .schriftlich = .besteht ∧ form72 false true .muendlich = .nichtGeregelt ∧
    form72 true false .muendlich = .nichtGeregelt ∧ form72 true true .schriftlich = .nichtGeregelt := by
  decide

/-- Für alle Eingaben: Ist der Vermerk zu machen, war die schriftliche Zustellung nach Abs 2 Satz 1 Pflicht. -/
theorem vermerk72_nur_nach_zustellung (a b z : Bool) (h : vermerk72 a b z = .besteht) : form72 a b .schriftlich = .besteht := by
  cases a <;> cases b <;> cases z <;> simp_all [vermerk72, form72]

theorem vermerk72_beispiele :
    vermerk72 false true true = .besteht ∧ vermerk72 false true false = .nichtGeregelt ∧
    vermerk72 false false true = .nichtGeregelt ∧ vermerk72 true true true = .nichtGeregelt := by
  decide

/-! ## Sätze: § 73 -/

theorem einsicht73_beispiele :
    einsicht73 .wortlaut .partei .sonstiges .nein = .besteht ∧ einsicht73 .wortlaut .beteiligter .sonstiges .nein = .besteht ∧
    einsicht73 .wortlaut .dritter .sonstiges .ja = .besteht ∧ einsicht73 .wortlaut .dritter .sonstiges .nein = .nichtGeregelt ∧
    einsicht73 .wortlaut .dritter .sonstiges .offen = .offen ∧
    einsicht73 .wortlaut .partei .entwurfUrteilOderBeschluss .nein = .offen ∧
    einsicht73 .rechtsprechung .partei .entwurfUrteilOderBeschluss .nein = .offen ∧
    einsicht73 .wortlaut .dritter .disziplinarverfuegung .nein = .offen ∧
    einsicht73 .wortlaut .partei .ausdruecklichEntzogen .ja = .offen ∧
    einsicht73 .rechtsprechung .partei .ausdruecklichEntzogen .ja = .ausgeschlossen ∧
    einsichtBeide73 .partei .ausdruecklichEntzogen .ja = .offen ∧ einsichtBeide73 .dritter .sonstiges .ja = .besteht := by
  decide

/-- Für alle Sichten und Wertungen: Die Parteien sehen sonstige Aktenstücke ein wie nach § 219 Abs 1 ZPO; ein ausdrücklich entzogenes Aktenstück ist nach der Rechtsprechung ausgeschlossen wie dort. -/
theorem einsicht73_wie_219 (s : Sicht5b) (r : Wertung) :
    einsicht73 s .partei .sonstiges r = ZPO.Akten218.einsichtParteien .sonstiges false ∧
    einsicht73 .rechtsprechung .partei .ausdruecklichEntzogen r = ZPO.Akten218.einsichtParteien .ausdruecklichEntzogen false := by
  cases s <;> cases r <;> decide

/-- Für alle Sichten und Wertungen: Wo § 73 Satz 2 die Einsicht eines Dritten in sonstige Aktenstücke regelt, rechnet er wie § 219 Abs 2 ZPO ohne Zustimmung der Parteien und ohne entgegenstehende Interessen. Wo er nichts sagt (kein glaubhaftes Interesse), entscheidet § 219 Abs 2 ZPO nach der Zustimmung: ohne sie ausgeschlossen, mit Zustimmung beider Parteien besteht die Einsicht. Ob § 219 Abs 2 über § 78 EO diese Fälle ergänzt, sagt der Text nicht. -/
theorem einsicht73_dritter_wie_219 (s : Sicht5b) (r : Wertung) :
    (einsicht73 s .dritter .sonstiges r ≠ .nichtGeregelt →
      einsicht73 s .dritter .sonstiges r = ZPO.Akten218.einsichtDritte false .nein r) ∧
    (einsicht73 s .dritter .sonstiges r = .nichtGeregelt →
      ZPO.Akten218.einsichtDritte false .nein r = .ausgeschlossen ∧ ZPO.Akten218.einsichtDritte true .nein r = .besteht) := by
  cases s <;> cases r <;> decide

/-- Für alle Personen, Aktenstücke und Wertungen: Die Sichten weichen nur beim ausdrücklich entzogenen Aktenstück ab. -/
theorem einsicht73_sichten (p : Person73) (a : Aktenstueck) (r : Wertung) (h : a ≠ .ausdruecklichEntzogen) :
    einsicht73 .wortlaut p a r = einsicht73 .rechtsprechung p a r ∧
    einsichtBeide73 p a r = einsicht73 .wortlaut p a r := by
  cases p <;> cases a <;> cases r <;> simp_all <;> decide

theorem entziehung73_beispiele :
    entziehung73 .ja = .ausgeschlossen ∧ entziehung73 .nein = .nichtGeregelt ∧ entziehung73 .offen = .offen := by
  decide

/-- Der Wortlaut regelt Auszüge und Erhebungen nicht; nach der Rechtsprechung zweiter Instanz sind sie ausgeschlossen, der Auszug nur für Dritte. -/
theorem auskunft73_sichten (p : Person73) (b : Begehren73) :
    auskunft73 .wortlaut p b = .nichtGeregelt ∧ auskunft73 .rechtsprechung p .erhebungGlaeubiger = .ausgeschlossen ∧
    auskunft73 .rechtsprechung .dritter .auszugNamensverzeichnis = .ausgeschlossen ∧
    auskunft73 .rechtsprechung .partei .auszugNamensverzeichnis = .nichtGeregelt := by
  cases p <;> cases b <;> decide

end AustrianLawLean.EO.Ediktsdatei71
