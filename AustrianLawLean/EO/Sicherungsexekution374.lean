import AustrianLawLean.EO.Sicherstellung370
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.EO.Vermoegensrecht326
import AustrianLawLean.EO.Unternehmen341
import AustrianLawLean.EO.Ueberweisung303
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Zustaendigkeit3
import AustrianLawLean.EO.Zustaendigkeit5b

/-!
# Exekution zur Sicherstellung: Mittel, Zuständigkeit, Vollziehung, Aufhebung (§§ 374 bis 377 EO)

Welche Exekutionshandlungen zur Sicherung bewilligt werden können (§ 374), welches Gericht bewilligt und was der Beschluss angibt (§ 375), wann die Vollziehung unterbleibt oder aufzuheben ist und wer Kosten und Schaden trägt (§ 376), und die Einschränkung, Aufhebung nach Ablauf, Zuständigkeit für Anträge und die Sicherheit (§ 377). Die Bewilligungsgründe der §§ 370 bis 373 stehen in `Sicherstellung370`; dessen Ziffern (`Sicherstellung370.Ziffer371`) und Feststellungen (`Sicherstellung370.Feststellung373`) werden hier verwendet.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 374 (`NOR40233887`), § 375 (`NOR40233888`), § 376 (`NOR40233889`), § 377 (`NOR40233890`).

Zitierte Normen außerhalb der Fassung: EO § 16 Abs 3 (`NOR40233530`, in `Vollzug16`, über `Vollzug16.begonnen16`), §§ 4 (`NOR40233491`, in `Zustaendigkeit3`, über `Zustaendigkeit3.oertlichZustaendig4`), 5b (`NOR40233499`, in `Zustaendigkeit5b`, über `Zustaendigkeit5b.gerichte5b`), § 55a (`NOR40034052`, in `Saeumnis55a`, über `Saeumnis55a.behauptung374_55a`), § 303 (`NOR40233824`, in `Ueberweisung303`, Typ `Ueberweisung303.Art303`) und § 341 (`NOR40233861`, in `Unternehmen341`, über `Unternehmen341.art341`); ZPO (Gesetzesnummer 10001699) § 126 Abs 2 (`NOR40138482`, über `Fristart78.ende78`).

Zitate:
* **§ 374 EO:**
  * § 374 Abs 1: „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“
  * § 374 Abs 2: „Sofern es zur Beschaffung hinreichender Sicherung notwendig erscheint, können gleichzeitig mehrere dieser Exekutionshandlungen bewilligt werden.“
  * § 374 Abs 3: „Die Beträge, welche bei der Zwangsverwaltung auf die zu sichernde Forderung entfallen oder im Wege der Einziehung der gepfändeten Forderung eingehen, sind solange in gerichtlicher Verwahrung zu behalten, als nicht die Vollstreckbarkeit der Forderung oder der einzelnen Unterhaltsraten eingetreten ist oder die behufs Sicherung bewilligten Exekutionshandlungen aufgehoben worden sind.“
* **§ 375 EO:**
  * § 375 Abs 1 Satz 1: „Zur Bewilligung von Exekutionshandlungen ist in den Fällen der §§ 370, 371 Z 1 bis 3, 371a und 372 das Prozessgericht erster Instanz oder das Gericht, bei dem die Rechtsangelegenheit der freiwilligen Gerichtsbarkeit in erster Instanz anhängig war, im Fall des § 371 Z 4 das Exekutionsgericht zuständig.“
  * § 375 Abs 1 Satz 2: „In den Fällen der §§ 370, 371 Z 1 bis 3, 371a und 372 kann um die Bewilligung von Exekutionshandlungen auch beim Exekutionsgericht angesucht werden, wenn dem Antrag eine Ausfertigung der Entscheidung oder der Verfügung und eine Amtsbestätigung über die Erhebung der Berufung, der Revision oder des Widerspruchs (§ 371 Z 1, § 371a) oder über die Anbringung des Wiedereinsetzungsantrags (§ 371 Z 3) angeschlossen ist.“
  * § 375 Abs 2 Satz 1: „In dem bewilligenden Beschlusse ist der zu sichernde Betrag samt Nebengebühren und durch Hinweisung auf den Umstand, von welchem der Eintritt der Vollstreckbarkeit des Anspruches abhängt, der Zeitraum anzugeben, für dessen Dauer die Sicherung gewährt wird.“
  * § 375 Abs 2 Satz 2: „§§ 54b bis 54e sowie 63a sind nicht anzuwenden.“
* **§ 376 EO:**
  * § 376 Abs 1 Satz 1: „Die Vollziehung der bewilligten Exekutionshandlungen hat auf Antrag zu unterbleiben und die bereits vollzogenen Exekutionshandlungen sind aufzuheben:“
  * § 376 Abs 1 Z 1: „wenn glaubhaft gemacht wird, dass die Geldforderung, zu deren Gunsten eine Exekutionshandlung bewilligt wurde, schon zur Zeit dieser Bewilligung berichtigt oder hinlänglich sichergestellt war;“
  * § 376 Abs 1 Z 2: „wenn glaubhaft gemacht wird, dass diese Forderung derzeit berichtigt oder hinlänglich sichergestellt ist, insbesondere wenn der Verpflichtete den Betrag der zu sichernden Forderung samt Nebengebühren in barem Gelde oder in Wertpapieren zu Gerichtshanden erlegt; bei verzinslichen Forderungen müssen auch die Zinsen für die ganze Zeit der bewilligten Sicherung erlegt werden;“
  * § 376 Abs 1 Z 3: „wenn die Geldforderung, zu Gunsten deren die Exekutionshandlung bewilligt wurde, dem Gläubiger rechtskräftig aberkannt oder wenn deren Erlöschung rechtskräftig festgestellt wird;“
  * § 376 Abs 1 Z 4: „wenn im Falle des § 371 Z 3 dem Wiedereinsetzungsgesuche rechtskräftig stattgegeben wird.“
  * § 376 Abs 2 Satz 1: „In den unter Z 1, 3 und 4 bezeichneten Fällen hat der betreibende Gläubiger alle durch die Bewilligung, den Vollzug und die Wiederaufhebung der Exekutionshandlungen entstandenen Kosten zu tragen und den dem Verpflichteten verursachten Schaden zu ersetzen.“
  * § 376 Abs 2 Satz 2: „Ist die Exekution auf Grund eines Versäumungsurteils, gegen das Widerspruch erhoben ist, bewilligt worden, so tritt die Schadenersatzpflicht nicht ein, wenn dem betreibenden Gläubiger bei der Einleitung und der Fortsetzung der Exekution keine grobe Fahrlässigkeit zur Last fällt.“
* **§ 377 EO:**
  * § 377 Abs 1: „Wenn der Verpflichtete zu bescheinigen vermag, dass zur Sicherung einer Geldforderung Exekutionshandlungen in weiterem Umfange bewilligt oder vollzogen wurden, als zur vollständigen Sicherstellung der Forderung samt Nebengebühren notwendig ist, so hat das Gericht auf seinen Antrag eine verhältnismäßige Einschränkung der Exekutionshandlungen anzuordnen.“
  * § 377 Abs 2: „Nach Ablauf des Zeitraumes, für dessen Dauer die Sicherung gewährt wurde, sind die vollzogenen Exekutionshandlungen auf Antrag des Verpflichteten aufzuheben, falls die Vollstreckbarkeit der sichergestellten Geldforderung bis dahin noch nicht eingetreten ist.“
  * § 377 Abs 3 Satz 1: „Der Antrag auf Unterlassung des Vollzuges bewilligter Exekutionshandlungen oder auf Aufhebung oder Einschränkung derselben ist bei dem Gericht, das gemäß § 375 zur Bewilligung berufen war, oder bei dem Exekutionsgericht anzubringen, je nachdem der Antrag vor oder nach Beginn des Vollzuges der Exekutionshandlungen (§ 16 Abs. 3) gestellt wird.“
  * § 377 Abs 3 Satz 2: „Der Entscheidung über diese Anträge hat eine Einvernehmung des betreibenden Gläubigers vorauszugehen.“
  * § 377 Abs 4: „Eine zur Deckung der Schadenersatzansprüche des Verpflichteten von dem betreibenden Gläubiger erlegte Sicherheit (§ 371a) darf diesem erst nach Ablauf von 14 Tagen seit Eintritt der Rechtskraft des Beschlusses ausgefolgt werden, womit dem Antrag auf Unterlassung des Vollzuges bewilligter Exekutionshandlungen oder auf deren Aufhebung aus den im § 376 Abs. 1 Z 1 oder 3 bezeichneten Gründen stattgegeben wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 374 (40 Treffer), § 375 (12 Treffer), § 376 (29 Treffer), § 377 (5 Treffer). Bei § 374, § 375 und § 376 sind nur die ersten zehn Rechtssätze gelesen; bei § 377 alle Treffer. Volltexte sind nicht gelesen. Nicht abgefragt: VwGH und VfGH. Frühere Fassungen (bis 30. Juni 2021, vor der GREx, BGBl. I Nr. 86/2021): § 374 Abs 1 (`NOR12021326`) nannte ‚die Zwangsverwaltung‘ ohne Ausnahme; § 375 Abs 2 (`NOR12038179`) ‚§§ 54b bis 54f sind nicht anzuwenden‘. Rechtssätze im Wortlaut:

* § 374, OGH **RS0003931** (`ECLI:AT:OGH0002:1962:RS0003931`, 4Ob141/62; 3Ob295/03h; 7Ob102/18b; 2019-03-20): »Keine Unterbrechung der Verjährung durch die Pfändung und Überweisung der Forderung.« Einordnung: Verjährung bei Pfändung und Überweisung; nicht Gegenstand dieses Moduls.
* § 374, OGH **RS0128861** (`ECLI:AT:OGH0002:2013:RS0128861`, 1Ob58/13f; 2013-05-21): »Wird die (sicherungsweise) Simultanpfandrechtsvormerkung vom Titelgericht bewilligt, hat dieses das Buchgericht der Haupteinlage [hier war die Rechtslage vor der GB‑Nov 2008 maßgebend] als Exekutionsgericht unter Übersendung von Ausfertigungen des Bewilligungsbeschlusses um den Exekutionsvollzug zu ersuchen. Dieses hat den Vollzug anzuordnen und den übrigen Vollzugsgerichten (Buchgerichten der Nebeneinlagen) gleichzeitig die Ausfertigungen zum Vollzug zu übersenden.« Einordnung: Simultanvormerkung: Titelgericht bewilligt, Buchgericht vollzieht (`exekutionsgerichtOrt375`); Vollzug nicht modelliert.
* § 374, RS0004712 wie bei `Sicherstellung370` (§ 370): Falsch gewähltes Mittel (`umdeutung374`, Spannung).
* § 374, OGH **RS0126778** (`ECLI:AT:OGH0002:2011:RS0126778`, 3Ob175/10x; 2011-04-13): »Der Betreibende muss zwar grundsätzlich bei einem Antrag auf Exekution zur Sicherstellung durch Zwangsverwaltung (§ 374 EO) behaupten und bescheinigen, dass der Sicherungszweck durch Pfandrechtsvormerkung nicht vollständig erreicht werden kann. Die Behauptung kann aber unterbleiben, wenn dem Gericht nach dem für die Exekution bedeutsamen Grundbuchsstand (§ 55a EO) der Umstand bekannt ist, dass eine Pfandrechtsvormerkung wegen eines eingetragenen Veräußerungs- und Belastungsverbots unzulässig wäre.« Einordnung: Behauptung bei der Zwangsverwaltung (`behauptung374` über `Saeumnis55a.behauptung374_55a`, Spannung).
* § 374, OGH **RS0004217** (`ECLI:AT:OGH0002:1973:RS0004217`, 3Ob24/73; 3Ob17/76; 3Ob97/77; 3Ob94/77; 3Ob157/78; 3Ob191/78; 3Ob18/79; 3Ob56/82; 3Ob120/87; 3Ob41/94; 3Ob114/98f; 3Ob214/98m; 3Ob175/10x; 2011-04-13): »Die Sicherungsexekution durch Zwangsverwaltung ist nicht auf Liegenschaften beschränkt, sie kann sich auch gegen gewerbliche Unternehmungen richten, ist aber (vom Vollzugsgericht) nur dann zu bewilligen, wenn der betreibende Gläubiger behauptet und bescheinigt, dass durch die Pfändung allein der Sicherungszweck nicht erreicht wird.« Einordnung: Zwangsverwaltung von Unternehmen: Rechtssatz zur früheren Fassung ohne die Ausnahme, durch § 374 Abs 1 überholt (keine Sicht, `nur374_ausgeschlossen`). Dass eine Pfändung nicht ausreichen muss, sagt auch RS0004895.
* § 374, OGH **RS0004895** (`ECLI:AT:OGH0002:1977:RS0004895`, 3Ob97/77; 3Ob77/77; 3Ob94/77; 3Ob191/78; 3Ob120/87; 3Ob114/98f; 3Ob214/98m; 3Ob175/10x; 2011-04-13): »Das schärfere Mittel der Zwangsverwaltung darf nur zugelassen werden, wenn die bloße Begründung eines Pfandrechtes zur Sicherung nicht ausreicht.« Einordnung: Zwangsverwaltung nur, wenn das Pfandrecht nicht reicht (`mittel374`, Spannung).
* § 374, RS0108055 wie bei `Sicherstellung370`: Einstellung und Pfandrang, nicht modelliert.
* § 374, OGH **RS0002554** (`ECLI:AT:OGH0002:1969:RS0002554`, 3Ob83/69; 3Ob101/72; 3Ob30/75; 3Ob28/82; 3Ob156/82; 5Ob160/97h; 5Ob87/99a; 3Ob98/06t; 2006-05-30): »Zugunsten einer Forderung in ausländischer Währung (echte Fremdwährungsforderung) kann Exekution durch zwangsweise Pfandrechtsbegründung oder zur Sicherstellung durch Vormerkung nicht geführt werden.« Einordnung: Fremdwährungsforderung: keine Vormerkung (`mittel374`, Spannung).
* § 374, OGH **RS0004069** (`ECLI:AT:OGH0002:1958:RS0004069`, 5Ob157/58; 2Ob597/83; 3Ob133/85; 2Ob563/87; 3Ob145/88; 1Ob190/04d; 2004-11-23): »§ 296 EO bestimmt den bei Pfändung von Forderungen aus Einlagebüchern allein zulässigen Weg. Eine Exekution auf die Einlage losgelöst von dem Einlagebuch ist dem Gesetze fremd. Auch die Erwirkung eines Drittverbotes hinsichtlich einer Spareinlage ist ausgeschlossen. Eine Befriedigung aus einer Einlage kann der betreibende Gläubiger nicht verlangen, wenn das Einlagebuch nicht vorhanden ist.« Einordnung: Forderungen aus Einlagebüchern (§ 296); nicht modelliert.
* § 374, OGH **RS0118835** (`ECLI:AT:OGH0002:2004:RS0118835`, 3Ob295/03h; 2004-03-25): »Die Voraussetzungen des § 374 Abs 1 EO für die Überweisung einer bloß im Zuge der Exekutionsführung zur Sicherstellung gepfändeten Forderung liegen auch dann vor, wenn der Ablauf von Verjährungsfristen oder Ausschlussfristen droht.« Einordnung: Fristablauf als Gefahr (`mittel374`, Spannung).
* § 375, OGH **RS0004907** (`ECLI:AT:OGH0002:1972:RS0004907`, 4Ob347/72; 6Ob554/79; 4Ob512/85; 7Ob38/21w; 2021-04-28): »Die Zeit, für welche die Verfügung getroffen wird, ist im Bewilligungsbeschluß durch Bezeichnung eines Kalendertages, mit dem sie ihre Wirksamkeit verliert, oder durch Bestimmung eines Ereignisses, Vorfalls, Umstands, anzugeben, bis zu dessen Eintritt die Verfügung wirksam ist, zB bis die Forderung infolge Rechtskraft des Urteils mittels Zwangsvollstreckung wird geltend gemacht werden können. Wird das Verbot "für die Dauer dieses Rechtsstreites" bis die klagende Partei ihren Anspruch durch Zwangsvollstreckung geltend machen kann", bewilligt, so ist das Ende der Wirksamkeit der EV dennoch auch mit der Rechtskraft der Abweisung des Klagebegehrens festgelegt.« Einordnung: Bezeichnung des Zeitraums (`beschluss375`, `ablauf375`, Spannung).
* § 375, OGH **RS0004925** (`ECLI:AT:OGH0002:1975:RS0004925`, 5Ob113/75 (5Ob114/75); 5Ob504/81; 3Ob72/83; 4Ob512/85; 1Ob511/95; 7Ob338/99b; 7Ob190/18v; 7Ob38/21w; 2021-04-28): »Die Bestimmung der Zeit, für welche die einstweilige Verfügung getroffen wird, kann durch die Bezeichnung eines Kalendertages, mit welchen die angeordneten Sicherungsmittel ihre Wirksamkeit verlieren oder durch Bestimmung eines Ereignisses, Vorfalles oder Umstandes angegeben werden, bis zu dessen Eintritt die Sicherung der Parteien zugutekommen soll, etwa bis zur Rechtskraft eines Urteils in einem für die einstweilige Verfügung maßgeblichen Verfahren. Es kann auch eine alternative Festsetzung des Zeitpunktes erfolgen, indem als äußerster Endpunkt ein kalendermäßig bezeichneter Tag genannt wird, falls nicht ein gewisses maßgebendes Ereignis schon früher eintritt (JM zu §§ 375, 391 Abs 1 EO).« Einordnung: Kalendertag, Ereignis oder äußerster Endpunkt (`ablauf375`, Spannung).
* § 375, OGH **RS0110893** (`ECLI:AT:OGH0002:1998:RS0110893`, 3Ob185/98x; 3Ob175/10x; 3Ob5/14b; 5Ob119/14g; 5Ob104/14a; 2014-07-25): »Ein intabuliertes Belastungsverbot und Veräußerungsverbot hindert den Vollzug einer vom Titelgericht bewilligten zwangsweisen Vormerkung eines Pfandrechtes durch das Exekutionsgericht.« Einordnung: Verbot hindert den Vollzug der Vormerkung (`vollzugVormerkung374`, Spannung).
* § 375, OGH **RS0110417** (`ECLI:AT:OGH0002:1998:RS0110417`, 3Ob178/98t; 1998-07-15): »Ist die Zustellung eines Versäumungsurteiles, gegen das Widerspruch erhoben wurde, der Aktenlage nach erfolgt, so wäre die Unwirksamkeit der Zustellung wegen mangelnder Prozeßfähigkeit des Beklagten vom Exekutionsgricht (= Titelgericht) bei der Beschlußfassung über den Exekutionsantrag nur bei Offenkundigkeit, nicht aber schon bei bloßen Bedenken gegen die mangelnde Prozeßfähigkeit zu berücksichtigen. Der Verpflichtete ist auf einen Einstellungsantrag zu verweisen.« Einordnung: Prozessfähigkeit bei der Zustellung eines Versäumungsurteils; Titelgericht, Einstellung, nicht modelliert.
* § 375, OGH **RS0004682** (`ECLI:AT:OGH0002:1983:RS0004682`, 3Ob72/83; 3Ob114/98f; 1998-05-06): »Ein im Wege der Sicherstellungsexekution vorgemerktes Pfandrecht kann grundsätzlich auch durch einen gerichtlichen Vergleich gerechtfertigt werden, da auch der gerichtliche Vergleich die Vollstreckbarkeit begründet. Unabdingbare Voraussetzung ist dabei aber, daß die durch den Vergleich vollstreckbar gemachte Forderung mit der durch die Sicherstellungsexekution gesichterten Forderung ident ist. Zweifel an der Identität können auch dann vorliegen, wenn im Vergleich gänzlich neue Fälligkeiten begründet werden, wenn also Stundung bewilligt wird, ohne daß zugleich feststünde, daß trotz der Stundung die Sicherstellungsexekution aufrecht bleiben solle.« Einordnung: Rechtfertigung der Vormerkung durch Vergleich; nicht modelliert.
* § 375, OGH **RS0013530** (`ECLI:AT:OGH0002:1993:RS0013530`, 3Ob182/93; 1993-11-10): »Das vom Titelgericht verschiedene Exekutionsgericht darf trotz der irrig unvollständigen Fassung des § 375 Abs 1 EO die Sicherungsexekution nur bewilligen, wenn ihm eine Bestätigung des Titelgerichtes über die Zustellung des Zahlungsauftrages vorgelegt wird.« Einordnung: Zustellbestätigung beim Zahlungsauftrag (`beilagen375`, Spannung).
* § 375, OGH **RS0004919** (`ECLI:AT:OGH0002:1989:RS0004919`, 3Ob4/89; 1989-03-15): »§ 375 Abs 1 EO hat die Funktion, entbehrliche und nur zusätzliche Kosten verursachende Exekutionsanträge zur Sicherstellung zu verhindern, falls schon die Befriedigungsexekution möglich wäre.« Einordnung: Zweck des § 375 Abs 1: keine entbehrlichen Sicherungsanträge; Zweckaussage, nicht gerechnet.
* § 375, OGH **RS0004932** (`ECLI:AT:OGH0002:1983:RS0004932`, 3Ob72/83; 1983-06-15): »Im § 375 Abs 2 EO ist nur von einer "Hinweisung" auf den Umstand, von welchem der Eintritt der Vollstreckbarkeit abhängt, die Rede, nicht von einer alle denkbaren Fällen genau erfassenden Umschreibung.« Einordnung: Hinweis auf den Umstand genügt (`beschluss375`, Quelle).
* § 375, RS0128861 und RS0004866 wie oben bzw. bei `Sicherstellung370` (§ 373).
* § 376, OGH **RS0002277** (`ECLI:AT:OGH0002:1980:RS0002277`, 6Ob718/80; 3Ob51/81; 4Ob325/83 (4Ob326/83); 2Ob596/86; 7Ob592/87; 4Ob511/96; 3Ob179/97p; 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 9Ob22/06k; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Sicherheit kann auch in Form der Vorlage einer Bankgarantie geleistet werden.« Einordnung: Sicherheit auch durch Bankgarantie (`Sicherstellung370.eignung371a`, Quelle).
* § 376, RS0004792, RS0004834, RS0004680, RS0106425, RS0004702 und RS0004754 wie bei `Sicherstellung370`: Nach der Bewilligung beseitigen Änderungen die Exekution nicht ohne rechtskräftige Aberkennung (`erfuellt376`, Z 3).
* § 376, OGH **RS0001545** (`ECLI:AT:OGH0002:1933:RS0001545`, 3Ob506/33; 3Ob234/03p; 3Ob228/03f; 3Ob253/04h; 3Ob195/09m; 3Ob89/14f; 3Ob263/15w; 3Ob250/16k; 3Ob132/17h; 2017-08-30): »1) Wurde über einen der Anfechtungsgründe der §§ 35 und 36 EO im Rekurswege rechtskräftig entschieden, so steht der Geltendmachung dieses Anfechtungsgrundes im Klagewege die Rechtskraft entgegen, die von Amts wegen zu berücksichtigen ist. 2) Die auf Grund eines nicht rechtskräftigen Urteils bewilligte Sicherungsexekution bleibt trotz Aufhebung des Urteils durch das Rechtsmittelgericht bestehen.« Einordnung: Sicherungsexekution bleibt trotz Aufhebung des Urteils (Quelle zu Z 3, `erfuellt376`).
* § 376, OGH **RS0004948** (`ECLI:AT:OGH0002:1974:RS0004948`, 3Ob41/74; 3Ob26/74; 3Ob247/10k; 2011-02-23): »Eine Sicherstellung ist dann "hinlänglich", wenn sie dem betreibenden Gläubiger für die Zeit der voraussichtlichen Prozessdauer Sicherheit bietet, und zwar für die gesamte, den Gegenstand der Sicherungsexekution bildende Forderung (Wechselprozess).« Einordnung: Wann die Sicherstellung ‚hinlänglich‘ ist (Dauer und gesamte Forderung); die Wertung bleibt Eingabe (`Grund376`).
* § 376, OGH **RS0011644** (`ECLI:AT:OGH0002:1993:RS0011644`, 3Ob47/93; 3Ob112/03x; 2003-06-24): »Wurde eine Exekution zur Sicherstellung nach § 371 EO auf Grund eines nach einem Wiedereinsetzungsantrag gereihten Widerspruchs bewilligt, ist die Exekution analog § 39 Abs 1 Z 1 EO einzustellen, wenn das Versäumungsurteil bereits mit der Bewilligung der Wiedereinsetzung aufgehoben wurde.« Einordnung: Einstellung analog § 39 Abs 1 Z 1 bei Wiedereinsetzung und Widerspruch; Einstellung, nicht modelliert.
* § 377, RS0107697 wie bei `Sicherstellung370` (§ 371a), RS0004682 wie bei § 375.
* § 377, OGH **RS0002392** (`ECLI:AT:OGH0002:1987:RS0002392`, 3Ob104/87; 3Ob177/93; 1995-11-08): »Bei einer Exekution zur Sicherstellung besteht das Rechtschutzinteresse (die Beschwer) gegen die Abweisung des Exekutionsantrages durch die 2. Instanz auch nach Ablauf des Zeitraums, für dessen Dauer die Sicherung gewährt wurde, noch weiter, wenn die Exekutionshandlungen noch nicht aufgehoben wurden und nicht aktenkundig ist, daß die Voraussetzungen hiefür erfüllt sind.« Einordnung: Rechtsschutzinteresse am Rechtsmittel nach Ablauf des Zeitraums; Rechtsmittel, nicht modelliert.
* § 377, OGH **RS0004789** (`ECLI:AT:OGH0002:1954:RS0004789`, 2Ob50/54; 1954-01-27): »Wenn zur Sicherung von Geldforderungen neben der Pfändung von beweglichen Sachen die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften bewiligt wurde, ist in der Regel mit der teilweisen Einstellung (Einschränkung) der Exekution bei den an beweglichen Sachen begründeten Pfandrechten der Anfang zu machen und kann von einer Einstellung der Exekution in Ansehung der auf Liegenschaften vorgemerkten Pfandrechte solange keine Rede sein, als noch Mobiliarpfandrechte bestehen.« Einordnung: Reihenfolge der Einschränkung (`reihenfolge377`, Spannung).
* § 377, OGH **RS0004876** (`ECLI:AT:OGH0002:1952:RS0004876`, 2Ob889/52; 1952-12-03): »Es bedarf keines gesonderten Antrages zur Umwandlung einer Sicherstellungsexekution in eine Befriedigungsexekution.« Einordnung: Kein Antrag zur Umwandlung in die Befriedigungsexekution (`Sicherstellung370.uebergang370`).

## Spannungen

### Zwangsverwaltung nur, wenn das Pfandrecht nicht reicht
**Art:** Einschränkung

**Wortlaut:** § 374 Abs 1 EO (`NOR40233887`): „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“

**Rechtsprechung:** OGH RS0004895, 3Ob97/77, 2011-04-13: »Das schärfere Mittel der Zwangsverwaltung darf nur zugelassen werden, wenn die bloße Begründung eines Pfandrechtes zur Sicherung nicht ausreicht.«

**Modell:** Der Wortlaut nennt die Zwangsverwaltung ohne diese Voraussetzung. `mittel374` verlangt sie nur in der Sicht der Rechtsprechung (`mittel374_beispiele`).

### Behauptung bei bekanntem Grundbuchsstand
**Art:** Ergänzung

**Wortlaut:** § 374 Abs 1 EO (`NOR40233887`): „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“

**Rechtsprechung:** OGH RS0126778, 3Ob175/10x, 2011-04-13: »Der Betreibende muss zwar grundsätzlich bei einem Antrag auf Exekution zur Sicherstellung durch Zwangsverwaltung (§ 374 EO) behaupten und bescheinigen, dass der Sicherungszweck durch Pfandrechtsvormerkung nicht vollständig erreicht werden kann. Die Behauptung kann aber unterbleiben, wenn dem Gericht nach dem für die Exekution bedeutsamen Grundbuchsstand (§ 55a EO) der Umstand bekannt ist, dass eine Pfandrechtsvormerkung wegen eines eingetragenen Veräußerungs- und Belastungsverbots unzulässig wäre.«

**Modell:** § 374 sagt über die Behauptungslast nichts; `behauptung374` rechnet beide Sichten über `Saeumnis55a.behauptung374_55a`.

### Verjährung und Ausschlussfristen
**Art:** Ergänzung

**Wortlaut:** § 374 Abs 1 EO (`NOR40233887`): „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“

**Rechtsprechung:** OGH RS0118835, 3Ob295/03h, 2004-03-25: »Die Voraussetzungen des § 374 Abs 1 EO für die Überweisung einer bloß im Zuge der Exekutionsführung zur Sicherstellung gepfändeten Forderung liegen auch dann vor, wenn der Ablauf von Verjährungsfristen oder Ausschlussfristen droht.«

**Modell:** Der Text nennt die Gefährdung der Einbringlichkeit und den Verlust von Regressrechten; `mittel374` lässt den drohenden Fristablauf nur in der Sicht der Rechtsprechung genügen.

### Fremdwährungsforderung
**Art:** Einschränkung

**Wortlaut:** § 374 Abs 1 EO (`NOR40233887`): „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“

**Rechtsprechung:** OGH RS0002554, 3Ob83/69, 2006-05-30: »Zugunsten einer Forderung in ausländischer Währung (echte Fremdwährungsforderung) kann Exekution durch zwangsweise Pfandrechtsbegründung oder zur Sicherstellung durch Vormerkung nicht geführt werden.«

**Modell:** `mittel374` schließt die Vormerkung für die Fremdwährungsforderung nur in der Sicht der Rechtsprechung aus.

### Falsch gewähltes Exekutionsmittel
**Art:** Ergänzung

**Wortlaut:** § 374 Abs 1 EO (`NOR40233887`): „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“

**Rechtsprechung:** OGH RS0004712, 2012-09-19: »Ist aber ein Antrag gestellt, liegen die Voraussetzungen vor und hat sich der betreibende Gläubiger nur im zulässigen Exekutionsmittel vergriffen, so ist die Exekution zur Sicherstellung mit dem richtigen Exekutionsmittel (zB statt zwangsweiser Pfandrechtsbegründung durch Einverleibung eines Pfandrechts Exekution zur Sicherstellung durch Vormerkung des Pfandreches) zu bewilligen und das Mehrbegehren abzuweisen.«

**Modell:** `umdeutung374` gibt nur nach der Rechtsprechung die Pflicht, das richtige Mittel zu bewilligen.

### Verbot hindert den Vollzug
**Art:** Ergänzung

**Wortlaut:** § 374 Abs 1 EO (`NOR40233887`): „Zur Sicherung von Geldforderungen kann nur die Pfändung von Gegenständen des beweglichen Vermögens, die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten, die Zwangsverwaltung, mit Ausnahme der Zwangsverwaltung von Unternehmen und Gesellschaftsanteilen oder, wenn eine Forderung des Verpflichteten gepfändet wurde und mit der Verzögerung ihrer Geltendmachung eine Gefährdung ihrer Einbringlichkeit oder der Verlust von Regressrechten gegen dritte Personen verbunden wäre, die Überweisung der gepfändeten Forderung zur Einziehung bewilligt werden.“

**Rechtsprechung:** OGH RS0110893, 3Ob185/98x, 2014-07-25: »Ein intabuliertes Belastungsverbot und Veräußerungsverbot hindert den Vollzug einer vom Titelgericht bewilligten zwangsweisen Vormerkung eines Pfandrechtes durch das Exekutionsgericht.«

**Modell:** § 374 regelt den Vollzug nicht; `vollzugVormerkung374` schließt ihn nur in der Sicht der Rechtsprechung aus.

### Unvollständige Fassung des § 375 Abs 1
**Art:** Ergänzung

**Wortlaut:** § 375 Abs 1 Satz 2 EO (`NOR40233888`): „In den Fällen der §§ 370, 371 Z 1 bis 3, 371a und 372 kann um die Bewilligung von Exekutionshandlungen auch beim Exekutionsgericht angesucht werden, wenn dem Antrag eine Ausfertigung der Entscheidung oder der Verfügung und eine Amtsbestätigung über die Erhebung der Berufung, der Revision oder des Widerspruchs (§ 371 Z 1, § 371a) oder über die Anbringung des Wiedereinsetzungsantrags (§ 371 Z 3) angeschlossen ist.“

**Rechtsprechung:** OGH RS0013530, 3Ob182/93, 1993-11-10: »Das vom Titelgericht verschiedene Exekutionsgericht darf trotz der irrig unvollständigen Fassung des § 375 Abs 1 EO die Sicherungsexekution nur bewilligen, wenn ihm eine Bestätigung des Titelgerichtes über die Zustellung des Zahlungsauftrages vorgelegt wird.«

**Modell:** Der Wortlaut verlangt beim Zahlungsauftrag keine Bestätigung; `beilagen375` verlangt die Zustellbestätigung nur in der Sicht der Rechtsprechung. § 373 ist in Abs 1 nicht genannt: `zustaendig375` gibt ‚nicht geregelt‘ und füllt die Lücke nicht.

### Bloßer Kalendertag als Zeitraum
**Art:** Ergänzung

**Wortlaut:** § 375 Abs 2 Satz 1 EO (`NOR40233888`): „In dem bewilligenden Beschlusse ist der zu sichernde Betrag samt Nebengebühren und durch Hinweisung auf den Umstand, von welchem der Eintritt der Vollstreckbarkeit des Anspruches abhängt, der Zeitraum anzugeben, für dessen Dauer die Sicherung gewährt wird.“

**Rechtsprechung:** OGH RS0004925, 5Ob113/75, 2021-04-28: »Die Bestimmung der Zeit, für welche die einstweilige Verfügung getroffen wird, kann durch die Bezeichnung eines Kalendertages, mit welchen die angeordneten Sicherungsmittel ihre Wirksamkeit verlieren oder durch Bestimmung eines Ereignisses, Vorfalles oder Umstandes angegeben werden, bis zu dessen Eintritt die Sicherung der Parteien zugutekommen soll, etwa bis zur Rechtskraft eines Urteils in einem für die einstweilige Verfügung maßgeblichen Verfahren. Es kann auch eine alternative Festsetzung des Zeitpunktes erfolgen, indem als äußerster Endpunkt ein kalendermäßig bezeichneter Tag genannt wird, falls nicht ein gewisses maßgebendes Ereignis schon früher eintritt (JM zu §§ 375, 391 Abs 1 EO).«

**Modell:** Der Wortlaut verlangt den Hinweis auf den Umstand; `beschluss375` lässt den bloßen Kalendertag nur in der Sicht der Rechtsprechung genügen. Der Rechtssatz zitiert die Materialien zu §§ 375 und 391 (JM) und ist zur einstweiligen Verfügung ergangen; die Anwendung hier ist eine Folgerung.

### Reihenfolge der Einschränkung
**Art:** Ergänzung

**Wortlaut:** § 377 Abs 1 EO (`NOR40233890`): „Wenn der Verpflichtete zu bescheinigen vermag, dass zur Sicherung einer Geldforderung Exekutionshandlungen in weiterem Umfange bewilligt oder vollzogen wurden, als zur vollständigen Sicherstellung der Forderung samt Nebengebühren notwendig ist, so hat das Gericht auf seinen Antrag eine verhältnismäßige Einschränkung der Exekutionshandlungen anzuordnen.“

**Rechtsprechung:** OGH RS0004789, 2Ob50/54, 1954-01-27: »Wenn zur Sicherung von Geldforderungen neben der Pfändung von beweglichen Sachen die bücherliche Vormerkung des Pfandrechtes auf Liegenschaften bewiligt wurde, ist in der Regel mit der teilweisen Einstellung (Einschränkung) der Exekution bei den an beweglichen Sachen begründeten Pfandrechten der Anfang zu machen und kann von einer Einstellung der Exekution in Ansehung der auf Liegenschaften vorgemerkten Pfandrechte solange keine Rede sein, als noch Mobiliarpfandrechte bestehen.«

**Modell:** Die Reihenfolge gilt nach dem Rechtssatz ‚in der Regel‘; `reihenfolge377` gibt dafür offen, keine Sperre.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gesellschaftsverhältnis (§ 374 Abs 1):** Ob es unter die ausgenommenen Gesellschaftsanteile fällt: offen (`mittel374`).
* **Amtsbestätigung (§ 375 Abs 1 Satz 2):** Der Klammerausdruck nennt § 371 Z 1, Z 3 und § 371a; für §§ 370, 372 und § 371 Z 2 ist keine verlangt (Annahme, weil es dort nichts zu bestätigen gibt).
* **‚vor oder nach Beginn des Vollzuges‘ (§ 377 Abs 3):** Am Tag des Beginns gilt der Vollzug schon als begonnen (`Vollzug16.begonnen16`).
* **‚erst nach Ablauf von 14 Tagen‘ (§ 377 Abs 4):** Ob das Ende an einem freien Tag rückt, ist ungeklärt: `ausfolgung377` gibt zwischen dem rechnerischen und dem nach § 126 Abs 2 ZPO (über § 78 EO) verschobenen Ende offen (`Fristart78.Art78.ungeklaert`). Für eine Sperre ohne Verschiebung spricht der Wortlaut („darf … erst nach Ablauf“). OGH 6 Ob 594/92 (29. 10. 1992, `JJT_19921029_OGH0002_0060OB00594_9200000_000`) sagt zur gleichen Frist des § 400, die Einordnung als »materiellrechtliche Ausschlußfrist« oder als »verfahrensrechtliche Frist« sei dort »nicht entscheidend«; zum freien Endtag sagt er nichts, zu § 377 Abs 4 ist es eine Übertragung. In beiden Deutungen rückte das Ende. `ausfolgung377` zählt den Tag der Rechtskraft nicht mit (§ 125 Abs 1 ZPO, Annahme).

## Befunde

* **Abgeschlossene Liste (`nur374_ausgeschlossen`):** Ein anderes Mittel, die Zwangsverwaltung eines Unternehmens oder Gesellschaftsanteils und die Überweisung an Zahlungs statt sind in jeder Sicht ausgeschlossen.
* **Gegen die Befriedigungsexekution (`zwangsverwaltungUnternehmen374_gegen341`):** Die Zwangsverwaltung eines Unternehmens ist zur Befriedigung möglich, zur Sicherstellung nicht.
* **Z 2 (`z2Kosten376_nichtGeregelt`):** Für Kosten und Schaden regelt § 376 Abs 2 den Fall der Z 2 nicht.
* **Ohne Antrag (`ohneAntrag376_ausgeschlossen`):** Das Unterbleiben ist ohne Antrag nie anzuordnen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* ‚kann nur … bewilligt werden‘: die genannten Mittel sind zulässig (‚besteht‘), alle anderen ausgeschlossen. ‚hat … zu unterbleiben‘, ‚hat … anzuordnen‘, ‚sind … aufzuheben‘ sind Pflichten; ‚darf erst‘ eine Sperre.
* Beträge in Cent. ‚grobe Fahrlässigkeit‘ (§ 376 Abs 2 Satz 2) ist je für Einleitung und Fortsetzung eine Wertung; die Befreiung verlangt, dass keine vorliegt. Die ‚hinlängliche Sicherstellung‘ ist Wertung.
* Verzinsliche Forderungen: Die Zinsen für die ganze Zeit sind Eingabe in Cent, nicht nach einer Zinsformel gerechnet, weil § 376 keine nennt.
* Unmögliche Eingaben ergeben none: leere Mittelliste, Forderung von null, ein Versäumungsurteil im Fall des § 376 Abs 1 Z 4.

## Mutationstest

`tools/mutiere.py`: 138 Mutanten, 108 gültig, 102 getötet, 6 überlebt, 30 ungültig. Die Überlebenden sind gleichbedeutend:

* Vertauschte Argumente symmetrischer Verknüpfungen: `mittel374` (zwei), `mittelBeide374`, `schaden376` (zwei).
* `ablauf375`, ‚<‘ zu ‚≤‘: Fallen Ereignis und Kalendertag zusammen, ist der Tag derselbe.

Die Werkzeug-Mutanten brechen `zwangsverwaltungUnternehmen374_gegen341`, `verwahrung374_beispiele`, `exekutionsgerichtOrt375_beispiele` und `anwendbar375_beispiele` nicht; `behauptung374`, `verwahrung374`, `exekutionsgerichtOrt375`, `anwendbar375`, `kosten376` und `einvernehmung377` haben keinen gültigen, `mittelBeide374` nur den gleichbedeutenden. Siebzehn Handmutanten an diesen Definitionen, an der Ausnahme für Unternehmen, am Außerstreit in `zustaendig375` und am unmöglichen Fall in `schaden376` brechen alle jeweils mindestens einen Satz, darunter jeden der vier. Zwei weitere an `ausfolgung377` (Sperre bis zum verschobenen Ende, kein offener Tag) brechen `ausfolgung377_beispiele`.

## Nicht modelliert

* Die Höhe der Sicherheit und deren Erlag, die Verteilung der verwahrten Beträge, der Vollzug der einzelnen Mittel (§ 374 Abs 1: Pfändung, Vormerkung, Zwangsverwaltung), die Rechtfertigung der Vormerkung und die Rechtsmittel.
* Die Wahl unter mehreren Gerichtsständen (§§ 5, 5a) beim Exekutionsgericht nach § 375 Abs 1.

Alle Stellen der §§ 374 bis 377 sind in Definitionen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 374, 375, 376, 377 EO, OGH RS0004895, RS0126778, RS0013530 | `nur374_ausgeschlossen`, `zwangsverwaltungUnternehmen374_gegen341`, `z2Kosten376_nichtGeregelt`, `ohneAntrag376_ausgeschlossen`, `zustaendig375_beispiele`, `ausfolgung377_beispiele`

namespace AustrianLawLean.EO.Sicherungsexekution374

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026 argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b Unbeweglich5b gerichte5b)
open AustrianLawLean.EO.Zustaendigkeit3 (Vermoegen4 oertlichZustaendig4)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsstandslage)
open AustrianLawLean.EO.Sicherstellung370 (Ziffer371 Feststellung373)
open AustrianLawLean.EO.Ueberweisung303 (Art303)
open AustrianLawLean.EO.Vermoegensrecht326 (Gegenstand331)
open AustrianLawLean.EO.Aufschiebung42 (ausschlussUeber44)

/-! ## Die Sicherungsmittel (§ 374) -/

/-- Ein Mittel der Exekution zur Sicherstellung. -/
inductive Mittel374 where
  /-- Pfändung von Gegenständen des beweglichen Vermögens. -/
  | pfaendungBeweglich
  /-- Bücherliche Vormerkung des Pfandrechtes auf Liegenschaften oder daran haftenden Rechten. -/
  | vormerkungPfandrecht
  /-- Zwangsverwaltung des Gegenstands (`Vermoegensrecht326.Gegenstand331`). -/
  | zwangsverwaltung (g : Gegenstand331)
  /-- Überweisung einer Forderung (`Ueberweisung303.Art303`): ob eine Forderung des Verpflichteten gepfändet wurde und ob mit der Verzögerung ihrer Geltendmachung eine Gefährdung der Einbringlichkeit, ein Verlust von Regressrechten oder der Ablauf einer Frist verbunden wäre. -/
  | ueberweisung (art : Art303) (gepfaendet : Bool) (einbringlichkeitGefaehrdet regressverlust fristablaufDroht : Wertung)
  /-- Ein anderes Mittel, etwa die zwangsweise Begründung eines Pfandrechts durch Einverleibung oder die Versteigerung. -/
  | anderes
  deriving DecidableEq, Repr

/-- Umstände, an die die Rechtsprechung die Zulässigkeit eines Mittels knüpft. -/
structure Umstaende374 where
  /-- Ein Pfandrecht oder eine Vormerkung reicht zur Sicherung nicht aus. -/
  pfandrechtReichtNicht : Wertung
  /-- Die zu sichernde Forderung lautet auf fremde Währung (echte Fremdwährungsforderung). -/
  fremdwaehrung : Bool
  deriving DecidableEq, Repr

/-- **§ 374 Abs 1 (je Sicht):** Kann dieses Mittel bewilligt werden? ‚nur‘ schließt jedes andere aus; die genannten Mittel `besteht`. Die Zwangsverwaltung mit Ausnahme von Unternehmen und Gesellschaftsanteilen; ob ein Gesellschaftsverhältnis darunter fällt, sagt der Text nicht: offen. Die Überweisung nur zur Einziehung, nur bei gepfändeter Forderung und nur, wenn mit der Verzögerung eine Gefährdung der Einbringlichkeit oder der Verlust von Regressrechten verbunden wäre. Nach der **Rechtsprechung** genügt auch ein drohender Ablauf von Verjährungs- oder Ausschlussfristen (OGH RS0118835), die Zwangsverwaltung setzt voraus, dass ein Pfandrecht nicht ausreicht (OGH RS0004895), und für eine echte Fremdwährungsforderung gibt es keine Vormerkung (OGH RS0002554).
    * @key p374/abs1 -/
def mittel374 (s : Sicht5b) (u : Umstaende374) : Mittel374 → Ausgang
  | .pfaendungBeweglich => .besteht
  | .vormerkungPfandrecht => if s = .rechtsprechung && u.fremdwaehrung then .ausgeschlossen else .besteht
  | .zwangsverwaltung g =>
    match g with
    | .unternehmen => .ausgeschlossen
    | .gesellschaftsanteil => .ausgeschlossen
    | .gesellschaftsverhaeltnis => .offen
    | _ =>
      match s with
      | .wortlaut => .besteht
      | .rechtsprechung => folgeNicht374 u.pfandrechtReichtNicht
  | .ueberweisung art gepfaendet gefaehrdet regress frist =>
    if art = .anZahlungsStatt || !gepfaendet then .ausgeschlossen
    else
      let gefahr := Wertung.oder gefaehrdet regress
      let gefahr := match s with
        | .wortlaut => gefahr
        | .rechtsprechung => Wertung.oder gefahr frist
      folgeNicht374 gefahr
  | .anderes => .ausgeschlossen
where
  /-- Eine notwendige Voraussetzung eines Mittels: erfüllt `besteht`, nicht erfüllt `ausgeschlossen`. -/
  folgeNicht374 : Wertung → Ausgang
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **§ 374 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p374/abs1 -/
def mittelBeide374 (u : Umstaende374) (m : Mittel374) : Ausgang :=
  beide5b (mittel374 .wortlaut u m) (mittel374 .rechtsprechung u m)

/-- **§ 374 (Zwangsverwaltung, Behauptung, je Sicht):** Muss der betreibende Gläubiger behaupten, dass der Sicherungszweck durch Pfandrechtsvormerkung nicht erreicht werden kann? Bei der Zwangsverwaltung einer Liegenschaft über `Saeumnis55a.behauptung374_55a` (OGH RS0126778: ja, außer das Verbot ist aus dem Grundbuch bekannt); für andere Mittel und Gegenstände nicht geregelt.
    * @key p374/abs1 -/
def behauptung374 (s : Sicht5b) (m : Mittel374) (verbotAusGrundbuchBekannt : Wertung) : Ausgang :=
  match m with
  | .zwangsverwaltung .liegenschaft => Saeumnis55a.behauptung374_55a s verbotAusGrundbuchBekannt
  | _ => .nichtGeregelt

/-- **§ 374 (Vollzug der Vormerkung, je Sicht):** Hindert ein eingetragenes Belastungs- und Veräußerungsverbot den Vollzug der bewilligten Vormerkung? Der **Wortlaut** sagt nichts; nach der **Rechtsprechung** ja (OGH RS0110893): der Vollzug ist `ausgeschlossen`.
    * @key p374/abs1 -/
def vollzugVormerkung374 (s : Sicht5b) (verbotEingetragen : Bool) : Ausgang :=
  if s = .rechtsprechung && verbotEingetragen then .ausgeschlossen else .nichtGeregelt

/-- **§ 374 (falsch gewähltes Mittel, je Sicht):** Ist statt des beantragten Mittels das richtige zu bewilligen? Nach der **Rechtsprechung** (OGH RS0004712), wenn die Exekution zur Sicherstellung beantragt ist, die Voraussetzungen vorliegen (Wertung), das beantragte Mittel nach `mittel374` nicht zulässig ist und das andere zulässig ist (Pflicht, `besteht`; das Mehrbegehren ist abzuweisen); ohne Antrag `ausgeschlossen`. Der **Wortlaut** sagt nichts.
    * @key p374/abs1 -/
def umdeutung374 (s : Sicht5b) (u : Umstaende374) (antrag : Bool) (voraussetzungen : Wertung) (beantragt richtig : Mittel374) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    if !antrag then .ausgeschlossen
    else if mittel374 s u beantragt = .ausgeschlossen && mittel374 s u richtig = .besteht then
      folgeWenn voraussetzungen
    else .nichtGeregelt

/-- **§ 374 Abs 2 (je Sicht):** Können mehrere dieser Mittel gleichzeitig bewilligt werden? Eine leere Liste ist unmöglich (none); ein einzelnes Mittel wie `mittel374`. Ist eines ausgeschlossen, ist es die Bewilligung aller nicht. Sonst bei mehreren nur, soweit es ‚zur Beschaffung hinreichender Sicherung notwendig erscheint‘ (Wertung): ja und alle zulässig `besteht`; nein ‚nicht geregelt‘ (‚Sofern‘ ohne ‚nur‘); sonst offen.
    * @key p374/abs2 -/
def mehrere374 (s : Sicht5b) (u : Umstaende374) (notwendig : Wertung) (l : List Mittel374) : Option Ausgang :=
  match l with
  | [] => none
  | [m] => some (mittel374 s u m)
  | _ =>
    let a := l.map (mittel374 s u)
    some <|
      if a.contains .ausgeschlossen then .ausgeschlossen
      else match notwendig with
        | .nein => .nichtGeregelt
        | .ja => if a.all (· == .besteht) then .besteht else .offen
        | .offen => .offen

/-- **§ 374 Abs 3:** Sind die Beträge, die auf die zu sichernde Forderung (oder die einzelne Unterhaltsrate) entfallen, in gerichtlicher Verwahrung zu behalten? Nur bei Zwangsverwaltung und Einziehung (sonst nicht geregelt). Solange weder die Vollstreckbarkeit eingetreten noch die Sicherungsexekution aufgehoben ist: `besteht` (Pflicht); sonst `ausgeschlossen` (keine Pflicht mehr).
    * @key p374/abs3 -/
def verwahrung374 (m : Mittel374) (vollstreckbar : Wertung) (aufgehoben : Bool) : Ausgang :=
  match m with
  | .zwangsverwaltung _ => pflicht
  | .ueberweisung .. => pflicht
  | _ => .nichtGeregelt
where
  /-- Die Pflicht zur Verwahrung. -/
  pflicht : Ausgang :=
    if aufgehoben then .ausgeschlossen
    else match vollstreckbar with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen

/-! ## Zuständigkeit zur Bewilligung (§ 375 Abs 1) -/

/-- Die Grundlage der Exekution zur Sicherstellung, wie § 375 Abs 1 sie nennt. -/
inductive Grund375 where
  /-- § 370; ob der Titel in einer Rechtsangelegenheit der freiwilligen Gerichtsbarkeit erging. -/
  | p370 (ausserstreit : Bool)
  /-- § 371; alle Titel der Ziffern stammen aus dem Zivil- oder Strafprozess. -/
  | p371 (z : Ziffer371)
  /-- § 371a: Endurteile, also Zivilprozess. -/
  | p371a
  /-- § 372; ob der Titel in einer Rechtsangelegenheit der freiwilligen Gerichtsbarkeit erging (etwa Unterhalt eines Kindes). -/
  | p372 (ausserstreit : Bool)
  /-- § 373 ist in § 375 Abs 1 nicht genannt. -/
  | p373
  deriving DecidableEq, Repr

/-- Das angerufene Gericht. -/
inductive Gericht375 where
  /-- Prozessgericht erster Instanz. -/
  | prozessgericht
  /-- Gericht, bei dem die Rechtsangelegenheit der freiwilligen Gerichtsbarkeit in erster Instanz anhängig war. -/
  | ausserstreitgericht
  | exekutionsgericht
  | anderes
  deriving DecidableEq, Repr

/-- Was dem Antrag beim Exekutionsgericht angeschlossen ist. -/
structure Beilagen375 where
  /-- Eine Ausfertigung der Entscheidung oder Verfügung. -/
  ausfertigung : Bool
  /-- Die Amtsbestätigung über die Erhebung des Rechtsbehelfs oder die Anbringung des Wiedereinsetzungsantrags. -/
  amtsbestaetigung : Bool
  /-- Eine Bestätigung des Titelgerichts über die Zustellung. -/
  zustellbestaetigung : Bool
  deriving DecidableEq, Repr

/-- **§ 375 Abs 1 Satz 2 (Beilagen, je Sicht):** Sind die Beilagen vollständig? Stets eine Ausfertigung; die Amtsbestätigung bei den Fällen, die der Klammerausdruck nennt (§ 371 Z 1, § 371a: Erhebung von Berufung, Revision oder Widerspruch; § 371 Z 3: Anbringung des Wiedereinsetzungsantrags). Nach der **Rechtsprechung** trotz der unvollständigen Fassung beim Zahlungsauftrag (§ 371 Z 2) auch eine Bestätigung über die Zustellung (OGH RS0013530).
    * @key p375/abs1/satz2 -/
def beilagen375 (s : Sicht5b) (g : Grund375) (b : Beilagen375) : Bool :=
  let amt := match g with
    | .p371 .z1 => true
    | .p371 .z3 => true
    | .p371a => true
    | _ => false
  let zustellung := s = .rechtsprechung && g = .p371 .z2
  b.ausfertigung && (!amt || b.amtsbestaetigung) && (!zustellung || b.zustellbestaetigung)

/-- **§ 375 Abs 1 (je Sicht):** Ist das Gericht zur Bewilligung zuständig? In den Fällen der §§ 370, 371 Z 1 bis 3, 371a und 372 das Prozessgericht erster Instanz, bei einer Rechtsangelegenheit der freiwilligen Gerichtsbarkeit (nur bei §§ 370 und 372 möglich, Tatsache in `Grund375`) das Gericht, bei dem sie anhängig war; beim Exekutionsgericht nur mit den Beilagen (`beilagen375`, sonst `ausgeschlossen`: Satz 2 gibt es nur dann); bei § 371 Z 4 das Exekutionsgericht. Alle anderen Gerichte `ausgeschlossen`. § 373 ist nicht genannt: ‚nicht geregelt‘ (Lücke, nicht gefüllt).
    * @key p375/abs1/satz1
    * @key p375/abs1/satz2 -/
def zustaendig375 (s : Sicht5b) (g : Grund375) (b : Beilagen375) (c : Gericht375) : Ausgang :=
  let ausserstreit := match g with
    | .p370 a => a
    | .p372 a => a
    | _ => false
  match g with
  | .p373 => .nichtGeregelt
  | .p371 .z4 => if c = .exekutionsgericht then .besteht else .ausgeschlossen
  | _ =>
    match c with
    | .prozessgericht => if ausserstreit then .ausgeschlossen else .besteht
    | .ausserstreitgericht => if ausserstreit then .besteht else .ausgeschlossen
    | .exekutionsgericht => if beilagen375 s g b then .besteht else .ausgeschlossen
    | .anderes => .ausgeschlossen

/-- **§ 375 Abs 1 mit §§ 4 und 5b (örtliches Exekutionsgericht):** Ist das Bezirksgericht `gericht` das örtlich zuständige Exekutionsgericht für das Mittel? Bei der Vormerkung und der Zwangsverwaltung einer Liegenschaft das Gericht nach `Zustaendigkeit5b.gerichte5b` (Bewilligung: das Buchgericht); bei der Pfändung beweglicher Sachen und der Überweisung nach `Zustaendigkeit3.oertlichZustaendig4`; für die übrigen Mittel hier nicht geregelt. Die Wahlmöglichkeiten der §§ 5 und 5a sind nicht gerechnet.
    * @key p375/abs1/satz2 -/
def exekutionsgerichtOrt375 (m : Mittel374) (u : Unbeweglich5b) (verpflichteter : Gerichtsstandslage) (v : Vermoegen4)
    (gericht : Nat) : Ausgang :=
  match m with
  | .vormerkungPfandrecht => buch
  | .zwangsverwaltung .liegenschaft => buch
  | .pfaendungBeweglich => beweglich
  | .ueberweisung .. => beweglich
  | _ => .nichtGeregelt
where
  /-- Liegenschaft: das Buchgericht. -/
  buch : Ausgang := if (gerichte5b u).bewilligung = gericht then .besteht else .ausgeschlossen
  /-- Bewegliches Vermögen. -/
  beweglich : Ausgang := oertlichZustaendig4 .geldforderungBeweglichesVermoegen .nein verpflichteter v gericht

/-! ## Inhalt des bewilligenden Beschlusses (§ 375 Abs 2) -/

/-- Womit der Beschluss den Zeitraum der Sicherung bezeichnet. -/
inductive Zeitraum375 where
  /-- Nur ein Kalendertag, mit dem die Sicherung endet. -/
  | kalendertag (tag : KalenderTag)
  /-- Hinweis auf den Umstand, von dem die Vollstreckbarkeit abhängt; wann er eingetreten ist (none: noch nicht). -/
  | umstand (eingetreten : Option KalenderTag)
  /-- Umstand und äußerster Kalendertag. -/
  | beides (tag : KalenderTag) (eingetreten : Option KalenderTag)
  /-- Kein Zeitraum angegeben. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 375 Abs 2 Satz 1 (je Sicht):** Gibt der Beschluss an, was er angeben muss? Den zu sichernden Betrag samt Nebengebühren und ‚durch Hinweisung auf den Umstand‘ den Zeitraum. Ein bloßer Kalendertag genügt nach dem **Wortlaut** nicht, nach der **Rechtsprechung** schon (OGH RS0004925, RS0004907); eine genaue Umschreibung aller Fälle ist nicht nötig (OGH RS0004932).
    * @key p375/abs2/satz1 -/
def beschluss375 (s : Sicht5b) (betrag nebengebuehren : Bool) (z : Zeitraum375) : Wertung :=
  let zeit := match z with
    | .kalendertag _ => s = .rechtsprechung
    | .umstand _ => true
    | .beides _ _ => true
    | .keiner => false
  Wertung.ofBool (betrag && nebengebuehren && zeit)

/-- **§ 375 Abs 2 Satz 1 (Ende des Zeitraums):** Der Tag, mit dem der Zeitraum abläuft: der Kalendertag, der Eintritt des Umstands oder der frühere der beiden (OGH RS0004925: äußerster Endpunkt, falls das Ereignis nicht früher eintritt). none: noch nicht bestimmt.
    * @key p375/abs2/satz1 -/
def ablauf375 : Zeitraum375 → Option KalenderTag
  | .kalendertag t => some t
  | .umstand o => o
  | .beides t none => some t
  | .beides t (some e) => some (if e.val.toTag < t.val.toTag then e else t)
  | .keiner => none

/-- Die Normen, deren Anwendung § 375 Abs 2 Satz 2 betrifft. -/
inductive Norm375 where
  | p54b
  | p54c
  | p54d
  | p54e
  | p63a
  | andere
  deriving DecidableEq, Repr

/-- **§ 375 Abs 2 Satz 2:** Ist die Norm auf die Exekution zur Sicherstellung anzuwenden? ‚§§ 54b bis 54e sowie 63a sind nicht anzuwenden‘: `ausgeschlossen`; über andere sagt Satz 2 nichts. (Bis 30. Juni 2021: ‚§§ 54b bis 54f‘.)
    * @key p375/abs2/satz2 -/
def anwendbar375 : Norm375 → Ausgang
  | .andere => .nichtGeregelt
  | _ => .ausgeschlossen

/-! ## Unterbleiben, Aufhebung, Kosten und Schaden (§ 376) -/

/-- Verzinsung der zu sichernden Forderung. -/
inductive Zins376 where
  /-- Unverzinslich. -/
  | unverzinslich
  /-- Verzinslich; die Zinsen für die ganze Zeit der bewilligten Sicherung in Cent (none: nicht bestimmbar, etwa weil der Zeitraum an einem Ereignis hängt). -/
  | verzinslich (ganzeZeit : Option Nat)
  deriving DecidableEq, Repr

/-- **§ 376 Abs 1 Z 2 (Erlag, Cent):** Genügt der gerichtliche Erlag? Der Betrag der zu sichernden Forderung samt Nebengebühren, ‚bei verzinslichen Forderungen … auch die Zinsen für die ganze Zeit‘. Sind die Zinsen nicht bestimmbar und reicht der Erlag für Forderung und Nebengebühren, offen. Eine Forderung von null: none.
    * @key p376/abs1/z2 -/
def erlag376 (erlag forderung nebengebuehren : Nat) (zins : Zins376) : Option Wertung :=
  if forderung = 0 then none
  else
    let grund := forderung + nebengebuehren
    some <| match zins with
    | .unverzinslich => Wertung.ofBool (grund ≤ erlag)
    | .verzinslich (some z) => Wertung.ofBool (grund + z ≤ erlag)
    | .verzinslich none => if grund ≤ erlag then .offen else .nein

/-- Ein Grund des § 376 Abs 1 mit den Tatsachen, die er verlangt. -/
inductive Grund376 where
  /-- Z 1: Glaubhaft gemacht, dass die Forderung schon zur Zeit der Bewilligung berichtigt oder hinlänglich sichergestellt war. -/
  | z1 (glaubhaft : Wertung)
  /-- Z 2: derzeit berichtigt oder hinlänglich sichergestellt, ‚insbesondere‘ durch Erlag (Cent). -/
  | z2 (glaubhaft : Wertung) (erlag forderung nebengebuehren : Nat) (zins : Zins376)
  /-- Z 3: Forderung aberkannt oder ihre Erlöschung festgestellt. -/
  | z3 (aberkannt erloschen : Feststellung373)
  /-- Z 4: Stand des Wiedereinsetzungsgesuchs; die Ziffer, unter der bewilligt wurde. -/
  | z4 (ziffer : Ziffer371) (wiedereinsetzung : Feststellung373)
  deriving DecidableEq, Repr

/-- **§ 376 Abs 1 Z 1 bis 4:** Liegt der Grund vor? Z 3 und Z 4 verlangen Rechtskraft; Z 4 nur im Fall des § 371 Z 3. Bei Z 2 genügt der Erlag (`erlag376`) oder die glaubhaft gemachte Sicherung anderer Art. Unmögliche Eingaben (Forderung von null): none.
    * @key p376/abs1/z1
    * @key p376/abs1/z2
    * @key p376/abs1/z3
    * @key p376/abs1/z4 -/
def erfuellt376 : Grund376 → Option Wertung
  | .z1 g => some g
  | .z2 g e f n z => (erlag376 e f n z).map (Wertung.oder g)
  | .z3 a e => some (Wertung.ofBool (a = .rechtskraeftig || e = .rechtskraeftig))
  | .z4 z w => some (Wertung.ofBool (z = .z3 && w = .rechtskraeftig))

/-- **§ 376 Abs 1 Satz 1 (Unterbleiben):** Hat die Vollziehung zu unterbleiben? ‚auf Antrag‘; bei vorliegendem Grund `besteht`, ohne Antrag `ausgeschlossen`, ohne Grund ‚nicht geregelt‘.
    * @key p376/abs1/satz1 -/
def unterbleibt376 (antrag : Bool) (g : Grund376) : Option Ausgang :=
  (erfuellt376 g).map fun w =>
    if !antrag then .ausgeschlossen
    else match w with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- **§ 376 Abs 1 Satz 1 (Aufhebung):** Sind die bereits vollzogenen Exekutionshandlungen aufzuheben? Wie `unterbleibt376`, aber nur, wenn schon vollzogen ist (sonst ‚nicht geregelt‘).
    * @key p376/abs1/satz1 -/
def aufhebung376 (antrag vollzogen : Bool) (g : Grund376) : Option Ausgang :=
  (unterbleibt376 antrag g).map fun a => if vollzogen then a else .nichtGeregelt

/-- Gehört der Grund zu den ‚unter Z 1, 3 und 4 bezeichneten Fällen‘ des § 376 Abs 2? Z 2 nicht.
    * Baustein für § 376 Abs 2 und § 377 Abs 4. -/
def inAbs2_376 : Grund376 → Bool
  | .z2 .. => false
  | _ => true

/-- **§ 376 Abs 2 Satz 1 (Kosten):** Hat der betreibende Gläubiger alle durch Bewilligung, Vollzug und Wiederaufhebung entstandenen Kosten zu tragen? In den Fällen Z 1, 3 und 4 bei vorliegendem Grund `besteht`; bei Z 2 nicht geregelt. Satz 2 betrifft die Kosten nicht. Unmögliche Eingaben: none.
    * @key p376/abs2/satz1 -/
def kosten376 (g : Grund376) : Option Ausgang :=
  (erfuellt376 g).map fun w =>
    if inAbs2_376 g then
      match w with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen
    else .nichtGeregelt

/-- **§ 376 Abs 2 (Schadenersatz):** Hat der betreibende Gläubiger den verursachten Schaden zu ersetzen? In den Fällen Z 1, 3 und 4 bei vorliegendem Grund und verursachtem Schaden `besteht`. Satz 2: Ist auf Grund eines Versäumungsurteils bewilligt, gegen das Widerspruch erhoben ist (Tatsache), und fällt dem Gläubiger bei Einleitung und Fortsetzung keine grobe Fahrlässigkeit zur Last, `ausgeschlossen`; grobe Fahrlässigkeit bei einem der beiden lässt es bei Satz 1. Unmögliche Eingaben: none, auch ein Versäumungsurteil im Fall der Z 4 (dort ist der Titel ein bedingter Zahlungsbefehl, § 371 Z 3).
    * @key p376/abs2/satz1
    * @key p376/abs2/satz2 -/
def schaden376 (g : Grund376) (verursacht : Wertung) (versaeumungMitWiderspruch : Bool)
    (grobBeiEinleitung grobBeiFortsetzung : Wertung) : Option Ausgang :=
  let zahlungsbefehl := match g with
    | .z4 .z3 _ => true
    | _ => false
  if zahlungsbefehl && versaeumungMitWiderspruch then none
  else (erfuellt376 g).map fun w =>
    if inAbs2_376 g then
      let basis : Ausgang := match Wertung.und w verursacht with
        | .ja => .besteht
        | .nein => .nichtGeregelt
        | .offen => .offen
      if versaeumungMitWiderspruch then
        ausschlussUeber44 (Wertung.nicht (Wertung.oder grobBeiEinleitung grobBeiFortsetzung)) basis
      else basis
    else .nichtGeregelt

/-! ## Einschränkung, Ablauf, Zuständigkeit, Sicherheit (§ 377) -/

/-- **§ 377 Abs 1:** Ist eine verhältnismäßige Einschränkung anzuordnen? Auf Antrag des Verpflichteten, wenn er bescheinigt (Wertung), dass in weiterem Umfang (Cent) bewilligt oder vollzogen wurde, als zur vollständigen Sicherstellung der Forderung samt Nebengebühren notwendig ist: `besteht` (Pflicht; das Maß bleibt Ermessen). Ohne Antrag `ausgeschlossen`; sonst nicht geregelt. Forderung von null: none.
    * @key p377/abs1 -/
def einschraenkung377 (antrag : Bool) (bescheinigt : Wertung) (umfang forderung nebengebuehren : Nat) : Option Ausgang :=
  if forderung = 0 then none
  else some <|
    if !antrag then .ausgeschlossen
    else match Wertung.und bescheinigt (Wertung.ofBool (forderung + nebengebuehren < umfang)) with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- **§ 377 Abs 1 mit OGH RS0004789 (Reihenfolge, je Sicht):** Kann die Vormerkung auf einer Liegenschaft aufgehoben werden, solange Pfandrechte an beweglichen Sachen bestehen? Der **Wortlaut** nennt keine Reihenfolge; die **Rechtsprechung** beginnt ‚in der Regel‘ mit den beweglichen Sachen: offen (keine starre Sperre). Sonst nicht geregelt.
    * @key p377/abs1 -/
def reihenfolge377 (s : Sicht5b) (m : Mittel374) (mobiliarpfandrechte : Bool) : Ausgang :=
  if s = .rechtsprechung && m = .vormerkungPfandrecht && mobiliarpfandrechte then .offen else .nichtGeregelt

/-- **§ 377 Abs 2 (mit § 375 Abs 2):** Sind die vollzogenen Exekutionshandlungen auf Antrag aufzuheben, weil der Zeitraum (`ablauf375`) abgelaufen ist? Am letzten Tag läuft er noch; danach, wenn vollzogen ist und die Vollstreckbarkeit bis dahin nicht eingetreten ist: auf Antrag `besteht`, ohne Antrag `ausgeschlossen`. Vorher, ohne Vollzug oder bei rechtzeitiger Vollstreckbarkeit nicht geregelt.
    * @key p377/abs2 -/
def aufhebungZeitraum377 (antrag vollzogen : Bool) (z : Zeitraum375) (vollstreckbarAm : Option KalenderTag) (tag : KalenderTag) :
    Ausgang :=
  match ablauf375 z with
  | none => .nichtGeregelt
  | some e =>
    if !vollzogen || tag.val.toTag ≤ e.val.toTag then .nichtGeregelt
    else match vollstreckbarAm with
      | some v => if v.val.toTag ≤ e.val.toTag then .nichtGeregelt else nach
      | none => nach
where
  /-- Nach Ablauf: auf Antrag aufzuheben. -/
  nach : Ausgang := if antrag then .besteht else .ausgeschlossen

/-- Die Anträge des § 377 Abs 3 und 4. -/
inductive Antrag377 where
  /-- Unterlassung des Vollzugs bewilligter Exekutionshandlungen. -/
  | unterlassung
  /-- Aufhebung. -/
  | aufhebung
  /-- Einschränkung. -/
  | einschraenkung
  /-- Ein anderer Antrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 377 Abs 3 Satz 1 (je Sicht):** Ist das Gericht für diesen Antrag zuständig? Vor Beginn des Vollzugs (`Vollzug16.begonnen16`, § 16 Abs 3) das nach § 375 zur Bewilligung berufene (`zustaendig375`, mit denselben Beilagen), ab dem Beginn das Exekutionsgericht. Über andere Anträge sagt Abs 3 nichts.
    * @key p377/abs3/satz1 -/
def zustaendig377 (s : Sicht5b) (a : Antrag377) (g : Grund375) (b : Beilagen375)
    (bewilligungsgericht vollzugsgericht : Nat) (auftrag einlangen antragstag : KalenderTag) (c : Gericht375) : Ausgang :=
  if a = .anderer then .nichtGeregelt
  else if Vollzug16.begonnen16 bewilligungsgericht vollzugsgericht auftrag einlangen antragstag then
    (if c = .exekutionsgericht then .besteht else .ausgeschlossen)
  else zustaendig375 s g b c

/-- **§ 377 Abs 3 Satz 2:** Muss der betreibende Gläubiger vor der Entscheidung einvernommen werden? Bei Unterlassung, Aufhebung und Einschränkung `besteht`; bei anderen Anträgen nicht geregelt.
    * @key p377/abs3/satz2 -/
def einvernehmung377 : Antrag377 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- **§ 377 Abs 4:** Darf die Sicherheit nach § 371a am Tag `tag` dem Gläubiger ausgefolgt werden? Betrifft die Stattgebung eines Antrags auf Unterlassung des Vollzugs oder auf Aufhebung ‚aus den im § 376 Abs. 1 Z 1 oder 3 bezeichneten Gründen‘. ‚erst nach Ablauf von 14 Tagen seit Eintritt der Rechtskraft‘: vorher (auch ohne Rechtskraft) `ausgeschlossen`, danach steht Abs 4 nicht entgegen (nicht geregelt). Fällt der 14. Tag auf einen freien Tag, ist bis zum nächsten Werktag nach § 126 Abs 2 ZPO offen, ob die Sperre noch gilt (`Fristart78.Art78.ungeklaert`). Andere Gründe (auch Z 4) und andere Anträge: nicht geregelt.
    * @key p377/abs4 -/
def ausfolgung377 (k : Fristkalender) (a : Antrag377) (g : Grund376) (rechtskraft : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  let grund := match g with
    | .z1 _ => true
    | .z3 _ _ => true
    | _ => false
  if (a = .unterlassung || a = .aufhebung) && grund then
    match rechtskraft with
    | none => .ausgeschlossen
    | some r => ausschlussWenn ((Fristart78.ende78 .ungeklaert k (r.val.toTag + 14)).rechtzeitig tag.val.toTag)
  else .nichtGeregelt

/-! ## Sätze -/

/-- Ein Pfandrecht reicht nicht aus, die Forderung lautet auf Euro. -/
def umstaendeEuro374 (w : Wertung) : Umstaende374 := ⟨w, false⟩

/-- **§ 374 Abs 1 (kein anderes Mittel):** Ein anderes Mittel, die Zwangsverwaltung eines Unternehmens oder eines Gesellschaftsanteils und die Überweisung an Zahlungs statt sind in jeder Sicht und bei allen Umständen ausgeschlossen. -/
theorem nur374_ausgeschlossen (s : Sicht5b) (u : Umstaende374) (p : Bool) (a b c : Wertung) :
    mittel374 s u .anderes = .ausgeschlossen ∧ mittel374 s u (.zwangsverwaltung .unternehmen) = .ausgeschlossen ∧
    mittel374 s u (.zwangsverwaltung .gesellschaftsanteil) = .ausgeschlossen ∧
    mittel374 s u (.ueberweisung .anZahlungsStatt p a b c) = .ausgeschlossen := by
  simp [mittel374]

/-- **§ 374 Abs 1 gegen § 341:** Was die Exekution zur Befriedigung bei einem Unternehmen zulässt (`Unternehmen341.art341`), lässt die zur Sicherstellung nicht zu. -/
theorem zwangsverwaltungUnternehmen374_gegen341 (s : Sicht5b) (u : Umstaende374) :
    Unternehmen341.art341 .zwangsverwaltung .unternehmen = .besteht ∧ mittel374 s u (.zwangsverwaltung .unternehmen) = .ausgeschlossen := by
  exact ⟨by decide, by simp [mittel374]⟩

/-- **§ 374 Abs 1 (Beispiele):** Pfändung und Vormerkung; Zwangsverwaltung einer Liegenschaft (nach der Rechtsprechung nur, wenn das Pfandrecht nicht reicht); Gesellschaftsverhältnis offen; Überweisung mit Pfändung und Gefahr, nach der Rechtsprechung auch bei drohendem Fristablauf. -/
theorem mittel374_beispiele :
    mittelBeide374 (umstaendeEuro374 .ja) .pfaendungBeweglich = .besteht ∧
    mittelBeide374 (umstaendeEuro374 .ja) .vormerkungPfandrecht = .besteht ∧
    mittel374 .wortlaut ⟨.ja, true⟩ .vormerkungPfandrecht = .besteht ∧
    mittel374 .rechtsprechung ⟨.ja, true⟩ .vormerkungPfandrecht = .ausgeschlossen ∧
    mittel374 .wortlaut (umstaendeEuro374 .nein) (.zwangsverwaltung .liegenschaft) = .besteht ∧
    mittel374 .rechtsprechung (umstaendeEuro374 .nein) (.zwangsverwaltung .liegenschaft) = .ausgeschlossen ∧
    mittel374 .rechtsprechung (umstaendeEuro374 .ja) (.zwangsverwaltung .sonstiges) = .besteht ∧
    mittel374 .rechtsprechung (umstaendeEuro374 .offen) (.zwangsverwaltung .liegenschaft) = .offen ∧
    mittel374 .wortlaut (umstaendeEuro374 .ja) (.zwangsverwaltung .gesellschaftsverhaeltnis) = .offen ∧
    mittel374 .wortlaut (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung true .ja .nein .nein) = .besteht ∧
    mittel374 .wortlaut (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung true .nein .ja .nein) = .besteht ∧
    mittel374 .wortlaut (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung false .ja .ja .ja) = .ausgeschlossen ∧
    mittel374 .wortlaut (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung true .nein .nein .ja) = .ausgeschlossen ∧
    mittel374 .rechtsprechung (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung true .nein .nein .ja) = .besteht ∧
    mittel374 .wortlaut (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung true .offen .nein .nein) = .offen ∧
    mittelBeide374 (umstaendeEuro374 .ja) (.ueberweisung .zurEinziehung true .nein .nein .ja) = .offen := by
  decide

/-- **§ 374 mit RS0126778, RS0110893 und RS0004712 (Behauptung, Vollzug, Umdeutung).** -/
theorem rechtsprechung374_beispiele :
    behauptung374 .rechtsprechung (.zwangsverwaltung .liegenschaft) .nein = .besteht ∧
    behauptung374 .rechtsprechung (.zwangsverwaltung .liegenschaft) .ja = .ausgeschlossen ∧
    behauptung374 .wortlaut (.zwangsverwaltung .liegenschaft) .nein = .nichtGeregelt ∧
    behauptung374 .rechtsprechung .vormerkungPfandrecht .nein = .nichtGeregelt ∧
    behauptung374 .rechtsprechung (.zwangsverwaltung .sonstiges) .nein = .nichtGeregelt ∧
    vollzugVormerkung374 .rechtsprechung true = .ausgeschlossen ∧ vollzugVormerkung374 .rechtsprechung false = .nichtGeregelt ∧
    vollzugVormerkung374 .wortlaut true = .nichtGeregelt ∧
    umdeutung374 .rechtsprechung (umstaendeEuro374 .ja) true .ja .anderes .vormerkungPfandrecht = .besteht ∧
    umdeutung374 .rechtsprechung (umstaendeEuro374 .ja) true .offen .anderes .vormerkungPfandrecht = .offen ∧
    umdeutung374 .rechtsprechung (umstaendeEuro374 .ja) false .ja .anderes .vormerkungPfandrecht = .ausgeschlossen ∧
    umdeutung374 .rechtsprechung (umstaendeEuro374 .ja) true .ja .pfaendungBeweglich .vormerkungPfandrecht = .nichtGeregelt ∧
    umdeutung374 .rechtsprechung (umstaendeEuro374 .ja) true .ja .anderes (.zwangsverwaltung .unternehmen) = .nichtGeregelt ∧
    umdeutung374 .wortlaut (umstaendeEuro374 .ja) true .ja .anderes .vormerkungPfandrecht = .nichtGeregelt := by
  decide

/-- **§ 374 Abs 2 (Beispiele):** leere Liste unmöglich; mehrere nur bei Notwendigkeit; ein ausgeschlossenes Mittel schließt die Häufung aus. -/
theorem mehrere374_beispiele :
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .ja [] = none ∧
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .nein [.pfaendungBeweglich] = some .besteht ∧
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .ja [.pfaendungBeweglich, .vormerkungPfandrecht] = some .besteht ∧
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .nein [.pfaendungBeweglich, .vormerkungPfandrecht] = some .nichtGeregelt ∧
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .offen [.pfaendungBeweglich, .vormerkungPfandrecht] = some .offen ∧
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .ja [.pfaendungBeweglich, .zwangsverwaltung .gesellschaftsverhaeltnis] = some .offen ∧
    mehrere374 .wortlaut (umstaendeEuro374 .ja) .nein [.anderes, .vormerkungPfandrecht] = some .ausgeschlossen := by
  decide

/-- **§ 374 Abs 3 (Beispiele):** Verwahrt wird bis zur Vollstreckbarkeit oder Aufhebung, nur bei Zwangsverwaltung und Einziehung. -/
theorem verwahrung374_beispiele :
    verwahrung374 (.zwangsverwaltung .liegenschaft) .nein false = .besteht ∧
    verwahrung374 (.ueberweisung .zurEinziehung true .ja .nein .nein) .nein false = .besteht ∧
    verwahrung374 (.zwangsverwaltung .liegenschaft) .ja false = .ausgeschlossen ∧
    verwahrung374 (.zwangsverwaltung .liegenschaft) .nein true = .ausgeschlossen ∧
    verwahrung374 (.zwangsverwaltung .liegenschaft) .offen false = .offen ∧
    verwahrung374 .pfaendungBeweglich .nein false = .nichtGeregelt := by
  decide

/-- **§ 375 Abs 1 (Beilagen):** Die Amtsbestätigung bei § 371 Z 1, Z 3 und § 371a; die Zustellbestätigung nach RS0013530 beim Zahlungsauftrag. -/
theorem beilagen375_beispiele :
    beilagen375 .wortlaut (.p371 .z1) ⟨true, false, false⟩ = false ∧ beilagen375 .wortlaut (.p371 .z3) ⟨true, false, false⟩ = false ∧
    beilagen375 .wortlaut .p371a ⟨true, false, false⟩ = false ∧ beilagen375 .wortlaut .p371a ⟨true, true, false⟩ = true ∧
    beilagen375 .wortlaut (.p370 false) ⟨true, false, false⟩ = true ∧ beilagen375 .wortlaut (.p372 false) ⟨true, false, false⟩ = true ∧
    beilagen375 .wortlaut (.p371 .z2) ⟨true, false, false⟩ = true ∧
    beilagen375 .rechtsprechung (.p371 .z2) ⟨true, false, false⟩ = false ∧
    beilagen375 .rechtsprechung (.p371 .z2) ⟨true, false, true⟩ = true ∧
    beilagen375 .rechtsprechung (.p370 false) ⟨true, false, false⟩ = true ∧
    beilagen375 .wortlaut (.p370 false) ⟨false, true, true⟩ = false := by
  decide

/-- **§ 375 Abs 1 (Zuständigkeit):** Prozess- oder Außerstreitgericht, Exekutionsgericht nur mit Beilagen; bei § 371 Z 4 das Exekutionsgericht allein; § 373 ist nicht genannt. -/
theorem zustaendig375_beispiele :
    zustaendig375 .wortlaut (.p370 false) ⟨false, false, false⟩ .prozessgericht = .besteht ∧
    zustaendig375 .wortlaut (.p370 false) ⟨false, false, false⟩ .ausserstreitgericht = .ausgeschlossen ∧
    zustaendig375 .wortlaut (.p370 true) ⟨false, false, false⟩ .ausserstreitgericht = .besteht ∧
    zustaendig375 .wortlaut (.p370 true) ⟨false, false, false⟩ .prozessgericht = .ausgeschlossen ∧
    zustaendig375 .wortlaut .p371a ⟨false, false, false⟩ .prozessgericht = .besteht ∧
    zustaendig375 .wortlaut .p371a ⟨true, true, false⟩ .exekutionsgericht = .besteht ∧
    zustaendig375 .wortlaut .p371a ⟨true, false, false⟩ .exekutionsgericht = .ausgeschlossen ∧
    zustaendig375 .wortlaut (.p371 .z4) ⟨false, false, false⟩ .exekutionsgericht = .besteht ∧
    zustaendig375 .wortlaut (.p371 .z4) ⟨true, true, true⟩ .prozessgericht = .ausgeschlossen ∧
    zustaendig375 .wortlaut (.p372 false) ⟨true, true, true⟩ .anderes = .ausgeschlossen ∧
    zustaendig375 .wortlaut (.p372 true) ⟨false, false, false⟩ .ausserstreitgericht = .besteht ∧
    zustaendig375 .wortlaut .p373 ⟨true, true, true⟩ .prozessgericht = .nichtGeregelt := by
  decide

/-- **§ 375 Abs 1 mit §§ 4 und 5b:** Bei der Vormerkung das Buchgericht (vgl. RS0128861), bei der Pfändung beweglicher Sachen die Gerichte nach § 4. -/
theorem exekutionsgerichtOrt375_beispiele :
    exekutionsgerichtOrt375 .vormerkungPfandrecht (.buecherlich 3 4) {} (.sache 9) 3 = .besteht ∧
    exekutionsgerichtOrt375 .vormerkungPfandrecht (.buecherlich 3 4) {} (.sache 9) 4 = .ausgeschlossen ∧
    exekutionsgerichtOrt375 (.zwangsverwaltung .liegenschaft) (.buecherlich 3 4) {} (.sache 9) 3 = .besteht ∧
    exekutionsgerichtOrt375 .pfaendungBeweglich (.buecherlich 3 4) {} (.sache 9) 9 = .besteht ∧
    exekutionsgerichtOrt375 (.ueberweisung .zurEinziehung true .ja .nein .nein) (.buecherlich 3 4) {} (.sache 9) 9 = .besteht ∧
    exekutionsgerichtOrt375 .anderes (.buecherlich 3 4) {} (.sache 9) 3 = .nichtGeregelt := by
  decide

/-- **§ 375 Abs 2 (Beschluss und Ablauf):** Betrag, Nebengebühren und Umstand; der bloße Kalendertag nur nach der Rechtsprechung; der frühere von Umstand und Kalendertag. -/
theorem beschluss375_beispiele :
    beschluss375 .wortlaut true true (.umstand none) = .ja ∧ beschluss375 .wortlaut false true (.umstand none) = .nein ∧
    beschluss375 .wortlaut true false (.umstand none) = .nein ∧ beschluss375 .wortlaut true true (.kalendertag (kt 2027 1 1)) = .nein ∧
    beschluss375 .rechtsprechung true true (.kalendertag (kt 2027 1 1)) = .ja ∧
    beschluss375 .wortlaut true true (.beides (kt 2027 1 1) none) = .ja ∧
    beschluss375 .rechtsprechung true true .keiner = .nein ∧
    ablauf375 (.kalendertag (kt 2027 1 1)) = some (kt 2027 1 1) ∧ ablauf375 (.umstand none) = none ∧
    ablauf375 (.umstand (some (kt 2026 5 5))) = some (kt 2026 5 5) ∧
    ablauf375 (.beides (kt 2027 1 1) none) = some (kt 2027 1 1) ∧
    ablauf375 (.beides (kt 2027 1 1) (some (kt 2026 5 5))) = some (kt 2026 5 5) ∧
    ablauf375 (.beides (kt 2027 1 1) (some (kt 2028 5 5))) = some (kt 2027 1 1) ∧ ablauf375 .keiner = none := by
  decide

/-- **§ 375 Abs 2 Satz 2:** Die fünf Normen sind ausgeschlossen, andere nicht geregelt. -/
theorem anwendbar375_beispiele :
    anwendbar375 .p54b = .ausgeschlossen ∧ anwendbar375 .p54c = .ausgeschlossen ∧ anwendbar375 .p54d = .ausgeschlossen ∧
    anwendbar375 .p54e = .ausgeschlossen ∧ anwendbar375 .p63a = .ausgeschlossen ∧ anwendbar375 .andere = .nichtGeregelt := by
  decide

/-- **§ 376 Abs 1 Z 2 (Erlag):** Forderung samt Nebengebühren, bei Verzinsung samt Zinsen der ganzen Zeit. -/
theorem erlag376_beispiele :
    erlag376 1100 1000 100 .unverzinslich = some .ja ∧ erlag376 1099 1000 100 .unverzinslich = some .nein ∧
    erlag376 1100 1000 100 (.verzinslich (some 50)) = some .nein ∧ erlag376 1150 1000 100 (.verzinslich (some 50)) = some .ja ∧
    erlag376 1100 1000 100 (.verzinslich none) = some .offen ∧ erlag376 1099 1000 100 (.verzinslich none) = some .nein ∧
    erlag376 0 0 0 .unverzinslich = none := by
  decide

/-- **§ 376 Abs 1 (Gründe):** je ein Fall; Z 3 und Z 4 erst mit Rechtskraft; Z 4 nur bei § 371 Z 3. -/
theorem erfuellt376_beispiele :
    erfuellt376 (.z1 .ja) = some .ja ∧ erfuellt376 (.z1 .nein) = some .nein ∧
    erfuellt376 (.z2 .nein 1100 1000 100 .unverzinslich) = some .ja ∧
    erfuellt376 (.z2 .ja 0 1000 100 .unverzinslich) = some .ja ∧
    erfuellt376 (.z2 .nein 0 1000 100 .unverzinslich) = some .nein ∧ erfuellt376 (.z2 .ja 0 0 0 .unverzinslich) = none ∧
    erfuellt376 (.z3 .rechtskraeftig .keine) = some .ja ∧ erfuellt376 (.z3 .keine .rechtskraeftig) = some .ja ∧
    erfuellt376 (.z3 .nichtRechtskraeftig .keine) = some .nein ∧
    erfuellt376 (.z4 .z3 .rechtskraeftig) = some .ja ∧ erfuellt376 (.z4 .z1 .rechtskraeftig) = some .nein ∧
    erfuellt376 (.z4 .z3 .nichtRechtskraeftig) = some .nein := by
  decide

/-- **§ 376 Abs 1 (auf Antrag):** Ohne Antrag ist das Unterbleiben für jeden Grund ausgeschlossen. -/
theorem ohneAntrag376_ausgeschlossen (g : Grund376) (a : Ausgang) (h : unterbleibt376 false g = some a) : a = .ausgeschlossen := by
  simp only [unterbleibt376, Option.map_eq_some_iff] at h
  obtain ⟨w, _, rfl⟩ := h
  rfl

/-- **§ 376 Abs 1 (Beispiele):** Unterbleiben und Aufhebung. -/
theorem unterbleibt376_beispiele :
    unterbleibt376 true (.z1 .ja) = some .besteht ∧ unterbleibt376 true (.z1 .nein) = some .nichtGeregelt ∧
    unterbleibt376 true (.z1 .offen) = some .offen ∧ unterbleibt376 false (.z1 .ja) = some .ausgeschlossen ∧
    aufhebung376 true true (.z1 .ja) = some .besteht ∧ aufhebung376 true false (.z1 .ja) = some .nichtGeregelt ∧
    aufhebung376 false true (.z1 .ja) = some .ausgeschlossen ∧
    unterbleibt376 true (.z2 .ja 0 0 0 .unverzinslich) = none := by
  decide

/-- **§ 376 Abs 2 Satz 1 (Z 2 ausgenommen):** Im Fall der Z 2 regelt Abs 2 weder Kosten noch Schaden, wie immer der Grund steht. -/
theorem z2Kosten376_nichtGeregelt (w : Wertung) (e f n : Nat) (z : Zins376) (v : Wertung) (m : Bool) (ge gf : Wertung)
    (a b : Ausgang) (hk : kosten376 (.z2 w e f n z) = some a) (hs : schaden376 (.z2 w e f n z) v m ge gf = some b) :
    a = .nichtGeregelt ∧ b = .nichtGeregelt := by
  simp only [kosten376, schaden376, inAbs2_376, Bool.false_and, Bool.false_eq_true, ite_false, Option.map_eq_some_iff] at hk hs
  obtain ⟨x, _, rfl⟩ := hk
  obtain ⟨y, _, rfl⟩ := hs
  exact ⟨rfl, rfl⟩

/-- **§ 376 Abs 2 (Beispiele):** Kosten auch beim Versäumungsurteil ohne grobe Fahrlässigkeit, Schadenersatz dann nicht; ohne Schaden kein Ersatz. -/
theorem schaden376_beispiele :
    kosten376 (.z3 .rechtskraeftig .keine) = some .besteht ∧ kosten376 (.z1 .nein) = some .nichtGeregelt ∧
    kosten376 (.z1 .offen) = some .offen ∧
    schaden376 (.z1 .ja) .ja false .nein .nein = some .besteht ∧ schaden376 (.z1 .ja) .nein false .nein .nein = some .nichtGeregelt ∧
    schaden376 (.z1 .ja) .offen false .nein .nein = some .offen ∧
    schaden376 (.z3 .rechtskraeftig .keine) .ja true .nein .nein = some .ausgeschlossen ∧
    schaden376 (.z3 .rechtskraeftig .keine) .ja true .ja .nein = some .besteht ∧
    schaden376 (.z3 .rechtskraeftig .keine) .ja true .nein .ja = some .besteht ∧
    schaden376 (.z3 .rechtskraeftig .keine) .ja true .offen .nein = some .offen ∧
    schaden376 (.z1 .nein) .ja true .nein .nein = some .ausgeschlossen ∧
    schaden376 (.z1 .nein) .ja false .nein .nein = some .nichtGeregelt ∧
    schaden376 (.z4 .z3 .rechtskraeftig) .ja false .nein .nein = some .besteht ∧
    schaden376 (.z4 .z3 .rechtskraeftig) .ja true .nein .nein = none := by
  decide

/-- **§ 377 Abs 1 (Einschränkung):** nur bei Übersicherung und auf Antrag; Reihenfolge nach RS0004789. -/
theorem einschraenkung377_beispiele :
    einschraenkung377 true .ja 1200 1000 100 = some .besteht ∧ einschraenkung377 true .ja 1100 1000 100 = some .nichtGeregelt ∧
    einschraenkung377 true .offen 1200 1000 100 = some .offen ∧ einschraenkung377 false .ja 1200 1000 100 = some .ausgeschlossen ∧
    einschraenkung377 true .nein 1200 1000 100 = some .nichtGeregelt ∧ einschraenkung377 true .ja 1200 0 100 = none ∧
    reihenfolge377 .rechtsprechung .vormerkungPfandrecht true = .offen ∧
    reihenfolge377 .rechtsprechung .vormerkungPfandrecht false = .nichtGeregelt ∧
    reihenfolge377 .rechtsprechung .pfaendungBeweglich true = .nichtGeregelt ∧
    reihenfolge377 .wortlaut .vormerkungPfandrecht true = .nichtGeregelt := by
  decide

/-- **§ 377 Abs 2 (Ablauf):** am letzten Tag noch nicht; danach auf Antrag, wenn bis dahin nicht vollstreckbar. -/
theorem aufhebungZeitraum377_beispiele :
    aufhebungZeitraum377 true true (.kalendertag (kt 2026 5 5)) none (kt 2026 5 5) = .nichtGeregelt ∧
    aufhebungZeitraum377 true true (.kalendertag (kt 2026 5 5)) none (kt 2026 5 6) = .besteht ∧
    aufhebungZeitraum377 false true (.kalendertag (kt 2026 5 5)) none (kt 2026 5 6) = .ausgeschlossen ∧
    aufhebungZeitraum377 true false (.kalendertag (kt 2026 5 5)) none (kt 2026 5 6) = .nichtGeregelt ∧
    aufhebungZeitraum377 true true (.kalendertag (kt 2026 5 5)) (some (kt 2026 5 5)) (kt 2026 5 6) = .nichtGeregelt ∧
    aufhebungZeitraum377 true true (.kalendertag (kt 2026 5 5)) (some (kt 2026 5 6)) (kt 2026 5 7) = .besteht ∧
    aufhebungZeitraum377 true true (.umstand none) none (kt 2030 1 1) = .nichtGeregelt ∧
    aufhebungZeitraum377 true true (.umstand (some (kt 2026 5 5))) (some (kt 2026 5 5)) (kt 2026 5 6) = .nichtGeregelt := by
  decide

/-- **§ 377 Abs 3 (Zuständigkeit und Einvernehmung):** vor dem Beginn des Vollzugs das Gericht nach § 375, ab dem Beginn das Exekutionsgericht; bei anderem Vollzugsgericht zählt das Einlangen. -/
theorem zustaendig377_beispiele :
    zustaendig377 .wortlaut .aufhebung (.p370 false) ⟨false, false, false⟩ 1 1 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 4) .prozessgericht = .besteht ∧
    zustaendig377 .wortlaut .aufhebung (.p370 false) ⟨false, false, false⟩ 1 1 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 5) .prozessgericht = .ausgeschlossen ∧
    zustaendig377 .wortlaut .unterlassung (.p370 false) ⟨false, false, false⟩ 1 1 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 5) .exekutionsgericht = .besteht ∧
    zustaendig377 .wortlaut .einschraenkung (.p370 false) ⟨false, false, false⟩ 1 2 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 6) .prozessgericht = .besteht ∧
    zustaendig377 .wortlaut .einschraenkung (.p370 false) ⟨false, false, false⟩ 1 2 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 9) .prozessgericht = .ausgeschlossen ∧
    zustaendig377 .wortlaut .anderer (.p370 false) ⟨false, false, false⟩ 1 1 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 4) .prozessgericht = .nichtGeregelt ∧
    zustaendig377 .wortlaut .aufhebung .p373 ⟨false, false, false⟩ 1 1 (kt 2026 5 5) (kt 2026 5 9) (kt 2026 5 4) .prozessgericht = .nichtGeregelt ∧
    einvernehmung377 .unterlassung = .besteht ∧ einvernehmung377 .aufhebung = .besteht ∧
    einvernehmung377 .einschraenkung = .besteht ∧ einvernehmung377 .anderer = .nichtGeregelt := by
  decide

/-- **§ 377 Abs 4 (Sicherheit, mit Feiertag):** Rechtskraft am 24. November: der 14. Tag ist der 8. Dezember, ein Feiertag. An ihm ist die Ausfolgung ausgeschlossen, am 9. offen, ab dem 10. steht Abs 4 nicht mehr entgegen. Endet die Zeit an einem Werktag, gibt es keinen offenen Tag. Nur Unterlassung und Aufhebung aus Z 1 oder 3. -/
theorem ausfolgung377_beispiele :
    ausfolgung377 kalender2026 .aufhebung (.z1 .ja) (some (kt 2026 11 24)) (kt 2026 12 8) = .ausgeschlossen ∧
    ausfolgung377 kalender2026 .aufhebung (.z1 .ja) (some (kt 2026 11 24)) (kt 2026 12 9) = .offen ∧
    ausfolgung377 kalender2026 .aufhebung (.z1 .ja) (some (kt 2026 5 4)) (kt 2026 5 18) = .ausgeschlossen ∧
    ausfolgung377 kalender2026 .aufhebung (.z1 .ja) (some (kt 2026 5 4)) (kt 2026 5 19) = .nichtGeregelt ∧
    ausfolgung377 kalender2026 .aufhebung (.z1 .ja) (some (kt 2026 11 24)) (kt 2026 12 10) = .nichtGeregelt ∧
    ausfolgung377 kalender2026 .unterlassung (.z3 .rechtskraeftig .keine) none (kt 2026 12 10) = .ausgeschlossen ∧
    ausfolgung377 kalender2026 .einschraenkung (.z1 .ja) none (kt 2026 12 10) = .nichtGeregelt ∧
    ausfolgung377 kalender2026 .aufhebung (.z4 .z3 .rechtskraeftig) none (kt 2026 12 10) = .nichtGeregelt ∧
    ausfolgung377 kalender2026 .aufhebung (.z2 .ja 0 1000 0 .unverzinslich) none (kt 2026 12 10) = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Sicherungsexekution374
