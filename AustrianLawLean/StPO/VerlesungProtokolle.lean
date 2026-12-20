import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.KontradiktorischeVernehmung
import AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen

/-!
# Verlesung von Protokollen und Urkunden in der Hauptverhandlung (§ 252 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 252 (`NOR40258339`).

Das Modul rechnet, **welche Protokolle, Vermerke, Gutachten und Aufnahmen bei sonstiger Nichtigkeit nur in den Fällen des Abs 1 verlesen oder vorgeführt werden dürfen** (Z 1: Tod, unbekannter Aufenthalt, Hindernis des Erscheinens; Z 2: Abweichung in wesentlichen Punkten; Z 2a: berechtigte Verweigerung bei Gelegenheit zur Beteiligung; Z 3: unberechtigte Verweigerung; Z 4: Einverständnis von Ankläger und Angeklagtem), **welche Schriftstücke nach Abs 2 vorzulesen sind**, **den Vortrag anstelle der Vorlesung** (Abs 2a), **die Befragung des Angeklagten und sein Recht auf weitere Vorlesung** (Abs 3), **das Umgehungsverbot** (Abs 4) und **das Verwertungsverbot** bei unzulässiger Verlesung (RS0122829, RS0122830). Brücken führen zu `StPO.KontradiktorischeVernehmung` (Gelegenheit zur Beteiligung nach § 165) und zu `StPO.ZwangsgewaltBeugemittelOrdnungsstrafen` (Lesarten).

Zitate:
* **§ 252 StPO:**
  * § 252 Abs 1 Satz 1: „Protokolle über die Vernehmung von Mitbeschuldigten und Zeugen, Protokolle über die Aufnahme von Beweisen, Amtsvermerke und andere amtliche Schriftstücke, in denen Aussagen von Zeugen oder Mitbeschuldigten festgehalten worden sind, Gutachten von Sachverständigen sowie Ton- und Bildaufnahmen über die Vernehmung von Mitbeschuldigten oder Zeugen dürfen bei sonstiger Nichtigkeit nur in den folgenden Fällen verlesen oder vorgeführt werden:“
  * § 252 Abs 1 Z 1: „wenn die Vernommenen in der Zwischenzeit gestorben sind; wenn ihr Aufenthalt unbekannt oder ihr persönliches Erscheinen wegen ihres Alters, wegen Krankheit oder Gebrechlichkeit oder wegen entfernten Aufenthaltes oder aus anderen erheblichen Gründen füglich nicht bewerkstelligt werden konnte;“
  * § 252 Abs 1 Z 2: „wenn die in der Hauptverhandlung Vernommenen in wesentlichen Punkten von ihren früher abgelegten Aussagen abweichen;“
  * § 252 Abs 1 Z 2a: „wenn Zeugen die Aussage berechtigt verweigern (§§ 156, 157 und 158) und die Staatsanwaltschaft und der Angeklagte Gelegenheit hatten, sich an einer gerichtlichen Vernehmung zu beteiligen (§§ 165, 247);“
  * § 252 Abs 1 Z 3: „wenn Zeugen, ohne dazu berechtigt zu sein, oder wenn Mitangeklagte die Aussage verweigern; endlich“
  * § 252 Abs 1 Z 4: „wenn über die Vorlesung Ankläger und Angeklagter einverstanden sind.“
  * § 252 Abs 2: „Amtsvermerke über einen Augenschein (§ 149 Abs. 2) und Befunde, gegen den Angeklagten früher ergangene Straferkenntnisse sowie Urkunden und Schriftstücke anderer Art, die für die Sache von Bedeutung sind, müssen vorgelesen werden.“
  * § 252 Abs 2a: „Anstelle der Vorlesung oder Vorführung (Abs. 1 und 2) kann der Vorsitzende den erheblichen Inhalt der Aktenstücke vortragen, soweit die Beteiligten des Verfahrens zustimmen und die Aktenstücke sowohl allen Mitgliedern des Schöffengerichts als auch den Beteiligten zugänglich sind.“
  * § 252 Abs 3 Satz 1: „Nach jeder Vorlesung und jedem Vortrag (Abs. 2a) ist der Angeklagte zu befragen, ob er darüber etwas zu bemerken habe.“
  * § 252 Abs 3 Satz 2: „Er kann dabei auch auf andere Teile der vorgetragenen Aktenstücke eingehen und die Vorlesung dieser oder anderer Aktenstücke verlangen, die für die Sache von Bedeutung sind.“
  * § 252 Abs 4: „Die Bestimmungen des Abs. 1 dürfen bei sonstiger Nichtigkeit nicht umgangen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 252: 235 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 225 Treffer, VwGH und VfGH. Dazu kommen RS0122829 und RS0122830, die bei § 246 stehen und das Verwertungsverbot nach § 252 Abs 1 betreffen.

* **OGH RS0101349** (`ECLI:AT:OGH0002:1996:RS0101349`, 11Os66/96; 15Os57/07g; 15Os119/09b; 13Os74/10x; 15Os136/13h; 12Os18/16p; 11Os45/18d; 15Os76/24a; 12Os80/25v; 11Os103/25v; 14Os120/25s; 13Os145/25k (13Os4/26a); 15Os56/26p; 2026-06-11; zu § 252): »Die Verlesung der Aussage eines Zeugen wegen seines unbekannten Aufenthaltes nach dem - unter der Nichtigkeitssanktion (Z 3) stehenden - § 252 Abs 1 Z 1 StPO setzt voraus, dass (zumindest) die Ausforschung des Zeugen durch die Sicherheitsbehörden versucht wurde, aber ohne positives Ergebnis blieb.«
  Gerechnet in `z1Grund` (notwendige Bedingung beim unbekannten Aufenthalt: die Ausforschung durch die Sicherheitsbehörden wurde erfolglos versucht).
* **OGH RS0098248** (`ECLI:AT:OGH0002:1972:RS0098248`, 12Os168/72; 12Os70/74; 13Os39/75; 13Os46/76; 9Os58/76; 11Os69/77; 9Os9/78; 9Os172/78; 10Os187/78; 10Os168/79; 13Os108/84; 11Os105/85; 10Os76/85; 11Os111/85; 12Os177/86; 15Os98/87; 12Os152/87; 12Os145/87; 11Os57/89; 15Os120/89; 14Os146/89 (14Os147/89); 12Os60/90; 14Os58/91; 13Os110/91 (13Os111/91); 11Os132/92; 14Os88/93; 15Os140/93; 14Os146/93; 15Os1/96; 13Os108/00; 13Os50/01; 13Os197/02; 13Os149/02; 15Os95/05t; 15Os22/06h; 14Os42/07v; 15Os57/07g; 12Os11/08x; 14Os127/08w; 13Os85/10i; 12Os187/10g; 11Os170/12b; 11Os62/13x; 14Os30/14i; 15Os177/15s; 13Os69/16w; 13Os123/16m; 12Os85/17t; 14Os72/18x; 11Os38/24h; 13Os145/25k (13Os4/26a); 15Os56/26p; 2026-06-11; zu § 252): »Ist bescheinigt, dass sich ein Zeuge, dessen Vorführung zur Hauptverhandlung nicht bewerkstelligt werden konnte, im Ausland mit unbekanntem Wohnort aufhält, so ist regelmäßig die Verlesung seiner im Vorverfahren gemachten Angaben im Sinne des § 252 Abs 1 Z 1 StPO gerechtfertigt.«
  Gerechnet in `auslandsaufenthaltRechtfertigtVerlesung` (regelmäßig gerechtfertigt, wenn bescheinigt ist, dass sich der Zeuge im Ausland mit unbekanntem Wohnort aufhält und die Vorführung nicht bewerkstelligt werden konnte).
* **OGH RS0099579** (`ECLI:AT:OGH0002:1986:RS0099579`, 10Os18/86; 14Os87/04; 14Os104/07m; 13Os105/15p (13Os106/15k); 15Os56/26p; 2026-06-11; zu § 252): »Wird einem rechtzeitig an die zuständige ausländische Behörde gerichteten Rechtshilfeersuchen - trotz mehrmaliger Urgenzen - ohne Begründung nicht entsprochen, so kann das Gericht ohne Beeinträchtigung von Verteidigungsrechten davon ausgehen, dass im vorliegenden Fall ungeachtet des aufrechten Bestandes eines Rechtshilfevertrags (mit der SFR Jugoslawien) die erbetene Rechtshilfe nicht zu erlangen und demgemäß die beantragte Beweiserhebung nicht durchführbar sei.«
  Gerechnet in `rechtshilfeNichtZuErlangen` (das Gericht kann davon ausgehen, dass die Rechtshilfe nicht zu erlangen ist).
* **OGH RS0127712** (`ECLI:AT:OGH0002:2012:RS0127712`, 15Os158/11s; 15Os123/12w; 11Os31/14i; 15Os123/14y; 15Os156/15b; 11Os163/15b; 11Os83/16i; 15Os88/16d; 12Os33/17w (12Os34/17t; 12Os35/17i); 11Os82/17v; 14Os106/17w; 13Os132/17m; 13Os31/18k; 15Os107/18a; 13Os80/18s; 12Os108/19b; 14Os144/19m; 15Os90/20d; 14Os34/21p; 15Os101/21y; 11Os60/21i; 14Os121/21g (14Os25/22s; 14Os26/22p); 12Os128/21x; 15Os61/22t; 13Os75/22m; 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 15Os43/23x; 11Os38/24h; 14Os130/23h; 15Os39/24k; 14Os14/25b (14Os18/25s); 11Os28/26s; 12Os24/26k (12Os25/26g; 12Os26/26d; 12Os27/26a; 12Os28/26y); 12Os89/26v; 2026-09-15; zu § 252): »Die Zustimmung des Anklägers oder des Angeklagten zu einem Vortrag gemäß § 252 Abs 2a StPO beinhaltet deren Einverständnis (§ 252 Abs 1 Z 4 StPO), dass die vom Vortrag umfassten Aktenstücke in der Hauptverhandlung vorkommen (§ 258 Abs 1 StPO), weil der Vortrag die Verlesung oder Vorführung nach § 252 Abs 1 oder Abs 2 StPO substituiert, demnach eine Zustimmung zum Vortrag eine umfassende Willenserklärung zum Vorkommendürfen darstellt. Ein Referat nach § 252 Abs 2a StPO kann angesichts der Zustimmung von Ankläger und Angeklagtem ‑ unter diesem Gesichtspunkt ‑ daher keine Nichtigkeit bewirken.«
  Gerechnet in `einverstaendnis` (die Zustimmung zum Vortrag nach Abs 2a beinhaltet das Einverständnis nach Abs 1 Z 4).
* **OGH RS0121833** (`ECLI:AT:OGH0002:2007:RS0121833`, 13Os15/07s; 15Os4/11v; 15Os4/18d; 15Os39/19b; 15Os52/25y (15Os53/25w; 15Os54/25t); 15Os52/26z (15Os53/26x); 15Os103/26z; 2026-10-19; zu § 252): »Bei Unterlassen des von § 252 Abs 2a StPO verlangten Vortrages sind Aktenbestandteile nicht im Sinne des § 258 Abs 1 StPO in der Hauptverhandlung vorgekommen. Die bloße Kenntnis dieser Aktenbestandteile durch die Parteien des Strafverfahrens genügt weder dem Grundsatz der Öffentlichkeit noch demjenigen der Mündlichkeit der Hauptverhandlung, konnten doch solcherart weder Zuhörer noch beisitzender Richter und Schöffen vom Inhalt der Schriftstücke Kenntnis erlangen (vgl Art 6 Abs 1 MRK).«
  Gerechnet in `inDerHauptverhandlungVorgekommen` (ohne den nach Abs 2a verlangten Vortrag sind die Aktenbestandteile nicht vorgekommen; die bloße Kenntnis der Parteien genügt nicht).
* **OGH RS0098130** (`ECLI:AT:OGH0002:1995:RS0098130`, 11Os47/95; 15Os114/96; 14Os86/98; 15Os4/11v; 23Ds6/25x; 15Os52/26z (15Os53/26x); 2026-09-03; zu § 252): »Eine bloße Verlesungsfiktion ("..... als verlesen gelten .....") ersetzt nicht die tatsächliche Verlesung der betreffenden Aktenstücke. Die Begründung des Schuldspruches mit solcherart nicht zum Gegenstand der Hauptverhandlung gemachten Beweismitteln ist daher offenbar unzureichend im Sinn des § 281 Abs 1 Z 5 StPO.«
  Gerechnet in `inDerHauptverhandlungVorgekommen` (eine Verlesungsfiktion ersetzt die tatsächliche Verlesung nicht).
* **OGH RS0111533** (`ECLI:AT:OGH0002:1998:RS0111533`, 14Os129/98; 13Os136/99; 13Os153/99; 15Os181/99; 14Os8/00; 14Os31/01; 12Os41/02; 13Os28/02; 14Os143/01; 14Os8/03; 13Os48/03; 15Os94/03; 13Os96/03; 13Os151/03; 14Os27/04; 14Os93/04; 11Os77/04; 12Os132/04; 11Os132/04; 12Os59/05a; 14Os19/05h; 11Os36/05m; 12Os14/06k; 12Os20/06t; 12Os23/09p; 15Os103/09z; 13Os97/09b; 13Os36/10h; 15Os4/11v; 13Os52/11p; 11Os120/11y; 11Os125/12k; 13Os76/12v; 14Os79/12t; 15Os1/13f; 15Os52/13f; 11Os31/14i; 14Os27/14y; 11Os84/14h; 15Os88/16d; 17Os27/16y; 15Os4/18d; 11Os51/18m; 15Os39/19b; 15Os90/20d; 11Os74/20x; 15Os38/22k; 12Os148/23s; 15Os82/24h; 15Os52/25y (15Os53/25w; 15Os54/25t); 15Os78/25x; 15Os154/25y; 13Os48/26x; 2026-09-23; zu § 252): »Haben beide Teile auf die tatsächliche Verlesung beziehungsweise Vorführung von in § 252 Abs 1 beziehungsweise Abs 2 StPO bezeichneten Schriftstücken beziehungsweise Aufzeichnungen verzichtet, ist die Art, wie ein solches Beweismittel in der Hauptverhandlung vorgekommen ist (§ 258 Abs 1 erster Satz StPO), einer nachträglichen Kritik aus § 281 Abs 1 Z 5 StPO entzogen.«
  Gerechnet in `ruegeWegenArtDesVorkommens` (notwendige Bedingung der Rüge: die Behauptung, dass auf die tatsächliche Verlesung nicht verzichtet wurde).
* **OGH RS0098139** (`ECLI:AT:OGH0002:1987:RS0098139`, 15Os82/87; 13Os34/01; 15Os86/02; 13Os110/02; 12Os61/03; 15Os11/04; 14Os129/05k; 11Os104/04; 11Os75/17i; 11Os44/20k; 13Os127/23k; 11Os7/25a; 14Os66/25z (14Os67/25x); 12Os93/26g; 2026-09-15; zu § 252): »Aufgabe eines Privatgutachtens ist nur, dem Angeklagten oder seinem Verteidiger eine über ihr eigenes Wissen und Können hinausgehende Information zu verschaffen und es ihnen dadurch leichter zu ermöglichen, sachdienliche Anträge an das Gericht oder entsprechende Fragen an den gerichtlich bestellten Sachverständigen zu stellen. Wird aber ein Privatgutachten in Verkennung dieses Zwecks vom Gericht in der Hauptverhandlung verlesen, dann wird es zum Gegenstand des Beweisverfahrens; sein Inhalt ist somit diesfalls nach § 258 Abs 2 StPO auf Glaubwürdigkeit und Beweiskraft zu prüfen.«
  Gerechnet in `privatgutachtenWirdBeweisgegenstand` (ein vom Gericht verlesenes Privatgutachten wird zum Gegenstand des Beweisverfahrens).
* **OGH RS0122829** (`ECLI:AT:OGH0002:2007:RS0122829`, 15Os57/07g; 2007-08-08; zu § 246): »Aus einem Erhebungsverbot folgt zwar keineswegs zwingend ein Verwertungsverbot. Die Frage, ob mit einem Erhebungsverbot ein Verwertungsverbot einhergeht, ist vielmehr für jedes einzelne Erhebungsverbot eigens zu beantworten. Mit dem Beweiserhebungsverbot des §252 Abs1 StPO geht ein Beweisverwertungsverbot einher.«
  Gerechnet in `verwertbarNachAbs1` (mit dem Beweiserhebungsverbot des § 252 Abs 1 geht ein Verwertungsverbot einher).
* **OGH RS0122830** (`ECLI:AT:OGH0002:2007:RS0122830`, 15Os57/07g; 2007-08-08; zu § 246): »Beweisverwertungsverbote untersagen die Verwertung eines Beweismittels oder eines bestimmten Sachverhalts (wie Inanspruchnahme eines Aussageverweigerungsrechts) bei der Beweiswürdigung. Bei der Urteilsfindung hat das Gericht so vorzugehen, als wäre das betreffende Beweismaterial nicht vorhanden. Dies gilt auch dann, wenn das Beweismittel in der Hauptverhandlung vorgekommen ist.«
  Gerechnet in `verwertbarNachAbs1` (das Verwertungsverbot gilt auch dann, wenn das Beweismittel in der Hauptverhandlung vorgekommen ist; bei der Urteilsfindung ist so vorzugehen, als wäre es nicht vorhanden).

Gelesen und nicht übernommen:
* RS0097292 (OGH, zu § 252): Der Rechtssatz besteht nur aus dem Titel ‚Über das Wesen des Sachverständigengutachtens und die Bedeutung von Privatgutachten‘ ohne Inhalt.
* RS0117928 (OGH, zu § 252): In `StPO.AusbleibenZeugenHauptverhandlung.abweisungOhneSanktion` (zu § 242) gerechnet.
* RS0127314 (OGH, zu § 247a): Die Möglichkeit der Videovernehmung nach § 247a Abs 2 ändert nichts an der Verlesungszulässigkeit nach Abs 1 Z 1; das Modell führt die Videomöglichkeit deshalb nicht als Eingabe von `z1Grund` (ein wirkungsloser Parameter wäre nur ein Satz ohne Prüfwert); der andere Teil des Rechtssatzes steht in `StPO.ZeugenvernehmungHauptverhandlung.videokonferenzBegehrtUnterstellt`.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nur in den folgenden Fällen‘ in Abs 1 Satz 1:** Das Modell liest den Satz als notwendige Bedingung: Trifft keine der Ziffern zu, ist die Verlesung ‚ausgeschlossen‘; trifft eine zu, ist sie möglich. Bei den Schriftstücken des Abs 2 sagt Abs 1 nichts.
* **‚Die für die Sache von Bedeutung sind‘ in Abs 2:** Ob der Nebensatz alle drei Gruppen (Amtsvermerke und Befunde, frühere Straferkenntnisse, Urkunden anderer Art) oder nur die Urkunden anderer Art betrifft, sagt der Text nicht; das Modell nimmt die Lesart als Eingabe (`vorlesungPflicht`).
* **‚Beteiligten des Verfahrens‘ in Abs 2a:** Das Modell liest die Zustimmung als Zustimmung aller Beteiligten; es rechnet die Eingabe ‚alle stimmen zu‘.
* **‚Staatsanwaltschaft und Angeklagte‘ in Z 2a:** Beide mussten Gelegenheit haben, sich an der gerichtlichen Vernehmung zu beteiligen (Brücke `StPO.KontradiktorischeVernehmung.beteiligungsGelegenheit`).
* **‚Füglich nicht bewerkstelligt werden konnte‘ in Z 1:** Das ist eine Wertung der Eingabe; die Rechtsprechung (RS0098248, RS0099579) liefert Fälle.
* **‚Die Vernommenen‘ und ‚Mitbeschuldigte‘ in Abs 1:** Das Modell rechnet nur die Gegenstände des Satzes 1 in der aufgezählten Gliederung (`Schriftstueck`), nicht den persönlichen Rang der Vernommenen.

## Befunde

* **Verlesung nach Abs 1 (`verlesung_beispiele_252`, `z1_beispiele_252`):** Protokolle, Vermerke, Gutachten und Aufnahmen dürfen nur bei Tod, unbekanntem Aufenthalt (nach erfolgloser Ausforschung), Hindernis, Abweichung, berechtigter Verweigerung mit Beteiligungsgelegenheit, unberechtigter Verweigerung oder Einverständnis verlesen werden; sonst Nichtigkeit und Verwertungsverbot.
* **Abs 2 bis 4 (`vorlesung_beispiele_252`, `vortrag_beispiele_252`, `umgehung_beispiele_252`):** Die übrigen Schriftstücke sind vorzulesen, anstelle der Vorlesung kann bei Zustimmung vorgetragen werden; danach ist der Angeklagte zu befragen; Umgehung macht nichtig.
* **Rechtsprechung (`rechtsprechung_beispiele_252`):** Die Verlesungsfiktion genügt nicht; die Zustimmung zum Vortrag ist ein Einverständnis; das Privatgutachten wird durch die Verlesung zum Beweisgegenstand.

**Annahmen:** Alle Wertungen und Lesarten sind Eingaben; die Voreinstellung ist ‚offen‘.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 36 Mutanten, 35 gültig, 26 getötet, 9 überlebt, 1 ungültig. Die 9 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` (in `rechtshilfeNichtZuErlangen`, `auslandsaufenthaltRechtfertigtVerlesung`, `z1Grund`, `z2aGrund`, `z3Grund`, `einverstaendnis`, `z4Grund`, `verlesungNachAbs1`, `vortragStattVorlesung`); sie sind gleichwertig (Kleene-Logik, kommutativ und assoziativ, auch mit ‚offen‘). Jeder Satz hat einen brechenden Mutanten.

## Nicht modelliert

Nicht gerechnet: die Beweiswürdigung nach § 258, die Rechtsmittelfragen im Einzelnen (Z 3 und Z 5 des § 281) und die Einzelheiten des Wesens des Sachverständigengutachtens (RS0097292, ohne Inhalt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 252 StPO, OGH RS0101349, RS0098248, RS0099579, RS0127712, RS0121833, RS0098130, RS0111533, RS0098139, RS0122829, RS0122830 | `verlesung_beispiele_252`, `z1_beispiele_252`, `vorlesung_beispiele_252`, `vortrag_beispiele_252`, `umgehung_beispiele_252`, `rechtsprechung_beispiele_252`

namespace AustrianLawLean.StPO.VerlesungProtokolle

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen (nachLesart)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Verlesung nur in bestimmten Fällen -/

/-- Die Schriftstücke und Aufnahmen des § 252: die fünf Gruppen des Abs 1 Satz 1 und die drei Gruppen des Abs 2. -/
inductive Schriftstueck where
  | protokollUeberVernehmungVonMitbeschuldigtenOderZeugen
  | protokollUeberAufnahmeVonBeweisen
  | amtsvermerkMitAussagen
  | gutachtenVonSachverstaendigen
  | tonOderBildaufnahmeUeberVernehmung
  | amtsvermerkUeberAugenscheinOderBefund
  | fruehereStraferkenntnisse
  | urkundeAndererArt
  deriving DecidableEq, Repr

/-- Gehört das Schriftstück zu den Gegenständen des Abs 1 Satz 1? -/
def gehoertZuAbs1 : Schriftstueck → Bool
  | .protokollUeberVernehmungVonMitbeschuldigtenOderZeugen | .protokollUeberAufnahmeVonBeweisen | .amtsvermerkMitAussagen
  | .gutachtenVonSachverstaendigen | .tonOderBildaufnahmeUeberVernehmung => true
  | _ => false

/-- Rechtsprechung (RS0099579) zu Abs 1 Z 1: Wird einem rechtzeitig an die zuständige ausländische Behörde gerichteten Rechtshilfeersuchen trotz mehrmaliger Urgenzen ohne Begründung nicht entsprochen, kann das Gericht davon ausgehen, dass die erbetene Rechtshilfe nicht zu erlangen und die Beweiserhebung nicht durchführbar ist: Das Gericht kann davon ausgehen (`besteht`), wenn alle drei Umstände vorliegen (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 252 Abs 1 Z 1. -/
def rechtshilfeNichtZuErlangen (rechtzeitigGestellt mehrmalsUrgiert ohneBegruendungNichtEntsprochen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und rechtzeitigGestellt (Wertung.und mehrmalsUrgiert ohneBegruendungNichtEntsprochen))

/-- Rechtsprechung (RS0098248) zu Abs 1 Z 1: Ist bescheinigt, dass sich ein Zeuge, dessen Vorführung nicht bewerkstelligt werden konnte, im Ausland mit unbekanntem Wohnort aufhält, ist regelmäßig die Verlesung seiner im Vorverfahren gemachten Angaben gerechtfertigt: Das Erscheinen konnte nicht bewerkstelligt werden (`ja`), wenn Bescheinigung und Nichtbewerkstelligung vorliegen und kein Ausnahmefall von der Regel besteht (‚regelmäßig‘).
    * Rechtsprechung zu § 252 Abs 1 Z 1. -/
def auslandsaufenthaltRechtfertigtVerlesung (bescheinigtImAuslandMitUnbekanntemWohnort vorfuehrungNichtBewerkstelligt ausnahmeVonDerRegel : Wertung) : Wertung :=
  Wertung.und (Wertung.und bescheinigtImAuslandMitUnbekanntemWohnort vorfuehrungNichtBewerkstelligt) (Wertung.nicht ausnahmeVonDerRegel)

/-- § 252 Abs 1 Z 1 mit RS0101349: Verlesung, wenn die Vernommenen in der Zwischenzeit gestorben sind; wenn ihr Aufenthalt unbekannt oder ihr persönliches Erscheinen wegen ihres Alters, wegen Krankheit oder Gebrechlichkeit oder wegen entfernten Aufenthaltes oder aus anderen erheblichen Gründen füglich nicht bewerkstelligt werden konnte. Beim unbekannten Aufenthalt setzt die Verlesung voraus, dass zumindest die Ausforschung durch die Sicherheitsbehörden versucht wurde und ohne positives Ergebnis blieb (notwendige Bedingung des Grundes ‚Aufenthalt unbekannt‘). Der Fall liegt vor (`ja`), wenn einer der Gründe gegeben ist.
    * @key p252/abs1/z1 -/
def z1Grund (gestorben aufenthaltUnbekannt ausforschungErfolglosVersucht erscheinenNichtBewerkstelligt : Wertung) : Wertung :=
  Wertung.oder gestorben (Wertung.oder (Wertung.und aufenthaltUnbekannt ausforschungErfolglosVersucht) erscheinenNichtBewerkstelligt)

/-- § 252 Abs 1 Z 2: Verlesung, wenn die in der Hauptverhandlung Vernommenen in wesentlichen Punkten von ihren früher abgelegten Aussagen abweichen (der Fall liegt vor, `ja`, bei Abweichung).
    * @key p252/abs1/z2 -/
def z2Grund (weichtInWesentlichenPunktenAb : Wertung) : Wertung := weichtInWesentlichenPunktenAb

/-- § 252 Abs 1 Z 2a: Verlesung, wenn Zeugen die Aussage berechtigt verweigern (§§ 156, 157 und 158) und die Staatsanwaltschaft und der Angeklagte Gelegenheit hatten, sich an einer gerichtlichen Vernehmung zu beteiligen (§§ 165, 247) (Brücke zu `StPO.KontradiktorischeVernehmung.beteiligungsGelegenheit`): Der Fall liegt vor (`ja`), wenn die Verweigerung berechtigt ist und beide Gelegenheit hatten.
    * @key p252/abs1/z2a -/
def z2aGrund (verweigerungBerechtigt staatsanwaltschaftHatteGelegenheit angeklagterHatteGelegenheit : Wertung) : Wertung :=
  Wertung.und verweigerungBerechtigt (Wertung.und staatsanwaltschaftHatteGelegenheit angeklagterHatteGelegenheit)

/-- § 252 Abs 1 Z 3: Verlesung, wenn Zeugen, ohne dazu berechtigt zu sein, oder wenn Mitangeklagte die Aussage verweigern (der Fall liegt vor, `ja`, bei einer der beiden Verweigerungen).
    * @key p252/abs1/z3 -/
def z3Grund (zeugeVerweigertOhneBerechtigung mitangeklagterVerweigert : Wertung) : Wertung :=
  Wertung.oder zeugeVerweigertOhneBerechtigung mitangeklagterVerweigert

/-- Rechtsprechung (RS0127712) zu Abs 1 Z 4 und Abs 2a: Die Zustimmung des Anklägers oder des Angeklagten zu einem Vortrag nach Abs 2a beinhaltet deren Einverständnis nach Abs 1 Z 4: Eine Partei ist einverstanden (`ja`), wenn sie der Vorlesung zugestimmt oder dem Vortrag zugestimmt hat.
    * Rechtsprechung zu § 252 Abs 1 Z 4. -/
def einverstaendnis (mitDerVorlesungEinverstanden zustimmungZumVortrag : Wertung) : Wertung :=
  Wertung.oder mitDerVorlesungEinverstanden zustimmungZumVortrag

/-- § 252 Abs 1 Z 4: Verlesung, wenn über die Vorlesung Ankläger und Angeklagter einverstanden sind (der Fall liegt vor, `ja`, wenn beide einverstanden sind).
    * @key p252/abs1/z4 -/
def z4Grund (anklaegerEinverstanden angeklagterEinverstanden : Wertung) : Wertung :=
  Wertung.und anklaegerEinverstanden angeklagterEinverstanden

/-- § 252 Abs 1 Satz 1: Protokolle über die Vernehmung von Mitbeschuldigten und Zeugen, Protokolle über die Aufnahme von Beweisen, Amtsvermerke und andere amtliche Schriftstücke, in denen Aussagen festgehalten worden sind, Gutachten von Sachverständigen sowie Ton- und Bildaufnahmen über die Vernehmung dürfen bei sonstiger Nichtigkeit nur in den folgenden Fällen verlesen oder vorgeführt werden: Trifft eine der Ziffern zu (`ja`), ist die Verlesung möglich (`besteht`); trifft keine zu, ist sie `ausgeschlossen` (‚nur‘); für die Schriftstücke des Abs 2 sagt Abs 1 nichts (`nichtGeregelt`).
    * @key p252/abs1/satz1 -/
def verlesungNachAbs1 (s : Schriftstueck) (z1 z2 z2a z3 z4 : Wertung) : Ausgang :=
  if gehoertZuAbs1 s then vonWertungAusloesend (Wertung.oder (Wertung.oder (Wertung.oder z1 z2) (Wertung.oder z2a z3)) z4) else .nichtGeregelt

/-- § 252 Abs 1 Satz 1 (‚bei sonstiger Nichtigkeit‘): Wurde ein Schriftstück des Abs 1 verlesen oder vorgeführt, obwohl kein Fall vorliegt (`ausgeschlossen`), besteht die Nichtigkeit (`besteht`); lag ein Fall vor, ist sie `nichtGeregelt`; wurde nichts verlesen, sagt der Satz nichts (`nichtGeregelt`).
    * @key p252/abs1/satz1 -/
def nichtigkeitWegenUnzulaessigerVerlesung (verlesenOderVorgefuehrt : Bool) (verlesungNachAbs1 : Ausgang) : Ausgang :=
  if verlesenOderVorgefuehrt then
    match verlesungNachAbs1 with
    | .ausgeschlossen => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  else .nichtGeregelt

/-- Rechtsprechung (RS0122829, RS0122830) zu Abs 1: Mit dem Beweiserhebungsverbot des § 252 Abs 1 geht ein Beweisverwertungsverbot einher; bei der Urteilsfindung ist so vorzugehen, als wäre das Beweismaterial nicht vorhanden, auch wenn es in der Hauptverhandlung vorgekommen ist: War die Verlesung nach Abs 1 `ausgeschlossen`, ist die Verwertung `ausgeschlossen`; sonst sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 252 Abs 1. -/
def verwertbarNachAbs1 (verlesungNachAbs1 : Ausgang) : Ausgang :=
  if verlesungNachAbs1 = .ausgeschlossen then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu Abs 1. -/
theorem verlesung_beispiele_252 :
    verlesungNachAbs1 .protokollUeberVernehmungVonMitbeschuldigtenOderZeugen .ja .nein .nein .nein .nein = .besteht ∧
    verlesungNachAbs1 .gutachtenVonSachverstaendigen .nein .ja .nein .nein .nein = .besteht ∧
    verlesungNachAbs1 .tonOderBildaufnahmeUeberVernehmung .nein .nein .ja .nein .nein = .besteht ∧
    verlesungNachAbs1 .amtsvermerkMitAussagen .nein .nein .nein .ja .nein = .besteht ∧
    verlesungNachAbs1 .protokollUeberAufnahmeVonBeweisen .nein .nein .nein .nein .ja = .besteht ∧
    verlesungNachAbs1 .protokollUeberVernehmungVonMitbeschuldigtenOderZeugen .nein .nein .nein .nein .nein = .ausgeschlossen ∧
    verlesungNachAbs1 .gutachtenVonSachverstaendigen .nein .nein .nein .nein .offen = .offen ∧
    verlesungNachAbs1 .urkundeAndererArt .ja .ja .ja .ja .ja = .nichtGeregelt ∧
    verlesungNachAbs1 .fruehereStraferkenntnisse .nein .nein .nein .nein .nein = .nichtGeregelt ∧
    nichtigkeitWegenUnzulaessigerVerlesung true .ausgeschlossen = .besteht ∧ nichtigkeitWegenUnzulaessigerVerlesung true .besteht = .nichtGeregelt ∧
    nichtigkeitWegenUnzulaessigerVerlesung true .offen = .offen ∧ nichtigkeitWegenUnzulaessigerVerlesung false .ausgeschlossen = .nichtGeregelt ∧
    verwertbarNachAbs1 .ausgeschlossen = .ausgeschlossen ∧ verwertbarNachAbs1 .besteht = .nichtGeregelt ∧ verwertbarNachAbs1 .offen = .nichtGeregelt := by
  decide

/-- Beispiele zu den Ziffern des Abs 1 und den Rechtssätzen zu Z 1. -/
theorem z1_beispiele_252 :
    z1Grund .ja .nein .nein .nein = .ja ∧ z1Grund .nein .ja .ja .nein = .ja ∧ z1Grund .nein .ja .nein .nein = .nein ∧
    z1Grund .nein .nein .nein .ja = .ja ∧ z1Grund .nein .ja .offen .nein = .offen ∧
    z2Grund .ja = .ja ∧ z2Grund .nein = .nein ∧
    z2aGrund .ja .ja .ja = .ja ∧ z2aGrund .ja .ja .nein = .nein ∧ z2aGrund .ja .nein .ja = .nein ∧ z2aGrund .nein .ja .ja = .nein ∧
    z3Grund .ja .nein = .ja ∧ z3Grund .nein .ja = .ja ∧ z3Grund .nein .nein = .nein ∧
    z4Grund .ja .ja = .ja ∧ z4Grund .ja .nein = .nein ∧ z4Grund .nein .ja = .nein ∧
    einverstaendnis .ja .nein = .ja ∧ einverstaendnis .nein .ja = .ja ∧ einverstaendnis .nein .nein = .nein ∧
    z4Grund (einverstaendnis .nein .ja) (einverstaendnis .ja .nein) = .ja ∧
    rechtshilfeNichtZuErlangen .ja .ja .ja = .besteht ∧ rechtshilfeNichtZuErlangen .ja .nein .ja = .nichtGeregelt ∧
    rechtshilfeNichtZuErlangen .ja .ja .offen = .offen ∧
    auslandsaufenthaltRechtfertigtVerlesung .ja .ja .nein = .ja ∧ auslandsaufenthaltRechtfertigtVerlesung .ja .ja .ja = .nein ∧
    auslandsaufenthaltRechtfertigtVerlesung .nein .ja .nein = .nein ∧ auslandsaufenthaltRechtfertigtVerlesung .ja .nein .nein = .nein ∧
    z1Grund .nein .nein .nein (auslandsaufenthaltRechtfertigtVerlesung .ja .ja .nein) = .ja ∧
    KontradiktorischeVernehmung.beteiligungsGelegenheit .staatsanwaltschaft = .besteht ∧ KontradiktorischeVernehmung.beteiligungsGelegenheit .beschuldigter = .besteht := by
  decide

/-! ## Abs 2 bis 4: Vorlesung, Vortrag, Befragung, Umgehung -/

/-- § 252 Abs 2: Amtsvermerke über einen Augenschein (§ 149 Abs 2) und Befunde, gegen den Angeklagten früher ergangene Straferkenntnisse sowie Urkunden und Schriftstücke anderer Art, die für die Sache von Bedeutung sind, müssen vorgelesen werden: Die Pflicht besteht (`besteht`) für Urkunden anderer Art, wenn sie von Bedeutung sind (hinreichende Bedingung); für Amtsvermerke und Straferkenntnisse hängt sie von der Lesart ab, ob der Nebensatz auch sie betrifft (Lesart `ja`: auch sie, dann hinreichende Bedingung; `nein`: ohne Bedingung `besteht`). Für die Schriftstücke des Abs 1 sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p252/abs2 -/
def vorlesungPflicht (s : Schriftstueck) (fuerDieSacheVonBedeutung nebensatzBetrifftAlleGruppen : Wertung) : Ausgang :=
  match s with
  | .urkundeAndererArt => vonWertungHinreichend fuerDieSacheVonBedeutung
  | .amtsvermerkUeberAugenscheinOderBefund | .fruehereStraferkenntnisse =>
      nachLesart (vonWertungHinreichend fuerDieSacheVonBedeutung) .besteht nebensatzBetrifftAlleGruppen
  | _ => .nichtGeregelt

/-- § 252 Abs 2a: Anstelle der Vorlesung oder Vorführung (Abs 1 und 2) kann der Vorsitzende den erheblichen Inhalt der Aktenstücke vortragen, soweit die Beteiligten des Verfahrens zustimmen und die Aktenstücke sowohl allen Mitgliedern des Schöffengerichts als auch den Beteiligten zugänglich sind: Der Vortrag ist möglich (`besteht`), wenn alle Beteiligten zustimmen und die Aktenstücke zugänglich sind; fehlt eines (`nein`), ist er `ausgeschlossen` (‚soweit‘).
    * @key p252/abs2a -/
def vortragStattVorlesung (alleBeteiligtenStimmenZu aktenstueckeFuerAlleZugaenglich : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.und alleBeteiligtenStimmenZu aktenstueckeFuerAlleZugaenglich)

/-- Wie ein Aktenstück zur Kenntnis des Gerichts gebracht wurde. -/
inductive Vorbringensart where
  | verlesungOderVorfuehrung
  | vortragNachAbs2a
  | verlesungsfiktion
  | nichtsDergleichen
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0121833, RS0098130) zu Abs 2 und 2a: Bei Unterlassen des von Abs 2a verlangten Vortrags sind Aktenbestandteile nicht im Sinn des § 258 Abs 1 in der Hauptverhandlung vorgekommen; die bloße Kenntnis der Parteien genügt nicht; eine bloße Verlesungsfiktion ersetzt die tatsächliche Verlesung nicht: Verlesung oder Vorführung bringt den Inhalt in die Hauptverhandlung (`besteht`), der Vortrag nach Abs 2a, wenn er zulässig ist (Ergebnis von `vortragStattVorlesung`); die Fiktion und das Unterlassen nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 252 Abs 2 und 2a. -/
def inDerHauptverhandlungVorgekommen (a : Vorbringensart) (vortragZulaessig : Ausgang) : Ausgang :=
  match a with
  | .verlesungOderVorfuehrung => .besteht
  | .vortragNachAbs2a => vortragZulaessig
  | .verlesungsfiktion | .nichtsDergleichen => .ausgeschlossen

/-- Rechtsprechung (RS0111533) zu Abs 1 und 2: Haben beide Teile auf die tatsächliche Verlesung oder Vorführung verzichtet, ist die Art, wie ein solches Beweismittel in der Hauptverhandlung vorgekommen ist, einer nachträglichen Kritik aus Z 5 entzogen; eine Mängelrüge verlangt die Behauptung, dass auf die tatsächliche Verlesung nicht verzichtet wurde (notwendige Bedingung: ‚nicht verzichtet‘ ist `nein` bei Verzicht, dann `ausgeschlossen`; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 252 Abs 1 und 2. -/
def ruegeWegenArtDesVorkommens (beideTeileHabenAufVerlesungVerzichtet : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.nicht beideTeileHabenAufVerlesungVerzichtet)

/-- Rechtsprechung (RS0098139) zu Abs 1: Wird ein Privatgutachten in Verkennung seines Zwecks vom Gericht in der Hauptverhandlung verlesen, wird es zum Gegenstand des Beweisverfahrens, und sein Inhalt ist nach § 258 Abs 2 auf Glaubwürdigkeit und Beweiskraft zu prüfen (`besteht`, wenn es verlesen wurde); sonst `nichtGeregelt`. Brücke zu `StPO.BeweisverfahrenHauptverhandlung` (Privatgutachter, RS0118421).
    * Rechtsprechung zu § 252 Abs 1. -/
def privatgutachtenWirdBeweisgegenstand (privatgutachtenVomGerichtVerlesen : Bool) : Ausgang :=
  if privatgutachtenVomGerichtVerlesen then .besteht else .nichtGeregelt

/-- § 252 Abs 3 Satz 1: Nach jeder Vorlesung und jedem Vortrag (Abs 2a) ist der Angeklagte zu befragen, ob er darüber etwas zu bemerken habe (Pflicht `besteht`, wenn vorgelesen oder vorgetragen wurde; sonst `nichtGeregelt`).
    * @key p252/abs3/satz1 -/
def befragungDesAngeklagten (vorgelesenOderVorgetragen : Bool) : Ausgang :=
  if vorgelesenOderVorgetragen then .besteht else .nichtGeregelt

/-- § 252 Abs 3 Satz 2: Der Angeklagte kann dabei auch auf andere Teile der vorgetragenen Aktenstücke eingehen und die Vorlesung dieser oder anderer Aktenstücke verlangen, die für die Sache von Bedeutung sind: Das Recht besteht (`besteht`), wenn die Aktenstücke für die Sache von Bedeutung sind (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p252/abs3/satz2 -/
def weitereVorlesungVerlangen (fuerDieSacheVonBedeutung : Wertung) : Ausgang :=
  vonWertungHinreichend fuerDieSacheVonBedeutung

/-- § 252 Abs 4: Die Bestimmungen des Abs 1 dürfen bei sonstiger Nichtigkeit nicht umgangen werden: Wird Abs 1 umgangen (`ja`), besteht die Nichtigkeit (`besteht`, hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p252/abs4 -/
def nichtigkeitWegenUmgehung (umgehtAbs1 : Wertung) : Ausgang :=
  vonWertungHinreichend umgehtAbs1

/-- Beispiele zu Abs 2 und 2a. -/
theorem vorlesung_beispiele_252 :
    vorlesungPflicht .urkundeAndererArt .ja .nein = .besteht ∧ vorlesungPflicht .urkundeAndererArt .nein .nein = .nichtGeregelt ∧
    vorlesungPflicht .urkundeAndererArt .offen .ja = .offen ∧
    vorlesungPflicht .fruehereStraferkenntnisse .nein .nein = .besteht ∧ vorlesungPflicht .fruehereStraferkenntnisse .nein .ja = .nichtGeregelt ∧
    vorlesungPflicht .amtsvermerkUeberAugenscheinOderBefund .ja .ja = .besteht ∧ vorlesungPflicht .amtsvermerkUeberAugenscheinOderBefund .nein .offen = .offen ∧
    vorlesungPflicht .fruehereStraferkenntnisse .ja .offen = .besteht ∧
    vorlesungPflicht .gutachtenVonSachverstaendigen .ja .nein = .nichtGeregelt ∧
    weitereVorlesungVerlangen .ja = .besteht ∧ weitereVorlesungVerlangen .nein = .nichtGeregelt ∧ weitereVorlesungVerlangen .offen = .offen ∧
    befragungDesAngeklagten true = .besteht ∧ befragungDesAngeklagten false = .nichtGeregelt := by
  decide

/-- Beispiele zum Vortrag nach Abs 2a und zu den Rechtssätzen dazu. -/
theorem vortrag_beispiele_252 :
    vortragStattVorlesung .ja .ja = .besteht ∧ vortragStattVorlesung .ja .nein = .ausgeschlossen ∧ vortragStattVorlesung .nein .ja = .ausgeschlossen ∧
    vortragStattVorlesung .ja .offen = .offen ∧
    inDerHauptverhandlungVorgekommen .verlesungOderVorfuehrung .ausgeschlossen = .besteht ∧
    inDerHauptverhandlungVorgekommen .vortragNachAbs2a (vortragStattVorlesung .ja .ja) = .besteht ∧
    inDerHauptverhandlungVorgekommen .vortragNachAbs2a (vortragStattVorlesung .nein .ja) = .ausgeschlossen ∧
    inDerHauptverhandlungVorgekommen .verlesungsfiktion .besteht = .ausgeschlossen ∧ inDerHauptverhandlungVorgekommen .nichtsDergleichen .besteht = .ausgeschlossen := by
  decide

/-- Beispiele zum Umgehungsverbot und zu den Rechtssätzen zu Abs 1 und 2. -/
theorem umgehung_beispiele_252 :
    nichtigkeitWegenUmgehung .ja = .besteht ∧ nichtigkeitWegenUmgehung .nein = .nichtGeregelt ∧ nichtigkeitWegenUmgehung .offen = .offen ∧
    ruegeWegenArtDesVorkommens .ja = .ausgeschlossen ∧ ruegeWegenArtDesVorkommens .nein = .nichtGeregelt ∧ ruegeWegenArtDesVorkommens .offen = .offen ∧
    privatgutachtenWirdBeweisgegenstand true = .besteht ∧ privatgutachtenWirdBeweisgegenstand false = .nichtGeregelt := by
  decide

/-- Brücke Verlesung und Verwertung: Eine unzulässige Verlesung macht nichtig und das Beweismittel unverwertbar; eine zulässige tut weder das eine noch das andere. -/
theorem rechtsprechung_beispiele_252 :
    nichtigkeitWegenUnzulaessigerVerlesung true (verlesungNachAbs1 .gutachtenVonSachverstaendigen .nein .nein .nein .nein .nein) = .besteht ∧
    verwertbarNachAbs1 (verlesungNachAbs1 .gutachtenVonSachverstaendigen .nein .nein .nein .nein .nein) = .ausgeschlossen ∧
    nichtigkeitWegenUnzulaessigerVerlesung true (verlesungNachAbs1 .gutachtenVonSachverstaendigen .nein .nein .nein .nein .ja) = .nichtGeregelt ∧
    verwertbarNachAbs1 (verlesungNachAbs1 .gutachtenVonSachverstaendigen .nein .nein .nein .nein .ja) = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerlesungProtokolle
