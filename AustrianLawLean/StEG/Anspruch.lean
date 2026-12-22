import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Haftentschädigung nach dem StEG 2005: Anspruch dem Grunde nach (§§ 1 bis 4, 10 StEG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Strafrechtliches Entschädigungsgesetz 2005
(BGBl. I Nr. 125/2004, Gesetzesnummer 20003749): § 1 (`NOR40057724`), § 2 (`NOR40124551`), § 3 (`NOR40124552`),
§ 4 (`NOR40057727`), § 10 (`NOR40057733`), § 13 (`NOR40124554`), § 14 (`NOR40124555`). Keine kundgemachte künftige Fassung gefunden (Abfrage der Paragraphenliste mit
Fassungsdatum 13. Dezember 2026). § 2 Abs 1 Z 2, § 3 Abs 1 Z 3 bis 5 und Abs 2 gelten in der Fassung des Budgetbegleitgesetzes 2011 für
Freiheitsentzug, der nach dem 31. Dezember 2010 begonnen hat (§ 13 Abs 3, § 14 Abs 3). `pruefeArt` und `pruefe` gelten für solche Sachverhalte; `pruefeAb` gibt für einen früheren Beginn `none` (ältere Rechtslage nicht modelliert; für die gesetzwidrige Haft, die die Änderung 2011 nicht betrifft, gilt das StEG 2005 bei Beginn ab dem 1. Jänner 2005. Bei früherem Beginn entscheidet § 14 Abs 1 Z 1 nach dem Ende der Anhaltung (nach dem 31. Dezember 2004), das `pruefeAb` nicht kennt; es gibt dann `none`).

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
* **OGH RS0131058** (ECLI:AT:OGH0002:2016:RS0131058): Bei Verneinung der Anlasstat durch die Geschworenen und Abweisung des Unterbringungsantrags »ist eine solche Abweisung bei Anwendung des § 3 Abs 2 StEG einem Freispruch gemäß § 259 Z 3 StPO gleichzuhalten, sodass der Tatverdacht nicht berücksichtigt werden darf.« Das Feld `Lage.freispruchOhneVerdachtslage` ist so zu füllen.
* **OGH RS0123973** (ECLI:AT:OGH0002:2008:RS0123973): »Die Bestimmung des § 3 Abs 2 2. Satz StEG 2005, wonach die Verdachtslage im Fall eines Freispruchs nach § 259 Z 3 StPO 1975 nicht berücksichtigt werden kann, ist auf den Fall eines Freispruchs nach § 336 StPO 1975 analog anzuwenden.« (Analogie des OGH, gleiches Feld.)
* **OGH RS0123972** (ECLI:AT:OGH0002:2008:RS0123972): Haftgründe »reichen für sich alleine nie für eine Anhaltung aus« und »können für sich genommen nicht zu einer Mäßigung der Entschädigung nach einem [...] ‚qualifizierten‘ Freispruch gemäß § 259 Z 3 StPO führen«. Die Haftgründe sind kein Feld des Modells; es rechnet die Minderung nicht und sagt nur, ob Ermessen, Verdachtslage und Mitverschulden in Betracht kommen (`Minderung`). Die Rechtssätze RS0123972 und RS0123973 ergingen 2008 zur Fassung vor dem Budgetbegleitgesetz 2011.
* **OGH RS0087692** (ECLI:AT:OGH0002:1986:RS0087692, zur Fassung vor 2005, Z 1 inhaltsgleich): Der Ersatzanspruch setzt einen Rechtswidrigkeitszusammenhang voraus, »Wäre auch bei gesetzmäßigem Vorgehen die strafgerichtliche Anhaltung [...] erfolgt, so besteht kein Ersatzanspruch.« Nicht modelliert (Kausalitätsfrage, Tatsache).
* **OGH RS0087682** (ECLI:AT:OGH0002:1987:RS0087682, zuletzt 1 Ob 197/19f, 19. 11. 2019): Zur Frage, ob eine Haft gesetzwidrig war (dringender Tatverdacht und Haftgrund): »Dabei ist auf den Erhebungsstand im Zeitpunkt der Beschlußfassung (über die Anordnung bzw Aufrechterhaltung der Haft) abzustellen«; später hervorgekommene Umstände zählen nicht. So ist die Wertung `Lage.gesetzwidrig` zu füllen; ein späterer Freispruch allein macht die Haft nicht gesetzwidrig.
* **OGH RS0131059** (ECLI:AT:OGH0002:2016:RS0131059): »Der Schutz der Allgemeinheit durch die verhängte Untersuchungshaft ist kein von der Verdachtslage unabhängiger Grund für die Minderung der Haftung nach § 3 Abs 2 StEG 2005.« **OGH RS0122966** (ECLI:AT:OGH0002:2007:RS0122966): Die Ermessensklausel soll nur »gänzlich unangemessenen und unbilligen Ergebnissen« begegnen. Beide betreffen die Ausübung des Ermessens, die das Modell nicht rechnet.
* Nicht verwendet: RS0126142 (fehlende Begründung eines Haftbeschlusses als Verstoß gegen Art 5 EMRK), RS0125483 (Vertretungskosten vor dem EGMR); RS0134100 (nachträgliche Strafmilderung) steht in `StEG.Hoehe`.

## Lesarten und Anwendungen (nicht im Wortlaut)

* **„soweit“ in § 3 Abs 1 Z 2 bis 5 (Lesart):** Das Gesetz schließt die Haftung aus, „soweit“ der Ausschlussgrund vorliegt. Das Modell behandelt Z 2 bis 5 als Ausschluss des ganzen Anspruchs dieses Falls, weil die Gründe („nur deshalb nicht verfolgt“, „nur deshalb eine günstigere“) den Verfahrensausgang als Ganzes betreffen; ein teilweiser Ausschluss ist nicht modelliert. Z 1 (Anrechnung) rechnet dagegen tageweise (`StEG.Hoehe`, ebenfalls Lesart).
* **Mehrere Fälle (Anwendung):** Ein Sachverhalt kann gesetzwidrige und ungerechtfertigte Haft zugleich erfüllen; `pruefe` führt alle drei Fälle auf und rechnet nicht zusammen, ob dadurch ein höherer Ersatz zusteht.
* **Mitverschulden bei der Wiederaufnahme (Anwendung):** § 4 Abs 1 spricht von einem Verschulden „an ihrer Festnahme oder Anhaltung“; das Modell lässt es nur bei einem Freiheitsentzug zu (`Lage.freiheitsentzug`), auch bei der Wiederaufnahme (Strafhaft ist Anhaltung).
* **Die Rechtssätze zum Ausgang (Ausdehnung durch den OGH):** `Ausgang.unterbringungAbgewiesen` und `Ausgang.endgueltigLosgeloest` sind in § 2 Abs 1 Z 2 nicht genannt; `unterbringungAbgewiesen` folgt dem Rechtssatz RS0131057, `endgueltigLosgeloest` folgt dem Wortlaut der geltenden Fassung („in Ansehung dieser Handlung“) und OGH 1 Ob 116/17s, nicht dem älteren Rechtssatz RS0122965.

## Spannungen

### Der ältere Rechtssatz zur „Loslösung“ gilt für die Fassung vor 2011, die geltende Fassung verlangt Freispruch in Ansehung der Tat
**Art:** Novelle

**Wortlaut:** § 2 Abs 1 Z 2 StEG 2005 (`NOR40124551`): „wegen des Verdachts einer strafbaren Handlung festgenommen oder in Haft gehalten wurde und in der Folge durch ein inländisches Strafgericht in Ansehung dieser Handlung freigesprochen oder außer Verfolgung gesetzt wurde (ungerechtfertigte Haft)“

**Rechtsprechung:** OGH RS0122965 (1 Ob 169/07w, 22. 10. 2007): »Eine Haft ist ungerechtfertigt iSd § 2 Abs 1 Z 2 StEG 2005, wenn der Straftäter von dem Vorwurf, der Anlass zu seiner Verhaftung gegeben hatte, endgültig ‚losgelöst‘ wurde«. Dagegen OGH 1 Ob 116/17s (15. 11. 2017, im Rechtssatz RS0122965 als »Abweichend« geführt, Beisatz T3): Ein Anspruch nach § 2 Abs 1 Z 2 StEG 2005 idF BBG 2011 »steht nur einer Person zu, die in Ansehung der – den Anlass zur Anhaltung oder Festnahme bietenden – einheitlichen Tat als historisches Geschehen („in Ansehung dieser Handlung“) überhaupt freigesprochen oder außer Verfolgung gesetzt wird; nicht aber dann, wenn sie zwar wegen derselben Tat, aber wegen einer anderen als in der Anklage angenommenen strafbaren Handlung verurteilt wird.«

**Modell:** Das Modell nimmt Freiheitsentzug ab 1. Jänner 2011 an und folgt dem Wortlaut der geltenden Fassung und 1 Ob 116/17s: `Ausgang.endgueltigLosgeloest` ergibt keine ungerechtfertigte Haft (`losgeloest_nicht_ungerechtfertigt`, `beispiel_losgeloest`). Für Haft vor 2011 (Übergangsrecht nicht modelliert) trüge RS0122965.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **„gesetzwidrig“ (§ 2 Abs 1 Z 1)** ist eine Wertung (`Lage.gesetzwidrig`, Voreinstellung `offen`). Sie ist `ja`, wenn eine rechtskräftige Entscheidung die Rechtswidrigkeit ausgesprochen hat (§ 10, `Lage.bindend`). Fehlt eine Voraussetzung der Z 1, die aus den Tatsachen folgt (keine inländische Stelle, kein Freiheitsentzug), ist das Ergebnis `nichtErfuellt`, auch wenn die Wertung offen ist („feststehend schlägt offen“, `fehlende_voraussetzung_nie_offen`).
* **Ermessen und Mitverschulden (§ 3 Abs 2, § 4 Abs 1)** rechnet das Modell nicht aus: `Minderung` sagt, ob das Gericht sie in Betracht ziehen darf.
* Der Ergebnistyp `ArtErgebnis` hat die Instanz `Verfeinerbar` (flach, Ausgang `offen`); `pruefeArt_monoton` und `pruefeArt_exakt` sind bewiesen.

## Befunde

* **Ein Anspruch setzt voraus, dass kein Ausschluss der Z 2 bis 5 greift (`anspruch_ohne_ausschluss`, `wiederaufnahme_anspruch_ohne_ausschluss`):** Bei ungerechtfertigter Haft nach § 3 Abs 1 Z 2, 3 und 5, bei der Wiederaufnahme nach Z 4 und 5; die Merkmale der jeweils anderen Art wirken nicht (`ausschluss_nur_in_seiner_art`). Die Anrechnung der Z 1 wirkt auf die Tage und steht in `StEG.Hoehe`.
* **Die Abweisung eines Unterbringungsantrags zählt wie ein Freispruch (`unterbringung_abgewiesen_ungerechtfertigt`, RS0131057; Ausschlüsse bleiben zu prüfen):** Der Wortlaut des § 2 Abs 1 Z 2 nennt diesen Ausgang nicht.
* **Der Offen-Ausgang (`pruefeArt_offen_gdw`):** Offen ist nur die gesetzwidrige Haft, und nur wenn inländische Stelle und Freiheitsentzug feststehen, keine bindende Entscheidung vorliegt und die Wertung offen ist.
* **Grenzen des Befunds:** Alles gilt unter den Annahmen der Tatsachenfelder (Sachverhalt wie festgestellt, Freiheitsentzug nach dem 31. Dezember 2010).

## Nicht modelliert

* Die Rechtswidrigkeitsprüfung selbst (Haftgründe, dringender Tatverdacht, Verhältnismäßigkeit, Art 5 EMRK, `PersFrBVG.Katalog`), der Rechtswidrigkeitszusammenhang (RS0087692).
* Die Höhe der Minderung nach § 3 Abs 2 und § 4 Abs 1 (Ermessen des Gerichts), der Einzelfall des Mitverschuldens (Z 1 bis 3).
* Die Einstellung durch die Staatsanwaltschaft (etwa nach § 190 StPO): § 2 Abs 1 Z 2 verlangt, dass „durch ein inländisches Strafgericht“ freigesprochen oder außer Verfolgung gesetzt wurde. OGH 1 Ob 169/07w (zur Fassung vor 2011) zieht die Materialien zum StEG 1969 heran, nach denen auch Entscheidungen des Staatsanwalts eine Außerverfolgungsetzung sind, und § 3 Abs 1 Z 5 setzt voraus, dass auch der Rücktritt der Staatsanwaltschaft eine ist. Das Modell entscheidet das nicht: Der Aufrufer füllt `Lage.inlaendischesGericht`. Die Beispiele zur Diversion (`beispiel_diversion`, `Fragen.Haftentschaedigung.frage_diversion`) setzen es auf `true`.
* Mehrere Taten mit Teilfreispruch (1 Ob 116/17s: Der Anspruch kann entfallen, wenn die Haft allein wegen der Taten verhängt worden wäre, wegen derer verurteilt wurde); `Ausgang` kennt nur eine Handlung.
* Der Anspruch nach Art 7 PersFrBVG (`PersFrBVG.Genugtuung`) und das Amtshaftungsgesetz (§ 1 Abs 2 StEG: „bleiben unberührt“); die Ersatzpflicht für Kosten des Strafverfahrens, die Ersatzfähigkeit des Vermögensschadens im Einzelnen (§ 5 Abs 1).
* Die Rechtslage für einen Freiheitsentzug, der vor dem 1. Jänner 2011 begonnen hat (§ 14 Abs 1 bis 3; `pruefeAb` gibt `none`; für die gesetzwidrige Haft mit Beginn ab 2005 nicht).
* § 14 Abs 1 Z 1 (Anhaltung, die vor 2005 begonnen und nach dem 31. Dezember 2004 geendet hat) und Z 2 (Wiederaufnahme: Rechtskraft der aufhebenden Entscheidung nach dem 31. Dezember 2004); § 13 Abs 1 und 2 (Inkrafttreten, Außerkrafttreten des StEG 1969); §§ 15 und 16 (Verweisungen, Vollziehung).
* Widersprüchliche Eingaben (etwa eine Verletzung des Art 5 EMRK bei gesetzmäßiger Haft) weist das Modell nicht ab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4, 10, 14 Abs 3 StEG; OGH RS0122965, RS0131057, RS0131058, RS0123973 | `anspruch_ohne_ausschluss`, `pruefeArt_offen_gdw`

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

/-- Ausgang des inländischen Strafverfahrens in Ansehung der Handlung, derentwegen die Haft angeordnet war (§ 2 Abs 1 Z 2). -/
inductive Ausgang where
  /-- „freigesprochen“. -/
  | freispruch
  /-- „außer Verfolgung gesetzt“. -/
  | ausserVerfolgung
  /-- Die Abweisung des Antrags auf Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 1 StGB gilt als Freispruch (OGH RS0131057). -/
  | unterbringungAbgewiesen
  /-- Weder Freispruch noch Außerverfolgungsetzung, aber vom Vorwurf endgültig „losgelöst“ (Verurteilung wegen derselben Tat, aber einer anderen strafbaren Handlung, die keine Haft gerechtfertigt hätte). Nach RS0122965 zur Fassung vor 2011 eine ungerechtfertigte Haft, nach der geltenden Fassung und OGH 1 Ob 116/17s nicht. -/
  | endgueltigLosgeloest
  /-- Verurteilung wegen der Handlung, laufendes Verfahren oder jeder andere Ausgang. -/
  | sonstiger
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
  /-- § 2 Abs 1 Z 2 und Z 3: Die Entscheidung stammt von einem inländischen Strafgericht. Ob eine Einstellung durch die Staatsanwaltschaft genügt, entscheidet der Aufrufer
      (siehe `## Nicht modelliert`). -/
  inlaendischesGericht : Bool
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
  /-- § 3 Abs 1 Z 5: Rücktritt von der Verfolgung oder Einstellung nach § 199 StPO (Diversion). -/
  diversion : Bool
  /-- § 3 Abs 2 Satz 2: Freispruch gemäß § 259 Z 3 StPO (nach OGH RS0123973 und RS0131058 auch Freispruch nach § 336 StPO und die gleichgehaltene Abweisung des Unterbringungsantrags). -/
  freispruchOhneVerdachtslage : Bool
  /-- § 4 Abs 2: Die Festnahme oder Anhaltung erfolgte unter Verletzung des Art 5 EMRK oder des PersFrBVG. -/
  verletzungArt5OderPersFrBVG : Bool
  deriving DecidableEq, Repr

/-- Was das Gericht nach dem Grund noch berücksichtigen darf (Ermessen, nicht berechnet). -/
structure Minderung where
  /-- § 3 Abs 2 Satz 1 ist anzuwenden (nur ungerechtfertigte Haft und Wiederaufnahme). -/
  ermessenAbs2 : Bool
  /-- Die Verdachtslage darf berücksichtigt werden (nicht nach einem Freispruch gemäß § 259 Z 3 StPO, § 3 Abs 2 Satz 2). -/
  verdachtslageBeachtlich : Bool
  /-- § 4 Abs 1: Ein Mitverschulden an Festnahme oder Anhaltung darf berücksichtigt werden (nicht bei Verletzung des Art 5 EMRK oder des PersFrBVG in der gesetzwidrigen Haft, § 4 Abs 2). -/
  mitverschuldenBeachtlich : Bool
  deriving DecidableEq, Repr

/-- Ergebnis für einen Fall des § 2 Abs 1. `offen` ist weder Anspruch noch Ausschluss. -/
inductive ArtErgebnis where
  /-- Der Fall des § 2 Abs 1 ist nach den Tatsachen nicht erfüllt. -/
  | nichtErfuellt
  /-- Erfüllt, aber nach § 3 Abs 1 Z 2 bis 5 ausgeschlossen. -/
  | ausgeschlossen (grund : Ausschluss)
  /-- Anspruch dem Grunde nach (die Höhe: `StEG.Hoehe`), mit den Ermessensgründen, die das Gericht prüfen darf. -/
  | anspruch (minderung : Minderung)
  /-- Nicht entschieden: Die Wertung „gesetzwidrig“ ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung „gesetzwidrig“ nach § 2 Abs 1 Z 1 mit der Bindung des § 10: Fehlen inländische Stelle oder Freiheitsentzug, `nein`;
    sonst `ja` bei bindender Entscheidung, sonst die eingegebene Wertung. -/
def gesetzwidrigWirksam (l : Lage) : Wertung :=
  if l.inlaendischeStelle && l.freiheitsentzug then
    (if l.bindend then .ja else l.gesetzwidrig)
  else .nein

/-- § 2 Abs 1 Z 2: ungerechtfertigte Haft (mit dem Rechtssatz RS0131057 zum Ausgang; `endgueltigLosgeloest` gehört nicht dazu, siehe `## Spannungen`). -/
def ungerechtfertigt (l : Lage) : Bool :=
  l.freiheitsentzug && l.verdacht && l.inlaendischesGericht &&
    (match l.ausgang with
     | .freispruch | .ausserVerfolgung | .unterbringungAbgewiesen => true
     | .endgueltigLosgeloest | .sonstiger => false)

/-- § 2 Abs 1 Z 3: Wiederaufnahme mit Freispruch, Außerverfolgungsetzung oder milderer neuer Entscheidung. -/
def wiederaufnahmeErfuellt (l : Lage) : Bool :=
  l.inlaendischesGericht &&
    (match l.neuentscheidung with
     | .freispruchOderAusserVerfolgung | .neuerlichVerurteiltMilder => true
     | .keine | .neuerlichVerurteiltNichtMilder => false)

/-- § 3 Abs 1 Z 2 bis 5: der erste einschlägige Ausschluss (in der Reihenfolge des Gesetzes) für die Haftart. Die gesetzwidrige Haft nennt keine. -/
def ausschluss (l : Lage) : Haftart → Option Ausschluss
  | .gesetzwidrig => none
  | .ungerechtfertigt =>
    if l.ermaechtigungZurueck then some .ermaechtigungZurueck
    else if l.zurechnungsunfaehig then some .zurechnungsunfaehig
    else if l.diversion then some .diversion
    else none
  | .wiederaufnahme =>
    if l.gesetzesaenderung then some .gesetzesaenderung
    else if l.diversion then some .diversion
    else none

/-- Die Ermessensgründe nach dem Grund: § 3 Abs 2 (Satz 1 nur ungerechtfertigte Haft und Wiederaufnahme, Satz 2 Freispruch gemäß § 259 Z 3 StPO),
    § 4 Abs 1 und 2 (Mitverschulden nur bei einem Freiheitsentzug, nicht bei gesetzwidriger Haft unter Verletzung des Art 5 EMRK oder des PersFrBVG). -/
def minderung (l : Lage) (a : Haftart) : Minderung :=
  { ermessenAbs2 := a != .gesetzwidrig
    verdachtslageBeachtlich := a != .gesetzwidrig && !l.freispruchOhneVerdachtslage
    mitverschuldenBeachtlich := l.freiheitsentzug && !(a == .gesetzwidrig && l.verletzungArt5OderPersFrBVG) }

/-- § 2 Abs 1 mit § 3 Abs 1 Z 2 bis 5, § 3 Abs 2, § 4 und § 10: das Ergebnis für einen Fall des Ersatzanspruchs. -/
def pruefeArt (l : Lage) (a : Haftart) : ArtErgebnis :=
  match a with
  | .gesetzwidrig =>
    match gesetzwidrigWirksam l with
    | .nein => .nichtErfuellt
    | .offen => .offen
    | .ja => .anspruch (minderung l a)
  | .ungerechtfertigt =>
    if ungerechtfertigt l then
      (match ausschluss l a with
       | some g => .ausgeschlossen g
       | none => .anspruch (minderung l a))
    else .nichtErfuellt
  | .wiederaufnahme =>
    if wiederaufnahmeErfuellt l then
      (match ausschluss l a with
       | some g => .ausgeschlossen g
       | none => .anspruch (minderung l a))
    else .nichtErfuellt

/-- Alle drei Fälle des § 2 Abs 1 für einen Sachverhalt (ein Sachverhalt kann mehrere erfüllen). -/
def pruefe (l : Lage) : List (Haftart × ArtErgebnis) :=
  [.gesetzwidrig, .ungerechtfertigt, .wiederaufnahme].map fun a => (a, pruefeArt l a)

/-- § 14 Abs 1 bis 3: `pruefeArt` nur, wenn der Freiheitsentzug (`beginn`) nach dem 31. Dezember 2010 begonnen hat; die gesetzwidrige Haft, die die Änderung 2011 nicht betrifft, schon bei Beginn nach dem
    31. Dezember 2004. Sonst `none` (die ältere Rechtslage ist nicht modelliert, das ist weder Anspruch noch kein Anspruch). -/
def pruefeAb (beginn : AustrianLawLean.AVG.Fristen.Datum) (l : Lage) (a : Haftart) : Option ArtErgebnis :=
  let stichtag := if a = .gesetzwidrig then AustrianLawLean.AVG.Fristen.tagNr 2004 12 31 else AustrianLawLean.AVG.Fristen.tagNr 2010 12 31
  if stichtag < beginn.toTag then some (pruefeArt l a) else none

/-- Steht ein Anspruch dem Grunde nach in mindestens einem Fall fest? (`Festgestellt`: `false` heißt nicht „kein Anspruch“, auch `offen` ergibt `false`.) -/
def anspruchFestgestellt (l : Lage) : Bool :=
  (pruefe l).any fun p => match p.2 with | .anspruch _ => true | _ => false

/-! ## Schnittstelle für Offen-Ausgänge -/

instance : Verfeinerbar ArtErgebnis := Verfeinerbar.flach ArtErgebnis.offen

/-- **Satz (offen genau bei offener Wertung):** Das Ergebnis ist genau dann `offen`, wenn der Fall die gesetzwidrige Haft ist, die inländische Stelle und der Freiheitsentzug
    feststehen, keine bindende Entscheidung vorliegt und die Wertung offen ist. -/
theorem pruefeArt_offen_gdw (l : Lage) (a : Haftart) :
    pruefeArt l a = .offen ↔
      (a = .gesetzwidrig ∧ l.inlaendischeStelle = true ∧ l.freiheitsentzug = true ∧ l.bindend = false ∧ l.gesetzwidrig = .offen) := by
  cases a <;> simp only [pruefeArt, gesetzwidrigWirksam]
  · cases hi : l.inlaendischeStelle <;> cases hf : l.freiheitsentzug <;> cases hb : l.bindend <;> cases hw : l.gesetzwidrig <;> simp
  · split <;> (try split) <;> simp
  · split <;> (try split) <;> simp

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
        simp [pruefeArt, gesetzwidrigWirksam, hi, minderung]
    · exact Or.inr rfl
  · right
    rw [pruefeArt_ohne_wertung l w a ha, pruefeArt_ohne_wertung l w' a ha]

/-- **Satz (Exaktheit, Schnittstelle):** Ist das Ergebnis nicht entschieden, gibt es zwei Entscheidungen der Wertung `gesetzwidrig` (`ja` und `nein`), die zu
    verschiedenen entschiedenen Ergebnissen führen: Anspruch und `nichtErfuellt`. -/
theorem pruefeArt_exakt (l : Lage) (a : Haftart) :
    Exakt (fun w : Wertung => pruefeArt { l with gesetzwidrig := w } a) := by
  intro w hne
  have h0 : pruefeArt { l with gesetzwidrig := w } a = .offen := by
    simpa [Verfeinerbar.Entschieden, Verfeinerbar.flach] using hne
  obtain ⟨ha, hi, hf, hb, hw⟩ := (pruefeArt_offen_gdw { l with gesetzwidrig := w } a).1 h0
  subst ha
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

/-- **Satz (Anspruch nur ohne Ausschluss):** Ein Anspruch wegen ungerechtfertigter Haft setzt voraus, dass die Haft ungerechtfertigt ist und weder Z 2 (Ermächtigung)
    noch Z 3 (Zurechnungsunfähigkeit) noch Z 5 (Diversion) greift. -/
theorem anspruch_ohne_ausschluss (l : Lage) (m : Minderung) (h : pruefeArt l .ungerechtfertigt = .anspruch m) :
    ungerechtfertigt l = true ∧ l.ermaechtigungZurueck = false ∧ l.zurechnungsunfaehig = false ∧ l.diversion = false := by
  simp only [pruefeArt] at h
  split at h
  · rename_i hu
    refine ⟨hu, ?_⟩
    unfold ausschluss at h
    cases h1 : l.ermaechtigungZurueck <;> cases h2 : l.zurechnungsunfaehig <;> cases h3 : l.diversion <;> simp_all
  · simp at h

/-- **Satz (Wiederaufnahme, § 3 Abs 1 Z 4 und 5):** Ein Anspruch aus der Wiederaufnahme setzt voraus, dass keine Gesetzesänderung und keine Diversion die Entscheidung bestimmt hat. -/
theorem wiederaufnahme_anspruch_ohne_ausschluss (l : Lage) (m : Minderung) (h : pruefeArt l .wiederaufnahme = .anspruch m) :
    wiederaufnahmeErfuellt l = true ∧ l.gesetzesaenderung = false ∧ l.diversion = false := by
  simp only [pruefeArt] at h
  split at h
  · rename_i hu
    refine ⟨hu, ?_⟩
    unfold ausschluss at h
    cases h1 : l.gesetzesaenderung <;> cases h3 : l.diversion <;> simp_all
  · simp at h

/-- **Satz (§ 4 Abs 2; ausgewiesen: folgt aus der Definition):** Bei gesetzwidriger Haft unter Verletzung des Art 5 EMRK oder des PersFrBVG ist das Mitverschulden nie zu berücksichtigen. -/
theorem mitverschulden_nie_bei_verletzung (l : Lage) (h : l.verletzungArt5OderPersFrBVG = true) :
    (minderung l .gesetzwidrig).mitverschuldenBeachtlich = false := by
  simp [minderung, h]

/-- **Satz (§ 3 Abs 2 Satz 2; ausgewiesen: folgt aus der Definition):** Nach einem Freispruch gemäß § 259 Z 3 StPO darf die Verdachtslage nie berücksichtigt werden. -/
theorem verdachtslage_nie_nach_259z3 (l : Lage) (a : Haftart) (h : l.freispruchOhneVerdachtslage = true) :
    (minderung l a).verdachtslageBeachtlich = false := by
  simp [minderung, h]

/-- **Satz (§ 3 Abs 2 gilt nicht für die gesetzwidrige Haft; ausgewiesen: folgt aus der Definition):** Für die gesetzwidrige Haft gibt es kein Ermessen nach § 3 Abs 2 und keine Berücksichtigung der Verdachtslage. -/
theorem gesetzwidrig_ohne_ermessen_abs2 (l : Lage) :
    (minderung l .gesetzwidrig).ermessenAbs2 = false ∧ (minderung l .gesetzwidrig).verdachtslageBeachtlich = false := by
  simp [minderung]

/-! ## Beispiele (alle Ausgänge, Nicht-Leerheit) -/

/-- Muster: Untersuchungshaft von einer inländischen Stelle wegen Verdachts, Verfahren noch offen, kein Ausschluss. Die Wertung `gesetzwidrig` ist offen. -/
def muster : Lage where
  inlaendischeStelle := true
  freiheitsentzug := true
  bindend := false
  verdacht := true
  inlaendischesGericht := true
  ausgang := .sonstiger
  neuentscheidung := .keine
  ermaechtigungZurueck := false
  zurechnungsunfaehig := false
  gesetzesaenderung := false
  diversion := false
  freispruchOhneVerdachtslage := false
  verletzungArt5OderPersFrBVG := false

/-- Beispiel: Freispruch ohne das Merkmal `freispruchOhneVerdachtslage` nach Untersuchungshaft ergibt einen Anspruch aus ungerechtfertigter Haft, mit Ermessen nach § 3 Abs 2 und
    Mitverschulden; die Verdachtslage darf dann berücksichtigt werden. -/
theorem beispiel_freispruch_anspruch :
    pruefeArt { muster with ausgang := .freispruch } .ungerechtfertigt =
      .anspruch ⟨true, true, true⟩ := by decide

/-- Beispiel: Freispruch nach § 259 Z 3 StPO: Anspruch, die Verdachtslage darf nicht berücksichtigt werden. -/
theorem beispiel_freispruch_259z3 :
    pruefeArt { muster with ausgang := .freispruch, freispruchOhneVerdachtslage := true } .ungerechtfertigt =
      .anspruch ⟨true, false, true⟩ := by decide

/-- Beispiel: Verurteilung wegen der Handlung (Ausgang „sonstiger“) ergibt keine ungerechtfertigte Haft. -/
theorem beispiel_verurteilt_nicht_erfuellt :
    pruefeArt { muster with ausgang := .sonstiger } .ungerechtfertigt = .nichtErfuellt := by decide

/-- Beispiel: Zurechnungsunfähigkeit schließt den Anspruch aus (§ 3 Abs 1 Z 3). -/
theorem beispiel_zurechnungsunfaehig :
    pruefeArt { muster with ausgang := .ausserVerfolgung, zurechnungsunfaehig := true } .ungerechtfertigt =
      .ausgeschlossen .zurechnungsunfaehig := by decide

/-- Beispiel: Rücktritt von der Verfolgung (Diversion) schließt aus (§ 3 Abs 1 Z 5), bei ungerechtfertigter Haft ebenso wie bei der Wiederaufnahme. -/
theorem beispiel_diversion :
    pruefeArt { muster with ausgang := .ausserVerfolgung, diversion := true } .ungerechtfertigt = .ausgeschlossen .diversion ∧
    pruefeArt { muster with neuentscheidung := .freispruchOderAusserVerfolgung, diversion := true } .wiederaufnahme =
      .ausgeschlossen .diversion := by decide

/-- Beispiel: Ermächtigung zurückgenommen (§ 3 Abs 1 Z 2) und Gesetzesänderung bei der Wiederaufnahme (Z 4). -/
theorem beispiel_ermaechtigung_gesetzesaenderung :
    pruefeArt { muster with ausgang := .ausserVerfolgung, ermaechtigungZurueck := true } .ungerechtfertigt =
      .ausgeschlossen .ermaechtigungZurueck ∧
    pruefeArt { muster with neuentscheidung := .neuerlichVerurteiltMilder, gesetzesaenderung := true } .wiederaufnahme =
      .ausgeschlossen .gesetzesaenderung := by decide

/-- Beispiel (Wiederaufnahme, beide Seiten): Neuerliche Verurteilung mit milderer Strafe gibt den Anspruch, ohne mildere Strafe nicht. -/
theorem beispiel_wiederaufnahme_grenze :
    pruefeArt { muster with neuentscheidung := .neuerlichVerurteiltMilder } .wiederaufnahme = .anspruch ⟨true, true, true⟩ ∧
    pruefeArt { muster with neuentscheidung := .neuerlichVerurteiltNichtMilder } .wiederaufnahme = .nichtErfuellt := by decide

/-- Beispiel (gesetzwidrige Haft): Offene Wertung ergibt `offen`, `ja` den Anspruch mit Mitverschulden, `ja` unter Verletzung des Art 5 EMRK den Anspruch ohne
    Mitverschulden, `nein` und fehlende inländische Stelle `nichtErfuellt`. -/
theorem beispiel_gesetzwidrig_ausgaenge :
    pruefeArt muster .gesetzwidrig = .offen ∧
    pruefeArt { muster with gesetzwidrig := .ja } .gesetzwidrig = .anspruch ⟨false, false, true⟩ ∧
    pruefeArt { muster with gesetzwidrig := .ja, verletzungArt5OderPersFrBVG := true } .gesetzwidrig = .anspruch ⟨false, false, false⟩ ∧
    pruefeArt { muster with gesetzwidrig := .nein } .gesetzwidrig = .nichtErfuellt ∧
    pruefeArt { muster with inlaendischeStelle := false } .gesetzwidrig = .nichtErfuellt := by decide

/-- Beispiel (§ 10): Eine rechtskräftig ausgesprochene Rechtswidrigkeit gibt den Anspruch auch bei offener Wertung. -/
theorem beispiel_bindung :
    pruefeArt { muster with bindend := true } .gesetzwidrig = .anspruch ⟨false, false, true⟩ := by decide

/-- Beispiel (1 Ob 116/17s): Verurteilung wegen derselben Tat, aber einer anderen strafbaren Handlung, begründet nach der geltenden Fassung keinen Anspruch wegen ungerechtfertigter Haft. -/
theorem beispiel_losgeloest :
    pruefeArt { muster with ausgang := .endgueltigLosgeloest } .ungerechtfertigt = .nichtErfuellt := by decide

/-- Beispiel (Mehrere Fälle): Ein Sachverhalt kann mehrere Fälle erfüllen; hier gesetzwidrige und ungerechtfertigte Haft zugleich. -/
theorem beispiel_mehrere_faelle :
    let l : Lage := { muster with gesetzwidrig := .ja, ausgang := .freispruch }
    pruefe l = [(.gesetzwidrig, .anspruch ⟨false, false, true⟩), (.ungerechtfertigt, .anspruch ⟨true, true, true⟩), (.wiederaufnahme, .nichtErfuellt)] ∧
    anspruchFestgestellt l = true ∧ anspruchFestgestellt muster = false := by decide

/-- **Satz (Rechtsprechung, OGH RS0131057, ECLI:AT:OGH0002:2016:RS0131057):** Die Abweisung des Antrags auf Unterbringung nach § 21 Abs 1 StGB ergibt nach Untersuchungshaft wegen Verdachts
    eine ungerechtfertigte Haft (die Ausschlüsse des § 3 bleiben zu prüfen), obwohl § 2 Abs 1 Z 2 nur Freispruch und Außerverfolgungsetzung nennt. (Ausgewiesen: folgt aus der Definition.) -/
theorem unterbringung_abgewiesen_ungerechtfertigt (l : Lage) (h : l.ausgang = .unterbringungAbgewiesen) (hf : l.freiheitsentzug = true) (hv : l.verdacht = true)
    (hg : l.inlaendischesGericht = true) : ungerechtfertigt l = true := by
  simp [ungerechtfertigt, h, hf, hv, hg]

/-- **Beispiel (OGH RS0131058, ECLI:AT:OGH0002:2016:RS0131058):** Verneinen die Geschworenen die Anlasstat und wird die Unterbringung abgewiesen, füllt der Aufrufer `freispruchOhneVerdachtslage`:
    Anspruch, ohne dass die Verdachtslage berücksichtigt werden darf. -/
theorem beispiel_unterbringung_abgewiesen :
    pruefeArt { muster with ausgang := .unterbringungAbgewiesen } .ungerechtfertigt = .anspruch ⟨true, true, true⟩ ∧
    pruefeArt { muster with ausgang := .unterbringungAbgewiesen, freispruchOhneVerdachtslage := true } .ungerechtfertigt = .anspruch ⟨true, false, true⟩ := by decide

/-- **Beispiel (jede Tatsache der Z 2 und 3 ist nötig):** Ohne Freiheitsentzug, ohne Verdacht oder ohne inländisches Gericht ist die Haft nicht „ungerechtfertigt“; ohne inländisches Gericht
    auch keine Wiederaufnahme. -/
theorem beispiel_tatsachen_noetig :
    ungerechtfertigt { muster with ausgang := .freispruch } = true ∧
    ungerechtfertigt { muster with ausgang := .freispruch, freiheitsentzug := false } = false ∧
    ungerechtfertigt { muster with ausgang := .freispruch, verdacht := false } = false ∧
    ungerechtfertigt { muster with ausgang := .freispruch, inlaendischesGericht := false } = false ∧
    wiederaufnahmeErfuellt { muster with neuentscheidung := .freispruchOderAusserVerfolgung } = true ∧
    wiederaufnahmeErfuellt { muster with neuentscheidung := .freispruchOderAusserVerfolgung, inlaendischesGericht := false } = false := by decide

/-- **Beispiel (ein Ausschluss wirkt nur in seiner Haftart, § 3 Abs 1):** Ermächtigung (Z 2) und Zurechnungsunfähigkeit (Z 3) schließen die Wiederaufnahme nicht aus, die Gesetzesänderung (Z 4)
    nicht die ungerechtfertigte Haft. Treffen Z 2 und Z 5 zusammen, nennt das Modell den ersten Grund in der Reihenfolge des Gesetzes. -/
theorem ausschluss_nur_in_seiner_art :
    ausschluss { muster with ermaechtigungZurueck := true, zurechnungsunfaehig := true } .wiederaufnahme = none ∧
    ausschluss { muster with gesetzesaenderung := true } .ungerechtfertigt = none ∧
    ausschluss { muster with ermaechtigungZurueck := true, diversion := true } .ungerechtfertigt = some .ermaechtigungZurueck := by decide

/-- **Beispiel (§ 4 Abs 1):** Ohne Freiheitsentzug (Wiederaufnahme ohne Haft) gibt es kein Mitverschulden an Festnahme oder Anhaltung; bei ungerechtfertigter Haft bleibt es auch bei
    Verletzung des Art 5 EMRK beachtlich (§ 4 Abs 2 nennt nur die gesetzwidrige Haft). -/
theorem beispiel_mitverschulden_grenzen :
    (minderung { muster with freiheitsentzug := false } .wiederaufnahme).mitverschuldenBeachtlich = false ∧
    (minderung { muster with verletzungArt5OderPersFrBVG := true } .ungerechtfertigt).mitverschuldenBeachtlich = true := by decide

/-- **Beispiel (§ 14 Abs 3, beide Seiten):** Beginnt der Freiheitsentzug am 31. Dezember 2010, sagt das Modell nichts (`none`), am 1. Jänner 2011 prüft es. -/
theorem beispiel_uebergang :
    pruefeAb ⟨2010, 12, 31⟩ { muster with ausgang := .freispruch } .ungerechtfertigt = none ∧
    pruefeAb ⟨2011, 1, 1⟩ { muster with ausgang := .freispruch } .ungerechtfertigt = some (.anspruch ⟨true, true, true⟩) ∧
    pruefeAb ⟨2004, 12, 31⟩ muster .gesetzwidrig = none ∧ pruefeAb ⟨2005, 1, 1⟩ muster .gesetzwidrig = some .offen := by decide

end AustrianLawLean.StEG.Anspruch
