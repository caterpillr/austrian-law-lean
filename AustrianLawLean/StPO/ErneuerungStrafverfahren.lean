import AustrianLawLean.StPO.WiederaufnahmeVerfahren
import AustrianLawLean.StPO.GerichtstagOgh
import AustrianLawLean.StPO.Rechtsmittelschranken
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.Grundlagen.Datum

/-!
# Erneuerung des Strafverfahrens nach einem Urteil des EGMR (§§ 363a bis 363c StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 363a (`NOR12039115`), § 363b (`NOR40093415`), § 363c (`NOR40093416`).

Das Modul rechnet, **wann und wie das Strafverfahren nach einer festgestellten Konventionsverletzung zu erneuern ist**: § 363a (Erneuerung auf Antrag, soweit ein nachteiliger Einfluss nicht auszuschließen ist; Zuständigkeit des Obersten Gerichtshofs; Antragsberechtigte; Anhörung), § 363b (nichtöffentliche Beratung nur bei einem beantragten Beschluss; Zurückweisung nach den drei Gründen des Abs 2; Stattgabe bei Feststehen; Verschlechterungsverbot im erneuerten Verfahren) und § 363c (Gerichtstag mit der Maßgabe zur Ladung und Vorführung; Stattgabe sonst). Dazu die Rechtsprechung zur analogen Anwendung auf Anträge ohne vorangegangenes Urteil des Gerichtshofs: Subsidiarität (Rechtswegausschöpfung), Frist, erheblicher Nachteil, Darlegung. **Lesarten zur Analogie:** Ob der Erneuerungsantrag ohne Urteil des EGMR zulässig ist, folgt nicht aus dem Wortlaut des § 363a Abs 1, sondern aus der Rechtsprechung; das Modell rechnet die Voraussetzungen von Abs 1 genau (ein Urteil des Gerichtshofs) und die der Rechtsprechung als Eingaben der Funktion für den Antrag ohne Urteil (`zulaessigkeitOhneEgmrUrteil`). Die Brücken: Das Verschlechterungsverbot des § 363b Abs 3 Satz 2 geht über `Rechtsmittelschranken.strafeSchlechter`, die Vorführung des Verhafteten über `GerichtstagOgh.vorfuehrungNach286Abs2`, die Form der Anhörung über `Rechtsmittelgerichte.entscheidetMit` (§ 35 Abs 2 sinngemäß; `zuHoeren`, Satz `anhoerung_form_bruecke`). Alle Wertungen, Lesarten und Tatsachen sind Eingaben.

Zitate:
* **§ 363a StPO:**
  * § 363a Abs 1: „Wird in einem Urteil des Europäischen Gerichtshofes für Menschenrechte eine Verletzung der Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, oder eines ihrer Zusatzprotokolle durch eine Entscheidung oder Verfügung eines Strafgerichtes festgestellt, so ist das Verfahren auf Antrag insoweit zu erneuern, als nicht auszuschließen ist, daß die Verletzung einen für den hievon Betroffenen nachteiligen Einfluß auf den Inhalt einer strafgerichtlichen Entscheidung ausüben konnte.“
  * § 363a Abs 2 Satz 1: „Über den Antrag auf Erneuerung des Verfahrens entscheidet in allen Fällen der Oberste Gerichtshof.“
  * § 363a Abs 2 Satz 2: „Den Antrag können der von der festgestellten Verletzung Betroffene und der Generalprokurator stellen; § 282 Abs. 1 ist sinngemäß anzuwenden.“
  * § 363a Abs 2 Satz 3: „Der Antrag ist beim Obersten Gerichtshof einzubringen.“
  * § 363a Abs 2 Satz 4: „Zu einem Antrag des Generalprokurators ist der Betroffene, zu einem Antrag des Betroffenen ist der Generalprokurator zu hören; § 35 Abs. 2 ist sinngemäß anzuwenden.“
* **§ 363b StPO:**
  * § 363b Abs 1: „Der Oberste Gerichtshof hat über den Antrag auf Erneuerung des Verfahrens nur dann in nichtöffentlicher Sitzung zu beraten, wenn der Generalprokurator oder der Berichterstatter einen der im Abs. 2 oder 3 angeführten Beschlüsse beantragt.“
  * § 363b Abs 2 Satz 1: „Bei der nichtöffentlichen Beratung kann der Oberste Gerichtshof den Antrag zurückweisen,“
  * § 363b Abs 2 Z 1: „wenn der Antrag des Betroffenen nicht von einem Verteidiger unterschrieben ist,“
  * § 363b Abs 2 Z 2: „wenn der Antrag von einer Person gestellt worden ist, der das Antragsrecht nicht zusteht, oder“
  * § 363b Abs 2 Z 3: „wenn der Gerichtshof den Antrag einstimmig als offenbar unbegründet erachtet.“
  * § 363b Abs 3 Satz 1: „Bei der nichtöffentlichen Beratung kann der Gerichtshof dem Antrag stattgeben, die strafgerichtliche Entscheidung aufheben und die Sache erforderlichenfalls an das Landesgericht oder Oberlandesgericht verweisen, wenn schon vor der öffentlichen Verhandlung über den Antrag feststeht, daß das Verfahren zu erneuern ist.“
  * § 363b Abs 3 Satz 2: „Im erneuerten Verfahren darf keine strengere Strafe über den Verurteilten verhängt werden, als das frühere Urteil ausgesprochen hatte.“
* **§ 363c StPO:**
  * § 363c Abs 1 Satz 1: „Wird über den Antrag nicht schon in nichtöffentlicher Sitzung entschieden, so ist ein Gerichtstag zur öffentlichen Verhandlung der Sache anzuberaumen.“
  * § 363c Abs 1 Satz 2: „Für dessen Anordnung und Durchführung gelten die §§ 286 und 287 dem Sinne nach mit der Maßgabe, daß der nicht verhaftete Angeklagte stets vorzuladen und auch die Vorführung des verhafteten Angeklagten zu veranlassen ist, wenn er dies beantragt hat oder die Vorführung sonst im Interesse der Rechtspflege geboten erscheint.“
  * § 363c Abs 2: „Wenn der Oberste Gerichtshof den Antrag weder nach § 363b Abs. 2 Z 1 oder 2 zurückweist noch als unbegründet erachtet, gibt er ihm statt, hebt die strafgerichtliche Entscheidung auf und verweist die Sache erforderlichenfalls an das Landesgericht oder Oberlandesgericht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 363a: 80 Treffer (10 gelesen, 70 nicht gelesen); § 363b: 15 Treffer (10 gelesen, 5 nicht gelesen); § 363c: 4 Treffer (alle gelesen). Nicht abgefragt: VwGH und VfGH. Alle Rechtssätze zum Antrag ohne Urteil des EGMR (Analogie) tragen den Zeitpunkt der Rechtssatzfassung im RIS; ihr Wortlaut ist gegen die frühere Fassung nicht verglichen.
* **OGH RS0123350** (`ECLI:AT:OGH0002:2008:RS0123350`, 13Ns92/07v; 15Os149/07m; 14Os56/08d; 12Os71/08w; 14Os60/08t; 14Os21/09h; 2026-10-21; zu § 363a): »Nach § 1 Abs 2 GRBG unzulässige Grundrechtsbeschwerden können nicht als Erneuerungsantrag nach § 363a StPO verstanden werden.« Gerechnet in `grundrechtsbeschwerdeAlsErneuerungsantrag`.
* **OGH RS0126370** (`ECLI:AT:OGH0002:2010:RS0126370`, 11Os119/10z; 12Os174/11x; 11Os15/12h (11Os20/12v); 15Os157/12w; 14Os13/13p; 13Os90/15g; 2026-09-30; zu § 363a): »Können im Ermittlungsverfahren zu Unrecht verweigerte Beschuldigtenrechte im Hauptverfahren iSd Art 13 MRK wirksam durchgesetzt werden, ist ein Antrag auf Erneuerung des Strafverfahrens während des offenen Hauptverfahrens unzulässig.« Gerechnet in `erneuerungWaehrendOffenemHauptverfahren`.
* **OGH RS0122737** (`ECLI:AT:OGH0002:2007:RS0122737`, 11Os132/06f; 11Os131/06h; 14Os138/07m; 15Os156/07s (15Os157/07p); 14Os35/08s; 15Os72/08i; 2026-09-30; zu § 363a): »Bei einem nicht auf ein Urteil des EGMR gestützten Erneuerungsantrag handelt es sich um einen subsidiären Rechtsbehelf. Demgemäß gelten alle gegenüber dem EGMR normierten Zulässigkeitsvoraussetzungen der Art 34 und 35 Abs 1 und 2 MRK sinngemäß auch für derartige Anträge. So kann der Oberste Gerichtshof unter anderem erst nach Rechtswegausschöpfung angerufen werden. Hieraus folgt für die Fälle, in denen die verfassungskonforme Auslegung von Tatbeständen des materiellen Strafrechts in Rede steht, dass diese Problematik vor einem Erneuerungsantrag mit Rechts- oder Subsumtionsrüge (§ 281 Abs 1 Z 9 oder Z 10, § 468 Abs 1 Z 4, § 489 Abs 1 zweiter Satz StPO) geltend gemacht worden sein muss.« Gerechnet in `zulaessigkeitOhneEgmrUrteil` (Auszug; Subsidiarität und Rechtswegausschöpfung).
* **OGH RS0124739** (`ECLI:AT:OGH0002:2009:RS0124739`, 13Os16/09s; 14Os12/12i; 11Os15/12h (11Os20/12v); 15Os157/12w; 14Os13/13p; 14Os154/13y (14Os155/13w); 2026-07-15; zu § 363a): »Subsidiarität im ohne vorangegangene Entscheidung des EGMR durchgeführten Erneuerungsverfahren bedeutet (bloß) Erschöpfung des Instanzenzugs in Ansehung der nach grundrechtlichen Maßstäben zu prüfenden (Einzel-)Entscheidung. Solcherart können Fehlentwicklungen im noch anhängigen Strafverfahren aufgezeigt und die Grundrechtskonformität einzelner gerichtlicher Entscheidungen im Interesse einer einheitlichen, menschenrechtlichen Standards entsprechenden Rechtsanwendung klargestellt werden.« Gerechnet in `zulaessigkeitOhneEgmrUrteil` (Subsidiarität bedeutet Erschöpfung des Instanzenzugs).
* **OGH RS0124359** (`ECLI:AT:OGH0002:2008:RS0124359`, 15Os156/08t; 15Os164/08v; 15Os168/09h; 11Os119/09y; 11Os121/09t; 11Os117/10f; 2026-07-15; zu § 363a): »Ein Erneuerungsantrag, der sich nicht auf eine Entscheidung des EGMR berufen kann, hat deutlich und bestimmt darzulegen, worin eine - vom angerufenen Obersten Gerichtshof sodann selbst zu beurteilende - Grundrechtsverletzung im Sinn des § 363a Abs 1 StPO zu erblicken sei. Dabei hat er sich mit der als grundrechtswidrig bezeichneten Entscheidung in allen relevanten Punkten auseinanderzusetzen.« Gerechnet in `zulaessigkeitOhneEgmrUrteil` (Darlegung).
* **OGH RS0128394** (`ECLI:AT:OGH0002:2012:RS0128394`, 17Os11/12i; 13Os5/13d; 14Os77/13z; 15Os100/14s; 12Os123/14a; 15os149/14x; 2026-07-15; zu § 363a): »Nach § 363a StPO anstelle des EGMR (also nicht aufgrund eines seiner Erkenntnisse) angerufen, wendet der Oberste Gerichtshof ‑ neben denjenigen des II. Abschnitts des 16. Hauptstücks der StPO ‑ die für jenen geltenden Zulässigkeitsvoraussetzungen des Art 35 MRK an, zielt doch der Antrag darauf ab, unter Vorwegnahme der (von der konditionalen Einleitung in § 363a Abs 1 StPO angesprochenen) meritorischen (eine Grundrechtsverletzung bejahenden) Entscheidung dieses Gerichtshofs gleich deren Umsetzung zu verlangen (vgl Art 46 Abs 1 MRK).« Gerechnet in `zulaessigkeitOhneEgmrUrteil` (Auszug; Zulässigkeitsvoraussetzungen des Art 35 MRK).
* **OGH RS0129606** (`ECLI:AT:OGH0002:2014:RS0129606`, 17Os13/14m (17Os14/14h; 17Os32/14f; 17Os33/14b); 15Os110/15p; 12Os160/15v; 13Os24/16b; 2026-07-15; zu § 363a): »Erneuerungsanträge ohne Befassung des EGMR haben die Verletzung des Antragstellers in einem Grund- oder Menschenrecht zum Gegenstand, sodass sich die Entscheidung des Obersten Gerichtshofs allein darauf bezieht. Andere Rechtsverletzungen bleiben bei Behandlung dieses Rechtsbehelfs außer Betracht.« Gerechnet in `zulaessigkeitOhneEgmrUrteil` (Gegenstand ist das Grund- oder Menschenrecht des Antragstellers).
* **OGH RS0127077** (`ECLI:AT:OGH0002:2011:RS0127077`, 11Os87/11w; 15Os115/11t; 15Ns59/11m; 12Os186/11m; 11Os76/12d; 12Ns85/12i (12Ns86/12m); 2026-09-07; zu § 362): »Verfahrenshilfe ist nur für formell beachtliche Erneuerungsanträge zu gewähren, nicht aber für von vornherein (somit offenkundig) aussichtslose und daher ohne meritorische Prüfungsmöglichkeit zurückzuweisende Rechtsbehelfe dieser Art.« Gerechnet in `verfahrenshilfeZuBewilligen`.
* **OGH RS0126176** (`ECLI:AT:OGH0002:2010:RS0126176`, 11Os121/09t; 13Os130/10g (13Os136/10i); 15Os177/13p; 11Os41/15m; 15Os128/14h (15Os30/15y); 15Os99/15w; 2025-11-11; zu § 363b): »Anzeiger oder Opfer einer Straftat sind zu einem Antrag auf Erneuerung des Strafverfahrens nach § 363a StPO nicht legitimiert.« Gerechnet in `ErneuerungStrafverfahren.antragsberechtigt`.
* **OGH RS0126446** (`ECLI:AT:OGH0002:2010:RS0126446`, 13Os130/10g (13Os136/10i); 13Os109/10v; 14Os37/12s (14Os50/12b); 14Os89/13i (14Os93/13i); 11Os124/13i; 11Os155/14z (11Os156/14x); 2025-11-11; zu § 363b): »Die von § 363b Abs 2 Z 1 StPO genannte, in der Unterschrift eines Verteidigers bestehende Zulässigkeitsvoraussetzung hat den Obersten Gerichtshof - mit Blick auf das bloß zwischen Anklägern und Beschuldigten (§ 38 Abs 3 StPO idF vor BGBl I 2004/19) differenzierende Verständnis des (von der Anpassungsgesetzgebung an das StPRefG unberührt gebliebenen) Erneuerungsverfahrens - dazu veranlasst, Grundrechtsschutz nach § 363a StPO unter dem Aspekt als verletzt reklamierter Anklägerinteressen zu verneinen.« Gerechnet in `ErneuerungStrafverfahren.antragsberechtigt` (Auszug).
* **OGH RS0123644** (`ECLI:AT:OGH0002:2008:RS0123644`, 15Os41/08f (15Os42/08b); 15Os25/08b (15Os26/08z); 13Os162/07h; 15Os30/08p; 15Os17/08a; 15Os51/08a; 2020-07-01; zu § 363b): »Privatankläger und Antragsteller im selbstständigen Entschädigungsverfahren nach § 8a MedienG sind zu einem Antrag auf Erneuerung des Strafverfahrens nach § 363a StPO - auch im Bereich der per analogiam erweiterten Anwendung - nicht legitimiert.« Gerechnet in `ErneuerungStrafverfahren.antragsberechtigt`.
* **OGH RS0122736** (`ECLI:AT:OGH0002:2007:RS0122736`, 11Os132/06f; 11Os131/06h; 14Os140/06d; 12Os135/06d; 14Os138/07m; 13Ns14/08z; 2025-09-24; zu § 363b): »Auch bei einem nicht auf ein Urteil des EGMR gestützten Erneuerungsantrag sind die zeitlichen Schranken des Art 35 Abs 1 MRK zu beachten, der die Einhaltung einer sechsmonatigen Frist nach der endgültigen innerstaatlichen Entscheidung verlangt. Liegt die Voraussetzung rechtzeitiger Geltendmachung nicht vor, ist der Antrag als unzulässig zurückzuweisen.« Gerechnet in `zulaessigkeitOhneEgmrUrteil` und `ErneuerungStrafverfahren.innerhalbDerFrist`.
* **OGH RS0133342** (`ECLI:AT:OGH0002:2020:RS0133342`, 11Os85/20i (11Os86/20m); 11Os98/20a; Bsw58812/15; 2020-11-02; zu § 363b): »Den Beginn der Frist des Art 35 Abs 1 MRK verzögern nur jene Rechtsbehelfe, die der Angeklagte ergreifen muss, um dem Erfordernis der Erschöpfung des Rechtswegs Genüge zu tun. Dies trifft nur auf effektive (wirksame, aussichtsreiche) Rechtsbehelfe zu; also solche, die nach innerstaatlichem Recht verfügbar sowie geeignet und ausreichend sind, um das (übergeordnete) Gericht in die Lage zu versetzen, die behauptete Konventionsverletzung (wenigstens im Kern) zu prüfen und gerade im Hinblick darauf Abhilfe zu schaffen. Andernfalls könnte die Frist des Art 35 Abs 1 MRK durch unzulässige Prozesshandlungen beliebig hinausgezögert werden.« Gerechnet in `massgeblicheEntscheidung`.
* **OGH RS0130263** (`ECLI:AT:OGH0002:2015:RS0130263`, 15Os154/14g (15Os81/15y; 15Os82/15w); 15Os115/14x; 12Os83/17y (12Os84/17w); 12Os104/17m (12Os105/17h); 11Os66/20w; 2020-09-22; zu § 363b): »Ein Erneuerungsantrag ist im erweiterten Anwendungsbereich unzulässig wenn dem Beschwerdeführer kein erheblicher Nachteil entstanden ist, es sei denn, die Achtung der Menschenrechte, wie sie in dieser Konvention und den Protokollen dazu anerkannt sind, erfordert eine Prüfung der Begründetheit der Beschwerde, und vorausgesetzt, es wird aus diesem Grund nicht eine Rechtssache zurückgewiesen, die noch von keinem Gericht gebührend geprüft worden ist.« Gerechnet in `zulaessigkeitOhneEgmrUrteil` (erheblicher Nachteil).
* **OGH RS0100444** (`ECLI:AT:OGH0002:1984:RS0100444`, 13Os8/84; 13Os59/84; 13Os158/84; 13Os174/84; 13Os180/85; 13Os117/86; 2026-04-28; zu § 363b): »Die förmliche Aufhebung der auf dem kassierten Urteilsausspruch beruhenden Anordnungen, Beschlüsse und Verfügungen, insbesonders der Endverfügung, erübrigt sich: Die sich aus einer gänzlichen oder teilweisen Urteilsaufhebung ergebenden rechtslogischen Folgen bedürfen eines, sei es konstitutiven, sei es deklaratorischen Formalakts der Rechtsmittelinstanz nicht.« Gerechnet in `formaktFuerFolgeanordnungen`.
* **OGH RS0118443** (`ECLI:AT:OGH0002:2003:RS0118443`, 11Os101/03; 14Os46/05d; 11Os44/05p; 14Os82/05y; 15Os109/05a; 14Os109/05v; 2007-04-10; zu § 363c): »Dem Obersten Gerichtshof steht es frei, in der Sache selbst zu erkennen, wenn er über einen Erneuerungsantrag nicht schon in nichtöffentlicher Sitzung entschieden hat.« Gerechnet in `inDerSacheSelbstErkennen`.
* **OGH RS0124740** (`ECLI:AT:OGH0002:2009:RS0124740`, 13Os16/09s; 15Os15/11m (15Os16/11h; 15Os17/11f); 15Os39/11s (15Os40/11p); 15Os52/10a (15Os187/10d; 15Os188/10a); 2026-04-21; zu § 362): »Die Erneuerungsmöglichkeit (auch ohne vorangegangene EGMR-Entscheidung) bedeutet keine unzulässige Beschränkung des aus dem Recht auf ein faires Verfahren (Art 6 Abs 1 MRK) iVm der Präambel der Konvention abgeleiteten Anspruchs auf Rechtssicherheit, maW auf Respektierung der - nach Maßgabe nur des innerstaatlichen Rechtsschutzsystems zu beurteilenden - Rechtskraft von Entscheidungen durch den Staat selbst. In Strafsachen ist die Aufhebung eines grundrechtswidrigen Schuldspruchs des untergeordneten Strafgerichts zum Vorteil des Angeklagten stets möglich. Wurde hingegen über zivilrechtliche Ansprüche im Strafverfahren entschieden, ist die Zulässigkeit einer Durchbrechung der Rechtskraft grundsätzlich auch unter dem Aspekt einer iSd Art 1 des 1.« Gerechnet in `aufhebungGrundrechtswidrigerEntscheidung` (Auszug).
* **OGH RS0124838** (`ECLI:AT:OGH0002:2009:RS0124838`, 15Os172/08w (15Os173/08t); 15Os15/11m (15Os16/11h; 15Os17/11f); 15Os52/10a (15Os187/10d; 15Os188/10a); 15Os75/11k (15Os76/11g); 2025-12-17; zu § 362): »Wird ausnahmsweise im Strafverfahren über zivilrechtliche, nicht akzessorische - also untrennbar mit einem Schuldspruch verbundene - Ansprüche entschieden (§§ 6 ff, 9 f MedienG), ist die Entscheidung in der Sache, also auch die Aufhebung der Entscheidung des untergeordneten Strafgerichts jedenfalls dann möglich, wenn der Antragsgegner (als zuvor am Verfahren Beteiligter) einen Erneuerungsantrag unter den zu 13 Os 16/09 s dargestellten strikten Voraussetzungen (Art 34 und 35 Abs 1 und 2 MRK) gestellt hat, gleichviel, ob die Aufhebung in Stattgebung dieses Antrags oder einer aus dessen Anlass erhobenen Nichtigkeitsbeschwerde zur Wahrung des Gesetzes erfolgt.« Gerechnet in `aufhebungGrundrechtswidrigerEntscheidung`.
* **OGH RS0127726** (`ECLI:AT:OGH0002:2012:RS0127726`, 14Os12/12i; 15Os141/20d; 2021-04-21; zu § 363): »Trotz im Erneuerungsverfahren geltenden Neuerungsverbots stellt fortbestehende Effektivität von Erneuerung eine prozessuale Voraussetzung für darauf gerichtete Anträge dar. Wurde die zum Gegenstand eines erfolglosen Fristsetzungsantrags gemachte Urteilsausfertigung (auch erst nach der mit Erneuerungsantrag bekämpften Entscheidung) nachgeholt, steht Hintanhaltung der geltend gemachten Verfahrensverzögerung nicht mehr in Rede. Die durch die Säumnis bei der Urteilsausfertigung bereits bewirkte unangemessen lange Verfahrensdauer kann dann als Konventionsverstoß (Art 6 MRK) nicht mehr mit Erneuerungsantrag, aber mit Berufung geltend gemacht und so – im Sinn des Art 13 MRK gleichermaßen wirksam – dessen Anerkennung und Ausgleich durchgesetzt werden.« Gerechnet in `erneuerungBeiVerfahrensverzoegerung`.

Gelesen und nicht übernommen:
* **§ 363a:** RS0123504 (OGH; Erheblichkeitsschwelle bei medienrechtlichen Entscheidungen, gerechnet in `StPO.WiederaufnahmeVerfahren.erheblichkeitsschwelleNiedriger`), RS0125393 (OGH; Einzelfall: Der Erneuerungswerber verfehlt den Bezugspunkt, indem er eigenständige und spekulative Erwägungen zu einer politischen Kritik anstellt, keine allgemeine Rechenregel).
* **§ 363b:** RS0100540 (OGH; Verschlimmerungsverbot nach Aufhebung eines gesetzwidrigen Strafausspruchs gemäß § 292 bei bedingter Strafnachsicht und Probezeit, gehört zu § 292 und nicht zu § 363b).
* **§ 363c:** RS0091834 (OGH; Wiederaufleben der §§ 57 und 58 StGB nach nachträglicher Beseitigung eines rechtskräftigen Erkenntnisses, gehört zur Verjährung und ist in `StGB.Verjaehrungsablauf` nicht modelliert), RS0114525 (OGH, 2001; Einzelfall: Konventionsverletzung durch eine Berufungsentscheidung nach § 296 Abs 3 im Fall einer bestimmten Beschwerde, keine allgemeine Rechenregel).

## Spannungen

### § 363b Abs 2 Z 1 und Z 2: Antragsrecht der Ankläger
**Art:** Ergänzung

**Wortlaut:** § 363a Abs 2 Satz 2: „Den Antrag können der von der festgestellten Verletzung Betroffene und der Generalprokurator stellen“ (NOR12039115)

**Rechtsprechung:** OGH RS0126446 (`ECLI:AT:OGH0002:2010:RS0126446`): »Ankläger (zu denen neben Privatanklägern, Subsidiaranklägern und Privatbeteiligten etwa auch Antragsteller nach §§ 6 bis 7c und 9 f MedienG zählen) sind nicht antragslegitimiert […]«

**Modell:** Der Wortlaut sagt von den Antragstellern nur, dass der Betroffene und der Generalprokurator den Antrag stellen können; die Rechtsprechung sagt, dass Ankläger nicht legitimiert sind (RS0126446), ebenso Anzeiger und Opfer (RS0126176) und Privatankläger (RS0123644). Das Modell rechnet die Rechtssätze als ausgeschlossen (`ErneuerungStrafverfahren.antragsberechtigt`).

### § 363a Abs 1: Antrag ohne Urteil des Gerichtshofs und Fristlänge
**Art:** Ergänzung

**Wortlaut:** § 363a Abs 1: „Wird in einem Urteil des Europäischen Gerichtshofes für Menschenrechte eine Verletzung […] festgestellt“ (NOR12039115)

**Rechtsprechung:** OGH RS0122736 (`ECLI:AT:OGH0002:2007:RS0122736`): »Auch bei einem nicht auf ein Urteil des EGMR gestützten Erneuerungsantrag sind die zeitlichen Schranken des Art 35 Abs 1 MRK zu beachten, der die Einhaltung einer sechsmonatigen Frist nach der endgültigen innerstaatlichen Entscheidung verlangt.«

**Modell:** Der Wortlaut setzt ein Urteil des Gerichtshofs voraus; die Rechtsprechung lässt den Antrag auch ohne Urteil zu und wendet die Zulässigkeitsvoraussetzungen des Art 35 MRK an. Der Rechtssatz nennt sechs Monate. Die Länge der Frist in Monaten ist Eingabe des Modells (`ErneuerungStrafverfahren.innerhalbDerFrist`), weil die Konventionsfassung seit der Änderung durch das 15. Zusatzprotokoll vier Monate nennen kann (nicht abgefragt, nicht geprüft). Die Rechtssatzfassungen sind gegen ihre ursprüngliche Fassung nicht verglichen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚§ 282 Abs 1 ist sinngemäß anzuwenden‘ (§ 363a Abs 2 Satz 2):** Ob der Verweis das Antragsrecht auf den gesetzlichen Vertreter des Betroffenen erstreckt, sagt der Text nicht; das Modell führt die Frage als Eingabe (sinngemaess282Abs1Gilt, Wertung).
* **‚Dem Sinne nach mit der Maßgabe‘ (§ 363c Abs 1 Satz 2):** Ob die Maßgabe die Vorführung nach § 286 Abs 2 ersetzt oder ergänzt, sagt der Text nicht; das Modell führt die Frage als Eingabe (massgabeErsetzt286Abs2, Wertung) und rechnet beide Sichten.
* **‚Offenbar unbegründet‘ (§ 363b Abs 2 Z 3):** Wertung des Gerichtshofs (Eingabe).
* **‚Insoweit … als nicht auszuschließen ist‘ (§ 363a Abs 1):** Die Frage, ob ein nachteiliger Einfluss auf den Inhalt einer Entscheidung auszuschließen ist, ist Wertung (Eingabe).

## Befunde

* **Erneuerung nach Urteil (`erneuerung_beispiele`):** Die Erneuerung auf Antrag, soweit der nachteilige Einfluss nicht auszuschließen ist; ist er auszuschließen, ist sie ausgeschlossen; Antragsberechtigt sind der Betroffene und der Generalprokurator, Ankläger, Anzeiger und Opfer nicht.
* **Antrag ohne Urteil (`ohne_urteil_beispiele`):** Subsidiarität (Rechtswegausschöpfung), die Frist (sechs Monate nach der endgültigen Entscheidung, die Entscheidung des wirksamen Rechtsbehelfs zählt), erheblicher Nachteil und Darlegung sind notwendige Bedingungen.
* **Verfahren (`verfahren_363b_beispiele`):** Nichtöffentliche Beratung nur bei beantragtem Beschluss; die drei Zurückweisungsgründe; die Stattgabe; das Verschlechterungsverbot; der Gerichtstag mit stets vorzuladendem nicht verhaftetem Angeklagten; die zwei Lesarten zur Vorführung.

**Annahmen:** Alle Wertungen, Lesarten und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Der Beginn der Sechs- oder Viermonatsfrist ist der Tag der endgültigen innerstaatlichen Entscheidung (der Tag zählt wie in `Datum.plusMonate`); eine Verschiebung nach § 84 Abs 1 Z 5 wird nicht angenommen, weil es um die Frist der Konvention geht.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 52 Mutanten, 45 gültig, 39 getötet, 6 überlebt, 7 ungültig. Alle 6 Überlebenden sind gleichwertig: In `verfahrenshilfeZuBewilligen`, `zulaessigkeitOhneEgmrUrteil`, `vorfuehrungDesVerhaftetenAngeklagten` (zweimal) und `stattgabeNachGerichtstag` sind Operanden von `Wertung.und`, `Wertung.oder`, `Nichtigkeitsgruende.sperrenVerbinden` oder `Nichtigkeitsgruende.anlaesseVerbinden` vertauscht (kommutativ, für alle Belegungen geprüft); in `massgeblicheEntscheidung` ersetzt der Mutant `Datum.le` durch `Datum.lt` (bei gleichen Tagen liefern beide denselben Tag). Sätze ohne brechenden Mutanten: `erneuerung_nur_ohne_ausschluss` (∀-Satz über `erneuerungNachUrteil`; die Sperre durch die Wertung des Einflusses hat keinen Mutanten, die übrigen sind durch `erneuerung_beispiele` gebunden), `anklaeger_nicht_antragsberechtigt` (über eine Definition ohne gültigen Mutanten), `antrag_ohne_urteil_nie_besteht` (∀-Satz über `zulaessigkeitOhneEgmrUrteil`; die Definition besteht aus notwendigen Bedingungen und gibt nie ‚besteht‘, die Beispiele in `ohne_urteil_beispiele` binden die Zweige) und `massgebliche_entscheidung_nur_notwendig` (∀-Satz über `massgeblicheEntscheidung`; der einzige gültige Mutant ist gleichwertig). Definitionen ohne Killer: `verfahrenshilfeZuBewilligen` (der einzige gültige Mutant ist gleichwertig). Definitionen ohne gültigen Mutanten: `ErneuerungStrafverfahren.zustaendigFuerAntrag`, `ErneuerungStrafverfahren.antragsberechtigt`, `einzubringenBei363a`, `anhoerungsPflicht`, `erneuerungWaehrendOffenemHauptverfahren`, `ErneuerungStrafverfahren.fristEnde`, `stattgabeInNichtoeffentlicherBeratung`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 363a bis 363c StPO, OGH RS0123350, RS0126370, RS0122737, RS0124739, RS0124359, RS0128394, RS0129606, RS0127077, RS0126176, RS0126446, RS0123644, RS0122736, RS0133342, RS0130263, RS0100444, RS0118443, RS0124740, RS0124838, RS0127726 | `erneuerung_beispiele`, `ohne_urteil_beispiele`, `verfahren_363b_beispiele`

namespace AustrianLawLean.StPO.ErneuerungStrafverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.GerichtstagOgh (vorfuehrungNach286Abs2)
open AustrianLawLean.StPO.Nichtigkeitsgruende (sperrenVerbinden anlaesseVerbinden geltendmachungMoeglich)
open AustrianLawLean.StPO.Rechtsmittelschranken (Strafe strafeSchlechter)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.WiederaufnahmeVerfahren (Gericht362)
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 363a: Erneuerung auf Antrag -/

/-- § 363a Abs 1: Wird in einem Urteil des Europäischen Gerichtshofes für Menschenrechte eine Verletzung der Konvention oder eines Zusatzprotokolls durch eine Entscheidung oder Verfügung eines Strafgerichts
    festgestellt, so ist das Verfahren auf Antrag insoweit zu erneuern, als nicht auszuschließen ist, dass die Verletzung einen für den Betroffenen nachteiligen Einfluss auf den Inhalt einer strafgerichtlichen Entscheidung
    ausüben konnte. Sind das Urteil des Gerichtshofs, die Verletzung durch ein Strafgericht und der Antrag gegeben und ist der nachteilige Einfluss nicht auszuschließen (Wertung ‚Einfluss auszuschließen‘ ist `nein`), `besteht`
    die Pflicht; ist der Einfluss auszuschließen (`ja`), ist sie `ausgeschlossen` (‚insoweit … als‘: notwendige Bedingung); sonst sagt der Absatz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p363a/abs1 -/
def erneuerungNachUrteil (urteilStelltVerletzungFest verletzungDurchStrafgericht antragGestellt : Bool) (einflussAuszuschliessen : Wertung) : Ausgang :=
  geltendmachungMoeglich (vonWertungVerbot einflussAuszuschliessen)
    (vonWertungHinreichend (Wertung.und (Wertung.ofBool (urteilStelltVerletzungFest && verletzungDurchStrafgericht && antragGestellt)) (Wertung.nicht einflussAuszuschliessen)))

/-- § 363a Abs 2 Satz 1: Über den Antrag auf Erneuerung des Verfahrens entscheidet in allen Fällen der Oberste Gerichtshof (`besteht` für ihn); für jedes andere Gericht sagt der Satz nichts (`nichtGeregelt`).
    * @key p363a/abs2/satz1 -/
def zustaendigFuerAntrag (g : Gericht362) : Ausgang :=
  match g with
  | .oberstesGericht => .besteht
  | .anderesGericht => .nichtGeregelt

/-- Wer den Antrag stellt (§ 363a Abs 2 Satz 2, RS0126176, RS0126446, RS0123644). -/
inductive Person363a where
  | betroffener
  | generalprokurator
  | gesetzlicherVertreterDesBetroffenen
  | anzeigerOderOpfer
  | privatanklaegerSubsidiaranklaegerPrivatbeteiligterOderMedienGAntragsteller
  | andere
  deriving DecidableEq, Repr

/-- § 363a Abs 2 Satz 2 und RS0126176, RS0126446, RS0123644: Den Antrag können der von der festgestellten Verletzung Betroffene und der Generalprokurator stellen (`besteht`); § 282 Abs 1 ist sinngemäß anzuwenden
    (Eingabe, ob die sinngemäße Geltung des § 282 Abs 1 den gesetzlichen Vertreter des Betroffenen erfasst, Wertung: `ja` `besteht` sein Antragsrecht, `nein` sagt der Satz nichts (`nichtGeregelt`), `offen` bleibt `offen`).
    Anzeiger oder Opfer einer Straftat sind zu einem Antrag nicht legitimiert (RS0126176), ebenso nicht Ankläger wie Privatankläger, Subsidiarankläger, Privatbeteiligte und Antragsteller nach dem Mediengesetz
    (RS0126446, RS0123644, auch im Bereich der erweiterten Anwendung): `ausgeschlossen`. Für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p363a/abs2/satz2 -/
def antragsberechtigt (p : Person363a) (sinngemaess282Abs1Gilt : Wertung) : Ausgang :=
  match p with
  | .betroffener | .generalprokurator => .besteht
  | .gesetzlicherVertreterDesBetroffenen => vonWertungHinreichend sinngemaess282Abs1Gilt
  | .anzeigerOderOpfer | .privatanklaegerSubsidiaranklaegerPrivatbeteiligterOderMedienGAntragsteller => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- § 363a Abs 2 Satz 3: Der Antrag ist beim Obersten Gerichtshof einzubringen (`besteht` für ihn als Einbringungsstelle); für jedes andere Gericht sagt der Satz nichts (`nichtGeregelt`).
    * @key p363a/abs2/satz3 -/
def einzubringenBei363a (g : Gericht362) : Ausgang :=
  match g with
  | .oberstesGericht => .besteht
  | .anderesGericht => .nichtGeregelt

/-- § 363a Abs 2 Satz 4, erster Teil: Zu einem Antrag des Generalprokurators ist der Betroffene, zu einem Antrag des Betroffenen ist der Generalprokurator zu hören (`besteht` für den jeweils anderen); alle anderen Fälle nennt der Satz
    nicht (`nichtGeregelt`).
    * @key p363a/abs2/satz4 -/
def anhoerungsPflicht (antragsteller zuHoerender : Person363a) : Ausgang :=
  match antragsteller, zuHoerender with
  | .generalprokurator, .betroffener => .besteht
  | .betroffener, .generalprokurator => .besteht
  | _, _ => .nichtGeregelt

/-- § 363a Abs 2 Satz 4, zweiter Teil (Brücke zu `Rechtsmittelgerichte.entscheidetMit`): § 35 Abs 2 ist sinngemäß anzuwenden, also die Form, in der das Rechtsmittelgericht die Anhörung anordnet (Zustellung zur Äußerung: eine Bekanntmachung im Rechtsmittelverfahren). Besteht die Anhörungspflicht, ist die Anhörung in der Form `besteht`, die § 35 Abs 2 für diesen Gegenstand vorsieht (`entscheidetMit`
    für die Bekanntmachung im Rechtsmittelverfahren: die Verfügung), und in jeder anderen Form `ausgeschlossen`; besteht keine Pflicht, sagt der Satz nichts (`nichtGeregelt`).
    * @key p363a/abs2/satz4 -/
def zuHoeren (antragsteller zuHoerender : Person363a) (form : AustrianLawLean.StPO.Rechtsmittelgerichte.Entscheidungsform) : Ausgang :=
  match anhoerungsPflicht antragsteller zuHoerender with
  | .besteht => AustrianLawLean.StPO.Rechtsmittelgerichte.entscheidetMit form .rechtsmittelverfahren .bekanntmachung
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0123350) zu § 363a: Nach § 1 Abs 2 GRBG unzulässige Grundrechtsbeschwerden können nicht als Erneuerungsantrag nach § 363a verstanden werden: Das Verständnis als Erneuerungsantrag ist
    `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 363a. -/
def grundrechtsbeschwerdeAlsErneuerungsantrag (unzulaessigNachGrbg1Abs2 : Bool) : Ausgang := if unzulaessigNachGrbg1Abs2 then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0126370) zu § 363a: Können im Ermittlungsverfahren zu Unrecht verweigerte Beschuldigtenrechte im Hauptverfahren im Sinn des Art 13 MRK wirksam durchgesetzt werden, ist ein Antrag auf Erneuerung
    während des offenen Hauptverfahrens unzulässig: Ist die wirksame Durchsetzung möglich (`ja`), ist der Antrag `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * Rechtsprechung zu § 363a. -/
def erneuerungWaehrendOffenemHauptverfahren (imHauptverfahrenWirksamDurchsetzbar : Wertung) : Ausgang := vonWertungVerbot imHauptverfahrenWirksamDurchsetzbar

/-- Rechtsprechung (RS0127726) zu § 363a: Trotz des Neuerungsverbots im Erneuerungsverfahren ist die fortbestehende Effektivität der Erneuerung eine prozessuale Voraussetzung. Wurde die zum Gegenstand eines
    erfolglosen Fristsetzungsantrags gemachte Urteilsausfertigung (auch erst nach der bekämpften Entscheidung) nachgeholt, steht die Hintanhaltung der Verfahrensverzögerung nicht mehr in Rede; die unangemessen lange Verfahrensdauer
    kann dann nicht mehr mit Erneuerungsantrag, aber mit Berufung geltend gemacht werden: Der Erneuerungsantrag ist `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 363. -/
def erneuerungBeiVerfahrensverzoegerung (urteilsausfertigungNachgeholt : Bool) : Ausgang := if urteilsausfertigungNachgeholt then .ausgeschlossen else .nichtGeregelt

/-- Der Gegenstand der Aufhebung nach einer grundrechtswidrigen Entscheidung (RS0124740, RS0124838). -/
inductive Aufhebungsgegenstand where
  | schuldspruchZumVorteilDesAngeklagten
  | mitSchuldspruchUntrennbarVerbundenerZuspruch
  | zivilrechtlicherNichtAkzessorischerAnspruch
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0124740, RS0124838) zu §§ 362 und 363a: In Strafsachen ist die Aufhebung eines grundrechtswidrigen Schuldspruchs zum Vorteil des Angeklagten stets möglich (`besteht`); bei untrennbar mit einem
    Schuldspruch verbundenen Zusprüchen (§ 366 Abs 2) prävaliert im Strafverfahren der Schutz des Angeklagten (`besteht`); wird ausnahmsweise über zivilrechtliche, nicht akzessorische Ansprüche entschieden (§§ 6 ff, 9 f MedienG), ist die
    Aufhebung jedenfalls dann möglich, wenn der Antragsgegner als zuvor am Verfahren Beteiligter einen Erneuerungsantrag unter den strikten Voraussetzungen gestellt hat (`besteht`); sonst sagt der Rechtssatz dazu nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 362. -/
def aufhebungGrundrechtswidrigerEntscheidung (g : Aufhebungsgegenstand) (antragsgegnerHatErneuerungsantragGestellt : Bool) : Ausgang :=
  match g with
  | .schuldspruchZumVorteilDesAngeklagten | .mitSchuldspruchUntrennbarVerbundenerZuspruch => .besteht
  | .zivilrechtlicherNichtAkzessorischerAnspruch => hinreichend antragsgegnerHatErneuerungsantragGestellt

/-- Rechtsprechung (RS0127077) zu § 363a: Verfahrenshilfe ist nur für formell beachtliche Erneuerungsanträge zu gewähren (notwendige Bedingung), nicht aber für von vornherein (offenkundig) aussichtslose und daher ohne
    meritorische Prüfungsmöglichkeit zurückzuweisende Rechtsbehelfe dieser Art: Ist der Antrag formell nicht beachtlich oder offenkundig aussichtslos, ist die Bewilligung `ausgeschlossen`; sonst sagt der Rechtssatz nichts
    (`nichtGeregelt`); `offen` bleibt `offen`.
    * Rechtsprechung zu § 362. -/
def verfahrenshilfeZuBewilligen (formellBeachtlich offenkundigAussichtslos : Wertung) : Ausgang :=
  sperrenVerbinden (vonWertungNotwendig formellBeachtlich) (vonWertungVerbot offenkundigAussichtslos)

/-- Rechtsprechung (RS0129606, RS0124359, RS0122737, RS0124739, RS0128394, RS0122736, RS0130263) zu § 363a (Analogie: Antrag ohne Urteil des Gerichtshofs): Ein nicht auf ein Urteil des Gerichtshofs gestützter
    Erneuerungsantrag ist ein subsidiärer Rechtsbehelf; alle gegenüber dem Gerichtshof normierten Zulässigkeitsvoraussetzungen der Art 34 und 35 MRK gelten sinngemäß. Notwendige Bedingungen (jede für sich; fehlt eine, ist der Antrag
    `ausgeschlossen`; sind alle erfüllt, folgt daraus allein nichts, `nichtGeregelt`; `offen` bleibt `offen`): der Rechtsweg ist ausgeschöpft (Erschöpfung des Instanzenzugs in Ansehung der zu prüfenden Entscheidung,
    RS0122737 und RS0124739), die Frist ist gewahrt (RS0122736), der Antrag legt deutlich und bestimmt eine Grundrechtsverletzung dar und setzt sich mit der Entscheidung in allen relevanten Punkten auseinander (RS0124359),
    Gegenstand ist die Verletzung des Antragstellers in einem Grund- oder Menschenrecht (RS0129606), und es ist dem Antragsteller ein erheblicher Nachteil entstanden, es sei denn, die Achtung der Menschenrechte erfordert
    eine Prüfung der Begründetheit und die Sache wurde bereits gebührend geprüft (RS0130263, im erweiterten Anwendungsbereich).
    * Rechtsprechung zu § 363a. -/
def zulaessigkeitOhneEgmrUrteil (rechtswegErschoepft fristGewahrt deutlichUndBestimmtDargelegt grundOderMenschenrechtDesAntragstellers erheblicherNachteil achtungDerMenschenrechteErfordertPruefung sacheBereitsGebuehrendGeprueft : Wertung) : Ausgang :=
  sperrenVerbinden (vonWertungNotwendig rechtswegErschoepft)
    (sperrenVerbinden (vonWertungNotwendig fristGewahrt)
      (sperrenVerbinden (vonWertungNotwendig deutlichUndBestimmtDargelegt)
        (sperrenVerbinden (vonWertungNotwendig grundOderMenschenrechtDesAntragstellers)
          (vonWertungNotwendig (Wertung.oder erheblicherNachteil (Wertung.und achtungDerMenschenrechteErfordertPruefung sacheBereitsGebuehrendGeprueft))))))

/-- Das Ende der Frist des Art 35 Abs 1 MRK (Eingabe: die Länge in Monaten): `Datum.plusMonate` ab dem Tag der endgültigen innerstaatlichen Entscheidung (RS0122736; keine Verschiebung nach § 84, siehe Annahmen). -/
def fristEnde (endgueltigeEntscheidung : Datum) (monate : Nat) : Datum := Datum.plusMonate endgueltigeEntscheidung monate

/-- Der Antrag ist rechtzeitig, wenn er spätestens am Fristende eingeht (RS0122736). -/
def innerhalbDerFrist (endgueltigeEntscheidung eingang : Datum) (monate : Nat) : Bool := Datum.le eingang (fristEnde endgueltigeEntscheidung monate)

/-- Der Beginn der Frist des Art 35 Abs 1 MRK nach RS0133342: ein bestimmter Tag oder `zwischen` zwei Tagen (der früheren und der späteren Entscheidung), wenn die Rechtssatzaussage den Beginn nicht festlegt. -/
inductive Beginn363a where
  | fest (entscheidung : Datum)
  | zwischen (frueher spaeter : Datum)
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0133342) zu § 363b: Den Beginn der Frist des Art 35 Abs 1 MRK verzögern nur jene Rechtsbehelfe, die der Angeklagte ergreifen muss, um dem Erfordernis der Erschöpfung des Rechtswegs Genüge zu tun,
    also effektive (wirksame, aussichtsreiche) Rechtsbehelfe (»nur«: notwendige Bedingung). War der Rechtsbehelf nicht effektiv oder nicht erforderlich (Wertung `nein`), beginnt die Frist ab der früheren Entscheidung (`fest`); war er es (`ja`), sagt der Rechtssatz nur, dass der Beginn verzögert sein kann, nicht dass er es ist: Der Beginn liegt `zwischen` der früheren
    und der späteren Entscheidung; ebenso bei `offen`. Die Wertung (effektiv und erforderlich) ist Eingabe.
    * Rechtsprechung zu § 363b. -/
def massgeblicheEntscheidung (erste zweite : Datum) (rechtsbehelfEffektivUndErforderlich : Wertung) : Beginn363a :=
  match rechtsbehelfEffektivUndErforderlich with
  | .nein => .fest erste
  | _ => .zwischen erste (if Datum.le erste zweite then zweite else erste)

/-- Ist der Antrag rechtzeitig, wenn die Frist ab dem Beginn nach RS0133342 läuft (RS0122736)? Bei festem Beginn entscheidet die Frist ab diesem Tag; liegt der Beginn zwischen zwei Tagen, ist die Antwort `ja` oder `nein`, wenn beide Tage dasselbe ergeben, sonst `offen`. Die Länge in Monaten ist Eingabe (Annahme des Moduls). -/
def innerhalbDerFristAb (beginn : Beginn363a) (eingang : Datum) (monate : Nat) : Wertung :=
  match beginn with
  | .fest d => Wertung.ofBool (innerhalbDerFrist d eingang monate)
  | .zwischen f s => if innerhalbDerFrist f eingang monate = innerhalbDerFrist s eingang monate then Wertung.ofBool (innerhalbDerFrist f eingang monate) else .offen

/-! ## § 363b: Entscheidung in nichtöffentlicher Beratung -/

/-- § 363b Abs 1: Der Oberste Gerichtshof hat über den Antrag nur dann in nichtöffentlicher Sitzung zu beraten, wenn der Generalprokurator oder der Berichterstatter einen der im Abs 2 oder 3 angeführten Beschlüsse
    beantragt (notwendige Bedingung): Wurde keiner beantragt, ist die nichtöffentliche Beratung `ausgeschlossen`; sonst sagt der Absatz nichts (`nichtGeregelt`).
    * @key p363b/abs1 -/
def nichtoeffentlicheBeratung (generalprokuratorOderBerichterstatterBeantragtBeschluss : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool generalprokuratorOderBerichterstatterBeantragtBeschluss)

/-- § 363b Abs 2 Satz 1, Z 1 bis Z 3: Bei der nichtöffentlichen Beratung kann der Oberste Gerichtshof den Antrag zurückweisen, wenn der Antrag des Betroffenen nicht von einem Verteidiger unterschrieben ist (Z 1),
    wenn der Antrag von einer Person gestellt worden ist, der das Antragsrecht nicht zusteht (Z 2), oder wenn er den Antrag einstimmig als offenbar unbegründet erachtet (Z 3). Jeder Grund für sich genügt für die Befugnis
    (`besteht`); sonst sagt der Absatz nichts (`nichtGeregelt`); ist ein Grund `offen` und keiner erfüllt, bleibt es `offen`. Z 1 gilt nur für den Antrag des Betroffenen. Die Frage, ob der Person das Antragsrecht zusteht,
    rechnet `antragsberechtigt` (Eingabe: das Ergebnis).
    * @key p363b/abs2/satz1
    * @key p363b/abs2/z1
    * @key p363b/abs2/z2
    * @key p363b/abs2/z3 -/
def zurueckweisung (antragDesBetroffenen verteidigerUnterschrieben : Bool) (antragsrechtErgebnis : Ausgang) (einstimmigOffenbarUnbegruendet : Wertung) : Ausgang :=
  anlaesseVerbinden (hinreichend (antragDesBetroffenen && !verteidigerUnterschrieben))
    (anlaesseVerbinden (if antragsrechtErgebnis = .ausgeschlossen then .besteht else if antragsrechtErgebnis = .offen then .offen else .nichtGeregelt)
      (vonWertungHinreichend einstimmigOffenbarUnbegruendet))

/-- § 363b Abs 3 Satz 1: Bei der nichtöffentlichen Beratung kann der Gerichtshof dem Antrag stattgeben, die strafgerichtliche Entscheidung aufheben und die Sache erforderlichenfalls an das Landesgericht oder
    Oberlandesgericht verweisen, wenn schon vor der öffentlichen Verhandlung über den Antrag feststeht, dass das Verfahren zu erneuern ist: Steht es fest (Wertung), `besteht` die Befugnis; sonst sagt der Absatz nichts
    (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p363b/abs3/satz1 -/
def stattgabeInNichtoeffentlicherBeratung (feststehtDassZuErneuernIst : Wertung) : Ausgang := vonWertungHinreichend feststehtDassZuErneuernIst

/-- § 363b Abs 3 Satz 2 (Brücke zu `Rechtsmittelschranken.strafeSchlechter`): Im erneuerten Verfahren darf keine strengere Strafe über den Verurteilten verhängt werden, als das frühere Urteil ausgesprochen hatte: Ist die
    neue Strafe schlechter (`ja`), ist sie `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen` (Freiheits- und Geldstrafe gegenläufig).
    * @key p363b/abs3/satz2 -/
def strengereStrafeVerhaengbar (neu alt : Strafe) : Ausgang := vonWertungVerbot (strafeSchlechter neu alt)

/-- Rechtsprechung (RS0100444) zu §§ 363b und 363c: Die förmliche Aufhebung der auf dem kassierten Urteilsausspruch beruhenden Anordnungen, Beschlüsse und Verfügungen erübrigt sich: Die rechtslogischen Folgen einer gänzlichen oder
    teilweisen Urteilsaufhebung bedürfen keines Formalakts der Rechtsmittelinstanz. Bei Urteilsaufhebung ist ein Formalakt `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 363b. -/
def formaktFuerFolgeanordnungen (urteilGanzOderTeilweiseAufgehoben : Bool) : Ausgang := if urteilGanzOderTeilweiseAufgehoben then .ausgeschlossen else .nichtGeregelt

/-! ## § 363c: Gerichtstag -/

/-- § 363c Abs 1 Satz 1: Wird über den Antrag nicht schon in nichtöffentlicher Sitzung entschieden, so ist ein Gerichtstag zur öffentlichen Verhandlung der Sache anzuberaumen (`besteht`); wurde in nichtöffentlicher
    Sitzung entschieden, sagt der Satz nichts (`nichtGeregelt`).
    * @key p363c/abs1/satz1 -/
def gerichtstagAnzuberaumen (inNichtoeffentlicherSitzungEntschieden : Bool) : Ausgang := hinreichend !inNichtoeffentlicherSitzungEntschieden

/-- § 363c Abs 1 Satz 2, erster Teil: Für die Anordnung und Durchführung des Gerichtstags gelten die §§ 286 und 287 dem Sinne nach mit der Maßgabe, dass der nicht verhaftete Angeklagte stets vorzuladen ist: Ist er nicht
    verhaftet, `besteht` die Pflicht zur Vorladung (ohne Ausnahme); ist er verhaftet, sagt dieser Teil nichts (`nichtGeregelt`).
    * @key p363c/abs1/satz2 -/
def ladungDesNichtVerhaftetenAngeklagten (verhaftet : Bool) : Ausgang := hinreichend !verhaftet

/-- § 363c Abs 1 Satz 2, zweiter Teil (Brücke zu `GerichtstagOgh.vorfuehrungNach286Abs2`): Die Vorführung des verhafteten Angeklagten ist zu veranlassen, wenn er dies beantragt hat oder die Vorführung sonst im Interesse der
    Rechtspflege geboten erscheint (Wertung). Ob die Maßgabe die Vorführung nach § 286 Abs 2 Satz 1 ersetzt (Lesart `ja`: Nur die Maßgabe gilt) oder ergänzt (`nein`: Es gilt auch § 286 Abs 2 Satz 1 mit dem Verzicht des
    Verteidigers), ist eine Eingabe (Wertung); bei `offen` ist das Ergebnis offen, soweit die Sichten verschieden ausgehen. Für den nicht verhafteten Angeklagten sagt der Satz nichts (`nichtGeregelt`).
    * @key p363c/abs1/satz2 -/
def vorfuehrungDesVerhaftetenAngeklagten (verhaftet beantragt verzichtDurchVerteidigerAusdruecklich : Bool) (imInteresseDerRechtspflegeGeboten massgabeErsetzt286Abs2 : Wertung) : Ausgang :=
  let massgabe := if verhaftet then vonWertungHinreichend (Wertung.oder (Wertung.ofBool beantragt) imInteresseDerRechtspflegeGeboten) else .nichtGeregelt
  let beide := anlaesseVerbinden massgabe (vorfuehrungNach286Abs2 verhaftet verzichtDurchVerteidigerAusdruecklich false)
  match massgabeErsetzt286Abs2 with
  | .ja => massgabe
  | .nein => beide
  | .offen => if massgabe = beide then massgabe else .offen

/-- § 363c Abs 2: Wenn der Oberste Gerichtshof den Antrag weder nach § 363b Abs 2 Z 1 oder 2 zurückweist noch als unbegründet erachtet, gibt er ihm statt, hebt die strafgerichtliche Entscheidung auf und verweist die Sache
    erforderlichenfalls an das Landesgericht oder Oberlandesgericht: Weist er weder zurück noch erachtet er den Antrag als unbegründet (Wertung), `besteht` die Pflicht zur Stattgabe; sonst sagt der Absatz nichts
    (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p363c/abs2 -/
def stattgabeNachGerichtstag (zurueckweisungNachZ1OderZ2 : Bool) (alsUnbegruendetErachtet : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool !zurueckweisungNachZ1OderZ2) (Wertung.nicht alsUnbegruendetErachtet))

/-- Rechtsprechung (RS0118443) zu § 363c: Dem Obersten Gerichtshof steht es frei, in der Sache selbst zu erkennen, wenn er über einen Erneuerungsantrag nicht schon in nichtöffentlicher Sitzung entschieden hat:
    `besteht` die Befugnis in diesem Fall; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 363c. -/
def inDerSacheSelbstErkennen (inNichtoeffentlicherSitzungEntschieden : Bool) : Ausgang := hinreichend !inNichtoeffentlicherSitzungEntschieden

/-! ## Sätze -/

/-- Ist der nachteilige Einfluss auszuschließen, besteht die Pflicht zur Erneuerung nie, für jede Eingabe der drei Voraussetzungen. -/
theorem erneuerung_nur_ohne_ausschluss (a b c : Bool) : erneuerungNachUrteil a b c .ja = .ausgeschlossen := by
  cases a <;> cases b <;> cases c <;> decide

/-- Ankläger, Anzeiger und Opfer sind für jede Lesart des § 282 Abs 1 nicht antragsberechtigt. -/
theorem anklaeger_nicht_antragsberechtigt (w : Wertung) :
    antragsberechtigt .anzeigerOderOpfer w = .ausgeschlossen ∧ antragsberechtigt .privatanklaegerSubsidiaranklaegerPrivatbeteiligterOderMedienGAntragsteller w = .ausgeschlossen := by
  constructor <;> rfl

/-- Der Antrag ohne Urteil des Gerichtshofs besteht nie von selbst: Welche Eingaben auch gewählt werden, `besteht` kommt nie heraus (nur notwendige Bedingungen). -/
theorem antrag_ohne_urteil_nie_besteht (a b c d e f g : Wertung) : zulaessigkeitOhneEgmrUrteil a b c d e f g ≠ .besteht := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> decide

/-- RS0133342 sagt »nur«: Ist der Rechtsbehelf effektiv und erforderlich (`ja`), liegt der Beginn nie fest, für jede Entscheidungsfolge; ist er es nicht, beginnt die Frist ab der früheren Entscheidung. -/
theorem massgebliche_entscheidung_nur_notwendig (e z : Datum) :
    (∀ d, massgeblicheEntscheidung e z .ja ≠ .fest d) ∧ massgeblicheEntscheidung e z .nein = .fest e := by
  refine ⟨?_, rfl⟩
  intro d h
  simp [massgeblicheEntscheidung] at h

/-- Brücke zu `Rechtsmittelgerichte.entscheidetMit` (§ 363a Abs 2 Satz 4, § 35 Abs 2 sinngemäß): Die Anhörung `besteht` genau dann, wenn die Pflicht besteht und das Rechtsmittelgericht in der Form entscheidet, die § 35 Abs 2 für die Bekanntmachung im Rechtsmittelverfahren vorsieht, für jede Person und jede Form. -/
theorem anhoerung_form_bruecke (a z : Person363a) (f : AustrianLawLean.StPO.Rechtsmittelgerichte.Entscheidungsform) :
    zuHoeren a z f = .besteht ↔ (anhoerungsPflicht a z = .besteht ∧ AustrianLawLean.StPO.Rechtsmittelgerichte.entscheidetMit f .rechtsmittelverfahren .bekanntmachung = .besteht) := by
  unfold zuHoeren
  cases h : anhoerungsPflicht a z <;> simp

/-- Ohne Strafverschlechterung wird das Verbot nicht ausgelöst: Eine nicht höhere Strafe nach beiden Größen ist nie `ausgeschlossen` (Brücke zu `strafeSchlechter`). -/
theorem keine_verschlechterung_nicht_ausgeschlossen (neu alt : Strafe) (h1 : neu.freiheitstage ≤ alt.freiheitstage) (h2 : neu.geldCent ≤ alt.geldCent) :
    strengereStrafeVerhaengbar neu alt = .nichtGeregelt := by
  simp [strengereStrafeVerhaengbar, strafeSchlechter, h1, h2, vonWertungVerbot]

/-- Beispiele zu § 363a: die Erneuerung bei Urteil, Verletzung durch ein Strafgericht und Antrag; ist der Einfluss auszuschließen, nicht; fehlt eine Voraussetzung, nichts; offen bleibt offen; die Zuständigkeit und die
    Einbringungsstelle; die Antragsberechtigten je Person und Lesart; die Anhörung und ihre Form nach § 35 Abs 2 (Verfügung, nicht Beschluss oder Urteil); die Rechtssätze zur Grundrechtsbeschwerde, zum offenen
    Hauptverfahren, zur Verfahrensverzögerung, zur Aufhebung und zur Verfahrenshilfe. -/
theorem erneuerung_beispiele :
    erneuerungNachUrteil true true true .nein = .besteht ∧ erneuerungNachUrteil true true true .ja = .ausgeschlossen ∧ erneuerungNachUrteil true true true .offen = .offen ∧
    erneuerungNachUrteil false true true .nein = .nichtGeregelt ∧ erneuerungNachUrteil true false true .nein = .nichtGeregelt ∧ erneuerungNachUrteil true true false .nein = .nichtGeregelt ∧
    zustaendigFuerAntrag .oberstesGericht = .besteht ∧ zustaendigFuerAntrag .anderesGericht = .nichtGeregelt ∧ einzubringenBei363a .oberstesGericht = .besteht ∧ einzubringenBei363a .anderesGericht = .nichtGeregelt ∧
    antragsberechtigt .betroffener .offen = .besteht ∧ antragsberechtigt .generalprokurator .nein = .besteht ∧
    antragsberechtigt .gesetzlicherVertreterDesBetroffenen .ja = .besteht ∧ antragsberechtigt .gesetzlicherVertreterDesBetroffenen .nein = .nichtGeregelt ∧
    antragsberechtigt .gesetzlicherVertreterDesBetroffenen .offen = .offen ∧ antragsberechtigt .andere .ja = .nichtGeregelt ∧
    anhoerungsPflicht .generalprokurator .betroffener = .besteht ∧ anhoerungsPflicht .betroffener .generalprokurator = .besteht ∧ anhoerungsPflicht .betroffener .betroffener = .nichtGeregelt ∧
    zuHoeren .generalprokurator .betroffener .verfuegung = .besteht ∧ zuHoeren .betroffener .generalprokurator .verfuegung = .besteht ∧
    zuHoeren .generalprokurator .betroffener .beschluss = .ausgeschlossen ∧ zuHoeren .betroffener .generalprokurator .urteil = .ausgeschlossen ∧
    zuHoeren .betroffener .betroffener .verfuegung = .nichtGeregelt ∧
    grundrechtsbeschwerdeAlsErneuerungsantrag true = .ausgeschlossen ∧ grundrechtsbeschwerdeAlsErneuerungsantrag false = .nichtGeregelt ∧
    erneuerungWaehrendOffenemHauptverfahren .ja = .ausgeschlossen ∧ erneuerungWaehrendOffenemHauptverfahren .nein = .nichtGeregelt ∧ erneuerungWaehrendOffenemHauptverfahren .offen = .offen ∧
    erneuerungBeiVerfahrensverzoegerung true = .ausgeschlossen ∧ erneuerungBeiVerfahrensverzoegerung false = .nichtGeregelt ∧
    aufhebungGrundrechtswidrigerEntscheidung .schuldspruchZumVorteilDesAngeklagten false = .besteht ∧
    aufhebungGrundrechtswidrigerEntscheidung .mitSchuldspruchUntrennbarVerbundenerZuspruch false = .besteht ∧
    aufhebungGrundrechtswidrigerEntscheidung .zivilrechtlicherNichtAkzessorischerAnspruch true = .besteht ∧
    aufhebungGrundrechtswidrigerEntscheidung .zivilrechtlicherNichtAkzessorischerAnspruch false = .nichtGeregelt ∧
    verfahrenshilfeZuBewilligen .ja .nein = .nichtGeregelt ∧ verfahrenshilfeZuBewilligen .nein .nein = .ausgeschlossen ∧ verfahrenshilfeZuBewilligen .ja .ja = .ausgeschlossen ∧
    verfahrenshilfeZuBewilligen .offen .nein = .offen ∧ verfahrenshilfeZuBewilligen .nein .offen = .ausgeschlossen := by
  decide

/-- Beispiele zum Antrag ohne Urteil: Alle Bedingungen erfüllt: nichts (`nichtGeregelt`); fehlt eine (Rechtsweg, Frist, Darlegung, Gegenstand, Nachteil): ausgeschlossen; der Nachteil durch die Ausnahme (die Achtung der
    Menschenrechte erfordert die Prüfung und die Sache wurde schon gebührend geprüft); offen bleibt offen; die Frist von sechs Monaten (Entscheidung am 15. Jänner 2026: Ende am 15. Juli 2026) und von vier (Ende am 15. Mai 2026);
    der Beginn der Frist (ein nicht effektiver oder nicht erforderlicher Rechtsbehelf verschiebt ihn nicht; ein effektiver und erforderlicher lässt den Beginn zwischen den zwei Entscheidungen liegen, die Rechtzeitigkeit ist dann `offen`, wo die Tage verschieden entscheiden). -/
theorem ohne_urteil_beispiele :
    zulaessigkeitOhneEgmrUrteil .ja .ja .ja .ja .ja .nein .nein = .nichtGeregelt ∧ zulaessigkeitOhneEgmrUrteil .nein .ja .ja .ja .ja .nein .nein = .ausgeschlossen ∧
    zulaessigkeitOhneEgmrUrteil .ja .nein .ja .ja .ja .nein .nein = .ausgeschlossen ∧ zulaessigkeitOhneEgmrUrteil .ja .ja .nein .ja .ja .nein .nein = .ausgeschlossen ∧
    zulaessigkeitOhneEgmrUrteil .ja .ja .ja .nein .ja .nein .nein = .ausgeschlossen ∧ zulaessigkeitOhneEgmrUrteil .ja .ja .ja .ja .nein .nein .nein = .ausgeschlossen ∧
    zulaessigkeitOhneEgmrUrteil .ja .ja .ja .ja .nein .ja .ja = .nichtGeregelt ∧ zulaessigkeitOhneEgmrUrteil .ja .ja .ja .ja .nein .ja .nein = .ausgeschlossen ∧
    zulaessigkeitOhneEgmrUrteil .offen .ja .ja .ja .ja .nein .nein = .offen ∧ zulaessigkeitOhneEgmrUrteil .nein .offen .ja .ja .ja .nein .nein = .ausgeschlossen ∧
    fristEnde ⟨2026, 1, 15⟩ 6 = ⟨2026, 7, 15⟩ ∧ fristEnde ⟨2026, 1, 15⟩ 4 = ⟨2026, 5, 15⟩ ∧
    innerhalbDerFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ 6 = true ∧ innerhalbDerFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ 6 = false ∧ innerhalbDerFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ 4 = false ∧
    massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .ja = .zwischen ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ ∧ massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .nein = .fest ⟨2026, 1, 15⟩ ∧
    massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .offen = .zwischen ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ ∧ massgeblicheEntscheidung ⟨2026, 3, 1⟩ ⟨2026, 1, 15⟩ .ja = .zwischen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ∧
    innerhalbDerFristAb (.fest ⟨2026, 1, 15⟩) ⟨2026, 7, 15⟩ 6 = .ja ∧ innerhalbDerFristAb (.fest ⟨2026, 1, 15⟩) ⟨2026, 7, 16⟩ 6 = .nein ∧
    innerhalbDerFristAb (massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .ja) ⟨2026, 7, 15⟩ 6 = .ja ∧
    innerhalbDerFristAb (massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .ja) ⟨2026, 8, 1⟩ 6 = .offen ∧
    innerhalbDerFristAb (massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .offen) ⟨2026, 9, 2⟩ 6 = .nein ∧
    innerhalbDerFristAb (massgeblicheEntscheidung ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ .nein) ⟨2026, 8, 1⟩ 6 = .nein := by
  decide +kernel

/-- Beispiele zu §§ 363b und 363c: die nichtöffentliche Beratung nur bei beantragtem Beschluss; die Zurückweisung nach jedem der drei Gründe (Z 1 nur beim Antrag des Betroffenen), offen, keiner; die Stattgabe bei Feststehen;
    das Verschlechterungsverbot (10 gegen 5 Tage schlechter, gleich oder weniger nicht, gegenläufig offen); der Formakt; der Gerichtstag; die Ladung des nicht verhafteten Angeklagten; die Vorführung nach der Maßgabe
    (beantragt, geboten, nicht verhaftet), nach beiden Lesarten (ersetzt, ergänzt: § 286 Abs 2 Satz 1 mit und ohne Verzicht) und offen; die Stattgabe nach dem Gerichtstag; das Erkennen in der Sache. -/
theorem verfahren_363b_beispiele :
    nichtoeffentlicheBeratung true = .nichtGeregelt ∧ nichtoeffentlicheBeratung false = .ausgeschlossen ∧
    zurueckweisung true false .nichtGeregelt .nein = .besteht ∧ zurueckweisung true true .nichtGeregelt .nein = .nichtGeregelt ∧ zurueckweisung false false .nichtGeregelt .nein = .nichtGeregelt ∧
    zurueckweisung false true .ausgeschlossen .nein = .besteht ∧ zurueckweisung false true .nichtGeregelt .ja = .besteht ∧ zurueckweisung false true .nichtGeregelt .offen = .offen ∧
    zurueckweisung false true .offen .nein = .offen ∧ zurueckweisung false true .besteht .nein = .nichtGeregelt ∧
    stattgabeInNichtoeffentlicherBeratung .ja = .besteht ∧ stattgabeInNichtoeffentlicherBeratung .nein = .nichtGeregelt ∧ stattgabeInNichtoeffentlicherBeratung .offen = .offen ∧
    strengereStrafeVerhaengbar ⟨10, 0⟩ ⟨5, 0⟩ = .ausgeschlossen ∧ strengereStrafeVerhaengbar ⟨5, 0⟩ ⟨5, 0⟩ = .nichtGeregelt ∧ strengereStrafeVerhaengbar ⟨4, 0⟩ ⟨5, 0⟩ = .nichtGeregelt ∧
    strengereStrafeVerhaengbar ⟨10, 0⟩ ⟨5, 100⟩ = .offen ∧
    formaktFuerFolgeanordnungen true = .ausgeschlossen ∧ formaktFuerFolgeanordnungen false = .nichtGeregelt ∧
    gerichtstagAnzuberaumen false = .besteht ∧ gerichtstagAnzuberaumen true = .nichtGeregelt ∧
    ladungDesNichtVerhaftetenAngeklagten false = .besteht ∧ ladungDesNichtVerhaftetenAngeklagten true = .nichtGeregelt ∧
    vorfuehrungDesVerhaftetenAngeklagten true true false .nein .ja = .besteht ∧ vorfuehrungDesVerhaftetenAngeklagten true false false .ja .ja = .besteht ∧
    vorfuehrungDesVerhaftetenAngeklagten true false false .nein .ja = .nichtGeregelt ∧ vorfuehrungDesVerhaftetenAngeklagten true false false .nein .nein = .besteht ∧
    vorfuehrungDesVerhaftetenAngeklagten true false true .nein .nein = .nichtGeregelt ∧ vorfuehrungDesVerhaftetenAngeklagten true false false .nein .offen = .offen ∧
    vorfuehrungDesVerhaftetenAngeklagten false true false .ja .ja = .nichtGeregelt ∧ vorfuehrungDesVerhaftetenAngeklagten true true false .nein .offen = .besteht ∧
    stattgabeNachGerichtstag false .nein = .besteht ∧ stattgabeNachGerichtstag true .nein = .nichtGeregelt ∧ stattgabeNachGerichtstag false .ja = .nichtGeregelt ∧
    stattgabeNachGerichtstag false .offen = .offen ∧
    inDerSacheSelbstErkennen false = .besteht ∧ inDerSacheSelbstErkennen true = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.StPO.ErneuerungStrafverfahren
