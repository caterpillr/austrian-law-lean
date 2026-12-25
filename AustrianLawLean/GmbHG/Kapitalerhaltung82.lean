import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.GmbHG.Kaduzierung66
import AustrianLawLean.UGB.EigenkapitalGuV
import AustrianLawLean.Pruefungen.Gesellschaftsvertrag

/-!
# Kapitalerhaltung: Verbot der Einlagenrückgewähr und Rückersatz (§§ 82, 83 GmbHG)

Das Modul erfasst die Kapitalerhaltung der GmbH: dass die Gesellschafter ihre Stammeinlage nicht zurückfordern können und, solange die Gesellschaft besteht, nur Anspruch auf den Bilanzgewinn haben, soweit er nicht von der Verteilung ausgeschlossen ist (§ 82 Abs 1), die Verteilung nach dem Verhältnis der eingezahlten Stammeinlagen (Abs 2), das Verbot fester Zinsen (Abs 3), die Vergütung wiederkehrender Nebenleistungen (Abs 4) und den Ausschluss eines Gewinnteils bei Verlusten nach dem Schluss des Geschäftsjahres (Abs 5); dazu den Rückersatz verbotener Zahlungen mit dem Schutz des gutgläubig bezogenen Gewinnanteils (§ 83 Abs 1), die Ausfallhaftung der Mitgesellschafter für den Abgang am Stammkapital (Abs 2 und 3), das Erlassverbot (Abs 4) und die Verjährung in fünf Jahren mit der Ausnahme der Kenntnis (Abs 5). Das Verbot der Einlagenrückgewähr reicht nach der Rechtsprechung weiter als der Wortlaut (jede Zuwendung, die nicht Gewinnverwendung ist; Nichtigkeit; Dritte); beide Sichten rechnet das Modul. Die Verjährung rechnet über `Haftung25.fuenfJahreAb25` mit offenem Rahmen, die Ausfallhaftung über `Kaduzierung66.beitrag70`. Die Rückzahlung von Nachschüssen (§ 74) und ihr Abgleich mit diesem Modul stehen in `GmbHG.Nachschuesse72`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 82 (`NOR12023081`), § 83 (`NOR12023082`).

Zitate:
* **§ 82 GmbHG:**
  * § 82 Abs 1: „Die Gesellschafter können ihre Stammeinlage nicht zurückfordern; sie haben, solange die Gesellschaft besteht, nur Anspruch auf den nach dem Jahresabschluß als Überschuß der Aktiven über die Passiven sich ergebenden Bilanzgewinn, soweit dieser nicht aus dem Gesellschaftsvertrag oder durch einen Beschluß der Gesellschafter von der Verteilung ausgeschlossen ist.“
  * § 82 Abs 2: „Die Verteilung des Bilanzgewinns erfolgt in Ermangelung besonderer Bestimmungen des Gesellschaftsvertrages nach Verhältnis der eingezahlten Stammeinlagen.“
  * § 82 Abs 3: „Zinsen von bestimmter Höhe dürfen für die Gesellschafter weder bedungen noch ausbezahlt werden.“
  * § 82 Abs 4: „Für wiederkehrende Leistungen, zu denen die Gesellschafter nach dem Gesellschaftsvertrage neben den Stammeinlagen verpflichtet sind (§ 8), darf nach Maßgabe der im Gesellschaftsvertrage festgesetzten Bemessungsgrundsätze eine den Wert dieser Leistungen nicht übersteigende Vergütung ohne Rücksicht darauf bezahlt werden, ob der Jahresabschluß einen Reingewinn ergibt.“
  * § 82 Abs 5: „Wird den Geschäftsführern oder dem Aufsichtsrate in der Zeit zwischen dem Schlusse des Geschäftsjahres und der Beschlußfassung der Gesellschafter über den Jahresabschluß bekannt, daß der Vermögensstand der Gesellschaft durch eingetretene Verluste oder Wertverminderungen erheblich und voraussichtlich nicht bloß vorübergehend geschmälert worden ist, so ist der nach der Bilanz sich ergebende Gewinn in einem der erlittenen Schmälerung des Vermögens entsprechenden Betrage von der Verteilung ausgeschlossen und auf Rechnung des laufenden Geschäftsjahres zu übertragen.“
* **§ 83 GmbHG:**
  * § 83 Abs 1 Satz 1: „Gesellschafter, zu deren Gunsten gegen die Vorschriften dieses Gesetzes, gegen die Bestimmungen des Gesellschaftsvertrages oder entgegen einem Gesellschaftsbeschlusse Zahlungen von der Gesellschaft geleistet worden sind, sind der Gesellschaft zum Rückersatze verpflichtet.“
  * § 83 Abs 1 Satz 2: „Was ein Gesellschafter in gutem Glauben als Gewinnanteil bezogen hat, kann er jedoch in keinem Falle zurückzuzahlen verhalten werden.“
  * § 83 Abs 2: „Ist die Erstattung weder von dem Empfänger noch von den Geschäftsführern zu erlangen, so haften, insoweit durch die Zahlung das Stammkapital vermindert ist, für den Abgang am Stammkapitale die Gesellschafter nach Verhältnis ihrer Stammeinlagen.“
  * § 83 Abs 3: „Beiträge, die von einzelnen Gesellschaftern nicht zu erlangen sind, werden nach dem bezeichneten Verhältnisse auf die übrigen verteilt.“
  * § 83 Abs 4: „Zahlungen, die auf Grund der vorstehenden Bestimmungen zu leisten sind, können den Verpflichteten weder ganz noch teilweise erlassen werden.“
  * § 83 Abs 5: „Die Ansprüche der Gesellschaft verjähren in fünf Jahren, sofern sie nicht beweist, daß der Ersatzpflichtige die Widerrechtlichkeit der Zahlung kannte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text: § 82 (46 Treffer), § 83 (19 Treffer). Gelesen sind nur die ersten zehn Treffer je Paragraph; die übrigen 36 Treffer zu § 82 und 9 Treffer zu § 83 sind nicht gelesen. Drei Rechtssätze stehen unter beiden Paragraphen und sind hier nur einmal aufgeführt. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* §§ 82 und 83, OGH **RS0123863** (`ECLI:AT:OGH0002:2008:RS0123863`, 2Ob225/07p; 6Ob171/15p; 6Ob198/15h; 6Ob161/17w; 6Ob128/17t; 6Ob202/19b; 6Ob21/20m; 6Ob207/20i; 6Ob61/21w; 6Ob24/23g; 6Ob138/25z; 2026-10-20): »Ist bei einer Kommanditgesellschaft kein unbeschränkt haftender Gesellschafter eine natürliche Person, so sind die Vorschriften über das Verbot der Einlagenrückgewähr gemäß § 82 Abs 1 und § 83 Abs 1 GmbHG auf die Kommanditgesellschaft im Verhältnis zu ihren Kommanditisten analog anzuwenden.« Einordnung: Analogie der Rechtsprechung über den Wortlaut hinaus (`anwendbar82`); der Rückersatzanspruch steht dann der Kommanditgesellschaft zu.
* § 82, OGH **RS0105537** (`ECLI:AT:OGH0002:1996:RS0105537`, 4Ob2078/96h; 3Ob287/02f; 6Ob271/05d; 2Ob225/07p; 9Ob25/08d (9Ob26/08a); 7Ob35/10p; 6Ob29/11z; 6Ob48/12w; 3Ob50/13v; 6Ob14/14y; 6Ob48/17b; 6Ob89/20m; 6Ob26/21y; 6Ob158/21k; 6Ob24/23g; 6Ob138/25z; 2026-10-20): »Das gleiche muss auch für jenen Kreditgeber gelten, dem sich dieses Wissen "geradezu aufdrängen" muss, dessen Unkenntnis demnach auf grober Fahrlässigkeit beruht.« Einordnung: Leistungsverweigerungsrecht der Gesellschaft gegenüber dem Kreditgeber eines Anteilskaufs; nicht modelliert. Stützt, dass beim Dritten grobe Fahrlässigkeit genügt (`rueckgabeDritter83`).
* §§ 82 und 83, OGH **RS0105536** (`ECLI:AT:OGH0002:1996:RS0105536`, 4Ob2078/96h; 4Ob2328/96y; 1Ob290/00d; 6Ob287/00z; 6Ob271/05d; 10Ob16/06k; 2Ob225/07p; 9Ob25/08d (9Ob26/08a); 7Ob35/10p; 6Ob29/11z; 6Ob48/12w; 3Ob50/13v; 6Ob14/14y; 6Ob232/16k; 9ObA69/16m; 6Ob48/17b; 6Ob114/17h; 6Ob199/17h; 6Ob195/18x; 17Ob5/19p; 6Ob89/20m; 6Ob61/21w; 6Ob26/21y; 6Ob89/21p; 6Ob31/22k; 6Ob24/23g; 6Ob98/24s; 2Ob12/26t; 6Ob138/25z; 2026-10-20): »Normadressaten des in § 82 GmbHG und § 52 AktG enthaltenen Verbotes der Einlagenrückgewähr sind die Gesellschaft und der Gesellschafter (Aktionär), nicht aber auch ein Dritter. § 83 Abs 1 GmbHG und § 56 AktG räumen der Gesellschaft einen Rückgewähranspruch gegen den Gesellschafter (Aktionär) ein. Dritte sind bei Kollusion und grober Fahrlässigkeit rückgabepflichtig.« Einordnung: Der Anspruch richtet sich gegen den Gesellschafter (`rueckersatz83`); die Rückgabepflicht Dritter geht über den Wortlaut hinaus (siehe Spannungen, `rueckgabeDritter83`).
* § 82, OGH **RS0105534** (`ECLI:AT:OGH0002:1996:RS0105534`, 4Ob2078/96h; 6Ob271/05d; 7Ob35/10p; 3Ob50/13v; 6Ob232/16k; 6Ob114/17h; 6Ob206/17p; 8ObA53/18d; 6Ob138/25z; 2026-10-20): »Die Bestellung einer Sicherheit für eine Schuld des Gesellschafters (Aktionärs) ist zulässig, wenn die Gesellschaft eine angemessene Gegenleistung erhält, wie sie bei vergleichbaren Bankgeschäften üblich ist.« Einordnung: Die Sicherheit ist eine Leistung an den Gesellschafter; ob die Gegenleistung angemessen ist, ist die Wertung der gleichwertigen Gegenleistung in `verbotNach82` (die Angemessenheit selbst ist nicht gerechnet).
* §§ 82 und 83, OGH **RS0105532** (`ECLI:AT:OGH0002:1996:RS0105532`, 4Ob2078/96h; 4Ob2328/96y; 6Ob4/99b; 6Ob288/99t; 1Ob141/02w; 3Ob287/02f; 6Ob271/05d; 7Ob142/07v; 6Ob226/09t; 6Ob132/10w; 7Ob35/10p; 6Ob33/11p; 6Ob110/12p; 8Ob20/13v; 6Ob171/15p; 6Ob72/16f; 6Ob232/16k; 9ObA69/16m; 6Ob240/16m; 6Ob114/17h; 6Ob204/16t; 6Ob161/17w; 6Ob199/17h; 6Ob128/17t; 6Ob195/18x; 8ObA53/18d; 6Ob13/20k; 6Ob71/21s; 6Ob26/21y; 6Ob98/24s; 17Ob11/24b; 6Ob233/24v; 6Ob89/25v; 2Ob12/26t; 2026-06-30): »Die Kapitalerhaltungsvorschriften sollen nach ihrem Sinn und Zweck jede (unmittelbare oder mittelbare) Leistung an einen Gesellschafter erfassen, der keine gleichwertige Gegenleistung gegenübersteht und die wirtschaftlich das (im Geltungsbereich des § 30 dGmbHG: zur Erhaltung des Stammkapitals erforderliche) Vermögen verringert.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); Sicht der Rechtsprechung in `verbotNach82`.
* § 82, OGH **RS0105540** (`ECLI:AT:OGH0002:1996:RS0105540`, 4Ob2078/96h; 6Ob288/99t; 3Ob287/02f; 6Ob271/05d; 2Ob225/07p; 7Ob35/10p; 6Ob110/12p; 6Ob153/12m; 6Ob48/12w; 8Ob20/13v; 3Ob50/13v; 6Ob14/14y; 6Ob232/16k; 9ObA69/16m; 6Ob114/17h; 6Ob199/17h; 6Ob128/17t; 6Ob195/18x; 8ObA53/18d; 6Ob26/21y; 6Ob89/21p; 6Ob234/21m; 17Ob11/24b; 17Ob12/24z; 17Ob8/25p; 6Ob233/24v; 1Ob118/25x; 6Ob89/25v; 2Ob12/26t; 2026-06-30): »Maßgebend ist, ob das Geschäft dem Fremdvergleich standhält und auch dann so geschlossen worden wäre, wenn kein Gesellschafter (kein einem Gesellschafter nahestehender Dritter) daraus einen Vorteil zöge.« Einordnung: Der Fremdvergleich ist eine Wertung in `verbotNach82`; dass eine formell eigene Verpflichtung der Gesellschaft den Verstoß nie ausschließt, hat im Modell keine Eingabe.
* § 82, OGH **RS0105535** (`ECLI:AT:OGH0002:1996:RS0105535`, 4Ob2078/96h; 6Ob232/16k; 8ObA18/19h; 6Ob18/20w; 6Ob89/20m; 6Ob207/20i; 6Ob26/21y; 17Ob12/24z; 6Ob233/24v; 2026-01-28): »Weder § 82 GmbHG noch § 52 AktG setzen fest, dass verbotswidrige Geschäfte nichtig sind. Aus dem Zweck des Verbotes wird aber in beiden Fällen die Nichtigkeit verbotswidriger Geschäfte nach § 879 Abs 1 ABGB abgeleitet.« Einordnung: Nichtigkeit über den Wortlaut hinaus (siehe Spannungen, `nichtig82`).
* § 82, OGH **RS0105518** (`ECLI:AT:OGH0002:1996:RS0105518`, 4Ob2078/96h; 6Ob4/99b; 6Ob288/99t; 4Ob252/02s; 3Ob287/02f; 6Ob271/05d; 7Ob142/07v; 2Ob225/07p; 6Ob132/10w; 7Ob35/10p; 6Ob29/11z; 6Ob110/12p; 8Ob20/13v; 6Ob14/14y; 6Ob171/15p; 6Ob198/15h; 6Ob239/16i; 6Ob84/17x; 6Ob128/17t; 6Ob195/18x; 6Ob13/20k; 6Ob18/20w; 6Ob207/20i; 5Ob85/21t; 6Ob71/21s; 6Ob26/21y; 6Ob89/21p; 6Ob234/21m; 6Ob98/24s; 6Ob233/24v; 2026-01-28): »Im Gegensatz zu § 30 dGmbHG verbietet § 82 GmbHG im Prinzip jede Zuwendung der Gesellschaft an die Gesellschafter, die nicht Gewinnverwendung ist, und schützt somit das gesamte Gesellschaftsvermögen und nicht nur den dem Stammkapital entsprechenden Teil« Einordnung: Über den Wortlaut hinaus, der nur von Rückforderung und Anspruch spricht (siehe Spannungen, `verbotNach82`); die im Rechtssatz genannten Materialien (236 BlgHH 17. Sess) sind nicht gelesen.
* § 82, OGH **RS0117033** (`ECLI:AT:OGH0002:2002:RS0117033`, 4Ob252/02s; 3Ob287/02f; 6Ob132/10w; 6Ob29/11z; 6Ob110/12p; 1Ob14/14m; 6Ob14/14y; 1Ob28/15x; 3Ob167/16d; 6Ob114/17h; 6Ob195/18x; 8ObA18/19h; 6Ob202/19b; 6Ob18/20w; 6Ob89/20m; 6Ob26/21y; 6Ob233/24v; 2026-01-28): »Die absolute Nichtigkeit einer Vereinbarung wegen eines Verstoßes gegen das Verbot der Einlagenrückgewähr des § 82 Abs 1 GmbHG ist nur dann von Amts wegen wahrzunehmen, wenn Anzeichen bestehen, dass von der Gesellschaft erbrachte Leistungen für den Gesellschafter nicht Gewinnverwendung sind und ihnen auch keine gleichwertige Gegenleistung des Gesellschafters gegenübersteht.« Einordnung: Wahrnehmung im Verfahren; nicht modelliert.
* § 82, OGH **RS0120438** (`ECLI:AT:OGH0002:2005:RS0120438`, 6Ob271/05d; 7Ob35/10p; 6Ob171/15p; 9ObA69/16m; 8ObA18/19h; 6Ob26/21y; 6Ob233/24v; 2026-01-28): »Eine verdeckte Einlagenrückgewähr kann auch damit gerechtfertigt werden, dass besondere betriebliche Gründe im Interesse der Gesellschaft vorliegen, wenn dies nach der Formel des Fremdvergleichs dahin gedeckt ist, dass das Geschäft, das mangels objektiver Wertäquivalenz ein Vermögensopfer der Gesellschaft bedeutet, auch mit einem Außenstehenden geschlossen worden wäre.« Einordnung: Rechtfertigung trotz fehlender Gleichwertigkeit (Wertung des Fremdvergleichs in `verbotNach82`).
* § 83, OGH **RS0128167** (`ECLI:AT:OGH0002:2012:RS0128167`, 6Ob110/12p; 6Ob48/12w; 6Ob158/14z; 6Ob79/16k; 6Ob114/17h; 6Ob206/17p; 6Ob41/18z; 6Ob180/18s; 6Ob21/20m; 6Ob61/21w; 6Ob170/23b; 6Ob233/24v; 2026-01-28): »Der Rückforderungsanspruch nach § 83 GmbHG konkurriert mit der Rückforderung von verbotswidrigen Leistungen nach allgemeinem Bereicherungsrecht. Demnach kommt neben der Verjährungsfrist des § 83 Abs 5 GmbHG auch die allgemeine (lange) Verjährungsfrist zum Tragen.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen, `rueckforderungVerjaehrt83`); die lange Frist selbst ist nicht gerechnet.
* § 83, OGH **RS0135269** (`ECLI:AT:OGH0002:2024:RS0135269`, 6Ob98/24s; 2024-11-06): »Für Geschäfte, in denen eine verbotene Einlagenrückgewähr liegt, mangelt es den Geschäftsführern immer an Vertretungsmacht. Rechtswirksame Vertretung ist also nicht Voraussetzung für den Anspruch auf Rückersatz.« Einordnung: Die Vertretung ist deshalb keine Eingabe von `rueckersatz83`.
* § 83, OGH **RS0135270** (`ECLI:AT:OGH0002:2024:RS0135270`, 6Ob98/24s; 2024-11-06): »Ist der mittelbare Gesellschafter alleiniger Anteilseigner der zwischengeschalteten Gesellschaft und überdies deren Geschäftsführer, so haften bei verbotener Einlagenrückgewähr mittelbarer und unmittelbarer Gesellschafter solidarisch für den Rückersatzanspruch der Gesellschaft nach § 83 GmbHG.« Einordnung: Über den Wortlaut hinaus (`rueckersatzMittelbarer83`); andere mittelbare Gesellschafter regelt der Rechtssatz nicht.
* § 83, OGH **RS0125863** (`ECLI:AT:OGH0002:2010:RS0125863`, 9ObA5/10s; 6Ob72/16f; 6Ob190/18m; 6Ob219/18a; 6Ob98/24s; 2024-11-06): »Vom Beschlusserfordernis des § 35 Abs 1 Z 6 GmbHG sind nur Ersatzansprüche der Gesellschaft gegen ihren Geschäftsführer erfasst« Einordnung: Beschlusserfordernis für die Geltendmachung; betrifft § 35, nicht modelliert.
* § 83, OGH **RS0112302** (`ECLI:AT:OGH0002:1999:RS0112302`, 4Ob174/99p; 1Ob64/00v; 6Ob110/12p; 6Ob234/13z; 6Ob158/14z; 5Ob175/14t; 6Ob141/19g; 6Ob21/21p; 6Ob170/23b; 2023-12-20): »Die in § 1494 ABGB angeordnete Hemmung der Verjährung unter anderem zugunsten Minderjähriger greift nicht nur dann Platz, wenn der Minderjährige keinen gesetzlichen Vertreter hat« Einordnung: Hemmung nach § 1494 ABGB; Hemmung ist in `verjaehrung83` nicht gerechnet, nicht modelliert.
* § 83, OLG **RI0100147** (3R26/23g; 2023-04-27): »Eine zeitlich nach der verbotenen Entnahme erfolgende ordentliche Kapitalherabsetzung, die nicht die Sanierung der Entnahme zum Ziel hat, bewirkt keine nachträgliche Heilung einer verbotenen Einlagenrückgewähr.« Einordnung: Rechtssatz eines Oberlandesgerichts (zweite Instanz); eine Heilung ist in `rueckersatz83` keine Eingabe, nicht modelliert. Das RIS führt den Rechtssatz unter `ECLI:AT:OLG0819:2023:RI0100143`, also mit einer anderen Nummer als der Rechtssatz selbst.
* § 83, OLG **RI0100174** (`ECLI:AT:OLG0819:2023:RI0100174`, 3R26/23g; 2023-04-27): »Der Rückforderungsanspruch nach § 83 Abs 1 GmbHG bleibt trotz dieser nachträglichen Erhöhung im Eigenkapital der Gesellschaft aufrecht bestehen.« Einordnung: Rechtssatz eines Oberlandesgerichts (zweite Instanz); keine Heilung durch einen Zuschuss ohne Verknüpfung, nicht modelliert.

## Spannungen

### Verboten ist jede Zuwendung, die nicht Gewinnverwendung ist
**Art:** Ergänzung

**Wortlaut:** § 82 Abs 1 GmbHG: „Die Gesellschafter können ihre Stammeinlage nicht zurückfordern; sie haben, solange die Gesellschaft besteht, nur Anspruch auf den nach dem Jahresabschluß als Überschuß der Aktiven über die Passiven sich ergebenden Bilanzgewinn, soweit dieser nicht aus dem Gesellschaftsvertrag oder durch einen Beschluß der Gesellschafter von der Verteilung ausgeschlossen ist.“ (`NOR12023081`)

**Rechtsprechung:** OGH RS0105518, Entscheidungen von 1996 bis 2026: »Im Gegensatz zu § 30 dGmbHG verbietet § 82 GmbHG im Prinzip jede Zuwendung der Gesellschaft an die Gesellschafter, die nicht Gewinnverwendung ist«

**Modell:** `verbotNach82` rechnet beide Sichten: Der Wortlaut spricht von Rückforderung und Anspruch; ob eine freiwillige Zuwendung ohne gleichwertige Gegenleistung verboten ist, sagt er nicht (`offen`). Nach der Rechtsprechung ist sie verboten, außer sie hält dem Fremdvergleich stand (RS0105532, RS0120438). `verbot82_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Verbotswidrige Geschäfte sind nichtig
**Art:** Ergänzung

**Wortlaut:** § 82 Abs 1 GmbHG: „Die Gesellschafter können ihre Stammeinlage nicht zurückfordern; sie haben, solange die Gesellschaft besteht, nur Anspruch auf den nach dem Jahresabschluß als Überschuß der Aktiven über die Passiven sich ergebenden Bilanzgewinn, soweit dieser nicht aus dem Gesellschaftsvertrag oder durch einen Beschluß der Gesellschafter von der Verteilung ausgeschlossen ist.“ (`NOR12023081`)

**Rechtsprechung:** OGH RS0105535, Entscheidungen von 1996 bis 2026: »Aus dem Zweck des Verbotes wird aber in beiden Fällen die Nichtigkeit verbotswidriger Geschäfte nach § 879 Abs 1 ABGB abgeleitet.«

**Modell:** `nichtig82` gibt nach dem Wortlaut ‚nicht geregelt‘ (der Text nennt keine Nichtigkeit, wie der Rechtssatz selbst sagt), nach der Rechtsprechung Nichtigkeit bei verbotenem Geschäft (`nichtig82_beispiele`).

### Dritte sind bei Kollusion und grober Fahrlässigkeit rückgabepflichtig
**Art:** Ergänzung

**Wortlaut:** § 83 Abs 1 Satz 1 GmbHG: „Gesellschafter, zu deren Gunsten gegen die Vorschriften dieses Gesetzes, gegen die Bestimmungen des Gesellschaftsvertrages oder entgegen einem Gesellschaftsbeschlusse Zahlungen von der Gesellschaft geleistet worden sind, sind der Gesellschaft zum Rückersatze verpflichtet.“ (`NOR12023082`)

**Rechtsprechung:** OGH RS0105536, Entscheidungen von 1996 bis 2026: »Dritte sind bei Kollusion und grober Fahrlässigkeit rückgabepflichtig.«

**Modell:** `rueckgabeDritter83` gibt nach dem Wortlaut für Dritte ‚nicht geregelt‘, nach der Rechtsprechung `besteht` bei verbotener Leistung und Kollusion oder grober Fahrlässigkeit (Kleene-‚oder‘; nach RS0105537 genügt die grobe Fahrlässigkeit allein). `dritter83_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Neben den fünf Jahren gilt die lange Frist des Bereicherungsrechts
**Art:** Ergänzung

**Wortlaut:** § 83 Abs 5 GmbHG: „Die Ansprüche der Gesellschaft verjähren in fünf Jahren, sofern sie nicht beweist, daß der Ersatzpflichtige die Widerrechtlichkeit der Zahlung kannte.“ (`NOR12023082`)

**Rechtsprechung:** OGH RS0128167, Entscheidungen von 2012 bis 2026: »Demnach kommt neben der Verjährungsfrist des § 83 Abs 5 GmbHG auch die allgemeine (lange) Verjährungsfrist zum Tragen.«

**Modell:** `rueckforderungVerjaehrt83` gibt nach dem Wortlaut nach fünf Jahren `besteht` (verjährt), nach der Rechtsprechung ‚nicht geregelt‘ (der Bereicherungsanspruch läuft nach der allgemeinen Frist, die das Modell nicht rechnet). `verjaehrung83_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der fünf Jahre (§ 83 Abs 5):** Den Beginn nennt der Text nicht; `verjaehrung83` nimmt ihn als Eingabe. Die Beispiele setzen den Tag der Zahlung ein (Annahme). Für § 25 Abs 6 beginnt die Frist nach OGH RS0121358 mit der Kenntnis (`Haftung25.verjaehrungsende25`); ob das für § 83 Abs 5 ebenso gilt, sagt kein gelesener Rechtssatz.
* **Rahmen der fünf Jahre (§ 83 Abs 5):** Wie in `GmbHG.Haftung25`: Sonntag und Feiertag verschieben (§ 903 Satz 3 ABGB), ob auch der Samstag, sagt der Text nicht (`Haftung25.fuenfJahreAb25`, offener Rahmen, `verjaehrung83_samstag`).
* **Kenntnis am Tag der Beschlussfassung (§ 82 Abs 5):** ‚zwischen dem Schlusse des Geschäftsjahres und der Beschlußfassung‘: Am Tag der Beschlussfassung hängt es an der Uhrzeit (`offen`); am letzten Tag des Geschäftsjahres liegt die Kenntnis noch vor dem Schluss (`abs5_82_grenze`).
* **Rundung bei der Verteilung (§ 82 Abs 2):** Der Text sagt nichts zur Rundung. `anspruchAufGewinnanteil82` prüft durch Kreuzmultiplikation ohne Rundung; `anteil82` rundet ab wie `Gesellschafter.anteil` (Annahme, nur für den Abgleich).
* **Vergütung über dem Wert (§ 82 Abs 4):** Für den Teil über dem Wert der Leistungen regelt Abs 4 nichts (‚nicht geregelt‘); nach der Rechtsprechung ist er eine Leistung ohne gleichwertige Gegenleistung (`verguetung82_ueber_dem_wert`).
* **‚Abgang am Stammkapitale‘ (§ 83 Abs 2):** Das Modell liest ihn als den Teil der Zahlung, um den das Reinvermögen danach unter dem Stammkapital liegt (`abgang83`, Annahme).
* **Gutgläubig bezogener Gewinnanteil und Geschäftsführer (§ 83 Abs 1 Satz 2, § 25 Abs 3 Z 1):** Satz 2 schützt nur den Gesellschafter; die Ersatzpflicht der Geschäftsführer bleibt (`gutglaeubig83_und_25`).

## Befunde

Das Modul `Kapitalerhaltung82` bildet §§ 82 und 83 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `GmbHG.Gesellschafter` (`verteilbar82_wie_ausschuettbar`, `verteilbar82_abweichung`, `anteil82_wie_gesellschafter`):** Greift Abs 5 und ist nicht mehr ausgeschlossen als der Bilanzgewinn, rechnet `verteilbarerBetrag82` für alle Beträge wie `Gesellschafter.ausschuettbar`; greift Abs 5 nicht, wie `Gesellschafter.ausschuettbar` ohne Schmälerung. Abweichungen: `Gesellschafter.ausschuettbar` zieht die Schmälerung ohne die Voraussetzungen des Abs 5 ab und nimmt einen ausgeschlossenen Betrag über dem Bilanzgewinn hin (Ergebnis 0), dieses Modul gibt dort `none`. Für eine Summe der eingezahlten Stammeinlagen über null rechnet `anteil82` wie `Gesellschafter.anteil`; bei null gibt `Gesellschafter.anteil` 0, dieses Modul `none`.
* **Abgleich mit `Pruefungen.Gesellschaftsvertrag` (`klauseln82_wie_pruefung`):** Zinsen von bestimmter Höhe und die Rückforderung der Stammeinlage sind hier ausgeschlossen, dort Klauseln ohne rechtliche Wirkung. Kein Widerspruch.
* **Abgleich mit `GmbHG.Haftung25` (`rueckersatz83_wie_25`, `gutglaeubig83_und_25`, `verjaehrung83_wie_25`):** Für alle Wertungen haftet der Gesellschafter, der Zinsen oder Gewinnanteile gegen das Gesetz empfangen hat, genau dann nach § 83 Abs 1, wenn die Geschäftsführer nach § 25 Abs 3 Z 1 ersatzpflichtig sind. Abweichung: Einen gutgläubig bezogenen Gewinnanteil muss der Gesellschafter nicht zurückzahlen, die Geschäftsführer haften trotzdem. Die fünf Jahre des § 83 Abs 5 enden für alle Tage wie die des § 25 Abs 6 bei gleichem Beginn.
* **Abgleich mit `UGB.EigenkapitalGuV` (`bilanzgewinn82_und_235`, `verteilbar82_hoechstens_bilanzgewinn`):** Der Bilanzgewinn kommt aus `EigenkapitalGuV.bilanzgewinn`; verteilbar ist für alle Eingaben nie mehr als er. § 82 gibt den Anspruch auf den Anteil (`besteht`), § 235 UGB sperrt nur (`offen`); über dem Anteil schließen beide aus.
* **Abgleich mit `GmbHG.Kaduzierung66` (`beitrag83_grenze`, `erlass83_wie_71`, `erlass83_und_25`):** Die Ausfallhaftung des § 83 Abs 2 und 3 rechnet wie § 70 Abs 1 und 2; der Erlass ist für alle Beträge wie nach § 71 ganz ausgeschlossen, anders als beim Verzicht nach § 25 Abs 7 mit § 10 Abs 6 (nur soweit zur Befriedigung der Gläubiger erforderlich).
* **Gewinn und Abs 5 (`abs5_82_grenze`, `verteilbar82_beispiele`, `gewinnanteil82_grenze`):** Schluss am 31. 12. 2025, Beschluss am 20. 6. 2026: Kenntnis am 31. 12. 2025 genügt nicht, am 1. 1. 2026 schon, am 20. 6. `offen`, danach nicht. Bilanzgewinn 10 000 Euro, Schmälerung 3 000 Euro: verteilbar 7 000 Euro; bei offenem Abs 5 zwischen 7 000 und 10 000 Euro. Bei 700 von 1 000 Euro eingezahlt: 7 000 Euro Anspruch, ein Cent mehr ausgeschlossen.
* **Rückersatz (`rueckersatz83_beispiele`, `abgang83_beispiele`, `verjaehrung83_feiertag`):** Gutgläubig als Gewinnanteil bezogen: kein Rückersatz; bösgläubig oder keine Gewinnverwendung: Rückersatz. Zahlung am 8. 12. 2026: Die fünf Jahre enden am Feiertag 8. 12. 2031, beide Rahmen verschieben auf den 9. 12.; Klage am 9. 12. rechtzeitig, am 10. 12. verjährt, außer die Kenntnis der Widerrechtlichkeit ist bewiesen.

**Annahmen:**

* Kodierung: Pflicht, Anspruch, Befugnis oder Rechtsfolge = `besteht`, ausdrücklich ausgeschlossen (‚nicht zurückfordern‘, ‚nur Anspruch‘, ‚dürfen … weder … noch‘, ‚in keinem Falle‘, ‚weder ganz noch teilweise‘) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. Bei `verjaehrung83` heißt `besteht` ‚verjährt‘ und `ausgeschlossen` ‚nicht verjährt‘.
* Beträge in Cent, der Bilanzgewinn als ganze Zahl (`Int`, negativ: Bilanzverlust, wie `UGB.EigenkapitalGuV`), Tage als `KalenderTag`. Die fünf Jahre rechnen mit `Datum.plusJahre` (Jahrestag) über `Haftung25.fuenfJahreAb25` (offener Rahmen zwischen `Regel.abgb903` und `Regel.art5`). Eine Klage vor dem Beginn ist eine unmögliche Eingabe (`none`), eine am Tag des Beginns rechtzeitig. Hemmung und Unterbrechung sind nicht gerechnet.
* ‚Zahlungen‘ im Sinn des § 83 Abs 1 umfassen auch andere Leistungen (RS0105532 spricht von jeder Leistung); ob eine Leistung gegen Gesetz, Vertrag oder Beschluss verstößt, ist je eine Wertung (für das Gesetz etwa aus `verbotNach82`).

## Mutationstest

`tools/mutiere.py` mit `-j 1` (voller Lauf): 107 Mutanten, 87 gültig, 78 getötet, 9 überlebt, 20 ungültig. Zwei Überlebende sind mit neuen Teilsätzen getötet: `uebertrag82` mit `≤` statt `<` (`verteilbar82_beispiele`, ausgeschlossen gleich Bilanzgewinn) und `ausfallhaftung83` mit `ja` für einen offenen Rückersatz (`abgang83_beispiele`). Nachlauf mit `-j 2` über `uebertrag82`, `ausfallhaftung83` und die damalige Zusammenfassung beider Sichten ‚verbot82‘: 19 Mutanten, 17 gültig, 14 getötet, 3 überlebt, 2 ungültig. Diese Zusammenfassung ergab für alle Eingaben das Ergebnis des Wortlauts, ihr Argument für den Fremdvergleich wirkte nicht; sie ist gestrichen. Die Regel selbst bleibt: `verbotNach82` rechnet das Verbot je Sicht (Wortlaut und Rechtsprechung), und `verbot82_abweichung_offen` zeigt, dass der Wortlaut dort `offen` ist, wo die Sichten abweichen. Damit entfallen zwei der Überlebenden. Nachlauf nach dem Review mit `-j 2` über `anspruchAufGewinnanteil82` (Grenze des Abs 1 auch bei besonderer Bestimmung): 11 Mutanten, 9 gültig, 9 getötet, 0 überlebt, 2 ungültig.

Gleichwertig und deshalb überlebend (Kleene-‚und‘ und ‚oder‘ sind kommutativ und assoziativ): vertauschte Glieder in `abs5_82`, `verbotNach82` (Rechtsprechung), `rueckersatz83` (Reihenfolge der drei Verstöße), `rueckgabeDritter83` und `ausfallhaftung83` (im vollen Lauf und im Nachlauf).

Handmutanten für Definitionen ohne gültigen Werkzeug-Mutanten (Kopien unter `~/scratch/gmbhg/tmp-Kapitalerhaltung82/`), alle getötet: `anwendbar82` mit ‚nicht geregelt‘ für die Kommanditgesellschaft ohne natürliche Person (`anspruch82_beispiele`), `zinsen82` mit `folgeWenn` statt `ausschlussWenn` (`zinsen82_verguetung82_beispiele`, `klauseln82_wie_pruefung`), `nichtig82` mit der Folge der Rechtsprechung auch nach dem Wortlaut (`nichtig82_beispiele`).

## Nicht modelliert

Nicht abgebildet sind das Leistungsverweigerungsrecht gegenüber dem Kreditgeber (RS0105537), die Wahrnehmung der Nichtigkeit von Amts wegen (RS0117033), das Beschlusserfordernis des § 35 Abs 1 Z 6 (RS0125863), die Hemmung nach § 1494 ABGB (RS0112302), die Heilung durch spätere Herabsetzung oder Zuschüsse (RI0100147, RI0100174), die lange Verjährungsfrist des Bereicherungsrechts (RS0128167) und die Höhe angemessener Gegenleistungen.

Alle Stellen der §§ 82 und 83 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82, 83 GmbHG, OGH RS0105518, RS0105532, RS0105535, RS0105536, RS0128167, RS0123863 | `verteilbar82_wie_ausschuettbar`, `verbot82_wortlaut_und_rechtsprechung`, `rueckersatz83_wie_25`, `gutglaeubig83_und_25`, `verjaehrung83_wie_25`, `erlass83_wie_71`, `bilanzgewinn82_und_235`

namespace AustrianLawLean.GmbHG.Kapitalerhaltung82

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht82 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## Anwendungsbereich (OGH RS0123863) -/

/-- Die Gesellschaft, an deren Gesellschafter geleistet wird. -/
inductive Gesellschaftsform82 where
  | gmbh
  /-- Kommanditgesellschaft, bei der kein unbeschränkt haftender Gesellschafter eine natürliche Person ist (im Verhältnis zu ihren Kommanditisten). -/
  | kgOhneNatuerlichenKomplementaer
  /-- Kommanditgesellschaft mit einer natürlichen Person als unbeschränkt haftendem Gesellschafter. -/
  | kgMitNatuerlichemKomplementaer
  deriving DecidableEq, Repr

/-- **§ 82 Abs 1 und § 83 Abs 1 (Anwendungsbereich):** Bei der GmbH gelten sie (`besteht`). Nach OGH RS0123863 sind die Vorschriften über das Verbot der Einlagenrückgewähr auf die Kommanditgesellschaft ohne natürliche Person als unbeschränkt haftenden Gesellschafter im Verhältnis zu ihren Kommanditisten analog anzuwenden (Analogie der Rechtsprechung: `besteht`); für eine andere Kommanditgesellschaft sagen Text und Rechtssatz nichts (‚nicht geregelt‘).
    * @key p82/abs1 -/
def anwendbar82 : Gesellschaftsform82 → Ausgang
  | .gmbh => .besteht
  | .kgOhneNatuerlichenKomplementaer => .besteht
  | .kgMitNatuerlichemKomplementaer => .nichtGeregelt

/-! ## Ansprüche und Bilanzgewinn (§ 82 Abs 1, 2 und 5) -/

/-- Was ein Gesellschafter von der Gesellschaft verlangt (§ 82 Abs 1). -/
inductive Anspruch82 where
  /-- Die Stammeinlage zurück. -/
  | rueckforderungDerStammeinlage
  /-- Seinen Teil am Bilanzgewinn. -/
  | bilanzgewinn
  /-- Eine andere Leistung aus dem Gesellschaftsverhältnis (nicht die Vergütung nach Abs 4, `verguetung82`). -/
  | andereLeistung
  deriving DecidableEq, Repr

/-- **§ 82 Abs 1:** Die Gesellschafter ‚können ihre Stammeinlage nicht zurückfordern‘ (`ausgeschlossen`, ohne zeitliche Grenze); ‚solange die Gesellschaft besteht‘, haben sie ‚nur Anspruch auf den … Bilanzgewinn‘: Anspruch auf den Bilanzgewinn `besteht` (der Betrag: `verteilbarerBetrag82`), ein anderer Anspruch aus dem Gesellschaftsverhältnis ist `ausgeschlossen`. Besteht die Gesellschaft nicht mehr, sagt der zweite Halbsatz nichts (‚nicht geregelt‘; die Liquidation ist nicht modelliert).
    * @key p82/abs1 -/
def anspruch82 (a : Anspruch82) (gesellschaftBesteht : Bool) : Ausgang :=
  match a with
  | .rueckforderungDerStammeinlage => .ausgeschlossen
  | .bilanzgewinn => if gesellschaftBesteht then .besteht else .nichtGeregelt
  | .andereLeistung => if gesellschaftBesteht then .ausgeschlossen else .nichtGeregelt

/-- **§ 82 Abs 1 und 5 (verteilbarer Betrag):** Der Teil des Bilanzgewinns, der verteilt werden kann, als Paar (mindestens, höchstens) in Cent: der Bilanzgewinn (negativ: Bilanzverlust, dann 0), vermindert um den Betrag, den Vertrag oder Beschluss von der Verteilung ausschließen (Abs 1), und, wenn Abs 5 greift (`abs5_82`), um die Schmälerung, höchstens bis 0 (‚in einem der erlittenen Schmälerung … entsprechenden Betrage‘). Greift Abs 5 `offen`, liegen beide Werte dazwischen. Ein ausgeschlossener Betrag über dem Bilanzgewinn ist unmöglich: `none`.
    * @key p82/abs1
    * @key p82/abs5 -/
def verteilbarerBetrag82 (bilanzgewinn : Int) (ausgeschlossen schmaelerung : Nat) (abs5 : Wertung) : Option (Nat × Nat) :=
  let g := bilanzgewinn.toNat
  if g < ausgeschlossen then none
  else
    let ohne := g - ausgeschlossen
    let mit := ohne - schmaelerung
    some (match abs5 with
      | .ja => (mit, mit)
      | .nein => (ohne, ohne)
      | .offen => (mit, ohne))

/-- **§ 82 Abs 5 (Übertrag):** Der Betrag, der wegen der Schmälerung von der Verteilung ausgeschlossen und ‚auf Rechnung des laufenden Geschäftsjahres zu übertragen‘ ist: die Schmälerung, höchstens der sonst verteilbare Gewinn. Ein ausgeschlossener Betrag über dem Bilanzgewinn: `none`.
    * @key p82/abs5 -/
def uebertrag82 (bilanzgewinn : Int) (ausgeschlossen schmaelerung : Nat) : Option Nat :=
  let g := bilanzgewinn.toNat
  if g < ausgeschlossen then none else some (min schmaelerung (g - ausgeschlossen))

/-- **§ 82 Abs 5 (Voraussetzungen):** Greift der Ausschluss? Den Geschäftsführern oder dem Aufsichtsrat wird ‚in der Zeit zwischen dem Schlusse des Geschäftsjahres und der Beschlußfassung‘ bekannt (Tag der ersten Kenntnis eines von ihnen; `none`: nie bekannt), dass der Vermögensstand ‚erheblich‘ und ‚voraussichtlich nicht bloß vorübergehend‘ geschmälert ist (je eine Wertung; Kleene-‚und‘). Kenntnis am letzten Tag des Geschäftsjahres oder früher und nach der Beschlussfassung: `nein`; am Tag der Beschlussfassung `offen` (Uhrzeit). Beschlussfassung nicht nach dem Schluss: `none`.
    * @key p82/abs5 -/
def abs5_82 (schluss beschlussfassung : KalenderTag) (kenntnis : Option KalenderTag) (erheblich nichtBlossVoruebergehend : Wertung) :
    Option Wertung :=
  if beschlussfassung.val.toTag ≤ schluss.val.toTag then none
  else
    let imZeitraum : Wertung := match kenntnis with
      | none => .nein
      | some t =>
        if t.val.toTag ≤ schluss.val.toTag then .nein
        else if t.val.toTag < beschlussfassung.val.toTag then .ja
        else if t.val.toTag = beschlussfassung.val.toTag then .offen
        else .nein
    some (Wertung.und imZeitraum (Wertung.und erheblich nichtBlossVoruebergehend))

/-- **§ 82 Abs 2 (Betrag):** Der Teil eines Gesellschafters am verteilbaren Betrag ‚nach Verhältnis der eingezahlten Stammeinlagen‘, auf den Cent abgerundet (Annahme wie `Gesellschafter.anteil`). Keine eingezahlten Stammeinlagen oder eine eigene über der Summe: `none`.
    * @key p82/abs2 -/
def anteil82 (betrag eingezahlt summeEingezahlt : Nat) : Option Nat :=
  if summeEingezahlt = 0 ∨ summeEingezahlt < eingezahlt then none
  else some (betrag * eingezahlt / summeEingezahlt)

/-- **§ 82 Abs 1 und 2 (Anspruch auf den Anteil):** Hat der Gesellschafter Anspruch auf den begehrten Betrag? ‚In Ermangelung besonderer Bestimmungen des Gesellschaftsvertrages‘ nach dem Verhältnis der eingezahlten Stammeinlagen (Kreuzmultiplikation ohne Rundung): innerhalb `besteht`, darüber `ausgeschlossen` (Abs 1: ‚nur Anspruch auf den … Bilanzgewinn‘, und Abs 2 teilt ihn). Mit besonderer Bestimmung im Vertrag sagt Abs 2 nichts; Abs 1 begrenzt aber jeden Anspruch auf den ganzen verteilbaren Betrag: darüber `ausgeschlossen`, innerhalb ‚nicht geregelt‘ (den Anteil bestimmt der Vertrag). Keine eingezahlten Stammeinlagen oder eine eigene über der Summe: `none`.
    * @key p82/abs1
    * @key p82/abs2 -/
def anspruchAufGewinnanteil82 (besondereBestimmung : Bool) (verteilbar eingezahlt summeEingezahlt begehrt : Nat) : Option Ausgang :=
  if summeEingezahlt = 0 ∨ summeEingezahlt < eingezahlt then none
  else if besondereBestimmung then some (if begehrt ≤ verteilbar then .nichtGeregelt else .ausgeschlossen)
  else some (if begehrt * summeEingezahlt ≤ verteilbar * eingezahlt then .besteht else .ausgeschlossen)

/-! ## Zinsen und Vergütung (§ 82 Abs 3 und 4) -/

/-- **§ 82 Abs 3:** ‚Zinsen von bestimmter Höhe dürfen für die Gesellschafter weder bedungen noch ausbezahlt werden‘: für das Bedingen und das Auszahlen gleich `ausgeschlossen`, wenn die Zinsen von bestimmter Höhe sind (Wertung, etwa feste Zinsen ohne Rücksicht auf den Gewinn); sonst ‚nicht geregelt‘ (es gilt Abs 1).
    * @key p82/abs3 -/
def zinsen82 (vonBestimmterHoehe : Wertung) : Ausgang :=
  ausschlussWenn vonBestimmterHoehe

/-- **§ 82 Abs 4:** Für wiederkehrende Leistungen, zu denen der Gesellschafter nach dem Vertrag neben der Stammeinlage verpflichtet ist (§ 8), ‚darf‘ eine Vergütung bis zum Wert dieser Leistungen nach den im Vertrag festgesetzten Bemessungsgrundsätzen bezahlt werden (Befugnis `besteht`; Kleene-‚und‘ mit der Wertung, ob nach den Bemessungsgrundsätzen bemessen). ‚Ohne Rücksicht darauf …, ob der Jahresabschluß einen Reingewinn ergibt‘: Der Reingewinn ist deshalb keine Eingabe. Ohne Nebenleistungspflicht oder über dem Wert regelt Abs 4 nichts (‚nicht geregelt‘; für den Teil über dem Wert siehe `verguetung82_ueber_dem_wert`).
    * @key p82/abs4 -/
def verguetung82 (nebenleistungspflichtNach8 : Bool) (nachDenBemessungsgrundsaetzen : Wertung) (wertDerLeistungen verguetung : Nat) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool (nebenleistungspflichtNach8 && decide (verguetung ≤ wertDerLeistungen))) nachDenBemessungsgrundsaetzen)

/-! ## Verbot der Einlagenrückgewähr und Nichtigkeit (§ 82 Abs 1, Rechtsprechung) -/

/-- Welche Leistung die Gesellschaft an den Gesellschafter erbringt. -/
inductive Leistung82 where
  /-- Verteilung des Bilanzgewinns nach Abs 1 und 2 (Gewinnverwendung). -/
  | gewinnverwendung
  /-- Rückzahlung der Stammeinlage außerhalb einer Herabsetzung nach §§ 54 bis 58 (`Kapitalherabsetzung54`). -/
  | rueckzahlungDerStammeinlage
  /-- Eine andere Leistung (Kauf, Darlehen, Sicherheit, Vergütung über dem Wert …). -/
  | andereLeistung
  deriving DecidableEq, Repr

/-- **§ 82 Abs 1 (Verbot, eine Sicht):** Ist die Leistung verboten (`ja`)? Gewinnverwendung nie (`nein`); die Rückzahlung der Stammeinlage außerhalb der Herabsetzung immer (`ja`: ‚nicht zurückfordern‘, ‚nur Anspruch auf den … Bilanzgewinn‘). Eine andere Leistung: Nach dem **Wortlaut** ist sie mit gleichwertiger Gegenleistung nicht verboten, sonst `offen` (der Text spricht von Ansprüchen, nicht von freiwilligen Leistungen). Nach der **Rechtsprechung** ist jede Leistung ohne gleichwertige Gegenleistung verboten (OGH RS0105518, RS0105532), außer das Geschäft hält dem Fremdvergleich stand (OGH RS0105540, RS0120438: betriebliche Gründe): `ja` genau dann, wenn beides fehlt (Kleene). Siehe Spannungen.
    * @key p82/abs1 -/
def verbotNach82 (s : Sicht82) (l : Leistung82) (gleichwertigeGegenleistung fremdvergleichGedeckt : Wertung) : Wertung :=
  match l, s with
  | .gewinnverwendung, _ => .nein
  | .rueckzahlungDerStammeinlage, _ => .ja
  | .andereLeistung, .wortlaut => if gleichwertigeGegenleistung = .ja then .nein else .offen
  | .andereLeistung, .rechtsprechung => Wertung.und (Wertung.nicht gleichwertigeGegenleistung) (Wertung.nicht fremdvergleichGedeckt)

/-- **§ 82 Abs 1 (Nichtigkeit):** Nach dem Wortlaut ‚nicht geregelt‘ (OGH RS0105535: »Weder § 82 GmbHG noch § 52 AktG setzen fest, dass verbotswidrige Geschäfte nichtig sind.«); nach der Rechtsprechung ist das verbotswidrige Geschäft nach § 879 Abs 1 ABGB nichtig (`besteht` bei verbotener Leistung, Wertung). Siehe Spannungen.
    * @key p82/abs1 -/
def nichtig82 (s : Sicht82) (verboten : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => folgeWenn verboten

/-! ## Rückersatz (§ 83 Abs 1) -/

/-- **§ 83 Abs 1 Satz 1 und 2:** Ist der Gesellschafter der Gesellschaft zum Rückersatz verpflichtet? Satz 1: Die Zahlung ist zu seinen Gunsten geleistet (Wertung) und verstößt gegen das Gesetz, den Gesellschaftsvertrag oder einen Gesellschaftsbeschluss (je eine Wertung, Kleene-‚oder‘). Satz 2: Was er ‚in gutem Glauben als Gewinnanteil bezogen hat‘, muss er ‚in keinem Falle‘ zurückzahlen (`ausgeschlossen`, feststehend vor offenen Wertungen). Steht fest, dass Satz 1 nicht erfüllt ist: ‚nicht geregelt‘; sonst `besteht`, bei offenen Wertungen `offen`. Rechtswirksame Vertretung der Gesellschaft ist keine Voraussetzung (OGH RS0135269) und keine Eingabe.
    * @key p83/abs1/satz1
    * @key p83/abs1/satz2 -/
def rueckersatz83 (zuSeinenGunsten gegenGesetz gegenVertrag gegenBeschluss : Wertung) (alsGewinnanteilBezogen : Bool) (gutglaeubig : Wertung) :
    Ausgang :=
  let v := Wertung.und zuSeinenGunsten (Wertung.oder gegenGesetz (Wertung.oder gegenVertrag gegenBeschluss))
  let schutz : Wertung := if alsGewinnanteilBezogen then gutglaeubig else .nein
  if v = .nein then .nichtGeregelt
  else if schutz = .ja then .ausgeschlossen
  else if v = .ja ∧ schutz = .nein then .besteht
  else .offen

/-- **§ 83 Abs 1 und OGH RS0105536 (Dritte):** Ist ein Dritter, der eine verbotene Leistung empfangen hat, rückgabepflichtig? Nach dem Wortlaut (‚Gesellschafter, zu deren Gunsten‘) regelt Abs 1 Dritte nicht (‚nicht geregelt‘). Nach der Rechtsprechung sind Dritte ‚bei Kollusion und grober Fahrlässigkeit rückgabepflichtig‘ (Kleene-‚oder‘ der beiden Wertungen, nach RS0105537 genügt grobe Fahrlässigkeit), mit der verbotenen Leistung (Kleene-‚und‘): `besteht`, sonst ‚nicht geregelt‘. Siehe Spannungen.
    * @key p83/abs1/satz1 -/
def rueckgabeDritter83 (s : Sicht82) (verboten kollusion grobeFahrlaessigkeit : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => folgeWenn (Wertung.und verboten (Wertung.oder kollusion grobeFahrlaessigkeit))

/-- **§ 83 Abs 1 und OGH RS0135270 (mittelbarer Gesellschafter):** Ist der mittelbare Gesellschafter alleiniger Anteilseigner der zwischengeschalteten Gesellschaft und deren Geschäftsführer, haftet er solidarisch mit dem unmittelbaren Gesellschafter: so wie dieser (`rueckersatz83`). Sonst sagt der Rechtssatz nichts (‚nicht geregelt‘).
    * @key p83/abs1/satz1 -/
def rueckersatzMittelbarer83 (alleinigerAnteilseigner geschaeftsfuehrerDerZwischengesellschaft : Bool) (rueckersatzDesUnmittelbaren : Ausgang) : Ausgang :=
  if alleinigerAnteilseigner && geschaeftsfuehrerDerZwischengesellschaft then rueckersatzDesUnmittelbaren else .nichtGeregelt

/-! ## Ausfallhaftung der Gesellschafter (§ 83 Abs 2 und 3) -/

/-- **§ 83 Abs 2 (‚insoweit durch die Zahlung das Stammkapital vermindert ist‘):** Der Abgang am Stammkapital in Cent: der Teil der Zahlung, um den das Reinvermögen nach der Zahlung unter dem Stammkapital liegt (höchstens die Zahlung; Annahme). Keine Zahlung: `none`.
    * @key p83/abs2 -/
def abgang83 (stammkapital reinvermoegenVorDerZahlung zahlung : Nat) : Option Nat :=
  if zahlung = 0 then none
  else
    let nachher : Int := (reinvermoegenVorDerZahlung : Int) - zahlung
    some (min zahlung ((stammkapital : Int) - nachher).toNat)

/-- **§ 83 Abs 2:** Haften die Gesellschafter für den Abgang? ‚Ist die Erstattung weder von dem Empfänger noch von den Geschäftsführern zu erlangen‘ (je eine Wertung) und ist ein Rückersatz geschuldet (`rueckersatz83`: `besteht` als `ja`, `offen` als `offen`, sonst `nein`): `besteht`, bei offener Wertung `offen`, sonst ‚nicht geregelt‘. Kein Abgang am Stammkapital: ‚nicht geregelt‘ (‚insoweit‘).
    * @key p83/abs2 -/
def ausfallhaftung83 (rueckersatz : Ausgang) (vomEmpfaengerNichtZuErlangen vonDenGeschaeftsfuehrernNichtZuErlangen : Wertung) (abgang : Nat) : Ausgang :=
  if abgang = 0 then .nichtGeregelt
  else
    let geschuldet : Wertung := match rueckersatz with
      | .besteht => .ja
      | .offen => .offen
      | _ => .nein
    folgeWenn (Wertung.und geschuldet
    (Wertung.und vomEmpfaengerNichtZuErlangen vonDenGeschaeftsfuehrernNichtZuErlangen))

/-- **§ 83 Abs 2 und 3:** Ist der verlangte Beitrag innerhalb des Anteils am Abgang ‚nach Verhältnis ihrer Stammeinlagen‘, wobei Beiträge, die von einzelnen nicht zu erlangen sind, auf die übrigen verteilt werden? Dieselbe Rechnung wie § 70 Abs 1 und 2 (`Kaduzierung66.beitrag70`, mit dem Abgang an der Stelle des Fehlbetrags): innerhalb `besteht`, darüber ‚nicht geregelt‘; eigene Stammeinlage null oder kein Abgang: `none`.
    * @key p83/abs2
    * @key p83/abs3 -/
def beitrag83 (eigeneStammeinlage : Nat) (andere : List (Nat × Bool)) (abgang begehrt : Nat) : Option Ausgang :=
  Kaduzierung66.beitrag70 eigeneStammeinlage andere abgang begehrt

/-! ## Kein Erlass (§ 83 Abs 4) und Verjährung (§ 83 Abs 5) -/

/-- Welche Zahlung erlassen werden soll. -/
inductive Verpflichtung83 where
  /-- Der Rückersatz nach Abs 1. -/
  | rueckersatz
  /-- Der Beitrag nach Abs 2 und 3. -/
  | ausfallhaftung
  /-- Eine andere Verpflichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 83 Abs 4:** Zahlungen auf Grund der vorstehenden Bestimmungen ‚können den Verpflichteten weder ganz noch teilweise erlassen werden‘: `ausgeschlossen` für jeden Betrag; für andere Verpflichtungen sagt Abs 4 nichts. Erlass von null oder über der Verpflichtung: `none`.
    * @key p83/abs4 -/
def erlass83 (v : Verpflichtung83) (betragDerVerpflichtung erlassen : Nat) : Option Ausgang :=
  if erlassen = 0 ∨ betragDerVerpflichtung < erlassen then none
  else some (match v with
    | .andere => .nichtGeregelt
    | _ => .ausgeschlossen)

/-- **§ 83 Abs 5:** Ist der Anspruch der Gesellschaft bei Klage am Tag `klage` verjährt (`besteht`: verjährt, `ausgeschlossen`: nicht verjährt)? Fünf Jahre ab dem Tag `beginn` (den Beginn nennt der Text nicht, Eingabe; offener Rahmen wie `Haftung25.fuenfJahreAb25`): bis zum frühesten Ende nicht verjährt, nach dem spätesten verjährt, dazwischen `offen`. ‚sofern sie nicht beweist, daß der Ersatzpflichtige die Widerrechtlichkeit der Zahlung kannte‘ (Wertung): Bewiesen, gilt Abs 5 nicht (‚nicht geregelt‘); offen, bleibt eine sonst eintretende Verjährung `offen`. Klage vor dem Beginn: `none`; am Tag des Beginns nicht verjährt.
    * @key p83/abs5 -/
def verjaehrung83 (k : Fristkalender) (beginn klage : KalenderTag) (kenntnisDerWiderrechtlichkeitBewiesen : Wertung) : Option Ausgang :=
  if klage.val.toTag < beginn.val.toTag then none
  else
    let r := (Haftung25.fuenfJahreAb25 k beginn.val).rechtzeitig klage.val.toTag
    some (match r, kenntnisDerWiderrechtlichkeitBewiesen with
      | .ja, _ => .ausgeschlossen
      | _, .ja => .nichtGeregelt
      | .nein, .nein => .besteht
      | _, _ => .offen)

/-- **§ 83 Abs 5 und OGH RS0128167:** Ist die Rückforderung (gleich aus welchem Grund) verjährt? Nach dem Wortlaut wie `verjaehrung83`. Nach der Rechtsprechung konkurriert der Anspruch mit dem Bereicherungsrecht, für das die allgemeine lange Frist gilt: Ist der Anspruch nach Abs 5 verjährt, sagt § 83 über die Rückforderung nichts mehr (‚nicht geregelt‘; die lange Frist rechnet das Modell nicht). Siehe Spannungen.
    * @key p83/abs5 -/
def rueckforderungVerjaehrt83 (s : Sicht82) (k : Fristkalender) (beginn klage : KalenderTag) (kenntnisDerWiderrechtlichkeitBewiesen : Wertung) :
    Option Ausgang :=
  (verjaehrung83 k beginn klage kenntnisDerWiderrechtlichkeitBewiesen).map fun a =>
    match s with
    | .wortlaut => a
    | .rechtsprechung => if a = .besteht then .nichtGeregelt else a

/-! ## Sätze -/

/-- § 82 Abs 1 und RS0123863: GmbH und KG ohne natürliche Person als Komplementär (Analogie): anwendbar; sonst ‚nicht geregelt‘. Rückforderung der Stammeinlage immer ausgeschlossen; Bilanzgewinn als Anspruch, solange die Gesellschaft besteht; andere Ansprüche dann ausgeschlossen, danach ‚nicht geregelt‘. -/
theorem anspruch82_beispiele :
    anwendbar82 .gmbh = .besteht ∧ anwendbar82 .kgOhneNatuerlichenKomplementaer = .besteht ∧
    anwendbar82 .kgMitNatuerlichemKomplementaer = .nichtGeregelt ∧
    anspruch82 .rueckforderungDerStammeinlage true = .ausgeschlossen ∧ anspruch82 .rueckforderungDerStammeinlage false = .ausgeschlossen ∧
    anspruch82 .bilanzgewinn true = .besteht ∧ anspruch82 .bilanzgewinn false = .nichtGeregelt ∧
    anspruch82 .andereLeistung true = .ausgeschlossen ∧ anspruch82 .andereLeistung false = .nichtGeregelt := by decide

/-- **§ 82 Abs 1 und 5:** Bilanzgewinn 10 000 Euro, nichts ausgeschlossen, Schmälerung 3 000 Euro: verteilbar 7 000 Euro (Abs 5 greift), 10 000 Euro (greift nicht), dazwischen bei `offen`; übertragen 3 000 Euro. Ausgeschlossen 2 000 Euro und Schmälerung 9 000 Euro: 0, übertragen 8 000 Euro. Bilanzverlust: 0. Ausgeschlossen mehr als der Bilanzgewinn: `none`. -/
theorem verteilbar82_beispiele :
    verteilbarerBetrag82 1000000 0 300000 .ja = some (700000, 700000) ∧
    verteilbarerBetrag82 1000000 0 300000 .nein = some (1000000, 1000000) ∧
    verteilbarerBetrag82 1000000 0 300000 .offen = some (700000, 1000000) ∧
    verteilbarerBetrag82 1000000 200000 900000 .ja = some (0, 0) ∧
    verteilbarerBetrag82 (-50000) 0 0 .nein = some (0, 0) ∧
    verteilbarerBetrag82 1000000 1000000 0 .nein = some (0, 0) ∧
    verteilbarerBetrag82 1000000 1000001 0 .nein = none ∧
    verteilbarerBetrag82 (-50000) 1 0 .nein = none ∧
    uebertrag82 1000000 0 300000 = some 300000 ∧ uebertrag82 1000000 200000 900000 = some 800000 ∧
    uebertrag82 1000000 1000001 0 = none ∧ uebertrag82 1000000 1000000 300000 = some 0 := by decide

/-- **Satz (§ 82 Abs 1, für alle Eingaben):** Verteilbar ist nie mehr als der (nicht negative) Bilanzgewinn, und das Mindeste nie mehr als das Höchste. -/
theorem verteilbar82_hoechstens_bilanzgewinn (b : Int) (a s : Nat) (w : Wertung) (lo hi : Nat)
    (h : verteilbarerBetrag82 b a s w = some (lo, hi)) : lo ≤ hi ∧ hi ≤ b.toNat := by
  unfold verteilbarerBetrag82 at h
  by_cases h1 : b.toNat < a
  · simp [h1] at h
  · simp only [h1, ite_false, Option.some.injEq] at h
    cases w <;> simp at h <;> omega

/-- **Grenze (§ 82 Abs 5):** Schluss des Geschäftsjahres am 31. 12. 2025, Beschluss am 20. 6. 2026: Kenntnis am 31. 12. 2025 genügt nicht, am 1. 1. 2026 schon, am 19. 6. auch, am 20. 6. `offen`, am 21. 6. nicht; nie bekannt: nicht. Nicht erheblich: nicht; offen: `offen`. Beschluss am Tag des Schlusses: `none`. -/
theorem abs5_82_grenze :
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2025 12 31)) .ja .ja = some .nein ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 1 1)) .ja .ja = some .ja ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 6 19)) .ja .ja = some .ja ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 6 20)) .ja .ja = some .offen ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 6 21)) .ja .ja = some .nein ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) none .ja .ja = some .nein ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 1 1)) .nein .ja = some .nein ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 1 1)) .ja .nein = some .nein ∧
    abs5_82 (kt 2025 12 31) (kt 2026 6 20) (some (kt 2026 1 1)) .ja .offen = some .offen ∧
    abs5_82 (kt 2025 12 31) (kt 2026 1 1) (some (kt 2026 1 1)) .ja .ja = some .offen ∧
    abs5_82 (kt 2025 12 31) (kt 2025 12 31) none .ja .ja = none := by decide +kernel

/-- **Grenze (§ 82 Abs 2):** Verteilbar 10 000 Euro, eingezahlt 700 von 1 000 Euro: Anteil 7 000 Euro; 7 000,01 Euro ausgeschlossen; mit besonderer Bestimmung ‚nicht geregelt‘; nichts eingezahlt oder eigene über der Summe: `none`. Abgerundet: 100 Cent zu einem Drittel ergeben 33 Cent. -/
theorem gewinnanteil82_grenze :
    anspruchAufGewinnanteil82 false 1000000 70000 100000 700000 = some .besteht ∧
    anspruchAufGewinnanteil82 false 1000000 70000 100000 700001 = some .ausgeschlossen ∧
    anspruchAufGewinnanteil82 true 1000000 70000 100000 700001 = some .nichtGeregelt ∧
    anspruchAufGewinnanteil82 true 1000000 70000 100000 1000000 = some .nichtGeregelt ∧
    anspruchAufGewinnanteil82 true 1000000 70000 100000 1000001 = some .ausgeschlossen ∧
    anspruchAufGewinnanteil82 false 1000000 0 0 0 = none ∧
    anspruchAufGewinnanteil82 false 1000000 100001 100000 0 = none ∧
    anteil82 1000000 70000 100000 = some 700000 ∧ anteil82 100 1 3 = some 33 ∧
    anteil82 100 0 0 = none ∧ anteil82 100 4 3 = none := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 82 Abs 1 und 5, für alle Beträge):** Ist nicht mehr ausgeschlossen als der Bilanzgewinn, rechnet `verteilbarerBetrag82` bei greifendem Abs 5 wie `Gesellschafter.ausschuettbar` mit der Schmälerung, bei nicht greifendem wie `Gesellschafter.ausschuettbar` ohne Schmälerung. -/
theorem verteilbar82_wie_ausschuettbar (b : Int) (a s : Nat) (h : a ≤ b.toNat) :
    verteilbarerBetrag82 b a s .ja =
      some ((Gesellschafter.ausschuettbar b a s).toNat, (Gesellschafter.ausschuettbar b a s).toNat) ∧
    verteilbarerBetrag82 b a s .nein =
      some ((Gesellschafter.ausschuettbar b a 0).toNat, (Gesellschafter.ausschuettbar b a 0).toNat) := by
  have h1 : ¬ b.toNat < a := by omega
  simp only [verteilbarerBetrag82, h1, ite_false, Gesellschafter.ausschuettbar, Option.some.injEq, Prod.mk.injEq]
  omega

/-- **Abweichung von `GmbHG.Gesellschafter`:** `Gesellschafter.ausschuettbar` zieht eine Schmälerung von 3 000 Euro ab, auch wenn die Voraussetzungen des Abs 5 nicht vorliegen (hier: 10 000 Euro verteilbar), und nimmt einen ausgeschlossenen Betrag über dem Bilanzgewinn hin (0), wo dieses Modul `none` gibt. -/
theorem verteilbar82_abweichung :
    Gesellschafter.ausschuettbar 1000000 0 300000 = 700000 ∧ verteilbarerBetrag82 1000000 0 300000 .nein = some (1000000, 1000000) ∧
    Gesellschafter.ausschuettbar 1000000 2000000 0 = 0 ∧ verteilbarerBetrag82 1000000 2000000 0 .nein = none := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 82 Abs 2, für alle Beträge):** Bei einer Summe der eingezahlten Stammeinlagen über null und einer eigenen nicht darüber rechnet `anteil82` wie `Gesellschafter.anteil`. Abweichung bei null: `Gesellschafter.anteil` gibt 0, `anteil82` `none`. -/
theorem anteil82_wie_gesellschafter (b e s : Nat) (hs : 0 < s) (he : e ≤ s) :
    anteil82 b e s = some (Gesellschafter.anteil b e s) ∧ Gesellschafter.anteil 100 0 0 = 0 ∧ anteil82 100 0 0 = none := by
  have h1 : ¬ (s = 0 ∨ s < e) := by omega
  refine ⟨?_, by decide, by decide⟩
  simp [anteil82, Gesellschafter.anteil, h1]

/-- § 82 Abs 3 und 4: Zinsen von bestimmter Höhe ausgeschlossen, sonst ‚nicht geregelt‘, offen `offen`. Vergütung für Nebenleistungen bis zum Wert befugt, ein Cent darüber ‚nicht geregelt‘; ohne Nebenleistungspflicht ‚nicht geregelt‘; offene Bemessung `offen`, aber über dem Wert feststehend ‚nicht geregelt‘. -/
theorem zinsen82_verguetung82_beispiele :
    zinsen82 .ja = .ausgeschlossen ∧ zinsen82 .nein = .nichtGeregelt ∧ zinsen82 .offen = .offen ∧
    verguetung82 true .ja 50000 50000 = .besteht ∧ verguetung82 true .ja 50000 50001 = .nichtGeregelt ∧
    verguetung82 false .ja 50000 40000 = .nichtGeregelt ∧ verguetung82 true .offen 50000 40000 = .offen ∧
    verguetung82 true .offen 50000 50001 = .nichtGeregelt ∧ verguetung82 true .nein 50000 40000 = .nichtGeregelt := by decide

/-- **§ 82 Abs 4 und RS0105532:** Eine Vergütung über dem Wert der Nebenleistungen deckt Abs 4 nicht; ohne gleichwertige Gegenleistung für den Teil darüber ist sie nach der Rechtsprechung verboten, nach dem Wortlaut `offen`. -/
theorem verguetung82_ueber_dem_wert :
    verguetung82 true .ja 50000 60000 = .nichtGeregelt ∧
    verbotNach82 .rechtsprechung .andereLeistung .nein .nein = .ja ∧
    verbotNach82 .wortlaut .andereLeistung .nein .nein = .offen := by decide

/-- **Spannung (§ 82 Abs 1, RS0105518, RS0105532, RS0120438):** Eine Leistung ohne gleichwertige Gegenleistung und ohne Fremdvergleich ist nach der Rechtsprechung verboten, nach dem Wortlaut `offen`; mit gleichwertiger Gegenleistung in beiden nicht; nach Fremdvergleich gedeckt nach der Rechtsprechung nicht verboten; Gewinnverwendung nie, Rückzahlung der Stammeinlage immer. Wo die Sichten abweichen, ist der Wortlaut `offen` (`verbot82_abweichung_offen`). -/
theorem verbot82_wortlaut_und_rechtsprechung :
    verbotNach82 .wortlaut .andereLeistung .nein .nein = .offen ∧ verbotNach82 .rechtsprechung .andereLeistung .nein .nein = .ja ∧
    verbotNach82 .wortlaut .andereLeistung .ja .nein = .nein ∧ verbotNach82 .rechtsprechung .andereLeistung .ja .nein = .nein ∧
    verbotNach82 .rechtsprechung .andereLeistung .nein .ja = .nein ∧ verbotNach82 .rechtsprechung .andereLeistung .offen .nein = .offen ∧
    verbotNach82 .rechtsprechung .gewinnverwendung .nein .nein = .nein ∧ verbotNach82 .wortlaut .rueckzahlungDerStammeinlage .ja .ja = .ja ∧
    verbotNach82 .wortlaut .andereLeistung .offen .nein = .offen ∧ verbotNach82 .rechtsprechung .andereLeistung .nein .offen = .offen := by decide

/-- **Satz (§ 82 Abs 1, für alle Eingaben):** Weichen Wortlaut und Rechtsprechung ab, ist das Ergebnis des Wortlauts `offen`: Wo die Rechtsprechung ein Verbot annimmt, schweigt der Wortlaut, und wo der Wortlaut nicht verbietet, verbietet auch die Rechtsprechung nicht. Eine eigene Definition für beide Sichten zusammen erübrigt sich deshalb (sie ergäbe stets den Wortlaut). -/
theorem verbot82_abweichung_offen (l : Leistung82) (g f : Wertung)
    (h : verbotNach82 .wortlaut l g f ≠ verbotNach82 .rechtsprechung l g f) : verbotNach82 .wortlaut l g f = .offen := by
  revert h; cases l <;> cases g <;> cases f <;> decide

/-- **Spannung (RS0105535):** Nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung nichtig bei verbotenem Geschäft; nicht verboten: ‚nicht geregelt‘. -/
theorem nichtig82_beispiele :
    nichtig82 .wortlaut .ja = .nichtGeregelt ∧ nichtig82 .rechtsprechung .ja = .besteht ∧
    nichtig82 .rechtsprechung .nein = .nichtGeregelt ∧ nichtig82 .rechtsprechung .offen = .offen := by decide

/-- **Abgleich mit `Pruefungen.Gesellschaftsvertrag` (§ 82 Abs 1 und 3):** Zinsen von bestimmter Höhe und die Rückforderung der Stammeinlage sind hier ausgeschlossen; die Prüfung behandelt die entsprechenden Klauseln als ohne rechtliche Wirkung. Kein Widerspruch. -/
theorem klauseln82_wie_pruefung :
    zinsen82 .ja = .ausgeschlossen ∧
    Pruefungen.Gesellschaftsvertrag.Klausel.folge .zinsenAnGesellschafter = .ohneRechtlicheWirkung ∧
    anspruch82 .rueckforderungDerStammeinlage true = .ausgeschlossen ∧
    Pruefungen.Gesellschaftsvertrag.Klausel.folge .stammeinlageRueckforderbar = .ohneRechtlicheWirkung := by decide

/-- § 83 Abs 1: Verbotene Zahlung zu seinen Gunsten: Rückersatz; gegen Vertrag oder Beschluss ebenso; kein Verstoß oder nicht zu seinen Gunsten: ‚nicht geregelt‘; gutgläubig als Gewinnanteil bezogen: ausgeschlossen, auch bei offenem Verstoß; bösgläubig: Rückersatz; offener guter Glaube: `offen`; ohne Gewinnanteil schützt der gute Glaube nicht. -/
theorem rueckersatz83_beispiele :
    rueckersatz83 .ja .ja .nein .nein false .nein = .besteht ∧ rueckersatz83 .ja .nein .ja .nein false .nein = .besteht ∧
    rueckersatz83 .ja .nein .nein .ja false .nein = .besteht ∧ rueckersatz83 .ja .nein .nein .nein false .nein = .nichtGeregelt ∧
    rueckersatz83 .nein .ja .ja .ja false .nein = .nichtGeregelt ∧ rueckersatz83 .ja .ja .nein .nein true .ja = .ausgeschlossen ∧
    rueckersatz83 .ja .offen .nein .nein true .ja = .ausgeschlossen ∧ rueckersatz83 .ja .ja .nein .nein true .nein = .besteht ∧
    rueckersatz83 .ja .ja .nein .nein true .offen = .offen ∧ rueckersatz83 .ja .ja .nein .nein false .ja = .besteht ∧
    rueckersatz83 .offen .ja .nein .nein false .nein = .offen ∧ rueckersatz83 .ja .offen .nein .nein false .nein = .offen := by decide

/-- **Spannung (RS0105536) und RS0135270:** Ein Dritter nach dem Wortlaut ‚nicht geregelt‘; nach der Rechtsprechung bei Kollusion oder grober Fahrlässigkeit rückgabepflichtig, ohne beides ‚nicht geregelt‘. Der mittelbare Gesellschafter haftet wie der unmittelbare nur als alleiniger Anteilseigner und Geschäftsführer der Zwischengesellschaft. -/
theorem dritter83_wortlaut_und_rechtsprechung :
    rueckgabeDritter83 .wortlaut .ja .ja .ja = .nichtGeregelt ∧ rueckgabeDritter83 .rechtsprechung .ja .ja .nein = .besteht ∧
    rueckgabeDritter83 .rechtsprechung .ja .nein .ja = .besteht ∧ rueckgabeDritter83 .rechtsprechung .ja .nein .nein = .nichtGeregelt ∧
    rueckgabeDritter83 .rechtsprechung .nein .ja .ja = .nichtGeregelt ∧ rueckgabeDritter83 .rechtsprechung .ja .offen .nein = .offen ∧
    rueckersatzMittelbarer83 true true .besteht = .besteht ∧ rueckersatzMittelbarer83 true false .besteht = .nichtGeregelt ∧
    rueckersatzMittelbarer83 false true .besteht = .nichtGeregelt ∧ rueckersatzMittelbarer83 true true .offen = .offen := by decide

/-- **Abgleich mit `GmbHG.Haftung25` (§ 83 Abs 1 und § 25 Abs 3 Z 1, für alle Wertungen):** Hat der Gesellschafter Zinsen oder Gewinnanteile (nicht gutgläubig als Gewinnanteil) empfangen und ist offen, feststehend oder ausgeschlossen, ob dies gegen das Gesetz verstößt, haftet er genau so nach § 83 Abs 1, wie die Geschäftsführer nach § 25 Abs 3 Z 1 ersatzpflichtig sind. -/
theorem rueckersatz83_wie_25 (w : Wertung) :
    rueckersatz83 .ja w .nein .nein false .nein = Haftung25.ersatzpflichtZ1_25 .zinsenOderGewinnanteile .ja w := by
  cases w <;> decide

/-- **Abweichung von `GmbHG.Haftung25` (§ 83 Abs 1 Satz 2):** Einen gutgläubig bezogenen Gewinnanteil muss der Gesellschafter nicht zurückzahlen; die Geschäftsführer sind für die verbotene Auszahlung trotzdem ersatzpflichtig. -/
theorem gutglaeubig83_und_25 :
    rueckersatz83 .ja .ja .nein .nein true .ja = .ausgeschlossen ∧
    Haftung25.ersatzpflichtZ1_25 .zinsenOderGewinnanteile .ja .ja = .besteht := by decide

/-- **§ 83 Abs 2:** Stammkapital 10 000 Euro, Reinvermögen 15 000 Euro, Zahlung 8 000 Euro: Abgang 3 000 Euro; bei 18 000 Euro Reinvermögen kein Abgang; bei Unterbilanz (8 000 Euro) die ganze Zahlung von 1 000 Euro; keine Zahlung `none`. Haftung, wenn weder vom Empfänger noch von den Geschäftsführern zu erlangen; sonst ‚nicht geregelt‘; ohne Abgang ‚nicht geregelt‘; ohne Rückersatz ‚nicht geregelt‘. -/
theorem abgang83_beispiele :
    abgang83 1000000 1500000 800000 = some 300000 ∧ abgang83 1000000 1800000 800000 = some 0 ∧
    abgang83 1000000 1799999 800000 = some 1 ∧
    abgang83 1000000 800000 100000 = some 100000 ∧ abgang83 1000000 1500000 0 = none ∧
    ausfallhaftung83 .besteht .ja .ja 300000 = .besteht ∧ ausfallhaftung83 .besteht .ja .nein 300000 = .nichtGeregelt ∧
    ausfallhaftung83 .besteht .ja .ja 0 = .nichtGeregelt ∧ ausfallhaftung83 .ausgeschlossen .ja .ja 300000 = .nichtGeregelt ∧
    ausfallhaftung83 .nichtGeregelt .ja .ja 300000 = .nichtGeregelt ∧
    ausfallhaftung83 .besteht .offen .ja 300000 = .offen ∧ ausfallhaftung83 .offen .ja .ja 300000 = .offen := by decide

/-- **Grenze (§ 83 Abs 2 und 3, wie § 70):** Abgang 3 000 Euro, eigene Stammeinlage 4 000 Euro, ein anderer mit 6 000 Euro: 1 200 Euro, ein Cent mehr ‚nicht geregelt‘; ist vom anderen nichts zu erlangen, 3 000 Euro. Eigene Stammeinlage null: `none`. -/
theorem beitrag83_grenze :
    beitrag83 400000 [(600000, true)] 300000 120000 = some .besteht ∧
    beitrag83 400000 [(600000, true)] 300000 120001 = some .nichtGeregelt ∧
    beitrag83 400000 [(600000, false)] 300000 300000 = some .besteht ∧
    beitrag83 0 [(600000, true)] 300000 0 = none := by decide

/-- **Abgleich mit `GmbHG.Kaduzierung66` (§ 83 Abs 4 und § 71, für alle Beträge):** Der Erlass des Rückersatzes oder des Beitrags ist wie der Erlass nach § 71 ganz ausgeschlossen. -/
theorem erlass83_wie_71 (b e : Nat) :
    erlass83 .rueckersatz b e = Kaduzierung66.erlass71 .haftungDesVormanns67 b e ∧
    erlass83 .ausfallhaftung b e = Kaduzierung66.erlass71 .ausfallhaftung70 b e := by
  simp [erlass83, Kaduzierung66.erlass71]

/-- **Abweichung von § 25 Abs 7 mit § 10 Abs 6 (`GmbHG.Haftung25`):** Ein Erlass von 1 000 Euro ist nach § 83 Abs 4 ganz ausgeschlossen; der Verzicht auf einen Ersatzanspruch nach § 25 ist nur soweit unwirksam, als der Ersatz zur Befriedigung der Gläubiger erforderlich ist (hier 400 Euro). Andere Verpflichtungen und unmögliche Beträge. -/
theorem erlass83_und_25 :
    erlass83 .rueckersatz 100000 100000 = some .ausgeschlossen ∧
    Haftung25.unwirksamerTeilVerzicht25 true 100000 (some 40000) = some 40000 ∧
    erlass83 .andere 100000 100000 = some .nichtGeregelt ∧ erlass83 .rueckersatz 100000 0 = none ∧
    erlass83 .rueckersatz 100000 100001 = none := by decide

/-- **§ 83 Abs 5, Fristende auf einem Feiertag:** Zahlung (Beginn) am Dienstag, 8. 12. 2026: Die fünf Jahre enden rechnerisch am Feiertag, Montag, 8. 12. 2031; beide Rahmen verschieben auf Dienstag, 9. 12. 2031. Klage am 9. 12.: nicht verjährt; am 10. 12.: verjährt; mit bewiesener Kenntnis ‚nicht geregelt‘, mit offener `offen`. Klage am Tag des Beginns nicht verjährt, davor `none`. -/
theorem verjaehrung83_feiertag :
    Haftung25.fuenfJahreAb25 (argKalender .offen) (kt 2026 12 8).val = .am (tagNr 2031 12 9) ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2031 12 9) .nein = some .ausgeschlossen ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2031 12 10) .nein = some .besteht ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2031 12 10) .ja = some .nichtGeregelt ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2031 12 10) .offen = some .offen ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2031 12 9) .ja = some .ausgeschlossen ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2026 12 8) .nein = some .ausgeschlossen ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 8) (kt 2026 12 7) .nein = none := by decide +kernel

/-- **§ 83 Abs 5, Samstag (offener Rahmen):** Beginn am 5. 12. 2026: Ende rechnerisch am Freitag, 5. 12. 2031? Nein: am Freitag, also kein Unterschied; Beginn am 6. 12. 2026: rechnerisch Samstag, 6. 12. 2031, nach § 903 Satz 3 ABGB dort, nach Art 5 EuFrÜb Montag, 8. 12., Feiertag, also Dienstag, 9. 12. Klage am 6. 12. nicht verjährt, am 9. 12. `offen`, am 10. 12. verjährt. -/
theorem verjaehrung83_samstag :
    Haftung25.fuenfJahreAb25 (argKalender .offen) (kt 2026 12 6).val = .offen (tagNr 2031 12 6) (tagNr 2031 12 9) ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 6) (kt 2031 12 6) .nein = some .ausgeschlossen ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 6) (kt 2031 12 9) .nein = some .offen ∧
    verjaehrung83 (argKalender .offen) (kt 2026 12 6) (kt 2031 12 10) .nein = some .besteht := by decide +kernel

/-- **Spannung (lange Frist des Bereicherungsrechts, siehe Kopf):** Klage am 10. 12. 2031 nach Beginn am 8. 12. 2026: nach dem Wortlaut verjährt, nach der Rechtsprechung ‚nicht geregelt‘ (Bereicherungsrecht mit langer Frist); vor dem Ende in beiden nicht verjährt. -/
theorem verjaehrung83_wortlaut_und_rechtsprechung :
    rueckforderungVerjaehrt83 .wortlaut (argKalender .offen) (kt 2026 12 8) (kt 2031 12 10) .nein = some .besteht ∧
    rueckforderungVerjaehrt83 .rechtsprechung (argKalender .offen) (kt 2026 12 8) (kt 2031 12 10) .nein = some .nichtGeregelt ∧
    rueckforderungVerjaehrt83 .rechtsprechung (argKalender .offen) (kt 2026 12 8) (kt 2031 12 9) .nein = some .ausgeschlossen ∧
    rueckforderungVerjaehrt83 .wortlaut (argKalender .offen) (kt 2026 12 8) (kt 2031 12 9) .nein = some .ausgeschlossen := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Haftung25` (§ 83 Abs 5 und § 25 Abs 6, für alle Tage):** Ohne bewiesene Kenntnis ist der Anspruch genau dann nicht verjährt, wenn eine Klage nach § 25 Abs 6 mit gleichem Beginn rechtzeitig wäre. -/
theorem verjaehrung83_wie_25 (k : Fristkalender) (b kl : KalenderTag) :
    verjaehrung83 k b kl .nein = some .ausgeschlossen ↔ Haftung25.fuenfJahreRechtzeitig25 k b.val kl.val = some .ja := by
  unfold verjaehrung83 Haftung25.fuenfJahreRechtzeitig25 Haftung25.verjaehrungsende25
  by_cases h : kl.val.toTag < b.val.toTag
  · simp [h]
  · simp only [h, ite_false]
    cases (Haftung25.fuenfJahreAb25 k b.val).rechtzeitig kl.val.toTag <;> simp

/-- Ein Jahresabschluss ohne Auflösungen, Zuweisungen und Vorträge (für den Abgleich mit `UGB.EigenkapitalGuV`). -/
def musterVerwendung82 : UGB.EigenkapitalGuV.Verwendung :=
  { steuernVomEinkommen := 0, sonstigeSteuern := 0, aufloesungKapitalruecklagen := 0, aufloesungGewinnruecklagen := 0,
    zuweisungGewinnruecklagen := 0, gewinnabfuehrung := 0, gewinnvortrag := 0 }

/-- **Abgleich mit `UGB.EigenkapitalGuV` (§ 82 Abs 1 und § 235 UGB):** Jahresüberschuss 10 000 Euro ergibt den Bilanzgewinn 10 000 Euro (`EigenkapitalGuV.bilanzgewinn`), verteilbar 10 000 Euro; bei 700 von 1 000 Euro eingezahlt hat der Gesellschafter Anspruch auf 7 000 Euro (`besteht`), § 235 UGB sperrt diese Ausschüttung nicht, gibt aber nur `offen` (er gewährt keinen Anspruch). Über dem Bilanzgewinn schließen beide aus. Ein Jahresfehlbetrag ergibt nichts Verteilbares. -/
theorem bilanzgewinn82_und_235 :
    UGB.EigenkapitalGuV.bilanzgewinn 1000000 musterVerwendung82 = 1000000 ∧
    verteilbarerBetrag82 (UGB.EigenkapitalGuV.bilanzgewinn 1000000 musterVerwendung82) 0 0 .nein = some (1000000, 1000000) ∧
    anspruchAufGewinnanteil82 false 1000000 70000 100000 700000 = some .besteht ∧
    UGB.EigenkapitalGuV.ausschuettungErgebnis ⟨1000000, 0, 700000, 0, 0, 0, 0⟩ = .offen ∧
    anspruchAufGewinnanteil82 false 1000000 100000 100000 1000001 = some .ausgeschlossen ∧
    UGB.EigenkapitalGuV.ausschuettungErgebnis ⟨1000000, 0, 1000001, 0, 0, 0, 0⟩ = .nein ∧
    verteilbarerBetrag82 (UGB.EigenkapitalGuV.bilanzgewinn (-1) musterVerwendung82) 0 0 .nein = some (0, 0) := by decide

end AustrianLawLean.GmbHG.Kapitalerhaltung82
