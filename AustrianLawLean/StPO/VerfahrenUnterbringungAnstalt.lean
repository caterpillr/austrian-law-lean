import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.UnterbringungVerfahren
import AustrianLawLean.StPO.EntscheidungDurchUrteil
import AustrianLawLean.StPO.VorlaeufigeUnterbringung

/-!
# Verfahren zur Unterbringung nach §§ 22, 23 StGB und zum Tätigkeitsverbot (§§ 435, 437 bis 442 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 435 (`NOR40250152`), § 437 (`NOR40250153`), § 438 (`NOR40250154`), § 439 (`NOR40250155`), § 440 (`NOR40250156`), § 441 (`NOR40250157`), § 442 (`NOR40250158`). § 436 StPO gehört nicht zu diesem Paket.

Das Modul rechnet **den Weg der Entscheidung** (§ 435 Abs 1: im Strafurteil, bei selbständiger Anordnung im Urteil nach § 441), **die Anfechtung** (§ 435 Abs 2: Nichtigkeitsbeschwerde und Berufung, welche Rüge für welchen Gegenstand mit den Brücken zu `EntscheidungDurchUrteil.Gegenstand`), **den Antrag** (§ 437: in der Anklage, Anordnung auch ohne Antrag; § 441: selbständiger Antrag), **die vorläufige Unterbringung** (§ 438 mit der Brücke zu `Haft.pruefeUhaft`; § 442 mit den Brücken zu `Haft.haftgrund` und zu `VorlaeufigeUnterbringung`), **die Nichtigkeit der Hauptverhandlung** (§ 439: Verteidiger, Erörterung des Tätigkeitsverbots, Beiziehung eines Sachverständigen; das Absehen wegen der Strafhöhe mit der Brücke zu `StGB.VorbeugendeMassnahmen.absehen22`) und **den gesetzlichen Vertreter** (§ 440 mit der Brücke zu `EntscheidungDurchUrteil.bekanntmachungAnVertreter`).

Zitate:
* **§ 435 StPO:**
  * § 435 Abs 1: „Über die Anwendung der in den § 22, § 23 und § 220b StGB vorgesehenen vorbeugenden Maßnahmen ist in der Regel (§ 441) im Strafurteil zu entscheiden.“
  * § 435 Abs 2: „Die Anordnung der Unterbringung in einer der in diesen Bestimmungen genannten Anstalten oder ihr Unterbleiben sowie die Anordnung eines Tätigkeitsverbotes oder deren Unterbleiben bilden einen Teil des Ausspruches über die Strafe und können zugunsten und zum Nachteil des Verurteilten mit Nichtigkeitsbeschwerde und mit Berufung angefochten werden.“
* **§ 437 StPO:**
  * § 437 Satz 1: „Einen Antrag auf Unterbringung in einer der in den § 22 und § 23 StGB vorgesehenen Anstalten oder auf Anordnung eines Tätigkeitsverbotes hat die Staatsanwaltschaft in der Anklage zu stellen.“
  * § 437 Satz 2: „Das Gericht kann jedoch auch ohne einen solchen Antrag die Unterbringung oder das Tätigkeitsverbot anordnen.“
* **§ 438 StPO:**
  * § 438 Satz 1: „Liegen hinreichende Gründe für die Annahme, dass die Voraussetzungen des § 22 StGB gegeben seien, und Haftgründe (§ 173 Abs. 2 und 6) vor, kann der Beschuldigte aber nicht ohne Schwierigkeiten in einer Justizanstalt angehalten werden, so ist mit Beschluss anzuordnen, dass die Untersuchungshaft durch vorläufige Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher zu vollziehen ist.“ (Der Verweis auf § 173 Abs 6 geht ins Leere: Abs 6 ist laut RIS durch den VfGH aufgehoben, BGBl. I Nr. 1/2023; es bleiben die Haftgründe des Abs 2.)
  * § 438 Satz 2: „Auf den Vollzug der Untersuchungshaft sind in diesem Fall die Bestimmungen über den Vollzug dieser vorbeugenden Maßnahmen dem Sinne nach anzuwenden.“
  * § 438 Satz 3: „Auf den Vollzug der Untersuchungshaft sind in diesem Fall die Bestimmungen über den Vollzug dieser vorbeugenden Maßnahmen dem Sinne nach anzuwenden.“
* **§ 439 StPO:**
  * § 439 Abs 1 Satz 1: „Die Anordnung der in den § 22 und § 23 StGB vorgesehenen vorbeugenden Maßnahmen ist nichtig, wenn nicht während der ganzen Hauptverhandlung ein Verteidiger des Beschuldigten anwesend war.“
  * § 439 Abs 1 Satz 2: „Die Anordnung eines Tätigkeitsverbotes (§ 220b StGB) ist nichtig, wenn deren Voraussetzungen in der Hauptverhandlung nicht erörtert wurden.“
  * § 439 Abs 2: „Die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder in einer Anstalt für gefährliche Rückfallstäter darf bei sonstiger Nichtigkeit überdies nur nach Beiziehung zumindest eines Sachverständigen (§ 430 Abs. 1 Z 2) angeordnet werden.“
  * § 439 Abs 3: „Sieht das Gericht von der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher wegen der Höhe der ausgesprochenen Strafe ab (§ 22 Abs. 2 StGB), so hat es diesen Umstand in den Entscheidungsgründen auszusprechen.“
* **§ 440 StPO:**
  * § 440: „Hat der Beschuldigte einen gesetzlichen Vertreter, so ist in einem Verfahren, in dem hinreichende Gründe für die Annahme der Voraussetzungen des § 22 oder § 23 StGB vorliegen, § 434c sinngemäß anzuwenden.“
* **§ 441 StPO:**
  * § 441 Abs 1 Satz 1: „Liegen hinreichende Gründe für die Annahme vor, dass die Voraussetzungen für die selbständige Anordnung der in den § 22, § 23 und § 220b StGB vorgesehenen vorbeugenden Maßnahmen gegeben seien (§ 65 Abs. 5 StGB), so hat die Staatsanwaltschaft einen Antrag auf Anordnung einer der in diesen Bestimmungen genannten vorbeugenden Maßnahmen zu stellen.“
  * § 441 Abs 1 Satz 2: „Für diesen Antrag gelten die Bestimmungen über die Anklageschrift dem Sinne nach.“
  * § 441 Abs 2: „§ 439 Abs. 1 und 2 sowie § 440 gelten in diesem Fall sinngemäß.“
* **§ 442 StPO:**
  * § 442 Satz 1: „Liegt einer der im § 173 Abs. 2 genannten Haftgründe vor, so ist die vorläufige Anhaltung des Betroffenen in einer der im § 441 Abs. 1 genannten Anstalten anzuordnen.“ (Der Verweis betrifft § 173 Abs 2; Abs 6 ist, wie bei § 438, aufgehoben.)
  * § 442 Satz 2: „§ 432 und § 433 gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 435: 22 (gelesen: 10); § 437: 4 (gelesen: 4); § 438: 0; § 439: 16 (gelesen: 10); § 440: 1 (gelesen: 1); § 441: 4 (gelesen: 4); § 442: 0. **Bei § 435 sind 12, bei § 439 sind 6 weitere Treffer nicht gelesen.** Dass das RIS zu §§ 438 und 442 nichts unter dieser Norm verzeichnet, heißt nicht, dass es dazu keine Rechtsprechung gibt, die sie anders zitiert (nicht geprüft). Nicht abgefragt: VwGH und VfGH. Die Zählung des Gesetzes hat sich geändert (Maßnahmenvollzugsanpassungsgesetz 2022): Rechtssätze mit früherem § 438 betreffen heute § 437 Satz 2.
* § 435, OGH **RS0101735** (`ECLI:AT:OGH0002:1990:RS0101735`, 11Os51/90; 13Os138/15s; 2016-01-27): »Über die Anwendung der in den §§ 21 Abs 2; 22 und 23 StGB vorgesehenen vorbeugenden Maßnahmen ist - mit Ausnahme der Fälle einer Entscheidung durch selbständiges Urteil: § 441 StPO - im Strafurteil zu entscheiden; eine Entscheidung in Beschlußform ist demnach jedenfalls verfehlt.« Gerechnet in `entscheidungswegZulaessig` (im Strafurteil, ausgenommen die selbständige Anordnung nach § 441; eine Entscheidung in Beschlussform ist verfehlt; der Rechtssatz ist von 1990 und wird bis 2016 bestätigt, der Wortlaut der früheren Fassung wurde nicht abgerufen: Lesart als Eingabe).
* § 441, OGH **RS0101787** (`ECLI:AT:OGH0002:1977:RS0101787`, 9Os84/77; 1977-07-26): »Die selbständige Anordnung einer vorbeugenden Maßnahme in einem objektiven Verfahren gemäß § 441 StPO hat in Urteilsform zu erfolgen.« Gerechnet in `entscheidungswegZulaessig` (die selbständige Anordnung im objektiven Verfahren nach § 441 hat in Urteilsform zu erfolgen).
* § 435, OGH **RS0090075** (`ECLI:AT:OGH0002:1983:RS0090075`, 13Os25/83; 11Os30/88; 11Os109/91; 12Os126/05d; 14Os104/17a; 2017-12-12): »Nur die gesetzlich beschriebenen (zwingenden) materiellrechtlichen Voraussetzungen des § 22 StGB sind nach der Z 11 des § 281 Abs 1 StPO überprüfbar. Die Ermessensentscheidung betreffend die Gefährlichkeit des Täters (§ 22 Abs 1, letzter Halbsatz, StGB) und die Erfolgsaussicht einer Entwöhnung (§ 22 Abs 2 Ende StGB) ist wie jene Entscheidung des Gerichts auf dem Sanktionsbereich, die sich im Rahmen des ihm eingeräumten Ermessen bewegt, nur mit Berufung bekämpfbar.« Gerechnet in `ruegeBeiMassnahme` (nur die zwingenden Voraussetzungen des § 22 StGB sind nach Z 11 überprüfbar; Gefährlichkeit und Erfolgsaussicht der Entwöhnung nur mit Berufung; zur früheren Fassung des Abs 2, vor dem Maßnahmenvollzugsanpassungsgesetz 2022: Lesart in der Brücke zu `EntscheidungDurchUrteil.ruegeZulaessig`).
* § 435, OGH **RS0090487** (`ECLI:AT:OGH0002:1975:RS0090487`, 13Os92/75; 11Os145/75; 11Os11/76; 13Os54/76; 12Os29/76; 12Os53/76; 12Os47/76; 10Os56/76; 12Os89/76; 11Os133/76; 12Os94/76; 9Os12/77; 10Os5/77; 9Os84/77; 10Os180/77; 10Os147/78; 12Os72/79; 12Os161/79; 10Os162/79; 9Os70/80; 9Os137/80; 12Os177/80; 12Os83/81; 9Os155/82; 10Os17/83; 13Os25/83; 11Os167/83; 11Os149/84; 13Os100/85; 13Os148/85; 11Os52/86; 12Os26/86; 12Os21/86; 12Os157/86; 11Os130/86; 13Os9/87; 10Os26/87; 14Os129/88; 13Os46/89; 12Os153/88; 14Os92/91; 14Os111/93; 15Os192/93; 12Os181/94; 11Os75/97; 13Os134/97; 12Os167/98; 14Os42/00; 13Os84/00; 15Os108/14t; 2014-10-01): »Anfechtung der Entscheidung über Anordnung der Anstaltsunterbringung (hier gemäß § 23 StGB) wegen Nichtigkeit (§§ 281 Abs 1 Z 11, 345 Abs 1 Z 13 StPO) nur bei Verletzung materiellrechtlicher Vorschriften, die dem richterlichen Ermessen keinen Spielraum lassen, so etwa wenn die Grundvoraussetzungen für eine solche Anstaltsunterbringung (§ 23 Abs 1 Z 1 und 2 StGB) nicht festgestellt wären oder nach den vorliegenden Feststellungen nicht zutreffen würden.« Gerechnet in `ruegeBeiMassnahme` (die Grundvoraussetzungen des § 23 StGB mit Nichtigkeitsbeschwerde, die Gefährlichkeitsprognose nur mit Berufung; ebenso RS0090075).
* § 435, OGH **RS0090062** (`ECLI:AT:OGH0002:1976:RS0090062`, 12Os106/76; 11Os170/76; 13Os94/77; 13Os119/77; 10Os189/77; 12Os117/78; 13Os22/79; 12Os88/79; 9Os145/80; 12Os26/86; 12Os157/86; 11Os21/87; 10Os43/87; 11Os93/87; 14Os92/91; 15Os53/95; 1995-05-11): »In Ansehung solcher (Tatsachenfeststellungen) Feststellungen, die für die Beurteilung maßgeblich sind, ob das Gericht durch die Entscheidung über die vorbeugende Maßnahme (§§ 21 Abs 2, 22 und 23 StGB) seine Befugnisse überschritten hat (§ 281 Abs 1 Z 11 StPO), ist eine Anfechtung des Urteils auch aus den Nichtigkeitsgründen der Z 4 und 5 des § 281 Abs 1 StPO zulässig. Konkret bejaht in bezug auf Feststellungen zur Frage, ob der Rechtsbrecher dem Missbrauch eines berauschenden Mittels ergeben ist (§ 22 Abs 1 StGB).« Gerechnet in `ruegeBeiMassnahme` (die Tatsachenfeststellungen zu Befugnisüberschreitung auch mit Mängelrüge anfechtbar, Z 5; Z 4 ist hier nicht Teil des Rügemodells).
* § 435, OGH **RS0090065** (`ECLI:AT:OGH0002:1976:RS0090065`, 12Os146/76; 12Os123/76; 12Os78/77; 10Os107/77; 13Os165/78; 10Os122/79; 11Os62/80; 9Os157/80; 13Os79/84; 11Os33/85; 11Os169/86; 11Os42/87; 13Os111/87; 12Os55/88; 14Os105/88; 13Os143/89; 12Os45/92 (12Os46/92); 13Os1/93; 14Os191/93; 14Os47/94 (14Os48/94); 12Os2/96; 14Os32/96 (14Os38/96); 14Os46/03; 2003-05-13): »Das Unterbleiben der Unterbringungsanordnung kann vom Angeklagten, weil es ihm nicht zum Nachteil gereicht, mit Nichtigkeitsbeschwerde nicht bekämpft werden.« Gerechnet in `nichtigkeitsbeschwerdeGegenUnterbleiben` (das Unterbleiben der Anordnung kann der Angeklagte, weil es ihm nicht zum Nachteil gereicht, nicht mit Nichtigkeitsbeschwerde bekämpfen; gereicht es ihm zum Nachteil, sagt der Rechtssatz nichts).
* § 435, OGH **RS0100108** (`ECLI:AT:OGH0002:1979:RS0100108`, 13Os22/79; 12Os32/12s; 13Os67/13x; 15Os12/15a; 15Os10/18m; 14Os55/20z; 11Os40/22z; 12Os124/23m; 13Os93/25p; 14Os10/26s; 15Os103/25y; 15Os118/25d; 13Os31/26x; 13Os44/26h; 2026-05-27): »Bei Aufhebung der Anstaltsunterbringung (hier: nach § 21 Abs 2 StGB) ist im Hinblick auf den faktischen Zusammenhang (§ 289 StPO) auch der übrige Strafausspruch aufzuheben.« Gerechnet in `strafausspruchMitaufzuheben` (bei Aufhebung der Anstaltsunterbringung ist wegen des faktischen Zusammenhangs nach § 289 der übrige Strafausspruch aufzuheben; der Rechtssatz nennt § 21 Abs 2 StGB und wird bis 2026 bestätigt).
* § 435, OGH **RS0099430** (`ECLI:AT:OGH0002:1987:RS0099430`, 10Os43/87; 14Os54/09m; 14Os3/11i; 15Os104/14d; 12Os130/14f; 15Os171/18p; 2019-02-27): »Die Nichterledigung (oder Abweisung) von Beweisanträgen, die (ersichtlich) nur für die Gefährlichkeitsprognose erhebliche Umstände betreffen, vermag von vornherein keine Nichtigkeit nach § 281 Abs 1 Z 4 StPO zu bewirken.« Gerechnet in `nichtigkeitDurchBeweisantrag` (Beweisanträge, die nur für die Gefährlichkeitsprognose erheblich sind, begründen keine Nichtigkeit nach Z 4).
* § 437, OGH **RS0101757** (`ECLI:AT:OGH0002:1991:RS0101757`, 12Os1/91 (12Os2/91); 12Os73/09s; 2009-07-02): »Im Fall einer ohne Antragstellung angeordneten Unterbringung hat das Gericht die Prozessparteien auf die Absicht, allenfalls eine solche vorbeugende Maßnahme anzuordnen, zeitgerecht hinzuweisen und eine auf die Unterbringung bezogene Begutachtung zu veranlassen, um den Prozessparteien auch hier die Möglichkeit einer Stellungnahme zum Gutachten vor der Entscheidung zu wahren. Der Ausdruck "Beiziehung" bedeutet nicht notwendig, dass der Sachverständige sein Gutachten in der Hauptverhandlung erstatten müsste; eine Verlesung des Gutachtens gemäß § 252 Abs 1 Z 4 StPO könnte genügen (EvBl 1982/151).« Gerechnet in `hinweisUndBegutachtung` (bei Anordnung ohne Antrag ist auf die Absicht zeitgerecht hinzuweisen und eine Begutachtung zu veranlassen).
* § 437, OGH **RS0101762** (`ECLI:AT:OGH0002:1987:RS0101762`, 15Os145/87; 1987-09-29): »Die Zulässigkeit einer Unterbringungsanordnung auch ohne einen darauf abzielenden Antrag des Anklägers gilt im Anklageverfahren uneingeschränkt und dispensiert nicht bloß vom Erfordernis eines schon in der Anklageschrift zu stellenden Einweisungsantrags; § 437 erster Satz StPO, wonach der Ankläger gegebenenfalls seine Absicht, einen Einweisungsantrag nach § 21 Abs 2 StGB zu stellen, in der Anklageschrift zu erklären hat, zielt lediglich darauf ab, die Vorbereitung der Hauptverhandlung zu erleichtern, und ist nicht sanktioniert.« Gerechnet in `antragErforderlich` (im Anklageverfahren ist die Anordnung auch ohne Antrag zulässig, § 437 Satz 1 ist nicht sanktioniert; der Rechtssatz sagt nichts zur selbständigen Anordnung, dort stützt sich das Erfordernis auf § 441 Abs 1 Satz 1: Annahme).
* § 437, OGH **RS0090179** (`ECLI:AT:OGH0002:1987:RS0090179`, 13Os31/87; 1987-05-07): »Sind die Voraussetzungen des § 23 StGB für die Unterbringung eines Rechtsbrechers in der Anstalt für gefährliche Rückfallstäter gegeben, so hat sie das Gericht - unabhängig von einem darauf abzielenden Antrag (§ 438, letzter Satz, StPO) - anzuordnen.« Gerechnet in `ohneAntragPflicht` (§ 23 StGB: bei gegebenen Voraussetzungen hat das Gericht unabhängig vom Antrag anzuordnen; zur früheren Zählung § 438 letzter Satz, heute § 437 Satz 2: Lesart als Eingabe).
* § 437, OGH **RS0098275** (`ECLI:AT:OGH0002:1986:RS0098275`, 13Os156/86; 1986-11-13): »Ein Vorgehen nach § 437, zweiter Satz, StPO kann niemals einen Verstoß gegen § 221 Abs 1 StPO oder § 222 Abs 2 StPO begründen.« Gerechnet in `verstossGegenParagraph221Oder222` (das Vorgehen nach § 437 Satz 2 begründet nie einen Verstoß gegen § 221 Abs 1 oder § 222 Abs 2; zur früheren Zählung § 437 zweiter Satz).
* § 439, OGH **RS0101770** (`ECLI:AT:OGH0002:1980:RS0101770`, 12Os36/80; 14Os33/93; 1993-03-02): »Die Anordnung des § 439 Abs 1 StPO gilt auch für das bezirksgerichtliche Verfahren.« Gerechnet in `nichtigkeitOhneVerteidiger` (die Anordnung gilt auch für das bezirksgerichtliche Verfahren).
* § 439, OGH **RS0117497** (`ECLI:AT:OGH0002:2003:RS0117497`, 15Os43/03; 2003-04-10): »Im Fall der Anfechtung der Ermessensentscheidung der in § 439 Abs 1 StPO genannten vorbeugenden Maßnahmen bei Beurteilung der Einweisung durch das Berufungsgericht nach dessen eigenem Ermessen (anders als im Fall der Entscheidung über eine Nichtigkeitsbeschwerde) hat während der ganzen darüber durchgeführten Verhandlung der Verteidiger des Betroffenen anwesend zu sein.« Gerechnet in `berufungsverhandlungVerteidiger` (bei der Entscheidung des Berufungsgerichts nach eigenem Ermessen muss der Verteidiger während der ganzen Verhandlung anwesend sein).
* § 439, OGH **RS0099125** (`ECLI:AT:OGH0002:1975:RS0099125`, 10Os125/75; 9Os185/81; 12Os1/91 (12Os2/91); 14Os45/91; 15Os76/92 (15Os77/92); 12Os38/94; 1994-05-19): »Der psychiatrische Sachverständige muß zur Hauptverhandlung beigezogen werden; Einholung eines schriftlichen Sachverständigengutachten (hier: erst nach Urteilsfällung) kann den Mangel der Beiziehung zur Hauptverhandlung nicht sanieren (überdies Verstoß gegen die Kotradiktorietät des Strafprozesses).« Gerechnet in `anordnungNachBeiziehung` (der psychiatrische Sachverständige muss zur Hauptverhandlung beigezogen werden; ein erst nach dem Urteil eingeholtes schriftliches Gutachten saniert nicht).
* § 439, OGH **RS0101782** (`ECLI:AT:OGH0002:1991:RS0101782`, 12Os1/91 (12Os2/91); 12Os140/93; 12Os38/94; 11Os36/05m; 14Os30/13p; 15Os30/22h; 2022-04-27): »Das unter Nichtigkeitssanktion stehende Gebot der Beiziehung (zumindest) eines Sachverständigen im Fall der Anordnung einer vorbeugenden Maßnahme kann nur bedeuten, dass der Experte im Hinblick auf diese Maßnahme zugezogen wird.« Gerechnet in `anordnungNachBeiziehung` (die Beiziehung im Hinblick auf die Maßnahme; dem Angeklagten und seinem Verteidiger ist die Möglichkeit zur Stellungnahme zum Gutachten zu eröffnen).
* § 439, OGH **RS0090106** (`ECLI:AT:OGH0002:1984:RS0090106`, 11Os110/84; 12Os57/85; 11Os51/90; 14Os115/97; 1997-09-09): »Gemäß § 22 Abs 2 (erster Fall) StGB ist von der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher auch dann abzusehen, wenn sich die mehr als zweijährige Dauer des Strafvollzuges aus der Summe mehrerer zum Zeitpunkt der Entscheidung noch unvollstreckter Freiheitsstrafen - sohin durch Addition des noch in Strafhaft zuzubringenden Teils der im Einweisungsurteil (etwa) verhängten Freiheitsstrafe mit allen anderen Strafen dieser Art, soweit sie noch nicht vollzogen sind, ergibt.« Gerechnet in `strafhaftSumme` und `absehenWegenHoeheDerStrafe` (die Summe mehrerer noch unvollstreckter Freiheitsstrafen für die Zwei-Jahres-Grenze des § 22 Abs 2 StGB).
* § 439, OGH **RS0088389** (`ECLI:AT:OGH0002:1984:RS0088389`, 11Os110/84; 9Os62/85; 14Os115/97; 1997-09-09): »Das Unterbleiben des Absehens von einer Anstaltsunterbringung gemäß § 22 Abs 2 erster Fall StGB kann dem Verurteilten ungeachtet der § 439 Abs 3 StPO, § 68 Abs 1 lit b StVG zum Nachteil gereichen (vgl § 3 Abs 2 Z 6 StRegG; § 25 Abs 1 StGB und § 48 Abs 2 zweiter Satz StGB) und ist daher gemäß § 292, letzter Satz, zu beheben.« Gerechnet in `unterbleibenZuBeheben` (das Unterbleiben des Absehens kann dem Verurteilten zum Nachteil gereichen und ist nach § 292 letzter Satz zu beheben; zur früheren Zitierung von § 68 Abs 1 lit b StVG und § 3 Abs 2 Z 6 StRegG: nicht geprüft).

Gelesen und nicht übernommen:
* **§ 435:** RS0090487 (siehe oben), RS0101613 (Überprüfung der Annahme des Einflusses einer geistigen oder seelischen Abartigkeit von höherem Grad auf die Anlasstat bei Geschworenenurteilen: knüpft an die frühere Fassung des § 21 StGB an, keine Rechenregel zu § 435), RS0101728 (die Bestimmungen der §§ 435 ff gelten erst ab dem Zeitpunkt, in dem sich der Verdacht ergibt: Verfahrensfrage zum Zeitpunkt, keine Rechenregel; nur die Verfahrensvorschriften des § 439 Abs 1 und 2 stehen unter Nichtigkeitssanktion: siehe `nichtigkeitOhneVerteidiger` und `anordnungNachBeiziehung`), RS0089955 (Entscheidung gemeinsam mit den Geschworenen: gerechnet in `EntscheidungDurchUrteil`).
* **§ 439:** RS0101664 (zu früherer Fassung, Entscheidungen bis 2022, zu den früheren §§ 429 ff und §§ 435 ff: § 241 gilt auch in diesen Verfahren; ‚Beiziehung‘ heißt nicht notwendig, dass der Sachverständige in der Hauptverhandlung sein Gutachten erstatten muss, eine Verlesung könnte genügen; keine Nichtigkeit nach § 281 Abs 1 Z 3, wenn der beigezogene Sachverständige nicht während der gesamten Dauer der Hauptverhandlung anwesend ist: als Lesart gegen § 434d Abs 2 in `EntscheidungDurchUrteil.nichtigkeitWegenFehlens` gerechnet; hier gerechnet insoweit, als `anordnungNachBeiziehung` nach dem Wortlaut des § 439 Abs 2 keine ständige Anwesenheit verlangt), RS0097557 (zwei Sachverständige nur ausnahmsweise: gerechnet in `UnterbringungVerfahren.mehrereSachverstaendigeZulaessig`), RS0090524 (Gutachtenserstattung zur Gefährlichkeitsprognose unter der Prämisse der Tatbegehung: Ausführung zur Beweiswürdigung ohne Rechenregel zu § 439), RS0101728 (siehe oben).
* **§ 440:** RS0090358 (Zustellung der Entscheidungen nach § 25 Abs 3 StGB an den gesetzlichen Vertreter: Gegenstand außerhalb dieses Pakets).
* **§ 441:** RS0091662 (die frühere Anordnung der Maßnahme nach § 23 StGB wird mit der rechtskräftigen neuerlichen Anordnung gegenstandslos: Gegenstand des Strafgesetzbuchs, nicht der StPO), RS0101762 und RS0101735 (siehe oben).

## Spannungen

**Zu § 439 Abs 2 gegen § 434d Abs 2 und RS0101664:** § 434d Abs 2 verlangt die Beiziehung eines Sachverständigen ‚für die gesamte Dauer‘ der Hauptverhandlung (Unterbringung nach § 21 StGB), § 439 Abs 2 verlangt nur die Beiziehung ‚zumindest eines Sachverständigen‘ (Unterbringung nach §§ 22 und 23 StGB). Das Modell folgt hier dem Wortlaut des § 439 Abs 2 und rechnet die Beiziehung ohne Dauer. RS0101664 (früher Fassung) sagt zu den früheren §§ 429 ff und §§ 435 ff ausdrücklich, ohne ständige Anwesenheit des beigezogenen Sachverständigen liege keine Nichtigkeit nach § 281 Abs 1 Z 3 vor und eine Verlesung des Gutachtens könne genügen; das stimmt mit dem Text des § 439 Abs 2 überein und weicht nur von § 434d Abs 2 ab. Die Lesart zu dieser Abweichung ist deshalb als Eingabe in `EntscheidungDurchUrteil.nichtigkeitWegenFehlens` geführt (offen bei Divergenz), nicht in diesem Modul.

**Antragserfordernis bei der selbständigen Anordnung (RS0101762, § 441 Abs 1 Satz 1):** RS0101762 sagt nur, im Anklageverfahren sei die Anordnung auch ohne Antrag zulässig und § 437 Satz 1 sei nicht sanktioniert. Dass bei der selbständigen Anordnung ein Antrag unentbehrlich ist, steht nicht im Rechtssatz; es folgt höchstens aus § 441 Abs 1 Satz 1 (die Staatsanwaltschaft ‚hat einen Antrag zu stellen‘). Das Modell führt es als Annahme (Eingabe: ja ist der Antrag Voraussetzung, nein nicht, offen offen).

**Verweis auf §§ 432 und 433 (§ 442 Satz 2):** ‚Sinngemäß‘ gelten §§ 432 und 433 für die vorläufige Anhaltung nach §§ 22, 23 StGB. Gerechnet ist nur der Ort der Anhaltung nach dem Muster des § 432 Abs 1 Satz 1 und 2 (die Anstalt nach § 441 Abs 1 als Regel, die öffentliche Krankenanstalt für Psychiatrie bei Zweckmäßigkeit und angemessener Behandlung); der Ort des § 21 StGB (forensisch-therapeutisches Zentrum) ist nicht der Anstaltstyp der §§ 22, 23 StGB und wird nicht verwendet. Nicht gerechnet sind die Änderung des Orts (§ 432 Abs 2), die Frist, die Überstellung, der Behandlungsplan, die Bewährungshilfe und die Anrechnung.

**Rechtssätze zu früherer Fassung:** Die Rechtssätze zu §§ 435 und 437 bis 439 sind überwiegend vor dem Maßnahmenvollzugsanpassungsgesetz 2022 ergangen (alter § 438 letzter Satz, alter § 437 zweiter Satz). Der Wortlaut der früheren Fassungen wurde nicht abgerufen und nicht Wort für Wort verglichen; die Rechtssätze werden bis in die Jahre 2016 bis 2026 bestätigt oder beziehen sich auf die geltenden Verweise (§ 441). Das Modell nimmt sie mit Lesart (Wertung als Eingabe) auf; RS0101664 steht in `EntscheidungDurchUrteil`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚in der Regel‘ (§ 435 Abs 1):** Die Regel ist der Weg über das Strafurteil; die Ausnahme (§ 441) steht im Text.
* **‚kann … auch ohne einen solchen Antrag … anordnen‘ (§ 437 Satz 2):** Ermächtigung (hinreichend).
* **‚nicht ohne Schwierigkeiten … angehalten werden‘ (§ 438 Satz 1):** Wertung als Eingabe.
* **§ 438 Satz 2 und 3:** Beide Sätze haben denselben Wortlaut; das Modell ordnet beide derselben Funktion zu.
* **‚dem Sinne nach‘ (§§ 438, 441):** keine harte Grenze; das Modell rechnet die Verweise über die vorhandenen Funktionen.
* **‚ein Antrag auf Anordnung‘ (§ 441 Abs 1 Satz 1):** Hinreichende Gründe lösen die Pflicht aus; ohne sie sagt der Text nichts.

## Befunde

* **Weg (`weg_beispiele`):** Strafurteil in der Regel; selbständige Anordnung im Urteil; Beschluss verfehlt.
* **Anfechtung (`anfechtung_beispiele`, `prognose_nur_berufung`):** Der Inhalt der Prognose nur mit Berufung; das Unterbleiben nicht vom Angeklagten.
* **§ 438 und § 442 (`unterhaft_beispiele`, `anordnung_438_nur_bei_zulaessiger_haft`):** Vollzug der Untersuchungshaft durch Unterbringung nur bei zulässiger Haft.
* **§ 439 (`nichtigkeit_beispiele`, `absehen_bruecke`, `strafhaftSumme_beispiele`):** Nichtigkeit ohne Verteidiger oder Sachverständigen; Absehen bei mehr als 24 Monaten.
* **§ 440 und § 441 (`vertreter_bruecke`, `selbstaendig_wie_439`, `antrag_wie_anklageschrift`, `antragSelbstaendig_wie_434`):** Verweise über die vorhandenen Funktionen; der Antrag nach § 441 hat eigene Pflichtbestandteile über die Anklageschrift.
* **Weg der Rügen (`ruege_wie_21_ausser_mangel`):** Die Rügen bei Maßnahmen nach §§ 22, 23 StGB stimmen, wo gerechnet, mit denen des § 21 StGB überein; hinzu kommt die Mängelrüge zu den tatsächlichen Kriterien (RS0090062).
* **Antrag und Unterbleiben (`antrag_beispiele`, `anfechtung_beispiele`):** Antrag nur bei selbständiger Anordnung (Annahme); das Unterbleiben vom Angeklagten nur ohne Nachteil nicht anfechtbar.
* **Ort (`unterhaft_beispiele`):** vorläufige Anhaltung nach dem Muster des § 432 Abs 1; der übrige Verweis ist nicht gerechnet.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 82 Mutanten, 60 gültig, 57 getötet, 3 überlebt, 22 ungültig. Die 3 Überlebenden: Operanden von `Wertung.und` vertauscht in `vollzugDerUhaftDurchUnterbringung` und `ortDerAnhaltung` (gleichwertig) sowie `nichtigkeitTaetigkeitsverbot` statt `nichtigkeitOhneVerteidiger` in `nichtigkeitDerAnordnung` (beide Funktionen sind auf Bool gleich: gleichwertig). Sätze ohne brechenden Mutanten des Werkzeugs: `ruege_wie_21_ausser_mangel`, `prognose_nur_berufung`, `anordnung_438_nur_bei_zulaessiger_haft`, `antrag_wie_anklageschrift`, `antragSelbstaendig_wie_434` (Allsätze und Verweise). Für `ruegeBeiMassnahme`, `nichtigkeitsbeschwerdeGegenUnterbleiben`, `nichtigkeitDurchBeweisantrag`, `ohneAntragAnordnen`, `vollzugsbestimmungenGelten`, `nichtigkeitWegenFehlenderBeiziehung`, `antragSelbstaendig` und `antragSelbstaendigPflichtbestandteil` hat das Werkzeug keinen gültigen Mutanten. Zehn gezielte Mutanten an den geänderten Definitionen (`ruegeBeiMassnahme` drei, `antragErforderlich` zwei, `antragSelbstaendigPflichtbestandteil`, `nichtigkeitsbeschwerdeGegenUnterbleiben` zwei, `ortDerAnhaltung`, `nichtigkeitOhneVerteidiger`) wurden getötet (einer erst nach neuen Beispielen zu `ruegeBeiMassnahme`). Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

* @nicht-modelliert p442/t1/satz2: Gerechnet ist nur der Ort der Anhaltung (Muster des § 432 Abs 1); Änderung des Orts, Frist, Überstellung, Behandlungsplan, Bewährungshilfe und Anrechnung (§§ 432 Abs 2 und 433) sind nicht Teil des Pakets.
* @nicht-modelliert p438/t1/satz2: Gleichlautend mit Satz 3 und in `vollzugsbestimmungenGelten` mit diesem gerechnet; hier nur die Zuordnung, die Bestimmungen über den Vollzug der Maßnahmen sind nicht Teil des Pakets.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 435, 437, 438, 439, 440, 441, 442 StPO, §§ 22, 23, 220b StGB, § 173 StPO, OGH RS0101735, RS0090075, RS0090065 | `weg_beispiele`, `anfechtung_beispiele`, `prognose_nur_berufung`, `unterhaft_beispiele`, `anordnung_438_nur_bei_zulaessiger_haft`, `nichtigkeit_beispiele`, `nichtigkeit_nur_ohne_verteidiger`, `absehen_bruecke`, `strafhaftSumme_beispiele`, `vertreter_bruecke`, `selbstaendig_wie_439`, `antrag_wie_anklageschrift`, `antragSelbstaendig_wie_434`, `ruege_wie_21_ausser_mangel`, `antrag_beispiele`

namespace AustrianLawLean.StPO.VerfahrenUnterbringungAnstalt

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.VorbeugendeMassnahmen (Lage22 absehen22 muster22)
open AustrianLawLean.StPO.EntscheidungDurchUrteil (Gegenstand Ruege)
open AustrianLawLean.StPO.Haft (Haftlage pruefeUhaft haftgrund)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 435: Entscheidungsweg und Anfechtung -/

/-- Der Weg, auf dem über die Maßnahme entschieden wird. -/
inductive Entscheidungsweg where
  | strafurteil
  | selbstaendigesUrteil
  | beschluss
  deriving DecidableEq, Repr

/-- § 435 Abs 1 und RS0101735, RS0101787: Über die Anwendung der Maßnahmen ist in der Regel im Strafurteil zu entscheiden (`besteht`, wenn nicht selbständig angeordnet wird); die selbständige Anordnung nach § 441 hat in Urteilsform zu erfolgen (`besteht`); eine Entscheidung in Beschlussform ist verfehlt (`ausgeschlossen`, Lesart als Eingabe: nein nicht geregelt, offen offen); die übrigen Fälle sind nicht geregelt.
    * @key p435/abs1 -/
def entscheidungswegZulaessig (selbstaendigeAnordnungNach441 : Bool) (w : Entscheidungsweg) (rs0101735Gilt : Wertung) : Ausgang :=
  match w with
  | .strafurteil => if selbstaendigeAnordnungNach441 then .nichtGeregelt else .besteht
  | .selbstaendigesUrteil => if selbstaendigeAnordnungNach441 then .besteht else .nichtGeregelt
  | .beschluss => (match rs0101735Gilt with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)

/-- Beispiele zum Weg (beidseitig). -/
theorem weg_beispiele :
    entscheidungswegZulaessig false .strafurteil .ja = .besteht ∧ entscheidungswegZulaessig true .strafurteil .ja = .nichtGeregelt ∧
    entscheidungswegZulaessig true .selbstaendigesUrteil .ja = .besteht ∧ entscheidungswegZulaessig false .selbstaendigesUrteil .ja = .nichtGeregelt ∧
    entscheidungswegZulaessig false .beschluss .ja = .ausgeschlossen ∧ entscheidungswegZulaessig false .beschluss .nein = .nichtGeregelt ∧
    entscheidungswegZulaessig false .beschluss .offen = .offen := by
  decide

/-- § 435 Abs 2 und RS0090075, RS0090487, RS0090062: Welche Rüge der Nichtigkeitsbeschwerde bei einer Maßnahme nach §§ 22 und 23 StGB in Betracht kommt (Brücke zu `EntscheidungDurchUrteil.ruegeZulaessig`): wie bei § 21 StGB, mit zwei Unterschieden: Die Begehung der Anlasstat und die Zurechnungsunfähigkeit sind hier nicht geregelt (nicht geregelt); die tatsächliche Annahme der zwingenden Voraussetzungen ist zusätzlich mit der Mängelrüge anfechtbar (RS0090062, `besteht`).
    * @key p435/abs2 -/
def ruegeBeiMassnahme (g : Gegenstand) (r : Ruege) : Ausgang :=
  match g, r with
  | .tatsaechlicheKriterien, .mangel => .besteht
  | .begehungOderSubsumtionAnlasstat, _ => .nichtGeregelt
  | .zurechnungsunfaehigkeit, _ => .nichtGeregelt
  | g, r => AustrianLawLean.StPO.EntscheidungDurchUrteil.ruegeZulaessig g r

/-- Brücke zu `EntscheidungDurchUrteil.ruegeZulaessig` (Allsatz): Für die gemeinsamen Gegenstände stimmt die Tabelle mit der des § 21 StGB überein, ausgenommen die Mängelrüge zu den tatsächlichen Kriterien. -/
theorem ruege_wie_21_ausser_mangel (g : Gegenstand) (r : Ruege)
    (hg : g ≠ .begehungOderSubsumtionAnlasstat ∧ g ≠ .zurechnungsunfaehigkeit) (hm : ¬ (g = .tatsaechlicheKriterien ∧ r = .mangel)) :
    ruegeBeiMassnahme g r = AustrianLawLean.StPO.EntscheidungDurchUrteil.ruegeZulaessig g r := by
  obtain ⟨h1, h2⟩ := hg
  cases g <;> cases r <;> simp_all [ruegeBeiMassnahme]

/-- Der Inhalt der Gefährlichkeitsprognose ist auch bei §§ 22 und 23 StGB nur mit Berufung anfechtbar (Allsatz). -/
theorem prognose_nur_berufung (r : Ruege) :
    ruegeBeiMassnahme .prognoseInhalt r = .ausgeschlossen := by
  cases r <;> rfl

/-- Wer das Unterbleiben der Anordnung anficht. -/
inductive Anfechtender where
  | angeklagter
  | staatsanwaltschaft
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0090065) zu § 435: Das Unterbleiben der Unterbringungsanordnung kann der Angeklagte, weil es ihm nicht zum Nachteil gereicht, mit Nichtigkeitsbeschwerde nicht bekämpfen: Gereicht es ihm nicht zum Nachteil (Wertung nein), ist die Nichtigkeitsbeschwerde ausgeschlossen; gereicht es ihm zum Nachteil (ja, vgl. RS0088389), sagt der Rechtssatz nichts (nicht geregelt); offen: offen. Für die Staatsanwaltschaft sagt der Rechtssatz nichts (nicht geregelt).
    * Rechtsprechung zu § 435. -/
def nichtigkeitsbeschwerdeGegenUnterbleiben (a : Anfechtender) (gereichtZumNachteil : Wertung) : Ausgang :=
  match a with
  | .angeklagter => (match gereichtZumNachteil with | .nein => .ausgeschlossen | .ja => .nichtGeregelt | .offen => .offen)
  | .staatsanwaltschaft => .nichtGeregelt

/-- Rechtsprechung (RS0100108) zu § 435: Bei Aufhebung der Anstaltsunterbringung ist im Hinblick auf den faktischen Zusammenhang (§ 289) auch der übrige Strafausspruch aufzuheben (hinreichend: bei Aufhebung der Unterbringung und Wertung ‚faktischer Zusammenhang‘: ja `besteht`, nein nicht geregelt, offen offen).
    * Rechtsprechung zu § 435. -/
def strafausspruchMitaufzuheben (unterbringungAufgehoben : Bool) (faktischerZusammenhang : Wertung) : Ausgang :=
  if unterbringungAufgehoben then vonWertungHinreichend faktischerZusammenhang else .nichtGeregelt

/-- Rechtsprechung (RS0099430) zu § 435: Die Nichterledigung oder Abweisung von Beweisanträgen, die ersichtlich nur für die Gefährlichkeitsprognose erheblich sind, bewirkt von vornherein keine Nichtigkeit nach Z 4 (ausgeschlossen bei Wertung ja; nein: nicht geregelt; offen: offen).
    * Rechtsprechung zu § 435. -/
def nichtigkeitDurchBeweisantrag (ersichtlichNurFuerPrognose : Wertung) : Ausgang :=
  match ersichtlichNurFuerPrognose with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Beispiele zur Anfechtung (beidseitig). -/
theorem anfechtung_beispiele :
    ruegeBeiMassnahme .tatsaechlicheKriterien .sanktion = .besteht ∧ ruegeBeiMassnahme .tatsaechlicheKriterien .mangel = .besteht ∧
    ruegeBeiMassnahme .tatsaechlicheKriterien .rechtOderSubsumtion = .nichtGeregelt ∧
    ruegeBeiMassnahme .gesetzlicheKriterienVerkannt .sanktion = .besteht ∧ ruegeBeiMassnahme .gesetzlicheKriterienVerkannt .mangel = .nichtGeregelt ∧
    ruegeBeiMassnahme .prognoseInhalt .sanktion = .ausgeschlossen ∧
    ruegeBeiMassnahme .begehungOderSubsumtionAnlasstat .mangel = .nichtGeregelt ∧ ruegeBeiMassnahme .zurechnungsunfaehigkeit .mangel = .nichtGeregelt ∧
    nichtigkeitsbeschwerdeGegenUnterbleiben .angeklagter .nein = .ausgeschlossen ∧ nichtigkeitsbeschwerdeGegenUnterbleiben .angeklagter .ja = .nichtGeregelt ∧
    nichtigkeitsbeschwerdeGegenUnterbleiben .angeklagter .offen = .offen ∧ nichtigkeitsbeschwerdeGegenUnterbleiben .staatsanwaltschaft .nein = .nichtGeregelt ∧
    strafausspruchMitaufzuheben true .ja = .besteht ∧ strafausspruchMitaufzuheben true .nein = .nichtGeregelt ∧
    strafausspruchMitaufzuheben true .offen = .offen ∧ strafausspruchMitaufzuheben false .ja = .nichtGeregelt ∧
    nichtigkeitDurchBeweisantrag .ja = .ausgeschlossen ∧ nichtigkeitDurchBeweisantrag .nein = .nichtGeregelt ∧ nichtigkeitDurchBeweisantrag .offen = .offen := by
  decide

/-! ## § 437: Antrag -/

/-- § 437 Satz 1 und RS0101762: Einen Antrag auf Unterbringung oder Tätigkeitsverbot hat die Staatsanwaltschaft in der Anklage zu stellen; ein Verstoß ist nicht sanktioniert. Im Anklageverfahren: Wird der Antrag in der Anklage gestellt, ist die Vorschrift erfüllt (`besteht`); wird er anderswo gestellt, ist die Vorschrift nicht erfüllt (`ausgeschlossen`, aber ohne Folge); ohne Antrag oder außerhalb des Anklageverfahrens nicht geregelt.
    * @key p437/t1/satz1 -/
def antragInDerAnklage (anklageverfahren antragGestellt antragInAnklage : Bool) : Ausgang :=
  if !anklageverfahren || !antragGestellt then .nichtGeregelt
  else if antragInAnklage then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0101762) zu § 437 und § 441 Abs 1 Satz 1: Im Anklageverfahren ist ein Antrag nicht erforderlich (`ausgeschlossen`: die Anordnung ist auch ohne Antrag zulässig, § 437 Satz 1 ist nicht sanktioniert). Bei der selbständigen Anordnung stützt sich das Erfordernis nicht auf den Rechtssatz, sondern auf § 441 Abs 1 Satz 1 (Annahme, Eingabe: ja ist der Antrag Voraussetzung `besteht`, nein nicht geregelt, offen offen); sonst nicht geregelt.
    * Rechtsprechung zu § 437. -/
def antragErforderlich (anklageverfahren selbstaendigeAnordnung : Bool) (antragVoraussetzungDerSelbstaendigenAnordnung : Wertung) : Ausgang :=
  if anklageverfahren then .ausgeschlossen
  else if selbstaendigeAnordnung then vonWertungHinreichend antragVoraussetzungDerSelbstaendigenAnordnung
  else .nichtGeregelt

/-- § 437 Satz 2: Das Gericht kann jedoch auch ohne einen solchen Antrag die Unterbringung oder das Tätigkeitsverbot anordnen (Ermächtigung, hinreichend aus den Voraussetzungen der Maßnahme).
    * @key p437/t1/satz2 -/
def ohneAntragAnordnen (voraussetzungenDerMassnahme : Wertung) : Ausgang := vonWertungHinreichend voraussetzungenDerMassnahme

/-- Rechtsprechung (RS0090179) zu § 437: Sind die Voraussetzungen des § 23 StGB gegeben, hat das Gericht die Unterbringung unabhängig von einem Antrag anzuordnen (Pflicht, hinreichend bei geltender Lesart: ja `besteht`, nein: nicht geregelt, offen: offen).
    * Rechtsprechung zu § 437. -/
def ohneAntragPflicht (voraussetzungenNach23 rs0090179Gilt : Wertung) : Ausgang :=
  match rs0090179Gilt with
  | .nein => .nichtGeregelt
  | .ja => vonWertungHinreichend voraussetzungenNach23
  | .offen => if voraussetzungenNach23 = .nein then .nichtGeregelt else .offen

/-- Rechtsprechung (RS0101757) zu § 437: Bei einer ohne Antragstellung angeordneten Unterbringung hat das Gericht die Prozessparteien auf die Absicht zeitgerecht hinzuweisen und eine Begutachtung zu veranlassen (Pflicht, `besteht`, wenn ohne Antrag angeordnet werden soll; sonst nicht geregelt).
    * Rechtsprechung zu § 437. -/
def hinweisUndBegutachtung (ohneAntragAnordnen : Bool) : Ausgang :=
  if ohneAntragAnordnen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0098275) zu § 437: Ein Vorgehen nach § 437 Satz 2 kann niemals einen Verstoß gegen § 221 Abs 1 oder § 222 Abs 2 begründen (`ausgeschlossen`, wenn nach § 437 Satz 2 vorgegangen wird; sonst nicht geregelt).
    * Rechtsprechung zu § 437. -/
def verstossGegenParagraph221Oder222 (vorgehenNach437Satz2 : Bool) : Ausgang :=
  if vorgehenNach437Satz2 then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 437 (beidseitig). -/
theorem antrag_beispiele :
    antragInDerAnklage true true true = .besteht ∧ antragInDerAnklage true true false = .ausgeschlossen ∧
    antragInDerAnklage true false true = .nichtGeregelt ∧ antragInDerAnklage false true true = .nichtGeregelt ∧
    antragErforderlich true false .ja = .ausgeschlossen ∧ antragErforderlich false true .ja = .besteht ∧ antragErforderlich false true .nein = .nichtGeregelt ∧
    antragErforderlich false true .offen = .offen ∧ antragErforderlich false false .ja = .nichtGeregelt ∧
    ohneAntragAnordnen .ja = .besteht ∧ ohneAntragAnordnen .nein = .nichtGeregelt ∧ ohneAntragAnordnen .offen = .offen ∧
    ohneAntragPflicht .ja .ja = .besteht ∧ ohneAntragPflicht .nein .ja = .nichtGeregelt ∧ ohneAntragPflicht .ja .nein = .nichtGeregelt ∧
    ohneAntragPflicht .ja .offen = .offen ∧ ohneAntragPflicht .nein .offen = .nichtGeregelt ∧
    hinweisUndBegutachtung true = .besteht ∧ hinweisUndBegutachtung false = .nichtGeregelt ∧
    verstossGegenParagraph221Oder222 true = .ausgeschlossen ∧ verstossGegenParagraph221Oder222 false = .nichtGeregelt := by
  decide

/-! ## § 438 und § 442: vorläufige Unterbringung -/

/-- § 438 Satz 1: Liegen hinreichende Gründe für § 22 StGB und Haftgründe vor und kann der Beschuldigte nicht ohne Schwierigkeiten in einer Justizanstalt angehalten werden, ist mit Beschluss anzuordnen, dass die Untersuchungshaft durch vorläufige Unterbringung zu vollziehen ist. Hinreichend (`besteht`, wenn die Untersuchungshaft nach `Haft.pruefeUhaft` zulässig ist, hinreichende Gründe vorliegen und die Anhaltung in der Justizanstalt Schwierigkeiten macht); unzulässige Haft schließt aus; sonst offen.
    * @key p438/t1/satz1 -/
def vollzugDerUhaftDurchUnterbringung (l : Haftlage) (hinreichendeGruendeNach22 ohneSchwierigkeitenInJustizanstalt : Wertung) : Ausgang :=
  match pruefeUhaft l with
  | .unzulaessig _ => .ausgeschlossen
  | .zulaessig => vonWertungHinreichend (Wertung.und hinreichendeGruendeNach22 (Wertung.nicht ohneSchwierigkeitenInJustizanstalt))
  | _ => .offen

/-- Brücke zu § 173 (Allsatz): Der Vollzug durch vorläufige Unterbringung wird nur bei zulässiger Untersuchungshaft angeordnet. -/
theorem anordnung_438_nur_bei_zulaessiger_haft (l : Haftlage) (g s : Wertung) (h : vollzugDerUhaftDurchUnterbringung l g s = .besteht) :
    pruefeUhaft l = .zulaessig := by
  unfold vollzugDerUhaftDurchUnterbringung at h
  cases hu : pruefeUhaft l <;> simp_all [vonWertungHinreichend]

/-- § 438 Satz 2 und 3: Auf den Vollzug der Untersuchungshaft sind in diesem Fall die Bestimmungen über den Vollzug dieser vorbeugenden Maßnahmen dem Sinne nach anzuwenden (`besteht` bei angeordnetem Vollzug durch Unterbringung; offen, wenn die Anordnung offen ist; sonst nicht geregelt).
    * @key p438/t1/satz3 -/
def vollzugsbestimmungenGelten (angeordnet : Ausgang) : Ausgang :=
  match angeordnet with
  | .besteht => .besteht
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- § 442 Satz 1: Liegt einer der im § 173 Abs 2 genannten Haftgründe vor, ist die vorläufige Anhaltung des Betroffenen in einer der im § 441 Abs 1 genannten Anstalten anzuordnen (Brücke zu `Haft.haftgrund`: hinreichend; im Verfahren nach § 441 `besteht`, sonst nicht geregelt).
    * @key p442/t1/satz1 -/
def vorlaeufigeAnhaltung (verfahrenNach441 : Bool) (l : Haftlage) : Ausgang :=
  if verfahrenNach441 && haftgrund l then .besteht else .nichtGeregelt

/-- Der Ort der vorläufigen Anhaltung nach §§ 22 und 23 StGB: die Anstalt nach § 441 Abs 1 oder eine öffentliche Krankenanstalt für Psychiatrie. -/
inductive Anhaltungsort where
  | anstaltNach441
  | krankenanstaltPsychiatrie
  deriving DecidableEq, Repr

/-- § 442 Satz 2, soweit § 432 Abs 1 Satz 1 und 2 sinngemäß gilt: Ist die Anhaltung angeordnet, erfolgt sie in der Anstalt nach § 441 Abs 1 (Regel: `besteht`); in einer öffentlichen Krankenanstalt für Psychiatrie kann sie erfolgen, wenn es zweckmäßig ist und der Betroffene dort angemessen behandelt und betreut werden kann (hinreichend bei beidem ja; nein: nicht geregelt; offen: offen); ohne Anordnung nicht geregelt, bei offener Anordnung offen. Nicht gerechnet: die Änderung des Orts, die Frist, die Überstellung, der Behandlungsplan, die Bewährungshilfe und die Anrechnung (§ 432 Abs 2 und § 433).
    * @key p442/t1/satz2 -/
def ortDerAnhaltung (angeordnet : Ausgang) (o : Anhaltungsort) (zweckmaessig angemessenBehandelbar : Wertung) : Ausgang :=
  match angeordnet with
  | .besteht =>
    (match o with
     | .anstaltNach441 => .besteht
     | .krankenanstaltPsychiatrie => vonWertungHinreichend (Wertung.und zweckmaessig angemessenBehandelbar))
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- Beispiele zur vorläufigen Unterbringung (beidseitig). -/
theorem unterhaft_beispiele :
    let basis : Haftlage :=
      { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
        vernommen := .ja, fluchtgefahr := true, verhaeltnismaessig := .ja }
    vollzugDerUhaftDurchUnterbringung basis .ja .nein = .besteht ∧ vollzugDerUhaftDurchUnterbringung basis .ja .ja = .nichtGeregelt ∧
    vollzugDerUhaftDurchUnterbringung basis .nein .nein = .nichtGeregelt ∧ vollzugDerUhaftDurchUnterbringung basis .offen .nein = .offen ∧
    vollzugDerUhaftDurchUnterbringung { basis with antrag := .nein } .ja .nein = .ausgeschlossen ∧
    vollzugDerUhaftDurchUnterbringung { basis with antrag := .offen } .ja .nein = .offen ∧
    vollzugsbestimmungenGelten .besteht = .besteht ∧ vollzugsbestimmungenGelten .offen = .offen ∧ vollzugsbestimmungenGelten .ausgeschlossen = .nichtGeregelt ∧
    vorlaeufigeAnhaltung true basis = .besteht ∧ vorlaeufigeAnhaltung false basis = .nichtGeregelt ∧
    vorlaeufigeAnhaltung true { basis with fluchtgefahr := false } = .nichtGeregelt ∧
    ortDerAnhaltung .besteht .anstaltNach441 .nein .nein = .besteht ∧
    ortDerAnhaltung .besteht .krankenanstaltPsychiatrie .ja .ja = .besteht ∧ ortDerAnhaltung .besteht .krankenanstaltPsychiatrie .ja .nein = .nichtGeregelt ∧
    ortDerAnhaltung .besteht .krankenanstaltPsychiatrie .ja .offen = .offen ∧
    ortDerAnhaltung .offen .anstaltNach441 .ja .ja = .offen ∧ ortDerAnhaltung .nichtGeregelt .anstaltNach441 .ja .ja = .nichtGeregelt := by
  decide

/-! ## § 439: Nichtigkeit und Absehen -/

/-- § 439 Abs 1 Satz 1 und RS0101770: Die Anordnung der Maßnahmen nach §§ 22 und 23 StGB ist nichtig, wenn nicht während der ganzen Hauptverhandlung ein Verteidiger anwesend war (`besteht`); war er anwesend, folgt nichts (nicht geregelt). Die Anordnung gilt nach RS0101770 auch für das bezirksgerichtliche Verfahren: Die Funktion hängt deshalb nicht vom Gericht ab und hat dafür keinen Parameter.
    * @key p439/abs1/satz1 -/
def nichtigkeitOhneVerteidiger (verteidigerWaehrendGanzer : Bool) : Ausgang :=
  if verteidigerWaehrendGanzer then .nichtGeregelt else .besteht

/-- Die Nichtigkeit besteht nur, wenn der Verteidiger nicht die ganze Hauptverhandlung anwesend war (Allsatz). -/
theorem nichtigkeit_nur_ohne_verteidiger (v : Bool) (h : nichtigkeitOhneVerteidiger v = .besteht) : v = false := by
  cases v <;> simp_all [nichtigkeitOhneVerteidiger]

/-- Rechtsprechung (RS0117497) zu § 439: Beurteilt das Berufungsgericht die Einweisung nach eigenem Ermessen (anders als bei der Entscheidung über eine Nichtigkeitsbeschwerde), muss während der ganzen darüber durchgeführten Verhandlung der Verteidiger anwesend sein: Fehlt er, `besteht` der Mangel; sonst nicht geregelt.
    * Rechtsprechung zu § 439. -/
def berufungsverhandlungVerteidiger (entscheidetNachEigenemErmessen verteidigerWaehrendGanzer : Bool) : Ausgang :=
  if entscheidetNachEigenemErmessen && !verteidigerWaehrendGanzer then .besteht else .nichtGeregelt

/-- § 439 Abs 1 Satz 2: Die Anordnung eines Tätigkeitsverbots (§ 220b StGB) ist nichtig, wenn deren Voraussetzungen in der Hauptverhandlung nicht erörtert wurden (`besteht`); erörtert: nicht geregelt.
    * @key p439/abs1/satz2 -/
def nichtigkeitTaetigkeitsverbot (voraussetzungenErortert : Bool) : Ausgang :=
  if voraussetzungenErortert then .nichtGeregelt else .besteht

/-- § 439 Abs 2 und RS0099125, RS0101782: Die Unterbringung darf bei sonstiger Nichtigkeit überdies nur nach Beiziehung zumindest eines Sachverständigen angeordnet werden. Die Beiziehung zur Hauptverhandlung ist notwendig (ein erst nach dem Urteil eingeholtes schriftliches Gutachten genügt nicht), ebenso die Beiziehung im Hinblick auf die Maßnahme (Wertung): Fehlt eines, ist die Anordnung ausgeschlossen; sind beide gegeben, folgt daraus allein nichts (nicht geregelt). Eine ständige Anwesenheit verlangt der Text nicht.
    * @key p439/abs2 -/
def anordnungNachBeiziehung (zurHauptverhandlungBeigezogen gutachtenNurNachUrteilEingeholt : Bool) (imHinblickAufMassnahme : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool (zurHauptverhandlungBeigezogen && !gutachtenNurNachUrteilEingeholt)) imHinblickAufMassnahme)

/-- Die Nichtigkeit wegen fehlender Beiziehung: Ist die Anordnung ausgeschlossen, tritt Nichtigkeit ein (`besteht`); offen bleibt offen; sonst nicht geregelt.
    * @key p439/abs2 -/
def nichtigkeitWegenFehlenderBeiziehung (anordnung : Ausgang) : Ausgang :=
  match anordnung with
  | .ausgeschlossen => .besteht
  | .offen => .offen
  | .besteht | .nichtGeregelt => .nichtGeregelt

/-- Die Nichtigkeit der Anordnung in der Hauptverhandlung (Maßnahmen nach §§ 22 und 23 StGB): Fehlen des Verteidigers oder Fehlen der Beiziehung (jeweils `besteht`); `offen`, wenn eines offen ist und keines besteht; sonst nicht geregelt (Brücke: `anordnungNachBeiziehung`).
    * @key p439/abs1/satz1
    * @key p439/abs2 -/
def nichtigkeitDerAnordnung (verteidigerWaehrendGanzer : Bool) (beiziehung : Ausgang) : Ausgang :=
  if nichtigkeitOhneVerteidiger verteidigerWaehrendGanzer = .besteht then .besteht
  else nichtigkeitWegenFehlenderBeiziehung beiziehung

/-- Beispiele zur Nichtigkeit (beidseitig, je Voraussetzung). -/
theorem nichtigkeit_beispiele :
    nichtigkeitOhneVerteidiger false = .besteht ∧ nichtigkeitOhneVerteidiger true = .nichtGeregelt ∧
    berufungsverhandlungVerteidiger true false = .besteht ∧ berufungsverhandlungVerteidiger false false = .nichtGeregelt ∧
    berufungsverhandlungVerteidiger true true = .nichtGeregelt ∧
    nichtigkeitTaetigkeitsverbot false = .besteht ∧ nichtigkeitTaetigkeitsverbot true = .nichtGeregelt ∧
    anordnungNachBeiziehung true false .ja = .nichtGeregelt ∧ anordnungNachBeiziehung false false .ja = .ausgeschlossen ∧
    anordnungNachBeiziehung true true .ja = .ausgeschlossen ∧ anordnungNachBeiziehung true false .nein = .ausgeschlossen ∧
    anordnungNachBeiziehung true false .offen = .offen ∧
    nichtigkeitWegenFehlenderBeiziehung .ausgeschlossen = .besteht ∧ nichtigkeitWegenFehlenderBeiziehung .offen = .offen ∧
    nichtigkeitWegenFehlenderBeiziehung .nichtGeregelt = .nichtGeregelt ∧
    nichtigkeitDerAnordnung true (anordnungNachBeiziehung true false .ja) = .nichtGeregelt ∧
    nichtigkeitDerAnordnung false (anordnungNachBeiziehung true false .ja) = .besteht ∧
    nichtigkeitDerAnordnung true (anordnungNachBeiziehung false false .ja) = .besteht ∧
    nichtigkeitDerAnordnung true (anordnungNachBeiziehung true false .offen) = .offen := by
  decide

/-- Die Summe der noch unvollstreckten Freiheitsstrafen in Monaten (RS0090106: Addition des noch zu verbüßenden Teils der verhängten Strafe mit allen anderen noch nicht vollzogenen Freiheitsstrafen).
    * Rechtsprechung zu § 439. -/
def strafhaftSumme (unvollstreckteMonate : List Nat) : Nat := unvollstreckteMonate.foldl (· + ·) 0

/-- Rechtsprechung (RS0090106) zu § 439 Abs 3: Das Absehen wegen der Höhe der Strafe (§ 22 Abs 2 erster Fall StGB) liegt vor, wenn die noch zu verbüßende Strafhaft zwei Jahre (24 Monate) übersteigt; unbekannte Höhe offen.
    * Rechtsprechung zu § 439. -/
def absehenWegenHoeheDerStrafe (l : Lage22) : Wertung :=
  match l.strafhaftMonate with
  | none => .offen
  | some m => Wertung.ofBool (decide (24 < m))

/-- Brücke zu `StGB.VorbeugendeMassnahmen.absehen22` (Allsatz): Wird wegen der Höhe der Strafe abgesehen, ist nach § 22 Abs 2 abzusehen. -/
theorem absehen_bruecke (l : Lage22) (h : absehenWegenHoeheDerStrafe l = .ja) : absehen22 l = .ja := by
  unfold absehenWegenHoeheDerStrafe at h
  unfold absehen22
  cases hs : l.strafhaftMonate with
  | none => simp [hs] at h
  | some m => simp [hs, Wertung.oder] at h ⊢ <;> cases l.voraussetzungen21 <;> cases l.aussichtslos <;> simp_all [Wertung.ofBool]

/-- § 439 Abs 3: Sieht das Gericht von der Unterbringung wegen der Höhe der ausgesprochenen Strafe ab (§ 22 Abs 2 StGB), hat es diesen Umstand in den Entscheidungsgründen auszusprechen (Pflicht, `besteht`, bei Absehen wegen der Strafhöhe; offen, wenn die Strafhöhe offen ist; sonst nicht geregelt).
    * @key p439/abs3 -/
def absehenInEntscheidungsgruenden (l : Lage22) (abgesehen : Bool) : Ausgang :=
  if !abgesehen then .nichtGeregelt
  else match absehenWegenHoeheDerStrafe l with
    | .ja => .besteht
    | .offen => .offen
    | .nein => .nichtGeregelt

/-- Rechtsprechung (RS0088389) zu § 439 Abs 3: Das Unterbleiben des Absehens kann dem Verurteilten zum Nachteil gereichen und ist daher nach § 292 letzter Satz zu beheben (hinreichend: bei Unterbleiben des Absehens und Wertung ‚Absehen geboten‘: ja `besteht`, nein nicht geregelt, offen offen).
    * Rechtsprechung zu § 439. -/
def unterbleibenZuBeheben (abgesehen : Bool) (absehenGeboten : Wertung) : Ausgang :=
  if abgesehen then .nichtGeregelt else vonWertungHinreichend absehenGeboten

/-- Beispiele zum Absehen (24 Monate: kein Absehen; 25: Absehen; Summe mehrerer Strafen; Grenzfälle). -/
theorem strafhaftSumme_beispiele :
    strafhaftSumme [20, 6] = 26 ∧ strafhaftSumme [] = 0 ∧
    absehenWegenHoeheDerStrafe { muster22 with strafhaftMonate := some (strafhaftSumme [20, 6]) } = .ja ∧
    absehenWegenHoeheDerStrafe { muster22 with strafhaftMonate := some (strafhaftSumme [20, 4]) } = .nein ∧
    absehenWegenHoeheDerStrafe { muster22 with strafhaftMonate := some 25 } = .ja ∧
    absehenWegenHoeheDerStrafe { muster22 with strafhaftMonate := none } = .offen ∧
    absehenInEntscheidungsgruenden { muster22 with strafhaftMonate := some 25 } true = .besteht ∧
    absehenInEntscheidungsgruenden { muster22 with strafhaftMonate := some 24 } true = .nichtGeregelt ∧
    absehenInEntscheidungsgruenden { muster22 with strafhaftMonate := none } true = .offen ∧
    absehenInEntscheidungsgruenden { muster22 with strafhaftMonate := some 25 } false = .nichtGeregelt ∧
    unterbleibenZuBeheben false .ja = .besteht ∧ unterbleibenZuBeheben false .nein = .nichtGeregelt ∧
    unterbleibenZuBeheben false .offen = .offen ∧ unterbleibenZuBeheben true .ja = .nichtGeregelt := by
  decide

/-! ## § 440 und § 441 -/

/-- § 440: Hat der Beschuldigte einen gesetzlichen Vertreter, ist in einem Verfahren, in dem hinreichende Gründe für die Annahme der Voraussetzungen des § 22 oder § 23 StGB vorliegen, § 434c sinngemäß anzuwenden: Die Bekanntmachung an den Vertreter nach `EntscheidungDurchUrteil.bekanntmachungAnVertreter`, wenn die hinreichenden Gründe vorliegen (ja); nein: nicht geregelt; offen: offen, soweit die Pflicht besteht.
    * @key p440/t1 -/
def bekanntmachungNach440 (hinreichendeGruende : Wertung) (hatGesetzlichenVertreter wirkungsbereichUmfasstVerfahren : Bool) : Ausgang :=
  match hinreichendeGruende with
  | .ja => AustrianLawLean.StPO.EntscheidungDurchUrteil.bekanntmachungAnVertreter hatGesetzlichenVertreter wirkungsbereichUmfasstVerfahren
  | .nein => .nichtGeregelt
  | .offen => if AustrianLawLean.StPO.EntscheidungDurchUrteil.bekanntmachungAnVertreter hatGesetzlichenVertreter wirkungsbereichUmfasstVerfahren = .besteht then .offen else .nichtGeregelt

/-- Brücke zu § 434c (Allsatz): Eine Pflicht nach § 440 besteht nur, wenn sie auch nach § 434c besteht. -/
theorem vertreter_bruecke (w : Wertung) (h v : Bool) (e : bekanntmachungNach440 w h v = .besteht) :
    AustrianLawLean.StPO.EntscheidungDurchUrteil.bekanntmachungAnVertreter h v = .besteht := by
  unfold bekanntmachungNach440 at e
  cases w with
  | ja => exact e
  | nein => simp at e
  | offen => cases hx : AustrianLawLean.StPO.EntscheidungDurchUrteil.bekanntmachungAnVertreter h v <;> simp_all

/-- § 441 Abs 1 Satz 1: Liegen hinreichende Gründe für die Annahme vor, dass die Voraussetzungen für die selbständige Anordnung (§ 65 Abs 5 StGB) gegeben sind, hat die Staatsanwaltschaft einen Antrag zu stellen (Pflicht, hinreichend: ja `besteht`; nein nicht geregelt; offen offen).
    * @key p441/abs1/satz1 -/
def antragSelbstaendig (hinreichendeGruende : Wertung) : Ausgang := vonWertungHinreichend hinreichendeGruende

/-- § 441 Abs 1 Satz 2: Für diesen Antrag gelten die Bestimmungen über die Anklageschrift dem Sinne nach: ein Bestandteil ist im Antrag Pflicht (`besteht`), wenn er es in der Anklageschrift ist (Brücke zu `AnklageErhebung.pflichtbestandteil`) und er sinngemäß passt (hinreichend: ja `besteht`, nein nicht geregelt, offen offen); ausgeschlossen und nicht geregelt bleiben übernommen.
    * @key p441/abs1/satz2 -/
def antragSelbstaendigPflichtbestandteil (passtSinngemaess zustaendigkeitBegruendungErforderlich : Wertung) (b : AustrianLawLean.StPO.AnklageErhebung.Bestandteil) : Ausgang :=
  match AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil zustaendigkeitBegruendungErforderlich b with
  | .besteht => vonWertungHinreichend passtSinngemaess
  | .offen => .offen
  | .ausgeschlossen => .ausgeschlossen
  | .nichtGeregelt => .nichtGeregelt

/-- Brücke zu `AnklageErhebung.pflichtbestandteil` (Allsatz): Eine Pflicht im Antrag nach § 441 besteht nur, wenn sie auch für die Anklageschrift besteht. -/
theorem antrag_wie_anklageschrift (p z : Wertung) (b : AustrianLawLean.StPO.AnklageErhebung.Bestandteil)
    (h : antragSelbstaendigPflichtbestandteil p z b = .besteht) :
    AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil z b = .besteht := by
  unfold antragSelbstaendigPflichtbestandteil at h
  cases h1 : AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil z b <;> simp_all

/-- Der Antrag nach § 441 hat dieselben Pflichtbestandteile wie der Antrag nach § 434 (`UnterbringungVerfahren.antragPflichtbestandteil`), beide sinngemäß nach der Anklageschrift (Allsatz). -/
theorem antragSelbstaendig_wie_434 (p z : Wertung) (b : AustrianLawLean.StPO.AnklageErhebung.Bestandteil) :
    antragSelbstaendigPflichtbestandteil p z b = AustrianLawLean.StPO.UnterbringungVerfahren.antragPflichtbestandteil p z b := rfl

/-- § 441 Abs 2: § 439 Abs 1 und 2 sowie § 440 gelten in diesem Fall (selbständige Anordnung) sinngemäß: die Nichtigkeit nach `VerfahrenUnterbringungAnstalt.nichtigkeitDerAnordnung` bei selbständiger Anordnung; sonst nicht geregelt.
    * @key p441/abs2 -/
def nichtigkeitBeiSelbstaendigerAnordnung (selbstaendig : Bool) (verteidigerWaehrendGanzer : Bool) (beiziehung : Ausgang) : Ausgang :=
  if selbstaendig then nichtigkeitDerAnordnung verteidigerWaehrendGanzer beiziehung else .nichtGeregelt

/-- Brücke (Allsatz): Bei selbständiger Anordnung gilt § 439 unverändert. -/
theorem selbstaendig_wie_439 (v : Bool) (b : Ausgang) :
    nichtigkeitBeiSelbstaendigerAnordnung true v b = nichtigkeitDerAnordnung v b := rfl

/-- Beispiele zu § 440 und § 441. -/
theorem selbstaendig_beispiele :
    bekanntmachungNach440 .ja true true = .besteht ∧ bekanntmachungNach440 .nein true true = .nichtGeregelt ∧
    bekanntmachungNach440 .offen true true = .offen ∧ bekanntmachungNach440 .offen false true = .nichtGeregelt ∧
    bekanntmachungNach440 .ja true false = .nichtGeregelt ∧
    antragSelbstaendigPflichtbestandteil .ja .nein .angabenZurPerson = .besteht ∧ antragSelbstaendigPflichtbestandteil .nein .nein .angabenZurPerson = .nichtGeregelt ∧
    antragSelbstaendigPflichtbestandteil .offen .nein .angabenZurPerson = .offen ∧ antragSelbstaendigPflichtbestandteil .ja .nein .zustaendigkeitBegruendung = .nichtGeregelt ∧
    antragSelbstaendig .ja = .besteht ∧ antragSelbstaendig .nein = .nichtGeregelt ∧ antragSelbstaendig .offen = .offen ∧
    nichtigkeitBeiSelbstaendigerAnordnung true false .nichtGeregelt = .besteht ∧
    nichtigkeitBeiSelbstaendigerAnordnung false false .nichtGeregelt = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerfahrenUnterbringungAnstalt
