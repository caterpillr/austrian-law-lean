import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Haftentschädigung nach dem StEG 2005: Anspruch dem Grunde nach (§§ 1 bis 4, 10 StEG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Strafrechtliches Entschädigungsgesetz 2005
(BGBl. I Nr. 125/2004, Gesetzesnummer 20003749): § 1 (`NOR40057724`), § 2 (`NOR40124551`), § 3 (`NOR40124552`),
§ 4 (`NOR40057727`), § 10 (`NOR40057733`), § 13 (`NOR40124554`), § 14 (`NOR40124555`). Keine kundgemachte künftige Fassung gefunden (Abfrage der Paragraphenliste mit
Fassungsdatum 13. Dezember 2026). § 2 Abs 1 Z 2, § 3 Abs 1 Z 3 bis 5 und Abs 2 gelten in der Fassung des Budgetbegleitgesetzes 2011 für
Freiheitsentzug, der nach dem 31. Dezember 2010 begonnen hat (§ 13 Abs 3, § 14 Abs 3). `pruefeArt` und `pruefe` gelten für solche Sachverhalte; `pruefeAb` gibt für einen früheren Beginn `none` (ältere Rechtslage nicht modelliert; für die gesetzwidrige Haft, deren Voraussetzungen die Änderung 2011 nicht berührt, gilt das StEG 2005 bei Beginn ab dem 1. Jänner 2005. Bei früherem Beginn entscheidet § 14 Abs 1 Z 1 nach dem Ende der Anhaltung (nach dem 31. Dezember 2004), das `pruefeAb` nicht kennt; es gibt dann `none`).

Zitate:
* **§ 1 Abs 1:** „Der Bund haftet nach den Bestimmungen dieses Bundesgesetzes für den Schaden, den eine Person durch den Entzug der persönlichen Freiheit zum Zweck der Strafrechtspflege oder durch eine strafgerichtliche Verurteilung erlitten hat.“
* **§ 2 Abs 1:** „Ein Ersatzanspruch nach § 1 Abs. 1 steht nur einer Person zu, die 1. durch eine inländische Behörde oder eines ihrer Organe zum Zweck der Strafrechtspflege oder auf Grund der Entscheidung eines inländischen Strafgerichts gesetzwidrig festgenommen oder angehalten wurde (gesetzwidrige Haft); 2. wegen des Verdachts einer strafbaren Handlung festgenommen oder in Haft gehalten wurde und in der Folge durch ein inländisches Strafgericht in Ansehung dieser Handlung freigesprochen oder außer Verfolgung gesetzt wurde (ungerechtfertigte Haft) oder 3. durch ein inländisches Strafgericht nach Wiederaufnahme oder Erneuerung des Verfahrens oder sonstiger Aufhebung eines früheren Urteils freigesprochen oder sonst außer Verfolgung gesetzt oder neuerlich verurteilt wurde, sofern in diesem Fall eine mildere Strafe verhängt wurde oder eine vorbeugende Maßnahme entfiel oder durch eine weniger belastende Maßnahme ersetzt wurde (Wiederaufnahme).“
* **§ 3 Abs 1:** „Eine Haftung des Bundes ist ausgeschlossen, soweit 1. in den Fällen der gesetzwidrigen Haft, der ungerechtfertigten Haft und der Wiederaufnahme mit einer nachfolgenden milderen Strafe oder weniger belastenden Maßnahme die Zeit der Anhaltung auf eine Strafe angerechnet wurde; 2. im Fall der ungerechtfertigten Haft die geschädigte Person nur deshalb nicht verfolgt wurde, weil die Ermächtigung zur oder der Antrag auf Strafverfolgung zurückgenommen wurde oder die Strafbarkeit der Tat aus Gründen entfiel, die erst nach der Festnahme oder Anhaltung eintraten; 3. im Fall der ungerechtfertigten Haft die geschädigte Person nur deshalb nicht verfolgt wurde, weil sie die Tat im Zustand der Zurechnungsunfähigkeit begangen hatte; 4. im Fall der Wiederaufnahme an die Stelle der aufgehobenen Entscheidung nur deshalb eine günstigere trat, weil inzwischen das Gesetz geändert worden ist oder 5. die geschädigte Person in den Fällen der ungerechtfertigten Haft oder der Wiederaufnahme außer Verfolgung gesetzt wurde, weil die Staatsanwaltschaft nach den Bestimmungen des 11. Hauptstücks der Strafprozessordnung 1975, BGBl. Nr. 631/1975 (StPO), oder auf sie verweisenden Bestimmungen von der Verfolgung zurückgetreten ist oder das Gericht das Verfahren nach § 199 StPO oder darauf verweisenden Bestimmungen eingestellt hat.“
* **§ 3 Abs 2:** „In den Fällen der ungerechtfertigten Haft und der Wiederaufnahme kann das Gericht die Haftung des Bundes mindern oder auch ganz ausschließen, soweit ein Ersatz unter Bedachtnahme auf die Verdachtslage zur Zeit der Festnahme oder Anhaltung, auf die Haftgründe und auf die Gründe, die zum Freispruch oder zur Einstellung des Verfahrens geführt haben, unangemessen wäre. Ist die geschädigte Person aber in einem Strafverfahren gemäß § 259 Z 3 StPO freigesprochen worden, so kann dabei die Verdachtslage nicht berücksichtigt werden.“
* **§ 4 Abs 1:** „Die Haftung des Bundes kann wegen eines Mitverschuldens nach § 1304 des allgemeinen bürgerlichen Gesetzbuchs (ABGB), JGS Nr. 936/1811, eingeschränkt oder ausgeschlossen werden, wenn die geschädigte Person an ihrer Festnahme oder Anhaltung ein Verschulden trifft, insbesondere weil sie“
* **§ 4 Abs 2:** „Die Haftung des Bundes kann jedoch im Fall der gesetzwidrigen Haft aufgrund eines Mitverschuldens der geschädigten Person weder ausgeschlossen noch gemindert werden, wenn die Festnahme oder Anhaltung unter Verletzung der Bestimmungen des Art. 5 der Europäischen Menschenrechtskonvention, BGBl. Nr. 210/1958, oder des Bundesverfassungsgesetzes über den Schutz der persönlichen Freiheit, BGBl. Nr. 684/1988, erfolgte.“
* **§ 10 Satz 1:** „Jede rechtskräftige Entscheidung eines inländischen Gerichts, mit der die Rechtswidrigkeit einer Festnahme oder Anhaltung ausgesprochen wird, ist für das weitere Verfahren über einen Ersatzanspruch nach § 1 Abs. 1 bindend.“
* **§ 10 Satz 2:** „Gleiches gilt für ein endgültiges Urteil des Europäischen Gerichtshofs für Menschenrechte, in dem ausgesprochen wird, dass das Grundrecht auf persönliche Freiheit verletzt worden ist.“
* **§ 14 Abs 3:** „§ 2 Abs. 1 Z 2, § 3 Abs. 1 Z 3 bis 5, Abs. 2 und Abs. 3 sowie § 5 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011 sind anzuwenden, wenn der Entzug der persönlichen Freiheit nach dem 31. Dezember2010 begonnen hat.“

## Rechtsprechung

Abfrage `ris.py judikatur "StEG 2005 §2"`, `§3`, `§4` (Justiz): zu § 4 kein Treffer (0 Treffer, nur diese Norm abgefragt), zu § 2 und § 3 die Rechtssätze unten (im RIS gelesen).
* **OGH RS0122965** (ECLI:AT:OGH0002:2007:RS0122965): »Eine Haft ist ungerechtfertigt iSd § 2 Abs 1 Z 2 StEG 2005, wenn der Straftäter von dem Vorwurf, der Anlass zu seiner Verhaftung gegeben hatte, endgültig ‚losgelöst‘ wurde, auch wenn formell kein Freispruch oder ein ‚Außer Verfolgung-Setzen‘ erfolgte, sondern eine Verurteilung wegen einer (wenngleich strafrechtlich als Einheit anzusehenden) Tat, die aber keinen Anlass zur Verhängung einer Haft gegeben hätte.« Dieser Rechtssatz erging zur Fassung vor dem Budgetbegleitgesetz 2011 (ohne „in Ansehung dieser Handlung“); 1 Ob 116/17s ist davon für die geltende Fassung abgewichen (siehe `## Spannungen`). Das Modell führt dafür den Ausgang `Ausgang.endgueltigLosgeloest`, der nach der geltenden Fassung keine ungerechtfertigte Haft ergibt (Satz `losgeloest_nicht_ungerechtfertigt`).
* **OGH RS0131057** (ECLI:AT:OGH0002:2016:RS0131057): »Die Abweisung eines Antrags auf Anordnung der Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 1 StGB ist als Freispruch iSd § 2 Abs 1 Z 2 StEG 2005 anzusehen.« Das Modell führt dafür den Ausgang `Ausgang.unterbringungAbgewiesen`.
* **OGH RS0131058** (ECLI:AT:OGH0002:2016:RS0131058): Bei Verneinung der Anlasstat durch die Geschworenen und Abweisung des Unterbringungsantrags »ist eine solche Abweisung bei Anwendung des § 3 Abs 2 StEG einem Freispruch gemäß § 259 Z 3 StPO gleichzuhalten, sodass der Tatverdacht nicht berücksichtigt werden darf.« Der Ausgang ist dann `Ausgang.freispruchOhneVerdachtslage`.
* **OGH RS0123973** (ECLI:AT:OGH0002:2008:RS0123973): »Die Bestimmung des § 3 Abs 2 2. Satz StEG 2005, wonach die Verdachtslage im Fall eines Freispruchs nach § 259 Z 3 StPO 1975 nicht berücksichtigt werden kann, ist auf den Fall eines Freispruchs nach § 336 StPO 1975 analog anzuwenden.« (Analogie des OGH, gleicher Ausgang.)
* **OGH 1 Ob 32/16m** (24. 5. 2016, Entscheidungstext; zur Stammfassung, Untersuchungshaft 2010, Einstellung durch die Staatsanwaltschaft nach § 190 Z 2 StPO), Punkt 2.4: »Sieht daher die Staatsanwaltschaft von der Verfolgung ab, weil mit einer Verurteilung nicht mehr zu rechnen ist, kann es umso weniger zur Berücksichtigung des Tatverdachts kommen.« Darauf verweist 1 Ob 116/17s (II.2.6). Das Modell führt dafür den Ausgang `Ausgang.verfolgungAbgesehen`; für andere Einstellungsgründe ist die Verdachtslage `offen`. Die Entscheidung spricht den Entschädigungsanspruch für die Untersuchungshaft zu, obwohl die Außerverfolgungsetzung von der Staatsanwaltschaft stammte; die Worte „durch ein inländisches Strafgericht“ erörtert sie nicht.
* **OGH 1 Ob 116/17s** (15. 11. 2017, Entscheidungstext), Punkt II.2.1: »besteht auch im Fall der Wiederaufnahme ein Ersatzanspruch für die in Untersuchungshaft verbrachte Zeit und die damit zusammenhängenden Schäden nur soweit die Voraussetzungen des § 2 Abs 1 Z 2 StEG 2005 erfüllt sind«. Dort: mildere Strafe nach Wiederaufnahme, Ersatz für die Strafhaft, keiner für die Untersuchungshaft von 2012 (II.2.4). Das Modell führt dafür `Lage.haftzeit`.
* **OGH 1 Ob 197/19f** (19. 11. 2019, Entscheidungstext): Der Abbruch eines Ermittlungsverfahrens nach § 197 Abs 1 StPO wegen unbekannten Aufenthalts kann »der Einstellung des Strafverfahrens oder einem Freispruch nicht gleichgehalten werden«. Das Modell führt dafür den Ausgang `Ausgang.abbruch`.
* **OGH RS0123972** (ECLI:AT:OGH0002:2008:RS0123972): Haftgründe »reichen für sich alleine nie für eine Anhaltung aus« und »können für sich genommen nicht zu einer Mäßigung der Entschädigung nach einem [...] ‚qualifizierten‘ Freispruch gemäß § 259 Z 3 StPO führen«. Die Haftgründe sind kein Feld des Modells; es rechnet die Minderung nicht und sagt nur, ob Ermessen, Verdachtslage und Mitverschulden in Betracht kommen (`Minderung`). Die Rechtssätze RS0123972 und RS0123973 ergingen 2008 zur Fassung vor dem Budgetbegleitgesetz 2011.
* **OGH RS0087692** (ECLI:AT:OGH0002:1986:RS0087692, zur Fassung vor 2005, Z 1 inhaltsgleich): Der Ersatzanspruch setzt einen Rechtswidrigkeitszusammenhang voraus, »Wäre auch bei gesetzmäßigem Vorgehen die strafgerichtliche Anhaltung [...] erfolgt, so besteht kein Ersatzanspruch.« Nicht modelliert (Kausalitätsfrage, Tatsache).
* **OGH RS0087682** (ECLI:AT:OGH0002:1987:RS0087682, zuletzt 1 Ob 197/19f, 19. 11. 2019): Zur Frage, ob eine Haft gesetzwidrig war (dringender Tatverdacht und Haftgrund): »Dabei ist auf den Erhebungsstand im Zeitpunkt der Beschlußfassung (über die Anordnung bzw Aufrechterhaltung der Haft) abzustellen«; später hervorgekommene Umstände zählen nicht. So ist die Wertung `Lage.gesetzwidrig` zu füllen; ein späterer Freispruch allein macht die Haft nicht gesetzwidrig.
* **OGH RS0131059** (ECLI:AT:OGH0002:2016:RS0131059): »Der Schutz der Allgemeinheit durch die verhängte Untersuchungshaft ist kein von der Verdachtslage unabhängiger Grund für die Minderung der Haftung nach § 3 Abs 2 StEG 2005.« **OGH RS0122966** (ECLI:AT:OGH0002:2007:RS0122966): Die Ermessensklausel soll nur »gänzlich unangemessenen und unbilligen Ergebnissen« begegnen. Beide betreffen die Ausübung des Ermessens, die das Modell nicht rechnet.
* Nicht verwendet: RS0126142 (fehlende Begründung eines Haftbeschlusses als Verstoß gegen Art 5 EMRK), RS0125483 (Vertretungskosten vor dem EGMR); RS0134100 (nachträgliche Strafmilderung) steht in `StEG.Hoehe`.

## Lesarten und Anwendungen (nicht im Wortlaut)

* **„nur deshalb nicht verfolgt“ (§ 3 Abs 1 Z 2 und 3, Lesart):** Das Modell schließt nur nach einer Außerverfolgungsetzung oder Einstellung aus. Liegt ein Freispruch vor und ist die Zurücknahme der Ermächtigung oder die Zurechnungsunfähigkeit eingegeben, ist das Ergebnis `offen`: Ob ein Freispruch „nicht verfolgt“ ist, sagt der Wortlaut nicht.
* **Untersuchungshaft bei der Wiederaufnahme (Anwendung von 1 Ob 116/17s):** Für die Untersuchungshaft müssen die Voraussetzungen der Z 2 erfüllt sein; dass dann auch die Ausschlüsse der ungerechtfertigten Haft (Z 2, 3 und 5) gelten, ist eine Lesart.
* **„soweit“ in § 3 Abs 1 Z 2 bis 5 (Lesart):** Das Gesetz schließt die Haftung aus, „soweit“ der Ausschlussgrund vorliegt. Das Modell behandelt Z 2 bis 5 als Ausschluss des ganzen Anspruchs dieses Falls, weil die Gründe („nur deshalb nicht verfolgt“, „nur deshalb eine günstigere“) den Verfahrensausgang als Ganzes betreffen; ein teilweiser Ausschluss ist nicht modelliert. Z 1 (Anrechnung) rechnet dagegen tageweise (`StEG.Hoehe`, ebenfalls Lesart).
* **Mehrere Fälle (Anwendung):** Ein Sachverhalt kann gesetzwidrige und ungerechtfertigte Haft zugleich erfüllen; `pruefe` führt alle drei Fälle auf und rechnet nicht zusammen, ob dadurch ein höherer Ersatz zusteht.
* **Mitverschulden bei der Wiederaufnahme (Anwendung):** § 4 Abs 1 spricht von einem Verschulden „an ihrer Festnahme oder Anhaltung“; das Modell lässt es nur bei einem Freiheitsentzug zu (`Lage.freiheitsentzug`), auch bei der Wiederaufnahme (Strafhaft ist Anhaltung).
* **Die Rechtssätze zum Ausgang (Ausdehnung durch den OGH):** `Ausgang.unterbringungAbgewiesen` und `Ausgang.endgueltigLosgeloest` sind in § 2 Abs 1 Z 2 nicht genannt; `unterbringungAbgewiesen` folgt dem Rechtssatz RS0131057, `endgueltigLosgeloest` folgt dem Wortlaut der geltenden Fassung („in Ansehung dieser Handlung“) und OGH 1 Ob 116/17s, nicht dem älteren Rechtssatz RS0122965.

## Spannungen

### Der ältere Rechtssatz zur „Loslösung“ gilt für die Fassung vor 2011, die geltende Fassung verlangt Freispruch in Ansehung der Tat
**Art:** Novelle

**Wortlaut:** § 2 Abs 1 Z 2 StEG 2005 (`NOR40124551`): „wegen des Verdachts einer strafbaren Handlung festgenommen oder in Haft gehalten wurde und in der Folge durch ein inländisches Strafgericht in Ansehung dieser Handlung freigesprochen oder außer Verfolgung gesetzt wurde (ungerechtfertigte Haft)“

**Rechtsprechung:** OGH 1 Ob 116/17s (15. 11. 2017): Ein Anspruch nach § 2 Abs 1 Z 2 StEG 2005 idF BBG 2011 »steht nach der aktuellen Gesetzeslage nur einer Person zu, die in Ansehung der – den Anlass zur Anhaltung oder Festnahme bietenden – einheitlichen Tat als historisches Geschehen („in Ansehung dieser Handlung“) überhaupt freigesprochen oder außer Verfolgung gesetzt wird; nicht aber dann, wenn sie wegen derselben Tat, aber wegen einer anderen als der in der Anklage angenommenen strafbaren Handlung verurteilt wird.« Anders noch OGH RS0122965 (1 Ob 169/07w, 22. 10. 2007): »Eine Haft ist ungerechtfertigt iSd § 2 Abs 1 Z 2 StEG 2005, wenn der Straftäter von dem Vorwurf, der Anlass zu seiner Verhaftung gegeben hatte, endgültig ‚losgelöst‘ wurde«. Im Rechtssatz RS0122965 führt das RIS die Entscheidung 1 Ob 116/17s als »Abweichend« (Beisatz T3).

**Modell:** Das Modell nimmt Freiheitsentzug ab 1. Jänner 2011 an und folgt dem Wortlaut der geltenden Fassung und 1 Ob 116/17s: `Ausgang.endgueltigLosgeloest` ergibt keine ungerechtfertigte Haft (`losgeloest_nicht_ungerechtfertigt`, `beispiel_losgeloest`). Für Haft vor 2011 (Übergangsrecht nicht modelliert) trüge RS0122965.

### Die Einstellung durch die Staatsanwaltschaft genügt, obwohl der Wortlaut ein Strafgericht nennt
**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 1 Z 2 StEG 2005 (`NOR40124551`): „durch ein inländisches Strafgericht in Ansehung dieser Handlung freigesprochen oder außer Verfolgung gesetzt wurde“

**Rechtsprechung:** OGH 1 Ob 32/16m (Stammfassung, dieselben Worte „durch ein inländisches Strafgericht“) spricht Entschädigung für die Untersuchungshaft zu, obwohl die Staatsanwaltschaft das Verfahren nach § 190 Z 2 StPO eingestellt hatte; 1 Ob 116/17s zur geltenden Fassung verlangt »ein formeller Freispruch oder eine Einstellung des Verfahrens« (II.2.2), ohne zu sagen, von wem. OGH 1 Ob 169/07w (Fassung vor 2011) zieht die Materialien zum StEG 1969 heran, nach denen auch Entscheidungen des Staatsanwalts eine Außerverfolgungsetzung sind; § 3 Abs 1 Z 5 setzt voraus, dass auch der Rücktritt der Staatsanwaltschaft eine ist. Eine Entscheidung, die die Worte „durch ein inländisches Strafgericht“ ausdrücklich gegen die Einstellung durch die Staatsanwaltschaft prüft, wurde nicht gefunden.

**Modell:** Die Einstellung durch die Staatsanwaltschaft genügt (`Ausgang.ausserVerfolgung`, `Ausgang.verfolgungAbgesehen`, `Ausgang.diversion`; `einstellung_genuegt`), der Abbruch nach § 197 Abs 1 StPO nicht (`Ausgang.abbruch`, `abbruch_genuegt_nicht`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **„gesetzwidrig“ (§ 2 Abs 1 Z 1)** ist eine Wertung (`Lage.gesetzwidrig`, Voreinstellung `offen`). Sie ist `ja`, wenn eine rechtskräftige Entscheidung die Rechtswidrigkeit ausgesprochen hat (§ 10, `Lage.bindend`). Fehlt eine Voraussetzung der Z 1, die aus den Tatsachen folgt (keine inländische Stelle, kein Freiheitsentzug), ist das Ergebnis `nichtErfuellt`, auch wenn die Wertung offen ist („feststehend schlägt offen“, `fehlende_voraussetzung_nie_offen`).
* **Verletzung des Art 5 EMRK oder des PersFrBVG (§ 4 Abs 2)** ist eine Wertung (`Lage.verletzungArt5OderPersFrBVG`, Voreinstellung `offen`); ein endgültiges Urteil des EGMR bindet (§ 10 Satz 2), dann ist sie `ja`.
* **Ermessen und Mitverschulden (§ 3 Abs 2, § 4 Abs 1)** rechnet das Modell nicht aus: `Minderung` sagt, ob das Gericht sie in Betracht ziehen darf, die Verdachtslage und das Mitverschulden als Wertung.
* Der Ergebnistyp `ArtErgebnis` hat die Instanz `Verfeinerbar` (flach, Ausgang `offen`); für die gesetzwidrige Haft sind `pruefeArt_monoton` und `pruefeArt_exakt` bewiesen. Offen kann außerdem der Ausschluss nach einem Freispruch sein (Lesarten oben).

## Befunde

* **Ein Anspruch setzt voraus, dass kein Ausschluss der Z 2 bis 5 greift (`anspruch_ohne_ausschluss`):** Bei ungerechtfertigter Haft nach § 3 Abs 1 Z 2, 3 und 5; die Gesetzesänderung (Z 4) wirkt nur bei der Wiederaufnahme. Die Anrechnung der Z 1 wirkt auf die Tage und steht in `StEG.Hoehe`.
* **Die Einstellung durch die Staatsanwaltschaft genügt, der Abbruch nach § 197 Abs 1 StPO nicht (`einstellung_genuegt`, `abbruch_genuegt_nicht`):** Nach 1 Ob 32/16m, 1 Ob 116/17s und 1 Ob 197/19f, siehe `## Spannungen`.
* **Wiederaufnahme: Die Untersuchungshaft braucht die Voraussetzungen der ungerechtfertigten Haft (`beispiel_haftzeit`, 1 Ob 116/17s):** Nach derselben Wiederaufnahme mit milderer Strafe steht der Anspruch für die Strafhaft zu, für die Untersuchungshaft nicht.
* **Verdachtslage nach § 3 Abs 2 (`verdachtslage_lagen`):** Unbeachtlich nach einem Freispruch gemäß § 259 Z 3 StPO und nach dem Absehen von der Verfolgung, weil keine Verurteilung mehr zu erwarten ist (1 Ob 32/16m); nach anderen Einstellungsgründen `offen`.
* **Die Abweisung eines Unterbringungsantrags zählt wie ein Freispruch (`unterbringung_abgewiesen_ungerechtfertigt`, RS0131057; Ausschlüsse bleiben zu prüfen):** Der Wortlaut des § 2 Abs 1 Z 2 nennt diesen Ausgang nicht.
* **Grenzen des Befunds:** Alles gilt unter den Annahmen der Tatsachenfelder (Sachverhalt wie festgestellt, Freiheitsentzug nach dem 31. Dezember 2010).

## Nicht modelliert

* Die Rechtswidrigkeitsprüfung selbst (Haftgründe, dringender Tatverdacht, Verhältnismäßigkeit, Art 5 EMRK, `PersFrBVG.Katalog`), der Rechtswidrigkeitszusammenhang (RS0087692).
* Die Höhe der Minderung nach § 3 Abs 2 und § 4 Abs 1 (Ermessen des Gerichts), der Einzelfall des Mitverschuldens (Z 1 bis 3).
* Mehrere selbständige Taten mit Teilfreispruch oder Teileinstellung (1 Ob 116/17s, II.2.4: Der Anspruch entfällt, wenn die Haft schon allein wegen der Taten verhängt worden wäre, derentwegen verurteilt wurde); `Ausgang` kennt nur eine Tat. Die Teileinstellung bei Idealkonkurrenz ist wirkungslos (ebenda), sie ist `Ausgang.sonstiger` oder `Ausgang.endgueltigLosgeloest`.
* Der Anspruch nach Art 7 PersFrBVG (`PersFrBVG.Genugtuung`) und das Amtshaftungsgesetz (§ 1 Abs 2 StEG: „bleiben unberührt“); die Ersatzpflicht für Kosten des Strafverfahrens, die Ersatzfähigkeit des Vermögensschadens im Einzelnen (§ 5 Abs 1).
* Die Rechtslage für einen Freiheitsentzug, der vor dem 1. Jänner 2011 begonnen hat (§ 14 Abs 1 bis 3; `pruefeAb` gibt `none`; für die gesetzwidrige Haft mit Beginn ab 2005 nicht).
* § 14 Abs 1 Z 1 (Anhaltung, die vor 2005 begonnen und nach dem 31. Dezember 2004 geendet hat) und Z 2 (Wiederaufnahme: Rechtskraft der aufhebenden Entscheidung nach dem 31. Dezember 2004; `pruefeAb` kennt diesen Tag nicht und entscheidet allein nach dem Beginn der Haft, eine Wiederaufnahme ohne Freiheitsentzug ist damit nicht darstellbar); § 13 Abs 1 und 2 (Inkrafttreten, Außerkrafttreten des StEG 1969); §§ 15 und 16 (Verweisungen, Vollziehung).
* Widersprüchliche Eingaben (etwa eine Verletzung des Art 5 EMRK bei gesetzmäßiger Haft, ein Freispruch als Ergebnis der Haft neben einer neuerlichen Verurteilung) weist das Modell nicht ab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4, 10, 14 StEG; OGH 1 Ob 32/16m, 1 Ob 116/17s, 1 Ob 197/19f, RS0122965, RS0131057, RS0131058, RS0123973 | `anspruch_ohne_ausschluss`, `verdachtslage_lagen`

namespace AustrianLawLean.StEG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Die drei Fälle des Ersatzanspruchs nach § 2 Abs 1 StEG. -/
inductive Haftart where
  /-- § 2 Abs 1 Z 1: gesetzwidrige Haft. -/
  | gesetzwidrig
  /-- § 2 Abs 1 Z 2: ungerechtfertigte Haft. -/
  | ungerechtfertigt
  /-- § 2 Abs 1 Z 3: Wiederaufnahme. -/
  | wiederaufnahme
  deriving DecidableEq, Repr

/-- Ausgang des inländischen Strafverfahrens in Ansehung der Tat (des historischen Geschehens, „in Ansehung dieser Handlung“), derentwegen die Haft angeordnet war (§ 2 Abs 1 Z 2; 1 Ob 116/17s).
    Gemeint ist die ganze Tat: Eine Einstellung bloß zu einer mit ihr in Idealkonkurrenz stehenden strafbaren Handlung, bei Verurteilung wegen derselben Tat, ist wirkungslos und kein Freispruch
    (dann `sonstiger` oder `endgueltigLosgeloest`; etwa Einstellung zum Vergewaltigungsvorwurf und Verurteilung wegen Körperverletzung derselben Tat). -/
inductive Ausgang where
  /-- Freispruch, bei dem die Verdachtslage nicht berücksichtigt werden darf: § 259 Z 3 StPO (§ 3 Abs 2 Satz 2), analog § 336 StPO (RS0123973), und die gleichgehaltene Abweisung des Unterbringungsantrags nach Verneinung der Anlasstat durch die Geschworenen (RS0131058). -/
  | freispruchOhneVerdachtslage
  /-- Jeder andere Freispruch. -/
  | freispruch
  /-- Außer Verfolgung gesetzt oder eingestellt (durch Gericht oder Staatsanwaltschaft), aus einem anderen als den beiden folgenden Gründen. -/
  | ausserVerfolgung
  /-- Von der Verfolgung abgesehen, weil mit einer Verurteilung nicht mehr zu rechnen ist (1 Ob 32/16m; § 190 Z 2 StPO). -/
  | verfolgungAbgesehen
  /-- Rücktritt von der Verfolgung nach dem 11. Hauptstück der StPO oder Einstellung nach § 199 StPO (Diversion, § 3 Abs 1 Z 5). -/
  | diversion
  /-- Die Abweisung des Antrags auf Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 1 StGB gilt als Freispruch (OGH RS0131057); die Verneinung der Anlasstat durch die Geschworenen ist `freispruchOhneVerdachtslage`. -/
  | unterbringungAbgewiesen
  /-- Abbruch des Ermittlungsverfahrens nach § 197 Abs 1 StPO: weder Einstellung noch Freispruch (OGH 1 Ob 197/19f). -/
  | abbruch
  /-- Weder Freispruch noch Außerverfolgungsetzung, aber vom Vorwurf endgültig „losgelöst“ (Verurteilung wegen derselben Tat, aber einer anderen strafbaren Handlung, die keine Haft gerechtfertigt hätte). Nach RS0122965 zur Fassung vor 2011 eine ungerechtfertigte Haft, nach der geltenden Fassung und OGH 1 Ob 116/17s nicht. -/
  | endgueltigLosgeloest
  /-- Verurteilung wegen der Tat, laufendes Verfahren oder jeder andere Ausgang. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Zu welcher Haftzeit gehört der Anspruch aus der Wiederaufnahme? Für die Untersuchungshaft vor der aufgehobenen Verurteilung gilt zusätzlich § 2 Abs 1 Z 2 (OGH 1 Ob 116/17s, II.2.1). -/
inductive Haftzeit where
  /-- Untersuchungshaft (auch Verwahrungshaft) vor der aufgehobenen Verurteilung. -/
  | untersuchungshaft
  /-- Strafhaft oder vorbeugende Maßnahme auf Grund der aufgehobenen Verurteilung, oder kein Freiheitsentzug. -/
  | strafhaft
  deriving DecidableEq, Repr

/-- Ergebnis eines wiederaufgenommenen oder erneuerten Verfahrens (§ 2 Abs 1 Z 3). -/
inductive Neuentscheidung where
  /-- Kein Verfahren nach Wiederaufnahme, Erneuerung oder sonstiger Aufhebung eines früheren Urteils. -/
  | keine
  /-- „freigesprochen oder sonst außer Verfolgung gesetzt“. -/
  | freispruchOderAusserVerfolgung
  /-- „neuerlich verurteilt“ und „eine mildere Strafe verhängt [...] oder eine vorbeugende Maßnahme entfiel oder durch eine weniger belastende Maßnahme ersetzt“. -/
  | neuerlichVerurteiltMilder
  /-- „neuerlich verurteilt“, aber ohne mildere Strafe und ohne Wegfall oder Milderung einer vorbeugenden Maßnahme. -/
  | neuerlichVerurteiltNichtMilder
  deriving DecidableEq, Repr

/-- Die Ausschlussgründe des § 3 Abs 1 Z 2 bis 5 (Z 1, die Anrechnung, wirkt auf die Tage und steht in `StEG.Hoehe`). -/
inductive Ausschluss where
  /-- Z 2: nur nicht verfolgt, weil die Ermächtigung oder der Antrag zurückgenommen wurde oder die Strafbarkeit aus Gründen entfiel, die erst nach der Festnahme oder Anhaltung eintraten. -/
  | ermaechtigungZurueck
  /-- Z 3: nur nicht verfolgt, weil die Tat im Zustand der Zurechnungsunfähigkeit begangen wurde. -/
  | zurechnungsunfaehig
  /-- Z 4: an die Stelle der aufgehobenen Entscheidung trat nur wegen einer Gesetzesänderung eine günstigere. -/
  | gesetzesaenderung
  /-- Z 5: außer Verfolgung gesetzt, weil die Staatsanwaltschaft nach dem 11. Hauptstück der StPO zurückgetreten ist oder das Gericht nach § 199 StPO eingestellt hat (Diversion). -/
  | diversion
  deriving DecidableEq, Repr

/-- Der Sachverhalt. Tatsachen sind Pflichtfelder ohne Voreinstellung; nur die Wertung `gesetzwidrig` hat die Voreinstellung `offen`.
    Beispiele stehen in `muster` und den benannten Beispielen. -/
structure Lage where
  /-- § 2 Abs 1 Z 1: Festnahme oder Anhaltung „durch eine inländische Behörde oder eines ihrer Organe zum Zweck der Strafrechtspflege oder auf Grund der Entscheidung eines inländischen Strafgerichts“. -/
  inlaendischeStelle : Bool
  /-- Es gab eine Festnahme oder Anhaltung (Freiheitsentzug); Voraussetzung der Z 1 und 2 und von § 4. -/
  freiheitsentzug : Bool
  /-- § 2 Abs 1 Z 1: War die Festnahme oder Anhaltung „gesetzwidrig“? (Wertung; die Rechtswidrigkeitsprüfung selbst ist nicht modelliert.) -/
  gesetzwidrig : Wertung := .offen
  /-- § 10: Eine rechtskräftige Entscheidung eines inländischen Gerichts hat die Rechtswidrigkeit ausgesprochen (oder ein endgültiges Urteil des EGMR die Verletzung des Rechts auf persönliche Freiheit). -/
  bindend : Bool
  /-- § 2 Abs 1 Z 2: Festnahme oder Haft „wegen des Verdachts einer strafbaren Handlung“. -/
  verdacht : Bool
  /-- § 2 Abs 1 Z 2 und Z 3: Die Entscheidung stammt von einem inländischen Strafgericht, eine Einstellung auch von einer inländischen Staatsanwaltschaft (siehe `## Spannungen`). -/
  inlaendischeEntscheidung : Bool
  /-- § 2 Abs 1 Z 2: Ausgang des Strafverfahrens. -/
  ausgang : Ausgang
  /-- § 2 Abs 1 Z 3: Ergebnis des wiederaufgenommenen Verfahrens. -/
  neuentscheidung : Neuentscheidung
  /-- § 3 Abs 1 Z 2: nur nicht verfolgt wegen Zurücknahme von Ermächtigung oder Antrag oder wegen eines nachträglich eingetretenen Wegfalls der Strafbarkeit. -/
  ermaechtigungZurueck : Bool
  /-- § 3 Abs 1 Z 3: nur nicht verfolgt wegen Zurechnungsunfähigkeit. -/
  zurechnungsunfaehig : Bool
  /-- § 3 Abs 1 Z 4: günstigere Entscheidung nur wegen Gesetzesänderung. -/
  gesetzesaenderung : Bool
  /-- § 2 Abs 1 Z 3 (1 Ob 116/17s): Haftzeit, für die der Anspruch aus der Wiederaufnahme geprüft wird. -/
  haftzeit : Haftzeit
  /-- § 4 Abs 2: Erfolgte die Festnahme oder Anhaltung unter Verletzung des Art 5 EMRK oder des PersFrBVG? (Wertung; ein endgültiges Urteil des EGMR bindet, § 10 Satz 2.) -/
  verletzungArt5OderPersFrBVG : Wertung := .offen
  deriving DecidableEq, Repr

/-- Was das Gericht nach dem Grund noch berücksichtigen darf (Ermessen, nicht berechnet). -/
structure Minderung where
  /-- § 3 Abs 2 Satz 1 ist anzuwenden (nur ungerechtfertigte Haft und Wiederaufnahme). -/
  ermessenAbs2 : Bool
  /-- Darf die Verdachtslage berücksichtigt werden (§ 3 Abs 2; nein nach Freispruch gemäß § 259 Z 3 StPO und nach 1 Ob 32/16m)? -/
  verdachtslageBeachtlich : Wertung
  /-- § 4 Abs 1: Darf ein Mitverschulden an Festnahme oder Anhaltung berücksichtigt werden (nicht bei Verletzung des Art 5 EMRK oder des PersFrBVG in der gesetzwidrigen Haft, § 4 Abs 2)? -/
  mitverschuldenBeachtlich : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis für einen Fall des § 2 Abs 1. `offen` ist weder Anspruch noch Ausschluss. -/
inductive ArtErgebnis where
  /-- Der Fall des § 2 Abs 1 ist nach den Tatsachen nicht erfüllt. -/
  | nichtErfuellt
  /-- Erfüllt, aber nach § 3 Abs 1 Z 2 bis 5 ausgeschlossen. -/
  | ausgeschlossen (grund : Ausschluss)
  /-- Anspruch dem Grunde nach (die Höhe: `StEG.Hoehe`), mit den Ermessensgründen, die das Gericht prüfen darf. -/
  | anspruch (minderung : Minderung)
  /-- Nicht entschieden: Die Wertung „gesetzwidrig“ ist offen, oder ob ein Freispruch „nicht verfolgt“ im Sinn des § 3 Abs 1 Z 2 oder 3 ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung „gesetzwidrig“ nach § 2 Abs 1 Z 1 mit der Bindung des § 10: Fehlen inländische Stelle oder Freiheitsentzug, `nein`;
    sonst `ja` bei bindender Entscheidung, sonst die eingegebene Wertung. -/
def gesetzwidrigWirksam (l : Lage) : Wertung :=
  if l.inlaendischeStelle && l.freiheitsentzug then
    (if l.bindend then .ja else l.gesetzwidrig)
  else .nein

/-- § 2 Abs 1 Z 2: ungerechtfertigte Haft (mit den Rechtssätzen und Entscheidungen zum Ausgang; `endgueltigLosgeloest` und `abbruch` gehören nicht dazu, siehe `## Spannungen`). -/
def ungerechtfertigt (l : Lage) : Bool :=
  l.freiheitsentzug && l.verdacht && l.inlaendischeEntscheidung &&
    (match l.ausgang with
     | .freispruchOhneVerdachtslage | .freispruch | .ausserVerfolgung | .verfolgungAbgesehen | .diversion | .unterbringungAbgewiesen => true
     | .abbruch | .endgueltigLosgeloest | .sonstiger => false)

/-- § 2 Abs 1 Z 3: Wiederaufnahme mit Freispruch, Außerverfolgungsetzung oder milderer neuer Entscheidung. -/
def wiederaufnahmeErfuellt (l : Lage) : Bool :=
  l.inlaendischeEntscheidung &&
    (match l.neuentscheidung with
     | .freispruchOderAusserVerfolgung | .neuerlichVerurteiltMilder => true
     | .keine | .neuerlichVerurteiltNichtMilder => false)

/-- § 3 Abs 1 Z 2 und 3: „nur deshalb nicht verfolgt“. Nach Außerverfolgungsetzung oder Einstellung `ja`; nach einem Freispruch `offen` (Lesart oben); sonst `nein`. -/
def nichtVerfolgt : Ausgang → Wertung
  | .ausserVerfolgung | .verfolgungAbgesehen => .ja
  | .freispruchOhneVerdachtslage | .freispruch | .unterbringungAbgewiesen => .offen
  | .diversion | .abbruch | .endgueltigLosgeloest | .sonstiger => .nein

/-- § 3 Abs 1 Z 2, 3 und 5 (ungerechtfertigte Haft): der erste einschlägige Ausschluss in der Reihenfolge des Gesetzes. `none` = keiner greift, `some none` = offen. -/
def ausschlussUngerechtfertigt (l : Lage) : Option (Option Ausschluss) :=
  if l.ermaechtigungZurueck ∧ nichtVerfolgt l.ausgang = .ja then some (some .ermaechtigungZurueck)
  else if l.zurechnungsunfaehig ∧ nichtVerfolgt l.ausgang = .ja then some (some .zurechnungsunfaehig)
  else if l.ausgang = .diversion then some (some .diversion)
  else if (l.ermaechtigungZurueck ∨ l.zurechnungsunfaehig) ∧ nichtVerfolgt l.ausgang = .offen then some none
  else none

/-- § 3 Abs 1 Z 4 und 5 (Wiederaufnahme): Gesetzesänderung oder Diversion (Z 5 setzt voraus, dass außer Verfolgung gesetzt wurde). -/
def ausschlussWiederaufnahme (l : Lage) : Option Ausschluss :=
  if l.gesetzesaenderung then some .gesetzesaenderung
  else if l.neuentscheidung = .freispruchOderAusserVerfolgung ∧ l.ausgang = .diversion then some .diversion
  else none

/-- § 3 Abs 2: Darf die Verdachtslage berücksichtigt werden? Nur ungerechtfertigte Haft und Wiederaufnahme. -/
def verdachtslageRegel (l : Lage) : Haftart → Wertung
  | .gesetzwidrig => .nein
  | a =>
    match l.ausgang with
    | .freispruchOhneVerdachtslage | .verfolgungAbgesehen => .nein
    | .freispruch => .ja
    | .ausserVerfolgung | .diversion | .unterbringungAbgewiesen => .offen
    | .abbruch | .endgueltigLosgeloest | .sonstiger =>
      if a = .wiederaufnahme ∧ l.neuentscheidung = .freispruchOderAusserVerfolgung then .offen else .ja

/-- § 4 Abs 1 und 2: Darf ein Mitverschulden berücksichtigt werden? Nur bei einem Freiheitsentzug; bei der gesetzwidrigen Haft nicht, wenn Art 5 EMRK oder das PersFrBVG verletzt wurde. -/
def mitverschuldenRegel (l : Lage) (a : Haftart) : Wertung :=
  if !l.freiheitsentzug then .nein
  else if a = .gesetzwidrig then l.verletzungArt5OderPersFrBVG.nicht
  else .ja

/-- Die Ermessensgründe nach dem Grund (§ 3 Abs 2, § 4 Abs 1 und 2). -/
def minderung (l : Lage) (a : Haftart) : Minderung :=
  { ermessenAbs2 := a != .gesetzwidrig
    verdachtslageBeachtlich := verdachtslageRegel l a
    mitverschuldenBeachtlich := mitverschuldenRegel l a }

/-- § 2 Abs 1 Z 2 mit § 3: das Ergebnis für die ungerechtfertigte Haft, mit den Ermessensgründen `m`. -/
def pruefeUngerechtfertigt (l : Lage) (m : Minderung) : ArtErgebnis :=
  if ungerechtfertigt l then
    (match ausschlussUngerechtfertigt l with
     | some (some g) => .ausgeschlossen g
     | some none => .offen
     | none => .anspruch m)
  else .nichtErfuellt

/-- § 2 Abs 1 mit § 3 Abs 1 Z 2 bis 5, § 3 Abs 2, § 4 und § 10: das Ergebnis für einen Fall des Ersatzanspruchs. Bei der Wiederaufnahme ist es das Ergebnis für die Haftzeit `l.haftzeit`:
    Für die Untersuchungshaft braucht es zusätzlich die ungerechtfertigte Haft (1 Ob 116/17s). -/
def pruefeArt (l : Lage) (a : Haftart) : ArtErgebnis :=
  match a with
  | .gesetzwidrig =>
    match gesetzwidrigWirksam l with
    | .nein => .nichtErfuellt
    | .offen => .offen
    | .ja => .anspruch (minderung l a)
  | .ungerechtfertigt => pruefeUngerechtfertigt l (minderung l a)
  | .wiederaufnahme =>
    if wiederaufnahmeErfuellt l then
      (match ausschlussWiederaufnahme l with
       | some g => .ausgeschlossen g
       | none =>
         match l.haftzeit with
         | .strafhaft => .anspruch (minderung l a)
         | .untersuchungshaft => pruefeUngerechtfertigt l (minderung l a))
    else .nichtErfuellt

/-- Alle drei Fälle des § 2 Abs 1 für einen Sachverhalt (ein Sachverhalt kann mehrere erfüllen). -/
def pruefe (l : Lage) : List (Haftart × ArtErgebnis) :=
  [.gesetzwidrig, .ungerechtfertigt, .wiederaufnahme].map fun a => (a, pruefeArt l a)

/-- Welche Fassung gilt für einen Freiheitsentzug, der am `beginn` begonnen hat (§ 14)? Die einzige Zeitschranke des Modells; `StEG.Hoehe` und `StEG.Verfahren` fragen sie ebenfalls ab. -/
inductive Regime where
  /-- Beginn bis 31. Dezember 2004: das StEG 2005 ist nur in den Übergangsfällen des § 14 Abs 1 anzuwenden, die das Modell nicht kennt. -/
  | vorStEG2005
  /-- Beginn 2005 bis 2010: Stammfassung; nur die gesetzwidrige Haft und die Verfahrensregeln sind modelliert. -/
  | stammfassung
  /-- Beginn ab 1. Jänner 2011: Fassung des Budgetbegleitgesetzes 2011. -/
  | bbg2011
  deriving DecidableEq, Repr

/-- § 14 Abs 1 bis 3: die Fassung nach dem Beginn des Freiheitsentzugs. -/
def regime (beginn : AustrianLawLean.AVG.Fristen.Datum) : Regime :=
  if beginn.toTag ≤ AustrianLawLean.AVG.Fristen.tagNr 2004 12 31 then .vorStEG2005
  else if beginn.toTag ≤ AustrianLawLean.AVG.Fristen.tagNr 2010 12 31 then .stammfassung
  else .bbg2011

/-- § 14 Abs 1 bis 3: `pruefeArt` nur in der Fassung des Budgetbegleitgesetzes 2011; die gesetzwidrige Haft, die die Änderung 2011 nicht betrifft, schon in der Stammfassung. Sonst `none` (die ältere Rechtslage ist
    nicht modelliert, das ist weder Anspruch noch kein Anspruch). Die Rechtskraft der aufhebenden Entscheidung (§ 14 Abs 1 Z 2) kennt die Funktion nicht. -/
def pruefeAb (beginn : AustrianLawLean.AVG.Fristen.Datum) (l : Lage) (a : Haftart) : Option ArtErgebnis :=
  match regime beginn with
  | .vorStEG2005 => none
  | .stammfassung => if a = .gesetzwidrig then some (pruefeArt l a) else none
  | .bbg2011 => some (pruefeArt l a)

/-- Steht ein Anspruch dem Grunde nach in mindestens einem Fall fest? (`Festgestellt`: `false` heißt nicht „kein Anspruch“, auch `offen` ergibt `false`.) -/
def anspruchFestgestellt (l : Lage) : Bool :=
  (pruefe l).any fun p => match p.2 with | .anspruch _ => true | _ => false

/-! ## Schnittstelle für Offen-Ausgänge -/

instance : Verfeinerbar ArtErgebnis := Verfeinerbar.flach ArtErgebnis.offen

/-- **Satz (offen bei der gesetzwidrigen Haft genau bei offener Wertung):** Sie ist genau dann `offen`, wenn die inländische Stelle und der Freiheitsentzug feststehen, keine bindende
    Entscheidung vorliegt und die Wertung offen ist. -/
theorem gesetzwidrig_offen_gdw (l : Lage) :
    pruefeArt l .gesetzwidrig = .offen ↔
      (l.inlaendischeStelle = true ∧ l.freiheitsentzug = true ∧ l.bindend = false ∧ l.gesetzwidrig = .offen) := by
  simp only [pruefeArt, gesetzwidrigWirksam]
  cases hi : l.inlaendischeStelle <;> cases hf : l.freiheitsentzug <;> cases hb : l.bindend <;> cases hw : l.gesetzwidrig <;> simp

/-- **Satz (feststehend schlägt offen):** Fehlt die inländische Stelle oder der Freiheitsentzug, ist die gesetzwidrige Haft `nichtErfuellt`, nie `offen`,
    gleich welche Wertung eingegeben ist. -/
theorem fehlende_voraussetzung_nie_offen (l : Lage) (h : (l.inlaendischeStelle && l.freiheitsentzug) = false) :
    pruefeArt l .gesetzwidrig = .nichtErfuellt := by
  simp [pruefeArt, gesetzwidrigWirksam, h]

/-- Für die Fälle ohne Wertung hängt das Ergebnis nicht von `gesetzwidrig` ab. -/
theorem pruefeArt_ohne_wertung (l : Lage) (w : Wertung) (a : Haftart) (h : a ≠ .gesetzwidrig) :
    pruefeArt { l with gesetzwidrig := w } a = pruefeArt l a := by
  cases a
  · exact absurd rfl h
  · rfl
  · rfl

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man die offene Wertung `gesetzwidrig`, verfeinert sich das Ergebnis. -/
theorem pruefeArt_monoton (l : Lage) (a : Haftart) :
    Monoton (fun w : Wertung => pruefeArt { l with gesetzwidrig := w } a) := by
  intro w w' h
  have hh : w = Wertung.offen ∨ w = w' := h
  show pruefeArt { l with gesetzwidrig := w } a = .offen ∨
    pruefeArt { l with gesetzwidrig := w } a = pruefeArt { l with gesetzwidrig := w' } a
  by_cases ha : a = .gesetzwidrig
  · subst ha
    rcases hh with rfl | rfl
    · cases hi : (l.inlaendischeStelle && l.freiheitsentzug) <;> cases hb : l.bindend <;>
        simp [pruefeArt, gesetzwidrigWirksam, hi, minderung, mitverschuldenRegel, verdachtslageRegel]
    · exact Or.inr rfl
  · right
    rw [pruefeArt_ohne_wertung l w a ha, pruefeArt_ohne_wertung l w' a ha]

/-- **Satz (Exaktheit, Schnittstelle, gesetzwidrige Haft):** Ist das Ergebnis nicht entschieden, gibt es zwei Entscheidungen der Wertung `gesetzwidrig` (`ja` und `nein`), die zu
    verschiedenen entschiedenen Ergebnissen führen: Anspruch und `nichtErfuellt`. -/
theorem pruefeArt_exakt (l : Lage) :
    Exakt (fun w : Wertung => pruefeArt { l with gesetzwidrig := w } .gesetzwidrig) := by
  intro w hne
  have h0 : pruefeArt { l with gesetzwidrig := w } .gesetzwidrig = .offen := by
    simpa [Verfeinerbar.Entschieden, Verfeinerbar.flach] using hne
  obtain ⟨hi, hf, hb, hw⟩ := (gesetzwidrig_offen_gdw { l with gesetzwidrig := w }).1 h0
  have hw' : w = .offen := hw
  subst hw'
  dsimp only at hi hf hb
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩ <;>
    simp [Verfeinerbar.Entschieden, Verfeinerbar.Verfeinert, pruefeArt, gesetzwidrigWirksam, hi, hf, hb]

/-- **Satz (1 Ob 116/17s, Wortlaut der geltenden Fassung; ausgewiesen: folgt aus der Definition):** Wer wegen derselben Tat, aber einer anderen strafbaren Handlung verurteilt
    wurde (`Ausgang.endgueltigLosgeloest`), hat nach der geltenden Fassung keine ungerechtfertigte Haft erlitten; der ältere Rechtssatz RS0122965 gilt für die
    Fassung vor 2011 (Lesart des OGH, siehe `## Spannungen`). -/
theorem losgeloest_nicht_ungerechtfertigt (l : Lage) (ha : l.ausgang = .endgueltigLosgeloest) : ungerechtfertigt l = false := by
  simp [ungerechtfertigt, ha]

/-- **Satz (§ 10, Bindung; ausgewiesen: folgt aus der Definition):** Hat ein inländisches Gericht die Rechtswidrigkeit rechtskräftig ausgesprochen und stammt der Freiheitsentzug von einer inländischen
    Stelle, besteht der Anspruch dem Grunde nach, gleich welche Wertung `gesetzwidrig` sonst hat. -/
theorem bindung_gibt_anspruch (l : Lage) (hi : l.inlaendischeStelle = true) (hf : l.freiheitsentzug = true) (hb : l.bindend = true) :
    pruefeArt l .gesetzwidrig = .anspruch (minderung l .gesetzwidrig) := by
  simp [pruefeArt, gesetzwidrigWirksam, hi, hf, hb]

/-- **Satz (§ 3 Abs 1 Z 2 bis 5 treffen die gesetzwidrige Haft nicht; ausgewiesen: folgt aus der Definition):** Die gesetzwidrige Haft ist durch keinen Ausschluss der Z 2 bis 5 ausgeschlossen. -/
theorem gesetzwidrig_nie_ausgeschlossen (l : Lage) (g : Ausschluss) : pruefeArt l .gesetzwidrig ≠ .ausgeschlossen g := by
  unfold pruefeArt
  cases gesetzwidrigWirksam l <;> simp

/-- **Satz (Anspruch nur ohne Ausschluss):** Ein Anspruch wegen ungerechtfertigter Haft setzt voraus, dass die Haft ungerechtfertigt ist und weder Z 2 (Ermächtigung) noch Z 3
    (Zurechnungsunfähigkeit) noch Z 5 (Diversion) greift oder offen ist. -/
theorem anspruch_ohne_ausschluss (l : Lage) (m : Minderung) (h : pruefeArt l .ungerechtfertigt = .anspruch m) :
    ungerechtfertigt l = true ∧ ausschlussUngerechtfertigt l = none := by
  simp only [pruefeArt, pruefeUngerechtfertigt] at h
  split at h
  · rename_i hu
    refine ⟨hu, ?_⟩
    split at h
    · simp at h
    · simp at h
    · assumption
  · simp at h

/-- **Satz (Staatsanwaltschaft genügt, 1 Ob 32/16m und 1 Ob 116/17s; ausgewiesen: folgt aus der Definition):** Nach Untersuchungshaft wegen Verdachts und Einstellung durch eine
    inländische Stelle (aus anderem Grund oder weil keine Verurteilung zu erwarten ist) ist die Haft ungerechtfertigt. -/
theorem einstellung_genuegt (l : Lage) (h : l.ausgang = .ausserVerfolgung ∨ l.ausgang = .verfolgungAbgesehen)
    (hf : l.freiheitsentzug = true) (hv : l.verdacht = true) (hg : l.inlaendischeEntscheidung = true) : ungerechtfertigt l = true := by
  rcases h with h | h <;> simp [ungerechtfertigt, h, hf, hv, hg]

/-- **Satz (Abbruch genügt nicht, 1 Ob 197/19f; ausgewiesen: folgt aus der Definition):** Der Abbruch nach § 197 Abs 1 StPO ergibt keine ungerechtfertigte Haft. -/
theorem abbruch_genuegt_nicht (l : Lage) (h : l.ausgang = .abbruch) : ungerechtfertigt l = false := by
  simp [ungerechtfertigt, h]

/-- **Satz (§ 4 Abs 2; ausgewiesen: folgt aus der Definition):** Bei gesetzwidriger Haft unter Verletzung des Art 5 EMRK oder des PersFrBVG ist das Mitverschulden nie zu berücksichtigen. -/
theorem mitverschulden_nie_bei_verletzung (l : Lage) (h : l.verletzungArt5OderPersFrBVG = .ja) :
    (minderung l .gesetzwidrig).mitverschuldenBeachtlich = .nein := by
  cases hf : l.freiheitsentzug <;> simp [minderung, mitverschuldenRegel, hf, h, Wertung.nicht]

/-- **Satz (§ 3 Abs 2 gilt nicht für die gesetzwidrige Haft; ausgewiesen: folgt aus der Definition):** Für die gesetzwidrige Haft gibt es kein Ermessen nach § 3 Abs 2 und keine Berücksichtigung der Verdachtslage. -/
theorem gesetzwidrig_ohne_ermessen_abs2 (l : Lage) :
    (minderung l .gesetzwidrig).ermessenAbs2 = false ∧ (minderung l .gesetzwidrig).verdachtslageBeachtlich = .nein := by
  simp [minderung, verdachtslageRegel]

/-! ## Beispiele (alle Ausgänge, Nicht-Leerheit) -/

/-- Muster: Untersuchungshaft von einer inländischen Stelle wegen Verdachts, Verfahren noch offen, kein Ausschluss. Die Wertungen sind offen. -/
def muster : Lage where
  inlaendischeStelle := true
  freiheitsentzug := true
  bindend := false
  verdacht := true
  inlaendischeEntscheidung := true
  ausgang := .sonstiger
  neuentscheidung := .keine
  ermaechtigungZurueck := false
  zurechnungsunfaehig := false
  gesetzesaenderung := false
  haftzeit := .untersuchungshaft

/-- Beispiel: Freispruch (nicht nach § 259 Z 3 StPO) nach Untersuchungshaft: Anspruch aus ungerechtfertigter Haft, die Verdachtslage darf berücksichtigt werden, ein Mitverschulden auch. -/
theorem beispiel_freispruch_anspruch :
    pruefeArt { muster with ausgang := .freispruch } .ungerechtfertigt = .anspruch ⟨true, .ja, .ja⟩ := by decide

/-- Beispiel: Freispruch nach § 259 Z 3 StPO: Anspruch, die Verdachtslage darf nicht berücksichtigt werden. -/
theorem beispiel_freispruch_259z3 :
    pruefeArt { muster with ausgang := .freispruchOhneVerdachtslage } .ungerechtfertigt = .anspruch ⟨true, .nein, .ja⟩ := by decide

/-- **Beispiel (die drei Lagen des § 3 Abs 2):** Freispruch ohne Verdachtslage und Absehen von der Verfolgung (1 Ob 32/16m): unbeachtlich; anderer Einstellungsgrund: offen; anderer Freispruch:
    beachtlich. -/
theorem verdachtslage_lagen :
    (minderung { muster with ausgang := .freispruchOhneVerdachtslage } .ungerechtfertigt).verdachtslageBeachtlich = .nein ∧
    (minderung { muster with ausgang := .verfolgungAbgesehen } .ungerechtfertigt).verdachtslageBeachtlich = .nein ∧
    (minderung { muster with ausgang := .ausserVerfolgung } .ungerechtfertigt).verdachtslageBeachtlich = .offen ∧
    (minderung { muster with ausgang := .freispruch } .ungerechtfertigt).verdachtslageBeachtlich = .ja := by decide

/-- Beispiel: Verurteilung wegen der Tat (Ausgang „sonstiger“) ergibt keine ungerechtfertigte Haft. -/
theorem beispiel_verurteilt_nicht_erfuellt :
    pruefeArt { muster with ausgang := .sonstiger } .ungerechtfertigt = .nichtErfuellt := by decide

/-- Beispiel: Zurechnungsunfähigkeit schließt den Anspruch nach Einstellung aus (§ 3 Abs 1 Z 3), nach einem Freispruch ist es offen. -/
theorem beispiel_zurechnungsunfaehig :
    pruefeArt { muster with ausgang := .ausserVerfolgung, zurechnungsunfaehig := true } .ungerechtfertigt = .ausgeschlossen .zurechnungsunfaehig ∧
    pruefeArt { muster with ausgang := .freispruch, zurechnungsunfaehig := true } .ungerechtfertigt = .offen ∧
    pruefeArt { muster with ausgang := .freispruch, ermaechtigungZurueck := true } .ungerechtfertigt = .offen := by decide

/-- Beispiel: Rücktritt von der Verfolgung (Diversion) schließt aus (§ 3 Abs 1 Z 5), bei ungerechtfertigter Haft ebenso wie bei der Wiederaufnahme. -/
theorem beispiel_diversion :
    pruefeArt { muster with ausgang := .diversion } .ungerechtfertigt = .ausgeschlossen .diversion ∧
    pruefeArt { muster with ausgang := .diversion, neuentscheidung := .freispruchOderAusserVerfolgung, haftzeit := .strafhaft } .wiederaufnahme =
      .ausgeschlossen .diversion := by decide

/-- Beispiel: Ermächtigung zurückgenommen (§ 3 Abs 1 Z 2) und Gesetzesänderung bei der Wiederaufnahme (Z 4). -/
theorem beispiel_ermaechtigung_gesetzesaenderung :
    pruefeArt { muster with ausgang := .ausserVerfolgung, ermaechtigungZurueck := true } .ungerechtfertigt =
      .ausgeschlossen .ermaechtigungZurueck ∧
    pruefeArt { muster with neuentscheidung := .neuerlichVerurteiltMilder, gesetzesaenderung := true } .wiederaufnahme =
      .ausgeschlossen .gesetzesaenderung := by decide

/-- Beispiel (Wiederaufnahme, Strafhaft, beide Seiten): Neuerliche Verurteilung mit milderer Strafe gibt den Anspruch, ohne mildere Strafe nicht. -/
theorem beispiel_wiederaufnahme_grenze :
    pruefeArt { muster with neuentscheidung := .neuerlichVerurteiltMilder, haftzeit := .strafhaft } .wiederaufnahme = .anspruch ⟨true, .ja, .ja⟩ ∧
    pruefeArt { muster with neuentscheidung := .neuerlichVerurteiltNichtMilder, haftzeit := .strafhaft } .wiederaufnahme = .nichtErfuellt := by decide

/-- **Beispiel (1 Ob 116/17s: die Haftzeit entscheidet):** Dieselbe Wiederaufnahme mit milderer Strafe wegen derselben Tat (Vergewaltigung wird zu Körperverletzung): für die Strafhaft
    Anspruch, für die Untersuchungshaft keiner. -/
theorem beispiel_haftzeit :
    let l : Lage := { muster with ausgang := .endgueltigLosgeloest, neuentscheidung := .neuerlichVerurteiltMilder }
    pruefeArt { l with haftzeit := .strafhaft } .wiederaufnahme = .anspruch ⟨true, .ja, .ja⟩ ∧
    pruefeArt { l with haftzeit := .untersuchungshaft } .wiederaufnahme = .nichtErfuellt := by decide

/-- Beispiel (gesetzwidrige Haft): Offene Wertung ergibt `offen`, `ja` den Anspruch (Mitverschulden offen, solange über die Verletzung des Art 5 EMRK nicht entschieden ist), unter
    Verletzung ohne Mitverschulden, ohne Verletzung mit, `nein` und fehlende inländische Stelle `nichtErfuellt`. -/
theorem beispiel_gesetzwidrig_ausgaenge :
    pruefeArt muster .gesetzwidrig = .offen ∧
    pruefeArt { muster with gesetzwidrig := .ja } .gesetzwidrig = .anspruch ⟨false, .nein, .offen⟩ ∧
    pruefeArt { muster with gesetzwidrig := .ja, verletzungArt5OderPersFrBVG := .ja } .gesetzwidrig = .anspruch ⟨false, .nein, .nein⟩ ∧
    pruefeArt { muster with gesetzwidrig := .ja, verletzungArt5OderPersFrBVG := .nein } .gesetzwidrig = .anspruch ⟨false, .nein, .ja⟩ ∧
    pruefeArt { muster with gesetzwidrig := .nein } .gesetzwidrig = .nichtErfuellt ∧
    pruefeArt { muster with inlaendischeStelle := false } .gesetzwidrig = .nichtErfuellt := by decide

/-- Beispiel (§ 10): Eine rechtskräftig ausgesprochene Rechtswidrigkeit gibt den Anspruch auch bei offener Wertung. -/
theorem steg_beispiel_bindung :
    pruefeArt { muster with bindend := true } .gesetzwidrig = .anspruch ⟨false, .nein, .offen⟩ := by decide

/-- Beispiel (1 Ob 116/17s): Verurteilung wegen derselben Tat, aber einer anderen strafbaren Handlung, begründet nach der geltenden Fassung keinen Anspruch wegen ungerechtfertigter Haft. -/
theorem beispiel_losgeloest :
    pruefeArt { muster with ausgang := .endgueltigLosgeloest } .ungerechtfertigt = .nichtErfuellt := by decide

/-- Beispiel (Einstellung und Abbruch): Nach Einstellung durch die Staatsanwaltschaft ist die Haft ungerechtfertigt, nach dem Abbruch nach § 197 Abs 1 StPO nicht. -/
theorem beispiel_einstellung_abbruch :
    pruefeArt { muster with ausgang := .verfolgungAbgesehen } .ungerechtfertigt = .anspruch ⟨true, .nein, .ja⟩ ∧
    pruefeArt { muster with ausgang := .abbruch } .ungerechtfertigt = .nichtErfuellt := by decide

/-- Beispiel (Mehrere Fälle): Ein Sachverhalt kann mehrere Fälle erfüllen; hier gesetzwidrige und ungerechtfertigte Haft zugleich. -/
theorem beispiel_mehrere_faelle :
    let l : Lage := { muster with gesetzwidrig := .ja, ausgang := .freispruch, verletzungArt5OderPersFrBVG := .nein }
    pruefe l = [(.gesetzwidrig, .anspruch ⟨false, .nein, .ja⟩), (.ungerechtfertigt, .anspruch ⟨true, .ja, .ja⟩), (.wiederaufnahme, .nichtErfuellt)] ∧
    anspruchFestgestellt l = true ∧ anspruchFestgestellt muster = false := by decide

/-- **Satz (Rechtsprechung, OGH RS0131057, ECLI:AT:OGH0002:2016:RS0131057):** Die Abweisung des Antrags auf Unterbringung nach § 21 Abs 1 StGB ergibt nach Untersuchungshaft wegen Verdachts
    eine ungerechtfertigte Haft (die Ausschlüsse des § 3 bleiben zu prüfen), obwohl § 2 Abs 1 Z 2 nur Freispruch und Außerverfolgungsetzung nennt. (Ausgewiesen: folgt aus der Definition.) -/
theorem unterbringung_abgewiesen_ungerechtfertigt (l : Lage) (h : l.ausgang = .unterbringungAbgewiesen) (hf : l.freiheitsentzug = true) (hv : l.verdacht = true)
    (hg : l.inlaendischeEntscheidung = true) : ungerechtfertigt l = true := by
  simp [ungerechtfertigt, h, hf, hv, hg]

/-- **Beispiel (OGH RS0131058, ECLI:AT:OGH0002:2016:RS0131058):** Verneinen die Geschworenen die Anlasstat und wird die Unterbringung abgewiesen, ist der Ausgang `freispruchOhneVerdachtslage`:
    Anspruch, ohne dass die Verdachtslage berücksichtigt werden darf. Bei anderer Abweisung bleibt das offen. -/
theorem beispiel_unterbringung_abgewiesen :
    pruefeArt { muster with ausgang := .unterbringungAbgewiesen } .ungerechtfertigt = .anspruch ⟨true, .offen, .ja⟩ ∧
    pruefeArt { muster with ausgang := .freispruchOhneVerdachtslage } .ungerechtfertigt = .anspruch ⟨true, .nein, .ja⟩ := by decide

/-- **Beispiel (jede Tatsache der Z 2 und 3 ist nötig):** Ohne Freiheitsentzug, ohne Verdacht oder ohne inländische Entscheidung ist die Haft nicht „ungerechtfertigt“; ohne inländische
    Entscheidung auch keine Wiederaufnahme. -/
theorem beispiel_tatsachen_noetig :
    ungerechtfertigt { muster with ausgang := .freispruch } = true ∧
    ungerechtfertigt { muster with ausgang := .freispruch, freiheitsentzug := false } = false ∧
    ungerechtfertigt { muster with ausgang := .freispruch, verdacht := false } = false ∧
    ungerechtfertigt { muster with ausgang := .freispruch, inlaendischeEntscheidung := false } = false ∧
    wiederaufnahmeErfuellt { muster with neuentscheidung := .freispruchOderAusserVerfolgung } = true ∧
    wiederaufnahmeErfuellt { muster with neuentscheidung := .freispruchOderAusserVerfolgung, inlaendischeEntscheidung := false } = false := by decide

/-- **Beispiel (ein Ausschluss wirkt nur in seiner Haftart, § 3 Abs 1):** Ermächtigung (Z 2) und Zurechnungsunfähigkeit (Z 3) schließen die Wiederaufnahme der Strafhaft nicht aus, die
    Gesetzesänderung (Z 4) nicht die ungerechtfertigte Haft. Treffen Z 2 und Z 3 zusammen, nennt das Modell den ersten Grund in der Reihenfolge des Gesetzes. -/
theorem ausschluss_nur_in_seiner_art :
    ausschlussWiederaufnahme { muster with ermaechtigungZurueck := true, zurechnungsunfaehig := true } = none ∧
    ausschlussUngerechtfertigt { muster with gesetzesaenderung := true } = none ∧
    ausschlussUngerechtfertigt { muster with ausgang := .ausserVerfolgung, ermaechtigungZurueck := true, zurechnungsunfaehig := true } = some (some .ermaechtigungZurueck) := by decide

/-- **Beispiel (§ 4 Abs 1):** Ohne Freiheitsentzug (Wiederaufnahme ohne Haft) gibt es kein Mitverschulden an Festnahme oder Anhaltung; bei ungerechtfertigter Haft bleibt es auch bei
    Verletzung des Art 5 EMRK beachtlich (§ 4 Abs 2 nennt nur die gesetzwidrige Haft). -/
theorem beispiel_mitverschulden_grenzen :
    (minderung { muster with freiheitsentzug := false } .wiederaufnahme).mitverschuldenBeachtlich = .nein ∧
    (minderung { muster with verletzungArt5OderPersFrBVG := .ja } .ungerechtfertigt).mitverschuldenBeachtlich = .ja := by decide

/-- **Beispiel (§ 14, beide Seiten):** Beginnt der Freiheitsentzug am 31. Dezember 2010, sagt das Modell zur ungerechtfertigten Haft nichts (`none`), am 1. Jänner 2011 prüft es; die
    gesetzwidrige Haft prüft es ab dem 1. Jänner 2005. -/
theorem beispiel_uebergang :
    pruefeAb ⟨2010, 12, 31⟩ { muster with ausgang := .freispruch } .ungerechtfertigt = none ∧
    pruefeAb ⟨2011, 1, 1⟩ { muster with ausgang := .freispruch } .ungerechtfertigt = some (.anspruch ⟨true, .ja, .ja⟩) ∧
    pruefeAb ⟨2004, 12, 31⟩ muster .gesetzwidrig = none ∧ pruefeAb ⟨2005, 1, 1⟩ muster .gesetzwidrig = some .offen ∧
    regime ⟨2004, 12, 31⟩ = .vorStEG2005 ∧ regime ⟨2005, 1, 1⟩ = .stammfassung ∧ regime ⟨2010, 12, 31⟩ = .stammfassung ∧
    regime ⟨2011, 1, 1⟩ = .bbg2011 := by decide

/-- Diversion, Abbruch, endgültige Loslösung und sonstige Ausgänge sind kein „nur deshalb nicht verfolgt“. -/
theorem nicht_verfolgt_uebrige_ausgaenge :
    nichtVerfolgt .diversion = .nein ∧
    nichtVerfolgt .abbruch = .nein ∧
    nichtVerfolgt .endgueltigLosgeloest = .nein ∧
    nichtVerfolgt .sonstiger = .nein := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Offen ist die Verdachtslage bei sonstigem Ausgang nur bei Wiederaufnahme mit Freispruch. -/
theorem verdachtslage_wiederaufnahme_offen :
    verdachtslageRegel { muster with ausgang := .sonstiger, neuentscheidung := .freispruchOderAusserVerfolgung } .wiederaufnahme = .offen ∧
    verdachtslageRegel { muster with ausgang := .sonstiger, neuentscheidung := .freispruchOderAusserVerfolgung } .ungerechtfertigt = .ja ∧
    verdachtslageRegel { muster with ausgang := .sonstiger, neuentscheidung := .neuerlichVerurteiltMilder } .wiederaufnahme = .ja := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

end AustrianLawLean.StEG.Anspruch
