import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StGB.NachtraeglicheVerurteilung

/-!
# Nachträgliche Strafmilderung und Änderung vermögensrechtlicher Anordnungen (§ 410 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 410 (`NOR40217884`).

Das Modul rechnet, **welches Gericht** über die nachträgliche Strafmilderung, die Neubemessung des Tagessatzes und die Änderung der Entscheidung über den Verfall, den erweiterten Verfall oder das Tätigkeitsverbot entscheidet
(Abs 1 Satz 1: das Gericht, das in erster Instanz erkannt hat, auf Antrag oder von Amts wegen, nach Erhebung der maßgebenden Umstände durch Beschluss), **welcher Weg bei neuen Umständen** offensteht (Wiederaufnahme nach § 353, wenn der Schuldspruch
oder die Subsumtion berührt wird; nachträgliche Milderung, wenn nur die Strafzumessung betroffen ist; bei bloßer Gesetzesänderung sagt der Rechtssatz zum Weg nichts), **ob die Milderung nach vollstreckter Strafe noch möglich ist** (zwei Rechtssätze des Obersten
Gerichtshofs gehen auseinander; die Lesart ist Eingabe, bei Divergenz offen) und **wann das Gericht den Vollzug vorläufig hemmen oder unterbrechen muss** (Abs 3). Der Abs 2 ist aufgehoben (BGBl. I Nr. 93/2007). Die Brücken führen zu `StGB.NachtraeglicheVerurteilung` (§ 31a StGB): `festgesetzteStrafe`, `festgesetzterTagessatz` und `festgesetzterVerfallsbetrag` rechnen die Festsetzung nur beim zuständigen Gericht (`NachtraeglicheStrafmilderung.zustaendigesGericht`) und bei zulässiger Einleitung (`NachtraeglicheStrafmilderung.einleitungZulaessig`) über die StGB-Definitionen; die festgesetzte Strafe, der neue Tagessatz und der neue Verfallsbetrag sind nie höher als die ursprünglichen und stammen nur vom Gericht erster Instanz.

Zitate:
* **§ 410 StPO:**
  * § 410 Abs 1 Satz 1: „Über die nachträgliche Strafmilderung, die Neubemessung des Tagessatzes sowie die Änderung der Entscheidung über den Verfall, den erweiterten Verfall (§ 31a StGB) oder über das Tätigkeitsverbot (§ 220b Abs. 3 StGB) entscheidet das Gericht, das in erster Instanz erkannt hat, auf Antrag oder von Amts wegen nach Erhebung der für die Entscheidung maßgebenden Umstände mit Beschluß.“
  * § 410 Abs 3: „Wenn der Zweck der Entscheidung nach Abs. 1 sonst ganz oder teilweise vereitelt werden könnte, hat das Gericht den Vollzug der Strafe, des Verfalls oder des erweiterten Verfalls bis zur Rechtskraft seiner Entscheidung vorläufig zu hemmen oder zu unterbrechen, es sei denn, daß ihm ein offenbar aussichtsloser Antrag vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer). Treffer: § 410: 41 (gelesen: 10). **Die weiteren 31 Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0112525** (`ECLI:AT:OGH0002:1999:RS0112525`, 14Os129/99 (14Os130/99; 14Os131/99); 14Os52/03; 15Os125/12i (15Os126/12m; 15Os127/12h); 11Ns22/17z; 12Os67/19y; 11Os98/19z; 12Os34/21y (12Os35/21w; 12Os36/21t); 11Os75/25a (11Os76/25y; 11Os77/25w); 2025-07-29; zu § 410): »Gemäß § 410 Abs 1 StPO idF des StRÄG 1996, BGBl 762, ist zur Entscheidung über die nachträgliche Strafmilderung (§ 31a Abs 1 StGB) das Gericht zuständig, das in erster Instanz erkannt hat. Die Entscheidungskompetenz steht auch dann ungeteilt jenem Gericht zu, von dem die allenfalls zu mildernde Strafe ursprünglich stammt, wenn eine zunächst gewährte bedingte Nachsicht später von einem anderen Gericht gemäß § 494a StPO widerrufen wurde. Eine Aufteilung einzelner Milderungsaspekte wie Herabsetzung und bedingte Nachsicht auf verschiedene Gerichte liefe der verfahrensrechtlichen Fundierung des § 31a Abs 1 StGB in § 410 Abs 1 StPO zuwider.« Gerechnet in `NachtraeglicheStrafmilderung.zustaendigesGericht` (ungeteilte Zuständigkeit des Gerichts, das in erster Instanz erkannt hat, auch bei Widerruf durch ein anderes Gericht).
* **OGH RS0117466** (`ECLI:AT:OGH0002:2003:RS0117466`, 13Os3/03; 14Os80/04; 2004-07-13; zu § 410): »Der Kern des Vorganges einer Strafneubemessung liegt darin, dass das Gericht erster Instanz an Hand neuer Tatsachen auf der Basis des unberührt bleibenden Schuldspruches zu einer geänderten Sanktionierung kommt. Werden hingegen neue Umstände vorgebracht, die den Schuldspruch als solchen berühren - und sei es auch in Form einer die Qualifikation ändernden Tatsache - so kommt diesen ausschließlich im Rahmen eines Wiederaufnahmeverfahrens gemäß § 353 StPO Bedeutung zu. Ändert hingegen der Gesetzgeber die dem Schuldspruch zu Grunde liegende Norm, so obliegt es ihm, entsprechende Übergangsregelungen zu schaffen und allenfalls auch inhaltliche Auswirkungen der Gesetzesänderungen auf zurückliegende, auf der Basis der alten, nunmehr außer Kraft getretenen Strafbestimmungen ergangene Verurteilungen vorzusehen. Eine Berücksichtigung derartiger Gesetzesänderungen (§ 410 Abs 1 StPO) bei allen nach der alten Rechtslage ergangenen (und noch nicht vollstreckten) Straferkenntnissen widerspricht hingegen dem Sinngehalt der lediglich auf individuelle Sachverhaltselemente abstellenden (vgl dazu insbesondere Abs 2 bis Abs 4 des § 31a StGB), an Hand der Kriterien der §§ 32 bis 45 Abs 1 StGB auszulegenden Strafanpassungsbestimmung des § 31a StGB.« Gerechnet in `wegBeiNeuenUmstaenden` (Strafneubemessung auf der Basis des unberührt bleibenden Schuldspruchs; Umstände, die den Schuldspruch berühren, nur im Wiederaufnahmeverfahren nach § 353; zur Gesetzesänderung nennt der Rechtssatz keinen Weg, nur dass die Berücksichtigung bei allen alten Erkenntnissen dem Sinn des § 31a StGB widerspricht: nicht übernommen: Weg ‚nicht geregelt‘, `NachtraeglicheStrafmilderung.Weg`).
* **OGH RS0120540** (`ECLI:AT:OGH0002:2006:RS0120540`, 13Os132/05v; 2006-02-15; zu § 410): »Für die Schuld- oder Subsumtionsfrage nicht entscheidende Tatsachen sind nicht Gegenstand einer Wiederaufnahme. Unter dem Aspekt der sogenannten Urteilswahrheit relevante derartige Tatumstände kommen allerdings als Gründe für eine nachträgliche Strafmilderung in Betracht. Nachträgliche Strafmilderung ist auch nach vollstreckter Strafe oder Eintritt der Vollstreckbarkeitsverjährung zulässig.« Gerechnet in `wegBeiNeuenUmstaenden` (für die Schuld- oder Subsumtionsfrage nicht entscheidende Tatsachen sind kein Gegenstand der Wiederaufnahme, sondern kommen als Gründe der Milderung in Betracht) und in `milderungNachVollstreckung` (Lesart: auch nach vollstreckter Strafe oder Vollstreckbarkeitsverjährung zulässig).
* **OGH RS0101413** (`ECLI:AT:OGH0002:1994:RS0101413`, 12Os98/94; 15Os84/97; 11Ns22/17z; 2017-05-30; zu § 410): »Nach gänzlicher Vollstreckung der Strafe kommt eine nachträgliche Strafmilderung gemäß § 410 StPO nicht mehr in Betracht.« Gerechnet in `milderungNachVollstreckung` (Lesart: nach gänzlicher Vollstreckung der Strafe nicht mehr; der Rechtssatz nennt als jüngste Entscheidung 11Ns22/17z vom 30. Mai 2017, die nicht gelesen ist).
* **OGH RS0119249** (`ECLI:AT:OGH0002:2004:RS0119249`, 14Os80/04; 12Os38/05p; 15Os1/07x; 15Os85/07z; 13Os83/08t; 13Os44/09h; 13Os26/10p; 11Os68/11a; 15Os117/11m; 15Os18/13f; 11Os79/15z; 12Os21/17f; 12Os155/18p; 11Os44/19h; 13Os107/25x; 2026-01-07; zu § 410): »1. Die StPO versteht unter dem Begriff des anzuwendenden Strafsatzes nur die rechtsrichtige Subsumtion. Die "einen bestimmten Strafsatz bedingenden Tatumstände" (§ 260 Abs 1 Z 1 StPO) meinen also nur die Deliktsbeschreibung, nicht aber weitere Strafbarkeitsvoraussetzungen. Auch § 316 StPO zielt mit dem Begriff "Strafsatz" auf die gesetzliche Strafdrohung der strafbaren Handlung ab, der die Tat des Angeklagten subsumiert wurde. Demgemäß sind uneigentliche Zusatzfragen danach, ob der Angeklagte die Tat als Jugendlicher (vergleiche § 5 JGG) oder vor Vollendung des 21. Lebensjahres (§ 36 StGB) begangen hat, nicht zu stellen. 2. Die einen Schuldspruch (§ 260 Abs 1 Z 2 StPO) logisch voraussetzende Frage der Strafbefugnis ist der mit Rüge nach § 281 Abs 1 Z 10 StPO zu bekämpfenden Subsumtion nachgeordnet. Während also eine Beibringung neuer Tatsachen oder Beweismittel, die eine Subsumtion der Tat unter ein milderes Strafgesetz bedingen könnten, zum Gegenstand eines Wiederaufnahmeantrages nach § 353 Z 2 StPO zu machen ist, ist die mit Nichtigkeit nach § 281 Abs 1 Z 11 erster Fall StPO bewehrte, (behauptete) Nichtanwendung des § 5 Z 4 JGG nach § 31a Abs 1 StGB zu beurteilen.« Gerechnet in `wegBeiNeuenUmstaenden` (Teil 2: Tatsachen, die eine Subsumtion unter ein milderes Strafgesetz bedingen könnten, sind Gegenstand der Wiederaufnahme nach § 353 Z 2; die Nichtanwendung des § 5 Z 4 JGG ist nach § 31a Abs 1 StGB zu beurteilen).

Gelesen und nicht übernommen:
* **§ 410:** RS0107405 (OGH, 1997; die Nichtanwendung der §§ 31, 40 StGB kann schon vom Erstgericht im Verfahren nach § 410 saniert werden, auch wenn kein Anlass zur Milderung besteht, und ist dem Strafregisteramt mitzuteilen: der Rechtssatz betrifft die Mitteilung nach dem Strafregistergesetz und die Besetzung des Gerichts nach der Fassung vor der Strafprozessreform, beides nicht im Modell), RS0100300 (OGH, 1963; im Berufungsverfahren gegen Urteile der Gerichtshöfe besteht kein Neuerungsverbot für Milderungsgründe: betrifft die Berufung, nicht § 410), RS0098696 (OGH, 1986; Beschlüsse sind ausreichend zu begründen: allgemeiner Satz ohne Bezug zu § 410), RS0117502 (OGH, 2003; Anfechtungsrecht nach § 410 Abs 2: der Abs 2 ist seit BGBl. I Nr. 93/2007 aufgehoben), RS0086095 (OGH, 1963; bei nachträglichem Bekanntwerden weiterer Mitbeteiligter ist hinsichtlich der Verurteilten im Sinne des § 410 vorzugehen: betrifft die Aufteilung des Wertersatzes nach der Rechtslage vor 1975, nicht abgefragt, ob sie noch gilt).

## Spannungen

### § 410 Abs 1 Satz 1: Milderung nach gänzlicher Vollstreckung der Strafe nicht mehr möglich (RS0101413) gegen auch nach vollstreckter Strafe zulässig (RS0120540)
**Art:** Gerichte

**Wortlaut:** § 410 Abs 1 Satz 1: „Über die nachträgliche Strafmilderung, die Neubemessung des Tagessatzes sowie die Änderung der Entscheidung über den Verfall, den erweiterten Verfall (§ 31a StGB) oder über das Tätigkeitsverbot (§ 220b Abs. 3 StGB) entscheidet das Gericht, das in erster Instanz erkannt hat, auf Antrag oder von Amts wegen nach Erhebung der für die Entscheidung maßgebenden Umstände mit Beschluß.“

**Rechtsprechung:** OGH RS0101413 (`ECLI:AT:OGH0002:1994:RS0101413`), erste Entscheidung 12Os98/94, jüngste genannte 11Ns22/17z vom 30. Mai 2017: »Nach gänzlicher Vollstreckung der Strafe kommt eine nachträgliche Strafmilderung gemäß § 410 StPO nicht mehr in Betracht.« Dagegen OGH RS0120540 (`ECLI:AT:OGH0002:2006:RS0120540`), 13Os132/05v vom 15. Februar 2006: »Nachträgliche Strafmilderung ist auch nach vollstreckter Strafe oder Eintritt der Vollstreckbarkeitsverjährung zulässig.«

**Modell:** Der Text sagt zur Zulässigkeit nach vollstreckter Strafe nichts. Das Modell entscheidet die Spannung nicht: Kein Rechtssatz sagt, dass der andere überholt ist, und der jüngere Rechtssatz (RS0101413) nennt zwar eine Entscheidung aus dem Jahr 2017, aber nicht gelesen ist, ob sie die Aussage zur gänzlichen Vollstreckung trägt. Beide Lesarten sind gerechnet (`milderungNachVollstreckung`, Parameter `NachtraeglicheStrafmilderung.Lesart`); die Lesart ist Eingabe, bei offener Lesart ist das Ergebnis offen, wo die Lesarten verschieden antworten. Die Aussage zur Vollstreckbarkeitsverjährung hat nur RS0120540, die andere Lesart sagt dazu nichts (nicht geregelt). Divergieren die Lesarten, ist das Ergebnis offen (Lesart `offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nach Erhebung der maßgebenden Umstände‘ (Abs 1 Satz 1):** Welche Erhebungen nötig sind, nennt der Text nicht; das Modell rechnet nur die Zuständigkeit und den Weg, nicht den Umfang der Erhebung.
* **‚Auf Antrag oder von Amts wegen‘ (Abs 1 Satz 1):** Beides ist zulässig; das Modell führt die Art der Einleitung als eine Eingabe (`NachtraeglicheStrafmilderung.Einleitung`: auf Antrag, von Amts wegen, andere), weil jeder der beiden Wege genügt und das Gericht von Amts wegen immer tätig werden kann; eine andere Einleitung (etwa eine bloße Anregung) regelt der Text nicht.
* **‚Zweck vereitelt‘ (Abs 3):** Wann der Zweck der Entscheidung sonst vereitelt würde, ist Wertung; das Modell führt sie als Eingabe (Voreinstellung offen).
* **‚Offenbar aussichtslos‘ (Abs 3):** Wertung; das Modell führt sie als Eingabe. Ein feststehend aussichtsloser Antrag nimmt dem Gericht die Pflicht, was der Text dazu sagt, ist keine Erlaubnis oder Verbot (‚nicht geregelt‘).
* **‚Hemmen oder unterbrechen‘ (Abs 3):** Das Gericht hat die Wahl zwischen beidem; das Modell rechnet nur, dass es handeln muss, nicht wie.

## Befunde

* **Zuständigkeit (`zustaendigkeit_beispiele`):** Das Gericht erster Instanz entscheidet; das Widerrufsgericht nie; für andere Entscheidungen sagt § 410 nichts.
* **Weg (`weg_beispiele`):** Neue Umstände, die den Schuldspruch berühren, führen zur Wiederaufnahme, sonst zur Milderung; bei einer Gesetzesänderung sagt RS0117466 zum Weg nichts (nur: die Berücksichtigung bei allen alten Erkenntnissen widerspricht dem Sinn des § 31a StGB).
* **Vollstreckung (`vollstreckung_beispiele`):** Beide Lesarten und die offene Lesart, das Spannungsfeld nach gänzlicher Vollstreckung und bei Verjährung.
* **Festsetzung (`festsetzung_beispiele`):** Die Strafe, der Tagessatz und der Verfallsbetrag werden nur vom Gericht erster Instanz bei zulässiger Einleitung festgesetzt (nie über dem ursprünglichen Wert).
* **Hemmung (`hemmung_beispiele`):** Pflicht bei drohender Vereitelung außer bei offenbar aussichtslosem Antrag; für das Tätigkeitsverbot sagt Abs 3 nichts; offene Eingaben bleiben offen, außer eine feststehende Sperre schlägt sie.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent, Strafen Monate oder Tagessätze als Zahlen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 34 Mutanten, 16 gültig, 13 getötet, 3 überlebt, 18 ungültig. Es gibt mehr ungültige als gültige Mutanten, weil das Modul fast nur Aufzählungen und `match` über Aufzählungen enthält. Die 3 Überlebenden sind gleichwertig: In `festgesetzteStrafe`, `festgesetzterTagessatz` und `festgesetzterVerfallsbetrag` ist der Gegenstand ausgetauscht, den `NachtraeglicheStrafmilderung.zustaendigesGericht` für jedes Gericht gleich beurteilt. Sätze ohne brechenden Mutanten (9): `widerrufsgericht_nie_zustaendig`, `hemmung_nie_bei_aussichtslosem_antrag`, `lesarten_widersprechen_nur_nach_vollstreckung`, `lesart_offen_genau_bei_divergenz`, `zustaendigkeit_beispiele` und `vollstreckung_beispiele` sind von Hand gebrochen (Widerrufsgericht ‚besteht‘; aussichtsloser Antrag ‚besteht‘; Lesart 1 bei Verjährung ausgeschlossen; offene Lesart ‚nicht geregelt‘; andere Einleitung ‚besteht‘), der Bau scheitert jeweils am Satz und an einem Beispiel. Die drei Hilfssätze `milderung31a_le`, `tagessatzNeu_le` und `verfallNeu_le` hängen an den StGB-Definitionen `milderung31a`, `tagessatzNeu` und `verfallNeu`; in einer Arbeitskopie dieses Moduls mit `max` statt `min` an Stelle der StGB-Definition scheitert je der Hilfssatz und `festsetzung_beispiele` (die StGB-Datei ist unverändert). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `NachtraeglicheStrafmilderung.zustaendigesGericht`, `NachtraeglicheStrafmilderung.einleitungZulaessig` und `milderungNachVollstreckung` (von Hand gebrochen, siehe oben).

## Nicht modelliert

* @nicht-modelliert p410/abs1/satz2: Anmerkung „(Anm.: Abs. 2 aufgehoben durch BGBl. I Nr. 93/2007)“ ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 410 StPO, § 31a StGB, OGH RS0112525, RS0117466, RS0120540, RS0101413, RS0119249 | `zustaendigkeit_beispiele`, `weg_beispiele`, `vollstreckung_beispiele`, `festsetzung_beispiele`, `hemmung_beispiele`, `lesart_offen_genau_bei_divergenz`, `bruecke_strafe_nie_hoeher`, `bruecke_tagessatz_nie_hoeher`, `bruecke_verfall_nie_hoeher`

namespace AustrianLawLean.StPO.NachtraeglicheStrafmilderung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Gegenstand und zuständiges Gericht -/

/-- Worüber das Gericht nach Abs 1 Satz 1 entscheidet. -/
inductive Gegenstand where
  /-- Nachträgliche Strafmilderung (§ 31a Abs 1 StGB). -/
  | strafmilderung
  /-- Neubemessung des Tagessatzes (§ 31a Abs 2 StGB). -/
  | tagessatzNeubemessung
  /-- Änderung der Entscheidung über den Verfall (§ 31a Abs 3 StGB). -/
  | verfallAenderung
  /-- Änderung der Entscheidung über den erweiterten Verfall (§ 31a StGB). -/
  | erweiterterVerfallAenderung
  /-- Änderung der Entscheidung über das Tätigkeitsverbot (§ 220b Abs 3 StGB). -/
  | taetigkeitsverbotAenderung
  /-- Eine andere Entscheidung. -/
  | andere
  deriving DecidableEq, Repr

/-- Welches Gericht in Betracht kommt. -/
inductive Gericht where
  /-- Das Gericht, das in erster Instanz erkannt hat. -/
  | erkennendesGerichtErsterInstanz
  /-- Ein anderes Gericht, das die bedingte Nachsicht später widerrufen hat (§ 494a StPO). -/
  | widerrufsgericht
  /-- Das Rechtsmittelgericht. -/
  | rechtsmittelgericht
  deriving DecidableEq, Repr

/-- § 410 Abs 1 Satz 1 und RS0112525: Über die nachträgliche Strafmilderung, die Neubemessung des Tagessatzes sowie die Änderung der Entscheidung über den Verfall, den erweiterten Verfall oder das Tätigkeitsverbot entscheidet das Gericht, das in erster Instanz erkannt hat (`besteht`); die Entscheidungskompetenz steht auch dann ungeteilt diesem Gericht zu, wenn eine zunächst gewährte bedingte Nachsicht später von einem anderen Gericht widerrufen wurde (das Widerrufsgericht: `ausgeschlossen`); das Rechtsmittelgericht und für andere Entscheidungen jedes Gericht: der Text sagt nichts (`nichtGeregelt`).
    * @key p410/abs1/satz1 -/
def zustaendigesGericht (g : Gegenstand) (c : Gericht) : Ausgang :=
  match g, c with
  | .andere, _ => .nichtGeregelt
  | _, .erkennendesGerichtErsterInstanz => .besteht
  | _, .widerrufsgericht => .ausgeschlossen
  | _, .rechtsmittelgericht => .nichtGeregelt

/-- Wie die Entscheidung nach Abs 1 Satz 1 eingeleitet wird. -/
inductive Einleitung where
  /-- Auf Antrag. -/
  | aufAntrag
  /-- Von Amts wegen. -/
  | vonAmtsWegen
  /-- Auf andere Weise (etwa eine bloße Anregung ohne Antrag, wenn das Gericht nicht von Amts wegen tätig wird). -/
  | andere
  deriving DecidableEq, Repr

/-- § 410 Abs 1 Satz 1: Das Gericht entscheidet auf Antrag oder von Amts wegen nach Erhebung der maßgebenden Umstände durch Beschluss: Beide Arten der Einleitung sind zulässig (`besteht`, hinreichend); für eine andere Einleitung sagt der Satz nichts (`nichtGeregelt`).
    * @key p410/abs1/satz1 -/
def einleitungZulaessig : Einleitung → Ausgang
  | .aufAntrag | .vonAmtsWegen => .besteht
  | .andere => .nichtGeregelt

/-! ## Der Weg bei neuen Umständen -/

/-- Was die neuen Umstände betreffen. -/
inductive NeueUmstaende where
  /-- Sie berühren den Schuldspruch oder die Subsumtion (auch in Form einer die Qualifikation ändernden Tatsache). -/
  | beruehrenSchuldspruchOderSubsumtion
  /-- Sie betreffen nur die Strafzumessung auf der Basis des unberührt bleibenden Schuldspruchs. -/
  | betreffenNurStrafzumessung
  /-- Der Gesetzgeber hat die dem Schuldspruch zugrundeliegende Norm geändert. -/
  | gesetzesaenderung
  deriving DecidableEq, Repr

/-- Welcher Weg offensteht. -/
inductive Weg where
  /-- Die Wiederaufnahme des Verfahrens nach § 353. -/
  | wiederaufnahme353
  /-- Die nachträgliche Milderung nach § 410 mit § 31a StGB. -/
  | nachtraeglicheMilderung
  /-- Für diese Lage nennt der Rechtssatz keinen Weg. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0117466, RS0120540, RS0119249) zu § 410: Der Kern der Strafneubemessung liegt darin, dass das Gericht erster Instanz an Hand neuer Tatsachen auf der Basis des unberührt bleibenden Schuldspruchs zu einer geänderten Sanktionierung kommt (nachträgliche Milderung); neue Umstände, die den Schuldspruch als solchen berühren, auch in Form einer die Qualifikation ändernden Tatsache, haben ausschließlich im Wiederaufnahmeverfahren nach § 353 Bedeutung; bei einer Änderung der dem Schuldspruch zugrundeliegenden Norm nennt der Rechtssatz keinen Weg (er sagt nur, die Berücksichtigung bei allen nach der alten Rechtslage ergangenen Erkenntnissen widerspreche dem Sinn des § 31a StGB und der Gesetzgeber habe Übergangsregelungen zu schaffen): `Weg.nichtGeregelt`.
    * Rechtsprechung zu § 410. -/
def wegBeiNeuenUmstaenden : NeueUmstaende → Weg
  | .beruehrenSchuldspruchOderSubsumtion => .wiederaufnahme353
  | .betreffenNurStrafzumessung => .nachtraeglicheMilderung
  | .gesetzesaenderung => .nichtGeregelt

/-! ## Milderung nach vollstreckter Strafe (Spannung) -/

/-- Die Lesart des Obersten Gerichtshofs zur Milderung nach vollstreckter Strafe. -/
inductive Lesart where
  /-- RS0101413: Nach gänzlicher Vollstreckung der Strafe kommt die Milderung nicht mehr in Betracht. -/
  | vollstreckungSchliesstAus
  /-- RS0120540: Die Milderung ist auch nach vollstreckter Strafe oder Eintritt der Vollstreckbarkeitsverjährung zulässig. -/
  | auchNachVollstreckung
  /-- Offen, welche der beiden Lesarten gilt (Voreinstellung der Eingabe). -/
  | offen
  deriving DecidableEq, Repr

/-- Wie weit die Strafe vollstreckt ist. -/
inductive Vollstreckungsstand where
  /-- Die Strafe ist noch nicht gänzlich vollstreckt. -/
  | nochNichtGaenzlich
  /-- Die Strafe ist gänzlich vollstreckt. -/
  | gaenzlichVollstreckt
  /-- Die Vollstreckbarkeitsverjährung ist eingetreten. -/
  | vollstreckbarkeitsverjaehrt
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101413, RS0120540) zu § 410 Abs 1 Satz 1: Nach der Lesart RS0101413 kommt die Milderung nach gänzlicher Vollstreckung nicht mehr in Betracht (`ausgeschlossen`), zur Verjährung sagt diese Lesart nichts; nach der Lesart RS0120540 ist die Milderung auch nach vollstreckter Strafe oder Eintritt der Vollstreckbarkeitsverjährung zulässig (`besteht`); solange die Strafe nicht gänzlich vollstreckt ist, sagt keine der beiden Lesarten, dass etwas die Milderung hindert (`nichtGeregelt`). Bei offener Lesart ist das Ergebnis dort `offen`, wo die beiden Lesarten verschieden antworten (nach gänzlicher Vollstreckung und bei Verjährung).
    * Rechtsprechung zu § 410; Spannung. -/
def milderungNachVollstreckung (l : Lesart) (s : Vollstreckungsstand) : Ausgang :=
  match l, s with
  | _, .nochNichtGaenzlich => .nichtGeregelt
  | .vollstreckungSchliesstAus, .gaenzlichVollstreckt => .ausgeschlossen
  | .vollstreckungSchliesstAus, .vollstreckbarkeitsverjaehrt => .nichtGeregelt
  | .auchNachVollstreckung, _ => .besteht
  | .offen, .gaenzlichVollstreckt | .offen, .vollstreckbarkeitsverjaehrt => .offen

/-! ## Abs 3: Vorläufige Hemmung oder Unterbrechung des Vollzugs -/

/-- Was vollzogen wird. -/
inductive Vollzugsgegenstand where
  /-- Die Strafe. -/
  | strafe
  /-- Der Verfall. -/
  | verfall
  /-- Der erweiterte Verfall. -/
  | erweiterterVerfall
  /-- Das Tätigkeitsverbot (in Abs 3 nicht genannt). -/
  | taetigkeitsverbot
  deriving DecidableEq, Repr

/-- § 410 Abs 3: Wenn der Zweck der Entscheidung nach Abs 1 sonst ganz oder teilweise vereitelt werden könnte (Wertung), hat das Gericht den Vollzug der Strafe, des Verfalls oder des erweiterten Verfalls bis zur Rechtskraft seiner Entscheidung vorläufig zu hemmen oder zu unterbrechen (hinreichend: `besteht`; ist die Vereitelung offen, `offen`), es sei denn, dass ihm ein offenbar aussichtsloser Antrag vorliegt (Wertung; steht die offenbare Aussichtslosigkeit fest, entfällt die Pflicht: `nichtGeregelt`; ist sie offen und die Vereitelung nicht ausgeschlossen, `offen`). Für das Tätigkeitsverbot nennt Abs 3 die Pflicht nicht (`nichtGeregelt`, eine Aufzählung ohne „nur“).
    * @key p410/abs3 -/
def vollzugHemmenOderUnterbrechen (v : Vollzugsgegenstand) (zweckVereitelt offenbarAussichtslos : Wertung) : Ausgang :=
  match v with
  | .taetigkeitsverbot => .nichtGeregelt
  | _ =>
    match offenbarAussichtslos with
    | .ja => .nichtGeregelt
    | .nein => vonWertungHinreichend zweckVereitelt
    | .offen => if zweckVereitelt = .nein then .nichtGeregelt else .offen

/-! ## Brücken zu § 31a StGB -/

open AustrianLawLean.StGB.NachtraeglicheVerurteilung (milderung31a tagessatzNeu verfallNeu)

/-- § 410 Abs 1 Satz 1 mit § 31a Abs 1 StGB: Die nachträglich festgesetzte Strafe (Monate): Nur wenn das Gericht, das in erster Instanz erkannt hat, entscheidet (`zustaendigesGericht`: `besteht`) und die Einleitung zulässig ist (`einleitungZulaessig`: `besteht`), rechnet `StGB.NachtraeglicheVerurteilung.milderung31a`; sonst gibt es keine Festsetzung (`none`).
    * @key p410/abs1/satz1 -/
def festgesetzteStrafe (c : Gericht) (e : Einleitung) (alt angemessen : Nat) (n : Wertung) (r : Bool) : Option Nat :=
  if zustaendigesGericht .strafmilderung c = .besteht && einleitungZulaessig e = .besteht then milderung31a alt angemessen n r else none

/-- § 410 Abs 1 Satz 1 mit § 31a Abs 2 StGB: Der neu bemessene Tagessatz (Cent): wie `festgesetzteStrafe` nur beim Gericht erster Instanz und bei zulässiger Einleitung, dann `StGB.NachtraeglicheVerurteilung.tagessatzNeu`.
    * @key p410/abs1/satz1 -/
def festgesetzterTagessatz (c : Gericht) (e : Einleitung) (altCent angemessenCent mindestCent hoechstCent : Nat) (verschlechtert vorsaetzlich : Wertung) : Option Nat :=
  if zustaendigesGericht .tagessatzNeubemessung c = .besteht && einleitungZulaessig e = .besteht then tagessatzNeu altCent angemessenCent mindestCent hoechstCent verschlechtert vorsaetzlich else none

/-- § 410 Abs 1 Satz 1 mit § 31a Abs 3 StGB: Der neue Verfallsbetrag (Cent): wie `festgesetzteStrafe` nur beim Gericht erster Instanz und bei zulässiger Einleitung, dann `StGB.NachtraeglicheVerurteilung.verfallNeu`.
    * @key p410/abs1/satz1 -/
def festgesetzterVerfallsbetrag (c : Gericht) (e : Einleitung) (altCent richtigCent : Nat) (n : Wertung) : Option Nat :=
  if zustaendigesGericht .verfallAenderung c = .besteht && einleitungZulaessig e = .besteht then verfallNeu altCent richtigCent n else none

private theorem milderung31a_le (alt angemessen x : Nat) (n : Wertung) (r : Bool) (h : milderung31a alt angemessen n r = some x) : x ≤ alt := by
  unfold milderung31a at h
  split at h
  · cases h; omega
  · split at h <;> first | (cases h; omega) | cases h

private theorem tagessatzNeu_le (altCent angemessenCent mindestCent hoechstCent x : Nat) (v o : Wertung)
    (h : tagessatzNeu altCent angemessenCent mindestCent hoechstCent v o = some x) : x ≤ altCent := by
  unfold tagessatzNeu at h
  split at h
  · cases h; omega
  · cases h; omega
  · cases h

private theorem verfallNeu_le (altCent richtigCent x : Nat) (n : Wertung) (h : verfallNeu altCent richtigCent n = some x) : x ≤ altCent := by
  unfold verfallNeu at h
  split at h
  · cases h; omega
  · cases h; omega
  · cases h

/-- Brücke zu `StGB.NachtraeglicheVerurteilung.milderung31a` (§ 410 Abs 1 Satz 1 mit § 31a Abs 1 StGB): Wird eine Strafe festgesetzt, ist sie nie höher als die ursprüngliche und stammt vom Gericht, das in erster Instanz erkannt hat (für jede Einleitung, jede ursprüngliche und angemessene Strafe, jede Wertung der neuen Umstände und jede Lage der Rechtsfehler). -/
theorem bruecke_strafe_nie_hoeher (c : Gericht) (e : Einleitung) (alt angemessen x : Nat) (n : Wertung) (r : Bool)
    (h : festgesetzteStrafe c e alt angemessen n r = some x) : x ≤ alt ∧ c = .erkennendesGerichtErsterInstanz := by
  unfold festgesetzteStrafe at h
  split at h
  · rename_i hc
    refine ⟨milderung31a_le _ _ _ _ _ h, ?_⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    cases c <;> simp_all [zustaendigesGericht]
  · cases h

/-- Brücke zu `StGB.NachtraeglicheVerurteilung.tagessatzNeu` (§ 410 Abs 1 Satz 1 mit § 31a Abs 2 StGB): Wird ein Tagessatz neu festgesetzt, ist er nie höher als der ursprüngliche und stammt vom Gericht, das in erster Instanz erkannt hat (für alle Beträge, Wertungen und jede Einleitung). -/
theorem bruecke_tagessatz_nie_hoeher (c : Gericht) (e : Einleitung) (altCent angemessenCent mindestCent hoechstCent x : Nat) (v o : Wertung)
    (h : festgesetzterTagessatz c e altCent angemessenCent mindestCent hoechstCent v o = some x) : x ≤ altCent ∧ c = .erkennendesGerichtErsterInstanz := by
  unfold festgesetzterTagessatz at h
  split at h
  · rename_i hc
    refine ⟨tagessatzNeu_le _ _ _ _ _ _ _ h, ?_⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    cases c <;> simp_all [zustaendigesGericht]
  · cases h

/-- Brücke zu `StGB.NachtraeglicheVerurteilung.verfallNeu` (§ 410 Abs 1 Satz 1 mit § 31a Abs 3 StGB): Wird ein Verfallsbetrag neu festgesetzt, ist er nie höher als der ursprüngliche und stammt vom Gericht, das in erster Instanz erkannt hat (für alle Beträge, Wertungen und jede Einleitung). -/
theorem bruecke_verfall_nie_hoeher (c : Gericht) (e : Einleitung) (altCent richtigCent x : Nat) (n : Wertung)
    (h : festgesetzterVerfallsbetrag c e altCent richtigCent n = some x) : x ≤ altCent ∧ c = .erkennendesGerichtErsterInstanz := by
  unfold festgesetzterVerfallsbetrag at h
  split at h
  · rename_i hc
    refine ⟨verfallNeu_le _ _ _ _ h, ?_⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    cases c <;> simp_all [zustaendigesGericht]
  · cases h

/-! ## Sätze -/

/-- Das Widerrufsgericht ist nie zuständig, für keinen Gegenstand (RS0112525). -/
theorem widerrufsgericht_nie_zustaendig (g : Gegenstand) : zustaendigesGericht g .widerrufsgericht ≠ .besteht := by
  cases g <;> simp [zustaendigesGericht]

/-- Die Pflicht zur Hemmung besteht nie, wenn der Antrag offenbar aussichtslos ist, und nie beim Tätigkeitsverbot (für jede Eingabe). -/
theorem hemmung_nie_bei_aussichtslosem_antrag (v : Vollzugsgegenstand) (z : Wertung) :
    vollzugHemmenOderUnterbrechen v z .ja ≠ .besteht := by
  cases v <;> cases z <;> simp [vollzugHemmenOderUnterbrechen]

/-- Die beiden Lesarten widersprechen einander nur nach gänzlicher Vollstreckung: ausgeschlossen gegen besteht; sonst nie. -/
theorem lesarten_widersprechen_nur_nach_vollstreckung (s : Vollstreckungsstand) :
    (milderungNachVollstreckung .vollstreckungSchliesstAus s = .ausgeschlossen ∧ milderungNachVollstreckung .auchNachVollstreckung s = .besteht) →
    s = .gaenzlichVollstreckt := by
  cases s <;> simp [milderungNachVollstreckung]

/-- Bei offener Lesart ist das Ergebnis genau dann `offen`, wenn die beiden Lesarten verschieden antworten (für jeden Stand der Vollstreckung); wo sie übereinstimmen, steht das Ergebnis fest. -/
theorem lesart_offen_genau_bei_divergenz (s : Vollstreckungsstand) :
    milderungNachVollstreckung .offen s = .offen ↔ milderungNachVollstreckung .vollstreckungSchliesstAus s ≠ milderungNachVollstreckung .auchNachVollstreckung s := by
  cases s <;> simp [milderungNachVollstreckung]

/-! ## Beispiele -/

/-- Beispiele zur Zuständigkeit: Das erkennende Gericht entscheidet für alle fünf Gegenstände; das Widerrufsgericht nie; das Rechtsmittelgericht: der Text sagt nichts; bei anderen Entscheidungen nichts. Die Einleitung genügt mit Antrag oder von Amts wegen. -/
theorem zustaendigkeit_beispiele :
    zustaendigesGericht .strafmilderung .erkennendesGerichtErsterInstanz = .besteht ∧ zustaendigesGericht .tagessatzNeubemessung .erkennendesGerichtErsterInstanz = .besteht ∧
    zustaendigesGericht .verfallAenderung .erkennendesGerichtErsterInstanz = .besteht ∧ zustaendigesGericht .erweiterterVerfallAenderung .erkennendesGerichtErsterInstanz = .besteht ∧
    zustaendigesGericht .taetigkeitsverbotAenderung .erkennendesGerichtErsterInstanz = .besteht ∧
    zustaendigesGericht .strafmilderung .widerrufsgericht = .ausgeschlossen ∧ zustaendigesGericht .strafmilderung .rechtsmittelgericht = .nichtGeregelt ∧
    zustaendigesGericht .andere .erkennendesGerichtErsterInstanz = .nichtGeregelt ∧
    einleitungZulaessig .aufAntrag = .besteht ∧ einleitungZulaessig .vonAmtsWegen = .besteht ∧ einleitungZulaessig .andere = .nichtGeregelt := by
  decide

/-- Beispiele zum Weg bei neuen Umständen: Berühren sie den Schuldspruch, Wiederaufnahme; betreffen sie nur die Strafzumessung, nachträgliche Milderung; bei bloßer Gesetzesänderung nennt der Rechtssatz keinen Weg (nicht geregelt). -/
theorem weg_beispiele :
    wegBeiNeuenUmstaenden .beruehrenSchuldspruchOderSubsumtion = .wiederaufnahme353 ∧ wegBeiNeuenUmstaenden .betreffenNurStrafzumessung = .nachtraeglicheMilderung ∧
    wegBeiNeuenUmstaenden .gesetzesaenderung = .nichtGeregelt := by
  decide

/-- Beispiele zur Milderung nach vollstreckter Strafe: Nach der Lesart RS0101413 ausgeschlossen bei gänzlicher Vollstreckung, bei Verjährung nichts; nach der Lesart RS0120540 immer zulässig; solange nicht gänzlich vollstreckt, sagt keine Lesart etwas; bei offener Lesart offen, wo die Lesarten verschieden antworten. -/
theorem vollstreckung_beispiele :
    milderungNachVollstreckung .vollstreckungSchliesstAus .gaenzlichVollstreckt = .ausgeschlossen ∧ milderungNachVollstreckung .vollstreckungSchliesstAus .vollstreckbarkeitsverjaehrt = .nichtGeregelt ∧
    milderungNachVollstreckung .vollstreckungSchliesstAus .nochNichtGaenzlich = .nichtGeregelt ∧
    milderungNachVollstreckung .auchNachVollstreckung .gaenzlichVollstreckt = .besteht ∧ milderungNachVollstreckung .auchNachVollstreckung .vollstreckbarkeitsverjaehrt = .besteht ∧
    milderungNachVollstreckung .auchNachVollstreckung .nochNichtGaenzlich = .nichtGeregelt ∧
    milderungNachVollstreckung .offen .gaenzlichVollstreckt = .offen ∧ milderungNachVollstreckung .offen .vollstreckbarkeitsverjaehrt = .offen ∧
    milderungNachVollstreckung .offen .nochNichtGaenzlich = .nichtGeregelt := by
  decide

/-- Beispiele zur Festsetzung (§ 31a StGB mit § 410): Das Gericht erster Instanz setzt bei zulässiger Einleitung die Strafe fest (angemessen 8 statt 12 Monaten, bei Rechtsfehlern nur die alte, bei offenen neuen Umständen nichts); das Widerrufsgericht, das Rechtsmittelgericht oder eine andere Einleitung führen zu keiner Festsetzung; Tagessatz 1 000 statt 5 000 Cent und Verfallsbetrag 40 000 statt 100 000 Cent. -/
theorem festsetzung_beispiele :
    festgesetzteStrafe .erkennendesGerichtErsterInstanz .aufAntrag 12 8 .ja false = some 8 ∧ festgesetzteStrafe .erkennendesGerichtErsterInstanz .vonAmtsWegen 12 8 .ja false = some 8 ∧
    festgesetzteStrafe .erkennendesGerichtErsterInstanz .aufAntrag 12 14 .ja false = some 12 ∧ festgesetzteStrafe .erkennendesGerichtErsterInstanz .aufAntrag 12 8 .ja true = some 12 ∧
    festgesetzteStrafe .erkennendesGerichtErsterInstanz .aufAntrag 12 8 .offen false = none ∧
    festgesetzteStrafe .widerrufsgericht .aufAntrag 12 8 .ja false = none ∧ festgesetzteStrafe .rechtsmittelgericht .aufAntrag 12 8 .ja false = none ∧
    festgesetzteStrafe .erkennendesGerichtErsterInstanz .andere 12 8 .ja false = none ∧
    festgesetzterTagessatz .erkennendesGerichtErsterInstanz .aufAntrag 5000 1000 400 500000 .ja .nein = some 1000 ∧
    festgesetzterTagessatz .widerrufsgericht .aufAntrag 5000 1000 400 500000 .ja .nein = none ∧
    festgesetzterVerfallsbetrag .erkennendesGerichtErsterInstanz .vonAmtsWegen 100000 40000 .ja = some 40000 ∧
    festgesetzterVerfallsbetrag .erkennendesGerichtErsterInstanz .andere 100000 40000 .ja = none ∧ festgesetzterVerfallsbetrag .rechtsmittelgericht .aufAntrag 100000 40000 .ja = none := by
  decide

/-- Beispiele zur Hemmung: Bei drohender Vereitelung und nicht aussichtslosem Antrag Pflicht für Strafe, Verfall und erweiterten Verfall; nicht beim Tätigkeitsverbot; bei offenbar aussichtslosem Antrag nicht; offene Eingaben bleiben offen, außer eine feststehend fehlende Vereitelung schlägt sie. -/
theorem hemmung_beispiele :
    vollzugHemmenOderUnterbrechen .strafe .ja .nein = .besteht ∧ vollzugHemmenOderUnterbrechen .verfall .ja .nein = .besteht ∧ vollzugHemmenOderUnterbrechen .erweiterterVerfall .ja .nein = .besteht ∧
    vollzugHemmenOderUnterbrechen .taetigkeitsverbot .ja .nein = .nichtGeregelt ∧
    vollzugHemmenOderUnterbrechen .strafe .ja .ja = .nichtGeregelt ∧ vollzugHemmenOderUnterbrechen .strafe .nein .nein = .nichtGeregelt ∧
    vollzugHemmenOderUnterbrechen .strafe .offen .nein = .offen ∧ vollzugHemmenOderUnterbrechen .strafe .ja .offen = .offen ∧
    vollzugHemmenOderUnterbrechen .strafe .offen .offen = .offen ∧ vollzugHemmenOderUnterbrechen .strafe .nein .offen = .nichtGeregelt ∧
    vollzugHemmenOderUnterbrechen .strafe .offen .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.NachtraeglicheStrafmilderung
