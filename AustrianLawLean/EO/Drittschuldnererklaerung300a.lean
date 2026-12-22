import AustrianLawLean.EO.Ueberweisung303
import AustrianLawLean.EO.Freibetrag291a
import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Übertragene Forderung, Drittschuldnererklärung und ihre Kosten (§§ 300a bis 302 EO)

Was das gerichtliche Pfandrecht von einer vorher abgetretenen oder verpfändeten Forderung erfasst, wie es im Rang zu einem vertraglichen Pfandrecht steht und wann der Drittschuldner an den Vertragspfandgläubiger zahlen oder hinterlegen muss (§ 300a); wann und worüber der Drittschuldner sich zu erklären hat, an wen er die Erklärung schickt und was ihm bei Verstößen droht (§ 301); was er als Ersatz für die Erklärung bekommt, wer ihn trägt und woraus er ihn einbehalten darf (§ 302).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 300a (`NOR40233807`), § 301 (`NOR40233823`), § 302 (`NOR40187914`).

Zitierte Normen außerhalb der Fassung: EO § 56 Abs 3 (`NOR40237076`, in `Saeumnis55a`, über `Saeumnis55a.fristEnde56`), § 75 (`NOR40233591`, in `Kosten74`, über `Drittschuldner292f.ersatz292h`), § 289 Abs 2 (`NOR40233790`, in `Forderungen289`, über `Forderungen289.bestellung289`), § 291c Abs 2 (`NOR40234152`, nur im Normtext und als Eingabe), § 292h (`NOR40021419`, in `Drittschuldner292f`, über `Drittschuldner292f.einbehalt292h` und `Drittschuldner292f.ersatz292h`), § 294 Abs 2 (`NOR40233800`, in `Pfaendung294`, über `Pfaendung294.verwalter294` und `Pfaendung294.aufforderung294`), § 300 Abs 2 und 3 (`NOR40237129`, in `Umfang299`, über `Umfang299.zuteilung300`), § 303 Abs 1 (`NOR40233824`, in `Ueberweisung303`, über `Ueberweisung303.berechtigt303`), § 308 (`NOR40233830`, nur im Normtext); ZPO §§ 41 und 43 (`NOR12020172`, `NOR12020174`, in `ZPO.Kosten`, über `ZPO.Kosten.kostenfolge`), § 64 Abs 1 Z 1 (`NOR40243638`, nur in der Rechtsprechung zu § 302), §§ 125 und 126 (`NOR12020258`, `NOR40138482`, über `Saeumnis55a.fristEnde56`, `Fristart78.ende78` und `ZPO.Fristberechnung125.wochenfristEnde`).

Zitate:
* **§ 300a EO:**
  * § 300a Abs 1: „Das gerichtliche Pfandrecht erfasst eine Forderung soweit nicht, als diese vor seiner Begründung übertragen wurde.“
  * § 300a Abs 2 Satz 1: „Wurde die Forderung vor der Begründung eines gerichtlichen Pfandrechts verpfändet, so steht dies der Begründung eines gerichtlichen Pfandrechts nicht entgegen.“
  * § 300a Abs 2 Satz 2: „§ 300 Abs. 2 und 3 über die Rangordnung der Pfandrechte ist sinngemäß anzuwenden.“
  * § 300a Abs 2 Satz 3: „Bei einer Gehaltsforderung oder einer anderen in fortlaufenden Bezügen bestehenden Forderung erfasst das vertragliche Pfandrecht nur die Bezüge, die fällig werden, sobald der Anspruch gerichtlich geltend gemacht wurde oder ein Anspruch auf Verwertung besteht und die gerichtliche Geltendmachung bzw. der Verwertungsanspruch dem Drittschuldner angezeigt wurde.“
  * § 300a Abs 2 Satz 4: „Der Drittschuldner hat Zahlungen auf Grund des vertraglichen Pfandrechts erst vorzunehmen, sobald dessen Gläubiger einen Anspruch auf Verwertung hat und dies dem Drittschuldner angezeigt wurde.“
  * § 300a Abs 2 Satz 5: „Davor ist der Drittschuldner auf Verlangen eines Gläubigers verpflichtet, die vom vertraglichen Pfandrecht erfassten Bezüge nach Maßgabe ihrer Fälligkeit beim Exekutionsgericht zu hinterlegen.“
  * § 300a Abs 3: „Dass ein gerichtliches Pfandrecht nach § 291c Abs. 2 erlischt, ist nach Abs. 1 bis 2 unbeachtlich, sobald es wieder auflebt.“
* **§ 301 EO:**
  * § 301 Abs 1 Satz 1: „Sofern der betreibende Gläubiger nichts anderes beantragt und die Zustellung des Zahlungsverbots nach § 294 Abs. 2 nicht dem Verwalter obliegt, hat das Gericht dem Drittschuldner gleichzeitig mit dem Zahlungsverbot aufzutragen, sich binnen vier Wochen darüber zu erklären:“
  * § 301 Abs 1 Z 1: „ob und inwieweit er die gepfändete Forderung als begründet anerkenne und Zahlung zu leisten bereit sei;“
  * § 301 Abs 1 Z 2: „ob und von welchen Gegenleistungen seine Zahlungspflicht abhängig sei;“
  * § 301 Abs 1 Z 3: „ob und welche Ansprüche andere Personen auf die gepfändete Forderung erheben, insbesondere solche nach § 300 a;“
  * § 301 Abs 1 Z 4: „ob und wegen welcher Ansprüche zu Gunsten anderer Gläubiger an der Forderung ein Pfandrecht bestehe, auch wenn das Verfahren nach § 291 c Abs. 2 eingestellt wurde;“
  * § 301 Abs 1 Z 5: „die vom Verpflichteten bekannt gegebenen Unterhaltspflichten,“
  * § 301 Abs 1 Z 6: „ist ein Verwalter bestellt oder zu bestellen, ob die Berechnung des unpfändbaren Freibetrags durch diesen angeregt wird.“
  * § 301 Abs 2: „Der Drittschuldner hat seine Erklärung dem Exekutionsgericht sowie eine Abschrift davon dem Verwalter – ist keiner bestellt, dem betreibenden Gläubiger – zu übersenden.“
  * § 301 Abs 3 Satz 1: „Hat der Drittschuldner seine Pflichten nach Abs. 1 schuldhaft nicht, vorsätzlich oder grob fahrlässig unrichtig oder unvollständig erfüllt, so ist dem Drittschuldner trotz Obsiegens im Drittschuldnerprozess (§ 308) der Ersatz der Kosten des Verfahrens aufzuerlegen.“
  * § 301 Abs 3 Satz 2: „§ 43 Abs. 2 ZPO gilt sinngemäß.“
  * § 301 Abs 3 Satz 3: „Überdies haftet der Drittschuldner dem betreibenden Gläubiger für den Schaden, der dadurch entsteht, dass er seine Pflichten schuldhaft überhaupt nicht, vorsätzlich oder grob fahrlässig unrichtig oder unvollständig erfüllt hat.“
  * § 301 Abs 3 Satz 4: „Diese Folgen sind dem Drittschuldner bei Zustellung des Auftrags bekanntzugeben.“
  * § 301 Abs 4: „Wurde eine wiederkehrende Forderung gepfändet, so hat der Drittschuldner den betreibenden Gläubiger von der nach wie vor bestehenden Beendigung des der Forderung zugrunde liegenden Rechtsverhältnisses innerhalb einer Woche nach Ende des Monats, der dem Monat folgt, in dem das Rechtsverhältnis beendet wurde, zu verständigen. Abs. 3 ist anzuwenden, wobei die Haftung auf 1 000 Euro je Bezugsende beschränkt ist.“
  * § 301 Abs 5: „Ist ein Verwalter bestellt, so obliegt es ihm, dem Drittschuldner den Auftrag zur Abgabe der Drittschuldnererklärung zu erteilen; er kann aber davon absehen.“
* **§ 302 EO:**
  * § 302 Abs 1 Satz 1: „Für die mit der Abgabe der Erklärung verbundenen Kosten stehen dem Drittschuldner als Ersatz zu:“
  * § 302 Abs 1 Z 1: „35 Euro, wenn eine wiederkehrende Forderung gepfändet wurde und diese besteht;“
  * § 302 Abs 1 Z 2: „25 Euro in den sonstigen Fällen.“
  * § 302 Abs 2 Satz 1: „Die Kosten sind vorläufig vom betreibenden Gläubiger zu tragen; ihm ist deren Ersatz an den Drittschuldner vom Gericht aufzuerlegen.“
  * § 302 Abs 2 Satz 2: „Die zuerkannten Beträge sind von Amts wegen als Kosten des Exekutionsverfahrens zu bestimmen.“
  * § 302 Abs 2 Satz 3: „Mehrere betreibende Gläubiger haben die Kosten zu gleichen Teilen zu tragen.“
  * § 302 Abs 3 Satz 1: „Der Drittschuldner ist im Fall des Abs. 1 berechtigt, den ihm als Kostenersatz zustehenden Betrag von dem dem Verpflichteten zustehenden Betrag der überwiesenen Forderung einzubehalten, sofern dadurch der unpfändbare Betrag nicht geschmälert wird; sonst von dem dem betreibenden Gläubiger zustehenden Betrag.“
  * § 302 Abs 3 Satz 2: „§ 292h Abs. 3 ist anzuwenden.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 300a (6 Treffer), § 301 (36 Treffer), § 302 (14 Treffer); zu §§ 301 und 302 sind nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: OLG Graz (RG0000124), OLG Wien (RW0000516, RW0000472, RW0000634), LG Klagenfurt (RKL0000031), LG für ZRS Wien (RWZ0000090, RWZ0000095), LG St. Pölten (RSP0000068), LG für ZRS Graz (RGZ0000023), LG Eisenstadt (RES0000123, RES0000059), LG Krems an der Donau (RKR0000017, RKR0000015), LG Linz (RLI0000024) und ein Landesgericht mit dem ECLI-Gerichtscode LG00469 (RRD0000015, RRD0000006). Rechtssätze im Wortlaut:
* § 300a, OGH **RS0109092** (`ECLI:AT:OGH0002:1997:RS0109092`, 3Ob2078/96a; 1Ob101/09y; 3Ob87/26d; 2026-06-23): »Die Forderungsexekution geht bei einer früher erfolgten Zession ins Leere.« Einordnung: Bestätigt `entgegenNach300a`: eine vorher abgetretene Forderung erfasst das Pfandrecht nicht (besteht, die Abtretung steht entgegen).
* § 300a, OGH **RS0106417** (`ECLI:AT:OGH0002:1996:RS0106417`, 3Ob2155/96z; 3Ob87/26d; 2026-06-23): »Bei Forderungsabtretung geht die Exekution ins Leere. Der Zessionar der gepfändeten Geldforderung hat keine Beteiligtenstellung im Exekutionsverfahren und damit keine Legitimation zum Antrag auf Einstellung der Exekution.« Einordnung: Erster Satz wie RS0109092; die fehlende Beteiligtenstellung des Zessionars (Antrag auf Einstellung) ist nicht modelliert.
* § 300a, OGH **RS0113042** (`ECLI:AT:OGH0002:2000:RS0113042`, 8Ob312/98k; 2000-01-27): »1. § 300a Abs 2 EO sieht vor, dass das vertragliche Pfandrecht nur Bezüge erfasst, die fällig geworden sind, nachdem der Anspruch gerichtlich geltend gemacht oder der Gläubiger - auf Grund einer mit dem Schuldner getroffenen Vereinbarung - einen Verwertungsanspruch hat und dies dem Drittschuldner angezeigt wurde. Als gerichtliche Geltendmachung ist im Konkurs die Anmeldung der Forderung anzusehen. Wurde ab Eröffnung des Schuldenregulierungsverfahrens der pfändbare Teil der Bezüge des Schuldners gemäß § 187 Abs 1 Z 5 KO auf ein Massekonto des Konkursgerichtes erlegt wurde, ist bezüglich dieser Beträge das Konkursgericht als Drittschuldner anzusehen und ist die nach § 300a Abs 2 EO erforderliche Anzeige mit der Forderungsanmeldung erfolgt. 2. Zahlungen auf Grund eines vertraglichen Pfandrechts hat der Drittschuldner gemäß § 300a Abs 2 3. Satz EO erst vorzunehmen, sobald der Gläubiger einen Anspruch auf Verwertung hat und dies dem Drittschuldner angezeigt wurde. Einen Anspruch auf Verwertung hat der Gläubiger schon bei Vorliegen eines Exekutionstitels. Soweit die gesicherte Forderung in der Prüfungstagsatzung vom Schuldner anerkannt wurde, ist das Vorliegen eines Exekutionstitels und dessen Anzeige an den Drittschuldner zu bejahen.« Einordnung: Im Konkurs gilt die Anmeldung als gerichtliche Geltendmachung: `bezugErfasst300a` nimmt den Tag der Geltendmachung als Eingabe (Folgerung); Insolvenzfolgen nicht modelliert.
* § 300a, OGH **RS0109093** (`ECLI:AT:OGH0002:1997:RS0109093`, 3Ob2078/96a; 1997-12-17): »Auch die sicherungsweise Forderungsabtretung - bei der allerdings die Publizitätsvorschriften einzuhalten sind, fällt unter § 300a Abs 1 (und nicht unter § 300a Abs 2) EO.« Einordnung: **Einschränkung** (siehe Spannungen): `entgegenNach300a` mit `Vorgang300a.sicherungsabtretung`.
* § 300a, OGH **RS0109094** (`ECLI:AT:OGH0002:1997:RS0109094`, 3Ob2078/96a; 1997-12-17): »Auf Anweisungen ist § 300a Abs 1 EO nicht analog anzuwenden.« Einordnung: Keine Analogie für Anweisungen: `Vorgang300a.anweisung` gibt in beiden Sichten ‚nicht geregelt‘.
* § 300a, OGH **RS0106416** (`ECLI:AT:OGH0002:1996:RS0106416`, 3Ob2155/96z; 3Ob2078/96a; 1997-12-17): »Da der vor der Pfändung abgetretene Teil der Forderung nicht mehr "durch die Exekution betroffen" im Sinn des § 37 Abs 1 EO ist, ist eine Exszindierungsklage überflüssig und abzuweisen.« Einordnung: Der vorher abgetretene Teil ist nicht betroffen (`rest300a`); die Exszindierungsklage ist nicht modelliert.
* § 301, OGH **RS0004011** (`ECLI:AT:OGH0002:1991:RS0004011`, 9ObA13/91; 8Ob66/24z; 2024-09-26): »Ansprüche auf Vermögensangabe, die im Exekutionsverfahren entstehen, können nicht nach Art XLII EGZPO, sondern nur in den in diesem Verfahren ausdrücklich vorgesehenen Formen geltend gemacht werden, weil dem betreibenden Gläubiger das nach Art XLII Abs 2 EGZPO geforderte privatrechtliche Interesse an der Ermittlung des Vermögens- und Schuldenstandes fehlt; sein Anspruch ist ein rein verfahrensrechtlicher, also öffentlich-rechtlicher Anspruch. Der betreibende Gläubiger hat daher aus dem Titel der zwangsweisen Durchsetzung seiner ihm gegen den Verpflichteten zustehenden Forderung keinen Anspruch gegen den Drittschuldner auf eidliche Angabe der dem Verplichteten gegen jenen zustehenden Ansprüche.« Einordnung: Kein klagbarer Anspruch auf die Erklärung; das Modell kennt als Folgen nur Kosten und Haftung (`kosten301`, `haftung301`): bestätigt.
* § 301, OGH **RS0000464** (`ECLI:AT:OGH0002:1957:RS0000464`, 4Ob122/57; 3Ob84/72; 3Ob123/73; 7Ob601/81; 4Ob125/83; 9ObA13/91; 9ObA359/98d; 9ObA85/07a; 6Ob147/20s; 2020-09-15): »1.) Der Anspruch nach § 301 EO ist im Klagewege nicht durchsetzbar (vgl SZ 13/238); der Drittschuldner macht sich nur schadenersatzpflichtig. 2.) Der Drittschuldner haftet dem Betreibenden, wenn er keine Äußerung nach § 301 EO abgegeben hat, für aufgelaufene Prozeßkosten.« Einordnung: Nicht klagbar, nur Schadenersatz: bestätigt `haftung301`.
* § 301, OLG Graz **RG0000124** (`ECLI:AT:OLG0639:2016:RG0000124`, 6Ra28/16h; 2016-04-28): »1. Bei fehlender oder fehlerhafter Drittschuldnererklärung steht dem betreibenden Gläubiger trotz offensichtlicher Überklagung (teilweiser) Kostenersatz zu. 2. Die Pauschalgebühr ist auf Basis des ersiegten Betrages zuzuerkennen.« Einordnung: Teilweiser Kostenersatz trotz Überklagung (Gericht zweiter Instanz): `kosten301` fragt nur nach den gesamten Kosten; Teilersatz nicht modelliert.
* § 301, OGH **RS0004019** (`ECLI:AT:OGH0002:1992:RS0004019`, 9ObA66/92; 9ObA39/16z; 2016-04-21): »Eine Erklärung gemäß § 301 EO ist weder ein Anerkenntnis im Sinne des § 395 ZPO noch ein rechtsgeschäftliches Anerkenntnis noch ein Geständnis im Sinne des § 266 ZPO, sondern lediglich ein außergerichtliches Geständnis, im Ergebnis sohin eine bloße Wissenserklärung.« Einordnung: Rechtsnatur der Erklärung (Wissenserklärung): nicht modelliert.
* § 301, OLG Wien **RW0000516** (`ECLI:AT:OLG0009:2011:RW0000516`, 10Ra28/11b; 2011-05-19): »Auch wenn der betreibende Gläubiger gegen denselben Verpflichteten mehrere unterschiedliche Exekutionsferfahren führt, hat er in jedem einzelnen Verfahren Anspruch auf Abgabe einer Drittschuldnererklärung.« Einordnung: Erklärung in jedem Exekutionsverfahren (Gericht zweiter Instanz): `auftrag301` gilt je Verfahren; bestätigt.
* § 301, OLG Wien **RW0000472** (`ECLI:AT:OLG0009:2010:RW0000472`, 8Ra21/10g; 2010-03-26): »Hat der Kläger im Drittschuldnerprozess überklagt, weil er einen vernünftigen Rahmen üblicher Einkommensverhältnisse deutlich überschritten hat, sind ihm Kosten in sinngemäßer Anwendung des § 43 Abs. 2 ZPO auf Basis einer nach § 273 ZPO ermittelten Bemessungsgrundlage auch ohne Mitverschuldenseinwand zuzusprechen. § 301 Abs 3 EO ist im Rekursverfahren nicht (mehr) anzuwenden.« Einordnung: Sinngemäße Anwendung des § 43 Abs 2 ZPO auf eine geschätzte Bemessungsgrundlage (Gericht zweiter Instanz): `kosten301` nimmt den gerechtfertigten Betrag als Eingabe; das Rekursverfahren ist nicht modelliert.
* § 301, LG Klagenfurt **RKL0000031** (`ECLI:AT:LGKL729:2007:RKL0000031`, 1R334/07y; 2007-12-21): »Ist die Drittschuldnererklärung inhaltsleer iS des § 301 Abs 1 EO geblieben, können dafür keine Kosten zuerkannt werden.« Einordnung: **Gerichte** (siehe Spannungen): `anspruchNach302` mit inhaltsleerer Erklärung (Gericht zweiter Instanz).
* § 301, OGH **RS0003991** (`ECLI:AT:OGH0002:1975:RS0003991`, 3Ob98/75; 4Ob50/82; 4Ob125/83; 7Ob618/92; 9ObA183/99y; 8ObA51/07v; 2007-10-11): »Für die Schadenersatzklage, mit der der betreibende Gläubiger den ihm durch die Nichterfüllung der Äußerungspflicht entstandenen Schaden geltend macht, ist keinesfalls das Arbeitsgericht zuständig, weil der Schadenersatzanspruch mit der gepfändeten Forderung in keinem rechtlichen Zusammenhang steht.« Einordnung: Zuständigkeit für die Schadenersatzklage: nicht modelliert.
* § 301, LG für ZRS Wien **RWZ0000090** (`ECLI:AT:LG00003:2006:RWZ0000090`, 46R245/06d; 2006-04-26): »Eine Drittschuldnererklärung ist, von Formmängeln wie der fehlenden Unterschrift abgesehen, nicht verbesserungsfähig.« Einordnung: Verbesserung der Erklärung (Gericht zweiter Instanz): nicht modelliert.
* § 301, OLG Wien **RW0000634** (`ECLI:AT:OLG0009:2004:RW0000634`, 7Ra121/04x; 2004-08-27): »Der betreibende Gläubiger ist nur dann verpflichtet, das Klagebegehren im Drittschuldnerprozess auf Kosten einzuschränken, wenn eine inhaltlich richtig und vollständige Drittschuldnererklärung im Prozess nachgeholt wird. Stützt hingegen der Gläubiger das Klagebegehren auf §292e EO und wird ein verschleiertes Entgelt vom Gericht nicht festgestellt, jedoch das Vorliegen eines Scheindienstverhältnisses des Verpflichteten mit dem Drittschuldner als gewerberechtlicher Geschäftsführer, so wird der Drittschuldner gemäß § 301 Abs. 3 EO kostenersatzpflichtig, wenn er den Umstand des Vorliegens eines Scheindienstverhältnisses im Drittschuldnerprozess nicht vorgebracht hat. In dieser Konstellation ist der Gläubiger nicht verpflichtet, das Klagebegehren allein aufgrund des Vorbringens des beklagten Drittschuldners hinsichtlich eines die Pfändungsgrenzen nicht übersteigenden Einkommens des Verpflichteten einzuschränken.« Einordnung: Einschränkung des Begehrens auf Kosten und Kostenpflicht bei Scheindienstverhältnis (Gericht zweiter Instanz): Prozessführung nicht modelliert; die Unvollständigkeit ist `Erfuellung301.unvollstaendig`.
* § 302, LG St. Pölten **RSP0000068** (`ECLI:AT:LG00199:2007:RSP0000068`, 7R97/07f; 2007-12-03): »Die Gewährung der Verfahrenshilfe im Umfang des § 64 Abs 1 Z 1 lit a bis f ZPO befreit die betreibende Partei nicht von der Verpflichtung zum Ersatz der Kosten der Drittschuldnererklärung. Die Kosten der Drittschuldnererklärung sind keine Kosten, Gebühren oder Auslagen im Sinne des § 64 Abs 1 Z 1 lit a bis f ZPO.« Einordnung: **Gerichte** (siehe Spannungen): `auferlegungNach302` mit Verfahrenshilfe (Gericht zweiter Instanz).
* § 302, LG für ZRS Graz **RGZ0000023** (`ECLI:AT:LG00638:2007:RGZ0000023`, 4R116/07v; 2007-05-22): »Die bewilligte Verfahrenshilfe befreit nicht von der Zahlung der Drittschuldneräußerungskosten. Eine Analogie zu § 64 Abs 1 Z 1 lit b ZPO (Kosten von Amtshandlungen außerhalb des Gerichtes, etwa Öffnen versperrter Vollzugsorte, ist nicht geboten. Drittschuldneräußerungskosten fallen nicht, auch nicht analog, unter die in § 64 Abs 1 Z 1 ZPO genannten Kosten und Gebühren.« Einordnung: Wie RSP0000068 (Gericht zweiter Instanz).
* § 302, LG Eisenstadt **RES0000123** (`ECLI:AT:LG00309:2007:RES0000123`, 13R55/07x; 2007-04-24): »Die nach § 64 Abs 1 Z 1 ZPO bewilligte Verfahrenshilfe umfasst auch die Kosten des Drittschuldners für seine Drittschuldneräußerung.« Einordnung: Gegenansicht zu RSP0000068 (Gericht zweiter Instanz; siehe Spannungen).
* § 302, LG Krems an der Donau **RKR0000017** (`ECLI:AT:LG00129:2006:RKR0000017`, 1R162/06p; 2006-11-17): »Auch bei einer sehr großzügigen Auslegung der Bestimmungen des § 64 Abs. 1 Z 1 ZPO erachtet es der erkennende Senat als nicht geboten und zulässig darunter auch Kosten einer anderen Partei des Exekutionsverfahrens – vorliegend des Drittschuldners zu subsumieren. Insbesonders besteht keine Möglichkeit, sie als Kosten von Amtshandlungen außerhalb des Gerichtes nach § 64 Abs. 1 Z 1 lit. b ZPO anzusehen und vorläufig aus Amtsgeldern zu berichtigen, wenn der betreibenden Partei in diesem Umfang Verfahrenshilfe bewilligt wurde.« Einordnung: Wie RSP0000068 (Gericht zweiter Instanz).
* § 302, LG Eisenstadt **RES0000059** (`ECLI:AT:LG00309:2004:RES0000059`, 13R305/04g; 2004-12-02): »Verschiedene Drittschuldner können nicht verpflichtet werden, ihre Drittschuldnererklärung in einem einzigen Schriftsatz zu verbinden, auch wenn sie durch den selben Vertreter (hier: Hausverwaltung) vertreten sind und die Drittschuldnererklärungen am gleichen Tag eingebracht werden.« Einordnung: Form der Erklärungen mehrerer Drittschuldner (Gericht zweiter Instanz): nicht modelliert.
* § 302, Landesgericht (ECLI-Gerichtscode LG00469) **RRD0000015** (`ECLI:AT:LG00469:2004:RRD0000015`, 6R146/04v; 2004-06-22): »Wird trotz des konkreten Verzichtes des betreibenden Gläubigers auf Abgabe einer Drittschuldnererklärung dennoch vom Gericht dem Drittschuldner aufgetragen, eine Drittschuldnererklärung abzugeben, so hat dieser Anspruch auf Kostenersatz.« Einordnung: Ersatz trotz Verzicht, wenn das Gericht die Erklärung dennoch aufgetragen hat (Gericht zweiter Instanz): bestätigt `anspruchNach302` (die Abgabe zählt; `auftrag301` gibt bei anderem Antrag nur ‚nicht geregelt‘).
* § 302, LG für ZRS Wien **RWZ0000095** (`ECLI:AT:LG00003:2004:RWZ0000095`, 46R8/04y; 2004-02-27): »Die Verfahrenshilfe gemäß § 64 Abs 1 Z 1 ZPO umfasst auch die Kosten des Drittschuldners für seine Äußerung nach § 302 EO.« Einordnung: Wie RES0000123 (Gericht zweiter Instanz).
* § 302, LG Krems an der Donau **RKR0000015** (`ECLI:AT:LG00129:1999:RKR0000015`, 1R249/98t; 1999-04-02): »Die im § 6 Abs 1 Z 7 UStG angeführten juristischen Personen sind berechtigt, im Rahmen der Kosten für die Drittschuldneräußerung Umsatzsteuer zu begehren.« Einordnung: Umsatzsteuer auf den Ersatz (Gericht zweiter Instanz): nicht modelliert.
* § 302, LG Linz **RLI0000024** (`ECLI:AT:LG00458:1998:RLI0000024`, 11R438/98b; 1998-12-03): »Die "Leistung der Abgabe der Drittschuldnererklärung" ist eine im Sinne von § 1 Absatz 1 Ziffer 1 UStG steuerbare Leistung. Der Tatbestand der Steuerbefreiung nach § 1 Abs. 1 Z 1 iVm. § 6 Abs. 1 Z 7 UStG liegt bei der Abgabe der Drittschuldnererklärung durch eine Pensionsversicherungsanstalt nicht vor, da bei dieser Leistung der Abgabe der Drittschuldnererklärung kein Umsatz der Träger der Sozialversicherungen untereinander oder an die Versicherten vorliegt.« Einordnung: Umsatzsteuer (Gericht zweiter Instanz): nicht modelliert.
* § 302, Landesgericht (ECLI-Gerichtscode LG00469) **RRD0000006** (`ECLI:AT:LG00469:1998:RRD0000006`, 6R24/98s; 1998-01-27): »Durch den gemäß § 302 Abs. 1 EO mit S 150,-- bestimmten Ersatzbetrag wird der Drittschuldnern im Durchschnitt auferlaufene Kostenaufwand abgegolten; höhere Kosten gebühren nur ausnahmsweise dann, wenn sie im einzelnen (durch Vorlage von Urkunden) und auf den konkreten Fall bezogen, nachgewiesen werden.« Einordnung: Pauschalbetrag einer früheren Fassung (S 150), höhere Kosten nur bei Nachweis (Gericht zweiter Instanz): `ersatzbetrag302` gibt die festen Beträge der geltenden Fassung; höhere Kosten nicht modelliert.

## Spannungen

### Sicherungsabtretung
**Art:** Einschränkung

**Wortlaut:** § 300a Abs 1 EO (`NOR40233807`): „Das gerichtliche Pfandrecht erfasst eine Forderung soweit nicht, als diese vor seiner Begründung übertragen wurde.“

**Rechtsprechung:** OGH RS0109093, 3Ob2078/96a, 1997-12-17: »Auch die sicherungsweise Forderungsabtretung - bei der allerdings die Publizitätsvorschriften einzuhalten sind, fällt unter § 300a Abs 1 (und nicht unter § 300a Abs 2) EO.«

**Modell:** `entgegenNach300a` gibt für eine vorherige Sicherungsabtretung nach dem Wortlaut besteht (Übertragung), nach der Rechtsprechung nur mit eingehaltener Publizität (Wertung); `entgegen300a` gibt ohne Publizität offen (`entgegen300a_beispiele`).

### Inhaltsleere Drittschuldnererklärung
**Art:** Gerichte

**Wortlaut:** § 302 Abs 1 Satz 1 EO (`NOR40187914`): „Für die mit der Abgabe der Erklärung verbundenen Kosten stehen dem Drittschuldner als Ersatz zu:“

**Rechtsprechung:** LG Klagenfurt (Gericht zweiter Instanz) RKL0000031, 1R334/07y, 2007-12-21: »Ist die Drittschuldnererklärung inhaltsleer iS des § 301 Abs 1 EO geblieben, können dafür keine Kosten zuerkannt werden.«

**Modell:** `anspruchNach302` gibt nach dem Wortlaut für jede abgegebene Erklärung besteht, nach der Rechtsprechung für eine inhaltsleere ausgeschlossen; `anspruch302` gibt dort offen (`kosten302_beispiele`).

### Ersatz bei Verfahrenshilfe des Gläubigers
**Art:** Gerichte

**Wortlaut:** § 302 Abs 2 Satz 1 EO (`NOR40187914`): „Die Kosten sind vorläufig vom betreibenden Gläubiger zu tragen; ihm ist deren Ersatz an den Drittschuldner vom Gericht aufzuerlegen.“

**Rechtsprechung:** LG St. Pölten (Gericht zweiter Instanz) RSP0000068, 7R97/07f, 2007-12-03: »Die Gewährung der Verfahrenshilfe im Umfang des § 64 Abs 1 Z 1 lit a bis f ZPO befreit die betreibende Partei nicht von der Verpflichtung zum Ersatz der Kosten der Drittschuldnererklärung.« LG Eisenstadt (Gericht zweiter Instanz) RES0000123, 13R55/07x, 2007-04-24: »Die nach § 64 Abs 1 Z 1 ZPO bewilligte Verfahrenshilfe umfasst auch die Kosten des Drittschuldners für seine Drittschuldneräußerung.«

**Modell:** `auferlegungNach302` gibt nach dem Wortlaut die Auferlegung ohne Unterschied; in der Rechtsprechung, die uneinheitlich ist (wie RSP0000068 auch RGZ0000023 und RKR0000017, wie RES0000123 auch RWZ0000095), mit Verfahrenshilfe offen; `auferlegung302` gibt dort offen (`kosten302_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zahlungen auf Grund des vertraglichen Pfandrechts‘ (§ 300a Abs 2 Satz 4):** jede Zahlung oder nur die auf fortlaufende Bezüge des Satzes 3. Lesart `Lesart300a`; `zahlung300a` gibt offen, wo die Lesarten abweichen (`zahlung300a_beispiele`).
* **‚vor seiner Begründung‘ (§ 300a Abs 1, Abs 2 Satz 1):** am selben Tag ist die Reihenfolge unbekannt (`vorher300a` gibt offen).
* **‚binnen vier Wochen‘ (§ 301 Abs 1), ‚innerhalb einer Woche nach Ende des Monats‘ (§ 301 Abs 4):** Fristen eines Dritten, keine Prozesshandlungen; das Modell rechnet sie als materielle Fristen (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (`erklaerung301_feiertag`, `erklaerung301_werktag_karfreitag`, `verstaendigung301_frist`). Gegenlesart zu Abs 1: Die Erklärung geht auf Auftrag des Gerichts auch an das Gericht, dann rückte auch der Karfreitag fest (§ 126 Abs 2 ZPO über § 78 Abs 1 EO).
* **‚zu gleichen Teilen‘ (§ 302 Abs 2 Satz 3):** Rundung in Cent als Eingabe (`Verteilung122.Rundung125`, `anteile302`).
* **‚sofern dadurch der unpfändbare Betrag nicht geschmälert wird; sonst‘ (§ 302 Abs 3 Satz 1):** ganz oder teilweise vom Verpflichteten; dieselbe Wortlautfrage wie § 292h Abs 1 (`Drittschuldner292f.Lesart292h` als Eingabe von `einbehalt302`).
* **Auftrag durch Gericht und Verwalter (§ 301 Abs 1 und 5):** Ist ein Verwalter bestellt, die Forderung aber nicht von ihm ermittelt, obliegt die Zustellung nach § 294 Abs 2 nicht ihm; ob dann Abs 1 (Gericht) oder Abs 5 (Verwalter) vorgeht, löst der Text nicht auf. Lesart `Lesart301` als Eingabe von `auftragNach301` und `verwalterNach301`; `auftrag301` und `verwalter301` geben dort offen (`auftrag301_beispiele`). Nach keiner Lesart sind Gericht und Verwalter zugleich zuständig (`auftrag301_verwalter301`).
* **‚nicht‘ bzw. ‚überhaupt nicht … erfüllt‘ (§ 301 Abs 3 Satz 1 und 3) bei verspäteter Abgabe:** ob die Frist zur Pflicht gehört (verspätet = nicht erfüllt) oder eine nachgeholte Erklärung nach ihrem Inhalt zählt. Lesart `Verspaetung301` als Eingabe von `nichtErfuelltNach301`; `nichtErfuellt301` gibt offen, wo die Lesarten abweichen. Ohne Abgabe ist die Pflicht erst nach dem Fristende nicht erfüllt (`nichtErfuellt301_beispiele`).
* **Fristen und Folgen (§ 301 Abs 3 und 4, Review-Fix):** Kosten, Haftung und die Haftung nach Abs 4 lesen das Fristende selbst (`kosten301`, `haftung301`, `haftungAbs4_301` über `verstossAm301` bzw. `verstaendigungsfristEnde301`); ein auf einen freien Tag fallendes Ende wirkt so bis in die Folge (`kosten301_beispiele`, `haftung301_abs4`). Die Obergrenze von 1 000 Euro je Bezugsende steckt in `haftungAbs4_301`.

## Befunde

* **§ 301 Abs 2 und § 303 Abs 1 (`uebersendung301_wie303`):** Für alle Eingaben geht die Abschrift der Erklärung an den, der nach § 303 Abs 1 einzieht (`Ueberweisung303.berechtigt303`).
* **§ 301 Abs 1 und § 125 ZPO (`erklaerungsfrist301_woche`):** Für jeden Kalender und jeden Zustelltag ist das frühe Ende der Erklärungsfrist das Ende der Vierwochenfrist nach `ZPO.Fristberechnung125.wochenfristEnde`.
* **§ 301 Abs 5 und § 294 Abs 2 Satz 2 (`verwalter301_aufforderung294`):** Für alle Eingaben obliegt dem Verwalter, der nach § 294 auffordern darf, auch der Auftrag (nach beiden Lesarten); eine unbedingte Pflicht hat er nie.
* **§ 301 Abs 1 und Abs 5 (`auftrag301_verwalter301`):** Für jede Lesart und alle Eingaben: erteilt das Gericht den Auftrag, ist der Verwalter dafür nicht zuständig.
* **§ 301 Abs 3 und § 43 ZPO (`kosten301_wie_kostenfolge`):** Für jeden Kalender, alle Tage und Beträge und jedes Ermessen: ist bis zu einem Stichtag sicher nach dem Fristende keine Erklärung abgegeben, schuldhaft, und hat der Gläubiger nicht mehr eingeklagt als gerechtfertigt, gibt `kosten301` die Kosten und auch `ZPO.Kosten.kostenfolge` vollen Ersatz durch den Beklagten.
* **§ 301 Abs 4 mit Abs 3 (`haftung301_abs4`):** Beendigung am 15. 1. 2027, Fristende Sonntag, 7. 3. (offen bis 8. 3.); ohne Verständigung haftet der Drittschuldner ab 9. 3. für höchstens 1 000 Euro, am 8. 3. offen.
* **Beträge (`rest300a_summe`, `hoechstbetrag301_hoechstens`, `anteile302_hoechstens`, `einbehalt302_summe`):** Für alle Eingaben: erfasster Rest und übertragener Teil ergeben die Forderung; die Haftung nach Abs 4 ist höchstens 1 000 Euro und der Schaden; abgerundete Teile übersteigen den Ersatz nie; was vom Verpflichteten und vom Gläubiger einbehalten wird, ergibt den Ersatz.
* **§ 300a Abs 1 und § 308 Abs 3 (`Verwalter308.einfluss308_nach300a`):** Eine Abtretung, die nach § 300a Abs 1 entgegensteht, ist nie zugleich nach § 308 Abs 3 ‚ohne Einfluss‘.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = ‚besteht‘; ‚nicht entgegen‘ = ‚ausgeschlossen‘; ‚nur … sobald‘, ‚erst … sobald‘ als notwendige Bedingung; Schweigen = ‚nicht geregelt‘. Bei `entgegen300a` heißt ‚besteht‘, dass der Vorgang der Erfassung entgegensteht.
* Tage als `KalenderTag`, Beträge in Cent. Abtretung, Verpfändung, Anzeige, Antrag, Bestellung, Ermittlung, Zustellung, Abgabe, Erfüllung, Obsiegen, Beendigung, Überweisung, Einbehalt und Verfahrenshilfe sind Tatsachen; Reihenfolge am selben Tag, Publizität, Verschulden, Ursächlichkeit und die Voraussetzungen des § 43 Abs 2 ZPO sind Wertungen.
* Unmögliche Eingaben ergeben none: mehr übertragen als die Forderung, Abgabe oder Stichtag vor der Zustellung des Auftrags, Verständigung oder Stichtag vor der Beendigung, null Gläubiger, ein erloschenes und nicht wieder aufgelebtes Pfandrecht (`begruendung300a`), ein Antrag nach § 289 auf nichts.
* Gesetzliche Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`).

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 150 Mutanten, 124 gültig, 99 getötet, 25 überlebt, 26 ungültig. Gegen die Überlebenden kamen Beispiele dazu (Zahlung ohne Verwertungsanspruch, Hinterlegung eines vor oder am Tag der Anzeige fälligen Bezugs, Abgabe am Zustelltag, Z 6 nach § 289 Abs 2, Bekanntgabe, Bestimmung bei offener Auferlegung, Ersatz nach § 292h Abs 3 mit und ohne Verlangen). Zweiter voller Lauf: 150 Mutanten, 124 gültig, 111 getötet, 13 überlebt, 26 ungültig. Die 13 Überlebenden sind gleichwertig:
* Tausch der Argumente von `Wertung.und` in `entgegenNach300a` und `haftung301` und von `Zustaendigkeit5b.beide5b` in `entgegen300a`, `zahlung300a`, `anspruch302`, `auferlegung302`: symmetrisch.
* `beide300a` mit vertauschten Tagen in `bezugErfasst300a` und `verwertbar300a`: das Maximum ist symmetrisch.
* Verneinung einer Eingabe im Aufruf einer Sicht oder Lesart, die sie nicht liest: ob fortlaufende Bezüge vorliegen, in `zahlung300a` (Lesart `Lesart300a.alle`), ob die Erklärung inhaltsleer ist, in `anspruch302`, und ob Verfahrenshilfe besteht, in `auferlegung302` (je Wortlaut).
* `folgemonatsende301`, Tag des Hilfsdatums 1 gegen 0 oder 2: nur Jahr und Monat des Ergebnisses von `Datum.plusMonate` werden gelesen.

Ohne gültigen Mutanten des Werkzeugs: `rang300a`, `bestimmung302`. Handmutanten (Kopien unter `~/scratch/eo/tmp-A17/hm`): `rang300a` ohne die vertraglichen Pfandrechte bricht `rang300a_beispiele`; `bestimmung302` mit ‚nicht geregelt‘ bei offener Auferlegung bricht `kosten302_beispiele`.

**Review-Fix (Paket 17, Befunde 4 und 5):** Nachlauf `--def` auf die neuen und geänderten Definitionen zu § 301 (`auftragNach301`, `auftrag301`, `verwalterNach301`, `verwalter301`, `nichtErfuelltNach301`, `nichtErfuellt301`, `verstoss301`, `verstossAm301`, `kosten301`, `haftung301`, `haftungAbs4_301`) mit `-j 2`: 87 Mutanten, 64 gültig, 53 getötet, 11 überlebt, 23 ungültig. Echt waren drei: `verwalterNach301` mit vertauschter Lesart bei der Pflicht, `nichtErfuelltNach301` mit `≤` (Abgabe am Stichtag) und `verstossAm301` bzw. `haftungAbs4_301` mit `≤` (Abgabe am Zustelltag, Verständigung oder Stichtag am Tag der Beendigung); dagegen kamen Beispiele in `auftrag301_beispiele`, `nichtErfuellt301_beispiele`, `kosten301_beispiele` und `haftung301_abs4` dazu. Nachlauf auf diese vier: 45 Mutanten, 28 gültig, 26 getötet, 2 überlebt, 17 ungültig. Gleichwertig sind:
* Tausch der Argumente von `Wertung.und` in `haftung301` und `haftungAbs4_301`, von `beide5b` in `verwalter301` und von `verstaendigung301` in `haftungAbs4_301` (beide Tatsachen werden mit ‚und‘ verknüpft): symmetrisch.
* Verneinung, ob der Verwalter die Forderung ermittelt hat, im Aufruf der Lesart `Lesart301.abs5` in `auftrag301` und `verwalter301`: nach dieser Lesart entscheidet nur, ob ein Verwalter bestellt ist.

## Nicht modelliert

* ‚nach Maßgabe ihrer Fälligkeit‘ (§ 300a Abs 2 Satz 5): wann zu hinterlegen ist; das Modell fragt je Bezug und Tag nur, ob die Pflicht besteht.
* Inhalt und Richtigkeit der Erklärung im Einzelnen (§ 301 Abs 1 Z 1 bis 5): ob sie richtig, unrichtig oder unvollständig ist, ist Eingabe (`Erfuellung301`, Wertungen); ob sie überhaupt erfüllt ist, folgt aus der Frist (`nichtErfuellt301`).
* Teilweiser Kostenersatz bei Überklagung (OLG Graz RG0000124), höhere als die festen Kosten, Umsatzsteuer, Form und Verbesserung der Erklärung (siehe Rechtsprechung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 300a, 301, 302 EO, OGH RS0109093, RS0109094, LG Klagenfurt RKL0000031, LG St. Pölten RSP0000068, LG Eisenstadt RES0000123 | `entgegen300a_beispiele`, `erklaerungsfrist301_woche`, `uebersendung301_wie303`, `kosten301_wie_kostenfolge`, `einbehalt302_summe`

namespace AustrianLawLean.EO.Drittschuldnererklaerung300a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Forderungen289 (Antrag289 bestellung289)
open AustrianLawLean.EO.Ueberweisung303 (Einzieher303 berechtigt303)

/-! ## Übertragene oder verpfändete Forderung (§ 300a Abs 1 und Abs 2 Satz 1) -/

/-- Liegt der Vorgang (Tag) vor der Begründung des gerichtlichen Pfandrechts (Tag)? Früher `ja`, später `nein`; am selben Tag ist die Reihenfolge nicht bekannt (`offen`). -/
def vorher300a (vorgang begruendung : KalenderTag) : Wertung :=
  if vorgang.val.toTag < begruendung.val.toTag then .ja
  else if begruendung.val.toTag < vorgang.val.toTag then .nein
  else .offen

/-- Was mit der Forderung vor der Pfändung geschehen ist. -/
inductive Vorgang300a where
  /-- Sie wurde übertragen (Zession). -/
  | abtretung
  /-- Sie wurde sicherungsweise abgetreten; ob die Publizitätsvorschriften eingehalten sind (Wertung). -/
  | sicherungsabtretung (publizitaet : Wertung)
  /-- Sie wurde (vertraglich) verpfändet. -/
  | verpfaendung
  /-- Der Gläubiger hat den Drittschuldner angewiesen, an einen anderen zu zahlen (Anweisung). -/
  | anweisung
  deriving DecidableEq, Repr

/-- **§ 300a Abs 1 und Abs 2 Satz 1 (je Sicht):** Steht der Vorgang der Erfassung der Forderung durch das gerichtliche Pfandrecht entgegen (Wertung ‚vorher‘, etwa `vorher300a`)? Eine vor der Begründung übertragene Forderung erfasst das Pfandrecht ‚soweit nicht‘ (`besteht`); eine vorher verpfändete: ‚steht … nicht entgegen‘ (`ausgeschlossen`); eine Anweisung nennt der Text nicht (‚nicht geregelt‘; OGH RS0109094: keine Analogie). Die Sicherungsabtretung ist im Wortlaut eine Übertragung; die Rechtsprechung (OGH RS0109093) verlangt die Publizität (Wertung). Ein späterer Vorgang: ‚nicht geregelt‘.
    * @key p300a/abs1
    * @key p300a/abs2/satz1 -/
def entgegenNach300a (s : Sicht5b) (v : Vorgang300a) (vorher : Wertung) : Ausgang :=
  match v with
  | .abtretung => folgeWenn vorher
  | .sicherungsabtretung p =>
    match s with
    | .wortlaut => folgeWenn vorher
    | .rechtsprechung => folgeWenn (Wertung.und vorher p)
  | .verpfaendung =>
    match vorher with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen
  | .anweisung => .nichtGeregelt

/-- **§ 300a Abs 1 und Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p300a/abs1
    * @key p300a/abs2/satz1 -/
def entgegen300a (v : Vorgang300a) (vorher : Wertung) : Ausgang :=
  beide5b (entgegenNach300a .wortlaut v vorher) (entgegenNach300a .rechtsprechung v vorher)

/-- **§ 300a Abs 1 (Umfang, Cent):** ‚soweit … als‘: Was erfasst das gerichtliche Pfandrecht von der Forderung, wenn ein Teil vor seiner Begründung übertragen wurde? Den Rest. Mehr übertragen, als die Forderung beträgt, ist unmöglich (`none`).
    * @key p300a/abs1 -/
def rest300a (forderung uebertragen : Nat) : Option Nat :=
  if forderung < uebertragen then none else some (forderung - uebertragen)

/-! ## Rang und fortlaufende Bezüge (§ 300a Abs 2 Satz 2 bis 5) -/

/-- **§ 300a Abs 2 Satz 2 mit § 300 Abs 2 und 3 (je Rundung):** Die Zuteilung aus der Forderung (verfügbar, Cent) an die vertraglichen und gerichtlichen Pfandrechte (je Zeitpunkt der Begründung und Betrag) nach `Umfang299.zuteilung300`, sinngemäß für beide Arten zusammen: das frühere Pfandrecht geht vor, gleicher Zeitpunkt heißt gleicher Rang.
    * @key p300a/abs2/satz2 -/
def rang300a (r : Verteilung122.Rundung125) (verfuegbar : Nat) (vertraglich gerichtlich : List (Nat × Nat)) : List (List Nat) :=
  Umfang299.zuteilung300 r verfuegbar (vertraglich ++ gerichtlich)

/-- Ab welchem Tag die Voraussetzung vorliegt, wenn sie aus zwei Ereignissen besteht (beide müssen eingetreten sein): der spätere Tag; fehlt eines, nie. -/
def beide300a (a b : Option KalenderTag) : Option Nat :=
  match a, b with
  | some x, some y => some (max x.val.toTag y.val.toTag)
  | _, _ => none

/-- **§ 300a Abs 2 Satz 3:** Erfasst das vertragliche Pfandrecht den Bezug, der am Fälligkeitstag fällig wird? Nur bei einer Gehaltsforderung oder anderen fortlaufenden Bezügen (Tatsache; sonst ‚nicht geregelt‘). Die Voraussetzung: gerichtliche Geltendmachung oder Verwertungsanspruch (früherer der beiden Tage) und deren Anzeige an den Drittschuldner; ‚nur … sobald‘: fällig danach, `nichtGeregelt`; davor oder ohne die Voraussetzung `ausgeschlossen`; am selben Tag `offen`.
    * @key p300a/abs2/satz3 -/
def bezugErfasst300a (fortlaufend : Bool) (grund anzeige : Option KalenderTag) (faellig : KalenderTag) : Ausgang :=
  if !fortlaufend then .nichtGeregelt
  else match beide300a grund anzeige with
    | none => .ausgeschlossen
    | some t =>
      notwendigeBedingung (if t < faellig.val.toTag then .ja else if faellig.val.toTag < t then .nein else .offen)

/-- Worauf sich § 300a Abs 2 Satz 4 bezieht (Wortlautfrage). -/
inductive Lesart300a where
  /-- Auf jede Zahlung auf Grund eines vertraglichen Pfandrechts (Wortlaut des Satzes). -/
  | alle
  /-- Nur auf die fortlaufenden Bezüge des Satzes 3 (Stellung im Absatz). -/
  | nurBezuege
  deriving DecidableEq, Repr

/-- Liegt die Voraussetzung des § 300a Abs 2 Satz 4 am Stichtag vor? Verwertungsanspruch und Anzeige (Tage) müssen beide an oder vor dem Tag liegen. -/
def verwertbar300a (verwertung anzeige : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  match beide300a verwertung anzeige with
  | some t => if t ≤ tag.val.toTag then .ja else .nein
  | none => .nein

/-- **§ 300a Abs 2 Satz 4 (eine Lesart):** Darf der Drittschuldner am Stichtag auf Grund des vertraglichen Pfandrechts an dessen Gläubiger zahlen? ‚erst … sobald‘: ohne Verwertungsanspruch und Anzeige `ausgeschlossen`, mit beidem ‚nicht geregelt‘. Nach `Lesart300a.nurBezuege` gilt das nur für fortlaufende Bezüge.
    * @key p300a/abs2/satz4 -/
def zahlungNach300a (l : Lesart300a) (fortlaufend : Bool) (verwertung anzeige : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match l with
  | .nurBezuege => if fortlaufend then notwendigeBedingung (verwertbar300a verwertung anzeige tag) else .nichtGeregelt
  | .alle => notwendigeBedingung (verwertbar300a verwertung anzeige tag)

/-- **§ 300a Abs 2 Satz 4 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p300a/abs2/satz4 -/
def zahlung300a (fortlaufend : Bool) (verwertung anzeige : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  beide5b (zahlungNach300a .alle fortlaufend verwertung anzeige tag) (zahlungNach300a .nurBezuege fortlaufend verwertung anzeige tag)

/-- **§ 300a Abs 2 Satz 5:** Hat der Drittschuldner am Stichtag den am Fälligkeitstag fälligen Bezug beim Exekutionsgericht zu hinterlegen? ‚Davor‘ (Voraussetzung des Satzes 4 fehlt, `verwertbar300a`), auf Verlangen eines Gläubigers (Tatsache) und für einen vom vertraglichen Pfandrecht erfassten Bezug (`bezugErfasst300a` nicht `ausgeschlossen`; nur fortlaufende Bezüge): `besteht`; sonst ‚nicht geregelt‘, ist die Erfassung offen, `offen`.
    * @key p300a/abs2/satz5 -/
def hinterlegung300a (verlangt fortlaufend : Bool) (grund verwertung anzeige : Option KalenderTag) (faellig tag : KalenderTag) : Ausgang :=
  if !(verlangt && fortlaufend) then .nichtGeregelt
  else
    let e : Wertung := match bezugErfasst300a true grund anzeige faellig with
      | .ausgeschlossen => .nein
      | .offen => .offen
      | _ => .ja
    folgeWenn (Wertung.und e (Wertung.nicht (verwertbar300a verwertung anzeige tag)))

/-- **§ 300a Abs 3:** Ab wann gilt das gerichtliche Pfandrecht für Abs 1 bis 2 als begründet? Ist es nach § 291c Abs 2 erloschen und wieder aufgelebt (Tatsachen), ist das Erlöschen ‚unbeachtlich‘: es zählt der Tag der ursprünglichen Begründung. Ist es erloschen und nicht wieder aufgelebt, gibt es kein Pfandrecht (`none`); sonst der ursprüngliche Tag.
    * @key p300a/abs3 -/
def begruendung300a (urspruenglich : KalenderTag) (erloschen wiederaufgelebt : Bool) : Option KalenderTag :=
  if erloschen && !wiederaufgelebt then none else some urspruenglich

/-! ## Auftrag zur Drittschuldnererklärung (§ 301 Abs 1, 2 und 5) -/

/-- Wer den Auftrag erteilt, wenn ein Verwalter bestellt ist, die Forderung aber nicht von ihm ermittelt wurde (§ 301 Abs 1 Satz 1 gegen Abs 5, Wortlautfrage). -/
inductive Lesart301 where
  /-- Abs 1 geht vor: Das Gericht erteilt den Auftrag, weil die Zustellung nach § 294 Abs 2 nicht dem Verwalter obliegt; Abs 5 erfasst nur die vom Verwalter ermittelten Forderungen. -/
  | abs1
  /-- Abs 5 geht vor: Ist ein Verwalter bestellt, obliegt ihm der Auftrag für jede Forderung; das Gericht erteilt ihn nicht. -/
  | abs5
  deriving DecidableEq, Repr

/-- **§ 301 Abs 1 Satz 1 mit § 294 Abs 2 Satz 1 (eine Lesart):** Hat das Gericht dem Drittschuldner mit dem Zahlungsverbot die Erklärung aufzutragen? ‚Sofern‘ der Gläubiger nichts anderes beantragt und die Zustellung nicht dem Verwalter obliegt (`Pfaendung294.verwalter294`: Verwalter bestellt und Forderung von ihm ermittelt): `besteht`; sonst ‚nicht geregelt‘ (Abs 5 regelt den Verwalter). Ist ein Verwalter bestellt, die Forderung aber nicht von ihm ermittelt: nach `Lesart301.abs1` das Gericht (`besteht`), nach `Lesart301.abs5` der Verwalter (‚nicht geregelt‘).
    * @key p301/abs1/satz1 -/
def auftragNach301 (l : Lesart301) (andersBeantragt verwalterBestellt ermittelt : Bool) : Ausgang :=
  if andersBeantragt then .nichtGeregelt
  else match Pfaendung294.verwalter294 verwalterBestellt (.mitteilung ermittelt) with
    | .besteht => .nichtGeregelt
    | _ => if verwalterBestellt && l == .abs5 then .nichtGeregelt else .besteht

/-- **§ 301 Abs 1 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p301/abs1/satz1 -/
def auftrag301 (andersBeantragt verwalterBestellt ermittelt : Bool) : Ausgang :=
  beide5b (auftragNach301 .abs1 andersBeantragt verwalterBestellt ermittelt)
    (auftragNach301 .abs5 andersBeantragt verwalterBestellt ermittelt)

/-- **§ 301 Abs 1 Satz 1 (Frist):** ‚binnen vier Wochen‘ ab der Zustellung des Auftrags; der Zustelltag zählt nicht (§ 125 ZPO), Ende am gleichnamigen Wochentag. Der Drittschuldner ist nicht Partei, aber vom Gericht beauftragt; weil die Einordnung streitig sein kann: materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Das rechnerische Ende ist das der Wochenfrist nach `ZPO.Fristberechnung125.wochenfristEnde` (`erklaerungsfrist301_woche`).
    * @key p301/abs1/satz1 -/
def erklaerungsfristEnde301 (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .materiell k zustellung 28

/-- **§ 301 Abs 1 Satz 1 (rechtzeitig):** Ist die am Abgabetag abgegebene Erklärung rechtzeitig? Nach dem Ende `erklaerungsfristEnde301` (im offenen Rahmen `offen`); eine Abgabe vor der Zustellung ist unmöglich (`none`).
    * @key p301/abs1/satz1 -/
def erklaerungRechtzeitig301 (k : Fristkalender) (zustellung abgabe : KalenderTag) : Option Wertung :=
  if abgabe.val.toTag < zustellung.val.toTag then none
  else some ((erklaerungsfristEnde301 k zustellung).rechtzeitig abgabe.val.toTag)

/-- Die Punkte, über die sich der Drittschuldner zu erklären hat (§ 301 Abs 1 Z 1 bis 6). -/
inductive Punkt301 where
  /-- Z 1: Anerkennung und Zahlungsbereitschaft. -/
  | z1
  /-- Z 2: Gegenleistungen. -/
  | z2
  /-- Z 3: Ansprüche anderer Personen, insbesondere nach § 300a. -/
  | z3
  /-- Z 4: Pfandrechte anderer Gläubiger, auch nach Einstellung nach § 291c Abs 2. -/
  | z4
  /-- Z 5: die vom Verpflichteten bekannt gegebenen Unterhaltspflichten. -/
  | z5
  /-- Z 6: Anregung der Berechnung des unpfändbaren Freibetrags durch den Verwalter. -/
  | z6
  deriving DecidableEq, Repr

/-- **§ 301 Abs 1 Z 1 bis 6:** Gehört der Punkt zur Erklärung? Z 1 bis 5 immer (`besteht`); Z 6 nur, wenn ein Verwalter bestellt oder zu bestellen ist (Tatsache), sonst ‚nicht geregelt‘.
    * @key p301/abs1/z1
    * @key p301/abs1/z2
    * @key p301/abs1/z3
    * @key p301/abs1/z4
    * @key p301/abs1/z5
    * @key p301/abs1/z6 -/
def inhalt301 (verwalter : Bool) : Punkt301 → Ausgang
  | .z6 => if verwalter then .besteht else .nichtGeregelt
  | _ => .besteht

/-- **§ 301 Abs 1 Z 6 mit § 289 Abs 2:** `inhalt301`, wobei ein Verwalter ‚zu bestellen‘ ist, wenn ihn `Forderungen289.bestellung289` verlangt; ein Antrag auf nichts: `none`.
    * @key p301/abs1/z6 -/
def inhaltNach289_301 (a : Antrag289) (bestellt : Bool) (p : Punkt301) : Option Ausgang :=
  (bestellung289 a).map fun v => inhalt301 (bestellt || v == .besteht) p

/-- An wen der Drittschuldner seine Erklärung übersendet (§ 301 Abs 2). -/
inductive Empfaenger301 where
  /-- Die Erklärung an das Exekutionsgericht. -/
  | gericht
  /-- Eine Abschrift an den Verwalter oder den betreibenden Gläubiger. -/
  | abschrift (e : Einzieher303)
  deriving DecidableEq, Repr

/-- **§ 301 Abs 2:** Hat der Drittschuldner dem Empfänger zu übersenden? Dem Gericht immer; die Abschrift dem Verwalter, wenn einer bestellt ist (sonst kann sie an ihn nicht gehen, `ausgeschlossen`), sonst dem betreibenden Gläubiger (ist ein Verwalter bestellt, ‚nicht geregelt‘).
    * @key p301/abs2 -/
def uebersendung301 (verwalterBestellt : Bool) : Empfaenger301 → Ausgang
  | .gericht => .besteht
  | .abschrift .verwalter => if verwalterBestellt then .besteht else .ausgeschlossen
  | .abschrift .glaeubiger => if verwalterBestellt then .nichtGeregelt else .besteht

/-- Wer nach § 301 Abs 5 gefragt ist. -/
inductive Frage301 where
  /-- Obliegt dem Verwalter der Auftrag (statt dem Gericht)? -/
  | zustaendig
  /-- Muss der Verwalter den Auftrag erteilen? -/
  | pflicht
  deriving DecidableEq, Repr

/-- **§ 301 Abs 5 (eine Lesart):** Ist ein Verwalter bestellt (Tatsache), ‚obliegt‘ ihm der Auftrag (`zustaendig`: `besteht`); ‚er kann aber davon absehen‘: eine unbedingte Pflicht gibt es nicht (`pflicht`: `ausgeschlossen`). Ohne Verwalter ‚nicht geregelt‘. Für eine nicht von ihm ermittelte Forderung (Tatsache) obliegt ihm der Auftrag nur nach `Lesart301.abs5`; nach `Lesart301.abs1` erteilt ihn das Gericht (beide Fragen ‚nicht geregelt‘).
    * @key p301/abs5 -/
def verwalterNach301 (l : Lesart301) (bestellt ermittelt : Bool) : Frage301 → Ausgang
  | .zustaendig => if bestellt && (ermittelt || l == .abs5) then .besteht else .nichtGeregelt
  | .pflicht => if bestellt && (ermittelt || l == .abs5) then .ausgeschlossen else .nichtGeregelt

/-- **§ 301 Abs 5 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p301/abs5 -/
def verwalter301 (bestellt ermittelt : Bool) (f : Frage301) : Ausgang :=
  beide5b (verwalterNach301 .abs1 bestellt ermittelt f) (verwalterNach301 .abs5 bestellt ermittelt f)

/-! ## Folgen einer Pflichtverletzung (§ 301 Abs 3 und 4) -/

/-- Wie die abgegebene Erklärung (bzw. Verständigung nach Abs 4) ausgefallen ist. Ob die Pflicht überhaupt nicht erfüllt ist, folgt aus Abgabetag und Fristende (`nichtErfuellt301`). -/
inductive Erfuellung301 where
  /-- Unrichtig. -/
  | unrichtig
  /-- Unvollständig. -/
  | unvollstaendig
  /-- Richtig und vollständig. -/
  | richtig
  deriving DecidableEq, Repr

/-- Ob eine verspätet abgegebene Erklärung (Verständigung) die Pflicht ‚nicht‘ bzw. ‚überhaupt nicht‘ erfüllt (§ 301 Abs 3 Satz 1 und 3, Wortlautfrage). -/
inductive Verspaetung301 where
  /-- Die Frist gehört zur Pflicht: wer erst nach dem Fristende abgibt, hat sie nicht erfüllt. -/
  | nichtErfuellt
  /-- Eine nachgeholte Abgabe erfüllt die Pflicht; dann zählt nur ihr Inhalt. -/
  | nachInhalt
  deriving DecidableEq, Repr

/-- **§ 301 Abs 3 Satz 1 und 3 (nicht erfüllt, eine Lesart):** Ist die Pflicht am Stichtag (Tag der Beurteilung) nicht erfüllt? Nach dem Fristende (Eingabe, etwa `erklaerungsfristEnde301` oder `verstaendigungsfristEnde301`): ohne Abgabe bis zum Stichtag nach dem Ende `ja`, bis zum Ende `nein` (die Frist läuft noch), im offenen Rahmen `offen`; mit Abgabe bis zum Stichtag nach `Verspaetung301.nachInhalt` `nein`, nach `Verspaetung301.nichtErfuellt` `ja`, wenn die Abgabe nach dem Ende liegt (im Rahmen `offen`). Eine Abgabe nach dem Stichtag zählt am Stichtag nicht. -/
def nichtErfuelltNach301 (v : Verspaetung301) (ende : Ende) (abgabe : Option KalenderTag) (stichtag : KalenderTag) : Wertung :=
  let laeuft := ende.rechtzeitig stichtag.val.toTag
  match abgabe with
  | some d =>
    if stichtag.val.toTag < d.val.toTag then Wertung.nicht laeuft
    else match v with
      | .nachInhalt => .nein
      | .nichtErfuellt => Wertung.nicht (ende.rechtzeitig d.val.toTag)
  | none => Wertung.nicht laeuft

/-- **§ 301 Abs 3 Satz 1 und 3 (nicht erfüllt, beide Lesarten):** gleich, dann diese Wertung; sonst `offen`. -/
def nichtErfuellt301 (ende : Ende) (abgabe : Option KalenderTag) (stichtag : KalenderTag) : Wertung :=
  let a := nichtErfuelltNach301 .nichtErfuellt ende abgabe stichtag
  let b := nichtErfuelltNach301 .nachInhalt ende abgabe stichtag
  if a = b then a else .offen

/-- **§ 301 Abs 3 Satz 1 und 3 (Verstoß, gegeben ob nicht erfüllt):** Nicht erfüllt (Wertung, aus `nichtErfuellt301`): wenn schuldhaft (Wertung); erfüllt, aber unrichtig oder unvollständig: wenn vorsätzlich oder grob fahrlässig (Wertung); richtig: `nein`. Ist offen, ob erfüllt, und geben beide Zweige dasselbe, dieses; sonst `offen`.
    * @key p301/abs3/satz1
    * @key p301/abs3/satz3 -/
def verstoss301 (nicht : Wertung) (e : Erfuellung301) (schuldhaft vorsatzOderGrob : Wertung) : Wertung :=
  let a := schuldhaft
  let b := match e with
    | .unrichtig => vorsatzOderGrob
    | .unvollstaendig => vorsatzOderGrob
    | .richtig => .nein
  match nicht with
  | .ja => a
  | .nein => b
  | .offen => if a = b then a else .offen

/-- Die Lage der Drittschuldnererklärung nach § 301 Abs 1 (Tatsachen und Wertungen). -/
structure Erklaerung301 where
  /-- Tag der Zustellung des Auftrags. -/
  zustellung : KalenderTag
  /-- Tag der Abgabe der Erklärung; keine Abgabe: `none`. -/
  abgabe : Option KalenderTag
  /-- Wie die abgegebene Erklärung ausgefallen ist (ohne Abgabe ohne Bedeutung). -/
  inhalt : Erfuellung301
  /-- Verschulden an der Nichterfüllung (Wertung). -/
  schuldhaft : Wertung
  /-- Vorsatz oder grobe Fahrlässigkeit bei unrichtiger oder unvollständiger Erklärung (Wertung). -/
  vorsatzOderGrob : Wertung
  deriving DecidableEq, Repr

/-- **§ 301 Abs 1 Satz 1 mit Abs 3 Satz 1 und 3 (Verstoß am Stichtag):** Liegt am Stichtag ein Verstoß vor? Nicht erfüllt nach der Erklärungsfrist (`nichtErfuellt301` mit `erklaerungsfristEnde301`; ein freier Tag am Ende wirkt über den offenen Rahmen), dann `verstoss301`. Eine Abgabe oder ein Stichtag vor der Zustellung des Auftrags ist unmöglich: `none`.
    * @key p301/abs1/satz1
    * @key p301/abs3/satz1
    * @key p301/abs3/satz3 -/
def verstossAm301 (k : Fristkalender) (x : Erklaerung301) (stichtag : KalenderTag) : Option Wertung :=
  if stichtag.val.toTag < x.zustellung.val.toTag then none
  else match x.abgabe with
    | some d => if d.val.toTag < x.zustellung.val.toTag then none
      else some (verstoss301 (nichtErfuellt301 (erklaerungsfristEnde301 k x.zustellung) x.abgabe stichtag) x.inhalt
        x.schuldhaft x.vorsatzOderGrob)
    | none => some (verstoss301 (nichtErfuellt301 (erklaerungsfristEnde301 k x.zustellung) none stichtag) x.inhalt
        x.schuldhaft x.vorsatzOderGrob)

/-- **§ 301 Abs 3 Satz 1 und 2:** Sind dem Drittschuldner, der im Drittschuldnerprozess (§ 308) obsiegt (Tatsache), die gesamten Kosten des Verfahrens aufzuerlegen? Bei einem Verstoß am Stichtag (`verstossAm301`, mit der Erklärungsfrist), wenn der Gläubiger nicht mehr eingeklagt hat, als ihm nach der Erklärungslage zustand (eingeklagter Betrag höchstens der gerechtfertigte, Cent; nach OLG Wien RW0000472 eine geschätzte Bemessungsgrundlage), oder wenn sinngemäß die Voraussetzungen und das Ermessen des § 43 Abs 2 ZPO vorliegen (Wertung): `besteht`. Ein Drittschuldner, der nicht obsiegt, trägt die Kosten nach § 41 ZPO; das regelt Abs 3 nicht. `none` wie `verstossAm301`.
    * @key p301/abs3/satz1
    * @key p301/abs3/satz2 -/
def kosten301 (k : Fristkalender) (x : Erklaerung301) (stichtag : KalenderTag) (obsiegt : Bool) (klagebetrag gerechtfertigt : Nat)
    (abs2 : Wertung) : Option Ausgang :=
  (verstossAm301 k x stichtag).map fun verstoss =>
    if !obsiegt then .nichtGeregelt
    else folgeWenn (Wertung.und verstoss (Wertung.oder (Wertung.ofBool (decide (klagebetrag ≤ gerechtfertigt))) abs2))

/-- **§ 301 Abs 3 Satz 3:** Haftet der Drittschuldner dem betreibenden Gläubiger für den Schaden? Bei einem Verstoß am Stichtag (`verstossAm301`, mit der Erklärungsfrist) für den Schaden, der ‚dadurch‘ entsteht (Wertung): `besteht`; sonst ‚nicht geregelt‘. `none` wie `verstossAm301`.
    * @key p301/abs3/satz3 -/
def haftung301 (k : Fristkalender) (x : Erklaerung301) (stichtag : KalenderTag) (dadurch : Wertung) : Option Ausgang :=
  (verstossAm301 k x stichtag).map fun verstoss => folgeWenn (Wertung.und verstoss dadurch)

/-- **§ 301 Abs 3 Satz 4:** Sind dem Drittschuldner die Folgen bei Zustellung des Auftrags bekanntzugeben? Wenn ihm der Auftrag zugestellt wird (Tatsache): `besteht`; sonst ‚nicht geregelt‘.
    * @key p301/abs3/satz4 -/
def bekanntgabe301 (auftragZugestellt : Bool) : Ausgang :=
  if auftragZugestellt then .besteht else .nichtGeregelt

/-- **§ 301 Abs 4 Satz 1:** Hat der Drittschuldner den betreibenden Gläubiger von der Beendigung des Rechtsverhältnisses zu verständigen? Bei einer gepfändeten wiederkehrenden Forderung, wenn die Beendigung ‚nach wie vor‘ besteht (Tatsachen): `besteht`; sonst ‚nicht geregelt‘.
    * @key p301/abs4 -/
def verstaendigung301 (wiederkehrend nachWieVor : Bool) : Ausgang :=
  if wiederkehrend && nachWieVor then .besteht else .nichtGeregelt

/-- Der letzte Tag des Monats, der dem Monat des Tages folgt (Tagesnummer). -/
def folgemonatsende301 (d : KalenderTag) : Nat :=
  let m := Datum.plusMonate ⟨d.val.jahr, d.val.monat, 1⟩ 1
  Datum.toTag ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- **§ 301 Abs 4 Satz 1 (Frist):** ‚innerhalb einer Woche nach Ende des Monats, der dem Monat folgt, in dem das Rechtsverhältnis beendet wurde‘: sieben Tage nach dem letzten Tag des Folgemonats (`folgemonatsende301`). Pflicht eines Dritten gegenüber dem Gläubiger: materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p301/abs4 -/
def verstaendigungsfristEnde301 (k : Fristkalender) (beendigung : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k (folgemonatsende301 beendigung + 7)

/-- **§ 301 Abs 4 Satz 2:** Wie viel (Cent) des Schadens ersetzt der Drittschuldner höchstens, der die Verständigung nach Abs 4 versäumt hat? Höchstens 1 000 Euro je Bezugsende und nie mehr als der Schaden.
    * @key p301/abs4 -/
def hoechstbetrag301 (schaden : Nat) : Nat :=
  min schaden 100000

/-- Die Lage der Verständigung nach § 301 Abs 4 (Tatsachen und Wertungen). -/
structure Verstaendigung301 where
  /-- Ob eine wiederkehrende Forderung gepfändet wurde. -/
  wiederkehrend : Bool
  /-- Ob die Beendigung des Rechtsverhältnisses nach wie vor besteht. -/
  nachWieVor : Bool
  /-- Tag der Beendigung. -/
  beendigung : KalenderTag
  /-- Tag der Verständigung; keine: `none`. -/
  verstaendigt : Option KalenderTag
  /-- Wie die Verständigung ausgefallen ist (ohne Verständigung ohne Bedeutung). -/
  inhalt : Erfuellung301
  /-- Verschulden an der Nichterfüllung (Wertung). -/
  schuldhaft : Wertung
  /-- Vorsatz oder grobe Fahrlässigkeit bei unrichtiger oder unvollständiger Verständigung (Wertung). -/
  vorsatzOderGrob : Wertung
  deriving DecidableEq, Repr

/-- **§ 301 Abs 4 mit Abs 3 Satz 3:** Haftet der Drittschuldner dem betreibenden Gläubiger für den Betrag (Cent) des Schadens, der ‚dadurch‘ (Wertung) entsteht, dass er die Verständigung nach Abs 4 nicht oder fehlerhaft erfüllt? Ohne Pflicht nach `verstaendigung301` ‚nicht geregelt‘. Sonst ‚Abs. 3 ist anzuwenden‘: Verstoß am Stichtag nach der Verständigungsfrist (`nichtErfuellt301` mit `verstaendigungsfristEnde301`, dann `verstoss301`); ein Betrag über `hoechstbetrag301` des Schadens ist `ausgeschlossen` (‚beschränkt‘), bis dahin haftet er bei Verstoß und Ursache (`besteht`, sonst ‚nicht geregelt‘, offen bleibt `offen`). Eine Verständigung oder ein Stichtag vor der Beendigung ist unmöglich: `none`.
    * @key p301/abs4 -/
def haftungAbs4_301 (k : Fristkalender) (v : Verstaendigung301) (stichtag : KalenderTag) (dadurch : Wertung)
    (schaden betrag : Nat) : Option Ausgang :=
  let vor := fun (d : KalenderTag) => d.val.toTag < v.beendigung.val.toTag
  if vor stichtag || (match v.verstaendigt with | some d => vor d | none => false) then none
  else match verstaendigung301 v.wiederkehrend v.nachWieVor with
    | .besteht =>
      let n := nichtErfuellt301 (verstaendigungsfristEnde301 k v.beendigung) v.verstaendigt stichtag
      if hoechstbetrag301 schaden < betrag then some .ausgeschlossen
      else some (folgeWenn (Wertung.und (verstoss301 n v.inhalt v.schuldhaft v.vorsatzOderGrob) dadurch))
    | x => some x

/-! ## Kosten der Erklärung (§ 302) -/

/-- **§ 302 Abs 1:** Der Ersatz (Cent): 35 Euro, wenn eine wiederkehrende Forderung gepfändet wurde und diese besteht (Tatsachen); 25 Euro in den sonstigen Fällen.
    * @key p302/abs1/satz1
    * @key p302/abs1/z1
    * @key p302/abs1/z2 -/
def ersatzbetrag302 (wiederkehrend besteht : Bool) : Nat :=
  if wiederkehrend && besteht then 3500 else 2500

/-- **§ 302 Abs 1 Satz 1 (je Sicht):** Steht dem Drittschuldner der Ersatz zu? Für die mit der Abgabe der Erklärung verbundenen Kosten: wenn er sie abgegeben hat (Tatsache), nach dem Wortlaut `besteht`. Ist sie inhaltsleer geblieben (Tatsache), nach LG Klagenfurt RKL0000031 (Gericht zweiter Instanz) keine Kosten (`ausgeschlossen`). Ohne Abgabe ‚nicht geregelt‘.
    * @key p302/abs1/satz1 -/
def anspruchNach302 (s : Sicht5b) (abgegeben inhaltsleer : Bool) : Ausgang :=
  if !abgegeben then .nichtGeregelt
  else match s with
    | .wortlaut => .besteht
    | .rechtsprechung => if inhaltsleer then .ausgeschlossen else .besteht

/-- **§ 302 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p302/abs1/satz1 -/
def anspruch302 (abgegeben inhaltsleer : Bool) : Ausgang :=
  beide5b (anspruchNach302 .wortlaut abgegeben inhaltsleer) (anspruchNach302 .rechtsprechung abgegeben inhaltsleer)

/-- **§ 302 Abs 2 Satz 1 (je Sicht):** Ist dem betreibenden Gläubiger der Ersatz an den Drittschuldner aufzuerlegen (der Gläubiger trägt die Kosten vorläufig)? Wenn der Anspruch besteht (`anspruch302`; offen bleibt offen). Hat der Gläubiger Verfahrenshilfe nach § 64 Abs 1 Z 1 ZPO (Tatsache): nach dem Wortlaut ohne Unterschied; in der Rechtsprechung der Gerichte zweiter Instanz uneinheitlich (`offen`).
    * @key p302/abs2/satz1 -/
def auferlegungNach302 (s : Sicht5b) (anspruch : Ausgang) (verfahrenshilfe : Bool) : Ausgang :=
  match anspruch with
  | .besteht =>
    match s with
    | .wortlaut => .besteht
    | .rechtsprechung => if verfahrenshilfe then .offen else .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 302 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p302/abs2/satz1 -/
def auferlegung302 (anspruch : Ausgang) (verfahrenshilfe : Bool) : Ausgang :=
  beide5b (auferlegungNach302 .wortlaut anspruch verfahrenshilfe) (auferlegungNach302 .rechtsprechung anspruch verfahrenshilfe)

/-- **§ 302 Abs 2 Satz 2:** Sind die Beträge von Amts wegen als Kosten des Exekutionsverfahrens zu bestimmen? Die ‚zuerkannten‘: wenn der Ersatz dem Gläubiger auferlegt ist (`auferlegung302`), dasselbe; sonst ‚nicht geregelt‘.
    * @key p302/abs2/satz2 -/
def bestimmung302 (auferlegt : Ausgang) : Ausgang :=
  match auferlegt with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 302 Abs 2 Satz 3 (je Rundung):** Die Teile (Cent) mehrerer betreibender Gläubiger: ‚zu gleichen Teilen‘, abgerundet; nach `Rundung125.restAnErsten` geht der Rundungsrest je ein Cent an die ersten. Ohne Gläubiger unmöglich (`none`).
    * @key p302/abs2/satz3 -/
def anteile302 (r : Verteilung122.Rundung125) (betrag n : Nat) : Option (List Nat) :=
  if n = 0 then none
  else
    let q := betrag / n
    match r with
    | .abwaerts => some (List.replicate n q)
    | .restAnErsten => some ((List.range n).map fun i => if i < betrag % n then q + 1 else q)

/-- **§ 302 Abs 3 Satz 1:** Darf der Drittschuldner den Ersatz einbehalten? ‚im Fall des Abs. 1‘ (Anspruch nach `anspruch302`) und von der überwiesenen Forderung (Tatsache): `besteht`; sonst ‚nicht geregelt‘, ist der Anspruch offen, `offen`.
    * @key p302/abs3/satz1 -/
def befugnis302 (anspruch : Ausgang) (ueberwiesen : Bool) : Ausgang :=
  if !ueberwiesen then .nichtGeregelt
  else match anspruch with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 302 Abs 3 Satz 1 (Aufteilung, je Lesart):** Wie viel (Cent) wird vom Betrag des Verpflichteten und wie viel von dem des Gläubigers einbehalten? Vom Verpflichteten, ‚sofern dadurch der unpfändbare Betrag nicht geschmälert wird‘; sonst vom Gläubiger: gleich gebaut wie § 292h Abs 1 (`Drittschuldner292f.einbehalt292h`).
    * @key p302/abs3/satz1 -/
def einbehalt302 (l : Drittschuldner292f.Lesart292h) (anVerpflichteten unpfaendbar betrag : Nat) : Nat × Nat :=
  Drittschuldner292f.einbehalt292h l anVerpflichteten unpfaendbar betrag

/-- **§ 302 Abs 3 Satz 2 mit § 292h Abs 3:** Hat der Gläubiger dem Verpflichteten den einbehaltenen Betrag zu ersetzen? Hat der Drittschuldner vom Betrag des Verpflichteten einbehalten (Tatsache): wie `Drittschuldner292f.ersatz292h`; sonst ‚nicht geregelt‘.
    * @key p302/abs3/satz2 -/
def ersatz302 (einbehalten : Bool) (einstellung : Ausgang) (g : Kosten74.Grund75) (bekannt vorTatsache trotzKenntnis : Wertung)
    (verlangt : Bool) : Ausgang :=
  if einbehalten then Drittschuldner292f.ersatz292h einstellung g bekannt vorTatsache trotzKenntnis verlangt
  else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 300a Abs 1 und Abs 2 Satz 1 (Beispiele):** Vorher abgetreten: steht entgegen; vorher verpfändet: steht nicht entgegen; Anweisung: nicht geregelt; Sicherungsabtretung ohne Publizität: Wortlaut und Rechtsprechung weichen ab (`offen`), mit Publizität `besteht`; am selben Tag `offen`, danach ‚nicht geregelt‘. -/
theorem entgegen300a_beispiele :
    entgegen300a .abtretung .ja = .besteht ∧ entgegen300a .verpfaendung .ja = .ausgeschlossen ∧
    entgegen300a .anweisung .ja = .nichtGeregelt ∧ entgegen300a (.sicherungsabtretung .nein) .ja = .offen ∧
    entgegen300a (.sicherungsabtretung .ja) .ja = .besteht ∧ entgegen300a .abtretung .offen = .offen ∧
    entgegen300a .abtretung .nein = .nichtGeregelt ∧ entgegen300a .verpfaendung .nein = .nichtGeregelt := by decide

/-- **Reihenfolge (Beispiele):** Abtretung am 1. Oktober, Pfandrecht am 2. Oktober 2026: vorher; am selben Tag `offen`; am 3. Oktober nicht vorher. -/
theorem vorher300a_beispiele :
    vorher300a (kt 2026 10 1) (kt 2026 10 2) = .ja ∧ vorher300a (kt 2026 10 2) (kt 2026 10 2) = .offen ∧
    vorher300a (kt 2026 10 3) (kt 2026 10 2) = .nein := by decide +kernel

/-- **§ 300a Abs 1 (Umfang, für alle Beträge):** Erfasster Rest und übertragener Teil ergeben die Forderung; mehr übertragen als vorhanden ist unmöglich. -/
theorem rest300a_summe (f u r : Nat) (h : rest300a f u = some r) : r + u = f := by
  unfold rest300a at h
  by_cases hf : f < u
  · simp [hf] at h
  · simp [hf] at h; omega

/-- **§ 300a Abs 2 Satz 2 (Beispiele):** Ein früheres vertragliches Pfandrecht (500 Euro) geht dem späteren gerichtlichen (800 Euro) bei 1 000 Euro vor; gleicher Zeitpunkt heißt gleicher Rang (je zur Hälfte). -/
theorem rang300a_beispiele :
    rang300a .abwaerts 100000 [(1, 50000)] [(2, 80000)] = [[50000], [50000]] ∧
    rang300a .abwaerts 60000 [(1, 60000)] [(1, 60000)] = [[30000, 30000]] := by decide

/-- **§ 300a Abs 2 Satz 3 (Grenzen):** Geltendmachung am 1. Oktober, Anzeige am 5. Oktober 2026: ein am 6. Oktober fälliger Bezug ist nicht ausgeschlossen, einer vom 5. Oktober `offen`, einer vom 4. Oktober ausgeschlossen; ohne Anzeige ausgeschlossen; keine fortlaufenden Bezüge: ‚nicht geregelt‘. -/
theorem bezugErfasst300a_grenzen :
    bezugErfasst300a true (some (kt 2026 10 1)) (some (kt 2026 10 5)) (kt 2026 10 6) = .nichtGeregelt ∧
    bezugErfasst300a true (some (kt 2026 10 1)) (some (kt 2026 10 5)) (kt 2026 10 5) = .offen ∧
    bezugErfasst300a true (some (kt 2026 10 1)) (some (kt 2026 10 5)) (kt 2026 10 4) = .ausgeschlossen ∧
    bezugErfasst300a true (some (kt 2026 10 1)) none (kt 2026 10 6) = .ausgeschlossen ∧
    bezugErfasst300a false (some (kt 2026 10 1)) none (kt 2026 10 6) = .nichtGeregelt := by decide +kernel

/-- **§ 300a Abs 2 Satz 4 und 5 (Beispiele):** Ohne Verwertungsanspruch und Anzeige ist die Zahlung ausgeschlossen. Ein vor der Anzeige fälliger Bezug ist nicht zu hinterlegen, einer am Tag der Anzeige fälliger `offen`. Verwertungsanspruch am 1., Anzeige am 5. Oktober 2026: bei fortlaufenden Bezügen ist die Zahlung am 4. Oktober ausgeschlossen, am 5. nicht; bei einer anderen Forderung hängt es an der Lesart (`offen`). Am 4. Oktober ist auf Verlangen der am 2. Oktober fällige Bezug zu hinterlegen, wenn die gerichtliche Geltendmachung am 1. Oktober angezeigt wurde; am 5. Oktober nicht mehr (‚davor‘). -/
theorem zahlung300a_beispiele :
    zahlung300a true (some (kt 2026 10 1)) (some (kt 2026 10 5)) (kt 2026 10 4) = .ausgeschlossen ∧
    zahlung300a true (some (kt 2026 10 1)) (some (kt 2026 10 5)) (kt 2026 10 5) = .nichtGeregelt ∧
    zahlung300a false (some (kt 2026 10 1)) (some (kt 2026 10 5)) (kt 2026 10 4) = .offen ∧
    hinterlegung300a true true (some (kt 2026 9 30)) (some (kt 2026 10 1)) (some (kt 2026 10 1)) (kt 2026 10 2) (kt 2026 10 4)
      = .nichtGeregelt ∧
    hinterlegung300a true true (some (kt 2026 9 30)) (some (kt 2026 10 5)) (some (kt 2026 10 1)) (kt 2026 10 2) (kt 2026 10 4)
      = .besteht ∧
    hinterlegung300a true true (some (kt 2026 9 30)) (some (kt 2026 10 5)) (some (kt 2026 10 1)) (kt 2026 10 2) (kt 2026 10 5)
      = .nichtGeregelt ∧
    hinterlegung300a false true (some (kt 2026 9 30)) (some (kt 2026 10 5)) (some (kt 2026 10 1)) (kt 2026 10 2) (kt 2026 10 4)
      = .nichtGeregelt ∧
    hinterlegung300a true true (some (kt 2026 9 30)) (some (kt 2026 10 6)) (some (kt 2026 10 5)) (kt 2026 10 2) (kt 2026 10 4)
      = .nichtGeregelt ∧
    hinterlegung300a true true (some (kt 2026 9 30)) (some (kt 2026 10 6)) (some (kt 2026 10 1)) (kt 2026 10 1) (kt 2026 10 4)
      = .offen ∧
    zahlung300a true none none (kt 2026 10 4) = .ausgeschlossen := by decide +kernel

/-- **§ 300a Abs 3 (Beispiele):** Erloschen und wieder aufgelebt: der ursprüngliche Tag; erloschen ohne Wiederaufleben: kein Pfandrecht. -/
theorem begruendung300a_beispiele :
    begruendung300a (kt 2026 3 2) true true = some (kt 2026 3 2) ∧ begruendung300a (kt 2026 3 2) true false = none ∧
    begruendung300a (kt 2026 3 2) false false = some (kt 2026 3 2) := by decide

/-- **§ 301 Abs 1 Satz 1 und Abs 5 (Beispiele):** Ohne Verwalter und ohne anderen Antrag hat das Gericht den Auftrag zu erteilen; obliegt die Zustellung dem Verwalter (bestellt, Forderung von ihm ermittelt) oder hat der Gläubiger anderes beantragt, ‚nicht geregelt‘. Verwalter bestellt, Forderung nicht von ihm ermittelt: nach `Lesart301.abs1` das Gericht, nach `Lesart301.abs5` der Verwalter; zusammen für Gericht und Verwalter `offen` (nicht mehr beide zuständig). -/
theorem auftrag301_beispiele :
    auftrag301 false false false = .besteht ∧ auftrag301 false true true = .nichtGeregelt ∧
    auftrag301 true false false = .nichtGeregelt ∧
    auftragNach301 .abs1 false true false = .besteht ∧ auftragNach301 .abs5 false true false = .nichtGeregelt ∧
    auftrag301 false true false = .offen ∧
    verwalterNach301 .abs1 true false .zustaendig = .nichtGeregelt ∧ verwalterNach301 .abs5 true false .zustaendig = .besteht ∧
    verwalterNach301 .abs1 true false .pflicht = .nichtGeregelt ∧ verwalterNach301 .abs5 true false .pflicht = .ausgeschlossen ∧
    verwalter301 true false .zustaendig = .offen ∧ verwalter301 true false .pflicht = .offen ∧
    verwalter301 true true .zustaendig = .besteht ∧ verwalter301 true true .pflicht = .ausgeschlossen ∧
    verwalter301 false false .zustaendig = .nichtGeregelt ∧ verwalter301 false true .pflicht = .nichtGeregelt := by decide

/-- **§ 301 Abs 1 und Abs 5 (für alle Eingaben und jede Lesart):** Nie sind Gericht und Verwalter zugleich für den Auftrag zuständig: gibt `auftragNach301` `besteht`, gibt `verwalterNach301` für die Zuständigkeit ‚nicht geregelt‘. -/
theorem auftrag301_verwalter301 (l : Lesart301) (b e : Bool) (h : auftragNach301 l false b e = .besteht) :
    verwalterNach301 l b e .zustaendig = .nichtGeregelt := by
  cases l <;> cases b <;> cases e <;> simp_all [auftragNach301, verwalterNach301, Pfaendung294.verwalter294]

/-- **§ 301 Abs 5 und § 294 Abs 2 Satz 2 (für alle Eingaben):** Darf der Verwalter nach § 294 auffordern, obliegt ihm auch der Auftrag nach § 301 Abs 5 (nach beiden Lesarten); eine unbedingte Pflicht hat er nie. -/
theorem verwalter301_aufforderung294 (b e : Bool) (h : Pfaendung294.aufforderung294 b e = .besteht) :
    verwalter301 b e .zustaendig = .besteht ∧ verwalter301 b e .pflicht = .ausgeschlossen := by
  cases b <;> cases e <;> simp_all [Pfaendung294.aufforderung294, verwalter301, verwalterNach301, beide5b]

/-- **Wochenfrist (für alle Kalender und Tage):** Das rechnerische Ende der Erklärungsfrist ist das Ende der Vierwochenfrist nach § 125 ZPO (`ZPO.Fristberechnung125.wochenfristEnde`); `Fristart78.ende78` rückt es an einem freien Tag. -/
theorem erklaerungsfrist301_woche (k : Fristkalender) (z : KalenderTag) :
    (ZPO.Fristberechnung125.wochenfristEnde z.val.toTag 4).map (Fristart78.ende78 .materiell k) = some (erklaerungsfristEnde301 k z) := by
  simp [ZPO.Fristberechnung125.wochenfristEnde, erklaerungsfristEnde301, Saeumnis55a.fristEnde56]

/-- **§ 301 Abs 1 Satz 1 (Frist mit Feiertag):** Zustellung am Dienstag, 10. November 2026: vier Wochen später ist der 8. Dezember (Feiertag), das Ende rückt auf den 9. Dezember. Abgabe am 8. und 9. Dezember rechtzeitig, am 10. verspätet; vor der Zustellung unmöglich. -/
theorem erklaerung301_feiertag :
    erklaerungsfristEnde301 argKalender (kt 2026 11 10) = .am (tagNr 2026 12 9) ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 11 10) (kt 2026 12 8) = some .ja ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 11 10) (kt 2026 12 9) = some .ja ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 11 10) (kt 2026 12 10) = some .nein ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 11 10) (kt 2026 11 9) = none ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 11 10) (kt 2026 11 10) = some .ja := by decide +kernel

/-- **§ 301 Abs 1 Satz 1 (Werktag und Karfreitag):** Zustellung am 17. 11. 2026: die vier Wochen enden am Dienstag, 15. 12. Zustellung am 6. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; ob es auf Dienstag, 7. 4. rückt, ist offen, eine Abgabe am 8. 4. ist verspätet. -/
theorem erklaerung301_werktag_karfreitag :
    erklaerungsfristEnde301 argKalender (kt 2026 11 17) = .am (tagNr 2026 12 15) ∧
    erklaerungsfristEnde301 argKalender (kt 2026 3 6) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 3 6) (kt 2026 4 7) = some .offen ∧
    erklaerungRechtzeitig301 argKalender (kt 2026 3 6) (kt 2026 4 8) = some .nein := by decide +kernel

/-- **§ 301 Abs 1 Z 6 und Abs 3 Satz 4 (Beispiele):** Z 6 nur mit Verwalter, Z 1 immer; nach § 289 Abs 2: ein Antrag auch auf sonstige Forderungen verlangt einen Verwalter (Z 6), einer nur auf einzelne nicht, außer einer ist schon bestellt; ein Antrag auf nichts ist unmöglich. Bekanntgabe der Folgen mit der Zustellung des Auftrags. -/
theorem inhalt301_beispiele :
    inhalt301 false .z6 = .nichtGeregelt ∧ inhalt301 true .z6 = .besteht ∧ inhalt301 false .z1 = .besteht ∧
    inhalt301 false .z5 = .besteht ∧
    inhaltNach289_301 ⟨false, false, true⟩ false .z6 = some .besteht ∧
    inhaltNach289_301 ⟨true, false, false⟩ false .z6 = some .nichtGeregelt ∧
    inhaltNach289_301 ⟨true, false, false⟩ true .z6 = some .besteht ∧
    inhaltNach289_301 ⟨false, false, false⟩ true .z6 = none ∧
    bekanntgabe301 true = .besteht ∧ bekanntgabe301 false = .nichtGeregelt := by decide

/-- **§ 301 Abs 2 und § 303 Abs 1 (für alle Eingaben):** Die Abschrift geht an den, der nach § 303 Abs 1 einzieht: `uebersendung301` gleicht `Ueberweisung303.berechtigt303`. -/
theorem uebersendung301_wie303 (b : Bool) (e : Einzieher303) :
    uebersendung301 b (.abschrift e) = berechtigt303 b e := by
  cases b <;> cases e <;> rfl

/-- **§ 301 Abs 3 (nicht erfüllt, Beispiele):** Zustellung des Auftrags am 10. November 2026, rechnerisches Ende 8. Dezember (Feiertag), verschoben auf den 9. Dezember. Ohne Abgabe: am 8. und 9. 12. läuft die Frist noch (`nein`), am 10. nicht erfüllt. Abgabe am 9. 12.: nach beiden Lesarten erfüllt. Abgabe am 10. 12.: die Lesarten weichen ab (`offen`). Abgabe am 8. 12.: erfüllt. Abgabe am 12. 12., beurteilt am 10.: am Stichtag noch nicht abgegeben, nicht erfüllt; eine Abgabe am Stichtag selbst zählt (nach `Verspaetung301.nachInhalt` erfüllt). -/
theorem nichtErfuellt301_beispiele :
    nichtErfuellt301 (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) none (kt 2026 12 8) = .nein ∧
    nichtErfuellt301 (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) none (kt 2026 12 9) = .nein ∧
    nichtErfuellt301 (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) none (kt 2026 12 10) = .ja ∧
    nichtErfuelltNach301 .nichtErfuellt (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 9)) (kt 2026 12 20) = .nein ∧
    nichtErfuelltNach301 .nachInhalt (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 9)) (kt 2026 12 20) = .nein ∧
    nichtErfuelltNach301 .nichtErfuellt (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 10)) (kt 2026 12 20) = .ja ∧
    nichtErfuellt301 (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 10)) (kt 2026 12 20) = .offen ∧
    nichtErfuellt301 (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 8)) (kt 2026 12 20) = .nein ∧
    nichtErfuellt301 (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 12)) (kt 2026 12 10) = .ja ∧
    nichtErfuelltNach301 .nachInhalt (erklaerungsfristEnde301 argKalender (kt 2026 11 10)) (some (kt 2026 12 10)) (kt 2026 12 10) = .nein := by
  decide +kernel

/-- **§ 301 Abs 3 Satz 1 bis 3 (Kosten und Haftung mit Frist, Beispiele):** Zustellung am 10. November 2026, keine Erklärung, schuldhaft; Drittschuldner obsiegt, Gläubiger nicht überklagt. Beurteilt am 10. 12.: Kosten aufzuerlegen, Haftung bei Ursache; am 8. und 9. 12. läuft die Frist noch: ‚nicht geregelt‘. Rechtzeitige richtige Erklärung am 8. 12.: ‚nicht geregelt‘; rechtzeitige grob fahrlässig unrichtige: Kosten. Überklagt ohne § 43 Abs 2: ‚nicht geregelt‘; mit offenem § 43 Abs 2: `offen`; Drittschuldner unterliegt: ‚nicht geregelt‘. Stichtag oder Abgabe vor der Zustellung: unmöglich; eine richtige Abgabe am Zustelltag: ‚nicht geregelt‘. -/
theorem kosten301_beispiele :
    kosten301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) true 100000 100000 .nein = some .besteht ∧
    haftung301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) .ja = some .besteht ∧
    kosten301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 9) true 100000 100000 .nein = some .nichtGeregelt ∧
    haftung301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 9) .ja = some .nichtGeregelt ∧
    kosten301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 8) true 100000 100000 .nein = some .nichtGeregelt ∧
    kosten301 argKalender ⟨kt 2026 11 10, some (kt 2026 12 8), .richtig, .ja, .ja⟩ (kt 2026 12 20) true 100000 100000 .ja =
      some .nichtGeregelt ∧
    kosten301 argKalender ⟨kt 2026 11 10, some (kt 2026 12 8), .unrichtig, .nein, .ja⟩ (kt 2026 12 20) true 100000 100000 .nein =
      some .besteht ∧
    haftung301 argKalender ⟨kt 2026 11 10, some (kt 2026 12 8), .unvollstaendig, .ja, .nein⟩ (kt 2026 12 20) .ja = some .nichtGeregelt ∧
    kosten301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) true 100001 100000 .nein = some .nichtGeregelt ∧
    kosten301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) true 100001 100000 .offen = some .offen ∧
    kosten301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) false 100000 100000 .ja = some .nichtGeregelt ∧
    haftung301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) .nein = some .nichtGeregelt ∧
    haftung301 argKalender ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 11 9) .ja = none ∧
    haftung301 argKalender ⟨kt 2026 11 10, some (kt 2026 11 9), .richtig, .ja, .nein⟩ (kt 2026 12 10) .ja = none ∧
    haftung301 argKalender ⟨kt 2026 11 10, some (kt 2026 11 10), .richtig, .ja, .nein⟩ (kt 2026 12 10) .ja = some .nichtGeregelt := by
  decide +kernel

/-- **§ 301 Abs 3 Satz 1 und 3 (Verstoß, Beispiele):** Nicht erfüllt: das Verschulden; erfüllt, unrichtig oder unvollständig: Vorsatz oder grobe Fahrlässigkeit; richtig: kein Verstoß; offen, ob erfüllt: gleiche Zweige geben ihr Ergebnis, sonst `offen`. -/
theorem verstoss301_beispiele :
    verstoss301 .ja .richtig .ja .nein = .ja ∧ verstoss301 .nein .richtig .ja .ja = .nein ∧
    verstoss301 .nein .unrichtig .nein .ja = .ja ∧ verstoss301 .nein .unvollstaendig .ja .nein = .nein ∧
    verstoss301 .offen .unrichtig .ja .ja = .ja ∧ verstoss301 .offen .richtig .ja .nein = .offen := by decide

/-- **§ 301 Abs 3 Satz 2 und § 43 ZPO (für alle Eingaben):** Gibt der Drittschuldner bis zum Stichtag keine Erklärung ab, ist das Fristende vor dem Stichtag sicher vorbei und schuldhaft, und hat der Gläubiger nicht mehr eingeklagt, als gerechtfertigt war, ergibt `kosten301` die Kosten, und `ZPO.Kosten.kostenfolge` sieht mit dem gerechtfertigten Betrag als zugesprochenem gleich vollen Ersatz durch den Beklagten vor. -/
theorem kosten301_wie_kostenfolge (k : Fristkalender) (z t : KalenderTag) (inh : Erfuellung301) (vg : Wertung) (kb g : Nat)
    (e : ZPO.Kosten.Ermessen) (h : kb ≤ g) (hz : z.val.toTag ≤ t.val.toTag)
    (hf : (erklaerungsfristEnde301 k z).rechtzeitig t.val.toTag = .nein) :
    kosten301 k ⟨z, none, inh, .ja, vg⟩ t true kb g .nein = some .besteht ∧
      ZPO.Kosten.kostenfolge kb g e = .beklagterErsetztAlles := by
  constructor
  · have hz' : ¬ t.val.toTag < z.val.toTag := by omega
    simp [kosten301, verstossAm301, hz', nichtErfuellt301, nichtErfuelltNach301, hf, verstoss301, h, Wertung.nicht,
      Wertung.ofBool, Wertung.oder, Wertung.und, folgeWenn]
  · simp [ZPO.Kosten.kostenfolge, h]

/-- **§ 301 Abs 4 (Haftung mit Frist und Obergrenze, Beispiele):** Wiederkehrende Forderung, Beendigung am 15. Jänner 2027, rechnerisches Ende der Verständigungsfrist Sonntag, 7. März, verschoben auf Montag, 8. März. Keine Verständigung, schuldhaft, Schaden 1 500 Euro: beurteilt am 9. März haftet er für 1 000 Euro, nicht für 1 000,01 Euro; am 7. und 8. März läuft die Frist noch (‚nicht geregelt‘). Rechtzeitige richtige Verständigung am 5. März: ‚nicht geregelt‘. Schaden 500 Euro: 500 Euro ja, 500,01 Euro nein. Keine wiederkehrende Forderung: ‚nicht geregelt‘. Stichtag oder Verständigung vor der Beendigung: unmöglich; eine richtige Verständigung am Tag der Beendigung und ein Stichtag an diesem Tag: ‚nicht geregelt‘. -/
theorem haftung301_abs4 :
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 150000 100000 = some .besteht ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 150000 100001 =
      some .ausgeschlossen ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 8) .ja 150000 100000 = some .nichtGeregelt ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 7) .ja 150000 100000 =
      some .nichtGeregelt ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, some (kt 2027 3 5), .richtig, .ja, .ja⟩ (kt 2027 3 9) .ja 150000 1000 =
      some .nichtGeregelt ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 50000 50000 = some .besteht ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 50000 50001 =
      some .ausgeschlossen ∧
    haftungAbs4_301 argKalender ⟨false, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 50000 1000 =
      some .nichtGeregelt ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 1 14) .ja 50000 1000 = none ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, some (kt 2027 1 14), .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 50000 1000 =
      none ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, some (kt 2027 1 15), .richtig, .ja, .nein⟩ (kt 2027 3 9) .ja 50000 1000 =
      some .nichtGeregelt ∧
    haftungAbs4_301 argKalender ⟨true, true, kt 2027 1 15, none, .richtig, .ja, .nein⟩ (kt 2027 1 15) .ja 50000 1000 =
      some .nichtGeregelt := by
  decide +kernel

/-- **§ 301 Abs 4 (Grenzen):** genau 1 000 Euro bleibt, ein Cent mehr wird gekappt, und nie mehr als der Schaden. -/
theorem hoechstbetrag301_grenzen :
    hoechstbetrag301 100000 = 100000 ∧ hoechstbetrag301 100001 = 100000 ∧ hoechstbetrag301 5000 = 5000 := by decide

/-- **§ 301 Abs 4 (für alle Schäden):** höchstens 1 000 Euro und höchstens der Schaden. -/
theorem hoechstbetrag301_hoechstens (s : Nat) : hoechstbetrag301 s ≤ 100000 ∧ hoechstbetrag301 s ≤ s := by
  unfold hoechstbetrag301; omega

/-- **§ 301 Abs 4 (Frist mit Wochenende):** Beendigung am 15. Oktober 2026: Ende des Folgemonats 30. November, eine Woche danach Montag, 7. Dezember. Beendigung am 15. Jänner 2027: Ende Februar (28.), eine Woche danach Sonntag, 7. März; das Ende rückt auf Montag, 8. März. Beendigung am 15. Februar 2023: Ende März, eine Woche danach Karfreitag, 7. April 2023; ob das Ende auf Dienstag, 11. April rückt, ist offen. -/
theorem verstaendigung301_frist :
    verstaendigungsfristEnde301 argKalender (kt 2026 10 15) = .am (tagNr 2026 12 7) ∧
    verstaendigungsfristEnde301 argKalender (kt 2027 1 15) = .am (tagNr 2027 3 8) ∧
    verstaendigungsfristEnde301 argKalender (kt 2023 2 15) = .offen (tagNr 2023 4 7) (tagNr 2023 4 11) ∧
    verstaendigung301 true true = .besteht ∧ verstaendigung301 true false = .nichtGeregelt := by decide +kernel

/-- **§ 302 Abs 1 und Abs 2 Satz 1 (Beispiele):** 35 Euro bei bestehender wiederkehrender Forderung, sonst 25 Euro; eine inhaltsleere Erklärung: Wortlaut und LG Klagenfurt weichen ab (`offen`); mit Verfahrenshilfe ist die Auferlegung an den Gläubiger `offen`, ohne `besteht`; ohne Abgabe ‚nicht geregelt‘. -/
theorem kosten302_beispiele :
    ersatzbetrag302 true true = 3500 ∧ ersatzbetrag302 true false = 2500 ∧ ersatzbetrag302 false true = 2500 ∧
    anspruch302 true true = .offen ∧ anspruch302 true false = .besteht ∧ anspruch302 false false = .nichtGeregelt ∧
    auferlegung302 (anspruch302 true false) true = .offen ∧ auferlegung302 (anspruch302 true false) false = .besteht ∧
    bestimmung302 (auferlegung302 (anspruch302 true false) false) = .besteht ∧
    bestimmung302 (auferlegung302 (anspruch302 true false) true) = .offen ∧
    bestimmung302 (auferlegung302 (anspruch302 false false) false) = .nichtGeregelt := by decide

/-- **§ 302 Abs 2 Satz 3 (Beispiele):** 25 Euro auf drei Gläubiger: je 833 Cent und ein Cent Rest, oder 834, 833, 833; ohne Gläubiger unmöglich. -/
theorem anteile302_beispiele :
    anteile302 .abwaerts 2500 3 = some [833, 833, 833] ∧ anteile302 .restAnErsten 2500 3 = some [834, 833, 833] ∧
    anteile302 .abwaerts 2500 0 = none := by decide

/-- **§ 302 Abs 2 Satz 3 (für alle Beträge):** Abgerundet tragen die Gläubiger zusammen nie mehr als den Betrag. -/
theorem anteile302_hoechstens (b n : Nat) (l : List Nat) (h : anteile302 .abwaerts b n = some l) : l.sum ≤ b := by
  unfold anteile302 at h
  by_cases hn : n = 0
  · simp [hn] at h
  · simp [hn] at h
    subst h
    simp [List.sum_replicate_nat]
    exact Nat.mul_div_le b n

/-- **§ 302 Abs 3 Satz 1 (für alle Beträge):** Was vom Verpflichteten und vom Gläubiger einbehalten wird, ergibt zusammen den Ersatz. -/
theorem einbehalt302_summe (l : Drittschuldner292f.Lesart292h) (a u b : Nat) :
    (einbehalt302 l a u b).1 + (einbehalt302 l a u b).2 = b := by
  cases l <;> simp only [einbehalt302, Drittschuldner292f.einbehalt292h]
  · split <;> simp
  · omega

/-- **§ 302 Abs 3 (Beispiele):** Einbehalt nur von der überwiesenen Forderung und bei bestehendem Anspruch; ohne Einbehalt vom Verpflichteten kein Ersatz nach § 292h Abs 3. -/
theorem befugnis302_beispiele :
    befugnis302 .besteht true = .besteht ∧ befugnis302 .besteht false = .nichtGeregelt ∧ befugnis302 .offen true = .offen ∧
    ersatz302 false .besteht .sonstiger .ja .ja .ja true = .nichtGeregelt ∧
    ersatz302 true .besteht .sonstiger .ja .ja .ja true = .besteht ∧
    ersatz302 true .besteht .sonstiger .ja .ja .ja false = .nichtGeregelt := by decide

end AustrianLawLean.EO.Drittschuldnererklaerung300a
