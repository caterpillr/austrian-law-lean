import AustrianLawLean.StPO.UebergangNovellen
import AustrianLawLean.StGB.AnmerkungsartikelUebergang

/-!
# Übergangsartikel der Strafprozessordnung (Art. 4, 6, 7 aus neun Bundesgesetzen)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): Art. 4 (`NOR12160287`) aus BGBl. Nr. 526/1993, Art. 6 (`NOR12160233`) aus BGBl. Nr. 556/1985, Art. 7 (`NOR40023215`) aus BGBl. I Nr. 105/1997, Art. 7 (`NOR12161816`) aus BGBl. I Nr. 55/1999, Art. 7 (`NOR40050447`) aus BGBl. I Nr. 15/2004, Art. 6 (`NOR40077316`) aus BGBl. I Nr. 56/2006, Art. 6 (`NOR40093926`) aus BGBl. I Nr. 93/2007, Art. 7 (`NOR40093947`) aus BGBl. I Nr. 109/2007, Art. 4 (`NOR40110153`) aus BGBl. I Nr. 98/2009.

Das Modul rechnet die Übergangsregeln der Artikel, die das RIS unter der StPO führt: **Art. 4 (1993)** (Haftfristen, Fristen, Zuständigkeit, Strafantrag beim Bezirksgericht, Verweisungen), **Art. 6 (1985)** (Verteidigerliste), **Art. 7 (1997)** (Inkrafttreten der besonderen Ermittlungsmaßnahmen, Maßnahmen vor Inkrafttreten), **Art. 7 (1999)** (IXa. Hauptstück, Strafverfügungen, Verfahrenshilfeverteidiger, Verweisungen) und **fünf gleich lautende Artikel** über das Urteil erster Instanz vor dem Inkrafttreten (`urteilErsterInstanz`, `urteilErsterInstanz98_2009`), die über die Regel der StGB-Module rechnen (`StGB.AnmerkungsartikelUebergang.uebergangsregel`). Die Ergebnisse nennen, welche Fassung gilt (`Anwendung`) oder was geregelt ist (`Ausgang`). Die Verweisungsregeln stimmen mit § 515 überein (`StPO.KraftTreten.verweisAufNeue`).

Zitate:
* **Art. 4 StPO (BGBl. Nr. 526/1993):**
  * Art 4 Abs 1: „Dieses Bundesgesetz tritt mit 1. Jänner 1994 in Kraft, soweit im folgenden nichts anderes bestimmt wird.“
  * Art 4 Abs 2 Satz 1: „Änderungen der Voraussetzungen für die Erhebung von Rechtsmitteln und Rechtsbehelfen sowie der Zuständigkeit und des Verfahrens zur Entscheidung hierüber haben keinen Einfluß, wenn die betroffene Entscheidung des Gerichts vor dem 1. Jänner 1994 ergangen ist.“
  * Art 4 Abs 2 Satz 2: „Entscheidungen der Ratskammer und des Gerichtshofes zweiter Instanz auf Fortsetzung der Untersuchungshaft, die nach dem 31. Dezember 1993 auf Grund der vor dem 1. Jänner 1994 geltenden Rechtslage ergehen, lösen eine Haftfrist von zwei Monaten aus.“
  * Art 4 Abs 3 Satz 1: „Der neu gefaßte § 181 StPO (Haftfristen) ist auf Beschlüsse, mit denen vor dem 1. Jänner 1994 die Untersuchungshaft verhängt oder aufrechterhalten wurde, sofern sich der Beschuldigte an diesem Tag noch in Haft befindet, mit der Maßgabe anzuwenden, daß“
  * Art 4 Abs 3 Z 1: „das Inkrafttreten dieses Bundesgesetzes am 1. Jänner 1994 eine Haftfrist von 2 Monaten auslöst, die somit am 28. Februar 1994 endet;“
  * Art 4 Abs 3 Z 2: „ein Verzicht des Beschuldigten auf die Durchführung einer bevorstehenden Haftverhandlung jedenfalls zulässig ist, in welchem Fall der Beschluß über die Aufhebung oder Fortsetzung der Untersuchungshaft schriftlich ergehen kann.“
  * Art 4 Abs 4: „Bei Personen, die sich am 1. Jänner 1994 in Untersuchungshaft befinden, ist im Hinblick auf die Bestellung eines Verteidigers ohne Verzug im Sinne des neu gefaßten § 41 Abs. 3 und 4 StPO vorzugehen.“
  * Art 4 Abs 5 Satz 1: „Die neu gefaßten §§ 194 StPO und 35 Abs. 3 JGG (Höchstdauer der Untersuchungshaft) sind auch in Fällen anzuwenden, in denen die Untersuchungshaft vor dem 1. Jänner 1994 verhängt wurde.“
  * Art 4 Abs 5 Satz 2: „Beschlüsse des Gerichtshofes zweiter Instanz über eine Verlängerung der Höchstdauer der Untersuchungshaft nach den bisherigen §§ 193 Abs. 4 StPO und 35 Abs. 3 JGG verlieren ihre Wirksamkeit.“
  * Art 4 Abs 6: „Die neu gefaßten §§ 270 Abs. 1, 285 Abs. 1, 294 Abs. 2 und 467 Abs. 1 StPO (Fristen für die Ausfertigung des Urteils sowie die Ausführung der Nichtigkeitsbeschwerde und der Berufung) sind anzuwenden, wenn das betroffene Urteil nach dem 31. Dezember 1993 verkündet wird.“
  * Art 4 Abs 7: „Der neu gefaßte § 364 StPO (Wiedereinsetzung) ist anzuwenden, wenn die Versäumung nach dem 31. Dezember 1993 eingetreten ist.“
  * Art 4 Abs 8 Satz 1: „Die neu gefaßten §§ 8 Abs. 3 erster Satz, 9 Abs. 1 Z 1, 451, 454 und 455 StPO (Änderungen der sachlichen Zuständigkeit der Gerichte und des Strafantrags beim Bezirksgericht) treten mit 1. Oktober 1993, die neu gefaßten §§ 451 und 454 StPO (schriftlicher Strafantrag beim Bezirksgericht) treten jedoch in Strafverfahren wegen Vergehen, für die keine Freiheitsstrafe angedroht ist, deren Höchstmaß sechs Monate übersteigt, erst mit 1. April 1994 in Kraft.“
  * Art 4 Abs 8 Satz 2: „Die Änderungen der sachlichen Zuständigkeit haben auf vor dem 1. Oktober 1993 anhängige Strafverfahren keinen Einfluß.“
  * Art 4 Abs 8 Satz 3: „Ist jedoch vor dem 1. Oktober 1993 ein Strafantrag noch nicht eingebracht worden, so ist dieser beim nunmehr zuständigen Gericht einzubringen.“
  * Art 4 Abs 8 Satz 4: „Dieses Gericht ist auch zuständig, wenn nach dem 30. September 1993 ein Urteil infolge einer Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens oder infolge eines Einspruches aufgehoben wird.“
  * Art 4 Abs 9 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * Art 4 Abs 9 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
* **Art. 6 StPO (BGBl. Nr. 556/1985):**
  * Art 6 Abs 5: „Am 1. Jänner 1986 bestehende Eintragungen in die Verteidigerleiste … bleiben aufrecht.“
* **Art. 7 StPO (BGBl. I Nr. 105/1997):**
  * Art 7 Abs 1 Satz 1: „Der Art. I mit Ausnahme des § 149d Abs. 1 Z 3 und des VII.“
  * Art 7 Abs 1 Satz 2: „Abschnittes des XII.“
  * Art 7 Abs 1 Satz 3: „Hauptstückes der StPO und der darauf Bezug nehmenden Bestimmungen sowie die Art. II bis IV dieses Bundesgesetzes treten mit 1. Jänner 1998 in Kraft.“
  * Art 7 Abs 1 Satz 4: „Der VII.“
  * Art 7 Abs 1 Satz 5: „Abschnitt des XII.“
  * Art 7 Abs 1 Satz 6: „Hauptstückes der StPO und die darauf Bezug nehmenden Bestimmungen sowie der Art. VI dieses Bundesgesetzes treten mit 1. Oktober 1997, § 149d Abs. 1 Z 3 und die darauf Bezug nehmenden Bestimmungen mit 1. Juli 1998 in Kraft.“
  * Art 7 Abs 1a: „Der Art. I … in der Fassung des Bundesgesetzes BGBl. I Nr. 130/2001 tritt mit 1. Jänner 2002 in Kraft.“
  * Art 7 Abs 2: „Im Zusammenhang mit Art. I, V und VI dieses Bundesgesetzes können bereits von dem der Kundmachung folgenden Tag an organisatorische und personelle Maßnahmen getroffen sowie Durchführungsverordnungen erlassen werden; letztere dürfen aber erst mit dem Inkrafttreten dieses Bundesgesetzes in Wirksamkeit gesetzt werden.“
  * Art 7 Abs 3: „Spätestens sechs Monate vor dem Außerkrafttreten nach Abs. 1 haben der Bundesminister für Inneres und der Bundesminister für Justiz dem Nationalrat einen Bericht über die Erfahrungen mit der Anwendung, Durchführung und Kontrolle der besonderen Ermittlungsmaßnahmen vorzulegen.“
  * Art 7 Abs 4: „Mit der Vollziehung der Art. I bis IV dieses Bundesgesetzes ist der Bundesminister für Justiz, mit der Vollziehung des Art. VI der Bundesminister für Inneres betraut.“
* **Art. 7 StPO (BGBl. I Nr. 55/1999):**
  * Art 7 Abs 1: „Die durch Art. I Z 1b, 4a bis 4d, 13, 13a, 18 und 21, Art. II Z 5, 6 lit. b und 10, Art. IV und Art. V Z 1 bis 5 geänderten Bestimmungen treten mit dem der Kundmachung folgenden Tag, die übrigen Bestimmungen dieses Bundesgesetzes mit 1. Jänner 2000 in Kraft.“
  * Art 7 Abs 2 Satz 1: „Die Bestimmungen des durch Art. I in die Strafprozeßordnung eingefügten IXa.“
  * Art 7 Abs 2 Satz 2: „Hauptstückes und die darauf bezogenen Bestimmungen dieses Bundesgesetzes sind in Strafsachen nicht anzuwenden, in denen vor dem 1. Jänner 2000 die Anklage rechtskräftig oder ein Antrag auf Bestrafung eingebracht wurde.“
  * Art 7 Abs 3 Satz 1: „Die §§ 364 Abs. 2 Z 2 und 460 bis 462 der Strafprozeßordnung sind auf Strafverfügungen, die vor dem Außerkrafttreten oder der Änderung dieser Bestimmungen durch Art. I dieses Bundesgesetzes erlassen werden, weiterhin anzuwenden.“
  * Art 7 Abs 3 Satz 2: „§ 393 Abs. 1a der Strafprozeßordnung ist nur dann anzuwenden, wenn ein Verfahrenshilfeverteidiger nach Inkrafttreten des § 41 Abs. 2 in der Fassung des Art. I dieses Bundesgesetzes bestellt wurde.“
  * Art 7 Abs 4 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * Art 7 Abs 4 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
  * Art 7 Abs 5: „Mit der Vollziehung des Art. VI dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“
* **Art. 7 StPO (BGBl. I Nr. 15/2004):**
  * Art 7 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 7 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 6 StPO (BGBl. I Nr. 56/2006):**
  * Art 6 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 6 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruchs ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 6 StPO (BGBl. I Nr. 93/2007):**
  * Art 6 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 6 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruchs ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 7 StPO (BGBl. I Nr. 109/2007):**
  * Art 7 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 7 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 4 StPO (BGBl. I Nr. 98/2009):**
  * Art 4 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil erster Instanz gefällt worden ist.“
  * Art 4 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruchs ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Übergangsartikel (das RIS führt Rechtsprechung dazu nicht unter ‚StPO Art. …‘, eine solche Abfrage ergäbe 0 Treffer, was nicht ‚keine Rechtsprechung‘ heißt; zu suchen wäre unter den Änderungsgesetzen). Aus anderen Modulen übernommen: Art. 4 Abs 8 Satz 4 stützt sich bei der Berufung gegen die Strafe auf RS0096515 (Strafberufung hebt das Urteil nicht auf), wie es `StGB.UebergangStammfassung` führt. Nicht abgefragt: VwGH und VfGH.

## Spannungen

## Befunde

* **Art. 4 (1993) (`art4_1993_beispiele`, `art4_abs8_abs9_beispiele`):** Die Rechnungen verwenden nur die Ordnung der Tage (`Datum.lt`, `Datum.le`), nicht die Kalenderarithmetik, die erst ab dem Jahr 2000 gilt. Die Haftfrist von zwei Monaten rechnet `Datum.plusMonate` (reine Monatsrechnung, auch vor 2000 richtig); für Abs 3 endet sie am 28. Februar 1994, dem Tag, den der Artikel selbst nennt (`haftfristNachAbs3`). Grenze: Die Verschiebung eines Fristendes wegen eines freien Tages (§ 84 Abs 1 Z 5) rechnet das Modul nicht, denn die Bausteine dafür zählen erst ab dem Jahr 2000; die Daten sind das rechnerische Ende.
* **Art. 6 (1985) (`verteidigerliste_beispiele`):** Von zehn Absätzen enthält nur Abs 5 eine Regel; die anderen führt das RIS als gegenstandslos.
* **Art. 7 (1997) (`art7_1997_beispiele`):** Die Teile haben je einen Beginn; Maßnahmen und Verordnungen vor dem Inkrafttreten stehen unter der Bedingung, dass das Inkrafttreten abgewartet wird.
* **Art. 7 (1999) (`art7_1999_beispiele`):** Das IXa. Hauptstück gilt nicht in Sachen, in denen vor dem 1. Jänner 2000 Anklage rechtskräftig oder Antrag auf Bestrafung eingebracht ist; § 393 Abs 1a ist ‚nur dann‘ anzuwenden, wenn der Verteidiger nach dem Inkrafttreten des § 41 Abs 2 bestellt wurde: eine notwendige Bedingung; dessen Beginn ist Lesart-Eingabe (`paragraph393Abs1a`).
* **Fünf Artikel (`urteil_erster_instanz_beispiele`):** Urteil in erster Instanz vor dem Inkrafttreten: Gesetz nicht anzuwenden; nach Aufhebung aus einem der genannten Gründe: im Sinne der §§ 1, 61 StGB; die Berufung gegen die Strafe hebt das Urteil nicht auf.
* **RIS-Anmerkungen:** In Art. 6 (1985) Abs 5 steht ‚Verteidigerleiste‘ mit der Anmerkung ‚richtig: Verteidigerliste‘.

**Annahmen:**

* ‚Vor dem 1. Jänner 1994‘ heißt: an einem Tag, der davor liegt; ‚nach dem 31. Dezember 1993‘: ab dem 1. Jänner 1994. ‚Nach dem 30. September 1993‘: ab dem 1. Oktober 1993.
* Das Inkrafttreten der Strafbestimmungen in den fünf Artikeln mit demselben Text nennen die Artikel nicht; es ist Eingabe.
* Art. 7 (1997) Abs 1: Die Sätze des RIS-Textes sind durch Abkürzungspunkte zerteilt (‚Der VII. Abschnitt des XII. Hauptstückes …‘); das Modell liest sie als zwei Aussagen über den Beginn je Teil.

## Mutationstest

`tools/mutiere.py`, `-j 2`, Endstand 21. 12. 2026 (nach dem Review): 150 Mutanten, 130 gültig, 130 getötet, 0 überlebt, 20 ungültig; kein Satz ohne brechenden Mutanten. Die Definitionen `verweisung1993`, `umlenkung1993`, `verweisung1999`, `umlenkung1999` und `urteilErsterInstanz` (reine Weiterleitungen) bekommen keinen gültigen Mutanten; dafür 7 Handmutanten aus dem ersten Paketlauf (auch `urteilErsterInstanz98_2009`), alle getötet. Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht modelliert:

* @nicht-modelliert art6@NOR12160233/abs1, art6@NOR12160233/abs2, art6@NOR12160233/abs3, art6@NOR12160233/abs4, art6@NOR12160233/abs6, art6@NOR12160233/abs7, art6@NOR12160233/abs8, art6@NOR12160233/abs9, art6@NOR12160233/abs10: Das RIS führt diese Absätze mit der Anmerkung ‚Gegenstandslos‘; es gibt keinen Regelungsgehalt.
* @nicht-modelliert art7@NOR40023215/abs3: Berichtspflicht der Bundesminister an den Nationalrat ‚spätestens sechs Monate vor dem Außerkrafttreten nach Abs. 1‘; ein Außerkrafttreten nennt Abs 1 nicht (Bezugspunkt im RIS-Text nicht vorhanden), und die Pflicht richtet sich an Organe.
* @nicht-modelliert art7@NOR40023215/abs4: Vollziehungsklausel (Art. I bis IV: Bundesminister für Justiz, Art. VI: Bundesminister für Inneres); Organisationsnorm ohne Zahl, Frist, Voraussetzung oder Ausnahme.
* @nicht-modelliert art7@NOR12161816/abs5: Vollziehungsklausel (Art. VI: Bundesminister für Justiz); Organisationsnorm.
* @nicht-modelliert art4@NOR40110153/abs1: RIS-Anmerkung ‚Inkrafttretensbestimmung zu Art. 1‘ statt eines Normtextes; das Inkrafttreten der Strafbestimmungen rechnet `StGB.AnmerkungsartikelUebergang.inkraft98_2009`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 4 BGBl. 526/1993, Art. 6 BGBl. 556/1985, Art. 7 BGBl. I 105/1997 und 55/1999, Art. 7/6/4 BGBl. I 15/2004, 56/2006, 93/2007, 109/2007, 98/2009 (Übergangsartikel) | `art4_1993_beispiele`, `art4_abs8_abs9_beispiele`, `verteidigerliste_beispiele`, `art7_1997_beispiele`, `art7_1999_beispiele`, `urteil_erster_instanz_beispiele`

namespace AustrianLawLean.StPO.UebergangArtikel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StGB.UebergangStammfassung (Rechtsmittelerfolg Vorgehen)
open AustrianLawLean.StPO.UebergangNovellen (Anwendung)

/-! ## Gemeinsame Rechnungen -/

/-- ‚Vor dem Stichtag‘: Geschah etwas vor dem Stichtag, bleibt die bisherige Fassung maßgebend (`bisherig`), sonst gilt die neue (`neu`). Verglichen wird nur mit `Datum.lt`, weil die Tage vor dem Jahr 2000 liegen. -/
def vorStichtagBisherig (stichtag anknuepfung : Datum) : Anwendung :=
  if Datum.lt anknuepfung stichtag then .bisherig else .neu

/-- ‚Nach dem Stichtag‘ (streng danach): Geschah etwas nach dem Stichtag, gilt die neue Fassung (`neu`); sonst sagt der Satz nichts (`nichtGeregelt`). -/
def neuNachStichtag (stichtag anknuepfung : Datum) : Anwendung :=
  if Datum.lt stichtag anknuepfung then .neu else .nichtGeregelt

/-! ## Art. 4 (BGBl. Nr. 526/1993): Haft, Fristen, Zuständigkeit -/

/-- Art 4 Abs 1: Das Bundesgesetz tritt am 1. Jänner 1994 in Kraft, soweit nichts anderes bestimmt wird.
    @key art4@NOR12160287/abs1 -/
def beginn1994 : Datum := ⟨1994, 1, 1⟩

/-- Art 4 Abs 2 Satz 1: Änderungen der Voraussetzungen von Rechtsmitteln und Rechtsbehelfen sowie der Zuständigkeit und des Verfahrens zur Entscheidung darüber haben keinen Einfluss, wenn die Entscheidung des Gerichts vor dem 1. Jänner 1994 ergangen ist (`bisherig`); sonst gilt das neue Recht (`neu`).
    @key art4@NOR12160287/abs2/satz1 -/
def rechtsmittelrechtNachEntscheidung (entscheidungAm : Datum) : Anwendung := vorStichtagBisherig beginn1994 entscheidungAm

/-- Die Haftfrist, die Art 4 Abs 2 Satz 2 und Abs 3 Z 1 auslösen: zwei Monate. -/
def haftfristMonate1993 : Nat := 2

/-- Art 4 Abs 2 Satz 2: Entscheidungen der Ratskammer und des Gerichtshofs zweiter Instanz auf Fortsetzung der Untersuchungshaft, die nach dem 31. Dezember 1993 auf Grund der früheren Rechtslage ergehen, lösen eine Haftfrist von zwei Monaten aus: Das Ergebnis ist das rechnerische Ende (`Datum.plusMonate`); eine Verschiebung wegen eines freien Tages rechnet das Modul nicht (siehe ‚Befunde‘). Sonst nichts Geregeltes (none).
    @key art4@NOR12160287/abs2/satz2 -/
def haftfristEndeNachFortsetzung (entscheidungAm : Datum) (aufGrundFrueherenRechts : Bool) : Option Datum :=
  if Datum.lt ⟨1993, 12, 31⟩ entscheidungAm && aufGrundFrueherenRechts then some (entscheidungAm.plusMonate haftfristMonate1993) else none

/-- Art 4 Abs 3 Satz 1 und Z 1: § 181 neu gilt für Beschlüsse, mit denen vor dem 1. Jänner 1994 die Untersuchungshaft verhängt oder aufrechterhalten wurde, wenn sich der Beschuldigte an diesem Tag noch in Haft befindet; das Inkrafttreten löst eine Haftfrist von zwei Monaten aus. Das Ergebnis ist deren letzter Tag, der Vortag des Tages, der zwei Monate nach dem 1. Jänner 1994 liegt (28. Februar 1994, wie der Artikel selbst sagt). Sonst nichts Geregeltes (none).
    @key art4@NOR12160287/abs3/satz1, art4@NOR12160287/abs3/z1 -/
def haftfristNachAbs3 (beschlussAm : Datum) (nochInHaftAm1Jaenner1994 : Bool) : Option Datum :=
  if Datum.lt beschlussAm beginn1994 && nochInHaftAm1Jaenner1994 then some (beginn1994.plusMonate haftfristMonate1993).vortag else none

/-- Art 4 Abs 3 Z 2: In diesen Fällen ist der Verzicht des Beschuldigten auf eine bevorstehende Haftverhandlung jedenfalls zulässig (`besteht`); der Beschluss kann dann schriftlich ergehen. Für andere Fälle sagt Z 2 nichts (`nichtGeregelt`).
    @key art4@NOR12160287/abs3/z2 -/
def verzichtAufHaftverhandlung (beschlussAm : Datum) (nochInHaftAm1Jaenner1994 : Bool) : Ausgang :=
  match haftfristNachAbs3 beschlussAm nochInHaftAm1Jaenner1994 with
  | some _ => .besteht
  | none => .nichtGeregelt

/-- Art 4 Abs 4: Bei Personen, die sich am 1. Jänner 1994 in Untersuchungshaft befinden, ist im Hinblick auf die Bestellung eines Verteidigers ohne Verzug im Sinne des neu gefassten § 41 Abs 3 und 4 vorzugehen (`besteht`).
    @key art4@NOR12160287/abs4 -/
def verteidigerOhneVerzug (inUntersuchungshaftAm1Jaenner1994 : Bool) : Ausgang :=
  if inUntersuchungshaftAm1Jaenner1994 then .besteht else .nichtGeregelt

/-- Art 4 Abs 5 Satz 1: Die neu gefassten §§ 194 StPO und 35 Abs 3 JGG (Höchstdauer der Untersuchungshaft) sind auch in Fällen anzuwenden, in denen die Untersuchungshaft vor dem 1. Jänner 1994 verhängt wurde (`besteht`); für spätere Haft folgt das aus dem Inkrafttreten (Abs 1), nicht aus diesem Satz (`nichtGeregelt`).
    @key art4@NOR12160287/abs5/satz1 -/
def hoechstdauerNeuAuchFuerFrueheHaft (haftVerhaengtAm : Datum) : Ausgang :=
  if Datum.lt haftVerhaengtAm beginn1994 then .besteht else .nichtGeregelt

/-- Art 4 Abs 5 Satz 2: Beschlüsse des Gerichtshofs zweiter Instanz über eine Verlängerung der Höchstdauer nach den bisherigen §§ 193 Abs 4 StPO und 35 Abs 3 JGG verlieren ihre Wirksamkeit (`ausgeschlossen`: sie wirken nicht mehr); für andere Beschlüsse sagt der Satz nichts.
    @key art4@NOR12160287/abs5/satz2 -/
def verlaengerungsbeschlussWirksam (nachBisherigenParagraphen : Bool) : Ausgang :=
  if nachBisherigenParagraphen then .ausgeschlossen else .nichtGeregelt

/-- Art 4 Abs 6: Die neu gefassten Fristen für Urteilsausfertigung, Ausführung der Nichtigkeitsbeschwerde und Berufung sind anzuwenden, wenn das Urteil nach dem 31. Dezember 1993 verkündet wird.
    @key art4@NOR12160287/abs6 -/
def fristenNachVerkuendung (urteilVerkuendetAm : Datum) : Anwendung := neuNachStichtag ⟨1993, 12, 31⟩ urteilVerkuendetAm

/-- Art 4 Abs 7: Der neu gefasste § 364 (Wiedereinsetzung) ist anzuwenden, wenn die Versäumung nach dem 31. Dezember 1993 eingetreten ist.
    @key art4@NOR12160287/abs7 -/
def wiedereinsetzungNachVersaeumung (versaeumtAm : Datum) : Anwendung := neuNachStichtag ⟨1993, 12, 31⟩ versaeumtAm

/-- Beginn der geänderten sachlichen Zuständigkeit und des Strafantrags beim Bezirksgericht: 1. Oktober 1993. -/
def beginnZustaendigkeit1993 : Datum := ⟨1993, 10, 1⟩

/-- Beginn für schriftlichen Strafantrag bei Vergehen, für die keine Freiheitsstrafe über sechs Monate Höchstmaß angedroht ist: 1. April 1994. -/
def beginnSchriftlicherStrafantrag1994 : Datum := ⟨1994, 4, 1⟩

/-- Art 4 Abs 8 Satz 1: Die neu gefassten §§ 8 Abs 3, 9 Abs 1 Z 1, 451, 454 und 455 treten am 1. Oktober 1993 in Kraft, §§ 451 und 454 (schriftlicher Strafantrag beim Bezirksgericht) jedoch bei Vergehen, für die keine Freiheitsstrafe angedroht ist, deren Höchstmaß sechs Monate übersteigt, erst am 1. April 1994. Gerechnet wird der Beginn für die §§ 451 und 454 je nach dem Höchstmaß der angedrohten Freiheitsstrafe in Monaten (`none`: keine Freiheitsstrafe angedroht).
    @key art4@NOR12160287/abs8/satz1 -/
def beginnStrafantragBezirksgericht (hoechstmassFreiheitsstrafeMonate : Option Nat) : Datum :=
  match hoechstmassFreiheitsstrafeMonate with
  | some m => if 6 < m then beginnZustaendigkeit1993 else beginnSchriftlicherStrafantrag1994
  | none => beginnSchriftlicherStrafantrag1994

/-- Art 4 Abs 8 Satz 2 und 3: Die Änderungen der sachlichen Zuständigkeit haben auf vor dem 1. Oktober 1993 anhängige Verfahren keinen Einfluss (`bisherig`); ist jedoch vor diesem Tag ein Strafantrag noch nicht eingebracht worden, so ist er beim nunmehr zuständigen Gericht einzubringen (`neu`).
    @key art4@NOR12160287/abs8/satz2, art4@NOR12160287/abs8/satz3 -/
def zustaendigesGericht (anhaengigSeit : Datum) (strafantragVorStichtagEingebracht : Bool) : Anwendung :=
  if Datum.lt anhaengigSeit beginnZustaendigkeit1993 && strafantragVorStichtagEingebracht then .bisherig else .neu

/-- Art 4 Abs 8 Satz 4: Das nunmehr zuständige Gericht ist auch zuständig, wenn nach dem 30. September 1993 ein Urteil infolge einer Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder infolge eines Einspruchs aufgehoben wird (`besteht`). Eine Berufung gegen die Strafe hebt das Urteil nicht auf (OGH RS0096515); dann sagt der Satz nichts.
    @key art4@NOR12160287/abs8/satz4 -/
def zustaendigNachAufhebung (aufgehobenAm : Datum) (grund : Rechtsmittelerfolg) : Ausgang :=
  if Datum.lt ⟨1993, 9, 30⟩ aufgehobenAm &&
     [Rechtsmittelerfolg.nichtigkeitsbeschwerde, .berufungWegenSchuld, .wiederaufnahme, .einspruch].contains grund
  then .besteht else .nichtGeregelt

/-- Art 4 Abs 9 Satz 1: Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind Verweisungen auf die jeweils geltende Fassung (`besteht`); für andere Ziele sagt der Satz nichts. Gerechnet über `KraftTreten.dynamischeVerweisung`; der Artikel nennt unmittelbar anwendbare Rechtsakte der Gemeinschaft nicht, daher bleibt dieses Ziel hier `nichtGeregelt`.
    @key art4@NOR12160287/abs9/satz1 -/
def verweisung1993 (z : AustrianLawLean.StPO.KraftTreten.Verweisziel) : Ausgang :=
  match z with
  | .bundesrecht => AustrianLawLean.StPO.KraftTreten.dynamischeVerweisung .bundesrecht
  | _ => .nichtGeregelt

/-- Art 4 Abs 9 Satz 2: Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten neue Bestimmungen wirksam werden, sind diese Verweisungen auf die neuen zu beziehen: dieselbe Rechnung wie in § 515 Abs 1 Satz 2 (`KraftTreten.verweisAufNeue`).
    @key art4@NOR12160287/abs9/satz2 -/
def umlenkung1993 {α : Type} (ersatz : α → Option α) (alt : α) : α :=
  AustrianLawLean.StPO.KraftTreten.verweisAufNeue ersatz alt

/-- Beispiele zu Art. 4 (1993): Randtage und Gegenproben. -/
theorem art4_1993_beispiele :
    rechtsmittelrechtNachEntscheidung ⟨1993, 12, 31⟩ = .bisherig ∧
    rechtsmittelrechtNachEntscheidung ⟨1994, 1, 1⟩ = .neu ∧
    haftfristEndeNachFortsetzung ⟨1994, 1, 1⟩ true = some ⟨1994, 3, 1⟩ ∧
    haftfristEndeNachFortsetzung ⟨1994, 12, 31⟩ true = some ⟨1995, 2, 28⟩ ∧
    haftfristEndeNachFortsetzung ⟨1993, 12, 31⟩ true = none ∧
    haftfristEndeNachFortsetzung ⟨1994, 1, 1⟩ false = none ∧
    haftfristNachAbs3 ⟨1993, 12, 31⟩ true = some ⟨1994, 2, 28⟩ ∧
    haftfristNachAbs3 ⟨1993, 12, 31⟩ false = none ∧
    haftfristNachAbs3 ⟨1994, 1, 1⟩ true = none ∧
    verzichtAufHaftverhandlung ⟨1993, 12, 31⟩ true = .besteht ∧
    verzichtAufHaftverhandlung ⟨1993, 12, 31⟩ false = .nichtGeregelt ∧
    verteidigerOhneVerzug true = .besteht ∧ verteidigerOhneVerzug false = .nichtGeregelt ∧
    hoechstdauerNeuAuchFuerFrueheHaft ⟨1993, 12, 31⟩ = .besteht ∧
    hoechstdauerNeuAuchFuerFrueheHaft ⟨1994, 1, 1⟩ = .nichtGeregelt ∧
    verlaengerungsbeschlussWirksam true = .ausgeschlossen ∧ verlaengerungsbeschlussWirksam false = .nichtGeregelt ∧
    fristenNachVerkuendung ⟨1993, 12, 31⟩ = .nichtGeregelt ∧ fristenNachVerkuendung ⟨1994, 1, 1⟩ = .neu ∧
    wiedereinsetzungNachVersaeumung ⟨1993, 12, 31⟩ = .nichtGeregelt ∧ wiedereinsetzungNachVersaeumung ⟨1994, 1, 1⟩ = .neu := by
  decide

/-- Beispiele zu Art 4 Abs 8 und 9: Strafantrag beim Bezirksgericht für Vergehen mit Höchstmaß sieben Monate: 1. 10. 1993, mit sechs Monaten oder ohne Freiheitsstrafe: 1. 4. 1994; anhängige Verfahren; Aufhebung durch Nichtigkeitsbeschwerde nach dem 30. 9. 1993 gegen Berufung wegen der Strafe; Verweise. -/
theorem art4_abs8_abs9_beispiele :
    beginnStrafantragBezirksgericht (some 7) = ⟨1993, 10, 1⟩ ∧
    beginnStrafantragBezirksgericht (some 6) = ⟨1994, 4, 1⟩ ∧
    beginnStrafantragBezirksgericht none = ⟨1994, 4, 1⟩ ∧
    zustaendigesGericht ⟨1993, 9, 30⟩ true = .bisherig ∧
    zustaendigesGericht ⟨1993, 9, 30⟩ false = .neu ∧
    zustaendigesGericht ⟨1993, 10, 1⟩ true = .neu ∧
    zustaendigNachAufhebung ⟨1993, 10, 1⟩ .nichtigkeitsbeschwerde = .besteht ∧
    zustaendigNachAufhebung ⟨1993, 9, 30⟩ .nichtigkeitsbeschwerde = .nichtGeregelt ∧
    zustaendigNachAufhebung ⟨1993, 10, 1⟩ .berufungWegenStrafe = .nichtGeregelt ∧
    zustaendigNachAufhebung ⟨1993, 10, 1⟩ .einspruch = .besteht ∧
    zustaendigNachAufhebung ⟨1993, 10, 1⟩ .wiederaufnahme = .besteht ∧
    zustaendigNachAufhebung ⟨1993, 10, 1⟩ .berufungWegenSchuld = .besteht ∧
    verweisung1993 .bundesrecht = .besteht ∧ verweisung1993 .unmittelbarAnwendbarerRechtsakt = .nichtGeregelt ∧
    umlenkung1993 (fun n => if n = 1 then some 10 else none) 1 = 10 ∧
    umlenkung1993 (fun n => if n = 1 then some 10 else none) 2 = 2 := by
  decide

/-! ## Art. 6 (BGBl. Nr. 556/1985): Verteidigerliste -/

/-- Art 6 Abs 5: Am 1. Jänner 1986 bestehende Eintragungen in die Verteidigerliste bleiben aufrecht (`besteht`), wenn die Eintragung an diesem Tag schon bestand; eine spätere Eintragung wird von dem Satz nicht erfasst (`nichtGeregelt`).
    @key art6@NOR12160233/abs5 -/
def verteidigerlisteBleibt (eingetragenSeit : Datum) : Ausgang :=
  if Datum.le eingetragenSeit ⟨1986, 1, 1⟩ then .besteht else .nichtGeregelt

/-- Beispiele zu Art. 6 (1985) Abs 5. -/
theorem verteidigerliste_beispiele :
    verteidigerlisteBleibt ⟨1985, 12, 31⟩ = .besteht ∧ verteidigerlisteBleibt ⟨1986, 1, 1⟩ = .besteht ∧
    verteidigerlisteBleibt ⟨1986, 1, 2⟩ = .nichtGeregelt := by
  decide

/-! ## Art. 7 (BGBl. I Nr. 105/1997): besondere Ermittlungsmaßnahmen -/

/-- Die Teile des Bundesgesetzes 105/1997 mit eigenem Inkrafttreten. -/
inductive Teil1997 where
  /-- Art. I mit Ausnahme des § 149d Abs 1 Z 3 und des VII. Abschnitts des XII. Hauptstücks, sowie die Art. II bis IV. -/
  | artIBisIV
  /-- Der VII. Abschnitt des XII. Hauptstücks der StPO und die darauf Bezug nehmenden Bestimmungen sowie Art. VI. -/
  | abschnittVIIUndArtVI
  /-- § 149d Abs 1 Z 3 und die darauf Bezug nehmenden Bestimmungen. -/
  | paragraph149dAbs1Z3
  /-- Art. I in der Fassung des Bundesgesetzes 130/2001. -/
  | artIFassung130_2001
  deriving DecidableEq, Repr

/-- Art 7 Abs 1 und 1a: Art. I bis IV (mit Ausnahmen) treten am 1. Jänner 1998, der VII. Abschnitt des XII. Hauptstücks und Art. VI am 1. Oktober 1997, § 149d Abs 1 Z 3 am 1. Juli 1998, Art. I in der Fassung 130/2001 am 1. Jänner 2002 in Kraft.
    @key art7@NOR40023215/abs1/satz1, art7@NOR40023215/abs1/satz2, art7@NOR40023215/abs1/satz3, art7@NOR40023215/abs1/satz4, art7@NOR40023215/abs1/satz5, art7@NOR40023215/abs1/satz6, art7@NOR40023215/abs1a -/
def beginn1997 (teil : Teil1997) : Datum :=
  match teil with
  | .artIBisIV => ⟨1998, 1, 1⟩
  | .abschnittVIIUndArtVI => ⟨1997, 10, 1⟩
  | .paragraph149dAbs1Z3 => ⟨1998, 7, 1⟩
  | .artIFassung130_2001 => ⟨2002, 1, 1⟩

/-- Welche Maßnahme nach Art 7 Abs 2 gemeint ist. -/
inductive Massnahme where
  /-- Organisatorische und personelle Maßnahmen. -/
  | organisatorisch
  /-- Erlassen einer Durchführungsverordnung. -/
  | verordnungErlassen
  /-- In Wirksamkeit setzen einer Durchführungsverordnung. -/
  | verordnungInWirksamkeit
  deriving DecidableEq, Repr

/-- Art 7 Abs 2: Im Zusammenhang mit Art. I, V und VI können schon vom der Kundmachung folgenden Tag an organisatorische und personelle Maßnahmen getroffen und Durchführungsverordnungen erlassen werden (besteht ab diesem Tag, davor nicht geregelt); die Verordnungen dürfen aber erst mit dem Inkrafttreten in Wirksamkeit gesetzt werden: eine notwendige Bedingung (davor ausgeschlossen, ab dem Inkrafttreten folgt aus dem Satz allein nichts). Kundmachung und Inkrafttreten sind Eingabe.
    @key art7@NOR40023215/abs2 -/
def massnahmeZulaessig (m : Massnahme) (kundmachung inkraft tag : Datum) : Ausgang :=
  match m with
  | .organisatorisch | .verordnungErlassen => if Datum.le kundmachung.folgetag tag then .besteht else .nichtGeregelt
  | .verordnungInWirksamkeit => if Datum.le inkraft tag then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu Art. 7 (1997): Die Beginne je Teil, die Befugnis ab dem Tag nach der Kundmachung, die Wirksamkeit nicht vor dem Inkrafttreten. -/
theorem art7_1997_beispiele :
    beginn1997 .artIBisIV = ⟨1998, 1, 1⟩ ∧ beginn1997 .abschnittVIIUndArtVI = ⟨1997, 10, 1⟩ ∧
    beginn1997 .paragraph149dAbs1Z3 = ⟨1998, 7, 1⟩ ∧ beginn1997 .artIFassung130_2001 = ⟨2002, 1, 1⟩ ∧
    massnahmeZulaessig .organisatorisch ⟨1997, 8, 5⟩ ⟨1998, 1, 1⟩ ⟨1997, 8, 5⟩ = .nichtGeregelt ∧
    massnahmeZulaessig .organisatorisch ⟨1997, 8, 5⟩ ⟨1998, 1, 1⟩ ⟨1997, 8, 6⟩ = .besteht ∧
    massnahmeZulaessig .verordnungErlassen ⟨1997, 8, 5⟩ ⟨1998, 1, 1⟩ ⟨1997, 8, 5⟩ = .nichtGeregelt ∧
    massnahmeZulaessig .verordnungErlassen ⟨1997, 8, 5⟩ ⟨1998, 1, 1⟩ ⟨1997, 9, 1⟩ = .besteht ∧
    massnahmeZulaessig .verordnungInWirksamkeit ⟨1997, 8, 5⟩ ⟨1998, 1, 1⟩ ⟨1997, 12, 31⟩ = .ausgeschlossen ∧
    massnahmeZulaessig .verordnungInWirksamkeit ⟨1997, 8, 5⟩ ⟨1998, 1, 1⟩ ⟨1998, 1, 1⟩ = .nichtGeregelt := by
  decide

/-! ## Art. 7 (BGBl. I Nr. 55/1999): IXa. Hauptstück, Strafverfügungen, Verfahrenshilfe -/

/-- Die Teile des Bundesgesetzes 55/1999 mit dem Inkrafttreten am Tag nach der Kundmachung (Art. I Z 1b, 4a bis 4d, 13, 13a, 18, 21, Art. II Z 5, 6 lit b, 10, Art. IV, Art. V Z 1 bis 5) oder am 1. Jänner 2000 (übrige). -/
inductive Teil1999 where
  | folgetagKundmachung
  | uebrige
  deriving DecidableEq, Repr

/-- Beginn des 1. Jänner 2000. -/
def beginn2000 : Datum := ⟨2000, 1, 1⟩

/-- Art 7 Abs 1: Die genannten Teile treten mit dem der Kundmachung folgenden Tag, die übrigen Bestimmungen am 1. Jänner 2000 in Kraft.
    @key art7@NOR12161816/abs1 -/
def beginn1999 (teil : Teil1999) (kundmachung : Datum) : Datum :=
  match teil with
  | .folgetagKundmachung => kundmachung.folgetag
  | .uebrige => beginn2000

/-- Art 7 Abs 2: Die Bestimmungen des IXa. Hauptstücks und die darauf bezogenen Bestimmungen sind in Strafsachen nicht anzuwenden, in denen vor dem 1. Jänner 2000 die Anklage rechtskräftig oder ein Antrag auf Bestrafung eingebracht wurde (`bisherig`); sonst gelten sie (`neu`).
    @key art7@NOR12161816/abs2/satz1, art7@NOR12161816/abs2/satz2 -/
def hauptstueckIXa (anklageRechtskraeftigAm antragAufBestrafungAm : Option Datum) : Anwendung :=
  let vorher (d : Option Datum) : Bool := match d with | some t => Datum.lt t beginn2000 | none => false
  if vorher anklageRechtskraeftigAm || vorher antragAufBestrafungAm then .bisherig else .neu

/-- Art 7 Abs 3 Satz 1: §§ 364 Abs 2 Z 2 und 460 bis 462 sind auf Strafverfügungen, die vor dem Außerkrafttreten oder der Änderung dieser Bestimmungen (1. Jänner 2000) erlassen werden, weiterhin anzuwenden (`bisherig`); sonst gilt das neue Recht (`neu`).
    @key art7@NOR12161816/abs3/satz1 -/
def strafverfuegung (erlassenAm : Datum) : Anwendung := vorStichtagBisherig beginn2000 erlassenAm

/-- Art 7 Abs 3 Satz 2 bei bekanntem Beginn: ‚nur dann … wenn‘ ist eine notwendige Bedingung: Wurde der Verfahrenshilfeverteidiger vor dem Inkrafttreten des § 41 Abs 2 bestellt, ist § 393 Abs 1a nicht anzuwenden (ausgeschlossen); wurde er ab diesem Tag bestellt, folgt aus dem Satz allein nichts (nicht geregelt). -/
def paragraph393Abs1aAb (beginn41Abs2 verteidigerBestelltAm : Datum) : Ausgang :=
  if Datum.le beginn41Abs2 verteidigerBestelltAm then .nichtGeregelt else .ausgeschlossen

/-- Art 7 Abs 3 Satz 2: Wann § 41 Abs 2 in der Fassung des Art. I in Kraft getreten ist, sagt Abs 1 nur nach Ziffern (Art. I Z 4a bis 4d am Tag nach der Kundmachung, die übrigen am 1. Jänner 2000); welche Ziffer § 41 Abs 2 ändert, steht nicht im Text. Die Lesart ist Eingabe (Teil1999); ohne sie ist das Ergebnis nur dann sicher, wenn beide Teile dasselbe ergeben, sonst offen.
    @key art7@NOR12161816/abs3/satz2 -/
def paragraph393Abs1a (teil41Abs2 : Option Teil1999) (kundmachung verteidigerBestelltAm : Datum) : Ausgang :=
  match teil41Abs2 with
  | some t => paragraph393Abs1aAb (beginn1999 t kundmachung) verteidigerBestelltAm
  | none =>
    let frueh := paragraph393Abs1aAb (beginn1999 .folgetagKundmachung kundmachung) verteidigerBestelltAm
    let spaet := paragraph393Abs1aAb (beginn1999 .uebrige kundmachung) verteidigerBestelltAm
    if frueh = spaet then frueh else .offen

/-- Art 7 Abs 4 Satz 1: Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind Verweisungen auf die jeweils geltende Fassung (wie `verweisung1993`).
    @key art7@NOR12161816/abs4/satz1 -/
def verweisung1999 (z : AustrianLawLean.StPO.KraftTreten.Verweisziel) : Ausgang := verweisung1993 z

/-- Art 7 Abs 4 Satz 2: Verweisungen in anderen Bundesgesetzen auf ersetzte Bestimmungen gelten den neuen (`KraftTreten.verweisAufNeue`).
    @key art7@NOR12161816/abs4/satz2 -/
def umlenkung1999 {α : Type} (ersatz : α → Option α) (alt : α) : α :=
  AustrianLawLean.StPO.KraftTreten.verweisAufNeue ersatz alt

/-- Beispiele zu Art. 7 (1999). -/
theorem art7_1999_beispiele :
    beginn1999 .folgetagKundmachung ⟨1999, 5, 31⟩ = ⟨1999, 6, 1⟩ ∧ beginn1999 .uebrige ⟨1999, 5, 31⟩ = ⟨2000, 1, 1⟩ ∧
    hauptstueckIXa (some ⟨1999, 12, 31⟩) none = .bisherig ∧
    hauptstueckIXa none (some ⟨1999, 12, 31⟩) = .bisherig ∧
    hauptstueckIXa (some ⟨2000, 1, 1⟩) (some ⟨2000, 1, 2⟩) = .neu ∧
    hauptstueckIXa none none = .neu ∧
    strafverfuegung ⟨1999, 12, 31⟩ = .bisherig ∧ strafverfuegung ⟨2000, 1, 1⟩ = .neu ∧
    paragraph393Abs1a (some .uebrige) ⟨1999, 5, 31⟩ ⟨1999, 12, 31⟩ = .ausgeschlossen ∧
    paragraph393Abs1a (some .uebrige) ⟨1999, 5, 31⟩ ⟨2000, 1, 1⟩ = .nichtGeregelt ∧
    paragraph393Abs1a (some .folgetagKundmachung) ⟨1999, 5, 31⟩ ⟨1999, 5, 31⟩ = .ausgeschlossen ∧
    paragraph393Abs1a (some .folgetagKundmachung) ⟨1999, 5, 31⟩ ⟨1999, 6, 1⟩ = .nichtGeregelt ∧
    paragraph393Abs1a none ⟨1999, 5, 31⟩ ⟨1999, 5, 31⟩ = .ausgeschlossen ∧
    paragraph393Abs1a none ⟨1999, 5, 31⟩ ⟨1999, 6, 1⟩ = .offen ∧
    paragraph393Abs1a none ⟨1999, 5, 31⟩ ⟨2000, 1, 1⟩ = .nichtGeregelt ∧
    verweisung1999 .bundesrecht = .besteht ∧ verweisung1999 .sonstiges = .nichtGeregelt ∧
    umlenkung1999 (fun n => if n = 1 then some 10 else none) 1 = 10 := by
  decide

/-! ## Die fünf Artikel ‚Urteil erster Instanz, §§ 1, 61 StGB‘ -/

/-- Die Übergangsregel der Artikel mit demselben Text (Art. 7 BGBl. I Nr. 15/2004, Art. 6 BGBl. I Nr. 56/2006, Art. 6 BGBl. I Nr. 93/2007, Art. 7 BGBl. I Nr. 109/2007): Die geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist (Satz 1); nach Aufhebung des Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung oder Einspruch ist im Sinne der §§ 1, 61 StGB vorzugehen (Satz 2). Gerechnet über die Regel der StGB-Module (`StGB.AnmerkungsartikelUebergang.uebergangsregel`); das Inkrafttreten der Strafbestimmungen nennen die Artikel nicht, es ist Eingabe.
    @key art7@NOR40050447/t1/satz1, art7@NOR40050447/t1/satz2, art6@NOR40077316/t1/satz1, art6@NOR40077316/t1/satz2, art6@NOR40093926/t1/satz1, art6@NOR40093926/t1/satz2, art7@NOR40093947/t1/satz1, art7@NOR40093947/t1/satz2 -/
def urteilErsterInstanz (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.uebergangsregel inkraft urteil erfolg

/-- Art. 4 (BGBl. I Nr. 98/2009) Abs 2: dieselbe Regel; Abs 1 verweist nur auf die Inkrafttretensbestimmung (Art. 1). Das Inkrafttreten der Strafbestimmungen rechnet die StGB-Regel (1. September 2009; Z 4: 1. Jänner 2010).
    @key art4@NOR40110153/abs2/satz1, art4@NOR40110153/abs2/satz2 -/
def urteilErsterInstanz98_2009 (z4 : Bool) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.art4_98_urteil z4 urteil erfolg

/-- Beispiele zu den fünf Artikeln: Urteil vor dem Inkrafttreten (hier 1. Jänner 2008 als Eingabe): nicht anzuwenden, nach Aufhebung durch Nichtigkeitsbeschwerde im Sinne der §§ 1, 61 StGB, nach einer Berufung gegen die Strafe weiter nicht anzuwenden; Urteil am oder nach dem Stichtag oder kein Urteil: keine Regel. Für 98/2009 der Stichtag 1. September 2009 (Z 4: 1. Jänner 2010). -/
theorem urteil_erster_instanz_beispiele :
    urteilErsterInstanz ⟨2008, 1, 1⟩ (some ⟨2007, 12, 31⟩) none = some .nichtAnzuwenden ∧
    urteilErsterInstanz ⟨2008, 1, 1⟩ (some ⟨2007, 12, 31⟩) (some .nichtigkeitsbeschwerde) = some .nachParagraphen1Und61 ∧
    urteilErsterInstanz ⟨2008, 1, 1⟩ (some ⟨2007, 12, 31⟩) (some .berufungWegenStrafe) = some .nichtAnzuwenden ∧
    urteilErsterInstanz ⟨2008, 1, 1⟩ (some ⟨2008, 1, 1⟩) none = none ∧
    urteilErsterInstanz ⟨2008, 1, 1⟩ none none = none ∧
    urteilErsterInstanz98_2009 false (some ⟨2009, 8, 31⟩) none = some .nichtAnzuwenden ∧
    urteilErsterInstanz98_2009 false (some ⟨2009, 9, 1⟩) none = none ∧
    urteilErsterInstanz98_2009 true (some ⟨2009, 12, 31⟩) (some .wiederaufnahme) = some .nachParagraphen1Und61 ∧
    urteilErsterInstanz98_2009 true (some ⟨2010, 1, 1⟩) none = none := by
  decide

end AustrianLawLean.StPO.UebergangArtikel
