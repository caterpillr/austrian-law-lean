import AustrianLawLean.EO.Vermoegensrecht326
import AustrianLawLean.EO.Zwangsverwalter106
import AustrianLawLean.EO.Ertraege113
import AustrianLawLean.EO.Rechnungslegung83
import AustrianLawLean.EO.Taetigkeit81

/-!
# Zwangsverwaltung, Vermietung und Verpachtung, Versteigerung von Vermögensrechten (§§ 332 bis 334 EO)

Welche Vermögensrechte durch Zwangsverwaltung verwertet werden können, dass die Bestimmungen über die Zwangsverwaltung von Liegenschaften sinngemäß gelten, wer vor der Genehmigung von Verfügungen einzuvernehmen und zu Einwendungen und Beschwerden berechtigt ist, welche Zinse der Zwangsverwalter unmittelbar aus den Erträgnissen berichtigt und wann die Zwangsverwaltung eines befristeten Rechts endet (§ 332); wann durch Vermietung oder Verpachtung verwertet wird, bis wann der Bestandvertrag Gläubiger und Verpflichtetem zu übersenden ist und wann der Verwalter das Bestandverhältnis auflösen kann (§ 333); dass öffentlich nur versteigert wird, wenn das mehr bringt als ein Verkauf (§ 334). Die gemeinsamen Typen kommen aus `Vermoegensrecht326` (`Vermoegensrecht326.Verwertungsart331`, `Vermoegensrecht326.Gegenstand331`, `Vermoegensrecht326.Verwerter330`). Die Verfügungen rechnet das Modul über `Zwangsverwalter106.beduerftig112` und `Vermoegensrecht326.genehmigungspflichtig331`, die Beschwerden über `Rechnungslegung83.beschwerde84`, die Auslagen über `Ertraege113.unmittelbar120`, die Rückwärtsfrist über `Grundlagen.Fristende.Fristfunktion.rueckwaerts` mit `Saeumnis55a.Zaehlung59a` (wie `Taetigkeit81.bekanntgabeEnde81`), das Ende des befristeten Rechts über `Grundlagen.Fristende.Fristfunktion.zeitablauf`, die Lesarten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 332 (`NOR40233852`), § 333 (`NOR40233853`), § 334 (`NOR40233854`).

Zitierte Normen außerhalb der Fassung: EO § 81 Abs 5 Satz 1 (`NOR40233615`, in `Taetigkeit81`, über `Taetigkeit81.bekanntgabeEnde81`), § 84 Abs 3 (`NOR40233625`, in `Rechnungslegung83`, über `Rechnungslegung83.beschwerde84`), §§ 97 bis 132 (nur im Text als Bereich des Verweises in § 332 Abs 2 Satz 1, abgebildet in `Zwangsverwaltung97` und den folgenden Modulen), § 112 (`NOR40237086`, in `Zwangsverwalter106`, über `Zwangsverwalter106.beduerftig112` und `Zwangsverwalter106.einvernehmung112`), § 120 (`NOR40233685`, in `Ertraege113`, über `Ertraege113.unmittelbar120`), § 331 (`NOR40233851`, in `Vermoegensrecht326`, über `Vermoegensrecht326.art331`, `Vermoegensrecht326.genehmigungspflichtig331` und `Vermoegensrecht326.genehmigung331`); ABGB § 1118 (Gesetzesnummer 10001622, `NOR12018848`, nur im Docstring von `aufloesungNach333`).

Zitate:
* **§ 332 EO:**
  * § 332 Abs 1 Satz 1: „Durch Zwangsverwaltung können insbesondere verwertet werden“
  * § 332 Abs 1 Z 1: „Rechte auf den wiederholten Bezug von Früchten,“
  * § 332 Abs 1 Z 2: „Rechte, die eine andere zu Gunsten des betreibenden Gläubigers verwertbare Benützung beweglicher oder unbeweglicher Sachen gewähren,“
  * § 332 Abs 1 Z 3: „Jagd- und Fischereirechte sowie“
  * § 332 Abs 1 Z 4: „Gesellschaftsanteile.“
  * § 332 Abs 2 Satz 1: „Auf die Zwangsverwaltung sind die Bestimmungen über die Zwangsverwaltung von Liegenschaften sinngemäß anzuwenden.“
  * § 332 Abs 2 Satz 2: „Vor der Genehmigung der in §§ 112 und 331 Abs. 2 bezeichneten Verfügungen ist der Eigentümer der Sache einzuvernehmen, auf welche sich das gepfändete Recht bezieht.“
  * § 332 Abs 2 Satz 3: „Er ist auch zu Einwendungen und Beschwerden im Sinne des § 84 berechtigt.“
  * § 332 Abs 3: „Steht dem Verpflichteten das gepfändete Recht gegen einen bestimmten Zins oder gegen andere periodische Leistungen zu, so gehören diese Leistungen zu den vom Zwangsverwalter unmittelbar aus den Verwaltungserträgnissen zu berichtigenden Auslagen.“
  * § 332 Abs 4: „Ist das gepfändete Vermögensrecht befristet, so endet die Zwangsverwaltung mit Ablauf der Zeit, für die das gepfändete Recht des Verpflichteten besteht.“
* **§ 333 EO:**
  * § 333 Abs 1: „Das Vermögensrecht kann durch Vermietung oder Verpachtung verwertet werden, wenn hiebei unter Berücksichtigung der Kosten ein höherer Erlös als durch eine Zwangsverwaltung erzielt werden kann.“
  * § 333 Abs 2: „Der Bestandvertrag ist dem Gläubiger und dem Verpflichteten mindestens 14 Tage vor Vertragsabschluss zu übersenden.“
  * § 333 Abs 3: „Zahlt der Bestandnehmer den Pachtzins trotz Mahnung nicht, so ist der Verwalter berechtigt, das Bestandverhältnis aufzulösen.“
* **§ 334 EO:**
  * § 334: „Ein Vermögensrecht, sowie daraus hervorgehende Forderungen oder Ansprüche oder daraus erlangte Sachen dürfen nur dann öffentlich versteigert werden, wenn hiebei unter Berücksichtigung der Kosten ein höherer Erlös als bei einem Verkauf erzielt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 332 (12 Treffer), § 333 (30 Treffer), § 334 (24 Treffer); zu allen drei Paragraphen sind nur die ersten zehn gelesen. Die Treffer betreffen die Gliederung vor der Gesamtreform des Exekutionsrechts 2021 (§ 332 alt: Verkauf, § 333 alt: Ermächtigung, § 334 alt: Zwangsverwaltung). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 332, OGH **RS0004040** (`ECLI:AT:OGH0002:1973:RS0004040`, 3Ob16/73; 3Ob17/73; 3Ob194/82; 3Ob99/83; 3Ob52/86; 3Ob135/87; 3Ob180/88; 3Ob41/94; 3Ob114/98f; 3Ob88/04v; 3Ob217/05s; 3Ob16/06h; 3Ob225/07w; 3Ob126/09i; 5Ob84/12g; 2012-10-23): »Bei Bewilligung der Pfändung ist zu prüfen, ob das Recht, dessen Pfändung beantragt wird, einer Verwertung zugänglich ist (SZ 10/136).« Einordnung: Rechtssatz zu einer früheren Fassung (Prüfung der Verwertbarkeit bei der Bewilligung der Pfändung): Verfahren, nicht modelliert.
* § 332, OGH **RS0120340** (`ECLI:AT:OGH0002:2005:RS0120340`, 3Ob215/05x; 3Ob83/08i; 3Ob196/09h; 2009-11-25): »Bei der zwangsweisen Veräußerung von GmbH-Anteilen ist der Schätzwert nicht beschlussmäßig festzusetzen; er ist nach allfälliger Ergänzung, Richtigstellung und Verbesserung dem Verwertungsverfahren zugrunde zu legen. Die Parteien des Exekutionsverfahrens haben kein Rekursrecht gegen die (beschlussmäßige) Bekanntgabe des Schätzwerts, ebensowenig gegen allfällige Entscheidungen über ihre Einwendungen.« Einordnung: Schätzwert bei der Veräußerung von GmbH-Anteilen und Rekurs dagegen: Verfahren, nicht modelliert.
* § 332, OGH **RS0123586** (`ECLI:AT:OGH0002:2008:RS0123586`, 3Ob83/08i; 3Ob196/09h; 2009-11-25): »Eine im Exekutionsverfahren als Drittschuldnerin auftretende und im Fall der Übertragung eines vinkulierten Geschäftsanteils gemäß § 76 Abs 4 GmbHG zustimmungsberechtigte Gesellschaft mbH ist gegen den vom Exekutionsgericht festgestellten Schätzwert und die angeordnete Verwertungsart nicht rekurslegitimiert. Gleiches gilt für die Gesellschafter und Geschäftsführer der Gesellschaft mbH.« Einordnung: Rekurslegitimation der Gesellschaft und ihrer Organe: Verfahren, nicht modelliert.
* § 332, OGH **RS0107703** (`ECLI:AT:OGH0002:1997:RS0107703`, 3Ob106/97b; 3Ob212/08k; 2008-11-19): »Werden gegen einen Anspruch, aufgrund dessen eine Exekution auf Pfändung und Verwertung von Geschäftsanteilen an einer Gesellschaft mit beschränkter Haftung geführt wird, Einwendungen nach § 35 EO erhoben, ist die Behauptung und Bescheinigung eines Vermögensnachteiles im Sinne des § 44 Abs 1 EO entbehrlich.« Einordnung: Vermögensnachteil nach § 44 Abs 1 bei Einwendungen: nicht modelliert.
* § 332, OGH **RS0124283** (`ECLI:AT:OGH0002:2008:RS0124283`, 3Ob172/08b; 2008-11-19): »Eine analoge (beziehungsweise entsprechende) Anwendung von § 76 Abs4 GmbHG kommt jedenfalls dann nicht in Betracht, wenn in concreto die satzungsmäßige Übertragungsbeschränkung für Geschäftsanteile einer GmbH nur zugunsten von weiteren Gesellschaftern angeordnet ist, solche aber nicht vorhanden sind.« Einordnung: Analogie zu § 76 Abs 4 GmbHG: nicht modelliert.
* § 332, OGH **RS0087047** (`ECLI:AT:OGH0002:1995:RS0087047`, 3Ob186/94; 3Ob106/97b; 3Ob207/99h; 3Ob249/00i; 3Ob215/05x; 3Ob83/08i; 2Ob138/08w; 3Ob212/08k; 3Ob172/08b; 2008-11-19): »Die Verwertung von Gesellschaft mit beschränkter Haftung-Geschäftsanteilen geschieht ausschließlich durch Verkauf (§ 332 EO). Hiebei ist die Bestimmung des § 76 Abs 4 GmbHG zu beachten.« Einordnung: **Novelle** (siehe Spannungen): `zwangsverwaltung332` (Gesellschaftsanteile).
* § 332, OGH **RS0124328** (`ECLI:AT:OGH0002:2008:RS0124328`, 3Ob207/08z; 2008-11-19): »Wenn nach Pfändung von Markenrechten (§ 331 Abs 1 EO) noch vor Bewilligung der Verwertungsart der Zwangsverpachtung (§ 340 Abs 1 EO) das Exekutionsgericht die vom Betreibenden vorgelegten Pachtbedingungen genehmigt, steht dem Verpflichteten das Rekursrecht zu. Seine Beschwer ist trotz des Umstands zu bejahen, dass das Exekutionsgericht im fortgesetzten Verfahren eine andere Verwertungsart (Verkauf der Markenrechte gemäß § 332 Abs 1 EO oder die Zwangsverwaltung gemäß § 334 Abs 1 EO) beschließen könnte.« Einordnung: Rekursrecht des Verpflichteten bei Genehmigung von Pachtbedingungen (Gliederung vor 2021): Verfahren, nicht modelliert.
* § 332, OGH **RS0004067** (`ECLI:AT:OGH0002:1962:RS0004067`, 3Ob109/62; 3Ob268/03y; 2004-01-28): »Die Verwertungsart ist von der betreibenden Partei zu beantragen, der Verpflichtete hierüber anzuhören; sodann hat das Gericht zu entscheiden. Ist dies geschehen und liegt kein Fall des § 332 Abs 1 EO vor, dann kann das Gericht keinesfalls die Verwertung im Wege der öffentlichen Versteigerung beschliessen, die vom Gesetze selbst nur subsidiär als letzter Ausweg genannt ist.« Einordnung: Rechtssatz zu einer früheren Fassung: die Versteigerung nur als letzter Ausweg entspricht heute § 334 (`versteigerung334`, höherer Erlös als beim Verkauf); Antrag und Anhörung zur Verwertungsart sind nicht modelliert.
* § 332, OGH **RS0118677** (`ECLI:AT:OGH0002:2004:RS0118677`, 3Ob268/03y; 2004-01-28): »Die exekutive Verwertung eines Fruchtgenussrechts hat jedenfalls zunächst durch Zwangsverwaltung oder Zwangsverpachtung zu erfolgen. Unter den Voraussetzungen des §332 Abs1 EO ist jedoch auch die grundsätzliche Verwertbarkeit solcher Rechte durch exekutiven Verkauf gegeben.« Einordnung: Rechtssatz zu einer früheren Fassung: ein Fruchtgenussrecht ‚zunächst‘ durch Zwangsverwaltung oder Zwangsverpachtung. Heute § 332 Abs 1 Z 1 (`zwangsverwaltung332`) und § 333 Abs 1 (`verwertung333`); eine Rangfolge nennt der geltende Wortlaut nicht, der Rechtssatz ist keine gleichrangige Sicht.
* § 332, OGH **RS0000654** (`ECLI:AT:OGH0002:1954:RS0000654`, 1Nd319/54; 3Ob108/95; 3Ob44/98m; 1998-10-07): »Als Exekutionsgericht zur Exekutionsführung auf einen Geschäftsanteil einer GesmbH. ist das Bezirksgericht am Sitze der Gesellschaft zuständig.« Einordnung: Zuständigkeit für die Exekution auf einen GmbH-Geschäftsanteil: nicht modelliert.
* § 333, OGH **RS0120752** (`ECLI:AT:OGH0002:2006:RS0120752`, 3Ob217/05s; 3Ob16/06h; 6Ob18/07a; 6Ob235/08i; 6Ob136/09g; 3Ob177/10s; 3Ob166/11z; 6Ob228/17y; 17Ob19/25f; 2026-02-25): »Die dem Stifter gegenüber einer Privatstiftung zustehenden Gesamtrechte unterliegen ungeachtet der Bestimmung des § 3 Abs 3 PSG der Exekution nach §§ 331 ff EO, wenn er sich das Recht auf Widerruf vorbehielt und nach der Stiftungserklärung oder nach § 36 Abs 4 PSG zumindest zum Teil Letztbegünstigter ist, und/oder sich ein Änderungsrecht vorbehielt.« Einordnung: Gesamtrechte des Stifters (Gliederung vor 2021): siehe `Vermoegensrecht326`; hier nicht modelliert.
* § 333, OGH **RS0118768** (`ECLI:AT:OGH0002:2004:RS0118768`, 3Ob174/03i; 3Ob99/04m; 3Ob92/07m; 5Ob17/09z; 5Ob54/18d; 2018-04-10): »Bestandrechte nach dem WGG unterliegen der Exekution nach den §§ 331 ff EO wie andere Bestandrechte. Zufolge der Verweisung des § 20 WGG gilt die Exekutionsbeschränkung des § 42 Abs 4 MRG - mit der Rechtsfolge einer Einstellung nach § 39 Abs 1 Z 2 EO - auch hier, allerdings kommt als Verwertungsart auch die Ermächtigung des betreibenden Gläubigers gemäß § 333 EO in Betracht, das Rechtsverhältnis zu kündigen, um in weiterer Folge auf die gemäß § 17 WGG bei Beendigung des Bestandverhältnisses zustehenden Geldleistungen zu greifen. Das Vorliegen dieser Voraussetzungen ist bei der Pfändung (noch) nicht zu prüfen, die Bestimmung kommt vielmehr nach herrschender Ansicht erst im Verwertungsverfahren zum Tragen.« Einordnung: Rechtssatz zu einer früheren Fassung (Ermächtigung nach § 333 alt, heute § 330 Abs 3): Kündigung als Maßnahme in `Vermoegensrecht326.ermaechtigung330`; die Beschränkung nach MRG und WGG ist nicht modelliert.
* § 333, OGH **RS0004133** (`ECLI:AT:OGH0002:1983:RS0004133`, 3Ob169/83 (3Ob170/83); 3Ob257/16i; 2017-05-10): »Die im § 333 Abs 1 EO umschriebenen Ermächtigungen zielen aber insgesamt nur darauf ab, den betreibenden Gläubiger in die Rechtsstellung des Verpflichteten einzuführen, die diesem sonst zukam, um durch die Einleitung des Teilungs- oder Auseinandersetzungsverfahrens und dessen Abwicklung aus dem Miteigentumsrecht Vermögen zu schaffen, auf das im Sinne des § 331 Abs 2 EO sodann Exekution geführt werden kann.« Einordnung: Rechtssatz zu einer früheren Fassung (§ 333 Abs 1 alt, heute § 330 Abs 3 Satz 1): Ermächtigung zu Teilung und Auseinandersetzung, im Ergebnis wie `Vermoegensrecht326.ermaechtigung330`.
* § 333, OGH **RS0004000** (`ECLI:AT:OGH0002:1984:RS0004000`, 3Ob33/84; 3Ob217/05s; 3Ob16/06h; 3Ob257/16i; 2017-05-10): »Die Verwertung der gepfändeten Rechte des Verpflichteten gegenüber einer Bank aus einem abgeschlossenen Safevertrag geschieht dadurch, dass das Exekutionsgericht den betreibenden Gläubiger ermächtigt, das gepfändete Recht des Verpflichteten in dessen Namen zur einmaligen Ausübung, geltend zu machen. Nach der Erteilung dieser Ermächtigung ist der betreibende Gläubiger der Bank gegenüber zu all dem berechtigt, zu dem zuvor der Verpflichtete berechtigt war. Dabei ist es nur ein Streit um Worte, ob man hier den Ausdruck "Überweisung der gepfändeten Rechte aus dem Safevertrag" (wie § 308 EO) oder "Ermächtigung zur ....." (wie § 333 EO) verwendet.« Einordnung: Rechtssatz zu einer früheren Fassung (Rechte aus einem Safevertrag, heute § 337): nicht modelliert.
* § 333, OGH **RS0004040** (`ECLI:AT:OGH0002:1973:RS0004040`, 3Ob16/73; 3Ob17/73; 3Ob194/82; 3Ob99/83; 3Ob52/86; 3Ob135/87; 3Ob180/88; 3Ob41/94; 3Ob114/98f; 3Ob88/04v; 3Ob217/05s; 3Ob16/06h; 3Ob225/07w; 3Ob126/09i; 5Ob84/12g; 2012-10-23): »Bei Bewilligung der Pfändung ist zu prüfen, ob das Recht, dessen Pfändung beantragt wird, einer Verwertung zugänglich ist (SZ 10/136).« Einordnung: Rechtssatz zu einer früheren Fassung, wie zu § 332; nicht modelliert.
* § 333, OGH **RS0127121** (`ECLI:AT:OGH0002:2011:RS0127121`, 3Ob177/10s; 2011-07-14): »Ob der Betreibende im Verwertungsverfahren auch zur Ausübung des dem Stifter in der Stiftungserklärung eingeräumten Rechts, auf Bestellung und Abberufung von Mitgliedern des Beirats ermächtigt werden kann, um so Druck auf den Stiftungsvorstand in der Frage der Versorgung des Begünstigten aus den Erträgnissen ausüben zu können, ist hier noch nicht abschließend zu entscheiden, weil im Sinne des gebotenen stufenweisen Vorgehens das Verwertungsergebnis nach erfolgter Einsetzung des Stifters als Begünstigter abzuwarten ist.« Einordnung: Ermächtigung zu Rechten des Stifters (Gliederung vor 2021), offen gelassen: nicht modelliert.
* § 333, OGH **RS0127120** (`ECLI:AT:OGH0002:2011:RS0127120`, 3Ob177/10s; 2011-07-14): »Der betreibende Gläubiger kann anstelle des Stifters dazu ermächtigt werden, dessen Recht auf Bestimmung des Begünstigten auszuüben.« Einordnung: Ermächtigung zum Recht des Stifters auf Bestimmung des Begünstigten (Gliederung vor 2021): als Erklärung im Sinn des § 330 Abs 3 Satz 1 Eingabe in `Vermoegensrecht326.ermaechtigung330`, nicht eigens modelliert.
* § 333, OGH **RS0126312** (`ECLI:AT:OGH0002:2010:RS0126312`, 3Ob165/10a; 2010-10-13): »Der nach den §§ 331 ff EO betreibende Privatgläubiger eines Gesellschafters einer KEG (KG) ist nach erfolgter Kündigung (§ 135 UGB) und Auflösung der Gesellschaft am von den Gesellschaftern durchzuführenden Liquidationsverfahren (§ 146 Abs 1 UGB) noch nicht beteiligt. Er muss das Ergebnis der Liquidation abwarten und kann erst auf die danach dem Verpflichteten zukommenden Vermögenswerte exekutiv greifen, es sei denn, die Gesellschafter beschließen ‑ mit der Zustimmung des Privatgläubigers ‑ eine andere Verwertung des Gesellschaftsvermögens.« Einordnung: Privatgläubiger eines Gesellschafters nach Kündigung und Liquidation: nicht modelliert.
* § 333, OGH **RS0003934** (`ECLI:AT:OGH0002:1983:RS0003934`, 3Ob169/83 (3Ob170/83); 3Ob225/07w; 3Ob165/10a; 2010-10-13): »Bei der Verwertung nach § 333 Abs 1 EO handelt es sich um ein Vorverfahren, durch das dem Verpflichteten Werte verschafft werden sollen, auf die dann der betreibende Gläubiger Exekution führen kann. Der Inhalt der dazu erforderlichen Ermächtigung ist mit der Überweisung einer Geldforderung zur Einziehung (§ 308 EO) vergleichbar. Diese der Einziehungsüberweisung ähnliche Ermächtigung stellt die Rechte des betreibenden Gläubigers gleich denen des Verpflichteten. Die Lage des Miteigentümers darf durch die Exekution nicht beeinträchtigt werden und wird dies auch nicht, wenn nichts anderes eintritt als ein Wechsel in der Verfügungsbefugnis über das Recht aus der Gemeinschaft des Eigentums.« Einordnung: Rechtssatz zu einer früheren Fassung (§ 333 Abs 1 alt: Ermächtigung wie eine Überweisung zur Einziehung); heute der Verweis ‚(§ 308)‘ in § 330 Abs 3 Satz 1. Nicht als Sicht geführt.
* § 333, OGH **RS0110898** (`ECLI:AT:OGH0002:1998:RS0110898`, 3Ob196/98i; 4Ob341/98w; 3Ob165/10a; 2010-10-13): »Das Vermögensrecht der Gesellschaft auf Kaduzierung und Verwertung des Geschäftsanteiles eines säumigen Gesellschafters kann Gegenstand einer Exekution nach den §§ 331 ff EO sein. Die Verwertung dieses Vermögensrechtes hat nach den Vorschriften des GmbHG zu erfolgen. Die Kaduzierung des einzigen Gesellschafters ist nicht unzulässig.« Einordnung: Kaduzierungsrecht der Gesellschaft als Vermögensrecht: nicht modelliert.
* § 334, OGH **RS0124328** (`ECLI:AT:OGH0002:2008:RS0124328`, 3Ob207/08z; 2008-11-19): »Wenn nach Pfändung von Markenrechten (§ 331 Abs 1 EO) noch vor Bewilligung der Verwertungsart der Zwangsverpachtung (§ 340 Abs 1 EO) das Exekutionsgericht die vom Betreibenden vorgelegten Pachtbedingungen genehmigt, steht dem Verpflichteten das Rekursrecht zu. Seine Beschwer ist trotz des Umstands zu bejahen, dass das Exekutionsgericht im fortgesetzten Verfahren eine andere Verwertungsart (Verkauf der Markenrechte gemäß § 332 Abs 1 EO oder die Zwangsverwaltung gemäß § 334 Abs 1 EO) beschließen könnte.« Einordnung: Wie zu § 332; nicht modelliert.
* § 334, OGH **RS0123425** (`ECLI:AT:OGH0002:2008:RS0123425`, 3Ob260/07t; 2008-04-10): »Die Pfändung eines Unternehmens samt damit verbundener Bestand- und Nutzungsrechte wird durch das an den Verpflichteten gerichtete Verfügungsverbot bewirkt. Einem Bestandgeber des Verpflichteten ist kein Leistungsverbot zu erteilen, weil er nicht Dritter iSd §331 Abs1 zweiter Satz EO ist und ein solches Verbot der exekutiven Verwertung des Unternehmens durch Zwangsverwaltung oder Zwangsverpachtung im Wege stünde.« Einordnung: **Einschränkung**, geführt in `Vermoegensrecht326` (Spannung zum Leistungsverbot, `Vermoegensrecht326.anordnungNach327`).
* § 334, OGH **RS0002524** (`ECLI:AT:OGH0002:1987:RS0002524`, 3Ob87/87; 9Ob148/03k; 3Ob88/04v; 2004-07-21): »Dem Verpflichteten sind während der Dauer der Zwangsverwaltung die für ihn und für seine im gemeinsamen Haushalt mit ihm lebenden Familienmitglieder unentbehrlichen Wohnräume nur dann zu überlassen, wenn er zur Zeit der Bewilligung der Zwangsverwaltung in dem zu verwaltenden Haus wohnt. Trifft diese Voraussetzung nicht zu, kann die Frau des Verpflichteten ein Recht auf Benützung des Hauses, an welchem dem Verpflichteten das Fruchtgenußrecht zusteht, auf Grund familienrechtlicher Beziehungen zu dem Verpflichteten nicht geltend machen.« Einordnung: Rechtssatz zu einer früheren Fassung (§ 334 alt, Zwangsverwaltung eines Fruchtgenussrechts): Wohnräume des Verpflichteten nach § 105, heute über den sinngemäßen Verweis des § 332 Abs 2 Satz 1 (`sinngemaess332`, Wertung); nicht eigens modelliert.
* § 334, OGH **RS0002526** (`ECLI:AT:OGH0002:1973:RS0002526`, 3Ob205/73; 3Ob87/87; 4Ob214/98v; 1Ob23/01s; 3Ob268/03y; 9Ob148/03k; 2004-05-26): »Dem Verpflichteten muß auch bei der Zwangsverwaltung eines Fruchtgenußrechtes gemäß § 334 Abs 2 EO die Bestimmung des § 105 EO hinsichtlich der betroffenen Wohnräume zugute kommen. Dies ist auch von Amts wegen wahrzunehmen.« Einordnung: Rechtssatz zu einer früheren Fassung (§ 334 Abs 2 alt): § 105 gilt auch bei der Zwangsverwaltung eines Fruchtgenussrechts; bestätigt den sinngemäßen Verweis (`sinngemaess332`), nicht eigens modelliert.
* § 334, OGH **RS0002530** (`ECLI:AT:OGH0002:1987:RS0002530`, 3Ob87/87; 8Ob101/01p; 9Ob148/03k; 2004-05-26): »Die Räumung einer zwangsverwalteten Liegenschaft von der Ehefrau des (nicht im gemeinsamen Haushalt mit ihr lebenden) Verpflichteten ist auf Antrag des Zwangsverwalters nach § 105 EO im Sinne des § 349 EO zu vollziehen. Der Zwangsverwalter ist nicht genötigt, Klage zu erheben, sondern kann unmittelbar durch Räumungsauftrag vorgehen.« Einordnung: Räumung nach § 105 auf Antrag des Zwangsverwalters: nicht modelliert.
* § 334, OGH **RS0002829** (`ECLI:AT:OGH0002:1956:RS0002829`, 7Ob27/56; 9ObA85/91; 1Ob229/00h; 2001-05-29): »Kein Verlust der Prozeßfähigkeit eines Gewerbetreibenden durch Zwangsverwaltung seines Unternehmens.« Einordnung: Prozessfähigkeit bei Zwangsverwaltung eines Unternehmens: nicht modelliert.
* § 334, OGH **RS0002681** (`ECLI:AT:OGH0002:1938:RS0002681`, 2Ob465/38; 1Ob223/69; 1Ob296/71; 10Ob517/87 (10Ob518/87); 1Ob577/92; 3Ob281/00w; 7Ob45/01w; 2001-05-17): »Das Exekutionsgericht hat bei Erledigung der Verwaltungsrechnung auch darüber zu entscheiden, ob und in welchem Maß der Verwalter zum Ersatze zu verhalten ist, weil durch Mängel seiner Geschäftsführung Ausfälle an den Erträgnissen der verwalteten Liegenschaft entstanden sind. Die Geltendmachung solcher Ersatzansprüche im Rechtswege ist im Sinne des § 118 EO ausgeschlossen.« Einordnung: Ersatzpflicht des Verwalters bei der Verwaltungsrechnung (§ 118): nicht modelliert.
* § 334, OGH **RS0002622** (`ECLI:AT:OGH0002:1937:RS0002622`, 3Ob304/37; 3Ob3/66; 3Ob18/69; 3Ob41/94; 1994-06-28): »Wenn neben der Zwangsverwaltung der Liegenschaft eine abgesonderte Zwangsverwaltung des auf der Liegenschaft betriebenen gewerblichen Unternehmens stattfindet, sind die das Unternehmen betreffenden Steuern und sozialen Abgaben aus den Erträgnissen der Zwangsverwaltung des Unternehmens zu berichten oder zuzuweisen.« Einordnung: Steuern des zwangsverwalteten Unternehmens aus dessen Erträgnissen: über den Verweis auf § 120 in `unmittelbar332` mit `Ertraege113.unmittelbar120`; nicht eigens modelliert.
* § 334, OGH **RS0002765** (`ECLI:AT:OGH0002:1951:RS0002765`, 3Ob530/51; 2Ob514/52; 6Ob115/64; 5Ob58/82; 3Ob17/88; 1988-07-13): »Auf Superädifikate kann nur nach den §§ 249 ff EO Exekution geführt werden, nicht aber durch Zwangsverwaltung.« Einordnung: Rechtssatz zu einer früheren Fassung (1988): Superädifikate nicht durch Zwangsverwaltung; heute nennt § 97 Abs 1 das Superädifikat (`Zwangsverwaltung97.Gegenstand97`). Überholt, nicht modelliert.
* § 334, OGH **RS0002539** (`ECLI:AT:OGH0002:1955:RS0002539`, 7Ob88/55; 3Ob84/84; 3Ob99/86; 1986-10-22): »Der Rekurs gegen Entscheidung über den Umfang der dem Verpflichteten zu überlassenden Wohnräume bei Exekution auf Bestandrecht ist unzulässig (ebenso bereits SZ 15/77).« Einordnung: Rekurs gegen den Umfang der überlassenen Wohnräume: Verfahren, nicht modelliert.

## Spannungen

### Gesellschaftsanteile: nur Verkauf oder auch Zwangsverwaltung
**Art:** Novelle

**Wortlaut:** § 332 Abs 1 Z 4 EO (`NOR40233852`): „Gesellschaftsanteile.“

**Rechtsprechung:** OGH RS0087047, 3Ob172/08b, 2008-11-19 (zu § 332 der Fassung vor der Gesamtreform 2021): »Die Verwertung von Gesellschaft mit beschränkter Haftung-Geschäftsanteilen geschieht ausschließlich durch Verkauf (§ 332 EO). Hiebei ist die Bestimmung des § 76 Abs 4 GmbHG zu beachten.«

**Modell:** Die geltende Fassung nennt Gesellschaftsanteile unter den Rechten, die durch Zwangsverwaltung verwertet werden können; `zwangsverwaltung332` gibt ‚besteht‘ (`zwangsverwaltung332_beispiele`). Der Rechtssatz betrifft den früheren Wortlaut und ist keine gleichrangige Sicht; die Beschränkung nach § 76 Abs 4 GmbHG ist nicht modelliert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚kann … verwertet werden, wenn … ein höherer Erlös … erzielt werden kann‘ (§ 333 Abs 1) neben § 331 Abs 1:** bloße Befugnis neben der ohnehin genannten Vermietung und Verpachtung, oder Voraussetzung. `Lesart333`; `verwertung333` gibt ohne höheren Erlös offen (`verwertung333_beispiele`), mit höherem Erlös wie § 331 Abs 1 (`verwertung333_wie331`).
* **‚Pachtzins‘ (§ 333 Abs 3):** nur bei der Verpachtung oder jeder Bestandzins. `Zins333`; `aufloesung333` gibt bei der Vermietung offen.
* **‚mindestens 14 Tage vor Vertragsabschluss‘ (§ 333 Abs 2):** 14 oder 15 Tage vorher (`Saeumnis55a.Zaehlung59a`) und ob ein freier Tag das Ende vorverlegt (`Grundlagen.Fristende.Fristfunktion.rueckwaerts`); `uebersandt333` gibt offen, wo die Zählweisen abweichen (`uebersandt333_feiertag`).
* **Folge der verspäteten Übersendung (§ 333 Abs 2):** Abs 2 nennt keine Folge. Das Modell liest die Pflicht als notwendige Bedingung des Abschlusses an diesem Tag (`abschluss333`, **Folgerung** aus ‚vor Vertragsabschluss‘); ob ein trotzdem geschlossener Vertrag wirkt, bleibt offen (nicht modelliert).
* **Rückstände vor der Bewilligung (§ 332 Abs 3):** Abs 3 nennt anders als § 120 Abs 2 keinen Zeitraum; vor der Bewilligung fällige Zinse gibt `unmittelbar332` mit offen.
* **Einwendungen ‚im Sinne des § 84‘ (§ 332 Abs 2 Satz 3):** § 84 Abs 3 kennt nur Beschwerden. Der Eigentümer ist zu beiden berechtigt (`beschwerde332`); für Gläubiger und Verpflichteten gilt sinngemäß § 84 Abs 3 für Beschwerden.
* **Einvernehmung des Eigentümers (§ 332 Abs 2 Satz 2):** ohne den Vorbehalt ‚soweit dies rechtzeitig möglich ist‘ des § 112 Abs 2 (`einvernehmung332_beispiele`).

## Befunde

* **§ 332 und § 331 Abs 2 Z 3 (`zwangsverwaltung332_genehmigung`):** Für jeden Gegenstand ist die Zwangsverwaltung ohne Genehmigung ‚ausgeschlossen‘.
* **§ 332 Abs 2 und § 112 Abs 2 (`einvernehmung332_wie112`):** Für Gläubiger und Verpflichteten rechnet `einvernehmung332` bei Verfügungen nach § 112 für alle Eingaben wie `Zwangsverwalter106.einvernehmung112`.
* **§ 332 Abs 3 und § 120 (`unmittelbar332_wie120`):** Ohne Zins rechnet `unmittelbar332` für alle Eingaben wie `Ertraege113.unmittelbar120` mit dem Ende nach Abs 4 (`ende332`).
* **§ 332 Abs 4 liest das Ende (`beendet332_feiertag`, `unmittelbar332_beispiele`):** Ein Recht bis zum Christtag 2026 endet ohne Verschiebung; ein danach fälliger Zins ist nicht mehr aus den Erträgnissen zu berichtigen.
* **§ 333 Abs 2 und § 81 Abs 5 (`uebersendungEnde333_wie81`):** Die 14 Tage rechnen für alle Eingaben wie die Bekanntgabe der Verwertung durch den Verwalter.
* **§ 333 Abs 2 liest die Frist (`bestandvertrag333_beispiele`):** Die verspätete Übersendung an den Gläubiger oder an den Verpflichteten schließt den Abschluss an diesem Tag aus; jede der beiden Rollen entscheidet in einem Beispiel.
* **§§ 333, 334 neben § 341 Abs 1 (`vorbehalt341_333_334`):** Bei einem Unternehmen sagen § 333 Abs 1 und § 334 zu jeder Art außer Zwangsverwaltung und Verpachtung nichts; die Antwort gibt `Unternehmen341.art341` (‚ausgeschlossen‘). Vermietung und Versteigerung eines Unternehmens sind also nie ‚besteht‘.
* **§ 333 Abs 1 und 2 (`bestandvertrag333_wie333`):** `bestandvertrag333` und `verwertung333` antworten für alle Eingaben gleich, außer ein Bestandvertrag wurde nicht rechtzeitig übersandt; beim Vorbehalt des § 341 Abs 1 schweigen beide immer.
* **§ 334 und § 331 Abs 1 (`art334_wie331`):** Mit höherem Erlös antwortet § 334 für alle Arten wie § 331 Abs 1; ohne ihn weicht er nur bei der Versteigerung ab.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Befugnis, Pflicht oder Zuständigkeit = ‚besteht‘; ‚nur dann‘ (§ 334) als notwendige Bedingung; ‚insbesondere‘ (§ 332 Abs 1) = Beispiele einer offenen Liste; Schweigen = ‚nicht geregelt‘.
* Tage als `KalenderTag`, Beträge in Cent. Art der Verwertung, Bestellung, Mahnung, Zahlung, Übersendungen, Abschluss, Befristung und Zins sind Tatsachen; verwertbare Benützung, Passen der Liegenschaftsbestimmungen, ordentliche Verwaltung, rechtzeitige Möglichkeit der Einvernehmung und höherer Erlös sind Wertungen ohne Voreinstellung.
* `unmittelbar332` nimmt die Einleitung als `Zwangsverwaltung97.Einleitung97`; ihr Gegenstand ist für § 120 ohne Bedeutung. Ende vor der Bewilligung: none.
* Gesetzliche Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`).

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf nach dem Review: 83 Mutanten, 53 gültig, 49 getötet, 4 überlebt, 30 ungültig. Gleichwertige Überlebende:
* `ende332`, `≤` statt `<`: bei gleicher Tageszahl sind beide Enden derselbe Tag.
* Tausch der Argumente von `Zustaendigkeit5b.beide5b` in `verwertung333` und `aufloesung333` und von `Wertung.und` in `abschluss333`: symmetrisch.

Ohne gültigen Mutanten des Werkzeugs: `zwangsverwaltung332`, `sinngemaess332`, `ablauf332`, `beendet332`, `uebersendung333`, `versteigerung334`. Handmutanten (Kopien unter `~/scratch/eo/tmp-A18/hm`): `zwangsverwaltung332` mit ‚nicht geregelt‘ für Jagd und Fischerei, `sinngemaess332` mit notwendiger Bedingung, `ablauf332` mit Verschiebung nach § 126 ZPO, `beendet332` mit ‚besteht‘ ohne Befristung, `uebersendung333` mit ‚nicht geregelt‘ für den Verpflichteten, `versteigerung334` mit `folgeWenn`: alle sechs getötet.

## Nicht modelliert

* Welche Bestimmungen der §§ 97 bis 132 im Einzelnen passen (§ 332 Abs 2 Satz 1): Wertung in `sinngemaess332`; § 112 und § 120 rechnet das Modul selbst.
* Die Wirkung eines entgegen § 333 Abs 2 geschlossenen Bestandvertrags gegenüber dem Bestandnehmer und das Verfahren der Auflösung nach § 333 Abs 3 (Form der Mahnung, Räumung).
* Das Verfahren der Genehmigung und der Entscheidung über Beschwerden (über `Rechnungslegung83`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 332–334 EO, OGH RS0087047 | `einvernehmung332_beispiele`, `unmittelbar332_wie120`, `beendet332_feiertag`, `bestandvertrag333_beispiele`, `uebersendungEnde333_wie81`, `art334_wie331`

namespace AustrianLawLean.EO.Zwangsverwaltung332

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Saeumnis55a (Zaehlung59a)
open AustrianLawLean.EO.Zwangsverwaltung97 (Einleitung97)
open AustrianLawLean.EO.Ertraege113 (Posten120 unmittelbar120)
open AustrianLawLean.EO.Zwangsverwalter106 (Verfuegung112 beduerftig112 einvernehmung112)
open AustrianLawLean.EO.Rechnungslegung83 (beschwerde84)
open AustrianLawLean.EO.Vermoegensrecht326 (Verwertungsart331 Gegenstand331 Verwerter330 genehmigungspflichtig331 genehmigung331 art331 vorbehalt341)

/-! ## Zwangsverwaltung (§ 332) -/

/-- Welches Vermögensrecht durch Zwangsverwaltung verwertet werden soll (§ 332 Abs 1). -/
inductive Recht332 where
  /-- Z 1: ein Recht auf den wiederholten Bezug von Früchten. -/
  | fruechte
  /-- Z 2: ein Recht, das eine andere Benützung beweglicher oder unbeweglicher Sachen gewährt; das Feld wertet, ob sie ‚zu Gunsten des betreibenden Gläubigers verwertbar‘ ist. -/
  | benuetzung (verwertbar : Wertung)
  /-- Z 3: ein Jagd- oder Fischereirecht. -/
  | jagdFischerei
  /-- Z 4: ein Gesellschaftsanteil. -/
  | gesellschaftsanteil
  /-- Ein anderes Vermögensrecht. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 332 Abs 1:** Kann das Recht durch Zwangsverwaltung verwertet werden? Die Ziffern 1, 3 und 4 `besteht`; Z 2 nach der Wertung der verwertbaren Benützung. ‚insbesondere‘: die Liste ist offen, für andere Rechte sagt Abs 1 nichts (die Zwangsverwaltung als Art der Verwertung nennt schon § 331 Abs 1, `Vermoegensrecht326.art331`).
    * @key p332/abs1/satz1
    * @key p332/abs1/z1
    * @key p332/abs1/z2
    * @key p332/abs1/z3
    * @key p332/abs1/z4 -/
def zwangsverwaltung332 : Recht332 → Ausgang
  | .fruechte => .besteht
  | .benuetzung w => folgeWenn w
  | .jagdFischerei => .besteht
  | .gesellschaftsanteil => .besteht
  | .sonstiges => .nichtGeregelt

/-- **§ 332 Abs 2 Satz 1:** Ist eine Bestimmung über die Zwangsverwaltung von Liegenschaften (§§ 97 bis 132) auf die Zwangsverwaltung des Vermögensrechts anzuwenden? ‚sinngemäß‘: soweit sie nach ihrem Sinn auf das Recht passt (Wertung), `besteht`; sonst sagt Satz 1 nichts. Die Module dieser Bestimmungen (`Zwangsverwaltung97`, `Bestellung99`, `Zwangsverwalter106`, `Ertraege113`) rechnen sie; § 112 und § 120 liest dieses Modul unten selbst.
    * @key p332/abs2/satz1 -/
def sinngemaess332 (passt : Wertung) : Ausgang :=
  folgeWenn passt

/-- Wer vor einer Genehmigung einvernommen werden oder sich beschweren könnte (§ 332 Abs 2 Satz 2 und 3). -/
inductive Person332 where
  /-- Der Eigentümer der Sache, auf die sich das gepfändete Recht bezieht. -/
  | eigentuemer
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Welche Verfügung des Zwangsverwalters genehmigt werden soll (§ 332 Abs 2 Satz 2). -/
inductive Verfuegung332 where
  /-- Eine Verfügung der Art des § 112 Abs 1 (`Zwangsverwalter106.Verfuegung112`); die Felder: voraussichtliche Dauer der Zwangsverwaltung in Monaten und ob die Verfügung zur ordentlichen Verwaltung gehört (Wertung), wie bei `Zwangsverwalter106.beduerftig112`. -/
  | nach112 (v : Verfuegung112) (voraussichtlich : Nat) (ordentlich : Wertung)
  /-- Eine Verwertung nach Art und Gegenstand (§ 331 Abs 2). -/
  | nach331 (a : Verwertungsart331) (g : Gegenstand331)
  /-- Eine andere Verfügung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Bedarf die Verfügung der Genehmigung (Zustimmung) des Gerichts? § 112 Abs 1 nach `Zwangsverwalter106.beduerftig112`, § 331 Abs 2 nach `Vermoegensrecht326.genehmigungspflichtig331`; eine andere Verfügung: `nein`.
    * @key p332/abs2/satz2 -/
def genehmigungsbeduerftig332 : Verfuegung332 → Wertung
  | .nach112 v d o => beduerftig112 d o v
  | .nach331 a g => Wertung.ofBool (genehmigungspflichtig331 a g)
  | .sonstige => .nein

/-- **§ 332 Abs 2 Satz 2 mit Satz 1 und § 112 Abs 2:** Ist die Person vor der Genehmigung einzuvernehmen? Der Eigentümer der Sache vor der Genehmigung der in §§ 112 und 331 Abs 2 bezeichneten Verfügungen (`genehmigungsbeduerftig332`): `besteht`, ohne den Vorbehalt ‚soweit dies rechtzeitig möglich ist‘ des § 112 Abs 2. Betreibender Gläubiger und Verpflichteter sinngemäß nach § 112 Abs 2 (Satz 1): bei Verfügungen nach § 112, soweit es rechtzeitig möglich ist (Wertung, wie `Zwangsverwalter106.einvernehmung112`); zu den Verfügungen nach § 331 Abs 2 sagen § 332 und § 112 für sie nichts. Andere: ‚nicht geregelt‘.
    * @key p332/abs2/satz2 -/
def einvernehmung332 (p : Person332) (v : Verfuegung332) (rechtzeitig : Wertung) : Ausgang :=
  match p, v with
  | .eigentuemer, _ => folgeWenn (genehmigungsbeduerftig332 v)
  | .glaeubiger, .nach112 _ _ _ => folgeWenn (Wertung.und (genehmigungsbeduerftig332 v) rechtzeitig)
  | .verpflichteter, .nach112 _ _ _ => folgeWenn (Wertung.und (genehmigungsbeduerftig332 v) rechtzeitig)
  | _, _ => .nichtGeregelt

/-- Was die Person gegen den Zwangsverwalter erheben könnte (§ 332 Abs 2 Satz 3). -/
inductive Rechtsbehelf332 where
  /-- Einwendungen. -/
  | einwendung
  /-- Beschwerden gegen einzelne Maßnahmen oder das Verhalten des Verwalters (§ 84 Abs 3). -/
  | beschwerde
  deriving DecidableEq, Repr

/-- **§ 332 Abs 2 Satz 3 mit Satz 1 und § 84 Abs 3:** Ist die Person zu Einwendungen oder Beschwerden im Sinne des § 84 berechtigt? Der Eigentümer der Sache ‚auch‘: `besteht`. Für die anderen Personen gilt sinngemäß § 84 Abs 3 (`Rechnungslegung83.beschwerde84`: beteiligter Gläubiger und Verpflichteter `besteht`); Einwendungen nennt § 84 nicht, für sie sagt Satz 3 nur beim Eigentümer etwas.
    * @key p332/abs2/satz3 -/
def beschwerde332 (p : Person332) (r : Rechtsbehelf332) : Ausgang :=
  match p, r with
  | .eigentuemer, _ => .besteht
  | .glaeubiger, .beschwerde => beschwerde84 .beteiligterGlaeubiger
  | .verpflichteter, .beschwerde => beschwerde84 .verpflichteter
  | .sonstiger, .beschwerde => beschwerde84 .sonstiger
  | _, .einwendung => .nichtGeregelt

/-- **§ 332 Abs 4 (Ende):** Bis wann läuft die Zwangsverwaltung eines befristeten Rechts? ‚mit Ablauf der Zeit, für die das gepfändete Recht des Verpflichteten besteht‘: mit dem Ablauf des letzten Tages des Rechts. Nur der Zeitablauf wirkt, ein freier Tag verschiebt nichts (`Grundlagen.Fristende.Fristfunktion.zeitablauf`).
    * @key p332/abs4 -/
def ablauf332 (k : Fristkalender) (bis : KalenderTag) : Ende :=
  Fristfunktion.zeitablauf.ende k bis.val.toTag

/-- **§ 332 Abs 4:** Ist die Zwangsverwaltung an einem Tag beendet? Ist das Recht befristet (letzter Tag des Rechts, unbefristet: `none`) und der Tag nach dem Ablauf (`ablauf332`): `besteht`; sonst sagt Abs 4 nichts (andere Gründe der Beendigung regelt er nicht).
    * @key p332/abs4 -/
def beendet332 (k : Fristkalender) (bis : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match bis with
  | none => .nichtGeregelt
  | some b => folgeWenn (Wertung.nicht ((ablauf332 k b).rechtzeitig tag.val.toTag))

/-- **§ 332 Abs 4 mit § 120:** Das Ende der Zwangsverwaltung für die Berichtigung der Auslagen: der frühere von einem anderen Ende (noch keines: `none`) und dem letzten Tag des befristeten Rechts (unbefristet: `none`).
    * @key p332/abs4 -/
def ende332 (ende bis : Option KalenderTag) : Option KalenderTag :=
  match ende, bis with
  | some e, some b => if b.val.toTag < e.val.toTag then some b else some e
  | some e, none => some e
  | none, b => b

/-- **§ 332 Abs 3 mit Abs 2 Satz 1, § 120 und Abs 4:** Ist die Auslage vom Zwangsverwalter unmittelbar aus den Verwaltungserträgnissen zu berichtigen? Steht das Recht dem Verpflichteten gegen einen bestimmten Zins oder andere periodische Leistungen zu (Tatsache) und ist die Auslage eine solche Leistung (Tatsache): fällig während der Zwangsverwaltung `besteht`; fällig nach ihrem Ende (`ende332`, auch nach Abs 4) ‚nicht geregelt‘; fällig vor der Bewilligung `offen` (Abs 3 nennt anders als § 120 Abs 2 keinen Zeitraum). Andere Auslagen sinngemäß nach § 120 (`Ertraege113.unmittelbar120`) mit demselben Ende. Ende vor der Bewilligung: `none`.
    * @key p332/abs3 -/
def unmittelbar332 (ein : Einleitung97) (ende bis : Option KalenderTag) (p : Posten120) (gegenleistung : Bool) : Option Ausgang :=
  let e := ende332 ende bis
  if !gegenleistung then unmittelbar120 ein e p
  else
    let unmoeglich : Bool := match e with
      | some x => decide (x.val.toTag < ein.bewilligung.val.toTag)
      | none => false
    if unmoeglich then none
    else
      let nachEnde : Bool := match e with
        | some x => decide (x.val.toTag < p.faellig.val.toTag)
        | none => false
      if nachEnde then some .nichtGeregelt
      else if p.faellig.val.toTag < ein.bewilligung.val.toTag then some .offen
      else some .besteht

/-! ## Vermietung und Verpachtung (§ 333) -/

/-- Wie ‚kann … verwertet werden, wenn … ein höherer Erlös … erzielt werden kann‘ (§ 333 Abs 1) neben § 331 Abs 1 zu lesen ist, der Vermietung und Verpachtung ohne Bedingung nennt (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart333 where
  /-- Abs 1 bestätigt nur eine Befugnis: ohne höheren Erlös bleibt es bei § 331 Abs 1. -/
  | zusatz
  /-- Abs 1 schränkt § 331 Abs 1 ein: ohne höheren Erlös keine Vermietung oder Verpachtung (sonst hätte die Bedingung keinen Sinn). -/
  | voraussetzung
  deriving DecidableEq, Repr

/-- **§ 333 Abs 1 (eine Lesart) mit § 331 Abs 1:** Kann das Vermögensrecht auf diese Art verwertet werden? Bei Vermietung und Verpachtung: ist unter Berücksichtigung der Kosten ein höherer Erlös als durch eine Zwangsverwaltung zu erzielen (Wertung), `besteht`. Sonst nach `Lesart333.zusatz` wie § 331 Abs 1 (`Vermoegensrecht326.art331`), nach `Lesart333.voraussetzung` `ausgeschlossen` (offen: `offen`). Andere Arten: § 331 Abs 1.
    * @key p333/abs1 -/
def verwertungNach333 (l : Lesart333) (a : Verwertungsart331) (g : Gegenstand331) (hoeher : Wertung) : Ausgang :=
  if vorbehalt341 a g then .nichtGeregelt
  else if a = .vermietung || a = .verpachtung then
    match hoeher, l with
    | .ja, _ => .besteht
    | .nein, .zusatz => art331 a g
    | .nein, .voraussetzung => .ausgeschlossen
    | .offen, .zusatz => art331 a g
    | .offen, .voraussetzung => .offen
  else art331 a g

/-- **§ 333 Abs 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p333/abs1 -/
def verwertung333 (a : Verwertungsart331) (g : Gegenstand331) (hoeher : Wertung) : Ausgang :=
  beide5b (verwertungNach333 .zusatz a g hoeher) (verwertungNach333 .voraussetzung a g hoeher)

/-- Wem der Bestandvertrag zu übersenden sein könnte (§ 333 Abs 2). -/
inductive Empfaenger333 where
  /-- Dem Gläubiger. -/
  | glaeubiger
  /-- Dem Verpflichteten. -/
  | verpflichteter
  /-- Einem anderen. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 333 Abs 2 (Pflicht):** Ist der Bestandvertrag dieser Person zu übersenden? Gläubiger und Verpflichteter `besteht`; für andere sagt Abs 2 nichts.
    * @key p333/abs2 -/
def uebersendung333 : Empfaenger333 → Ausgang
  | .glaeubiger => .besteht
  | .verpflichteter => .besteht
  | .sonstiger => .nichtGeregelt

/-- **§ 333 Abs 2 (Ende, Rückwärtsfrist, eine Zählweise):** Bis wann ist der Bestandvertrag ‚mindestens 14 Tage vor Vertragsabschluss‘ zu übersenden? Nach `Saeumnis55a.Zaehlung59a.abstand` rechnerisch 14, nach `Saeumnis55a.Zaehlung59a.volleTage` 15 Tage vor dem Tag des Abschlusses; ob ein freier Tag das Ende auf den vorangehenden Werktag vorverlegt, sagt der Text nicht (`Grundlagen.Fristende.Fristfunktion.rueckwaerts`: `offen` dazwischen). Gleich gebaut wie `Taetigkeit81.bekanntgabeEnde81`.
    * @key p333/abs2 -/
def uebersendungEnde333 (z : Zaehlung59a) (k : Fristkalender) (abschluss : KalenderTag) : Ende :=
  let tage := match z with
    | .abstand => 14
    | .volleTage => 15
  Fristfunktion.rueckwaerts.ende k (abschluss.val.toTag - tage)

/-- **§ 333 Abs 2 (eine Zählweise):** Ist der Bestandvertrag rechtzeitig übersandt (Tag der Übersendung, `none`: nicht)? Bis zum Ende (`uebersendungEnde333`) `ja`, im offenen Rahmen `offen`, danach oder gar nicht `nein`.
    * @key p333/abs2 -/
def uebersandtNach333 (z : Zaehlung59a) (k : Fristkalender) (abschluss : KalenderTag) (uebersendung : Option KalenderTag) : Wertung :=
  match uebersendung with
  | none => .nein
  | some u => (uebersendungEnde333 z k abschluss).rechtzeitig u.val.toTag

/-- **§ 333 Abs 2 (beide Zählweisen):** gleich, dann diese Wertung; sonst `offen`.
    * @key p333/abs2 -/
def uebersandt333 (k : Fristkalender) (abschluss : KalenderTag) (uebersendung : Option KalenderTag) : Wertung :=
  let a := uebersandtNach333 .abstand k abschluss uebersendung
  let b := uebersandtNach333 .volleTage k abschluss uebersendung
  if a = b then a else .offen

/-- **§ 333 Abs 2 (Folge der Frist):** Darf der Bestandvertrag am Tag des Abschlusses geschlossen werden? Die Pflicht, ihn beiden mindestens 14 Tage vorher zu übersenden, ist eine notwendige Bedingung des Abschlusses an diesem Tag: an Gläubiger und Verpflichteten rechtzeitig übersandt (`uebersandt333`, Kleene-‚und‘), dann ‚nicht geregelt‘ (die Befugnis gibt Abs 1); an einen nicht rechtzeitig: `ausgeschlossen`; offen: `offen`. Ob ein trotzdem geschlossener Vertrag gegenüber dem Bestandnehmer wirkt, sagt Abs 2 nicht.
    * @key p333/abs2 -/
def abschluss333 (k : Fristkalender) (abschluss : KalenderTag) (anGlaeubiger anVerpflichteten : Option KalenderTag) : Ausgang :=
  notwendigeBedingung (Wertung.und (uebersandt333 k abschluss anGlaeubiger) (uebersandt333 k abschluss anVerpflichteten))

/-- **§ 333 Abs 1 und 2 zusammen:** Kann das Vermögensrecht am Tag des Abschlusses auf diese Art verwertet werden? Entscheidet § 341 Abs 1 über die Art (`Vermoegensrecht326.vorbehalt341`, Unternehmen), sagt § 333 nichts, gleich ob und wann übersandt wurde. Nur Vermietung und Verpachtung sind Bestandverträge; für jede andere Art verlangt Abs 2 keine Übersendung, es bleibt bei `verwertung333`. Sonst die Befugnis nach Abs 1 (`verwertung333`), außer Abs 2 schließt den Abschluss an diesem Tag aus (`abschluss333`: dann ausgeschlossen; offen: offen, wenn die Befugnis nicht schon fehlt).
    * @key p333/abs1
    * @key p333/abs2 -/
def bestandvertrag333 (k : Fristkalender) (a : Verwertungsart331) (g : Gegenstand331) (hoeher : Wertung) (abschluss : KalenderTag)
    (anGlaeubiger anVerpflichteten : Option KalenderTag) : Ausgang :=
  if vorbehalt341 a g then .nichtGeregelt
  else if !(a == .vermietung || a == .verpachtung) then verwertung333 a g hoeher
  else match abschluss333 k abschluss anGlaeubiger anVerpflichteten with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => if verwertung333 a g hoeher = .ausgeschlossen then .ausgeschlossen else .offen
  | _ => verwertung333 a g hoeher

/-- Ob ‚Pachtzins‘ (§ 333 Abs 3) auch den Mietzins meint (Wortlautfrage, keine Voreinstellung): Abs 1 und 2 sprechen von Vermietung, Verpachtung und Bestandvertrag, Abs 3 vom Bestandnehmer und vom Pachtzins. -/
inductive Zins333 where
  /-- Nur der Pachtzins einer Verpachtung. -/
  | nurPacht
  /-- Jeder Bestandzins, auch der Mietzins. -/
  | auchMiete
  deriving DecidableEq, Repr

/-- **§ 333 Abs 3 (eine Lesart):** Ist die Person berechtigt, das Bestandverhältnis aufzulösen? Der Verwalter, wenn der Bestandnehmer den Zins trotz Mahnung nicht zahlt (Tatsachen): bei der Verpachtung `besteht`, bei der Vermietung nach `Zins333.auchMiete` `besteht`, nach `Zins333.nurPacht` ‚nicht geregelt‘. Für den betreibenden Gläubiger und das Gericht und ohne Mahnung oder bei Zahlung sagt Abs 3 nichts (die Auflösung nach § 1118 ABGB bleibt unberührt).
    * @key p333/abs3 -/
def aufloesungNach333 (l : Zins333) (v : Verwerter330) (a : Verwertungsart331) (gemahnt gezahlt : Bool) : Ausgang :=
  if v ≠ .verwalter || !gemahnt || gezahlt then .nichtGeregelt
  else match a, l with
    | .verpachtung, _ => .besteht
    | .vermietung, .auchMiete => .besteht
    | _, _ => .nichtGeregelt

/-- **§ 333 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p333/abs3 -/
def aufloesung333 (v : Verwerter330) (a : Verwertungsart331) (gemahnt gezahlt : Bool) : Ausgang :=
  beide5b (aufloesungNach333 .nurPacht v a gemahnt gezahlt) (aufloesungNach333 .auchMiete v a gemahnt gezahlt)

/-! ## Öffentliche Versteigerung nur bei höherem Erlös (§ 334) -/

/-- **§ 334:** Darf das Vermögensrecht, eine daraus hervorgehende Forderung oder ein daraus hervorgehender Anspruch oder eine daraus erlangte Sache öffentlich versteigert werden? ‚nur dann …, wenn hiebei unter Berücksichtigung der Kosten ein höherer Erlös als bei einem Verkauf erzielt werden kann‘ (Wertung): notwendige Bedingung; ohne höheren Erlös `ausgeschlossen`, mit ihm ‚nicht geregelt‘ (die Befugnis gibt § 331 Abs 1).
    * @key p334/t1 -/
def versteigerung334 (hoeher : Wertung) : Ausgang :=
  notwendigeBedingung hoeher

/-- **§ 334 mit § 331 Abs 1:** Geschieht die Verwertung auf diese Art? Wie § 331 Abs 1 (`Vermoegensrecht326.art331`), bei der Versteigerung aber `ausgeschlossen`, wenn kein höherer Erlös als bei einem Verkauf zu erzielen ist (`versteigerung334`), und `offen`, wenn das offen ist.
    * @key p334/t1 -/
def art334 (a : Verwertungsart331) (g : Gegenstand331) (hoeher : Wertung) : Ausgang :=
  if vorbehalt341 a g then .nichtGeregelt
  else if a = .versteigerung then
    match versteigerung334 hoeher with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => .offen
    | _ => art331 a g
  else art331 a g

/-! ## Sätze -/

/-- **§ 332 Abs 1 (Beispiele):** Früchte, Jagd und Fischerei, Gesellschaftsanteil: `besteht`; eine Benützung nach ihrer Wertung; andere Rechte ‚nicht geregelt‘. -/
theorem zwangsverwaltung332_beispiele :
    zwangsverwaltung332 .fruechte = .besteht ∧ zwangsverwaltung332 .jagdFischerei = .besteht ∧
    zwangsverwaltung332 .gesellschaftsanteil = .besteht ∧ zwangsverwaltung332 (.benuetzung .ja) = .besteht ∧
    zwangsverwaltung332 (.benuetzung .nein) = .nichtGeregelt ∧ zwangsverwaltung332 (.benuetzung .offen) = .offen ∧
    zwangsverwaltung332 .sonstiges = .nichtGeregelt ∧
    sinngemaess332 .ja = .besteht ∧ sinngemaess332 .nein = .nichtGeregelt ∧ sinngemaess332 .offen = .offen := by decide

/-- **§ 332 mit § 331 Abs 2 Z 3 (für jeden Gegenstand):** Jede Zwangsverwaltung bedarf der Genehmigung; ohne sie ist sie `ausgeschlossen`. -/
theorem zwangsverwaltung332_genehmigung (g : Gegenstand331) :
    genehmigung331 .zwangsverwaltung g false = .ausgeschlossen := by
  cases g <;> decide

/-- **§ 332 Abs 2 Satz 2 und § 112 Abs 2 (für alle Eingaben):** Für Gläubiger und Verpflichteten rechnet `einvernehmung332` bei Verfügungen nach § 112 wie `Zwangsverwalter106.einvernehmung112`. -/
theorem einvernehmung332_wie112 (v : Verfuegung112) (d : Nat) (o w r : Wertung) :
    einvernehmung332 .glaeubiger (.nach112 v d o) r = einvernehmung112 .betreibenderGlaeubiger (beduerftig112 d o v) w r ∧
    einvernehmung332 .verpflichteter (.nach112 v d o) r = einvernehmung112 .verpflichteter (beduerftig112 d o v) w r := by
  exact ⟨rfl, rfl⟩

/-- **§ 332 Abs 2 Satz 2 (jede Person entscheidet):** Verpachtung der Liegenschaft (nach § 112 zustimmungsbedürftig), rechtzeitig nicht möglich: der Eigentümer ist trotzdem einzuvernehmen, Gläubiger und Verpflichteter nicht (‚nicht geregelt‘), rechtzeitig möglich alle drei. Verkauf eines Gesellschaftsanteils (§ 331 Abs 2 Z 4): nur der Eigentümer; Verkauf eines anderen Rechts: niemand; ein anderer nie. -/
theorem einvernehmung332_beispiele :
    einvernehmung332 .eigentuemer (.nach112 .verpachtungLiegenschaft 12 .ja) .nein = .besteht ∧
    einvernehmung332 .glaeubiger (.nach112 .verpachtungLiegenschaft 12 .ja) .nein = .nichtGeregelt ∧
    einvernehmung332 .verpflichteter (.nach112 .verpachtungLiegenschaft 12 .ja) .nein = .nichtGeregelt ∧
    einvernehmung332 .glaeubiger (.nach112 .verpachtungLiegenschaft 12 .ja) .ja = .besteht ∧
    einvernehmung332 .verpflichteter (.nach112 .verpachtungLiegenschaft 12 .ja) .ja = .besteht ∧
    einvernehmung332 .eigentuemer (.nach112 .sonstige 12 .ja) .ja = .nichtGeregelt ∧
    einvernehmung332 .eigentuemer (.nach112 .sonstige 12 .offen) .ja = .offen ∧
    einvernehmung332 .eigentuemer (.nach112 (.mietvertrag (some 24)) 12 .ja) .ja = .besteht ∧
    einvernehmung332 .eigentuemer (.nach331 .verkauf .gesellschaftsanteil) .nein = .besteht ∧
    einvernehmung332 .glaeubiger (.nach331 .verkauf .gesellschaftsanteil) .ja = .nichtGeregelt ∧
    einvernehmung332 .verpflichteter (.nach331 .verkauf .gesellschaftsanteil) .ja = .nichtGeregelt ∧
    einvernehmung332 .eigentuemer (.nach331 .verkauf .sonstiges) .ja = .nichtGeregelt ∧
    einvernehmung332 .eigentuemer .sonstige .ja = .nichtGeregelt ∧
    einvernehmung332 .sonstiger (.nach112 .verpachtungLiegenschaft 12 .ja) .ja = .nichtGeregelt := by decide

/-- **§ 332 Abs 2 Satz 3 (jede Person entscheidet):** Der Eigentümer kann Einwendungen und Beschwerden erheben; Gläubiger und Verpflichteter Beschwerden nach § 84 Abs 3, zu Einwendungen sagt Satz 3 für sie nichts; ein anderer nichts. -/
theorem beschwerde332_beispiele :
    beschwerde332 .eigentuemer .einwendung = .besteht ∧ beschwerde332 .eigentuemer .beschwerde = .besteht ∧
    beschwerde332 .glaeubiger .beschwerde = .besteht ∧ beschwerde332 .verpflichteter .beschwerde = .besteht ∧
    beschwerde332 .glaeubiger .einwendung = .nichtGeregelt ∧ beschwerde332 .verpflichteter .einwendung = .nichtGeregelt ∧
    beschwerde332 .sonstiger .beschwerde = .nichtGeregelt ∧ beschwerde332 .sonstiger .einwendung = .nichtGeregelt := by decide

/-- **§ 332 Abs 4, Ende an einem Feiertag:** Ein Fruchtgenussrecht bis Freitag, 25. 12. 2026 (Christtag): Die Zwangsverwaltung läuft am 25. 12. noch (‚nicht geregelt‘) und ist am Samstag, 26. 12. beendet, ohne Verschiebung auf den nächsten Werktag; ein unbefristetes Recht beendet Abs 4 nie. -/
theorem beendet332_feiertag :
    beendet332 argKalender (some (kt 2026 12 25)) (kt 2026 12 25) = .nichtGeregelt ∧
    beendet332 argKalender (some (kt 2026 12 25)) (kt 2026 12 26) = .besteht ∧
    beendet332 argKalender (some (kt 2026 12 25)) (kt 2026 12 28) = .besteht ∧
    beendet332 argKalender none (kt 2027 6 1) = .nichtGeregelt := by decide +kernel

/-- Eine Zwangsverwaltung eines Fruchtgenussrechts, bewilligt am 2. 3. 2026 (Gegenstand für § 120 ohne Bedeutung). -/
def beispielEinleitung332 : Einleitung97 := ⟨.liegenschaft, kt 2026 3 2, some (kt 2026 3 5), none⟩

/-- **§ 332 Abs 3 und 4 (die Folge liest das Ende):** Der Verpflichtete schuldet für das Recht einen Zins. Fällig am 1. 6. 2026: unmittelbar zu berichtigen; fällig am 1. 1. 2027 nach dem Ablauf des bis 25. 12. 2026 befristeten Rechts: ‚nicht geregelt‘, ohne Befristung zu berichtigen; ein anderes Ende am 30. 9. 2026 geht dem späteren Ablauf vor und gilt auch ohne Befristung; Ende, Bewilligung und Fälligkeit am selben Tag: zu berichtigen; fällig vor der Bewilligung: `offen`; Ende vor der Bewilligung: `none`. Kein Zins, Kosten der Zwangsverwaltung: nach § 120. -/
theorem unmittelbar332_beispiele :
    unmittelbar332 beispielEinleitung332 none (some (kt 2026 12 25)) ⟨.kosten, kt 2026 6 1, 10000⟩ true = some .besteht ∧
    unmittelbar332 beispielEinleitung332 none (some (kt 2026 12 25)) ⟨.kosten, kt 2027 1 1, 10000⟩ true = some .nichtGeregelt ∧
    unmittelbar332 beispielEinleitung332 none none ⟨.kosten, kt 2027 1 1, 10000⟩ true = some .besteht ∧
    unmittelbar332 beispielEinleitung332 (some (kt 2026 9 30)) (some (kt 2026 12 25)) ⟨.kosten, kt 2026 10 1, 10000⟩ true =
      some .nichtGeregelt ∧
    unmittelbar332 beispielEinleitung332 (some (kt 2027 3 1)) (some (kt 2026 12 25)) ⟨.kosten, kt 2027 1 1, 10000⟩ true =
      some .nichtGeregelt ∧
    unmittelbar332 beispielEinleitung332 (some (kt 2026 9 30)) none ⟨.kosten, kt 2026 10 1, 10000⟩ true = some .nichtGeregelt ∧
    unmittelbar332 beispielEinleitung332 (some (kt 2026 3 2)) none ⟨.kosten, kt 2026 3 2, 10000⟩ true = some .besteht ∧
    unmittelbar332 beispielEinleitung332 none none ⟨.kosten, kt 2026 2 1, 10000⟩ true = some .offen ∧
    unmittelbar332 beispielEinleitung332 none (some (kt 2026 1 1)) ⟨.kosten, kt 2026 6 1, 10000⟩ true = none ∧
    unmittelbar332 beispielEinleitung332 none none ⟨.kosten, kt 2026 6 1, 10000⟩ false = some .besteht ∧
    unmittelbar332 beispielEinleitung332 none none ⟨.sonstige .nein .nein, kt 2026 6 1, 10000⟩ false = some .nichtGeregelt := by
  decide +kernel

/-- **§ 332 Abs 3 und § 120 (für alle Eingaben):** Ohne Zins rechnet `unmittelbar332` wie `Ertraege113.unmittelbar120` mit dem Ende nach Abs 4. -/
theorem unmittelbar332_wie120 (ein : Einleitung97) (e b : Option KalenderTag) (p : Posten120) :
    unmittelbar332 ein e b p false = unmittelbar120 ein (ende332 e b) p := rfl

/-- **§ 333 Abs 1 (Beispiele):** Höherer Erlös: Vermietung und Verpachtung `besteht`; kein höherer Erlös: nach `Lesart333.zusatz` wie § 331 Abs 1, nach `Lesart333.voraussetzung` `ausgeschlossen`, zusammen `offen`; andere Arten wie § 331 Abs 1. -/
theorem verwertung333_beispiele :
    verwertung333 .vermietung .sonstiges .ja = .besteht ∧ verwertung333 .verpachtung .sonstiges .ja = .besteht ∧
    verwertung333 .vermietung .sonstiges .nein = .offen ∧ verwertung333 .verpachtung .sonstiges .offen = .offen ∧
    verwertungNach333 .zusatz .vermietung .sonstiges .nein = .besteht ∧ verwertungNach333 .voraussetzung .verpachtung .sonstiges .nein = .ausgeschlossen ∧
    verwertungNach333 .zusatz .verpachtung .sonstiges .offen = .besteht ∧ verwertungNach333 .voraussetzung .vermietung .sonstiges .offen = .offen ∧
    verwertung333 .verkauf .sonstiges .nein = .besteht ∧ verwertung333 .anZahlungsStatt .sonstiges .ja = .offen := by decide

/-- **§ 333 Abs 1 und § 331 Abs 1 (für jede Art):** Ist ein höherer Erlös zu erzielen, antwortet § 333 wie § 331 Abs 1. -/
theorem verwertung333_wie331 (a : Verwertungsart331) (g : Gegenstand331) : verwertung333 a g .ja = art331 a g := by
  cases a <;> cases g <;> decide

/-- **§ 333 Abs 2 und § 81 Abs 5 Satz 1 (für alle Eingaben):** Die 14 Tage vor dem Abschluss rechnen wie die 14 Tage vor der Durchführung der Verwertung durch den Verwalter (`Taetigkeit81.bekanntgabeEnde81`). -/
theorem uebersendungEnde333_wie81 (z : Zaehlung59a) (k : Fristkalender) (t : KalenderTag) :
    uebersendungEnde333 z k t = Taetigkeit81.bekanntgabeEnde81 z k t := rfl

/-- **§ 333 Abs 2, Ende an einem Sonntag und Feiertag:** Abschluss am Dienstag, 22. 12. 2026. Rechnerisch 14 Tage davor ist Dienstag, 8. 12. (Feiertag), der vorangehende Werktag Montag, 7. 12.; 15 Tage davor Montag, 7. 12. Übersendung am 7. 12. rechtzeitig, am 8. 12. `offen`, am 9. 12. zu spät. Abschluss am Montag, 21. 12.: 14 Tage davor Montag, 7. 12., 15 Tage davor Sonntag, 6. 12. (vorangehender Werktag Samstag, 5. 12.): Übersendung am 5. 12. rechtzeitig, am 7. 12. `offen`. -/
theorem uebersandt333_feiertag :
    uebersandt333 argKalender (kt 2026 12 22) (some (kt 2026 12 7)) = .ja ∧
    uebersandt333 argKalender (kt 2026 12 22) (some (kt 2026 12 8)) = .offen ∧
    uebersandt333 argKalender (kt 2026 12 22) (some (kt 2026 12 9)) = .nein ∧
    uebersandt333 argKalender (kt 2026 12 22) none = .nein ∧
    uebersandt333 argKalender (kt 2026 12 21) (some (kt 2026 12 5)) = .ja ∧
    uebersandt333 argKalender (kt 2026 12 21) (some (kt 2026 12 7)) = .offen ∧
    uebersandtNach333 .abstand argKalender (kt 2026 12 21) (some (kt 2026 12 7)) = .ja ∧
    uebersandtNach333 .volleTage argKalender (kt 2026 12 22) (some (kt 2026 12 8)) = .nein := by decide +kernel

/-- **§ 333 Abs 1 und 2 (Gläubiger und Verpflichteter entscheiden):** Höherer Erlös, Abschluss am 22. 12. 2026. Beide am 1. 12. übersandt: Vermietung zulässig. Dem Verpflichteten erst am 9. 12.: ausgeschlossen, ebenso, wenn nur der Gläubiger zu spät war oder einer gar nichts bekam; am 8. 12. (offener Rahmen) offen. Kein höherer Erlös und rechtzeitig: offen (Lesarten); kein höherer Erlös und zu spät: ausgeschlossen. Verkauf und Zwangsverwaltung sind keine Bestandverträge: ohne Übersendung besteht. Vermietung eines Unternehmens: ‚nicht geregelt‘ (§ 341 Abs 1 entscheidet), auch ohne oder mit verspäteter oder offener Übersendung; für seine Verpachtung gilt Abs 2. Einem anderen ist nicht zu übersenden. -/
theorem bestandvertrag333_beispiele :
    bestandvertrag333 argKalender .vermietung .sonstiges .ja (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 1)) = .besteht ∧
    bestandvertrag333 argKalender .vermietung .sonstiges .ja (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 9)) = .ausgeschlossen ∧
    bestandvertrag333 argKalender .verpachtung .sonstiges .ja (kt 2026 12 22) (some (kt 2026 12 9)) (some (kt 2026 12 1)) = .ausgeschlossen ∧
    bestandvertrag333 argKalender .verpachtung .sonstiges .ja (kt 2026 12 22) none (some (kt 2026 12 1)) = .ausgeschlossen ∧
    bestandvertrag333 argKalender .vermietung .sonstiges .ja (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 8)) = .offen ∧
    bestandvertrag333 argKalender .vermietung .sonstiges .nein (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 1)) = .offen ∧
    bestandvertrag333 argKalender .vermietung .sonstiges .nein (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 8)) = .offen ∧
    bestandvertrag333 argKalender .anZahlungsStatt .sonstiges .ja (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 8)) = .offen ∧
    bestandvertrag333 argKalender .vermietung .sonstiges .nein (kt 2026 12 22) (some (kt 2026 12 1)) none = .ausgeschlossen ∧
    bestandvertrag333 argKalender .verkauf .sonstiges .nein (kt 2026 12 22) none none = .besteht ∧
    bestandvertrag333 argKalender .zwangsverwaltung .unternehmen .ja (kt 2026 12 22) none (some (kt 2026 12 8)) = .besteht ∧
    bestandvertrag333 argKalender .vermietung .unternehmen .ja (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 1)) = .nichtGeregelt ∧
    bestandvertrag333 argKalender .vermietung .unternehmen .ja (kt 2026 12 22) none (some (kt 2026 12 1)) = .nichtGeregelt ∧
    bestandvertrag333 argKalender .vermietung .unternehmen .ja (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 8)) = .nichtGeregelt ∧
    bestandvertrag333 argKalender .verpachtung .unternehmen .ja (kt 2026 12 22) none (some (kt 2026 12 1)) = .ausgeschlossen ∧
    abschluss333 argKalender (kt 2026 12 22) (some (kt 2026 12 1)) (some (kt 2026 12 1)) = .nichtGeregelt ∧
    uebersendung333 .glaeubiger = .besteht ∧ uebersendung333 .verpflichteter = .besteht ∧
    uebersendung333 .sonstiger = .nichtGeregelt := by decide +kernel

/-- **§ 333 Abs 3 (Rollen und Lesarten):** Verpachtung, gemahnt, nicht gezahlt: der Verwalter kann auflösen, Gläubiger und Gericht nach Abs 3 nicht; bezahlt oder nicht gemahnt: ‚nicht geregelt‘; Vermietung: nach `Zins333.auchMiete` `besteht`, nach `Zins333.nurPacht` ‚nicht geregelt‘, zusammen `offen`; andere Arten: ‚nicht geregelt‘. -/
theorem aufloesung333_beispiele :
    aufloesung333 .verwalter .verpachtung true false = .besteht ∧
    aufloesung333 .glaeubiger .verpachtung true false = .nichtGeregelt ∧
    aufloesung333 .gericht .verpachtung true false = .nichtGeregelt ∧
    aufloesung333 .verwalter .verpachtung true true = .nichtGeregelt ∧
    aufloesung333 .verwalter .verpachtung false false = .nichtGeregelt ∧
    aufloesung333 .verwalter .vermietung true false = .offen ∧
    aufloesungNach333 .auchMiete .verwalter .vermietung true false = .besteht ∧
    aufloesungNach333 .nurPacht .verwalter .vermietung true false = .nichtGeregelt ∧
    aufloesung333 .verwalter .verkauf true false = .nichtGeregelt := by decide

/-- **§ 334 (Beispiele):** Kein höherer Erlös als beim Verkauf: Versteigerung `ausgeschlossen`; höherer Erlös: wie § 331 Abs 1 (`besteht`); offen: `offen`; andere Arten unberührt. -/
theorem art334_beispiele :
    art334 .versteigerung .sonstiges .nein = .ausgeschlossen ∧ art334 .versteigerung .sonstiges .ja = .besteht ∧
    art334 .versteigerung .sonstiges .offen = .offen ∧ art334 .verkauf .sonstiges .nein = .besteht ∧
    versteigerung334 .ja = .nichtGeregelt ∧ versteigerung334 .nein = .ausgeschlossen ∧ versteigerung334 .offen = .offen := by decide

/-- **§ 334 und § 331 Abs 1 (für jede Art):** Ist ein höherer Erlös zu erzielen, antwortet § 334 wie § 331 Abs 1; ohne ihn weicht er nur bei der Versteigerung ab. -/
theorem art334_wie331 (a : Verwertungsart331) (g : Gegenstand331) :
    art334 a g .ja = art331 a g ∧ (a ≠ .versteigerung → art334 a g .nein = art331 a g) := by
  cases a <;> cases g <;> decide

/-- **§§ 333, 334 neben § 341 Abs 1 (für alle Eingaben):** Wo § 341 Abs 1 über die Art entscheidet (`Vermoegensrecht326.vorbehalt341`, Unternehmen), sagen § 333 Abs 1 und § 334 nichts; die Antwort gibt `Unternehmen341.art341` (`ausgeschlossen`). Eine Vermietung oder Versteigerung eines Unternehmens ist also nie ‚besteht‘. -/
theorem vorbehalt341_333_334 (a : Verwertungsart331) (g : Gegenstand331) (h : Wertung) (hv : vorbehalt341 a g = true) :
    verwertung333 a g h = .nichtGeregelt ∧ art334 a g h = .nichtGeregelt := by
  cases a <;> cases g <;> cases h <;> simp_all [vorbehalt341, verwertung333, verwertungNach333, art334, beide5b]

/-- **§ 333 Abs 1 und 2 (für alle Eingaben):** `bestandvertrag333` antwortet wie `verwertung333`, wo § 341 Abs 1 über die Art entscheidet (beide ‚nicht geregelt‘, gleich ob und wann übersandt wurde), bei jeder Art außer Vermietung und Verpachtung und bei rechtzeitiger Übersendung an beide. Nur eine verspätete oder offene Übersendung eines Bestandvertrags ändert die Antwort. -/
theorem bestandvertrag333_wie333 (k : Fristkalender) (a : Verwertungsart331) (g : Gegenstand331) (h : Wertung) (t : KalenderTag)
    (x y : Option KalenderTag)
    (hv : vorbehalt341 a g = true ∨ (a ≠ .vermietung ∧ a ≠ .verpachtung) ∨ abschluss333 k t x y = .nichtGeregelt) :
    bestandvertrag333 k a g h t x y = verwertung333 a g h ∧
    (vorbehalt341 a g = true → bestandvertrag333 k a g h t x y = .nichtGeregelt) := by
  by_cases hb : vorbehalt341 a g = true
  · have h1 := (vorbehalt341_333_334 a g h hb).1
    simp [bestandvertrag333, hb, h1]
  · rcases hv with hv | hv | hv
    · exact absurd hv hb
    · simp [bestandvertrag333, hb, hv.1, hv.2]
    · simp [bestandvertrag333, hb, hv]

end AustrianLawLean.EO.Zwangsverwaltung332
