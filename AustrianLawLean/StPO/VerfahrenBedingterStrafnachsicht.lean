import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.WiderrufBedingteNachsicht
import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Verfahren bei bedingter Strafnachsicht, bedingter Nachsicht von vorbeugenden Maßnahmen, Erteilung von Weisungen und Anordnung der Bewährungshilfe (§§ 492, 493, 494 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 492 (`NOR40250160`), § 493 (`NOR12030828`), § 494 (`NOR12040880`).

Das Modul rechnet, **was das Urteil über die bedingte Nachsicht enthält und was dem Verurteilten zu erklären und zuzustellen ist** (§ 492: Aufnahme in das Urteil, Belehrung, Urkunde mit drei Bestandteilen nach Rechtskraft), **wie die Nachsicht angefochten wird** (§ 493 Abs 1: Berufung zugunsten und zum Nachteil des Verurteilten, aufschiebende Wirkung höchstens beim Vollzug und beim Eintritt der Rechtsfolge, sonst ausgeschlossen, Brücke zu `RechtsmittelBerechtigte.berufungWegenStrafe`; Abs 2: Nichtigkeit bei Überschreitung der Befugnisse, mit dem Grund des jeweiligen Gerichts) und **wie über Weisungen und Bewährungshilfe entschieden wird** (§ 494: Beschluss, nicht im Urteil, wer entscheidet, Verständigung des Verletzten, Verkündung und Protokoll). Brücken: Die Berufung rechnet über `RechtsmittelBerechtigte.berufungWegenStrafe`, `personBerechtigtZumVorteil` und `personBerechtigtZumNachteil`; die nachträgliche Bewährungshilfe über `WiderrufBedingteNachsicht.weisungenMoeglich`. Nicht gerechnet: der Inhalt der Weisungen (§§ 50 f StGB) und die Voraussetzungen der bedingten Nachsicht (Modul `StGB.BedingteNachsicht`).

Zitate:
* **§ 492 StPO:**
  * § 492 Abs 1: „Die bedingte Nachsicht einer Strafe, der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher und einer Rechtsfolge ist in das Urteil aufzunehmen.“
  * § 492 Abs 2: „Das Gericht hat den Verurteilten über den Sinn der bedingten Nachsicht zu belehren und ihm, sobald die Entscheidung darüber rechtskräftig geworden ist, eine Urkunde zuzustellen, die kurz und in einfachen Worten den wesentlichen Inhalt der Entscheidung, die ihm auferlegten Verpflichtungen und die Gründe angibt, aus denen die Nachsicht widerrufen werden kann.“
* **§ 493 StPO:**
  * § 493 Abs 1 Satz 1: „Die bedingte Nachsicht oder deren Unterbleiben bildet einen Teil des Ausspruches über die Strafe und kann zugunsten und zum Nachteil des Verurteilten mit Berufung angefochten werden.“
  * § 493 Abs 1 Satz 2: „Die Berufung hat nur, soweit es sich um die Vollstreckung der Strafe oder der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder um den Eintritt der Rechtsfolge handelt, aufschiebende Wirkung.“
  * § 493 Abs 2: „Hat das Gericht durch die Entscheidung über die bedingte Nachsicht seine Befugnisse überschritten, so kann das Urteil wegen Nichtigkeit nach den §§ 281 Abs. 1 Z. 11, 345 Abs. 1 Z. 13 oder 468 Abs. 1 Z. 4 angefochten werden.“
* **§ 494 StPO:**
  * § 494 Abs 1 Satz 1: „Über die Erteilung von Weisungen und die Anordnung der Bewährungshilfe entscheidet das Gericht mit Beschluß.“
  * § 494 Abs 1 Satz 2: „Die Entscheidung obliegt in der Hauptverhandlung dem erkennenden Gericht, sonst dem Vorsitzenden.“
  * § 494 Abs 2: „Wird dem Rechtsbrecher eine Weisung erteilt, welche die Interessen des Verletzten unmittelbar berührt, so ist dieser hievon zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 492: 2 (gelesen: 2), § 493: 3 (gelesen: 3), § 494: 20 (gelesen: 10). **Die weiteren Treffer zu § 494 (10) sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 493, OGH **RS0091481** (`ECLI:AT:OGH0002:1989:RS0091481`, 11Os85/89; 13Os78/02; 14Os66/04; 15Os4/20g; 2020-06-05): »Die Unterlassung der Festsetzung einer Probezeit bei Gewährung der bedingten Strafnachsicht stellt eine Überschreitung der gerichtlichen Strafbefugnis dar.« Gerechnet in `befugnisUeberschritten` (die Unterlassung der Festsetzung einer Probezeit bei Gewährung der bedingten Nachsicht ist eine Überschreitung der Strafbefugnis).
* § 493, OGH **RS0120575** (`ECLI:AT:OGH0002:2006:RS0120575`, 11Os114/05g; 13Os109/07i (13Os110/07m); 2007-11-07): »Der Grundsatz der Spezialität steht auch einem Widerruf der bedingten Nachsicht einer über den Angeklagten früher verhängten Strafe entgegen. Denn der Widerruf der bedingten Nachsicht einer Strafe, auf die sich die Auslieferungsbewilligung nicht erstreckt, ist der (weiteren) Verfolgung und Verurteilung gleichzuhalten. Der Vollzug einer widerrufenen Strafe ohne Zustimmung der ausliefernden Justizbehörde wäre jedenfalls unzulässig.« Gerechnet in `widerrufNachAuslieferung` (der Grundsatz der Spezialität steht dem Widerruf der bedingten Nachsicht einer früheren Strafe entgegen, wenn sich die Auslieferungsbewilligung nicht darauf erstreckt und die ausliefernde Justizbehörde nicht zustimmt).
* § 493, OGH **RS0101839** (`ECLI:AT:OGH0002:1976:RS0101839`, 9Os171/75; 10Os22/78; 13Os6/84; 1984-04-12): »Dauer der Probezeit mit Berufung anfechtbar (SSt IV/34, EvBl 1954/470), obwohl der Wortlaut des § 493 StPO idF Art I Z 149 StPAnpG ein solches Anfechtungsrecht abermals vermissen läßt.« Gerechnet in `berufungGegen` (die Dauer der Probezeit ist mit Berufung anfechtbar; Rechtssatz zu einer früheren Fassung, deren Wortlaut ein solches Recht vermissen ließ, daher als Lesart geführt, Spannung unten).
* § 494, OGH **RS0086112** (`ECLI:AT:OGH0002:1995:RS0086112`, 12Os86/95; 11Os71/98 (11Os72/98); 15Os87/99; 12Os3/02; 13Os55/02; 15Os66/03; 13Os129/10k; 13Os124/10z; 13Os38/11d; 13Os1/13s; 13Os114/13h; 13Os6/16f; 13Os127/16z (13Os52/17x); 13Os70/17v; 13Os96/19w; 13Os21/21v; 13Os72/21v; 13Os99/24v (13Os100/24s); 13Os9/25k; 13Os117/25t; 13Os140/25z; 13Os63/26b; 2026-10-21): »Bei der unter den gesetzlichen Voraussetzungen zwingend vorgeschriebenen Weisung nach § 26 Abs 2 FinStrG handelt es sich um ein Gebot in der Bedeutung der §§ 50 f StGB, welches nicht im Strafurteil, sondern durch gesonderten Beschluß auszusprechen ist (§§ 494, 498 StPO). Die Verweigerung einer derartigen Beschlußfassung kann daher vom öffentlichen Ankläger nicht mit Nichtigkeitsbeschwerde, sondern nur mit Beschwerde angefochten werden.« Gerechnet in `behandlung494` (das zwingende Gebot nach § 26 Abs 2 FinStrG ist durch gesonderten Beschluss auszusprechen, nicht mit Nichtigkeitsbeschwerde anfechtbar).
* § 494, OGH **RS0120887** (`ECLI:AT:OGH0002:2006:RS0120887`, 11Os42/06w; 15Os76/07a (15Os77/07y); 11Os164/08i; 12Os135/08g (12Os136/08d); 12Os149/09t; 12Os165/09w (12Os166/09t; 12Os167/09i; 12Os168/09m; 12Os169/09h; 12Os170/09f; 12Os171/09b; 12Os172/09z; 12Os173/09x; 12Os174/09v); 12Os203/09h; 15Os178/10f; 12Os36/13f (12Os37/13b; 12Os38/13z); 11Os102/13d; 15Os55/14y; 15Os161/14m; 14Os38/15t (14Os39/15i; 14Os40/15m); 13Os74/15d; 13Os100/16d; 12Os31/17a; 13Os115/16k; 12Os73/17b; 13Os32/17g; 15Os96/17g; 13Os4/17p; 13Os126/17d; 12Os19/18p; 13Os59/18b; 13Os63/18s; 14Os52/19g; 13Os80/19t; 14Os98/19x; 12Os62/20i; 14Os33/20i; 12Os74/20d; 12Os71/20p; 13Os105/20w; 13Os23/21p; 15Os95/21s; 13Os46/22x; 12Os52/23y; 13Os119/22g; 12Os73/23m; 15Os138/23t; 13Os34/24k; 13Os15/25t; 14Os130/24k; 14Os101/25x; 2025-10-07): »Über die Erteilung einer Weisung nach §§ 50 f StGB hat das Gericht gemäß § 494 Abs 1 StPO mit Beschluss zu entscheiden, der (nur) mit Beschwerde an den übergeordneten Gerichtshof bekämpft werden kann (§ 498 Abs 1 StPO). Weisungen sind daher der Anfechtung mit Nichtigkeitsbeschwerde von vornherein entzogen, und zwar auch dann, wenn sie zugleich mit dem Urteil ausgesprochen wurden (s WK-StPO § 281 Rz 688, 729).« Gerechnet in `behandlung494` und `berufungGegen` (Weisungen nach §§ 50 f StGB nur mit Beschwerde anfechtbar, nicht mit Nichtigkeitsbeschwerde, auch wenn zugleich mit dem Urteil ausgesprochen).
* § 494, OGH **RS0101841** (`ECLI:AT:OGH0002:1992:RS0101841`, 14Os117/92; 12Os167/93 (12Os168/93); 13Os14/95; 15Os148/98 (15Os149/98); 15Os61/02; 11Os137/03; 13Os114/06y; 15Os25/07a; 15Os145/07y (15Os146/07w; 15Os147/07t); 14Os140/08g; 12Os27/09a; 15Os144/09d; 13Os146/09h; 12Os14/11t; 12Os152/11m; 13Os136/11s; 15Os161/14m; 14Os38/15t (14Os39/15i; 14Os40/15m); 13Os100/16d; 12Os31/17a; 13Os115/16k; 13Os136/16y; 12Os73/17b; 13Os23/17g; 13Os126/17d; 12Os19/18p; 12Os74/20d; 12Os133/22h; 12Os52/23y; 13Os36/24d (13Os37/24a); 14Os130/24k; 2025-02-25): »Weisungen dürfen nicht in das Urteil aufgenommen werden.« Gerechnet in `behandlung494` (Weisungen dürfen nicht in das Urteil aufgenommen werden).
* § 494, OGH **RS0126528** (`ECLI:AT:OGH0002:2011:RS0126528`, 15Os178/10f; 14Os125/16p; 14Os44/19f; 11Os102/20i; 13Os26/22f; 12Os133/22h; 14Os21/23d; 13Os102/23h; 15Os43/24y; 11Os7/25a; 13Os9/25k; 13Os117/25t; 13Os140/25z; 13Os34/26p; 13Os63/26b; 2026-10-21): »Andere als die in § 494a StPO genannten, in Zusammenhang mit einem Urteil ergehende Beschlüsse (so etwa jene nach § 494 StPO über die Erteilung von Weisungen oder die Anordnung der Bewährungshilfe) sind nicht gemeinsam mit dem Urteil, sondern erforderlichenfalls (§ 86 Abs 3 StPO) gesondert auszufertigen.« Gerechnet in `behandlung494` (Beschlüsse nach § 494 sind nicht gemeinsam mit dem Urteil, sondern gesondert auszufertigen).
* § 494, OGH **RS0133463** (`ECLI:AT:OGH0002:2021:RS0133463`, 11Os137/20m; 2021-01-26): »Die Anordnung der Bewährungshilfe zu einem anderen Verfahren aus Anlass einer späteren Verurteilung käme nach § 494a Abs 6 zweiter Halbsatz StPO nur in Betracht, wenn der Rechtsbrecher wegen einer vor Ablauf der Probezeit nach einer bedingten Nachsicht begangenen strafbaren Handlung neuerlich verurteilt (und beschlussmäßig vom Widerruf der bedingten Nachsicht abgesehen) wird. Sonst kann die Bewährungshilfe nachträglich (§ 52 Abs 3 iVm § 50 Abs 1 StGB) nur vom Gericht des Erstverfahrens angeordnet werden (vgl bereits 12 Os 36/13f [12 Os 37/13b, 12 Os 38/13z] = SSt 2013/15).« Gerechnet in `bewaehrungshilfeNachtraeglich` (die nachträgliche Anordnung der Bewährungshilfe kommt nur dem Gericht des Erstverfahrens zu, außer bei neuerlicher Verurteilung mit Absehen vom Widerruf nach § 494a Abs 6).
* § 494, OGH **RS0130529** (`ECLI:AT:OGH0002:2016:RS0130529`, 15Os136/15m (15Os137/15h, 15Os138/15f, 15Os139/15b); 2016-01-13): »Soweit das Hauptverhandlungsprotokoll durch einen Protokollsvermerk ersetzt wird, hat dieser (neben den in § 271 Abs 1 Z 1 - 3 StPO angeführten Angaben) auch den Spruch (nicht aber die Begründung) eines nach § 494 Abs 1 StPO in der Hauptverhandlung (im weiteren Sinn) verkündeten rechtskräftigen Beschlusses zu enthalten.« Gerechnet in `beschlussInHauptverhandlung` (der Protokollsvermerk enthält den Spruch eines in der Hauptverhandlung verkündeten Beschlusses nach § 494 Abs 1, nicht die Begründung).
* § 494, OGH **RS0130531** (`ECLI:AT:OGH0002:2016:RS0130531`, 15Os136/15m (15Os137/15h, 15Os138/15f, 15Os139/15b); 2016-01-13): »Ein vom erkennenden Gericht in der Hauptverhandlung (im weiteren Sinn) gefasster Beschluss nach § 494 Abs 1 StPO ist ein (dort) zu verkündender iSd § 86 Abs 3 StPO.« Gerechnet in `beschlussInHauptverhandlung` (ein in der Hauptverhandlung gefasster Beschluss nach § 494 Abs 1 ist zu verkünden).

Gelesen und nicht übernommen:
* **§ 492:** RS0097819 (Zurechnungsfähigkeit und abnorme psychische Struktur sind Sache der forensischen Psychiatrie: Aussage zum Gutachten, nicht zur bedingten Nachsicht), RS0101832 (die bedingte Nachsicht kann auch in Strafverfügungen nach § 460 StPO und in nachträglichen Beschlüssen nach § 12 Abs 2 SGG ausgesprochen werden: zu früheren Fassungen, § 460 StPO und das SGG gibt es in dieser Form nicht mehr; die Strafverfügung regelt § 491 Abs 2, gerechnet im Modul `Mandatsverfahren`).
* **§ 494:** RS0053185 (Weisung auf Entrichtung der Abgabenschuld: Einzelfall zum FinStrG), RS0130528 (der wesentliche Inhalt eines Beschlusses im Protokoll umfasst bei Beschwerdeverzicht nicht die Begründung: Anwendung von § 86 Abs 3, im Modul zu den Beschlüssen gerechnet), RS0127459 (§ 498 Abs 3 gegenüber § 498 Abs 2 zweiter Satz: gerechnet im Modul zu § 498).

## Spannungen

**RS0101839 (Anfechtung der Dauer der Probezeit):** Der Rechtssatz sagt, die Dauer der Probezeit sei mit Berufung anfechtbar, obwohl der Wortlaut des § 493 in der damaligen Fassung ein solches Recht vermissen lasse. Der geltende Satz 1 nennt „die bedingte Nachsicht oder deren Unterbleiben“ als Teil des Ausspruchs über die Strafe, die Probezeit nennt er nicht. Ob der Rechtssatz zur geltenden Fassung gilt, ist offen; das Modell führt ihn als Lesart (Eingabe, Voreinstellung offen, `berufungGegen`).

**RS0101841 und RS0120887 (Weisungen und Urteil):** RS0101841 sagt, Weisungen dürften nicht in das Urteil aufgenommen werden; RS0120887 spricht von Weisungen, die zugleich mit dem Urteil ausgesprochen wurden, und sagt, sie seien auch dann nur mit Beschwerde anfechtbar. Das ist kein Widerspruch: Die Aufnahme in das Urteil ist unzulässig, der dennoch zugleich ergangene Ausspruch ist ein Beschluss; das Modell rechnet beides getrennt (`behandlung494`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur, soweit‘ (§ 493 Abs 1 Satz 2):** Das ‚nur‘ nennt die Bereiche, in denen die Berufung höchstens aufschiebende Wirkung hat (Vollstreckung der Strafe, Vollstreckung der Unterbringung, Eintritt der Rechtsfolge): notwendige Bedingung. Außerhalb dieser Bereiche ist die Wirkung ausgeschlossen; innerhalb sagt das ‚nur‘ allein nicht, dass sie eintritt (nicht geregelt). Das Modell rechnet das Ende der Wirkung nicht.
* **‚sobald die Entscheidung rechtskräftig geworden ist‘ (§ 492 Abs 2):** Vor der Rechtskraft sagt der Text über die Zustellung der Urkunde nichts (nicht geregelt).
* **‚Befugnisse überschritten‘ (§ 493 Abs 2):** Der Text sagt nicht, was darunter fällt; das Modell führt die Überschreitung als Wertung und rechnet nur den von RS0091481 genannten Fall (fehlende Probezeit).
* **Welcher Nichtigkeitsgrund (§ 493 Abs 2):** Der Absatz nennt drei Gründe (§§ 281 Abs 1 Z 11, 345 Abs 1 Z 13, 468 Abs 1 Z 4), nicht, welcher für welches Gericht gilt; das Modell ordnet sie dem Gericht zu, dessen Verfahren der Grund jeweils gilt (Bezirksgericht Z 4 des § 468, Geschworenengericht Z 13 des § 345, Schöffengericht und Einzelrichter des Landesgerichts Z 11 des § 281 wegen § 488 Abs 1).

## Befunde

* **Urteil und Belehrung (`urteil_beispiele`, `urkunde_vollstaendig_gdw`):** Die gewährte Nachsicht ist in das Urteil aufzunehmen; der Verurteilte ist zu belehren; die Urkunde ist nach der Rechtskraft zuzustellen und enthält den wesentlichen Inhalt, die Verpflichtungen und die Widerrufsgründe.
* **Anfechtung (`berufung_beispiele`, `berufungBefugt_aus_wegen_strafe`):** Die Berufung gegen die Nachsicht steht denen zu, die wegen der Strafe berufen können, in der Richtung, in der sie berechtigt sind; der Privatbeteiligte nicht; Weisungen sind nicht mit Berufung anfechtbar; für die Bewährungshilfe sagt der Rechtssatz nichts.
* **Wirkung (`wirkung_beispiele`):** Aufschiebende Wirkung kann die Berufung nur beim Vollzug der Strafe oder der Unterbringung und beim Eintritt der Rechtsfolge haben (dort nicht geregelt, ob sie eintritt); sonst ist sie ausgeschlossen.
* **Nichtigkeit (`nichtigkeit_beispiele`):** Fehlt die Probezeit bei gewährter Nachsicht, ist die Strafbefugnis überschritten; der Nichtigkeitsgrund hängt vom Gericht ab.
* **Weisungen (`weisungen_beispiele`):** Weisungen und Bewährungshilfe ergehen mit Beschluss, Weisungen nicht im Urteil, beide nicht gemeinsam mit dem Urteil ausgefertigt; für andere Entscheidungen sagen die Rechtssätze dazu nichts; die nachträgliche Bewährungshilfe kommt nur dem Gericht des Erstverfahrens oder anlässlich einer neuen Verurteilung mit Absehen vom Widerruf in Betracht (dort nicht geregelt, ob sie angeordnet wird), sonst ist sie ausgeschlossen; der Verletzte ist bei unmittelbarer Berührung zu verständigen; in der Hauptverhandlung entscheidet das erkennende Gericht, sonst der Vorsitzende.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen).

## Mutationstest
Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix der Review-Befunde): 34 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 3 ungültig. Sätze ohne brechenden Mutanten im Lauf (2 von 7): `berufungBefugt_aus_wegen_strafe`, `wirkung_beispiele`. Für vier Definitionen hat das Werkzeug keinen gültigen Mutanten (`berufungGegen`, `aufschiebendeWirkungDerBerufung`, `behandlung494`, `verstaendigungDesVerletzten`); ihre Beispiele sind nach dem Fix um die Fälle `nichtGeregelt` und `ausgeschlossen` erweitert. Handmutanten des ersten Laufs sind nach dem Fix nicht wiederholt; das Werkzeug deckt die neu gerechneten Zweige ab. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: der Inhalt der Weisungen und der Bewährungshilfe (§§ 50 bis 52 StGB), die Wirkung der Berufung im Einzelnen und das Rechtsmittelverfahren gegen Beschlüsse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 492, 493, 494 StPO, OGH RS0091481, RS0120575, RS0086112, RS0120887, RS0101841, RS0126528, RS0133463 | `urteil_beispiele`, `urkunde_vollstaendig_gdw`, `berufung_beispiele`, `berufungBefugt_aus_wegen_strafe`, `wirkung_beispiele`, `nichtigkeit_beispiele`, `weisungen_beispiele`

namespace AustrianLawLean.StPO.VerfahrenBedingterStrafnachsicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.WiderrufBedingteNachsicht (Ausspruch weisungenMoeglich)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber berufungWegenStrafe personBerechtigtZumVorteil personBerechtigtZumNachteil)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 492: Aufnahme in das Urteil und Belehrung -/

/-- § 492 Abs 1: Die bedingte Nachsicht einer Strafe, der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher und einer Rechtsfolge ist in das Urteil aufzunehmen (besteht, wenn sie gewährt wurde); wurde sie nicht gewährt, sagt der Absatz nichts.
    @key p492/abs1 -/
def aufnahmeInDasUrteil (nachsichtGewaehrt : Bool) : Ausgang :=
  if nachsichtGewaehrt then .besteht else .nichtGeregelt

/-- Die Pflichten des Gerichts nach § 492 Abs 2. -/
inductive Pflicht492 where
  /-- Den Verurteilten über den Sinn der bedingten Nachsicht belehren. -/
  | belehren
  /-- Dem Verurteilten die Urkunde zustellen. -/
  | urkundeZustellen
  deriving DecidableEq, Repr

/-- § 492 Abs 2 Satz 1: Das Gericht hat den Verurteilten über den Sinn der bedingten Nachsicht zu belehren und ihm, sobald die Entscheidung darüber rechtskräftig geworden ist, eine Urkunde zuzustellen (besteht bei gewährter Nachsicht; die Urkunde erst nach der Rechtskraft, vorher sagt der Text nichts).
    @key p492/abs2 -/
def pflichtNach492Abs2 (p : Pflicht492) (nachsichtGewaehrt entscheidungRechtskraeftig : Bool) : Ausgang :=
  if nachsichtGewaehrt then
    match p with
    | .belehren => .besteht
    | .urkundeZustellen => if entscheidungRechtskraeftig then .besteht else .nichtGeregelt
  else .nichtGeregelt

/-- Die Bestandteile der Urkunde nach § 492 Abs 2. -/
inductive Urkundenbestandteil where
  /-- Der wesentliche Inhalt der Entscheidung. -/
  | wesentlicherInhalt
  /-- Die auferlegten Verpflichtungen. -/
  | auferlegteVerpflichtungen
  /-- Die Gründe, aus denen die Nachsicht widerrufen werden kann. -/
  | widerrufsgruende
  deriving DecidableEq, Repr

/-- Alle Bestandteile der Urkunde. -/
def alleUrkundenbestandteile : List Urkundenbestandteil :=
  [.wesentlicherInhalt, .auferlegteVerpflichtungen, .widerrufsgruende]

/-- § 492 Abs 2 (Inhalt der Urkunde): Die Urkunde gibt kurz und in einfachen Worten den wesentlichen Inhalt der Entscheidung, die auferlegten Verpflichtungen und die Gründe an, aus denen die Nachsicht widerrufen werden kann; die fehlenden Bestandteile bei einer Urkunde, die die Bestandteile in enthaelt hat.
    @key p492/abs2 -/
def fehlendeUrkundenbestandteile (enthaelt : Urkundenbestandteil → Bool) : List Urkundenbestandteil :=
  alleUrkundenbestandteile.filter (fun b => !enthaelt b)

/-- Die Urkunde enthält alle drei Bestandteile genau dann, wenn keiner fehlt. -/
theorem urkunde_vollstaendig_gdw (enthaelt : Urkundenbestandteil → Bool) :
    fehlendeUrkundenbestandteile enthaelt = [] ↔ ∀ b, enthaelt b = true := by
  unfold fehlendeUrkundenbestandteile
  rw [List.filter_eq_nil_iff]
  constructor
  · intro h b
    have := h b (by cases b <;> simp [alleUrkundenbestandteile])
    simpa using this
  · intro h b _
    simp [h b]

/-- Beispiele zu § 492: Aufnahme, Belehrung, Urkunde vor und nach der Rechtskraft, Bestandteile. -/
theorem urteil_beispiele :
    aufnahmeInDasUrteil true = .besteht ∧ aufnahmeInDasUrteil false = .nichtGeregelt ∧
    pflichtNach492Abs2 .belehren true false = .besteht ∧ pflichtNach492Abs2 .urkundeZustellen true false = .nichtGeregelt ∧
    pflichtNach492Abs2 .urkundeZustellen true true = .besteht ∧ pflichtNach492Abs2 .belehren false true = .nichtGeregelt ∧
    pflichtNach492Abs2 .urkundeZustellen false true = .nichtGeregelt ∧
    fehlendeUrkundenbestandteile (fun _ => true) = [] ∧
    fehlendeUrkundenbestandteile (fun b => b != .widerrufsgruende) = [.widerrufsgruende] ∧
    fehlendeUrkundenbestandteile (fun _ => false) = [.wesentlicherInhalt, .auferlegteVerpflichtungen, .widerrufsgruende] := by
  decide

/-! ## § 493: Anfechtung -/

/-- In welcher Richtung die Berufung ergriffen wird (§ 493 Abs 1 Satz 1). -/
inductive Richtung where
  | zugunsten
  | zumNachteil
  deriving DecidableEq, Repr

/-- § 493 Abs 1 Satz 1: Die bedingte Nachsicht oder deren Unterbleiben bildet einen Teil des Ausspruches über die Strafe und kann zugunsten und zum Nachteil des Verurteilten mit Berufung angefochten werden: Die Berufung steht dem zu, der wegen der Strafe berufen kann (Brücke `RechtsmittelBerechtigte.berufungWegenStrafe`), in der Richtung, in der er nach § 282 berechtigt ist (`personBerechtigtZumVorteil`, `personBerechtigtZumNachteil`); der Privatbeteiligte ist ausgeschlossen.
    @key p493/abs1/satz1 -/
def berufungBefugt (b : Rechtsmittelwerber) (r : Richtung) : Ausgang :=
  match berufungWegenStrafe b with
  | .besteht =>
    match r with
    | .zugunsten => if personBerechtigtZumVorteil b then .besteht else .nichtGeregelt
    | .zumNachteil => if personBerechtigtZumNachteil b then .besteht else .nichtGeregelt
  | a => a

/-- Brücke zu § 283 Abs 2 Satz 1: Wer die Berufung gegen die Nachsicht erheben kann, kann wegen der Strafe berufen. -/
theorem berufungBefugt_aus_wegen_strafe (b : Rechtsmittelwerber) (r : Richtung) (h : berufungBefugt b r = .besteht) :
    berufungWegenStrafe b = .besteht := by
  unfold berufungBefugt at h
  cases hb : berufungWegenStrafe b <;> simp_all <;> cases r <;> simp_all

/-- Was angefochten wird (§ 493 und Rechtsprechung). -/
inductive Gegenstand493 where
  /-- Die bedingte Nachsicht oder deren Unterbleiben. -/
  | nachsichtOderUnterbleiben
  /-- Die Dauer der Probezeit (RS0101839). -/
  | probezeitdauer
  /-- Eine Weisung nach §§ 50 f StGB (RS0120887). -/
  | weisung
  /-- Die Anordnung der Bewährungshilfe (der Rechtssatz RS0120887 nennt nur Weisungen). -/
  | bewaehrungshilfe
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101839, RS0120887) zu § 493: Die Dauer der Probezeit ist mit Berufung anfechtbar (Lesart zu einer früheren Fassung, Eingabe: ja heißt wie die Nachsicht, nein ausgeschlossen); Weisungen nach §§ 50 f StGB sind nur mit Beschwerde anfechtbar, nicht mit Berufung (ausgeschlossen); zur Anordnung der Bewährungshilfe sagt der Rechtssatz nichts (nicht geregelt).
    * Rechtsprechung zu § 493. -/
def berufungGegen (g : Gegenstand493) (b : Rechtsmittelwerber) (r : Richtung) (probezeitAnfechtbar : Wertung) : Ausgang :=
  match g with
  | .nachsichtOderUnterbleiben => berufungBefugt b r
  | .probezeitdauer =>
    match probezeitAnfechtbar with
    | .ja => berufungBefugt b r
    | .nein => .ausgeschlossen
    | .offen => .offen
  | .weisung => .ausgeschlossen
  | .bewaehrungshilfe => .nichtGeregelt

/-- Wofür die Berufung aufschiebende Wirkung haben kann (§ 493 Abs 1 Satz 2). -/
inductive Wirkungsbereich where
  /-- Die Vollstreckung der Strafe. -/
  | vollstreckungDerStrafe
  /-- Die Vollstreckung der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher. -/
  | vollstreckungDerUnterbringung
  /-- Der Eintritt der Rechtsfolge. -/
  | eintrittDerRechtsfolge
  /-- Etwas anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 493 Abs 1 Satz 2: Die Berufung hat nur, soweit es sich um die Vollstreckung der Strafe oder der Unterbringung oder um den Eintritt der Rechtsfolge handelt, aufschiebende Wirkung („nur, soweit“: notwendige Bedingung). Für etwas anderes ist die Wirkung ausgeschlossen; für die drei genannten Bereiche sagt das ‚nur‘ allein nicht, dass sie eintritt (nicht geregelt).
    @key p493/abs1/satz2 -/
def aufschiebendeWirkungDerBerufung (w : Wirkungsbereich) : Ausgang :=
  match w with
  | .vollstreckungDerStrafe | .vollstreckungDerUnterbringung | .eintrittDerRechtsfolge => .nichtGeregelt
  | .sonstiges => .ausgeschlossen

/-- Rechtsprechung (RS0091481) zu § 493: Die Unterlassung der Festsetzung einer Probezeit bei Gewährung der bedingten Nachsicht ist eine Überschreitung der Strafbefugnis (ja); sonst entscheidet die Wertung sonstigeUeberschreitung (Eingabe).
    * Rechtsprechung zu § 493. -/
def befugnisUeberschritten (nachsichtGewaehrt probezeitFestgesetzt : Bool) (sonstigeUeberschreitung : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (nachsichtGewaehrt && !probezeitFestgesetzt)) sonstigeUeberschreitung

/-- Die Nichtigkeitsgründe des § 493 Abs 2. -/
inductive Nichtigkeitsnorm where
  /-- § 281 Abs 1 Z 11. -/
  | paragraph281Abs1Z11
  /-- § 345 Abs 1 Z 13. -/
  | paragraph345Abs1Z13
  /-- § 468 Abs 1 Z 4. -/
  | paragraph468Abs1Z4
  deriving DecidableEq, Repr

/-- Der Nichtigkeitsgrund des Gerichts, dessen Verfahren (Annahme, siehe Spannungen): Bezirksgericht Z 4 des § 468, Geschworenengericht Z 13 des § 345, Schöffengericht und Einzelrichter des Landesgerichts Z 11 des § 281. -/
def nichtigkeitsnorm (g : Hauptverfahrensgericht) : Nichtigkeitsnorm :=
  match g with
  | .bezirksgericht => .paragraph468Abs1Z4
  | .geschworenengericht => .paragraph345Abs1Z13
  | .schoeffengericht | .landesgerichtEinzelrichter => .paragraph281Abs1Z11

/-- § 493 Abs 2: Hat das Gericht durch die Entscheidung über die bedingte Nachsicht seine Befugnisse überschritten, so kann das Urteil wegen Nichtigkeit nach den §§ 281 Abs 1 Z 11, 345 Abs 1 Z 13 oder 468 Abs 1 Z 4 angefochten werden: Der Grund des Gerichts besteht bei Überschreitung (hinreichend); die anderen Gründe nennt der Satz für dieses Gericht nicht (nicht geregelt).
    @key p493/abs2 -/
def nichtigkeitWegenUeberschreitung (g : Hauptverfahrensgericht) (n : Nichtigkeitsnorm) (ueberschritten : Wertung) : Ausgang :=
  if n = nichtigkeitsnorm g then vonWertungHinreichend ueberschritten else .nichtGeregelt

/-- Rechtsprechung (RS0120575) zu § 493: Der Grundsatz der Spezialität steht dem Widerruf der bedingten Nachsicht einer früher verhängten Strafe entgegen, wenn sich die Auslieferungsbewilligung nicht darauf erstreckt und die ausliefernde Justizbehörde nicht zustimmt (ausgeschlossen).
    * Rechtsprechung zu § 493. -/
def widerrufNachAuslieferung (ausgeliefert bewilligungErstrecktSich zustimmungDerAusliefernden : Bool) : Ausgang :=
  if ausgeliefert && !bewilligungErstrecktSich && !zustimmungDerAusliefernden then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 493: Berufung nach Berechtigung und Richtung, Probezeit nach Lesart, Weisungen; aufschiebende Wirkung; Überschreitung, Nichtigkeitsgrund; Spezialität. -/
theorem berufung_beispiele :
    berufungBefugt .angeklagter .zugunsten = .besteht ∧ berufungBefugt .angeklagter .zumNachteil = .nichtGeregelt ∧
    berufungBefugt .staatsanwaltschaft .zugunsten = .besteht ∧ berufungBefugt .staatsanwaltschaft .zumNachteil = .besteht ∧
    berufungBefugt .privatanklaeger .zumNachteil = .besteht ∧ berufungBefugt .privatanklaeger .zugunsten = .nichtGeregelt ∧
    berufungBefugt .privatbeteiligter .zumNachteil = .ausgeschlossen ∧ berufungBefugt .andere .zugunsten = .nichtGeregelt ∧
    berufungGegen .nachsichtOderUnterbleiben .angeklagter .zugunsten .offen = .besteht ∧
    berufungGegen .probezeitdauer .angeklagter .zugunsten .ja = .besteht ∧
    berufungGegen .probezeitdauer .angeklagter .zugunsten .nein = .ausgeschlossen ∧
    berufungGegen .probezeitdauer .angeklagter .zugunsten .offen = .offen ∧
    berufungGegen .probezeitdauer .angeklagter .zumNachteil .ja = .nichtGeregelt ∧
    berufungGegen .weisung .staatsanwaltschaft .zumNachteil .ja = .ausgeschlossen ∧
    berufungGegen .bewaehrungshilfe .staatsanwaltschaft .zumNachteil .ja = .nichtGeregelt := by
  decide

/-- Beispiele zur Wirkung der Berufung: In den drei Bereichen des Satzes 2 sagt das ‚nur‘ allein nichts, für alles andere ist die Wirkung ausgeschlossen. -/
theorem wirkung_beispiele :
    aufschiebendeWirkungDerBerufung .vollstreckungDerStrafe = .nichtGeregelt ∧
    aufschiebendeWirkungDerBerufung .vollstreckungDerUnterbringung = .nichtGeregelt ∧
    aufschiebendeWirkungDerBerufung .eintrittDerRechtsfolge = .nichtGeregelt ∧
    aufschiebendeWirkungDerBerufung .sonstiges = .ausgeschlossen := by
  decide

/-- Beispiele zur Nichtigkeit nach § 493 Abs 2: fehlende Probezeit, Gründe der Gerichte, Spezialität. -/
theorem nichtigkeit_beispiele :
    befugnisUeberschritten true false .nein = .ja ∧ befugnisUeberschritten true true .nein = .nein ∧
    befugnisUeberschritten false false .nein = .nein ∧ befugnisUeberschritten true true .offen = .offen ∧
    befugnisUeberschritten false true .ja = .ja ∧
    nichtigkeitWegenUeberschreitung .bezirksgericht .paragraph468Abs1Z4 .ja = .besteht ∧
    nichtigkeitWegenUeberschreitung .bezirksgericht .paragraph281Abs1Z11 .ja = .nichtGeregelt ∧
    nichtigkeitWegenUeberschreitung .geschworenengericht .paragraph345Abs1Z13 .ja = .besteht ∧
    nichtigkeitWegenUeberschreitung .schoeffengericht .paragraph281Abs1Z11 .ja = .besteht ∧
    nichtigkeitWegenUeberschreitung .landesgerichtEinzelrichter .paragraph281Abs1Z11 .nein = .nichtGeregelt ∧
    nichtigkeitWegenUeberschreitung .landesgerichtEinzelrichter .paragraph281Abs1Z11 .offen = .offen ∧
    widerrufNachAuslieferung true false false = .ausgeschlossen ∧ widerrufNachAuslieferung true true false = .nichtGeregelt ∧
    widerrufNachAuslieferung true false true = .nichtGeregelt ∧ widerrufNachAuslieferung false false false = .nichtGeregelt := by
  decide

/-! ## § 494: Weisungen und Bewährungshilfe -/

/-- Worüber nach § 494 entschieden wird. -/
inductive Gegenstand494 where
  /-- Eine Weisung nach §§ 50 f StGB. -/
  | weisung
  /-- Das zwingende Gebot nach § 26 Abs 2 FinStrG (RS0086112). -/
  | gebotNachFinStrG
  /-- Die Anordnung der Bewährungshilfe. -/
  | bewaehrungshilfe
  /-- Eine andere Entscheidung. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wie über einen Gegenstand nach § 494 entschieden und er angefochten wird. -/
structure Behandlung494 where
  /-- Die Entscheidung ergeht mit Beschluss. -/
  mitBeschluss : Ausgang
  /-- Die Entscheidung darf in das Urteil aufgenommen werden. -/
  inDasUrteil : Ausgang
  /-- Der Beschluss ist gemeinsam mit dem Urteil auszufertigen. -/
  gemeinsamAusgefertigt : Ausgang
  /-- Die Nichtigkeitsbeschwerde ist zulässig. -/
  nichtigkeitsbeschwerde : Ausgang
  deriving DecidableEq, Repr

/-- § 494 Abs 1 Satz 1 und Rechtsprechung: Über die Erteilung von Weisungen und die Anordnung der Bewährungshilfe entscheidet das Gericht mit Beschluss (besteht); Weisungen und das Gebot nach § 26 Abs 2 FinStrG dürfen nicht in das Urteil aufgenommen werden (RS0101841, ausgeschlossen), sind nicht mit Nichtigkeitsbeschwerde anfechtbar (RS0120887, RS0086112, ausgeschlossen) und nicht gemeinsam mit dem Urteil auszufertigen (RS0126528, ausgeschlossen); für die Bewährungshilfe nennt RS0126528 die gesonderte Ausfertigung (ausgeschlossen), über das Urteil und die Nichtigkeitsbeschwerde sagen die Rechtssätze nichts (nicht geregelt); für eine andere Entscheidung nennt RS0126528 nur die ‚anderen als die in § 494a genannten, in Zusammenhang mit einem Urteil ergehenden Beschlüsse‘, nichts davon gilt für jede andere Entscheidung (nicht geregelt).
    @key p494/abs1/satz1 -/
def behandlung494 (g : Gegenstand494) : Behandlung494 :=
  match g with
  | .weisung | .gebotNachFinStrG => ⟨.besteht, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen⟩
  | .bewaehrungshilfe => ⟨.besteht, .nichtGeregelt, .ausgeschlossen, .nichtGeregelt⟩
  | .anderes => ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩

/-- Wer nach § 494 Abs 1 Satz 2 entscheidet. -/
inductive Entscheider where
  | erkennendesGericht
  | vorsitzender
  deriving DecidableEq, Repr

/-- § 494 Abs 1 Satz 2: Die Entscheidung obliegt in der Hauptverhandlung dem erkennenden Gericht, sonst dem Vorsitzenden (besteht für den Genannten; für den anderen sagt der Satz nichts).
    @key p494/abs1/satz2 -/
def entscheidetUeber (e : Entscheider) (inDerHauptverhandlung : Bool) : Ausgang :=
  match e, inDerHauptverhandlung with
  | .erkennendesGericht, true => .besteht
  | .vorsitzender, false => .besteht
  | _, _ => .nichtGeregelt

/-- § 494 Abs 2: Wird dem Rechtsbrecher eine Weisung erteilt, welche die Interessen des Verletzten unmittelbar berührt, so ist dieser hievon zu verständigen (besteht bei Weisung oder Gebot nach FinStrG, wenn die Interessen unmittelbar berührt werden: Wertung); bei Bewährungshilfe und anderem sagt der Absatz nichts.
    @key p494/abs2 -/
def verstaendigungDesVerletzten (g : Gegenstand494) (beruehrtInteressenUnmittelbar : Wertung) : Ausgang :=
  match g with
  | .weisung | .gebotNachFinStrG => vonWertungHinreichend beruehrtInteressenUnmittelbar
  | .bewaehrungshilfe | .anderes => .nichtGeregelt

/-- Rechtsprechung (RS0133463) zu § 494: Die nachträgliche Anordnung der Bewährungshilfe kann „nur vom Gericht des Erstverfahrens“ angeordnet werden und kommt bei einem anderen Gericht „nur in Betracht, wenn“ es aus Anlass der neuerlichen Verurteilung nach § 494a Abs 6 vom Widerruf absieht (beides notwendige Bedingungen). Ist keine der beiden Bedingungen erfüllt, ist die Anordnung ausgeschlossen; ist eine erfüllt, sagt der Rechtssatz allein nicht, dass sie angeordnet wird (nicht geregelt). Für das andere Gericht rechnet die Brücke `WiderrufBedingteNachsicht.weisungenMoeglich`, ob der Ausspruch (Eingabe, falls das Gericht einen trifft) Weisungen und Bewährungshilfe zulässt.
    * Rechtsprechung zu § 494. -/
def bewaehrungshilfeNachtraeglich (gerichtDesErstverfahrens : Bool) (ausspruchDesAnderenGerichts : Option Ausspruch) : Ausgang :=
  if gerichtDesErstverfahrens then .nichtGeregelt
  else
    match ausspruchDesAnderenGerichts with
    | some a => if weisungenMoeglich a = .besteht then .nichtGeregelt else .ausgeschlossen
    | none => .ausgeschlossen

/-- Die Teile eines Beschlusses nach § 494 Abs 1 im Protokoll. -/
inductive Beschlussteil where
  | spruch
  | begruendung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0130529, RS0130531) zu § 494: Ein in der Hauptverhandlung gefasster Beschluss nach Abs 1 ist zu verkünden; ein Protokollsvermerk enthält den Spruch, nicht aber die Begründung (besteht für den Spruch, für die Begründung nicht geregelt); außerhalb der Hauptverhandlung sagen die Rechtssätze nichts.
    * Rechtsprechung zu § 494. -/
def beschlussInHauptverhandlung (inDerHauptverhandlung : Bool) (t : Beschlussteil) : Ausgang :=
  if inDerHauptverhandlung then
    match t with
    | .spruch => .besteht
    | .begruendung => .nichtGeregelt
  else .nichtGeregelt

/-- Beispiele zu § 494: Form, Anfechtung, Zuständigkeit, Verständigung, nachträgliche Bewährungshilfe, Protokoll. -/
theorem weisungen_beispiele :
    behandlung494 .weisung = ⟨.besteht, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen⟩ ∧
    behandlung494 .gebotNachFinStrG = behandlung494 .weisung ∧
    behandlung494 .bewaehrungshilfe = ⟨.besteht, .nichtGeregelt, .ausgeschlossen, .nichtGeregelt⟩ ∧
    behandlung494 .anderes = ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧
    entscheidetUeber .erkennendesGericht true = .besteht ∧ entscheidetUeber .vorsitzender false = .besteht ∧
    entscheidetUeber .erkennendesGericht false = .nichtGeregelt ∧ entscheidetUeber .vorsitzender true = .nichtGeregelt ∧
    verstaendigungDesVerletzten .weisung .ja = .besteht ∧ verstaendigungDesVerletzten .weisung .nein = .nichtGeregelt ∧
    verstaendigungDesVerletzten .weisung .offen = .offen ∧ verstaendigungDesVerletzten .gebotNachFinStrG .ja = .besteht ∧ verstaendigungDesVerletzten .bewaehrungshilfe .ja = .nichtGeregelt ∧
    bewaehrungshilfeNachtraeglich true none = .nichtGeregelt ∧ bewaehrungshilfeNachtraeglich true (some .z4Widerruf) = .nichtGeregelt ∧
    bewaehrungshilfeNachtraeglich false none = .ausgeschlossen ∧
    bewaehrungshilfeNachtraeglich false (some .z2Absehen) = .nichtGeregelt ∧ bewaehrungshilfeNachtraeglich false (some .z1Unterbleiben) = .nichtGeregelt ∧
    bewaehrungshilfeNachtraeglich false (some .z4Widerruf) = .ausgeschlossen ∧
    bewaehrungshilfeNachtraeglich false (some .z3Strafausspruch) = .ausgeschlossen ∧
    beschlussInHauptverhandlung true .spruch = .besteht ∧ beschlussInHauptverhandlung true .begruendung = .nichtGeregelt ∧
    beschlussInHauptverhandlung false .spruch = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerfahrenBedingterStrafnachsicht
