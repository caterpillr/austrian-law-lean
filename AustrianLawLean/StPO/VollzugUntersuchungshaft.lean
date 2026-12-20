import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.FestnahmeAnordnungDurchfuehrung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Vollzug der Untersuchungshaft: Flucht, Haftort, Trennung, Kleidung, Arbeit (§§ 181a bis 187 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 181a (`NOR40181064`), § 182 (`NOR40106003`), § 183 (`NOR40168003`), § 184 (`NOR40050643`), § 185 (`NOR40145193`), § 186 (`NOR40050645`), § 187 (`NOR40124604`).

Das Modul rechnet, **wer das Opfer von einer Flucht verständigt** (§ 181a), **unter welchen Voraussetzungen Beschränkungen und der Waffengebrauch in der Untersuchungshaft zulässig sind** (§ 182),
**in welcher Justizanstalt der Beschuldigte angehalten wird und wer das ändern kann** (§ 183), **wann Ausführungen zulässig sind** (§ 184), **wer getrennt anzuhalten ist** (§ 185), **was für Kleidung und Bedarfsgegenstände gilt** (§ 186)
und **wie Arbeit und Arbeitsvergütung behandelt werden** (§ 187). Die Haftgründe und die Verhängung der Untersuchungshaft rechnet `StPO.Haft`; Besuche und Briefverkehr, die Zuständigkeit für Entscheidungen (§§ 188, 189)
rechnet `StPO.VerkehrAussenwelt`.

Zitate:
* **§ 181a StPO:**
  * § 181a Satz 1: „Soweit das Opfer dies beantragt hat, ist es von einer Flucht des in Untersuchungshaft angehaltenen Beschuldigten sowie von seiner Wiederergreifung sogleich zu verständigen.“
  * § 181a Satz 2: „§ 172 Abs. 4 zweiter Satz gilt sinngemäß.“
  * § 181a Satz 3: „Die Justizanstalt hat die Staatsanwaltschaft unverzüglich von der Flucht und Wiedereinbringung zu verständigen; die Staatsanwaltschaft hat sodann das Opfer zu verständigen.“
* **§ 182 StPO:**
  * § 182 Abs 1: „Zweck der Anhaltung eines Beschuldigten in Untersuchungshaft ist, dem Haftgrund (§ 173 Abs. 2) entgegenzuwirken.“
  * § 182 Abs 2 Satz 1: „Das Leben in Untersuchungshaft soll den allgemeinen Lebensverhältnissen soweit wie möglich angeglichen werden.“
  * § 182 Abs 2 Satz 2: „Beschränkungen dürfen verhafteten Beschuldigten nur insoweit auferlegt werden, als dies gesetzlich zulässig und zur Erreichung des Haftzwecks (Abs. 1) oder zur Aufrechterhaltung der Sicherheit und Ordnung in der Justizanstalt notwendig ist.“
  * § 182 Abs 3 Satz 1: „Beim Vollzug der Untersuchungshaft ist insbesondere darauf Bedacht zu nehmen, dass“
  * § 182 Abs 3 Z 1: „für Beschuldigte die Vermutung der Unschuld gilt,“
  * § 182 Abs 3 Z 2: „Beschuldigte ausreichend Gelegenheit zur Vorbereitung ihrer Verteidigung haben und“
  * § 182 Abs 3 Z 3: „schädlichen Folgen des Freiheitsentzuges auf geeignete Weise entgegengewirkt wird.“
  * § 182 Abs 3a: „Ein Waffengebrauch im Sinne des § 105 Abs. 6 Z 3 StVG ist nur zulässig, wenn der Beschuldigte wegen des Verdachts eines Verbrechens in Untersuchungshaft angehalten wird und auf Grund der Art oder Ausführung der vorgeworfenen Tat, der Persönlichkeit des Beschuldigten oder seines Vorlebens anzunehmen ist, dass er für die Sicherheit des Staates, von Leib und Leben, die sexuelle Integrität oder das Vermögen anderer Personen eine besondere Gefahr darstellt.“
  * § 182 Abs 4: „Im Übrigen sind, soweit dieses Gesetz im Einzelnen nichts anderes bestimmt, auf den Vollzug der Untersuchungshaft die Bestimmungen des Strafvollzugsgesetzes über den Vollzug von Freiheitsstrafen, deren Strafzeit 18 Monate nicht übersteigt, dem Sinn nach anzuwenden.“
  * § 182 Abs 5: „Soweit im Einzelnen nichts anderes bestimmt wird, gelten die Bestimmungen über den Vollzug der Untersuchungshaft für alle Anhaltungen nach diesem Gesetz, die in einer Justizanstalt vollzogen werden.“
* **§ 183 StPO:**
  * § 183 Abs 1 Satz 1: „Beschuldigte sind in der Justizanstalt des für die Entscheidung über die Verhängung und Fortsetzung der Untersuchungshaft zuständigen Gerichts anzuhalten.“
  * § 183 Abs 1 Satz 2: „Soweit dies – insbesondere im Interesse einer wirtschaftlichen Führung der Justizanstalten – notwendig ist, können weibliche Beschuldigte in der Justizanstalt eines benachbarten Gerichts angehalten werden.“
  * § 183 Abs 2 Satz 1: „Wenn dies zur Erreichung des Haftzwecks oder zur Wahrung der in § 182 enthaltenen Grundsätze notwendig ist, hat das Bundesministerium für Justiz die Zuständigkeit einer anderen Justizanstalt anzuordnen.“
  * § 183 Abs 2 Satz 2: „Eine solche Anordnung kann mit Zustimmung des Beschuldigten auch zur Vermeidung eines Überbelags getroffen werden.“
  * § 183 Abs 3: „Ab Beginn des Hauptverfahrens (§ 210 Abs. 2) kann das Bundesministerium für Justiz die Zuständigkeit einer anderen als der nach Abs. 1 bestimmten Justizanstalt innerhalb des Sprengels des zuständigen Oberlandesgerichts anordnen, wenn dies der besseren Auslastung der Vollzugseinrichtungen dient und durch die Überstellung weder eine Beeinträchtigung der Interessen des Angeklagten noch Nachteile für das Strafverfahren zu befürchten sind.“
  * § 183 Abs 4: „Vor einer Änderung des Haftortes sind der Beschuldigte, Staatsanwaltschaft und Gericht zu hören; nach der Überstellung sind Staatsanwaltschaft, Gericht und der Verteidiger durch die nunmehr zuständige Justizanstalt unverzüglich zu verständigen.“
  * § 183 Abs 5: „Nach Rechtswirksamkeit der Anklage ist der Angeklagte, soweit die Zuständigkeit eines anderen Landesgerichts begründet wird, unverzüglich in die Justizanstalt des nunmehr zuständigen Landesgerichts zu überstellen.“
* **§ 184 StPO:**
  * § 184 Satz 1: „Für Vernehmungen, Ausführungen und Überstellungen von Beschuldigten gelten die Bestimmungen der §§ 97 und 98 StVG sinngemäß mit der Maßgabe, dass“
  * § 184 Z 1: „Vernehmungen auch dann in der Anstalt durchzuführen sind, wenn sie nicht vom Gericht oder von der Staatsanwaltschaft durchgeführt werden,“
  * § 184 Z 2: „Ausführungen auf Ersuchen der Kriminalpolizei oder anderer Behörden (§ 98 Abs. 1 StVG) nur auf Anordnung oder mit Zustimmung der Staatsanwaltschaft und nur zum Zweck der Teilnahme an Verhandlungen, Tatrekonstruktionen und anderen kontradiktorischen Einvernahmen, an Gegenüberstellungen, Augenscheinen sowie sonstigen Befundaufnahmen zulässig sind.“
* **§ 185 StPO:**
  * § 185 Abs 1 Satz 1: „Beschuldigte sollen nicht in Gemeinschaft mit Strafgefangenen untergebracht werden.“
  * § 185 Abs 1 Satz 2: „Beschuldigte, die sich das erste Mal in Haft befinden oder die nach § 183 Abs. 3 in einer anderen Justizanstalt angehalten werden, sind jedenfalls getrennt von Strafgefangenen anzuhalten.“
  * § 185 Abs 1 Satz 3: „Bei der Bewegung im Freien, bei der Arbeit, beim Gottesdienst und bei Veranstaltungen sowie bei der Krankenbetreuung kann jedoch von einer Trennung abgesehen werden, soweit eine solche nach den zur Verfügung stehenden Einrichtungen nicht möglich ist.“
  * § 185 Abs 2 Satz 1: „Soweit das zur Erreichung der Haftzwecke erforderlich ist, sind der Beteiligung an derselben Straftat verdächtige Beschuldigte so anzuhalten, dass sie nicht miteinander verkehren können.“
  * § 185 Abs 2 Satz 2: „Solange die Staatsanwaltschaft hierüber keine Entscheidung getroffen hat, sind solche Beschuldigte jedenfalls getrennt anzuhalten.“
  * § 185 Abs 3: „Weibliche Beschuldigte sind in jedem Fall von männlichen Beschuldigten und männlichen Strafgefangenen getrennt unterzubringen.“
* **§ 186 StPO:**
  * § 186 Abs 1 Satz 1: „Angehaltene Beschuldigte sind unter Achtung ihrer Persönlichkeit und ihres Ehrgefühls sowie mit möglichster Schonung ihrer Person zu behandeln.“
  * § 186 Abs 1 Satz 2: „Sie sind berechtigt, eigene Kleidung zu tragen, soweit die regelmäßige Reinigung in der Anstalt möglich ist oder außerhalb der Anstalt durch deren Vermittlung besorgt werden kann.“
  * § 186 Abs 1 Satz 3: „Verfügt ein angehaltener Beschuldigter über keine geeignete Kleidung, so ist ihm eine solche für Verhandlungen vor Gericht, für Ausführungen und für Überstellungen mit öffentlichen Verkehrsmitteln zur Verfügung zu stellen.“
  * § 186 Abs 2: „Angehaltene Beschuldigte sind berechtigt, sich auf eigene Kosten Bedarfsgegenstände, Dienstleistungen und andere Annehmlichkeiten zu verschaffen, soweit dies mit dem Haftzweck vereinbar ist und weder die Sicherheit gefährdet noch die Ordnung in der Anstalt erheblich beeinträchtigt oder Mithäftlinge belästigt.“
* **§ 187 StPO:**
  * § 187 Abs 1 Satz 1: „Angehaltene Beschuldigte sind zur Arbeit nicht verpflichtet.“
  * § 187 Abs 1 Satz 2: „Ein arbeitsfähiger Beschuldigter kann jedoch unter den für Strafgefangene geltenden Bedingungen (§§ 44 bis 55 StVG) arbeiten, wenn er sich dazu bereit erklärt und Nachteile für das Verfahren nicht zu befürchten sind.“
  * § 187 Abs 2 Satz 1: „Die Arbeitsvergütung ist dem Beschuldigten nach Abzug des Vollzugskostenbeitrages (§ 32 Abs. 2 und 3 StVG) zur Gänze als Hausgeld gutzuschreiben.“
  * § 187 Abs 2 Satz 2: „Im Fall eines Freispruchs, des Rücktritts von Verfolgung oder einer Einstellung des Strafverfahrens ist ihm der einbehaltene Vollzugskostenbeitrag auszuzahlen.“
  * § 187 Abs 4 Satz 1: „Angehaltene Beschuldigte dürfen sich auf ihre Kosten selbst beschäftigen, soweit dies mit dem Haftzweck vereinbar ist und die Ordnung in der Anstalt nicht stört.“
  * § 187 Abs 4 Satz 2: „Aus dieser Beschäftigung erzielte Einkünfte sind dem Hausgeld gutzuschreiben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 181a: 0 Treffer, § 182: 25 Treffer (10 gelesen), § 183: 5, § 184: 5, § 185: 1, § 186: 2 (alle gelesen), § 187: 17 Treffer (10 gelesen). Nicht abgefragt: VwGH und VfGH. ‚0 Treffer‘ heißt nur, dass unter der Norm ‚StPO §181a‘ nichts verzeichnet ist.

* **OGH RS0113913** (`ECLI:AT:OGH0002:2000:RS0113913`, 14Os121/00; 2026-10-28; zu § 182 Abs 4): »Die Behauptung krankheitsbedingter Vollzugsuntauglichkeit (§ 5 StVG) ist nicht Gegenstand der Prüfung im Rahmen der Untersuchungshaft.«
  Gerechnet in `vollzugsuntauglichkeitPruefbar`.
* **OGH RS0099293** (`ECLI:AT:OGH0002:1996:RS0099293`, 13Os80/96; 1996-06-19; zu § 182 Abs 4 (früher § 183)): »Die Bestimmungen der §§ 5, 113 StVG über die Vollzugs(un)tauglichkeit kommen bei der Untersuchungshaft nicht in Betracht (LSK 1986/51).«
  **Rechtssatz zu einer früheren Fassung** (1996, vor der Reform; die Norm hieß damals § 183): Er stützt `vollzugsuntauglichkeitPruefbar` nicht, sondern zeigt nur, dass RS0113913 (derselbe Inhalt, zur geltenden Gliederung) schon früher so galt. Der Satz rechnet allein mit RS0113913; ein Rechtssatz zu früherem Recht ist keine harte Bedingung des geltenden Textes.
* **OGH RS0135211** (`ECLI:AT:OGH0002:2024:RS0135211`, 1Ob76/24v; 2024-07-24; zu § 185 Abs 1): »Die Bestimmungen über die getrennte Anhaltung und Verwahrung bestimmter Gefangener nach den §§ 185 Abs 1 StPO und 129 StVG bezwecken keinen Schutz eines Justizwacheorgans vor Verletzungen durch einen Häftling, der entgegen diesen Normen nicht gesondert angehalten oder verwahrt wurde.«
  Gerechnet in `schutzzweckDerTrennung`.

Gelesen und nicht übernommen:
* § 182: RS0116421, RS0120817, RS0122394, RS0109708 (alle OGH) nennen die Bestimmungen in der früheren Zählung (§ 179 Abs 4, § 182 Abs 4 zweiter Satz alt) und betreffen die Begründung der Fortsetzungsbeschlüsse; RS0121601, RS0122521 (OGH): Art 5 Abs 4 MRK verlangt keine öffentliche Haftverhandlung (gehört zu `StPO.Haftverhandlung`, § 176 Abs 2); RS0119235 (OGH): nennt § 180 Abs 1 und § 179a in der früheren Zählung (Vernehmung als Voraussetzung der Haft; heute § 173 Abs 1 Satz 2, in `Haft.vernehmungW` gerechnet); RS0098186 (OGH): Einschreiten des Pflichtverteidigers statt des Verfahrenshilfeverteidigers in der Haftverhandlung.
* § 183: RS0096228 (OGH): Amtshaftung des Staates bei begünstigendem Verhalten der Justizwache (nennt ‚§§ 183 ff‘ in der früheren Zählung); RS0061040 (OGH): ärztliche Betreuung unterliegt nicht der Grundrechtsbeschwerde (Verfahrensrecht der Grundrechtsbeschwerde); RS0087497 (OGH): nennt § 183 Abs 1 in der früheren Zählung und die Strafzeit ‚ein Jahr‘ (heute 18 Monate nach § 182 Abs 4), also eine ältere Fassung; RS0056041 (OGH, 1976): Eheschließung eines Untersuchungsgefangenen, mit dem heutigen Wortlaut nicht vergleichbar.
* § 184: RS0125091 (OGH): Art 8 EMRK gibt kein bedingungsloses Recht auf Freigang zu Beerdigungen, jedes Gesuch ist einzeln zu beurteilen (Einzelfallwertung); RS0097134 (OGH): § 113 Abs 2 alt (Ratskammer), frühere Zählung; RL0000004 (OLG Linz): nennt § 182 Abs 4 und § 181 Abs 2 Z 3 in der früheren Zählung (Haftfrist bei Auflagen); RS0097698, RS0097704 (OGH): zur Strafbarkeit des Amtsmissbrauchs von Justizwachebeamten (§ 101 StG alt, § 302 StGB).
* § 186: RS0088380 (OGH, 1979): nennt § 186 Abs 6 alt (Zeitungen); RS0049840 (OGH): Amtshaftung bei Verweigerung der Ausführung.
* § 187 (alle OGH): RS0060991, RS0107791 (Grundrechtsbeschwerde und Ratskammer, frühere Zählung), RS0105591, RS0105592 (EGMR Pfeifer und Plankl: die Überwachung des Schriftverkehrs darf das erforderliche Ausmaß nicht übersteigen; Wertung der Verhältnismäßigkeit), RW0000234 (OLG Wien), RS0107790, RS0075298, RS0075277, RS0088396, RS0097763 nennen §§ 187 und 188 in der früheren Zählung (Briefverkehr und Besuche; heute § 188). RS0107790 spricht außerdem von zwei viertelstündigen Besuchen (heute Z 1: zwei Besuche je mindestens eine halbe Stunde), also von einer älteren Fassung. Der Briefverkehr und die Besuche gehören zu `StPO.VerkehrAussenwelt`. RW0000234 stammt vom OLG Wien (zweite Instanz).

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sollen‘ und ‚soweit wie möglich‘ (§ 182 Abs 2 Satz 1, § 185 Abs 1 Satz 1):** Sollvorschriften ohne ausdrückliche Rechtsfolge; der Satz sagt nichts über den Fall, dass sie nicht eingehalten werden (`nichtGeregelt`, kein Verbot).
* **‚Nur insoweit‘ (§ 182 Abs 2 Satz 2):** notwendige Bedingung für Beschränkungen: Sind sie nicht gesetzlich zulässig oder weder zur Erreichung des Haftzwecks noch für Sicherheit und Ordnung notwendig, sind sie `ausgeschlossen`; sind sie es, folgt daraus noch keine Ermächtigung (`nichtGeregelt`).
* **‚Jedenfalls getrennt‘ (§ 185 Abs 1 Satz 2) mit der Ausnahme des Satzes 3:** Die Trennung ist geboten; das ‚jedoch‘ in Satz 3 nimmt Bewegung im Freien, Arbeit, Gottesdienst, Veranstaltungen und Krankenbetreuung aus, soweit sie nach den Einrichtungen nicht möglich ist. Das Modell wendet die Ausnahme auch auf die Fälle des Satzes 2 an.
* **‚Soweit‘ (§ 186 Abs 1 Satz 2 und Abs 2, § 187 Abs 4):** begrenzt ein Recht; sind die Bedingungen erfüllt, besteht das Recht, sind sie es nicht, ist es ausgeschlossen.
* **‚Kann mit Zustimmung auch zur Vermeidung eines Überbelags‘ (§ 183 Abs 2 Satz 2):** hinreichende Bedingung; ohne Zustimmung sagt der Satz nichts (`nichtGeregelt`).
* **‚Frist‘:** Die Absätze enthalten keine Fristen nach Tagen oder Stunden außer der Verständigung ‚unverzüglich‘; sie sind nicht gerechnet.

## Befunde

* **Flucht (`flucht_beispiele`):** Das Opfer wird auf Antrag oder, bei Opfern nach § 65 Abs 1 Z 1 lit a und besonders schutzbedürftigen Opfern, von Amts wegen verständigt; die Justizanstalt verständigt die Staatsanwaltschaft, diese das Opfer.
* **Haftzweck und Beschränkungen (`beschraenkung_vollzug_beispiele`, `waffengebrauch_beispiele`, `strafvollzug_beispiele`):** Beschränkungen nur bei gesetzlicher Zulässigkeit und Notwendigkeit; Waffengebrauch nur bei Verdacht eines Verbrechens (§ 17 StGB) und besonderer Gefahr; das Strafvollzugsgesetz gilt im Übrigen dem Sinn nach (wo die StPO anderes bestimmt, ‚nicht geregelt‘, kein Ausschluss); die Vollzugsuntauglichkeit ist in der Untersuchungshaft nicht zu prüfen (RS0113913).
* **Haftort (`haftort_beispiele`):** Die Anstalt des zuständigen Gerichts; Frauen in der Anstalt eines benachbarten Gerichts; Anordnungen des Bundesministeriums; Anhörung vor, Verständigung nach dem Wechsel.
* **Trennung (`trennung_vollzug_beispiele`):** Erstmals Inhaftierte und die in einer anderen Anstalt nach § 183 Abs 3 Angehaltenen sind jedenfalls getrennt von Strafgefangenen anzuhalten; Frauen immer von Männern und männlichen Strafgefangenen; Tatverdächtige bis zur Entscheidung der Staatsanwaltschaft; die Trennung schützt nicht das Justizwacheorgan (RS0135211).
* **Kleidung, Arbeit (`kleidung_beispiele`, `arbeit_vollzug_beispiele`):** Eigene Kleidung nur bei Reinigungsmöglichkeit; Arbeit freiwillig; die Vergütung ist nach Abzug des Vollzugskostenbeitrags Hausgeld, der Beitrag wird bei Freispruch, Rücktritt und Einstellung ausgezahlt.

**Annahmen:** Alle Wertungen sind Eingaben. Geldbeträge sind Cent; der Vollzugskostenbeitrag darf die Vergütung nicht übersteigen (`{ k : Nat // k ≤ v }`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 80 Mutanten, 74 gültig, 67 getötet, 7 überlebt, 6 ungültig. Die 7 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig).

## Nicht modelliert

* @nicht-modelliert p182/abs3/satz1: Gestaltungsgrundsatz (‚Bedacht zu nehmen‘) ohne Tatbestand und Rechtsfolge; wie weit auf die Grundsätze Bedacht zu nehmen ist, ist eine Wertung des Einzelfalls.
* @nicht-modelliert p182/abs3/z1: Gestaltungsgrundsatz (Vermutung der Unschuld), siehe Abs 3 Satz 1; ohne Tatbestand und Rechtsfolge.
* @nicht-modelliert p182/abs3/z2: Gestaltungsgrundsatz (ausreichend Gelegenheit zur Vorbereitung der Verteidigung), siehe Abs 3 Satz 1; ohne Tatbestand und Rechtsfolge.
* @nicht-modelliert p182/abs3/z3: Gestaltungsgrundsatz (schädlichen Folgen des Freiheitsentzuges ‚auf geeignete Weise‘ entgegenwirken), siehe Abs 3 Satz 1; ohne Tatbestand und Rechtsfolge.
* @nicht-modelliert p186/abs1/satz1: Behandlungsgrundsatz (‚unter Achtung ihrer Persönlichkeit und ihres Ehrgefühls … zu behandeln‘) ohne bestimmten Tatbestand und ohne Rechtsfolge.
* @nicht-modelliert p187/abs2/satz3: Anmerkung zur Aufhebung des Abs 3 durch BGBl. I Nr. 111/2010; kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 181a, 182, 183, 184, 185, 186, 187 StPO, OGH RS0113913, RS0135211 | `flucht_beispiele`, `beschraenkung_vollzug_beispiele`, `waffengebrauch_beispiele`, `strafvollzug_beispiele`, `haftort_beispiele`, `ausfuehrung_beispiele`, `trennung_vollzug_beispiele`, `kleidung_beispiele`, `arbeit_vollzug_beispiele`

namespace AustrianLawLean.StPO.VollzugUntersuchungshaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung deliktsart)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Hilfsabbildung für ein Recht, das ‚soweit‘ eine Bedingung erfüllt ist besteht: `ja` ergibt `besteht`, `nein` `ausgeschlossen`, `offen` bleibt `offen`. -/
def rechtSoweit : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## § 181a: Flucht -/

/-- § 181a Satz 1 und 2: Soweit das Opfer dies beantragt hat, ist es von einer Flucht des in Untersuchungshaft angehaltenen Beschuldigten sowie von seiner Wiederergreifung sogleich zu verständigen; § 172 Abs 4 zweiter Satz gilt sinngemäß: Opfer nach § 65 Abs 1 Z 1 lit a und besonders schutzbedürftige Opfer sind unverzüglich von Amts wegen zu verständigen (`FestnahmeAnordnungDurchfuehrung.opferZuVerstaendigen`). Hinreichend: Antrag, lit a oder besondere Schutzbedürftigkeit (Wertung) ergibt `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p181a/t1/satz1
    * @key p181a/t1/satz2 -/
def opferVonFluchtZuVerstaendigen (antragGestellt opferNach65Abs1Z1LitA : Bool) (besondersSchutzbeduerftig : Wertung) : Ausgang :=
  FestnahmeAnordnungDurchfuehrung.opferZuVerstaendigen antragGestellt opferNach65Abs1Z1LitA besondersSchutzbeduerftig

/-- Wer an der Verständigungskette bei Flucht beteiligt ist. -/
inductive Akteur where
  | justizanstalt
  | staatsanwaltschaft
  | opfer
  | andere
  deriving DecidableEq, Repr

/-- § 181a Satz 3: Die Justizanstalt hat die Staatsanwaltschaft unverzüglich von der Flucht und Wiedereinbringung zu verständigen (`besteht`); die Staatsanwaltschaft hat sodann das Opfer zu verständigen (`besteht`, soweit Satz 1 und 2 die Verständigung verlangen). Für andere Paare sagt der Satz nichts (`nichtGeregelt`).
    * @key p181a/t1/satz3 -/
def verstaendigungspflicht (von an : Akteur) : Ausgang :=
  if (von = .justizanstalt && an = .staatsanwaltschaft) || (von = .staatsanwaltschaft && an = .opfer) then .besteht else .nichtGeregelt

/-! ## § 182: Zweck, Beschränkungen, Waffengebrauch -/

/-- § 182 Abs 2 Satz 1: Das Leben in Untersuchungshaft soll den allgemeinen Lebensverhältnissen soweit wie möglich angeglichen werden. Sollvorschrift: Ist die Angleichung möglich (Wertung), besteht das Gebot; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p182/abs2/satz1 -/
def angleichungGeboten (moeglich : Wertung) : Ausgang :=
  vonWertungHinreichend moeglich

/-- § 182 Abs 1 und Abs 2 Satz 2: Zweck der Anhaltung ist, dem Haftgrund entgegenzuwirken (Abs 1; ob die Beschränkung zur Erreichung des Haftzwecks notwendig ist, geht als Eingabe ein). Beschränkungen dürfen nur insoweit auferlegt werden, als dies gesetzlich zulässig und zur Erreichung des Haftzwecks oder zur Aufrechterhaltung der Sicherheit und Ordnung in der Justizanstalt notwendig ist: Notwendige Bedingung (‚nur insoweit‘): Fehlt eine der beiden Voraussetzungen, `ausgeschlossen`; sind sie gegeben, folgt daraus keine Ermächtigung (`nichtGeregelt`); offen bleibt `offen`.
    * @key p182/abs1
    * @key p182/abs2/satz2 -/
def beschraenkungZulaessig (gesetzlichZulaessig zurErreichungDesHaftzwecksNotwendig fuerSicherheitUndOrdnungNotwendig : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und gesetzlichZulaessig (Wertung.oder zurErreichungDesHaftzwecksNotwendig fuerSicherheitUndOrdnungNotwendig))

/-- § 182 Abs 3a: Ein Waffengebrauch im Sinn des § 105 Abs 6 Z 3 StVG ist nur zulässig, wenn der Beschuldigte wegen des Verdachts eines Verbrechens (§ 17 StGB, `StGB.AllgemeinerTeil.deliktsart`) in Untersuchungshaft angehalten wird und anzunehmen ist, dass er für die Sicherheit des Staates, von Leib und Leben, die sexuelle Integrität oder das Vermögen anderer eine besondere Gefahr darstellt. Notwendige Bedingung (‚nur‘): fehlt der Verbrechensverdacht oder die besondere Gefahr, `ausgeschlossen`; sonst `nichtGeregelt`.
    * @key p182/abs3a -/
def waffengebrauchZulaessig (vorsaetzlich : Bool) (drohung : Strafdrohung) (besondereGefahr : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool (deliktsart vorsaetzlich drohung == .verbrechen)) besondereGefahr)

/-- § 182 Abs 4: Im Übrigen sind, soweit die StPO im Einzelnen nichts anderes bestimmt, auf den Vollzug der Untersuchungshaft die Bestimmungen des Strafvollzugsgesetzes über den Vollzug von Freiheitsstrafen, deren Strafzeit 18 Monate nicht übersteigt, dem Sinn nach anzuwenden: `besteht`, wenn die StPO nichts anderes bestimmt; wo sie im Einzelnen anderes bestimmt, geht diese Bestimmung vor und die Verweisung sagt dazu nichts (`nichtGeregelt`, kein Ausschluss: ohne ‚nur‘ ist ‚soweit nichts anderes bestimmt‘ eine Vorrangklausel); bei offener Wertung `offen`. Dieselbe Rechnung wie bei Abs 5 (`vollzugsbestimmungenGelten`) und bei § 188 Abs 1 Satz 2 (`StPO.VerkehrAussenwelt.strafvollzugsgesetzGiltBeiBesuchen`).
    * @key p182/abs4 -/
def strafvollzugsgesetzGilt (stpoBestimmtAnderes : Wertung) : Ausgang :=
  match stpoBestimmtAnderes with
  | .nein => .besteht
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- § 182 Abs 5: Soweit im Einzelnen nichts anderes bestimmt wird, gelten die Bestimmungen über den Vollzug der Untersuchungshaft für alle Anhaltungen nach der StPO, die in einer Justizanstalt vollzogen werden: `besteht` für eine solche Anhaltung ohne abweichende Bestimmung; sonst `nichtGeregelt` (Vorrangklausel, wie bei Abs 4); bei offener Wertung `offen`.
    * @key p182/abs5 -/
def vollzugsbestimmungenGelten (anhaltungNachStpoInJustizanstalt : Bool) (abweichendBestimmt : Wertung) : Ausgang :=
  if !anhaltungNachStpoInJustizanstalt then .nichtGeregelt
  else match abweichendBestimmt with
    | .nein => .besteht
    | .ja => .nichtGeregelt
    | .offen => .offen

/-- Was in der Untersuchungshaft geprüft wird. -/
inductive Pruefgegenstand where
  | vollzugsuntauglichkeit
  | anderes
  deriving DecidableEq, Repr

/-- RS0113913 (OGH): Die Behauptung krankheitsbedingter Vollzugsuntauglichkeit (§ 5 StVG) ist nicht Gegenstand der Prüfung im Rahmen der Untersuchungshaft (`ausgeschlossen`); für anderes sagt der Rechtssatz nichts (`nichtGeregelt`). Der inhaltsgleiche RS0099293 (1996, zur früheren Gliederung, damals § 183) ist ein Rechtssatz zu früherem Recht und trägt die Rechnung nicht.
    * @key p182/abs4
    * Rechtsprechung zu § 182 Abs 4 (RS0113913). -/
def vollzugsuntauglichkeitPruefbar : Pruefgegenstand → Ausgang
  | .vollzugsuntauglichkeit => .ausgeschlossen
  | .anderes => .nichtGeregelt

/-! ## § 183: Haftort -/

/-- § 183 Abs 1 Satz 1: Beschuldigte sind in der Justizanstalt des für die Entscheidung über die Verhängung und Fortsetzung der Untersuchungshaft zuständigen Gerichts anzuhalten (`besteht` für diese Anstalt); für andere Anstalten sagt der Satz nichts (`nichtGeregelt`).
    * @key p183/abs1/satz1 -/
def anhaltungImZustaendigenGericht (anstaltDesZustaendigenGerichts : Bool) : Ausgang :=
  if anstaltDesZustaendigenGerichts then .besteht else .nichtGeregelt

/-- § 183 Abs 1 Satz 2: Soweit dies, insbesondere im Interesse einer wirtschaftlichen Führung der Justizanstalten, notwendig ist, können weibliche Beschuldigte in der Justizanstalt eines benachbarten Gerichts angehalten werden. Hinreichend (Befugnis, nur für weibliche Beschuldigte): `ja` ergibt `besteht`, sonst `nichtGeregelt`, offen `offen`.
    * @key p183/abs1/satz2 -/
def anhaltungImBenachbartenGericht (weiblich : Bool) (notwendig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool weiblich) notwendig)

/-- § 183 Abs 2 Satz 1: Wenn dies zur Erreichung des Haftzwecks oder zur Wahrung der in § 182 enthaltenen Grundsätze notwendig ist, hat das Bundesministerium für Justiz die Zuständigkeit einer anderen Justizanstalt anzuordnen: Pflicht (`besteht`) des Bundesministeriums bei Notwendigkeit; für andere Stellen `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p183/abs2/satz1 -/
def anordnungAndereAnstalt (s : Stelle) (notwendig : Wertung) : Ausgang :=
  if s = .bundesministerJustiz then vonWertungHinreichend notwendig else .nichtGeregelt

/-- § 183 Abs 2 Satz 2: Eine solche Anordnung kann mit Zustimmung des Beschuldigten auch zur Vermeidung eines Überbelags getroffen werden. Hinreichend: Zustimmung und Überbelag (Wertung) ergeben `besteht`; sonst `nichtGeregelt`, bei offenem Überbelag `offen`.
    * @key p183/abs2/satz2 -/
def anordnungWegenUeberbelag (zustimmung : Bool) (ueberbelag : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool zustimmung) ueberbelag)

/-- § 183 Abs 3: Ab Beginn des Hauptverfahrens (§ 210 Abs 2) kann das Bundesministerium für Justiz die Zuständigkeit einer anderen als der nach Abs 1 bestimmten Justizanstalt innerhalb des Sprengels des zuständigen Oberlandesgerichts anordnen, wenn dies der besseren Auslastung der Vollzugseinrichtungen dient und weder eine Beeinträchtigung der Interessen des Angeklagten noch Nachteile für das Strafverfahren zu befürchten sind. Hinreichend: alle Teile zusammen (Kleene-„und“) ergeben `besteht`; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p183/abs3 -/
def anordnungAbHauptverfahren (hauptverfahrenBegonnen innerhalbDesOlgSprengels : Bool) (dientAuslastung beeintraechtigungOderNachteile : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.und (Wertung.ofBool hauptverfahrenBegonnen)
      (Wertung.und (Wertung.ofBool innerhalbDesOlgSprengels) (Wertung.und dientAuslastung (Wertung.nicht beeintraechtigungOderNachteile))))

/-- Der Zeitpunkt eines Haftortwechsels (§ 183 Abs 4). -/
inductive Wechsel where
  | vorDerAenderung
  | nachDerUeberstellung
  deriving DecidableEq, Repr

/-- Die Beteiligten, die beim Haftortwechsel zu hören oder zu verständigen sind. -/
inductive Beteiligter183 where
  | beschuldigter
  | staatsanwaltschaft
  | gericht
  | verteidiger
  | andere
  deriving DecidableEq, Repr

/-- § 183 Abs 4: Vor einer Änderung des Haftortes sind der Beschuldigte, die Staatsanwaltschaft und das Gericht zu hören; nach der Überstellung sind Staatsanwaltschaft, Gericht und der Verteidiger durch die nunmehr zuständige Justizanstalt unverzüglich zu verständigen: `besteht` für die genannten Beteiligten je Zeitpunkt; sonst `nichtGeregelt`.
    * @key p183/abs4 -/
def anhoerungOderVerstaendigung (w : Wechsel) (b : Beteiligter183) : Ausgang :=
  match w, b with
  | .vorDerAenderung, .beschuldigter => .besteht
  | .vorDerAenderung, .staatsanwaltschaft => .besteht
  | .vorDerAenderung, .gericht => .besteht
  | .nachDerUeberstellung, .staatsanwaltschaft => .besteht
  | .nachDerUeberstellung, .gericht => .besteht
  | .nachDerUeberstellung, .verteidiger => .besteht
  | _, _ => .nichtGeregelt

/-- § 183 Abs 5: Nach Rechtswirksamkeit der Anklage ist der Angeklagte, soweit die Zuständigkeit eines anderen Landesgerichts begründet wird, unverzüglich in die Justizanstalt des nunmehr zuständigen Landesgerichts zu überstellen: Pflicht (`besteht`) unter diesen beiden Voraussetzungen; sonst `nichtGeregelt`.
    * @key p183/abs5 -/
def ueberstellungNachAnklage (anklageRechtswirksam andereLandesgerichtZustaendig : Bool) : Ausgang :=
  if anklageRechtswirksam && andereLandesgerichtZustaendig then .besteht else .nichtGeregelt

/-! ## § 184: Ausführungen -/

/-- Der Zweck einer Ausführung auf Ersuchen (§ 184 Z 2). -/
inductive Ausfuehrungszweck where
  | verhandlung
  | tatrekonstruktion
  | kontradiktorischeEinvernahme
  | gegenueberstellung
  | augenschein
  | befundaufnahme
  | sonstiger
  deriving DecidableEq, Repr

/-- § 184 Satz 1 mit Z 1: Für Vernehmungen, Ausführungen und Überstellungen gelten §§ 97 und 98 StVG sinngemäß mit der Maßgabe, dass Vernehmungen auch dann in der Anstalt durchzuführen sind, wenn sie nicht vom Gericht oder von der Staatsanwaltschaft durchgeführt werden: Pflicht (`besteht`) für den in Untersuchungshaft angehaltenen Beschuldigten; sonst `nichtGeregelt`.
    * @key p184/t1/satz1
    * @key p184/z1 -/
def vernehmungInDerAnstalt (inUntersuchungshaft : Bool) : Ausgang :=
  if inUntersuchungshaft then .besteht else .nichtGeregelt

/-- § 184 Z 2: Ausführungen auf Ersuchen der Kriminalpolizei oder anderer Behörden (§ 98 Abs 1 StVG) sind nur auf Anordnung oder mit Zustimmung der Staatsanwaltschaft und nur zum Zweck der Teilnahme an Verhandlungen, Tatrekonstruktionen und anderen kontradiktorischen Einvernahmen, an Gegenüberstellungen, Augenscheinen sowie sonstigen Befundaufnahmen zulässig. Notwendige Bedingung (‚nur‘, beide Teile): Fehlt die Anordnung oder Zustimmung oder ist der Zweck ein anderer, `ausgeschlossen`; sonst `nichtGeregelt`.
    * @key p184/z2 -/
def ausfuehrungAufErsuchenZulaessig (anordnungOderZustimmungDerStaatsanwaltschaft : Bool) (zweck : Ausfuehrungszweck) : Ausgang :=
  if anordnungOderZustimmungDerStaatsanwaltschaft && zweck ≠ .sonstiger then .nichtGeregelt else .ausgeschlossen

/-! ## § 185: Getrennte Anhaltung -/

/-- Die Bereiche, in denen von der Trennung von Strafgefangenen abgesehen werden kann (§ 185 Abs 1 Satz 3). -/
inductive Bereich where
  | bewegungImFreien
  | arbeit
  | gottesdienst
  | veranstaltung
  | krankenbetreuung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 185 Abs 1 Satz 1 bis 3: Beschuldigte sollen nicht in Gemeinschaft mit Strafgefangenen untergebracht werden (Sollvorschrift, für sich `nichtGeregelt`); Beschuldigte, die sich das erste Mal in Haft befinden oder die nach § 183 Abs 3 in einer anderen Justizanstalt angehalten werden, sind jedenfalls getrennt anzuhalten (`besteht`); bei Bewegung im Freien, Arbeit, Gottesdienst, Veranstaltungen und Krankenbetreuung kann jedoch von der Trennung abgesehen werden, soweit sie nach den Einrichtungen nicht möglich ist (dann `nichtGeregelt`).
    * @key p185/abs1/satz1
    * @key p185/abs1/satz2
    * @key p185/abs1/satz3 -/
def trennungVonStrafgefangenenGeboten (erstesMalInHaft nach183Abs3Angehalten : Bool) (b : Bereich) (trennungNachEinrichtungenMoeglich : Bool) : Ausgang :=
  if !(erstesMalInHaft || nach183Abs3Angehalten) then .nichtGeregelt
  else if b ≠ .sonstiger && !trennungNachEinrichtungenMoeglich then .nichtGeregelt
  else .besteht

/-- § 185 Abs 2 Satz 1: Soweit das zur Erreichung der Haftzwecke erforderlich ist, sind der Beteiligung an derselben Straftat verdächtige Beschuldigte so anzuhalten, dass sie nicht miteinander verkehren können. Hinreichend: Verdächtige derselben Tat und Erforderlichkeit (Wertung) ergeben `besteht`; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p185/abs2/satz1 -/
def verkehrVerhindern (verdaechtigeDerselbenTat : Bool) (erforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool verdaechtigeDerselbenTat) erforderlich)

/-- § 185 Abs 2 Satz 2: Solange die Staatsanwaltschaft hierüber keine Entscheidung getroffen hat, sind solche Beschuldigte jedenfalls getrennt anzuhalten: `besteht`, solange keine Entscheidung vorliegt; danach `nichtGeregelt` (Satz 1).
    * @key p185/abs2/satz2 -/
def getrenntBisEntscheidung (verdaechtigeDerselbenTat staatsanwaltschaftHatEntschieden : Bool) : Ausgang :=
  if verdaechtigeDerselbenTat && !staatsanwaltschaftHatEntschieden then .besteht else .nichtGeregelt

/-- Von wem eine weibliche Beschuldigte oder die genannten Personen zu trennen sind (§ 185 Abs 3). -/
inductive Person where
  | weiblicheBeschuldigte
  | maennlicherBeschuldigter
  | maennlicherStrafgefangener
  | weiblicheStrafgefangene
  deriving DecidableEq, Repr

/-- § 185 Abs 3: Weibliche Beschuldigte sind in jedem Fall von männlichen Beschuldigten und männlichen Strafgefangenen getrennt unterzubringen: Trennung geboten (`besteht`) von diesen beiden Personengruppen; für weibliche Beschuldigte und Strafgefangene sagt der Satz nichts (`nichtGeregelt`).
    * @key p185/abs3 -/
def weiblicheGetrennt (von : Person) : Ausgang :=
  match von with
  | .maennlicherBeschuldigter => .besteht
  | .maennlicherStrafgefangener => .besteht
  | _ => .nichtGeregelt

/-- Wer durch die Trennungsvorschriften geschützt wird. -/
inductive Geschuetzter where
  | justizwacheorgan
  | beschuldigter
  deriving DecidableEq, Repr

/-- RS0135211 (OGH): Die Bestimmungen über die getrennte Anhaltung (§ 185 Abs 1 und § 129 StVG) bezwecken keinen Schutz eines Justizwacheorgans vor Verletzungen durch einen Häftling (`ausgeschlossen`); für andere sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p185/abs1/satz1
    * Rechtsprechung zu § 185 Abs 1 (RS0135211). -/
def schutzzweckDerTrennung : Geschuetzter → Ausgang
  | .justizwacheorgan => .ausgeschlossen
  | .beschuldigter => .nichtGeregelt

/-! ## § 186: Kleidung und Bedarfsgegenstände -/

/-- § 186 Abs 1 Satz 2: Angehaltene Beschuldigte sind berechtigt, eigene Kleidung zu tragen, soweit die regelmäßige Reinigung in der Anstalt möglich ist oder außerhalb der Anstalt durch deren Vermittlung besorgt werden kann: das Recht (`besteht`) besteht bei Reinigungsmöglichkeit, sonst `ausgeschlossen`.
    * @key p186/abs1/satz2 -/
def eigeneKleidung (reinigungInOderDurchVermittlungMoeglich : Bool) : Ausgang :=
  rechtSoweit (Wertung.ofBool reinigungInOderDurchVermittlungMoeglich)

/-- Die Anlässe, für die Kleidung zur Verfügung zu stellen ist (§ 186 Abs 1 Satz 3). -/
inductive Kleidungsanlass where
  | verhandlungVorGericht
  | ausfuehrung
  | ueberstellungMitOeffentlichenVerkehrsmitteln
  | sonstiger
  deriving DecidableEq, Repr

/-- § 186 Abs 1 Satz 3: Verfügt ein angehaltener Beschuldigter über keine geeignete Kleidung, so ist ihm eine solche für Verhandlungen vor Gericht, für Ausführungen und für Überstellungen mit öffentlichen Verkehrsmitteln zur Verfügung zu stellen: Pflicht (`besteht`) bei fehlender Kleidung und einem dieser Anlässe; sonst `nichtGeregelt`.
    * @key p186/abs1/satz3 -/
def kleidungZurVerfuegung (hatGeeigneteKleidung : Bool) (a : Kleidungsanlass) : Ausgang :=
  if !hatGeeigneteKleidung && a ≠ .sonstiger then .besteht else .nichtGeregelt

/-- § 186 Abs 2: Angehaltene Beschuldigte sind berechtigt, sich auf eigene Kosten Bedarfsgegenstände, Dienstleistungen und andere Annehmlichkeiten zu verschaffen, soweit dies mit dem Haftzweck vereinbar ist und weder die Sicherheit gefährdet noch die Ordnung in der Anstalt erheblich beeinträchtigt oder Mithäftlinge belästigt. Das Recht (`besteht`) besteht, wenn alle vier Bedingungen erfüllt sind (Kleene-„und“); sonst `ausgeschlossen`, bei offener Wertung `offen`.
    * @key p186/abs2 -/
def bedarfsgegenstaendeBerechtigt (mitHaftzweckVereinbar sicherheitGefaehrdet ordnungErheblichBeeintraechtigt mithaeftlingeBelaestigt : Wertung) : Ausgang :=
  rechtSoweit (Wertung.und mitHaftzweckVereinbar
    (Wertung.und (Wertung.nicht sicherheitGefaehrdet) (Wertung.und (Wertung.nicht ordnungErheblichBeeintraechtigt) (Wertung.nicht mithaeftlingeBelaestigt))))

/-! ## § 187: Arbeit und Arbeitsvergütung -/

/-- § 187 Abs 1 Satz 1: Angehaltene Beschuldigte sind zur Arbeit nicht verpflichtet: Für einen angehaltenen Beschuldigten besteht keine Arbeitspflicht (`ausgeschlossen`); sonst `nichtGeregelt`.
    * @key p187/abs1/satz1 -/
def arbeitspflicht (angehalten : Bool) : Ausgang :=
  if angehalten then .ausgeschlossen else .nichtGeregelt

/-- § 187 Abs 1 Satz 2: Ein arbeitsfähiger Beschuldigter kann jedoch unter den für Strafgefangene geltenden Bedingungen (§§ 44 bis 55 StVG) arbeiten, wenn er sich dazu bereit erklärt und Nachteile für das Verfahren nicht zu befürchten sind. Hinreichend (Befugnis): alle Teile ergeben `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p187/abs1/satz2 -/
def arbeitMoeglich (arbeitsfaehig bereit : Bool) (nachteileFuerDasVerfahrenZuBefuerchten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool (arbeitsfaehig && bereit)) (Wertung.nicht nachteileFuerDasVerfahrenZuBefuerchten))

/-- § 187 Abs 2 Satz 1: Die Arbeitsvergütung ist dem Beschuldigten nach Abzug des Vollzugskostenbeitrags (§ 32 Abs 2 und 3 StVG) zur Gänze als Hausgeld gutzuschreiben (Cent); der Beitrag darf die Vergütung nicht übersteigen.
    * @key p187/abs2/satz1 -/
def hausgeld (verguetungCent : Nat) (kostenbeitragCent : { k : Nat // k ≤ verguetungCent }) : Nat :=
  verguetungCent - kostenbeitragCent.val

/-- Der Ausgang des Strafverfahrens (§ 187 Abs 2 Satz 2). -/
inductive Verfahrensausgang where
  | freispruch
  | ruecktrittVonVerfolgung
  | einstellung
  | verurteilung
  deriving DecidableEq, Repr

/-- § 187 Abs 2 Satz 2: Im Fall eines Freispruchs, des Rücktritts von Verfolgung oder einer Einstellung des Strafverfahrens ist dem Beschuldigten der einbehaltene Vollzugskostenbeitrag auszuzahlen (`besteht`); bei Verurteilung sagt der Satz nichts (`nichtGeregelt`).
    * @key p187/abs2/satz2 -/
def kostenbeitragAuszuzahlen : Verfahrensausgang → Ausgang
  | .freispruch => .besteht
  | .ruecktrittVonVerfolgung => .besteht
  | .einstellung => .besteht
  | .verurteilung => .nichtGeregelt

/-- § 187 Abs 4 Satz 1: Angehaltene Beschuldigte dürfen sich auf ihre Kosten selbst beschäftigen, soweit dies mit dem Haftzweck vereinbar ist und die Ordnung in der Anstalt nicht stört: das Recht (`besteht`) besteht, wenn beides erfüllt ist (Kleene-„und“); sonst `ausgeschlossen`, bei offener Wertung `offen`.
    * @key p187/abs4/satz1 -/
def selbstbeschaeftigungErlaubt (mitHaftzweckVereinbar ordnungGestoert : Wertung) : Ausgang :=
  rechtSoweit (Wertung.und mitHaftzweckVereinbar (Wertung.nicht ordnungGestoert))

/-- § 187 Abs 4 Satz 2: Aus dieser Beschäftigung erzielte Einkünfte sind dem Hausgeld gutzuschreiben: Pflicht (`besteht`) für Einkünfte aus der Selbstbeschäftigung; sonst `nichtGeregelt`.
    * @key p187/abs4/satz2 -/
def einkuenfteAlsHausgeld (ausSelbstbeschaeftigung : Bool) : Ausgang :=
  if ausSelbstbeschaeftigung then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 181a: Auf Antrag, bei Opfern nach § 65 Abs 1 Z 1 lit a oder besonders schutzbedürftigen Opfern ist das Opfer zu verständigen; ohne beides `nichtGeregelt`, bei offener Schutzbedürftigkeit `offen`; die Justizanstalt verständigt die Staatsanwaltschaft, diese das Opfer. -/
theorem flucht_beispiele :
    opferVonFluchtZuVerstaendigen true false .nein = .besteht ∧ opferVonFluchtZuVerstaendigen false true .nein = .besteht ∧
    opferVonFluchtZuVerstaendigen false false .ja = .besteht ∧ opferVonFluchtZuVerstaendigen false false .nein = .nichtGeregelt ∧
    opferVonFluchtZuVerstaendigen false false .offen = .offen ∧
    verstaendigungspflicht .justizanstalt .staatsanwaltschaft = .besteht ∧ verstaendigungspflicht .staatsanwaltschaft .opfer = .besteht ∧
    verstaendigungspflicht .justizanstalt .opfer = .nichtGeregelt ∧ verstaendigungspflicht .opfer .staatsanwaltschaft = .nichtGeregelt := by
  decide

/-- Beispiele zu § 182 Abs 1 und 2: Beschränkungen nur bei gesetzlicher Zulässigkeit und Notwendigkeit für den Haftzweck oder Sicherheit und Ordnung; fehlt eines, ist es `ausgeschlossen`; sind beide gegeben, bleibt es bei `nichtGeregelt`; die Angleichung nach Möglichkeit. -/
theorem beschraenkung_vollzug_beispiele :
    beschraenkungZulaessig .ja .ja .nein = .nichtGeregelt ∧ beschraenkungZulaessig .ja .nein .ja = .nichtGeregelt ∧
    beschraenkungZulaessig .nein .ja .ja = .ausgeschlossen ∧ beschraenkungZulaessig .ja .nein .nein = .ausgeschlossen ∧
    beschraenkungZulaessig .ja .offen .nein = .offen ∧
    angleichungGeboten .ja = .besteht ∧ angleichungGeboten .nein = .nichtGeregelt ∧ angleichungGeboten .offen = .offen := by
  decide

/-- Beispiele zu § 182 Abs 3a: Waffengebrauch nur bei Verdacht eines Verbrechens (vorsätzlich, Drohung über drei Jahre = 36 Monate) und besonderer Gefahr; bei einem Vergehen (36 Monate) oder fehlender Gefahr `ausgeschlossen`. -/
theorem waffengebrauch_beispiele :
    waffengebrauchZulaessig true (.freiheitsstrafeMonate 0 37) .ja = .nichtGeregelt ∧
    waffengebrauchZulaessig true (.freiheitsstrafeMonate 0 36) .ja = .ausgeschlossen ∧
    waffengebrauchZulaessig false (.freiheitsstrafeMonate 0 120) .ja = .ausgeschlossen ∧
    waffengebrauchZulaessig true (.freiheitsstrafeMonate 0 37) .nein = .ausgeschlossen ∧
    waffengebrauchZulaessig true (.freiheitsstrafeMonate 0 37) .offen = .offen := by
  decide

/-- Beispiele zu § 182 Abs 4 und 5 sowie zur Vollzugsuntauglichkeit: Das Strafvollzugsgesetz gilt dem Sinn nach, wo die StPO nichts anderes bestimmt (sonst nicht geregelt, kein Ausschluss; offen bleibt offen); die Vorschriften gelten für alle Anhaltungen in einer Justizanstalt; die Vollzugsuntauglichkeit ist nicht zu prüfen (RS0113913). -/
theorem strafvollzug_beispiele :
    strafvollzugsgesetzGilt .nein = .besteht ∧ strafvollzugsgesetzGilt .ja = .nichtGeregelt ∧ strafvollzugsgesetzGilt .offen = .offen ∧
    vollzugsbestimmungenGelten true .nein = .besteht ∧ vollzugsbestimmungenGelten true .ja = .nichtGeregelt ∧
    vollzugsbestimmungenGelten true .offen = .offen ∧ vollzugsbestimmungenGelten false .nein = .nichtGeregelt ∧
    vollzugsuntauglichkeitPruefbar .vollzugsuntauglichkeit = .ausgeschlossen ∧ vollzugsuntauglichkeitPruefbar .anderes = .nichtGeregelt := by
  decide

/-- Beispiele zu § 183: Anhaltung im zuständigen Gericht; Frauen im benachbarten Gericht; die Anordnung des Bundesministeriums; Überbelag nur mit Zustimmung; ab dem Hauptverfahren innerhalb des Sprengels; Anhörung vor und Verständigung nach dem Wechsel; Überstellung nach der Anklage. -/
theorem haftort_beispiele :
    anhaltungImZustaendigenGericht true = .besteht ∧ anhaltungImZustaendigenGericht false = .nichtGeregelt ∧
    anhaltungImBenachbartenGericht true .ja = .besteht ∧ anhaltungImBenachbartenGericht false .ja = .nichtGeregelt ∧
    anhaltungImBenachbartenGericht true .offen = .offen ∧
    anordnungAndereAnstalt .bundesministerJustiz .ja = .besteht ∧ anordnungAndereAnstalt .gericht .ja = .nichtGeregelt ∧
    anordnungAndereAnstalt .bundesministerJustiz .nein = .nichtGeregelt ∧
    anordnungWegenUeberbelag true .ja = .besteht ∧ anordnungWegenUeberbelag false .ja = .nichtGeregelt ∧
    anordnungAbHauptverfahren true true .ja .nein = .besteht ∧ anordnungAbHauptverfahren false true .ja .nein = .nichtGeregelt ∧
    anordnungAbHauptverfahren true true .ja .ja = .nichtGeregelt ∧ anordnungAbHauptverfahren true true .ja .offen = .offen ∧
    anhoerungOderVerstaendigung .vorDerAenderung .beschuldigter = .besteht ∧ anhoerungOderVerstaendigung .vorDerAenderung .verteidiger = .nichtGeregelt ∧
    anhoerungOderVerstaendigung .nachDerUeberstellung .verteidiger = .besteht ∧ anhoerungOderVerstaendigung .nachDerUeberstellung .beschuldigter = .nichtGeregelt ∧
    ueberstellungNachAnklage true true = .besteht ∧ ueberstellungNachAnklage true false = .nichtGeregelt ∧
    ueberstellungNachAnklage false true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 184: Vernehmungen in der Anstalt; Ausführungen auf Ersuchen nur mit Anordnung oder Zustimmung der Staatsanwaltschaft und für einen der genannten Zwecke (sonst ausgeschlossen). -/
theorem ausfuehrung_beispiele :
    vernehmungInDerAnstalt true = .besteht ∧ vernehmungInDerAnstalt false = .nichtGeregelt ∧
    ausfuehrungAufErsuchenZulaessig true .verhandlung = .nichtGeregelt ∧ ausfuehrungAufErsuchenZulaessig true .gegenueberstellung = .nichtGeregelt ∧
    ausfuehrungAufErsuchenZulaessig false .verhandlung = .ausgeschlossen ∧ ausfuehrungAufErsuchenZulaessig true .sonstiger = .ausgeschlossen := by
  decide

/-- Beispiele zu § 185: Erstmals Inhaftierte und nach § 183 Abs 3 Angehaltene sind getrennt, außer in den genannten Bereichen, soweit die Einrichtungen es nicht zulassen; sonst bleibt es bei der Sollvorschrift (`nichtGeregelt`); Tatverdächtige bis zur Entscheidung der Staatsanwaltschaft; Frauen von Männern; kein Schutz des Justizwacheorgans. -/
theorem trennung_vollzug_beispiele :
    trennungVonStrafgefangenenGeboten true false .sonstiger true = .besteht ∧ trennungVonStrafgefangenenGeboten false true .sonstiger true = .besteht ∧
    trennungVonStrafgefangenenGeboten false false .sonstiger true = .nichtGeregelt ∧
    trennungVonStrafgefangenenGeboten true false .arbeit false = .nichtGeregelt ∧ trennungVonStrafgefangenenGeboten true false .arbeit true = .besteht ∧
    trennungVonStrafgefangenenGeboten true false .sonstiger false = .besteht ∧
    verkehrVerhindern true .ja = .besteht ∧ verkehrVerhindern true .nein = .nichtGeregelt ∧ verkehrVerhindern false .ja = .nichtGeregelt ∧
    verkehrVerhindern true .offen = .offen ∧
    getrenntBisEntscheidung true false = .besteht ∧ getrenntBisEntscheidung true true = .nichtGeregelt ∧ getrenntBisEntscheidung false false = .nichtGeregelt ∧
    weiblicheGetrennt .maennlicherBeschuldigter = .besteht ∧ weiblicheGetrennt .maennlicherStrafgefangener = .besteht ∧
    weiblicheGetrennt .weiblicheStrafgefangene = .nichtGeregelt ∧
    schutzzweckDerTrennung .justizwacheorgan = .ausgeschlossen ∧ schutzzweckDerTrennung .beschuldigter = .nichtGeregelt := by
  decide

/-- Beispiele zu § 186: Eigene Kleidung nur bei Reinigungsmöglichkeit; Kleidung für Verhandlungen, Ausführungen und Überstellungen mit öffentlichen Verkehrsmitteln, wenn keine geeignete vorhanden ist; Bedarfsgegenstände nur, wenn alle Bedingungen erfüllt sind. -/
theorem kleidung_beispiele :
    eigeneKleidung true = .besteht ∧ eigeneKleidung false = .ausgeschlossen ∧
    kleidungZurVerfuegung false .verhandlungVorGericht = .besteht ∧ kleidungZurVerfuegung false .ausfuehrung = .besteht ∧
    kleidungZurVerfuegung false .ueberstellungMitOeffentlichenVerkehrsmitteln = .besteht ∧ kleidungZurVerfuegung true .ausfuehrung = .nichtGeregelt ∧
    kleidungZurVerfuegung false .sonstiger = .nichtGeregelt ∧
    bedarfsgegenstaendeBerechtigt .ja .nein .nein .nein = .besteht ∧ bedarfsgegenstaendeBerechtigt .nein .nein .nein .nein = .ausgeschlossen ∧
    bedarfsgegenstaendeBerechtigt .ja .ja .nein .nein = .ausgeschlossen ∧ bedarfsgegenstaendeBerechtigt .ja .nein .ja .nein = .ausgeschlossen ∧
    bedarfsgegenstaendeBerechtigt .ja .nein .nein .ja = .ausgeschlossen ∧ bedarfsgegenstaendeBerechtigt .ja .nein .nein .offen = .offen := by
  decide

/-- Beispiele zu § 187: Keine Arbeitspflicht; Arbeit bei Arbeitsfähigkeit, Bereitschaft und ohne Nachteile; Hausgeld nach Abzug (1000 Cent Vergütung, 250 Cent Beitrag: 750 Cent); Auszahlung des Beitrags bei Freispruch, Rücktritt und Einstellung, nicht bei Verurteilung; Selbstbeschäftigung und ihre Einkünfte. -/
theorem arbeit_vollzug_beispiele :
    arbeitspflicht true = .ausgeschlossen ∧ arbeitspflicht false = .nichtGeregelt ∧
    arbeitMoeglich true true .nein = .besteht ∧ arbeitMoeglich true false .nein = .nichtGeregelt ∧ arbeitMoeglich false true .nein = .nichtGeregelt ∧
    arbeitMoeglich true true .ja = .nichtGeregelt ∧ arbeitMoeglich true true .offen = .offen ∧
    hausgeld 1000 ⟨250, by decide⟩ = 750 ∧ hausgeld 1000 ⟨0, by decide⟩ = 1000 ∧ hausgeld 1000 ⟨1000, by decide⟩ = 0 ∧
    kostenbeitragAuszuzahlen .freispruch = .besteht ∧ kostenbeitragAuszuzahlen .ruecktrittVonVerfolgung = .besteht ∧
    kostenbeitragAuszuzahlen .einstellung = .besteht ∧ kostenbeitragAuszuzahlen .verurteilung = .nichtGeregelt ∧
    selbstbeschaeftigungErlaubt .ja .nein = .besteht ∧ selbstbeschaeftigungErlaubt .nein .nein = .ausgeschlossen ∧
    selbstbeschaeftigungErlaubt .ja .ja = .ausgeschlossen ∧ selbstbeschaeftigungErlaubt .ja .offen = .offen ∧
    einkuenfteAlsHausgeld true = .besteht ∧ einkuenfteAlsHausgeld false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VollzugUntersuchungshaft
