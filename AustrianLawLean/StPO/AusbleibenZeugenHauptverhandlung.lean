import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen
import AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung

/-!
# Ausbleiben von Zeugen und Sachverständigen in der Hauptverhandlung (§§ 242, 243 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 242 (`NOR40092970`), § 243 (`NOR40092971`).

Das Modul rechnet, **was geschieht, wenn Zeugen oder Sachverständige trotz Ladung nicht erscheinen** (§ 242: Vorführung, Verlesung oder Vertagung, Geldstrafe bis 1 000 Euro, Kostenersatz, Vorführung zum neuen Termin) und **wie sich der Ausgebliebene wehrt** (§ 243: Beschwerde beim erkennenden Schöffengericht mit aufschiebender Wirkung, Nachsicht und Milderung durch den Vorsitzenden, Vorlage an das Oberlandesgericht, kein weiteres Rechtsmittel). Brücken führen zu `StPO.VorbereitungHauptverhandlung` (Vertagung nach § 226, Anfechtung von Zwischenentscheidungen nach § 220) und zu `StPO.ZeugenAussagepflichtBefreiung` (Vertretung des Zeugen bei der Beschwerde, RS0129965).

Zitate:
* **§ 242 StPO:**
  * § 242 Abs 1: „Wenn Zeugen oder Sachverständige, der an sie ergangenen Vorladung ungeachtet, bei der Hauptverhandlung nicht erscheinen, so kann der Vorsitzende deren unverzügliche Vorführung anordnen.“
  * § 242 Abs 2: „Ist die unverzügliche Vorführung nicht möglich, so ist über eine allfällige Verlesung der im Ermittlungsverfahren abgelegten Aussagen gemäß § 252 zu entscheiden oder aber die Hauptverhandlung zu vertagen.“
  * § 242 Abs 3 Satz 1: „Über den Ausgebliebenen ist mit Beschluss des Vorsitzenden eine Geldstrafe bis zu 1 000 Euro zu verhängen.“
  * § 242 Abs 3 Satz 2: „Musste die Hauptverhandlung vertagt werden, so ist der Ausgebliebene überdies in diesem Beschluss zum Ersatz der durch sein Ausbleiben verursachten Kosten zu verpflichten.“
  * § 242 Abs 3 Satz 3: „Soweit dies erforderlich ist, um Anwesenheit des Ausgebliebenen beim neuen Termin sicherzustellen, hat der Vorsitzende dessen Vorführung anzuordnen (§ 210 Abs. 3).“
* **§ 243 StPO:**
  * § 243 Abs 1: „Eine Beschwerde gegen einen Beschluss gemäß § 242 Abs. 3 ist beim erkennenden Schöffengericht einzubringen; ihr kommt aufschiebende Wirkung zu.“
  * § 243 Abs 2 Satz 1: „Der Vorsitzende hat die verhängte Strafe nachzusehen, wenn der Zeuge oder Sachverständige bescheinigt, dass ihm die Ladung zur Hauptverhandlung nicht ordnungsgemäß zugestellt worden ist oder dass ihn ein unvorhergesehenes und unabwendbares Hindernis von der Teilnahme an der Hauptverhandlung abgehalten hat.“
  * § 243 Abs 2 Satz 2: „Der Vorsitzende kann auch eine Milderung aussprechen, wenn die Bescheinigung erbracht wird, dass die Strafe oder der Kostenersatz zur Schuld oder den Folgen des Ausbleibens unverhältnismäßig wäre.“
  * § 243 Abs 3 Satz 1: „Wird der Beschwerde nicht durch eine im Abs. 2 erwähnten Maßnahme zur Gänze entsprochen, so hat sie der Vorsitzende dem Oberlandesgericht zur Entscheidung vorzulegen (§ 89).“
  * § 243 Abs 3 Satz 2: „Im Übrigen ist gegen einen Beschluss gemäß Abs. 2 kein Rechtsmittel zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 242: 9 Treffer, § 243: 8 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.

* **OGH RS0097988** (`ECLI:AT:OGH0002:1993:RS0097988`, 15Os30/93; 1993-04-01; zu § 242): »Die Anordnung der Vorführung eines Zeugen ist ihrem Wesen nach eine gegen dessen "Ungehorsam" gerichtete Zwangsmaßnahme und setzt deshalb auch das Vorliegen eines "Ungehorsamstatbestandes" in subjektiver Hinsicht voraus. Ein solcher kann aber nur dann gegeben sein, wenn die Ladung dem Zeugen überhaupt zugekommen ist. Auch wenn das Gesetz die eigenhändige Zustellung der Zeugenladung nicht vorsieht, sondern eine Ersatzzustellung gelten läßt (§ 79 Abs 3 StPO; § 16 Abs 1 ZustellG), darf daher die Vorführung eines Zeugen nicht schon bei Vorliegen des ordnungsgemäßen Nachweises einer Ersatzzustellung, sondern vielmehr erst dann verfügt werden, wenn sich das Gericht überzeugt hat, daß die vom Ersatzempfänger übernommene Ladung dem Zeugen auch wirklich persönlich zugekommen ist, er sie aber mißachtet.«
  Gerechnet in `vorfuehrungAnordenbar` (der Ungehorsamstatbestand setzt voraus, dass die Ladung dem Zeugen persönlich zugekommen ist und er sie missachtet; der Nachweis einer Ersatzzustellung allein genügt nicht).
* **OGH RS0075230** (`ECLI:AT:OGH0002:1990:RS0075230`, 11Os28/90; 12Os61/96; 15Os18/97; 11Os124/97; 13Os108/00; 12Os64/04; 15Os97/13y; 14Os30/14i; 15Os177/15s; 13Os30/17m; 14Os86/17d; 12Os85/17t; 12Os43/18t; 13Os145/25k (13Os4/26a); 2026-05-27; zu § 242): »Eine zwangsweise Vorführung eines im Ausland wohnenden Zeugen vor das erkennende Gericht ist durch Normen des internationalen Strafrechtes (Art 8 des RHStrÜbk, BGBl 1969/41) und innerstaatliche Normen (§ 72 Abs 1 ARHG) untersagt. Steht fest, dass der Zeuge nicht gewillt ist, vor dem erkennenden Gericht zu erscheinen, ist das Gericht zur Verlesung seiner Aussage berechtigt.«
  Gerechnet in `vorfuehrungAnordenbar` (keine zwangsweise Vorführung eines im Ausland wohnenden Zeugen) und in `verlesungBeiUnwilligkeit` (Verlesung, wenn feststeht, dass der Zeuge nicht erscheinen will).
* **OGH RS0130579** (`ECLI:AT:OGH0002:2016:RS0130579`, 12Os145/15p (12Os157/15b); 2016-01-28; zu § 242): »Die besonderen Ungehorsamsfolgen des § 242 StPO gelten nicht für Dolmetscher.«
  Gerechnet in `vorfuehrungAnordenbar`, `geldstrafeZuVerhaengen` und `kostenersatzUeberdies` (die Ungehorsamsfolgen gelten nicht für Dolmetscher).
* **OGH RS0117928** (`ECLI:AT:OGH0002:2003:RS0117928`, 13Os71/03; 14Os139/03; 13Os50/04; 11Os39/04; 13Os113/04; 12Os127/04; 15Os146/04; 15Os33/05z; 14Os47/05a; 12Os60/05y; 12Os81/05m; 11Os101/05w; 14Os127/05s; 11Os121/05m; 14Os7/06w; 12Os44/06x; 14Os23/06y; 12Os72/06i; 14Os33/06v; 13Os113/07b; 13Os5/08x; 11Os67/08z; 13Os68/08m; 11Os95/08t; 11Os160/08a; 14Os23/10d; 15Os14/10p; 11Os91/10g; 15Os146/10z; 12Os188/10d; 13Os1/11p; 11Os76/11b; 15Os172/11z; 15Os10/13d; 14Os6/14k; 15Os47/14x; 14Os82/14m; 14Os124/14p; 13Os127/14x; 14Os71/15w; 14Os93/15f; 11Os152/15k; 13Os134/15b (13Os135/15z; 13Os136/15x); 15Os40/17x; 13Os35/17x; 13Os145/17y (13Os146/17w); 13Os109/18f; 15Os27/19p; 11Os125/19w; 13Os105/20w; 15Os9/21v; 15Os11/21p; 13Os127/21g; 14Os43/22p; 15Os30/22h; 13Os29/23y; 13Os21/23x; 15Os154/23w; 15Os39/24k; 15Os129/24w; 13Os13/25y; 14Os48/25b; 15Os7/26g; 12Os12/26w; 15Os20/26v; 14Os80/26k; 2026-09-22; zu § 242): »Ein entschlagungsberechtigter Zeuge hat kein korrespondierendes Recht, bei der Hauptverhandlung nicht zu erscheinen. Erklärt er aber bereits davor unmissverständlich, vom Entschlagungsrecht Gebrauch machen zu wollen, hat der Antragsteller darzutun, weshalb erwartet werden könne, dass sich der Zeuge gleichwohl zur Aussage bereit finden werde. Geschieht dies nicht, trägt der Antrag bloßen Erkundungscharakter und kann sanktionslos abgewiesen werden.«
  Gerechnet in `abweisungOhneSanktion` (der Antrag auf Vernehmung eines Zeugen, der unmissverständlich erklärt hat, sich zu entschlagen, trägt bloßen Erkundungscharakter, wenn der Antragsteller nichts darlegt) und in `StPO.ErkundigungenVernehmungen.ladungBefolgenPflicht` (die Ladung ist auch als Entschlagungsberechtigter zu befolgen).
* **OGH RS0129433** (`ECLI:AT:OGH0002:2014:RS0129433`, 15Os65/14v; 2014-05-27; zu § 243): »Ein Beschluss des Oberlandesgerichts, mit dem eine Ordnungsstrafe nach § 242 Abs 3 StPO verhängt worden ist, ist nicht mit Beschwerde an den Obersten Gerichtshof anfechtbar.«
  Gerechnet in `beschwerdeAnOgh` (der Beschluss des Oberlandesgerichts, mit dem eine Ordnungsstrafe nach § 242 Abs 3 verhängt wurde, ist nicht mit Beschwerde an den Obersten Gerichtshof anfechtbar; siehe Spannungen).
* **OGH RS0096608** (`ECLI:AT:OGH0002:1990:RS0096608`, 13Os71/90; 1990-07-03; zu § 243): »Gegen eine vom Gerichtshof zweiter Instanz (als Berufungsgericht) gemäß dem § 242 Abs 3 StPO (über einen trotz ordnungsgemäßer Vorladung zur Berufungsverhandlung nicht erschienen Zeugen) verhängte Geldstrafe ist in sinngemäßer Anwendung des § 243 Abs 4 StPO eine Beschwerde an den OGH zulässig.«
  Gerechnet in `beschwerdeAnOgh` (die Gegenansicht von 1990 mit dem früheren § 243 Abs 4; siehe Spannungen).
* **OGH RS0129965** (`ECLI:AT:OGH0002:2015:RS0129965`, 15Os158/14w; 11Os39/23d; 2023-08-29; zu § 243): »Ungeachtet der Aufzählung in § 73 StPO steht es auch Zeugen zu, sich im Strafverfahren zur Ausübung prozessualer Rechte ‑ wie hier der Abgabe einer Erklärung nach § 159 Abs 2 StPO, aber auch beispielsweise der Einbringung einer Beschwerde nach § 243 Abs 1 StPO ‑ eines Vertreters (in Form eines Rechtsanwalts oder einer sonstigen geeigneten Person) zu bedienen. Dass die Pflicht des Zeugen zur Aussage (§ 154 Abs 2 StPO) hingegen höchstpersönlicher Natur und unvertretbar ist, steht dazu nicht in Widerspruch.«
  Gerechnet in `StPO.ZeugenAussagepflichtBefreiung.vertretungMoeglich` (der Zeuge kann sich zur Einbringung der Beschwerde nach § 243 Abs 1 eines Vertreters bedienen; Brücke `bruecke_vertretung_243`).
* **OGH RS0125789** (`ECLI:AT:OGH0002:2010:RS0125789`, 15Os184/09m (15Os185/09h, 15Os186/09f); 2010-03-17; zu § 243): »Aus § 238 Abs 3 iVm § 86 Abs 3 zweiter Satz StPO ist abzuleiten, dass Zwischenentscheidungen in der Hauptverhandlung - von ausdrücklich gesetzlich normierten Ausnahmen abgesehen (§ 243 Abs 1 StPO) - von Personen, die nicht Beteiligte iSd § 220 StPO sind, nicht angefochten werden können.«
  Gerechnet in `StPO.VorbereitungHauptverhandlung.zwischenentscheidungAnfechtbar` (Nicht-Beteiligte können Zwischenentscheidungen in der Hauptverhandlung nicht anfechten, ausgenommen die ausdrückliche Ausnahme des § 243 Abs 1; Brücke `bruecke_anfechtung_243`).
* **OGH RS0097991** (`ECLI:AT:OGH0002:1990:RS0097991`, 13Os71/90; 1990-07-03; zu § 243): »Der Besuch eines (beruflichen Fortbildungskurses) Kurses ist kein unvorhergesehenes Hindernis, welches einen ordnungsgemäß geladenen Zeugen vom Erscheinen bei der (Berufungsverhandlung) Verhandlung abgehalten hätte. Ein Vergessen des Termins ist gleichfalls kein ausreichender Grund für ein Absehen von einer gemäß § 242 Abs 3 StPO verhängten Geldstrafe.«
  Gerechnet in `hindernisUnvorhergesehenUndUnabwendbar` (der Besuch eines Fortbildungskurses und das Vergessen des Termins sind kein unvorhergesehenes und unabwendbares Hindernis; der Rechtssatz stammt aus der Berufungsverhandlung).
* **OGH RS0097985** (`ECLI:AT:OGH0002:1962:RS0097985`, 10Os389/62; 1962-12-10; zu § 243): »Das zur Entscheidung über den Einspruch gegen eine Ordnungsstrafe berufene Gericht ist verpflichtet, die vom Einspruchswerber aufgestellten Behauptungen von Amts wegen auf ihre Richtigkeit zu prüfen.«
  Gerechnet in `behauptungenVonAmtsWegenZuPruefen` (Rechtssatz zum früheren Einspruch gegen die Ordnungsstrafe; Lesart zur Geltung für die Beschwerde).
* **OGH RS0097990** (`ECLI:AT:OGH0002:1962:RS0097990`, 10Os389/62; 1962-12-10; zu § 243): »Ebenso wie im Falle eines gemäß dem § 427 Abs 3 StPO gegen ein Abwesenheitsurteil erhobenen Einspruches das Gericht zur Überprüfung der Einspruchsbehauptungen verpflichtet ist und den Einspruchswerber zum Nachweis des von ihm geltend gemachten Hindernisses, das ihn vom Erscheinen in der Hauptverhandlung abgehalten hat, aufzufordern und erforderlichenfalls Beweise über sein Vorbringen aufzunehmen hat, darf das Gericht die gemäß dem § 243 Abs 3 StPO vorgebrachten Einspruchsbehauptungen des mit einer Ordnungsstrafe belegten Zeugen nicht ungeprüft als nicht nachgewiesen unbeachtet lassen. Es hat den Einspruchswerber zum Nachweis seiner Behauptung aufzufordern und sodann die angebotenen Beweise zu prüfen.«
  Gerechnet in `behauptungenVonAmtsWegenZuPruefen` (Rechtssatz von 1962 zum früheren Einspruch nach § 243 Abs 3 alt; das Gericht darf die Behauptungen nicht ungeprüft lassen und hat zum Nachweis aufzufordern).

Gelesen und nicht übernommen:
* RS0097987 (OGH, zu §§ 242 und 243): Er sagt, das Berufungsgericht habe die §§ 242 und 243 sinngemäß anzuwenden (Gerichtshof zweiter Instanz, frühere Fassung); die sinngemäße Anwendung im Rechtsmittelverfahren ist keine Rechenregel dieses Moduls, und der Rechtssatz sagt nur ‚sinngemäß‘.
* RS0097986 (OGH, zu § 242): Der Rechtssatz besteht nur aus dem Titel ‚Verlesung von Aussagen abwesender Zeugen‘ ohne Inhalt; die Verlesung steht in § 252.

## Spannungen

### Beschwerde an den Obersten Gerichtshof gegen eine Ordnungsstrafe des Gerichts zweiter Instanz: RS0096608 und RS0129433
**Art:** Höchstgericht

**Wortlaut:** § 243 kennt die Beschwerde beim erkennenden Schöffengericht und die Vorlage an das Oberlandesgericht (Abs 1 und 3); eine Beschwerde an den Obersten Gerichtshof steht nicht im Text.

**Rechtsprechung:** OGH RS0096608 (`ECLI:AT:OGH0002:1990:RS0096608`), 1990: »Gegen eine vom Gerichtshof zweiter Instanz (als Berufungsgericht) gemäß dem § 242 Abs 3 StPO (über einen trotz ordnungsgemäßer Vorladung zur Berufungsverhandlung nicht erschienen Zeugen) verhängte Geldstrafe ist in sinngemäßer Anwendung des § 243 Abs 4 StPO eine Beschwerde an den OGH zulässig.« und OGH RS0129433 (`ECLI:AT:OGH0002:2014:RS0129433`), 2014: »Ein Beschluss des Oberlandesgerichts, mit dem eine Ordnungsstrafe nach § 242 Abs 3 StPO verhängt worden ist, ist nicht mit Beschwerde an den Obersten Gerichtshof anfechtbar.«

**Modell:** Beide Sichten stehen nebeneinander (`beschwerdeAnOgh`): Nach dem jüngeren Rechtssatz ist die Beschwerde an den Obersten Gerichtshof gegen die vom Oberlandesgericht verhängte Ordnungsstrafe ‚ausgeschlossen‘, nach dem älteren möglich (‚besteht‘), gestützt auf § 243 Abs 4, den es in der geltenden Fassung nicht mehr gibt. Welche Sicht gilt, ist eine Lesart der Eingabe; bei ‚offen‘ bleibt das Ergebnis ‚offen‘. Ob der ältere Rechtssatz mit dem jüngeren überholt ist, sagt der Oberste Gerichtshof nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Ausgebliebener‘ in § 242 Abs 3:** Das Modell liest den Ausgebliebenen als Zeugen oder Sachverständigen, der trotz Ladung nicht erschienen ist; ob die Ladung ordnungsgemäß war, sagt § 243 Abs 2 Satz 1 (Nachsicht) und der Rechtssatz RS0097988 (Voraussetzung der Vorführung).
* **Wer die Beschwerde erhebt, § 243 Abs 1:** Der Text nennt nur den Ort der Einbringung und die aufschiebende Wirkung; dass der Zeuge beschwerdeberechtigt ist, stützt sich auf RS0125789 und RS0129965 (`beschwerdeBerechtigt`); ob der Sachverständige es ebenso ist, sagen die Rechtssätze nicht, das Modell nimmt die Lesart als Eingabe.
* **‚Bis zu 1 000 Euro‘ in § 242 Abs 3 Satz 1:** Das ist ein Höchstmaß; ein höherer Betrag ist ‚ausgeschlossen‘ (`geldstrafeHoehe`).
* **‚Gemäß § 252 zu entscheiden‘ in § 242 Abs 2:** Ob die Verlesung zulässig ist, rechnet `StPO.VerlesungProtokolle` (§ 252); das Modul nimmt das Ergebnis als Eingabe.
* **RS0097990 und das ‚Einspruch‘-Verfahren:** Der Rechtssatz von 1962 spricht vom Einspruch des § 243 Abs 3 alter Fassung; der geltende § 243 kennt die Beschwerde. Das Modell überträgt die Prüfpflicht nur, wenn die Lesart ‚gilt auch für die Beschwerde‘ lautet.

## Befunde

* **Vorführung und Folgen (`ausbleiben_beispiele_242`, `folgen_beispiele_242`):** Die Vorführung setzt voraus, dass die Ladung dem Zeugen persönlich zugekommen ist und er sie missachtet; im Ausland wohnhafte Zeugen werden nicht zwangsweise vorgeführt; die Ungehorsamsfolgen gelten nicht für Dolmetscher; die Geldstrafe geht bis 1 000 Euro; der Kostenersatz tritt bei Vertagung hinzu.
* **Beschwerde und Nachsicht (`beschwerde_beispiele_243`, `nachsicht_beispiele_243`):** Der Zeuge beschwert sich (der Sachverständige nach der Lesart als Eingabe), beim erkennenden Schöffengericht, mit aufschiebender Wirkung; der Vorsitzende sieht nach, wenn die Ladung nicht ordnungsgemäß zugestellt wurde oder ein unvorhergesehenes unabwendbares Hindernis bescheinigt ist; sonst legt er dem Oberlandesgericht vor.
* **Brücken (`bruecke_vertagung_242`, `bruecke_vertretung_243`, `bruecke_anfechtung_243`):** Die Vertagung kommt aus § 226, die Vertretung des Zeugen aus § 154 und die Anfechtbarkeit von Zwischenentscheidungen aus § 220.

**Annahmen:** Alle Wertungen und Lesarten sind Eingaben; die Voreinstellung ist ‚offen‘. Die Zulässigkeit der Verlesung nach § 252 ist als Eingabe geführt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 35 Mutanten, 32 gültig, 30 getötet, 2 überlebt, 3 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.und` (in `vorfuehrungAnordenbar`) und `Wertung.oder` (in `strafeNachzusehen`); sie sind gleichwertig. Nach dem ersten Lauf waren zwei echte Überlebende (`und` durch `oder` im Zweig des Sachverständigen) durch zwei Beispiele getötet. Der Satz `bruecke_vertretung_243` prüft nur Definitionen anderer Module (Brücke zu `ZeugenAussagepflichtBefreiung.vertretungMoeglich`), die dort geprüft sind; ein Mutant in diesem Modul gibt es dafür nicht.

## Nicht modelliert

Nicht gerechnet: die Beschwerdefrist (§ 88 Abs 1, 14 Tage, in `StPO.Beschluesse.beschwerdefristEnde`), die Zustellung der Ladung (§ 79 Abs 3, ZustellG), die Rechtshilfe im Ausland (RHStrÜbk, ARHG) und die Verlesung selbst (§ 252).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 242, 243 StPO, OGH RS0097988, RS0075230, RS0130579, RS0117928, RS0129433, RS0096608, RS0129965, RS0125789, RS0097991, RS0097985, RS0097990 | `ausbleiben_beispiele_242`, `bruecke_vertagung_242`, `folgen_beispiele_242`, `beschwerde_beispiele_243`, `nachsicht_beispiele_243`, `bruecke_vertretung_243`, `bruecke_anfechtung_243`

namespace AustrianLawLean.StPO.AusbleibenZeugenHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle Vertagungszweck vertagungMoeglich zwischenentscheidungAnfechtbar)
open AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen (nachLesart)
open AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung (vertretungMoeglich Zeugenhandlung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 242: Ausbleiben von Zeugen und Sachverständigen -/

/-- Wer geladen ist. -/
inductive Beweisperson where
  | zeuge
  | sachverstaendiger
  | dolmetscher
  deriving DecidableEq, Repr

/-- § 242 Abs 1 mit RS0097988, RS0075230 und RS0130579: Wenn Zeugen oder Sachverständige, der an sie ergangenen Vorladung ungeachtet, bei der Hauptverhandlung nicht erscheinen, kann der Vorsitzende deren unverzügliche Vorführung anordnen. Die Vorführung setzt den Ungehorsamstatbestand voraus: die Ladung ist dem Betroffenen persönlich zugekommen und er missachtet sie (hinreichende Bedingung der Ermächtigung, `besteht`; sonst `nichtGeregelt`); bei einem im Ausland wohnenden Zeugen ist die zwangsweise Vorführung untersagt (`ausgeschlossen`). Die Ungehorsamsfolgen gelten nicht für Dolmetscher (`ausgeschlossen`).
    * @key p242/abs1 -/
def vorfuehrungAnordenbar (p : Beweisperson) (ladungPersoenlichZugekommen missachtetDieLadung : Wertung) (imAuslandWohnhaft : Bool) : Ausgang :=
  match p with
  | .zeuge => if imAuslandWohnhaft then .ausgeschlossen else vonWertungHinreichend (Wertung.und ladungPersoenlichZugekommen missachtetDieLadung)
  | .sachverstaendiger => vonWertungHinreichend (Wertung.und ladungPersoenlichZugekommen missachtetDieLadung)
  | .dolmetscher => .ausgeschlossen

/-- Der Weg nach Abs 2: Verlesung der Aussagen oder Vertagung. -/
inductive Weg where
  | verlesung
  | vertagung
  deriving DecidableEq, Repr

/-- § 242 Abs 2: Ist die unverzügliche Vorführung nicht möglich, so ist über eine allfällige Verlesung der im Ermittlungsverfahren abgelegten Aussagen gemäß § 252 zu entscheiden oder aber die Hauptverhandlung zu vertagen: Ist die Vorführung möglich, sagt der Absatz nichts (`nichtGeregelt`); sonst gilt für den Weg der Verlesung das Ergebnis der Prüfung nach § 252 und für den Weg der Vertagung das Ergebnis der Prüfung nach § 226 (Eingaben, Brücke zu `StPO.VorbereitungHauptverhandlung.vertagungMoeglich`).
    * @key p242/abs2 -/
def wegBeiUnmoeglicherVorfuehrung (w : Weg) (vorfuehrungMoeglich : Bool) (verlesungNach252 vertagungNach226 : Ausgang) : Ausgang :=
  if vorfuehrungMoeglich then .nichtGeregelt
  else
    match w with
    | .verlesung => verlesungNach252
    | .vertagung => vertagungNach226

/-- Rechtsprechung (RS0075230) zu § 242: Steht fest, dass der Zeuge nicht gewillt ist, vor dem erkennenden Gericht zu erscheinen, ist das Gericht zur Verlesung seiner Aussage berechtigt: Die Berechtigung besteht (`besteht`), wenn das feststeht (hinreichende Bedingung), sonst `nichtGeregelt`; ob die Verlesung zulässig ist, entscheidet § 252.
    * Rechtsprechung zu § 242. -/
def verlesungBeiUnwilligkeit (feststehtDassZeugeNichtErscheinenWill : Wertung) : Ausgang :=
  vonWertungHinreichend feststehtDassZeugeNichtErscheinenWill

/-- Rechtsprechung (RS0117928) zu § 242: Ein entschlagungsberechtigter Zeuge hat kein korrespondierendes Recht, bei der Hauptverhandlung nicht zu erscheinen; erklärt er aber bereits davor unmissverständlich, vom Entschlagungsrecht Gebrauch machen zu wollen, hat der Antragsteller darzutun, weshalb erwartet werden könne, dass er sich gleichwohl zur Aussage bereit finden werde; geschieht das nicht, trägt der Antrag bloßen Erkundungscharakter und kann sanktionslos abgewiesen werden: Die sanktionslose Abweisung ist möglich (`besteht`), wenn der Zeuge die Entschlagung erklärt hat und nichts dargetan ist (hinreichende Bedingung); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 242. -/
def abweisungOhneSanktion (zeugeHatEntschlagungErklaert : Bool) (antragstellerHatAussagebereitschaftDargetan : Wertung) : Ausgang :=
  if zeugeHatEntschlagungErklaert then vonWertungHinreichend (Wertung.nicht antragstellerHatAussagebereitschaftDargetan) else .nichtGeregelt

/-- § 242 Abs 3 Satz 1: Über den Ausgebliebenen ist mit Beschluss des Vorsitzenden eine Geldstrafe bis zu 1 000 Euro zu verhängen: Die Pflicht besteht (`besteht`) für ausgebliebene Zeugen und Sachverständige, wenn das Ausbleiben trotz Ladung feststeht (hinreichende Bedingung, sonst `nichtGeregelt`); für Dolmetscher gelten die Ungehorsamsfolgen nicht (`ausgeschlossen`, RS0130579).
    * @key p242/abs3/satz1 -/
def geldstrafeZuVerhaengen (p : Beweisperson) (ausgebliebenTrotzLadung : Wertung) : Ausgang :=
  match p with
  | .zeuge | .sachverstaendiger => vonWertungHinreichend ausgebliebenTrotzLadung
  | .dolmetscher => .ausgeschlossen

/-- § 242 Abs 3 Satz 1: Die Geldstrafe geht bis zu 1 000 Euro (Höchstmaß: mehr als 100 000 Cent sind `ausgeschlossen`, bis dahin sagt die Obergrenze nichts über die Verhängung, `nichtGeregelt`).
    * @key p242/abs3/satz1 -/
def geldstrafeHoehe (betragInCent : Nat) : Ausgang :=
  if 100000 < betragInCent then .ausgeschlossen else .nichtGeregelt

/-- § 242 Abs 3 Satz 2: Musste die Hauptverhandlung vertagt werden, so ist der Ausgebliebene überdies in diesem Beschluss zum Ersatz der durch sein Ausbleiben verursachten Kosten zu verpflichten: Die Pflicht besteht (`besteht`) für Zeugen und Sachverständige, wenn vertagt werden musste (hinreichende Bedingung, sonst `nichtGeregelt`); für Dolmetscher `ausgeschlossen` (RS0130579).
    * @key p242/abs3/satz2 -/
def kostenersatzUeberdies (p : Beweisperson) (hauptverhandlungMusstevertagtWerden : Wertung) : Ausgang :=
  match p with
  | .zeuge | .sachverstaendiger => vonWertungHinreichend hauptverhandlungMusstevertagtWerden
  | .dolmetscher => .ausgeschlossen

/-- § 242 Abs 3 Satz 3: Soweit dies erforderlich ist, um die Anwesenheit des Ausgebliebenen beim neuen Termin sicherzustellen, hat der Vorsitzende dessen Vorführung anzuordnen (§ 210 Abs 3): Die Pflicht besteht (`besteht`), wenn es erforderlich ist (hinreichende Bedingung, sonst `nichtGeregelt`).
    * @key p242/abs3/satz3 -/
def vorfuehrungZumNeuenTermin (zurSicherungDerAnwesenheitErforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend zurSicherungDerAnwesenheitErforderlich

/-- Beispiele zu § 242 Abs 1 und 2. -/
theorem ausbleiben_beispiele_242 :
    vorfuehrungAnordenbar .zeuge .ja .ja false = .besteht ∧ vorfuehrungAnordenbar .sachverstaendiger .ja .ja false = .besteht ∧
    vorfuehrungAnordenbar .zeuge .nein .ja false = .nichtGeregelt ∧ vorfuehrungAnordenbar .zeuge .ja .nein false = .nichtGeregelt ∧
    vorfuehrungAnordenbar .zeuge .ja .offen false = .offen ∧
    vorfuehrungAnordenbar .sachverstaendiger .nein .ja false = .nichtGeregelt ∧ vorfuehrungAnordenbar .sachverstaendiger .ja .nein false = .nichtGeregelt ∧
    vorfuehrungAnordenbar .zeuge .ja .ja true = .ausgeschlossen ∧ vorfuehrungAnordenbar .sachverstaendiger .ja .ja true = .besteht ∧
    vorfuehrungAnordenbar .dolmetscher .ja .ja false = .ausgeschlossen ∧
    verlesungBeiUnwilligkeit .ja = .besteht ∧ verlesungBeiUnwilligkeit .nein = .nichtGeregelt ∧ verlesungBeiUnwilligkeit .offen = .offen ∧
    abweisungOhneSanktion true .nein = .besteht ∧ abweisungOhneSanktion true .ja = .nichtGeregelt ∧ abweisungOhneSanktion false .nein = .nichtGeregelt ∧
    abweisungOhneSanktion true .offen = .offen ∧
    wegBeiUnmoeglicherVorfuehrung .verlesung true .besteht .besteht = .nichtGeregelt ∧
    wegBeiUnmoeglicherVorfuehrung .verlesung false .besteht .nichtGeregelt = .besteht ∧
    wegBeiUnmoeglicherVorfuehrung .vertagung false .nichtGeregelt .besteht = .besteht ∧
    wegBeiUnmoeglicherVorfuehrung .vertagung false .besteht .ausgeschlossen = .ausgeschlossen := by
  decide

/-- Beispiele zu § 242 Abs 3. -/
theorem folgen_beispiele_242 :
    geldstrafeZuVerhaengen .zeuge .ja = .besteht ∧ geldstrafeZuVerhaengen .sachverstaendiger .ja = .besteht ∧
    geldstrafeZuVerhaengen .zeuge .nein = .nichtGeregelt ∧ geldstrafeZuVerhaengen .zeuge .offen = .offen ∧
    geldstrafeZuVerhaengen .dolmetscher .ja = .ausgeschlossen ∧
    geldstrafeHoehe 100000 = .nichtGeregelt ∧ geldstrafeHoehe 100001 = .ausgeschlossen ∧ geldstrafeHoehe 0 = .nichtGeregelt ∧
    kostenersatzUeberdies .zeuge .ja = .besteht ∧ kostenersatzUeberdies .sachverstaendiger .ja = .besteht ∧
    kostenersatzUeberdies .zeuge .nein = .nichtGeregelt ∧ kostenersatzUeberdies .dolmetscher .ja = .ausgeschlossen ∧
    vorfuehrungZumNeuenTermin .ja = .besteht ∧ vorfuehrungZumNeuenTermin .nein = .nichtGeregelt ∧ vorfuehrungZumNeuenTermin .offen = .offen := by
  decide

/-- Brücke zu `StPO.VorbereitungHauptverhandlung.vertagungMoeglich` (§ 226 Abs 1): Kann der Zeuge nicht vorgeführt werden und liegt ein Hindernis nach § 226 Abs 1 Z 1 vor, ist die Vertagung möglich; ohne einen Vertagungsgrund bleibt der Weg der Vertagung ‚nicht geregelt‘. -/
theorem bruecke_vertagung_242 :
    wegBeiUnmoeglicherVorfuehrung .vertagung false .nichtGeregelt (vertagungMoeglich .sonstiger .ja .nein .nein .nein) = .besteht ∧
    wegBeiUnmoeglicherVorfuehrung .vertagung false .nichtGeregelt (vertagungMoeglich .sonstiger .nein .nein .nein .nein) = .nichtGeregelt := by
  decide

/-! ## § 243: Beschwerde und Nachsicht -/

/-- Rechtsprechung (RS0129965, RS0125789) zu § 243 Abs 1: Der Text des Absatzes sagt nicht, wer die Beschwerde erheben kann (er regelt nur, wo sie einzubringen ist, und ihre Wirkung). RS0125789 nennt § 243 Abs 1 als ausdrücklich gesetzlich normierte Ausnahme vom Anfechtungsausschluss für Nichtbeteiligte (etwa Zeugen), RS0129965 spricht von der Einbringung einer Beschwerde nach § 243 Abs 1 durch den Zeugen: Für den Zeugen besteht die Beschwerde gegen einen Beschluss nach § 242 Abs 3 (`besteht`). Die Rechtssätze nennen den Sachverständigen nicht; ob er ebenso beschwerdeberechtigt ist, ist eine Lesart (Eingabe: `ja` gibt `besteht`, `nein` gibt `nichtGeregelt`, `offen` bleibt `offen`); für andere Rollen und andere Beschlüsse sagen sie nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 243. -/
def beschwerdeBerechtigt (r : Rolle) (gegenBeschlussNach242Abs3 : Bool) (sachverstaendigerGleichDemZeugen : Wertung) : Ausgang :=
  if !gegenBeschlussNach242Abs3 then .nichtGeregelt
  else
    match r with
    | .zeuge => .besteht
    | .sachverstaendiger => vonWertungHinreichend sachverstaendigerGleichDemZeugen
    | _ => .nichtGeregelt

/-- § 243 Abs 1: Die Beschwerde ist beim erkennenden Schöffengericht einzubringen (Ordnungsvorschrift, `besteht`, wenn sie dort eingebracht wurde; sonst `nichtGeregelt`).
    * @key p243/abs1 -/
def beschwerdeEinbringung (beimErkennendenSchoeffengericht : Bool) : Ausgang :=
  if beimErkennendenSchoeffengericht then .besteht else .nichtGeregelt

/-- § 243 Abs 1: Der Beschwerde gegen einen Beschluss nach § 242 Abs 3 kommt aufschiebende Wirkung zu (`besteht`, wenn eine Beschwerde erhoben ist und sie sich gegen einen solchen Beschluss richtet); ohne Beschwerde oder für Beschwerden gegen andere Beschlüsse sagt der Absatz nichts (`nichtGeregelt`).
    * @key p243/abs1 -/
def aufschiebendeWirkung (gegenBeschlussNach242Abs3 beschwerdeErhoben : Bool) : Ausgang :=
  if gegenBeschlussNach242Abs3 && beschwerdeErhoben then .besteht else .nichtGeregelt

/-- Was den Zeugen oder Sachverständigen vom Erscheinen abgehalten hat. -/
inductive Hinderungsgrund where
  | fortbildungskurs
  | vergessenDesTermins
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097991) zu § 243 Abs 2: Der Besuch eines beruflichen Fortbildungskurses ist kein unvorhergesehenes Hindernis, und ein Vergessen des Termins ist kein ausreichender Grund, von der Geldstrafe abzusehen: Für diese beiden Gründe ist das Hindernis nicht gegeben (`nein`), für sonstige Gründe gilt die Wertung der Eingabe.
    * Rechtsprechung zu § 243. -/
def hindernisUnvorhergesehenUndUnabwendbar (g : Hinderungsgrund) (sonstigeWertung : Wertung) : Wertung :=
  match g with
  | .fortbildungskurs | .vergessenDesTermins => .nein
  | .sonstiger => sonstigeWertung

/-- Ob ein bescheinigtes Hindernis ein unvorhergesehenes und unabwendbares Hindernis ist: Ohne Bescheinigung ist es nicht bescheinigt (`nein`); mit Bescheinigung entscheidet der angegebene Grund (`hindernisUnvorhergesehenUndUnabwendbar`). Die Wertung, ob ein Grund ein solches Hindernis ist, ist nicht die Bescheinigung selbst. -/
def hindernisBescheinigt (bescheinigungVorgelegt : Bool) (g : Hinderungsgrund) (sonstigeWertung : Wertung) : Wertung :=
  if bescheinigungVorgelegt then hindernisUnvorhergesehenUndUnabwendbar g sonstigeWertung else .nein

/-- § 243 Abs 2 Satz 1: Der Vorsitzende hat die verhängte Strafe nachzusehen, wenn der Zeuge oder Sachverständige bescheinigt, dass ihm die Ladung zur Hauptverhandlung nicht ordnungsgemäß zugestellt worden ist oder dass ihn ein unvorhergesehenes und unabwendbares Hindernis von der Teilnahme abgehalten hat: Die Pflicht besteht (`besteht`), wenn eine der beiden Bescheinigungen vorliegt (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p243/abs2/satz1 -/
def strafeNachzusehen (bescheinigtLadungNichtOrdnungsgemaessZugestellt bescheinigtUnvorhergesehenesUnabwendbaresHindernis : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder bescheinigtLadungNichtOrdnungsgemaessZugestellt bescheinigtUnvorhergesehenesUnabwendbaresHindernis)

/-- § 243 Abs 2 Satz 2: Der Vorsitzende kann auch eine Milderung aussprechen, wenn die Bescheinigung erbracht wird, dass die Strafe oder der Kostenersatz zur Schuld oder den Folgen des Ausbleibens unverhältnismäßig wäre: Die Ermächtigung besteht (`besteht`), wenn die Bescheinigung vorliegt (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p243/abs2/satz2 -/
def milderungMoeglich (bescheinigtUnverhaeltnismaessigZuSchuldOderFolgen : Wertung) : Ausgang :=
  vonWertungHinreichend bescheinigtUnverhaeltnismaessigZuSchuldOderFolgen

/-- § 243 Abs 3 Satz 1: Wird der Beschwerde nicht durch eine im Abs 2 erwähnte Maßnahme zur Gänze entsprochen, so hat sie der Vorsitzende dem Oberlandesgericht zur Entscheidung vorzulegen (§ 89): Dem Oberlandesgericht ist vorzulegen, wenn nicht zur Gänze entsprochen wurde (`some oberlandesgericht`); wurde zur Gänze entsprochen, entfällt die Vorlage (`none`).
    * @key p243/abs3/satz1 -/
def vorlageAn (beschwerdeZurGaenzeEntsprochen : Bool) : Option Gerichtsstufe :=
  if beschwerdeZurGaenzeEntsprochen then none else some .oberlandesgericht

/-- § 243 Abs 3 Satz 2: Im Übrigen ist gegen einen Beschluss gemäß Abs 2 kein Rechtsmittel zulässig (`ausgeschlossen` für einen Beschluss nach Abs 2; sonst `nichtGeregelt`).
    * @key p243/abs3/satz2 -/
def weiteresRechtsmittel (beschlussNachAbs2 : Bool) : Ausgang :=
  if beschlussNachAbs2 then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0129433, RS0096608) zu § 243: Der Beschluss des Oberlandesgerichts, mit dem eine Ordnungsstrafe nach § 242 Abs 3 verhängt wurde, ist nicht mit Beschwerde an den Obersten Gerichtshof anfechtbar (Lesart `ja`, jüngerer Rechtssatz: `ausgeschlossen`); nach dem älteren Rechtssatz ist gegen die vom Gerichtshof zweiter Instanz verhängte Geldstrafe in sinngemäßer Anwendung des früheren § 243 Abs 4 eine Beschwerde an den Obersten Gerichtshof zulässig (Lesart `nein`: `besteht`). Bei ‚offen‘ bleibt es ‚offen‘; ohne Ordnungsstrafe des Oberlandesgerichts sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 243. -/
def beschwerdeAnOgh (ordnungsstrafeVomOberlandesgerichtVerhaengt : Bool) (juengererRechtssatzMassgeblich : Wertung) : Ausgang :=
  if ordnungsstrafeVomOberlandesgerichtVerhaengt then nachLesart .ausgeschlossen .besteht juengererRechtssatzMassgeblich else .nichtGeregelt

/-- Rechtsprechung (RS0097985, RS0097990) zu § 243: Das zur Entscheidung über den Einspruch gegen die Ordnungsstrafe berufene Gericht hat die vom Einspruchswerber aufgestellten Behauptungen von Amts wegen auf ihre Richtigkeit zu prüfen, ihn zum Nachweis aufzufordern und die angebotenen Beweise zu prüfen (Rechtssätze zum früheren Einspruch): Die Pflicht besteht (`besteht`), wenn Behauptungen aufgestellt sind und die Rechtssätze auch für die Beschwerde gelten (Lesart `ja`); gelten sie nur für den Einspruch (`nein`), sagen sie für die Beschwerde nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 243. -/
def behauptungenVonAmtsWegenZuPruefen (behauptungenAufgestellt auchFuerBeschwerde : Wertung) : Ausgang :=
  nachLesart (vonWertungHinreichend behauptungenAufgestellt) .nichtGeregelt auchFuerBeschwerde

/-- Beispiele zu § 243 Abs 1 und Abs 3. -/
theorem beschwerde_beispiele_243 :
    beschwerdeBerechtigt .zeuge true .nein = .besteht ∧ beschwerdeBerechtigt .sachverstaendiger true .ja = .besteht ∧
    beschwerdeBerechtigt .sachverstaendiger true .nein = .nichtGeregelt ∧ beschwerdeBerechtigt .sachverstaendiger true .offen = .offen ∧
    beschwerdeBerechtigt .zeuge false .nein = .nichtGeregelt ∧ beschwerdeBerechtigt .sachverstaendiger false .ja = .nichtGeregelt ∧
    beschwerdeBerechtigt .angeklagter true .ja = .nichtGeregelt ∧
    beschwerdeEinbringung true = .besteht ∧ beschwerdeEinbringung false = .nichtGeregelt ∧
    aufschiebendeWirkung true true = .besteht ∧ aufschiebendeWirkung true false = .nichtGeregelt ∧ aufschiebendeWirkung false true = .nichtGeregelt ∧
    vorlageAn false = some .oberlandesgericht ∧ vorlageAn true = none ∧
    weiteresRechtsmittel true = .ausgeschlossen ∧ weiteresRechtsmittel false = .nichtGeregelt ∧
    beschwerdeAnOgh true .ja = .ausgeschlossen ∧ beschwerdeAnOgh true .nein = .besteht ∧ beschwerdeAnOgh true .offen = .offen ∧
    beschwerdeAnOgh false .ja = .nichtGeregelt ∧ beschwerdeAnOgh false .offen = .nichtGeregelt ∧
    behauptungenVonAmtsWegenZuPruefen .ja .ja = .besteht ∧ behauptungenVonAmtsWegenZuPruefen .ja .nein = .nichtGeregelt ∧
    behauptungenVonAmtsWegenZuPruefen .nein .ja = .nichtGeregelt ∧ behauptungenVonAmtsWegenZuPruefen .ja .offen = .offen := by
  decide

/-- Beispiele zu § 243 Abs 2. -/
theorem nachsicht_beispiele_243 :
    strafeNachzusehen .ja .nein = .besteht ∧ strafeNachzusehen .nein .ja = .besteht ∧ strafeNachzusehen .nein .nein = .nichtGeregelt ∧
    strafeNachzusehen .nein .offen = .offen ∧
    milderungMoeglich .ja = .besteht ∧ milderungMoeglich .nein = .nichtGeregelt ∧ milderungMoeglich .offen = .offen ∧
    hindernisUnvorhergesehenUndUnabwendbar .fortbildungskurs .ja = .nein ∧ hindernisUnvorhergesehenUndUnabwendbar .vergessenDesTermins .ja = .nein ∧
    hindernisUnvorhergesehenUndUnabwendbar .sonstiger .ja = .ja ∧ hindernisUnvorhergesehenUndUnabwendbar .sonstiger .offen = .offen ∧
    strafeNachzusehen .nein (hindernisBescheinigt true .fortbildungskurs .ja) = .nichtGeregelt ∧
    strafeNachzusehen .nein (hindernisBescheinigt true .sonstiger .ja) = .besteht ∧
    strafeNachzusehen .nein (hindernisBescheinigt false .sonstiger .ja) = .nichtGeregelt := by
  decide

/-- Brücke zu `StPO.ZeugenAussagepflichtBefreiung.vertretungMoeglich` (RS0129965): Der Zeuge kann sich zur Einbringung der Beschwerde nach § 243 Abs 1 eines Vertreters bedienen (prozessuales Recht), nicht aber zur Aussage. -/
theorem bruecke_vertretung_243 :
    vertretungMoeglich .prozessualesRecht = .besteht ∧ vertretungMoeglich .aussage = .ausgeschlossen := by
  decide

/-- Brücke zu `StPO.VorbereitungHauptverhandlung.zwischenentscheidungAnfechtbar` (RS0125789): Ein Zeuge ist nicht Beteiligter; er kann Zwischenentscheidungen in der Hauptverhandlung nicht anfechten, außer in dem ausdrücklich gesetzlich geregelten Fall, zu dem § 243 Abs 1 gehört. -/
theorem bruecke_anfechtung_243 :
    zwischenentscheidungAnfechtbar .zeuge false = .ausgeschlossen ∧ zwischenentscheidungAnfechtbar .zeuge true = .nichtGeregelt ∧
    beschwerdeBerechtigt .zeuge true .nein = .besteht := by
  decide

end AustrianLawLean.StPO.AusbleibenZeugenHauptverhandlung
