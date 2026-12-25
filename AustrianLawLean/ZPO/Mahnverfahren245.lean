import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Mahnverfahren: Erschleichen, Zahlungsbefehl, Einspruch und Automation (§§ 245 bis 251 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 245 (`NOR40106063`), § 246 (`NOR40030227`), § 247 (`NOR40030229`), § 249 (`NOR40030232`), § 250 (`NOR40030233`), § 251 (`NOR40243659`).

Zitate:
* **§ 245 ZPO:**
  * § 245 Abs 1: „Hat eine Partei durch unrichtige oder unvollständige Angaben in der Klage die Erlassung eines bedingten Zahlungsbefehls über eine oder mehrere Forderungen samt Zinsen oder bestimmter Kosten erschlichen oder zu erschleichen versucht, insbesondere durch die Geltendmachung einer Nebenforderung im Sinne des § 54 Abs. 2 JN als Teil der Hauptforderung, ohne dies gesondert anzuführen, so hat das Gericht über sie eine Mutwillensstrafe von mindestens 100 Euro zu verhängen.“
  * § 245 Abs 2: „Vermutet das Gericht insbesondere schon auf Grund der Klagsangaben, dass ein solcher bedingter Zahlungsbefehl erschlichen werden soll, so kann die Klage mit der Anweisung zurückgestellt werden, die gleichzeitig zu bezeichnenden, für die Entkräftung der Vermutung erheblichen tatsächlichen Angaben zu machen.“
  * § 245 Abs 3: „Wird der Anweisung trotz vorheriger Bekanntgabe des drohenden Nachteils nicht oder nicht ausreichend entsprochen, so ist die anhängige beziehungsweise wieder eingebrachte Klage zurückzuweisen.“
  * § 245 Abs 4: „Gegen die nach Abs. 2 ergangenen Beschlüsse ist ein abgesondertes Rechtsmittel nicht statthaft.“
* **§ 246 ZPO:**
  * § 246 Satz 1: „Der Zahlungsbefehl hat neben den für Beschlüsse geforderten Angaben zu enthalten:“
  * § 246 Z 1: „die Aufschrift … Bedingter Zahlungsbefehl … ;“
  * § 246 Z 2: „den Auftrag an den Beklagten, binnen 14 Tagen nach Zustellung des Zahlungsbefehls bei sonstiger Exekution die Forderung samt Zinsen und die vom Gericht bestimmten Kosten zu zahlen oder, wenn er die geltend gemachten Ansprüche bestreitet, gegen den Zahlungsbefehl binnen vier Wochen Einspruch zu erheben; werden mehrere Forderungen eingeklagt, so sind diese gesondert anzuführen;“
  * § 246 Z 3: „den Beisatz, dass der Zahlungsbefehl nur durch Erhebung des Einspruchs außer Kraft gesetzt werden kann;“
  * § 246 Z 4: „die Belehrung, dass der Einspruch den Inhalt der Klagebeantwortung haben muss und die Vertretung durch einen Rechtsanwalt geboten ist;“
  * § 246 Z 5: „den Hinweis, dass im Fall der Erhebung des Einspruchs das ordentliche Verfahren über die Klage stattfinden wird.“
* **§ 247 ZPO:**
  * § 247 Abs 1 Satz 1: „Zahlungsbefehle können in gekürzter Form und mit Benützung einer Ausfertigung der Klage oder einer Rubrik ausgefertigt werden.“
  * § 247 Abs 1 Satz 2: „Für diejenigen Fälle, für die keine Verordnung nach § 250 gilt, ist das Nähere durch Verordnung so zu regeln, dass die leichte und sichere Erfassbarkeit des Inhalts des Zahlungsbefehls für die Parteien gewährleistet ist und überflüssiger Arbeitsaufwand bei der Herstellung der Ausfertigungen vermieden wird.“
  * § 247 Abs 2: „Der Zahlungsbefehl ist dem Beklagten mit der Klage zuzustellen.“
  * § 247 Abs 3: „Gegen die Erlassung des Zahlungsbefehls ist ein Rechtsmittel nicht zulässig, doch kann die im Zahlungsbefehl enthaltene Kostenentscheidung mit Rekurs angefochten werden.“
* **§ 249 ZPO:**
  * § 249 Abs 1 Satz 1: „Mit der rechtzeitigen Erhebung des Einspruchs tritt der Zahlungsbefehl außer Kraft, soweit sich der Einspruch nicht ausdrücklich nur gegen einen Teil des Klagebegehrens richtet.“
  * § 249 Abs 1 Satz 2: „Verspätet erhobene Einsprüche sind ohne Verhandlung mit Beschluss zurückzuweisen.“
  * § 249 Abs 2: „Ist ordnungsgemäß Einspruch erhoben worden, so hat der Vorsitzende nach den §§ 257 ff vorzugehen.“
  * § 249 Abs 3: „Auf die Zurücknahme des Einspruchs finden die Vorschriften über die Zurücknahme der Berufung (§ 484) entsprechende Anwendung.“
* **§ 250 ZPO:**
  * § 250 Abs 1: „Das Mahnverfahren kann mit Hilfe automationsunterstützter Datenverarbeitung durchgeführt werden.“
  * § 250 Abs 2 Satz 1: „Der Bundesminister für Justiz wird ermächtigt, zur Ermöglichung einer zweckmäßigeren Behandlung der Eingaben (§ 74) im Mahnverfahren mit Verordnung Formblätter einzuführen, deren sich der Kläger bei solchen Eingaben zu bedienen hat.“
  * § 250 Abs 2 Satz 2: „Diese Formblätter sind so auszugestalten, dass sie der Kläger auch leicht und sicher verwenden kann.“
* **§ 251 ZPO:**
  * § 251 Satz 1: „Für das Mahnverfahren, das mit Hilfe automationsunterstützter Datenverarbeitung durchgeführt wird, gelten folgende Besonderheiten:“
  * § 251 Z 2: „An die Stelle der Zustellung der Klage tritt die Zustellung des Zahlungsbefehls, wenn dieser den Klagsinhalt vollständig wiedergibt oder ihm eine Abschrift der Klage sowie Abschriften ihrer Beilagen angeschlossen sind; das gilt sinngemäß für andere Anträge im Mahnverfahren und die hierüber ergehenden Beschlüsse.“
  * § 251 Z 3: „Ergeht ein Auftrag zur Verbesserung einer Eingabe (§ 84), weil sich der Kläger nicht des hiefür eingeführten Formblatts bedient hat, so ist diesem Auftrag das entsprechende Formblatt anzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Voraussetzungen des Zahlungsbefehls (§ 244) und die Einspruchsfrist (§ 248) stehen in `Verfahrensgang`; die Höchstgrenze der Mutwillensstrafe (§ 220) in `Strafen220`. Das Europäische Mahnverfahren (§ 252) steht in `EuropaeischesMahnverfahren252`.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 245 (5 Treffer), § 246 (1), § 247 (2), § 249 (5), § 250 (1), § 251 (0). 0 Treffer zu § 251 heißt nur: Unter „ZPO §251“ ist im RIS (Justiz) nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt. Nicht abgefragt: VwGH und VfGH. Mehrere Rechtssätze stammen nicht vom OGH, sondern von Gerichten zweiter Instanz (Landes- und Oberlandesgerichte); sie sind als solche bezeichnet und binden den OGH nicht. Rechtssätze im Wortlaut:
* § 245, Gericht zweiter Instanz **RKR0000208** (`ECLI:AT:LG00129:2005:RKR0000013`, 1R94/05m; 2005-07-22): »Wird der Anweisung trotz Androhung der Zurückweisungsmöglichkeit nicht bzw. nicht ausreichend Folge geleistet, so ist die Klage zwingend (arg "ist") zurückzuweisen, und zwar nach dem klaren Gesetzeswortlaut zur Gänze und nicht etwa nur hinsichtlich des von der Vermutung nach Abs 2 betroffenen Teiles.« Einordnung: Wird der Anweisung (Abs 2) trotz Androhung nicht oder nicht ausreichend entsprochen, ist die Klage zwingend und zur Gänze zurückzuweisen; modelliert in `klageZurueckzuweisen` und `zurueckgewiesenerBetrag`.
* § 245, Gericht zweiter Instanz **RW0000668** (`ECLI:AT:OLG0009:2005:RW0000668`, 7Ra142/05m; 2005-10-19): »1.) Der Aufwand des Klagevertreters für eine Internet-Firmenbuchabfrage betreffend die genaue Bezeichnung der beklagten Partei bei einer Drittschuldner-Mahnklage ist vom Einheitssatz gemäß §23 Abs. 1 RATG erfasst. Selbst wenn man von einer Nichterfassung durch den Einheitssatz ausgehen würde, wäre die Abfrage in der Entlohnung für die Verfassung der Klage selbst enthalten. 2.) Die (versuchte) Erschleichung eines Zahlungsbefehles im Sinne des §245 Abs. 1 ZPO kommt dann nicht in Betracht, wenn ein Teil der aufgeschlüsselt verzeichneten Kosten ohnedies nicht ersatzfähig ist, sodass es auf die Richtigkeit der zugrunde liegenden Behauptungen über die Erbringung der diesen Kosten zugrunde liegenden Leistung nicht ankommt.« Einordnung: Die versuchte Erschleichung kommt nicht in Betracht, wenn ein Teil der aufgeschlüsselt verzeichneten Kosten ohnedies nicht ersatzfähig ist; stützt die Wertung `erschlichenOderVersucht` (Eingabe von `mutwillensstrafeVerhaengen`), keine Regel des Modells.
* § 245, Gericht zweiter Instanz **RES0000078** (`ECLI:AT:LG00309:2005:RES0000078`, 13R230/05d; 2005-10-12): »Vor Erlassung eines Zahlungsbefehles ist zu prüfen, ob das Begehren rechtlich schlüssig ist und vor allem auch, ob es nicht gegen zwingendes Recht verstößt. Im Mahnverfahren kommt eine Abweisung eines Antrages auf Erlassung des Zahlungsbefehls nicht in Betracht, falls das Gericht - aus welchen Gründen auch immer - der Meinung ist, dass ein Zahlungsbefehl nicht bzw. nicht über das gesamte Klagebegehren zu erlassen ist. Das Schwergewicht der Prüfung nach § 245 ZPO liegt auf der Prüfung der Höhe der geltend gemachten Nebenforderungen.« Einordnung: Im Mahnverfahren kommt keine Abweisung des Antrags auf Erlassung des Zahlungsbefehls in Betracht, das Schwergewicht der Prüfung nach § 245 liegt bei der Höhe der Nebenforderungen; nicht modelliert (Prüfpflicht vor Erlassung, siehe § 244 in `Verfahrensgang`).
* § 246, Gericht zweiter Instanz **RW0000374** (`ECLI:AT:OLG0009:2007:RW0000374`, 7Ra16/07k; 2007-03-01): »Nach Zustellung eines Zahlungsbefehles per Konkurseröffnung ist nach Fällung des Fortsetzungsbeschlusses die Erhebung eines Einspruches bzw der Ablauf der Einspruchsfrist abzuwarten. Der Einspruch ist der einzige im Gesetz vorgesehene Rechtsbehelf gegen einen Zahlungsbefehl, wird ein solcher nicht erhoben, erwächst der Zahlungsbefehl ipso iure in Rechtskraft.« Einordnung: Der Einspruch ist der einzige im Gesetz vorgesehene Rechtsbehelf gegen den Zahlungsbefehl; wird er nicht erhoben, erwächst der Zahlungsbefehl ipso iure in Rechtskraft; modelliert in `ausserKraftSetzbar` und `inRechtskraftOhneEinspruch`.
* § 249, Gericht zweiter Instanz **RW0000502** (`ECLI:AT:OLG0009:2011:RW0000502`, 1R292/10h; 2011-03-15): »Auch ein Einspruch, der nur die Information enthält, dass Einspruch erhoben werde („leerer Einspruch“), setzt den bedingten Zahlungsbefehl außer Kraft.« Einordnung: Auch der „leere Einspruch“ setzt den bedingten Zahlungsbefehl außer Kraft; modelliert in `betragAusserKraft` (`leerer_einspruch_setzt_ausser_kraft`).
* § 249, Gericht zweiter Instanz **RWZ0000226** (`ECLI:AT:LG00003:2022:RWZ0000226`, 34R67/22p; 2022-10-11): »Richtet sich ein Teileinspruch gegen einen bedingten Zahlungsbefehl ausschließlich gegen die Nebenforderung, so tritt Teilrechtskraft des Zahlungsbefehls nicht nur hinsichtlich der Hauptsache, sondern auch hinsichtlich der Kostenentscheidung ein, da für diese Kosten nach § 54 Abs 2 JN nur der Erfolg betreffend die Hauptforderung relevant ist, sodass die diesbezügliche Kostenentscheidung durch die bloße Beeinspruchung einer Nebenforderung nicht einmal mittelbar tangiert wird.« Einordnung: Richtet sich der Teileinspruch ausschließlich gegen die Nebenforderung, tritt Teilrechtskraft auch hinsichtlich der Kostenentscheidung ein; modelliert in `teilrechtskraftKosten`.
* § 249, Gericht zweiter Instanz **RL0000146** (`ECLI:AT:OLG0459:2014:RL0000146`, 4R48/14b; 2014-05-07): »Tritt ein Zahlungsbefehl infolge Einspruchs außer Kraft, ist ein Kostenrekurs mangels einer anfechtbaren Entscheidung zurückzuweisen. § 50 Abs 2 ZPO ist nicht anzuwenden.« Einordnung: Tritt der Zahlungsbefehl infolge Einspruchs außer Kraft, ist ein Kostenrekurs mangels anfechtbarer Entscheidung zurückzuweisen; modelliert in `kostenrekursZulaessig`.
* § 249, OGH **RS0126660** (`ECLI:AT:OGH0002:2011:RS0126660`, 2Ob103/10a; 2011-02-17): »Die Zurückziehung des gegen den Zahlungsbefehl erhobenen Einspruchs bewirkt, dass der Zahlungsbefehl rückwirkend in Rechtskraft erwächst.« Einordnung: Die Zurückziehung des Einspruchs lässt den Zahlungsbefehl rückwirkend in Rechtskraft erwachsen; modelliert in `rechtskraftNachZuruecknahme`.
* § 249, OGH **RS0121468** (`ECLI:AT:OGH0002:2006:RS0121468`, 10Ob58/06m; 2006-11-14): »Die Rechtskraft des Beschlusses, womit ein Einspruch gegen einen Zahlungsbefehl als verspätet oder unzulässig zurückgewiesen wird, hat ipso iure die Konsequenz, dass der Zahlungsbefehl damit in Rechtskraft erwachsen ist. Dieser Umstand kann auch durch einen später gestellten Antrag auf Aufhebung der Bestätigung der Vollstreckbarkeit des Zahlungsbefehles im Sinne des § 7 Abs 3 EO nicht mehr korrigiert werden.« Einordnung: Die Rechtskraft des Beschlusses, der den Einspruch als verspätet oder unzulässig zurückweist, lässt den Zahlungsbefehl ipso iure in Rechtskraft erwachsen, später nicht mehr korrigierbar (§ 7 Abs 3 EO); modelliert in `rechtskraftNachZurueckweisung`.
* § 250, Gericht zweiter Instanz **RKO0000024** (`ECLI:AT:LG00119:2021:RKO0000024`, 22R302/20x; 2021-01-12): »Beantragt der Kläger in der Mahnklage an Prozesskostenersatz nicht nur die Pauschalgebühr sondern auch - wenn auch außerhalb des Feldes "beantragte Kosten" - die Kosten der anwaltlichen Vertretung, bestimmt das Erstgericht die Kosten "antragsgemäß", weisen aber die Ausfertigungen des Zahlungsbefehls an zugesprochenen Kosten lediglich die Pauschalgebühr aus, so fehlt es einem vom Kläger erhobenen Kostenrekurs an der Beschwer. Derartige Mängel der Ausfertigung können nur durch Berichtigung der Ausfertigungen des Zahlungsbefehls behoben werden.« Einordnung: Bestimmt das Gericht die Kosten antragsgemäß und weist nur die Ausfertigung weniger aus, fehlt dem Kostenrekurs die Beschwer; Mängel der Ausfertigung sind durch Berichtigung der Ausfertigung zu beheben; modelliert in `kostenrekursBeschwer`.
* § 245, gelesen, nicht verwertet: RFE0100010 (kein Prozesskostenersatz im Verfahren über eine Mutwillensstrafe) steht schon in `Strafen220` (`kostenersatz`); RS0123207 (disziplinarrechtlicher Vorwurf wegen vorprozessualer Kosten in der Mahnklage) betrifft das Disziplinarrecht der Rechtsanwälte, nicht § 245.
* § 247, gelesen, nicht verwertet: RS0002394 (Prozesskostenvorschuss nach der Zürcher ZPO) nennt „§ 247“ des Schweizer Rechts, nicht der ZPO, und RS0039823 (Anordnungen des beauftragten Richters) nennt „§ 247“ in einer früheren Fassung der ZPO; beide betreffen nicht den Zahlungsbefehl. Nicht modelliert.
* § 249, gelesen, nicht verwertet: RS0126337 (Mahnklage gegen den Gemeinschuldner, Berichtigung der Parteibezeichnung und Verfahrensfortsetzung) betrifft das Insolvenzrecht (§§ 6, 11 IO), nicht die Wirkung des Einspruchs; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **„rechtzeitig“ und die Frist (§ 249 Abs 1):** § 249 nennt die Frist nicht; sie steht in § 246 Z 2 und § 248 Abs 2 (vier Wochen ab Zustellung). Das Modell rechnet das Ende mit `tagesfristEnde` (Tag der Zustellung zählt nicht mit, § 125 Abs 1; fällt das rechnerische Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet die Frist am nächsten anderen Tag, § 126 Abs 2), wie die Namhaftmachungsfrist in `EuropaeischesMahnverfahren252`. Nicht modelliert ist, dass die Zustellung selbst (Zustellmängel, Heilung) strittig sein kann; der Zustellungstag ist Eingabe.
* **Zurückweisung „zur Gänze“ (§ 245 Abs 3):** Der Text sagt nur, die Klage sei zurückzuweisen; dass das auch bei einem nur teilweise betroffenen Begehren zur Gänze gilt, folgt aus dem Wortlaut („die … Klage“) und aus RKR0000208 (Gericht zweiter Instanz). Das Modell folgt dieser Lesart (`zurueckgewiesenerBetrag`, `unabhaengig_vom_betroffenen_teil`).
* **Verweis auf § 484 (§ 249 Abs 3):** Der Text verweist auf die „Vorschriften über die Zurücknahme der Berufung“, ohne sie zu wiederholen; § 484 steht nicht in diesem Paket (nicht abgefragt). Das Modell nimmt nur die Wirkung aus RS0126660 (rückwirkende Rechtskraft).

## Befunde

* **Mutwillensstrafe und Zurückstellung (`mutwillensstrafe_beispiele`, `strafbetrag_beispiele`, `zurueckstellung_beispiele`, `zurueckweisung_beispiele`, `zurueckweisung_monoton`, `unabhaengig_vom_betroffenen_teil`, `rechtsmittel_245_beispiele`):** Wer die Erlassung eines bedingten Zahlungsbefehls durch unrichtige oder unvollständige Angaben erschleicht oder zu erschleichen versucht, wird mit mindestens 100 Euro (und nach § 220 höchstens 4 000 Euro) bestraft; bei Vermutung kann die Klage zurückgestellt werden, bei fruchtloser Anweisung ist sie zur Gänze zurückzuweisen, ohne abgesondertes Rechtsmittel.
* **Inhalt des Zahlungsbefehls (`zahlungsbefehl_beispiele`, `mindestinhalt_gdw`, `zahlungsfristen_grenzen`, `ausserkraft_beispiele`):** Der Zahlungsbefehl braucht die Aufschrift, den Auftrag (14 Tage zahlen oder vier Wochen Einspruch, bei sonstiger Exekution, mehrere Forderungen gesondert), den Beisatz, die Belehrung und den Hinweis; fehlt eines, nennt `fehlend` genau die fehlende Angabe.
* **Ausfertigung, Rechtsmittel, Einspruch (`ausfertigung_beispiele`, `zustellung_beispiele`, `anfechtung_beispiele`, `kostenrekurs_beispiele`, `einspruch_frist_beispiele`, `einspruch_frist_feiertag`, `einspruch_zurueckweisung_beispiele`, `ausser_kraft_beispiele`, `leerer_einspruch_setzt_ausser_kraft`, `teilrechtskraft_beispiele`, `rechtskraft_beispiele`, `vorgehen_beispiele`):** Der Zahlungsbefehl kann gekürzt ausgefertigt werden und ist mit der Klage zuzustellen; gegen die Erlassung gibt es kein Rechtsmittel, wohl aber gegen die Kostenentscheidung (nicht mehr, wenn der Zahlungsbefehl durch den Einspruch außer Kraft getreten ist). Der Einspruch ist binnen vier Wochen ab Zustellung zu erheben, endet die Frist an einem freien Tag, am nächsten anderen Tag noch rechtzeitig. Der rechtzeitige Einspruch setzt ihn außer Kraft (ganz, auch der leere Einspruch, oder nur im ausdrücklich bekämpften Teil), der verspätete wird ohne Verhandlung zurückgewiesen.
* **Automation (`automation_beispiele`, `formblatt_beispiele`, `klageersatz_beispiele`, `formblattBeizuschliessen_beispiele`):** Das Mahnverfahren kann automationsunterstützt durchgeführt werden; das Formblatt ist nur Pflicht, wenn der Bundesminister es eingeführt hat; die Zustellung des Zahlungsbefehls ersetzt die Zustellung der Klage, wenn er den Klagsinhalt vollständig wiedergibt oder ihm eine Abschrift der Klage samt Beilagen angeschlossen ist.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; Anforderungen und Gebote: `besteht` erfüllt oder angeordnet, `ausgeschlossen` verfehlt oder untersagt.
* Beträge in Cent, Tage als `Nat`; die Mindestgrenze von 100 Euro nennt der Text selbst, die Höchstgrenze kommt aus § 220 (`Strafen220.mutwillensstrafeZulaessig`).
* Ob die Erlassung „erschlichen“ oder zu erschleichen versucht wurde und ob das Gericht eine Erschleichung „vermutet“, sind Wertungen (Voreinstellung offen).

## Nicht modelliert

* @nicht-modelliert p247/abs1/satz2: Verordnungsauftrag an den Verordnungsgeber (Regelung des Näheren zur Ausfertigung); er gibt weder Parteien noch Gericht eine prüfbare Voraussetzung, und die Verordnung selbst steht nicht im Paket.
* @nicht-modelliert p250/abs2/satz2: Gestaltungsauftrag an den Verordnungsgeber (Formblätter sind so auszugestalten, dass der Kläger sie leicht und sicher verwenden kann); keine Voraussetzung und keine Rechtsfolge für Verfahrensbeteiligte.
* @nicht-modelliert p251/t1: Hinweis des RIS auf die Aufhebung der Z 4 und 5 durch BGBl. I Nr. 128/2004 (und Z 1 durch BGBl. I Nr. 61/2022 in Satz 1); aufgehobene Bestimmungen haben keinen Gehalt mehr.

## Mutationstest

`tools/mutiere.py`: 79 Mutanten, 77 gültig, 77 getötet, 0 überlebt, 2 ungültig. Sätze ohne brechenden Mutanten (6 von 28): `zurueckstellung_beispiele`, `zurueckweisung_monoton`, `unabhaengig_vom_betroffenen_teil`, `mindestinhalt_gdw`, `ausfertigung_beispiele`, `anfechtung_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (eine Ausgabe oder Wertungszuordnung geändert) und von Sätzen des Moduls gebrochen: `klageZurueckstellbar` (`zurueckstellung_beispiele`); `mindestinhalt` (`mindestinhalt_gdw`, `zahlungsbefehl_beispiele`); `ausfertigungMoeglich` (`ausfertigung_beispiele`); `rechtsmittelGegenZahlungsbefehl` (`anfechtung_beispiele`, `kostenrekurs_beispiele`). Die Monotonie- und Unabhängigkeitssätze brechen Handmutanten (der Fall `offen` wird `besteht`, oder ein bisher ungenutzter Parameter wird benutzt): `klageZurueckzuweisen` (`zurueckweisung_beispiele`, `zurueckweisung_monoton`); `zurueckgewiesenerBetrag` (`unabhaengig_vom_betroffenen_teil`, `zurueckweisung_ganze_klage`, `zurueckweisung_monoton`). Nicht mutiert (`--ohne`): `beispielZahlungsbefehl`.

Nach dem Review (Befunde 2, 11 a) neu mutiert: `einspruchFristEnde`, `einspruchRechtzeitig`, `zurueckgewiesenerBetrag` (10 Mutanten des Werkzeugs, 7 gültig, 6 getötet; der Überlebende vertauscht die Argumente von `tagesfristEnde`, das Ende hängt nur von der Summe ab: gleichwertig). Handmutanten, von Sätzen gebrochen: `zurueckgewiesenerBetrag` (`none` zu `some 0`: `zurueckweisung_ganze_klage`), `einspruchRechtzeitig` (`≤` zu `<`, ohne Zustellungsgrenze: `einspruch_frist_beispiele`, `einspruch_frist_feiertag`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 245 bis 251 ZPO, Gericht zweiter Instanz RKR0000208, RW0000374, RS0126660, RS0121468 | `mutwillensstrafe_beispiele`, `zahlungsbefehl_beispiele`, `ausser_kraft_beispiele`, `einspruch_frist_beispiele`

namespace AustrianLawLean.ZPO.Mahnverfahren245

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)

/-! ## Erschleichen eines Zahlungsbefehls (§ 245) -/

/-- Mindestbetrag der Mutwillensstrafe nach § 245 Abs 1: 100 Euro in Cent.
    * @key p245/abs1 -/
def mindestStrafeCent : Nat := 10000

/-- Ist eine Mutwillensstrafe zu verhängen? Hat eine Partei durch unrichtige oder unvollständige Angaben in der Klage (Tatsache) die Erlassung eines bedingten Zahlungsbefehls erschlichen oder zu erschleichen versucht (Wertung `erschlichenOderVersucht`), hat das Gericht zu strafen (`besteht`).
    Ohne unrichtige oder unvollständige Angaben greift die Norm nicht (`nichtGeregelt`); sonst folgt der Ausgang der Wertung (ja `besteht`, nein `nichtGeregelt`, offen `offen`).
    * @key p245/abs1 -/
def mutwillensstrafeVerhaengen (unrichtigeOderUnvollstaendigeAngaben : Bool) (erschlichenOderVersucht : Wertung) : Ausgang :=
  if unrichtigeOderUnvollstaendigeAngaben then Ausgang.ausWertung erschlichenOderVersucht else .nichtGeregelt

/-- Ist der Strafbetrag zulässig? Mindestens 100 Euro (§ 245 Abs 1) und höchstens der Höchstbetrag der Mutwillensstrafe (§ 220 Abs 1, `Strafen220.mutwillensstrafeZulaessig`): Ja (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p245/abs1 -/
def strafbetragZulaessig (betragCent : Nat) : Ausgang :=
  if mindestStrafeCent ≤ betragCent then Strafen220.mutwillensstrafeZulaessig betragCent else .ausgeschlossen

/-- Kann die Klage zurückgestellt werden? Wenn das Gericht, insbesondere schon auf Grund der Klagsangaben, vermutet, dass ein bedingter Zahlungsbefehl erschlichen werden soll (Wertung `vermutetErschleichung`; „kann … wenn“: notwendige Bedingung): ja `besteht`, nein `ausgeschlossen`, offen `offen`.
    Die Anweisung hat die gleichzeitig zu bezeichnenden, für die Entkräftung erheblichen tatsächlichen Angaben zu verlangen.
    * @key p245/abs2 -/
def klageZurueckstellbar (vermutetErschleichung : Wertung) : Ausgang := befugnis vermutetErschleichung

/-- Ist die Klage zurückzuweisen? Wird der Anweisung trotz vorheriger Bekanntgabe des drohenden Nachteils nicht oder nicht ausreichend entsprochen (Wertung `anweisungEntsprochen`: nein `besteht`, offen `offen`), ist die anhängige oder wieder eingebrachte Klage zurückzuweisen (Gericht zweiter Instanz, RKR0000208: zwingend und zur Gänze).
    Ohne vorherige Bekanntgabe des Nachteils oder ohne Anweisung regelt Abs 3 nichts (`nichtGeregelt`); wurde ihr entsprochen, sagt Abs 3 ebenfalls nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p245/abs3 -/
def klageZurueckzuweisen (anweisungErteilt nachteilVorherBekanntgegeben : Bool) (anweisungEntsprochen : Wertung) : Ausgang :=
  if anweisungErteilt && nachteilVorherBekanntgegeben then Ausgang.ausWertung (Wertung.nicht anweisungEntsprochen) else .nichtGeregelt

/-- Der zurückgewiesene Betrag: Wird zurückgewiesen (`besteht`), ist es die ganze Klage, nicht nur der von der Vermutung betroffene Teil (RKR0000208); der betroffene Teil ändert nichts (`unabhaengig_vom_betroffenen_teil`). Wird nicht zurückgewiesen (`ausgeschlossen`, `nichtGeregelt`), ist nichts zurückgewiesen (`some 0`); bei offenem Ausgang (`offen`) steht der Betrag nicht fest (`none`).
    * @key p245/abs3 -/
def zurueckgewiesenerBetrag (klagebetrag _betroffenerTeil : Nat) (a : Ausgang) : Option Nat :=
  match a with
  | .besteht => some klagebetrag
  | .offen => none
  | .ausgeschlossen | .nichtGeregelt => some 0

/-- Gibt es ein abgesondertes Rechtsmittel? Gegen die nach Abs 2 ergangenen Beschlüsse nicht (`ausgeschlossen`); gegen andere Beschlüsse regelt Abs 4 nichts (`nichtGeregelt`).
    * @key p245/abs4 -/
def abgesondertesRechtsmittel245 (beschlussNachAbs2 : Bool) : Ausgang :=
  if beschlussNachAbs2 then .ausgeschlossen else .nichtGeregelt

/-! ## Inhalt des Zahlungsbefehls (§ 246) -/

/-- Die Angaben, die der Zahlungsbefehl neben den für Beschlüsse geforderten zu enthalten hat. -/
inductive Angabe where
  /-- Die für Beschlüsse geforderten Angaben (Satz 1). -/
  | beschlussangaben
  /-- Die Aufschrift „Bedingter Zahlungsbefehl“ (Z 1). -/
  | aufschrift
  /-- Der Auftrag mit den Fristen (Z 2). -/
  | auftrag
  /-- Der Beisatz, dass der Zahlungsbefehl nur durch Einspruch außer Kraft gesetzt werden kann (Z 3). -/
  | beisatz
  /-- Die Belehrung über Inhalt des Einspruchs und Anwaltspflicht (Z 4). -/
  | belehrung
  /-- Der Hinweis auf das ordentliche Verfahren bei Einspruch (Z 5). -/
  | hinweis
  deriving DecidableEq, Repr

/-- Der Inhalt eines Zahlungsbefehls (alle Felder Pflichtfelder). -/
structure Zahlungsbefehl where
  /-- Enthält die für Beschlüsse geforderten Angaben. -/
  beschlussangabenEnthalten : Bool
  /-- Trägt die Aufschrift „Bedingter Zahlungsbefehl“. -/
  aufschriftBedingterZahlungsbefehl : Bool
  /-- Die Zahlungsfrist des Auftrags in Tagen. -/
  zahlungsfristTage : Nat
  /-- Die Einspruchsfrist des Auftrags in Tagen (vier Wochen sind 28 Tage). -/
  einspruchsfristTage : Nat
  /-- Der Auftrag enthält „bei sonstiger Exekution“. -/
  beiSonstigerExekution : Bool
  /-- Es werden mehrere Forderungen eingeklagt. -/
  mehrereForderungen : Bool
  /-- Mehrere Forderungen sind gesondert angeführt. -/
  gesondertAngefuehrt : Bool
  /-- Enthält den Beisatz, dass der Zahlungsbefehl nur durch Einspruch außer Kraft gesetzt werden kann. -/
  beisatzNurDurchEinspruch : Bool
  /-- Belehrt, dass der Einspruch den Inhalt der Klagebeantwortung haben muss. -/
  belehrungInhaltKlagebeantwortung : Bool
  /-- Belehrt, dass die Vertretung durch einen Rechtsanwalt geboten ist. -/
  belehrungAnwaltsvertretung : Bool
  /-- Enthält den Hinweis auf das ordentliche Verfahren im Fall des Einspruchs. -/
  hinweisOrdentlichesVerfahren : Bool
  deriving DecidableEq, Repr

/-- Die Frist, binnen der zu zahlen ist: 14 Tage (§ 246 Z 2).
    * @key p246/z2 -/
def zahlungsfristVorgeschrieben : Nat := 14

/-- Die Frist für den Einspruch: vier Wochen, 28 Tage (§ 246 Z 2).
    * @key p246/z2 -/
def einspruchsfristVorgeschrieben : Nat := 28

/-- Entspricht der Auftrag dem Gesetz? Er nennt genau die Fristen von 14 Tagen und vier Wochen, den Zusatz „bei sonstiger Exekution“, und führt mehrere eingeklagte Forderungen gesondert an.
    * @key p246/z2 -/
def auftragEntspricht (z : Zahlungsbefehl) : Bool :=
  z.zahlungsfristTage == zahlungsfristVorgeschrieben && z.einspruchsfristTage == einspruchsfristVorgeschrieben &&
  z.beiSonstigerExekution && (!z.mehrereForderungen || z.gesondertAngefuehrt)

/-- Welche Angaben fehlen im Zahlungsbefehl? Die Liste ist leer, wenn der Zahlungsbefehl alles enthält (Satz 1 und Z 1 bis 5).
    * @key p246/t1/satz1
    * @key p246/z1
    * @key p246/z2
    * @key p246/z3
    * @key p246/z4
    * @key p246/z5 -/
def fehlend (z : Zahlungsbefehl) : List Angabe :=
  (if z.beschlussangabenEnthalten then [] else [.beschlussangaben]) ++
  (if z.aufschriftBedingterZahlungsbefehl then [] else [.aufschrift]) ++
  (if auftragEntspricht z then [] else [.auftrag]) ++
  (if z.beisatzNurDurchEinspruch then [] else [.beisatz]) ++
  (if z.belehrungInhaltKlagebeantwortung && z.belehrungAnwaltsvertretung then [] else [.belehrung]) ++
  (if z.hinweisOrdentlichesVerfahren then [] else [.hinweis])

/-- Hat der Zahlungsbefehl den vorgeschriebenen Mindestinhalt? -/
def mindestinhalt (z : Zahlungsbefehl) : Bool := (fehlend z).isEmpty

/-- Kann der Zahlungsbefehl außer Kraft gesetzt werden? Nur durch Erhebung des Einspruchs (Z 3, Gericht zweiter Instanz, RW0000374: einziger Rechtsbehelf): ja `besteht`, anderer Behelf `ausgeschlossen`.
    * @key p246/z3 -/
def ausserKraftSetzbar (durchEinspruch : Bool) : Ausgang :=
  if durchEinspruch then .besteht else .ausgeschlossen

/-- Erwächst der Zahlungsbefehl in Rechtskraft? Wird nach Ablauf der Einspruchsfrist kein Einspruch erhoben, ipso iure (`besteht`; RW0000374); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p246/z3 -/
def inRechtskraftOhneEinspruch (einspruchsfristAbgelaufen einspruchErhoben : Bool) : Ausgang :=
  if einspruchsfristAbgelaufen && !einspruchErhoben then .besteht else .nichtGeregelt

/-! ## Ausfertigung, Zustellung, Rechtsmittel (§ 247) -/

/-- Die Form, in der ein Zahlungsbefehl ausgefertigt wird. -/
inductive Ausfertigungsform where
  /-- In gekürzter Form. -/
  | gekuerzt
  /-- Unter Benützung einer Ausfertigung der Klage. -/
  | mitKlagsausfertigung
  /-- Unter Benützung einer Rubrik. -/
  | mitRubrik
  /-- Eine andere Form. -/
  | andere
  deriving DecidableEq, Repr

/-- Kann der Zahlungsbefehl in dieser Form ausgefertigt werden? Ja (`besteht`) gekürzt, mit Benützung einer Ausfertigung der Klage oder einer Rubrik; für andere Formen sagt Satz 1 nichts (`nichtGeregelt`).
    * @key p247/abs1/satz1 -/
def ausfertigungMoeglich : Ausfertigungsform → Ausgang
  | .gekuerzt => .besteht
  | .mitKlagsausfertigung => .besteht
  | .mitRubrik => .besteht
  | .andere => .nichtGeregelt

/-- Ist der Zahlungsbefehl dem Beklagten mit der Klage zuzustellen? Ja (`besteht`) mit der Klage, sonst nicht ordnungsgemäß (`ausgeschlossen`).
    * @key p247/abs2 -/
def zustellungMitKlage (mitDerKlageZugestellt : Bool) : Ausgang :=
  if mitDerKlageZugestellt then .besteht else .ausgeschlossen

/-- Der Gegenstand der Anfechtung des Zahlungsbefehls. -/
inductive Anfechtung where
  /-- Die Erlassung des Zahlungsbefehls. -/
  | erlassung
  /-- Die im Zahlungsbefehl enthaltene Kostenentscheidung. -/
  | kostenentscheidung
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ist ein Rechtsmittel zulässig? Gegen die Erlassung nicht (`ausgeschlossen`), gegen die Kostenentscheidung mit Rekurs (`besteht`); für anderes sagt Abs 3 nichts (`nichtGeregelt`).
    * @key p247/abs3 -/
def rechtsmittelGegenZahlungsbefehl : Anfechtung → Ausgang
  | .erlassung => .ausgeschlossen
  | .kostenentscheidung => .besteht
  | .anderes => .nichtGeregelt

/-- Ist der Kostenrekurs zulässig? Ja (`besteht`) gegen die Kostenentscheidung, solange der Zahlungsbefehl besteht; ist er infolge Einspruchs außer Kraft getreten, fehlt eine anfechtbare Entscheidung (`ausgeschlossen`; RL0000146).
    * @key p247/abs3 -/
def kostenrekursZulaessig (zahlungsbefehlAusserKraftDurchEinspruch : Bool) : Ausgang :=
  if zahlungsbefehlAusserKraftDurchEinspruch then .ausgeschlossen else rechtsmittelGegenZahlungsbefehl .kostenentscheidung

/-! ## Einspruch (§ 249) -/

/-- Das Ende der Einspruchsfrist: vier Wochen (28 Tage, `einspruchsfristVorgeschrieben`) ab der Zustellung (§ 246 Z 2, § 248 Abs 2); der Zustellungstag zählt nicht mit, fällt das rechnerische Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet die Frist am nächsten anderen Tag (`tagesfristEnde`, § 125 Abs 1, § 126 Abs 2).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key p249/abs1/satz1 -/
def einspruchFristEnde (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a einspruchsfristVorgeschrieben) zustellung

/-- Ist der Einspruch rechtzeitig? Er ist bis zum Ende der Frist (`einspruchFristEnde`) einschließlich dieses Tages zu erheben, nicht vor der Zustellung.
    * @key p249/abs1/satz1 -/
def einspruchRechtzeitig (k : Fristkalender) (zustellung eingang : Tag) : Bool :=
  decide (zustellung ≤ eingang ∧ eingang ≤ einspruchFristEnde k zustellung)

/-- Welcher Teil der Klageforderung tritt außer Kraft? Mit dem rechtzeitigen Einspruch der ganze Zahlungsbefehl, soweit er sich nicht ausdrücklich nur gegen einen Teil des Klagebegehrens richtet (dann dieser Teil, höchstens das Klagebegehren); der verspätete Einspruch lässt nichts außer Kraft treten.
    Auch der „leere Einspruch“ (ohne Beschränkung) setzt den ganzen Zahlungsbefehl außer Kraft (RW0000502).
    * @key p249/abs1/satz1 -/
def betragAusserKraft (rechtzeitig ausdruecklichNurTeil : Bool) (klagebegehren bekaempfterTeil : Nat) : Nat :=
  if !rechtzeitig then 0 else if ausdruecklichNurTeil then min bekaempfterTeil klagebegehren else klagebegehren

/-- Tritt auch hinsichtlich der Kostenentscheidung Teilrechtskraft ein? Richtet sich der Teileinspruch ausschließlich gegen die Nebenforderung, ja (`besteht`; RWZ0000226), sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p249/abs1/satz1 -/
def teilrechtskraftKosten (teileinspruchNurGegenNebenforderung : Bool) : Ausgang :=
  if teileinspruchNurGegenNebenforderung then .besteht else .nichtGeregelt

/-- Ist der Einspruch zurückzuweisen? Verspätet erhobene Einsprüche sind ohne Verhandlung mit Beschluss zurückzuweisen (`besteht`); den rechtzeitigen Einspruch betrifft Satz 2 nicht (`nichtGeregelt`).
    * @key p249/abs1/satz2 -/
def einspruchZurueckzuweisen (rechtzeitig : Bool) : Ausgang :=
  if rechtzeitig then .nichtGeregelt else .besteht

/-- Erwächst der Zahlungsbefehl durch die Zurückweisung in Rechtskraft? Mit der Rechtskraft des Beschlusses, der den Einspruch als verspätet oder unzulässig zurückweist, ipso iure (`besteht`; RS0121468); sonst `nichtGeregelt`.
    * @key p249/abs1/satz2 -/
def rechtskraftNachZurueckweisung (zurueckweisungRechtskraeftig : Bool) : Ausgang :=
  if zurueckweisungRechtskraeftig then .besteht else .nichtGeregelt

/-- Geht der Vorsitzende nach den §§ 257 ff vor? Ist ordnungsgemäß Einspruch erhoben worden: ja (`besteht`); sonst `nichtGeregelt`.
    * @key p249/abs2 -/
def vorgehenNach257 (ordnungsgemaessEinspruch : Bool) : Ausgang :=
  if ordnungsgemaessEinspruch then .besteht else .nichtGeregelt

/-- Erwächst der Zahlungsbefehl durch die Zurücknahme des Einspruchs in Rechtskraft? Ja (`besteht`), rückwirkend (OGH RS0126660); sonst `nichtGeregelt`.
    * @key p249/abs3 -/
def rechtskraftNachZuruecknahme (einspruchZurueckgenommen : Bool) : Ausgang :=
  if einspruchZurueckgenommen then .besteht else .nichtGeregelt

/-! ## Automationsunterstütztes Mahnverfahren (§§ 250, 251) -/

/-- Kann das Mahnverfahren automationsunterstützt durchgeführt werden? Ja (`besteht`) im Mahnverfahren; für andere Verfahren sagt § 250 Abs 1 nichts (`nichtGeregelt`).
    * @key p250/abs1 -/
def automationMoeglich (imMahnverfahren : Bool) : Ausgang :=
  if imMahnverfahren then .besteht else .nichtGeregelt

/-- Hat sich der Kläger eines Formblatts zu bedienen? Ja (`besteht`) bei Eingaben im Mahnverfahren, wenn der Bundesminister für Justiz mit Verordnung Formblätter eingeführt hat; sonst regelt Abs 2 Satz 1 nichts (`nichtGeregelt`).
    * @key p250/abs2/satz1 -/
def formblattPflicht (imMahnverfahren eingabe verordnungFormblattEingefuehrt : Bool) : Ausgang :=
  if imMahnverfahren && eingabe && verordnungFormblattEingefuehrt then .besteht else .nichtGeregelt

/-- Besteht für den Kostenrekurs eine Beschwer? Bestimmt das Gericht die Kosten antragsgemäß, fehlt die Beschwer, auch wenn die Ausfertigung weniger ausweist (`ausgeschlossen`; RKO0000024: Berichtigung der Ausfertigung); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def kostenrekursBeschwer (kostenAntragsgemaessBestimmt _ausfertigungWeichtAb : Bool) : Ausgang :=
  if kostenAntragsgemaessBestimmt then .ausgeschlossen else .nichtGeregelt

/-- Tritt die Zustellung des Zahlungsbefehls an die Stelle der Zustellung der Klage? Im automationsunterstützten Mahnverfahren ja (`besteht`), wenn der Zahlungsbefehl den Klagsinhalt vollständig wiedergibt oder ihm eine Abschrift der Klage samt Beilagen angeschlossen ist; sonst nicht (`ausgeschlossen`). Außerhalb des automationsunterstützten Verfahrens regelt Z 2 nichts (`nichtGeregelt`).
    * @key p251/t1/satz1
    * @key p251/z2 -/
def zahlungsbefehlErsetztKlagezustellung (automationsunterstuetzt gibtKlagsinhaltVollstaendigWieder abschriftKlageUndBeilagenAngeschlossen : Bool) : Ausgang :=
  if !automationsunterstuetzt then .nichtGeregelt
  else if gibtKlagsinhaltVollstaendigWieder || abschriftKlageUndBeilagenAngeschlossen then .besteht else .ausgeschlossen

/-- Ist dem Auftrag zur Verbesserung das Formblatt anzuschließen? Ja (`besteht`), wenn der Auftrag ergeht (§ 84), weil sich der Kläger nicht des eingeführten Formblatts bedient hat; sonst `nichtGeregelt`.
    * @key p251/z3 -/
def formblattBeizuschliessen (verbesserungsauftragWeilKeinFormblatt : Bool) : Ausgang :=
  if verbesserungsauftragWeilKeinFormblatt then .besteht else .nichtGeregelt

/-! ## Sätze -/

theorem mutwillensstrafe_beispiele :
    mutwillensstrafeVerhaengen true .ja = .besteht ∧ mutwillensstrafeVerhaengen true .nein = .nichtGeregelt ∧
    mutwillensstrafeVerhaengen true .offen = .offen ∧ mutwillensstrafeVerhaengen false .ja = .nichtGeregelt := by
  decide

theorem strafbetrag_beispiele :
    strafbetragZulaessig 9999 = .ausgeschlossen ∧ strafbetragZulaessig 10000 = .besteht ∧
    strafbetragZulaessig 400000 = .besteht ∧ strafbetragZulaessig 400001 = .ausgeschlossen := by
  decide

theorem zurueckstellung_beispiele :
    klageZurueckstellbar .ja = .besteht ∧ klageZurueckstellbar .nein = .ausgeschlossen ∧ klageZurueckstellbar .offen = .offen := by
  decide

theorem zurueckweisung_beispiele :
    klageZurueckzuweisen true true .nein = .besteht ∧ klageZurueckzuweisen true true .offen = .offen ∧
    klageZurueckzuweisen true true .ja = .nichtGeregelt ∧ klageZurueckzuweisen true false .nein = .nichtGeregelt ∧
    klageZurueckzuweisen false true .nein = .nichtGeregelt := by
  decide

theorem zurueckweisung_monoton (e n : Bool) : Monoton (fun w => klageZurueckzuweisen e n w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases e <;> cases n <;> (try cases y) <;>
    simp [klageZurueckzuweisen, Ausgang.ausWertung, Wertung.nicht]

/-- Zurückgewiesen wird die ganze Klage, gleich welcher Teil von der Vermutung betroffen ist (RKR0000208). -/
theorem unabhaengig_vom_betroffenen_teil (k t t' : Nat) (a : Ausgang) :
    zurueckgewiesenerBetrag k t a = zurueckgewiesenerBetrag k t' a := rfl

theorem zurueckweisung_ganze_klage :
    zurueckgewiesenerBetrag 5000 100 .besteht = some 5000 ∧ zurueckgewiesenerBetrag 5000 100 .nichtGeregelt = some 0 ∧
    zurueckgewiesenerBetrag 5000 100 .ausgeschlossen = some 0 ∧ zurueckgewiesenerBetrag 5000 100 .offen = none := by
  decide

theorem rechtsmittel_245_beispiele :
    abgesondertesRechtsmittel245 true = .ausgeschlossen ∧ abgesondertesRechtsmittel245 false = .nichtGeregelt := by
  decide

/-- Ein Zahlungsbefehl mit allen Angaben. -/
def beispielZahlungsbefehl : Zahlungsbefehl :=
  { beschlussangabenEnthalten := true, aufschriftBedingterZahlungsbefehl := true, zahlungsfristTage := 14, einspruchsfristTage := 28,
    beiSonstigerExekution := true, mehrereForderungen := true, gesondertAngefuehrt := true, beisatzNurDurchEinspruch := true,
    belehrungInhaltKlagebeantwortung := true, belehrungAnwaltsvertretung := true, hinweisOrdentlichesVerfahren := true }

theorem zahlungsbefehl_beispiele :
    fehlend beispielZahlungsbefehl = [] ∧ mindestinhalt beispielZahlungsbefehl = true ∧
    fehlend { beispielZahlungsbefehl with beschlussangabenEnthalten := false } = [.beschlussangaben] ∧
    fehlend { beispielZahlungsbefehl with aufschriftBedingterZahlungsbefehl := false } = [.aufschrift] ∧
    fehlend { beispielZahlungsbefehl with beisatzNurDurchEinspruch := false } = [.beisatz] ∧
    fehlend { beispielZahlungsbefehl with belehrungInhaltKlagebeantwortung := false } = [.belehrung] ∧
    fehlend { beispielZahlungsbefehl with belehrungAnwaltsvertretung := false } = [.belehrung] ∧
    fehlend { beispielZahlungsbefehl with hinweisOrdentlichesVerfahren := false } = [.hinweis] ∧
    fehlend { beispielZahlungsbefehl with beiSonstigerExekution := false } = [.auftrag] ∧
    fehlend { beispielZahlungsbefehl with gesondertAngefuehrt := false } = [.auftrag] ∧
    fehlend { beispielZahlungsbefehl with mehrereForderungen := false, gesondertAngefuehrt := false } = [] ∧
    mindestinhalt { beispielZahlungsbefehl with hinweisOrdentlichesVerfahren := false } = false := by
  decide

theorem zahlungsfristen_grenzen :
    auftragEntspricht { beispielZahlungsbefehl with zahlungsfristTage := 13 } = false ∧
    auftragEntspricht { beispielZahlungsbefehl with zahlungsfristTage := 14 } = true ∧
    auftragEntspricht { beispielZahlungsbefehl with zahlungsfristTage := 15 } = false ∧
    auftragEntspricht { beispielZahlungsbefehl with einspruchsfristTage := 27 } = false ∧
    auftragEntspricht { beispielZahlungsbefehl with einspruchsfristTage := 28 } = true ∧
    auftragEntspricht { beispielZahlungsbefehl with einspruchsfristTage := 29 } = false := by
  decide

/-- Der Mindestinhalt gilt genau dann, wenn die Liste der fehlenden Angaben leer ist. -/
theorem mindestinhalt_gdw (z : Zahlungsbefehl) : mindestinhalt z = true ↔ fehlend z = [] := by
  simp [mindestinhalt]

theorem ausserkraft_beispiele :
    ausserKraftSetzbar true = .besteht ∧ ausserKraftSetzbar false = .ausgeschlossen ∧
    inRechtskraftOhneEinspruch true false = .besteht ∧ inRechtskraftOhneEinspruch true true = .nichtGeregelt ∧
    inRechtskraftOhneEinspruch false false = .nichtGeregelt := by
  decide

theorem ausfertigung_beispiele :
    ausfertigungMoeglich .gekuerzt = .besteht ∧ ausfertigungMoeglich .mitKlagsausfertigung = .besteht ∧
    ausfertigungMoeglich .mitRubrik = .besteht ∧ ausfertigungMoeglich .andere = .nichtGeregelt := by
  decide

theorem zustellung_beispiele :
    zustellungMitKlage true = .besteht ∧ zustellungMitKlage false = .ausgeschlossen := by
  decide

theorem anfechtung_beispiele :
    rechtsmittelGegenZahlungsbefehl .erlassung = .ausgeschlossen ∧ rechtsmittelGegenZahlungsbefehl .kostenentscheidung = .besteht ∧
    rechtsmittelGegenZahlungsbefehl .anderes = .nichtGeregelt := by
  decide

theorem kostenrekurs_beispiele :
    kostenrekursZulaessig false = .besteht ∧ kostenrekursZulaessig true = .ausgeschlossen := by
  decide

theorem einspruch_frist_beispiele :
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 30) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 2) (tagNr 2026 12 1) = false ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 2) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 1) = false := by
  decide

/-- Endet die Frist an einem Samstag, Sonntag, Feiertag oder Karfreitag, ist der Einspruch noch am nächsten anderen Tag rechtzeitig: Zustellung am Dienstag, 10. November 2026, rechnerisches Ende Dienstag, 8. Dezember 2026 (Feiertag Mariä Empfängnis), also letzter Tag Mittwoch, 9. Dezember; der Tag danach ist verspätet. Das rechnerische Ende selbst ist ebenfalls noch rechtzeitig. -/
theorem einspruch_frist_feiertag :
    einspruchFristEnde kalender2026 (tagNr 2026 11 10) = tagNr 2026 12 9 ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 10) (tagNr 2026 12 8) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 10) (tagNr 2026 12 9) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 11 10) (tagNr 2026 12 10) = false := by
  decide

theorem ausser_kraft_beispiele :
    betragAusserKraft true false 1000 0 = 1000 ∧ betragAusserKraft true true 1000 300 = 300 ∧
    betragAusserKraft true true 1000 1000 = 1000 ∧ betragAusserKraft true true 1000 2000 = 1000 ∧
    betragAusserKraft false false 1000 0 = 0 ∧ betragAusserKraft false true 1000 300 = 0 := by
  decide

/-- Der leere Einspruch (ohne Beschränkung) setzt den Zahlungsbefehl ganz außer Kraft (RW0000502), gleich was er bekämpft. -/
theorem leerer_einspruch_setzt_ausser_kraft (k t : Nat) : betragAusserKraft true false k t = k := by
  simp [betragAusserKraft]

theorem teilrechtskraft_beispiele :
    teilrechtskraftKosten true = .besteht ∧ teilrechtskraftKosten false = .nichtGeregelt := by
  decide

theorem einspruch_zurueckweisung_beispiele :
    einspruchZurueckzuweisen false = .besteht ∧ einspruchZurueckzuweisen true = .nichtGeregelt ∧
    rechtskraftNachZurueckweisung true = .besteht ∧ rechtskraftNachZurueckweisung false = .nichtGeregelt := by
  decide

theorem vorgehen_beispiele :
    vorgehenNach257 true = .besteht ∧ vorgehenNach257 false = .nichtGeregelt := by
  decide

theorem rechtskraft_beispiele :
    rechtskraftNachZuruecknahme true = .besteht ∧ rechtskraftNachZuruecknahme false = .nichtGeregelt := by
  decide

theorem automation_beispiele :
    automationMoeglich true = .besteht ∧ automationMoeglich false = .nichtGeregelt := by
  decide

theorem formblatt_beispiele :
    formblattPflicht true true true = .besteht ∧ formblattPflicht true true false = .nichtGeregelt ∧
    formblattPflicht true false true = .nichtGeregelt ∧ formblattPflicht false true true = .nichtGeregelt := by
  decide

theorem kostenrekurs_beschwer_beispiele :
    kostenrekursBeschwer true true = .ausgeschlossen ∧ kostenrekursBeschwer true false = .ausgeschlossen ∧
    kostenrekursBeschwer false true = .nichtGeregelt := by
  decide

theorem klageersatz_beispiele :
    zahlungsbefehlErsetztKlagezustellung true true false = .besteht ∧ zahlungsbefehlErsetztKlagezustellung true false true = .besteht ∧
    zahlungsbefehlErsetztKlagezustellung true false false = .ausgeschlossen ∧
    zahlungsbefehlErsetztKlagezustellung false true true = .nichtGeregelt := by
  decide

theorem formblattBeizuschliessen_beispiele :
    formblattBeizuschliessen true = .besteht ∧ formblattBeizuschliessen false = .nichtGeregelt := by
  decide

/-- **Frühjahr 2020, Einspruchsfrist (vier Wochen):** Zustellung 21. 2.: 20. 3. (abgelaufen); 22. 2. (Ende wäre 23. 3.), 30. 4. und 1. 5.: 29. 5.; 3. 5.: 31. 5. ist Pfingstsonntag, der 1. 6. Pfingstmontag, also 2. 6. -/
theorem einspruchfrist248_fruehjahr2020 :
    einspruchFristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 2 21) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    einspruchFristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 2 22) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 29) ∧
    einspruchFristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 29) ∧
    einspruchFristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 1) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 29) ∧
    einspruchFristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 3) = (AustrianLawLean.AVG.Fristen.tagNr 2020 6 2) := by decide +kernel

end AustrianLawLean.ZPO.Mahnverfahren245
